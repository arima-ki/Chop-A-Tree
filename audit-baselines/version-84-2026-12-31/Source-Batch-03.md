# Version 84 Source Snapshot — Batch 03

Place `ChopATree_Phase0_Test`, PlaceId `122381743902063`, UniverseId `10787052135`, place version `84`. Captured from Rustudio Edit DataModel on 2026-12-31. Source line-number prefixes removed only.


## ServerScriptService.Server.Tests.FixtureFailRequire (ModuleScript)

```luau
--!strict
error("require boom")
return {}
```


## ServerScriptService.Server.Tests.NetTests (ModuleScript)

```luau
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
```


## ServerScriptService.Server.Tests.CoreTests (ModuleScript)

```luau
--!strict
-- Loader ordering and failure, Trove cleanup and Config values/immutability.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local server = script.Parent.Parent
local Loader = require(server.Loader)
local Trove = require(server.Trove)
local Config = require(ReplicatedStorage.Shared.Config)
local TestKit = require(script.Parent.TestKit)
local tests = script.Parent

local check, skip = TestKit.check, TestKit.skip

local function sameList(a: { string }, b: { string }): boolean
	if #a ~= #b then
		return false
	end
	for i = 1, #a do
		if a[i] ~= b[i] then
			return false
		end
	end
	return true
end

return function(_ctx: { player: Player })
	-- Loader ----------------------------------------------------------------------------------------------
	local log = require(tests.FixtureLog)
	table.clear(log)
	Loader.start({ tests.FixtureA, tests.FixtureB })
	check("MOCK", "Loader runs every init before any start, in list order", sameList(log, { "A.init", "B.init", "A.start", "B.start" }))
	check("MOCK", "Loader.get returns the started service", Loader.get("FixtureA") == require(tests.FixtureA))
	check("MOCK", "Loader.get errors for an unknown service", not pcall(Loader.get, "NoSuchService"))
	table.clear(log)
	local failedOk, failedErr = pcall(Loader.start, { tests.FixtureFailInit, tests.FixtureB })
	check("MOCK", "a failing init stops the boot with the service name in the error", not failedOk and tostring(failedErr):find("FixtureFailInit.init failed", 1, true) ~= nil, tostring(failedErr))
	check("MOCK", "after a failed init no later init or any start has run", #log == 0)
	local requireOk, requireErr = pcall(Loader.start, { tests.FixtureFailRequire })
	check("MOCK", "a module that errors on require stops the boot with its name", not requireOk and tostring(requireErr):find("could not require FixtureFailRequire", 1, true) ~= nil, tostring(requireErr))
	check("STUDIO", "the real boot started Net, PlotService, Data, Analytics and ReceiptService as the same module instances", Loader.get("Net") == require(server.Net) and Loader.get("PlotService") == require(server.PlotService) and Loader.get("Data") == require(server.Data) and Loader.get("Analytics") == require(server.Analytics) and Loader.get("ReceiptService") == require(server.ReceiptService))

	-- A failed boot turns players away instead of letting them play without saves.
	local refused: { [string]: string } = {}
	local function fakePlayer(name: string): any
		return { Kick = function(_self: any, message: string) refused[name] = message end }
	end
	local onJoin: ((any) -> ())? = nil
	local present = fakePlayer("present")
	local fakePlayers = {
		PlayerAdded = { Connect = function(_self: any, fn: (any) -> ()) onJoin = fn end },
		GetPlayers = function() return { present } end,
	}
	check("MOCK", "a successful boot kicks nobody", Loader.boot({ tests.FixtureA }, fakePlayers) == true and next(refused) == nil and onJoin == nil)
	local booted = Loader.boot({ tests.FixtureFailInit }, fakePlayers) -- prints one expected error
	if onJoin ~= nil then
		onJoin(fakePlayer("late"))
	end
	check("MOCK", "a failed boot kicks players already there and everyone who joins later", booted == false and refused.present ~= nil and refused.late ~= nil)

	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	check("STUDIO", "no totem remote exists while its rules are OPEN (BuyTotem has no handler; PlaceTotem is gone)",
		remotes ~= nil and remotes:FindFirstChild("BuyTotem") == nil and remotes:FindFirstChild("PlaceTotem") == nil)

	-- Trove -----------------------------------------------------------------------------------------------
	local order: { string } = {}
	local trove = Trove.new()
	trove:Add(function() table.insert(order, "function") end)
	trove:Add({ Destroy = function() table.insert(order, "destroy") end })
	trove:Add({ Disconnect = function() table.insert(order, "disconnect") end })
	trove:Add({ Clean = function() table.insert(order, "clean") end })
	local part = trove:Add(Instance.new("Part")) :: Part
	part.Parent = workspace
	local event = Instance.new("BindableEvent")
	local fired = 0
	trove:Connect(event.Event, function() fired += 1 end)
	event:Fire()
	task.wait()
	check("MOCK", "a Trove connection runs while the trove is alive", fired == 1)
	trove:Clean()
	check("MOCK", "Clean disposes items in reverse order of adding", sameList(order, { "clean", "disconnect", "destroy", "function" }))
	check("STUDIO", "Clean destroys owned instances", part.Parent == nil)
	event:Fire()
	task.wait()
	check("MOCK", "Clean disconnects owned connections", fired == 1)
	event:Destroy()
	trove:Clean()
	check("MOCK", "Clean is idempotent", #order == 4)
	trove:Add(function() table.insert(order, "late") end)
	check("MOCK", "an item added after Clean is disposed immediately (no leak after the owner left)", order[5] == "late")
	local isolated: { string } = {}
	local second = Trove.new()
	second:Add(function() table.insert(isolated, "first added") end)
	second:Add(function() error("disposer boom (expected in this test)") end)
	second:Add(function() table.insert(isolated, "last added") end)
	second:Clean()
	check("MOCK", "an error in one disposer does not stop the others", sameList(isolated, { "last added", "first added" }))

	-- Config ----------------------------------------------------------------------------------------------
	check("MOCK", "Config and its sections are frozen", table.isfrozen(Config) and table.isfrozen(Config.Net) and table.isfrozen(Config.RateLimits) and table.isfrozen(Config.RateLimits.SwingAxe) and table.isfrozen(Config.Products.TEST) and table.isfrozen(Config.Data.Start) and table.isfrozen(Config.Data.Legacy) and table.isfrozen(Config.Data.Legacy.StationSPPerHaul) and table.isfrozen(Config.Hauling) and table.isfrozen(Config.Hauling.Levels) and table.isfrozen(Config.Hauling.Levels[1]))
	check("MOCK", "writing to Config fails", not pcall(function() (Config :: any).Net.StrikesBeforeKick = 1 end) and not pcall(function() (Config :: any).RateLimits.SwingAxe.count = 99 end))
	local expectedRates: { [string]: { number } } = {
		SwingAxe = { 2, 1 }, SwingBat = { 1, 3 }, PickupStump = { 4, 1 }, ConvertAll = { 1, 1 }, PlantSeed = { 4, 1 },
		DestroyTree = { 2, 1 }, StartTraining = { 1, 1 },
		StopTraining = { 1, 1 }, Buy = { 2, 1 }, BuyTotem = { 1, 1 }, PromptProduct = { 1, 2 }, ClaimGoal = { 1, 1 },
	}
	local ratesMatch, rateCount = true, 0
	for name, limit in pairs(Config.RateLimits :: any) do
		rateCount += 1
		local expected = expectedRates[name]
		if expected == nil or limit.count ~= expected[1] or limit.per ~= expected[2] then
			ratesMatch = false
		end
	end
	check("MOCK", "rate limits match the Hub (Data & Remotes section 3) exactly, no extras", ratesMatch and rateCount == 12)
	local products: any = Config.Products
	check("MOCK", "speed and luck prices match Master Guide v1.4: 20/50/100/200 and 50", products.SPEED_2X.robux == 20 and products.SPEED_4X.robux == 50 and products.SPEED_6X.robux == 100 and products.SPEED_8X.robux == 200 and products.LUCK_2X.robux == 50)
	local coinPrices = { products.COINS_R50.robux, products.COINS_R100.robux, products.COINS_R300.robux, products.COINS_R500.robux, products.COINS_R1000.robux }
	check("MOCK", "coin packs use the five requested prices and set no payout while the formula is OPEN", coinPrices[1] == 50 and coinPrices[2] == 100 and coinPrices[3] == 300 and coinPrices[4] == 500 and coinPrices[5] == 1000 and products.COINS_R50.coins == nil and products.COINS_30K == nil and products.COINS_100K == nil)
	local liveIdsZero, testOnlyCount = true, 0
	for key, product in pairs(products) do
		if product.testOnly then
			testOnlyCount += 1
			liveIdsZero = liveIdsZero and key == "TEST" and product.productId == -1
		else
			liveIdsZero = liveIdsZero and product.productId == 0
		end
	end
	check("MOCK", "only TEST is testOnly; every real product id is still the 0 placeholder", liveIdsZero and testOnlyCount == 1)
	check("MOCK", "Data config: profile version 2, mock store in Studio, v1.4 start values", Config.Data.ProfileVersion == 2 and Config.Data.UseLiveStoreInStudio == false and Config.Data.Start.axeTier == 1 and Config.Data.Start.speedLevel == 0 and Config.Data.Start.coins == 0)
	check("MOCK", "Data and receipt stores are development names, never the production store", Config.Data.StoreName ~= "PlayerData" and Config.Data.KeyPrefix ~= "Player_" and Config.Receipts.LedgerStoreName:find("_Dev_", 1, true) ~= nil)
	local expectedHauling = {
		{ 0, 1, 16 }, { 36000000, 2, 17 }, { 200000000, 5, 18 },
		{ 900000000, 12, 19 }, { 4000000000, 30, 20 },
		{ 18000000000, 80, 21 }, { 90000000000, 240, 22 },
	}
	local haulingMatches = Config.Hauling.HaulIntervalSeconds == 1
		and #Config.Hauling.Levels == Config.Data.MaxSpeedLevel + 1
	for index, expected in ipairs(expectedHauling) do
		local actual = Config.Hauling.Levels[index]
		haulingMatches = haulingMatches and actual ~= nil
			and actual.priceCoins == expected[1] and actual.spPerHaul == expected[2]
			and actual.walkSpeedAtZeroSP == expected[3]
	end
	check("MOCK", "the seven Config hauling rows match the delegated six-upgrade progression and fixed 1-second interval", haulingMatches)
	check("MOCK", "Net config: 25 strikes within 60 s and rate strikes only above 3x", Config.Net.StrikesBeforeKick == 25 and Config.Net.StrikeWindowSeconds == 60 and Config.Net.RateStrikeMultiplier == 3)
	local seen, unique = {}, true
	for _, name in ipairs(Config.Analytics.CustomEvents) do
		if seen[name] then
			unique = false
		end
		seen[name] = true
	end
	local expectedEvents = {
		"TreeFelled", "StumpDropped", "StumpStolen", "StumpDelivered", "BatHit", "Flung",
		"SpectacleSpawned", "SpectacleFelled", "WeatherStruck", "WeatherPlanted",
		"SpecimenPlanted", "IndexTreeDiscovery", "IndexPetDiscovery", "ShopOpened",
		"ProductPrompted", "ProductGranted", "BoostActivated", "BoostExpired", "GoalClaimed",
	}
	local eventSetMatches = #Config.Analytics.CustomEvents == #expectedEvents
	for _, name in ipairs(expectedEvents) do
		if seen[name] ~= true then
			eventSetMatches = false
		end
	end
	check("MOCK", "custom analytics event allowlist matches Master Guide v1.4 exactly", unique and eventSetMatches and #Config.Analytics.CustomEvents <= 100)
	skip("LIVE-ONLY", "Loader behaviour when a real service fails during a live server boot", "Studio cannot reproduce a production boot failure; the fixtures above cover the logic")
end
```


## ServerScriptService.Server.Tests.DataTests (ModuleScript)

```luau
--!strict
-- Data: the real Data module lifecycle driven with fake players and a fake store [MOCK], plus the real test player
-- on Studio's in-memory store [STUDIO]. None of this proves cross-server locking or DataStore persistence.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local server = script.Parent.Parent
local Data = require(server.Data)
local ProfileStore = require(server.Packages.ProfileStore)
local Config = require(ReplicatedStorage.Shared.Config)
local TestKit = require(script.Parent.TestKit)
local Fakes = require(script.Parent.Fakes)

local check, skip = TestKit.check, TestKit.skip

local function never(): boolean
	return false
end

local function settle()
	task.wait(0.1)
end

return function(ctx: { player: Player })
	local player = ctx.player

	-- 1. The real test player (Studio mock store) ----------------------------------------------------------
	local data = Data.waitFor(player)
	check("STUDIO", "profile loaded for the test player", data ~= nil and data.version == 2)
	task.wait(0.5)
	check("STUDIO", "Data.get still returns that same profile table half a second later", data ~= nil and Data.get(player) == data)
		local activeProfile = Data._test.getProfile(player)
		check("STUDIO", "Data._test.getProfile returns the active owner Profile", activeProfile ~= nil and activeProfile.Data == data)
	check("STUDIO", "this Studio run uses the in-memory mock store, never the live DataStore", Data._test.storeIsMock() == true and Config.Data.UseLiveStoreInStudio == false)
	if data then
		data.coins = 7
		check("STUDIO", "Data.saveConfirmed confirms a save of the real player's profile", Data.saveConfirmed(player, function(saved: any)
			return saved.coins == 7
		end))
		data.coins = 0
	end

	-- 2. ProfileStore.Mock round trip (existing checks, kept) --------------------------------------------------
	local testStore = ProfileStore.New("Phase0Test", Data.newTemplate()).Mock
	local p1 = testStore:StartSessionAsync("roundtrip", { Cancel = never })
	check("MOCK", "test session starts", p1 ~= nil)
	if p1 then
		p1:Reconcile()
		p1.Data.coins = 123
		table.insert(p1.Data.purchases, "P-1")
		p1:EndSession()
		local p2 = testStore:StartSessionAsync("roundtrip", { Cancel = never })
		check("MOCK", "saved data comes back after a reload", p2 ~= nil and p2.Data.coins == 123 and p2.Data.purchases[1] == "P-1")
		if p2 then
				local readOnlyView = testStore:GetAsync("roundtrip")
				check("MOCK", "ProfileStore:GetAsync reads the held profile without replacing its active session",
					readOnlyView ~= nil and readOnlyView.Session ~= nil and readOnlyView.Data.coins == 123 and p2:IsActive())
			local loadedTwice = pcall(function()
				return testStore:StartSessionAsync("roundtrip", { Cancel = never })
			end)
			check("MOCK", "a held profile cannot be loaded twice in one server", not loadedTwice)
			p2:EndSession()
		end
	end

	-- 3. Template and migration ----------------------------------------------------------------------------
	local a, b = Data.newTemplate(), Data.newTemplate()
	check("MOCK", "newTemplate returns independent tables each call", a.plot ~= b.plot and a.purchases ~= b.purchases and a.onboarding.done ~= b.onboarding.done and a.speedBoost ~= b.speedBoost and a.treeIndex ~= b.treeIndex and a.petIndex ~= b.petIndex)
	check("MOCK", "new profiles contain no rejected pedestal state", a.plot.pedestals == nil and b.plot.pedestals == nil)
	local fields = { "version", "coins", "lastCreditedAt", "axeTier", "ownedAxes", "speedLevel", "sp", "speedBoost", "luckBoost", "purchases", "pendingPurchases", "stumps", "seeds", "specimens", "plot", "treeIndex", "petIndex", "goals", "season", "queue", "onboarding", "stats" }
	local complete = true
	for _, field in ipairs(fields) do
		if a[field] == nil then
			complete = false
		end
	end
	check("MOCK", "the v2 template has all v1.4 fields and none of the superseded ones", complete and a.storage == nil and a.encyclopedia == nil and a.stationTier == nil and a.runMultiplierLevel == nil and a.sp == 0)
	check("MOCK", "starting values: axe 1 owned and equipped, no speed upgrades, coins 0", a.axeTier == 1 and a.ownedAxes["1"] == true and a.speedLevel == 0 and a.coins == 0 and a.version == 2 and a.speedBoost ~= a.luckBoost)
	check("MOCK", "migrating a current-version profile succeeds", pcall(Data.migrate, Data.newTemplate()))
	check("MOCK", "migrating a profile newer than this server fails", not pcall(Data.migrate, { version = 3 }))
	check("MOCK", "profile version zero fails closed", not pcall(Data.migrate, { version = 0 }))

	local legacyFixture = {
		LegacySentinel = { marker = "preserve-exactly", nested = { count = 17 } },
	}
	local legacyProfile = Fakes.v1Profile({ encyclopedia = Fakes.deepCopy(legacyFixture) })
	local legacyOk = pcall(Data.migrate, legacyProfile)
	check("MOCK", "v1 migration creates Tree/Pet Index tables and preserves legacy Encyclopedia records",
		legacyOk and legacyProfile.version == 2 and type(legacyProfile.treeIndex) == "table"
			and type(legacyProfile.petIndex) == "table"
			and legacyProfile.encyclopedia.LegacySentinel.marker == "preserve-exactly"
			and legacyProfile.encyclopedia.LegacySentinel.nested.count == 17)
	local migratedTreeIndex = legacyProfile.treeIndex
	local migratedPetIndex = legacyProfile.petIndex
	check("MOCK", "v2 migration is idempotent and preserves existing Index table identities",
		pcall(Data.migrate, legacyProfile) and legacyProfile.version == 2
			and legacyProfile.treeIndex == migratedTreeIndex and legacyProfile.petIndex == migratedPetIndex)

	local existingIndexes = Fakes.v1Profile({
		treeIndex = { Mossroot = { discovered = true, firstUnlockedAt = 123 } },
		petIndex = { LegacyPet = { discovered = true } },
		encyclopedia = Fakes.deepCopy(legacyFixture),
	})
	local existingTree = existingIndexes.treeIndex
	local existingPet = existingIndexes.petIndex
	local existingOk = pcall(Data.migrate, existingIndexes)
	check("MOCK", "v1 migration never overwrites already-present Index records",
		existingOk and existingIndexes.treeIndex == existingTree and existingIndexes.petIndex == existingPet
			and existingIndexes.treeIndex.Mossroot.firstUnlockedAt == 123
			and existingIndexes.petIndex.LegacyPet.discovered == true)

	local malformed = Fakes.v1Profile({ petIndex = "invalid", encyclopedia = Fakes.deepCopy(legacyFixture) })
	local malformedOk = pcall(Data.migrate, malformed)
	check("MOCK", "malformed legacy schema fails closed without partial field writes",
		not malformedOk and malformed.version == 1 and malformed.treeIndex == nil
			and malformed.petIndex == "invalid"
			and malformed.encyclopedia.LegacySentinel.marker == "preserve-exactly")
	local progressed = Fakes.v1Profile({ axeTier = 3, stationTier = 4, runMultiplierLevel = 2, sp = 50 })
	local progressedOk = pcall(Data.migrate, progressed)
	check("MOCK", "v1 progress carries over: owned axes, rate-preserving speed level, and old fields kept",
		progressedOk and progressed.ownedAxes["1"] and progressed.ownedAxes["2"] and progressed.ownedAxes["3"] and progressed.ownedAxes["4"] == nil
			and progressed.speedLevel == 4 and progressed.stationTier == 4 and progressed.runMultiplierLevel == 2 and progressed.sp == 50)
	for _, override in ipairs({ { axeTier = 99 }, { axeTier = "3" }, { stationTier = 0 }, { purchases = "x" }, { speedBoost = 5 } }) do
		local bad = Fakes.v1Profile(override)
		local ok = pcall(Data.migrate, bad)
		check("MOCK", "an impossible or wrongly typed old value fails closed without partial writes",
			not ok and bad.version == 1 and bad.treeIndex == nil and bad.ownedAxes == nil and bad.speedLevel == nil)
	end
	local badMarkers = Data.newTemplate()
	badMarkers.pendingPurchases = "x"
	local markersOk, markersErr = pcall(Data.migrate, badMarkers)
	check("MOCK", "a current-version profile with a damaged table field is refused for that field",
		not markersOk and string.find(tostring(markersErr), "pendingPurchases", 1, true) ~= nil)
	check("MOCK", "live servers load profiles only in the designated test place; Studio is allowed",
		Data.isPlaceAllowed(false, 122381743902063) and not Data.isPlaceAllowed(false, 99568640958553)
			and not Data.isPlaceAllowed(false, 0) and Data.isPlaceAllowed(true, 0))
	check("MOCK", "missing profile version fails closed", not pcall(Data.migrate, { encyclopedia = {} }))

	local reconcileStore = ProfileStore.New("P1A5_Migration_Mock", Data.newTemplate()).Mock
	local reconcileProfile = reconcileStore:StartSessionAsync("legacy-v1", { Cancel = never })
	check("MOCK", "ProfileStore migration fixture session starts", reconcileProfile ~= nil)
	if reconcileProfile then
		reconcileProfile.Data.version = 1
		reconcileProfile.Data.stationTier = 1
		reconcileProfile.Data.runMultiplierLevel = 0
		reconcileProfile.Data.ownedAxes = nil
		reconcileProfile.Data.speedLevel = nil
		reconcileProfile.Data.treeIndex = { Mossroot = { discovered = true, firstUnlockedAt = 123 } }
		reconcileProfile.Data.petIndex = { LegacyPet = { discovered = true } }
		reconcileProfile.Data.encyclopedia = Fakes.deepCopy(legacyFixture)
		local migratedBeforeReconcile = pcall(Data.migrate, reconcileProfile.Data)
		reconcileProfile:Reconcile()
		check("MOCK", "migration-before-Reconcile preserves legacy data and existing Index records",
			migratedBeforeReconcile and reconcileProfile.Data.version == 2
				and reconcileProfile.Data.treeIndex.Mossroot.firstUnlockedAt == 123
				and reconcileProfile.Data.petIndex.LegacyPet.discovered == true
				and reconcileProfile.Data.encyclopedia.LegacySentinel.nested.count == 17)
		reconcileProfile:EndSession()
	end

	-- 3b. Legacy conversion, validation and recovery (2026-12-24) ------------------------------------------------
	local function deepEqual(x: any, y: any): boolean
		if type(x) ~= "table" or type(y) ~= "table" then
			return x == y or (x ~= x and y ~= y)
		end
		for k, v in pairs(x) do
			if not deepEqual(v, y[k]) then
				return false
			end
		end
		for k in pairs(y) do
			if x[k] == nil then
				return false
			end
		end
		return true
	end
	local function rejectedUntouched(profile: any): boolean
		local before = Fakes.deepCopy(profile)
		local ok = pcall(Data.migrate, profile)
		return not ok and deepEqual(profile, before)
	end

	-- Every old (station, Run Multiplier) pair must retain or improve its previous SP/haul rate.
	local formulaOk, monotonic = true, true
	local levels: { [string]: number } = {}
	local legacy = Config.Data.Legacy
	local currentLevels = Config.Hauling.Levels
	for station = 1, legacy.MaxStationTier do
		for multiplier = 0, legacy.MaxRunMultiplierLevel do
			local old = Fakes.v1Profile({ stationTier = station, runMultiplierLevel = multiplier, sp = 1234.5, coins = 99 })
			local ok = pcall(Data.migrate, old)
			local level = old.speedLevel
			levels[station .. "," .. multiplier] = level
			local oldOutput = legacy.StationSPPerHaul[station] * legacy.RunMultiplierByLevel[multiplier + 1]
			local newOutput = currentLevels[level + 1] and currentLevels[level + 1].spPerHaul or -1
			local previousOutput = if level > 0 then currentLevels[level].spPerHaul else -1
			formulaOk = formulaOk and ok and level >= 0 and level <= Config.Data.MaxSpeedLevel
				and newOutput >= oldOutput and previousOutput < oldOutput
				and old.sp == 1234.5 and old.coins == 99 and old.stationTier == station and old.runMultiplierLevel == multiplier
			monotonic = monotonic and (station == 1 or level >= levels[(station - 1) .. "," .. multiplier])
				and (multiplier == 0 or level >= levels[station .. "," .. (multiplier - 1)])
		end
	end
	check("MOCK", "all 45 legacy combinations map to the lowest new level that preserves SP per haul, keeping sp, coins and old fields", formulaOk)
	check("MOCK", "more legacy upgrades never map to a lower new level", monotonic)
	check("MOCK", "rate-preservation examples: new player 0, Wooden x1.25 is 1, Iron x1 is 2, Wooden x6 is 3, max legacy output is 6",
		levels["1,0"] == 0 and levels["1,1"] == 1 and levels["2,0"] == 2 and levels["1,8"] == 3 and levels["5,8"] == 6)

	local nanValue, infValue = 0 / 0, math.huge
	local boundaries = {
		{ field = "stationTier", bad = { -1, 0, 6, 7, 1.5, "3", nanValue, infValue }, good = { 1, 5 } },
		{ field = "runMultiplierLevel", bad = { -1, 9, 2.5, "1", nanValue, infValue }, good = { 0, 8 } },
		{ field = "axeTier", bad = { -1, 0, 7, 2.5, "3", nanValue }, good = { 1, 6 } },
		{ field = "sp", bad = { -1, "5", nanValue, infValue }, good = { 0, 1e12 } },
		{ field = "coins", bad = { -1, 9.1e15, "5", nanValue, infValue }, good = { 0, 9e15 } },
	}
	for _, case in ipairs(boundaries) do
		local ok = true
		for _, value in ipairs(case.bad) do
			ok = ok and rejectedUntouched(Fakes.v1Profile({ [case.field] = value }))
		end
		for _, value in ipairs(case.good) do
			ok = ok and pcall(Data.migrate, Fakes.v1Profile({ [case.field] = value }))
		end
		check("MOCK", "version 1 " .. case.field .. ": negative, out-of-range and wrong-type values are rejected untouched, limits accepted", ok)
	end
	local missingOk = true
	for _, field in ipairs({ "coins", "axeTier", "stationTier", "runMultiplierLevel", "sp" }) do
		missingOk = missingOk and rejectedUntouched(Fakes.v1Profile(nil, field))
	end
	check("MOCK", "a version 1 profile missing progress is rejected, never filled with defaults", missingOk)

	local axes = Fakes.v1Profile({ axeTier = 6 })
	Data.migrate(axes)
	local axeCount = 0
	for _ in pairs(axes.ownedAxes) do
		axeCount += 1
	end
	check("MOCK", "old axe tier 6 means axes 1 to 6 owned, tier 6 equipped", axeCount == 6 and axes.axeTier == 6)

	-- Version 2 profiles are validated on every load.
	local damage: { { name: string, apply: (p: any) -> () } } = {
		{ name = "coins missing", apply = function(p) p.coins = nil end },
		{ name = "coins negative", apply = function(p) p.coins = -1 end },
		{ name = "coins NaN", apply = function(p) p.coins = nanValue end },
		{ name = "coins over cap", apply = function(p) p.coins = 9.1e15 end },
		{ name = "axe not owned", apply = function(p) p.axeTier = 3 end },
		{ name = "starter axe removed", apply = function(p) p.ownedAxes = { ["2"] = true }; p.axeTier = 2 end },
		{ name = "unknown axe", apply = function(p) p.ownedAxes["9"] = true end },
		{ name = "axe key alias", apply = function(p) p.ownedAxes["01"] = true end },
		{ name = "ownership not true", apply = function(p) p.ownedAxes["2"] = 1 end },
		{ name = "speed level 7", apply = function(p) p.speedLevel = 7 end },
		{ name = "speed level missing", apply = function(p) p.speedLevel = nil end },
		{ name = "speed boost tier", apply = function(p) p.speedBoost.tier = 99 end },
		{ name = "luck boost time", apply = function(p) p.luckBoost.remaining = -5 end },
		{ name = "purchase id", apply = function(p) p.purchases = { 7 } end },
		{ name = "purchase list shape", apply = function(p) p.purchases = { a = "x" } end },
		{ name = "pending marker", apply = function(p) p.pendingPurchases = { x = 1 } end },
		{ name = "stump count", apply = function(p) p.stumps = { oak = -1 } end },
		{ name = "seed count", apply = function(p) p.seeds = { oak = 1.5 } end },
		{ name = "specimen not a record", apply = function(p) p.specimens = { "x" } end },
		{ name = "duplicate specimen id", apply = function(p) p.specimens = { { id = "A" }, { id = "A" } } end },
		{ name = "duplicate planted id", apply = function(p) p.plot.planted = { { id = "B" }, { id = "B" } } end },
		{ name = "plot expansion 11", apply = function(p) p.plot.expansion = 11 end },
		{ name = "inventory missing", apply = function(p) p.specimens = nil end },
		{ name = "tree index entry", apply = function(p) p.treeIndex = { Oak = true } end },
		{ name = "speed boost missing", apply = function(p) p.speedBoost = nil end },
		{ name = "boost time missing", apply = function(p) p.luckBoost.remaining = nil end },
		{ name = "plot emptied", apply = function(p) p.plot = {} end },
		{ name = "planted trees missing", apply = function(p) p.plot.planted = nil end },
		{ name = "pet index missing", apply = function(p) p.petIndex = nil end },
		{ name = "purchase markers missing", apply = function(p) p.pendingPurchases = nil end },
		{ name = "season points missing", apply = function(p) p.season.points = nil end },
		{ name = "onboarding steps missing", apply = function(p) p.onboarding.done = nil end },
		{ name = "season points", apply = function(p) p.season.points = -1 end },
		{ name = "nested Instance in an open record", apply = function(p) p.plot.totems = { Tier1 = Instance.new("Folder") } end },
		{ name = "nested function in an open record", apply = function(p) p.goals = { daily = { claim = function() end } } end },
		{ name = "non-finite nested number", apply = function(p) p.queue = { { progress = math.huge } } end },
		{ name = "mixed array and dictionary", apply = function(p) p.queue = { "first", named = "second" } end },
		{ name = "sparse numeric array", apply = function(p) p.queue = { [1] = "first", [3] = "third" } end },
		{ name = "unsupported table key type", apply = function(p) p.stats = { [false] = "invalid" } end },
		{ name = "invalid UTF-8 nested string", apply = function(p) p.petIndex = { [string.char(255)] = {} } end },
	}
	local accepted: { string } = {}
	for _, case in ipairs(damage) do
		local profile = Data.newTemplate()
		case.apply(profile)
		if not rejectedUntouched(profile) then
			table.insert(accepted, case.name)
		end
	end
	check("MOCK", #damage .. " kinds of damaged version 2 profile are all rejected and left untouched", #accepted == 0, table.concat(accepted, ", "))

	local cyclic: any = Data.newTemplate()
	cyclic.stats.self = cyclic.stats
	local cyclicOk, cyclicErr = pcall(Data.migrate, cyclic)
	check("MOCK", "cyclic nested tables are rejected without changing the profile", not cyclicOk and cyclic.stats.self == cyclic.stats and cyclic.version == 2 and string.find(tostring(cyclicErr), "cyclic table reference", 1, true) ~= nil)
	cyclic.stats.self = nil

	local healthy: any = Data.newTemplate()
	healthy.coins, healthy.axeTier, healthy.speedLevel = 9e15, 5, 6
	healthy.ownedAxes = { ["1"] = true, ["5"] = true } -- v1.4 has no buy-in-order rule
	healthy.specimens = { { id = "A" }, { id = "B" } }
	healthy.plot.totems = { Tier1 = { active = true, count = 1 } }
	healthy.queue = { { seed = "Moss Oak", count = 1 } }
	healthy.unknownFutureField = { anything = true }
	local previousCandidate: any = Data.newTemplate()
	previousCandidate.sp = nil -- saved by the 2026-12-23 candidate, which had no sp field
	check("MOCK", "valid limit values, skipped axes, unknown extra fields and 2026-12-23 profiles still load",
		pcall(Data.migrate, healthy) and pcall(Data.migrate, previousCandidate) and healthy.unknownFutureField.anything == true)

	-- Old saves that predate newer fields (no luckBoost, treeIndex, pendingPurchases; a smaller plot table).
	local early = Fakes.v1Profile({ plot = { expansion = 3 }, coins = 77 })
	local earlyOk, earlyErr = pcall(Data.migrate, early)
	check("MOCK", "an old save without the newer fields converts, keeping what it had",
		earlyOk and early.version == 2 and early.coins == 77 and early.plot.expansion == 3
			and type(early.plot.planted) == "table" and early.luckBoost.tier == 0 and type(early.pendingPurchases) == "table",
		tostring(earlyErr))

	-- A server that dies after converting but before saving simply converts again, with the same result.
	local stored = Fakes.v1Profile({ axeTier = 4, stationTier = 3, runMultiplierLevel = 5, sp = 800, coins = 1234 })
	local firstTry, secondTry = Fakes.deepCopy(stored), Fakes.deepCopy(stored)
	Data.migrate(firstTry)
	Data.migrate(secondTry)
	local snapshot = Fakes.deepCopy(firstTry)
	Data.migrate(firstTry)
	Data.migrate(firstTry)
	check("MOCK", "conversion is deterministic and repeating it changes nothing",
		deepEqual(firstTry, secondTry) and deepEqual(firstTry, snapshot) and firstTry.speedLevel == 4)

	-- Stored version 1 data, through ProfileStore.Mock and the real Data module, including a rejoin.
	local rejoinStore = ProfileStore.New("Phase0_Migration_Rejoin", Data.newTemplate()).Mock
	local function seed(userId: number, contents: any)
		local session = rejoinStore:StartSessionAsync(Config.Data.KeyPrefix .. userId, { Cancel = never })
		table.clear(session.Data)
		for k, v in pairs(contents) do
			session.Data[k] = v
		end
		session:EndSession()
		task.wait(0.5)
	end
	Fakes.withStore(rejoinStore, function()
		local first = Fakes.player("FakeRejoin")
		seed(first.UserId, stored)
		Data._test.load(first)
		local loaded = Fakes.deepCopy(Data.get(first))
		Data._test.release(first)
		task.wait(0.5)
		local saved = rejoinStore:GetAsync(Config.Data.KeyPrefix .. first.UserId)
		check("MOCK", "the converted save is what got stored when the player left (ProfileStore.Mock)",
			saved ~= nil and saved.Data.version == 2 and saved.Data.speedLevel == 4 and saved.Data.coins == 1234)
		local again = Fakes.player("FakeRejoin")
		again.UserId = first.UserId
		Data._test.load(again)
		check("MOCK", "old save converts on join and is identical after leaving and rejoining (ProfileStore.Mock)",
			loaded ~= nil and loaded.version == 2 and loaded.speedLevel == 4 and loaded.coins == 1234 and deepEqual(loaded, Data.get(again)))
		Data._test.release(again)
		task.wait(0.5)

		local broken = Fakes.player("FakeDamagedSave")
		seed(broken.UserId, Fakes.v1Profile({ stationTier = 9, coins = 500 }))
		Data._test.load(broken)
		task.wait(0.5)
		local view = rejoinStore:GetAsync(Config.Data.KeyPrefix .. broken.UserId)
		check("MOCK", "a damaged old save kicks the player and the stored data is left as it was",
			broken.kicked ~= nil and Data.get(broken) == nil and view ~= nil and view.Data.version == 1
				and view.Data.stationTier == 9 and view.Data.coins == 500 and view.Data.speedLevel == nil)
	end)

	-- 4. Lifecycle through the real Data module ------------------------------------------------------------------
	Fakes.withStore(Fakes.store("ok"), function()
		local store = Data._test.getStore()
		local fp = Fakes.player("FakeLoad")
		Data._test.load(fp)
		local loaded = Data.get(fp)
		local profile = store.lastProfile
		check("MOCK", "load registers a migrated profile for the player", loaded ~= nil and loaded.version == 2)
		check("MOCK", "load calls AddUserId and Reconcile and uses the Player_<userId> key", profile.userIds[1] == fp.UserId and profile.reconciled and store.keys[1] == Config.Data.KeyPrefix .. fp.UserId)
		check("MOCK", "load creates a trove for the player", Data.trove(fp) ~= nil)
		Data._test.load(fp)
		check("MOCK", "a duplicate load request is ignored (one session start)", store.startCalls == 1)
		Data._test.release(fp)
		check("MOCK", "release ends the session once, clears profile and trove, and does not kick", Data.get(fp) == nil and profile.endCalls == 1 and Data.trove(fp) == nil and fp.kicked == nil)
		check("MOCK", "releasing twice is safe and ends the session only once", pcall(Data._test.release, fp) and profile.endCalls == 1)
	end)

	Fakes.withStore(Fakes.store("ok"), function()
		local store = Data._test.getStore()
		local fp = Fakes.player("FakePlayerRemoving")
		Data._test.load(fp)
		local profile = store.lastProfile
		Data._test.releaseAfterPlayerRemoving(fp)
		check("MOCK", "ordinary PlayerRemoving waits one Heartbeat then ends the profile and clears Data/Trove state",
			Data.get(fp) == nil and Data.trove(fp) == nil and profile.endCalls == 1)
	end)

	Fakes.withStore(Fakes.store("ok"), function()
		local store = Data._test.getStore()
		local fp = Fakes.player("FakeShutdownRelease")
		Data._test.load(fp)
		local profile = store.lastProfile
		local releaseFinished = false
		task.spawn(function()
			Data._test.releaseAfterPlayerRemoving(fp)
			releaseFinished = true
		end)
		-- Simulate BindToClose setting IsClosing while the PlayerRemoving callback
		-- is suspended at its one-Heartbeat handoff.
		ProfileStore.IsClosing = true
		local deadline = os.clock() + 1
		while not releaseFinished and os.clock() < deadline do
			task.wait(0.05)
		end
		local clearedWithoutManualEnd = releaseFinished
			and Data.get(fp) == nil
			and Data.trove(fp) == nil
			and profile.endCalls == 0
		ProfileStore.IsClosing = false
		check("MOCK", "shutdown begins during PlayerRemoving Heartbeat handoff; Data/Trove clear without Manual EndSession",
			clearedWithoutManualEnd)
		if profile and profile.endCalls == 0 then profile:EndSession() end -- clean the isolated mock fixture
	end)

	Fakes.withStore(Fakes.store("legacyV1"), function()
		local store = Data._test.getStore()
		local fp = Fakes.player("FakeLegacyV1")
		Data._test.load(fp)
		local loaded = Data.get(fp)
		local profile = store.lastProfile
		check("MOCK", "load migrates v1 profile before Reconcile and preserves legacy data",
			loaded ~= nil and loaded.version == 2 and type(loaded.treeIndex) == "table"
				and type(loaded.petIndex) == "table"
				and loaded.encyclopedia.LegacySentinel.nested.count == 17
				and profile.reconcileSnapshot.version == 2)
		Data._test.release(fp)
	end)

		Fakes.withStore(Fakes.store("missingVersion"), function()
		local store = Data._test.getStore()
		local fp = Fakes.player("FakeMissingVersion")
		Data._test.load(fp)
		task.wait(0.1)
		check("MOCK", "load refuses a profile with no version before Reconcile can mask it",
			store.lastProfile.endCalls == 1 and fp.kicked ~= nil and Data.get(fp) == nil)
	end)

		Fakes.withStore(Fakes.store("nil"), function()
		local fp = Fakes.player("FakeNilLoad")
		Data._test.load(fp)
		settle()
		check("MOCK", "a load that returns no profile kicks the player and leaves no state", fp.kicked ~= nil and fp.kicked:find("Could not load", 1, true) ~= nil and Data.get(fp) == nil and Data.trove(fp) == nil)
	end)
	Fakes.withStore(Fakes.store("error"), function()
		local fp = Fakes.player("FakeErrorLoad")
		Data._test.load(fp)
		settle()
		check("MOCK", "a store that throws kicks the player and leaves no state", fp.kicked ~= nil and Data.get(fp) == nil and Data.trove(fp) == nil)
	end)
	Fakes.withStore(Fakes.store("badVersion"), function()
		local store = Data._test.getStore()
		local fp = Fakes.player("FakeNewer")
		Data._test.load(fp)
		settle()
		check("MOCK", "a profile newer than this server is refused: session ended, player kicked, no state", store.lastProfile.endCalls == 1 and fp.kicked ~= nil and Data.get(fp) == nil and Data.trove(fp) == nil)
	end)
	Fakes.withStore(Fakes.store("oldVersion"), function()
		local store = Data._test.getStore()
		local fp = Fakes.player("FakeNoMigration")
		Data._test.load(fp)
		settle()
		check("MOCK", "a version-zero profile is refused the same way", store.lastProfile.endCalls == 1 and fp.kicked ~= nil and Data.get(fp) == nil)
	end)

	-- 5. Players leaving while a profile loads ---------------------------------------------------------------------
	Fakes.withStore(Fakes.store("wait"), function()
		local store = Data._test.getStore()
		local fp = Fakes.player("FakeLeaveWaiting")
		task.spawn(Data._test.load, fp)
		task.wait(0.1)
		check("MOCK", "while waiting on the session lock the player holds a trove", Data.trove(fp) ~= nil)
		local waited: any = "pending"
		task.spawn(function()
			waited = Data.waitFor(fp)
		end)
		fp.Parent = nil
		Data._test.release(fp) -- what PlayerRemoving does
		task.wait(0.15)
		check("MOCK", "waitFor returns nil when the player leaves before the profile loads", waited == nil)
		check("MOCK", "leaving while waiting for the lock leaves no profile, trove or kick", Data.get(fp) == nil and Data.trove(fp) == nil and fp.kicked == nil and store.startCalls == 1)
	end)
	Fakes.withStore(Fakes.store("slowOk"), function()
		local store = Data._test.getStore()
		local fp = Fakes.player("FakeLeaveAfterLoad")
		task.spawn(Data._test.load, fp)
		task.wait(0.03)
		fp.Parent = nil
		Data._test.release(fp)
		task.wait(0.2)
		check("MOCK", "a profile that arrives after the player left is ended and never registered", store.lastProfile ~= nil and store.lastProfile.endCalls == 1 and Data.get(fp) == nil and Data.trove(fp) == nil)
	end)
	Fakes.withStore(Fakes.store("slowOk"), function()
		local fp = Fakes.player("FakeWaitFor")
		local got: any = nil
		task.spawn(function()
			got = Data.waitFor(fp)
		end)
		task.spawn(Data._test.load, fp)
		task.wait(0.3)
		check("MOCK", "waitFor returns the profile data once it loads", got ~= nil and got == Data.get(fp))
		Data._test.release(fp)
	end)

	-- 6. Session ending ------------------------------------------------------------------------------------------
	Fakes.withStore(Fakes.store("ok"), function()
		local store = Data._test.getStore()
		local fp = Fakes.player("FakeLostSession")
		Data._test.load(fp)
		store.lastProfile:LoseSession()
		settle()
		check("MOCK", "a lost session removes the profile and kicks the player", Data.get(fp) == nil and fp.kicked ~= nil and fp.kicked:find("session ended", 1, true) ~= nil)
		check("MOCK", "and the player's trove is cleaned once they are gone", Data.trove(fp) == nil)
	end)

	-- 7. saveConfirmed -------------------------------------------------------------------------------------------
	Fakes.withStore(Fakes.store("ok"), function()
		local store = Data._test.getStore()
		local fp = Fakes.player("FakeSave")
		Data._test.load(fp)
		local profile = store.lastProfile
		check("MOCK", "saveConfirmed is true when the saved snapshot satisfies the check", Data.saveConfirmed(fp, function(saved: any)
			return saved.version == 2
		end, 1))
		profile.Data.coins = 5
		profile.saveMode = "stale"
		check("MOCK", "an old snapshot is reported first, the fresh one second: confirmed on the fresh one", Data.saveConfirmed(fp, function(saved: any)
			return saved.coins == 5
		end, 1))

		-- A Profile:Save exception must return false and still execute the normal listener/event cleanup.
		local originalSave = profile.Save
		profile.Save = function()
			error("save boom (expected in this test)")
		end
		local saveCallOk, saveResult = pcall(Data.saveConfirmed, fp, function()
			return true
		end, 1)
		check("MOCK", "a throwing Profile:Save returns false without escaping", saveCallOk and saveResult == false)
		profile.Save = originalSave
		profile.saveMode = "ok" -- reset the previous stale-mode delayed callback before the next assertion
		check("MOCK", "saveConfirmed still works after a throwing Profile:Save", Data.saveConfirmed(fp, function(saved: any)
			return saved.version == 2
		end, 1))

		profile.saveMode = "never"
		local t0 = os.clock()
		local noReport = Data.saveConfirmed(fp, function()
			return true
		end, 0.3)
		local waited = os.clock() - t0
		check("MOCK", "a save that never reports returns false after the timeout", noReport == false and waited >= 0.25 and waited < 0.8, ("returned %s after %.2fs"):format(tostring(noReport), waited))
		profile.saveMode = "ok"
		t0 = os.clock()
		local threw = Data.saveConfirmed(fp, function()
			error("check bug (expected in this test)")
		end, 1.5)
		waited = os.clock() - t0
		check("MOCK", "a throwing check fails fast instead of waiting for the timeout", threw == false and waited < 0.5, ("returned %s after %.2fs"):format(tostring(threw), waited))
		profile.saveMode = "never"
		task.delay(0.1, function()
			profile:LoseSession()
		end)
		t0 = os.clock()
		local lost = Data.saveConfirmed(fp, function()
			return true
		end, 1.5)
		waited = os.clock() - t0
		check("MOCK", "a session that ends while waiting returns false promptly", lost == false and waited < 0.6, ("returned %s after %.2fs"):format(tostring(lost), waited))
		settle()
		check("MOCK", "saveConfirmed is false at once for a player without a profile", Data.saveConfirmed(Fakes.player("FakeNoProfile"), function()
			return true
		end, 1) == false)
	end)

	skip("LIVE-ONLY", "a second server cannot load a held profile (cross-server session lock)", "needs two live servers on a published place; Studio shares one process and the mock store")
	skip("LIVE-ONLY", "profile persistence across real server restarts", "the mock store is in memory; needs the live DataStore, which these tests must never touch")
	skip("LIVE-ONLY", "real DataStore failures, throttling and save retries", "only fake stores can simulate them here; the real behaviour belongs to ProfileStore and needs a live test")
	skip("LIVE-ONLY", "session end on server shutdown (ProfileStore.IsClosing)", "IsClosing is set only by BindToClose when a live server closes")
end
```


## ServerScriptService.Server.Tests.AnalyticsTests (ModuleScript)

```luau
--!strict
-- Analytics wrapper. STUDIO tests call the real AnalyticsService, which only proves the call is accepted:
-- delivery to the Creator Hub dashboard cannot be observed from Studio.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local server = script.Parent.Parent
local Analytics = require(server.Analytics)
local Data = require(server.Data)
local Config = require(ReplicatedStorage.Shared.Config)
local TestKit = require(script.Parent.TestKit)
local Fakes = require(script.Parent.Fakes)

local check, skip = TestKit.check, TestKit.skip

-- A stand-in for AnalyticsService: records every call (without self) and fails the named method once on demand.
local function newFakeService(): any
	local fake: any = { calls = {}, failNext = nil }
	for _, method in ipairs({ "LogOnboardingFunnelStepEvent", "LogCustomEvent", "LogEconomyEvent", "LogProgressionEvent" }) do
		fake[method] = function(_self: any, ...: any)
			table.insert(fake.calls, { method = method, args = table.pack(...) })
			if fake.failNext == method then
				fake.failNext = nil
				error("fake " .. method .. " failure (expected in this test)")
			end
		end
	end
	return fake
end

local function run(player: Player)
	local data = Data.get(player)
	Analytics._test.reset()

	-- Existing checks (kept)
	local sent = Analytics.custom(player, "TreeFelled", 1)
	local last = Analytics.recent[#Analytics.recent]
	check("STUDIO", "custom event is logged", sent and last ~= nil and last.name == "TreeFelled")
	check("STUDIO", "unknown custom event is refused", not Analytics.custom(player, "NotInConfig", 1))
	check("STUDIO", "the superseded Encyclopedia event name is refused", not Analytics.custom(player, "EncyclopediaDiscovery", 1))
	check("STUDIO", "the unapproved SpecimenUprooted event name is refused", not Analytics.custom(player, "SpecimenUprooted", 1))
	local firstStep = Analytics.funnel(player, 99, "Phase0SelfTest")
	local secondStep = Analytics.funnel(player, 99, "Phase0SelfTest")
	check("STUDIO", "a funnel step is logged only once", firstStep and not secondStep)
	if data then
		data.onboarding.done["99"] = nil
	end

	-- Optional custom-event values must use the platform default and reject non-finite numbers.
	do
		local fake = newFakeService()
		Analytics._test.setService(fake)
		local sentDefault = Analytics.custom(player, "IndexTreeDiscovery")
		local call = fake.calls[1]
		check("MOCK", "an omitted custom event value is sent as the AnalyticsService default of 1",
			sentDefault and call ~= nil and call.args[2] == "IndexTreeDiscovery" and call.args[3] == 1)
		local beforeInvalid = #fake.calls
		check("MOCK", "NaN and infinite custom event values are rejected without sending",
			not Analytics.custom(player, "TreeFelled", 0 / 0)
				and not Analytics.custom(player, "TreeFelled", math.huge)
				and not Analytics.custom(player, "TreeFelled", -math.huge)
				and #fake.calls == beforeInvalid)
		Analytics._test.reset()
	end

	-- Economy and progression wrappers
	local econ = Analytics.economy(player, "Source", "Coins", 100, 10, "Gameplay")
	check("STUDIO", "an economy Source event is accepted by AnalyticsService", econ and Analytics.recent[#Analytics.recent].kind == "economy")
	check("STUDIO", "an economy Sink event is accepted by AnalyticsService", Analytics.economy(player, "Sink", "Coins", 90, 10, "Gameplay", "AxeShop"))
	check("STUDIO", "an invalid economy flow is refused without throwing", not (Analytics.economy :: any)(player, "Bogus", "Coins", 1, 1, "Gameplay"))
	check("STUDIO", "an invalid economy transaction type is refused without throwing", not Analytics.economy(player, "Source", "Coins", 1, 1, "Bogus"))
	check("STUDIO", "a progression Begin event is accepted by AnalyticsService", Analytics.progression(player, "AxeTier", "Begin", 1) and Analytics.recent[#Analytics.recent].kind == "progression")
	check("STUDIO", "a progression Complete event is accepted by AnalyticsService", Analytics.progression(player, "AxeTier", "Complete", 1))
	check("STUDIO", "an invalid progression status is refused without throwing", not (Analytics.progression :: any)(player, "AxeTier", "Nope", 1))

	-- Argument order and enum mapping, observed through a fake service (the real service accepts any numbers)
	do
		local fake = newFakeService()
		Analytics._test.setService(fake)
		Analytics.economy(player, "Source", "Coins", 1020, 1000, "Gameplay", "Bundle1")
		local call = fake.calls[1]
		check("MOCK", "economy sends the amount before the ending balance, as AnalyticsService documents", call ~= nil and call.method == "LogEconomyEvent" and call.args[1] == player and call.args[3] == "Coins" and call.args[4] == 1000 and call.args[5] == 1020, call and ("amount %s, ending balance %s"):format(tostring(call.args[4]), tostring(call.args[5])) or "no call")
		check("MOCK", "economy sends the flow enum, the transaction type name and the SKU", call ~= nil and call.args[2] == Enum.AnalyticsEconomyFlowType.Source and call.args[6] == "Gameplay" and call.args[7] == "Bundle1")
		fake.failNext = "LogEconomyEvent"
		check("MOCK", "an economy event whose send fails returns false", Analytics.economy(player, "Sink", "Coins", 90, 10, "Gameplay") == false)

		fake.calls = {}
		Analytics.progression(player, "AxeTier", "Begin", 3)
		call = fake.calls[1]
		check("MOCK", "progression Begin is sent as AnalyticsProgressionType.Start with the level and a level name", call ~= nil and call.method == "LogProgressionEvent" and call.args[2] == "AxeTier" and call.args[3] == Enum.AnalyticsProgressionType.Start and call.args[4] == 3 and type(call.args[5]) == "string" and call.args[5] ~= "")
		Analytics.progression(player, "AxeTier", "Complete", 3)
		check("MOCK", "progression Complete is sent as AnalyticsProgressionType.Complete", fake.calls[2] ~= nil and fake.calls[2].args[3] == Enum.AnalyticsProgressionType.Complete)
		Analytics.progression(player, "AxeTier", "Fail", 3)
		check("MOCK", "progression Fail is sent as AnalyticsProgressionType.Fail", fake.calls[3] ~= nil and fake.calls[3].args[3] == Enum.AnalyticsProgressionType.Fail)
		Analytics.progression(player, "AxeTier", "Begin", nil, "Stone Axe")
		check("MOCK", "progression defaults the level to 1 and passes an explicit level name through", fake.calls[4] ~= nil and fake.calls[4].args[4] == 1 and fake.calls[4].args[5] == "Stone Axe")
		local before = #fake.calls
		check("MOCK", "an invalid progression status is refused and nothing is sent", not (Analytics.progression :: any)(player, "AxeTier", "Nope", 1) and #fake.calls == before)
		fake.failNext = "LogProgressionEvent"
		check("MOCK", "a progression event whose send fails returns false", Analytics.progression(player, "AxeTier", "Begin", 1) == false)
		Analytics._test.reset()
	end

	-- Funnel persistence and failure handling
	if data then
		local step = Analytics.funnel(player, 98, "Phase0PersistTest")
		check("STUDIO", "a logged funnel step is in the profile and in the next saved snapshot", step and Data.saveConfirmed(player, function(saved: any)
			return saved.onboarding.done["98"] == true
		end, 2))
		data.onboarding.done["98"] = nil
	end
	-- The failure path is driven through a fake service: a plain-table fake player does not make the real
	-- AnalyticsService throw (it only logs an engine error), so the real service cannot simulate a failed send.
	Fakes.withStore(Fakes.store("ok"), function()
		local fp = Fakes.player("FakeFunnel")
		Data._test.load(fp)
		local fakeData = Data.get(fp)
		local fake = newFakeService()
		Analytics._test.setService(fake)
		fake.failNext = "LogOnboardingFunnelStepEvent"
		local sentFake = Analytics.funnel(fp, 7, "FakeStep")
		check("MOCK", "a funnel step whose send fails returns false", fakeData ~= nil and sentFake == false and #fake.calls == 1)
		check("MOCK", "and is not marked done, so it can be retried", fakeData ~= nil and fakeData.onboarding.done["7"] == nil)
		local lastSent = Analytics.recent[#Analytics.recent]
		check("MOCK", "and a failed send is not recorded as sent", lastSent == nil or lastSent.name ~= "FakeStep")
		local retried = Analytics.funnel(fp, 7, "FakeStep")
		check("MOCK", "the retry succeeds and marks the step done", retried == true and fakeData ~= nil and fakeData.onboarding.done["7"] == true and #fake.calls == 2)
		check("MOCK", "a step that is already done is not sent again", Analytics.funnel(fp, 7, "FakeStep") == false and #fake.calls == 2)
		Analytics._test.reset()
		Data._test.release(fp)
	end)
	check("MOCK", "a funnel step for a player without a profile returns false", Analytics.funnel(Fakes.player("FakeNoProfile"), 1, "NoProfile") == false)

	-- Budget: 120 + 20 x players per minute
	Analytics._test.reset()
	local budget = Config.Analytics.BaseBudget + Config.Analytics.PerPlayerBudget * #Players:GetPlayers()
	local accepted = 0
	for i = 1, budget + 30 do
		if Analytics.custom(player, "TreeFelled", i) then
			accepted += 1
		end
	end
	check("STUDIO", "the per-minute budget caps accepted events and counts the dropped ones", accepted == budget and Analytics.droppedCount() == 30, ("accepted %d of %d, dropped %d"):format(accepted, budget + 30, Analytics.droppedCount()))
	Analytics._test.setClock(function()
		return os.clock() + Config.Analytics.WindowSeconds + 1
	end)
	check("STUDIO", "a new one-minute window restores the budget", Analytics.custom(player, "TreeFelled", 1))
	Analytics._test.reset()

	skip("LIVE-ONLY", "events appearing on the Creator Hub analytics dashboard", "Studio does not report to the dashboard; verify on a published live server")
	skip("LIVE-ONLY", "budget scaling with real concurrent users", "Studio runs one player; the formula is checked with the player count that exists")
end

return function(ctx: { player: Player })
	local ok, err = pcall(run, ctx.player)
	Analytics._test.reset()
	if not ok then
		error(err, 0)
	end
end
```


## ServerScriptService.Server.Tests.ReceiptTests (ModuleScript)

```luau
--!strict
-- ReceiptService. Receipt processing is tested with fake environments [MOCK] and through the real Data.saveConfirmed
-- with a fake store. Roblox never calls ProcessReceipt in Studio, so real purchases are LIVE-ONLY.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local server = script.Parent.Parent
local Data = require(server.Data)
local ReceiptService = require(server.ReceiptService)
local Config = require(ReplicatedStorage.Shared.Config)
local TestKit = require(script.Parent.TestKit)
local Fakes = require(script.Parent.Fakes)

local check, skip = TestKit.check, TestKit.skip

local granted = Enum.ProductPurchaseDecision.PurchaseGranted
local notYet = Enum.ProductPurchaseDecision.NotProcessedYet

local function fakeEnv(playerObj: any, dataObj: any, confirm: (player: any, check: (saved: any) -> boolean) -> boolean): ReceiptService.Env
	return {
		getPlayer = function(userId: number)
			return if userId == 1 then playerObj else nil
		end,
		getData = function(p: any)
			return if p == playerObj then dataObj else nil
		end,
		confirmSave = confirm,
	}
end

local function sameList(a: { string }, b: { string }): boolean
	if #a ~= #b then
		return false
	end
	for i = 1, #a do
		if a[i] ~= b[i] then
			return false
		end
	end
	return true
end

return function(_ctx: { player: Player })
	local fakePlayer = { UserId = 1 } -- the service checks that the player matches the receipt
	local fakeData = Data.newTemplate()
	local saveWorks = true
	local env = fakeEnv(fakePlayer, fakeData, function(_p: any, check_: (saved: any) -> boolean)
		return saveWorks and check_(fakeData)
	end)

	-- Malformed receipt data must be rejected before any lookup or grant.
	check("MOCK", "a non-table receipt is rejected without throwing", ReceiptService.process(nil, env) == notYet)
	check("MOCK", "a string PlayerId is rejected before player lookup", ReceiptService.process({ PurchaseId = "BAD-PLAYER", PlayerId = "1", ProductId = -1 }, env) == notYet)
	check("MOCK", "a missing PurchaseId is rejected before grant", ReceiptService.process({ PlayerId = 1, ProductId = -1 }, env) == notYet)
	check("MOCK", "the zero placeholder ProductId is rejected", ReceiptService.process({ PurchaseId = "BAD-PRODUCT", PlayerId = 1, ProductId = 0 }, env) == notYet)

	-- Missing grant mapping (before any grant is registered)
	local noGrant = ReceiptService.process({ PurchaseId = "NG-1", PlayerId = 1, ProductId = -1 }, env)
	check("MOCK", "a mapped product with no registered grant is not processed and nothing is recorded", noGrant == notYet and next(fakeData.pendingPurchases) == nil)

	-- Registration
	check("MOCK", "a grant for an unknown product key is refused", not pcall(ReceiptService.registerGrant, "NO_SUCH_PRODUCT", function() end))
	ReceiptService.registerGrant("TEST", function(_player: any, d: any)
		if d.stats.throwGrant then
			error("grant bug (expected in this test)")
		end
		if d.stats.halfGrant then -- changes the profile, then goes wrong
			d.coins += 100
			d.plot.expansion += 1
			if d.stats.halfGrant == "yield" then
				task.wait()
				d.coins += 100
			elseif d.stats.halfGrant == "invalid" then
				d.coins = -1
			else
				error("grant bug after changing data (expected in this test)")
			end
		end
		d.stats.testPurchases = (d.stats.testPurchases or 0) + 1
	end)
	check("MOCK", "a second grant for the same product is refused", not pcall(ReceiptService.registerGrant, "TEST", function() end))

	-- Existing checks (kept)
	local info1 = { PurchaseId = "T-1", PlayerId = 1, ProductId = -1 }
	local d1 = ReceiptService.process(info1, env)
	local d2 = ReceiptService.process(info1, env)
	check("MOCK", "a repeated receipt grants once", d1 == granted and d2 == granted and fakeData.stats.testPurchases == 1)
	saveWorks = false
	local info2 = { PurchaseId = "T-2", PlayerId = 1, ProductId = -1 }
	local d3 = ReceiptService.process(info2, env)
	saveWorks = true
	local d4 = ReceiptService.process(info2, env)
	check("MOCK", "an unconfirmed save is retried and never double granted", d3 == notYet and d4 == granted and fakeData.stats.testPurchases == 2)
	check("MOCK", "player not in the server is not processed", ReceiptService.process({ PurchaseId = "T-3", PlayerId = 2, ProductId = -1 }, env) == notYet)
	check("MOCK", "unknown product is not processed", ReceiptService.process({ PurchaseId = "T-4", PlayerId = 1, ProductId = 12345 }, env) == notYet)

	-- Throwing grant
	fakeData.stats.throwGrant = true
	local before = fakeData.stats.testPurchases
	local infoThrow = { PurchaseId = "TH-1", PlayerId = 1, ProductId = -1 }
	local dThrow = ReceiptService.process(infoThrow, env)
	check("MOCK", "a throwing grant is not processed, not recorded and grants nothing", dThrow == notYet and fakeData.pendingPurchases["TH-1"] == nil and fakeData.stats.testPurchases == before)
	fakeData.stats.throwGrant = nil
	local dRetry = ReceiptService.process(infoThrow, env)
	check("MOCK", "the same receipt succeeds once the grant works, with exactly one grant", dRetry == granted and fakeData.stats.testPurchases == before + 1)

	-- All-or-nothing grants
	for _, mode in ipairs({ "error", "yield", "invalid" }) do
		local plot, coins, expansion = fakeData.plot, fakeData.coins, fakeData.plot.expansion
		local count = fakeData.stats.testPurchases
		local info = { PurchaseId = "HALF-" .. mode, PlayerId = 1, ProductId = -1 }
		fakeData.stats.halfGrant = mode
		local failed = ReceiptService.process(info, env)
		task.wait(0.1) -- a yielding grant must not resume later
		check("MOCK", "a grant that changes data then " .. (if mode == "error" then "errors" elseif mode == "yield" then "yields" else "leaves it invalid") .. " is rolled back completely",
			failed == notYet and fakeData.coins == coins and fakeData.plot == plot and fakeData.plot.expansion == expansion
				and fakeData.stats.testPurchases == count and fakeData.pendingPurchases[info.PurchaseId] == nil)
		fakeData.stats.halfGrant = nil
		check("MOCK", "the retry after a rolled-back " .. mode .. " grant gives it exactly once",
			ReceiptService.process(info, env) == granted and fakeData.stats.testPurchases == count + 1)
	end

	-- Concurrent duplicate deliveries
	local slowEnv = fakeEnv(fakePlayer, fakeData, function(_p: any, check_: (saved: any) -> boolean)
		task.wait(0.05)
		return check_(fakeData)
	end)
	local results: { any } = {}
	local countBefore = fakeData.stats.testPurchases
	for i = 1, 3 do
		task.spawn(function()
			results[i] = ReceiptService.process({ PurchaseId = "CC-1", PlayerId = 1, ProductId = -1 }, slowEnv)
		end)
	end
	task.wait(0.3)
	check("MOCK", "three concurrent deliveries of one receipt all report granted but grant once", results[1] == granted and results[2] == granted and results[3] == granted and fakeData.stats.testPurchases == countBefore + 1)

	local wrongEnv = fakeEnv({ UserId = 2 }, Data.newTemplate(), function()
		return true
	end)
	check("MOCK", "a player whose UserId does not match the receipt is refused", ReceiptService.process({ PurchaseId = "WRONG-ID", PlayerId = 1, ProductId = -1 }, wrongEnv) == notYet)

	-- Permanent ledger (replaces the old 200-entry history)
	check("STUDIO", "in Studio the receipt ledger is in memory, never a real DataStore", ReceiptService._test.ledgerIsMock())
	local manyData = Data.newTemplate()
	local fastEnv = fakeEnv(fakePlayer, manyData, function(_p: any, check_: (saved: any) -> boolean)
		return check_(manyData)
	end)
	local many = Config.Data.MaxPurchaseHistory + 5
	for i = 1, many do
		ReceiptService.process({ PurchaseId = "MANY-" .. i, PlayerId = 1, ProductId = -1 }, fastEnv)
	end
	local replay = ReceiptService.process({ PurchaseId = "MANY-1", PlayerId = 1, ProductId = -1 }, fastEnv)
	check("MOCK", "a very old receipt is still recognised and not granted again; no markers pile up", replay == granted and manyData.stats.testPurchases == many and next(manyData.pendingPurchases) == nil)

	-- Damaged profile history is never repaired by overwriting it
	for _, field in ipairs({ "purchases", "pendingPurchases" }) do
		local damaged: any = Data.newTemplate()
		damaged[field] = "damaged"
		local damagedEnv = fakeEnv(fakePlayer, damaged, function()
			return true
		end)
		local result = ReceiptService.process({ PurchaseId = "DMG-" .. field, PlayerId = 1, ProductId = -1 }, damagedEnv)
		check("MOCK", "damaged " .. field .. " leaves the receipt unresolved and untouched", result == notYet and damaged[field] == "damaged" and damaged.stats.testPurchases == nil)
	end

	-- Through the real Data.saveConfirmed with a fake store
	Fakes.withStore(Fakes.store("ok"), function()
		local fp = Fakes.player("FakeBuyer")
		fp.UserId = 1
		Data._test.load(fp)
		local profile = Data._test.getStore().lastProfile
		local liveData = Data.get(fp)
		local realEnv: ReceiptService.Env = {
			getPlayer = function(userId: number)
				return if userId == 1 then fp else nil
			end,
			getData = function(p: any)
				return Data.get(p)
			end,
			confirmSave = function(p: any, check_: (saved: any) -> boolean)
				return Data.saveConfirmed(p, check_, 0.4)
			end,
		}
		local info = { PurchaseId = "RS-1", PlayerId = 1, ProductId = -1 }
		profile.saveMode = "never"
		local t0 = os.clock()
		local r1 = ReceiptService.process(info, realEnv)
		local waited = os.clock() - t0
		check("MOCK", "when the save never completes the receipt is not processed after the timeout, with the grant applied once in memory", r1 == notYet and waited >= 0.35 and liveData ~= nil and liveData.stats.testPurchases == 1 and liveData.pendingPurchases["RS-1"] == "TEST", ("%s after %.2fs"):format(tostring(r1), waited))
		profile.saveMode = "ok"
		local r2 = ReceiptService.process(info, realEnv)
		check("MOCK", "the retry once saves work is granted without a second grant", r2 == granted and liveData ~= nil and liveData.stats.testPurchases == 1)
		Data._test.release(fp)
	end)

	-- Handler, init and configuration checks
	check("MOCK", "the ProcessReceipt handler returns NotProcessedYet for malformed receipt info without throwing", pcall(ReceiptService.handler, nil) and ReceiptService.handler(nil) == notYet)
	check("MOCK", "the handler returns NotProcessedYet for a player who is not in the server", ReceiptService.handler({ PlayerId = -999999, ProductId = -1, PurchaseId = "x" }) == notYet)
	check("MOCK", "init registers the receipt handler exactly once: a second init is refused", not pcall(ReceiptService.init))
	check("MOCK", "missingGrants flags live products that have no grant", sameList(ReceiptService.missingGrants({ A = { productId = 5 }, B = { productId = 6, testOnly = true }, C = { productId = 0 }, D = { productId = 7 } }), { "A", "D" }))
	check("MOCK", "the shipped Config has no live product without a grant", #ReceiptService.missingGrants() == 0)

	skip("LIVE-ONLY", "Roblox calling ProcessReceipt for a real Developer Product purchase", "the real product IDs are still placeholders; needs a test purchase once they exist")
	skip("LIVE-ONLY", "receipt retries by Roblox after NotProcessedYet", "only Roblox's servers retry receipts")
end
```


## ServerScriptService.Server.Tests.NetRateStrikePolicyTests (ModuleScript)

```luau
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
```


## ServerScriptService.Server.Tests.PlotServiceTests (ModuleScript)

```luau
--!strict
-- Isolated MOCK tests for the six-plot allocator and STUDIO world-model binding.
-- No DataStore or real player profiles are used.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local Config = require(ReplicatedStorage.Shared.Config)
local PlotService = require(script.Parent.Parent.PlotService)

local function makePlayer(name: string, userId: number): any
	local player = {
		Name = name,
		UserId = userId,
		Parent = Players,
		attributes = {},
		kicked = nil,
	}
	function player:SetAttribute(attributeName: string, value: any)
		self.attributes[attributeName] = value
	end
	function player:Kick(message: string)
		self.kicked = message
	end
	return player
end

return function(TestKit: any)
	TestKit.module("Plot")

	-- In the full server runner Main already initialized PlotService; the guard makes this safe
	-- when the suite is also invoked directly in an Edit-DataModel MOCK harness.
	PlotService.init()

	local expectedIds = { "Plot_01", "Plot_02", "Plot_03", "Plot_04", "Plot_05", "Plot_06" }
	local idsValid = #Config.World.PlotIds == 6 and Config.World.TargetMaxPlayersPerServer == 6
	local seenIds = {}
	for index, plotId in ipairs(Config.World.PlotIds) do
		if plotId ~= expectedIds[index] or seenIds[plotId] then
			idsValid = false
		end
		seenIds[plotId] = true
	end
	TestKit.check("MOCK", "world config has six unique plot IDs and a six-player target", idsValid)
	TestKit.check(
		"STUDIO",
		"actual Players.MaxPlayers is six and matches the configured target",
		Players.MaxPlayers == 6 and Players.MaxPlayers == Config.World.TargetMaxPlayersPerServer
	)

	TestKit.check(
		"MOCK",
		"world config contains exactly the six approved biome names",
		#Config.World.Biomes == 6
			and Config.World.Biomes[1] == "Mossroot Glade"
			and Config.World.Biomes[2] == "Emberleaf Woods"
			and Config.World.Biomes[3] == "Sunscar Dunes"
			and Config.World.Biomes[4] == "Glimmervault"
			and Config.World.Biomes[5] == "Moonwhisper Grove"
			and Config.World.Biomes[6] == "Seraph Haven"
	)

	PlotService._test.reset()
	local players = {}
	local allUnique = true
	for index = 1, 6 do
		local player = makePlayer("PlotTester" .. index, 9000 + index)
		players[index] = player
		PlotService._test.assign(player)
		if player.attributes.PlotId ~= expectedIds[index] then
			allUnique = false
		end
	end
	TestKit.check("MOCK", "six players receive one unique plot each in fixed order", allUnique)

	-- Empty Model fixtures test only the binding contract; they are destroyed immediately and
	-- contain no geometry, visuals or game assets.
	local plotModel = Instance.new("Model")
	plotModel.Name = "Plot_01"
	plotModel.Parent = Workspace
	task.wait()
	TestKit.check(
		"STUDIO",
		"late-arriving Plot_01 model receives the existing owner's attributes automatically",
		plotModel:GetAttribute("OwnerUserId") == players[1].UserId
			and plotModel:GetAttribute("OwnerName") == players[1].Name
	)
	TestKit.check(
		"STUDIO",
		"getPlotModel returns the uniquely named Workspace model",
		PlotService.getPlotModel(players[1]) == plotModel
	)

	local duplicateModel = Instance.new("Model")
	duplicateModel.Name = "Plot_01"
	duplicateModel.Parent = Workspace
	task.wait()
	TestKit.check(
		"STUDIO",
		"duplicate plot model names fail closed instead of choosing an arbitrary model",
		plotModel:GetAttribute("OwnerUserId") == nil
			and duplicateModel:GetAttribute("OwnerUserId") == nil
			and PlotService.getPlotModel(players[1]) == nil
	)
	duplicateModel:Destroy()
	task.wait()
	TestKit.check(
		"STUDIO",
		"removing the duplicate restores the single valid model binding",
		plotModel:GetAttribute("OwnerUserId") == players[1].UserId
			and PlotService.getPlotModel(players[1]) == plotModel
	)
	plotModel:Destroy()
	task.wait()
	TestKit.check(
		"STUDIO",
		"removing a plot model clears its world binding but keeps session ownership",
		PlotService.getPlotModel(players[1]) == nil
			and PlotService.getPlotId(players[1]) == "Plot_01"
	)

	local repeated = players[1]
	PlotService._test.assign(repeated)
	TestKit.check(
		"MOCK",
		"duplicate assignment does not give one player a second plot",
		PlotService._test.getPlotId(repeated) == "Plot_01"
			and PlotService._test.isOwner(repeated, "Plot_01")
	)

	local seventh = makePlayer("PlotTester7", 9007)
	PlotService._test.assign(seventh)
	TestKit.check(
		"MOCK",
		"seventh player is refused when all six plots are occupied",
		seventh.kicked ~= nil and seventh.attributes.PlotId == nil
	)

	local released = players[3]
	PlotService._test.release(released)
	local replacement = makePlayer("PlotTester8", 9008)
	PlotService._test.assign(replacement)
	TestKit.check(
		"MOCK",
		"leaving player releases the plot for the next player",
		PlotService._test.getPlotId(replacement) == "Plot_03"
			and released.attributes.PlotId == nil
	)

	TestKit.check(
		"MOCK",
		"players cannot claim another player's plot",
		not PlotService._test.isOwner(players[1], "Plot_02")
			and PlotService._test.isOwner(players[2], "Plot_02")
	)

	PlotService._test.reset()
end
```
