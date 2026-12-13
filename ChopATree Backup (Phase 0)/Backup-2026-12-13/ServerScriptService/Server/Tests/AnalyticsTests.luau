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

local function run(player: Player)
	local data = Data.get(player)
	Analytics._test.reset()

	-- Existing checks (kept)
	local sent = Analytics.custom(player, "AnalyticsSelfTest", 1)
	local last = Analytics.recent[#Analytics.recent]
	check("STUDIO", "custom event is logged", sent and last ~= nil and last.name == "AnalyticsSelfTest")
	check("STUDIO", "unknown custom event is refused", not Analytics.custom(player, "NotInConfig", 1))
	local firstStep = Analytics.funnel(player, 99, "Phase0SelfTest")
	local secondStep = Analytics.funnel(player, 99, "Phase0SelfTest")
	check("STUDIO", "a funnel step is logged only once", firstStep and not secondStep)
	if data then
		data.onboarding.done["99"] = nil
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

	-- Funnel persistence and failure handling
	if data then
		local step = Analytics.funnel(player, 98, "Phase0PersistTest")
		check("STUDIO", "a logged funnel step is in the profile and in the next saved snapshot", step and Data.saveConfirmed(player, function(saved: any)
			return saved.onboarding.done["98"] == true
		end, 2))
		data.onboarding.done["98"] = nil
	end
	Fakes.withStore(Fakes.store("ok"), function()
		local fp = Fakes.player("FakeFunnel")
		Data._test.load(fp)
		local fakeData = Data.get(fp)
		local sentFake = Analytics.funnel(fp, 7, "FakeStep")
		check("MOCK", "a funnel step whose send fails returns false", fakeData ~= nil and sentFake == false)
		check("MOCK", "and is not marked done, so it can be retried", fakeData ~= nil and fakeData.onboarding.done["7"] == nil)
		Data._test.release(fp)
	end)
	check("MOCK", "a funnel step for a player without a profile returns false", Analytics.funnel(Fakes.player("FakeNoProfile"), 1, "NoProfile") == false)

	-- Budget: 120 + 20 x players per minute
	Analytics._test.reset()
	local budget = Config.Analytics.BaseBudget + Config.Analytics.PerPlayerBudget * #Players:GetPlayers()
	local accepted = 0
	for i = 1, budget + 30 do
		if Analytics.custom(player, "AnalyticsSelfTest", i) then
			accepted += 1
		end
	end
	check("STUDIO", "the per-minute budget caps accepted events and counts the dropped ones", accepted == budget and Analytics.droppedCount() == 30, ("accepted %d of %d, dropped %d"):format(accepted, budget + 30, Analytics.droppedCount()))
	Analytics._test.setClock(function()
		return os.clock() + Config.Analytics.WindowSeconds + 1
	end)
	check("STUDIO", "a new one-minute window restores the budget", Analytics.custom(player, "AnalyticsSelfTest", 1))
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
