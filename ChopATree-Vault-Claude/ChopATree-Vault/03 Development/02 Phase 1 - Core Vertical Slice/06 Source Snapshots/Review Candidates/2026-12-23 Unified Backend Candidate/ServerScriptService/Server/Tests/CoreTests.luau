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
		DestroyTree = { 2, 1 }, PlacePedestal = { 4, 1 }, RemovePedestal = { 4, 1 }, StartTraining = { 1, 1 },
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
	check("MOCK", "rate limits match the Hub (Data & Remotes section 3) exactly, no extras", ratesMatch and rateCount == 14)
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