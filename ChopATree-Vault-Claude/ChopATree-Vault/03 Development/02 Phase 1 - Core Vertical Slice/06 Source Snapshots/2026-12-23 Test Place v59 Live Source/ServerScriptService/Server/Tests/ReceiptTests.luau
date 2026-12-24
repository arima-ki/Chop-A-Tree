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
	local fakePlayer = {}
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
	check("MOCK", "a mapped product with no registered grant is not processed and nothing is recorded", noGrant == notYet and #fakeData.purchases == 0)

	-- Registration
	check("MOCK", "a grant for an unknown product key is refused", not pcall(ReceiptService.registerGrant, "NO_SUCH_PRODUCT", function() end))
	ReceiptService.registerGrant("TEST", function(_player: any, d: any)
		if d.stats.throwGrant then
			error("grant bug (expected in this test)")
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
	check("MOCK", "a throwing grant is not processed, not recorded and grants nothing", dThrow == notYet and table.find(fakeData.purchases, "TH-1") == nil and fakeData.stats.testPurchases == before)
	fakeData.stats.throwGrant = nil
	local dRetry = ReceiptService.process(infoThrow, env)
	check("MOCK", "the same receipt succeeds once the grant works, with exactly one grant", dRetry == granted and fakeData.stats.testPurchases == before + 1)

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

	-- History trimming
	local trimData = Data.newTemplate()
	local fastEnv = fakeEnv(fakePlayer, trimData, function(_p: any, check_: (saved: any) -> boolean)
		return check_(trimData)
	end)
	local maxHistory = Config.Data.MaxPurchaseHistory
	for i = 1, maxHistory + 5 do
		ReceiptService.process({ PurchaseId = "TRIM-" .. i, PlayerId = 1, ProductId = -1 }, fastEnv)
	end
	check("MOCK", "history is trimmed to MaxPurchaseHistory, oldest removed first, every receipt granted once", #trimData.purchases == maxHistory and trimData.purchases[1] == "TRIM-6" and trimData.purchases[maxHistory] == "TRIM-" .. (maxHistory + 5) and trimData.stats.testPurchases == maxHistory + 5)

	-- Through the real Data.saveConfirmed with a fake store
	Fakes.withStore(Fakes.store("ok"), function()
		local fp = Fakes.player("FakeBuyer")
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
		check("MOCK", "when the save never completes the receipt is not processed after the timeout, with the grant applied once in memory", r1 == notYet and waited >= 0.35 and liveData ~= nil and liveData.stats.testPurchases == 1 and table.find(liveData.purchases, "RS-1") ~= nil, ("%s after %.2fs"):format(tostring(r1), waited))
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

	skip("LIVE-ONLY", "Roblox calling ProcessReceipt for a real Developer Product purchase", "Roblox does not deliver receipts in Studio and the real product IDs are still placeholders")
	skip("LIVE-ONLY", "receipt retries by Roblox after NotProcessedYet", "only Roblox's servers retry receipts")
end