--!strict
-- Defensive tests for ChopService using fake profile state and temporary world fixtures.
-- No client, DataStore, real player profile or visual asset is used.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local Config = require(ReplicatedStorage.Shared.Config)
local ChopService = require(script.Parent.Parent.ChopService)
local TreeService = require(script.Parent.Parent.TreeService)
local Net = require(script.Parent.Parent.Net)

local function makeCharacter(position: Vector3): (Model, Humanoid)
	local character = Instance.new("Model")
	character.Name = "ChopTestCharacter"
	local root = Instance.new("Part")
	root.Name = "HumanoidRootPart"
	root.Anchored = true
	root.CanCollide = false
	root.Position = position
	root.Parent = character
	local humanoid = Instance.new("Humanoid")
	humanoid.Parent = character
	character.Parent = Workspace
	return character, humanoid
end

local function makeTree(name: string, position: Vector3): Model
	local model = Instance.new("Model")
	model.Name = name
	local root = Instance.new("Part")
	root.Name = "TreeQueryPart"
	root.Anchored = true
	root.Position = position
	root.Parent = model
	model.Parent = Workspace
	return model
end

local function makeMockPlayer(name: string, userId: number, character: Model): any
	return {
		Name = name,
		UserId = userId,
		Parent = Players,
		Character = character,
	}
end

return function(TestKit: any)
	TestKit.module("Chop")
	TreeService.init()
	ChopService.init()

	local registration = Net.registered.SwingAxe
	TestKit.check(
		"MOCK",
		"SwingAxe is registered through the shared Net router with one Model argument",
		type(registration) == "table"
			and #registration.args == 1
			and registration.args[1](Instance.new("Model"))
			and registration.rate.count == Config.RateLimits.SwingAxe.count
			and registration.rate.per == Config.RateLimits.SwingAxe.per
	)

	local character, humanoid = makeCharacter(Vector3.zero)
	local player = makeMockPlayer("ChopTester", 11001, character)
	local profile = { axeTier = 1, ownedAxes = { ["1"] = true } }
	ChopService._test.setDataProvider(function(candidate)
		return if candidate == player then profile else nil
	end)
	local now = 100
	ChopService._test.setClock(function()
		return now
	end)
	ChopService._test.setRangeOverride(10)
	ChopService._test.setDamageApplier(TreeService._test.applyDamageUnchecked)

	local commonTree = makeTree("CommonChopFixture", Vector3.new(0, 0, -5))
	local commonId = TreeService._test.registerTree(commonTree, 1, "Common", "Moss Oak")
	local accepted, acceptedReason, firstHit = ChopService._test.process(player, commonTree)
	local afterFirst = TreeService.getTreeInfo(commonTree)
	TestKit.check(
		"MOCK",
		"valid Tier 1 axe swing applies server-calculated damage",
		commonId ~= nil and accepted and acceptedReason == "accepted"
			and firstHit ~= nil and firstHit.acceptedDamage == 10
			and afterFirst ~= nil and afterFirst.currentHealth == 40
	)

	local cooldownOk, cooldownReason = ChopService._test.process(player, commonTree)
	TestKit.check(
		"MOCK",
		"server-enforced 0.6 second swing cooldown rejects an immediate repeat",
		not cooldownOk and cooldownReason == "swing is on cooldown"
	)

	now += 0.61
	local secondOk, _, secondHit = ChopService._test.process(player, commonTree)
	TestKit.check(
		"MOCK",
		"a swing is accepted after the approved cooldown",
		secondOk and secondHit ~= nil and secondHit.acceptedDamage == 10
	)

	local unownedCharacter, _ = makeCharacter(Vector3.zero)
	local unownedPlayer = makeMockPlayer("UnownedAxeTester", 11002, unownedCharacter)
	ChopService._test.setDataProvider(function(candidate)
		if candidate == unownedPlayer then
			return { axeTier = 2, ownedAxes = { ["1"] = true } }
		end
		return profile
	end)
	local unownedOk, unownedReason = ChopService._test.process(unownedPlayer, commonTree)
	TestKit.check(
		"MOCK",
		"an equipped axe tier not present in ownedAxes is rejected",
		not unownedOk and unownedReason == "equipped axe is not owned"
	)

	local tierThreeTree = makeTree("TierThreeChopFixture", Vector3.new(0, 0, -5))
	local tierThreeId = TreeService._test.registerTree(tierThreeTree, 3, "Common", "Dune Palm")
	ChopService._test.setDataProvider(function()
		return { axeTier = 1, ownedAxes = { ["1"] = true } }
	end)
	local tooLowOk, tooLowReason = ChopService._test.process(player, tierThreeTree)
	TestKit.check(
		"MOCK",
		"D56 rejects an axe more than one tier below the ordinary tree",
		tierThreeId ~= nil and not tooLowOk and tooLowReason == "axe tier is too low for this ordinary tree"
	)

	ChopService._test.setDataProvider(function()
		return { axeTier = 2, ownedAxes = { ["1"] = true, ["2"] = true } }
	end)
	ChopService._test.setLineOfSightOverride(function()
		return true
	end)
	now += 0.61
	local eligibleOk, _, eligibleHit = ChopService._test.process(player, tierThreeTree)
	TestKit.check(
		"MOCK",
		"D56 allows an axe exactly one tier below the ordinary tree",
		eligibleOk and eligibleHit ~= nil and eligibleHit.acceptedDamage == 30
	)

	local rangeTree = makeTree("RangeChopFixture", Vector3.new(0, 0, -5))
	local rangeId = TreeService._test.registerTree(rangeTree, 1, "Common", "Moss Oak")
	ChopService._test.setRangeOverride(1)
	local rangeOk, rangeReason = ChopService._test.process(player, rangeTree)
	TestKit.check(
		"MOCK",
		"targets beyond the configured test reach are rejected",
		rangeId ~= nil and not rangeOk and rangeReason == "tree is out of axe reach"
	)

	ChopService._test.setRangeOverride(10)
	ChopService._test.setLineOfSightOverride(function()
		return false
	end)
	local blockedOk, blockedReason = ChopService._test.process(player, rangeTree)
	TestKit.check(
		"MOCK",
		"server line-of-sight rejection prevents chopping through an obstruction",
		not blockedOk and blockedReason == "tree is not in line of sight"
	)

	ChopService._test.setLineOfSightOverride(nil)
	local blocker = Instance.new("Part")
	blocker.Name = "TemporaryLOSBlocker"
	blocker.Anchored = true
	blocker.Size = Vector3.new(5, 5, 1)
	blocker.Position = Vector3.new(0, 0, -2.5)
	blocker.Parent = Workspace
	local serverLosOk, serverLosReason = ChopService._test.process(player, rangeTree)
	TestKit.check(
		"STUDIO",
		"the server raycast rejects a tree hidden behind a Workspace obstruction",
		not serverLosOk and serverLosReason == "tree is not in line of sight"
	)
	blocker:Destroy()

	ChopService._test.setRangeOverride(nil)
	local noRangeOk, noRangeReason = ChopService._test.process(player, rangeTree)
	TestKit.check(
		"MOCK",
		"chopping fails closed while approved AxeRangeStuds is absent",
		not noRangeOk and noRangeReason == "axe reach is not configured"
	)

	ChopService._test.setRangeOverride(10)
	ChopService._test.setDataProvider(function()
		return nil
	end)
	local noProfileOk, noProfileReason = ChopService._test.process(player, rangeTree)
	TestKit.check(
		"MOCK",
		"chopping is rejected when a player profile is not ready",
		not noProfileOk and noProfileReason == "profile is not ready"
	)

	ChopService._test.setDataProvider(function()
		return profile
	end)
	humanoid.Health = 0
	local deadOk, deadReason = ChopService._test.process(player, rangeTree)
	TestKit.check(
		"MOCK",
		"dead characters cannot submit a valid chop",
		not deadOk and deadReason == "character is not alive or ready"
	)

	ChopService._test.reset()
	TreeService._test.reset()
	TreeService._test.teardown()
	ChopService._test.teardown()
	character:Destroy()
	unownedCharacter:Destroy()
	commonTree:Destroy()
	tierThreeTree:Destroy()
	rangeTree:Destroy()
end