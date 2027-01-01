--!strict
-- Isolated MOCK regression suite for ReceiptService's durable PurchaseId ledger.
-- This module is never loaded by Main. It injects a fake UpdateAsync store and fake profile environment.
-- Do not use real purchases, live DataStores, or Robux when running this suite.

local RunService = game:GetService("RunService")
local server = script.Parent.Parent
local Config = require(game.ReplicatedStorage.Shared.Config)
local Decision = Enum.ProductPurchaseDecision

local function deepCopy(value: any): any
	if type(value) ~= "table" then
		return value
	end
	local copy = {}
	for key, item in pairs(value) do
		copy[key] = deepCopy(item)
	end
	return copy
end

local function run(): { passed: number, failed: number, total: number, checks: { any } }
	assert(RunService:IsStudio(), "ReceiptLedgerTests is Studio-only.")
	assert(Config.Data.UseLiveStoreInStudio == false, "Refusing to run with live Studio DataStores.")
	assert(Config.Receipts.LedgerStoreName == "ChopATree_Dev_ReceiptLedger_v1", "Unexpected test ledger configuration.")

	local dataClone = server.Data:Clone()
	dataClone.Name = "_ReceiptLedgerTestData"
	dataClone.Parent = server
	local Data = require(dataClone)

	local cloneA = server.ReceiptService:Clone()
	cloneA.Name = "_ReceiptLedgerTestA"
	cloneA.Parent = server
	local cloneB = server.ReceiptService:Clone()
	cloneB.Name = "_ReceiptLedgerTestB"
	cloneB.Parent = server

	local ok, result = pcall(function()
		local ServiceA = require(cloneA)
		local ServiceB = require(cloneB)

		local records: { [string]: any } = {}
		local failAllLedger = false
		local failLedgerComplete = false
		local store = {}

		function store:UpdateAsync(key: string, transform: (any) -> any)
			if failAllLedger then
				error("intentional fake ledger outage")
			end
			local current = records[key] ~= nil and deepCopy(records[key]) or nil
			local updated = transform(current)
			if updated ~= nil then
				if failLedgerComplete and type(updated) == "table" and updated.state == "granted" then
					error("intentional fake ledger completion outage")
				end
				records[key] = deepCopy(updated)
			end
			return records[key] ~= nil and deepCopy(records[key]) or nil
		end

		local player = { UserId = 1, Name = "MockBuyer" }
		local data = Data.newTemplate()
		local persisted = deepCopy(data)
		local saveFail = false
		local delayNextSave = false
		local saveEntered = false
		local env = {
			ledgerStore = store,
			getPlayer = function(userId: number)
				return if userId == player.UserId then player else nil
			end,
			getData = function(candidate: any)
				return if candidate == player then data else nil
			end,
			confirmSave = function(_candidate: any, predicate: (snapshot: any) -> boolean)
				if delayNextSave then
					delayNextSave = false
					saveEntered = true
					task.wait(0.3)
				end
				if saveFail then
					return false
				end
				local snapshot = deepCopy(data)
				if not predicate(snapshot) then
					return false
				end
				persisted = snapshot
				return true
			end,
		}

		ServiceA._test.mapProductId(-1, "TEST")
		ServiceB._test.mapProductId(-1, "TEST")
		ServiceA._test.mapProductId(-2, "SPEED_2X")
		local grantCount = 0
		local throwNextGrant = false
		local function testGrant(_buyer: any, profileData: any)
			if throwNextGrant then
				throwNextGrant = false
				error("intentional grant failure before mutation")
			end
			grantCount += 1
			profileData.stats.testGrants = (profileData.stats.testGrants or 0) + 1
		end
		ServiceA.registerGrant("TEST", testGrant)
		ServiceB.registerGrant("TEST", testGrant)

		local checks = {}
		local function check(name: string, passed: boolean, detail: string?)
			table.insert(checks, {
				name = name,
				passed = passed == true,
				detail = detail,
			})
		end

		check("profile template includes pending receipt markers", type(data.pendingPurchases) == "table")

		local duplicate = { PurchaseId = "DUP-1", PlayerId = 1, ProductId = -1 }
		local duplicateFirst = ServiceA.process(duplicate, env)
		local duplicateSecond = ServiceA.process(duplicate, env)
		check(
			"same-server duplicate is acknowledged once",
			duplicateFirst == Decision.PurchaseGranted
				and duplicateSecond == Decision.PurchaseGranted
				and grantCount == 1
				and records["DUP-1"].state == "granted"
		)

		local batchGranted = 0
		for index = 1, 205 do
			local decision = ServiceA.process({
				PurchaseId = "LONG-" .. index,
				PlayerId = 1,
				ProductId = -1,
			}, env)
			if decision == Decision.PurchaseGranted then
				batchGranted += 1
			end
		end
		local grantCountBeforeReplay = grantCount
		local oldReceiptReplay = ServiceB.process({
			PurchaseId = "LONG-1",
			PlayerId = 1,
			ProductId = -1,
		}, env)
		check(
			"205 receipts remain idempotent beyond the former 200-ID history limit",
			batchGranted == 205
				and oldReceiptReplay == Decision.PurchaseGranted
				and grantCount == grantCountBeforeReplay
				and records["LONG-1"].state == "granted"
		)

		saveFail = true
		local failedSave = ServiceA.process({
			PurchaseId = "SAVE-FAIL-1",
			PlayerId = 1,
			ProductId = -1,
		}, env)
		local grantsAfterFailedSave = grantCount
		saveFail = false
		local saveRetry = ServiceB.process({
			PurchaseId = "SAVE-FAIL-1",
			PlayerId = 1,
			ProductId = -1,
		}, env)
		check(
			"failed profile save remains retryable without a second grant",
			failedSave == Decision.NotProcessedYet
				and saveRetry == Decision.PurchaseGranted
				and grantCount == grantsAfterFailedSave
				and data.pendingPurchases["SAVE-FAIL-1"] == nil
		)

		failLedgerComplete = true
		local failedLedgerCompletion = ServiceA.process({
			PurchaseId = "LEDGER-FAIL-1",
			PlayerId = 1,
			ProductId = -1,
		}, env)
		local grantsAfterLedgerFailure = grantCount
		local markerPersisted = persisted.pendingPurchases["LEDGER-FAIL-1"] == "TEST"
		failLedgerComplete = false
		local ledgerRetry = ServiceB.process({
			PurchaseId = "LEDGER-FAIL-1",
			PlayerId = 1,
			ProductId = -1,
		}, env)
		check(
			"profile marker recovers an interrupted ledger completion without regrant",
			failedLedgerCompletion == Decision.NotProcessedYet
				and markerPersisted
				and ledgerRetry == Decision.PurchaseGranted
				and grantCount == grantsAfterLedgerFailure
				and records["LEDGER-FAIL-1"].state == "granted"
		)

		delayNextSave = true
		saveEntered = false
		local crossServerInfo = { PurchaseId = "CROSS-1", PlayerId = 1, ProductId = -1 }
		local grantsBeforeCross = grantCount
		local firstServerDecision = nil
		task.spawn(function()
			firstServerDecision = ServiceA.process(crossServerInfo, env)
		end)
		local deadline = os.clock() + 3
		while not saveEntered and os.clock() < deadline do
			task.wait(0.01)
		end
		local secondServerDuringClaim = ServiceB.process(crossServerInfo, env)
		while firstServerDecision == nil and os.clock() < deadline do
			task.wait(0.01)
		end
		local secondServerAfterCommit = ServiceB.process(crossServerInfo, env)
		check(
			"separate service instances cannot grant an active receipt twice",
			saveEntered
				and firstServerDecision == Decision.PurchaseGranted
				and secondServerDuringClaim == Decision.NotProcessedYet
				and secondServerAfterCommit == Decision.PurchaseGranted
				and records["CROSS-1"].state == "granted"
				and grantCount == grantsBeforeCross + 1
		)

		local claimOne = ServiceA._test.claimOnStore(store, "ABANDONED-1", 1, -1, "TEST", "token-old")
		local claimWhileActive = ServiceB._test.claimOnStore(store, "ABANDONED-1", 1, -1, "TEST", "token-new")
		records["ABANDONED-1"].leaseExpiresAt = os.time() - 1
		local claimAfterExpiry = ServiceB._test.claimOnStore(store, "ABANDONED-1", 1, -1, "TEST", "token-new")
		check(
			"active claim is exclusive and expired claim can be recovered",
			claimOne == "CLAIMED"
				and claimWhileActive == "BUSY"
				and claimAfterExpiry == "CLAIMED"
				and records["ABANDONED-1"].claimToken == "token-new"
		)

		local collision = ServiceB._test.claimOnStore(store, "ABANDONED-1", 2, -1, "TEST", "other-user")
		check(
			"PurchaseId metadata collision is rejected",
			collision == "CONFLICT" and records["ABANDONED-1"].userId == 1
		)

		table.insert(data.purchases, "LEGACY-1")
		local grantsBeforeLegacy = grantCount
		local legacyDecision = ServiceA.process({
			PurchaseId = "LEGACY-1",
			PlayerId = 1,
			ProductId = -1,
		}, env)
		check(
			"legacy profile receipt is migrated without a second grant",
			legacyDecision == Decision.PurchaseGranted
				and grantCount == grantsBeforeLegacy
				and records["LEGACY-1"].state == "granted"
		)

		local grantsBeforeThrow = grantCount
		throwNextGrant = true
		local throwDecision = ServiceA.process({
			PurchaseId = "THROW-1",
			PlayerId = 1,
			ProductId = -1,
		}, env)
		local throwRetry = ServiceB.process({
			PurchaseId = "THROW-1",
			PlayerId = 1,
			ProductId = -1,
		}, env)
		check(
			"grant exception is deferred and retry succeeds once",
			throwDecision == Decision.NotProcessedYet
				and throwRetry == Decision.PurchaseGranted
				and records["THROW-1"].state == "granted"
				and grantCount == grantsBeforeThrow + 1
		)

		local noGrant = ServiceA.process({
			PurchaseId = "NO-GRANT",
			PlayerId = 1,
			ProductId = -2,
		}, env)
		check("product with no grant is never acknowledged", noGrant == Decision.NotProcessedYet)

		local noPlayer = ServiceA.process({
			PurchaseId = "NO-PLAYER",
			PlayerId = 2,
			ProductId = -1,
		}, env)
		local noProfileEnv = {
			ledgerStore = store,
			getPlayer = function(_userId: number)
				return player
			end,
			getData = function(_candidate: any)
				return nil
			end,
			confirmSave = env.confirmSave,
		}
		local noProfile = ServiceA.process({
			PurchaseId = "NO-PROFILE",
			PlayerId = 1,
			ProductId = -1,
		}, noProfileEnv)
		check(
			"missing player and missing profile remain retryable",
			noPlayer == Decision.NotProcessedYet and noProfile == Decision.NotProcessedYet
		)

		failAllLedger = true
		local grantsBeforeOutage = grantCount
		local ledgerOutage = ServiceA.process({
			PurchaseId = "OUTAGE-1",
			PlayerId = 1,
			ProductId = -1,
		}, env)
		failAllLedger = false
		check(
			"ledger outage defers receipt without granting",
			ledgerOutage == Decision.NotProcessedYet and grantCount == grantsBeforeOutage
		)

		local malformed = ServiceA.process(nil, env)
		local overlong = ServiceA.process({
			PurchaseId = string.rep("X", Config.Receipts.MaxPurchaseIdLength + 1),
			PlayerId = 1,
			ProductId = -1,
		}, env)
		local unknownProduct = ServiceA.process({
			PurchaseId = "UNKNOWN",
			PlayerId = 1,
			ProductId = 999999,
		}, env)
		check(
			"malformed, overlong, and unknown-product receipts are deferred",
			malformed == Decision.NotProcessedYet
				and overlong == Decision.NotProcessedYet
				and unknownProduct == Decision.NotProcessedYet
		)

		local pendingCount = 0
		for _ in pairs(data.pendingPurchases) do
			pendingCount += 1
		end
		check("successful transactions leave no pending profile markers", pendingCount == 0)

		local passed = 0
		local failed = 0
		for _, item in ipairs(checks) do
			if item.passed then
				passed += 1
			else
				failed += 1
			end
		end
		return {
			passed = passed,
			failed = failed,
			total = #checks,
			grantCount = grantCount,
			ledgerRecords = (function()
				local count = 0
				for _ in pairs(records) do
					count += 1
				end
				return count
			end)(),
			pendingMarkersRemaining = pendingCount,
			checks = checks,
		}
	end)

	cloneA:Destroy()
	cloneB:Destroy()
	dataClone:Destroy()
	if not ok then
		error(result, 0)
	end
	return result
end

return run