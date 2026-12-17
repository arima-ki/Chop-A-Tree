--!strict
-- F2 regression candidate. Studio-only; uses Net.simulate and a real local Studio Player.
-- No DataStore, analytics, purchase, or production gameplay service is touched.
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local Net = require(script.Parent.Parent.Net)

local function run()
	assert(RunService:IsStudio(), "NetRateStrikePolicyTests is Studio-only.")
	local player = Players:GetPlayers()[1]
	assert(player ~= nil, "A local Studio Player is required.")

	Net.init()
	Net._test.cleanup(player)
	local remoteName = "Phase0NetRateStrikePolicyTest"
	Net.register(remoteName, {
		args = { Net.t.string(12) },
		rate = { count = 3, per = 5 },
		handler = function() end,
	})

	local checks = {}
	local function check(name: string, passed: boolean, detail: string?)
		table.insert(checks, { name = name, passed = passed == true, detail = detail })
	end
	local now = 100
	Net._test.setClock(function() return now end)

	-- Ordinary burst: the token bucket drops seven calls, but none add strikes.
	local burstAccepted = 0
	local burstDropped = 0
	for _ = 1, 10 do
		local ok = Net.simulate(remoteName, player, "burst")
		if ok then burstAccepted += 1 else burstDropped += 1 end
	end
	check("10-call burst is limited to 3 accepted and 7 dropped", burstAccepted == 3 and burstDropped == 7)
	check("ordinary burst adds zero strikes", Net._test.state(player).strikes == 0)

	-- Payload validation must happen before rate limiting. An invalid request is
	-- rejected and struck even after the valid-call token bucket has been emptied.
	Net._test.cleanup(player)
	now = 150
	for _ = 1, 3 do Net.simulate(remoteName, player, "valid") end
	local invalidWhileLimited = Net.simulate(remoteName, player, 123)
	check("malformed payload is rejected after tokens are exhausted", invalidWhileLimited == false)
	check("malformed payload still adds a strike before rate limiting", Net._test.state(player).strikes == 1)
	local validWhileLimited = Net.simulate(remoteName, player, "valid")
	check("valid over-limit request is dropped without an extra strike", validWhileLimited == false and Net._test.state(player).strikes == 1)

	-- With 3/5 s and a 60 s window, 36 calls are allowed and 108 is the 3x threshold.
	Net._test.cleanup(player)
	now = 200
	for _ = 1, 108 do Net.simulate(remoteName, player, "sustained") end
	check("exactly 3x allowed attempts adds no strike", Net._test.state(player).strikes == 0)
	Net.simulate(remoteName, player, "sustained")
	check("the first attempt beyond 3x adds one strike", Net._test.state(player).strikes == 1)

	-- Ordinary malformed requests still add strikes immediately.
	Net._test.cleanup(player)
	now = 300
	local invalidAccepted = Net.simulate(remoteName, player, 123)
	check("wrong payload type is rejected", invalidAccepted == false)
	check("invalid payload still adds one strike", Net._test.state(player).strikes == 1)

	-- The 25th sustained-abuse strike reaches the existing kick threshold.
	Net._test.cleanup(player)
	now = 400
	local kickCount = 0
	Net._test.setKick(function(_player: Player, _message: string)
		kickCount += 1
	end)
	for _ = 1, 133 do Net.simulate(remoteName, player, "sustained") end
	check("25th over-threshold call triggers one kick", kickCount == 1)

	-- Abuse counters and strikes reset after the configured 60-second window.
	Net._test.resetKick()
	Net._test.cleanup(player)
	now = 500
	for _ = 1, 109 do Net.simulate(remoteName, player, "sustained") end
	check("first abuse window records one strike", Net._test.state(player).strikes == 1)
	now = 561
	for _ = 1, 109 do Net.simulate(remoteName, player, "sustained") end
	check("new abuse window does not inherit the prior strike window", Net._test.state(player).strikes == 1)

	Net._test.cleanup(player)
	Net._test.resetClock()
	Net._test.resetKick()

	local passed = 0
	local failed = 0
	for _, item in ipairs(checks) do
		if item.passed then passed += 1 else failed += 1 end
	end
	local remotes = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
	local testRemote = remotes and remotes:FindFirstChild(remoteName)
	if testRemote then testRemote:Destroy() end
	return { total = #checks, passed = passed, failed = failed, checks = checks }
end

return run
