--!strict
-- Isolated MOCK tests for the six-plot allocator. No DataStore or real player profiles.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Config = require(ReplicatedStorage.Shared.Config)
local PlotService = require(script.Parent.Parent.PlotService)

local function makePlayer(name: string, userId: number): any
	local player = {
		Name = name,
		UserId = userId,
		Parent = Players,
		attributes = {},
		kicked = nil,
	}
	function player:SetAttribute(attributeName: string, value: any)
		self.attributes[attributeName] = value
	end
	function player:Kick(message: string)
		self.kicked = message
	end
	return player
end

return function(TestKit: any)
	TestKit.module("Plot")

	local expectedIds = { "Plot_01", "Plot_02", "Plot_03", "Plot_04", "Plot_05", "Plot_06" }
	local idsValid = #Config.World.PlotIds == 6 and Config.World.TargetMaxPlayersPerServer == 6
	local seenIds = {}
	for index, plotId in ipairs(Config.World.PlotIds) do
		if plotId ~= expectedIds[index] or seenIds[plotId] then
			idsValid = false
		end
		seenIds[plotId] = true
	end
	TestKit.check("MOCK", "world config has six unique plot IDs and a six-player target", idsValid)
	TestKit.check(
		"STUDIO",
		"actual Players.MaxPlayers is six and matches the configured target",
		Players.MaxPlayers == 6 and Players.MaxPlayers == Config.World.TargetMaxPlayersPerServer
	)

	TestKit.check(
		"MOCK",
		"world config contains exactly the six approved biome names",
		#Config.World.Biomes == 6
			and Config.World.Biomes[1] == "Mossroot Glade"
			and Config.World.Biomes[2] == "Emberleaf Woods"
			and Config.World.Biomes[3] == "Sunscar Dunes"
			and Config.World.Biomes[4] == "Glimmervault"
			and Config.World.Biomes[5] == "Moonwhisper Grove"
			and Config.World.Biomes[6] == "Seraph Haven"
	)

	PlotService._test.reset()
	local players = {}
	local allUnique = true
	for index = 1, 6 do
		local player = makePlayer("PlotTester" .. index, 9000 + index)
		players[index] = player
		PlotService._test.assign(player)
		if player.attributes.PlotId ~= expectedIds[index] then
			allUnique = false
		end
	end
	TestKit.check("MOCK", "six players receive one unique plot each in fixed order", allUnique)

	local repeated = players[1]
	PlotService._test.assign(repeated)
	TestKit.check(
		"MOCK",
		"duplicate assignment does not give one player a second plot",
		PlotService._test.getPlotId(repeated) == "Plot_01"
			and PlotService._test.isOwner(repeated, "Plot_01")
	)

	local seventh = makePlayer("PlotTester7", 9007)
	PlotService._test.assign(seventh)
	TestKit.check(
		"MOCK",
		"seventh player is refused when all six plots are occupied",
		seventh.kicked ~= nil and seventh.attributes.PlotId == nil
	)

	local released = players[3]
	PlotService._test.release(released)
	local replacement = makePlayer("PlotTester8", 9008)
	PlotService._test.assign(replacement)
	TestKit.check(
		"MOCK",
		"leaving player releases the plot for the next player",
		PlotService._test.getPlotId(replacement) == "Plot_03"
			and released.attributes.PlotId == nil
	)

	TestKit.check(
		"MOCK",
		"players cannot claim another player's plot",
		not PlotService._test.isOwner(players[1], "Plot_02")
			and PlotService._test.isOwner(players[2], "Plot_02")
	)

	PlotService._test.reset()
end