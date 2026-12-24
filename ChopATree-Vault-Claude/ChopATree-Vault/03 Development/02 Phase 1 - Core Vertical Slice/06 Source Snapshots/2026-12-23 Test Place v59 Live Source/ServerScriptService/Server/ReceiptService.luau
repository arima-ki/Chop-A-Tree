--!strict
-- The single Developer Product receipt handler (Hub: Data & Remotes section 4).
-- Idempotent and saved first: the PurchaseId is stored in the same step as the grant, and a purchase is reported
-- as granted only after a profile save containing that PurchaseId is confirmed. Otherwise Roblox retries.
local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Config = require(ReplicatedStorage.Shared.Config)
local Data = require(script.Parent.Data)

local ReceiptService = {}

export type Env = {
	getPlayer: (userId: number) -> any?,
	getData: (player: any) -> any?,
	confirmSave: (player: any, check: (saved: any) -> boolean) -> boolean,
}

local grants: { [string]: (player: any, data: any) -> () } = {}
local keyByProductId: { [number]: string } = {}
local registered = false

local function isFiniteInteger(value: any): boolean
	return type(value) == "number"
		and value == value
		and value ~= math.huge
		and value ~= -math.huge
		and value % 1 == 0
end

local realEnv: Env = {
	getPlayer = function(userId: number)
		return Players:GetPlayerByUserId(userId)
	end,
	getData = function(player: any)
		return Data.get(player)
	end,
	confirmSave = function(player: any, check: (saved: any) -> boolean)
		return Data.saveConfirmed(player, check)
	end,
}

-- A grant must validate first and mutate last: it runs in the same step that records the PurchaseId.
function ReceiptService.registerGrant(productKey: string, grant: (player: any, data: any) -> ())
	assert((Config.Products :: any)[productKey] ~= nil, "unknown product key " .. productKey)
	assert(grants[productKey] == nil, "grant already registered for " .. productKey)
	grants[productKey] = grant
end

function ReceiptService.process(receiptInfo: any, env: Env?): Enum.ProductPurchaseDecision
	local e = env or realEnv
	if type(receiptInfo) ~= "table" then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end

	local playerId = receiptInfo.PlayerId
	local productId = receiptInfo.ProductId
	local purchaseId = receiptInfo.PurchaseId
	if not isFiniteInteger(playerId) or playerId < 1
		or not isFiniteInteger(productId) or productId == 0 or productId < -1
		or type(purchaseId) ~= "string" or purchaseId == "" then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end

	local player = e.getPlayer(playerId)
	if player == nil then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	local data = e.getData(player)
	if data == nil then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	local productKey = keyByProductId[productId]
	if productKey == nil then
		warn("[Receipt] unknown product id " .. tostring(productId))
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end

	if type(data.purchases) ~= "table" then
		warn("[Receipt] profile purchase history is invalid")
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	if table.find(data.purchases, purchaseId) == nil then
		local grant = grants[productKey]
		if grant == nil then
			warn("[Receipt] no grant registered for " .. productKey)
			return Enum.ProductPurchaseDecision.NotProcessedYet
		end
		local ok, err = pcall(grant, player, data)
		if not ok then
			warn(("[Receipt] grant %s failed: %s"):format(productKey, tostring(err)))
			return Enum.ProductPurchaseDecision.NotProcessedYet
		end
		table.insert(data.purchases, purchaseId)
		if #data.purchases > Config.Data.MaxPurchaseHistory then
			table.remove(data.purchases, 1)
		end
	end

	local saved = e.confirmSave(player, function(snapshot: any)
		return table.find(snapshot.purchases, purchaseId) ~= nil
	end)
	if saved then
		return Enum.ProductPurchaseDecision.PurchaseGranted
	end
	return Enum.ProductPurchaseDecision.NotProcessedYet
end

-- The function handed to MarketplaceService.ProcessReceipt: never throws, anything unexpected is retried by Roblox.
function ReceiptService.handler(receiptInfo: any): Enum.ProductPurchaseDecision
	local ok, decision = pcall(ReceiptService.process, receiptInfo)
	if not ok then
		warn("[Receipt] handler errored: " .. tostring(decision))
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	return decision
end

-- Live products (a real productId) that no service registered a grant for. Such a purchase could never be granted:
-- Roblox would retry it forever while the player is charged.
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

-- Runs after every service's init(), so grants registered by other services are already in place.
function ReceiptService.start()
	local missing = ReceiptService.missingGrants()
	if #missing > 0 then
		error("[Receipt] live products without a grant: " .. table.concat(missing, ", "), 0)
	end
end

function ReceiptService.init()
	assert(not registered, "receipt handler already registered")
	registered = true
	for key, product in pairs(Config.Products :: any) do
		if product.productId > 0 or (product.testOnly and RunService:IsStudio()) then
			keyByProductId[product.productId] = key
		end
	end
	MarketplaceService.ProcessReceipt = ReceiptService.handler
end

return ReceiptService