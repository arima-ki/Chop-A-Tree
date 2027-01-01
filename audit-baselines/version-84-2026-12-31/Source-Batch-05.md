# Version 84 Source Snapshot — Batch 05

Place `ChopATree_Phase0_Test`, PlaceId `122381743902063`, UniverseId `10787052135`, place version `84`. Captured from Rustudio Edit DataModel on 2026-12-31. Source line-number prefixes removed only.


## ServerScriptService.Server.PlotService (ModuleScript)

```luau
--!strict
-- Owns the six fixed plot slots for the current server session.
-- Physical plot models are supplied by the owner/modelers and use Config.World.PlotIds.
-- Ownership is session-only; persistent planted-tree data remains in the player's profile.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)

local PlotService = {}

type PlotId = string

local owners: { [PlotId]: Player } = {}
local playerPlots: { [Player]: PlotId } = {}
local duplicateWarnings: { [PlotId]: boolean } = {}
local connections: { RBXScriptConnection } = {}
local started = false

local function isConfiguredPlotId(name: string): boolean
	for _, plotId in ipairs(Config.World.PlotIds) do
		if plotId == name then
			return true
		end
	end
	return false
end

local function validateWorldConfig()
	local expected = {
		"Plot_01",
		"Plot_02",
		"Plot_03",
		"Plot_04",
		"Plot_05",
		"Plot_06",
	}
	assert(Config.World.TargetMaxPlayersPerServer == 6, "[PlotService] world target must remain six players")
	assert(#Config.World.PlotIds == #expected, "[PlotService] exactly six plot IDs are required")
	local seen: { [string]: boolean } = {}
	for index, plotId in ipairs(Config.World.PlotIds) do
		assert(plotId == expected[index], "[PlotService] plot IDs must remain Plot_01 through Plot_06 in order")
		assert(not seen[plotId], "[PlotService] duplicate plot ID: " .. plotId)
		seen[plotId] = true
	end
end

local function clearModelOwner(model: Model)
	model:SetAttribute("OwnerUserId", nil)
	model:SetAttribute("OwnerName", nil)
end

local function findPlotModel(plotId: PlotId): Model?
	local found: Model? = nil
	for _, descendant in ipairs(Workspace:GetDescendants()) do
		if descendant:IsA("Model") and descendant.Name == plotId then
			if found ~= nil then
				-- Ambiguous names must never bind an owner to an arbitrary model.
				return nil
			end
			found = descendant
		end
	end
	return found
end

local function syncPlotModel(plotId: PlotId)
	local matches: { Model } = {}
	for _, descendant in ipairs(Workspace:GetDescendants()) do
		if descendant:IsA("Model") and descendant.Name == plotId then
			table.insert(matches, descendant)
		end
	end

	if #matches == 1 then
		duplicateWarnings[plotId] = nil
		local model = matches[1]
		local owner = owners[plotId]
		if owner ~= nil then
			model:SetAttribute("OwnerUserId", owner.UserId)
			model:SetAttribute("OwnerName", owner.Name)
		else
			clearModelOwner(model)
		end
		return
	end

	-- No model is normal before map handoff. Multiple matches are an integration error;
	-- clear every duplicate so no stale model advertises the wrong owner.
	for _, model in ipairs(matches) do
		clearModelOwner(model)
	end
	if #matches > 1 and not duplicateWarnings[plotId] then
		duplicateWarnings[plotId] = true
		warn(("[PlotService] found %d Workspace models named %s; refusing ambiguous binding"):format(#matches, plotId))
	else
		duplicateWarnings[plotId] = nil
	end
end

local function onWorldDescendantAdded(instance: Instance)
	if instance:IsA("Model") and isConfiguredPlotId(instance.Name) then
		-- Allow the new parent/descendant relationship to settle before scanning Workspace.
		task.defer(syncPlotModel, instance.Name)
	end
end

local function onWorldDescendantRemoving(instance: Instance)
	if instance:IsA("Model") and isConfiguredPlotId(instance.Name) then
		local plotId = instance.Name
		-- DescendantRemoving fires before removal completes. Re-scan after the hierarchy updates.
		task.defer(syncPlotModel, plotId)
	end
end

local function assign(player: Player)
	if player.Parent ~= Players or playerPlots[player] ~= nil then
		return
	end

	for _, plotId in ipairs(Config.World.PlotIds) do
		if owners[plotId] == nil then
			owners[plotId] = player
			playerPlots[player] = plotId
			player:SetAttribute("PlotId", plotId)
			syncPlotModel(plotId)
			return
		end
	end

	-- One warning per refused join; the configured place limit should normally prevent this.
	warn(("[PlotService] no plot available for %s; server has reached the six-player plot limit"):format(player.Name))
	player:Kick("This server is full. Please join another server.")
end

local function release(player: Player)
	local plotId = playerPlots[player]
	if plotId == nil then
		return
	end

	if owners[plotId] == player then
		owners[plotId] = nil
	end
	playerPlots[player] = nil
	player:SetAttribute("PlotId", nil)
	syncPlotModel(plotId)
end

function PlotService.init()
	if started then
		return
	end

	validateWorldConfig()
	started = true

	table.insert(connections, Players.PlayerAdded:Connect(assign))
	table.insert(connections, Players.PlayerRemoving:Connect(release))

	-- Connect first, then scan existing content. This handles both pre-placed map
	-- models and models that are parented into Workspace after the service starts.
	table.insert(connections, Workspace.DescendantAdded:Connect(onWorldDescendantAdded))
	table.insert(connections, Workspace.DescendantRemoving:Connect(onWorldDescendantRemoving))

	for _, descendant in ipairs(Workspace:GetDescendants()) do
		onWorldDescendantAdded(descendant)
	end
	for _, player in ipairs(Players:GetPlayers()) do
		assign(player)
	end
end

function PlotService.getPlotId(player: Player): PlotId?
	return playerPlots[player]
end

function PlotService.isOwner(player: Player, plotId: string): boolean
	return playerPlots[player] == plotId and owners[plotId] == player
end

function PlotService.getPlotModel(player: Player): Model?
	local plotId = playerPlots[player]
	if plotId == nil then
		return nil
	end
	return findPlotModel(plotId)
end

-- Retained for explicit post-import reconciliation; automatic Workspace binding is also active.
function PlotService.refreshWorldBindings()
	for _, plotId in ipairs(Config.World.PlotIds) do
		syncPlotModel(plotId)
	end
end

-- Deterministic seams for isolated MOCK/STUDIO tests. Never used by gameplay code.
PlotService._test = {
	assign = assign,
	release = release,
	getPlotId = PlotService.getPlotId,
	isOwner = PlotService.isOwner,
	reset = function()
		for player in pairs(playerPlots) do
			player:SetAttribute("PlotId", nil)
		end
		table.clear(owners)
		table.clear(playerPlots)
		table.clear(duplicateWarnings)
	end,
	teardown = function()
		for _, connection in ipairs(connections) do
			connection:Disconnect()
		end
		table.clear(connections)
		started = false
	end,
}

return PlotService
```


## ServerScriptService.Server.ProfileSchema (ModuleScript)

```luau
--!strict
-- Profile schema v2: template, validation and the v1 -> v2 migration. Pure functions: no services, no yielding.
-- Rule: bad or ambiguous data is rejected. A value that exists is never replaced with a default. The only
-- defaults ever added are fields that version 1 did not have, during the one-time v1 -> v2 migration.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Config = require(ReplicatedStorage.Shared.Config)

local ProfileSchema = {}

function ProfileSchema.newTemplate(): { [string]: any }
	local start = Config.Data.Start
	return {
		version = Config.Data.ProfileVersion,
		coins = start.coins,
		lastCreditedAt = 0,
		axeTier = start.axeTier, -- equipped axe
		ownedAxes = { [tostring(start.axeTier)] = true }, -- string keys: DataStore-safe
		speedLevel = start.speedLevel, -- purchased upgrades of the one integrated progression (D51)
		-- Permanent accumulated hauling/speed points (the v1 "sp" counter, unchanged). Never turn these
		-- into levels: speedLevel already carries the upgrades, and using both would pay twice.
		sp = 0,
		speedBoost = { tier = 0, remaining = 0 },
		luckBoost = { tier = 0, remaining = 0 },
		purchases = {}, -- receipt IDs from the older profile-history handler
		pendingPurchases = {}, -- short-lived receipt markers; the receipt ledger is the permanent record
		stumps = {},
		seeds = {},
		specimens = {},
		plot = { expansion = 0, planted = {}, totems = {} },
		treeIndex = {},
		petIndex = {}, -- Empty until pet acquisition/state is separately approved.
		goals = {},
		season = { id = 0, points = 0 },
		queue = {},
		onboarding = { done = {} },
		stats = {},
	}
end

local function invalid(field: string)
	error(("profile field %s is missing or invalid; refusing to load or overwrite it"):format(field), 0)
end

local function isNumber(value: any, min: number, max: number): boolean
	-- value == value rejects NaN; the second bound rejects infinity even when max is math.huge.
	return type(value) == "number" and value == value and value >= min and value <= max and value < math.huge
end

local function isWhole(value: any, min: number, max: number): boolean
	return isNumber(value, min, max) and value % 1 == 0
end

local function isId(value: any): boolean
	return type(value) == "string" and value ~= "" and #value <= 100
end

local function expectTable(value: any, field: string)
	if type(value) ~= "table" then
		invalid(field)
	end
end

-- Records keyed by anything; each must be a table and any id must be unique inside this container.
local function checkRecords(records: any, field: string)
	expectTable(records, field)
	local seen: { [string]: boolean } = {}
	for _, record in pairs(records) do
		expectTable(record, field)
		local id = record.id
		if id ~= nil then
			if not isId(id) or seen[id] then
				invalid(field .. " (record id)")
			end
			seen[id] = true
		end
	end
end

local function checkCounts(counts: any, field: string)
	expectTable(counts, field)
	for key, count in pairs(counts) do
		if type(key) ~= "string" or not isWhole(count, 0, math.huge) then
			invalid(field)
		end
	end
end

local function checkBoost(boost: any, field: string, maxTier: number)
	expectTable(boost, field)
	if not isWhole(boost.tier, 0, maxTier) then
		invalid(field .. ".tier")
	end
	if not isNumber(boost.remaining, 0, math.huge) then
		invalid(field .. ".remaining")
	end
end

-- ProfileStore only persists primitive values and tables with string dictionary keys or
-- contiguous numeric array keys. Mixed/sparse tables and Instances, userdata and functions
-- are not safe profile values. Validate every nested field, including unknown future fields.
local MAX_PROFILE_DEPTH = 100
local function validateSerializable(value: any, path: string, active: { [any]: boolean }, depth: number)
	local valueType = type(value)
	if valueType == "boolean" then
		return
	elseif valueType == "number" then
		if value ~= value or value == math.huge or value == -math.huge then
			invalid(path .. " (non-finite number)")
		end
		return
	elseif valueType == "string" then
		if utf8.len(value) == nil then
			invalid(path .. " (invalid UTF-8 string)")
		end
		return
	elseif valueType ~= "table" then
		invalid(path .. " (unsupported value type " .. valueType .. ")")
	end
	if depth > MAX_PROFILE_DEPTH then
		invalid(path .. " (maximum nesting depth exceeded)")
	end
	if active[value] then
		invalid(path .. " (cyclic table reference)")
	end
	if getmetatable(value) ~= nil then
		invalid(path .. " (metatables are not persisted)")
	end
	active[value] = true
	local arrayEntries, dictionaryEntries, maximumArrayIndex = 0, 0, 0
	for key in pairs(value) do
		local keyType = type(key)
		if keyType == "number" then
			if key ~= key or key == math.huge or key == -math.huge or key % 1 ~= 0 or key < 1 then
				invalid(path .. " (invalid numeric table index)")
			end
			arrayEntries += 1
			maximumArrayIndex = math.max(maximumArrayIndex, key)
		elseif keyType == "string" then
			if utf8.len(key) == nil then
				invalid(path .. " (invalid UTF-8 table key)")
			end
			dictionaryEntries += 1
		else
			invalid(path .. " (table keys must be strings or positive integers)")
		end
	end
	if arrayEntries > 0 and dictionaryEntries > 0 then
		invalid(path .. " (mixed array and dictionary keys)")
	end
	if arrayEntries > 0 and maximumArrayIndex ~= arrayEntries then
		invalid(path .. " (sparse numeric array)")
	end
	for key, child in pairs(value) do
		local childPath = if type(key) == "string" then path .. "." .. key else path .. "[" .. tostring(key) .. "]"
		validateSerializable(child, childPath, active, depth + 1)
	end
	active[value] = nil
end

local checks: { [string]: (value: any) -> () } = {
	coins = function(value)
		if not isNumber(value, 0, Config.Data.MaxCoins) then invalid("coins") end
	end,
	lastCreditedAt = function(value)
		if not isNumber(value, 0, math.huge) then invalid("lastCreditedAt") end
	end,
	axeTier = function(value)
		if not isWhole(value, 1, Config.Data.MaxAxeTier) then invalid("axeTier") end
	end,
	ownedAxes = function(value)
		expectTable(value, "ownedAxes")
		for key, owned in pairs(value) do
			local tier = if type(key) == "string" then tonumber(key) else nil
			if tier == nil or tostring(tier) ~= key or not isWhole(tier, 1, Config.Data.MaxAxeTier) or owned ~= true then
				invalid("ownedAxes")
			end
		end
		if value[tostring(Config.Data.Start.axeTier)] ~= true then invalid("ownedAxes (free starter axe)") end
	end,
	speedLevel = function(value)
		if not isWhole(value, 0, Config.Data.MaxSpeedLevel) then invalid("speedLevel") end
	end,
	sp = function(value)
		if not isNumber(value, 0, math.huge) then invalid("sp") end
	end,
	speedBoost = function(value)
		checkBoost(value, "speedBoost", Config.Data.MaxSpeedBoostTier)
	end,
	luckBoost = function(value)
		checkBoost(value, "luckBoost", Config.Data.MaxLuckBoostTier)
	end,
	purchases = function(value)
		expectTable(value, "purchases")
		local count = 0
		for _ in pairs(value) do
			count += 1
		end
		for index = 1, count do
			if not isId(value[index]) then invalid("purchases") end
		end
	end,
	pendingPurchases = function(value)
		expectTable(value, "pendingPurchases")
		for purchaseId, productKey in pairs(value) do
			if not isId(purchaseId) or not isId(productKey) then invalid("pendingPurchases") end
		end
	end,
	stumps = function(value)
		checkCounts(value, "stumps")
	end,
	seeds = function(value)
		checkCounts(value, "seeds")
	end,
	specimens = function(value)
		checkRecords(value, "specimens")
	end,
	plot = function(value)
		expectTable(value, "plot")
		if not isWhole(value.expansion, 0, Config.Data.MaxPlotExpansions) then
			invalid("plot.expansion")
		end
		checkRecords(value.planted, "plot.planted")
		expectTable(value.totems, "plot.totems")
	end,
	treeIndex = function(value)
		expectTable(value, "treeIndex")
		for _, entry in pairs(value) do
			expectTable(entry, "treeIndex")
			if entry.firstUnlockedAt ~= nil and not isNumber(entry.firstUnlockedAt, 0, math.huge) then
				invalid("treeIndex.firstUnlockedAt")
			end
		end
	end,
	petIndex = function(value)
		expectTable(value, "petIndex") -- entry shape is OPEN
	end,
	encyclopedia = function(value)
		expectTable(value, "encyclopedia") -- legacy v1 field, preserved untouched
	end,
	goals = function(value)
		expectTable(value, "goals")
	end,
	season = function(value)
		expectTable(value, "season")
		if not isWhole(value.id, 0, math.huge) then invalid("season.id") end
		if not isNumber(value.points, 0, math.huge) then invalid("season.points") end
	end,
	queue = function(value)
		expectTable(value, "queue")
	end,
	onboarding = function(value)
		expectTable(value, "onboarding")
		expectTable(value.done, "onboarding.done")
	end,
	stats = function(value)
		expectTable(value, "stats")
	end,
}

-- Every field a v2 save has had since the first v2 build. A save missing one is damaged.
-- A field added to the template LATER must not be listed here (existing saves would be refused);
-- Reconcile adds it instead. "sp" is such a field: the 2026-12-23 build saved v2 without it.
-- "encyclopedia" exists only in converted v1 saves.
local REQUIRED_V2 = {
	"coins", "lastCreditedAt", "axeTier", "ownedAxes", "speedLevel", "speedBoost", "luckBoost",
	"purchases", "pendingPurchases", "stumps", "seeds", "specimens", "plot", "treeIndex", "petIndex",
	"goals", "season", "queue", "onboarding", "stats",
}

-- Checks a current-version profile without changing it. Unknown extra fields are left alone.
function ProfileSchema.validate(data: any)
	expectTable(data, "profile")
	validateSerializable(data, "profile", {}, 1)
	for _, field in ipairs(REQUIRED_V2) do
		if data[field] == nil then
			invalid(field)
		end
	end
	for field, check in pairs(checks) do
		if data[field] ~= nil then
			check(data[field])
		end
	end
	if data.ownedAxes[tostring(data.axeTier)] ~= true then
		invalid("axeTier (equipped axe is not owned)")
	end
end

-- v1 used station rate × earned Run Multiplier to determine SP per one-second haul.
-- Map that old output to the lowest current level that does not reduce it. The paid temporary
-- boost stays in speedBoost and is deliberately not converted into a permanent upgrade.
function ProfileSchema.convertSpeedLevel(stationTier: number, runMultiplierLevel: number): number
	local legacy = Config.Data.Legacy
	local oldStationRate = legacy.StationSPPerHaul[stationTier]
	local oldMultiplier = legacy.RunMultiplierByLevel[runMultiplierLevel + 1]
	if oldStationRate == nil or oldMultiplier == nil then
		invalid("legacy speed progression")
	end
	local oldOutput = oldStationRate * oldMultiplier
	for index, level in ipairs(Config.Hauling.Levels) do
		if level.spPerHaul >= oldOutput then
			return index - 1
		end
	end
	invalid("legacy speed output exceeds the current progression")
	return 0
end

-- Returns value with any sub-field that only exists in newer templates added, without touching the original.
local function withMissing(value: any, default: any): any
	if type(value) ~= "table" or type(default) ~= "table" then
		return value -- wrong types are left for validate to reject
	end
	local copy = value
	for key, item in pairs(default) do
		if value[key] == nil then
			if copy == value then
				copy = table.clone(value)
			end
			copy[key] = item
		end
	end
	return copy
end

-- Each migration only READS the old data and returns the fields to add. Nothing is written until the
-- whole result has passed validation, so a failure can never leave a half-migrated profile.
local migrations: { [number]: (data: any) -> { [string]: any } } = {}

migrations[1] = function(data: any)
	-- Version 1 always saved these. A record without them is damaged, not a new player.
	for _, field in ipairs({ "coins", "axeTier", "stationTier", "runMultiplierLevel", "sp" }) do
		if data[field] == nil then
			invalid(field)
		end
	end
	checks.axeTier(data.axeTier)
	if not isWhole(data.stationTier, 1, Config.Data.Legacy.MaxStationTier) then
		invalid("stationTier")
	end
	if not isWhole(data.runMultiplierLevel, 0, Config.Data.Legacy.MaxRunMultiplierLevel) then
		invalid("runMultiplierLevel")
	end

	-- Fields version 1 did not have (or never filled: no v1 gameplay wrote to its containers) start empty.
	local template = ProfileSchema.newTemplate()
	local patch: { [string]: any } = {}
	for field, default in pairs(template) do
		if field ~= "version" and field ~= "ownedAxes" and field ~= "speedLevel" then
			if data[field] == nil then
				patch[field] = default
			else
				local filled = withMissing(data[field], default)
				if filled ~= data[field] then
					patch[field] = filled
				end
			end
		end
	end
	-- Version 1 sold axes strictly in order, so reaching a tier means owning every tier below it.
	if data.ownedAxes == nil then
		local owned: { [string]: boolean } = {}
		for tier = 1, data.axeTier do
			owned[tostring(tier)] = true
		end
		patch.ownedAxes = owned
	end
	if data.speedLevel == nil then
		patch.speedLevel = ProfileSchema.convertSpeedLevel(data.stationTier, data.runMultiplierLevel)
	end
	return patch
end

-- Upgrades data in place to the current version, or errors and leaves it exactly as it was.
function ProfileSchema.migrate(data: any)
	if type(data) ~= "table" then
		error("profile data must be a table", 0)
	end
	local version = data.version
	if not isWhole(version, 1, math.huge) then
		error("profile has a missing or invalid schema version", 0)
	end
	local target = Config.Data.ProfileVersion
	if version > target then
		error(("profile version %d is newer than this server (%d)"):format(version, target), 0)
	end
	if version == target then
		ProfileSchema.validate(data)
		return
	end

	local candidate = table.clone(data)
	local patches: { { [string]: any } } = {}
	while candidate.version < target do
		local step = migrations[candidate.version]
		if step == nil then
			error("missing migration from version " .. candidate.version, 0)
		end
		local patch = step(candidate)
		for field, value in pairs(patch) do
			candidate[field] = value
		end
		table.insert(patches, patch)
		candidate.version += 1
	end
	ProfileSchema.validate(candidate)

	-- Commit. Plain assignments that cannot fail or yield.
	for _, patch in ipairs(patches) do
		for field, value in pairs(patch) do
			data[field] = value
		end
	end
	data.version = candidate.version
end

return ProfileSchema
```


## ServerScriptService.Server.TreeService (ModuleScript)

```luau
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
```


## ServerScriptService.Server.ChopService (ModuleScript)

```luau
--!strict
-- Server-authoritative ordinary axe swing handling.
-- The client sends only a target Model reference; the server owns range, cooldown, axe,
-- target state and damage. SwingAxe remains inactive until the approved axe reach is in Config.

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(script.Parent.Net)
local Data = require(script.Parent.Data)
local TreeService = require(script.Parent.TreeService)

local ChopService = {}

local lastSwingAt: { [Player]: number } = {}
local connections: { RBXScriptConnection } = {}
local started = false
local warnedMissingReach = false

local dataProvider: (player: any) -> any? = function(player: Player)
	return Data.get(player)
end
local clock: () -> number = os.clock
local rangeOverride: number? = nil
local lineOfSightOverride: ((character: Model, target: Model) -> boolean)? = nil
local damageApplier: (model: Model, player: any, damage: number) -> any? = function(model, player, damage)
	return TreeService.applyDamage(model, player, damage)
end

local function isFinite(value: any): boolean
	return type(value) == "number"
		and value == value
		and value > -math.huge
		and value < math.huge
end

local function getCharacterParts(player: any): (Model?, Humanoid?, BasePart?)
	local character = player.Character
	if typeof(character) ~= "Instance" or not character:IsA("Model") then
		return nil, nil, nil
	end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local root = character:FindFirstChild("HumanoidRootPart")
	if humanoid == nil or not humanoid:IsA("Humanoid") or humanoid.Health <= 0 then
		return nil, nil, nil
	end
	if root == nil or not root:IsA("BasePart") then
		return nil, nil, nil
	end
	return character, humanoid, root
end

local function serverLineOfSight(character: Model, target: Model): boolean
	local root = character:FindFirstChild("HumanoidRootPart")
	if root == nil or not root:IsA("BasePart") then
		return false
	end
	local targetPosition = target:GetPivot().Position
	local direction = targetPosition - root.Position
	if direction.Magnitude <= 0.001 then
		return false
	end

	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = { character }
	params.IgnoreWater = true
	local result = Workspace:Raycast(root.Position, direction, params)
	return result ~= nil and result.Instance:IsDescendantOf(target)
end

local function getAxeRange(): number?
	if rangeOverride ~= nil then
		return if isFinite(rangeOverride) and rangeOverride > 0 then rangeOverride else nil
	end
	local configuredRange = (Config.Chopping :: any).AxeRangeStuds
	if not isFinite(configuredRange) or configuredRange <= 0 then
		return nil
	end
	return configuredRange
end

local function processSwing(player: any, target: Model, allowTestPlayer: boolean): (boolean, string, any?)
	if not allowTestPlayer then
		if typeof(player) ~= "Instance" or not player:IsA("Player") then
			return false, "invalid sender", nil
		end
	end
	if player.Parent ~= Players then
		return false, "sender has left", nil
	end
	if typeof(target) ~= "Instance" or not target:IsA("Model") or not target:IsDescendantOf(Workspace) then
		return false, "invalid tree target", nil
	end

	local profile = dataProvider(player)
	if type(profile) ~= "table" then
		return false, "profile is not ready", nil
	end
	local axeTier = profile.axeTier
	local ownedAxes = profile.ownedAxes
	if not isFinite(axeTier) or axeTier % 1 ~= 0 or axeTier < 1 or axeTier > Config.Data.MaxAxeTier then
		return false, "equipped axe tier is invalid", nil
	end
	if type(ownedAxes) ~= "table" or ownedAxes[tostring(axeTier)] ~= true then
		return false, "equipped axe is not owned", nil
	end

	local treeInfo = TreeService.getTreeInfo(target)
	if treeInfo == nil or treeInfo.alive ~= true or not TreeService.isRegisteredAlive(target) then
		return false, "tree is not registered and alive", nil
	end
	if axeTier < treeInfo.biomeTier - 1 then
		return false, "axe tier is too low for this ordinary tree", nil
	end

	local character, _humanoid, root = getCharacterParts(player)
	if character == nil or root == nil then
		return false, "character is not alive or ready", nil
	end

	local reach = getAxeRange()
	if reach == nil then
		if not warnedMissingReach then
			warnedMissingReach = true
			warn("[ChopService] SwingAxe is fail-closed: approved Chopping.AxeRangeStuds is missing from Config")
		end
		return false, "axe reach is not configured", nil
	end
	local distance = (root.Position - target:GetPivot().Position).Magnitude
	if distance > reach then
		return false, "tree is out of axe reach", nil
	end

	local visible: boolean
	if lineOfSightOverride ~= nil then
		visible = lineOfSightOverride(character, target)
	else
		visible = serverLineOfSight(character, target)
	end
	if not visible then
		return false, "tree is not in line of sight", nil
	end

	local now = clock()
	local previousSwing = lastSwingAt[player]
	if previousSwing ~= nil and now - previousSwing < Config.Chopping.SwingCooldownSeconds then
		return false, "swing is on cooldown", nil
	end

	-- Damage comes only from the equipped axe in server Config. There is no client damage argument.
	local damage = Config.Chopping.AxeDamageBase
		* (Config.Chopping.AxeDamageTierMultiplier ^ (axeTier - 1))
	local result = damageApplier(target, player, damage)
	if result == nil then
		return false, "tree rejected the server damage", nil
	end
	lastSwingAt[player] = now
	return true, "accepted", result
end

function ChopService.init()
	if started then
		return
	end
	started = true

	Net.register("SwingAxe", {
		args = { Net.t.instance("Model") },
		rate = Config.RateLimits.SwingAxe,
		handler = function(player: Player, target: Model)
			processSwing(player, target, false)
		end,
	})

	table.insert(connections, Players.PlayerRemoving:Connect(function(player)
		lastSwingAt[player] = nil
	end))
end

function ChopService.start()
	-- No polling or per-frame work is needed for axe swings.
end

ChopService._test = {
	process = function(player: any, target: Model): (boolean, string, any?)
		return processSwing(player, target, true)
	end,
	setDataProvider = function(provider: (player: any) -> any?)
		dataProvider = provider
	end,
	setClock = function(provider: () -> number)
		clock = provider
	end,
	setRangeOverride = function(value: number?)
		rangeOverride = value
	end,
	setLineOfSightOverride = function(provider: ((character: Model, target: Model) -> boolean)?)
		lineOfSightOverride = provider
	end,
	setDamageApplier = function(provider: (model: Model, player: any, damage: number) -> any?)
		damageApplier = provider
	end,
	reset = function()
		table.clear(lastSwingAt)
		dataProvider = function(player: Player)
			return Data.get(player)
		end
		clock = os.clock
		rangeOverride = nil
		lineOfSightOverride = nil
		damageApplier = function(model, player, damage)
			return TreeService.applyDamage(model, player, damage)
		end
		warnedMissingReach = false
	end,
	teardown = function()
		for _, connection in ipairs(connections) do
			connection:Disconnect()
		end
		table.clear(connections)
		started = false
	end,
}

return ChopService
```


## ServerScriptService.Server.CarryService (ModuleScript)

```luau
--!strict
-- Server-owned stump lifecycle, pickup/carry, drop, expiry and lobby delivery.
-- All visible stump Models are cloned from owner/modeler-supplied ServerStorage templates.
-- This service creates no meshes, models, animations, VFX or visual designs.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")
local Workspace = game:GetService("Workspace")
local CollectionService = game:GetService("CollectionService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(script.Parent.Net)
local Data = require(script.Parent.Data)
local TreeService = require(script.Parent.TreeService)

local CarryService = {}

type StumpState = "Dropped" | "Held" | "Stored"

type StumpPartProperties = {
	part: BasePart,
	canCollide: boolean,
	canTouch: boolean,
}

type StumpRecord = {
	id: string,
	model: Model,
	state: StumpState,
	sourceTreeId: string,
	speciesName: string,
	rarity: string,
	biomeTier: number,
	initialAwardUserId: number?,
	holder: Player?,
	weld: WeldConstraint?,
	dropGeneration: number,
	expiresAt: number?,
	lastDropReason: string?,
	lastHolderUserId: number?,
	lastSafePosition: Vector3,
	partProperties: { StumpPartProperties },
}

type HeldConnections = {
	characterRemoving: RBXScriptConnection?,
	humanoidDied: RBXScriptConnection?,
}

local recordsById: { [string]: StumpRecord } = {}
local heldByPlayer: { [Player]: StumpRecord } = {}
local sourceTreeToStump: { [string]: string } = {}
local heldConnections: { [Player]: HeldConnections } = {}
local deliveryBusy: { [Player]: boolean } = {}
local deliveryZones: { [BasePart]: boolean } = {}
local connections: { RBXScriptConnection } = {}
local pickupRangeOverride: number? = nil
local dataProvider: (player: any) -> any? = function(player: Player)
	return Data.get(player)
end
local saveProvider: (player: any, check: (saved: any) -> boolean) -> boolean = function(player, check)
	return Data.saveConfirmed(player, check)
end
local started = false
local lastZoneCheck = 0
local missingTemplateWarnings: { [string]: boolean } = {}
local missingPickupRangeWarning = false

local function isFinite(value: any): boolean
	return type(value) == "number"
		and value == value
		and value > -math.huge
		and value < math.huge
end

local function getCharacterParts(player: any): (Model?, Humanoid?, BasePart?)
	local character = player.Character
	if typeof(character) ~= "Instance" or not character:IsA("Model") then
		return nil, nil, nil
	end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local root = character:FindFirstChild("HumanoidRootPart")
	if humanoid == nil or not humanoid:IsA("Humanoid") or humanoid.Health <= 0 then
		return nil, nil, nil
	end
	if root == nil or not root:IsA("BasePart") then
		return nil, nil, nil
	end
	return character, humanoid, root
end

local function isPointInsideBox(zone: BasePart, point: Vector3): boolean
	local localPoint = zone.CFrame:PointToObjectSpace(point)
	local half = zone.Size * 0.5
	return math.abs(localPoint.X) <= half.X
		and math.abs(localPoint.Y) <= half.Y
		and math.abs(localPoint.Z) <= half.Z
end

local function refreshDeliveryZone(instance: Instance)
	if instance:IsA("BasePart") and instance:IsDescendantOf(Workspace) then
		deliveryZones[instance] = true
	end
end

local function removeDeliveryZone(instance: Instance)
	if instance:IsA("BasePart") then
		deliveryZones[instance] = nil
	end
end

local function isInsideLobbyDeliveryZone(position: Vector3): boolean
	for zone in pairs(deliveryZones) do
		if zone.Parent ~= nil and isPointInsideBox(zone, position) then
			return true
		end
	end
	return false
end

local function getPickupRange(): number?
	if pickupRangeOverride ~= nil then
		return if isFinite(pickupRangeOverride) and pickupRangeOverride > 0 then pickupRangeOverride else nil
	end
	local configured = (Config.Stumps :: any).PickupDistanceStuds
	if not isFinite(configured) or configured <= 0 then
		if not missingPickupRangeWarning then
			missingPickupRangeWarning = true
			warn("[CarryService] stump pickup is fail-closed: approved Stumps.PickupDistanceStuds is missing from Config")
		end
		return nil
	end
	return configured
end

local function getUncarriedLifetime(rarity: string): number?
	local lifetimes = Config.Stumps.UncarriedLifetimeSeconds
	local lifetime = lifetimes[rarity]
	if lifetime == nil and rarity == "Colossal" then
		lifetime = lifetimes.Valuable
	end
	if not isFinite(lifetime) or lifetime <= 0 then
		return nil
	end
	return lifetime
end

local function findStumpTemplate(biomeTier: number, rarity: string, speciesName: string): Model?
	local folder = ServerStorage:FindFirstChild(Config.Stumps.TemplateFolderName)
	if folder == nil or not folder:IsA("Folder") then
		return nil
	end

	for _, candidate in ipairs(folder:GetChildren()) do
		if candidate:IsA("Model")
			and candidate:GetAttribute("BiomeTier") == biomeTier
			and candidate:GetAttribute("Rarity") == rarity
			and candidate:GetAttribute("SpeciesName") == speciesName then
			return candidate
		end
	end
	return nil
end

local function getModelRoot(model: Model): BasePart?
	if model.PrimaryPart ~= nil then
		return model.PrimaryPart
	end
	local found = model:FindFirstChildWhichIsA("BasePart", true)
	if found ~= nil then
		model.PrimaryPart = found
	end
	return found
end

local function getCarryAttachment(model: Model): (Attachment?, BasePart?)
	local attachment = model:FindFirstChild(Config.Stumps.CarryAttachmentName, true)
	if attachment == nil or not attachment:IsA("Attachment") then
		return nil, nil
	end
	if attachment.Parent == nil or not attachment.Parent:IsA("BasePart") then
		return nil, nil
	end
	return attachment, attachment.Parent
end

local function makeGroundCFrame(model: Model, desiredPosition: Vector3, ignored: { Instance }): CFrame?
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = ignored
	params.IgnoreWater = true

	local result = Workspace:Raycast(
		desiredPosition + Vector3.new(0, 12, 0),
		Vector3.new(0, -40, 0),
		params
	)
	if result == nil then
		return nil
	end
	local groundValid = if result.Instance:IsA("BasePart")
		then result.Instance.CanCollide
		else result.Instance == Workspace.Terrain and result.Material ~= Enum.Material.Air
	if not groundValid then
		return nil
	end

	local extents = model:GetExtentsSize()
	local currentPivot = model:GetPivot()
	local position = result.Position + Vector3.new(0, extents.Y * 0.5, 0)
	return CFrame.new(position) * currentPivot.Rotation
end

local function setDroppedPhysics(record: StumpRecord)
	for _, saved in ipairs(record.partProperties) do
		if saved.part.Parent ~= nil then
			saved.part.Anchored = true
			saved.part.Massless = false
			saved.part.CanCollide = saved.canCollide
			saved.part.CanTouch = saved.canTouch
		end
	end
end

local function setCarriedPhysics(model: Model)
	for _, descendant in ipairs(model:GetDescendants()) do
		if descendant:IsA("BasePart") then
			descendant.Anchored = false
			descendant.Massless = true
			descendant.CanCollide = false
			descendant.CanTouch = false
		end
	end
end

local function disconnectHeldConnections(player: Player)
	local links = heldConnections[player]
	heldConnections[player] = nil
	if links == nil then
		return
	end
	if links.characterRemoving ~= nil then
		links.characterRemoving:Disconnect()
	end
	if links.humanoidDied ~= nil then
		links.humanoidDied:Disconnect()
	end
end

local function clearHeldState(player: Player, record: StumpRecord)
	if record.weld ~= nil then
		record.weld:Destroy()
		record.weld = nil
	end
	heldByPlayer[player] = nil
	record.holder = nil
	player:SetAttribute("CarryingStumpId", nil)
	disconnectHeldConnections(player)
end

local function removeRecord(record: StumpRecord)
	record.dropGeneration += 1
	if record.holder ~= nil then
		local holder = record.holder
		clearHeldState(holder, record)
	end
	record.expiresAt = nil
	recordsById[record.id] = nil
	sourceTreeToStump[record.sourceTreeId] = nil
	record.model:Destroy()
	-- D63: stump expiry must not start, delay or reset the independent tree-slot timer.
end

local function expireIfCurrent(record: StumpRecord, generation: number)
	if record.state ~= "Dropped" or record.dropGeneration ~= generation then
		return
	end
	if record.expiresAt ~= nil and os.clock() + 0.01 < record.expiresAt then
		return
	end
	removeRecord(record)
end

local function startExpiryTimer(record: StumpRecord)
	local lifetime = getUncarriedLifetime(record.rarity)
	if lifetime == nil then
		warn(("[CarryService] no approved uncarried lifetime for rarity %s; stump remains unavailable"):format(record.rarity))
		return
	end
	record.dropGeneration += 1
	local generation = record.dropGeneration
	record.expiresAt = os.clock() + lifetime
	task.delay(lifetime, expireIfCurrent, record, generation)
end

local function placeDroppedModel(record: StumpRecord, desiredPosition: Vector3, ignoredCharacter: Model?, additionalIgnore: Instance?): boolean
	local ignore: { Instance } = { record.model }
	if ignoredCharacter ~= nil then
		table.insert(ignore, ignoredCharacter)
	end
	if additionalIgnore ~= nil then
		table.insert(ignore, additionalIgnore)
	end
	for _, otherPlayer in ipairs(Players:GetPlayers()) do
		local character = otherPlayer.Character
		if character ~= nil and character ~= ignoredCharacter then
			table.insert(ignore, character)
		end
	end

	local target = makeGroundCFrame(record.model, desiredPosition, ignore)
	if target == nil then
		return false
	end
	record.model:PivotTo(target)
	setDroppedPhysics(record)
	return true
end

local function createDroppedRecord(
	model: Model,
	sourceTreeId: string,
	speciesName: string,
	rarity: string,
	biomeTier: number,
	initialAwardUserId: number?,
	initialPosition: Vector3,
	ignoredSourceTree: Model?
): StumpRecord?
	if recordsById[sourceTreeToStump[sourceTreeId] or ""] ~= nil then
		return nil
	end
	if getModelRoot(model) == nil then
		return nil
	end

	local partProperties: { StumpPartProperties } = {}
	for _, descendant in ipairs(model:GetDescendants()) do
		if descendant:IsA("BasePart") then
			table.insert(partProperties, {
				part = descendant,
				canCollide = descendant.CanCollide,
				canTouch = descendant.CanTouch,
			})
		end
	end

	local record: StumpRecord = {
		id = HttpService:GenerateGUID(false),
		model = model,
		state = "Dropped",
		sourceTreeId = sourceTreeId,
		speciesName = speciesName,
		rarity = rarity,
		biomeTier = biomeTier,
		initialAwardUserId = initialAwardUserId,
		holder = nil,
		weld = nil,
		dropGeneration = 0,
		expiresAt = nil,
		lastDropReason = "TreeFelled",
		lastHolderUserId = nil,
		lastSafePosition = initialPosition,
		partProperties = partProperties,
	}

	recordsById[record.id] = record
	sourceTreeToStump[sourceTreeId] = record.id
	model.Name = speciesName .. "_Stump"
	model:SetAttribute("StumpId", record.id)
	model:SetAttribute("SourceTreeId", sourceTreeId)
	model:SetAttribute("SpeciesName", speciesName)
	model:SetAttribute("Rarity", rarity)
	model:SetAttribute("BiomeTier", biomeTier)
	model:SetAttribute("InitialAwardUserId", initialAwardUserId)
	model:SetAttribute("StumpState", "Dropped")

	local placed = placeDroppedModel(record, initialPosition, nil, ignoredSourceTree)
	if not placed then
		model:PivotTo(CFrame.new(initialPosition) * model:GetPivot().Rotation)
		setDroppedPhysics(record)
	end
	startExpiryTimer(record)
	return record
end

local function onTreeFelled(
	treeId: string,
	treeModel: Model,
	winner: Player?,
	_winnerDamage: number,
	_maximumHP: number
)
	if recordsById[sourceTreeToStump[treeId] or ""] ~= nil then
		return
	end
	if typeof(treeModel) ~= "Instance" or not treeModel:IsA("Model") or not treeModel:IsDescendantOf(Workspace) then
		return
	end

	local biomeTier = treeModel:GetAttribute("BiomeTier")
	local rarity = treeModel:GetAttribute("Rarity")
	local speciesName = treeModel:GetAttribute("SpeciesName")
	if not isFinite(biomeTier) or type(rarity) ~= "string" or type(speciesName) ~= "string" then
		warn("[CarryService] felled tree is missing authoritative identity attributes; no stump was created")
		return
	end

	local template = findStumpTemplate(biomeTier, rarity, speciesName)
	if template == nil then
		if not missingTemplateWarnings[speciesName] then
			missingTemplateWarnings[speciesName] = true
			warn(("[CarryService] no owner-supplied stump template for %s / %s / Tier %d; tree remains as a felled source"):format(
				speciesName,
				rarity,
				biomeTier
			))
		end
		return
	end

	local sourcePosition = treeModel:GetPivot().Position
	local clone = template:Clone()
	clone.Parent = Workspace
	local record = createDroppedRecord(
		clone,
		treeId,
		speciesName,
		rarity,
		biomeTier,
		if winner ~= nil and winner.Parent == Players then winner.UserId else nil,
		sourcePosition,
		treeModel
	)
	if record == nil then
		clone:Destroy()
		warn("[CarryService] supplied stump template could not be registered")
		return
	end

	TreeService.unregisterTree(treeModel)
	treeModel:Destroy()
	-- D63: start the logical slot's 15-second vacancy timer immediately after source-tree destruction.
	TreeService.releaseSpawnSlot(treeId)
end

local function processPickup(player: any, stumpId: string, allowTestPlayer: boolean): (boolean, string)
	if not allowTestPlayer and (typeof(player) ~= "Instance" or not player:IsA("Player")) then
		return false, "invalid sender"
	end
	if player.Parent ~= Players then
		return false, "sender has left"
	end
	if type(stumpId) ~= "string" or stumpId == "" or #stumpId > 50 then
		return false, "invalid stump id"
	end
	if heldByPlayer[player] ~= nil or deliveryBusy[player] then
		return false, "player already carries a stump or is storing one"
	end

	local record = recordsById[stumpId]
	if record == nil or record.state ~= "Dropped" or record.model.Parent == nil then
		return false, "stump is not available"
	end
	if record.expiresAt ~= nil and os.clock() >= record.expiresAt then
		expireIfCurrent(record, record.dropGeneration)
		return false, "stump has expired"
	end

	local pickupRange = getPickupRange()
	if pickupRange == nil then
		return false, "pickup distance is not configured"
	end
	local character, humanoid, root = getCharacterParts(player)
	if character == nil or humanoid == nil or root == nil then
		return false, "character is not alive or ready"
	end
	if (root.Position - record.model:GetPivot().Position).Magnitude > pickupRange then
		return false, "stump is outside pickup distance"
	end

	local playerCarryPoint = character:FindFirstChild(Config.Stumps.CarryPointAttachmentName, true)
	if playerCarryPoint == nil or not playerCarryPoint:IsA("Attachment") then
		return false, "character carry attachment is missing"
	end
	local stumpAttachment, stumpPart = getCarryAttachment(record.model)
	if stumpAttachment == nil or stumpPart == nil then
		return false, "stump template carry attachment is missing"
	end

	-- State lock is set before any physics mutation. No yielding occurs in this transition.
	record.dropGeneration += 1 -- invalidates any pending expiry callback
	record.expiresAt = nil
	record.state = "Held"
	record.holder = player
	record.lastSafePosition = root.Position
	setCarriedPhysics(record.model)

	local currentAttachmentFrame = stumpAttachment.WorldCFrame
	local desiredAttachmentFrame = playerCarryPoint.WorldCFrame
	local transform = desiredAttachmentFrame * currentAttachmentFrame:Inverse()
	record.model:PivotTo(transform * record.model:GetPivot())

	local weld = Instance.new("WeldConstraint")
	weld.Name = "ServerCarryWeld"
	weld.Part0 = root
	weld.Part1 = stumpPart
	weld.Parent = root
	record.weld = weld

	local previousHolderUserId = record.lastHolderUserId
	heldByPlayer[player] = record
	player:SetAttribute("CarryingStumpId", record.id)
	record.model:SetAttribute("StumpState", "Held")
	record.model:SetAttribute("HolderUserId", player.UserId)

	if record.lastDropReason == "BatHit"
		and previousHolderUserId ~= nil
		and previousHolderUserId ~= player.UserId then
		player:SetAttribute("BatThiefImmuneUntil", os.clock() + Config.Bat.ThiefImmunitySeconds)
	end

	local links: HeldConnections = {
		characterRemoving = nil,
		humanoidDied = humanoid.Died:Connect(function()
			CarryService.dropForPlayer(player, "Death", root.Position)
		end),
	}
	if typeof(player) == "Instance" and player:IsA("Player") then
		links.characterRemoving = player.CharacterRemoving:Connect(function(oldCharacter)
			if oldCharacter == character then
				CarryService.dropForPlayer(player, "CharacterRemoving", root.Position)
			end
		end)
	end
	heldConnections[player] = links
	return true, "picked up"
end

function CarryService.dropForPlayer(player: Player, reason: string, requestedPosition: Vector3?): boolean
	local record = heldByPlayer[player]
	if record == nil or record.state ~= "Held" or deliveryBusy[player] then
		return false
	end
	local character = player.Character
	local root = character and character:FindFirstChild("HumanoidRootPart")
	local desiredPosition = requestedPosition
	if desiredPosition == nil and root ~= nil and root:IsA("BasePart") then
		desiredPosition = root.Position
	end
	if desiredPosition == nil or not isFinite(desiredPosition.X) or not isFinite(desiredPosition.Y) or not isFinite(desiredPosition.Z) then
		desiredPosition = record.lastSafePosition
	end

	local previousHolder = player
	clearHeldState(player, record)
	record.state = "Dropped"
	record.lastDropReason = reason
	record.lastHolderUserId = previousHolder.UserId
	record.model:SetAttribute("HolderUserId", nil)
	record.model:SetAttribute("StumpState", "Dropped")
	record.model:SetAttribute("DropReason", reason)

	local placed = placeDroppedModel(record, desiredPosition, character)
	if not placed then
		local fallbackPlaced = placeDroppedModel(record, record.lastSafePosition, character)
		if not fallbackPlaced then
			record.model:PivotTo(CFrame.new(record.lastSafePosition) * record.model:GetPivot().Rotation)
			setDroppedPhysics(record)
		end
	end
	record.lastSafePosition = record.model:GetPivot().Position
	startExpiryTimer(record)
	return true
end

local function hasSpecimenId(specimens: any, stumpId: string): boolean
	if type(specimens) ~= "table" then
		return false
	end
	for _, specimen in ipairs(specimens) do
		if type(specimen) == "table" and specimen.id == stumpId then
			return true
		end
	end
	return false
end

local function processDelivery(player: any, allowTestPlayer: boolean): (boolean, string)
	if not allowTestPlayer and (typeof(player) ~= "Instance" or not player:IsA("Player")) then
		return false, "invalid player"
	end
	if player.Parent ~= Players then
		return false, "player has left"
	end
	local record = heldByPlayer[player]
	if record == nil or record.state ~= "Held" then
		return false, "player is not carrying a stump"
	end
	if deliveryBusy[player] then
		return false, "delivery already in progress"
	end
	local profile = dataProvider(player)
	if type(profile) ~= "table" or type(profile.stumps) ~= "table" or type(profile.specimens) ~= "table" then
		return false, "profile inventory is not ready"
	end

	local oldCount = profile.stumps[record.speciesName] or 0
	if not isFinite(oldCount) or oldCount < 0 or oldCount % 1 ~= 0 then
		return false, "stored stump count is invalid"
	end
	if hasSpecimenId(profile.specimens, record.id) then
		return false, "specimen identity is already stored"
	end

	local specimen = {
		id = record.id,
		status = "Stored",
		speciesName = record.speciesName,
		rarity = record.rarity,
		biomeTier = record.biomeTier,
		sourceTreeId = record.sourceTreeId,
		obtainedAt = os.time(),
		initialAwardUserId = record.initialAwardUserId,
		lastHolderUserId = record.lastHolderUserId,
		lastDropReason = record.lastDropReason,
		stolenFromUserId = if record.lastDropReason == "BatHit"
			and record.lastHolderUserId ~= nil
			and record.lastHolderUserId ~= player.UserId
			then record.lastHolderUserId
			else nil,
	}

	-- Snapshot only the two inventory fields this service owns. Roll back if save confirmation fails.
	local oldSpecimenLength = #profile.specimens
	profile.stumps[record.speciesName] = oldCount + 1
	table.insert(profile.specimens, specimen)
	deliveryBusy[player] = true

	local saved = false
	local saveOk, saveResult = pcall(function()
		return saveProvider(player, function(savedData)
			return type(savedData) == "table"
				and type(savedData.stumps) == "table"
				and savedData.stumps[record.speciesName] == oldCount + 1
				and hasSpecimenId(savedData.specimens, record.id)
		end)
	end)
	saved = saveOk and saveResult == true
	if not saved then
		profile.stumps[record.speciesName] = if oldCount == 0 then nil else oldCount
		for index = #profile.specimens, oldSpecimenLength + 1, -1 do
			if profile.specimens[index] ~= nil and profile.specimens[index].id == record.id then
				table.remove(profile.specimens, index)
			end
		end
		deliveryBusy[player] = nil
		if player.Parent ~= Players then
			-- Release the delivery lock before the disconnect drop; otherwise dropForPlayer
			-- correctly refuses the transition as a concurrent delivery.
			CarryService.dropForPlayer(player, "Disconnect", record.lastSafePosition)
		end
		return false, "profile save was not confirmed; stump remains carried"
	end

	-- Commit the world state only after the inventory save was confirmed.
	clearHeldState(player, record)
	record.state = "Stored"
	record.expiresAt = nil
	record.model:SetAttribute("StumpState", "Stored")
	record.model:SetAttribute("HolderUserId", nil)
	record.model:Destroy()
	recordsById[record.id] = nil
	sourceTreeToStump[record.sourceTreeId] = nil
	-- D63: lobby delivery is independent of the vacancy timer; the slot was released on tree destruction.
	deliveryBusy[player] = nil
	return true, "stored"
end

local function onHeartbeat()
	local now = os.clock()
	if now - lastZoneCheck < 0.25 then
		return
	end
	lastZoneCheck = now

	-- Only active carriers are checked. This bounded 4 Hz check handles lobby auto-delivery
	-- and out-of-bounds recovery; there is no per-frame or all-player zone scan.
	for player, record in pairs(heldByPlayer) do
		if record.state == "Held" and not deliveryBusy[player] then
			local character, _humanoid, root = getCharacterParts(player)
			if character == nil or root == nil then
				CarryService.dropForPlayer(player, "CharacterUnavailable", record.lastSafePosition)
			else
				if root.Position.Y > Workspace.FallenPartsDestroyHeight + 20 then
					record.lastSafePosition = root.Position
				end
				if root.Position.Y <= Workspace.FallenPartsDestroyHeight + 10 then
					CarryService.dropForPlayer(player, "OutOfBounds", record.lastSafePosition)
				elseif isInsideLobbyDeliveryZone(root.Position) then
					processDelivery(player, false)
				end
			end
		end
	end
end

function CarryService.init()
	if started then
		return
	end
	started = true

	local tag = Config.Stumps.LobbyDeliveryZoneTag
	for _, instance in ipairs(CollectionService:GetTagged(tag)) do
		refreshDeliveryZone(instance)
	end
	table.insert(connections, CollectionService:GetInstanceAddedSignal(tag):Connect(refreshDeliveryZone))
	table.insert(connections, CollectionService:GetInstanceRemovedSignal(tag):Connect(removeDeliveryZone))
	table.insert(connections, TreeService.TreeFelled:Connect(onTreeFelled))
	table.insert(connections, Players.PlayerRemoving:Connect(function(player)
		CarryService.dropForPlayer(player, "Disconnect")
		deliveryBusy[player] = nil
		disconnectHeldConnections(player)
	end))
	table.insert(connections, RunService.Heartbeat:Connect(onHeartbeat))

	Net.register("PickupStump", {
		args = { Net.t.string(50) },
		rate = Config.RateLimits.PickupStump,
		handler = function(player: Player, stumpId: string)
			processPickup(player, stumpId, false)
		end,
	})

end

function CarryService.start()
	-- TreeFelled, pickup and player lifecycle events own this service; no startup polling.
end

CarryService.getState = function(stumpId: string): string?
	local record = recordsById[stumpId]
	return record and record.state or nil
end

CarryService.getHeldStumpId = function(player: Player): string?
	local record = heldByPlayer[player]
	return record and record.id or nil
end

CarryService._test = {
	registerStump = function(model: Model, metadata: any): string?
		local record = createDroppedRecord(
			model,
			metadata.sourceTreeId or HttpService:GenerateGUID(false),
			metadata.speciesName,
			metadata.rarity,
			metadata.biomeTier,
			metadata.initialAwardUserId,
			model:GetPivot().Position,
			nil
		)
		return record and record.id or nil
	end,
	pickup = function(player: any, stumpId: string): (boolean, string)
		return processPickup(player, stumpId, true)
	end,
	drop = CarryService.dropForPlayer,
	deliver = function(player: any): (boolean, string)
		return processDelivery(player, true)
	end,
	expire = function(stumpId: string)
		local record = recordsById[stumpId]
		if record ~= nil then
			removeRecord(record)
		end
	end,
	getState = CarryService.getState,
	getHeldStumpId = CarryService.getHeldStumpId,
	getUncarriedLifetime = getUncarriedLifetime,
	getPickupRange = getPickupRange,
	setPickupRangeOverride = function(value: number?)
		pickupRangeOverride = value
	end,
	setDataProvider = function(provider: (player: any) -> any?)
		dataProvider = provider
	end,
	setSaveProvider = function(provider: (player: any, check: (saved: any) -> boolean) -> boolean)
		saveProvider = provider
	end,
	reset = function()
		for player, record in pairs(heldByPlayer) do
			clearHeldState(player, record)
		end
		for _, record in pairs(recordsById) do
			record.dropGeneration += 1
			record.model:Destroy()
		end
		table.clear(recordsById)
		table.clear(heldByPlayer)
		table.clear(sourceTreeToStump)
		table.clear(deliveryBusy)
		for player in pairs(heldConnections) do
			disconnectHeldConnections(player)
		end
	end,
	teardown = function()
		for player, record in pairs(heldByPlayer) do
			clearHeldState(player, record)
		end
		for _, connection in ipairs(connections) do
			connection:Disconnect()
		end
		table.clear(connections)
		started = false
	end,
}

return CarryService
```


## ServerScriptService.Server.BatService (ModuleScript)

```luau
--!strict
-- Server-authoritative bat target selection, safe-zone checks, immunity and ragdoll.
-- The client sends an attack request only; the server selects the target.
-- No bat model, animation, sound or VFX is created by this module.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local CollectionService = game:GetService("CollectionService")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(script.Parent.Net)
local CarryService = require(script.Parent.CarryService)

local BatService = {}

type MotorState = {
	motor: Motor6D,
	enabled: boolean,
}

type RagdollState = {
	character: Model,
	humanoid: Humanoid,
	root: BasePart,
	platformStand: boolean,
	autoRotate: boolean,
	requiresNeck: boolean,
	motors: { MotorState },
	createdInstances: { Instance },
	parts: { BasePart },
}

local lastSwingAt: { [Player]: number } = {}
local ragdolls: { [Player]: RagdollState } = {}
local biomeZones: { [BasePart]: boolean } = {}
local lobbyZones: { [BasePart]: boolean } = {}
local entranceZones: { [BasePart]: boolean } = {}
local connections: { RBXScriptConnection } = {}
local started = false
local missingGeometryWarning = false

local clock: () -> number = os.clock
local rangeOverride: number? = nil
local coneOverride: number? = nil
local dropper: (player: Player, reason: string, position: Vector3?) -> boolean = function(player, reason, position)
	return CarryService.dropForPlayer(player, reason, position)
end
local playersProvider: () -> { Player } = function()
	return Players:GetPlayers()
end

local function isFinite(value: any): boolean
	return type(value) == "number"
		and value == value
		and value > -math.huge
		and value < math.huge
end

local function getCharacterParts(player: any): (Model?, Humanoid?, BasePart?)
	local character = player.Character
	if typeof(character) ~= "Instance" or not character:IsA("Model") then
		return nil, nil, nil
	end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local root = character:FindFirstChild("HumanoidRootPart")
	if humanoid == nil or not humanoid:IsA("Humanoid") or humanoid.Health <= 0 then
		return nil, nil, nil
	end
	if root == nil or not root:IsA("BasePart") then
		return nil, nil, nil
	end
	return character, humanoid, root
end

local function getAttribute(player: any, name: string): any
	if typeof(player) == "Instance" then
		return player:GetAttribute(name)
	end
	if type(player.attributes) == "table" then
		return player.attributes[name]
	end
	return nil
end

local function setAttribute(player: any, name: string, value: any)
	if typeof(player) == "Instance" then
		player:SetAttribute(name, value)
	elseif type(player.SetAttribute) == "function" then
		player:SetAttribute(name, value)
	end
end

local function pointInsideZone(zone: BasePart, point: Vector3): boolean
	local localPoint = zone.CFrame:PointToObjectSpace(point)
	local half = zone.Size * 0.5
	return math.abs(localPoint.X) <= half.X
		and math.abs(localPoint.Y) <= half.Y
		and math.abs(localPoint.Z) <= half.Z
end

local function isInsideAnyZone(zones: { [BasePart]: boolean }, point: Vector3): boolean
	for zone in pairs(zones) do
		if zone.Parent ~= nil and pointInsideZone(zone, point) then
			return true
		end
	end
	return false
end

local function refreshZone(instance: Instance, zones: { [BasePart]: boolean })
	if instance:IsA("BasePart") and instance:IsDescendantOf(Workspace) then
		zones[instance] = true
	end
end

local function removeZone(instance: Instance, zones: { [BasePart]: boolean })
	if instance:IsA("BasePart") then
		zones[instance] = nil
	end
end

local function isSafePosition(position: Vector3): boolean
	return isInsideAnyZone(lobbyZones, position)
		or isInsideAnyZone(entranceZones, position)
end

local function getCombatGeometry(): (number?, number?)
	local range = rangeOverride
	local halfAngle = coneOverride
	if range == nil then
		range = (Config.Bat :: any).BatRangeStuds
	end
	if halfAngle == nil then
		halfAngle = (Config.Bat :: any).ConeHalfAngleDegrees
	end
	if not isFinite(range) or range <= 0 or not isFinite(halfAngle) or halfAngle <= 0 or halfAngle > 180 then
		if not missingGeometryWarning then
			missingGeometryWarning = true
			warn("[BatService] BatSwing is fail-closed: approved BatRangeStuds and ConeHalfAngleDegrees are not configured")
		end
		return nil, nil
	end
	return range, halfAngle
end

local function hasEquippedBat(character: Model): boolean
	local tool = character:FindFirstChildOfClass("Tool")
	return tool ~= nil and tool.Name == Config.Bat.ToolName
end

local function isImmune(player: any, now: number): boolean
	local victimUntil = getAttribute(player, "BatVictimImmuneUntil")
	local thiefUntil = getAttribute(player, "BatThiefImmuneUntil")
	return (isFinite(victimUntil) and now < victimUntil)
		or (isFinite(thiefUntil) and now < thiefUntil)
end

local function hasLineOfSight(attackerCharacter: Model, targetCharacter: Model, attackerRoot: BasePart, targetRoot: BasePart): boolean
	local direction = targetRoot.Position - attackerRoot.Position
	if direction.Magnitude <= 0.001 then
		return false
	end
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = { attackerCharacter }
	params.IgnoreWater = true
	local result = Workspace:Raycast(attackerRoot.Position, direction, params)
	return result ~= nil and result.Instance:IsDescendantOf(targetCharacter)
end

local function isInsideForwardCone(attackerRoot: BasePart, targetPosition: Vector3, range: number, halfAngleDegrees: number): boolean
	local offset = targetPosition - attackerRoot.Position
	local flatOffset = Vector3.new(offset.X, 0, offset.Z)
	local flatDistance = flatOffset.Magnitude
	if flatDistance > range then
		return false
	end
	if flatDistance <= 0.001 then
		return true
	end
	local look = attackerRoot.CFrame.LookVector
	local flatLook = Vector3.new(look.X, 0, look.Z)
	if flatLook.Magnitude <= 0.001 then
		return false
	end
	local dot = flatLook.Unit:Dot(flatOffset.Unit)
	return dot >= math.cos(math.rad(halfAngleDegrees))
end

local function chooseTarget(
	attacker: Player,
	attackerCharacter: Model,
	attackerRoot: BasePart,
	range: number,
	halfAngle: number,
	now: number
): (Player?, Model?, BasePart?)
	local bestPlayer: Player? = nil
	local bestCharacter: Model? = nil
	local bestRoot: BasePart? = nil
	local bestDistance = math.huge

	for _, candidate in ipairs(playersProvider()) do
		if candidate ~= attacker and not isImmune(candidate, now) and ragdolls[candidate] == nil then
			local character, humanoid, root = getCharacterParts(candidate)
			if character ~= nil and humanoid ~= nil and root ~= nil then
				local position = root.Position
				if isInsideAnyZone(biomeZones, position) and not isSafePosition(position) then
					local distance = (position - attackerRoot.Position).Magnitude
					if distance <= range
						and distance < bestDistance
						and isInsideForwardCone(attackerRoot, position, range, halfAngle)
						and hasLineOfSight(attackerCharacter, character, attackerRoot, root) then
						bestPlayer = candidate
						bestCharacter = character
						bestRoot = root
						bestDistance = distance
					end
				end
			end
		end
	end

	return bestPlayer, bestCharacter, bestRoot
end

local function restoreRagdoll(player: Player, state: RagdollState)
	if ragdolls[player] ~= state then
		return
	end
	ragdolls[player] = nil

	for _, instance in ipairs(state.createdInstances) do
		if instance.Parent ~= nil then
			instance:Destroy()
		end
	end
	for _, savedMotor in ipairs(state.motors) do
		if savedMotor.motor.Parent ~= nil then
			savedMotor.motor.Enabled = savedMotor.enabled
		end
	end

	if state.humanoid.Parent ~= nil then
		state.humanoid.RequiresNeck = state.requiresNeck
		state.humanoid.PlatformStand = state.platformStand
		state.humanoid.AutoRotate = state.autoRotate
		if state.humanoid.Health > 0 then
			state.humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
		end
	end

	for _, part in ipairs(state.parts) do
		if part.Parent ~= nil and not part.Anchored then
			pcall(function()
				part:SetNetworkOwnershipAuto()
			end)
		end
	end
	if player.Parent == Players and player.Character == state.character then
		player:SetAttribute("BatRagdolled", false)
	end
end

local function applyRagdollAndKnockback(
	victim: Player,
	character: Model,
	humanoid: Humanoid,
	root: BasePart,
	attackerRoot: BasePart
): boolean
	if ragdolls[victim] ~= nil then
		return false
	end

	local motors: { MotorState } = {}
	for _, descendant in ipairs(character:GetDescendants()) do
		if descendant:IsA("Motor6D")
			and descendant.Name ~= "RootJoint"
			and descendant.Name ~= "Root"
			and descendant.Part0 ~= nil
			and descendant.Part1 ~= nil then
			table.insert(motors, { motor = descendant, enabled = descendant.Enabled })
		end
	end
	if #motors == 0 then
		return false
	end

	local state: RagdollState = {
		character = character,
		humanoid = humanoid,
		root = root,
		platformStand = humanoid.PlatformStand,
		autoRotate = humanoid.AutoRotate,
		requiresNeck = humanoid.RequiresNeck,
		motors = motors,
		createdInstances = {},
		parts = {},
	}
	ragdolls[victim] = state
	victim:SetAttribute("BatRagdolled", true)

	local setupOk = pcall(function()
		humanoid.RequiresNeck = false
		humanoid.PlatformStand = true
		humanoid.AutoRotate = false

		for index, savedMotor in ipairs(motors) do
			local motor = savedMotor.motor
			if motor.Enabled then
				local attachment0 = Instance.new("Attachment")
				attachment0.Name = "BatRagdollA0_" .. tostring(index)
				attachment0.CFrame = motor.C0
				attachment0.Parent = motor.Part0
				table.insert(state.createdInstances, attachment0)

				local attachment1 = Instance.new("Attachment")
				attachment1.Name = "BatRagdollA1_" .. tostring(index)
				attachment1.CFrame = motor.C1
				attachment1.Parent = motor.Part1
				table.insert(state.createdInstances, attachment1)

				local constraint = Instance.new("BallSocketConstraint")
				constraint.Name = "BatRagdollJoint_" .. tostring(index)
				constraint.Attachment0 = attachment0
				constraint.Attachment1 = attachment1
				constraint.LimitsEnabled = true
				constraint.UpperAngle = 45
				constraint.TwistLimitsEnabled = true
				constraint.TwistLowerAngle = -45
				constraint.TwistUpperAngle = 45
				constraint.Parent = motor.Part0
				table.insert(state.createdInstances, constraint)

				motor.Enabled = false
			end
		end

		humanoid:ChangeState(Enum.HumanoidStateType.Physics)
		for _, descendant in ipairs(character:GetDescendants()) do
			if descendant:IsA("BasePart") then
				table.insert(state.parts, descendant)
				if not descendant.Anchored then
					local canSet = false
					local ownershipOk = pcall(function()
						canSet = descendant:CanSetNetworkOwnership()
					end)
					if ownershipOk and canSet then
						descendant:SetNetworkOwner(nil)
					end
				end
			end
		end

		local away = root.Position - attackerRoot.Position
		local horizontal = Vector3.new(away.X, 0, away.Z)
		if horizontal.Magnitude <= 0.001 then
			local look = attackerRoot.CFrame.LookVector
			horizontal = Vector3.new(look.X, 0, look.Z)
		end
		if horizontal.Magnitude > 0.001 then
			-- 35 studs of initial horizontal velocity over the minimum 1-second ragdoll window.
			-- Collision and ground friction can reduce the actual travel; verify in owner-operated Play.
			local impulse = horizontal.Unit * root.AssemblyMass * Config.Bat.KnockbackDistanceStuds
			root:ApplyImpulse(impulse)
		end
	end)

	if not setupOk then
		restoreRagdoll(victim, state)
		return false
	end

	local duration = math.max(1, Config.Bat.RagdollDurationSeconds)
	task.delay(duration, function()
		restoreRagdoll(victim, state)
	end)
	return true
end

local function processSwing(attacker: any, allowTestPlayer: boolean): (boolean, string, Player?)
	if not allowTestPlayer and (typeof(attacker) ~= "Instance" or not attacker:IsA("Player")) then
		return false, "invalid attacker", nil
	end
	if attacker.Parent ~= Players then
		return false, "attacker has left", nil
	end

	local now = clock()
	if isImmune(attacker, now) then
		return false, "attacker is immune", nil
	end
	if ragdolls[attacker] ~= nil then
		return false, "attacker is ragdolled", nil
	end
	local previousSwing = lastSwingAt[attacker]
	if previousSwing ~= nil and now - previousSwing < Config.Bat.AttackCooldownSeconds then
		return false, "bat is on cooldown", nil
	end

	local range, halfAngle = getCombatGeometry()
	if range == nil or halfAngle == nil then
		return false, "bat attack geometry is not configured", nil
	end

	local attackerCharacter, attackerHumanoid, attackerRoot = getCharacterParts(attacker)
	if attackerCharacter == nil or attackerHumanoid == nil or attackerRoot == nil then
		return false, "attacker character is not alive or ready", nil
	end
	if not hasEquippedBat(attackerCharacter) then
		return false, "bat is not equipped", nil
	end
	if not isInsideAnyZone(biomeZones, attackerRoot.Position) or isSafePosition(attackerRoot.Position) then
		return false, "attacker is outside a valid biome combat area", nil
	end

	local target, targetCharacter, targetRoot = chooseTarget(
		attacker,
		attackerCharacter,
		attackerRoot,
		range,
		halfAngle,
		now
	)
	if target == nil or targetCharacter == nil or targetRoot == nil then
		return false, "no eligible target in range and cone", nil
	end
	local _targetHumanoid = targetCharacter:FindFirstChildOfClass("Humanoid")
	if _targetHumanoid == nil or not _targetHumanoid:IsA("Humanoid") then
		return false, "target character is invalid", nil
	end

	-- Apply the physical response first. If the rig cannot enter/exit ragdoll safely,
	-- do not drop a stump or grant immunity from a partially resolved hit.
	local ragdolled = applyRagdollAndKnockback(target, targetCharacter, _targetHumanoid, targetRoot, attackerRoot)
	if not ragdolled then
		return false, "target ragdoll setup failed", nil
	end

	lastSwingAt[attacker] = now
	local currentVictimImmunity = getAttribute(target, "BatVictimImmuneUntil")
	local victimImmuneUntil = if isFinite(currentVictimImmunity)
		then math.max(currentVictimImmunity, now + Config.Bat.VictimImmunitySeconds)
		else now + Config.Bat.VictimImmunitySeconds
	setAttribute(target, "BatVictimImmuneUntil", victimImmuneUntil)

	-- A valid hit on a non-carrier still ragdolls and grants immunity; only carriers drop a stump.
	dropper(target, "BatHit", targetRoot.Position)
	return true, "hit", target
end

function BatService.init()
	if started then
		return
	end
	started = true

	for _, zone in ipairs(CollectionService:GetTagged(Config.Bat.BiomeCombatZoneTag)) do
		refreshZone(zone, biomeZones)
	end
	for _, zone in ipairs(CollectionService:GetTagged(Config.Bat.LobbySafeZoneTag)) do
		refreshZone(zone, lobbyZones)
	end
	for _, zone in ipairs(CollectionService:GetTagged(Config.Bat.EntranceStripSafeZoneTag)) do
		refreshZone(zone, entranceZones)
	end

	table.insert(connections, CollectionService:GetInstanceAddedSignal(Config.Bat.BiomeCombatZoneTag):Connect(function(instance)
		refreshZone(instance, biomeZones)
	end))
	table.insert(connections, CollectionService:GetInstanceRemovedSignal(Config.Bat.BiomeCombatZoneTag):Connect(function(instance)
		removeZone(instance, biomeZones)
	end))
	table.insert(connections, CollectionService:GetInstanceAddedSignal(Config.Bat.LobbySafeZoneTag):Connect(function(instance)
		refreshZone(instance, lobbyZones)
	end))
	table.insert(connections, CollectionService:GetInstanceRemovedSignal(Config.Bat.LobbySafeZoneTag):Connect(function(instance)
		removeZone(instance, lobbyZones)
	end))
	table.insert(connections, CollectionService:GetInstanceAddedSignal(Config.Bat.EntranceStripSafeZoneTag):Connect(function(instance)
		refreshZone(instance, entranceZones)
	end))
	table.insert(connections, CollectionService:GetInstanceRemovedSignal(Config.Bat.EntranceStripSafeZoneTag):Connect(function(instance)
		removeZone(instance, entranceZones)
	end))

	Net.register("SwingBat", {
		args = {},
		rate = Config.RateLimits.SwingBat,
		handler = function(player: Player)
			processSwing(player, false)
		end,
	})

	table.insert(connections, Players.PlayerRemoving:Connect(function(player)
		lastSwingAt[player] = nil
		local state = ragdolls[player]
		if state ~= nil then
			restoreRagdoll(player, state)
		end
	end))
	table.insert(connections, Players.PlayerAdded:Connect(function(player)
		player.CharacterRemoving:Connect(function()
			local state = ragdolls[player]
			if state ~= nil then
				restoreRagdoll(player, state)
			end
		end)
	end))
	for _, player in ipairs(Players:GetPlayers()) do
		player.CharacterRemoving:Connect(function()
			local state = ragdolls[player]
			if state ~= nil then
				restoreRagdoll(player, state)
			end
		end)
	end
end

function BatService.start()
	-- Attacks are request-driven; no per-frame combat polling.
end

BatService._test = {
	process = function(attacker: any): (boolean, string, Player?)
		return processSwing(attacker, true)
	end,
	setClock = function(provider: () -> number)
		clock = provider
	end,
	setGeometryOverride = function(range: number?, halfAngle: number?)
		rangeOverride = range
		coneOverride = halfAngle
	end,
	setDropper = function(provider: (player: Player, reason: string, position: Vector3?) -> boolean)
		dropper = provider
	end,
	setPlayersProvider = function(provider: () -> { Player })
		playersProvider = provider
	end,
	restoreRagdoll = restoreRagdoll,
	isRagdolled = function(player: any): boolean
		return ragdolls[player] ~= nil
	end,
	reset = function()
		table.clear(lastSwingAt)
		for player, state in pairs(ragdolls) do
			restoreRagdoll(player, state)
		end
		clock = os.clock
		rangeOverride = nil
		coneOverride = nil
		dropper = function(player, reason, position)
			return CarryService.dropForPlayer(player, reason, position)
		end
		playersProvider = function()
			return Players:GetPlayers()
		end
		missingGeometryWarning = false
	end,
	teardown = function()
		for player, state in pairs(ragdolls) do
			restoreRagdoll(player, state)
		end
		for _, connection in ipairs(connections) do
			connection:Disconnect()
		end
		table.clear(connections)
		started = false
	end,
}

return BatService
```


## ServerScriptService.Server.IncomeService (ModuleScript)

```luau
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

local function getSizeMultiplier(sizeName: string): number?
	for _, rows in pairs(Config.Planting.SizeRollsByLuck) do
		for _, entry in ipairs(rows) do
			if entry.name == sizeName then
				return entry.multiplier
			end
		end
	end
	return nil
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
		local totemBonus = 0
		if player ~= nil then
			local ok, provided = pcall(totemBonusProvider, player, plantedRecord, profile)
			if ok and isFinite(provided) and provided >= 0 then
				totemBonus = provided
			end
		end

		local result = IncomeService.calculateTreeIncome(plantedRecord, highestAxeTier, totemBonus)
		if result ~= nil then
			totalRate += result.incomePerSecond
			if type(plantedRecord.id) == "string" then
				perTree[plantedRecord.id] = result.incomePerSecond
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
```


## ServerScriptService.Server.PlantingService (ModuleScript)

```luau
--!strict
-- Server-authoritative free-placement planting.
-- Seed identity moves from profile.specimens into profile.plot.planted without being copied.
-- Tree Models are cloned only from owner/modeler-supplied ServerStorage templates.
-- No UI, growth visuals, models, animations or VFX are authored here.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")
local Workspace = game:GetService("Workspace")
local CollectionService = game:GetService("CollectionService")
local HttpService = game:GetService("HttpService")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(script.Parent.Net)
local Data = require(script.Parent.Data)
local PlotService = require(script.Parent.PlotService)
local IncomeService = require(script.Parent.IncomeService)

local PlantingService = {}

local plantedFolder: Folder? = nil
local plantingBusy: { [Player]: boolean } = {}
local plantedModelsById: { [string]: Model } = {}
local connections: { RBXScriptConnection } = {}
local random = Random.new()
local started = false
local warnedMissingReach = false
local warnedMissingTemplates = false

local dataProvider: (player: any) -> any? = function(player: Player)
	return Data.get(player)
end
local plotProvider = {
	getPlotId = function(player: any)
		return PlotService.getPlotId(player)
	end,
	isOwner = function(player: any, plotId: string)
		return PlotService.isOwner(player, plotId)
	end,
	getPlotModel = function(player: any)
		return PlotService.getPlotModel(player)
	end,
}
local reachOverride: number? = nil
local weatherLuckProvider: (player: any) -> number = function()
	-- WeatherService is not installed in this test-place batch. No weather bonus is assumed.
	return 1
end
local rngProvider: () -> number = function()
	return random:NextNumber(0, 100)
end

local function isFinite(value: any): boolean
	return type(value) == "number"
		and value == value
		and value > -math.huge
		and value < math.huge
end

local function isWhole(value: any, minimum: number, maximum: number): boolean
	return isFinite(value)
		and value % 1 == 0
		and value >= minimum
		and value <= maximum
end

local function getPlotContext(player: any): (string?, Model?)
	local plotId = plotProvider.getPlotId(player)
	if type(plotId) ~= "string" or plotId == "" then
		return nil, nil
	end
	if not plotProvider.isOwner(player, plotId) then
		return nil, nil
	end
	local plotModel = plotProvider.getPlotModel(player)
	if plotModel == nil or not plotModel:IsA("Model") or not plotModel:IsDescendantOf(Workspace) then
		return plotId, nil
	end
	return plotId, plotModel
end

local function getPlantReach(): number?
	if reachOverride ~= nil then
		return if isFinite(reachOverride) and reachOverride > 0 then reachOverride else nil
	end
	local configured = (Config.Planting :: any).PlantReachStuds
	if not isFinite(configured) or configured <= 0 then
		if not warnedMissingReach then
			warnedMissingReach = true
			warn("[PlantingService] PlantSeed is fail-closed: approved Planting.PlantReachStuds is missing from Config")
		end
		return nil
	end
	return configured
end

local function findSpeciesDefinition(speciesName: string): (number?, string?)
	for tier, roster in pairs(Config.Trees.SpeciesByBiome) do
		if type(roster) == "table" then
			for rarity, configuredName in pairs(roster) do
				if configuredName == speciesName then
					return tier, rarity
				end
			end
		end
	end
	return nil, nil
end

local function findRarityDefinition(rarityName: string): any?
	for _, definition in ipairs(Config.Trees.Rarities) do
		if definition.name == rarityName then
			return definition
		end
	end
	return nil
end

local function normalizeMutations(mutations: any): ({ string }?, string?)
	if mutations == nil then
		return {}, nil
	end
	if type(mutations) ~= "table" then
		return nil, "seed mutation data is invalid"
	end

	local result: { string } = {}
	local seen: { [string]: boolean } = {}
	for _, item in ipairs(mutations) do
		local name = if type(item) == "string" then item elseif type(item) == "table" then item.name else nil
		if type(name) ~= "string" or name == "" then
			return nil, "seed mutation record is invalid"
		end
		if name == "Celestial" then
			return nil, "Celestial is reserved for the Colossal event specimen"
		end
		if Config.Mutations.IncomeMultiplierByRarity[name] == nil then
			return nil, "seed contains an unrecognized mutation"
		end
		if not seen[name] then
			seen[name] = true
			table.insert(result, name)
		end
	end
	table.sort(result)
	return result, nil
end

local function getActiveLuckMultiplier(player: any, profile: any): number
	local paidLuck = 1
	local boost = profile.luckBoost
	if type(boost) == "table"
		and isWhole(boost.tier, 0, Config.Data.MaxLuckBoostTier)
		and isFinite(boost.remaining)
		and boost.remaining > 0
		and boost.tier >= 2 then
		paidLuck = 2
	end

	local weatherLuck = weatherLuckProvider(player)
	if not isFinite(weatherLuck) or weatherLuck < 1 then
		weatherLuck = 1
	end

	-- Field 07: weather and paid Luck are alternative sources; only the larger source applies.
	return math.max(paidLuck, weatherLuck)
end

local function rollSize(player: any, profile: any): ({ name: string, multiplier: number }?, string?)
	local luckMultiplier = getActiveLuckMultiplier(player, profile)
	local rows = Config.Planting.SizeRollsByLuck[luckMultiplier]
	if type(rows) ~= "table" then
		return nil, ("no approved size-odds table exists for Luck ×%s"):format(tostring(luckMultiplier))
	end

	local totalWeight = 0
	for _, entry in ipairs(rows) do
		if not isFinite(entry.weight) or entry.weight <= 0
			or not isFinite(entry.multiplier) or entry.multiplier <= 0
			or type(entry.name) ~= "string" then
			return nil, "configured size-roll table is invalid"
		end
		totalWeight += entry.weight
	end
	if math.abs(totalWeight - 100) > 0.000001 then
		return nil, "configured size-roll weights do not total 100"
	end

	local roll = rngProvider()
	if not isFinite(roll) or roll < 0 or roll >= 100 then
		return nil, "server size-roll source returned an invalid value"
	end
	local cumulative = 0
	for _, entry in ipairs(rows) do
		cumulative += entry.weight
		if roll < cumulative then
			return { name = entry.name, multiplier = entry.multiplier }, nil
		end
	end
	return nil, "size roll did not select a configured result"
end

local function findSeedSpecimen(profile: any, seedId: string): (number?, any?)
	if type(profile.specimens) ~= "table" then
		return nil, nil
	end
	for index, specimen in ipairs(profile.specimens) do
		if type(specimen) == "table" and specimen.id == seedId then
			return index, specimen
		end
	end
	return nil, nil
end

local function getTreeTemplate(speciesName: string, biomeTier: number): Model?
	local folder = ServerStorage:FindFirstChild(Config.Planting.TemplateFolderName)
	if folder == nil or not folder:IsA("Folder") then
		if not warnedMissingTemplates then
			warnedMissingTemplates = true
			warn("[PlantingService] planted trees are unavailable: owner-supplied PlantedTreeTemplates folder is missing")
		end
		return nil
	end

	for _, candidate in ipairs(folder:GetChildren()) do
		if candidate:IsA("Model")
			and candidate:GetAttribute("SpeciesName") == speciesName
			and candidate:GetAttribute("BiomeTier") == biomeTier then
			return candidate
		end
	end
	return nil
end

local function getCharacterRoot(player: any): (Model?, Humanoid?, BasePart?)
	local character = player.Character
	if typeof(character) ~= "Instance" or not character:IsA("Model") then
		return nil, nil, nil
	end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local root = character:FindFirstChild("HumanoidRootPart")
	if humanoid == nil or not humanoid:IsA("Humanoid") or humanoid.Health <= 0 then
		return nil, nil, nil
	end
	if root == nil or not root:IsA("BasePart") then
		return nil, nil, nil
	end
	return character, humanoid, root
end

local function pointInsidePlotBounds(plotModel: Model, point: Vector3): boolean
	local boundsCFrame, boundsSize = plotModel:GetBoundingBox()
	local localPoint = boundsCFrame:PointToObjectSpace(point)
	local half = boundsSize * 0.5
	return math.abs(localPoint.X) <= half.X
		and math.abs(localPoint.Z) <= half.Z
end

local function findGround(plotModel: Model, character: Model, requestedPosition: Vector3): RaycastResult?
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = { character }
	params.IgnoreWater = true

	local result = Workspace:Raycast(
		requestedPosition + Vector3.new(0, 12, 0),
		Vector3.new(0, -50, 0),
		params
	)
	if result == nil then
		return nil
	end

	local groundValid = if result.Instance:IsA("BasePart")
		then result.Instance.CanCollide
		else result.Instance == Workspace.Terrain and result.Material ~= Enum.Material.Air
	if not groundValid or not pointInsidePlotBounds(plotModel, result.Position) then
		return nil
	end
	if result.Instance ~= Workspace.Terrain and not result.Instance:IsDescendantOf(plotModel) then
		return nil
	end
	return result
end

local function createPlantedFolder(): Folder
	local existing = Workspace:FindFirstChild("PlantedTrees")
	if existing ~= nil and existing:IsA("Folder") then
		return existing
	end
	local folder = Instance.new("Folder")
	folder.Name = "PlantedTrees"
	folder.Parent = Workspace
	return folder
end

local function treeFootprintInsidePlot(plotModel: Model, boundsCFrame: CFrame, boundsSize: Vector3): boolean
	local plotCFrame, plotSize = plotModel:GetBoundingBox()
	local plotHalfX = plotSize.X * 0.5
	local plotHalfZ = plotSize.Z * 0.5
	local treeHalfX = boundsSize.X * 0.5
	local treeHalfZ = boundsSize.Z * 0.5

	-- Check all four rotated footprint corners, not only the requested center point.
	for _, xSign in ipairs({ -1, 1 }) do
		for _, zSign in ipairs({ -1, 1 }) do
			local worldCorner = boundsCFrame:PointToWorldSpace(Vector3.new(xSign * treeHalfX, 0, zSign * treeHalfZ))
			local localCorner = plotCFrame:PointToObjectSpace(worldCorner)
			if math.abs(localCorner.X) > plotHalfX - 0.05 or math.abs(localCorner.Z) > plotHalfZ - 0.05 then
				return false
			end
		end
	end
	return true
end

local function placeTreeModel(
	model: Model,
	plotModel: Model,
	character: Model?,
	groundPosition: Vector3,
	yawDegrees: number
): (boolean, string?)
	if not isFinite(yawDegrees) then
		return false, "plant rotation is invalid"
	end
	local folder = plantedFolder
	if folder == nil then
		return false, "planted-tree folder is not initialized"
	end

	local pivot = model:GetPivot()
	local boundsCFrame, boundsSize = model:GetBoundingBox()
	local boundsRelativeToPivot = pivot:ToObjectSpace(boundsCFrame)
	local targetBounds = CFrame.new(groundPosition + Vector3.new(0, boundsSize.Y * 0.5, 0))
		* CFrame.Angles(0, math.rad(yawDegrees), 0)
	if not treeFootprintInsidePlot(plotModel, targetBounds, boundsSize) then
		return false, "planting tree footprint extends outside plot bounds"
	end
	local targetPivot = targetBounds * boundsRelativeToPivot:Inverse()
	model:PivotTo(targetPivot)

	for _, descendant in ipairs(model:GetDescendants()) do
		if descendant:IsA("BasePart") then
			descendant.Anchored = true
		end
	end

	local overlapParams = OverlapParams.new()
	overlapParams.FilterType = Enum.RaycastFilterType.Exclude
	-- The plot Model is excluded because its own floor/walls define the planting area.
	-- The PlantedTrees folder is deliberately NOT excluded: existing planted trees are obstructions.
	local ignore: { Instance } = { plotModel, model }
	for _, otherPlayer in ipairs(Players:GetPlayers()) do
		local otherCharacter = otherPlayer.Character
		if otherCharacter ~= nil then
			table.insert(ignore, otherCharacter)
		end
	end
	overlapParams.FilterDescendantsInstances = ignore

	local querySize = Vector3.new(
		math.max(0.1, boundsSize.X - 0.1),
		math.max(0.1, boundsSize.Y - 0.1),
		math.max(0.1, boundsSize.Z - 0.1)
	)
	local overlaps = Workspace:GetPartBoundsInBox(targetBounds, querySize, overlapParams)
	if #overlaps > 0 then
		return false, "planting space is obstructed"
	end

	model.Parent = folder
	return true, nil
end

local function getPlotCapacity(profile: any): number
	local storedExpansion = if type(profile.plot) == "table" then profile.plot.expansion else 0
	-- ProfileSchema still accepts historical levels 9-10 so older saves remain loadable.
	-- D69 clamps their effective gameplay capacity to the new eight-upgrade maximum.
	if not isWhole(storedExpansion, 0, Config.Data.MaxPlotExpansions) then
		storedExpansion = 0
	end
	local expansion = math.min(storedExpansion, Config.Planting.MaxExpansion)
	return Config.Planting.BaseCapacity + expansion * Config.Planting.CapacityPerExpansion
end

local function getPlantedRecordIndex(profile: any, specimenId: string): number?
	for index, record in ipairs(profile.plot.planted) do
		if type(record) == "table" and record.id == specimenId then
			return index
		end
	end
	return nil
end

local function existingPlantedModel(specimenId: string): Model?
	local folder = plantedFolder
	if folder == nil then
		return nil
	end
	for _, descendant in ipairs(folder:GetChildren()) do
		if descendant:IsA("Model") and descendant:GetAttribute("PlantedSpecimenId") == specimenId then
			return descendant
		end
	end
	return nil
end

local function buildPlantedModel(
	seedSpecimen: any,
	plotModel: Model,
	character: Model,
	groundPosition: Vector3,
	yawDegrees: number,
	sizeName: string,
	mutations: { string }
): (Model?, string?)
	local speciesName = seedSpecimen.speciesName
	local biomeTier = seedSpecimen.biomeTier
	if type(speciesName) ~= "string" or not isWhole(biomeTier, 1, #Config.World.Biomes) then
		return nil, "seed species data is invalid"
	end
	local template = getTreeTemplate(speciesName, biomeTier)
	if template == nil then
		return nil, "owner-supplied planted-tree template is missing"
	end

	local clone = template:Clone()
	clone.Name = speciesName .. "_Planted"
	clone:SetAttribute("SpeciesName", speciesName)
	clone:SetAttribute("BiomeTier", biomeTier)
	clone:SetAttribute("Rarity", seedSpecimen.rarity)
	clone:SetAttribute("Size", sizeName)
	clone:SetAttribute("PlantedTree", true)
	clone:SetAttribute("OwnerUserId", nil)

	local placementOk, placementReason = placeTreeModel(clone, plotModel, character, groundPosition, yawDegrees)
	if not placementOk then
		clone:Destroy()
		return nil, placementReason
	end
	return clone, nil
end

local function processPlant(
	player: any,
	seedId: string,
	requestedPosition: Vector3,
	allowTestPlayer: boolean
): (boolean, string, any?)
	if not allowTestPlayer and (typeof(player) ~= "Instance" or not player:IsA("Player")) then
		return false, "invalid sender", nil
	end
	if player.Parent ~= Players then
		return false, "sender has left", nil
	end
	if plantingBusy[player] then
		return false, "plant request already in progress", nil
	end
	if type(seedId) ~= "string" or seedId == "" or #seedId > 100 then
		return false, "invalid seed identity", nil
	end
	if typeof(requestedPosition) ~= "Vector3"
		or not isFinite(requestedPosition.X)
		or not isFinite(requestedPosition.Y)
		or not isFinite(requestedPosition.Z) then
		return false, "invalid planting position", nil
	end

	local plotId, plotModel = getPlotContext(player)
	if plotId == nil or plotModel == nil then
		return false, "player has no uniquely owned plot model", nil
	end

	local profile = dataProvider(player)
	if type(profile) ~= "table"
		or type(profile.seeds) ~= "table"
		or type(profile.specimens) ~= "table"
		or type(profile.plot) ~= "table"
		or type(profile.plot.planted) ~= "table" then
		return false, "profile inventory is not ready", nil
	end

	local seedIndex, seedSpecimen = findSeedSpecimen(profile, seedId)
	if seedIndex == nil or type(seedSpecimen) ~= "table" or seedSpecimen.status ~= "Seed" then
		return false, "seed specimen is not available for planting", nil
	end
	local speciesName = seedSpecimen.speciesName
	if type(speciesName) ~= "string" then
		return false, "seed species is invalid", nil
	end
	local seedCount = profile.seeds[speciesName]
	if not isWhole(seedCount, 1, 1e9) then
		return false, "player does not own this seed", nil
	end

	local biomeTier, catalogueRarity = findSpeciesDefinition(speciesName)
	if biomeTier == nil or catalogueRarity == nil then
		return false, "seed species is not in the approved tree catalogue", nil
	end
	if seedSpecimen.biomeTier ~= biomeTier or seedSpecimen.rarity ~= catalogueRarity then
		return false, "seed metadata does not match the approved species catalogue", nil
	end
	if findRarityDefinition(catalogueRarity) == nil then
		return false, "seed rarity is invalid", nil
	end

	if getPlantedRecordIndex(profile, seedId) ~= nil then
		return false, "specimen is already planted", nil
	end
	if #profile.plot.planted >= getPlotCapacity(profile) then
		return false, "plot is at planted-tree capacity", nil
	end

	local reach = getPlantReach()
	if reach == nil then
		return false, "planting reach is not configured", nil
	end
	local character, _humanoid, root = getCharacterRoot(player)
	if character == nil or root == nil then
		return false, "character is not alive or ready", nil
	end
	if (root.Position - requestedPosition).Magnitude > reach then
		return false, "planting position is outside valid reach", nil
	end
	local ground = findGround(plotModel, character, requestedPosition)
	if ground == nil then
		return false, "position is not clear valid ground inside the owned plot", nil
	end

	local mutations, mutationError = normalizeMutations(seedSpecimen.mutations)
	if mutations == nil then
		return false, mutationError or "seed mutation data is invalid", nil
	end
	local size, sizeError = rollSize(player, profile)
	if size == nil then
		return false, sizeError or "size roll could not be completed", nil
	end

	local plantedModel, modelError = buildPlantedModel(
		seedSpecimen,
		plotModel,
		character,
		ground.Position,
		root.Orientation.Y,
		size.name,
		mutations
	)
	if plantedModel == nil then
		return false, modelError or "planted tree model could not be prepared", nil
	end

	plantingBusy[player] = true
	-- Credit passive income under the old plot state before consuming/adding the seed.
	IncomeService.creditNow(player)

	local plantedRecord = {
		id = seedId,
		speciesName = speciesName,
		rarity = catalogueRarity,
		biomeTier = biomeTier,
		size = size.name,
		sizeMultiplier = size.multiplier,
		mutations = mutations,
		position = {
			x = ground.Position.X,
			y = ground.Position.Y,
			z = ground.Position.Z,
		},
		yawDegrees = root.Orientation.Y,
		plantedAt = os.time(),
		plotId = plotId,
	}

	-- No yield occurs between inventory validation and this atomic profile transition.
	local originalSeedCount = seedCount
	table.remove(profile.specimens, seedIndex)
	profile.seeds[speciesName] = if originalSeedCount == 1 then nil else originalSeedCount - 1
	table.insert(profile.plot.planted, plantedRecord)
	plantedModel:SetAttribute("PlantedSpecimenId", seedId)
	plantedModel:SetAttribute("OwnerUserId", if typeof(player) == "Instance" and player:IsA("Player") then player.UserId else nil)
	plantedModel:SetAttribute("PlotId", plotId)
	plantedModelsById[seedId] = plantedModel
	plantingBusy[player] = nil

	local incomeRate = IncomeService.recompute(player)
	plantedModel:SetAttribute("IncomePerSecond", incomeRate)
	return true, "planted", plantedRecord
end

local function restoreOne(player: Player, profile: any, record: any)
	if type(record) ~= "table" or type(record.id) ~= "string" or existingPlantedModel(record.id) ~= nil then
		return
	end
	local plotId, plotModel = getPlotContext(player)
	if plotId == nil or plotModel == nil or record.plotId ~= plotId then
		return
	end
	if type(record.position) ~= "table"
		or not isFinite(record.position.x)
		or not isFinite(record.position.y)
		or not isFinite(record.position.z)
		or not isFinite(record.yawDegrees) then
		warn("[PlantingService] persisted planted record has invalid placement data; keeping profile record")
		return
	end

	local position = Vector3.new(record.position.x, record.position.y, record.position.z)
	if not pointInsidePlotBounds(plotModel, position) then
		warn("[PlantingService] persisted planted tree is outside the current plot bounds; keeping profile record")
		return
	end

	local template = getTreeTemplate(record.speciesName, record.biomeTier)
	if template == nil then
		return
	end
	local clone = template:Clone()
	clone.Name = tostring(record.speciesName) .. "_Planted"
	clone:SetAttribute("SpeciesName", record.speciesName)
	clone:SetAttribute("BiomeTier", record.biomeTier)
	clone:SetAttribute("Rarity", record.rarity)
	clone:SetAttribute("Size", record.size)
	clone:SetAttribute("PlantedTree", true)
	clone:SetAttribute("PlantedSpecimenId", record.id)
	clone:SetAttribute("OwnerUserId", player.UserId)
	clone:SetAttribute("PlotId", plotId)

	local ok, reason = placeTreeModel(clone, plotModel, nil, position, record.yawDegrees)
	if not ok then
		clone:Destroy()
		warn("[PlantingService] could not restore planted tree model: " .. tostring(reason))
		return
	end
	plantedModelsById[record.id] = clone
end

local function restorePlayer(player: Player)
	local profile = dataProvider(player)
	if profile == nil then
		profile = Data.waitFor(player)
	end
	if player.Parent ~= Players or type(profile) ~= "table"
		or type(profile.plot) ~= "table"
		or type(profile.plot.planted) ~= "table" then
		return
	end
	for _, record in ipairs(profile.plot.planted) do
		restoreOne(player, profile, record)
	end
	IncomeService.recompute(player)
end

local function retryRestoreAll()
	for _, player in ipairs(Players:GetPlayers()) do
		task.defer(restorePlayer, player)
	end
end

local function onWorldDescendantAdded(instance: Instance)
	if instance:IsA("Model") and table.find(Config.World.PlotIds, instance.Name) ~= nil then
		task.defer(retryRestoreAll)
	end
end

function PlantingService.init()
	if started then
		return
	end
	started = true
	plantedFolder = createPlantedFolder()

	table.insert(connections, Workspace.DescendantAdded:Connect(onWorldDescendantAdded))
	table.insert(connections, Players.PlayerAdded:Connect(function(player)
		task.spawn(restorePlayer, player)
	end))
	table.insert(connections, Players.PlayerRemoving:Connect(function(player)
		plantingBusy[player] = nil
	end))

	Net.register("PlantSeed", {
		args = { Net.t.string(100), Net.t.vector3 },
		rate = Config.RateLimits.PlantSeed,
		handler = function(player: Player, seedId: string, position: Vector3)
			processPlant(player, seedId, position, false)
		end,
	})

	for _, player in ipairs(Players:GetPlayers()) do
		task.spawn(restorePlayer, player)
	end
end

function PlantingService.start()
	-- Planting is request-driven; persisted records restore after player profile and plot are ready.
end

PlantingService._test = {
	process = function(player: any, seedId: string, position: Vector3): (boolean, string, any?)
		return processPlant(player, seedId, position, true)
	end,
	rollSize = rollSize,
	normalizeMutations = normalizeMutations,
	setDataProvider = function(provider: (player: any) -> any?)
		dataProvider = provider
	end,
	setPlotProvider = function(provider: any?)
		if provider == nil then
			plotProvider = {
				getPlotId = function(player: any)
					return PlotService.getPlotId(player)
				end,
				isOwner = function(player: any, plotId: string)
					return PlotService.isOwner(player, plotId)
				end,
				getPlotModel = function(player: any)
					return PlotService.getPlotModel(player)
				end,
			}
		else
			plotProvider = provider
		end
	end,
	setReachOverride = function(value: number?)
		reachOverride = value
	end,
	setWeatherLuckProvider = function(provider: (player: any) -> number)
		weatherLuckProvider = provider
	end,
	setRngProvider = function(provider: () -> number)
		rngProvider = provider
	end,
	getPlotCapacity = getPlotCapacity,
	reset = function()
		table.clear(plantingBusy)
		table.clear(plantedModelsById)
		reachOverride = nil
		weatherLuckProvider = function()
			return 1
		end
		rngProvider = function()
			return random:NextNumber(0, 100)
		end
		dataProvider = function(player: Player)
			return Data.get(player)
		end
		plotProvider = {
			getPlotId = function(player: any)
				return PlotService.getPlotId(player)
			end,
			isOwner = function(player: any, plotId: string)
				return PlotService.isOwner(player, plotId)
			end,
			getPlotModel = function(player: any)
				return PlotService.getPlotModel(player)
			end,
		}
		warnedMissingReach = false
		warnedMissingTemplates = false
	end,
	teardown = function()
		for _, connection in ipairs(connections) do
			connection:Disconnect()
		end
		table.clear(connections)
		started = false
	end,
}

return PlantingService
```
