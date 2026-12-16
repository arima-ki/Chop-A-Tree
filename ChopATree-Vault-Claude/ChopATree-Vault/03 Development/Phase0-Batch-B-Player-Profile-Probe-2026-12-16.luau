--!strict
-- TEST EXPERIENCE ONLY. Not registered in Main; no client remote.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Config = require(ReplicatedStorage.Shared.Config)
local ProfileStore = require(script.Parent.Packages.ProfileStore)
local Data = require(script.Parent.Data)

local PLACE_ID = 122381743902063
local UNIVERSE_ID = 10787052135
local OWNER_ID = 1692466097
local RUN_ID = "P0B-20261216-R1"
local FIELD = "phase0BatchB"
local STORE_NAME = "P0_PlayerProfiles_BatchB_20261215"
local KEY_PREFIX = "P0B_Player_"

local Probe = {}
local store = ProfileStore.New(STORE_NAME, Data.newTemplate())
local ownerStarted = false
local observerStarted = false

local function log(message: string)
	print("[P0-BATCH-B] " .. message)
end

local function livePlace(): boolean
	return not RunService:IsStudio() and game.PlaceId == PLACE_ID and game.GameId == UNIVERSE_ID
end

local function safeConfig(): boolean
	local batch = Config.Data.BatchBTest
	return batch ~= nil
		and batch.PlaceId == PLACE_ID
		and batch.UniverseId == UNIVERSE_ID
		and batch.OwnerUserId == OWNER_ID
		and batch.StoreName == STORE_NAME
		and batch.KeyPrefix == KEY_PREFIX
		and Config.Data.StoreName == STORE_NAME
		and Config.Data.KeyPrefix == KEY_PREFIX
		and Config.Data.UseLiveStoreInStudio == false
end

local function waitForAccess(seconds: number): boolean
	local deadline = os.clock() + seconds
	while ProfileStore.DataStoreState == "NotReady" and os.clock() < deadline do task.wait(0.2) end
	return ProfileStore.DataStoreState == "Access"
end

local function inspectReadOnly()
	if observerStarted then return end
	observerStarted = true
	if not livePlace() or not safeConfig() then
		log("B6 BLOCKED: wrong place, Studio, or unsafe Batch B configuration.")
		return
	end
	if not waitForAccess(15) then
		log("B6 UNVERIFIED: live DataStore access not ready; no inspection made.")
		return
	end
	local ok, view = pcall(function()
		return store:GetAsync(KEY_PREFIX .. tostring(OWNER_ID))
	end)
	if not ok then
		log("B6 FAIL: read-only GetAsync errored: " .. tostring(view))
		return
	end
	if view == nil then
		log("B6 UNVERIFIED: no saved owner profile returned; no session acquisition or write attempted.")
		return
	end
	local session = view.Session
	local sessionJob = if type(session) == "table" then session.JobId else nil
	local version = if type(view.Data) == "table" then view.Data.version else nil
	log(("B6 READ-ONLY PASS: activeSessionJobId=%s profileVersion=%s observerJobId=%s; no profile lock acquired and no data changed.")
		:format(tostring(sessionJob or "none"), tostring(version or "unknown"), game.JobId))
end

local function runOwner(player: Player)
	if ownerStarted then return end
	ownerStarted = true
	if not livePlace() or not safeConfig() or player.UserId ~= OWNER_ID then
		log("B2-B5 BLOCKED: wrong place, identity, or Batch B configuration.")
		return
	end
	if not waitForAccess(15) then
		log("B2 UNVERIFIED: live DataStore access not ready.")
		return
	end
	local profileData = Data.waitFor(player)
	if profileData == nil then
		log("B2 FAIL: Data.waitFor returned nil; no marker write attempted.")
		return
	end
	local stats = profileData.stats
	if type(stats) ~= "table" then
		log("B2 FAIL: loaded profile stats is not a table.")
		return
	end
	local old = stats[FIELD]
	if old ~= nil then
		if type(old) == "table" and old.runId == RUN_ID then
			log("B4 READBACK PASS: existing marker found; no duplicate write.")
		else
			log("B2 BLOCKED: a different Batch B marker already exists; preserving it without overwrite.")
		end
		return
	end
	local marker = {
		runId = RUN_ID,
		placeId = game.PlaceId,
		universeId = game.GameId,
		jobId = game.JobId,
		writtenAt = os.time(),
	}
	stats[FIELD] = marker
	local confirmed = Data.saveConfirmed(player, function(saved: any): boolean
		local savedStats = if type(saved) == "table" then saved.stats else nil
		local savedMarker = if type(savedStats) == "table" then savedStats[FIELD] else nil
		return type(savedMarker) == "table" and savedMarker.runId == RUN_ID and savedMarker.jobId == game.JobId
	end, Config.Data.SaveConfirmTimeoutSeconds)
	if confirmed then
		log(("B2/B3 PASS: owner profile loaded and marker save confirmed. userId=%d jobId=%s runId=%s.")
			:format(player.UserId, game.JobId, RUN_ID))
	else
		log("B3 FAIL: save confirmation missing. Stop; no automatic retry.")
	end
end

function Probe.init()
	log(("Initialized but inactive. place=%d universe=%d Studio=%s.")
		:format(game.PlaceId, game.GameId, tostring(RunService:IsStudio())))
end

function Probe.start()
	if not livePlace() or not safeConfig() then
		log("START BLOCKED: exact published Phase 0 test place and dedicated Batch B namespace required.")
		return
	end
	Players.PlayerAdded:Connect(function(player: Player)
		if player.UserId == OWNER_ID then
			task.spawn(runOwner, player)
		else
			-- Data.loadProfile rejects non-owners before Trove creation or profile-session requests.
			-- This path is a read-only GetAsync observer for the second-server check.
			task.spawn(inspectReadOnly)
		end
	end)
	for _, player in ipairs(Players:GetPlayers()) do
		if player.UserId == OWNER_ID then task.spawn(runOwner, player) else task.spawn(inspectReadOnly) end
	end
	log("Started. Owner profile writes and non-owner read-only inspection are server-controlled; no client remote.")
end

return Probe
