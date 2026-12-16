--!strict
-- Phase 0 Batch B fake-store harness. Studio-only; never registered in Main.
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Config = require(game.ReplicatedStorage.Shared.Config)
local Data = require(game.ServerScriptService.Server.Data)

local testConfig = Config.Data.BatchBTest
assert(RunService:IsStudio(), "Harness may run only in Roblox Studio.")
assert(testConfig ~= nil, "BatchBTest config is missing.")
assert(game.PlaceId == testConfig.PlaceId, "Wrong place: refusing to run harness.")
assert(game.GameId == testConfig.UniverseId, "Wrong universe: refusing to run harness.")
assert(Config.Data.UseLiveStoreInStudio == false, "Studio live-store setting must remain false.")
assert(Data._test ~= nil, "Data test seams are unavailable.")

local OWNER_USER_ID = testConfig.OwnerUserId
local results = {}
local trackedPlayers = {}
local previousStore = Data._test.getStore()

local function expect(condition, message)
	if not condition then
		error(message or "assertion failed", 2)
	end
end

local function newSignal()
	local listeners = {}
	local signal = {}

	function signal:Connect(callback)
		local connection = { Connected = true, callback = callback }
		function connection:Disconnect()
			self.Connected = false
		end
		table.insert(listeners, connection)
		return connection
	end

	function signal:Fire(...)
		local current = table.clone(listeners)
		for _, connection in ipairs(current) do
			if connection.Connected then
				connection.callback(...)
			end
		end
	end

	function signal:CountConnected()
		local count = 0
		for _, connection in ipairs(listeners) do
			if connection.Connected then
				count += 1
			end
		end
		return count
	end

	return signal
end

local function newPlayer(userId)
	local player = {
		UserId = userId,
		Name = "FakePlayer_" .. tostring(userId),
		Parent = Players,
		kicks = {},
	}
	function player:Kick(reason)
		table.insert(self.kicks, tostring(reason))
	end
	table.insert(trackedPlayers, player)
	return player
end

local function newProfile(version)
	local profile = {
		Data = { version = version or Config.Data.ProfileVersion, stats = {} },
		OnSessionEnd = newSignal(),
		OnAfterSave = newSignal(),
		addUserIdCount = 0,
		reconcileCount = 0,
		endSessionCount = 0,
		saveBehavior = nil,
	}
	function profile:AddUserId(_userId)
		self.addUserIdCount += 1
	end
	function profile:Reconcile()
		self.reconcileCount += 1
	end
	function profile:EndSession()
		self.endSessionCount += 1
		self.OnSessionEnd:Fire()
	end
	function profile:Save()
		if self.saveBehavior ~= nil then
			return self.saveBehavior(self)
		end
	end
	return profile
end

local function newStore(handler)
	local store = { calls = 0, keys = {} }
	function store:StartSessionAsync(key, options)
		self.calls += 1
		table.insert(self.keys, key)
		if handler ~= nil then
			return handler(key, options)
		end
		return nil
	end
	return store
end

local function loadWith(player, profile, handler)
	local store = newStore(handler or function()
		return profile
	end)
	Data._test.setStore(store)
	Data._test.load(player)
	return store
end

local function runCase(name, callback)
	local ok, err = pcall(callback)
	table.insert(results, {
		id = name,
		status = if ok then "PASS" else "FAIL",
		detail = if ok then "assertions satisfied" else tostring(err),
	})
	print(("[P0-B-FAKE] %s %s%s"):format(
		if ok then "PASS" else "FAIL",
		name,
		if ok then "" else (": " .. tostring(err))
	))
end

-- H0: unauthorized player is rejected before a Trove or store request exists.
runCase("H0 owner allowlist", function()
	local player = newPlayer(42)
	local store = newStore(function() return newProfile() end)
	Data._test.setStore(store)
	Data._test.load(player)
	expect(store.calls == 0, "non-owner reached StartSessionAsync")
	expect(Data.get(player) == nil, "non-owner received profile data")
	expect(Data.trove(player) == nil, "non-owner retained a Trove")
	expect(#player.kicks == 1, "non-owner was not rejected")
end)

-- H1: successful profile load.
runCase("H1 successful load", function()
	local player = newPlayer(OWNER_USER_ID)
	local profile = newProfile()
	local store = loadWith(player, profile)
	expect(store.calls == 1, "expected one fake session request")
	expect(store.keys[1] == Config.Data.KeyPrefix .. tostring(OWNER_USER_ID), "unexpected derived key")
	expect(Data.get(player) == profile.Data, "profile data not exposed")
	expect(profile.addUserIdCount == 1, "AddUserId count mismatch")
	expect(profile.reconcileCount == 1, "Reconcile count mismatch")
	expect(#player.kicks == 0, "unexpected Kick")
	Data._test.release(player)
	expect(profile.endSessionCount == 1, "release did not end session once")
	expect(Data.trove(player) == nil, "release did not clean Trove")
end)

-- H2: nil session is handled safely.
runCase("H2 nil session", function()
	local player = newPlayer(OWNER_USER_ID)
	local store = loadWith(player, nil, function() return nil end)
	expect(store.calls == 1, "fake store was not called")
	expect(Data.get(player) == nil, "nil session created profile")
	expect(Data.trove(player) == nil, "nil session leaked Trove")
	expect(#player.kicks == 1, "nil session did not reject player")
end)

-- H3: thrown session request is contained by the Data module.
runCase("H3 thrown load", function()
	local player = newPlayer(OWNER_USER_ID)
	local store = loadWith(player, nil, function() error("fake load failure") end)
	expect(store.calls == 1, "fake store was not called")
	expect(Data.get(player) == nil, "failed session created profile")
	expect(Data.trove(player) == nil, "failed session leaked Trove")
	expect(#player.kicks == 1, "failed load did not reject player")
end)

-- H4: future profile versions fail closed.
runCase("H4 future profile version", function()
	local player = newPlayer(OWNER_USER_ID)
	local profile = newProfile(Config.Data.ProfileVersion + 1)
	loadWith(player, profile)
	expect(Data.get(player) == nil, "future profile was accepted")
	expect(profile.endSessionCount == 1, "future profile session not ended")
	expect(Data.trove(player) == nil, "future profile leaked Trove")
	expect(#player.kicks == 1, "future profile did not reject player")
end)

-- H5: missing migration fails closed.
runCase("H5 missing migration", function()
	local player = newPlayer(OWNER_USER_ID)
	local profile = newProfile(Config.Data.ProfileVersion - 1)
	loadWith(player, profile)
	expect(Data.get(player) == nil, "profile without migration was accepted")
	expect(profile.endSessionCount == 1, "unmigratable profile session not ended")
	expect(Data.trove(player) == nil, "unmigratable profile leaked Trove")
	expect(#player.kicks == 1, "unmigratable profile did not reject player")
end)

-- H6: player leaves while the fake session request is pending.
runCase("H6 leave during load", function()
	local player = newPlayer(OWNER_USER_ID)
	local profile = newProfile()
	local store = newStore(function()
		player.Parent = nil
		return profile
	end)
	Data._test.setStore(store)
	Data._test.load(player)
	expect(store.calls == 1, "fake store was not called")
	expect(profile.endSessionCount == 1, "late profile was not ended")
	expect(Data.get(player) == nil, "departed player received profile")
	expect(Data.trove(player) == nil, "departed player leaked Trove")
end)

-- H7: session loss clears profile and rejects the still-connected player.
runCase("H7 session loss", function()
	local player = newPlayer(OWNER_USER_ID)
	local profile = newProfile()
	loadWith(player, profile)
	expect(Data.get(player) == profile.Data, "precondition: profile not loaded")
	profile.OnSessionEnd:Fire()
	expect(Data.get(player) == nil, "session loss did not clear profile")
	expect(#player.kicks == 1, "session loss did not reject connected player")
	Data._test.release(player)
	expect(Data.trove(player) == nil, "session-loss cleanup retained Trove")
end)

-- H8: explicit release cleans the loaded profile and event connection.
runCase("H8 explicit release", function()
	local player = newPlayer(OWNER_USER_ID)
	local profile = newProfile()
	loadWith(player, profile)
	expect(profile.OnSessionEnd:CountConnected() == 1, "session listener not connected")
	Data._test.release(player)
	expect(profile.endSessionCount == 1, "EndSession count mismatch")
	expect(Data.get(player) == nil, "released profile still exposed")
	expect(profile.OnSessionEnd:CountConnected() == 0, "Trove did not disconnect session listener")
	expect(Data.trove(player) == nil, "release retained Trove")
	expect(#player.kicks == 0, "normal release caused Kick")
end)

-- H9: exact save predicate is confirmed by OnAfterSave.
runCase("H9 save confirmation success", function()
	local player = newPlayer(OWNER_USER_ID)
	local profile = newProfile()
	profile.Data.stats.marker = "H9"
	loadWith(player, profile)
	profile.saveBehavior = function(self)
		self.OnAfterSave:Fire(self.Data)
	end
	local confirmed = Data.saveConfirmed(player, function(saved)
		return saved.stats.marker == "H9"
	end, 1)
	expect(confirmed == true, "matching save was not confirmed")
	expect(profile.OnAfterSave:CountConnected() == 0, "save listener leaked")
	Data._test.release(player)
end)

-- H10: mismatching snapshot times out as unconfirmed.
runCase("H10 predicate mismatch", function()
	local player = newPlayer(OWNER_USER_ID)
	local profile = newProfile()
	loadWith(player, profile)
	profile.saveBehavior = function(self)
		self.OnAfterSave:Fire({ stats = { marker = "wrong" } })
	end
	local confirmed = Data.saveConfirmed(player, function(saved)
		return saved.stats.marker == "expected"
	end, 0.05)
	expect(confirmed == false, "mismatching save was confirmed")
	expect(profile.OnAfterSave:CountConnected() == 0, "save listener leaked")
	Data._test.release(player)
end)

-- H11: a throwing predicate returns false without hanging.
runCase("H11 predicate throws", function()
	local player = newPlayer(OWNER_USER_ID)
	local profile = newProfile()
	loadWith(player, profile)
	profile.saveBehavior = function(self)
		self.OnAfterSave:Fire(self.Data)
	end
	local confirmed = Data.saveConfirmed(player, function()
		error("fake predicate failure")
	end, 1)
	expect(confirmed == false, "throwing predicate was confirmed")
	expect(profile.OnAfterSave:CountConnected() == 0, "save listener leaked")
	Data._test.release(player)
end)

-- H12: a throwing Save method returns false.
runCase("H12 save throws", function()
	local player = newPlayer(OWNER_USER_ID)
	local profile = newProfile()
	loadWith(player, profile)
	profile.saveBehavior = function()
		error("fake Save failure")
	end
	local confirmed = Data.saveConfirmed(player, function() return true end, 1)
	expect(confirmed == false, "throwing Save was confirmed")
	expect(profile.OnAfterSave:CountConnected() == 0, "save listener leaked")
	Data._test.release(player)
end)

-- H13: session ending during confirmation returns false.
runCase("H13 session ends during save", function()
	local player = newPlayer(OWNER_USER_ID)
	local profile = newProfile()
	loadWith(player, profile)
	profile.saveBehavior = function(self)
		self.OnSessionEnd:Fire()
	end
	local confirmed = Data.saveConfirmed(player, function() return true end, 1)
	expect(confirmed == false, "ended session was confirmed")
	expect(Data.get(player) == nil, "session-end event did not clear profile")
	expect(profile.OnAfterSave:CountConnected() == 0, "save listener leaked")
	Data._test.release(player)
end)

-- H14: absent OnAfterSave confirmation reaches the bounded timeout.
runCase("H14 save confirmation timeout", function()
	local player = newPlayer(OWNER_USER_ID)
	local profile = newProfile()
	loadWith(player, profile)
	profile.saveBehavior = function() end
	local confirmed = Data.saveConfirmed(player, function() return true end, 0.05)
	expect(confirmed == false, "missing confirmation did not time out")
	expect(profile.OnAfterSave:CountConnected() == 0, "save listener leaked")
	Data._test.release(player)
end)

-- H15: the designated keepalive must be distinct and no-profile admission is disabled by nil.
runCase("H15 keepalive identity validation", function()
	local batch = {
		OwnerUserId = OWNER_USER_ID,
		ObserverUserId = nil,
		KeepAliveUserId = 424242,
	}
	local isKeepAlive, valid = Data._test.keepAliveStatus(batch, 424242)
	expect(valid == true and isKeepAlive == true, "designated keepalive was not recognized")
	local other, otherValid = Data._test.keepAliveStatus(batch, 424243)
	expect(otherValid == true and other == false, "an unlisted non-owner was misclassified")
	local disabled, disabledValid = Data._test.keepAliveStatus({
		OwnerUserId = OWNER_USER_ID,
		ObserverUserId = nil,
		KeepAliveUserId = nil,
	}, 424242)
	expect(disabledValid == true and disabled == false, "nil keepalive config admitted an account")
	local ownerOverlap, ownerValid = Data._test.keepAliveStatus({
		OwnerUserId = OWNER_USER_ID,
		ObserverUserId = nil,
		KeepAliveUserId = OWNER_USER_ID,
	}, OWNER_USER_ID)
	expect(ownerValid == false and ownerOverlap == false, "owner/keepalive overlap was accepted")
	local observerOverlap, observerValid = Data._test.keepAliveStatus({
		OwnerUserId = OWNER_USER_ID,
		ObserverUserId = 424242,
		KeepAliveUserId = 424242,
	}, 424242)
	expect(observerValid == false and observerOverlap == false, "observer/keepalive overlap was accepted")
	local fractional, fractionalValid = Data._test.keepAliveStatus({
		OwnerUserId = OWNER_USER_ID,
		ObserverUserId = nil,
		KeepAliveUserId = 424242.5,
	}, 424242.5)
	expect(fractionalValid == false and fractional == false, "fractional keepalive UserId was accepted")
end)

-- Defensive cleanup and restore the module's original store reference.
for _, player in ipairs(trackedPlayers) do
	pcall(Data._test.release, player)
end
Data._test.setStore(previousStore)

local passed = 0
local failed = 0
for _, result in ipairs(results) do
	if result.status == "PASS" then
		passed += 1
	else
		failed += 1
	end
end

print(("[P0-B-FAKE] SUMMARY %d/%d PASS, %d FAIL"):format(passed, #results, failed))
return {
	passed = passed,
	failed = failed,
	total = #results,
	results = results,
	storeRestored = Data._test.getStore() == previousStore,
	liveStoreInStudio = Config.Data.UseLiveStoreInStudio,
}
