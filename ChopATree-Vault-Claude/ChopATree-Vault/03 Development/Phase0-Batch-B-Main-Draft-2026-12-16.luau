--!strict
-- TEST EXPERIENCE ONLY. Approved for B1-B5 + B10 only in the isolated test place; never use in production.
-- Batch B owner-profile test boot. This replaces Tier A/Tier B only in the isolated test place.
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local server = script.Parent

local TEST_PLACE_ID = 122381743902063
local TEST_UNIVERSE_ID = 10787052135
local MINIMUM_PLACE_VERSION = 46
local EXPECTED_STORE = "P0_PlayerProfiles_BatchB_20261215"
local EXPECTED_PREFIX = "P0B_Player_"

local Config = require(ReplicatedStorage.Shared.Config)
local batch = Config.Data.BatchBTest

if RunService:IsStudio()
	or game.PlaceId ~= TEST_PLACE_ID
	or game.GameId ~= TEST_UNIVERSE_ID
	or game.PlaceVersion < MINIMUM_PLACE_VERSION
	or batch == nil
	or batch.PlaceId ~= TEST_PLACE_ID
	or batch.UniverseId ~= TEST_UNIVERSE_ID
	or batch.OwnerUserId ~= 1692466097
	or batch.StoreName ~= EXPECTED_STORE
	or batch.KeyPrefix ~= EXPECTED_PREFIX
	or batch.ObserverUserId ~= nil -- this draft is owner-only B2-B5; B6 requires a separate reviewed build
	or Config.Data.StoreName ~= EXPECTED_STORE
	or Config.Data.KeyPrefix ~= EXPECTED_PREFIX
	or Config.Data.UseLiveStoreInStudio ~= false then
	warn("[P0-BATCH-B] Main refused to start: wrong place/version, Studio, or unsafe namespace/config.")
	return
end

print("[P0-BATCH-B] Starting owner-only live profile acceptance boot.")
require(server.Loader).start({
	server.Data,
	server.Phase0BatchBProbe,
})
print("[P0-BATCH-B] Data and Batch B server-only probe started.")