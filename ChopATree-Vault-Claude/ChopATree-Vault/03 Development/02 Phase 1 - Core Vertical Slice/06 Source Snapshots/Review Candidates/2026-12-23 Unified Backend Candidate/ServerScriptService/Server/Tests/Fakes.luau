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
		plot = { expansion = 0, planted = {}, totems = {}, pedestals = {} }, encyclopedia = {}, goals = {},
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