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