--!strict
-- MOCK/STUDIO regression checks for BatService's approved fail-closed gate.
-- Successful combat geometry is deliberately not guessed. No assets or live profiles are used.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Config = require(ReplicatedStorage.Shared.Config)
local BatService = require(script.Parent.Parent.BatService)
local Net = require(script.Parent.Parent.Net)

return function(TestKit: any)
	TestKit.module("Bat")

	Net.init()
	-- Main owns service initialization; the shared router is already booted in this harness.

	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local swingBatRemote = remotes and remotes:FindFirstChild("SwingBat")
	TestKit.check(
		"STUDIO",
		"SwingBat is registered as a RemoteEvent through the shared Net router",
		swingBatRemote ~= nil and swingBatRemote:IsA("RemoteEvent")
	)

	local attacker = {
		Name = "BatGeometryGateTest",
		UserId = 22001,
		Parent = Players,
		attributes = {},
	}
	function attacker:GetAttribute(attributeName: string): any
		return self.attributes[attributeName]
	end
	function attacker:SetAttribute(attributeName: string, value: any)
		self.attributes[attributeName] = value
	end

	local now = 200
	local dropCalls = 0
	BatService._test.setClock(function() return now end)
	BatService._test.setPlayersProvider(function() return { attacker } end)
	BatService._test.setDropper(function()
		dropCalls += 1
		return false
	end)

	local firstOk, firstReason = BatService._test.process(attacker)
	local secondOk, secondReason = BatService._test.process(attacker)
	TestKit.check(
		"MOCK",
		"bat attacks fail closed while owner-approved range and cone are absent",
		not firstOk
			and firstReason == "bat attack geometry is not configured"
			and not secondOk
			and secondReason == "bat attack geometry is not configured"
			and Config.Bat.BatRangeStuds == nil
			and Config.Bat.ConeHalfAngleDegrees == nil
	)
	TestKit.check(
		"MOCK",
		"rejected attacks do not apply cooldown, immunity, ragdoll or a stump drop",
		not BatService._test.isRagdolled(attacker)
			and attacker.attributes.BatVictimImmuneUntil == nil
			and dropCalls == 0
	)

	BatService._test.teardown()
	BatService._test.reset()
end