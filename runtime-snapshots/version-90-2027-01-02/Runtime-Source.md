# Runtime source delta — Rustudio PlaceVersion 90

This is an **incremental source snapshot**, not a full place export. It contains only the runtime ModuleScript changed after the Version 89 snapshot archived by PR #135.

Unchanged runtime modules remain represented by the Version 89 snapshot:
- `runtime-snapshots/version-89-2027-01-02/Runtime-Source.md`
- merged baseline commit `7d8638d22a534433ba123d723bf12625d51539b1`

## `ServerScriptService.Server.WateringService`

```lua
--!strict
-- D77/C58-C60 server-side Watering transaction.
-- Missing Pot asset adapter and approved reach intentionally fail closed.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(script.Parent.Net)
local Data = require(script.Parent.Data)
local PlotService = require(script.Parent.PlotService)
local BranchLuckService = require(script.Parent.BranchLuckService)
local IncomeService = require(script.Parent.IncomeService)
local SpecimenTransitionService = require(script.Parent.SpecimenTransitionService)

local WateringService = {}
local busy: { [Player]: { [string]: boolean } } = {}
local retries: { [Player]: { [string]: number } } = {}
local growthTimers: { [Player]: { [string]: boolean } } = {}
local presented: { [Player]: { [string]: boolean } } = {}
local connections: { RBXScriptConnection } = {}
local started = false

local dataProvider: (player: any) -> any? = function(player: Player) return Data.get(player) end
local saveProvider: (player: any, check: (saved: any) -> boolean) -> boolean =
	function(player: Player, check) return Data.saveConfirmed(player, check) end
local plotProvider = {
	getPlotId = function(player: any) return PlotService.getPlotId(player) end,
	isOwner = function(player: any, id: string) return PlotService.isOwner(player, id) end,
	getPlotModel = function(player: any) return PlotService.getPlotModel(player) end,
}
local potValidator: (player: any) -> boolean = function() return false end
local reachOverride: number? = nil
local modelProvider: (id: string) -> Model? = function(id: string)
	local folder = Workspace:FindFirstChild("PlantedTrees")
	if folder == nil or not folder:IsA("Folder") then return nil end
	for _, child in ipairs(folder:GetChildren()) do
		if child:IsA("Model") and child:GetAttribute("PlantedSpecimenId") == id then return child end
	end
	return nil
end
local luckProvider: (player: any, profile: any, record: any) -> any = function() return {} end
local timeProvider: () -> number = os.time
local delayProvider: (number, () -> ()) -> () = function(seconds, callback) task.delay(seconds, callback) end
local rollProvider: (luck: number) -> any? = function(luck: number) return BranchLuckService.rollSize(luck) end

local function finite(value: any): boolean
	return type(value) == "number" and value == value and value > -math.huge and value < math.huge
end

local function whole(value: any, minimum: number, maximum: number): boolean
	return finite(value) and value % 1 == 0 and value >= minimum and value <= maximum
end

local function findRecord(profile: any, id: string): any?
	if type(profile) ~= "table" or type(profile.plot) ~= "table" or type(profile.plot.planted) ~= "table" then return nil end
	for _, record in ipairs(profile.plot.planted) do
		if type(record) == "table" and record.id == id then return record end
	end
	return nil
end

local function getCharacterRoot(player: any): BasePart?
	local character = player.Character
	if typeof(character) ~= "Instance" or not character:IsA("Model") then return nil end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local root = character:FindFirstChild("HumanoidRootPart")
	if humanoid == nil or not humanoid:IsA("Humanoid") or humanoid.Health <= 0 then return nil end
	if root == nil or not root:IsA("BasePart") then return nil end
	return root
end

local function getReach(): number?
	if reachOverride ~= nil then return if finite(reachOverride) and reachOverride > 0 then reachOverride else nil end
	local watering = (Config :: any).Watering
	local value = if type(watering) == "table" then watering.WaterReachStuds else nil
	if not finite(value) or value <= 0 then return nil end
	return value
end

local function hasPaidLuck(profile: any): boolean
	local boost = profile.luckBoost
	return type(boost) == "table"
		and whole(boost.tier, 0, Config.Data.MaxLuckBoostTier)
		and boost.tier >= 2
		and finite(boost.remaining)
		and boost.remaining > 0
end

local function busyFor(player: Player, id: string): boolean
	local ids = busy[player]
	return ids ~= nil and ids[id] == true
end

local function setBusy(player: Player, id: string, value: boolean)
	local ids = busy[player]
	if ids == nil then
		if not value then return end
		ids = {}
		busy[player] = ids
	end
	ids[id] = if value then true else nil
	if next(ids) == nil then busy[player] = nil end
end

local function validateTarget(player: any, record: any, id: string): (Model?, string?)
	local plotId = plotProvider.getPlotId(player)
	if type(plotId) ~= "string" or plotId == "" or not plotProvider.isOwner(player, plotId) then
		return nil, "plot ownership is invalid"
	end
	if record.plotId ~= plotId then return nil, "specimen is not in the owned plot" end
	local plotModel = plotProvider.getPlotModel(player)
	if typeof(plotModel) ~= "Instance" or not plotModel:IsA("Model") or not plotModel:IsDescendantOf(Workspace) then
		return nil, "owned plot model is unavailable"
	end
	local modelOk, model = pcall(modelProvider, id)
	if not modelOk or model == nil or not model:IsA("Model") or not model:IsDescendantOf(Workspace) then
		return nil, "Branch model is unavailable"
	end
	if model:GetAttribute("PlantedSpecimenId") ~= id
		or model:GetAttribute("OwnerUserId") ~= player.UserId
		or model:GetAttribute("PlotId") ~= plotId
		or model:GetAttribute("PrePlantedBranch") ~= true then
		return nil, "Branch identity or ownership does not match"
	end
	local root = getCharacterRoot(player)
	if root == nil then return nil, "character is not alive or ready" end
	local reach = getReach()
	if reach == nil then return nil, "approved Watering reach is not configured" end
	if (root.Position - model:GetPivot().Position).Magnitude > reach then return nil, "Branch is outside Watering reach" end
	return model, nil
end

local function savedRecord(saved: any, id: string): any?
	return findRecord(saved, id)
end

local function sameMutationSet(left: any, right: any): boolean
	if left == nil then left = {} end
	if right == nil then right = {} end
	if type(left) ~= "table" or type(right) ~= "table" or #left ~= #right then return false end
	local counts: { [string]: number } = {}
	for _, name in ipairs(left) do
		if type(name) ~= "string" or name == "" then return false end
		counts[name] = (counts[name] or 0) + 1
	end
	for _, name in ipairs(right) do
		if type(name) ~= "string" or name == "" or counts[name] == nil then return false end
		counts[name] -= 1
		if counts[name] < 0 then return false end
	end
	for _, count in pairs(counts) do if count ~= 0 then return false end end
	return true
end

local function wateringSaveMatches(saved: any, id: string, expected: any): boolean
	local record = savedRecord(saved, id)
	if record == nil or record.Stage ~= "Watering" or type(record.Watering) ~= "table" then return false end
	return record.Watering.AcceptedAtUnix == expected.AcceptedAtUnix
		and record.Watering.LockedLuckValue == expected.LockedLuckValue
		and record.Watering.LockedLuckSource == expected.LockedLuckSource
		and record.Watering.RolledSize == expected.RolledSize
		and sameMutationSet(record.mutations, expected.mutations)
end

local function growingSaveMatches(saved: any, id: string, expected: any): boolean
	local record = savedRecord(saved, id)
	if record == nil or record.Stage ~= "Growing" or record.GrowingCommitPending ~= true
		or record.size ~= expected.size
		or record.sizeMultiplier ~= expected.sizeMultiplier
		or record.GrowingStartedAtUnix ~= expected.GrowingStartedAtUnix
		or type(record.Watering) ~= "table"
		or record.Watering.RolledSize ~= expected.size then
		return false
	end
	if expected.treeIndexSpeciesName ~= nil then
		local index = type(saved.treeIndex) == "table" and saved.treeIndex[expected.treeIndexSpeciesName] or nil
		local wanted = expected.treeIndexEntry
		if type(index) ~= "table" or type(wanted) ~= "table"
			or index.firstUnlockedAt ~= wanted.firstUnlockedAt
			or index.rarity ~= wanted.rarity
			or index.baseIncomeMultiplier ~= wanted.baseIncomeMultiplier then
			return false
		end
	end
	return true
end

local function retryDelay(player: Player, id: string): number
	local byId = retries[player]
	if byId == nil then byId = {}; retries[player] = byId end
	local attempt = (byId[id] or 0) + 1
	byId[id] = attempt
	return math.min(60, 2 ^ math.min(attempt, 6))
end

local function sendCommitted(player: Player, id: string, watering: any)
	local byId = presented[player]
	if byId == nil then byId = {}; presented[player] = byId end
	if byId[id] then return end
	byId[id] = true
	if started and typeof(player) == "Instance" and player:IsA("Player") then
		Net.send("WateringCommitted", player, id, watering.RolledSize, watering.LockedLuckValue, watering.LockedLuckSource)
	end
end

local function scheduleGrowing(player: Player, id: string)
	local byId = growthTimers[player]
	if byId == nil then byId = {}; growthTimers[player] = byId end
	if byId[id] then return end
	byId[id] = true
	delayProvider(4.4, function()
		local current = growthTimers[player]
		if current ~= nil then
			current[id] = nil
			if next(current) == nil then growthTimers[player] = nil end
		end
		WateringService.completeGrowing(player, id)
	end)
end

local function persistWatering(player: Player, id: string, record: any): boolean
	if record.Stage ~= "Watering" or type(record.Watering) ~= "table" then return false end
	local watering = record.Watering
	local expected = {
		AcceptedAtUnix = watering.AcceptedAtUnix,
		LockedLuckValue = watering.LockedLuckValue,
		LockedLuckSource = watering.LockedLuckSource,
		RolledSize = watering.RolledSize,
		mutations = if type(record.mutations) == "table" then table.clone(record.mutations) else {},
	}
	local ok, confirmed = pcall(saveProvider, player, function(saved: any)
		return wateringSaveMatches(saved, id, expected)
	end)
	if ok and confirmed then
		local byId = retries[player]
		if byId ~= nil then byId[id] = nil end
		sendCommitted(player, id, watering)
		scheduleGrowing(player, id)
		return true
	end
	-- Keep the committed result locked in memory; retry the same roll, never reroll.
	delayProvider(retryDelay(player, id), function()
		if Data.get(player) ~= nil then WateringService.retryWateringCommit(player, id) end
	end)
	return false
end

function WateringService.water(player: any, id: string, allowTestPlayer: boolean?): (boolean, string, any?)
	if not allowTestPlayer and (typeof(player) ~= "Instance" or not player:IsA("Player")) then
		return false, "invalid sender", nil
	end
	if player.Parent ~= Players then return false, "sender has left", nil end
	if type(id) ~= "string" or id == "" or #id > 100 then return false, "invalid specimen identity", nil end
	if busyFor(player, id) then return false, "Watering request already in progress", nil end

	local profile = dataProvider(player)
	if type(profile) ~= "table" or type(profile.plot) ~= "table" or type(profile.plot.planted) ~= "table" then
		return false, "profile is not ready", nil
	end
	local record = findRecord(profile, id)
	if record == nil then return false, "specimen is not planted", nil end
	if record.Stage == "Growing" then return false, "specimen is already Growing", nil end
	if record.Stage == "Watering" then
		-- Idempotent retry of an already locked result does not require another Pot interaction.
		setBusy(player, id, true)
		local confirmed = persistWatering(player, id, record)
		setBusy(player, id, false)
		return confirmed, if confirmed then "watering committed" else "watering locked pending save", record.Watering
	end
	if record.Stage ~= "PrePlanted" then return false, "specimen is not PrePlanted", nil end
	local potOk, potEquipped = pcall(potValidator, player)
	if profile.wateringPot ~= true or not potOk or potEquipped ~= true then
		return false, "Watering Pot is not equipped", nil
	end
	local model, reason = validateTarget(player, record, id)
	if model == nil then return false, reason or "target invalid", nil end

	-- D95: mutation commits and Watering share one non-yielding specimen transition lock.
	if not SpecimenTransitionService.acquire(player, id) then
		return false, "specimen mutation or another transition is in progress", nil
	end
	setBusy(player, id, true)
	local luckOk, branchLuck = pcall(BranchLuckService.checkpointRecord, player, record)
	if not luckOk or branchLuck == nil then
		setBusy(player, id, false)
		SpecimenTransitionService.release(player, id)
		pcall(BranchLuckService.registerPlacedRecord, player, record)
		return false, "Branch Luck checkpoint failed", nil
	end

	local external = {}
	local providerOk, providerResult = pcall(luckProvider, player, profile, record)
	if providerOk and type(providerResult) == "table" then external = providerResult end
	local effectiveLuck, source = BranchLuckService.getEffectiveLuck(
		branchLuck,
		hasPaidLuck(profile),
		external.weatherLuck,
		external.petLuck,
		external.eventLuck,
		external.eventSource
	)
	if not finite(effectiveLuck) or effectiveLuck < 1 or type(source) ~= "string" or source == "" or #source > 40 then
		setBusy(player, id, false)
		SpecimenTransitionService.release(player, id)
		pcall(BranchLuckService.registerPlacedRecord, player, record)
		return false, "effective Watering Luck is invalid", nil
	end

	local rollOk, rolled, rollError = pcall(rollProvider, effectiveLuck)
	local definition = if rollOk and type(rolled) == "table" and type(rolled.name) == "string" then BranchLuckService.getSizeDefinition(rolled.name) else nil
	if definition == nil or not finite(rolled.multiplier) or definition.multiplier ~= rolled.multiplier then
		setBusy(player, id, false)
		SpecimenTransitionService.release(player, id)
		pcall(BranchLuckService.registerPlacedRecord, player, record)
		return false, if rollOk then (rollError or "server size roll failed") else "server size roll failed safely", nil
	end
	local timeOk, timeValue = pcall(timeProvider)
	local acceptedAt = if timeOk and finite(timeValue) then math.floor(timeValue) else -1
	if not whole(acceptedAt, 0, math.huge) then
		setBusy(player, id, false)
		SpecimenTransitionService.release(player, id)
		pcall(BranchLuckService.registerPlacedRecord, player, record)
		return false, "server clock is invalid", nil
	end

	-- Mutation eligibility closes before the one server roll is durably confirmed.
	record.Stage = "Watering"
	record.Watering = {
		AcceptedAtUnix = acceptedAt,
		LockedLuckValue = effectiveLuck,
		LockedLuckSource = source,
		RolledSize = definition.name,
	}
	local saveOk, confirmed = pcall(persistWatering, player, id, record)
	setBusy(player, id, false)
	SpecimenTransitionService.release(player, id)
	if not saveOk then
		return false, "watering locked pending save", record.Watering
	end
	return confirmed, if confirmed then "watering committed" else "watering locked pending save", record.Watering
end

function WateringService.retryWateringCommit(player: Player, id: string): boolean
	if busyFor(player, id) then return false end
	local record = findRecord(dataProvider(player), id)
	if record == nil or record.Stage ~= "Watering" then return false end
	setBusy(player, id, true)
	local confirmed = persistWatering(player, id, record)
	setBusy(player, id, false)
	return confirmed
end

function WateringService.completeGrowing(player: Player, id: string): boolean
	if busyFor(player, id) then return false end
	local profile = dataProvider(player)
	local record = findRecord(profile, id)
	if record == nil then return false end
	if record.Stage == "Growing" and record.GrowingCommitPending ~= true then return true end
	if record.Stage ~= "Watering" and not (record.Stage == "Growing" and record.GrowingCommitPending == true) then return false end
	setBusy(player, id, true)
	local definition = BranchLuckService.getSizeDefinition(record.Watering and record.Watering.RolledSize)
	if definition == nil then setBusy(player, id, false); return false end
	if record.Stage == "Watering" then
		-- Resolve and validate server time before changing the specimen or crediting income.
		local timeOk, timeValue = pcall(timeProvider)
		if not timeOk or not whole(timeValue, 0, math.huge) then
			setBusy(player, id, false)
			return false
		end
		local creditOk = pcall(IncomeService.creditNow, player)
		if not creditOk then setBusy(player, id, false); return false end
		record.Stage = "Growing"
		record.size = definition.name
		record.sizeMultiplier = definition.multiplier
		record.GrowingStartedAtUnix = timeValue
		record.GrowingCommitPending = true
	end
	-- Also validate an already-pending transition before retrying its durable save.
	if not whole(record.GrowingStartedAtUnix, 0, math.huge) then
		setBusy(player, id, false)
		return false
	end
	-- D92: only the original qualifying returner earns a species discovery.
	-- Save it in the same confirmed Growing transition; never overwrite first discovery.
	local treeIndexSpeciesName: string? = nil
	local treeIndexEntry: any = nil
	if record.qualifyingReturnerUserId == player.UserId
		and type(profile) == "table"
		and type(profile.treeIndex) == "table"
		and type(record.speciesName) == "string"
		and record.speciesName ~= "" then
		local existingEntry = profile.treeIndex[record.speciesName]
		if type(existingEntry) == "table"
			and whole(existingEntry.firstUnlockedAt, 0, math.huge)
			and type(existingEntry.rarity) == "string"
			and finite(existingEntry.baseIncomeMultiplier)
			and existingEntry.baseIncomeMultiplier > 0 then
			-- Reconfirm the original first-discovery entry on an uncertain save retry.
			treeIndexSpeciesName = record.speciesName
			treeIndexEntry = {
				firstUnlockedAt = existingEntry.firstUnlockedAt,
				rarity = existingEntry.rarity,
				baseIncomeMultiplier = existingEntry.baseIncomeMultiplier,
			}
		elseif existingEntry == nil then
			local baseIncomeMultiplier: number? = nil
			for _, rarityDefinition in ipairs(Config.Trees.Rarities) do
				if rarityDefinition.name == record.rarity then
					baseIncomeMultiplier = rarityDefinition.incomeMultiplier
					break
				end
			end
			local timeOk, timeValue = pcall(timeProvider)
			local unlockedAt = if timeOk and finite(timeValue) then math.floor(timeValue) else -1
			if finite(baseIncomeMultiplier) and baseIncomeMultiplier > 0 and whole(unlockedAt, 0, math.huge) then
				treeIndexSpeciesName = record.speciesName
				treeIndexEntry = {
					firstUnlockedAt = unlockedAt,
					rarity = record.rarity,
					baseIncomeMultiplier = baseIncomeMultiplier,
				}
				profile.treeIndex[treeIndexSpeciesName] = treeIndexEntry
			end
		end
	end

	local expected = {
		size = record.size,
		sizeMultiplier = record.sizeMultiplier,
		GrowingStartedAtUnix = record.GrowingStartedAtUnix,
		treeIndexSpeciesName = treeIndexSpeciesName,
		treeIndexEntry = treeIndexEntry,
	}
	local ok, confirmed = pcall(saveProvider, player, function(saved: any)
		return growingSaveMatches(saved, id, expected)
	end)
	if ok and confirmed then
		-- Income is enabled only after the Growing record is confirmed durable.
		record.GrowingCommitPending = nil
		IncomeService.recompute(player)
		local byId = retries[player]
		if byId ~= nil then byId[id] = nil end
		setBusy(player, id, false)
		return true
	end
	local delaySeconds = retryDelay(player, id)
	delayProvider(delaySeconds, function()
		if Data.get(player) ~= nil then WateringService.completeGrowing(player, id) end
	end)
	setBusy(player, id, false)
	return false
end

function WateringService.init()
	if started then return end
	started = true
	Net.defineClientEvent("WateringCommitted")
	Net.register("WaterSeed", {
		args = { Net.t.string(100) },
		rate = Config.RateLimits.WaterSeed,
		handler = function(player: Player, id: string)
			task.spawn(WateringService.water, player, id, false)
		end,
	})
	connections[#connections + 1] = Players.PlayerRemoving:Connect(function(player: Player)
		busy[player] = nil
		retries[player] = nil
		growthTimers[player] = nil
		presented[player] = nil
	end)
end

WateringService._test = {
	water = function(player: any, id: string) return WateringService.water(player, id, true) end,
	completeGrowing = WateringService.completeGrowing,
	setDataProvider = function(provider: (player: any) -> any?) dataProvider = provider end,
	setPlotProvider = function(provider: any) plotProvider = provider end,
	setPotValidator = function(provider: (player: any) -> boolean) potValidator = provider end,
	setReachOverride = function(value: number?) reachOverride = value end,
	setModelProvider = function(provider: (id: string) -> Model?) modelProvider = provider end,
	setLuckProvider = function(provider: (player: any, profile: any, record: any) -> any) luckProvider = provider end,
	setSaveProvider = function(provider: (player: any, check: (saved: any) -> boolean) -> boolean) saveProvider = provider end,
	setTimeProvider = function(provider: () -> number) timeProvider = provider end,
	setDelayProvider = function(provider: (number, () -> ()) -> ()) delayProvider = provider end,
	setRollProvider = function(provider: (luck: number) -> any?) rollProvider = provider end,
	reset = function()
		table.clear(busy)
		table.clear(retries)
		table.clear(growthTimers)
		table.clear(presented)
		dataProvider = function(player: Player) return Data.get(player) end
		plotProvider = {
			getPlotId = function(player: any) return PlotService.getPlotId(player) end,
			isOwner = function(player: any, id: string) return PlotService.isOwner(player, id) end,
			getPlotModel = function(player: any) return PlotService.getPlotModel(player) end,
		}
		potValidator = function() return false end
		reachOverride = nil
		modelProvider = function(id: string)
			local folder = Workspace:FindFirstChild("PlantedTrees")
			if folder == nil or not folder:IsA("Folder") then return nil end
			for _, child in ipairs(folder:GetChildren()) do if child:IsA("Model") and child:GetAttribute("PlantedSpecimenId") == id then return child end end
			return nil
		end
		luckProvider = function() return {} end
		saveProvider = function(player: Player, check) return Data.saveConfirmed(player, check) end
		timeProvider = os.time
		delayProvider = function(seconds, callback) task.delay(seconds, callback) end
		rollProvider = function(luck: number) return BranchLuckService.rollSize(luck) end
	end,
	isStarted = function() return started end,
}

return WateringService
```
