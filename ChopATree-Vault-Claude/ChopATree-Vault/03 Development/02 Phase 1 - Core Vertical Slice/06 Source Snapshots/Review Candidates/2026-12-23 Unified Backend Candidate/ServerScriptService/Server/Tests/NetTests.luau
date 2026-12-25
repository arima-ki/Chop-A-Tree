--!strict
-- Net: validation, rate limiting, strikes and kicks, handler isolation. Uses the real Player in a Studio run
-- plus Net's test seams (deterministic clock, captured kicks), so no client is needed.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local server = script.Parent.Parent
local Net = require(server.Net)
local Config = require(ReplicatedStorage.Shared.Config)
local TestKit = require(script.Parent.TestKit)

local check, skip, info = TestKit.check, TestKit.skip, TestKit.info
local t = Net.t

local function all(validator: Net.Validator, values: { any }, expected: boolean): boolean
	for _, value in ipairs(values) do
		if validator(value) ~= expected then
			return false
		end
	end
	return true
end

local function run(player: Player)
	Net.init()
	Net._test.resetStrikes(player)
	local limit = Config.Net.StrikesBeforeKick

	-- 1. Existing checks (kept) ---------------------------------------------------------------------------
	local handled, lastSender, lastN, lastS = 0, nil :: Player?, nil :: number?, nil :: string?
	Net.register("TestEcho", {
		args = { t.integer(1, 10), t.string(20) },
		rate = { count = 100, per = 60 },
		handler = function(sender: Player, n: any, s: any)
			handled += 1
			lastSender, lastN, lastS = sender, n, s
		end,
	})
	check("STUDIO", "valid call is accepted", (Net.simulate("TestEcho", player, 5, "hi")))
	check("STUDIO", "wrong type is rejected", not (Net.simulate("TestEcho", player, "5", "hi")))
	check("STUDIO", "out-of-range is rejected", not (Net.simulate("TestEcho", player, 11, "hi")))
	check("STUDIO", "extra argument is rejected", not (Net.simulate("TestEcho", player, 5, "hi", 1)))
	check("STUDIO", "NaN is rejected", not (Net.simulate("TestEcho", player, 0 / 0, "hi")))
	check("STUDIO", "missing argument is rejected", not (Net.simulate("TestEcho", player, 5)))
	check("STUDIO", "over-long string is rejected", not (Net.simulate("TestEcho", player, 5, string.rep("x", 21))))
	task.wait()
	check("STUDIO", "handler ran only for the valid call", handled == 1)
	check("STUDIO", "handler receives the sender and the validated arguments", lastSender == player and lastN == 5 and lastS == "hi")
	Net.register("TestRate", { args = {}, rate = { count = 2, per = 60 }, handler = function() end })
	local r1 = Net.simulate("TestRate", player)
	local r2 = Net.simulate("TestRate", player)
	local r3 = Net.simulate("TestRate", player)
	check("STUDIO", "third call inside the window is rate limited", r1 and r2 and not r3)
	check("STUDIO", "duplicate remote name is refused", not pcall(Net.register, "TestEcho", { args = {}, handler = function() end }))
	Net._test.resetStrikes(player)

	-- 2. Validator boundaries and malformed values ---------------------------------------------------------
	local nan, inf = 0 / 0, math.huge
	local junk: { any } = { "5", true, {}, print, Vector3.zero }
	check("MOCK", "integer(1,10) accepts the boundaries 1, 5, 10", all(t.integer(1, 10), { 1, 5, 10 }, true))
	check("MOCK", "integer(1,10) rejects 0, 11, 5.5, -1, NaN and infinity", all(t.integer(1, 10), { 0, 11, 5.5, -1, nan, inf, -inf }, false))
	check("MOCK", "integer rejects strings, booleans, tables, functions and vectors", all(t.integer(1, 10), junk, false))
	check("MOCK", "range(0,1) accepts 0, 0.5, 1 and rejects outside values, NaN, infinity", all(t.range(0, 1), { 0, 0.5, 1 }, true) and all(t.range(0, 1), { -0.001, 1.001, nan, inf, "0" }, false))
	check("MOCK", "string(5) accepts '' and 5 characters, rejects 6 and non-strings", all(t.string(5), { "", "abcde" }, true) and all(t.string(5), { "abcdef", 5, true, {} }, false))
	check("MOCK", "string() default limit is Config.Net.MaxStringLength", t.string()(string.rep("x", Config.Net.MaxStringLength)) and not t.string()(string.rep("x", Config.Net.MaxStringLength + 1)))
	check("MOCK", "boolean accepts true/false only", all(t.boolean, { true, false }, true) and all(t.boolean, { 0, "true", {} }, false))
	check("MOCK", "vector3 accepts finite vectors, rejects NaN/infinite components and other types", t.vector3(Vector3.new(1, 2, 3)) and all(t.vector3, { Vector3.new(nan, 0, 0), Vector3.new(inf, 0, 0), "x", { x = 1 }, 5 }, false))
	local part = Instance.new("Part")
	check("STUDIO", "instance('Part') accepts a Part, rejects other instances and types", t.instance("Part")(part) and all(t.instance("Part"), { workspace, "Part", 5 }, false))
	part:Destroy()
	check("MOCK", "optional accepts nil and valid values, rejects invalid ones", t.optional(t.integer(1, 10))(nil) and all(t.optional(t.integer(1, 10)), { 5 }, true) and all(t.optional(t.integer(1, 10)), { "x", 11 }, false))
	check("MOCK", "oneOf accepts listed values only", all(t.oneOf("a", "b", 3), { "a", 3 }, true) and all(t.oneOf("a", "b", 3), { "c", "3", {} }, false))

	-- 3. Spoofed senders and protected handlers -------------------------------------------------------------
	local strikesBefore = Net._test.state(player).strikes
	local spoofs: { any } = { "Roblox", {}, 42, workspace, Instance.new("Part") }
	local spoofAccepted = (Net.simulate :: any)("TestEcho", nil, 5, "hi")
	for _, spoof in ipairs(spoofs) do
		if (Net.simulate :: any)("TestEcho", spoof, 5, "hi") then
			spoofAccepted = true
		end
	end
	task.wait()
	check("STUDIO", "a nil, table, string, number or non-Player instance sender is rejected", not spoofAccepted)
	check("STUDIO", "spoofed senders never reach the handler", handled == 1)
	check("STUDIO", "spoofed senders do not add strikes to the real player", Net._test.state(player).strikes == strikesBefore)

	local hitsA = 0
	Net.register("TestProtectedA", {
		args = { t.integer(1, 10), t.string(5) },
		rate = { count = 1000, per = 1 },
		handler = function() hitsA += 1 end,
	})
	local bad: { { any } } = { { "5", "hi" }, { 0, "hi" }, { 5, "toolong" }, { 5, "hi", 1 }, { 0 / 0, "hi" }, { 5 }, { nil, "hi" }, { {}, {} } }
	for _, args in ipairs(bad) do
		(Net.simulate :: any)("TestProtectedA", player, table.unpack(args, 1, 3))
	end
	task.wait()
	check("STUDIO", "no invalid argument combination reaches the protected handler", hitsA == 0)
	Net.simulate("TestProtectedA", player, 5, "hi")
	task.wait()
	check("STUDIO", "a valid call after the invalid ones does", hitsA == 1)
	local hitsB = 0
	Net.register("TestProtectedB", { args = {}, rate = { count = 1, per = 60 }, handler = function() hitsB += 1 end })
	local first = Net.simulate("TestProtectedB", player)
	local second = Net.simulate("TestProtectedB", player)
	task.wait()
	check("STUDIO", "a rate-limited call never reaches the protected handler", first and not second and hitsB == 1)
	Net._test.resetStrikes(player)

	-- 4. Handler errors, yielding and optional arguments -----------------------------------------------------
	Net.register("TestThrow", { args = {}, rate = { count = 100, per = 1 }, handler = function() error("handler boom (expected in this test)") end })
	local throwOk = Net.simulate("TestThrow", player)
	task.wait()
	check("STUDIO", "a throwing handler is contained and the remote keeps working", throwOk and (Net.simulate("TestThrow", player)))
	local finished = false
	Net.register("TestYield", {
		args = {},
		rate = { count = 10, per = 1 },
		handler = function()
			task.wait(0.2)
			finished = true
		end,
	})
	local started = os.clock()
	local yieldAccepted = Net.simulate("TestYield", player)
	local elapsed = os.clock() - started
	check("STUDIO", "a yielding handler does not block the caller", yieldAccepted and elapsed < 0.1 and not finished)
	task.wait(0.3)
	check("STUDIO", "a yielding handler still completes", finished)
	local optionalHits = 0
	Net.register("TestOptional", {
		args = { t.integer(1, 5), t.optional(t.string(5)) },
		rate = { count = 100, per = 1 },
		handler = function() optionalHits += 1 end,
	})
	local omitted = Net.simulate("TestOptional", player, 3)
	local badOptional = Net.simulate("TestOptional", player, 3, "toolong")
	task.wait()
	check("STUDIO", "an omitted optional argument is accepted, an invalid one is not", omitted and not badOptional and optionalHits == 1)
	Net._test.resetStrikes(player)

	-- 5. Token refill, strikes, kicks (deterministic clock, captured kicks) ----------------------------------------
	local now = 1000
	Net._test.setClock(function() return now end)
	Net.register("TestRefill", { args = {}, rate = { count = 3, per = 1 }, handler = function() end })
	local function refillCall(): boolean
		local accepted = Net.simulate("TestRefill", player)
		return accepted
	end
	local a, b, c, d = refillCall(), refillCall(), refillCall(), refillCall()
	check("MOCK", "a burst up to the bucket size is accepted, the next call is limited", a and b and c and not d)
	now += 0.2
	check("MOCK", "0.6 refilled tokens are not enough for a call", not refillCall())
	now += 0.2
	check("MOCK", "a token has refilled after 0.4 s", refillCall())
	check("MOCK", "and the refilled token is consumed", not refillCall())
	now += 60
	local e, f, g, h = refillCall(), refillCall(), refillCall(), refillCall()
	check("MOCK", "refill is capped at the bucket size", e and f and g and not h)
	Net._test.resetStrikes(player)

	local kicks, lastKick = 0, ""
	Net._test.setKick(function(_p: Player, message: string)
		kicks += 1
		lastKick = message
	end)
	now = 5000
	Net.register("TestStrike", { args = { t.integer(1, 10) }, rate = { count = 1000, per = 1 }, handler = function() end })
	local function badCall()
		Net.simulate("TestStrike", player, 99)
	end
	for _ = 1, limit - 1 do
		badCall()
	end
	check("MOCK", "one fewer strike than the limit does not kick", kicks == 0 and Net._test.state(player).strikes == limit - 1)
	badCall()
	check("MOCK", "reaching the strike limit kicks the player", kicks == 1 and lastKick:find("invalid requests") ~= nil)
	check("MOCK", "strikes reset after a kick", Net._test.state(player).strikes == 0)
	for _ = 1, limit - 1 do
		badCall()
	end
	now += Config.Net.StrikeWindowSeconds + 1
	badCall()
	check("MOCK", "strikes older than the window expire instead of adding up", kicks == 1 and Net._test.state(player).strikes == 1)
	Net._test.resetStrikes(player)

	-- Assessment: can legitimate lag get a player kicked? (SwingAxe limit, cooldown 0.6 s)
	now = 9000
	Net.register("TestSwingAxe", { args = {}, rate = Config.RateLimits.SwingAxe, handler = function() end })
	local function swing(): boolean
		local accepted = Net.simulate("TestSwingAxe", player)
		return accepted
	end
	local steady = true
	for _ = 1, 6 do
		if not swing() then
			steady = false
		end
		now += 0.6
	end
	check("MOCK", "steady swinging at the weapon cooldown is never limited", steady and Net._test.state(player).strikes == 0)
	now += 1.8
	local accepted = 0
	for _ = 1, 4 do
		if swing() then
			accepted += 1
		end
	end
	local burstStrikes = Net._test.state(player).strikes
	info(("a 2.4 s lag stall delivering 4 queued swings: %d accepted, %d rate-limit strikes; ordinary bursts are dropped without strikes"):format(accepted, burstStrikes))
	check("MOCK", "a single lag burst cannot kick a legitimate player", kicks == 1 and burstStrikes < limit)

	-- 6. PlayerRemoving cleanup ------------------------------------------------------------------------------
	local before = Net._test.state(player)
	check("MOCK", "per-player state exists before cleanup", before.buckets > 0 and before.rateWindows > 0 and before.strikes == 0)
	Net._test.cleanup(player)
	local after = Net._test.state(player)
	check("MOCK", "PlayerRemoving cleanup clears strikes, buckets and rate windows", after.strikes == 0 and after.buckets == 0 and after.rateWindows == 0)
	check("MOCK", "cleanup ignores a missing or non-Player argument", pcall(Net._test.cleanup, nil :: any) and pcall(Net._test.cleanup, "x" :: any))

	local made, ghost = pcall(Instance.new, "Player")
	if made then
		local ok = Net.simulate("TestEcho", ghost :: any, 5, "hi")
		local state = Net._test.state(ghost :: any)
		check("MOCK", "a queued call from a player who already left is dropped and leaves no state", not ok and state.buckets == 0 and state.rateWindows == 0)
		ghost:Destroy()
	else
		skip("LIVE-ONLY", "a queued call from a player who already left is dropped", "this Studio cannot create a detached Player; the guard is checked by reading only")
	end

	-- 7. Registration rules and remote instances -------------------------------------------------------------
	local echo = ReplicatedStorage.Remotes:FindFirstChild("TestEcho")
	check("STUDIO", "a registered remote exists as a RemoteEvent in ReplicatedStorage.Remotes", echo ~= nil and echo:IsA("RemoteEvent"))
	check("MOCK", "a remote without any rate limit is refused", not pcall(Net.register, "TestNoRate", { args = {}, handler = function() end }))
	Net.defineClientEvent("TestClientEvent")
	check("MOCK", "a duplicate client event is refused", not pcall(Net.defineClientEvent, "TestClientEvent"))
	check("MOCK", "a client event cannot reuse a client-to-server remote name", not pcall(Net.defineClientEvent, "TestEcho"))
	check("MOCK", "a client-to-server remote cannot reuse a client event name", not pcall(Net.register, "TestClientEvent", { args = {}, rate = { count = 1, per = 1 }, handler = function() end }))
	check("MOCK", "sending an unknown client event errors", not pcall(Net.send, "NoSuchEvent", player))
	check("STUDIO", "sending a defined client event to a real player works", pcall(Net.send, "TestClientEvent", player, 1))
	check("MOCK", "simulating an unknown remote errors", not pcall(Net.simulate, "NoSuchRemote", player))

	skip("LIVE-ONLY", "real RemoteEvent.OnServerEvent path from a client", "needs a client FireServer; no client script was added. Next safe step: fire the remote from the client context or a second device")
	skip("LIVE-ONLY", "rate limits and kicks under real network latency", "Studio cannot reproduce mobile latency or reordering")
end

return function(ctx: { player: Player })
	local ok, err = pcall(run, ctx.player)
	Net._test.resetClock()
	Net._test.resetKick()
	Net._test.resetStrikes(ctx.player)
	if not ok then
		error(err, 0)
	end
end