--!strict
-- TEST EXPERIENCE ONLY. R4 server-only acceptance probe; registered only by guarded Main in the isolated test place; no client remote.
-- R4 targets B1-B4, B6-B7 and B10. B5 remains separately evidenced by R3.
local Players = game:GetService("Players")
local DataStoreService = game:GetService("DataStoreService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Config = require(ReplicatedStorage.Shared.Config)
local ProfileStore = require(script.Parent.Packages.ProfileStore)
local Data = require(script.Parent.Data)

local PLACE_ID = 122381743902063
local UNIVERSE_ID = 10787052135
local MINIMUM_PLACE_VERSION = 56
local OWNER_ID = 1692466097
local OBSERVER_ID: number? = 1673651023 -- Owner-confirmed no-profile observer account.
local KEEPALIVE_ID: number? = nil
local PROFILE_LOAD_TIMEOUT_SECONDS = 125 -- ProfileStore session acquisition can retry for up to 120 seconds.
-- One-time nonce for this single authorized live test. A publish with no owner
-- join does not consume it. Never reuse after the first owner join/test attempt,
-- even if B10 cleanup succeeds. Any retry needs a new RUN_ID and guarded build.
local RUN_ID = "P0B-20261218-R4"
local FIELD = "phase0BatchB"
local STORE_NAME = "P0_PlayerProfiles_BatchB_20261218_R4"
local KEY_PREFIX = "P0B_R4_Player_"

local Probe = {}
local readStore: any = nil
local ownerStarted = false
local observerStarted = false
local markerWritten = false
local rejoinVerified = false
local cleanupStarted = false
local rawDataStore: any = nil

local function log(message: string)
	print("[P0-BATCH-B] " .. message)
end

-- Creator Hub Server Management exposes server Warning/Error logs. Roblox notes
-- that newly emitted server logs may take around three minutes to appear. Confirm
-- the completed server's logs are retrievable before treating this as acceptance
-- evidence; this call alone does not establish a retention guarantee.
local function logEvidence(message: string)
	warn("[P0-BATCH-B][EVIDENCE] " .. message)
end

local function livePlace(): boolean
	return not RunService:IsStudio() and game.PlaceId == PLACE_ID and game.GameId == UNIVERSE_ID and game.PlaceVersion >= MINIMUM_PLACE_VERSION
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
		and batch.ObserverUserId == OBSERVER_ID
		and batch.KeepAliveUserId == nil
			and batch.PreserveProfileForShutdownTest == true
		and OBSERVER_ID ~= nil
		and OBSERVER_ID > 0
		and OBSERVER_ID % 1 == 0
		and OBSERVER_ID ~= OWNER_ID
end

local function safeObserverConfig(): boolean
	local batch = Config.Data.BatchBTest
	return OBSERVER_ID ~= nil
		and batch ~= nil
		and batch.ObserverUserId == OBSERVER_ID
end

local function waitForAccess(seconds: number): boolean
	local deadline = os.clock() + seconds
	while ProfileStore.DataStoreState == "NotReady" and os.clock() < deadline do
		task.wait(0.2)
	end
	return ProfileStore.DataStoreState == "Access"
end

local function getReadStore(): any
	if readStore == nil then
		readStore = ProfileStore.New(STORE_NAME, Data.newTemplate())
	end
	return readStore
end

local function ownerPresentOnThisServer(): boolean
	for _, player in ipairs(Players:GetPlayers()) do
		if player.UserId == OWNER_ID then
			return true
		end
	end
	return false
end

local function inspectReadOnly(player: Player)
	if observerStarted then return end
	if OBSERVER_ID == nil or player.UserId ~= OBSERVER_ID then
		logEvidence("B6 BLOCKED: this non-owner is not the explicitly designated observer account.")
		return
	end
	observerStarted = true
	if not livePlace() or not safeConfig() or not safeObserverConfig() then
		logEvidence("B6 BLOCKED: exact live place, namespace, or verified observer configuration is missing.")
		return
	end
	if ownerPresentOnThisServer() then
		logEvidence("B6 SKIP: owner is present on this server; this is not the separate observer server.")
		return
	end
	if not waitForAccess(15) then
		logEvidence("B6 UNVERIFIED: live DataStore access not ready; no inspection made.")
		return
	end

	local readFinished = false
	local readOk = false
	local view: any = nil
	task.spawn(function()
		local ok, result = pcall(function()
			return getReadStore():GetAsync(KEY_PREFIX .. tostring(OWNER_ID))
		end)
		readOk = ok
		view = result
		readFinished = true
	end)
	local readDeadline = os.clock() + 30
	while not readFinished and os.clock() < readDeadline do
		task.wait(0.1)
	end
	if not readFinished then
		logEvidence("B6 UNVERIFIED: read-only ProfileStore:GetAsync exceeded the 30-second observer wait; one background read may still be pending, but no session acquisition or write was attempted.")
		return
	end
	if not readOk then
		logEvidence("B6 FAIL: read-only GetAsync errored: " .. tostring(view))
		return
	end
	if view == nil then
		logEvidence("B6 UNVERIFIED: no saved owner profile returned; no session acquisition or write attempted.")
		return
	end

	local session = view.Session
	if type(session) ~= "table"
		or type(session.PlaceId) ~= "number"
		or type(session.JobId) ~= "string"
		or session.JobId == "" then
		logEvidence("B6 UNVERIFIED: profile was returned without valid active-session metadata.")
		return
	end
	if session.PlaceId ~= PLACE_ID then
		logEvidence(("B6 FAIL: active session PlaceId=%s does not match test PlaceId=%d.")
			:format(tostring(session.PlaceId), PLACE_ID))
		return
	end
	if session.JobId == game.JobId then
		logEvidence("B6 UNVERIFIED: observed session belongs to this same JobId, not a second server.")
		return
	end

	local viewStats = if type(view.Data) == "table" then view.Data.stats else nil
	local marker = if type(viewStats) == "table" then viewStats[FIELD] else nil
	if type(marker) ~= "table" or marker.runId ~= RUN_ID
		or marker.placeId ~= PLACE_ID or marker.universeId ~= UNIVERSE_ID
		or marker.jobId ~= session.JobId or marker.b3Confirmed ~= true then
		logEvidence("B6 UNVERIFIED: read-only view lacks the exact R4 confirmed marker or its JobId does not match the active session.")
		return
	end

	local version = if type(view.Data) == "table" then view.Data.version else nil
	logEvidence(("B6 PASS: read-only activeSessionPlaceId=%d activeSessionJobId=%s observerJobId=%s profileVersion=%s; no profile lock acquired and no data changed.")
		:format(session.PlaceId, session.JobId, game.JobId, tostring(version or "unknown")))
end

local function markerMatches(marker: any): boolean
	return type(marker) == "table"
		and marker.runId == RUN_ID
		and marker.placeId == PLACE_ID
		and marker.universeId == UNIVERSE_ID
		and type(marker.jobId) == "string"
		and marker.jobId ~= ""
end

local function confirmedB3Marker(marker: any): boolean
	return markerMatches(marker) and marker.b3Confirmed == true
end

local function getRawDataStore(): any
	if rawDataStore == nil then
		local options = Instance.new("DataStoreOptions")
		options:SetExperimentalFeatures({v2 = true})
		rawDataStore = DataStoreService:GetDataStore(STORE_NAME, nil, options)
	end
	return rawDataStore
end

local function waitForSessionRelease(expectedJobId: string, timeoutSeconds: number): (boolean, string)
	local deadline = os.clock() + timeoutSeconds
	repeat
		if ProfileStore.IsClosing then
			return false, "ProfileStore entered shutdown; release cannot be attributed to PlayerRemoving"
		end
		local getOptions = Instance.new("DataStoreGetOptions")
		getOptions.UseCache = false
		local ok, record = pcall(function()
			return getRawDataStore():GetAsync(KEY_PREFIX .. tostring(OWNER_ID), getOptions)
		end)
		getOptions:Destroy()
		-- GetAsync yields. Shutdown may begin while it is in flight, so re-check before treating nil ActiveSession as a PlayerRemoving release.
		if ProfileStore.IsClosing then
			return false, "ProfileStore entered shutdown during the release read; release cannot be attributed to PlayerRemoving"
		end
		if not ok then
			return false, "read-only raw DataStore GetAsync errored: " .. tostring(record)
		end
		if type(record) ~= "table" then
			return false, "the expected test profile is missing or malformed"
		end
		local stats = if type(record.Data) == "table" then record.Data.stats else nil
		local marker = if type(stats) == "table" then stats[FIELD] else nil
		if not markerMatches(marker) then
			return false, "the stored run marker does not match this execution"
		end
		if not confirmedB3Marker(marker) then
			return false, "the stored marker lacks the post-confirmation B3 flag"
		end
		local metadata = record.MetaData
		local session = if type(metadata) == "table" then metadata.ActiveSession else nil
		if session == nil then
			return true, "inactive"
		end
		if type(session) ~= "table"
			or session[1] ~= PLACE_ID
			or type(session[2]) ~= "string"
			or session[2] == "" then
			return false, "active-session metadata is malformed or belongs to another place"
		end
		if session[2] ~= expectedJobId then
			return false, "the key moved to another JobId before release was observed; takeover is not a clean PlayerRemoving release"
		end
		task.wait(2)
	until os.clock() >= deadline
	return false, "the previous server session remained active past the bounded release check"
end

local function waitForLocalRelease(player: Player, timeoutSeconds: number): boolean
	local deadline = os.clock() + timeoutSeconds
	while (Data.get(player) ~= nil or Data.trove(player) ~= nil) and os.clock() < deadline do
		task.wait(0.1)
	end
	return Data.get(player) == nil and Data.trove(player) == nil
end

local function cleanupAfterRejoin(player: Player)
	if cleanupStarted then return end
	cleanupStarted = true
	if not waitForLocalRelease(player, 15) then
		local status = if ProfileStore.IsClosing then "UNVERIFIED" else "FAIL"
		logEvidence("B10 " .. status .. ": local Data profile/Trove release was not observed; key was retained.")
		return
	end
	local inactive, reason = waitForSessionRelease(game.JobId, 30)
	if not inactive then
		local status = if ProfileStore.IsClosing then "UNVERIFIED" else "FAIL"
		logEvidence("B10 " .. status .. ": " .. reason .. "; key was retained.")
		return
	end
	if ProfileStore.IsClosing then
		logEvidence("B10 UNVERIFIED: shutdown began before exact-key deletion; key was retained.")
		return
	end
	local key = KEY_PREFIX .. tostring(OWNER_ID)
	local removeOk, removed = pcall(function()
		return getReadStore():RemoveAsync(key)
	end)
	-- RemoveAsync yields. Shutdown during that call makes the result unsuitable
	-- for a PASS, even if the API returned success.
	if ProfileStore.IsClosing then
		logEvidence("B10 UNVERIFIED: shutdown began during exact-key RemoveAsync; deletion state is uncertain; no retry was attempted.")
		return
	end
	if not removeOk or removed ~= true then
		logEvidence("B10 FAIL: exact-key RemoveAsync was not confirmed; no retry was attempted and cleanup is unverified.")
		return
	end
	if ProfileStore.IsClosing then
		logEvidence("B10 UNVERIFIED: shutdown began before absence readback; no retry was attempted.")
		return
	end
	local verifyOptions = Instance.new("DataStoreGetOptions")
	verifyOptions.UseCache = false
	local verifyOk, remaining = pcall(function()
		return getRawDataStore():GetAsync(key, verifyOptions)
	end)
	verifyOptions:Destroy()
	if ProfileStore.IsClosing then
		logEvidence("B10 UNVERIFIED: shutdown began during absence readback; no cleanup PASS is claimed.")
		return
	end
	if verifyOk and remaining == nil then
		logEvidence("B10 PASS: exact owner test key removal confirmed by raw GetAsync readback; no other key was addressed.")
	else
		logEvidence("B10 UNVERIFIED: RemoveAsync returned success but absence readback was not confirmed; do not retry automatically.")
	end
end

local function watchShutdownSave(player: Player)
	local profile = Data._test.getProfile(player)
	if profile == nil then
		logEvidence("B7 UNVERIFIED: active Profile object was unavailable for shutdown-save observation.")
		return
	end
	local lastSaveSeen = false
	local shutdownSaveRequested = false
	local lastSaveConnection: RBXScriptConnection? = nil
	local afterSaveConnection: RBXScriptConnection? = nil
	lastSaveConnection = profile.OnLastSave:Connect(function(reason: string)
		lastSaveSeen = true
		if reason == "Shutdown" then
			shutdownSaveRequested = true
			local stats = profile.Data.stats
			local marker = if type(stats) == "table" then stats[FIELD] else nil
			if type(marker) == "table" and marker.runId == RUN_ID and marker.b3Confirmed == true then
				marker.b7ShutdownConfirmed = true
				marker.b7ShutdownJobId = game.JobId
				logEvidence(("B7 SHUTDOWN_SAVE START: ProfileStore.OnLastSave reason=Shutdown; placeVersion=%d jobId=%s."):format(game.PlaceVersion, game.JobId))
			else
				logEvidence("B7 UNVERIFIED: Shutdown signal arrived before a confirmed R4 B3 marker was available.")
			end
		else
			logEvidence("B7 INFO: ProfileStore.OnLastSave reason=" .. tostring(reason) .. "; not a server-shutdown save.")
		end
	end)
	afterSaveConnection = profile.OnAfterSave:Connect(function(saved: any)
		if not lastSaveSeen then return end
		if shutdownSaveRequested then
			local savedStats = if type(saved) == "table" then saved.stats else nil
			local savedMarker = if type(savedStats) == "table" then savedStats[FIELD] else nil
			if type(savedMarker) == "table"
				and savedMarker.runId == RUN_ID
				and savedMarker.b3Confirmed == true
				and savedMarker.b7ShutdownConfirmed == true
				and savedMarker.b7ShutdownJobId == game.JobId then
				logEvidence(("B7 SHUTDOWN_SAVE PASS: OnLastSave reason=Shutdown followed by OnAfterSave confirmation of the exact R4 marker. placeVersion=%d jobId=%s."):format(game.PlaceVersion, game.JobId))
			else
				logEvidence("B7 FAIL: Shutdown last-save signal occurred, but OnAfterSave did not confirm the exact R4 shutdown marker.")
			end
		end
		if lastSaveConnection then lastSaveConnection:Disconnect() end
		if afterSaveConnection then afterSaveConnection:Disconnect() end
	end)
end

local function runOwner(player: Player)
	if ownerStarted then return end
	ownerStarted = true
	if not livePlace() or not safeConfig() or player.UserId ~= OWNER_ID then
		logEvidence("B2-B4/B6-B7 BLOCKED: wrong place, identity, or R4 configuration.")
		return
	end
	if not waitForAccess(15) then
		logEvidence("B2 UNVERIFIED: live DataStore access not ready.")
		return
	end

	-- Bounded wait: Data.waitFor has no timeout and is not suitable for an acceptance probe.
	local profileLoadStarted = os.clock()
	local deadline = profileLoadStarted + PROFILE_LOAD_TIMEOUT_SECONDS
	local profileData = Data.get(player)
	while profileData == nil and player.Parent == Players and os.clock() < deadline do
		task.wait(0.1)
		profileData = Data.get(player)
	end
	if profileData == nil then
		logEvidence("B2 FAIL: owner profile was not available before the bounded timeout; no marker write attempted.")
		return
	end
	if type(profileData.stats) ~= "table" then
		logEvidence("B2 FAIL: loaded profile stats is not a table.")
		return
	end
	local profileAvailabilityWaitSeconds = os.clock() - profileLoadStarted
	watchShutdownSave(player)

	local old = profileData.stats[FIELD]
	if old ~= nil then
		if type(old) ~= "table" or old.runId ~= RUN_ID then
			logEvidence("B4 BLOCKED: the reserved test field contains a different or malformed marker; it was not overwritten.")
			return
		end
		if old.placeId ~= PLACE_ID or old.universeId ~= UNIVERSE_ID
			or type(old.jobId) ~= "string" or old.jobId == "" then
			logEvidence("B4 FAIL: existing marker has invalid place/universe/JobId metadata.")
			return
		end
		if not confirmedB3Marker(old) then
			logEvidence("B4 BLOCKED: matching marker exists but the first server never confirmed B3; B4/B10 are not eligible.")
			return
		end
		if old.jobId == game.JobId then
			logEvidence("B4 PARTIAL: marker read back, but the current JobId matches the original writer; a fresh-server rejoin is not proven.")
			return
		end
		rejoinVerified = true
		logEvidence(("B4 PASS: confirmed exact R4 marker read back on a fresh JobId; firstJobId=%s rejoinJobId=%s availabilityWaitSeconds=%.2f.")
			:format(old.jobId, game.JobId, profileAvailabilityWaitSeconds))
		if old.b7ShutdownConfirmed == true
			and type(old.b7ShutdownJobId) == "string"
			and old.b7ShutdownJobId ~= ""
			and old.b7ShutdownJobId ~= game.JobId then
			logEvidence(("B7 PASS: confirmed ProfileStore Shutdown save marker read back and profile acquired on a fresh server. shutdownJobId=%s rejoinJobId=%s availabilityWaitSeconds=%.2f.")
				:format(old.b7ShutdownJobId, game.JobId, profileAvailabilityWaitSeconds))
		else
			logEvidence("B7 UNVERIFIED: fresh-server profile loaded, but no confirmed ProfileStore Shutdown save marker was found.")
		end
		return
	end

	local marker = {
		runId = RUN_ID,
		placeId = game.PlaceId,
		universeId = game.GameId,
		jobId = game.JobId,
		writtenAt = os.time(),
		b3Confirmed = true,
			b7ShutdownConfirmed = false,
			b7ShutdownJobId = "",
	}
	profileData.stats[FIELD] = marker
	local confirmed = Data.saveConfirmed(player, function(saved: any): boolean
		local savedStats = if type(saved) == "table" then saved.stats else nil
		local savedMarker = if type(savedStats) == "table" then savedStats[FIELD] else nil
		return type(savedMarker) == "table"
			and savedMarker.runId == RUN_ID
			and savedMarker.placeId == PLACE_ID
			and savedMarker.universeId == UNIVERSE_ID
			and savedMarker.jobId == game.JobId
			and savedMarker.b3Confirmed == true
	end, Config.Data.SaveConfirmTimeoutSeconds)

	if confirmed then
		markerWritten = true
		local shutdownHoldArmed = Data._test.setPreserveForShutdownTest(player, true)
		if shutdownHoldArmed then
			logEvidence("B7 ARMED: first-server owner departure will leave the profile active for ProfileStore BindToClose Shutdown save; do not manually leave, shut down this isolated server instead.")
		else
			logEvidence("B7 UNVERIFIED: test-only shutdown hold could not be armed; normal PlayerRemoving release remains enabled.")
		end
		logEvidence(("B2/B3 PASS: owner profile loaded and exact R4 marker (including b3Confirmed=true) was confirmed by OnAfterSave. placeVersion=%d jobId=%s runId=%s.")
			:format(game.PlaceVersion, game.JobId, RUN_ID))
	else
		marker.b3Confirmed = false
		logEvidence("B3 FAIL: save confirmation missing. Marker remains unconfirmed; B4/B6/B7/B10 cannot pass. Stop; no automatic retry.")
	end
end

function Probe.init()
	log(("Initialized but inactive. place=%d universe=%d Studio=%s.")
		:format(game.PlaceId, game.GameId, tostring(RunService:IsStudio())))
end

function Probe.start()
	if not livePlace() or not safeConfig() then
		logEvidence("START BLOCKED: exact published Phase 0 test place and dedicated Batch B namespace required.")
		return
	end
	logEvidence(("B1 PASS: exact place, universe, version, owner, namespace, and designated no-profile observer configuration accepted. placeVersion=%d.")
		:format(game.PlaceVersion))
	local function handlePlayer(player: Player)
		if player.UserId == OWNER_ID then
			task.spawn(runOwner, player)
		elseif OBSERVER_ID ~= nil and player.UserId == OBSERVER_ID then
			task.spawn(inspectReadOnly, player)
		end
	end
	Players.PlayerAdded:Connect(handlePlayer)
	Players.PlayerRemoving:Connect(function(player: Player)
		if player.UserId ~= OWNER_ID then return end
		if rejoinVerified then
			task.spawn(cleanupAfterRejoin, player)
		elseif markerWritten then
				logEvidence("B5 NOT RUN in R4: R3 already supplied the PlayerRemoving evidence; the first server exit is reserved for B7 shutdown.")
		end
	end)
	for _, player in ipairs(Players:GetPlayers()) do
		handlePlayer(player)
	end
	log(("Started. placeVersion=%d place=%d universe=%d jobId=%s runId=%s; owner profile only; observer is no-profile; B6 uses GetAsync only; no client remote.")
		:format(game.PlaceVersion, game.PlaceId, game.GameId, game.JobId, RUN_ID))
end

return Probe