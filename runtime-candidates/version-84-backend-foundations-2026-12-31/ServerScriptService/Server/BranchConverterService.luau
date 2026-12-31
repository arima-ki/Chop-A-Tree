--!strict
-- One-specimen Branch conversion primitive.
-- No RemoteEvent, machine model, queue, or batch behavior is enabled until the owner/modeler supplies the converter adapter.
-- The delivered specimen keeps its original id and provenance; only status and inventory counts move.
local Players = game:GetService("Players")
local Config = require(game:GetService("ReplicatedStorage").Shared.Config)
local Data = require(script.Parent.Data)

local BranchConverterService = {}

local busy: { [Player]: boolean } = {}
local started = false

local dataProvider: (player: any) -> any? = function(player: Player)
	return Data.get(player)
end

local saveProvider: (player: any, check: (saved: any) -> boolean) -> boolean =
	function(player: Player, check)
		return Data.saveConfirmed(player, check, Config.Data.SaveConfirmTimeoutSeconds)
	end

-- Fail closed until a future server-side adapter proves the player is using their own plot's converter.
local converterValidator: (player: any) -> boolean = function()
	return false
end

local waitProvider: (seconds: number) -> () = function(seconds: number)
	task.wait(seconds)
end

local function finite(value: any): boolean
	return type(value) == "number" and value == value and value > -math.huge and value < math.huge
end

local function whole(value: any): boolean
	return finite(value) and value >= 0 and value % 1 == 0
end

local function findSpecimen(profile: any, id: string): any?
	if type(profile) ~= "table" or type(profile.specimens) ~= "table" then
		return nil
	end
	for _, specimen in ipairs(profile.specimens) do
		if type(specimen) == "table" and specimen.id == id then
			return specimen
		end
	end
	return nil
end

local function inventoryCounts(profile: any, speciesName: string): (number?, number?)
	if type(profile.stumps) ~= "table" or type(profile.seeds) ~= "table" then
		return nil, nil
	end
	local stumpCount = profile.stumps[speciesName] or 0
	local seedCount = profile.seeds[speciesName] or 0
	if not whole(stumpCount) or not whole(seedCount) then
		return nil, nil
	end
	return stumpCount, seedCount
end

local function sameProvenance(saved: any, expected: any): boolean
	for _, field in ipairs({
		"id", "speciesName", "rarity", "biomeTier", "sourceTreeId", "obtainedAt",
		"initialAwardUserId", "lastHolderUserId", "stolenFromUserId", "qualifyingReturnerUserId",
	}) do
		if saved[field] ~= expected[field] then
			return false
		end
	end
	return true
end

local function saveMatches(
	savedProfile: any,
	expected: any,
	expectedStumps: number,
	expectedSeeds: number
): boolean
	if type(savedProfile) ~= "table"
		or type(savedProfile.stumps) ~= "table"
		or type(savedProfile.seeds) ~= "table" then
		return false
	end
	local savedRecord = findSpecimen(savedProfile, expected.id)
	if savedRecord == nil or savedRecord.status ~= "Seed" or not sameProvenance(savedRecord, expected) then
		return false
	end
	return (savedProfile.stumps[expected.speciesName] or 0) == expectedStumps
		and (savedProfile.seeds[expected.speciesName] or 0) == expectedSeeds
end

local function confirmConverted(
	player: Player,
	profile: any,
	record: any,
	stumpCount: number,
	seedCount: number
): (boolean, string)
	if record.status ~= "Seed" then
		return false, "specimen is not in the converted state"
	end
	local expected = table.clone(record)
	local ok, confirmed = pcall(saveProvider, player, function(saved: any)
		return saveMatches(saved, expected, stumpCount, seedCount)
	end)
	if ok and confirmed == true then
		return true, "already converted"
	end
	-- Never increment counts or create a second specimen on an ambiguous save.
	-- A retry confirms this same in-memory transition if it has since reached storage.
	return false, "conversion is pending save confirmation"
end

function BranchConverterService.convertOne(
	player: any,
	specimenId: string,
	allowTestPlayer: boolean?
): (boolean, string)
	if not allowTestPlayer and (typeof(player) ~= "Instance" or not player:IsA("Player")) then
		return false, "invalid sender"
	end
	if player.Parent ~= Players then
		return false, "player has left"
	end
	if type(specimenId) ~= "string" or specimenId == "" or #specimenId > 100 then
		return false, "invalid specimen identity"
	end
	if busy[player] then
		return false, "another conversion is already processing"
	end

	local profile = dataProvider(player)
	if type(profile) ~= "table" or type(profile.specimens) ~= "table"
		or type(profile.stumps) ~= "table" or type(profile.seeds) ~= "table" then
		return false, "profile inventory is not ready"
	end

	local record = findSpecimen(profile, specimenId)
	if record == nil then
		return false, "specimen is not in inventory"
	end
	local speciesName = record.speciesName
	if type(speciesName) ~= "string" or speciesName == "" then
		return false, "specimen species is invalid"
	end

	local stumpCount, seedCount = inventoryCounts(profile, speciesName)
	if stumpCount == nil or seedCount == nil then
		return false, "inventory counts are invalid"
	end

	-- Idempotent recovery path: a previous call already moved the specimen in memory.
	if record.status == "Seed" then
		if seedCount < 1 then
			return false, "converted specimen has no matching Branch inventory"
		end
		busy[player] = true
		local ok, confirmed, message = pcall(confirmConverted, player, profile, record, stumpCount, seedCount)
		busy[player] = nil
		if not ok then
			warn("[BranchConverterService] retry confirmation failed: " .. tostring(confirmed))
			return false, "conversion remains pending"
		end
		return confirmed, message
	end
	if record.status ~= "Stored" then
		return false, "specimen is not a delivered stump"
	end
	if stumpCount < 1 then
		return false, "delivered stump count does not match the specimen"
	end

	local valid, canUseConverter = pcall(converterValidator, player)
	if not valid or canUseConverter ~= true then
		return false, "owned Branch Converter is not available"
	end

	busy[player] = true
	local ok, converted, message = pcall(function()
		waitProvider(Config.BranchConverter.ConversionDurationSeconds)
		if player.Parent ~= Players or dataProvider(player) ~= profile then
			return false, "player profile is no longer active"
		end
		local stillValid, stillAtConverter = pcall(converterValidator, player)
		if not stillValid or stillAtConverter ~= true then
			return false, "Branch Converter validation was lost"
		end

		local current = findSpecimen(profile, specimenId)
		if current ~= record or current.status ~= "Stored" then
			return false, "specimen changed during conversion"
		end
		local currentStumps, currentSeeds = inventoryCounts(profile, speciesName)
		if currentStumps == nil or currentSeeds == nil or currentStumps < 1 then
			return false, "inventory changed during conversion"
		end
		local nextSeeds = currentSeeds + 1
		if not whole(nextSeeds) or nextSeeds <= currentSeeds then
			return false, "Branch inventory count cannot be represented safely"
		end

		-- One identity moves from Stored to Seed. Provenance fields are left untouched.
		current.status = "Seed"
		profile.stumps[speciesName] = if currentStumps == 1 then nil else currentStumps - 1
		profile.seeds[speciesName] = nextSeeds

		local expected = table.clone(current)
		local expectedStumps = currentStumps - 1
		local saveOk, saved = pcall(saveProvider, player, function(snapshot: any)
			return saveMatches(snapshot, expected, expectedStumps, nextSeeds)
		end)
		if saveOk and saved == true then
			return true, "converted"
		end
		-- Result may be unknown. Keep the single locked transition in memory;
		-- retries confirm it and never grant another Branch.
		return false, "conversion is pending save confirmation"
	end)
	busy[player] = nil

	if not ok then
		warn("[BranchConverterService] conversion failed safely: " .. tostring(converted))
		return false, "conversion failed safely"
	end
	return converted == true, tostring(message)
end

function BranchConverterService.init()
	started = true
end

function BranchConverterService.start()
	-- Interaction, proximity, remote, and any future queue are intentionally not registered here.
end

BranchConverterService._test = {
	convertOne = function(player: any, id: string)
		return BranchConverterService.convertOne(player, id, true)
	end,
	setDataProvider = function(provider: (player: any) -> any?)
		dataProvider = provider
	end,
	setSaveProvider = function(provider: (player: any, check: (saved: any) -> boolean) -> boolean)
		saveProvider = provider
	end,
	setConverterValidator = function(provider: (player: any) -> boolean)
		converterValidator = provider
	end,
	setWaitProvider = function(provider: (seconds: number) -> ())
		waitProvider = provider
	end,
	getConversionDurationSeconds = function(): number
		return Config.BranchConverter.ConversionDurationSeconds
	end,
	reset = function()
		table.clear(busy)
		dataProvider = function(player: Player) return Data.get(player) end
		saveProvider = function(player: Player, check)
			return Data.saveConfirmed(player, check, Config.Data.SaveConfirmTimeoutSeconds)
		end
		converterValidator = function() return false end
		waitProvider = function(seconds: number) task.wait(seconds) end
		started = false
	end,
}

return BranchConverterService