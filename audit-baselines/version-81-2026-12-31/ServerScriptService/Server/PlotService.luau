--!strict
-- Owns the six fixed plot slots for the current server session.
-- Physical plot models are supplied by the owner/modelers and use Config.World.PlotIds.
-- Ownership is session-only; persistent planted-tree data remains in the player's profile.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)

local PlotService = {}

type PlotId = string

local owners: { [PlotId]: Player } = {}
local playerPlots: { [Player]: PlotId } = {}
local duplicateWarnings: { [PlotId]: boolean } = {}
local connections: { RBXScriptConnection } = {}
local started = false

local function isConfiguredPlotId(name: string): boolean
	for _, plotId in ipairs(Config.World.PlotIds) do
		if plotId == name then
			return true
		end
	end
	return false
end

local function validateWorldConfig()
	local expected = {
		"Plot_01",
		"Plot_02",
		"Plot_03",
		"Plot_04",
		"Plot_05",
		"Plot_06",
	}
	assert(Config.World.TargetMaxPlayersPerServer == 6, "[PlotService] world target must remain six players")
	assert(#Config.World.PlotIds == #expected, "[PlotService] exactly six plot IDs are required")
	local seen: { [string]: boolean } = {}
	for index, plotId in ipairs(Config.World.PlotIds) do
		assert(plotId == expected[index], "[PlotService] plot IDs must remain Plot_01 through Plot_06 in order")
		assert(not seen[plotId], "[PlotService] duplicate plot ID: " .. plotId)
		seen[plotId] = true
	end
end

local function clearModelOwner(model: Model)
	model:SetAttribute("OwnerUserId", nil)
	model:SetAttribute("OwnerName", nil)
end

local function findPlotModel(plotId: PlotId): Model?
	local found: Model? = nil
	for _, descendant in ipairs(Workspace:GetDescendants()) do
		if descendant:IsA("Model") and descendant.Name == plotId then
			if found ~= nil then
				-- Ambiguous names must never bind an owner to an arbitrary model.
				return nil
			end
			found = descendant
		end
	end
	return found
end

local function syncPlotModel(plotId: PlotId)
	local matches: { Model } = {}
	for _, descendant in ipairs(Workspace:GetDescendants()) do
		if descendant:IsA("Model") and descendant.Name == plotId then
			table.insert(matches, descendant)
		end
	end

	if #matches == 1 then
		duplicateWarnings[plotId] = nil
		local model = matches[1]
		local owner = owners[plotId]
		if owner ~= nil then
			model:SetAttribute("OwnerUserId", owner.UserId)
			model:SetAttribute("OwnerName", owner.Name)
		else
			clearModelOwner(model)
		end
		return
	end

	-- No model is normal before map handoff. Multiple matches are an integration error;
	-- clear every duplicate so no stale model advertises the wrong owner.
	for _, model in ipairs(matches) do
		clearModelOwner(model)
	end
	if #matches > 1 and not duplicateWarnings[plotId] then
		duplicateWarnings[plotId] = true
		warn(("[PlotService] found %d Workspace models named %s; refusing ambiguous binding"):format(#matches, plotId))
	else
		duplicateWarnings[plotId] = nil
	end
end

local function onWorldDescendantAdded(instance: Instance)
	if instance:IsA("Model") and isConfiguredPlotId(instance.Name) then
		-- Allow the new parent/descendant relationship to settle before scanning Workspace.
		task.defer(syncPlotModel, instance.Name)
	end
end

local function onWorldDescendantRemoving(instance: Instance)
	if instance:IsA("Model") and isConfiguredPlotId(instance.Name) then
		local plotId = instance.Name
		-- DescendantRemoving fires before removal completes. Re-scan after the hierarchy updates.
		task.defer(syncPlotModel, plotId)
	end
end

local function assign(player: Player)
	if player.Parent ~= Players or playerPlots[player] ~= nil then
		return
	end

	for _, plotId in ipairs(Config.World.PlotIds) do
		if owners[plotId] == nil then
			owners[plotId] = player
			playerPlots[player] = plotId
			player:SetAttribute("PlotId", plotId)
			syncPlotModel(plotId)
			return
		end
	end

	-- One warning per refused join; the configured place limit should normally prevent this.
	warn(("[PlotService] no plot available for %s; server has reached the six-player plot limit"):format(player.Name))
	player:Kick("This server is full. Please join another server.")
end

local function release(player: Player)
	local plotId = playerPlots[player]
	if plotId == nil then
		return
	end

	if owners[plotId] == player then
		owners[plotId] = nil
	end
	playerPlots[player] = nil
	player:SetAttribute("PlotId", nil)
	syncPlotModel(plotId)
end

function PlotService.init()
	if started then
		return
	end

	validateWorldConfig()
	started = true

	table.insert(connections, Players.PlayerAdded:Connect(assign))
	table.insert(connections, Players.PlayerRemoving:Connect(release))

	-- Connect first, then scan existing content. This handles both pre-placed map
	-- models and models that are parented into Workspace after the service starts.
	table.insert(connections, Workspace.DescendantAdded:Connect(onWorldDescendantAdded))
	table.insert(connections, Workspace.DescendantRemoving:Connect(onWorldDescendantRemoving))

	for _, descendant in ipairs(Workspace:GetDescendants()) do
		onWorldDescendantAdded(descendant)
	end
	for _, player in ipairs(Players:GetPlayers()) do
		assign(player)
	end
end

function PlotService.getPlotId(player: Player): PlotId?
	return playerPlots[player]
end

function PlotService.isOwner(player: Player, plotId: string): boolean
	return playerPlots[player] == plotId and owners[plotId] == player
end

function PlotService.getPlotModel(player: Player): Model?
	local plotId = playerPlots[player]
	if plotId == nil then
		return nil
	end
	return findPlotModel(plotId)
end

-- Retained for explicit post-import reconciliation; automatic Workspace binding is also active.
function PlotService.refreshWorldBindings()
	for _, plotId in ipairs(Config.World.PlotIds) do
		syncPlotModel(plotId)
	end
end

-- Deterministic seams for isolated MOCK/STUDIO tests. Never used by gameplay code.
PlotService._test = {
	assign = assign,
	release = release,
	getPlotId = PlotService.getPlotId,
	isOwner = PlotService.isOwner,
	reset = function()
		for player in pairs(playerPlots) do
			player:SetAttribute("PlotId", nil)
		end
		table.clear(owners)
		table.clear(playerPlots)
		table.clear(duplicateWarnings)
	end,
	teardown = function()
		for _, connection in ipairs(connections) do
			connection:Disconnect()
		end
		table.clear(connections)
		started = false
	end,
}

return PlotService