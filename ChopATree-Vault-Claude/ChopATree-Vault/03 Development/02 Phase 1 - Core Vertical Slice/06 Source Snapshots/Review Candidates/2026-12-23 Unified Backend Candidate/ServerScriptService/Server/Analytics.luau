--!strict
-- One server-side wrapper for every analytics event (Hub: Data & Remotes section 6).
-- Roblox allows 120 + 20 x CCU requests per minute, so log transactions and aggregates, never per-second ticks.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local AnalyticsService = game:GetService("AnalyticsService")
local Config = require(ReplicatedStorage.Shared.Config)
local Data = require(script.Parent.Data)

local Analytics = {}

-- The service every event goes through. Tests swap it for a fake to check arguments and force failures.
local service: any = AnalyticsService

local MAX_RECENT = 50
local allowedCustom: { [string]: boolean } = {}
local clock: () -> number = os.clock
local windowStart = clock()
local used = 0
local dropped = 0

-- Last events sent, newest last. Read by tests and debugging only.
Analytics.recent = {} :: { { kind: string, name: string } }

local function take(): boolean
	local now = clock()
	if now - windowStart >= Config.Analytics.WindowSeconds then
		windowStart = now
		used = 0
	end
	local budget = Config.Analytics.BaseBudget + Config.Analytics.PerPlayerBudget * #Players:GetPlayers()
	if used >= budget then
		dropped += 1
		return false
	end
	used += 1
	return true
end

local function record(kind: string, name: string)
	table.insert(Analytics.recent, { kind = kind, name = name })
	if #Analytics.recent > MAX_RECENT then
		table.remove(Analytics.recent, 1)
	end
end

local function send(kind: string, name: string, fn: () -> ()): boolean
	if not take() then
		return false
	end
	local ok, err = pcall(fn)
	if not ok then
		warn(("[Analytics] %s %s failed: %s"):format(kind, name, tostring(err)))
		return false
	end
	record(kind, name)
	return true
end

function Analytics.init()
	for _, name in ipairs(Config.Analytics.CustomEvents) do
		allowedCustom[name] = true
	end
end

-- Onboarding funnel step; each step is logged once per player (kept in the profile).
function Analytics.funnel(player: Player, step: number, stepName: string): boolean
	local data = Data.get(player)
	if data == nil then
		return false
	end
	local key = tostring(step)
	if data.onboarding.done[key] then
		return false
	end
	local sent = send("funnel", stepName, function()
		service:LogOnboardingFunnelStepEvent(player, step, stepName)
	end)
	if sent then
		data.onboarding.done[key] = true
	end
	return sent
end

-- Custom event. Names come from Config.Analytics.CustomEvents (Roblox allows at most 100 names).
function Analytics.custom(player: Player, name: string, value: number?): boolean
	if not allowedCustom[name] then
		warn("[Analytics] unknown custom event " .. name)
		return false
	end
	-- AnalyticsService defaults omitted custom-event values to 1. Pass that default explicitly.
	local eventValue = if value == nil then 1 else value
	if type(eventValue) ~= "number" or eventValue ~= eventValue or eventValue == math.huge or eventValue == -math.huge then
		warn("[Analytics] invalid custom event value for " .. name)
		return false
	end
	return send("custom", name, function()
		service:LogCustomEvent(player, name, eventValue)
	end)
end

function Analytics.economy(
	player: Player,
	flow: "Source" | "Sink",
	currency: string,
	endingBalance: number,
	amount: number,
	transactionType: string,
	itemSku: string?
): boolean
	return send("economy", currency, function()
		-- AnalyticsService documents the amount first, then the ending balance. This wrapper keeps its own
		-- parameter order (endingBalance, amount), so the two are swapped here.
		service:LogEconomyEvent(
			player,
			Enum.AnalyticsEconomyFlowType[flow],
			currency,
			amount,
			endingBalance,
			Enum.AnalyticsEconomyTransactionType[transactionType].Name,
			itemSku
		)
	end)
end

-- Wrapper status -> Enum.AnalyticsProgressionType member ("Begin" is "Start" in the enum).
local progressionTypes: { [string]: string } = { Begin = "Start", Complete = "Complete", Fail = "Fail" }

function Analytics.progression(
	player: Player,
	path: string,
	status: "Begin" | "Complete" | "Fail",
	level: number?,
	levelName: string?
): boolean
	return send("progression", path, function()
		local typeName = progressionTypes[status]
		if typeName == nil then
			error("invalid progression status " .. tostring(status))
		end
		local lvl = level or 1
		service:LogProgressionEvent(
			player,
			path,
			(Enum.AnalyticsProgressionType :: any)[typeName],
			lvl,
			levelName or (path .. " " .. tostring(lvl))
		)
	end)
end

function Analytics.droppedCount(): number
	return dropped
end

-- Test seams (not for game code).
Analytics._test = {
	setClock = function(fn: () -> number)
		clock = fn
	end,
	setService = function(fake: any)
		service = fake
	end,
	reset = function()
		service = AnalyticsService
		clock = os.clock
		windowStart = clock()
		used = 0
		dropped = 0
		Analytics.recent = {}
	end,
}

return Analytics