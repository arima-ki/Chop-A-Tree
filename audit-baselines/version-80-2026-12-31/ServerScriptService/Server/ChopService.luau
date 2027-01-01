--!strict
-- Server-authoritative ordinary axe swing handling.
-- The client sends only a target Model reference; the server owns range, cooldown, axe,
-- target state and damage. SwingAxe remains inactive until the approved axe reach is in Config.

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(script.Parent.Net)
local Data = require(script.Parent.Data)
local TreeService = require(script.Parent.TreeService)

local ChopService = {}

local lastSwingAt: { [Player]: number } = {}
local connections: { RBXScriptConnection } = {}
local started = false
local warnedMissingReach = false

local dataProvider: (player: any) -> any? = function(player: Player)
	return Data.get(player)
end
local clock: () -> number = os.clock
local rangeOverride: number? = nil
local lineOfSightOverride: ((character: Model, target: Model) -> boolean)? = nil
local damageApplier: (model: Model, player: any, damage: number) -> any? = function(model, player, damage)
	return TreeService.applyDamage(model, player, damage)
end

local function isFinite(value: any): boolean
	return type(value) == "number"
		and value == value
		and value > -math.huge
		and value < math.huge
end

local function getCharacterParts(player: any): (Model?, Humanoid?, BasePart?)
	local character = player.Character
	if typeof(character) ~= "Instance" or not character:IsA("Model") then
		return nil, nil, nil
	end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local root = character:FindFirstChild("HumanoidRootPart")
	if humanoid == nil or not humanoid:IsA("Humanoid") or humanoid.Health <= 0 then
		return nil, nil, nil
	end
	if root == nil or not root:IsA("BasePart") then
		return nil, nil, nil
	end
	return character, humanoid, root
end

local function serverLineOfSight(character: Model, target: Model): boolean
	local root = character:FindFirstChild("HumanoidRootPart")
	if root == nil or not root:IsA("BasePart") then
		return false
	end
	local targetPosition = target:GetPivot().Position
	local direction = targetPosition - root.Position
	if direction.Magnitude <= 0.001 then
		return false
	end

	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = { character }
	params.IgnoreWater = true
	local result = Workspace:Raycast(root.Position, direction, params)
	return result ~= nil and result.Instance:IsDescendantOf(target)
end

local function getAxeRange(): number?
	if rangeOverride ~= nil then
		return if isFinite(rangeOverride) and rangeOverride > 0 then rangeOverride else nil
	end
	local configuredRange = (Config.Chopping :: any).AxeRangeStuds
	if not isFinite(configuredRange) or configuredRange <= 0 then
		return nil
	end
	return configuredRange
end

local function processSwing(player: any, target: Model, allowTestPlayer: boolean): (boolean, string, any?)
	if not allowTestPlayer then
		if typeof(player) ~= "Instance" or not player:IsA("Player") then
			return false, "invalid sender", nil
		end
	end
	if player.Parent ~= Players then
		return false, "sender has left", nil
	end
	if typeof(target) ~= "Instance" or not target:IsA("Model") or not target:IsDescendantOf(Workspace) then
		return false, "invalid tree target", nil
	end

	local profile = dataProvider(player)
	if type(profile) ~= "table" then
		return false, "profile is not ready", nil
	end
	local axeTier = profile.axeTier
	local ownedAxes = profile.ownedAxes
	if not isFinite(axeTier) or axeTier % 1 ~= 0 or axeTier < 1 or axeTier > Config.Data.MaxAxeTier then
		return false, "equipped axe tier is invalid", nil
	end
	if type(ownedAxes) ~= "table" or ownedAxes[tostring(axeTier)] ~= true then
		return false, "equipped axe is not owned", nil
	end

	local treeInfo = TreeService.getTreeInfo(target)
	if treeInfo == nil or treeInfo.alive ~= true or not TreeService.isRegisteredAlive(target) then
		return false, "tree is not registered and alive", nil
	end
	if axeTier < treeInfo.biomeTier - 1 then
		return false, "axe tier is too low for this ordinary tree", nil
	end

	local character, _humanoid, root = getCharacterParts(player)
	if character == nil or root == nil then
		return false, "character is not alive or ready", nil
	end

	local reach = getAxeRange()
	if reach == nil then
		if not warnedMissingReach then
			warnedMissingReach = true
			warn("[ChopService] SwingAxe is fail-closed: approved Chopping.AxeRangeStuds is missing from Config")
		end
		return false, "axe reach is not configured", nil
	end
	local distance = (root.Position - target:GetPivot().Position).Magnitude
	if distance > reach then
		return false, "tree is out of axe reach", nil
	end

	local visible: boolean
	if lineOfSightOverride ~= nil then
		visible = lineOfSightOverride(character, target)
	else
		visible = serverLineOfSight(character, target)
	end
	if not visible then
		return false, "tree is not in line of sight", nil
	end

	local now = clock()
	local previousSwing = lastSwingAt[player]
	if previousSwing ~= nil and now - previousSwing < Config.Chopping.SwingCooldownSeconds then
		return false, "swing is on cooldown", nil
	end

	-- Damage comes only from the equipped axe in server Config. There is no client damage argument.
	local damage = Config.Chopping.AxeDamageBase
		* (Config.Chopping.AxeDamageTierMultiplier ^ (axeTier - 1))
	local result = damageApplier(target, player, damage)
	if result == nil then
		return false, "tree rejected the server damage", nil
	end
	lastSwingAt[player] = now
	return true, "accepted", result
end

function ChopService.init()
	if started then
		return
	end
	started = true

	Net.register("SwingAxe", {
		args = { Net.t.instance("Model") },
		rate = Config.RateLimits.SwingAxe,
		handler = function(player: Player, target: Model)
			processSwing(player, target, false)
		end,
	})

	table.insert(connections, Players.PlayerRemoving:Connect(function(player)
		lastSwingAt[player] = nil
	end))
end

function ChopService.start()
	-- No polling or per-frame work is needed for axe swings.
end

ChopService._test = {
	process = function(player: any, target: Model): (boolean, string, any?)
		return processSwing(player, target, true)
	end,
	setDataProvider = function(provider: (player: any) -> any?)
		dataProvider = provider
	end,
	setClock = function(provider: () -> number)
		clock = provider
	end,
	setRangeOverride = function(value: number?)
		rangeOverride = value
	end,
	setLineOfSightOverride = function(provider: ((character: Model, target: Model) -> boolean)?)
		lineOfSightOverride = provider
	end,
	setDamageApplier = function(provider: (model: Model, player: any, damage: number) -> any?)
		damageApplier = provider
	end,
	reset = function()
		table.clear(lastSwingAt)
		dataProvider = function(player: Player)
			return Data.get(player)
		end
		clock = os.clock
		rangeOverride = nil
		lineOfSightOverride = nil
		damageApplier = function(model, player, damage)
			return TreeService.applyDamage(model, player, damage)
		end
		warnedMissingReach = false
	end,
	teardown = function()
		for _, connection in ipairs(connections) do
			connection:Disconnect()
		end
		table.clear(connections)
		started = false
	end,
}

return ChopService