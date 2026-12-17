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
		Analytics.custom(player, "AnalyticsSelfTest", 5) == true
	)
	local recent = Analytics.recent[#Analytics.recent]
	check(
		"successful custom event is recorded",
		recent ~= nil and recent.kind == "custom" and recent.name == "AnalyticsSelfTest"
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
		Analytics.custom(player, "AnalyticsSelfTest", 9) == false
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
		if Analytics.custom(player, "AnalyticsSelfTest", index) then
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
		Analytics.custom(player, "AnalyticsSelfTest", 999) == true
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