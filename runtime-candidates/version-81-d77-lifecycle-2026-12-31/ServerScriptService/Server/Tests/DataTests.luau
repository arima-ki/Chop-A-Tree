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
	check("STUDIO", "profile loaded for the test player", data ~= nil and data.version == 3)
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
	check("MOCK", "new profiles contain no rejected pedestal state", a.plot.pedestals == nil and b.plot.pedestals == nil)
	local fields = { "version", "coins", "lastCreditedAt", "axeTier", "ownedAxes", "speedLevel", "sp", "speedBoost", "luckBoost", "purchases", "pendingPurchases", "stumps", "seeds", "specimens", "plot", "treeIndex", "petIndex", "goals", "season", "queue", "onboarding", "stats", "wateringPot" }
	local complete = true
	for _, field in ipairs(fields) do
		if a[field] == nil then
			complete = false
		end
	end
	check("MOCK", "the v3 template has all v1.4 fields and the permanent Watering Pot entitlement", complete and a.storage == nil and a.encyclopedia == nil and a.stationTier == nil and a.runMultiplierLevel == nil and a.sp == 0)
	check("MOCK", "starting values: axe 1 owned and equipped, no speed upgrades, coins 0", a.axeTier == 1 and a.ownedAxes["1"] == true and a.speedLevel == 0 and a.coins == 0 and a.version == 3 and a.speedBoost ~= a.luckBoost)
	check("MOCK", "migrating a current-version profile succeeds", pcall(Data.migrate, Data.newTemplate()))
	check("MOCK", "migrating a profile newer than this server fails", not pcall(Data.migrate, { version = 4 }))
	check("MOCK", "profile version zero fails closed", not pcall(Data.migrate, { version = 0 }))

	local invalidReturner = Data.newTemplate()
	table.insert(invalidReturner.specimens, { id = "invalid-returner", qualifyingReturnerUserId = "not-a-user-id" })
	local invalidReturnerOk = pcall(Data.migrate, invalidReturner)
	check("MOCK", "provenance UserIds must be positive whole numbers",
		not invalidReturnerOk and invalidReturner.version == 3 and #invalidReturner.specimens == 1)

	local legacyV2 = Data.newTemplate()
	legacyV2.version = 2
	legacyV2.wateringPot = nil
	legacyV2.plot.planted = {{
		id = "legacy-v2-tree",
		speciesName = "Moss Oak",
		rarity = "Common",
		biomeTier = 1,
		size = "Large",
		sizeMultiplier = 2.5,
		mutations = { "Gilded" },
		position = { x = 1, y = 2, z = 3 },
		yawDegrees = 45,
		plantedAt = 1234,
		plotId = "Plot_01",
		sourceTreeId = "original-provenance",
		qualifyingReturnerUserId = 12345,
	}}
	local v2MigrationOk = pcall(Data.migrate, legacyV2)
	local migratedTree = legacyV2.plot.planted[1]
	local migratedTreeRef = migratedTree
	local repeatedV2Migration = pcall(Data.migrate, legacyV2)
	check("MOCK", "v2 migration preserves legacy tree identity, size, mutations and provenance as Growing",
		v2MigrationOk and legacyV2.version == 3 and legacyV2.wateringPot == true
			and migratedTree.Stage == "Growing" and migratedTree.GrowingStartedAtUnix == 1234
			and migratedTree.id == "legacy-v2-tree" and migratedTree.size == "Large"
			and migratedTree.sizeMultiplier == 2.5 and migratedTree.mutations[1] == "Gilded"
			and migratedTree.sourceTreeId == "original-provenance"
			and migratedTree.qualifyingReturnerUserId == 12345
			and migratedTree.position.x == 1 and migratedTree.yawDegrees == 45)
	check("MOCK", "v3 migration is idempotent and preserves record identity after first migration",
		repeatedV2Migration and legacyV2.version == 3 and legacyV2.plot.planted[1] == migratedTreeRef)

	local legacyFixture = {
		LegacySentinel = { marker = "preserve-exactly", nested = { count = 17 } },
	}
	local legacyProfile = Fakes.v1Profile({ encyclopedia = Fakes.deepCopy(legacyFixture) })
	local legacyOk = pcall(Data.migrate, legacyProfile)
	check("MOCK", "v1 migration creates Tree/Pet Index tables and preserves legacy Encyclopedia records",
		legacyOk and legacyProfile.version == 3 and type(legacyProfile.treeIndex) == "table"
			and type(legacyProfile.petIndex) == "table"
			and legacyProfile.encyclopedia.LegacySentinel.marker == "preserve-exactly"
			and legacyProfile.encyclopedia.LegacySentinel.nested.count == 17)
	local migratedTreeIndex = legacyProfile.treeIndex
	local migratedPetIndex = legacyProfile.petIndex
	check("MOCK", "v2 migration is idempotent and preserves existing Index table identities",
		pcall(Data.migrate, legacyProfile) and legacyProfile.version == 3
			and legacyProfile.treeIndex == migratedTreeIndex and legacyProfile.petIndex == migratedPetIndex)

	local existingIndexes = Fakes.v1Profile({
		treeIndex = { Mossroot = { discovered = true, firstUnlockedAt = 123 } },
		petIndex = { LegacyPet = { discovered = true } },
		encyclopedia = Fakes.deepCopy(legacyFixture),
	})
	local existingTree = existingIndexes.treeIndex
	local existingPet = existingIndexes.petIndex
	local existingOk = pcall(Data.migrate, existingIndexes)
	check("MOCK", "v1 migration never overwrites already-present Index records",
		existingOk and existingIndexes.treeIndex == existingTree and existingIndexes.petIndex == existingPet
			and existingIndexes.treeIndex.Mossroot.firstUnlockedAt == 123
			and existingIndexes.petIndex.LegacyPet.discovered == true)

	local malformed = Fakes.v1Profile({ petIndex = "invalid", encyclopedia = Fakes.deepCopy(legacyFixture) })
	local malformedOk = pcall(Data.migrate, malformed)
	check("MOCK", "malformed legacy schema fails closed without partial field writes",
		not malformedOk and malformed.version == 1 and malformed.treeIndex == nil
			and malformed.petIndex == "invalid"
			and malformed.encyclopedia.LegacySentinel.marker == "preserve-exactly")
	local progressed = Fakes.v1Profile({ axeTier = 3, stationTier = 4, runMultiplierLevel = 2, sp = 50 })
	local progressedOk = pcall(Data.migrate, progressed)
	check("MOCK", "v1 progress carries over: owned axes, rate-preserving speed level, and old fields kept",
		progressedOk and progressed.ownedAxes["1"] and progressed.ownedAxes["2"] and progressed.ownedAxes["3"] and progressed.ownedAxes["4"] == nil
			and progressed.speedLevel == 4 and progressed.stationTier == 4 and progressed.runMultiplierLevel == 2 and progressed.sp == 50)
	for _, override in ipairs({ { axeTier = 99 }, { axeTier = "3" }, { stationTier = 0 }, { purchases = "x" }, { speedBoost = 5 } }) do
		local bad = Fakes.v1Profile(override)
		local ok = pcall(Data.migrate, bad)
		check("MOCK", "an impossible or wrongly typed old value fails closed without partial writes",
			not ok and bad.version == 1 and bad.treeIndex == nil and bad.ownedAxes == nil and bad.speedLevel == nil)
	end
	local badMarkers = Data.newTemplate()
	badMarkers.pendingPurchases = "x"
	local markersOk, markersErr = pcall(Data.migrate, badMarkers)
	check("MOCK", "a current-version profile with a damaged table field is refused for that field",
		not markersOk and string.find(tostring(markersErr), "pendingPurchases", 1, true) ~= nil)
	check("MOCK", "live servers load profiles only in the designated test place; Studio is allowed",
		Data.isPlaceAllowed(false, 122381743902063) and not Data.isPlaceAllowed(false, 99568640958553)
			and not Data.isPlaceAllowed(false, 0) and Data.isPlaceAllowed(true, 0))
	check("MOCK", "missing profile version fails closed", not pcall(Data.migrate, { encyclopedia = {} }))

	local reconcileStore = ProfileStore.New("P1A5_Migration_Mock", Data.newTemplate()).Mock
	local reconcileProfile = reconcileStore:StartSessionAsync("legacy-v1", { Cancel = never })
	check("MOCK", "ProfileStore migration fixture session starts", reconcileProfile ~= nil)
	if reconcileProfile then
		reconcileProfile.Data.version = 1
		reconcileProfile.Data.stationTier = 1
		reconcileProfile.Data.runMultiplierLevel = 0
		reconcileProfile.Data.ownedAxes = nil
		reconcileProfile.Data.speedLevel = nil
		reconcileProfile.Data.treeIndex = { Mossroot = { discovered = true, firstUnlockedAt = 123 } }
		reconcileProfile.Data.petIndex = { LegacyPet = { discovered = true } }
		reconcileProfile.Data.encyclopedia = Fakes.deepCopy(legacyFixture)
		local migratedBeforeReconcile = pcall(Data.migrate, reconcileProfile.Data)
		reconcileProfile:Reconcile()
		check("MOCK", "migration-before-Reconcile preserves legacy data and existing Index records",
			migratedBeforeReconcile and reconcileProfile.Data.version == 3
				and reconcileProfile.Data.treeIndex.Mossroot.firstUnlockedAt == 123
				and reconcileProfile.Data.petIndex.LegacyPet.discovered == true
				and reconcileProfile.Data.encyclopedia.LegacySentinel.nested.count == 17)
		reconcileProfile:EndSession()
	end

	-- 3b. Legacy conversion, validation and recovery (2026-12-24) ------------------------------------------------
	local function deepEqual(x: any, y: any): boolean
		if type(x) ~= "table" or type(y) ~= "table" then
			return x == y or (x ~= x and y ~= y)
		end
		for k, v in pairs(x) do
			if not deepEqual(v, y[k]) then
				return false
			end
		end
		for k in pairs(y) do
			if x[k] == nil then
				return false
			end
		end
		return true
	end
	local function rejectedUntouched(profile: any): boolean
		local before = Fakes.deepCopy(profile)
		local ok = pcall(Data.migrate, profile)
		return not ok and deepEqual(profile, before)
	end

	-- Every old (station, Run Multiplier) pair must retain or improve its previous SP/haul rate.
	local formulaOk, monotonic = true, true
	local levels: { [string]: number } = {}
	local legacy = Config.Data.Legacy
	local currentLevels = Config.Hauling.Levels
	for station = 1, legacy.MaxStationTier do
		for multiplier = 0, legacy.MaxRunMultiplierLevel do
			local old = Fakes.v1Profile({ stationTier = station, runMultiplierLevel = multiplier, sp = 1234.5, coins = 99 })
			local ok = pcall(Data.migrate, old)
			local level = old.speedLevel
			levels[station .. "," .. multiplier] = level
			local oldOutput = legacy.StationSPPerHaul[station] * legacy.RunMultiplierByLevel[multiplier + 1]
			local newOutput = currentLevels[level + 1] and currentLevels[level + 1].spPerHaul or -1
			local previousOutput = if level > 0 then currentLevels[level].spPerHaul else -1
			formulaOk = formulaOk and ok and level >= 0 and level <= Config.Data.MaxSpeedLevel
				and newOutput >= oldOutput and previousOutput < oldOutput
				and old.sp == 1234.5 and old.coins == 99 and old.stationTier == station and old.runMultiplierLevel == multiplier
			monotonic = monotonic and (station == 1 or level >= levels[(station - 1) .. "," .. multiplier])
				and (multiplier == 0 or level >= levels[station .. "," .. (multiplier - 1)])
		end
	end
	check("MOCK", "all 45 legacy combinations map to the lowest new level that preserves SP per haul, keeping sp, coins and old fields", formulaOk)
	check("MOCK", "more legacy upgrades never map to a lower new level", monotonic)
	check("MOCK", "rate-preservation examples: new player 0, Wooden x1.25 is 1, Iron x1 is 2, Wooden x6 is 3, max legacy output is 6",
		levels["1,0"] == 0 and levels["1,1"] == 1 and levels["2,0"] == 2 and levels["1,8"] == 3 and levels["5,8"] == 6)

	local nanValue, infValue = 0 / 0, math.huge
	local boundaries = {
		{ field = "stationTier", bad = { -1, 0, 6, 7, 1.5, "3", nanValue, infValue }, good = { 1, 5 } },
		{ field = "runMultiplierLevel", bad = { -1, 9, 2.5, "1", nanValue, infValue }, good = { 0, 8 } },
		{ field = "axeTier", bad = { -1, 0, 7, 2.5, "3", nanValue }, good = { 1, 6 } },
		{ field = "sp", bad = { -1, "5", nanValue, infValue }, good = { 0, 1e12 } },
		{ field = "coins", bad = { -1, 9.1e15, "5", nanValue, infValue }, good = { 0, 9e15 } },
	}
	for _, case in ipairs(boundaries) do
		local ok = true
		for _, value in ipairs(case.bad) do
			ok = ok and rejectedUntouched(Fakes.v1Profile({ [case.field] = value }))
		end
		for _, value in ipairs(case.good) do
			ok = ok and pcall(Data.migrate, Fakes.v1Profile({ [case.field] = value }))
		end
		check("MOCK", "version 1 " .. case.field .. ": negative, out-of-range and wrong-type values are rejected untouched, limits accepted", ok)
	end
	local missingOk = true
	for _, field in ipairs({ "coins", "axeTier", "stationTier", "runMultiplierLevel", "sp" }) do
		missingOk = missingOk and rejectedUntouched(Fakes.v1Profile(nil, field))
	end
	check("MOCK", "a version 1 profile missing progress is rejected, never filled with defaults", missingOk)

	local axes = Fakes.v1Profile({ axeTier = 6 })
	Data.migrate(axes)
	local axeCount = 0
	for _ in pairs(axes.ownedAxes) do
		axeCount += 1
	end
	check("MOCK", "old axe tier 6 means axes 1 to 6 owned, tier 6 equipped", axeCount == 6 and axes.axeTier == 6)

	-- Version 2 profiles are validated on every load.
	local damage: { { name: string, apply: (p: any) -> () } } = {
		{ name = "coins missing", apply = function(p) p.coins = nil end },
		{ name = "coins negative", apply = function(p) p.coins = -1 end },
		{ name = "coins NaN", apply = function(p) p.coins = nanValue end },
		{ name = "coins over cap", apply = function(p) p.coins = 9.1e15 end },
		{ name = "axe not owned", apply = function(p) p.axeTier = 3 end },
		{ name = "starter axe removed", apply = function(p) p.ownedAxes = { ["2"] = true }; p.axeTier = 2 end },
		{ name = "unknown axe", apply = function(p) p.ownedAxes["9"] = true end },
		{ name = "axe key alias", apply = function(p) p.ownedAxes["01"] = true end },
		{ name = "ownership not true", apply = function(p) p.ownedAxes["2"] = 1 end },
		{ name = "speed level 7", apply = function(p) p.speedLevel = 7 end },
		{ name = "speed level missing", apply = function(p) p.speedLevel = nil end },
		{ name = "speed boost tier", apply = function(p) p.speedBoost.tier = 99 end },
		{ name = "luck boost time", apply = function(p) p.luckBoost.remaining = -5 end },
		{ name = "purchase id", apply = function(p) p.purchases = { 7 } end },
		{ name = "purchase list shape", apply = function(p) p.purchases = { a = "x" } end },
		{ name = "pending marker", apply = function(p) p.pendingPurchases = { x = 1 } end },
		{ name = "stump count", apply = function(p) p.stumps = { oak = -1 } end },
		{ name = "seed count", apply = function(p) p.seeds = { oak = 1.5 } end },
		{ name = "specimen not a record", apply = function(p) p.specimens = { "x" } end },
		{ name = "duplicate specimen id", apply = function(p) p.specimens = { { id = "A" }, { id = "A" } } end },
		{ name = "duplicate planted id", apply = function(p) p.plot.planted = { { id = "B" }, { id = "B" } } end },
		{ name = "plot expansion 11", apply = function(p) p.plot.expansion = 11 end },
		{ name = "inventory missing", apply = function(p) p.specimens = nil end },
		{ name = "tree index entry", apply = function(p) p.treeIndex = { Oak = true } end },
		{ name = "speed boost missing", apply = function(p) p.speedBoost = nil end },
		{ name = "boost time missing", apply = function(p) p.luckBoost.remaining = nil end },
		{ name = "plot emptied", apply = function(p) p.plot = {} end },
		{ name = "planted trees missing", apply = function(p) p.plot.planted = nil end },
		{ name = "pet index missing", apply = function(p) p.petIndex = nil end },
		{ name = "purchase markers missing", apply = function(p) p.pendingPurchases = nil end },
		{ name = "season points missing", apply = function(p) p.season.points = nil end },
		{ name = "onboarding steps missing", apply = function(p) p.onboarding.done = nil end },
		{ name = "season points", apply = function(p) p.season.points = -1 end },
		{ name = "nested Instance in an open record", apply = function(p) p.plot.totems = { Tier1 = Instance.new("Folder") } end },
		{ name = "nested function in an open record", apply = function(p) p.goals = { daily = { claim = function() end } } end },
		{ name = "non-finite nested number", apply = function(p) p.queue = { { progress = math.huge } } end },
		{ name = "mixed array and dictionary", apply = function(p) p.queue = { "first", named = "second" } end },
		{ name = "sparse numeric array", apply = function(p) p.queue = { [1] = "first", [3] = "third" } end },
		{ name = "unsupported table key type", apply = function(p) p.stats = { [false] = "invalid" } end },
		{ name = "invalid UTF-8 nested string", apply = function(p) p.petIndex = { [string.char(255)] = {} } end },
	}
	local accepted: { string } = {}
	for _, case in ipairs(damage) do
		local profile = Data.newTemplate()
		case.apply(profile)
		if not rejectedUntouched(profile) then
			table.insert(accepted, case.name)
		end
	end
	check("MOCK", #damage .. " kinds of damaged version 2 profile are all rejected and left untouched", #accepted == 0, table.concat(accepted, ", "))

	local cyclic: any = Data.newTemplate()
	cyclic.stats.self = cyclic.stats
	local cyclicOk, cyclicErr = pcall(Data.migrate, cyclic)
	check("MOCK", "cyclic nested tables are rejected without changing the profile", not cyclicOk and cyclic.stats.self == cyclic.stats and cyclic.version == 3 and string.find(tostring(cyclicErr), "cyclic table reference", 1, true) ~= nil)
	cyclic.stats.self = nil

	local healthy: any = Data.newTemplate()
	healthy.coins, healthy.axeTier, healthy.speedLevel = 9e15, 5, 6
	healthy.ownedAxes = { ["1"] = true, ["5"] = true } -- v1.4 has no buy-in-order rule
	healthy.specimens = { { id = "A" }, { id = "B" } }
	healthy.plot.totems = { Tier1 = { active = true, count = 1 } }
	healthy.queue = { { seed = "Moss Oak", count = 1 } }
	healthy.unknownFutureField = { anything = true }
	local previousCandidate: any = Data.newTemplate()
	previousCandidate.sp = nil -- saved by the 2026-12-23 candidate, which had no sp field
	check("MOCK", "valid limit values, skipped axes, unknown extra fields and 2026-12-23 profiles still load",
		pcall(Data.migrate, healthy) and pcall(Data.migrate, previousCandidate) and healthy.unknownFutureField.anything == true)

	-- Old saves that predate newer fields (no luckBoost, treeIndex, pendingPurchases; a smaller plot table).
	local early = Fakes.v1Profile({ plot = { expansion = 3 }, coins = 77 })
	local earlyOk, earlyErr = pcall(Data.migrate, early)
	check("MOCK", "an old save without the newer fields converts, keeping what it had",
		earlyOk and early.version == 3 and early.coins == 77 and early.plot.expansion == 3
			and type(early.plot.planted) == "table" and early.luckBoost.tier == 0 and type(early.pendingPurchases) == "table",
		tostring(earlyErr))

	-- A server that dies after converting but before saving simply converts again, with the same result.
	local stored = Fakes.v1Profile({ axeTier = 4, stationTier = 3, runMultiplierLevel = 5, sp = 800, coins = 1234 })
	local firstTry, secondTry = Fakes.deepCopy(stored), Fakes.deepCopy(stored)
	Data.migrate(firstTry)
	Data.migrate(secondTry)
	local snapshot = Fakes.deepCopy(firstTry)
	Data.migrate(firstTry)
	Data.migrate(firstTry)
	check("MOCK", "conversion is deterministic and repeating it changes nothing",
		deepEqual(firstTry, secondTry) and deepEqual(firstTry, snapshot) and firstTry.speedLevel == 4)

	-- Stored version 1 data, through ProfileStore.Mock and the real Data module, including a rejoin.
	local rejoinStore = ProfileStore.New("Phase0_Migration_Rejoin", Data.newTemplate()).Mock
	local function seed(userId: number, contents: any)
		local session = rejoinStore:StartSessionAsync(Config.Data.KeyPrefix .. userId, { Cancel = never })
		table.clear(session.Data)
		for k, v in pairs(contents) do
			session.Data[k] = v
		end
		session:EndSession()
		task.wait(0.5)
	end
	Fakes.withStore(rejoinStore, function()
		local first = Fakes.player("FakeRejoin")
		seed(first.UserId, stored)
		Data._test.load(first)
		local loaded = Fakes.deepCopy(Data.get(first))
		Data._test.release(first)
		task.wait(0.5)
		local saved = rejoinStore:GetAsync(Config.Data.KeyPrefix .. first.UserId)
		check("MOCK", "the converted save is what got stored when the player left (ProfileStore.Mock)",
			saved ~= nil and saved.Data.version == 3 and saved.Data.speedLevel == 4 and saved.Data.coins == 1234)
		local again = Fakes.player("FakeRejoin")
		again.UserId = first.UserId
		Data._test.load(again)
		check("MOCK", "old save converts on join and is identical after leaving and rejoining (ProfileStore.Mock)",
			loaded ~= nil and loaded.version == 3 and loaded.speedLevel == 4 and loaded.coins == 1234 and deepEqual(loaded, Data.get(again)))
		Data._test.release(again)
		task.wait(0.5)

		local broken = Fakes.player("FakeDamagedSave")
		seed(broken.UserId, Fakes.v1Profile({ stationTier = 9, coins = 500 }))
		Data._test.load(broken)
		task.wait(0.5)
		local view = rejoinStore:GetAsync(Config.Data.KeyPrefix .. broken.UserId)
		check("MOCK", "a damaged old save kicks the player and the stored data is left as it was",
			broken.kicked ~= nil and Data.get(broken) == nil and view ~= nil and view.Data.version == 1
				and view.Data.stationTier == 9 and view.Data.coins == 500 and view.Data.speedLevel == nil)
	end)

	-- 4. Lifecycle through the real Data module ------------------------------------------------------------------
	Fakes.withStore(Fakes.store("ok"), function()
		local store = Data._test.getStore()
		local fp = Fakes.player("FakeLoad")
		Data._test.load(fp)
		local loaded = Data.get(fp)
		local profile = store.lastProfile
		check("MOCK", "load registers a migrated profile for the player", loaded ~= nil and loaded.version == 3)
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
			loaded ~= nil and loaded.version == 3 and type(loaded.treeIndex) == "table"
				and type(loaded.petIndex) == "table"
				and loaded.encyclopedia.LegacySentinel.nested.count == 17
				and profile.reconcileSnapshot.version == 3)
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
			return saved.version == 3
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
			return saved.version == 3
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