--!strict
-- Server-owned ordinary tree registry, rarity math, damage and contributor resolution.
-- Visual tree Models and spawn markers must be supplied by the owner/modelers.
-- This module never creates or edits tree geometry.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")
local Workspace = game:GetService("Workspace")
local CollectionService = game:GetService("CollectionService")
local HttpService = game:GetService("HttpService")

local Config = require(ReplicatedStorage.Shared.Config)

local TreeService = {}

type RarityDefinition = {
	name: string,
	spawnWeight: number,
	healthMultiplier: number,
	incomeMultiplier: number,
}

type Contribution = {
	damage: number,
	thresholdSequence: number?,
}

type TreeRecord = {
	id: string,
	model: Model,
	biomeTier: number,
	rarity: string,
	speciesName: string,
	maxHealth: number,
	currentHealth: number,
	baseIncomePerSecond: number,
	alive: boolean,
	contributions: { [Player]: Contribution },
	actionSequence: number,
	spawnSlotId: string?,
	spawnMarker: Instance?,
	felledWinner: Player?,
	felledWinnerDamage: number,
}

type SpawnMarker = {
	biomeTier: number,
	slotId: string,
}

local treesByModel: { [Model]: TreeRecord } = {}
local treesById: { [string]: TreeRecord } = {}
local markers: { [Instance]: SpawnMarker } = {}
local occupiedByMarker: { [Instance]: { treeId: string, biomeTier: number } } = {}
local markerByTreeId: { [string]: Instance } = {}
local connections: { RBXScriptConnection } = {}
local random = Random.new()
local started = false
local spawnStarted = false
local spawnWarningIssued = false
local duplicateMarkerWarnings: { [string]: boolean } = {}
local treeFelledBindable = Instance.new("BindableEvent")

TreeService.TreeFelled = treeFelledBindable.Event

local function isFinite(value: any): boolean
	return type(value) == "number"
		and value == value
		and value > -math.huge
		and value < math.huge
end

local function isWholeInRange(value: any, minimum: number, maximum: number): boolean
	return isFinite(value)
		and value % 1 == 0
		and value >= minimum
		and value <= maximum
end

local function getRarityDefinition(rarityName: string): RarityDefinition?
	for _, definition in ipairs(Config.Trees.Rarities) do
		if definition.name == rarityName then
			return definition
		end
	end
	return nil
end

local function validateTreeConfig()
	assert(#Config.World.Biomes == 6, "[TreeService] exactly six biome names are required")
	assert(#Config.Trees.Rarities == 6, "[TreeService] exactly six ordinary rarities are required")
	assert(Config.Trees.IncomeMultiplierPerBiomeTier == 10, "[TreeService] D80 requires a 10x biome income ratio")

	local seen: { [string]: boolean } = {}
	local calibrationWeightTotal = 0
	for _, definition in ipairs(Config.Trees.Rarities) do
		assert(type(definition.name) == "string" and definition.name ~= "", "[TreeService] invalid rarity name")
		assert(not seen[definition.name], "[TreeService] duplicate rarity " .. definition.name)
		seen[definition.name] = true
		assert(isFinite(definition.spawnWeight) and definition.spawnWeight > 0, "[TreeService] invalid D63 calibration weight")
		assert(isFinite(definition.healthMultiplier) and definition.healthMultiplier > 0, "[TreeService] invalid rarity HP multiplier")
		assert(isFinite(definition.incomeMultiplier) and definition.incomeMultiplier > 0, "[TreeService] invalid rarity income multiplier")
		calibrationWeightTotal += definition.spawnWeight
	end
	assert(math.abs(calibrationWeightTotal - 100) < 0.000001, "[TreeService] D63 Tier 1 calibration weights must total 100")

	local ticketsByBiome = Config.Trees.SpawnTicketsByBiome
	assert(type(ticketsByBiome) == "table", "[TreeService] D63 per-biome spawn ticket table is missing")
	for biomeTier = 1, #Config.World.Biomes do
		local row = ticketsByBiome[biomeTier]
		assert(type(row) == "table", ("[TreeService] D63 spawn ticket row %d is missing"):format(biomeTier))
		local rowTotal = 0
		for _, definition in ipairs(Config.Trees.Rarities) do
			local tickets = row[definition.name]
			assert(isWholeInRange(tickets, 1, 100000), ("[TreeService] invalid %s ticket count in biome tier %d"):format(definition.name, biomeTier))
			rowTotal += tickets
		end
		for rarityName, tickets in pairs(row) do
			assert(seen[rarityName] and isWholeInRange(tickets, 1, 100000), ("[TreeService] unknown or invalid D63 rarity ticket entry %s in biome tier %d"):format(tostring(rarityName), biomeTier))
		end
		assert(rowTotal == 100000, ("[TreeService] D63 ticket row %d must total exactly 100,000"):format(biomeTier))
	end
end

function TreeService.selectRarityForBiome(biomeTier: number, ticket: number): string?
	if not isWholeInRange(biomeTier, 1, #Config.World.Biomes)
		or not isWholeInRange(ticket, 1, 100000) then
		return nil
	end
	local row = Config.Trees.SpawnTicketsByBiome[biomeTier]
	if type(row) ~= "table" then
		return nil
	end

	local cumulative = 0
	for _, definition in ipairs(Config.Trees.Rarities) do
		local tickets = row[definition.name]
		if not isWholeInRange(tickets, 1, 100000) then
			return nil
		end
		cumulative += tickets
		if ticket <= cumulative then
			return definition.name
		end
	end
	return nil
end

-- Backward-compatible Tier 1 percentage wrapper for existing internal callers/tests.
function TreeService.selectRarity(roll: number): string?
	if not isFinite(roll) or roll < 0 or roll >= 100 then
		return nil
	end
	return TreeService.selectRarityForBiome(1, math.floor(roll * 1000) + 1)
end

function TreeService.calculateStats(biomeTier: number, rarityName: string): ({ maxHealth: number, baseIncomePerSecond: number }?)
	if not isWholeInRange(biomeTier, 1, #Config.World.Biomes) then
		return nil
	end
	local rarity = getRarityDefinition(rarityName)
	if rarity == nil then
		return nil
	end

	local baseHealth = Config.Trees.BaseHealth * (Config.Trees.HealthMultiplierPerBiomeTier ^ (biomeTier - 1))
	local baseIncome = Config.Trees.BaseIncomePerSecond * (Config.Trees.IncomeMultiplierPerBiomeTier ^ (biomeTier - 1))
	return {
		maxHealth = baseHealth * rarity.healthMultiplier,
		baseIncomePerSecond = baseIncome * rarity.incomeMultiplier,
	}
end

function TreeService.getSpeciesName(biomeTier: number, rarityName: string): string?
	if not isWholeInRange(biomeTier, 1, #Config.World.Biomes) or getRarityDefinition(rarityName) == nil then
		return nil
	end
	local biomeSpecies = Config.Trees.SpeciesByBiome[biomeTier]
	if type(biomeSpecies) ~= "table" then
		return nil
	end
	local speciesName = biomeSpecies[rarityName]
	return if type(speciesName) == "string" and speciesName ~= "" then speciesName else nil
end

local function resolveContributor(record: TreeRecord): (Player?, number)
	local threshold = math.ceil(record.maxHealth * Config.Chopping.ContributionFraction)
	local winner: Player? = nil
	local highestDamage = -1
	local earliestThresholdSequence = math.huge

	for player, contribution in pairs(record.contributions) do
		if player.Parent == Players
			and contribution.damage >= threshold
			and contribution.thresholdSequence ~= nil then
			if contribution.damage > highestDamage
				or (contribution.damage == highestDamage and contribution.thresholdSequence < earliestThresholdSequence) then
				winner = player
				highestDamage = contribution.damage
				earliestThresholdSequence = contribution.thresholdSequence
			end
		end
	end

	return winner, if winner ~= nil then highestDamage else 0
end

function TreeService.registerTree(
	model: Model,
	biomeTier: number,
	rarityName: string,
	speciesName: string,
	spawnSlotId: string?,
	spawnMarker: Instance?
): (string?, string?)
	if typeof(model) ~= "Instance" or not model:IsA("Model") then
		return nil, "tree target must be a Model"
	end
	if not model:IsDescendantOf(Workspace) then
		return nil, "tree Model must be inside Workspace"
	end
	if treesByModel[model] ~= nil then
		return nil, "tree Model is already registered"
	end
	if not isWholeInRange(biomeTier, 1, #Config.World.Biomes) then
		return nil, "invalid biome tier"
	end
	local expectedSpecies = TreeService.getSpeciesName(biomeTier, rarityName)
	if expectedSpecies == nil then
		return nil, "species is OPEN for this biome and rarity"
	end
	if speciesName ~= expectedSpecies then
		return nil, "species does not match the approved biome catalogue"
	end
	local stats = TreeService.calculateStats(biomeTier, rarityName)
	if stats == nil then
		return nil, "unknown ordinary tree rarity"
	end
	if spawnSlotId ~= nil and (type(spawnSlotId) ~= "string" or spawnSlotId == "") then
		return nil, "invalid spawn slot id"
	end

	local treeId = HttpService:GenerateGUID(false)
	local record: TreeRecord = {
		id = treeId,
		model = model,
		biomeTier = biomeTier,
		rarity = rarityName,
		speciesName = speciesName,
		maxHealth = stats.maxHealth,
		currentHealth = stats.maxHealth,
		baseIncomePerSecond = stats.baseIncomePerSecond,
		alive = true,
		contributions = {},
		actionSequence = 0,
		spawnSlotId = spawnSlotId,
		spawnMarker = spawnMarker,
		felledWinner = nil,
		felledWinnerDamage = 0,
	}

	treesByModel[model] = record
	treesById[treeId] = record
	model:SetAttribute("TreeId", treeId)
	model:SetAttribute("BiomeTier", biomeTier)
	model:SetAttribute("Rarity", rarityName)
	model:SetAttribute("SpeciesName", speciesName)
	model:SetAttribute("MaxHP", stats.maxHealth)
	model:SetAttribute("CurrentHP", stats.maxHealth)
	model:SetAttribute("BaseIncomePerSecond", stats.baseIncomePerSecond)
	model:SetAttribute("TreeAlive", true)
	model.Destroying:Connect(function()
		local current = treesByModel[model]
		if current ~= nil then
			treesByModel[model] = nil
			treesById[current.id] = nil
			table.clear(current.contributions)
		end
	end)
	if spawnSlotId ~= nil and spawnMarker ~= nil then
		occupiedByMarker[spawnMarker] = { treeId = treeId, biomeTier = biomeTier }
		markerByTreeId[treeId] = spawnMarker
	end
	return treeId, nil
end

function TreeService.getTreeInfo(model: Model): { [string]: any }?
	local record = treesByModel[model]
	if record == nil then
		return nil
	end
	return {
		id = record.id,
		biomeTier = record.biomeTier,
		rarity = record.rarity,
		speciesName = record.speciesName,
		maxHealth = record.maxHealth,
		currentHealth = record.currentHealth,
		baseIncomePerSecond = record.baseIncomePerSecond,
		alive = record.alive,
		spawnSlotId = record.spawnSlotId,
		felledWinner = record.felledWinner,
		felledWinnerDamage = record.felledWinnerDamage,
	}
end

function TreeService.isRegisteredAlive(model: Model): boolean
	local record = treesByModel[model]
	return record ~= nil and record.alive and model:IsDescendantOf(Workspace)
end

local function applyDamageInternal(model: Model, player: any, requestedDamage: number): { [string]: any }?
	local record = treesByModel[model]
	if record == nil or not record.alive or not model:IsDescendantOf(Workspace) then
		return nil
	end
	if player == nil or player.Parent ~= Players then
		return nil
	end
	if not isFinite(requestedDamage) or requestedDamage <= 0 then
		return nil
	end

	local acceptedDamage = math.min(requestedDamage, record.currentHealth)
	if acceptedDamage <= 0 then
		return nil
	end

	record.actionSequence += 1
	local sequence = record.actionSequence
	local contribution = record.contributions[player]
	if contribution == nil then
		contribution = { damage = 0, thresholdSequence = nil }
		record.contributions[player] = contribution
	end

	local threshold = math.ceil(record.maxHealth * Config.Chopping.ContributionFraction)
	local previousDamage = contribution.damage
	contribution.damage += acceptedDamage
	if contribution.thresholdSequence == nil and previousDamage < threshold and contribution.damage >= threshold then
		contribution.thresholdSequence = sequence
	end

	record.currentHealth = math.max(0, record.currentHealth - acceptedDamage)
	model:SetAttribute("CurrentHP", record.currentHealth)

	local felled = record.currentHealth <= 0
	local winner: Player? = nil
	local winnerDamage = 0
	if felled then
		record.alive = false
		model:SetAttribute("TreeAlive", false)
		winner, winnerDamage = resolveContributor(record)
		record.felledWinner = winner
		record.felledWinnerDamage = winnerDamage
		treeFelledBindable:Fire(record.id, model, winner, winnerDamage, record.maxHealth)
	end

	return {
		acceptedDamage = acceptedDamage,
		remainingHealth = record.currentHealth,
		felled = felled,
		winner = winner,
		winnerDamage = winnerDamage,
		thresholdDamage = threshold,
		actionSequence = sequence,
	}
end

function TreeService.applyDamage(model: Model, player: Player, requestedDamage: number): { [string]: any }?
	if typeof(player) ~= "Instance" or not player:IsA("Player") then
		return nil
	end
	return applyDamageInternal(model, player, requestedDamage)
end

function TreeService.unregisterTree(model: Model): boolean
	local record = treesByModel[model]
	if record == nil then
		return false
	end
	treesByModel[model] = nil
	treesById[record.id] = nil
	table.clear(record.contributions)
	model:SetAttribute("TreeAlive", false)
	return true
end

local function markerCFrame(marker: Instance): CFrame?
	if marker:IsA("BasePart") then
		return marker.CFrame
	elseif marker:IsA("Attachment") then
		return marker.WorldCFrame
	elseif marker:IsA("Model") then
		return marker:GetPivot()
	end
	return nil
end

local function spawnSettings(): (boolean, string?)
	local settings = Config.Trees.Spawn
	if settings.Enabled ~= true then
		return false, "spawn feature gate is disabled"
	end
	if type(settings.RespawnDelaySecondsByBiome) ~= "table" then
		return false, "RespawnDelaySecondsByBiome is not configured"
	end
	if type(settings.MaxAlivePerBiome) ~= "table" then
		return false, "MaxAlivePerBiome is not configured"
	end
	for tier = 1, #Config.World.Biomes do
		local delaySeconds = settings.RespawnDelaySecondsByBiome[tier]
		local cap = settings.MaxAlivePerBiome[tier]
		if not isFinite(delaySeconds) or delaySeconds < 0 then
			return false, ("missing/invalid respawn delay for biome tier %d"):format(tier)
		end
		if not isWholeInRange(cap, 1, 1000) then
			return false, ("missing/invalid tree cap for biome tier %d"):format(tier)
		end
	end
	local templates = ServerStorage:FindFirstChild(settings.TemplateFolderName)
	if templates == nil or not templates:IsA("Folder") then
		return false, "owner-supplied ServerStorage tree template folder is missing"
	end
	return true, nil
end

local function countOccupiedForBiome(biomeTier: number): number
	local count = 0
	for _, occupied in pairs(occupiedByMarker) do
		if occupied.biomeTier == biomeTier then
			count += 1
		end
	end
	return count
end

local function findTemplate(biomeTier: number, rarityName: string, speciesName: string): Model?
	local folder = ServerStorage:FindFirstChild(Config.Trees.Spawn.TemplateFolderName)
	if folder == nil or not folder:IsA("Folder") then
		return nil
	end
	for _, candidate in ipairs(folder:GetChildren()) do
		if candidate:IsA("Model")
			and candidate:GetAttribute("BiomeTier") == biomeTier
			and candidate:GetAttribute("Rarity") == rarityName
			and candidate:GetAttribute("SpeciesName") == speciesName then
			return candidate
		end
	end
	return nil
end

local function attemptSpawn(marker: Instance)
	if not spawnStarted or markers[marker] == nil or occupiedByMarker[marker] ~= nil then
		return
	end
	local ready = spawnSettings()
	if not ready then
		return
	end
	local markerInfo = markers[marker]
	if countOccupiedForBiome(markerInfo.biomeTier) >= Config.Trees.Spawn.MaxAlivePerBiome[markerInfo.biomeTier] then
		return
	end

	local rarityName = TreeService.selectRarityForBiome(markerInfo.biomeTier, random:NextInteger(1, 100000))
	if rarityName == nil then
		return
	end
	local speciesName = TreeService.getSpeciesName(markerInfo.biomeTier, rarityName)
	if speciesName == nil then
		-- Do not reroll around OPEN species; doing so would alter the approved rarity distribution.
		return
	end
	local template = findTemplate(markerInfo.biomeTier, rarityName, speciesName)
	if template == nil then
		return
	end
	local targetCFrame = markerCFrame(marker)
	if targetCFrame == nil then
		return
	end

	local clone = template:Clone()
	clone.Name = speciesName
	clone:PivotTo(targetCFrame)
	clone.Parent = Workspace
	local treeId, reason = TreeService.registerTree(
		clone,
		markerInfo.biomeTier,
		rarityName,
		speciesName,
		markerInfo.slotId,
		marker
	)
	if treeId == nil then
		clone:Destroy()
		warn("[TreeService] supplied tree template failed registration: " .. tostring(reason))
	end
end

local function onMarkerAdded(instance: Instance)
	if not instance:IsDescendantOf(Workspace) or markers[instance] ~= nil then
		return
	end
	local biomeTier = instance:GetAttribute("BiomeTier")
	local slotId = instance:GetAttribute("SpawnSlotId")
	if not isWholeInRange(biomeTier, 1, #Config.World.Biomes) or type(slotId) ~= "string" or slotId == "" then
		warn("[TreeService] tagged TreeSpawnPoint needs valid BiomeTier and SpawnSlotId attributes")
		return
	end
	local key = tostring(biomeTier) .. ":" .. slotId
	for existingMarker, existingInfo in pairs(markers) do
		if existingMarker ~= instance and existingInfo.biomeTier == biomeTier and existingInfo.slotId == slotId then
			if not duplicateMarkerWarnings[key] then
				duplicateMarkerWarnings[key] = true
				warn("[TreeService] duplicate TreeSpawnPoint slot id " .. key .. "; refusing ambiguous spawn slot")
			end
			return
		end
	end
	markers[instance] = { biomeTier = biomeTier, slotId = slotId }
	if spawnStarted then
		task.defer(attemptSpawn, instance)
	end
end

local function onMarkerRemoved(instance: Instance)
	local previous = markers[instance]
	markers[instance] = nil
	-- An occupied slot still counts toward the biome cap until the stump lifecycle releases it.
	-- If a duplicate marker was waiting, a rescan after the hierarchy/tag update may register it.
	if previous ~= nil then
		local key = tostring(previous.biomeTier) .. ":" .. previous.slotId
		duplicateMarkerWarnings[key] = nil
		task.defer(function()
			for _, candidate in ipairs(CollectionService:GetTagged(Config.Trees.Spawn.PointTag)) do
				onMarkerAdded(candidate)
			end
		end)
	end
end

function TreeService.releaseSpawnSlot(treeId: string): boolean
	local marker = markerByTreeId[treeId]
	if marker == nil then
		return false
	end
	markerByTreeId[treeId] = nil
	occupiedByMarker[marker] = nil
	local record = treesById[treeId]
	if record ~= nil then
		treesById[treeId] = nil
		treesByModel[record.model] = nil
		table.clear(record.contributions)
	end
	local settings = Config.Trees.Spawn
	local markerInfo = markers[marker]
	if spawnStarted and markerInfo ~= nil and type(settings.RespawnDelaySecondsByBiome) == "table" then
		local delaySeconds = settings.RespawnDelaySecondsByBiome[markerInfo.biomeTier]
		if isFinite(delaySeconds) and delaySeconds >= 0 then
			task.delay(delaySeconds, attemptSpawn, marker)
		end
	end
	return true
end

function TreeService.init()
	if started then
		return
	end
	validateTreeConfig()
	started = true

	local pointTag = Config.Trees.Spawn.PointTag
	table.insert(connections, CollectionService:GetInstanceAddedSignal(pointTag):Connect(onMarkerAdded))
	table.insert(connections, CollectionService:GetInstanceRemovedSignal(pointTag):Connect(onMarkerRemoved))
	table.insert(connections, Players.PlayerRemoving:Connect(function(player)
		for _, record in pairs(treesById) do
			record.contributions[player] = nil
		end
	end))
	for _, marker in ipairs(CollectionService:GetTagged(pointTag)) do
		onMarkerAdded(marker)
	end
end

function TreeService.start()
	local ready, reason = spawnSettings()
	if not ready then
		if not spawnWarningIssued then
			spawnWarningIssued = true
			warn("[TreeService] ordinary spawning remains disabled: " .. tostring(reason))
		end
		return
	end
	spawnStarted = true

	local orderedMarkers = {}
	for marker, markerInfo in pairs(markers) do
		table.insert(orderedMarkers, {
			marker = marker,
			tier = markerInfo.biomeTier,
			slotId = markerInfo.slotId,
		})
	end
	table.sort(orderedMarkers, function(a, b)
		if a.tier == b.tier then
			return a.slotId < b.slotId
		end
		return a.tier < b.tier
	end)
	for _, entry in ipairs(orderedMarkers) do
		attemptSpawn(entry.marker)
	end
end

TreeService._test = {
	selectRarity = TreeService.selectRarity,
	selectRarityForBiome = TreeService.selectRarityForBiome,
	calculateStats = TreeService.calculateStats,
	getSpeciesName = TreeService.getSpeciesName,
	registerTree = TreeService.registerTree,
	getTreeInfo = TreeService.getTreeInfo,
	isRegisteredAlive = TreeService.isRegisteredAlive,
	applyDamage = TreeService.applyDamage,
	applyDamageUnchecked = applyDamageInternal,
	unregisterTree = TreeService.unregisterTree,
	spawnSettings = spawnSettings,
	resolveContributor = function(model: Model)
		local record = treesByModel[model]
		if record == nil then
			return nil, 0
		end
		return resolveContributor(record)
	end,
	reset = function()
		for model, record in pairs(treesByModel) do
			model:SetAttribute("TreeAlive", false)
			treesByModel[model] = nil
			treesById[record.id] = nil
		end
		table.clear(occupiedByMarker)
		table.clear(markerByTreeId)
	end,
	teardown = function()
		for _, connection in ipairs(connections) do
			connection:Disconnect()
		end
		table.clear(connections)
		started = false
		spawnStarted = false
	end,
}

return TreeService