--!strict
-- Owns the six fixed plot slots for the current server session.
-- Physical plot models are looked up by the names in Config.World.PlotIds.
-- Player plot data remains in the player's profile; ownership itself is session-only.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)

local PlotService = {}

type PlotId = string

local owners: { [PlotId]: Player } = {}
local playerPlots: { [Player]: PlotId } = {}
local started = false

local function findPlotModel(plotId: PlotId): Model?
	local candidate = Workspace:FindFirstChild(plotId, true)
	if candidate ~= nil and candidate:IsA("Model") then
		return candidate
	end
	return nil
end

local function syncPlotModel(plotId: PlotId)
	local model = findPlotModel(plotId)
	if model == nil then
		-- The repaired GLB has not been imported into this place yet.
		-- Ownership remains server-side and can be synced after map import.
		return
	end

	local owner = owners[plotId]
	if owner ~= nil then
		model:SetAttribute("OwnerUserId", owner.UserId)
		model:SetAttribute("OwnerName", owner.Name)
	else
		model:SetAttribute("OwnerUserId", nil)
		model:SetAttribute("OwnerName", nil)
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
	started = true

	Players.PlayerAdded:Connect(assign)
	Players.PlayerRemoving:Connect(release)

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

-- Call after the repaired map models are parented into Workspace.
function PlotService.refreshWorldBindings()
	for _, plotId in ipairs(Config.World.PlotIds) do
		syncPlotModel(plotId)
	end
end

-- Deterministic seams for isolated MOCK tests. Never used by gameplay code.
PlotService._test = {
	assign = assign,
	release = release,
	getPlotId = PlotService.getPlotId,
	isOwner = PlotService.isOwner,
	reset = function()
		table.clear(owners)
		table.clear(playerPlots)
	end,
}

return PlotService