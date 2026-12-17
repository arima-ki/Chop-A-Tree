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

-- The designated keepalive (when explicitly configured) keeps only the isolated
-- test server alive. It never receives a profile, Trove, or ProfileStore call.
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
		purchases = {}, -- Legacy receipt IDs retained for backward compatibility.
		pendingPurchases = {}, -- Temporary receipt transaction markers; durable completion lives in the receipt ledger.
		stumps = {},
		seeds = {},
		specimens = {},
		plot = { expansion = 0, planted = {}, totems = {}, pedestals = {} },
		encyclopedia = {},
		goals = {},
		season = { id = 0, points = 0 },
		queue = {},
		onboarding = { done = {} },
		stats = {},
	}
end

local migrations: { [number]: (data: any) -> () } = {}

function Data.migrate(data: any)
	if data.version > Config.Data.ProfileVersion then
		error(("profile version %d is newer than this server (%d)"):format(data.version, Config.Data.ProfileVersion))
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
	-- Temporary Batch B isolation. This is disabled when Config.Data.BatchBTest is absent.
	local batchBTest = Config.Data.BatchBTest
	if batchBTest ~= nil then
		if game.PlaceId ~= batchBTest.PlaceId or game.GameId ~= batchBTest.UniverseId then
			warn("[Data] Batch B owner gate refused to load outside the designated test experience.")
			if player.Parent == Players then
				player:Kick("This Phase 0 test server is misconfigured.")
			end
			return
		end
		if Config.Data.StoreName ~= batchBTest.StoreName or Config.Data.KeyPrefix ~= batchBTest.KeyPrefix then
			warn("[Data] Batch B owner gate refused to load with an unexpected DataStore namespace.")
			if player.Parent == Players then
				player:Kick("This Phase 0 test server is misconfigured.")
			end
			return
		end
		if RunService:IsStudio() and Config.Data.UseLiveStoreInStudio then
			warn("[Data] Batch B harness refuses live DataStores in Studio.")
			if player.Parent == Players then
				player:Kick("This Phase 0 test server is misconfigured.")
			end
			return
		end
		local isKeepAlive, keepAliveConfigValid = keepAliveStatus(batchBTest, player.UserId)
		if not keepAliveConfigValid then
			warn("[Data] Batch B keepalive UserId is invalid or overlaps the owner/observer.")
			if player.Parent == Players then
				player:Kick("This Phase 0 test server is misconfigured.")
			end
			return
		end
		if isKeepAlive then
			-- Explicit no-profile admission for server lifetime only. This returns
			-- before Trove creation and before any ProfileStore method is called.
			return
		end
		local observerUserId = batchBTest.ObserverUserId
		if type(observerUserId) == "number"
			and observerUserId > 0
			and observerUserId % 1 == 0
			and observerUserId ~= batchBTest.OwnerUserId
			and player.UserId == observerUserId then
			-- B6 observer is admitted only to keep Server B alive; no Trove or profile-store call.
			return
		end
		if player.UserId ~= batchBTest.OwnerUserId then
			if player.Parent == Players then
				player:Kick("This Phase 0 test server is restricted to its owner.")
			end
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
	profile:Reconcile()
	local migrated, err = pcall(Data.migrate, profile.Data)
	if not migrated then
		warn(("[Data] migration failed for %s: %s"):format(player.Name, tostring(err)))
		profile:EndSession()
		troves[player] = nil
		trove:Clean()
		player:Kick("Your data could not be loaded. Please rejoin later.")
		return
	end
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
	if profile ~= nil then profile:EndSession() end
	local trove = troves[player]
	troves[player] = nil
	if trove ~= nil then trove:Clean() end
	releasing[player] = nil
	changed:Fire()
end

local function releaseProfile(player: Player)
	if typeof(player) ~= "Instance" or not player:IsA("Player") then return end
	release(player)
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
	load = loadProfile,
	release = release,
	storeIsMock = function(): boolean
		return usingMock
	end,
}

return Data