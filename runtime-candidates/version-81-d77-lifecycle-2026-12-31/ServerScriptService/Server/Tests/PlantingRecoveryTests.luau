--!strict
-- D77 rejoin recovery tests. Uses a fake ProfileStore profile and isolated test player only.
local Players = game:GetService("Players")
local server = script.Parent.Parent
local Data = require(server.Data)
local BranchLuckService = require(server.BranchLuckService)
local PlantingService = require(server.PlantingService)

local function signal()
	local listeners = {}
	local result = {}
	function result:Connect(callback)
		local connection = { connected = true }
		function connection:Disconnect()
			self.connected = false
		end
		table.insert(listeners, { callback = callback, connection = connection })
		return connection
	end
	function result:Fire(...)
		for _, entry in ipairs(listeners) do
			if entry.connection.connected then entry.callback(...) end
		end
	end
	return result
end

local function deepCopy(value: any): any
	if type(value) ~= "table" then return value end
	local copy = {}
	for key, child in pairs(value) do copy[deepCopy(key)] = deepCopy(child) end
	return copy
end

return function(TestKit: any)
	TestKit.module("PlantingRecovery")
	PlantingService._test.reset()
	BranchLuckService.init()

	local previousStore = Data._test.getStore()
	local profileData = Data.newTemplate()
	local watering = {
		id = "recovery-watering-001",
		speciesName = "Moss Oak",
		rarity = "Common",
		biomeTier = 1,
		Stage = "Watering",
		SeedLuck = { OnlineSeconds = 0, OfflineSecondsCredited = 0, LastCheckpointAtUnix = 9000 },
		Watering = { AcceptedAtUnix = 10000, LockedLuckValue = 4, LockedLuckSource = "Weather", RolledSize = "Large" },
		mutations = {},
		position = { x = 0, y = 2, z = 0 },
		yawDegrees = 0,
		plantedAt = 9000,
		plotId = "Plot_01",
	}
	local growingPending = {
		id = "recovery-growing-pending-002",
		speciesName = "Moss Oak",
		rarity = "Common",
		biomeTier = 1,
		Stage = "Growing",
		size = "Medium",
		sizeMultiplier = 1.5,
		GrowingStartedAtUnix = 8000,
		GrowingCommitPending = true,
		Watering = { AcceptedAtUnix = 7900, LockedLuckValue = 3, LockedLuckSource = "BranchLuck", RolledSize = "Medium" },
		mutations = {},
		position = { x = 3, y = 2, z = 0 },
		yawDegrees = 0,
		plantedAt = 7000,
		plotId = "Plot_01",
	}
	table.insert(profileData.plot.planted, watering)
	table.insert(profileData.plot.planted, growingPending)

	local onSave, onAfterSave, onSessionEnd = signal(), signal(), signal()
	local savedSnapshot: any = nil
	local profile: any = {
		Data = profileData,
		OnSave = onSave,
		OnAfterSave = onAfterSave,
		OnSessionEnd = onSessionEnd,
	}
	function profile:AddUserId(_userId: number) end
	function profile:Reconcile() end
	function profile:Save()
		self.OnSave:Fire()
		savedSnapshot = deepCopy(self.Data)
		self.OnAfterSave:Fire(savedSnapshot)
	end
	function profile:EndSession()
		self.OnSessionEnd:Fire()
	end

	local player: any = { Name = "PlantingRecoveryTest", UserId = 53001, Parent = Players }
	function player:Kick(_message: string)
		self.Parent = nil
	end
	local fakeStore = {}
	function fakeStore:StartSessionAsync(_key: string, _params: any)
		return profile
	end

	local loadOk, loadError = pcall(function()
		Data._test.setStore(fakeStore)
		Data._test.load(player)
	end)
	Data._test.setStore(previousStore)
	TestKit.check(
		"MOCK",
		"isolated fake profile loads through the real Data migration path",
		loadOk and Data.get(player) == profileData,
		tostring(loadError)
	)

	if loadOk and Data.get(player) == profileData then
		local recovered, recoveryError = pcall(function()
			return PlantingService._test.recoverWateringRecords(player, profileData)
		end)
		TestKit.check(
			"MOCK",
			"saved Watering record resumes as Growing from its locked size and confirms the pending marker",
			recovered and recoveryError == true
				and watering.Stage == "Growing"
				and watering.size == "Large"
				and watering.sizeMultiplier == 2.5
				and watering.GrowingCommitPending == nil
				and savedSnapshot ~= nil
				and savedSnapshot.plot.planted[1].Stage == "Growing"
				and savedSnapshot.plot.planted[1].size == "Large"
				and savedSnapshot.plot.planted[1].GrowingCommitPending == true
		)
		TestKit.check(
			"MOCK",
			"already-Growing pending record preserves its committed size and start time",
			growingPending.Stage == "Growing"
				and growingPending.size == "Medium"
				and growingPending.sizeMultiplier == 1.5
				and growingPending.GrowingStartedAtUnix == 8000
				and growingPending.GrowingCommitPending == nil
				and savedSnapshot ~= nil
				and savedSnapshot.plot.planted[2].GrowingCommitPending == true
				and savedSnapshot.plot.planted[2].GrowingStartedAtUnix == 8000
		)
	end

	if Data.get(player) ~= nil then Data._test.release(player) end
	PlantingService._test.reset()
end
