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
	local paidHour, paidHourSource = BranchLuckService.getEffectiveLuck(4.69, true, 7, 8, nil)
	local eventLuck, eventSource = BranchLuckService.getEffectiveLuck(4.69, false, 6, 5, 7)
	TestKit.check("MOCK", "paid Luck doubles Branch Luck before weather, pet and event comparison",
		math.abs(paidFresh - 2.20) < 0.000001 and paidFreshSource == "PaidLuck"
			and math.abs(paidHour - 9.38) < 0.000001 and paidHourSource == "PaidLuck"
			and eventLuck == 7 and eventSource == "Event")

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
