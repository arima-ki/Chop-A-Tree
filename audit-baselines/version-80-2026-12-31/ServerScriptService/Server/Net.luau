--!strict
-- The API boundary (Hub: Data & Remotes section 3). Every remote goes through here:
-- check sender and payload before rate limiting. Invalid payloads add strikes; ordinary rate-limit drops are logged without strikes.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Config = require(ReplicatedStorage.Shared.Config)

export type Validator = (value: any) -> boolean
export type Rate = { count: number, per: number }
export type Spec = {
	args: { Validator },
	rate: Rate?,
	handler: (player: Player, ...any) -> (),
}

type Bucket = { tokens: number, last: number }
type RateWindow = { count: number, since: number, logged: boolean? }
type Entry = {
	name: string,
	spec: Spec,
	rate: Rate,
	remote: RemoteEvent,
	buckets: { [Player]: Bucket },
	rateWindows: { [Player]: RateWindow },
}

local Net = {}
local entries: { [string]: Entry } = {}
local clientEvents: { [string]: RemoteEvent } = {}
local strikes: { [Player]: { n: number, since: number } } = {}
local remotesFolder: Folder? = nil
local clock: () -> number = os.clock
local function defaultKick(player: Player, message: string)
	player:Kick(message)
end
local kick: (player: Player, message: string) -> () = defaultKick

local function isFinite(v: any): boolean
	return type(v) == "number" and v == v and v > -math.huge and v < math.huge
end

local t = {}
t.number = isFinite
t.boolean = function(v: any): boolean
	return type(v) == "boolean"
end
t.string = function(maxLength: number?): Validator
	local limit = maxLength or Config.Net.MaxStringLength
	return function(v: any): boolean
		return type(v) == "string" and #v <= limit
	end
end
t.integer = function(min: number, max: number): Validator
	return function(v: any): boolean
		return isFinite(v) and v % 1 == 0 and v >= min and v <= max
	end
end
t.range = function(min: number, max: number): Validator
	return function(v: any): boolean
		return isFinite(v) and v >= min and v <= max
	end
end
t.vector3 = function(v: any): boolean
	return typeof(v) == "Vector3" and isFinite(v.X) and isFinite(v.Y) and isFinite(v.Z)
end
t.instance = function(className: string): Validator
	return function(v: any): boolean
		return typeof(v) == "Instance" and v:IsA(className)
	end
end
t.optional = function(inner: Validator): Validator
	return function(v: any): boolean
		return v == nil or inner(v)
	end
end
t.oneOf = function(...: any): Validator
	local allowed = { ... }
	return function(v: any): boolean
		return table.find(allowed, v) ~= nil
	end
end
Net.t = t

local function addStrike(player: Player)
	local now = clock()
	local s = strikes[player]
	if s == nil or now - s.since > Config.Net.StrikeWindowSeconds then
		s = { n = 0, since = now }
		strikes[player] = s
	end
	s.n += 1
	if s.n >= Config.Net.StrikesBeforeKick then
		strikes[player] = nil
		kick(player, "Disconnected: too many invalid requests.")
	end
end

local function reject(entry: Entry, player: Player, reason: string): (boolean, string)
	warn(("[Net] rejected %s from %s: %s"):format(entry.name, player.Name, reason))
	addStrike(player)
	return false, reason
end

local function process(entry: Entry, player: Player, ...: any): (boolean, string?)
	if typeof(player) ~= "Instance" or not player:IsA("Player") then
		return false, "sender is not a player"
	end
	-- A queued event can arrive after PlayerRemoving; creating state then would never be cleaned up.
	if player.Parent ~= Players then
		return false, "sender has left"
	end
	local argc = select("#", ...)
	local args = { ... }
	local validators = entry.spec.args

	-- Invalid payloads are rejected before they can consume a valid-call token.
	if argc > #validators then
		return reject(entry, player, "too many arguments")
	end
	for i = 1, #validators do
		if not validators[i](args[i]) then
			return reject(entry, player, ("argument %d invalid"):format(i))
		end
	end

	local now = clock()
	local windowSeconds = Config.Net.StrikeWindowSeconds
	local rateWindow = entry.rateWindows[player]
	if rateWindow == nil or now - rateWindow.since > windowSeconds then
		rateWindow = { count = 0, since = now }
		entry.rateWindows[player] = rateWindow
	end
	rateWindow.count += 1

	-- Compare valid attempts in the strike window with 3x this remote's
	-- configured allowance for the same duration.
	local strikeThreshold = entry.rate.count
		* (windowSeconds / entry.rate.per)
		* Config.Net.RateStrikeMultiplier

	local bucket = entry.buckets[player]
	if bucket == nil then
		bucket = { tokens = entry.rate.count, last = now }
		entry.buckets[player] = bucket
	end
	bucket.tokens = math.min(entry.rate.count, bucket.tokens + (now - bucket.last) * entry.rate.count / entry.rate.per)
	bucket.last = now
	if bucket.tokens < 1 then
		-- One warning per player per remote per window, so spam cannot flood the server log.
		if not rateWindow.logged then
			rateWindow.logged = true
			warn(("[Net] dropped %s from %s: rate limited"):format(entry.name, player.Name))
		end
		if rateWindow.count > strikeThreshold then
			addStrike(player)
		end
		return false, "rate limited"
	end
	bucket.tokens -= 1

	task.spawn(function()
		local ok, err = pcall(entry.spec.handler, player, table.unpack(args, 1, #validators))
		if not ok then
			warn(("[Net] handler %s errored: %s"):format(entry.name, tostring(err)))
		end
	end)
	return true, nil
end

local function cleanup(player: Player)
	-- Some test/emulator shutdown paths can fire this signal without an argument.
	if typeof(player) ~= "Instance" or not player:IsA("Player") then return end
	strikes[player] = nil
	for _, entry in pairs(entries) do
		entry.buckets[player] = nil
		entry.rateWindows[player] = nil
	end
end

local initialized = false
function Net.init()
	if initialized then return end
	initialized = true
	local folder = ReplicatedStorage:FindFirstChild("Remotes")
	if folder == nil then
		folder = Instance.new("Folder")
		folder.Name = "Remotes"
		folder.Parent = ReplicatedStorage
	end
	remotesFolder = folder :: Folder
	Players.PlayerRemoving:Connect(cleanup)
end

function Net.register(name: string, spec: Spec)
	assert(entries[name] == nil and clientEvents[name] == nil, "[Net] remote already registered: " .. name)
	assert(remotesFolder ~= nil, "[Net] register called before init")
	local rate = spec.rate or (Config.RateLimits :: any)[name]
	assert(rate ~= nil, "[Net] no rate limit for remote " .. name)
	local remote = Instance.new("RemoteEvent")
	remote.Name = name
	remote.Parent = remotesFolder
	local entry: Entry = {
		name = name,
		spec = spec,
		rate = rate,
		remote = remote,
		buckets = {},
		rateWindows = {},
	}
	entries[name] = entry
	remote.OnServerEvent:Connect(function(player: Player, ...: any)
		process(entry, player, ...)
	end)
end

function Net.defineClientEvent(name: string)
	assert(clientEvents[name] == nil and entries[name] == nil, "[Net] remote already defined: " .. name)
	assert(remotesFolder ~= nil, "[Net] defineClientEvent called before init")
	local remote = Instance.new("RemoteEvent")
	remote.Name = name
	remote.Parent = remotesFolder
	clientEvents[name] = remote
end

function Net.send(name: string, player: Player, ...: any)
	local remote = clientEvents[name]
	assert(remote ~= nil, "[Net] unknown client event " .. name)
	remote:FireClient(player, ...)
end

function Net.simulate(name: string, player: Player, ...: any): (boolean, string?)
	local entry = entries[name]
	assert(entry ~= nil, "[Net] unknown remote " .. name)
	return process(entry, player, ...)
end

-- Test seams (not for game code): deterministic clock, kick capture and state inspection.
Net._test = {
	setClock = function(fn: () -> number)
		clock = fn
	end,
	resetClock = function()
		clock = os.clock
	end,
	setKick = function(fn: (player: Player, message: string) -> ())
		kick = fn
	end,
	resetKick = function()
		kick = defaultKick
	end,
	cleanup = cleanup,
	resetStrikes = function(player: Player)
		strikes[player] = nil
	end,
	state = function(player: Player): { strikes: number, buckets: number, rateWindows: number }
		local buckets = 0
		local rateWindows = 0
		for _, entry in pairs(entries) do
			if entry.buckets[player] ~= nil then
				buckets += 1
			end
			if entry.rateWindows[player] ~= nil then
				rateWindows += 1
			end
		end
		local s = strikes[player]
		return {
			strikes = s and s.n or 0,
			buckets = buckets,
			rateWindows = rateWindows,
		}
	end,
}

return Net