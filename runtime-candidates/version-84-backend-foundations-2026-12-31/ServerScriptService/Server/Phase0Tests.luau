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

-- Wait for Data.init() to select its store before touching any player profile.
local deadline = os.clock() + 10
while Data._test.getStore() == nil and os.clock() < deadline do
	task.wait(0.1)
end
assert(Data._test.getStore() ~= nil, "[Phase0] refusing to run: Data.init() did not finish")
assert(Data._test.storeIsMock(), "[Phase0] refusing to run: ProfileStore.Mock was not selected")

local ProfileStore = require(server.Packages.ProfileStore)
assert(
	ProfileStore.DataStoreState == "NoAccess",
	"[Phase0] refusing to run: the live ProfileStore DataStore path is not disabled"
)

local player = Players:GetPlayers()[1] or Players.PlayerAdded:Wait()
Data.waitFor(player)
task.wait(1) -- let every service finish init()

TestKit.module("Safety")
TestKit.check("STUDIO", "Data selected the in-memory ProfileStore mock", Data._test.storeIsMock())
TestKit.check("STUDIO", "ProfileStore live DataStore access is disabled for this candidate", ProfileStore.DataStoreState == "NoAccess")

local started = os.clock()
-- Context suites receive { player }; fixture suites receive the TestKit API.
for _, moduleName in ipairs({ "CoreTests", "NetTests", "DataTests", "AnalyticsTests", "ReceiptTests" }) do
	TestKit.module((moduleName:gsub("Tests$", "")))
	local ok, err = pcall(function() require(tests[moduleName])({ player = player }) end)
	if not ok then TestKit.check("STUDIO", "context suite ran to completion", false, tostring(err)) end
end
for _, moduleName in ipairs({
	"TreeServiceTests", "ChopServiceTests", "CarryServiceTests", "BatServiceTests",
	"IncomeServiceTests", "PlantingServiceTests", "PlantingRecoveryTests", "BranchLuckServiceTests", "WateringServiceTests", "BranchConverterServiceTests", "ProfileSchemaV3MigrationTests",
}) do
	TestKit.module((moduleName:gsub("Tests$", "")))
	local ok, err = pcall(function() require(tests[moduleName])(TestKit) end)
	if not ok then TestKit.check("STUDIO", "fixture suite ran to completion", false, tostring(err)) end
end

-- Dedicated P1-A4 security regression checks use the real Studio Player and Net seams.
TestKit.module("NetRateStrikePolicy")
local netOk, netResult = pcall(function()
	return require(tests.NetRateStrikePolicyTests)()
end)
if netOk then
	for _, item in ipairs(netResult.checks) do
		TestKit.check("STUDIO", item.name, item.passed)
	end
else
	TestKit.check("STUDIO", "P1-A4 rate-strike policy suite completed", false, tostring(netResult))
end

-- Suites that return their own result list, and the plot allocator.
for _, moduleName in ipairs({ "AnalyticsMockTests", "ReceiptLedgerTests" }) do
	TestKit.module((moduleName:gsub("Tests$", "")))
	local ok, result = pcall(function()
		return require(tests[moduleName])()
	end)
	if ok then
		for _, item in ipairs(result.checks) do
			TestKit.check("MOCK", item.name, item.passed, item.detail)
		end
	else
		TestKit.check("STUDIO", moduleName .. " ran to completion", false, tostring(result))
	end
end
local plotOk, plotErr = pcall(function()
	require(tests.PlotServiceTests)(TestKit)
end)
if not plotOk then
	TestKit.check("STUDIO", "PlotServiceTests ran to completion", false, tostring(plotErr))
end

print(("[Phase0] runtime %.1f s"):format(os.clock() - started))
TestKit.summary()