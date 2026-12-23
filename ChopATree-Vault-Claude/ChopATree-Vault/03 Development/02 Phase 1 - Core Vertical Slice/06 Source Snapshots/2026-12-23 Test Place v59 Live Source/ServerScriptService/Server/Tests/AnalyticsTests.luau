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