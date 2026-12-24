--!strict
-- Player profiles on ProfileStore (session locked, versioned). Hub: Data & Remotes sections 1-2.
-- Not saved by design: a carried stump, a struck area, a training session.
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

-- The designated observer account may join a second isolated server for read-only B6.
-- It never receives a player profile, Trove, or StartSessionAsync call.
local function keepAliveStatus(batchBTest: any, userId: number): (boolean, boolean)
	local keepAliveUserId = batchBTest.KeepAliveUserId
	if keepAliveUserId == nil then
		return false, true
	end
	local observerUserId = batchBTest.ObserverUserId
	if type(keepAliveUserId) ~= "number"
		or keepAliveUserId <= 0
		or keepAliveUserId % 1 ~= 0
		or keepAliveUserId == batchBTest.OwnerUserId
		or keepAliveUserId == observerUserId then
		return false, false
	end
	return userId == keepAliveUserId, true
end

function Data.newTemplate(): { [string]: any }
	local start = Config.Data.Start
	return {
		version = Config.Data.ProfileVersion,
		coins = start.coins,
		lastCreditedAt = 0,
		axeTier = start.axeTier,
		stationTier = start.stationTier,
		runMultiplierLevel = start.runMultiplierLevel,
		sp = start.sp,
		speedBoost = { tier = 0, remaining = 0 },
		purchases = {},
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

local function validateTableField(data: any, field: string)
	local value = data[field]
	if value ~= nil and type(value) ~= "table" then
		error(("profile field %s must be a table; refusing to overwrite legacy data"):format(field))
	end
end

migrations[1] = function(data: any)
	-- Validate every field before writing anything, so a malformed legacy profile
	-- cannot be left half-migrated if the session is ended after an error.
	validateTableField(data, "treeIndex")
	validateTableField(data, "petIndex")
	validateTableField(data, "encyclopedia")

	if data.treeIndex == nil then data.treeIndex = {} end
	if data.petIndex == nil then data.petIndex = {} end
	-- Keep a legacy encyclopedia field unchanged when it exists; its persisted shape is not verified.
	-- New profiles do not create this field. A fixture-backed adapter is a separate task.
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
	-- Temporary Batch B isolation. This guard must run before Trove creation or profile-store calls.
	local batchBTest = Config.Data.BatchBTest
	if batchBTest ~= nil then
		-- Studio's isolated Mock harness may use fake players and local place metadata.
		-- Live servers never receive this exception; Studio live-store use is rejected below.
		local studioMock = RunService:IsStudio() and Config.Data.UseLiveStoreInStudio == false
		if not studioMock and (game.PlaceId ~= batchBTest.PlaceId or game.GameId ~= batchBTest.UniverseId) then
			warn("[Data] Batch B guard rejected a player outside the designated test experience.")
			if player.Parent == Players then player:Kick("This Phase 0 test server is misconfigured.") end
			return
		end
		if Config.Data.StoreName ~= batchBTest.StoreName or Config.Data.KeyPrefix ~= batchBTest.KeyPrefix then
			warn("[Data] Batch B guard rejected an unexpected DataStore namespace.")
			if player.Parent == Players then player:Kick("This Phase 0 test server is misconfigured.") end
			return
		end
		if RunService:IsStudio() and Config.Data.UseLiveStoreInStudio then
			warn("[Data] Batch B guard refuses live DataStores in Studio.")
			if player.Parent == Players then player:Kick("This Phase 0 test server is misconfigured.") end
			return
		end
		local isKeepAlive, keepAliveConfigValid = keepAliveStatus(batchBTest, player.UserId)
		if not keepAliveConfigValid then
			warn("[Data] Batch B keepalive UserId is invalid or overlaps the owner/observer.")
			if player.Parent == Players then player:Kick("This Phase 0 test server is misconfigured.") end
			return
		end
		if isKeepAlive then
			-- No-profile admission: return before Trove creation and before any ProfileStore method.
			return
		end
		local observerUserId = batchBTest.ObserverUserId
		if type(observerUserId) == "number"
			and observerUserId > 0
			and observerUserId % 1 == 0
			and observerUserId ~= batchBTest.OwnerUserId
			and player.UserId == observerUserId then
			return
		end
		if player.UserId ~= batchBTest.OwnerUserId and not studioMock then
			if player.Parent == Players then player:Kick("This Phase 0 test server is restricted to its owner.") end
			return
		end
	end
	if troves[player] ~= nil then return end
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
	-- During server shutdown, ProfileStore owns the final save/release through BindToClose.
	-- Do not race it with a Manual EndSession; ordinary departures still end their session here.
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
	-- PlayerRemoving can precede BindToClose. Yield one Heartbeat so ProfileStore can
	-- set IsClosing and take ownership of the final shutdown save when applicable.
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
	keepAliveStatus = keepAliveStatus,
	setStore = function(newStore: any)
		store = newStore
	end,
	getStore = function(): any
		return store
	end,
	getProfile = function(player: Player): any?
		return profiles[player]
	end,
	load = loadProfile,
	release = release,
	releaseAfterPlayerRemoving = releaseAfterPlayerRemoving,
	storeIsMock = function(): boolean
		return usingMock
	end,
}

return Data