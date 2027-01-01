# Version 84 Source Snapshot — Batch 04

Place `ChopATree_Phase0_Test`, PlaceId `122381743902063`, UniverseId `10787052135`, place version `84`. Captured from Rustudio Edit DataModel on 2026-12-31. Source line-number prefixes removed only.


## ServerScriptService.Server.Tests.ReceiptLedgerTests (ModuleScript)

```luau
--!strict
-- Isolated MOCK regression suite for ReceiptService's durable PurchaseId ledger.
-- This module is never loaded by Main. It injects a fake UpdateAsync store and fake profile environment.
-- Do not use real purchases, live DataStores, or Robux when running this suite.

local RunService = game:GetService("RunService")
local server = script.Parent.Parent
local Config = require(game.ReplicatedStorage.Shared.Config)
local Decision = Enum.ProductPurchaseDecision

local function deepCopy(value: any): any
	if type(value) ~= "table" then
		return value
	end
	local copy = {}
	for key, item in pairs(value) do
		copy[key] = deepCopy(item)
	end
	return copy
end

local function run(): { passed: number, failed: number, total: number, checks: { any } }
	assert(RunService:IsStudio(), "ReceiptLedgerTests is Studio-only.")
	assert(Config.Data.UseLiveStoreInStudio == false, "Refusing to run with live Studio DataStores.")
	assert(Config.Receipts.LedgerStoreName == "ChopATree_Dev_ReceiptLedger_v1", "Unexpected test ledger configuration.")

	local dataClone = server.Data:Clone()
	dataClone.Name = "_ReceiptLedgerTestData"
	dataClone.Parent = server
	local Data = require(dataClone)

	local cloneA = server.ReceiptService:Clone()
	cloneA.Name = "_ReceiptLedgerTestA"
	cloneA.Parent = server
	local cloneB = server.ReceiptService:Clone()
	cloneB.Name = "_ReceiptLedgerTestB"
	cloneB.Parent = server

	local ok, result = pcall(function()
		local ServiceA = require(cloneA)
		local ServiceB = require(cloneB)

		local records: { [string]: any } = {}
		local failAllLedger = false
		local failLedgerComplete = false
		local store = {}

		function store:UpdateAsync(key: string, transform: (any) -> any)
			if failAllLedger then
				error("intentional fake ledger outage")
			end
			local current = records[key] ~= nil and deepCopy(records[key]) or nil
			local updated = transform(current)
			if updated ~= nil then
				if failLedgerComplete and type(updated) == "table" and updated.state == "granted" then
					error("intentional fake ledger completion outage")
				end
				records[key] = deepCopy(updated)
			end
			return records[key] ~= nil and deepCopy(records[key]) or nil
		end

		local player = { UserId = 1, Name = "MockBuyer" }
		local data = Data.newTemplate()
		local persisted = deepCopy(data)
		local saveFail = false
		local delayNextSave = false
		local saveEntered = false
		local env = {
			ledgerStore = store,
			getPlayer = function(userId: number)
				return if userId == player.UserId then player else nil
			end,
			getData = function(candidate: any)
				return if candidate == player then data else nil
			end,
			confirmSave = function(_candidate: any, predicate: (snapshot: any) -> boolean)
				if delayNextSave then
					delayNextSave = false
					saveEntered = true
					task.wait(0.3)
				end
				if saveFail then
					return false
				end
				local snapshot = deepCopy(data)
				if not predicate(snapshot) then
					return false
				end
				persisted = snapshot
				return true
			end,
		}

		ServiceA._test.mapProductId(-1, "TEST")
		ServiceB._test.mapProductId(-1, "TEST")
		ServiceA._test.mapProductId(-2, "SPEED_2X")
		local grantCount = 0
		local throwNextGrant = false
		local function testGrant(_buyer: any, profileData: any)
			if throwNextGrant then
				throwNextGrant = false
				error("intentional grant failure before mutation")
			end
			grantCount += 1
			profileData.stats.testGrants = (profileData.stats.testGrants or 0) + 1
		end
		ServiceA.registerGrant("TEST", testGrant)
		ServiceB.registerGrant("TEST", testGrant)

		local checks = {}
		local function check(name: string, passed: boolean, detail: string?)
			table.insert(checks, {
				name = name,
				passed = passed == true,
				detail = detail,
			})
		end

		check("profile template includes pending receipt markers", type(data.pendingPurchases) == "table")

		local duplicate = { PurchaseId = "DUP-1", PlayerId = 1, ProductId = -1 }
		local duplicateFirst = ServiceA.process(duplicate, env)
		local duplicateSecond = ServiceA.process(duplicate, env)
		check(
			"same-server duplicate is acknowledged once",
			duplicateFirst == Decision.PurchaseGranted
				and duplicateSecond == Decision.PurchaseGranted
				and grantCount == 1
				and records["DUP-1"].state == "granted"
		)

		local batchGranted = 0
		for index = 1, 205 do
			local decision = ServiceA.process({
				PurchaseId = "LONG-" .. index,
				PlayerId = 1,
				ProductId = -1,
			}, env)
			if decision == Decision.PurchaseGranted then
				batchGranted += 1
			end
		end
		local grantCountBeforeReplay = grantCount
		local oldReceiptReplay = ServiceB.process({
			PurchaseId = "LONG-1",
			PlayerId = 1,
			ProductId = -1,
		}, env)
		check(
			"205 receipts remain idempotent beyond the former 200-ID history limit",
			batchGranted == 205
				and oldReceiptReplay == Decision.PurchaseGranted
				and grantCount == grantCountBeforeReplay
				and records["LONG-1"].state == "granted"
		)

		saveFail = true
		local failedSave = ServiceA.process({
			PurchaseId = "SAVE-FAIL-1",
			PlayerId = 1,
			ProductId = -1,
		}, env)
		local grantsAfterFailedSave = grantCount
		saveFail = false
		local saveRetry = ServiceB.process({
			PurchaseId = "SAVE-FAIL-1",
			PlayerId = 1,
			ProductId = -1,
		}, env)
		check(
			"failed profile save remains retryable without a second grant",
			failedSave == Decision.NotProcessedYet
				and saveRetry == Decision.PurchaseGranted
				and grantCount == grantsAfterFailedSave
				and data.pendingPurchases["SAVE-FAIL-1"] == nil
		)

		failLedgerComplete = true
		local failedLedgerCompletion = ServiceA.process({
			PurchaseId = "LEDGER-FAIL-1",
			PlayerId = 1,
			ProductId = -1,
		}, env)
		local grantsAfterLedgerFailure = grantCount
		local markerPersisted = persisted.pendingPurchases["LEDGER-FAIL-1"] == "TEST"
		failLedgerComplete = false
		local ledgerRetry = ServiceB.process({
			PurchaseId = "LEDGER-FAIL-1",
			PlayerId = 1,
			ProductId = -1,
		}, env)
		check(
			"profile marker recovers an interrupted ledger completion without regrant",
			failedLedgerCompletion == Decision.NotProcessedYet
				and markerPersisted
				and ledgerRetry == Decision.PurchaseGranted
				and grantCount == grantsAfterLedgerFailure
				and records["LEDGER-FAIL-1"].state == "granted"
		)

		delayNextSave = true
		saveEntered = false
		local crossServerInfo = { PurchaseId = "CROSS-1", PlayerId = 1, ProductId = -1 }
		local grantsBeforeCross = grantCount
		local firstServerDecision = nil
		task.spawn(function()
			firstServerDecision = ServiceA.process(crossServerInfo, env)
		end)
		local deadline = os.clock() + 3
		while not saveEntered and os.clock() < deadline do
			task.wait(0.01)
		end
		local secondServerDuringClaim = ServiceB.process(crossServerInfo, env)
		while firstServerDecision == nil and os.clock() < deadline do
			task.wait(0.01)
		end
		local secondServerAfterCommit = ServiceB.process(crossServerInfo, env)
		check(
			"separate service instances cannot grant an active receipt twice",
			saveEntered
				and firstServerDecision == Decision.PurchaseGranted
				and secondServerDuringClaim == Decision.NotProcessedYet
				and secondServerAfterCommit == Decision.PurchaseGranted
				and records["CROSS-1"].state == "granted"
				and grantCount == grantsBeforeCross + 1
		)

		local claimOne = ServiceA._test.claimOnStore(store, "ABANDONED-1", 1, -1, "TEST", "token-old")
		local claimWhileActive = ServiceB._test.claimOnStore(store, "ABANDONED-1", 1, -1, "TEST", "token-new")
		records["ABANDONED-1"].leaseExpiresAt = os.time() - 1
		local claimAfterExpiry = ServiceB._test.claimOnStore(store, "ABANDONED-1", 1, -1, "TEST", "token-new")
		check(
			"active claim is exclusive and expired claim can be recovered",
			claimOne == "CLAIMED"
				and claimWhileActive == "BUSY"
				and claimAfterExpiry == "CLAIMED"
				and records["ABANDONED-1"].claimToken == "token-new"
		)

		local collision = ServiceB._test.claimOnStore(store, "ABANDONED-1", 2, -1, "TEST", "other-user")
		check(
			"PurchaseId metadata collision is rejected",
			collision == "CONFLICT" and records["ABANDONED-1"].userId == 1
		)

		table.insert(data.purchases, "LEGACY-1")
		local grantsBeforeLegacy = grantCount
		local legacyDecision = ServiceA.process({
			PurchaseId = "LEGACY-1",
			PlayerId = 1,
			ProductId = -1,
		}, env)
		check(
			"legacy profile receipt is migrated without a second grant",
			legacyDecision == Decision.PurchaseGranted
				and grantCount == grantsBeforeLegacy
				and records["LEGACY-1"].state == "granted"
		)

		local grantsBeforeThrow = grantCount
		throwNextGrant = true
		local throwDecision = ServiceA.process({
			PurchaseId = "THROW-1",
			PlayerId = 1,
			ProductId = -1,
		}, env)
		local throwRetry = ServiceB.process({
			PurchaseId = "THROW-1",
			PlayerId = 1,
			ProductId = -1,
		}, env)
		check(
			"grant exception is deferred and retry succeeds once",
			throwDecision == Decision.NotProcessedYet
				and throwRetry == Decision.PurchaseGranted
				and records["THROW-1"].state == "granted"
				and grantCount == grantsBeforeThrow + 1
		)

		local noGrant = ServiceA.process({
			PurchaseId = "NO-GRANT",
			PlayerId = 1,
			ProductId = -2,
		}, env)
		check("product with no grant is never acknowledged", noGrant == Decision.NotProcessedYet)

		local noPlayer = ServiceA.process({
			PurchaseId = "NO-PLAYER",
			PlayerId = 2,
			ProductId = -1,
		}, env)
		local noProfileEnv = {
			ledgerStore = store,
			getPlayer = function(_userId: number)
				return player
			end,
			getData = function(_candidate: any)
				return nil
			end,
			confirmSave = env.confirmSave,
		}
		local noProfile = ServiceA.process({
			PurchaseId = "NO-PROFILE",
			PlayerId = 1,
			ProductId = -1,
		}, noProfileEnv)
		check(
			"missing player and missing profile remain retryable",
			noPlayer == Decision.NotProcessedYet and noProfile == Decision.NotProcessedYet
		)

		failAllLedger = true
		local grantsBeforeOutage = grantCount
		local ledgerOutage = ServiceA.process({
			PurchaseId = "OUTAGE-1",
			PlayerId = 1,
			ProductId = -1,
		}, env)
		failAllLedger = false
		check(
			"ledger outage defers receipt without granting",
			ledgerOutage == Decision.NotProcessedYet and grantCount == grantsBeforeOutage
		)

		local malformed = ServiceA.process(nil, env)
		local overlong = ServiceA.process({
			PurchaseId = string.rep("X", Config.Receipts.MaxPurchaseIdLength + 1),
			PlayerId = 1,
			ProductId = -1,
		}, env)
		local unknownProduct = ServiceA.process({
			PurchaseId = "UNKNOWN",
			PlayerId = 1,
			ProductId = 999999,
		}, env)
		check(
			"malformed, overlong, and unknown-product receipts are deferred",
			malformed == Decision.NotProcessedYet
				and overlong == Decision.NotProcessedYet
				and unknownProduct == Decision.NotProcessedYet
		)

		local pendingCount = 0
		for _ in pairs(data.pendingPurchases) do
			pendingCount += 1
		end
		check("successful transactions leave no pending profile markers", pendingCount == 0)

		local passed = 0
		local failed = 0
		for _, item in ipairs(checks) do
			if item.passed then
				passed += 1
			else
				failed += 1
			end
		end
		return {
			passed = passed,
			failed = failed,
			total = #checks,
			grantCount = grantCount,
			ledgerRecords = (function()
				local count = 0
				for _ in pairs(records) do
					count += 1
				end
				return count
			end)(),
			pendingMarkersRemaining = pendingCount,
			checks = checks,
		}
	end)

	cloneA:Destroy()
	cloneB:Destroy()
	dataClone:Destroy()
	if not ok then
		error(result, 0)
	end
	return result
end

return run
```


## ServerScriptService.Server.Tests.AnalyticsMockTests (ModuleScript)

```luau
--!strict
-- Isolated MOCK regression suite for the server-side Analytics wrapper.
-- This module is never loaded by Main. It injects a fake AnalyticsService and never sends dashboard events.
-- Creator Hub delivery and real-player concurrency remain LIVE-ONLY.

local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local Config = require(game.ReplicatedStorage.Shared.Config)
local Analytics = require(script.Parent.Parent.Analytics)

local function run()
	assert(RunService:IsStudio(), "AnalyticsMockTests is Studio-only.")
	assert(Config.Analytics.WindowSeconds == 60, "Unexpected analytics window configuration.")

	local checks = {}
	local function check(name: string, passed: boolean, detail: string?)
		table.insert(checks, { name = name, passed = passed == true, detail = detail })
	end

	local calls = {}
	local failNext: string? = nil
	local fake: any = {}
	for _, method in ipairs({
		"LogCustomEvent",
		"LogEconomyEvent",
		"LogProgressionEvent",
		"LogOnboardingFunnelStepEvent",
	}) do
		fake[method] = function(_self: any, ...)
			table.insert(calls, { method = method, args = table.pack(...) })
			if failNext == method then
				failNext = nil
				error("intentional fake analytics failure")
			end
		end
	end

	local player = { Name = "AnalyticsMockPlayer" }
	local now = os.clock()
	Analytics._test.reset()
	Analytics._test.setClock(function()
		return now
	end)
	Analytics._test.setService(fake)
	Analytics.init()

	check(
		"configured custom event is accepted",
		Analytics.custom(player, "TreeFelled", 5) == true
	)
	local recent = Analytics.recent[#Analytics.recent]
	check(
		"successful custom event is recorded",
		recent ~= nil and recent.kind == "custom" and recent.name == "TreeFelled"
	)
	check(
		"unconfigured custom event is rejected",
		Analytics.custom(player, "NotInConfig", 1) == false
	)

	local economyStart = #calls + 1
	check(
		"economy Source wrapper succeeds",
		Analytics.economy(player, "Source", "Coins", 1020, 1000, "Gameplay", "Bundle1") == true
	)
	local economyCall = calls[economyStart]
	check(
		"economy arguments use amount before ending balance",
		economyCall ~= nil
			and economyCall.method == "LogEconomyEvent"
			and economyCall.args[1] == player
			and economyCall.args[2] == Enum.AnalyticsEconomyFlowType.Source
			and economyCall.args[3] == "Coins"
			and economyCall.args[4] == 1000
			and economyCall.args[5] == 1020
			and economyCall.args[6] == "Gameplay"
			and economyCall.args[7] == "Bundle1"
	)

	local progressionStart = #calls + 1
	check(
		"progression Begin wrapper succeeds",
		Analytics.progression(player, "AxeTier", "Begin", 3) == true
	)
	local progressionCall = calls[progressionStart]
	check(
		"progression Begin maps to AnalyticsProgressionType.Start",
		progressionCall ~= nil
			and progressionCall.method == "LogProgressionEvent"
			and progressionCall.args[2] == "AxeTier"
			and progressionCall.args[3] == Enum.AnalyticsProgressionType.Start
			and progressionCall.args[4] == 3
			and progressionCall.args[5] == "AxeTier 3"
	)

	local recentBeforeFailure = #Analytics.recent
	failNext = "LogCustomEvent"
	check(
		"service exception returns false",
		Analytics.custom(player, "TreeFelled", 9) == false
	)
	check(
		"failed event is not recorded as sent",
		#Analytics.recent == recentBeforeFailure
	)

	Analytics._test.reset()
	now = os.clock()
	Analytics._test.setClock(function()
		return now
	end)
	Analytics._test.setService(fake)
	local budget = Config.Analytics.BaseBudget + Config.Analytics.PerPlayerBudget * #Players:GetPlayers()
	local accepted = 0
	for index = 1, budget + 5 do
		if Analytics.custom(player, "TreeFelled", index) then
			accepted += 1
		end
	end
	check("per-minute budget admits exactly the configured allowance", accepted == budget)
	check(
		"events beyond the budget are dropped and counted",
		Analytics.droppedCount() == 5
	)
	check(
		"recent event ring remains capped at 50",
		#Analytics.recent == math.min(50, budget)
	)

	now += Config.Analytics.WindowSeconds + 1
	check(
		"new time window restores the budget",
		Analytics.custom(player, "TreeFelled", 999) == true
	)

	local passed = 0
	local failed = 0
	for _, item in ipairs(checks) do
		if item.passed then
			passed += 1
		else
			failed += 1
		end
	end
	Analytics._test.reset()
	return {
		passed = passed,
		failed = failed,
		total = #checks,
		budget = budget,
		fakeServiceCalls = #calls,
		checks = checks,
	}
end

return run
```


## ServerScriptService.Server.Tests.TreeServiceTests (ModuleScript)

```luau
--!strict
-- Deterministic MOCK/STUDIO tests for ordinary tree data and chopping contributions.
-- Uses temporary empty Models/Parts only; no visual assets or DataStores.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local Config = require(ReplicatedStorage.Shared.Config)
local TreeService = require(script.Parent.Parent.TreeService)

local function makeTreeModel(name: string): Model
	local model = Instance.new("Model")
	model.Name = name
	local root = Instance.new("Part")
	root.Name = "TestRoot"
	root.Anchored = true
	root.CanCollide = false
	root.Parent = model
	model.Parent = Workspace
	return model
end

local function makeMockPlayer(name: string, userId: number): any
	return {
		Name = name,
		UserId = userId,
		Parent = Players,
	}
end

return function(TestKit: any)
	TestKit.module("Tree")
	TreeService.init()

	local rarityNames = {}
	local totalWeight = 0
	for _, rarity in ipairs(Config.Trees.Rarities) do
		table.insert(rarityNames, rarity.name)
		totalWeight += rarity.spawnWeight
	end
	TestKit.check(
		"MOCK",
		"approved six-rarity order and 100 percent spawn weight",
		table.concat(rarityNames, ",") == "Common,Uncommon,Rare,Legendary,Mythical,Secret"
			and math.abs(totalWeight - 100) < 0.000001
	)

	local d63RowsValid = true
	for biomeTier = 1, #Config.World.Biomes do
		local row = Config.Trees.SpawnTicketsByBiome[biomeTier]
		local totalTickets = 0
		local cumulative = 0
		for index, rarity in ipairs(Config.Trees.Rarities) do
			local tickets = row[rarity.name]
			totalTickets += tickets or 0
			cumulative += tickets or 0
			if TreeService.selectRarityForBiome(biomeTier, cumulative) ~= rarity.name then
				d63RowsValid = false
			end
			local nextRarity = Config.Trees.Rarities[index + 1]
			if nextRarity ~= nil and TreeService.selectRarityForBiome(biomeTier, cumulative + 1) ~= nextRarity.name then
				d63RowsValid = false
			end
		end
		if totalTickets ~= 100000
			or TreeService.selectRarityForBiome(biomeTier, 1) ~= "Common"
			or TreeService.selectRarityForBiome(biomeTier, 100000) ~= "Secret" then
			d63RowsValid = false
		end
	end
	TestKit.check("MOCK", "D63 six-biome ticket rows total 100,000 and every rarity boundary is exact", d63RowsValid)
	TestKit.check(
		"MOCK",
		"legacy Tier 1 percentage wrapper preserves its exact boundary mapping",
		TreeService.selectRarity(0) == "Common"
			and TreeService.selectRarity(60.999) == "Common"
			and TreeService.selectRarity(61) == "Uncommon"
			and TreeService.selectRarity(86) == "Rare"
			and TreeService.selectRarity(96) == "Legendary"
			and TreeService.selectRarity(99) == "Mythical"
			and TreeService.selectRarity(99.9) == "Secret"
			and TreeService.selectRarity(100) == nil
			and TreeService.selectRarityForBiome(0, 1) == nil
			and TreeService.selectRarityForBiome(7, 1) == nil
			and TreeService.selectRarityForBiome(1, 0) == nil
			and TreeService.selectRarityForBiome(1, 100001) == nil
	)

	local expectedBaseIncome = { 1, 10, 100, 1000, 10000, 100000 }
	local baseIncomeRowsValid = true
	for tier, expected in ipairs(expectedBaseIncome) do
		local common = TreeService.calculateStats(tier, "Common")
		if common == nil or common.baseIncomePerSecond ~= expected then
			baseIncomeRowsValid = false
		end
	end
	local tierOne = TreeService.calculateStats(1, "Common")
	local tierTwoSecret = TreeService.calculateStats(2, "Secret")
	TestKit.check("MOCK", "D80 all six Common Small biome base incomes are exact", baseIncomeRowsValid)
	TestKit.check(
		"MOCK",
		"tree HP and rarity income use approved multipliers",
		tierOne ~= nil and tierOne.maxHealth == 50 and tierOne.baseIncomePerSecond == 1
			and tierTwoSecret ~= nil and tierTwoSecret.maxHealth == 600 and tierTwoSecret.baseIncomePerSecond == 50
	)

	TestKit.check(
		"MOCK",
		"D78 approved species names are available and Tree of Life stays Colossal-only",
		TreeService.getSpeciesName(1, "Legendary") == "Thorncrown Oak"
			and TreeService.getSpeciesName(1, "Mythical") == "Elderlight Yew"
			and TreeService.getSpeciesName(2, "Secret") == "The Last Ember"
			and TreeService.getSpeciesName(6, "Secret") == "Icarus' Promise"
	)

	local spawnReady, spawnReason = TreeService._test.spawnSettings()
	local delaysValid = true
	for tier = 1, #Config.World.Biomes do
		if Config.Trees.Spawn.RespawnDelaySecondsByBiome[tier] ~= 15 then
			delaysValid = false
		end
	end
	TestKit.check("MOCK", "D63 uses a 15-second vacancy delay in every biome", delaysValid)
	TestKit.check(
		"MOCK",
		"ordinary spawner stays fail-closed without owner map assets and an approved population cap",
		not spawnReady and type(spawnReason) == "string" and Config.Trees.Spawn.Enabled == false
			and Config.Trees.Spawn.MaxAlivePerBiome == nil
	)

	local approvedSpeciesModel = makeTreeModel("ApprovedMythicalFixture")
	local approvedId, approvedReason = TreeService._test.registerTree(approvedSpeciesModel, 1, "Mythical", "Elderlight Yew")
	TestKit.check(
		"STUDIO",
		"tree registration accepts the D78-approved Mythical species",
		approvedId ~= nil and approvedReason == nil
			and approvedSpeciesModel:GetAttribute("SpeciesName") == "Elderlight Yew"
	)
	approvedSpeciesModel:Destroy()

	local model = makeTreeModel("CommonTreeFixture")
	local treeId, registerReason = TreeService._test.registerTree(model, 1, "Common", "Moss Oak")
	local treeInfo = TreeService.getTreeInfo(model)
	TestKit.check(
		"STUDIO",
		"registered tree receives a unique server identity and approved stats",
		treeId ~= nil and registerReason == nil
			and treeInfo ~= nil and treeInfo.maxHealth == 50 and treeInfo.currentHealth == 50
			and model:GetAttribute("TreeId") == treeId
			and model:GetAttribute("TreeAlive") == true
	)

	local duplicateId = TreeService._test.registerTree(model, 1, "Common", "Moss Oak")
	TestKit.check("STUDIO", "the same Model cannot be registered twice", duplicateId == nil)

	local player = makeMockPlayer("DamageTester", 10001)
	local damageResult = TreeService._test.applyDamageUnchecked(model, player, 100)
	local felledInfo = TreeService.getTreeInfo(model)
	TestKit.check(
		"MOCK",
		"server damage clamps overkill to remaining HP and awards the qualifying contributor",
		damageResult ~= nil
			and damageResult.acceptedDamage == 50
			and damageResult.remainingHealth == 0
			and damageResult.felled == true
			and damageResult.winner == player
			and damageResult.thresholdDamage == 5
			and felledInfo ~= nil and felledInfo.alive == false
	)
	model:Destroy()

	local tieModel = makeTreeModel("ContributorTieFixture")
	local tieId = TreeService._test.registerTree(tieModel, 1, "Common", "Moss Oak")
	local first = makeMockPlayer("FirstThreshold", 10002)
	local second = makeMockPlayer("SecondThreshold", 10003)
	local disconnectedHighest = makeMockPlayer("DisconnectedHighest", 10004)
	local finalContributor = makeMockPlayer("FinalContributor", 10005)
	TreeService._test.applyDamageUnchecked(tieModel, first, 5)
	TreeService._test.applyDamageUnchecked(tieModel, second, 10)
	TreeService._test.applyDamageUnchecked(tieModel, first, 5)
	TreeService._test.applyDamageUnchecked(tieModel, disconnectedHighest, 20)
	disconnectedHighest.Parent = nil
	local tieResult = TreeService._test.applyDamageUnchecked(tieModel, finalContributor, 10)
	TestKit.check(
		"MOCK",
		"D43 tie uses first threshold crossing and excludes disconnected contributors",
		tieId ~= nil and tieResult ~= nil and tieResult.felled == true
			and tieResult.winner == first and tieResult.winnerDamage == 10
	)
	tieModel:Destroy()

	local removalModel = makeTreeModel("TreeRemovalFixture")
	local removalId = TreeService._test.registerTree(removalModel, 1, "Rare", "Dewbirch")
	local removed = TreeService._test.unregisterTree(removalModel)
	TestKit.check(
		"STUDIO",
		"unregister removes the tree from the server registry",
		removalId ~= nil and removed and TreeService.getTreeInfo(removalModel) == nil
			and not TreeService.isRegisteredAlive(removalModel)
	)
	removalModel:Destroy()

	TreeService._test.reset()
end
```


## ServerScriptService.Server.Tests.ChopServiceTests (ModuleScript)

```luau
--!strict
-- Defensive tests for ChopService using fake profile state and temporary world fixtures.
-- No client, DataStore, real player profile or visual asset is used.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local Config = require(ReplicatedStorage.Shared.Config)
local ChopService = require(script.Parent.Parent.ChopService)
local TreeService = require(script.Parent.Parent.TreeService)
local Net = require(script.Parent.Parent.Net)

local function makeCharacter(position: Vector3): (Model, Humanoid)
	local character = Instance.new("Model")
	character.Name = "ChopTestCharacter"
	local root = Instance.new("Part")
	root.Name = "HumanoidRootPart"
	root.Anchored = true
	root.CanCollide = false
	root.Position = position
	root.Parent = character
	local humanoid = Instance.new("Humanoid")
	humanoid.Parent = character
	character.Parent = Workspace
	return character, humanoid
end

local function makeTree(name: string, position: Vector3): Model
	local model = Instance.new("Model")
	model.Name = name
	local root = Instance.new("Part")
	root.Name = "TreeQueryPart"
	root.Anchored = true
	root.Position = position
	root.Parent = model
	model.Parent = Workspace
	return model
end

local function makeMockPlayer(name: string, userId: number, character: Model): any
	return {
		Name = name,
		UserId = userId,
		Parent = Players,
		Character = character,
	}
end

return function(TestKit: any)
	TestKit.module("Chop")
	TreeService.init()
	ChopService.init()

	local registration = Net.registered.SwingAxe
	TestKit.check(
		"MOCK",
		"SwingAxe is registered through the shared Net router with one Model argument",
		type(registration) == "table"
			and #registration.args == 1
			and registration.args[1](Instance.new("Model"))
			and registration.rate.count == Config.RateLimits.SwingAxe.count
			and registration.rate.per == Config.RateLimits.SwingAxe.per
	)

	local character, humanoid = makeCharacter(Vector3.zero)
	local player = makeMockPlayer("ChopTester", 11001, character)
	local profile = { axeTier = 1, ownedAxes = { ["1"] = true } }
	ChopService._test.setDataProvider(function(candidate)
		return if candidate == player then profile else nil
	end)
	local now = 100
	ChopService._test.setClock(function()
		return now
	end)
	ChopService._test.setRangeOverride(10)
	ChopService._test.setDamageApplier(TreeService._test.applyDamageUnchecked)

	local commonTree = makeTree("CommonChopFixture", Vector3.new(0, 0, -5))
	local commonId = TreeService._test.registerTree(commonTree, 1, "Common", "Moss Oak")
	local accepted, acceptedReason, firstHit = ChopService._test.process(player, commonTree)
	local afterFirst = TreeService.getTreeInfo(commonTree)
	TestKit.check(
		"MOCK",
		"valid Tier 1 axe swing applies server-calculated damage",
		commonId ~= nil and accepted and acceptedReason == "accepted"
			and firstHit ~= nil and firstHit.acceptedDamage == 10
			and afterFirst ~= nil and afterFirst.currentHealth == 40
	)

	local cooldownOk, cooldownReason = ChopService._test.process(player, commonTree)
	TestKit.check(
		"MOCK",
		"server-enforced 0.6 second swing cooldown rejects an immediate repeat",
		not cooldownOk and cooldownReason == "swing is on cooldown"
	)

	now += 0.61
	local secondOk, _, secondHit = ChopService._test.process(player, commonTree)
	TestKit.check(
		"MOCK",
		"a swing is accepted after the approved cooldown",
		secondOk and secondHit ~= nil and secondHit.acceptedDamage == 10
	)

	local unownedCharacter, _ = makeCharacter(Vector3.zero)
	local unownedPlayer = makeMockPlayer("UnownedAxeTester", 11002, unownedCharacter)
	ChopService._test.setDataProvider(function(candidate)
		if candidate == unownedPlayer then
			return { axeTier = 2, ownedAxes = { ["1"] = true } }
		end
		return profile
	end)
	local unownedOk, unownedReason = ChopService._test.process(unownedPlayer, commonTree)
	TestKit.check(
		"MOCK",
		"an equipped axe tier not present in ownedAxes is rejected",
		not unownedOk and unownedReason == "equipped axe is not owned"
	)

	local tierThreeTree = makeTree("TierThreeChopFixture", Vector3.new(0, 0, -5))
	local tierThreeId = TreeService._test.registerTree(tierThreeTree, 3, "Common", "Dune Palm")
	ChopService._test.setDataProvider(function()
		return { axeTier = 1, ownedAxes = { ["1"] = true } }
	end)
	local tooLowOk, tooLowReason = ChopService._test.process(player, tierThreeTree)
	TestKit.check(
		"MOCK",
		"D56 rejects an axe more than one tier below the ordinary tree",
		tierThreeId ~= nil and not tooLowOk and tooLowReason == "axe tier is too low for this ordinary tree"
	)

	ChopService._test.setDataProvider(function()
		return { axeTier = 2, ownedAxes = { ["1"] = true, ["2"] = true } }
	end)
	ChopService._test.setLineOfSightOverride(function()
		return true
	end)
	now += 0.61
	local eligibleOk, _, eligibleHit = ChopService._test.process(player, tierThreeTree)
	TestKit.check(
		"MOCK",
		"D56 allows an axe exactly one tier below the ordinary tree",
		eligibleOk and eligibleHit ~= nil and eligibleHit.acceptedDamage == 30
	)

	local rangeTree = makeTree("RangeChopFixture", Vector3.new(0, 0, -5))
	local rangeId = TreeService._test.registerTree(rangeTree, 1, "Common", "Moss Oak")
	ChopService._test.setRangeOverride(1)
	local rangeOk, rangeReason = ChopService._test.process(player, rangeTree)
	TestKit.check(
		"MOCK",
		"targets beyond the configured test reach are rejected",
		rangeId ~= nil and not rangeOk and rangeReason == "tree is out of axe reach"
	)

	ChopService._test.setRangeOverride(10)
	ChopService._test.setLineOfSightOverride(function()
		return false
	end)
	local blockedOk, blockedReason = ChopService._test.process(player, rangeTree)
	TestKit.check(
		"MOCK",
		"server line-of-sight rejection prevents chopping through an obstruction",
		not blockedOk and blockedReason == "tree is not in line of sight"
	)

	ChopService._test.setLineOfSightOverride(nil)
	local blocker = Instance.new("Part")
	blocker.Name = "TemporaryLOSBlocker"
	blocker.Anchored = true
	blocker.Size = Vector3.new(5, 5, 1)
	blocker.Position = Vector3.new(0, 0, -2.5)
	blocker.Parent = Workspace
	local serverLosOk, serverLosReason = ChopService._test.process(player, rangeTree)
	TestKit.check(
		"STUDIO",
		"the server raycast rejects a tree hidden behind a Workspace obstruction",
		not serverLosOk and serverLosReason == "tree is not in line of sight"
	)
	blocker:Destroy()

	ChopService._test.setRangeOverride(nil)
	local noRangeOk, noRangeReason = ChopService._test.process(player, rangeTree)
	TestKit.check(
		"MOCK",
		"chopping fails closed while approved AxeRangeStuds is absent",
		not noRangeOk and noRangeReason == "axe reach is not configured"
	)

	ChopService._test.setRangeOverride(10)
	ChopService._test.setDataProvider(function()
		return nil
	end)
	local noProfileOk, noProfileReason = ChopService._test.process(player, rangeTree)
	TestKit.check(
		"MOCK",
		"chopping is rejected when a player profile is not ready",
		not noProfileOk and noProfileReason == "profile is not ready"
	)

	ChopService._test.setDataProvider(function()
		return profile
	end)
	humanoid.Health = 0
	local deadOk, deadReason = ChopService._test.process(player, rangeTree)
	TestKit.check(
		"MOCK",
		"dead characters cannot submit a valid chop",
		not deadOk and deadReason == "character is not alive or ready"
	)

	ChopService._test.reset()
	TreeService._test.reset()
	TreeService._test.teardown()
	ChopService._test.teardown()
	character:Destroy()
	unownedCharacter:Destroy()
	commonTree:Destroy()
	tierThreeTree:Destroy()
	rangeTree:Destroy()
end
```


## ServerScriptService.Server.Tests.CarryServiceTests (ModuleScript)

```luau
--!strict
-- MOCK/STUDIO tests for stump state transitions, pickup exclusivity and profile delivery.
-- All Parts/Models here are temporary empty fixtures and are destroyed by the test.
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CarryService = require(script.Parent.Parent.CarryService)
local Net = require(script.Parent.Parent.Net)

local function makeGround(): Part
	local ground = Instance.new("Part")
	ground.Name = "__CarryTestGround"
	ground.Anchored = true
	ground.Size = Vector3.new(100, 2, 100)
	ground.Position = Vector3.new(0, -3, 0)
	ground.Parent = Workspace
	return ground
end

local function makeStump(name: string, position: Vector3): Model
	local model = Instance.new("Model")
	model.Name = name
	local root = Instance.new("Part")
	root.Name = "StumpRoot"
	root.Anchored = true
	root.CanCollide = true
	root.Size = Vector3.new(2, 2, 2)
	root.Position = position
	root.Parent = model
	local carryAttachment = Instance.new("Attachment")
	carryAttachment.Name = "CarryAttachment"
	carryAttachment.Parent = root
	model.PrimaryPart = root
	model.Parent = Workspace
	return model
end

local function makePlayer(name: string, userId: number, rootPosition: Vector3): (any, Model)
	local character = Instance.new("Model")
	character.Name = name .. "Character"
	local root = Instance.new("Part")
	root.Name = "HumanoidRootPart"
	root.Anchored = false
	root.CanCollide = false
	root.Position = rootPosition
	root.Parent = character
	local carryPoint = Instance.new("Attachment")
	carryPoint.Name = "StumpCarryPoint"
	carryPoint.Position = Vector3.new(0, 2, 0)
	carryPoint.Parent = root
	local humanoid = Instance.new("Humanoid")
	humanoid.Parent = character
	character.Parent = Workspace

	local player = {
		Name = name,
		UserId = userId,
		Parent = Players,
		Character = character,
		attributes = {},
	}
	function player:SetAttribute(attributeName: string, value: any)
		self.attributes[attributeName] = value
	end
	return player, character
end

return function(TestKit: any)
	TestKit.module("Carry")
	CarryService.init()

	TestKit.check(
		"MOCK",
		"PickupStump is registered through the shared Net router",
		Net.registered.PickupStump ~= nil and #Net.registered.PickupStump.args == 1
	)

	TestKit.check(
		"MOCK",
		"pickup fails closed when the approved pickup distance is missing",
		CarryService._test.getPickupRange() == nil
	)

	TestKit.check(
		"MOCK",
		"approved stump lifetimes are 60/30/20 seconds",
		CarryService._test.getUncarriedLifetime("Common") == 60
			and CarryService._test.getUncarriedLifetime("Uncommon") == 60
			and CarryService._test.getUncarriedLifetime("Rare") == 60
			and CarryService._test.getUncarriedLifetime("Legendary") == 30
			and CarryService._test.getUncarriedLifetime("Mythical") == 20
			and CarryService._test.getUncarriedLifetime("Secret") == 20
	)

	local noRange = CarryService._test.getUncarriedLifetime("Unknown")
	TestKit.check("MOCK", "unknown stump rarity has no invented expiry value", noRange == nil)

	local ground = makeGround()
	local playerA, characterA = makePlayer("CarryA", 21001, Vector3.new(0, 0, 5))
	local playerB, characterB = makePlayer("CarryB", 21002, Vector3.new(2, 0, 5))
	local stumpA = makeStump("CarryFixtureA", Vector3.new(0, -1, 0))
	local stumpAId = CarryService._test.registerStump(stumpA, {
		sourceTreeId = "carry-source-A",
		speciesName = "Moss Oak",
		rarity = "Common",
		biomeTier = 1,
		initialAwardUserId = playerA.UserId,
	})

	CarryService._test.setPickupRangeOverride(15)
	local profileA = { stumps = {}, specimens = {} }
	CarryService._test.setDataProvider(function(candidate)
		return if candidate == playerA or candidate == playerB then profileA else nil
	end)
	CarryService._test.setSaveProvider(function(_player, check)
		return check(profileA)
	end)

	local pickedA, pickupReasonA = CarryService._test.pickup(playerA, stumpAId)
	TestKit.check(
		"STUDIO",
		"valid pickup transitions Dropped to Held and links one holder",
		stumpAId ~= nil and pickedA and pickupReasonA == "picked up"
			and CarryService._test.getState(stumpAId) == "Held"
			and CarryService._test.getHeldStumpId(playerA) == stumpAId
			and stumpA:GetAttribute("HolderUserId") == playerA.UserId
	)

	local secondPickup, secondReason = CarryService._test.pickup(playerB, stumpAId)
	TestKit.check(
		"MOCK",
		"one stump cannot be held by two players at once",
		not secondPickup and secondReason == "stump is not available"
	)

	local dropped = CarryService._test.drop(playerA, "BatHit", Vector3.new(0, 0, 5))
	TestKit.check(
		"STUDIO",
		"bat-hit drop transitions Held to Dropped and clears the original holder",
		dropped and CarryService._test.getState(stumpAId) == "Dropped"
			and CarryService._test.getHeldStumpId(playerA) == nil
			and stumpA:GetAttribute("DropReason") == "BatHit"
			and stumpA:GetAttribute("HolderUserId") == nil
	)

	local pickedB, pickupReasonB = CarryService._test.pickup(playerB, stumpAId)
	local thiefImmunity = playerB.attributes.BatThiefImmuneUntil
	TestKit.check(
		"STUDIO",
		"pickup by a different player after a bat-hit drop grants two seconds of thief immunity",
		pickedB and pickupReasonB == "picked up"
			and type(thiefImmunity) == "number"
			and thiefImmunity >= os.clock() + 1.5
			and thiefImmunity <= os.clock() + 2.5
	)

	local delivered, deliveryReason = CarryService._test.deliver(playerB)
	TestKit.check(
		"STUDIO",
		"confirmed lobby-delivery transaction stores the same specimen identity exactly once",
		delivered and deliveryReason == "stored"
			and CarryService._test.getState(stumpAId) == nil
			and profileA.stumps["Moss Oak"] == 1
			and #profileA.specimens == 1
			and profileA.specimens[1].id == stumpAId
			and profileA.specimens[1].stolenFromUserId == playerA.UserId
	)

	local stumpB = makeStump("CarryFixtureB", Vector3.new(5, -1, 0))
	local stumpBId = CarryService._test.registerStump(stumpB, {
		sourceTreeId = "carry-source-B",
		speciesName = "Fernbark",
		rarity = "Rare",
		biomeTier = 1,
	})
	local pickedB2 = CarryService._test.pickup(playerA, stumpBId)
	local failedProfile = { stumps = {}, specimens = {} }
	CarryService._test.setDataProvider(function(candidate)
		return if candidate == playerA then failedProfile else profileA
	end)
	CarryService._test.setSaveProvider(function()
		return false
	end)
	local failedDelivery, failedReason = CarryService._test.deliver(playerA)
	TestKit.check(
		"MOCK",
		"failed save confirmation rolls back inventory mutation and keeps the stump Held",
		pickedB2 == true
			and not failedDelivery
			and string.find(failedReason, "not confirmed") ~= nil
			and failedProfile.stumps.Fernbark == nil
			and #failedProfile.specimens == 0
			and CarryService._test.getState(stumpBId) == "Held"
			and CarryService._test.getHeldStumpId(playerA) == stumpBId
	)

	-- A disconnect during an unconfirmed delivery must release the delivery lock and drop the stump.
	CarryService._test.drop(playerA, "Manual", Vector3.new(0, 0, 5))
	local playerC, characterC = makePlayer("CarryDisconnect", 21003, Vector3.new(10, 0, 5))
	local stumpD = makeStump("CarryFixtureD", Vector3.new(10, -1, 0))
	local stumpDId = CarryService._test.registerStump(stumpD, {
		sourceTreeId = "carry-source-D",
		speciesName = "Moss Oak",
		rarity = "Common",
		biomeTier = 1,
	})
	local pickedD = CarryService._test.pickup(playerC, stumpDId)
	local disconnectProfile = { stumps = {}, specimens = {} }
	CarryService._test.setDataProvider(function(candidate)
		return if candidate == playerC then disconnectProfile else nil
	end)
	CarryService._test.setSaveProvider(function(candidate, _check)
		if candidate == playerC then
			playerC.Parent = nil
		end
		return false
	end)
	local disconnectDelivery, disconnectReason = CarryService._test.deliver(playerC)
	TestKit.check(
		"MOCK",
		"disconnect during failed delivery releases the lock and drops the held stump",
		pickedD == true
			and not disconnectDelivery
			and string.find(disconnectReason, "not confirmed", 1, true) ~= nil
			and CarryService._test.getState(stumpDId) == "Dropped"
			and CarryService._test.getHeldStumpId(playerC) == nil
			and playerC.attributes.CarryingStumpId == nil
	)

	local stumpC = makeStump("CarryFixtureC", Vector3.new(8, -1, 0))
	local stumpCId = CarryService._test.registerStump(stumpC, {
		sourceTreeId = "carry-source-C",
		speciesName = "Dewbirch",
		rarity = "Secret",
		biomeTier = 1,
	})
	CarryService._test.expire(stumpCId)
	TestKit.check(
		"STUDIO",
		"expired dropped stump is removed and cannot be picked up",
		stumpCId ~= nil and CarryService._test.getState(stumpCId) == nil and stumpC.Parent == nil
	)

	CarryService._test.reset()
	CarryService._test.teardown()
	ground:Destroy()
	characterA:Destroy()
	characterB:Destroy()
	characterC:Destroy()
	if stumpA.Parent ~= nil then stumpA:Destroy() end
	if stumpB.Parent ~= nil then stumpB:Destroy() end
	if stumpC.Parent ~= nil then stumpC:Destroy() end
	if stumpD.Parent ~= nil then stumpD:Destroy() end
end
```


## ServerScriptService.Server.Tests.BatServiceTests (ModuleScript)

```luau
--!strict
-- Defensive MOCK/STUDIO tests for server-side bat target selection and ragdoll cleanup.
-- All rigs, tools and zone Parts are temporary test fixtures, not game assets.
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local CollectionService = game:GetService("CollectionService")
local BatService = require(script.Parent.Parent.BatService)
local Net = require(script.Parent.Parent.Net)

local function makeCharacter(name: string, position: Vector3, facing: Vector3, withBat: boolean): (Model, Humanoid)
	local character = Instance.new("Model")
	character.Name = name

	local root = Instance.new("Part")
	root.Name = "HumanoidRootPart"
	root.Anchored = false
	root.CanCollide = false
	root.Size = Vector3.new(2, 2, 1)
	root.CFrame = CFrame.lookAt(position, position + facing)
	root.Parent = character

	local torso = Instance.new("Part")
	torso.Name = "UpperTorso"
	torso.Anchored = false
	torso.CanCollide = false
	torso.Size = Vector3.new(2, 2, 1)
	torso.Position = position + Vector3.new(0, -1, 0)
	torso.Parent = character

	local joint = Instance.new("Motor6D")
	joint.Name = "Waist"
	joint.Part0 = root
	joint.Part1 = torso
	joint.C0 = CFrame.new(0, -1, 0)
	joint.C1 = CFrame.identity
	joint.Parent = root

	local humanoid = Instance.new("Humanoid")
	humanoid.Parent = character

	if withBat then
		local tool = Instance.new("Tool")
		tool.Name = "Bat"
		tool.Parent = character
	end

	character.Parent = Workspace
	return character, humanoid
end

local function makePlayer(name: string, userId: number, character: Model): any
	local player = {
		Name = name,
		UserId = userId,
		Parent = Players,
		Character = character,
		attributes = {},
	}
	function player:SetAttribute(attributeName: string, value: any)
		self.attributes[attributeName] = value
	end
	return player
end

local function makeZone(name: string, position: Vector3, size: Vector3, tag: string): Part
	local zone = Instance.new("Part")
	zone.Name = name
	zone.Anchored = true
	zone.CanCollide = false
	zone.CanTouch = false
	zone.CanQuery = false
	zone.Transparency = 1
	zone.Size = size
	zone.Position = position
	zone.Parent = Workspace
	CollectionService:AddTag(zone, tag)
	return zone
end

return function(TestKit: any)
	TestKit.module("Bat")

	local biome = makeZone("BatTestBiome", Vector3.new(0, 5, 0), Vector3.new(100, 30, 100), "BiomeCombatZone")
	local lobby = makeZone("BatTestLobby", Vector3.new(1000, 5, 0), Vector3.new(40, 30, 40), "LobbySafeZone")
	local entrance = makeZone("BatTestEntrance", Vector3.new(1100, 5, 0), Vector3.new(40, 30, 40), "EntranceStripSafeZone")
	BatService.init()

	TestKit.check(
		"MOCK",
		"SwingBat is registered as an empty intent request through the shared Net router",
		Net.registered.SwingBat ~= nil and #Net.registered.SwingBat.args == 0
	)

	local attackerCharacter = makeCharacter(
		"BatAttackerCharacter",
		Vector3.new(0, 4, 0),
		Vector3.new(0, 0, -1),
		true
	)
	local targetCharacter = makeCharacter(
		"BatTargetCharacter",
		Vector3.new(0, 4, -10),
		Vector3.new(0, 0, 1),
		false
	)
	local attacker = makePlayer("BatAttacker", 22001, attackerCharacter)
	local target = makePlayer("BatTarget", 22002, targetCharacter)
	local players = { attacker, target }
	local dropCalls = 0
	local clockNow = 200

	BatService._test.setClock(function()
		return clockNow
	end)
	BatService._test.setPlayersProvider(function()
		return players
	end)
	BatService._test.setDropper(function(_player, reason, _position)
		if reason == "BatHit" then
			dropCalls += 1
		end
		return false -- target is a non-carrier; hit must still succeed without a stump transition
	end)

	local unconfiguredOk, unconfiguredReason = BatService._test.process(attacker)
	TestKit.check(
		"MOCK",
		"bat attack fails closed until approved range and cone are configured",
		not unconfiguredOk and unconfiguredReason == "bat attack geometry is not configured"
	)

	BatService._test.setGeometryOverride(30, 60)
	local hitOk, hitReason, hitTarget = BatService._test.process(attacker)
	TestKit.check(
		"STUDIO",
		"server selects a visible non-carrier in the biome and resolves one hit",
		hitOk and hitReason == "hit" and hitTarget == target
			and target.attributes.BatVictimImmuneUntil >= clockNow + 2.9
			and BatService._test.isRagdolled(target)
			and dropCalls == 1
	)

	local cooldownOk, cooldownReason = BatService._test.process(attacker)
	TestKit.check(
		"MOCK",
		"accepted bat hit starts the three-second server cooldown",
		not cooldownOk and cooldownReason == "bat is on cooldown"
	)

	task.wait(1.1)
	TestKit.check(
		"STUDIO",
		"one-second minimum ragdoll cleanup restores the target Motor6D and Humanoid",
		not BatService._test.isRagdolled(target)
			and targetCharacter:FindFirstChild("HumanoidRootPart") ~= nil
			and targetCharacter:FindFirstChildOfClass("Humanoid").PlatformStand == false
			and targetCharacter:FindFirstChild("HumanoidRootPart"):FindFirstChild("Waist").Enabled == true
	)

	-- A target inside the safe lobby is never selected, even if geometry and line of sight pass.
	clockNow += 4
	targetCharacter.HumanoidRootPart.Position = lobby.Position
	target.attributes.BatVictimImmuneUntil = nil
	local safeZoneOk, safeZoneReason = BatService._test.process(attacker)
	TestKit.check(
		"STUDIO",
		"targets inside the lobby safe zone cannot be hit",
		not safeZoneOk and safeZoneReason == "no eligible target in range and cone"
	)

	-- An unobstructed target outside the forward cone is not selected.
	clockNow += 4
	targetCharacter.HumanoidRootPart.CFrame = CFrame.new(10, 4, 0)
	target.attributes.BatVictimImmuneUntil = nil
	local coneOk, coneReason = BatService._test.process(attacker)
	TestKit.check(
		"MOCK",
		"targets outside the approved forward cone are rejected",
		not coneOk and coneReason == "no eligible target in range and cone"
	)

	-- Re-enter the biome and place an obstruction between the attacker and target.
	clockNow += 4
	targetCharacter.HumanoidRootPart.CFrame = CFrame.new(0, 4, -10)
	local wall = Instance.new("Part")
	wall.Name = "BatTestObstruction"
	wall.Anchored = true
	wall.CanCollide = true
	wall.Size = Vector3.new(5, 8, 1)
	wall.Position = Vector3.new(0, 4, -5)
	wall.Parent = Workspace
	local blockedOk, blockedReason = BatService._test.process(attacker)
	TestKit.check(
		"STUDIO",
		"server raycast prevents bat hits through solid obstructions",
		not blockedOk and blockedReason == "no eligible target in range and cone"
	)
	wall:Destroy()

	-- Remove the target's immunity and move it beyond the biome volume.
	clockNow += 4
	target.attributes.BatVictimImmuneUntil = nil
	targetCharacter.HumanoidRootPart.Position = Vector3.new(0, 4, -80)
	local outsideOk, outsideReason = BatService._test.process(attacker)
	TestKit.check(
		"STUDIO",
		"targets outside every valid biome combat zone cannot be hit",
		not outsideOk and outsideReason == "no eligible target in range and cone"
	)

	-- Restore the rig and all test-created state.
	BatService._test.reset()
	BatService._test.teardown()
	CollectionService:RemoveTag(biome, "BiomeCombatZone")
	CollectionService:RemoveTag(lobby, "LobbySafeZone")
	CollectionService:RemoveTag(entrance, "EntranceStripSafeZone")
	biome:Destroy()
	lobby:Destroy()
	entrance:Destroy()
	attackerCharacter:Destroy()
	targetCharacter:Destroy()
end
```


## ServerScriptService.Server.Tests.IncomeServiceTests (ModuleScript)

```luau
--!strict
-- Deterministic MOCK tests for server-derived planted-tree income and offline credit.
-- No DataStore, live profile, or Play session is used.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Config = require(ReplicatedStorage.Shared.Config)
local IncomeService = require(script.Parent.Parent.IncomeService)

local function fakePlayer(name: string): any
	local player = {
		Name = name,
		UserId = 31001,
		Parent = Players,
		attributes = {},
	}
	function player:SetAttribute(attributeName: string, value: any)
		self.attributes[attributeName] = value
	end
	return player
end

return function(TestKit: any)
	TestKit.module("Income")

	local starterProfile = {
		axeTier = 1,
		ownedAxes = { ["1"] = true },
		coins = 0,
		lastCreditedAt = 100,
		stats = {},
		plot = {
			expansion = 0,
			planted = {
				{ id = "common-small", biomeTier = 1, rarity = "Common", size = "Small", mutations = {} },
			},
			totems = {},
		},
	}
	local rateOne, perTreeOne = IncomeService.calculatePlotIncome(starterProfile)
	local d80BaseRates = true
	for tier, expected in ipairs({ 1, 10, 100, 1000, 10000, 100000 }) do
		local result = IncomeService.calculateTreeIncome({
			biomeTier = tier,
			rarity = "Common",
			size = "Small",
			mutations = {},
		}, tier)
		if result == nil or result.incomePerSecond ~= expected then
			d80BaseRates = false
		end
	end
	TestKit.check("MOCK", "D80 six-tier Common Small income ladder is 1/10/100/1k/10k/100k", d80BaseRates)
	TestKit.check(
		"MOCK",
		"Tier 1 Common Small tree earns one coin per second with the starter axe",
		rateOne == 1 and perTreeOne["common-small"] == 1
	)

	local higherOwnedProfile = {
		ownedAxes = { ["1"] = true, ["3"] = true },
		axeTier = 1, -- Equipped tier is deliberately lower than highest-owned tier.
		plot = { planted = {
			{ id = "rare-medium", biomeTier = 2, rarity = "Rare", size = "Medium", mutations = {} },
		}, totems = {} },
	}
	local higherOwnedRate = IncomeService.calculatePlotIncome(higherOwnedProfile)
	local lowAxeRate = IncomeService.calculateTreeIncome(higherOwnedProfile.plot.planted[1], 1)
	TestKit.check(
		"MOCK",
		"D56 pays using highest owned axe rather than currently equipped axe",
		math.abs(higherOwnedRate - 26.25) < 0.000001
			and lowAxeRate ~= nil and math.abs(lowAxeRate.incomePerSecond - 2.625) < 0.000001
	)

	local mutationResult = IncomeService.calculateTreeIncome({
		biomeTier = 1,
		rarity = "Common",
		size = "Large",
		mutations = { "Windborne", "Gilded", "Windborne" },
	}, 1)
	TestKit.check(
		"MOCK",
		"distinct mutations multiply income and duplicate mutation types count once",
		mutationResult ~= nil and math.abs(mutationResult.incomePerSecond - 7.5) < 0.000001
	)

	local capped = IncomeService.calculateTreeIncome({
		biomeTier = 1,
		rarity = "Secret",
		size = "Gigantic",
		mutations = { "Windborne", "Gilded", "Stormbark", "Crimson", "Notorious" },
	}, 1)
	TestKit.check(
		"MOCK",
		"the full rarity × size × mutation modifier is capped at forty after multiplication",
		capped ~= nil and capped.effectiveModifier == 40 and capped.incomePerSecond == 40
	)

	local noTotems = { plot = { totems = {} } }
	local tierFiveTotem = { plot = { totems = { ["5"] = 1 } } }
	local tierSixTotem = { plot = { totems = { ["6"] = true } } }
	local bothTotems = { plot = { totems = { ["5"] = 2, ["6"] = 1 } } }
	TestKit.check(
		"MOCK",
		"offline window is eight hours, nine with Tier 5, and ten with the highest Tier 6 extension",
		IncomeService.getOfflineWindowSeconds(noTotems) == 28800
			and IncomeService.getOfflineWindowSeconds(tierFiveTotem) == 32400
			and IncomeService.getOfflineWindowSeconds(tierSixTotem) == 36000
			and IncomeService.getOfflineWindowSeconds(bothTotems) == 36000
	)

	local fractional = { coins = 0, stats = {} }
	local firstCredit = IncomeService._test.addElapsedIncome(fractional, 1, 1.25)
	local secondCredit = IncomeService._test.addElapsedIncome(fractional, 1, 1.25)
	TestKit.check(
		"MOCK",
		"fractional income remainder is retained instead of discarded each second",
		firstCredit == 1 and secondCredit == 1
			and fractional.coins == 2
			and math.abs(fractional.stats.passiveIncomeRemainder - 0.5) < 0.000001
	)

	local profile = {
		coins = 0,
		lastCreditedAt = 100,
		stats = {},
		ownedAxes = { ["1"] = true },
		plot = {
			planted = {
				{ id = "offline-tree", biomeTier = 1, rarity = "Common", size = "Small", mutations = {} },
			},
			totems = {},
		},
	}
	local player = fakePlayer("OfflineIncomeTester")
	IncomeService._test.setDataProvider(function(candidate)
		return if candidate == player then profile else nil
	end)
	local offlineCredit = IncomeService._test.creditPlayer(player, 100 + 86400, true)
	TestKit.check(
		"MOCK",
		"offline accrual is capped to eight hours without an approved offline-extension totem",
		offlineCredit == 28800
			and profile.coins == 28800
			and profile.lastCreditedAt == 86500
			and IncomeService.calculatePlotIncome(profile, player) == 1
	)

	profile.coins = 0
	profile.lastCreditedAt = 100
	profile.plot.totems["6"] = 1
	local extendedCredit = IncomeService._test.creditPlayer(player, 100 + 86400, true)
	TestKit.check(
		"MOCK",
		"the highest owned offline totem extends credit to ten hours, never eleven",
		extendedCredit == 36000 and profile.coins == 36000
	)

	local capProfile = {
		coins = Config.Data.MaxCoins - 1,
		stats = {},
	}
	local atCap = IncomeService._test.addElapsedIncome(capProfile, 100, 1000)
	TestKit.check(
		"MOCK",
		"passive income never exceeds the nine-quadrillion balance cap",
		atCap == 1 and capProfile.coins == Config.Data.MaxCoins
			and capProfile.stats.passiveIncomeRemainder == 0
	)

	IncomeService._test.setTotemBonusProvider(function()
		return 0.45
	end)
	local withTotem = IncomeService.calculateTreeIncome({
		biomeTier = 2,
		rarity = "Rare",
		size = "Medium",
		mutations = {},
	}, 2, 0.45)
	TestKit.check(
		"MOCK",
		"a matching-tier totem bonus multiplies the full tree income modifier",
		withTotem ~= nil and math.abs(withTotem.incomePerSecond - 38.0625) < 0.000001
	)

	IncomeService._test.reset()
end
```


## ServerScriptService.Server.Tests.PlantingServiceTests (ModuleScript)

```luau
--!strict
-- Deterministic MOCK/STUDIO tests for validated specimen planting.
-- Uses temporary empty test Models/Parts only; no production data or visual assets.
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ServerStorage = game:GetService("ServerStorage")
local CollectionService = game:GetService("CollectionService")
local PlantingService = require(script.Parent.Parent.PlantingService)
local ProfileSchema = require(script.Parent.Parent.ProfileSchema)
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(script.Parent.Parent.Net)

local function makePlot(): (Model, Part)
	local plot = Instance.new("Model")
	plot.Name = "Plot_01"
	local ground = Instance.new("Part")
	ground.Name = "PlantingTestGround"
	ground.Anchored = true
	ground.Size = Vector3.new(60, 1, 60)
	ground.Position = Vector3.new(0, 5, 0)
	ground.Parent = plot
	plot.PrimaryPart = ground
	plot.Parent = Workspace
	return plot, ground
end

local function makeCharacter(name: string, position: Vector3): Model
	local character = Instance.new("Model")
	character.Name = name
	local root = Instance.new("Part")
	root.Name = "HumanoidRootPart"
	root.Anchored = true
	root.CanCollide = false
	root.Position = position
	root.Parent = character
	local humanoid = Instance.new("Humanoid")
	humanoid.Parent = character
	character.Parent = Workspace
	return character
end

local function makePlayer(name: string, userId: number, plot: Model, character: Model): any
	return {
		Name = name,
		UserId = userId,
		Parent = Players,
		plotId = "Plot_01",
		plotModel = plot,
		ownsPlot = true,
		Character = character,
	}
end

local function makeTemplateFolder(): Folder
	local folder = Instance.new("Folder")
	folder.Name = Config.Planting.TemplateFolderName
	folder.Parent = ServerStorage
	local model = Instance.new("Model")
	model.Name = "MossOakTemplate"
	model:SetAttribute("SpeciesName", "Moss Oak")
	model:SetAttribute("BiomeTier", 1)
	local trunk = Instance.new("Part")
	trunk.Name = "TemplateRoot"
	trunk.Anchored = true
	trunk.CanCollide = true
	trunk.Size = Vector3.new(2, 3, 2)
	trunk.Parent = model
	model.PrimaryPart = trunk
	model.Parent = folder
	return folder
end

return function(TestKit: any)
	TestKit.module("Planting")
	PlantingService.init()

	local remotesFolder = ReplicatedStorage:FindFirstChild("Remotes")
	local plantSeedRemote = remotesFolder and remotesFolder:FindFirstChild("PlantSeed")
	TestKit.check(
		"STUDIO",
		"PlantSeed is registered as a RemoteEvent through the shared Net router",
		plantSeedRemote ~= nil and plantSeedRemote:IsA("RemoteEvent")
	)

	local plot, ground = makePlot()
	local character = makeCharacter("PlantingTesterCharacter", Vector3.new(0, 8, 5))
	local player = makePlayer("PlantingTester", 32001, plot, character)
	local templateFolder = makeTemplateFolder()
	local profile = {
		seeds = { ["Moss Oak"] = 1 },
		specimens = {
			{
				id = "specimen-seed-001",
				status = "Seed",
				speciesName = "Moss Oak",
				rarity = "Common",
				biomeTier = 1,
				mutations = { "Windborne", "Windborne" },
			},
		},
		plot = { expansion = 0, planted = {}, totems = {} },
	}
	local incomeCredits = 0
	local incomeRecomputes = 0

	PlantingService._test.setDataProvider(function(candidate)
		return if candidate == player then profile else nil
	end)
	PlantingService._test.setPlotProvider({
		getPlotId = function(candidate)
			return if candidate == player then "Plot_01" else nil
		end,
		isOwner = function(candidate, plotId)
			return candidate == player and plotId == "Plot_01"
		end,
		getPlotModel = function(candidate)
			return if candidate == player then plot else nil
		end,
	})
	PlantingService._test.setReachOverride(nil)
	PlantingService._test.setRngProvider(function()
		return 0.1
	end)
	local noReachOk, noReachReason = PlantingService._test.process(player, "specimen-seed-001", Vector3.new(0, 5.5, 0))
	TestKit.check(
		"MOCK",
		"planting fails closed while approved PlantReachStuds is absent",
		not noReachOk and noReachReason == "planting reach is not configured"
			and profile.seeds["Moss Oak"] == 1
			and #profile.plot.planted == 0
	)

	PlantingService._test.setReachOverride(20)
	local plantedOk, plantedReason, plantedRecord = PlantingService._test.process(
		player,
		"specimen-seed-001",
		Vector3.new(0, 0.5, 0)
	)
	local folder = Workspace:FindFirstChild("PlantedTrees")
	local plantedModels = folder and folder:GetChildren() or {}
	TestKit.check(
		"STUDIO",
		"valid seed is planted on the owned plot and retains its original specimen identity",
		plantedOk and plantedReason == "planted"
			and plantedRecord ~= nil
			and plantedRecord.id == "specimen-seed-001"
			and plantedRecord.size == "Small"
			and plantedRecord.sizeMultiplier == 1
			and #plantedRecord.mutations == 1
			and plantedRecord.mutations[1] == "Windborne"
			and profile.seeds["Moss Oak"] == nil
			and #profile.specimens == 0
			and #profile.plot.planted == 1
			and #plantedModels == 1
	)

	local alreadyPlanted, alreadyReason = PlantingService._test.process(
		player,
		"specimen-seed-001",
		Vector3.new(10, 5.5, 0)
	)
	TestKit.check(
		"MOCK",
		"the same specimen cannot be planted twice",
		not alreadyPlanted and alreadyReason == "seed specimen is not available for planting"
	)

	-- Free placement accepts arbitrary ground coordinates; no pad or grid coordinate is required.
	profile.seeds["Moss Oak"] = 1
	table.insert(profile.specimens, {
		id = "specimen-seed-free-position",
		status = "Seed",
		speciesName = "Moss Oak",
		rarity = "Common",
		biomeTier = 1,
		mutations = {},
	})
	local freePositionOk, freePositionReason, freePositionRecord = PlantingService._test.process(
		player,
		"specimen-seed-free-position",
		Vector3.new(10.37, 0.5, -7.23)
	)
	TestKit.check(
		"STUDIO",
		"free placement accepts a non-grid clear-ground position inside the owned plot",
		freePositionOk
			and freePositionReason == "planted"
			and freePositionRecord ~= nil
			and math.abs(freePositionRecord.position.x - 10.37) < 0.001
			and math.abs(freePositionRecord.position.z + 7.23) < 0.001,
		("ok=%s; reason=%s; record=%s; planted=%d; seed=%s"):format(
			tostring(freePositionOk),
			tostring(freePositionReason),
			tostring(freePositionRecord ~= nil),
			#profile.plot.planted,
			tostring(profile.seeds["Moss Oak"])
		)
	)

	profile.seeds["Moss Oak"] = 1
	table.insert(profile.specimens, {
		id = "specimen-seed-edge",
		status = "Seed",
		speciesName = "Moss Oak",
		rarity = "Common",
		biomeTier = 1,
		mutations = {},
	})
	PlantingService._test.setReachOverride(100)
	local edgeOk, edgeReason = PlantingService._test.process(
		player,
		"specimen-seed-edge",
		Vector3.new(29.5, 0.5, 0)
	)
	TestKit.check(
		"STUDIO",
		"free placement rejects a tree footprint that would extend beyond the plot boundary",
		not edgeOk
			and edgeReason == "planting tree footprint extends outside plot bounds"
			and profile.seeds["Moss Oak"] == 1
	)
	PlantingService._test.setReachOverride(20)

	profile.seeds["Moss Oak"] = 1
	table.insert(profile.specimens, {
		id = "specimen-seed-002",
		status = "Seed",
		speciesName = "Moss Oak",
		rarity = "Common",
		biomeTier = 1,
		mutations = {},
	})
	PlantingService._test.setWeatherLuckProvider(function()
		return 4
	end)
	local weatherOk, weatherReason = PlantingService._test.process(
		player,
		"specimen-seed-002",
		Vector3.new(10, 0.5, 0)
	)
	TestKit.check(
		"MOCK",
		"weather Luck ×4 fails closed because its approved size distribution is not yet in Config",
		not weatherOk
			and string.find(weatherReason, "no approved size-odds table", 1, true) ~= nil
			and profile.seeds["Moss Oak"] == 1
			and #profile.specimens == 2,
		("notOk=%s; find=%s; seedEq=%s; specimenEq=%s; reason=%s"):format(
			tostring(not weatherOk),
			tostring(string.find(weatherReason, "no approved size-odds table") ~= nil),
			tostring(profile.seeds["Moss Oak"] == 1),
			tostring(#profile.specimens == 1),
			tostring(weatherReason)
		)
	)

	PlantingService._test.setWeatherLuckProvider(function()
		return 1
	end)
	local foreignPlot = makePlot()
	local otherPlayer = makePlayer("OtherPlotOwner", 32002, foreignPlot, character)
	PlantingService._test.setPlotProvider({
		getPlotId = function(candidate)
			return candidate.plotId
		end,
		isOwner = function(candidate, plotId)
			return candidate == player and candidate.plotId == plotId
		end,
		getPlotModel = function(candidate)
			return candidate.plotModel
		end,
	})
	local wrongPlot = PlantingService._test.process(otherPlayer, "specimen-seed-002", Vector3.new(10, 0.5, 0))
	TestKit.check(
		"MOCK",
		"player cannot plant using another player's plot ownership",
		not wrongPlot
	)
	PlantingService._test.setPlotProvider(nil)
	foreignPlot:Destroy()
	PlantingService._test.setPlotProvider({
		getPlotId = function(candidate)
			return if candidate == player then "Plot_01" else nil
		end,
		isOwner = function(candidate, plotId)
			return candidate == player and plotId == "Plot_01"
		end,
		getPlotModel = function(candidate)
			return if candidate == player then plot else nil
		end,
	})

	local fullProfile = {
		seeds = { ["Moss Oak"] = 1 },
		specimens = {
			{ id = "specimen-seed-full", status = "Seed", speciesName = "Moss Oak", rarity = "Common", biomeTier = 1 },
		},
		plot = { expansion = 0, planted = {
			{ id = "a" }, { id = "b" }, { id = "c" }, { id = "d" },
			{ id = "e" }, { id = "f" }, { id = "g" }, { id = "h" },
		}, totems = {} },
	}
	TestKit.check("MOCK", "starting plot capacity is eight trees", PlantingService._test.getPlotCapacity(fullProfile) == 8)

	local capacityProgressionValid = true
	for expansionLevel = 0, 8 do
		local capacityProfile = { plot = { expansion = expansionLevel } }
		if PlantingService._test.getPlotCapacity(capacityProfile) ~= 8 + expansionLevel * 4 then
			capacityProgressionValid = false
		end
	end
	TestKit.check("MOCK", "eight upgrades add four capacity each and reach exactly 40", capacityProgressionValid)

	local legacyProfile = ProfileSchema.newTemplate()
	legacyProfile.plot.expansion = 10
	local legacyValid = pcall(ProfileSchema.validate, legacyProfile)
	TestKit.check(
		"MOCK",
		"legacy expansion levels remain schema-loadable and are capped at 40 gameplay capacity",
		legacyValid and PlantingService._test.getPlotCapacity(legacyProfile) == 40
	)
	PlantingService._test.setDataProvider(function()
		return fullProfile
	end)
	local fullOk, fullReason = PlantingService._test.process(player, "specimen-seed-full", Vector3.new(20, 5.5, 0))
	TestKit.check(
		"MOCK",
		"planting is rejected when the current plot capacity is full",
		not fullOk and fullReason == "plot is at planted-tree capacity"
	)

	PlantingService._test.reset()
	PlantingService._test.teardown()

	if folder ~= nil then folder:Destroy() end
	if templateFolder.Parent ~= nil then templateFolder:Destroy() end
	plot:Destroy()
	character:Destroy()
	for _, model in ipairs(Workspace:GetDescendants()) do
		if model:IsA("Model") and model:GetAttribute("PlantedTree") == true then
			model:Destroy()
		end
	end
end
```
