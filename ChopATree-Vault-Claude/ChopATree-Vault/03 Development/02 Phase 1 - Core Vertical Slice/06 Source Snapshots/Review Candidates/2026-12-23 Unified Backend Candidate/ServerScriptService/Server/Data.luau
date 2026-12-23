--!strict
-- Player profiles on ProfileStore (session locked, versioned). Hub: Data & Remotes sections 1-2.
-- Not saved by design: a carried stump, a struck area, a training session.
-- Schema v2 follows Master Guide v1.4 section 7.2.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Config = require(ReplicatedStorage.Shared.Config)
local ProfileStore = require(script.Parent.Packages.ProfileStore)
local Trove = require(script.Parent.Trove)

local Data = {}
local profiles: { [Player]: any } = {}
local troves: { [Player]: any } = {}
local releasing: { [Player]: boolean } = {}
local store: any = nil
local usingMock = false
local changed = Instance.new("BindableEvent")

function Data.newTemplate(): { [string]: any }
	local start = Config.Data.Start
	return {
		version = Config.Data.ProfileVersion,
		coins = start.coins,
		lastCreditedAt = 0,
		axeTier = start.axeTier, -- equipped axe
		ownedAxes = { [tostring(start.axeTier)] = true }, -- string keys: DataStore-safe
		speedLevel = start.speedLevel, -- one integrated hauling/speed progression (D51)
		speedBoost = { tier = 0, remaining = 0 },
		luckBoost = { tier = 0, remaining = 0 },
		purchases = {}, -- receipt IDs from the older profile-history handler
		pendingPurchases = {}, -- short-lived receipt markers; the receipt ledger is the permanent record
		stumps = {},
		seeds = {},
		specimens = {},
		plot = { expansion = 0, planted = {}, totems = {}, pedestals = {} },
		treeIndex = {},
		petIndex = {}, -- Empty until pet acquisition/state is separately approved.
		goals = {},
		season = { id = 0, points = 0 },
		queue = {},
		onboarding = { done = {} },
		stats = {},
	}
end

local migrations: { [number]: (data: any) -> () } = {}

-- Fields that game code indexes into. A wrong type here must never be silently overwritten.
local TABLE_FIELDS = {
	"treeIndex", "petIndex", "encyclopedia", "ownedAxes", "speedBoost", "luckBoost", "purchases",
	"pendingPurchases", "stumps", "seeds", "specimens", "plot", "goals", "season", "queue", "onboarding", "stats",
}

local function validateTableFields(data: any)
	for _, field in ipairs(TABLE_FIELDS) do
		local value = data[field]
		if value ~= nil and type(value) ~= "table" then
			error(("profile field %s must be a table; refusing to overwrite it"):format(field))
		end
	end
end

local function isWholeNumber(value: any, min: number, max: number): boolean
	return type(value) == "number" and value % 1 == 0 and value >= min and value <= max
end

-- v1 -> v2. Validates everything before writing anything, so a bad profile is never left half-migrated.
-- Old fields (encyclopedia, stationTier, runMultiplierLevel, sp) are kept untouched for a possible rollback.
migrations[1] = function(data: any)
	validateTableFields(data)
	local axeTier = data.axeTier
	if axeTier ~= nil and not isWholeNumber(axeTier, 1, Config.Data.MaxAxeTier) then
		error("profile field axeTier is invalid; refusing to guess axe ownership")
	end
	local stationTier = data.stationTier
	if stationTier ~= nil and not isWholeNumber(stationTier, 1, Config.Data.MaxSpeedLevel + 1) then
		error("profile field stationTier is invalid; refusing to guess the speed level")
	end

	if data.treeIndex == nil then data.treeIndex = {} end
	if data.petIndex == nil then data.petIndex = {} end
	-- Version 1 sold axes in order, so reaching a tier means owning every tier below it.
	if data.ownedAxes == nil then
		local owned: { [string]: boolean } = {}
		for tier = 1, axeTier or Config.Data.Start.axeTier do
			owned[tostring(tier)] = true
		end
		data.ownedAxes = owned
	end
	-- Old station tier 1 was the free starting station, i.e. zero upgrades bought.
	if data.speedLevel == nil then
		data.speedLevel = if stationTier ~= nil then stationTier - 1 else Config.Data.Start.speedLevel
	end
end

function Data.migrate(data: any)
	if type(data) ~= "table" then
		error("profile data must be a table")
	end
	local version = data.version
	if type(version) ~= "number" or version ~= version or version % 1 ~= 0 or version < 1 or version == math.huge then
		error("profile has a missing or invalid schema version")
	end
	if version > Config.Data.ProfileVersion then
		error(("profile version %d is newer than this server (%d)"):format(version, Config.Data.ProfileVersion))
	end
	while data.version < Config.Data.ProfileVersion do
		local step = migrations[data.version]
		if step == nil then error("missing migration from version " .. data.version) end
		step(data)
		data.version += 1
	end
	-- Also covers profiles that were already at the current version.
	validateTableFields(data)
end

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