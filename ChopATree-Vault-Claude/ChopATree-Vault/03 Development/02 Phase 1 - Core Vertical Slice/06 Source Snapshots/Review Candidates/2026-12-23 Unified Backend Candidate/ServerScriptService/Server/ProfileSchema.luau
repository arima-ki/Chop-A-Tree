--!strict
-- Profile schema v2: template, validation and the v1 -> v2 migration. Pure functions: no services, no yielding.
-- Rule: bad or ambiguous data is rejected. Nothing is ever "repaired" by replacing it with a default.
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
		plot = { expansion = 0, planted = {}, totems = {}, pedestals = {} },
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
	if boost.tier ~= nil and not isWhole(boost.tier, 0, maxTier) then
		invalid(field .. ".tier")
	end
	if boost.remaining ~= nil and not isNumber(boost.remaining, 0, math.huge) then
		invalid(field .. ".remaining")
	end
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
		if value.expansion ~= nil and not isWhole(value.expansion, 0, Config.Data.MaxPlotExpansions) then
			invalid("plot.expansion")
		end
		if value.planted ~= nil then checkRecords(value.planted, "plot.planted") end
		if value.totems ~= nil then expectTable(value.totems, "plot.totems") end
		if value.pedestals ~= nil then expectTable(value.pedestals, "plot.pedestals") end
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
		if value.id ~= nil and not isWhole(value.id, 0, math.huge) then invalid("season.id") end
		if value.points ~= nil and not isNumber(value.points, 0, math.huge) then invalid("season.points") end
	end,
	queue = function(value)
		expectTable(value, "queue")
	end,
	onboarding = function(value)
		expectTable(value, "onboarding")
		if value.done ~= nil then expectTable(value.done, "onboarding.done") end
	end,
	stats = function(value)
		expectTable(value, "stats")
	end,
}

-- A saved v2 profile must still have everything a player would miss. Other fields may be added by Reconcile.
local REQUIRED_V2 = {
	"coins", "axeTier", "ownedAxes", "speedLevel", "purchases", "stumps", "seeds", "specimens", "plot", "treeIndex",
}

-- Checks a current-version profile without changing it. Unknown extra fields are left alone.
function ProfileSchema.validate(data: any)
	expectTable(data, "profile")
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

-- v1 stored two upgrade tracks: stationTier 1-5 (tier 1 free, so 4 upgrades) and runMultiplierLevel 0-8.
-- Their 12 upgrade steps map onto the 6 new levels: two old steps make one level, rounded up so that
-- anyone who bought something keeps something. Both old fields stay in the profile.
function ProfileSchema.convertSpeedLevel(stationTier: number, runMultiplierLevel: number): number
	local legacy = Config.Data.Legacy
	local oldSteps = (stationTier - 1) + runMultiplierLevel
	local oldMaxSteps = (legacy.MaxStationTier - 1) + legacy.MaxRunMultiplierLevel
	return math.ceil(oldSteps * Config.Data.MaxSpeedLevel / oldMaxSteps)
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

	local template = ProfileSchema.newTemplate()
	local patch: { [string]: any } = {}
	for _, field in ipairs({ "purchases", "stumps", "seeds", "specimens", "plot", "treeIndex", "petIndex" }) do
		if data[field] == nil then
			patch[field] = template[field]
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
