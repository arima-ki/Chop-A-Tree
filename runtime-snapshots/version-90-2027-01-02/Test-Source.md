# Test source delta — Rustudio PlaceVersion 90

This is an **incremental test snapshot**, not a full test-project export. It contains only the test ModuleScript changed after the Version 89 snapshot archived by PR #135.

## `ServerScriptService.Server.Tests.WateringServiceTests`

```lua
--!strict
-- D77 Watering transaction tests using temporary instances and isolated fake profile data.
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local WateringService = require(script.Parent.Parent.WateringService)

local function makeCharacter(): Model
	local character = Instance.new("Model")
	character.Name = "__WateringTestCharacter"
	local humanoid = Instance.new("Humanoid")
	humanoid.Parent = character
	local root = Instance.new("Part")
	root.Name = "HumanoidRootPart"
	root.Anchored = true
	root.CanCollide = false
	root.Position = Vector3.new(0, 3, 0)
	root.Parent = character
	character.PrimaryPart = root
	character.Parent = Workspace
	return character
end

local function makePlot(): Model
	local plot = Instance.new("Model")
	plot.Name = "__WateringTestPlot"
	local ground = Instance.new("Part")
	ground.Name = "Ground"
	ground.Anchored = true
	ground.Size = Vector3.new(40, 1, 40)
	ground.Parent = plot
	plot.PrimaryPart = ground
	plot.Parent = Workspace
	return plot
end

local function makeBranch(id: string, userId: number, plotId: string): Model
	local folder = Workspace:FindFirstChild("PlantedTrees")
	if folder == nil then
		folder = Instance.new("Folder")
		folder.Name = "PlantedTrees"
		folder.Parent = Workspace
	end
	local model = Instance.new("Model")
	model.Name = "__WateringTestBranch_" .. id
	local root = Instance.new("Part")
	root.Name = "BranchRoot"
	root.Anchored = true
	root.Position = Vector3.new(0, 2, 0)
	root.Parent = model
	model.PrimaryPart = root
	model:SetAttribute("PlantedSpecimenId", id)
	model:SetAttribute("OwnerUserId", userId)
	model:SetAttribute("PlotId", plotId)
	model:SetAttribute("PrePlantedBranch", true)
	model.Parent = folder
	return model
end

local function cloneTable(value: any): any
	if type(value) ~= "table" then return value end
	local copy = {}
	for key, child in pairs(value) do
		copy[cloneTable(key)] = cloneTable(child)
	end
	return copy
end

local function savedRecord(saved: any, id: string): any?
	if type(saved) ~= "table" or type(saved.plot) ~= "table" or type(saved.plot.planted) ~= "table" then return nil end
	for _, record in ipairs(saved.plot.planted) do
		if type(record) == "table" and record.id == id then return record end
	end
	return nil
end

return function(TestKit: any)
	TestKit.module("Watering")
	WateringService._test.reset()
	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local waterSeed = remotes and remotes:FindFirstChild("WaterSeed")
	local committedEvent = remotes and remotes:FindFirstChild("WateringCommitted")
	TestKit.check(
		"STUDIO",
		"WaterSeed request and WateringCommitted response are registered RemoteEvents",
		waterSeed ~= nil and waterSeed:IsA("RemoteEvent")
			and committedEvent ~= nil and committedEvent:IsA("RemoteEvent")
	)
	TestKit.check(
		"STUDIO",
		"WateringService remains initialized after the test reset",
		WateringService._test.isStarted()
	)

	local plot = makePlot()
	local character = makeCharacter()
	local player = { Parent = Players, UserId = 44101, Name = "WateringTestPlayer", Character = character }
	local first = {
		id = "watering-specimen-001",
		qualifyingReturnerUserId = 44101,
		speciesName = "Moss Oak",
		rarity = "Common",
		biomeTier = 1,
		Stage = "PrePlanted",
		SeedLuck = { OnlineSeconds = 0, OfflineSecondsCredited = 0, LastCheckpointAtUnix = os.time() },
		mutations = {},
		position = { x = 0, y = 2, z = 0 },
		yawDegrees = 0,
		plantedAt = os.time(),
		plotId = "Plot_01",
	}
	local second = {
		id = "watering-specimen-ambiguous",
		speciesName = "Moss Oak",
		rarity = "Common",
		biomeTier = 1,
		Stage = "PrePlanted",
		SeedLuck = { OnlineSeconds = 0, OfflineSecondsCredited = 0, LastCheckpointAtUnix = os.time() },
		mutations = {},
		position = { x = 3, y = 2, z = 0 },
		yawDegrees = 0,
		plantedAt = os.time(),
		plotId = "Plot_01",
	}
	local profile = {
		treeIndex = {},
		wateringPot = true,
		luckBoost = { tier = 0, remaining = 0 },
		ownedAxes = { ["1"] = true },
		coins = 0,
		plot = { expansion = 0, planted = { first, second }, totems = {} },
	}
	local savedProfile = cloneTable(profile)
	local branchA = makeBranch(first.id, player.UserId, "Plot_01")
	local branchB = makeBranch(second.id, player.UserId, "Plot_01")
	local rollCount = 0
	local allowSave = true
	local delayed = {}

	WateringService._test.setDataProvider(function(candidate)
		return if candidate == player then profile else nil
	end)
	WateringService._test.setPlotProvider({
		getPlotId = function(candidate) return if candidate == player then "Plot_01" else nil end,
		isOwner = function(candidate, id) return candidate == player and id == "Plot_01" end,
		getPlotModel = function(candidate) return if candidate == player then plot else nil end,
	})
	WateringService._test.setPotValidator(function(candidate) return candidate == player end)
	WateringService._test.setReachOverride(20)
	WateringService._test.setModelProvider(function(id)
		if id == first.id then return branchA end
		if id == second.id then return branchB end
		return nil
	end)
	WateringService._test.setLuckProvider(function()
		return { weatherLuck = 4 }
	end)
	WateringService._test.setRollProvider(function(_luck)
		rollCount += 1
		return { name = "Large", multiplier = 2.5 }
	end)
	WateringService._test.setTimeProvider(function() return 5000 end)
	WateringService._test.setSaveProvider(function(_player, check)
		if not allowSave then return false end
		savedProfile = cloneTable(profile)
		return check(savedProfile)
	end)
	WateringService._test.setDelayProvider(function(_seconds, callback)
		table.insert(delayed, callback)
	end)

	local committed, reason, locked = WateringService._test.water(player, first.id)
	local savedFirstWatering = savedRecord(savedProfile, first.id)
	TestKit.check(
		"MOCK",
		"first request stores a server-generated Watering result before presentation",
		committed and reason == "watering committed"
			and first.Stage == "Watering"
			and locked.RolledSize == "Large"
			and math.abs(locked.LockedLuckValue - 4.4) < 0.000001
			and locked.LockedLuckSource == "BranchLuck+Weather"
			and rollCount == 1
			and savedFirstWatering ~= nil
			and savedFirstWatering.Stage == "Watering"
			and savedFirstWatering.Watering.RolledSize == "Large"
	)
	local duplicate, duplicateReason = WateringService._test.water(player, first.id)
	TestKit.check(
		"MOCK",
		"repeated request reuses the stored roll and does not require a second roll",
		duplicate and duplicateReason == "watering committed" and rollCount == 1
			and first.Watering.RolledSize == "Large"
	)
	local growing = WateringService._test.completeGrowing(player, first.id)
	local savedGrowing = savedRecord(savedProfile, first.id)
	TestKit.check(
		"MOCK",
		"Growing begins only after the second save confirmation and uses the locked size",
		growing and first.Stage == "Growing" and first.size == "Large"
			and first.sizeMultiplier == 2.5 and first.GrowingCommitPending == nil
			and first.Watering.RolledSize == "Large"
			and savedGrowing ~= nil
			and savedGrowing.Stage == "Growing"
			and savedGrowing.GrowingCommitPending == true
			and savedProfile.treeIndex["Moss Oak"] ~= nil
			and savedProfile.treeIndex["Moss Oak"].firstUnlockedAt == 5000
			and savedProfile.treeIndex["Moss Oak"].rarity == "Common"
			and savedProfile.treeIndex["Moss Oak"].baseIncomeMultiplier == 1
	)

	allowSave = false
	local ambiguous, ambiguousReason, ambiguousRecord = WateringService._test.water(player, second.id)
	local rollsAfterAmbiguous = rollCount
	local savedSecondBeforeRetry = savedRecord(savedProfile, second.id)
	allowSave = true
	local retried, retryReason = WateringService._test.water(player, second.id)
	local savedSecondAfterRetry = savedRecord(savedProfile, second.id)
	TestKit.check(
		"MOCK",
		"unconfirmed Watering save retains and retries the same locked result",
		not ambiguous and string.find(ambiguousReason, "pending save", 1, true) ~= nil
			and ambiguousRecord ~= nil and second.Stage == "Watering"
			and savedSecondBeforeRetry ~= nil and savedSecondBeforeRetry.Stage == "PrePlanted"
			and retried and retryReason == "watering committed" and rollCount == rollsAfterAmbiguous
			and savedSecondAfterRetry ~= nil and savedSecondAfterRetry.Stage == "Watering"
			and savedSecondAfterRetry.Watering.RolledSize == "Large"
	)

	WateringService._test.setTimeProvider(function()
		error("simulated server clock failure")
	end)
	local rejectedThrowingClock = WateringService._test.completeGrowing(player, second.id)
	TestKit.check(
		"MOCK",
		"throwing server clock leaves the specimen in Watering without partial growth",
		not rejectedThrowingClock
			and second.Stage == "Watering"
			and second.size == nil
			and second.GrowingStartedAtUnix == nil
	)
	WateringService._test.setTimeProvider(function() return math.huge end)
	local rejectedNonFiniteClock = WateringService._test.completeGrowing(player, second.id)
	TestKit.check(
		"MOCK",
		"non-finite server timestamp is rejected before the Growing transition",
		not rejectedNonFiniteClock
			and second.Stage == "Watering"
			and second.GrowingStartedAtUnix == nil
	)
	WateringService._test.setTimeProvider(function() return 5000.5 end)
	local rejectedFractionalClock = WateringService._test.completeGrowing(player, second.id)
	TestKit.check(
		"MOCK",
		"fractional Unix timestamp is rejected before the Growing transition",
		not rejectedFractionalClock
			and second.Stage == "Watering"
			and second.GrowingStartedAtUnix == nil
	)
	WateringService._test.setTimeProvider(function() return 5001 end)
	local recoveredAfterClockFailure = WateringService._test.completeGrowing(player, second.id)
	TestKit.check(
		"MOCK",
		"valid retry succeeds after clock failures and commits a whole Unix timestamp",
		recoveredAfterClockFailure
			and second.Stage == "Growing"
			and second.GrowingStartedAtUnix == 5001
			and second.GrowingCommitPending == nil
	)

	WateringService._test.reset()
	branchA:Destroy()
	branchB:Destroy()
	plot:Destroy()
	character:Destroy()
	local folder = Workspace:FindFirstChild("PlantedTrees")
	if folder ~= nil and #folder:GetChildren() == 0 then folder:Destroy() end
end
```
