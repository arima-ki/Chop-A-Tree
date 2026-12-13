--!strict
-- Phase 0 acceptance tests. Disabled by default.
-- Run: set Enabled = true, press Play, read Output for "[Phase0]", then set Enabled = false again.
-- Safe by construction: Studio only, mock store only, fake players and isolated test stores, no production keys.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local server = script.Parent
local tests = server.Tests
local TestKit = require(tests.TestKit)
local Config = require(ReplicatedStorage.Shared.Config)
local Data = require(server.Data)

assert(RunService:IsStudio(), "Phase0Tests run in Studio only")
assert(Config.Data.UseLiveStoreInStudio == false, "refusing to run: Config.Data.UseLiveStoreInStudio must be false")

local player = Players:GetPlayers()[1] or Players.PlayerAdded:Wait()
Data.waitFor(player)
task.wait(1) -- let every service finish init()

local started = os.clock()
for _, moduleName in ipairs({ "CoreTests", "NetTests", "DataTests", "AnalyticsTests", "ReceiptTests" }) do
	TestKit.module((moduleName:gsub("Tests$", "")))
	local ok, err = pcall(function()
		require(tests[moduleName])({ player = player })
	end)
	if not ok then
		TestKit.check("STUDIO", "module ran to completion", false, tostring(err))
	end
end
print(("[Phase0] runtime %.1f s"):format(os.clock() - started))
TestKit.summary()
