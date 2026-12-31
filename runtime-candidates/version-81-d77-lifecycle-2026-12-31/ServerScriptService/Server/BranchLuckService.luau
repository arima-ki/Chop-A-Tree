--!strict
-- D77/C60/D81 Branch Luck. The existing Data module remains the only profile writer.
local Data = require(script.Parent.Data)

local BranchLuckService = {}
local random = Random.new()
local MAX_ONLINE_SECONDS = 9 * 60 * 60
local MAX_OFFLINE_SECONDS = 8 * 60 * 60
local MAX_ACTIVE_MINUTES = 9 * 60
local sessions: { [any]: { [string]: { lastClock: number } } } = {}
local initialized = false
local clockProvider: () -> number = os.clock
local unixProvider: () -> number = os.time

local function finite(value: any): boolean
	return type(value) == "number" and value == value and value > -math.huge and value < math.huge
end

local function getSeedLuck(record: any): any?
	if type(record) ~= "table" or type(record.SeedLuck) ~= "table" then return nil end
	local luck = record.SeedLuck
	if not finite(luck.OnlineSeconds) or luck.OnlineSeconds < 0
		or not finite(luck.OfflineSecondsCredited) or luck.OfflineSecondsCredited < 0
		or luck.OfflineSecondsCredited > MAX_OFFLINE_SECONDS
		or not finite(luck.LastCheckpointAtUnix) or luck.LastCheckpointAtUnix < 0 then return nil end
	return luck
end

function BranchLuckService.getActiveEquivalentMinutes(onlineSeconds: number, offlineSeconds: number): number?
	if not finite(onlineSeconds) or onlineSeconds < 0 or not finite(offlineSeconds) or offlineSeconds < 0 then return nil end
	return math.min(MAX_ACTIVE_MINUTES, onlineSeconds / 60 + 0.30 * math.min(offlineSeconds, MAX_OFFLINE_SECONDS) / 60)
end

function BranchLuckService.calculateMultiplier(onlineSeconds: number, offlineSeconds: number): number?
	local minutes = BranchLuckService.getActiveEquivalentMinutes(onlineSeconds, offlineSeconds)
	if minutes == nil then return nil end
	return math.min(12.00, 1.10 + 10.90 * (1 - math.exp(-minutes / 150)))
end

function BranchLuckService.getEffectiveLuck(
	branchLuck: number,
	paidLuckActive: boolean,
	weatherLuck: number?,
	petLuck: number?,
	eventLuck: number?,
	eventLuckSource: string?
): (number, string)
	local branch = if finite(branchLuck) and branchLuck >= 1 then branchLuck else 1
	if paidLuckActive then branch *= 2 end
	local best, source = branch, if paidLuckActive then "PaidLuck" else "BranchLuck"
	if finite(weatherLuck) and (weatherLuck :: number) > best then best, source = weatherLuck :: number, "Weather" end
	if finite(petLuck) and (petLuck :: number) > best then best, source = petLuck :: number, "Pet" end
	if finite(eventLuck) and (eventLuck :: number) > best then
		best = eventLuck :: number
		source = if type(eventLuckSource) == "string" and eventLuckSource ~= "" then eventLuckSource else "Event"
	end
	return math.max(1, best), source
end

function BranchLuckService.getSizeWeights(luckValue: number): ({ any }?, number)
	if not finite(luckValue) or luckValue < 1 then return nil, 0 end
	local weights = {
		{ name = "Small", multiplier = 1, weight = 80 },
		{ name = "Medium", multiplier = 1.5, weight = 15 * luckValue },
		{ name = "Large", multiplier = 2.5, weight = 4.5 * luckValue },
		{ name = "Gigantic", multiplier = 5, weight = 0.5 * luckValue },
	}
	return weights, 80 + 20 * luckValue
end

function BranchLuckService.getSizeDefinition(sizeName: string): any?
	local multipliers = { Small = 1, Medium = 1.5, Large = 2.5, Gigantic = 5 }
	local multiplier = multipliers[sizeName]
	return if multiplier ~= nil then { name = sizeName, multiplier = multiplier } else nil
end

function BranchLuckService.rollSize(luckValue: number, rollValue: number?): (any?, string?)
	local weights, total = BranchLuckService.getSizeWeights(luckValue)
	if weights == nil then return nil, "effective size luck is invalid" end
	local roll = if rollValue == nil then random:NextNumber() * total else rollValue
	if not finite(roll) or roll < 0 or roll >= total then return nil, "server roll is outside the normalized distribution" end
	local cumulative = 0
	for _, entry in ipairs(weights) do
		cumulative += entry.weight
		if roll < cumulative then return { name = entry.name, multiplier = entry.multiplier }, nil end
	end
	return nil, "size distribution did not select a result"
end

-- Credits only the remaining part of the per-specimen 28,800 actual offline seconds.
-- The 0.30 factor is applied later by the formula, never to this stored value.
function BranchLuckService.applyOfflineCredit(record: any, nowUnix: number): number
	local luck = getSeedLuck(record)
	if luck == nil or not finite(nowUnix) or nowUnix < 0 then return 0 end
	local checkpoint = luck.LastCheckpointAtUnix
	if checkpoint <= 0 or nowUnix <= checkpoint then
		if checkpoint <= 0 then luck.LastCheckpointAtUnix = math.floor(nowUnix) end
		return 0
	end
	local remaining = math.max(0, MAX_OFFLINE_SECONDS - luck.OfflineSecondsCredited)
	local credited = math.floor(math.min(nowUnix - checkpoint, remaining))
	luck.OfflineSecondsCredited += credited
	luck.LastCheckpointAtUnix = math.floor(nowUnix)
	return credited
end

local function flushRecord(record: any, state: any, nowClock: number, nowUnix: number): number
	local luck = getSeedLuck(record)
	if luck == nil or not finite(nowClock) or not finite(nowUnix) then return 0 end
	local elapsed = math.max(0, nowClock - state.lastClock)
	local before = luck.OnlineSeconds
	luck.OnlineSeconds = math.min(MAX_ONLINE_SECONDS, before + elapsed)
	luck.LastCheckpointAtUnix = math.max(luck.LastCheckpointAtUnix, math.floor(nowUnix))
	state.lastClock = nowClock
	return luck.OnlineSeconds - before
end

local function initializeProfile(player: any, profile: any)
	local byId = {}
	local nowUnix, nowClock = unixProvider(), clockProvider()
	if type(profile) == "table" and type(profile.plot) == "table" and type(profile.plot.planted) == "table" then
		for _, record in ipairs(profile.plot.planted) do
			if type(record) == "table" and record.Stage == "PrePlanted" and type(record.id) == "string" then
				if getSeedLuck(record) ~= nil then
					BranchLuckService.applyOfflineCredit(record, nowUnix)
					byId[record.id] = { lastClock = nowClock }
				end
			end
		end
	end
	sessions[player] = byId
end

local function checkpointProfile(player: any, profile: any)
	local byId = sessions[player]
	if byId == nil then return end
	local records = {}
	if type(profile) == "table" and type(profile.plot) == "table" and type(profile.plot.planted) == "table" then
		for _, record in ipairs(profile.plot.planted) do
			if type(record) == "table" and type(record.id) == "string" then records[record.id] = record end
		end
	end
	local nowClock, nowUnix = clockProvider(), unixProvider()
	for id, state in pairs(byId) do
		local record = records[id]
		if record ~= nil and record.Stage == "PrePlanted" then
			flushRecord(record, state, nowClock, nowUnix)
		else
			byId[id] = nil
		end
	end
end

function BranchLuckService.registerPlacedRecord(player: any, record: any): boolean
	if type(record) ~= "table" or record.Stage ~= "PrePlanted" or type(record.id) ~= "string" or getSeedLuck(record) == nil then
		return false
	end
	local byId = sessions[player]
	if byId == nil then byId = {}; sessions[player] = byId end
	byId[record.id] = { lastClock = clockProvider() }
	return true
end

function BranchLuckService.getCurrentLuck(player: any, record: any): number?
	local luck = getSeedLuck(record)
	if luck == nil then return nil end
	local onlineSeconds = luck.OnlineSeconds
	local state = sessions[player] and sessions[player][record.id]
	if state ~= nil and record.Stage == "PrePlanted" then
		onlineSeconds = math.min(MAX_ONLINE_SECONDS, onlineSeconds + math.max(0, clockProvider() - state.lastClock))
	end
	return BranchLuckService.calculateMultiplier(onlineSeconds, luck.OfflineSecondsCredited)
end

-- Called immediately before Watering. Stops the online clock and returns its full-precision result.
function BranchLuckService.checkpointRecord(player: any, record: any): number?
	local luck = getSeedLuck(record)
	if luck == nil or record.Stage ~= "PrePlanted" then return nil end
	local byId = sessions[player]
	local state = byId and byId[record.id]
	if state ~= nil then
		flushRecord(record, state, clockProvider(), unixProvider())
		byId[record.id] = nil
	else
		luck.LastCheckpointAtUnix = math.max(luck.LastCheckpointAtUnix, math.floor(unixProvider()))
	end
	return BranchLuckService.calculateMultiplier(luck.OnlineSeconds, luck.OfflineSecondsCredited)
end

function BranchLuckService.init()
	if initialized then return end
	initialized = true
	local registered = Data.registerProfileLifecycle({
		onReady = initializeProfile,
		beforeSave = checkpointProfile,
		onSessionEnd = function(player: any) sessions[player] = nil end,
	})
	if not registered then
		initialized = false
		error("[BranchLuckService] could not register profile lifecycle hooks")
	end
end

BranchLuckService._test = {
	flushRecord = flushRecord,
	initializeProfile = initializeProfile,
	checkpointProfile = checkpointProfile,
	setClockProvider = function(fn: () -> number) clockProvider = fn end,
	setUnixProvider = function(fn: () -> number) unixProvider = fn end,
	reset = function()
		table.clear(sessions)
		clockProvider = os.clock
		unixProvider = os.time
		initialized = false
	end,
}

return BranchLuckService
