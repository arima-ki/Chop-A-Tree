--!strict
-- MOCK tests for the one-specimen Branch conversion transaction.
-- Uses fake profiles only. No DataStore, client, machine model, or real player.
local Players = game:GetService("Players")
local BranchConverterService = require(script.Parent.Parent.BranchConverterService)

local function cloneValue(value: any, seen: { [any]: any }?): any
	if type(value) ~= "table" then return value end
	seen = seen or {}
	if seen[value] ~= nil then return seen[value] end
	local copy = {}
	seen[value] = copy
	for key, child in pairs(value) do
		copy[cloneValue(key, seen)] = cloneValue(child, seen)
	end
	return copy
end

local function makeProfile(id: string): any
	return {
		stumps = { ["Moss Oak"] = 1 },
		seeds = {},
		specimens = {
			{
				id = id,
				status = "Stored",
				speciesName = "Moss Oak",
				rarity = "Common",
				biomeTier = 1,
				sourceTreeId = "source-tree-1",
				obtainedAt = 100,
				initialAwardUserId = 101,
				lastHolderUserId = 202,
				stolenFromUserId = 101,
				qualifyingReturnerUserId = 202,
			},
		},
	}
end

return function(TestKit: any)
	TestKit.module("BranchConverter")
	BranchConverterService._test.reset()

	local player = { Name = "BranchConverterTest", UserId = 202, Parent = Players }
	local profile = makeProfile("specimen-branch-1")
	local waits = 0
	local waitDuration = 0
	local saves = 0

	BranchConverterService._test.setDataProvider(function(candidate)
		return if candidate == player then profile else nil
	end)
	BranchConverterService._test.setConverterValidator(function(candidate)
		return candidate == player
	end)
	BranchConverterService._test.setWaitProvider(function(seconds: number)
		waits += 1
		waitDuration = seconds
	end)
	BranchConverterService._test.setSaveProvider(function(candidate, check)
		saves += 1
		return candidate == player and check(cloneValue(profile))
	end)

	local converted, reason = BranchConverterService._test.convertOne(player, "specimen-branch-1")
	local record = profile.specimens[1]
	TestKit.check(
		"MOCK",
		"one delivered stump becomes one Branch after the approved three-second duration",
		converted == true and reason == "converted" and waitDuration == 3 and waits == 1
	)
	TestKit.check(
		"MOCK",
		"conversion moves counts without changing the specimen identity",
		profile.stumps["Moss Oak"] == nil
			and profile.seeds["Moss Oak"] == 1
			and record.id == "specimen-branch-1"
			and record.status == "Seed"
	)
	TestKit.check(
		"MOCK",
		"conversion preserves tree identity and returner provenance",
		record.sourceTreeId == "source-tree-1"
			and record.initialAwardUserId == 101
			and record.lastHolderUserId == 202
			and record.stolenFromUserId == 101
			and record.qualifyingReturnerUserId == 202
	)

	local retryOk, retryReason = BranchConverterService._test.convertOne(player, "specimen-branch-1")
	TestKit.check(
		"MOCK",
		"repeating the same conversion is idempotent and does not grant a second Branch",
		retryOk == true and retryReason == "already converted"
			and profile.seeds["Moss Oak"] == 1
			and profile.specimens[1].id == "specimen-branch-1"
			and waits == 1
	)

	-- Simulate an ambiguous first save: the in-memory transaction remains locked as Seed.
	BranchConverterService._test.reset()
	local retryProfile = makeProfile("specimen-branch-2")
	local retrySaves = 0
	BranchConverterService._test.setDataProvider(function(candidate)
		return if candidate == player then retryProfile else nil
	end)
	BranchConverterService._test.setConverterValidator(function() return true end)
	BranchConverterService._test.setWaitProvider(function() end)
	BranchConverterService._test.setSaveProvider(function(candidate, check)
		retrySaves += 1
		if retrySaves == 1 then return false end
		return candidate == player and check(cloneValue(retryProfile))
	end)

	local firstOk, firstReason = BranchConverterService._test.convertOne(player, "specimen-branch-2")
	local pendingState = retryProfile.specimens[1].status == "Seed"
		and retryProfile.stumps["Moss Oak"] == nil
		and retryProfile.seeds["Moss Oak"] == 1
	local secondOk, secondReason = BranchConverterService._test.convertOne(player, "specimen-branch-2")
	TestKit.check(
		"MOCK",
		"ambiguous save remains pending without rolling back or duplicating the specimen",
		firstOk == false
			and string.find(firstReason, "pending", 1, true) ~= nil
			and pendingState
	)
	TestKit.check(
		"MOCK",
		"retry confirms the same Branch transition without another inventory increment",
		secondOk == true and secondReason == "already converted"
			and retryProfile.seeds["Moss Oak"] == 1
			and retryProfile.specimens[1].id == "specimen-branch-2"
			and retrySaves == 2
	)

	-- A delivered stump cannot be converted without a validated converter adapter.
	BranchConverterService._test.reset()
	local blockedProfile = makeProfile("specimen-branch-3")
	BranchConverterService._test.setDataProvider(function() return blockedProfile end)
	BranchConverterService._test.setWaitProvider(function() error("wait must not run") end)
	local blocked, blockedReason = BranchConverterService._test.convertOne(player, "specimen-branch-3")
	TestKit.check(
		"MOCK",
		"conversion fails closed until a server-side owned-converter validator exists",
		blocked == false
			and blockedReason == "owned Branch Converter is not available"
			and blockedProfile.specimens[1].status == "Stored"
			and blockedProfile.stumps["Moss Oak"] == 1
			and blockedProfile.seeds["Moss Oak"] == nil
	)
	BranchConverterService._test.reset()
end