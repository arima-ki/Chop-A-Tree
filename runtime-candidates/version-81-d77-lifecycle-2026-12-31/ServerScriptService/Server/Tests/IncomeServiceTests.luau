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

	local stageProfile = {
		ownedAxes = { ["1"] = true },
		plot = { totems = {}, planted = {
			{ id = "waiting-branch", Stage = "PrePlanted", biomeTier = 1, rarity = "Common", mutations = {} },
			{ id = "watering-branch", Stage = "Watering", biomeTier = 1, rarity = "Common", size = "Gigantic", mutations = {} },
			{ id = "growing-tree", Stage = "Growing", biomeTier = 1, rarity = "Common", size = "Small", mutations = {} },
			{ id = "pending-tree", Stage = "Growing", GrowingCommitPending = true, biomeTier = 1, rarity = "Common", size = "Gigantic", mutations = {} },
		} },
	}
	local stageRate, stageTrees = IncomeService.calculatePlotIncome(stageProfile)
	TestKit.check(
		"MOCK",
		"only Growing specimens earn passive income; PrePlanted and Watering are excluded",
		stageRate == 1 and stageTrees["growing-tree"] == 1
			and stageTrees["waiting-branch"] == nil and stageTrees["watering-branch"] == nil
			and stageTrees["pending-tree"] == nil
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
		"a matching-tier totem bonus multiplies the full tree income modifier",
		withTotem ~= nil and math.abs(withTotem.incomePerSecond - 38.0625) < 0.000001
	)

	IncomeService._test.reset()
end