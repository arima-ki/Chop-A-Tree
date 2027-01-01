# Version 84 Source Snapshot — Batch 02

Place `ChopATree_Phase0_Test`, PlaceId `122381743902063`, UniverseId `10787052135`, place version `84`. Captured from Rustudio Edit DataModel on 2026-12-31. Source line-number prefixes removed only.


## ServerScriptService.Server.Main (Script)

```luau
--!strict
-- Server entry point. Services start in this fixed order.
local server = script.Parent
require(server.Loader).boot({
	server.Net,
	server.PlotService,
	server.Data,
	server.Analytics,
	server.ReceiptService,
	server.TreeService,
	server.ChopService,
	server.CarryService,
	server.BatService,
	server.IncomeService,
	server.PlantingService,
}, game:GetService("Players"))
```


## ServerScriptService.Server.Phase0Tests (Script)

```luau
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
for _, moduleName in ipairs({
	"CoreTests",
	"NetTests",
	"DataTests",
	"AnalyticsTests",
	"ReceiptTests",
	"TreeServiceTests",
	"ChopServiceTests",
	"CarryServiceTests",
	"BatServiceTests",
	"IncomeServiceTests",
	"PlantingServiceTests",
}) do
	TestKit.module((moduleName:gsub("Tests$", "")))
	local ok, err = pcall(function()
		require(tests[moduleName])({ player = player })
	end)
	if not ok then
		TestKit.check("STUDIO", "module ran to completion", false, tostring(err))
	end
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
```


## ServerScriptService.Server.Tests.TestKit (ModuleScript)

```luau
--!strict
-- Result reporting for the Phase 0 tests. Tags: MOCK (fake or in-memory stand-ins), STUDIO (real Roblox services
-- inside a Studio run), LIVE-ONLY (cannot be proven in Studio: always SKIP with the reason, never PASS).
local TestKit = {}

type Counts = { PASS: number, FAIL: number, SKIP: number }
local total: Counts = { PASS = 0, FAIL = 0, SKIP = 0 }
local byModule: { [string]: Counts } = {}
local order: { string } = {}
local current = "?"

function TestKit.module(name: string)
	current = name
	if byModule[name] == nil then
		byModule[name] = { PASS = 0, FAIL = 0, SKIP = 0 }
		table.insert(order, name)
	end
end

local function emit(status: "PASS" | "FAIL" | "SKIP", tag: string, name: string, detail: string?)
	total[status] += 1
	byModule[current][status] += 1
	local line = ("[Phase0] %s [%s] %s: %s%s"):format(status, tag, current, name, detail and (" - " .. detail) or "")
	if status == "FAIL" then
		warn(line)
	else
		print(line)
	end
end

function TestKit.check(tag: string, name: string, condition: boolean, detail: string?)
	if condition then
		emit("PASS", tag, name, nil)
	else
		emit("FAIL", tag, name, detail)
	end
end

function TestKit.skip(tag: string, name: string, reason: string)
	emit("SKIP", tag, name, reason)
end

function TestKit.info(message: string)
	print(("[Phase0] INFO  %s: %s"):format(current, message))
end

function TestKit.summary()
	for _, name in ipairs(order) do
		local c = byModule[name]
		print(("[Phase0] MODULE %-10s pass %d  fail %d  skip %d"):format(name, c.PASS, c.FAIL, c.SKIP))
	end
	print(("[Phase0] DONE  %d passed, %d failed, %d skipped"):format(total.PASS, total.FAIL, total.SKIP))
end

return TestKit
```


## ServerScriptService.Server.Tests.Fakes (ModuleScript)

```luau
--!strict
-- Fake players, profiles and stores that drive the real Data module without Roblox services or a DataStore.
-- Everything here is [MOCK]: it proves our module logic, not ProfileStore or DataStore behaviour.
local Players = game:GetService("Players")
local Data = require(script.Parent.Parent.Data)

local Fakes = {}

local function deepCopy(value: any): any
	if type(value) ~= "table" then
		return value
	end
	local copy = {}
	for k, v in pairs(value) do
		copy[k] = deepCopy(v)
	end
	return copy
end
Fakes.deepCopy = deepCopy

-- A complete profile as version 1 saved it. overrides replaces fields; missing removes them.
function Fakes.v1Profile(overrides: { [string]: any }?, missing: string?): any
	local profile: any = {
		version = 1, coins = 0, lastCreditedAt = 0, axeTier = 1, stationTier = 1, runMultiplierLevel = 0, sp = 0,
		speedBoost = { tier = 0, remaining = 0 }, purchases = {}, stumps = {}, seeds = {}, specimens = {},
		plot = { expansion = 0, planted = {}, totems = {} }, encyclopedia = {}, goals = {},
		season = { id = 0, points = 0 }, queue = {}, onboarding = { done = {} }, stats = {},
	}
	for key, value in pairs(overrides or {}) do
		profile[key] = value
	end
	if missing ~= nil then
		profile[missing] = nil
	end
	return profile
end

local nextUserId = -1000

-- A plain table with the members Data uses. Kick behaves like a real one: the player leaves, then PlayerRemoving
-- (here: the release seam) runs on the next step.
function Fakes.player(name: string): any
	nextUserId -= 1
	local fake: any = { Name = name, UserId = nextUserId, Parent = Players, kicked = nil }
	function fake:Kick(message: string)
		self.kicked = message
		self.Parent = nil
		task.defer(Data._test.release, self)
	end
	return fake
end

-- Saves: "ok" confirms the current data, "stale" first reports the old snapshot then the current one,
-- "never" never reports (a save that does not complete).
function Fakes.profile(data: any): any
	local ended = Instance.new("BindableEvent")
	local saved = Instance.new("BindableEvent")
	local profile: any = {
		Data = data,
		stale = deepCopy(data),
		endCalls = 0,
		saveCalls = 0,
		userIds = {},
		reconciled = false,
		saveMode = "ok",
	}
	profile.OnSessionEnd = {
		Connect = function(_self: any, fn: () -> ())
			return ended.Event:Connect(fn)
		end,
	}
	profile.OnAfterSave = {
		Connect = function(_self: any, fn: (snapshot: any) -> ())
			return saved.Event:Connect(fn)
		end,
	}
	function profile:AddUserId(userId: number)
		table.insert(self.userIds, userId)
	end
	function profile:Reconcile()
		self.reconciled = true
		self.reconcileSnapshot = deepCopy(self.Data)
	end
	function profile:EndSession()
		self.endCalls += 1
		ended:Fire()
	end
	function profile:LoseSession() -- the lock was lost
		ended:Fire()
	end
	function profile:Save()
		self.saveCalls += 1
		if self.saveMode == "ok" then
			saved:Fire(deepCopy(self.Data))
		elseif self.saveMode == "stale" then
			saved:Fire(deepCopy(self.stale))
			task.delay(0.05, function()
				saved:Fire(deepCopy(self.Data))
			end)
		end
	end
	return profile
end

-- behavior: "ok", "slowOk" (profile arrives after 0.1 s), "nil" (load fails), "error" (store throws),
-- "wait" (blocks on the session lock until Cancel), "badVersion" (newer than this server), "oldVersion" (version zero), "legacyV1" and "missingVersion".
function Fakes.store(behavior: string): any
	local store: any = { startCalls = 0, behavior = behavior, lastProfile = nil, keys = {} }
	function store:StartSessionAsync(key: string, params: any)
		self.startCalls += 1
		table.insert(self.keys, key)
		local b = self.behavior
		if b == "error" then
			error("DataStore unavailable")
		elseif b == "nil" then
			return nil
		elseif b == "wait" then
			while not params.Cancel() do
				task.wait(0.02)
			end
			return nil
		end
		if b == "slowOk" then
			task.wait(0.1)
		end
		local data = Data.newTemplate()
		if b == "badVersion" then
			data.version = 99
		elseif b == "oldVersion" then
			data.version = 0
		elseif b == "legacyV1" then
			data.version = 1
			data.treeIndex = nil
			data.petIndex = nil
			data.ownedAxes = nil
			data.speedLevel = nil
			data.luckBoost = nil
			data.pendingPurchases = nil
			data.stationTier = 1
			data.runMultiplierLevel = 0
			data.sp = 0
			data.encyclopedia = {
				LegacySentinel = { marker = "preserve-exactly", nested = { count = 17 } },
			}
		elseif b == "missingVersion" then
			data.version = nil
		end
		local profile = Fakes.profile(data)
		self.lastProfile = profile
		return profile
	end
	return store
end

-- Runs fn with the fake store installed, then always restores the previous store.
function Fakes.withStore(store: any, fn: () -> ())
	local previous = Data._test.getStore()
	Data._test.setStore(store)
	local ok, err = pcall(fn)
	Data._test.setStore(previous)
	if not ok then
		error(err, 0)
	end
end

return Fakes
```


## ServerScriptService.Server.Tests.FixtureLog (ModuleScript)

```luau
--!strict
return {} :: { string }
```


## ServerScriptService.Server.Tests.FixtureA (ModuleScript)

```luau
--!strict
local log = require(script.Parent.FixtureLog)
return {
	init = function() table.insert(log, "A.init") end,
	start = function() table.insert(log, "A.start") end,
}
```


## ServerScriptService.Server.Tests.FixtureB (ModuleScript)

```luau
--!strict
local log = require(script.Parent.FixtureLog)
return {
	init = function() table.insert(log, "B.init") end,
	start = function() table.insert(log, "B.start") end,
}
```


## ServerScriptService.Server.Tests.FixtureFailInit (ModuleScript)

```luau
--!strict
return {
	init = function() error("init boom") end,
}
```
