--!strict
-- TEST EXPERIENCE ONLY. R4 B1-B4/B6-B7/B10 candidate for the isolated test place; never use in production.
-- Batch B2 owner-profile, read-only observer, and shutdown-save acceptance boot.
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local server = script.Parent

local TEST_PLACE_ID = 122381743902063
local TEST_UNIVERSE_ID = 10787052135
local MINIMUM_PLACE_VERSION = 56
local EXPECTED_STORE = "P0_PlayerProfiles_BatchB_20261218_R4"
local EXPECTED_PREFIX = "P0B_R4_Player_"
local EXPECTED_OBSERVER_USER_ID: number? = 1673651023 -- Owner-confirmed no-profile observer account.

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
	or batch.ObserverUserId ~= EXPECTED_OBSERVER_USER_ID
	or batch.KeepAliveUserId ~= nil
	or batch.PreserveProfileForShutdownTest ~= true
	or EXPECTED_OBSERVER_USER_ID == nil
	or EXPECTED_OBSERVER_USER_ID <= 0
	or EXPECTED_OBSERVER_USER_ID % 1 ~= 0
	or EXPECTED_OBSERVER_USER_ID == 1692466097
	or Config.Data.StoreName ~= EXPECTED_STORE
	or Config.Data.KeyPrefix ~= EXPECTED_PREFIX
	or Config.Data.UseLiveStoreInStudio ~= false then
	warn("[P0-BATCH-B] Main refused to start: wrong place/version, Studio, or unsafe namespace/config.")
	return
end

print("[P0-BATCH-B] Starting isolated Batch B2 R4 profile acceptance boot; designated observer is no-profile only.")
require(server.Loader).start({
	server.Data,
	server.Phase0BatchBProbe,
})
print("[P0-BATCH-B] Data and Batch B server-only probe started.")