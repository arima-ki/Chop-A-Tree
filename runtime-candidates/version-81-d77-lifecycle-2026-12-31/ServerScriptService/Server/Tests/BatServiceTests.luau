--!strict
-- Defensive MOCK/STUDIO tests for server-side bat target selection and ragdoll cleanup.
-- All rigs, tools and zone Parts are temporary test fixtures, not game assets.
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local CollectionService = game:GetService("CollectionService")
local BatService = require(script.Parent.Parent.BatService)
local Net = require(script.Parent.Parent.Net)

local function makeCharacter(name: string, position: Vector3, facing: Vector3, withBat: boolean): (Model, Humanoid)
	local character = Instance.new("Model")
	character.Name = name

	local root = Instance.new("Part")
	root.Name = "HumanoidRootPart"
	root.Anchored = false
	root.CanCollide = false
	root.Size = Vector3.new(2, 2, 1)
	root.CFrame = CFrame.lookAt(position, position + facing)
	root.Parent = character

	local torso = Instance.new("Part")
	torso.Name = "UpperTorso"
	torso.Anchored = false
	torso.CanCollide = false
	torso.Size = Vector3.new(2, 2, 1)
	torso.Position = position + Vector3.new(0, -1, 0)
	torso.Parent = character

	local joint = Instance.new("Motor6D")
	joint.Name = "Waist"
	joint.Part0 = root
	joint.Part1 = torso
	joint.C0 = CFrame.new(0, -1, 0)
	joint.C1 = CFrame.identity
	joint.Parent = root

	local humanoid = Instance.new("Humanoid")
	humanoid.Parent = character

	if withBat then
		local tool = Instance.new("Tool")
		tool.Name = "Bat"
		tool.Parent = character
	end

	character.Parent = Workspace
	return character, humanoid
end

local function makePlayer(name: string, userId: number, character: Model): any
	local player = {
		Name = name,
		UserId = userId,
		Parent = Players,
		Character = character,
		attributes = {},
	}
	function player:SetAttribute(attributeName: string, value: any)
		self.attributes[attributeName] = value
	end
	return player
end

local function makeZone(name: string, position: Vector3, size: Vector3, tag: string): Part
	local zone = Instance.new("Part")
	zone.Name = name
	zone.Anchored = true
	zone.CanCollide = false
	zone.CanTouch = false
	zone.CanQuery = false
	zone.Transparency = 1
	zone.Size = size
	zone.Position = position
	zone.Parent = Workspace
	CollectionService:AddTag(zone, tag)
	return zone
end

return function(TestKit: any)
	TestKit.module("Bat")

	local biome = makeZone("BatTestBiome", Vector3.new(0, 5, 0), Vector3.new(100, 30, 100), "BiomeCombatZone")
	local lobby = makeZone("BatTestLobby", Vector3.new(1000, 5, 0), Vector3.new(40, 30, 40), "LobbySafeZone")
	local entrance = makeZone("BatTestEntrance", Vector3.new(1100, 5, 0), Vector3.new(40, 30, 40), "EntranceStripSafeZone")
	BatService.init()

	TestKit.check(
		"MOCK",
		"SwingBat is registered as an empty intent request through the shared Net router",
		Net.registered.SwingBat ~= nil and #Net.registered.SwingBat.args == 0
	)

	local attackerCharacter = makeCharacter(
		"BatAttackerCharacter",
		Vector3.new(0, 4, 0),
		Vector3.new(0, 0, -1),
		true
	)
	local targetCharacter = makeCharacter(
		"BatTargetCharacter",
		Vector3.new(0, 4, -10),
		Vector3.new(0, 0, 1),
		false
	)
	local attacker = makePlayer("BatAttacker", 22001, attackerCharacter)
	local target = makePlayer("BatTarget", 22002, targetCharacter)
	local players = { attacker, target }
	local dropCalls = 0
	local clockNow = 200

	BatService._test.setClock(function()
		return clockNow
	end)
	BatService._test.setPlayersProvider(function()
		return players
	end)
	BatService._test.setDropper(function(_player, reason, _position)
		if reason == "BatHit" then
			dropCalls += 1
		end
		return false -- target is a non-carrier; hit must still succeed without a stump transition
	end)

	local unconfiguredOk, unconfiguredReason = BatService._test.process(attacker)
	TestKit.check(
		"MOCK",
		"bat attack fails closed until approved range and cone are configured",
		not unconfiguredOk and unconfiguredReason == "bat attack geometry is not configured"
	)

	BatService._test.setGeometryOverride(30, 60)
	local hitOk, hitReason, hitTarget = BatService._test.process(attacker)
	TestKit.check(
		"STUDIO",
		"server selects a visible non-carrier in the biome and resolves one hit",
		hitOk and hitReason == "hit" and hitTarget == target
			and target.attributes.BatVictimImmuneUntil >= clockNow + 2.9
			and BatService._test.isRagdolled(target)
			and dropCalls == 1
	)

	local cooldownOk, cooldownReason = BatService._test.process(attacker)
	TestKit.check(
		"MOCK",
		"accepted bat hit starts the three-second server cooldown",
		not cooldownOk and cooldownReason == "bat is on cooldown"
	)

	task.wait(1.1)
	TestKit.check(
		"STUDIO",
		"one-second minimum ragdoll cleanup restores the target Motor6D and Humanoid",
		not BatService._test.isRagdolled(target)
			and targetCharacter:FindFirstChild("HumanoidRootPart") ~= nil
			and targetCharacter:FindFirstChildOfClass("Humanoid").PlatformStand == false
			and targetCharacter:FindFirstChild("HumanoidRootPart"):FindFirstChild("Waist").Enabled == true
	)

	-- A target inside the safe lobby is never selected, even if geometry and line of sight pass.
	clockNow += 4
	targetCharacter.HumanoidRootPart.Position = lobby.Position
	target.attributes.BatVictimImmuneUntil = nil
	local safeZoneOk, safeZoneReason = BatService._test.process(attacker)
	TestKit.check(
		"STUDIO",
		"targets inside the lobby safe zone cannot be hit",
		not safeZoneOk and safeZoneReason == "no eligible target in range and cone"
	)

	-- An unobstructed target outside the forward cone is not selected.
	clockNow += 4
	targetCharacter.HumanoidRootPart.CFrame = CFrame.new(10, 4, 0)
	target.attributes.BatVictimImmuneUntil = nil
	local coneOk, coneReason = BatService._test.process(attacker)
	TestKit.check(
		"MOCK",
		"targets outside the approved forward cone are rejected",
		not coneOk and coneReason == "no eligible target in range and cone"
	)

	-- Re-enter the biome and place an obstruction between the attacker and target.
	clockNow += 4
	targetCharacter.HumanoidRootPart.CFrame = CFrame.new(0, 4, -10)
	local wall = Instance.new("Part")
	wall.Name = "BatTestObstruction"
	wall.Anchored = true
	wall.CanCollide = true
	wall.Size = Vector3.new(5, 8, 1)
	wall.Position = Vector3.new(0, 4, -5)
	wall.Parent = Workspace
	local blockedOk, blockedReason = BatService._test.process(attacker)
	TestKit.check(
		"STUDIO",
		"server raycast prevents bat hits through solid obstructions",
		not blockedOk and blockedReason == "no eligible target in range and cone"
	)
	wall:Destroy()

	-- Remove the target's immunity and move it beyond the biome volume.
	clockNow += 4
	target.attributes.BatVictimImmuneUntil = nil
	targetCharacter.HumanoidRootPart.Position = Vector3.new(0, 4, -80)
	local outsideOk, outsideReason = BatService._test.process(attacker)
	TestKit.check(
		"STUDIO",
		"targets outside every valid biome combat zone cannot be hit",
		not outsideOk and outsideReason == "no eligible target in range and cone"
	)

	-- Restore the rig and all test-created state.
	BatService._test.reset()
	BatService._test.teardown()
	CollectionService:RemoveTag(biome, "BiomeCombatZone")
	CollectionService:RemoveTag(lobby, "LobbySafeZone")
	CollectionService:RemoveTag(entrance, "EntranceStripSafeZone")
	biome:Destroy()
	lobby:Destroy()
	entrance:Destroy()
	attackerCharacter:Destroy()
	targetCharacter:Destroy()
end