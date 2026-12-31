--!strict
-- Studio-only regression suite for the approved Net rate-limit policy.
-- No DataStore, purchase, receipt, or production profile operations.
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local Net = require(script.Parent.Parent.Net)
local Config = require(game:GetService("ReplicatedStorage").Shared.Config)

local function run()
	assert(RunService:IsStudio(), "NetRateStrikePolicyTests is Studio-only.")
	local player = Players:GetPlayers()[1]
	assert(player ~= nil, "A local Studio Player is required.")

	Net.init()
	Net._test.cleanup(player)

	local checks = {}
	local function check(name: string, passed: boolean)
		table.insert(checks, { name = name, passed = passed == true })
	end

	local now = 100
	Net._test.setClock(function() return now end)

	local burstName = "P1A4_RatePolicy_Burst"
	local burstAccepted = 0
	Net.register(burstName, {
		args = { Net.t.integer(1, 10) },
		rate = Config.RateLimits.SwingAxe,
		handler = function()
			burstAccepted += 1
		end,
	})

	local accepted, limited = 0, 0
	for _ = 1, 10 do
		local ok, reason = Net.simulate(burstName, player, 5)
		if ok then
			accepted += 1
		elseif reason == "rate limited" then
			limited += 1
		end
	end
	check("ordinary 10-call SwingAxe burst accepts 2 and drops 8", accepted == 2 and limited == 8)
	check("ordinary burst adds no rate-limit strikes", Net._test.state(player).strikes == 0)
	check("only accepted requests reach the handler", burstAccepted == 2)

	Net._test.cleanup(player)
	now = 200
	for _ = 1, 3 do Net.simulate(burstName, player, 5) end
	local malformedAfterExhaustion, malformedReason = Net.simulate(burstName, player, "bad")
	local validOverLimit, overLimitReason = Net.simulate(burstName, player, 5)
	check("malformed payload is validated before rate-limit handling",
		malformedAfterExhaustion == false and malformedReason == "argument 1 invalid")
	check("malformed payload still adds one strike", Net._test.state(player).strikes == 1)
	check("valid over-limit request is dropped without an ordinary-burst strike",
		validOverLimit == false and overLimitReason == "rate limited" and Net._test.state(player).strikes == 1)

	Net._test.cleanup(player)
	now = 300
	local invalidFirst = Net.simulate(burstName, player, "bad")
	local valid1 = Net.simulate(burstName, player, 1)
	local valid2 = Net.simulate(burstName, player, 2)
	local valid3 = Net.simulate(burstName, player, 3)
	check("invalid request is rejected and struck", invalidFirst == false and Net._test.state(player).strikes == 1)
	check("invalid request does not consume a valid-call token", valid1 == true and valid2 == true and valid3 == false and Net._test.state(player).strikes == 1)

	Net._test.cleanup(player)
	now = 400
	local extra = Net.simulate(burstName, player, 1, 2)
	local missing = Net.simulate(burstName, player)
	check("extra argument is rejected", extra == false)
	check("missing argument is rejected", missing == false)
	check("both argument-count errors add strikes", Net._test.state(player).strikes == 2)

	local thresholdName = "P1A4_RatePolicy_Threshold"
	Net._test.cleanup(player)
	now = 500
	Net.register(thresholdName, {
		args = { Net.t.integer(1, 10) },
		rate = { count = 1, per = 60 },
		handler = function() end,
	})
	local thresholdResults = {}
	for i = 1, 3 do
		thresholdResults[i] = Net.simulate(thresholdName, player, 5)
	end
	local strikesAtThreeAttempts = Net._test.state(player).strikes
	thresholdResults[4] = Net.simulate(thresholdName, player, 5)
	check("calls at 2x and 3x allowance are dropped without strikes",
		thresholdResults[1] == true and thresholdResults[2] == false
			and thresholdResults[3] == false and strikesAtThreeAttempts == 0)
	check("first rate-limited call above 3x allowance adds one strike",
		thresholdResults[4] == false and Net._test.state(player).strikes == 1)

	now = 560
	local boundaryAccepted = Net.simulate(thresholdName, player, 5)
	local boundarySecond = Net.simulate(thresholdName, player, 5)
	check("exact 60-second boundary remains inside the strike window",
		boundaryAccepted == true and boundarySecond == false
			and Net._test.state(player).strikes == 2)

	now = 621
	local resetAccepted = Net.simulate(thresholdName, player, 5)
	local resetSecond = Net.simulate(thresholdName, player, 5)
	local resetThird = Net.simulate(thresholdName, player, 5)
	check("rate-attempt window resets after more than 60 seconds",
		resetAccepted == true and resetSecond == false and resetThird == false
			and Net._test.state(player).strikes == 2)
	local resetFourth = Net.simulate(thresholdName, player, 5)
	check("new window requires exceeding 3x again and expired strikes reset",
		resetFourth == false and Net._test.state(player).strikes == 1)

	local kickName = "P1A4_RatePolicy_Kick"
	Net._test.cleanup(player)
	now = 700
	local kickCount = 0
	Net._test.setKick(function()
		kickCount += 1
	end)
	Net.register(kickName, {
		args = { Net.t.integer(1, 10) },
		rate = { count = 1, per = 60 },
		handler = function() end,
	})
	for _ = 1, 28 do Net.simulate(kickName, player, 5) end
	check("25 over-3x strikes reach the configured kick threshold once", kickCount == 1)

	Net._test.cleanup(player)
	Net._test.resetKick()
	Net._test.resetClock()
	local remotes = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
	if remotes then
		for _, name in ipairs({ burstName, thresholdName, kickName }) do
			local remote = remotes:FindFirstChild(name)
			if remote then remote:Destroy() end
		end
	end
	local cleanupState = Net._test.state(player)
	check("player cleanup clears token buckets and rate windows",
		cleanupState.buckets == 0 and cleanupState.rateWindows == 0)

	local passed = 0
	for _, item in ipairs(checks) do
		if item.passed then passed += 1 end
	end
	return {
		total = #checks,
		passed = passed,
		failed = #checks - passed,
		checks = checks,
	}
end

return run