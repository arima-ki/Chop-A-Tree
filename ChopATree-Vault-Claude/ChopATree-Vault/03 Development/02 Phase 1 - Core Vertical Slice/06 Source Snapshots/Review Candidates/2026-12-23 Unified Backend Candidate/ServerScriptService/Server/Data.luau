--!strict
-- Player profiles on ProfileStore (session locked, versioned). Hub: Data & Remotes sections 1-2.
-- Not saved by design: a carried stump, a struck area, a training session.
-- Schema v2 follows Master Guide v1.4 section 7.2.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Config = require(ReplicatedStorage.Shared.Config)
local profileStoreModule = script.Parent.Packages.ProfileStore
if RunService:IsStudio() and not Config.Data.UseLiveStoreInStudio then
	-- Set before require: stops ProfileStore writing its diagnostic key to a real DataStore from Studio.
	profileStoreModule:SetAttribute("SkipStudioDataStoreProbe", true)
end
local ProfileStore = require(profileStoreModule)
local ProfileSchema = require(script.Parent.ProfileSchema)
local Trove = require(script.Parent.Trove)

local Data = {}
local profiles: { [Player]: any } = {}
local troves: { [Player]: any } = {}
local releasing: { [Player]: boolean } = {}
local store: any = nil
local usingMock = false
local changed = Instance.new("BindableEvent")

-- Schema rules live in ProfileSchema.
Data.newTemplate = ProfileSchema.newTemplate
Data.migrate = ProfileSchema.migrate

-- A published copy of this candidate must not touch profiles outside the designated test place.
function Data.isPlaceAllowed(isStudio: boolean, placeId: number): boolean
	return isStudio or table.find(Config.Data.AllowedLivePlaceIds, placeId) ~= nil
end

local function createStore(): any
	local live = ProfileStore.New(Config.Data.StoreName, Data.newTemplate())
	if RunService:IsStudio() and not Config.Data.UseLiveStoreInStudio then
		usingMock = true
		return live.Mock
	end
	return live
end

local function loadProfile(player: Player)
	if troves[player] ~= nil then return end
	if not Data.isPlaceAllowed(RunService:IsStudio(), game.PlaceId) then
		warn(("[Data] development build refused to load profiles in place %d"):format(game.PlaceId))
		player:Kick("This server is running a test build. Please try again later.")
		return
	end
	local trove = Trove.new()
	troves[player] = trove
	local ok, profile = pcall(function()
		return store:StartSessionAsync(Config.Data.KeyPrefix .. player.UserId, {
			Cancel = function()
				return player.Parent ~= Players
			end,
		})
	end)
	if not ok then
		warn(("[Data] failed to start session for %s: %s"):format(player.Name, tostring(profile)))
	end
	if not ok or profile == nil then
		if player.Parent == Players then player:Kick("Could not load your data. Please rejoin.") end
		troves[player] = nil
		trove:Clean()
		changed:Fire()
		return
	end
	if player.Parent ~= Players then
		profile:EndSession()
		troves[player] = nil
		trove:Clean()
		return
	end
	profile:AddUserId(player.UserId)
	-- Migrate before Reconcile: otherwise the new template can fill a missing
	-- version with the current version and hide an unknown/legacy schema.
	local migrated, err = pcall(Data.migrate, profile.Data)
	if not migrated then
		warn(("[Data] migration failed for %s: %s"):format(player.Name, tostring(err)))
		profile:EndSession()
		troves[player] = nil
		trove:Clean()
		player:Kick("Your data could not be loaded. Please rejoin later.")
		changed:Fire()
		return
	end
	profile:Reconcile()
	trove:Add(profile.OnSessionEnd:Connect(function()
		profiles[player] = nil
		changed:Fire()
		if player.Parent == Players and not ProfileStore.IsClosing and not releasing[player] then
			player:Kick("Your data session ended. Please rejoin.")
		end
	end))
	profiles[player] = profile
	changed:Fire()
end

local function release(player: any)
	releasing[player] = true
	local profile = profiles[player]
	profiles[player] = nil
	-- During server shutdown ProfileStore performs the final save and release itself (BindToClose).
	-- Ending the session here as well would race it. Ordinary departures still end the session.
	if profile ~= nil and not ProfileStore.IsClosing then
		profile:EndSession()
	end
	local trove = troves[player]
	troves[player] = nil
	if trove ~= nil then trove:Clean() end
	releasing[player] = nil
	changed:Fire()
end

local function releaseAfterPlayerRemoving(player: any)
	-- PlayerRemoving can run before BindToClose. Wait one Heartbeat so ProfileStore can set
	-- IsClosing and take ownership of the final save when this is a shutdown.
	RunService.Heartbeat:Wait()
	release(player)
end

local function releaseProfile(player: Player)
	if typeof(player) ~= "Instance" or not player:IsA("Player") then return end
	releaseAfterPlayerRemoving(player)
end

function Data.init()
	store = createStore()
	Players.PlayerAdded:Connect(function(player)
		task.spawn(loadProfile, player)
	end)
	Players.PlayerRemoving:Connect(releaseProfile)
	for _, player in ipairs(Players:GetPlayers()) do
		task.spawn(loadProfile, player)
	end
end

function Data.get(player: Player): any?
	local profile = profiles[player]
	return profile ~= nil and profile.Data or nil
end

function Data.waitFor(player: Player): any?
	while profiles[player] == nil and player.Parent == Players do
		changed.Event:Wait()
	end
	return Data.get(player)
end

function Data.saveConfirmed(player: Player, check: (saved: any) -> boolean, timeoutSeconds: number?): boolean
	local profile = profiles[player]
	if profile == nil then return false end
	local result: boolean? = nil
	local done = Instance.new("BindableEvent")
	local function finish(value: boolean)
		if result == nil then
			result = value
			done:Fire()
		end
	end
	local afterSave = profile.OnAfterSave:Connect(function(saved: any)
		-- A throwing check must not leave the caller waiting for the timeout: it counts as "not confirmed".
		local ok, confirmed = pcall(check, saved)
		if not ok then
			warn("[Data] saveConfirmed check errored: " .. tostring(confirmed))
			finish(false)
		elseif confirmed then
			finish(true)
		end
	end)
	local sessionEnd = profile.OnSessionEnd:Connect(function()
		finish(false)
	end)
	task.delay(timeoutSeconds or Config.Data.SaveConfirmTimeoutSeconds, function()
		finish(false)
	end)
	local saveOk, saveErr = pcall(function()
		profile:Save()
	end)
	if not saveOk then
		warn("[Data] profile save errored: " .. tostring(saveErr))
		finish(false)
	end
	if result == nil then done.Event:Wait() end
	afterSave:Disconnect()
	sessionEnd:Disconnect()
	done:Destroy()
	return result == true
end

function Data.trove(player: Player): any?
	return troves[player]
end

-- Test seams (not for game code): drive the real lifecycle with fake players and a fake store.
Data._test = {
	setStore = function(newStore: any)
		store = newStore
	end,
	getStore = function(): any
		return store
	end,
	load = loadProfile,
	release = release,
	releaseAfterPlayerRemoving = releaseAfterPlayerRemoving,
	getProfile = function(player: Player): any?
		return profiles[player]
	end,
	storeIsMock = function(): boolean
		return usingMock
	end,
}

return Data