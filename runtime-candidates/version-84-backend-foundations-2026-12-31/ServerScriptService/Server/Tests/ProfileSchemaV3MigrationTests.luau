--!strict
-- MOCK tests for the additive v2 -> v3 profile migration.
-- Tests only cloned tables; no profile, DataStore, or player record is opened.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Config = require(ReplicatedStorage.Shared.Config)
local ProfileSchema = require(script.Parent.Parent.ProfileSchema)

local function cloneValue(value: any): any
	if type(value) ~= "table" then return value end
	local copy = {}
	for key, child in pairs(value) do copy[key] = cloneValue(child) end
	return copy
end

local function sameLegacyTree(a: any, b: any): boolean
	return a.id == b.id
		and a.speciesName == b.speciesName
		and a.rarity == b.rarity
		and a.biomeTier == b.biomeTier
		and a.size == b.size
		and a.sizeMultiplier == b.sizeMultiplier
		and a.plantedAt == b.plantedAt
		and a.plotId == b.plotId
		and a.sourceTreeId == b.sourceTreeId
		and a.initialAwardUserId == b.initialAwardUserId
		and a.lastHolderUserId == b.lastHolderUserId
		and a.mutations[1] == b.mutations[1]
end

return function(TestKit: any)
	TestKit.module("ProfileSchemaV3Migration")

	local legacy = ProfileSchema.newTemplate()
	legacy.version = 2
	legacy.wateringPot = nil
	local planted = {
		id = "legacy-planted-001",
		speciesName = "Moss Oak",
		rarity = "Common",
		biomeTier = 1,
		size = "Medium",
		sizeMultiplier = 1.5,
		mutations = { "Windborne" },
		position = { x = 4, y = 2, z = -6 },
		yawDegrees = 90,
		plantedAt = 1700000000,
		plotId = "Plot_01",
		sourceTreeId = "tree-original-001",
		initialAwardUserId = 101,
		lastHolderUserId = 202,
		qualifyingReturnerUserId = 202,
	}
	legacy.plot.planted = { planted }
	local before = cloneValue(planted)

	ProfileSchema.migrate(legacy)
	local migrated = legacy.plot.planted[1]
	TestKit.check(
		"MOCK",
		"v2 planted records migrate to Growing instead of being reset or rerolled",
		legacy.version == 3
			and legacy.wateringPot == true
			and migrated.Stage == "Growing"
			and migrated.GrowingStartedAtUnix == planted.plantedAt
	)
	TestKit.check(
		"MOCK",
		"migration preserves legacy size, multiplier, mutations, identity and provenance",
		sameLegacyTree(migrated, before)
			and migrated.GrowingStartedAtUnix == before.plantedAt
			and migrated.qualifyingReturnerUserId == 202
	)

	local afterFirst = cloneValue(legacy)
	ProfileSchema.migrate(legacy)
	TestKit.check(
		"MOCK",
		"running the migration again is idempotent",
		legacy.version == 3
			and legacy.plot.planted[1].Stage == afterFirst.plot.planted[1].Stage
			and legacy.plot.planted[1].size == afterFirst.plot.planted[1].size
			and legacy.plot.planted[1].GrowingStartedAtUnix == afterFirst.plot.planted[1].GrowingStartedAtUnix
	)

	local newer = ProfileSchema.newTemplate()
	newer.version = Config.Data.ProfileVersion + 1
	local newerOk = pcall(ProfileSchema.migrate, newer)
	TestKit.check("MOCK", "newer profile schemas are refused", not newerOk)

	local invalid = ProfileSchema.newTemplate()
	invalid.version = 2
	invalid.wateringPot = nil
	invalid.plot.planted = {
		{
			id = "bad-old-record",
			speciesName = "Moss Oak",
			rarity = "Common",
			biomeTier = 1,
			size = "ImpossibleSize",
			sizeMultiplier = 99,
			mutations = {},
			plantedAt = 1700000000,
			plotId = "Plot_01",
		},
	}
	local invalidBefore = cloneValue(invalid)
	local invalidOk = pcall(ProfileSchema.migrate, invalid)
	TestKit.check(
		"MOCK",
		"invalid historical records are rejected without partially mutating the source profile",
		not invalidOk
			and invalid.version == invalidBefore.version
			and invalid.wateringPot == invalidBefore.wateringPot
			and invalid.plot.planted[1].Stage == invalidBefore.plot.planted[1].Stage
			and invalid.plot.planted[1].size == invalidBefore.plot.planted[1].size
	)
end