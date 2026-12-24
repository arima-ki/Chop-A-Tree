--!strict
-- Data: the real Data module lifecycle driven with fake players and a fake store [MOCK], plus the real test player
-- on Studio's in-memory store [STUDIO]. None of this proves cross-server locking or DataStore persistence.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local server = script.Parent.Parent
local Data = require(server.Data)
local ProfileStore = require(server.Packages.ProfileStore)
local Config = require(ReplicatedStorage.Shared.Config)
local TestKit = require(script.Parent.TestKit)
local Fakes = require(script.Parent.Fakes)

local check, skip = TestKit.check, TestKit.skip

local function never(): boolean
	return false
end

local function settle()
	task.wait(0.1)
end

return function(ctx: { player: Player })
	local player = ctx.player

	-- 1. The real test player (Studio mock store) ----------------------------------------------------------
	local data = Data.waitFor(player)
	check("STUDIO", "profile loaded for the test player", data ~= nil and data.version == 2)
	task.wait(0.5)
	check("STUDIO", "Data.get still returns that same profile table half a second later", data ~= nil and Data.get(player) == data)
		local activeProfile = Data._test.getProfile(player)
		check("STUDIO", "Data._test.getProfile returns the active owner Profile", activeProfile ~= nil and activeProfile.Data == data)
	check("STUDIO", "this Studio run uses the in-memory mock store, never the live DataStore", Data._test.storeIsMock() == true and Config.Data.UseLiveStoreInStudio == false)
	if data then
		data.coins = 7
		check("STUDIO", "Data.saveConfirmed confirms a save of the real player's profile", Data.saveConfirmed(player, function(saved: any)
			return saved.coins == 7
		end))
		data.coins = 0
	end

	-- 2. ProfileStore.Mock round trip (existing checks, kept) --------------------------------------------------
	local testStore = ProfileStore.New("Phase0Test", Data.newTemplate()).Mock
	local p1 = testStore:StartSessionAsync("roundtrip", { Cancel = never })
	check("MOCK", "test session starts", p1 ~= nil)
	if p1 then
		p1:Reconcile()
		p1.Data.coins = 123
		table.insert(p1.Data.purchases, "P-1")
		p1:EndSession()
		local p2 = testStore:StartSessionAsync("roundtrip", { Cancel = never })
		check("MOCK", "saved data comes back after a reload", p2 ~= nil and p2.Data.coins == 123 and p2.Data.purchases[1] == "P-1")
		if p2 then
				local readOnlyView = testStore:GetAsync("roundtrip")
				check("MOCK", "ProfileStore:GetAsync reads the held profile without replacing its active session",
					readOnlyView ~= nil and readOnlyView.Session ~= nil and readOnlyView.Data.coins == 123 and p2:IsActive())
			local loadedTwice = pcall(function()
				return testStore:StartSessionAsync("roundtrip", { Cancel = never })
			end)
			check("MOCK", "a held profile cannot be loaded twice in one server", not loadedTwice)
			p2:EndSession()
		end
	end

	-- 3. Template and migration ----------------------------------------------------------------------------
	local a, b = Data.newTemplate(), Data.newTemplate()
	check("MOCK", "newTemplate returns independent tables each call", a.plot ~= b.plot and a.purchases ~= b.purchases and a.onboarding.done ~= b.onboarding.done and a.speedBoost ~= b.speedBoost and a.treeIndex ~= b.treeIndex and a.petIndex ~= b.petIndex)
	local fields = { "version", "coins", "lastCreditedAt", "axeTier", "ownedAxes", "speedLevel", "speedBoost", "luckBoost", "purchases", "pendingPurchases", "stumps", "seeds", "specimens", "plot", "treeIndex", "petIndex", "goals", "season", "queue", "onboarding", "stats" }
	local complete = true
	for _, field in ipairs(fields) do
		if a[field] == nil then
			complete = false
		end
	end
	check("MOCK", "the v2 template has all v1.4 fields and none of the superseded ones", complete and a.storage == nil and a.encyclopedia == nil and a.stationTier == nil and a.runMultiplierLevel == nil and a.sp == nil)
	check("MOCK", "starting values: axe 1 owned and equipped, no speed upgrades, coins 0", a.axeTier == 1 and a.ownedAxes["1"] == true and a.speedLevel == 0 and a.coins == 0 and a.version == 2 and a.speedBoost ~= a.luckBoost)
	check("MOCK", "migrating a current-version profile succeeds", pcall(Data.migrate, { version = 2 }))
	check("MOCK", "migrating a profile newer than this server fails", not pcall(Data.migrate, { version = 3 }))
	check("MOCK", "profile version zero fails closed", not pcall(Data.migrate, { version = 0 }))

	local legacyFixture = {
		LegacySentinel = { marker = "preserve-exactly", nested = { count = 17 } },
	}
	local legacyProfile = { version = 1, encyclopedia = Fakes.deepCopy(legacyFixture) }
	local legacyOk = pcall(Data.migrate, legacyProfile)
	check("MOCK", "v1 migration creates Tree/Pet Index tables and preserves legacy Encyclopedia records",
		legacyOk and legacyProfile.version == 2 and type(legacyProfile.treeIndex) == "table"
			and type(legacyProfile.petIndex) == "table"
			and legacyProfile.encyclopedia.LegacySentinel.marker == "preserve-exactly"
			and legacyProfile.encyclopedia.LegacySentinel.nested.count == 17)
	local migratedTreeIndex = legacyProfile.treeIndex
	local migratedPetIndex = legacyProfile.petIndex
	check("MOCK", "v2 migration is idempotent and preserves existing Index table identities",
		pcall(Data.migrate, legacyProfile) and legacyProfile.version == 2
			and legacyProfile.treeIndex == migratedTreeIndex and legacyProfile.petIndex == migratedPetIndex)

	local existingIndexes = {
		version = 1,
		treeIndex = { Mossroot = { discovered = true, firstUnlockedAt = 123 } },
		petIndex = { LegacyPet = { discovered = true } },
		encyclopedia = Fakes.deepCopy(legacyFixture),
	}
	local existingTree = existingIndexes.treeIndex
	local existingPet = existingIndexes.petIndex
	local existingOk = pcall(Data.migrate, existingIndexes)
	check("MOCK", "v1 migration never overwrites already-present Index records",
		existingOk and existingIndexes.treeIndex == existingTree and existingIndexes.petIndex == existingPet
			and existingIndexes.treeIndex.Mossroot.firstUnlockedAt == 123
			and existingIndexes.petIndex.LegacyPet.discovered == true)

	local malformed = { version = 1, petIndex = "invalid", encyclopedia = Fakes.deepCopy(legacyFixture) }
	local malformedOk = pcall(Data.migrate, malformed)
	check("MOCK", "malformed legacy schema fails closed without partial field writes",
		not malformedOk and malformed.version == 1 and malformed.treeIndex == nil
			and malformed.petIndex == "invalid"
			and malformed.encyclopedia.LegacySentinel.marker == "preserve-exactly")
	local progressed = { version = 1, axeTier = 3, stationTier = 4, runMultiplierLevel = 2, sp = 50 }
	local progressedOk = pcall(Data.migrate, progressed)
	check("MOCK", "v1 progress carries over: owned axes, speed level, and old fields kept",
		progressedOk and progressed.ownedAxes["1"] and progressed.ownedAxes["2"] and progressed.ownedAxes["3"] and progressed.ownedAxes["4"] == nil
			and progressed.speedLevel == 3 and progressed.stationTier == 4 and progressed.runMultiplierLevel == 2 and progressed.sp == 50)
	for _, bad in ipairs({ { version = 1, axeTier = 99 }, { version = 1, axeTier = "3" }, { version = 1, stationTier = 0 }, { version = 1, purchases = "x" }, { version = 1, speedBoost = 5 } }) do
		local ok = pcall(Data.migrate, bad)
		check("MOCK", "an impossible or wrongly typed old value fails closed without partial writes",
			not ok and bad.version == 1 and bad.treeIndex == nil and bad.ownedAxes == nil and bad.speedLevel == nil)
	end
	check("MOCK", "a current-version profile with a damaged table field is refused", not pcall(Data.migrate, { version = 2, pendingPurchases = "x" }))
	check("MOCK", "live servers load profiles only in the designated test place; Studio is allowed",
		Data.isPlaceAllowed(false, 122381743902063) and not Data.isPlaceAllowed(false, 99568640958553)
			and not Data.isPlaceAllowed(false, 0) and Data.isPlaceAllowed(true, 0))
	check("MOCK", "missing profile version fails closed", not pcall(Data.migrate, { encyclopedia = {} }))

	local reconcileStore = ProfileStore.New("P1A5_Migration_Mock", Data.newTemplate()).Mock
	local reconcileProfile = reconcileStore:StartSessionAsync("legacy-v1", { Cancel = never })
	check("MOCK", "ProfileStore migration fixture session starts", reconcileProfile ~= nil)
	if reconcileProfile then
		reconcileProfile.Data.version = 1
		reconcileProfile.Data.treeIndex = { Mossroot = { discovered = true, firstUnlockedAt = 123 } }
		reconcileProfile.Data.petIndex = { LegacyPet = { discovered = true } }
		reconcileProfile.Data.encyclopedia = Fakes.deepCopy(legacyFixture)
		local migratedBeforeReconcile = pcall(Data.migrate, reconcileProfile.Data)
		reconcileProfile:Reconcile()
		check("MOCK", "migration-before-Reconcile preserves legacy data and existing Index records",
			migratedBeforeReconcile and reconcileProfile.Data.version == 2
				and reconcileProfile.Data.treeIndex.Mossroot.firstUnlockedAt == 123
				and reconcileProfile.Data.petIndex.LegacyPet.discovered == true
				and reconcileProfile.Data.encyclopedia.LegacySentinel.nested.count == 17)
		reconcileProfile:EndSession()
	end

	-- 4. Lifecycle through the real Data module ------------------------------------------------------------------
	Fakes.withStore(Fakes.store("ok"), function()
		local store = Data._test.getStore()
		local fp = Fakes.player("FakeLoad")
		Data._test.load(fp)
		local loaded = Data.get(fp)
		local profile = store.lastProfile
		check("MOCK", "load registers a migrated profile for the player", loaded ~= nil and loaded.version == 2)
		check("MOCK", "load calls AddUserId and Reconcile and uses the Player_<userId> key", profile.userIds[1] == fp.UserId and profile.reconciled and store.keys[1] == Config.Data.KeyPrefix .. fp.UserId)
		check("MOCK", "load creates a trove for the player", Data.trove(fp) ~= nil)
		Data._test.load(fp)
		check("MOCK", "a duplicate load request is ignored (one session start)", store.startCalls == 1)
		Data._test.release(fp)
		check("MOCK", "release ends the session once, clears profile and trove, and does not kick", Data.get(fp) == nil and profile.endCalls == 1 and Data.trove(fp) == nil and fp.kicked == nil)
		check("MOCK", "releasing twice is safe and ends the session only once", pcall(Data._test.release, fp) and profile.endCalls == 1)
	end)

	Fakes.withStore(Fakes.store("ok"), function()
		local store = Data._test.getStore()
		local fp = Fakes.player("FakePlayerRemoving")
		Data._test.load(fp)
		local profile = store.lastProfile
		Data._test.releaseAfterPlayerRemoving(fp)
		check("MOCK", "ordinary PlayerRemoving waits one Heartbeat then ends the profile and clears Data/Trove state",
			Data.get(fp) == nil and Data.trove(fp) == nil and profile.endCalls == 1)
	end)

	Fakes.withStore(Fakes.store("ok"), function()
		local store = Data._test.getStore()
		local fp = Fakes.player("FakeShutdownRelease")
		Data._test.load(fp)
		local profile = store.lastProfile
		local releaseFinished = false
		task.spawn(function()
			Data._test.releaseAfterPlayerRemoving(fp)
			releaseFinished = true
		end)
		-- Simulate BindToClose setting IsClosing while the PlayerRemoving callback
		-- is suspended at its one-Heartbeat handoff.
		ProfileStore.IsClosing = true
		local deadline = os.clock() + 1
		while not releaseFinished and os.clock() < deadline do
			task.wait(0.05)
		end
		local clearedWithoutManualEnd = releaseFinished
			and Data.get(fp) == nil
			and Data.trove(fp) == nil
			and profile.endCalls == 0
		ProfileStore.IsClosing = false
		check("MOCK", "shutdown begins during PlayerRemoving Heartbeat handoff; Data/Trove clear without Manual EndSession",
			clearedWithoutManualEnd)
		if profile and profile.endCalls == 0 then profile:EndSession() end -- clean the isolated mock fixture
	end)

	Fakes.withStore(Fakes.store("legacyV1"), function()
		local store = Data._test.getStore()
		local fp = Fakes.player("FakeLegacyV1")
		Data._test.load(fp)
		local loaded = Data.get(fp)
		local profile = store.lastProfile
		check("MOCK", "load migrates v1 profile before Reconcile and preserves legacy data",
			loaded ~= nil and loaded.version == 2 and type(loaded.treeIndex) == "table"
				and type(loaded.petIndex) == "table"
				and loaded.encyclopedia.LegacySentinel.nested.count == 17
				and profile.reconcileSnapshot.version == 2)
		Data._test.release(fp)
	end)

		Fakes.withStore(Fakes.store("missingVersion"), function()
		local store = Data._test.getStore()
		local fp = Fakes.player("FakeMissingVersion")
		Data._test.load(fp)
		task.wait(0.1)
		check("MOCK", "load refuses a profile with no version before Reconcile can mask it",
			store.lastProfile.endCalls == 1 and fp.kicked ~= nil and Data.get(fp) == nil)
	end)

		Fakes.withStore(Fakes.store("nil"), function()
		local fp = Fakes.player("FakeNilLoad")
		Data._test.load(fp)
		settle()
		check("MOCK", "a load that returns no profile kicks the player and leaves no state", fp.kicked ~= nil and fp.kicked:find("Could not load", 1, true) ~= nil and Data.get(fp) == nil and Data.trove(fp) == nil)
	end)
	Fakes.withStore(Fakes.store("error"), function()
		local fp = Fakes.player("FakeErrorLoad")
		Data._test.load(fp)
		settle()
		check("MOCK", "a store that throws kicks the player and leaves no state", fp.kicked ~= nil and Data.get(fp) == nil and Data.trove(fp) == nil)
	end)
	Fakes.withStore(Fakes.store("badVersion"), function()
		local store = Data._test.getStore()
		local fp = Fakes.player("FakeNewer")
		Data._test.load(fp)
		settle()
		check("MOCK", "a profile newer than this server is refused: session ended, player kicked, no state", store.lastProfile.endCalls == 1 and fp.kicked ~= nil and Data.get(fp) == nil and Data.trove(fp) == nil)
	end)
	Fakes.withStore(Fakes.store("oldVersion"), function()
		local store = Data._test.getStore()
		local fp = Fakes.player("FakeNoMigration")
		Data._test.load(fp)
		settle()
		check("MOCK", "a version-zero profile is refused the same way", store.lastProfile.endCalls == 1 and fp.kicked ~= nil and Data.get(fp) == nil)
	end)

	-- 5. Players leaving while a profile loads ---------------------------------------------------------------------
	Fakes.withStore(Fakes.store("wait"), function()
		local store = Data._test.getStore()
		local fp = Fakes.player("FakeLeaveWaiting")
		task.spawn(Data._test.load, fp)
		task.wait(0.1)
		check("MOCK", "while waiting on the session lock the player holds a trove", Data.trove(fp) ~= nil)
		local waited: any = "pending"
		task.spawn(function()
			waited = Data.waitFor(fp)
		end)
		fp.Parent = nil
		Data._test.release(fp) -- what PlayerRemoving does
		task.wait(0.15)
		check("MOCK", "waitFor returns nil when the player leaves before the profile loads", waited == nil)
		check("MOCK", "leaving while waiting for the lock leaves no profile, trove or kick", Data.get(fp) == nil and Data.trove(fp) == nil and fp.kicked == nil and store.startCalls == 1)
	end)
	Fakes.withStore(Fakes.store("slowOk"), function()
		local store = Data._test.getStore()
		local fp = Fakes.player("FakeLeaveAfterLoad")
		task.spawn(Data._test.load, fp)
		task.wait(0.03)
		fp.Parent = nil
		Data._test.release(fp)
		task.wait(0.2)
		check("MOCK", "a profile that arrives after the player left is ended and never registered", store.lastProfile ~= nil and store.lastProfile.endCalls == 1 and Data.get(fp) == nil and Data.trove(fp) == nil)
	end)
	Fakes.withStore(Fakes.store("slowOk"), function()
		local fp = Fakes.player("FakeWaitFor")
		local got: any = nil
		task.spawn(function()
			got = Data.waitFor(fp)
		end)
		task.spawn(Data._test.load, fp)
		task.wait(0.3)
		check("MOCK", "waitFor returns the profile data once it loads", got ~= nil and got == Data.get(fp))
		Data._test.release(fp)
	end)

	-- 6. Session ending ------------------------------------------------------------------------------------------
	Fakes.withStore(Fakes.store("ok"), function()
		local store = Data._test.getStore()
		local fp = Fakes.player("FakeLostSession")
		Data._test.load(fp)
		store.lastProfile:LoseSession()
		settle()
		check("MOCK", "a lost session removes the profile and kicks the player", Data.get(fp) == nil and fp.kicked ~= nil and fp.kicked:find("session ended", 1, true) ~= nil)
		check("MOCK", "and the player's trove is cleaned once they are gone", Data.trove(fp) == nil)
	end)

	-- 7. saveConfirmed -------------------------------------------------------------------------------------------
	Fakes.withStore(Fakes.store("ok"), function()
		local store = Data._test.getStore()
		local fp = Fakes.player("FakeSave")
		Data._test.load(fp)
		local profile = store.lastProfile
		check("MOCK", "saveConfirmed is true when the saved snapshot satisfies the check", Data.saveConfirmed(fp, function(saved: any)
			return saved.version == 2
		end, 1))
		profile.Data.coins = 5
		profile.saveMode = "stale"
		check("MOCK", "an old snapshot is reported first, the fresh one second: confirmed on the fresh one", Data.saveConfirmed(fp, function(saved: any)
			return saved.coins == 5
		end, 1))

		-- A Profile:Save exception must return false and still execute the normal listener/event cleanup.
		local originalSave = profile.Save
		profile.Save = function()
			error("save boom (expected in this test)")
		end
		local saveCallOk, saveResult = pcall(Data.saveConfirmed, fp, function()
			return true
		end, 1)
		check("MOCK", "a throwing Profile:Save returns false without escaping", saveCallOk and saveResult == false)
		profile.Save = originalSave
		profile.saveMode = "ok" -- reset the previous stale-mode delayed callback before the next assertion
		check("MOCK", "saveConfirmed still works after a throwing Profile:Save", Data.saveConfirmed(fp, function(saved: any)
			return saved.version == 2
		end, 1))

		profile.saveMode = "never"
		local t0 = os.clock()
		local noReport = Data.saveConfirmed(fp, function()
			return true
		end, 0.3)
		local waited = os.clock() - t0
		check("MOCK", "a save that never reports returns false after the timeout", noReport == false and waited >= 0.25 and waited < 0.8, ("returned %s after %.2fs"):format(tostring(noReport), waited))
		profile.saveMode = "ok"
		t0 = os.clock()
		local threw = Data.saveConfirmed(fp, function()
			error("check bug (expected in this test)")
		end, 1.5)
		waited = os.clock() - t0
		check("MOCK", "a throwing check fails fast instead of waiting for the timeout", threw == false and waited < 0.5, ("returned %s after %.2fs"):format(tostring(threw), waited))
		profile.saveMode = "never"
		task.delay(0.1, function()
			profile:LoseSession()
		end)
		t0 = os.clock()
		local lost = Data.saveConfirmed(fp, function()
			return true
		end, 1.5)
		waited = os.clock() - t0
		check("MOCK", "a session that ends while waiting returns false promptly", lost == false and waited < 0.6, ("returned %s after %.2fs"):format(tostring(lost), waited))
		settle()
		check("MOCK", "saveConfirmed is false at once for a player without a profile", Data.saveConfirmed(Fakes.player("FakeNoProfile"), function()
			return true
		end, 1) == false)
	end)

	skip("LIVE-ONLY", "a second server cannot load a held profile (cross-server session lock)", "needs two live servers on a published place; Studio shares one process and the mock store")
	skip("LIVE-ONLY", "profile persistence across real server restarts", "the mock store is in memory; needs the live DataStore, which these tests must never touch")
	skip("LIVE-ONLY", "real DataStore failures, throttling and save retries", "only fake stores can simulate them here; the real behaviour belongs to ProfileStore and needs a live test")
	skip("LIVE-ONLY", "session end on server shutdown (ProfileStore.IsClosing)", "IsClosing is set only by BindToClose when a live server closes")
end