--!strict
-- Single server-side Developer Product receipt handler.
-- Durable idempotency is keyed by PurchaseId in a dedicated DataStore. The player profile
-- contains a temporary pending marker with the grant, so a retry can recover if the server
-- stops after the profile save but before the ledger is marked granted.
local DataStoreService = game:GetService("DataStoreService")
local HttpService = game:GetService("HttpService")
local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local Config = require(ReplicatedStorage.Shared.Config)
local Data = require(script.Parent.Data)
local ProfileSchema = require(script.Parent.ProfileSchema)

local ReceiptService = {}

export type Env = {
	getPlayer: (userId: number) -> any?,
	getData: (player: any) -> any?,
	confirmSave: (player: any, check: (saved: any) -> boolean) -> boolean,
	ledgerStore: any?,
}

type LedgerStatus = "CLAIMED" | "GRANTED" | "BUSY" | "CONFLICT" | "ERROR"

local grants: { [string]: (player: any, data: any) -> () } = {}
local keyByProductId: { [number]: string } = {}
local processingByUserId: { [number]: boolean } = {}
local registered = false
local ledgerStore: any = nil

-- In-memory stand-in for the ledger DataStore, used in Studio so no real DataStore is opened there.
local function newMemoryStore(): any
	local records: { [string]: any } = {}
	local store = {}
	function store:UpdateAsync(key: string, transform: (any) -> any): any
		local current = records[key]
		local updated = transform(if current ~= nil then table.clone(current) else nil)
		if updated ~= nil then
			records[key] = table.clone(updated)
		end
		local result = records[key]
		return if result ~= nil then table.clone(result) else nil
	end
	return store
end

local function openLedgerStore(isStudio: boolean): (any, boolean)
	-- Always in memory in Studio: ProfileStore can fall back to memory-only profiles there, and a permanent
	-- "granted" record must never outlive the reward it describes.
	if isStudio then
		return newMemoryStore(), true
	end
	return DataStoreService:GetDataStore(Config.Receipts.LedgerStoreName), false
end

local ledgerIsMock = false

local realEnv: Env = {
	getPlayer = function(userId: number)
		return Players:GetPlayerByUserId(userId)
	end,
	getData = function(player: any)
		-- Wait for the profile instead of immediately rejecting a receipt that arrives
		-- during the player's Data load on join.
		return Data.waitFor(player)
	end,
	confirmSave = function(player: any, check: (saved: any) -> boolean)
		return Data.saveConfirmed(player, check, Config.Data.SaveConfirmTimeoutSeconds)
	end,
}

local function matchingRecord(record: any, userId: number, productId: number): boolean
	return type(record) == "table"
		and record.userId == userId
		and record.productId == productId
end

-- The UpdateAsync callback is deliberately non-yielding and side-effect-free.
local function claimOnStore(
	store: any,
	purchaseId: string,
	userId: number,
	productId: number,
	productKey: string,
	claimToken: string
): (LedgerStatus, any?)
	local now = os.time()
	local ok, record = pcall(function()
		return store:UpdateAsync(purchaseId, function(current: any)
			if current == nil then
				return {
					version = 1,
					state = "pending",
					userId = userId,
					productId = productId,
					productKey = productKey,
					claimToken = claimToken,
					claimedAt = now,
					leaseExpiresAt = now + Config.Receipts.ClaimLeaseSeconds,
					attempts = 1,
				}
			end
			if not matchingRecord(current, userId, productId) or current.productKey ~= productKey then
				return current
			end
			if current.state == "granted" then
				return current
			end
			if current.state ~= "pending" or type(current.leaseExpiresAt) ~= "number" then
				return current
			end
			if current.claimToken == claimToken or current.leaseExpiresAt <= now then
				return {
					version = 1,
					state = "pending",
					userId = userId,
					productId = productId,
					productKey = productKey,
					claimToken = claimToken,
					claimedAt = now,
					leaseExpiresAt = now + Config.Receipts.ClaimLeaseSeconds,
					attempts = (if type(current.attempts) == "number" then current.attempts else 0) + 1,
				}
			end
			return current
		end)
	end)
	if not ok then
		warn("[Receipt] ledger claim UpdateAsync failed: " .. tostring(record))
		return "ERROR", nil
	end
	if not matchingRecord(record, userId, productId) or record.productKey ~= productKey then
		return "CONFLICT", record
	end
	if record.state == "granted" then
		return "GRANTED", record
	end
	if record.state == "pending" and record.claimToken == claimToken then
		return "CLAIMED", record
	end
	if record.state == "pending" then
		return "BUSY", record
	end
	return "CONFLICT", record
end

local function releaseOnStore(
	store: any,
	purchaseId: string,
	userId: number,
	productId: number,
	productKey: string,
	claimToken: string
): boolean
	local now = os.time()
	local ok, record = pcall(function()
		return store:UpdateAsync(purchaseId, function(current: any)
			if not matchingRecord(current, userId, productId)
				or current.productKey ~= productKey
				or current.state ~= "pending"
				or current.claimToken ~= claimToken then
				return current
			end
			local released = table.clone(current)
			released.claimToken = nil
			released.leaseExpiresAt = 0
			released.updatedAt = now
			return released
		end)
	end)
	if not ok then
		warn("[Receipt] ledger claim release failed: " .. tostring(record))
		return false
	end
	return type(record) == "table"
		and matchingRecord(record, userId, productId)
		and record.productKey == productKey
		and record.state == "pending"
		and record.claimToken == nil
end

local function completeOnStore(
	store: any,
	purchaseId: string,
	userId: number,
	productId: number,
	productKey: string,
	claimToken: string
): boolean
	local now = os.time()
	local ok, record = pcall(function()
		return store:UpdateAsync(purchaseId, function(current: any)
			if not matchingRecord(current, userId, productId) or current.productKey ~= productKey then
				return current
			end
			if current.state == "granted" then
				return current
			end
			if current.state ~= "pending" or current.claimToken ~= claimToken then
				return current
			end
			return {
				version = 1,
				state = "granted",
				userId = userId,
				productId = productId,
				productKey = productKey,
				grantedAt = now,
				attempts = current.attempts,
			}
		end)
	end)
	if not ok then
		warn("[Receipt] ledger completion UpdateAsync failed: " .. tostring(record))
		return false
	end
	return matchingRecord(record, userId, productId)
		and record.productKey == productKey
		and record.state == "granted"
end

-- Grants must be synchronous. A grant that errors, yields or leaves the profile invalid is rolled back.
-- A grant that could pass a limit (for example the coin cap) must clip to it.
-- The profile marker and grant are saved in one profile save.
function ReceiptService.registerGrant(productKey: string, grant: (player: any, data: any) -> ())
	assert((Config.Products :: any)[productKey] ~= nil, "unknown product key " .. productKey)
	assert(grants[productKey] == nil, "grant already registered for " .. productKey)
	grants[productKey] = grant
end

-- Remembers the contents of every table in the profile so they can be put back without replacing any table.
local function snapshotTables(root: any): { [any]: any }
	local saved: { [any]: any } = {}
	local function visit(value: any)
		if saved[value] ~= nil then
			return
		end
		saved[value] = table.clone(value)
		for _, child in pairs(value) do
			if type(child) == "table" then
				visit(child)
			end
		end
	end
	visit(root)
	return saved
end

local function restoreTables(saved: { [any]: any })
	for target, contents in pairs(saved) do
		table.clear(target)
		for key, value in pairs(contents) do
			target[key] = value
		end
	end
end

local function runGrant(grant: (player: any, data: any) -> (), player: any, data: any): (boolean, any)
	local saved = snapshotTables(data)
	local thread = coroutine.create(grant)
	local ok, err = coroutine.resume(thread, player, data)
	if ok and coroutine.status(thread) ~= "dead" then
		pcall(task.cancel, thread)
		ok, err = false, "grant yielded; grants must be synchronous"
	end
	if ok and data.version == Config.Data.ProfileVersion then
		ok, err = pcall(ProfileSchema.validate, data)
	end
	if not ok then
		restoreTables(saved)
	end
	return ok, err
end

local function cleanupPendingMarker(player: any, data: any, purchaseId: string, env: Env)
	local pending = data.pendingPurchases
	if type(pending) ~= "table" or pending[purchaseId] == nil then
		return
	end
	pending[purchaseId] = nil
	local ok, saved = pcall(env.confirmSave, player, function(snapshot: any): boolean
		local snapshotPending = if type(snapshot) == "table" then snapshot.pendingPurchases else nil
		return type(snapshotPending) ~= "table" or snapshotPending[purchaseId] == nil
	end)
	if not ok or saved ~= true then
		-- The durable ledger is already complete, so this is only profile cleanup.
		warn("[Receipt] completed receipt marker cleanup was not confirmed; ledger remains authoritative.")
	end
end

local function isWholeNumber(value: any): boolean
	return type(value) == "number" and value == value and value > -math.huge and value < math.huge and value % 1 == 0
end

local function processLocked(receiptInfo: any, env: Env): Enum.ProductPurchaseDecision
	local userId = receiptInfo.PlayerId
	local productId = receiptInfo.ProductId
	local purchaseId = receiptInfo.PurchaseId
	if not isWholeNumber(userId) or userId <= 0
		or not isWholeNumber(productId) or productId == 0 or productId < -1
		or type(purchaseId) ~= "string" or purchaseId == ""
		or #purchaseId > Config.Receipts.MaxPurchaseIdLength then
		warn("[Receipt] malformed receipt metadata; leaving receipt unresolved.")
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end

	local player = env.getPlayer(userId)
	if player == nil or player.UserId ~= userId then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	local data = env.getData(player)
	if data == nil then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	-- Never repair a damaged profile here: overwriting it could erase proof of an earlier grant.
	if type(data.purchases) ~= "table" or (data.pendingPurchases ~= nil and type(data.pendingPurchases) ~= "table") then
		warn("[Receipt] profile purchase history is damaged; leaving receipt unresolved.")
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	local productKey = keyByProductId[productId]
	if productKey == nil then
		warn("[Receipt] unknown product id " .. tostring(productId))
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	local store = env.ledgerStore or ledgerStore
	if store == nil then
		warn("[Receipt] durable ledger store is unavailable.")
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end

	local claimToken = HttpService:GenerateGUID(false)
	local claimStatus = claimOnStore(store, purchaseId, userId, productId, productKey, claimToken)
	if claimStatus == "ERROR" then
		-- The UpdateAsync result may be unknown after a transport error. Best-effort release
		-- this invocation's token so a later delivery does not wait for the full lease.
		releaseOnStore(store, purchaseId, userId, productId, productKey, claimToken)
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	if claimStatus == "GRANTED" then
		cleanupPendingMarker(player, data, purchaseId, env)
		return Enum.ProductPurchaseDecision.PurchaseGranted
	end
	if claimStatus ~= "CLAIMED" then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end

	-- Legacy profile history is accepted as proof that an older handler saved the grant.
	local legacyRecorded = table.find(data.purchases, purchaseId) ~= nil

	if not legacyRecorded then
		if data.pendingPurchases == nil then
			data.pendingPurchases = {}
		end
		local pending = data.pendingPurchases
		local previousProductKey = pending[purchaseId]
		if previousProductKey == nil then
			local grant = grants[productKey]
			if grant == nil then
				warn("[Receipt] no grant registered for " .. productKey)
				releaseOnStore(store, purchaseId, userId, productId, productKey, claimToken)
				return Enum.ProductPurchaseDecision.NotProcessedYet
			end
			local grantOk, grantErr = runGrant(grant, player, data)
			if not grantOk then
				warn(("[Receipt] grant %s failed: %s"):format(productKey, tostring(grantErr)))
				releaseOnStore(store, purchaseId, userId, productId, productKey, claimToken)
				return Enum.ProductPurchaseDecision.NotProcessedYet
			end
			pending[purchaseId] = productKey
		elseif previousProductKey ~= productKey then
			warn("[Receipt] profile pending marker conflicts with the receipt product; leaving unresolved.")
			releaseOnStore(store, purchaseId, userId, productId, productKey, claimToken)
			return Enum.ProductPurchaseDecision.NotProcessedYet
		end
	end

	local saveOk, saved = pcall(env.confirmSave, player, function(snapshot: any): boolean
		if legacyRecorded then
			return type(snapshot) == "table"
				and type(snapshot.purchases) == "table"
				and table.find(snapshot.purchases, purchaseId) ~= nil
		end
		return type(snapshot) == "table"
			and type(snapshot.pendingPurchases) == "table"
			and snapshot.pendingPurchases[purchaseId] == productKey
	end)
	if not saveOk or saved ~= true then
		releaseOnStore(store, purchaseId, userId, productId, productKey, claimToken)
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end

	if not completeOnStore(store, purchaseId, userId, productId, productKey, claimToken) then
		-- Keep the saved profile marker. A later lease claimant will see it and finish
		-- the ledger transaction without applying the grant a second time.
		releaseOnStore(store, purchaseId, userId, productId, productKey, claimToken)
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end

	if not legacyRecorded then
		cleanupPendingMarker(player, data, purchaseId, env)
	end
	return Enum.ProductPurchaseDecision.PurchaseGranted
end

function ReceiptService.process(receiptInfo: any, envOverride: Env?): Enum.ProductPurchaseDecision
	local env = envOverride or realEnv
	if type(receiptInfo) ~= "table" then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	local userId = receiptInfo.PlayerId
	if not isWholeNumber(userId) or userId <= 0 then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end

	-- Serialize receipt mutations for one player's profile in this server. A bounded wait
	-- avoids concurrent profile saves; if it expires, Roblox can redeliver the receipt later.
	local waitStarted = os.clock()
	while processingByUserId[userId] do
		if os.clock() - waitStarted >= Config.Receipts.PlayerLockWaitSeconds then
			return Enum.ProductPurchaseDecision.NotProcessedYet
		end
		task.wait(0.05)
	end
	processingByUserId[userId] = true
	local ok, decision = pcall(processLocked, receiptInfo, env)
	processingByUserId[userId] = nil
	if not ok then
		warn("[Receipt] processing failed safely: " .. tostring(decision))
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	return decision
end

function ReceiptService.handler(receiptInfo: any): Enum.ProductPurchaseDecision
	local ok, decision = pcall(ReceiptService.process, receiptInfo)
	if not ok then
		warn("[Receipt] handler errored: " .. tostring(decision))
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	return decision
end

function ReceiptService.missingGrants(products: any?): { string }
	local missing: { string } = {}
	for key, product in pairs(products or Config.Products) do
		if product.productId > 0 and not product.testOnly and grants[key] == nil then
			table.insert(missing, key)
		end
	end
	table.sort(missing)
	return missing
end

function ReceiptService.start()
	local missing = ReceiptService.missingGrants()
	if #missing > 0 then
		error("[Receipt] live products without a grant: " .. table.concat(missing, ", "), 0)
	end
end

function ReceiptService.init()
	assert(not registered, "receipt handler already registered")
	registered = true
	ledgerStore, ledgerIsMock = openLedgerStore(RunService:IsStudio())
	for key, product in pairs(Config.Products :: any) do
		if product.productId > 0 or (product.testOnly and RunService:IsStudio()) then
			keyByProductId[product.productId] = key
		end
	end
	MarketplaceService.ProcessReceipt = ReceiptService.handler
end

-- Test seams; never used by game code.
ReceiptService._test = {
	mapProductId = function(productId: number, productKey: string)
		keyByProductId[productId] = productKey
	end,
	claimOnStore = claimOnStore,
	releaseOnStore = releaseOnStore,
	completeOnStore = completeOnStore,
	newMemoryStore = newMemoryStore,
	ledgerIsMock = function(): boolean
		return ledgerIsMock
	end,
}

return ReceiptService