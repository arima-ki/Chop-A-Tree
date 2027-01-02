# Version 89 Rustudio source snapshot — 2027-01-02

**Place:** ChopATree_Phase0_Test (PlaceId 122381743902063)
**PlaceVersion:** 89
**Capture:** Rustudio Edit mode, saved state; no Play or publish.
**Baseline:** GitHub main at a93570b39bae96f1ae3967ed9ffc7c0643dbc764.
**Purpose:** Exact source snapshot for the Version 89 implementation delta. This is not a complete place export and does not replace the Roblox place.

## `ServerScriptService.Server.Tests.IncomeServiceTests`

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
				{ id = "common-small", Stage = "Growing", biomeTier = 1, rarity = "Common", size = "Small", mutations = {} },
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
			{ id = "rare-medium", Stage = "Growing", biomeTier = 2, rarity = "Rare", size = "Medium", mutations = {} },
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
		"D94 adds distinct mutation bonuses and counts duplicate types once",
		mutationResult ~= nil and math.abs(mutationResult.incomePerSecond - 6.25) < 0.000001
	)
	local additiveExample = IncomeService.calculateTreeIncome({
		biomeTier = 3,
		rarity = "Rare",
		size = "Large",
		mutations = { "Gilded", "Breathfire", "Windborne" },
	}, 3)
	TestKit.check(
		"MOCK",
		"D94 pet-sourced and weather mutations share the same additive ordinary-tree factor",
		additiveExample ~= nil and math.abs(additiveExample.incomePerSecond - 1378.125) < 0.000001
			and math.abs(additiveExample.effectiveModifier - 13.78125) < 0.000001
	)
	local mutationCount = 0
	for _ in pairs(Config.Mutations.IncomeMultiplierByRarity) do mutationCount += 1 end
	TestKit.check(
		"MOCK",
		"all fourteen approved ordinary mutation types are configured",
		mutationCount == 14
	)

	local capped = IncomeService.calculateTreeIncome({
		biomeTier = 1,
		rarity = "Secret",
		size = "Gigantic",
		mutations = { "Windborne", "Gilded", "Stormbark", "Crimson", "Notorious" },
	}, 1)
	TestKit.check(
		"MOCK",
		"the full rarity × size × additive mutation modifier is capped at forty",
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
				{ id = "offline-tree", Stage = "Growing", biomeTier = 1, rarity = "Common", size = "Small", mutations = {} },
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
		"a matching-tier totem bonus applies after the additive mutation factor",
		withTotem ~= nil and math.abs(withTotem.incomePerSecond - 38.0625) < 0.000001
	)

	IncomeService._test.reset()
end
```

## `ServerScriptService.Server.Tests.WateringServiceTests`

```luau
--!strict
-- D77 Watering transaction tests using temporary instances and isolated fake profile data.
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local WateringService = require(script.Parent.Parent.WateringService)

local function makeCharacter(): Model
	local character = Instance.new("Model")
	character.Name = "__WateringTestCharacter"
	local humanoid = Instance.new("Humanoid")
	humanoid.Parent = character
	local root = Instance.new("Part")
	root.Name = "HumanoidRootPart"
	root.Anchored = true
	root.CanCollide = false
	root.Position = Vector3.new(0, 3, 0)
	root.Parent = character
	character.PrimaryPart = root
	character.Parent = Workspace
	return character
end

local function makePlot(): Model
	local plot = Instance.new("Model")
	plot.Name = "__WateringTestPlot"
	local ground = Instance.new("Part")
	ground.Name = "Ground"
	ground.Anchored = true
	ground.Size = Vector3.new(40, 1, 40)
	ground.Parent = plot
	plot.PrimaryPart = ground
	plot.Parent = Workspace
	return plot
end

local function makeBranch(id: string, userId: number, plotId: string): Model
	local folder = Workspace:FindFirstChild("PlantedTrees")
	if folder == nil then
		folder = Instance.new("Folder")
		folder.Name = "PlantedTrees"
		folder.Parent = Workspace
	end
	local model = Instance.new("Model")
	model.Name = "__WateringTestBranch_" .. id
	local root = Instance.new("Part")
	root.Name = "BranchRoot"
	root.Anchored = true
	root.Position = Vector3.new(0, 2, 0)
	root.Parent = model
	model.PrimaryPart = root
	model:SetAttribute("PlantedSpecimenId", id)
	model:SetAttribute("OwnerUserId", userId)
	model:SetAttribute("PlotId", plotId)
	model:SetAttribute("PrePlantedBranch", true)
	model.Parent = folder
	return model
end

local function cloneTable(value: any): any
	if type(value) ~= "table" then return value end
	local copy = {}
	for key, child in pairs(value) do
		copy[cloneTable(key)] = cloneTable(child)
	end
	return copy
end

local function savedRecord(saved: any, id: string): any?
	if type(saved) ~= "table" or type(saved.plot) ~= "table" or type(saved.plot.planted) ~= "table" then return nil end
	for _, record in ipairs(saved.plot.planted) do
		if type(record) == "table" and record.id == id then return record end
	end
	return nil
end

return function(TestKit: any)
	TestKit.module("Watering")
	WateringService._test.reset()
	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local waterSeed = remotes and remotes:FindFirstChild("WaterSeed")
	local committedEvent = remotes and remotes:FindFirstChild("WateringCommitted")
	TestKit.check(
		"STUDIO",
		"WaterSeed request and WateringCommitted response are registered RemoteEvents",
		waterSeed ~= nil and waterSeed:IsA("RemoteEvent")
			and committedEvent ~= nil and committedEvent:IsA("RemoteEvent")
	)
	TestKit.check(
		"STUDIO",
		"WateringService remains initialized after the test reset",
		WateringService._test.isStarted()
	)

	local plot = makePlot()
	local character = makeCharacter()
	local player = { Parent = Players, UserId = 44101, Name = "WateringTestPlayer", Character = character }
	local first = {
		id = "watering-specimen-001",
		qualifyingReturnerUserId = 44101,
		speciesName = "Moss Oak",
		rarity = "Common",
		biomeTier = 1,
		Stage = "PrePlanted",
		SeedLuck = { OnlineSeconds = 0, OfflineSecondsCredited = 0, LastCheckpointAtUnix = os.time() },
		mutations = {},
		position = { x = 0, y = 2, z = 0 },
		yawDegrees = 0,
		plantedAt = os.time(),
		plotId = "Plot_01",
	}
	local second = {
		id = "watering-specimen-ambiguous",
		speciesName = "Moss Oak",
		rarity = "Common",
		biomeTier = 1,
		Stage = "PrePlanted",
		SeedLuck = { OnlineSeconds = 0, OfflineSecondsCredited = 0, LastCheckpointAtUnix = os.time() },
		mutations = {},
		position = { x = 3, y = 2, z = 0 },
		yawDegrees = 0,
		plantedAt = os.time(),
		plotId = "Plot_01",
	}
	local profile = {
		treeIndex = {},
		wateringPot = true,
		luckBoost = { tier = 0, remaining = 0 },
		ownedAxes = { ["1"] = true },
		coins = 0,
		plot = { expansion = 0, planted = { first, second }, totems = {} },
	}
	local savedProfile = cloneTable(profile)
	local branchA = makeBranch(first.id, player.UserId, "Plot_01")
	local branchB = makeBranch(second.id, player.UserId, "Plot_01")
	local rollCount = 0
	local allowSave = true
	local delayed = {}

	WateringService._test.setDataProvider(function(candidate)
		return if candidate == player then profile else nil
	end)
	WateringService._test.setPlotProvider({
		getPlotId = function(candidate) return if candidate == player then "Plot_01" else nil end,
		isOwner = function(candidate, id) return candidate == player and id == "Plot_01" end,
		getPlotModel = function(candidate) return if candidate == player then plot else nil end,
	})
	WateringService._test.setPotValidator(function(candidate) return candidate == player end)
	WateringService._test.setReachOverride(20)
	WateringService._test.setModelProvider(function(id)
		if id == first.id then return branchA end
		if id == second.id then return branchB end
		return nil
	end)
	WateringService._test.setLuckProvider(function()
		return { weatherLuck = 4 }
	end)
	WateringService._test.setRollProvider(function(_luck)
		rollCount += 1
		return { name = "Large", multiplier = 2.5 }
	end)
	WateringService._test.setTimeProvider(function() return 5000 end)
	WateringService._test.setSaveProvider(function(_player, check)
		if not allowSave then return false end
		savedProfile = cloneTable(profile)
		return check(savedProfile)
	end)
	WateringService._test.setDelayProvider(function(_seconds, callback)
		table.insert(delayed, callback)
	end)

	local committed, reason, locked = WateringService._test.water(player, first.id)
	local savedFirstWatering = savedRecord(savedProfile, first.id)
	TestKit.check(
		"MOCK",
		"first request stores a server-generated Watering result before presentation",
		committed and reason == "watering committed"
			and first.Stage == "Watering"
			and locked.RolledSize == "Large"
			and math.abs(locked.LockedLuckValue - 4.4) < 0.000001
			and locked.LockedLuckSource == "BranchLuck+Weather"
			and rollCount == 1
			and savedFirstWatering ~= nil
			and savedFirstWatering.Stage == "Watering"
			and savedFirstWatering.Watering.RolledSize == "Large"
	)
	local duplicate, duplicateReason = WateringService._test.water(player, first.id)
	TestKit.check(
		"MOCK",
		"repeated request reuses the stored roll and does not require a second roll",
		duplicate and duplicateReason == "watering committed" and rollCount == 1
			and first.Watering.RolledSize == "Large"
	)
	local growing = WateringService._test.completeGrowing(player, first.id)
	local savedGrowing = savedRecord(savedProfile, first.id)
	TestKit.check(
		"MOCK",
		"Growing begins only after the second save confirmation and uses the locked size",
		growing and first.Stage == "Growing" and first.size == "Large"
			and first.sizeMultiplier == 2.5 and first.GrowingCommitPending == nil
			and first.Watering.RolledSize == "Large"
			and savedGrowing ~= nil
			and savedGrowing.Stage == "Growing"
			and savedGrowing.GrowingCommitPending == true
			and savedProfile.treeIndex["Moss Oak"] ~= nil
			and savedProfile.treeIndex["Moss Oak"].firstUnlockedAt == 5000
			and savedProfile.treeIndex["Moss Oak"].rarity == "Common"
			and savedProfile.treeIndex["Moss Oak"].baseIncomeMultiplier == 1
	)

	allowSave = false
	local ambiguous, ambiguousReason, ambiguousRecord = WateringService._test.water(player, second.id)
	local rollsAfterAmbiguous = rollCount
	local savedSecondBeforeRetry = savedRecord(savedProfile, second.id)
	allowSave = true
	local retried, retryReason = WateringService._test.water(player, second.id)
	local savedSecondAfterRetry = savedRecord(savedProfile, second.id)
	TestKit.check(
		"MOCK",
		"unconfirmed Watering save retains and retries the same locked result",
		not ambiguous and string.find(ambiguousReason, "pending save", 1, true) ~= nil
			and ambiguousRecord ~= nil and second.Stage == "Watering"
			and savedSecondBeforeRetry ~= nil and savedSecondBeforeRetry.Stage == "PrePlanted"
			and retried and retryReason == "watering committed" and rollCount == rollsAfterAmbiguous
			and savedSecondAfterRetry ~= nil and savedSecondAfterRetry.Stage == "Watering"
			and savedSecondAfterRetry.Watering.RolledSize == "Large"
	)

	WateringService._test.reset()
	branchA:Destroy()
	branchB:Destroy()
	plot:Destroy()
	character:Destroy()
	local folder = Workspace:FindFirstChild("PlantedTrees")
	if folder ~= nil and #folder:GetChildren() == 0 then folder:Destroy() end
end
```

## `ServerScriptService.Server.Tests.MutationServiceTests`

```luau
--!strict
-- MOCK tests for D95 mutation commits. Uses an in-memory profile and injected save/RNG providers.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Config = require(ReplicatedStorage.Shared.Config)
local Server = script.Parent.Parent
local MutationService = require(Server.MutationService)
local Transitions = require(Server.SpecimenTransitionService)

local function cloneTable(value: any): any
	if type(value) ~= "table" then return value end
	local copy = {}
	for key, child in pairs(value) do
		copy[cloneTable(key)] = cloneTable(child)
	end
	return copy
end

local function countMutation(record: any, wanted: string): number
	local count = 0
	for _, name in ipairs(record.mutations or {}) do
		if name == wanted then count += 1 end
	end
	return count
end

return function(TestKit: any)
	TestKit.module("Mutation")
	MutationService._test.reset()
	Transitions._test.reset()

	local player = { UserId = 67001 }
	local record = {
		id = "mutation-test-branch",
		speciesName = "Moss Oak",
		rarity = "Rare",
		Stage = "PrePlanted",
		mutations = {},
	}
	local profile = { plot = { planted = { record } } }
	local rollCalls = 0
	local saveAllowed = true

	MutationService._test.setDataProvider(function(candidate)
		return if candidate == player then profile else nil
	end)
	MutationService._test.setSaveProvider(function(_candidate, check)
		if not saveAllowed then return false end
		return check(cloneTable(profile))
	end)
	MutationService._test.setRandomProvider(function()
		rollCalls += 1
		return 0.01
	end)

	local applied, appliedReason = MutationService._test.tryApply(player, record.id, "Windborne", 0.5)
	TestKit.check("MOCK", "successful mutation is attached exactly once and save-confirmed",
		applied and string.find(appliedReason, "save confirmed", 1, true) ~= nil
			and countMutation(record, "Windborne") == 1)

	local rollsAfterSuccess = rollCalls
	local repeated, repeatedReason = MutationService._test.tryApply(player, record.id, "Windborne", 0.5)
	TestKit.check("MOCK", "existing mutation is checked before RNG and cannot duplicate",
		repeated and string.find(repeatedReason, "already acquired", 1, true) ~= nil
			and rollCalls == rollsAfterSuccess and countMutation(record, "Windborne") == 1)

	local distinct = MutationService._test.tryApply(player, record.id, "Breathfire", 0.5)
	TestKit.check("MOCK", "different mutation types accumulate on the same Pre-planted specimen",
		distinct and countMutation(record, "Windborne") == 1 and countMutation(record, "Breathfire") == 1)

	MutationService._test.setRandomProvider(function()
		rollCalls += 1
		return 0.9
	end)
	local failedChance = MutationService._test.tryApply(player, record.id, "Gilded", 0.1)
	TestKit.check("MOCK", "failed mutation chance does not attach a mutation",
		not failedChance and countMutation(record, "Gilded") == 0)
	MutationService._test.setRandomProvider(function()
		rollCalls += 1
		return 0.01
	end)
	local retryChance = MutationService._test.tryApply(player, record.id, "Gilded", 0.1)
	TestKit.check("MOCK", "failed chance can retry at a later eligible opportunity",
		retryChance and countMutation(record, "Gilded") == 1)

	local rollsBeforeProviderCommit = rollCalls
	local providerCommit = MutationService._test.commitProviderResult(player, record.id, "Tempest Crown")
	TestKit.check("MOCK", "provider-rolled success commits without a second per-specimen RNG roll",
		providerCommit and rollCalls == rollsBeforeProviderCommit
			and countMutation(record, "Tempest Crown") == 1)

	local rollsBeforeAmbiguous = rollCalls
	saveAllowed = false
	local pending = MutationService._test.tryApply(player, record.id, "Stormbark", 0.5)
	saveAllowed = true
	local pendingRetry = MutationService._test.tryApply(player, record.id, "Stormbark", 0.5)
	TestKit.check("MOCK", "unknown save outcome retries confirmation without another RNG roll",
		not pending and pendingRetry and rollCalls == rollsBeforeAmbiguous + 1
			and countMutation(record, "Stormbark") == 1)

	local rollsBeforeLock = rollCalls
	local acquired = Transitions.acquire(player, record.id)
	local locked = MutationService._test.tryApply(player, record.id, "Crimson", 0.5)
	Transitions.release(player, record.id)
	TestKit.check("MOCK", "watering/shared specimen lock rejects concurrent mutation before RNG",
		acquired and not locked and rollCalls == rollsBeforeLock
			and countMutation(record, "Crimson") == 0)

	record.Stage = "Growing"
	local afterWatering = MutationService._test.tryApply(player, record.id, "Notorious", 0.5)
	TestKit.check("MOCK", "mutations are rejected after the Pre-planted window closes",
		not afterWatering and countMutation(record, "Notorious") == 0)

	local mutationCount = 0
	for _ in pairs(Config.Mutations.IncomeMultiplierByRarity) do mutationCount += 1 end
	TestKit.check("MOCK", "the mutation service accepts the full approved ordinary catalogue",
		mutationCount == 14)

	Transitions._test.reset()
	MutationService._test.reset()
end
```

## `ServerScriptService.Server.Tests.BranchLuckServiceTests`

```luau
--!strict
-- D77/C60/D81 deterministic MOCK tests: no DataStore, live profile, Tool or asset.
local BranchLuckService = require(script.Parent.Parent.BranchLuckService)
return function(TestKit: any)
	TestKit.module("BranchLuck")
	local zero = BranchLuckService.getActiveEquivalentMinutes(0, 0)
	local offlineTime = BranchLuckService.getActiveEquivalentMinutes(0, 28800)
	local mixed = BranchLuckService.getActiveEquivalentMinutes(3600, 28800)
	local cap = BranchLuckService.getActiveEquivalentMinutes(32400, 28800)
	TestKit.check("MOCK", "D77 T applies 30% offline credit once and caps at 540 active-equivalent minutes",
		zero == 0 and offlineTime == 144 and mixed == 204 and cap == 540)

	local fresh = BranchLuckService.calculateMultiplier(0, 0)
	local twenty = BranchLuckService.calculateMultiplier(20 * 60, 0)
	local oneHour = BranchLuckService.calculateMultiplier(60 * 60, 0)
	local eightOffline = BranchLuckService.calculateMultiplier(0, 8 * 60 * 60)
	local nineHours = BranchLuckService.calculateMultiplier(9 * 60 * 60, 0)
	TestKit.check("MOCK", "D81 curve matches fresh, 20m, 1h, 8h-offline and 9h reference values",
		fresh ~= nil and math.abs(fresh - 1.10) < 0.00001
			and twenty ~= nil and math.abs(twenty - 2.46) < 0.02
			and oneHour ~= nil and math.abs(oneHour - 4.69) < 0.02
			and eightOffline ~= nil and math.abs(eightOffline - 7.83) < 0.02
			and nineHours ~= nil and math.abs(nineHours - 11.70) < 0.02)

	local paidFresh, paidFreshSource = BranchLuckService.getEffectiveLuck(1.10, true, nil, nil, nil)
	local stacked, stackedSource = BranchLuckService.getEffectiveLuck(4.69, true, 7, 8, nil)
	local eventStack, eventSource = BranchLuckService.getEffectiveLuck(4.69, false, 6, 5, 7)
	local workedExample, workedSource = BranchLuckService.getEffectiveLuck(7.99, true, 1.25, 1.50, 1.30, "Bloodmoon")
	local ignoredLowSource = BranchLuckService.getEffectiveLuck(2, false, 0.5, nil, nil)
	TestKit.check("MOCK", "D93 adds each external bonus above ×1.00 over Branch Luck",
		math.abs(paidFresh - 2.20) < 0.000001 and paidFreshSource == "BranchLuck+PaidLuck"
			and math.abs(stacked - 70.35) < 0.000001
			and stackedSource == "BranchLuck+PaidLuck+Weather+Pet"
			and math.abs(eventStack - 75.04) < 0.000001
			and eventSource == "BranchLuck+Weather+Pet+Event")
	TestKit.check("MOCK", "D93 worked example resolves to ×24.3695 and ignores invalid sub-one sources",
		math.abs(workedExample - 24.3695) < 0.000001
			and workedSource == "BranchLuck+PaidLuck+Weather+Pet+Event"
			and ignoredLowSource == 2)

	local weights, total = BranchLuckService.getSizeWeights(2)
	local sum = 0
	if weights ~= nil then for _, entry in ipairs(weights) do sum += entry.weight end end
	TestKit.check("MOCK", "D77 size weights use 80 / 15L / 4.5L / 0.5L with total 80+20L",
		weights ~= nil and total == 120 and sum == 120
			and weights[1].weight == 80 and weights[2].weight == 30
			and weights[3].weight == 9 and weights[4].weight == 1)

	local small = BranchLuckService.rollSize(1.1, 0)
	local _, startTotal = BranchLuckService.getSizeWeights(1.1)
	local gigantic = BranchLuckService.rollSize(1.1, startTotal - 0.000001)
	TestKit.check("MOCK", "size roll maps normalized distribution endpoints to Small and Gigantic",
		small ~= nil and small.name == "Small" and small.multiplier == 1
			and gigantic ~= nil and gigantic.name == "Gigantic" and gigantic.multiplier == 5)

	local offlineRecord = { Stage = "PrePlanted", SeedLuck = { OnlineSeconds = 120, OfflineSecondsCredited = 28790, LastCheckpointAtUnix = 1000 } }
	local credit = BranchLuckService.applyOfflineCredit(offlineRecord, 2000)
	TestKit.check("MOCK", "offline credit is cumulative and cannot exceed 28,800 actual seconds",
		credit == 10 and offlineRecord.SeedLuck.OfflineSecondsCredited == 28800 and offlineRecord.SeedLuck.LastCheckpointAtUnix == 2000)

	local onlineRecord = { Stage = "PrePlanted", SeedLuck = { OnlineSeconds = 100, OfflineSecondsCredited = 0, LastCheckpointAtUnix = 1000 } }
	local state = { lastClock = 25 }
	local flushed = BranchLuckService._test.flushRecord(onlineRecord, state, 55, 1060)
	TestKit.check("MOCK", "online time checkpoints from a monotonic server clock",
		flushed == 30 and onlineRecord.SeedLuck.OnlineSeconds == 130 and onlineRecord.SeedLuck.LastCheckpointAtUnix == 1060 and state.lastClock == 55)
	TestKit.check("MOCK", "negative time input is rejected", BranchLuckService.calculateMultiplier(-1, 0) == nil)
end
```
