--!strict
-- TEST EXPERIENCE ONLY. Approved for B1-B5 + B10 only in the isolated test place; never use in production.
-- Batch B owner-profile test boot. This replaces Tier A/Tier B only in the isolated test place.
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local server = script.Parent

local TEST_PLACE_ID = 122381743902063
local TEST_UNIVERSE_ID = 10787052135
local MINIMUM_PLACE_VERSION = 46
local EXPECTED_STORE = "P0_PlayerProfiles_BatchB_20261216_R3"
local EXPECTED_PREFIX = "P0B_R3_Player_"
local EXPECTED_KEEPALIVE_USER_ID: number? = nil -- Must match Config exactly; nil means owner-only admission.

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
	or batch.ObserverUserId ~= nil -- B6 remains excluded from this batch.
	or batch.KeepAliveUserId ~= EXPECTED_KEEPALIVE_USER_ID
	or (EXPECTED_KEEPALIVE_USER_ID ~= nil and (EXPECTED_KEEPALIVE_USER_ID <= 0 or EXPECTED_KEEPALIVE_USER_ID % 1 ~= 0 or EXPECTED_KEEPALIVE_USER_ID == 1692466097))
	or Config.Data.StoreName ~= EXPECTED_STORE
	or Config.Data.KeyPrefix ~= EXPECTED_PREFIX
	or Config.Data.UseLiveStoreInStudio ~= false then
	warn("[P0-BATCH-B] Main refused to start: wrong place/version, Studio, or unsafe namespace/config.")
	return
end

print("[P0-BATCH-B] Starting isolated Batch B profile acceptance boot; any configured keepalive is no-profile only.")
require(server.Loader).start({
	server.Data,
	server.Phase0BatchBProbe,
})
print("[P0-BATCH-B] Data and Batch B server-only probe started.")