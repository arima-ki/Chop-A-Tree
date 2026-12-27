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