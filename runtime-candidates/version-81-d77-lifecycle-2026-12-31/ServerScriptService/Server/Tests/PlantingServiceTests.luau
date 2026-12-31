--!strict
-- Deterministic MOCK/STUDIO tests for validated specimen planting.
-- Uses temporary empty test Models/Parts only; no production data or visual assets.
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ServerStorage = game:GetService("ServerStorage")
local CollectionService = game:GetService("CollectionService")
local PlantingService = require(script.Parent.Parent.PlantingService)
local ProfileSchema = require(script.Parent.Parent.ProfileSchema)
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(script.Parent.Parent.Net)

local function makePlot(): (Model, Part)
	local plot = Instance.new("Model")
	plot.Name = "Plot_01"
	local ground = Instance.new("Part")
	ground.Name = "PlantingTestGround"
	ground.Anchored = true
	ground.Size = Vector3.new(60, 1, 60)
	ground.Position = Vector3.new(0, 5, 0)
	ground.Parent = plot
	plot.PrimaryPart = ground
	plot.Parent = Workspace
	return plot, ground
end

local function makeCharacter(name: string, position: Vector3): Model
	local character = Instance.new("Model")
	character.Name = name
	local root = Instance.new("Part")
	root.Name = "HumanoidRootPart"
	root.Anchored = true
	root.CanCollide = false
	root.Position = position
	root.Parent = character
	local humanoid = Instance.new("Humanoid")
	humanoid.Parent = character
	character.Parent = Workspace
	return character
end

local function makePlayer(name: string, userId: number, plot: Model, character: Model): any
	return {
		Name = name,
		UserId = userId,
		Parent = Players,
		plotId = "Plot_01",
		plotModel = plot,
		ownsPlot = true,
		Character = character,
	}
end

local function makeTemplateFolder(): Folder
	local folder = Instance.new("Folder")
	folder.Name = Config.Planting.TemplateFolderName
	folder.Parent = ServerStorage
	local model = Instance.new("Model")
	model.Name = "MossOakTemplate"
	model:SetAttribute("SpeciesName", "Moss Oak")
	model:SetAttribute("BiomeTier", 1)
	local trunk = Instance.new("Part")
	trunk.Name = "TemplateRoot"
	trunk.Anchored = true
	trunk.CanCollide = true
	trunk.Size = Vector3.new(2, 3, 2)
	trunk.Parent = model
	model.PrimaryPart = trunk
	model.Parent = folder
	return folder
end

local function makeBranchModel(): Model
	local model = Instance.new("Model")
	model.Name = "BranchTestFixture"
	local root = Instance.new("Part")
	root.Name = "BranchFixtureRoot"
	root.Anchored = true
	root.CanCollide = true
	root.Size = Vector3.new(1, 2, 1)
	root.Parent = model
	model.PrimaryPart = root
	return model
end

return function(TestKit: any)
	TestKit.module("Planting")
	PlantingService.init()

	local remotesFolder = ReplicatedStorage:FindFirstChild("Remotes")
	local plantSeedRemote = remotesFolder and remotesFolder:FindFirstChild("PlantSeed")
	TestKit.check(
		"STUDIO",
		"PlantSeed is registered as a RemoteEvent through the shared Net router",
		plantSeedRemote ~= nil and plantSeedRemote:IsA("RemoteEvent")
	)

	local plot, ground = makePlot()
	local character = makeCharacter("PlantingTesterCharacter", Vector3.new(0, 8, 5))
	local player = makePlayer("PlantingTester", 32001, plot, character)
	local templateFolder = makeTemplateFolder()
	local profile = {
		seeds = { ["Moss Oak"] = 1 },
		specimens = {
			{
				id = "specimen-seed-001",
				status = "Seed",
				speciesName = "Moss Oak",
				rarity = "Common",
				biomeTier = 1,
				mutations = { "Windborne", "Windborne" },
				sourceTreeId = "source-tree-planting-fixture",
				initialAwardUserId = 32001,
				lastHolderUserId = 32009,
				lastDropReason = "BatHit",
				stolenFromUserId = 32009,
				qualifyingReturnerUserId = 32001,
				obtainedAt = 12345,
			},
		},
		plot = { expansion = 0, planted = {}, totems = {} },
	}
	local incomeCredits = 0
	local incomeRecomputes = 0

	PlantingService._test.setDataProvider(function(candidate)
		return if candidate == player then profile else nil
	end)
	PlantingService._test.setPlotProvider({
		getPlotId = function(candidate)
			return if candidate == player then "Plot_01" else nil
		end,
		isOwner = function(candidate, plotId)
			return candidate == player and plotId == "Plot_01"
		end,
		getPlotModel = function(candidate)
			return if candidate == player then plot else nil
		end,
	})
	PlantingService._test.setReachOverride(nil)
	PlantingService._test.setBranchModelBuilder(nil)
	local noReachOk, noReachReason = PlantingService._test.process(player, "specimen-seed-001", Vector3.new(0, 5.5, 0))
	TestKit.check(
		"MOCK",
		"planting fails closed while approved PlantReachStuds is absent",
		not noReachOk and noReachReason == "planting reach is not configured"
			and profile.seeds["Moss Oak"] == 1
			and #profile.plot.planted == 0
	)

	PlantingService._test.setReachOverride(20)
	local noBranchOk, noBranchReason = PlantingService._test.process(
		player,
		"specimen-seed-001",
		Vector3.new(0, 0.5, 0)
	)
	TestKit.check(
		"MOCK",
		"planting fails closed until the owner-supplied Branch model adapter is connected",
		not noBranchOk and noBranchReason == "owner-supplied Branch model adapter is not connected"
			and profile.seeds["Moss Oak"] == 1 and #profile.specimens == 1 and #profile.plot.planted == 0
	)
	PlantingService._test.setBranchModelBuilder(function()
		return makeBranchModel()
	end)
	local plantedOk, plantedReason, plantedRecord = PlantingService._test.process(
		player,
		"specimen-seed-001",
		Vector3.new(0, 0.5, 0)
	)
	local folder = Workspace:FindFirstChild("PlantedTrees")
	local plantedModels = folder and folder:GetChildren() or {}
	TestKit.check(
		"STUDIO",
		"valid seed is planted on the owned plot and retains its original specimen identity",
		plantedOk and plantedReason == "planted"
			and plantedRecord ~= nil
			and plantedRecord.id == "specimen-seed-001"
			and plantedRecord.Stage == "PrePlanted"
			and plantedRecord.size == nil
			and plantedRecord.sizeMultiplier == nil
			and plantedRecord.SeedLuck.OnlineSeconds == 0
			and plantedRecord.SeedLuck.OfflineSecondsCredited == 0
			and plantedRecord.sourceTreeId == "source-tree-planting-fixture"
			and plantedRecord.initialAwardUserId == 32001
			and plantedRecord.lastHolderUserId == 32009
			and plantedRecord.stolenFromUserId == 32009
			and plantedRecord.qualifyingReturnerUserId == 32001
			and plantedRecord.obtainedAt == 12345
			and #plantedRecord.mutations == 1
			and plantedRecord.mutations[1] == "Windborne"
			and profile.seeds["Moss Oak"] == nil
			and #profile.specimens == 0
			and #profile.plot.planted == 1
			and #plantedModels == 1
	)

	local alreadyPlanted, alreadyReason = PlantingService._test.process(
		player,
		"specimen-seed-001",
		Vector3.new(10, 5.5, 0)
	)
	TestKit.check(
		"MOCK",
		"the same specimen cannot be planted twice",
		not alreadyPlanted and alreadyReason == "seed specimen is not available for planting"
	)

	-- Free placement accepts arbitrary ground coordinates; no pad or grid coordinate is required.
	profile.seeds["Moss Oak"] = 1
	table.insert(profile.specimens, {
		id = "specimen-seed-free-position",
		status = "Seed",
		speciesName = "Moss Oak",
		rarity = "Common",
		biomeTier = 1,
		mutations = {},
	})
	local freePositionOk, freePositionReason, freePositionRecord = PlantingService._test.process(
		player,
		"specimen-seed-free-position",
		Vector3.new(10.37, 0.5, -7.23)
	)
	TestKit.check(
		"STUDIO",
		"free placement accepts a non-grid clear-ground position inside the owned plot",
		freePositionOk
			and freePositionReason == "planted"
			and freePositionRecord ~= nil
			and math.abs(freePositionRecord.position.x - 10.37) < 0.001
			and math.abs(freePositionRecord.position.z + 7.23) < 0.001,
		("ok=%s; reason=%s; record=%s; planted=%d; seed=%s"):format(
			tostring(freePositionOk),
			tostring(freePositionReason),
			tostring(freePositionRecord ~= nil),
			#profile.plot.planted,
			tostring(profile.seeds["Moss Oak"])
		)
	)

	profile.seeds["Moss Oak"] = 1
	table.insert(profile.specimens, {
		id = "specimen-seed-edge",
		status = "Seed",
		speciesName = "Moss Oak",
		rarity = "Common",
		biomeTier = 1,
		mutations = {},
	})
	PlantingService._test.setReachOverride(100)
	local edgeOk, edgeReason = PlantingService._test.process(
		player,
		"specimen-seed-edge",
		Vector3.new(29.5, 0.5, 0)
	)
	TestKit.check(
		"STUDIO",
		"free placement rejects a tree footprint that would extend beyond the plot boundary",
		not edgeOk
			and edgeReason == "planting tree footprint extends outside plot bounds"
			and profile.seeds["Moss Oak"] == 1
	)
	PlantingService._test.setReachOverride(20)

	profile.seeds["Moss Oak"] = 1
	table.insert(profile.specimens, {
		id = "specimen-seed-002",
		status = "Seed",
		speciesName = "Moss Oak",
		rarity = "Common",
		biomeTier = 1,
		mutations = {},
	})
	-- D77: Branch Luck and size selection are evaluated at Watering, never placement.

	local foreignPlot = makePlot()
	local otherPlayer = makePlayer("OtherPlotOwner", 32002, foreignPlot, character)
	PlantingService._test.setPlotProvider({
		getPlotId = function(candidate)
			return candidate.plotId
		end,
		isOwner = function(candidate, plotId)
			return candidate == player and candidate.plotId == plotId
		end,
		getPlotModel = function(candidate)
			return candidate.plotModel
		end,
	})
	local wrongPlot = PlantingService._test.process(otherPlayer, "specimen-seed-002", Vector3.new(10, 0.5, 0))
	TestKit.check(
		"MOCK",
		"player cannot plant using another player's plot ownership",
		not wrongPlot
	)
	PlantingService._test.setPlotProvider(nil)
	foreignPlot:Destroy()
	PlantingService._test.setBranchModelBuilder(nil)
	PlantingService._test.setPlotProvider({
		getPlotId = function(candidate)
			return if candidate == player then "Plot_01" else nil
		end,
		isOwner = function(candidate, plotId)
			return candidate == player and plotId == "Plot_01"
		end,
		getPlotModel = function(candidate)
			return if candidate == player then plot else nil
		end,
	})

	local fullProfile = {
		seeds = { ["Moss Oak"] = 1 },
		specimens = {
			{ id = "specimen-seed-full", status = "Seed", speciesName = "Moss Oak", rarity = "Common", biomeTier = 1 },
		},
		plot = { expansion = 0, planted = {
			{ id = "a" }, { id = "b" }, { id = "c" }, { id = "d" },
			{ id = "e" }, { id = "f" }, { id = "g" }, { id = "h" },
		}, totems = {} },
	}
	TestKit.check("MOCK", "starting plot capacity is eight trees", PlantingService._test.getPlotCapacity(fullProfile) == 8)

	local capacityProgressionValid = true
	for expansionLevel = 0, 8 do
		local capacityProfile = { plot = { expansion = expansionLevel } }
		if PlantingService._test.getPlotCapacity(capacityProfile) ~= 8 + expansionLevel * 4 then
			capacityProgressionValid = false
		end
	end
	TestKit.check("MOCK", "eight upgrades add four capacity each and reach exactly 40", capacityProgressionValid)

	local legacyProfile = ProfileSchema.newTemplate()
	legacyProfile.plot.expansion = 10
	local legacyValid = pcall(ProfileSchema.validate, legacyProfile)
	TestKit.check(
		"MOCK",
		"legacy expansion levels remain schema-loadable and are capped at 40 gameplay capacity",
		legacyValid and PlantingService._test.getPlotCapacity(legacyProfile) == 40
	)
	PlantingService._test.setDataProvider(function()
		return fullProfile
	end)
	local fullOk, fullReason = PlantingService._test.process(player, "specimen-seed-full", Vector3.new(20, 5.5, 0))
	TestKit.check(
		"MOCK",
		"planting is rejected when the current plot capacity is full",
		not fullOk and fullReason == "plot is at planted-tree capacity"
	)

	PlantingService._test.reset()
	PlantingService._test.teardown()

	if folder ~= nil then folder:Destroy() end
	if templateFolder.Parent ~= nil then templateFolder:Destroy() end
	plot:Destroy()
	character:Destroy()
	for _, model in ipairs(Workspace:GetDescendants()) do
		if model:IsA("Model") and (model:GetAttribute("PlantedTree") == true or model:GetAttribute("PrePlantedBranch") == true) then
			model:Destroy()
		end
	end
end