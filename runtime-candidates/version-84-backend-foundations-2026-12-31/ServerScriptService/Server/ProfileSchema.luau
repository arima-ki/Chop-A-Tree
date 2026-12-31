--!strict
-- Profile schema v3: additive v1 -> v2 -> v3 migrations. Pure functions: no services, no yielding.
-- Rule: bad or ambiguous data is rejected. A value that exists is never replaced with a default. The only
-- defaults are introduced only by the ordered migration that owns them.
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
		wateringPot = true, -- Exactly one permanent entitlement; Tool cloning waits for the owner-supplied Tool asset.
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

local function checkProvenance(record: any, field: string)
	for _, name in ipairs({ "initialAwardUserId", "lastHolderUserId", "stolenFromUserId", "qualifyingReturnerUserId" }) do
		local userId = record[name]
		if userId ~= nil and not isWhole(userId, 1, math.huge) then
			invalid(field .. "." .. name)
		end
	end
	if record.sourceTreeId ~= nil and not isId(record.sourceTreeId) then
		invalid(field .. ".sourceTreeId")
	end
	if record.obtainedAt ~= nil and not isNumber(record.obtainedAt, 0, math.huge) then
		invalid(field .. ".obtainedAt")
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
		for _, record in pairs(value) do checkProvenance(record, "specimens") end
	end,
	plot = function(value)
		expectTable(value, "plot")
		if not isWhole(value.expansion, 0, Config.Data.MaxPlotExpansions) then
			invalid("plot.expansion")
		end
		checkRecords(value.planted, "plot.planted")
		for _, record in pairs(value.planted) do checkProvenance(record, "plot.planted") end
		for _, record in ipairs(value.planted) do
			if record.Stage ~= "PrePlanted" and record.Stage ~= "Watering" and record.Stage ~= "Growing" then
				invalid("plot.planted.Stage")
			end
			if record.Stage == "PrePlanted" or record.Stage == "Watering" then
				expectTable(record.SeedLuck, "plot.planted.SeedLuck")
				if not isNumber(record.SeedLuck.OnlineSeconds, 0, 32400) then
					invalid("plot.planted.SeedLuck.OnlineSeconds")
				end
				if not isWhole(record.SeedLuck.OfflineSecondsCredited, 0, 28800) then
					invalid("plot.planted.SeedLuck.OfflineSecondsCredited")
				end
				if not isWhole(record.SeedLuck.LastCheckpointAtUnix, 0, math.huge) then
					invalid("plot.planted.SeedLuck.LastCheckpointAtUnix")
				end
			end
			if record.Stage == "PrePlanted" then
				if record.size ~= nil or record.sizeMultiplier ~= nil or record.Watering ~= nil then
					invalid("plot.planted.PrePlanted (size must not be rolled before watering)")
				end
			elseif record.Stage == "Watering" then
				if record.size ~= nil or record.sizeMultiplier ~= nil or record.GrowingStartedAtUnix ~= nil or record.GrowingCommitPending ~= nil then
					invalid("plot.planted.Watering (size/growth cannot precede Growing save)")
				end
				expectTable(record.Watering, "plot.planted.Watering")
				if not isWhole(record.Watering.AcceptedAtUnix, 0, math.huge)
					or not isNumber(record.Watering.LockedLuckValue, 1, math.huge)
					or type(record.Watering.LockedLuckSource) ~= "string"
					or record.Watering.LockedLuckSource == ""
					or #record.Watering.LockedLuckSource > 40
					or (record.Watering.RolledSize ~= "Small" and record.Watering.RolledSize ~= "Medium"
						and record.Watering.RolledSize ~= "Large" and record.Watering.RolledSize ~= "Gigantic") then
					invalid("plot.planted.Watering")
				end
			else
				if not isWhole(record.GrowingStartedAtUnix, 0, math.huge) then
					invalid("plot.planted.GrowingStartedAtUnix")
				end
				if record.GrowingCommitPending ~= nil and record.GrowingCommitPending ~= true then
					invalid("plot.planted.GrowingCommitPending")
				end
				local expectedMultiplier = ({ Small = 1, Medium = 1.5, Large = 2.5, Gigantic = 5 })[record.size]
				if expectedMultiplier == nil or record.sizeMultiplier ~= expectedMultiplier then
					invalid("plot.planted.Growing (invalid committed size)")
				end
				if record.Watering ~= nil then
					expectTable(record.Watering, "plot.planted.Watering")
					if not isWhole(record.Watering.AcceptedAtUnix, 0, math.huge)
						or not isNumber(record.Watering.LockedLuckValue, 1, math.huge)
						or type(record.Watering.LockedLuckSource) ~= "string"
						or record.Watering.LockedLuckSource == ""
						or #record.Watering.LockedLuckSource > 40
						or record.Watering.RolledSize ~= record.size then
						invalid("plot.planted.Growing.Watering")
					end
				end
			end
		end
		expectTable(value.totems, "plot.totems")
	end,
	wateringPot = function(value)
		if value ~= true then invalid("wateringPot (permanent entitlement missing)") end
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

-- Every required field in a v3 save. Future additions belong in a new ordered migration.
-- "encyclopedia" exists only in converted v1 saves.
local REQUIRED_V3 = {
	"coins", "lastCreditedAt", "axeTier", "ownedAxes", "speedLevel", "speedBoost", "luckBoost",
	"purchases", "pendingPurchases", "stumps", "seeds", "specimens", "plot", "treeIndex", "petIndex",
	"goals", "season", "queue", "onboarding", "stats", "wateringPot",
}

-- Checks a current-version profile without changing it. Unknown extra fields are left alone.
function ProfileSchema.validate(data: any)
	expectTable(data, "profile")
	validateSerializable(data, "profile", {}, 1)
	for _, field in ipairs(REQUIRED_V3) do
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
		if field ~= "version" and field ~= "ownedAxes" and field ~= "speedLevel" and field ~= "wateringPot" then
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

-- v2 -> v3 maps legacy planted records to Growing. Their existing size, identity,
-- mutations, placement and provenance remain intact; no old tree is rerolled or demoted.
migrations[2] = function(data: any)
	local patch: { [string]: any } = {}
	if data.wateringPot == nil then patch.wateringPot = true end
	expectTable(data.plot, "plot")
	expectTable(data.plot.planted, "plot.planted")
	local nextPlot = table.clone(data.plot)
	local nextPlanted = table.clone(data.plot.planted)
	local changed = false
	for index, existing in ipairs(data.plot.planted) do
		expectTable(existing, "plot.planted")
		local record = table.clone(existing)
		if record.Stage == nil then
			record.Stage = "Growing"
			if record.GrowingStartedAtUnix == nil then
				record.GrowingStartedAtUnix = if isWhole(record.plantedAt, 0, math.huge) then record.plantedAt else 0
			end
			changed = true
		elseif record.Stage == "Growing" then
			if record.GrowingStartedAtUnix == nil then
				record.GrowingStartedAtUnix = if isWhole(record.plantedAt, 0, math.huge) then record.plantedAt else 0
				changed = true
			end
		elseif record.Stage == "PrePlanted" or record.Stage == "Watering" then
			if record.SeedLuck == nil then
				record.SeedLuck = {
					OnlineSeconds = 0,
					OfflineSecondsCredited = 0,
					LastCheckpointAtUnix = if isWhole(record.plantedAt, 0, math.huge) then record.plantedAt else 0,
				}
				changed = true
			else
				local defaults = {
					OnlineSeconds = 0,
					OfflineSecondsCredited = 0,
					LastCheckpointAtUnix = if isWhole(record.plantedAt, 0, math.huge) then record.plantedAt else 0,
				}
				local merged = withMissing(record.SeedLuck, defaults)
				if merged ~= record.SeedLuck then record.SeedLuck = merged; changed = true end
			end
		end
		nextPlanted[index] = record
	end
	if changed then nextPlot.planted = nextPlanted; patch.plot = nextPlot end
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