--!strict
-- Server-authoritative passive tree income and offline credit.
-- This service is the only gameplay owner of passive-income accrual; Data remains the only profile/DataStore owner.
-- No per-frame work and no DataStore write per tick. ProfileStore's existing autosave persists profile mutations.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Data = require(script.Parent.Data)

local IncomeService = {}

local started = false
local running = false
local clock: () -> number = os.time
local dataProvider: (player: any) -> any? = function(player: Player)
	return Data.get(player)
end
local totemBonusProvider: (player: any, plantedRecord: any, profile: any) -> number = function()
	-- No totem radius/anchor integration exists yet. Do not grant a bonus from ownership alone.
	return 0
end

local connections: { RBXScriptConnection } = {}
local warnedInvalidMutation: { [string]: boolean } = {}

local function isFinite(value: any): boolean
	return type(value) == "number"
		and value == value
		and value > -math.huge
		and value < math.huge
end

local function getRarityDefinition(rarityName: string): any?
	for _, entry in ipairs(Config.Trees.Rarities) do
		if entry.name == rarityName then
			return entry
		end
	end
	return nil
end

local SIZE_INCOME_MULTIPLIER = {
	Small = 1.00,
	Medium = 1.50,
	Large = 2.50,
	Gigantic = 5.00,
}

local function getSizeMultiplier(sizeName: string): number?
	return SIZE_INCOME_MULTIPLIER[sizeName]
end

local function getHighestOwnedAxeTier(profile: any): number
	local highest = 0
	if type(profile.ownedAxes) == "table" then
		for key, owned in pairs(profile.ownedAxes) do
			local tier = if type(key) == "string" then tonumber(key) else nil
			if owned == true
				and tier ~= nil
				and tier % 1 == 0
				and tier >= 1
				and tier <= Config.Data.MaxAxeTier then
				highest = math.max(highest, tier)
			end
		end
	end
	return highest
end

local function getUniqueMutationNames(mutations: any): { string }?
	if mutations == nil then
		return {}
	end
	if type(mutations) ~= "table" then
		return nil
	end

	local unique: { string } = {}
	local seen: { [string]: boolean } = {}
	for _, item in ipairs(mutations) do
		local name = if type(item) == "string" then item elseif type(item) == "table" then item.name else nil
		if type(name) ~= "string" or name == "" then
			return nil
		end
		if not seen[name] then
			if Config.Mutations.IncomeMultiplierByRarity[name] == nil then
				if not warnedInvalidMutation[name] then
					warnedInvalidMutation[name] = true
					warn("[IncomeService] ignoring planted data with unknown ordinary mutation: " .. name)
				end
				return nil
			end
			seen[name] = true
			table.insert(unique, name)
		end
	end
	return unique
end

local function getMutationProduct(rarityName: string, mutations: { string }): number?
	local product = 1
	for _, mutationName in ipairs(mutations) do
		local matrix = Config.Mutations.IncomeMultiplierByRarity[mutationName]
		local multiplier = matrix and matrix[rarityName]
		if not isFinite(multiplier) or multiplier <= 0 then
			return nil
		end
		product *= multiplier
	end
	return product
end

function IncomeService.calculateTreeIncome(
	plantedRecord: any,
	highestOwnedAxeTier: number,
	totemBonus: number?
): ({ incomePerSecond: number, payingTier: number, effectiveModifier: number }?)
	if type(plantedRecord) ~= "table" then
		return nil
	end

	local treeTier = plantedRecord.biomeTier
	local rarityName = plantedRecord.rarity
	local sizeName = plantedRecord.size
	if not isFinite(treeTier)
		or treeTier % 1 ~= 0
		or treeTier < 1
		or treeTier > #Config.World.Biomes
		or type(rarityName) ~= "string"
		or type(sizeName) ~= "string"
	then
		return nil
	end

	local rarity = getRarityDefinition(rarityName)
	local sizeMultiplier = getSizeMultiplier(sizeName)
	if rarity == nil or sizeMultiplier == nil then
		return nil
	end

	local payingTier = math.min(treeTier, highestOwnedAxeTier)
	if payingTier < 1 then
		return nil
	end

	local uniqueMutations = getUniqueMutationNames(plantedRecord.mutations)
	if uniqueMutations == nil then
		return nil
	end
	local mutationProduct = getMutationProduct(rarityName, uniqueMutations)
	if mutationProduct == nil then
		return nil
	end

	local applicableTotemBonus = totemBonus or 0
	if not isFinite(applicableTotemBonus) or applicableTotemBonus < 0 then
		applicableTotemBonus = 0
	end

	local tierBaseRate = Config.Trees.BaseIncomePerSecond
		* (Config.Trees.IncomeMultiplierPerBiomeTier ^ (payingTier - 1))
	local rawModifier = rarity.incomeMultiplier
		* sizeMultiplier
		* mutationProduct
		* (1 + applicableTotemBonus)
	local effectiveModifier = math.min(Config.Income.MaxModifier, rawModifier)
	return {
		incomePerSecond = tierBaseRate * effectiveModifier,
		payingTier = payingTier,
		effectiveModifier = effectiveModifier,
	}
end

local function getTotemCount(totems: any, tier: number): number
	if type(totems) ~= "table" then
		return 0
	end
	local value = totems[tostring(tier)]
	if value == true then
		return 1
	end
	if isFinite(value) and value % 1 == 0 then
		return math.clamp(value, 0, Config.Totems.MaxCopiesPerTier)
	end
	if type(value) == "table" then
		local count = 0
		for _, entry in pairs(value) do
			if entry == true or type(entry) == "table" then
				count += 1
			end
		end
		return math.clamp(count, 0, Config.Totems.MaxCopiesPerTier)
	end
	return 0
end

function IncomeService.getOfflineWindowSeconds(profile: any): number
	local extension = 0
	local totems = if type(profile) == "table" and type(profile.plot) == "table"
		then profile.plot.totems
		else nil

	for tier, extraSeconds in pairs(Config.Totems.OfflineExtensionSecondsByTier) do
		if getTotemCount(totems, tier) > 0 then
			extension = math.max(extension, extraSeconds)
		end
	end

	return math.min(
		Config.Income.MaxOfflineSeconds,
		Config.Income.BaseOfflineSeconds + extension
	)
end

function IncomeService.calculatePlotIncome(profile: any, player: any?): (number, { [string]: number })
	if type(profile) ~= "table"
		or type(profile.plot) ~= "table"
		or type(profile.plot.planted) ~= "table"
	then
		return 0, {}
	end

	local highestAxeTier = getHighestOwnedAxeTier(profile)
	local totalRate = 0
	local perTree: { [string]: number } = {}

	for _, plantedRecord in ipairs(profile.plot.planted) do
		-- D77: only committed Growing specimens generate passive income.
		if type(plantedRecord) == "table" and plantedRecord.Stage == "Growing" and plantedRecord.GrowingCommitPending ~= true then
			local totemBonus = 0
			if player ~= nil then
				local ok, provided = pcall(totemBonusProvider, player, plantedRecord, profile)
				if ok and isFinite(provided) and provided >= 0 then totemBonus = provided end
			end
			local result = IncomeService.calculateTreeIncome(plantedRecord, highestAxeTier, totemBonus)
			if result ~= nil then
				totalRate += result.incomePerSecond
				if type(plantedRecord.id) == "string" then perTree[plantedRecord.id] = result.incomePerSecond end
			end
		end
	end

	return totalRate, perTree
end

local function updateIncomeAttribute(player: any, rate: number)
	if typeof(player) == "Instance" and player:IsA("Player") then
		player:SetAttribute("PassiveIncomePerSecond", rate)
	end
end

local function addElapsedIncome(profile: any, elapsedSeconds: number, rate: number)
	if elapsedSeconds <= 0 or rate <= 0 then
		return 0
	end
	local currentCoins = profile.coins
	if not isFinite(currentCoins) or currentCoins < 0 then
		return 0
	end
	if currentCoins >= Config.Data.MaxCoins then
		profile.coins = Config.Data.MaxCoins
		if type(profile.stats) == "table" then
			profile.stats.passiveIncomeRemainder = 0
		end
		return 0
	end

	local remainder = if type(profile.stats) == "table"
		and isFinite(profile.stats.passiveIncomeRemainder)
		and profile.stats.passiveIncomeRemainder >= 0
		and profile.stats.passiveIncomeRemainder < 1
		then profile.stats.passiveIncomeRemainder
		else 0

	local exactIncome = rate * elapsedSeconds + remainder
	if not isFinite(exactIncome) or exactIncome <= 0 then
		return 0
	end
	local wholeCoins = math.floor(exactIncome)
	local available = Config.Data.MaxCoins - currentCoins
	local credited = math.min(wholeCoins, available)
	profile.coins = math.min(Config.Data.MaxCoins, currentCoins + credited)

	if type(profile.stats) == "table" then
		profile.stats.passiveIncomeRemainder = if profile.coins >= Config.Data.MaxCoins
			then 0
			else exactIncome - wholeCoins
	end
	return credited
end

local function creditPlayer(player: any, now: number, applyOfflineCap: boolean): number
	local profile = dataProvider(player)
	if type(profile) ~= "table" or not isFinite(profile.lastCreditedAt) then
		return 0
	end

	local lastCreditedAt = profile.lastCreditedAt
	if lastCreditedAt <= 0 then
		profile.lastCreditedAt = now
		local rate = IncomeService.calculatePlotIncome(profile, player)
		updateIncomeAttribute(player, rate)
		return 0
	end

	if now <= lastCreditedAt then
		local rate = IncomeService.calculatePlotIncome(profile, player)
		updateIncomeAttribute(player, rate)
		return 0
	end

	local elapsed = now - lastCreditedAt
	if applyOfflineCap then
		elapsed = math.min(elapsed, IncomeService.getOfflineWindowSeconds(profile))
	end

	local rate = IncomeService.calculatePlotIncome(profile, player)
	local credited = addElapsedIncome(profile, elapsed, rate)
	profile.lastCreditedAt = now
	updateIncomeAttribute(player, rate)
	return credited
end

function IncomeService.getRate(player: Player): number
	local profile = dataProvider(player)
	local rate = IncomeService.calculatePlotIncome(profile, player)
	return rate
end

function IncomeService.recompute(player: Player): number
	local rate = IncomeService.getRate(player)
	updateIncomeAttribute(player, rate)
	return rate
end

-- Credits the elapsed interval under the old plot state before a plant/remove mutation.
function IncomeService.creditNow(player: Player): number
	return creditPlayer(player, clock(), false)
end

local function preparePlayer(player: Player)
	local profile = dataProvider(player)
	if profile == nil then
		task.spawn(function()
			if player.Parent == Players then
				Data.waitFor(player)
			end
			if player.Parent == Players then
				creditPlayer(player, clock(), true)
			end
		end)
	else
		creditPlayer(player, clock(), true)
	end
end

local function scheduledTick()
	if not running then
		return
	end
	local now = clock()
	for _, player in ipairs(Players:GetPlayers()) do
		creditPlayer(player, now, false)
	end
	task.delay(Config.Income.TickIntervalSeconds, scheduledTick)
end

function IncomeService.init()
	if started then
		return
	end
	started = true

	table.insert(connections, Players.PlayerAdded:Connect(preparePlayer))
	table.insert(connections, Players.PlayerRemoving:Connect(function(player)
		creditPlayer(player, clock(), false)
	end))
	for _, player in ipairs(Players:GetPlayers()) do
		task.spawn(preparePlayer, player)
	end
end

function IncomeService.start()
	if running then
		return
	end
	running = true
	task.delay(Config.Income.TickIntervalSeconds, scheduledTick)
end

function IncomeService.stop()
	running = false
end

IncomeService._test = {
	getHighestOwnedAxeTier = getHighestOwnedAxeTier,
	getUniqueMutationNames = getUniqueMutationNames,
	getMutationProduct = getMutationProduct,
	getTotemCount = getTotemCount,
	addElapsedIncome = addElapsedIncome,
	creditPlayer = creditPlayer,
	setClock = function(provider: () -> number)
		clock = provider
	end,
	setDataProvider = function(provider: (player: any) -> any?)
		dataProvider = provider
	end,
	setTotemBonusProvider = function(provider: (player: any, plantedRecord: any, profile: any) -> number)
		totemBonusProvider = provider
	end,
	reset = function()
		clock = os.time
		dataProvider = function(player: Player)
			return Data.get(player)
		end
		totemBonusProvider = function()
			return 0
		end
		table.clear(warnedInvalidMutation)
		running = false
	end,
	teardown = function()
		for _, connection in ipairs(connections) do
			connection:Disconnect()
		end
		table.clear(connections)
		started = false
		running = false
	end,
}

return IncomeService