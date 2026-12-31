--!strict
-- MOCK/STUDIO tests for stump state transitions, pickup exclusivity and profile delivery.
-- All Parts/Models here are temporary empty fixtures and are destroyed by the test.
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CarryService = require(script.Parent.Parent.CarryService)
local Net = require(script.Parent.Parent.Net)

local function makeGround(): Part
	local ground = Instance.new("Part")
	ground.Name = "__CarryTestGround"
	ground.Anchored = true
	ground.Size = Vector3.new(100, 2, 100)
	ground.Position = Vector3.new(0, -3, 0)
	ground.Parent = Workspace
	return ground
end

local function makeStump(name: string, position: Vector3): Model
	local model = Instance.new("Model")
	model.Name = name
	local root = Instance.new("Part")
	root.Name = "StumpRoot"
	root.Anchored = true
	root.CanCollide = true
	root.Size = Vector3.new(2, 2, 2)
	root.Position = position
	root.Parent = model
	local carryAttachment = Instance.new("Attachment")
	carryAttachment.Name = "CarryAttachment"
	carryAttachment.Parent = root
	model.PrimaryPart = root
	model.Parent = Workspace
	return model
end

local function makePlayer(name: string, userId: number, rootPosition: Vector3): (any, Model)
	local character = Instance.new("Model")
	character.Name = name .. "Character"
	local root = Instance.new("Part")
	root.Name = "HumanoidRootPart"
	root.Anchored = false
	root.CanCollide = false
	root.Position = rootPosition
	root.Parent = character
	local carryPoint = Instance.new("Attachment")
	carryPoint.Name = "StumpCarryPoint"
	carryPoint.Position = Vector3.new(0, 2, 0)
	carryPoint.Parent = root
	local humanoid = Instance.new("Humanoid")
	humanoid.Parent = character
	character.Parent = Workspace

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
	return player, character
end

return function(TestKit: any)
	TestKit.module("Carry")
	Net.init()
	CarryService.init()
	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local pickupRemote = remotes and remotes:FindFirstChild("PickupStump")
	TestKit.check(
		"STUDIO",
		"PickupStump is registered as a RemoteEvent through the shared Net router",
		pickupRemote ~= nil and pickupRemote:IsA("RemoteEvent")
	)

	TestKit.check(
		"MOCK",
		"pickup fails closed when the approved pickup distance is missing",
		CarryService._test.getPickupRange() == nil
	)

	TestKit.check(
		"MOCK",
		"approved stump lifetimes are 60/30/20 seconds",
		CarryService._test.getUncarriedLifetime("Common") == 60
			and CarryService._test.getUncarriedLifetime("Uncommon") == 60
			and CarryService._test.getUncarriedLifetime("Rare") == 60
			and CarryService._test.getUncarriedLifetime("Legendary") == 30
			and CarryService._test.getUncarriedLifetime("Mythical") == 20
			and CarryService._test.getUncarriedLifetime("Secret") == 20
	)

	local noRange = CarryService._test.getUncarriedLifetime("Unknown")
	TestKit.check("MOCK", "unknown stump rarity has no invented expiry value", noRange == nil)

	local ground = makeGround()
	local playerA, characterA = makePlayer("CarryA", 21001, Vector3.new(0, 0, 5))
	local playerB, characterB = makePlayer("CarryB", 21002, Vector3.new(2, 0, 5))
	local stumpA = makeStump("CarryFixtureA", Vector3.new(0, -1, 0))
	local stumpAId = CarryService._test.registerStump(stumpA, {
		sourceTreeId = "carry-source-A",
		speciesName = "Moss Oak",
		rarity = "Common",
		biomeTier = 1,
		initialAwardUserId = playerA.UserId,
	})

	CarryService._test.setPickupRangeOverride(15)
	local profileA = { stumps = {}, specimens = {} }
	CarryService._test.setDataProvider(function(candidate)
		return if candidate == playerA or candidate == playerB then profileA else nil
	end)
	CarryService._test.setSaveProvider(function(_player, check)
		return check(profileA)
	end)

	local pickedA, pickupReasonA = CarryService._test.pickup(playerA, stumpAId)
	TestKit.check(
		"STUDIO",
		"valid pickup transitions Dropped to Held and links one holder",
		stumpAId ~= nil and pickedA and pickupReasonA == "picked up"
			and CarryService._test.getState(stumpAId) == "Held"
			and CarryService._test.getHeldStumpId(playerA) == stumpAId
			and stumpA:GetAttribute("HolderUserId") == playerA.UserId
	)

	local secondPickup, secondReason = CarryService._test.pickup(playerB, stumpAId)
	TestKit.check(
		"MOCK",
		"one stump cannot be held by two players at once",
		not secondPickup and secondReason == "stump is not available"
	)

	local dropped = CarryService._test.drop(playerA, "BatHit", Vector3.new(0, 0, 5))
	TestKit.check(
		"STUDIO",
		"bat-hit drop transitions Held to Dropped and clears the original holder",
		dropped and CarryService._test.getState(stumpAId) == "Dropped"
			and CarryService._test.getHeldStumpId(playerA) == nil
			and stumpA:GetAttribute("DropReason") == "BatHit"
			and stumpA:GetAttribute("HolderUserId") == nil
	)

	local pickedB, pickupReasonB = CarryService._test.pickup(playerB, stumpAId)
	local thiefImmunity = playerB.attributes.BatThiefImmuneUntil
	TestKit.check(
		"STUDIO",
		"pickup by a different player after a bat-hit drop grants two seconds of thief immunity",
		pickedB and pickupReasonB == "picked up"
			and type(thiefImmunity) == "number"
			and thiefImmunity >= os.clock() + 1.5
			and thiefImmunity <= os.clock() + 2.5
	)

	local delivered, deliveryReason = CarryService._test.deliver(playerB)
	TestKit.check(
		"STUDIO",
		"confirmed lobby-delivery transaction stores the same specimen identity exactly once",
		delivered and deliveryReason == "stored"
			and CarryService._test.getState(stumpAId) == nil
			and profileA.stumps["Moss Oak"] == 1
			and #profileA.specimens == 1
			and profileA.specimens[1].id == stumpAId
			and profileA.specimens[1].stolenFromUserId == playerA.UserId
			and profileA.specimens[1].qualifyingReturnerUserId == playerB.UserId
	)

	local stumpB = makeStump("CarryFixtureB", Vector3.new(5, -1, 0))
	local stumpBId = CarryService._test.registerStump(stumpB, {
		sourceTreeId = "carry-source-B",
		speciesName = "Fernbark",
		rarity = "Rare",
		biomeTier = 1,
	})
	local pickedB2 = CarryService._test.pickup(playerA, stumpBId)
	local failedProfile = { stumps = {}, specimens = {} }
	CarryService._test.setDataProvider(function(candidate)
		return if candidate == playerA then failedProfile else profileA
	end)
	CarryService._test.setSaveProvider(function()
		return false
	end)
	local failedDelivery, failedReason = CarryService._test.deliver(playerA)
	TestKit.check(
		"MOCK",
		"failed save confirmation rolls back inventory mutation and keeps the stump Held",
		pickedB2 == true
			and not failedDelivery
			and string.find(failedReason, "not confirmed") ~= nil
			and failedProfile.stumps.Fernbark == nil
			and #failedProfile.specimens == 0
			and CarryService._test.getState(stumpBId) == "Held"
			and CarryService._test.getHeldStumpId(playerA) == stumpBId
	)

	-- A disconnect during an unconfirmed delivery must release the delivery lock and drop the stump.
	CarryService._test.drop(playerA, "Manual", Vector3.new(0, 0, 5))
	local playerC, characterC = makePlayer("CarryDisconnect", 21003, Vector3.new(10, 0, 5))
	local stumpD = makeStump("CarryFixtureD", Vector3.new(10, -1, 0))
	local stumpDId = CarryService._test.registerStump(stumpD, {
		sourceTreeId = "carry-source-D",
		speciesName = "Moss Oak",
		rarity = "Common",
		biomeTier = 1,
	})
	local pickedD = CarryService._test.pickup(playerC, stumpDId)
	local disconnectProfile = { stumps = {}, specimens = {} }
	CarryService._test.setDataProvider(function(candidate)
		return if candidate == playerC then disconnectProfile else nil
	end)
	CarryService._test.setSaveProvider(function(candidate, _check)
		if candidate == playerC then
			playerC.Parent = nil
		end
		return false
	end)
	local disconnectDelivery, disconnectReason = CarryService._test.deliver(playerC)
	TestKit.check(
		"MOCK",
		"disconnect during failed delivery releases the lock and drops the held stump",
		pickedD == true
			and not disconnectDelivery
			and string.find(disconnectReason, "not confirmed", 1, true) ~= nil
			and CarryService._test.getState(stumpDId) == "Dropped"
			and CarryService._test.getHeldStumpId(playerC) == nil
			and playerC.attributes.CarryingStumpId == nil
	)

	local stumpC = makeStump("CarryFixtureC", Vector3.new(8, -1, 0))
	local stumpCId = CarryService._test.registerStump(stumpC, {
		sourceTreeId = "carry-source-C",
		speciesName = "Dewbirch",
		rarity = "Secret",
		biomeTier = 1,
	})
	CarryService._test.expire(stumpCId)
	TestKit.check(
		"STUDIO",
		"expired dropped stump is removed and cannot be picked up",
		stumpCId ~= nil and CarryService._test.getState(stumpCId) == nil and stumpC.Parent == nil
	)

	CarryService._test.reset()
	CarryService._test.teardown()
	ground:Destroy()
	characterA:Destroy()
	characterB:Destroy()
	characterC:Destroy()
	if stumpA.Parent ~= nil then stumpA:Destroy() end
	if stumpB.Parent ~= nil then stumpB:Destroy() end
	if stumpC.Parent ~= nil then stumpC:Destroy() end
	if stumpD.Parent ~= nil then stumpD:Destroy() end
end