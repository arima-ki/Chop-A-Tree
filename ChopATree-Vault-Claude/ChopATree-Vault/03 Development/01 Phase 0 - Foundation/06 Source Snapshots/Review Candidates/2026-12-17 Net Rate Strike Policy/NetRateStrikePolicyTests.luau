--!strict
-- Studio-only regression for the documented Net validation order.
-- Preserves existing rate-limit strike behavior; no DataStore, receipt, or purchase code.
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local Net = require(script.Parent.Parent.Net)

local function run()
	assert(RunService:IsStudio(), "NetValidationOrderTests is Studio-only.")
	local player = Players:GetPlayers()[1]
	assert(player ~= nil, "A local Studio Player is required.")

	Net.init()
	Net._test.cleanup(player)
	local remoteName = "Phase0NetValidationOrderTest"
	Net.register(remoteName, {
		args = { Net.t.string(12) },
		rate = { count = 3, per = 5 },
		handler = function() end,
	})

	local checks = {}
	local function check(name: string, passed: boolean)
		table.insert(checks, { name = name, passed = passed == true })
	end
	local now = 100
	Net._test.setClock(function() return now end)

	-- Existing behavior is preserved: 3 accepted, 7 rate-limited and struck.
	local accepted, rejected = 0, 0
	for _ = 1, 10 do
		local ok = Net.simulate(remoteName, player, "burst")
		if ok then accepted += 1 else rejected += 1 end
	end
	check("ten-call burst remains 3 accepted / 7 rate-limited", accepted == 3 and rejected == 7)
	check("existing rate-limit strike behavior is preserved", Net._test.state(player).strikes == 7)

	-- A malformed request after the bucket is empty is still validated first.
	Net._test.cleanup(player)
	now = 200
	for _ = 1, 3 do Net.simulate(remoteName, player, "valid") end
	local malformed = Net.simulate(remoteName, player, 123)
	check("malformed payload is rejected after bucket exhaustion", malformed == false)
	check("malformed payload adds its validation strike", Net._test.state(player).strikes == 1)
	local validOverLimit = Net.simulate(remoteName, player, "valid")
	check("valid over-limit request is still rejected", validOverLimit == false)
	check("valid over-limit request keeps existing strike behavior", Net._test.state(player).strikes == 2)

	-- Invalid requests do not consume rate tokens because validation precedes bucket access.
	Net._test.cleanup(player)
	now = 300
	local invalidFirst = Net.simulate(remoteName, player, 123)
	local valid1 = Net.simulate(remoteName, player, "one")
	local valid2 = Net.simulate(remoteName, player, "two")
	local valid3 = Net.simulate(remoteName, player, "three")
	check("invalid payload is rejected before any valid request", invalidFirst == false)
	check("three valid calls still fit the full bucket after one invalid call", valid1 == true and valid2 == true and valid3 == true)

	-- Invalid argument count remains rejected and struck.
	Net._test.cleanup(player)
	now = 400
	local extra = Net.simulate(remoteName, player, "one", "extra")
	local missing = Net.simulate(remoteName, player)
	check("extra argument is rejected", extra == false)
	check("missing argument is rejected", missing == false)
	check("both argument-count errors are struck", Net._test.state(player).strikes == 2)

	Net._test.cleanup(player)
	Net._test.resetClock()
	local remotes = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
	local testRemote = remotes and remotes:FindFirstChild(remoteName)
	if testRemote then testRemote:Destroy() end

	local passed = 0
	for _, item in ipairs(checks) do
		if item.passed then passed += 1 end
	end
	return { total = #checks, passed = passed, failed = #checks - passed, checks = checks }
end

return run
