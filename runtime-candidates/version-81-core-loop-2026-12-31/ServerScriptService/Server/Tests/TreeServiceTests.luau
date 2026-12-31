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