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

local function hasQualifyingReturner(specimens: any, specimenId: string, userId: number): boolean
	if type(specimens) ~= "table" or type(userId) ~= "number" then return false end
	for _, specimen in ipairs(specimens) do
		if type(specimen) == "table" and specimen.id == specimenId then
			return specimen.qualifyingReturnerUserId == userId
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
		qualifyingReturnerUserId = player.UserId,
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
				and hasQualifyingReturner(savedData.specimens, record.id, player.UserId)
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