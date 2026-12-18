---
title: Batch B R4 B6-B7 Candidate Plan
tags: [development, phase0, batch-b, persistence, live-test, r4]
created: 2026-12-18
status: CANDIDATE PREPARED — LIVE EXECUTION PENDING OWNER ACTION
---

# Batch B R4 — B6/B7 candidate plan

## Objective

Close the two remaining high-value Batch B gaps without touching production player data:

- **B6:** while the owner profile is actively held in Server A, a second distinct server reads the exact profile's active-session metadata through ProfileStore's read-only GetAsync.
- **B7:** a controlled shutdown of the owner server triggers ProfileStore's shutdown-save path; the save is confirmed and a fresh server loads the shutdown marker.

B2 itself (first player-profile load) already passed in R3. R4 repeats B1/B2/B3 as setup evidence for a fresh, separate marker and then performs B4/B6/B7/B10. R3 B5 is retained as separate evidence and is not rerun in R4.

## Exact R4 isolation

| Setting | Value |
|---|---|
| PlaceId / UniverseId | 122381743902063 / 10787052135 |
| Current published baseline | PlaceVersion 55 |
| Candidate minimum | PlaceVersion 56 or later |
| Owner | 1692466097 |
| No-profile observer | 1673651023 |
| DataStore | P0_PlayerProfiles_BatchB_20261218_R4 |
| Key prefix | P0B_R4_Player_ |
| Exact owner key | P0B_R4_Player_1692466097 |
| Run marker | P0B-20261218-R4 |
| Marker field | stats.phase0BatchB |
| Studio live-store | false |

R4 is a fresh namespace. Do not reuse the R2 or R3 key/marker. B10 is designed to remove only the exact R4 owner key after the rejoin evidence is captured.

## Candidate implementation

### Config and Main

- Config points to the R4 store and prefix and sets the owner and observer IDs.
- Main requires the exact test PlaceId, UniverseId, R4 namespace, owner ID, and observer ID.
- Main's minimum PlaceVersion is 56. The current published v55 must not start this candidate.
- Studio live-store use remains disabled.

### Data

- The observer ID is admitted only through the exact test-place BatchBTest guard and returns before profile/Trove creation and before StartSessionAsync.
- The Studio-only mock exception applies only when RunService:IsStudio() and UseLiveStoreInStudio=false. It permits fake players and local Studio metadata for the MOCK harness. Live servers retain the strict place/universe and owner/observer identity checks.
- A test-only Data._test.getProfile(player) seam exposes the active Profile object to the server-only B7 probe. It is not exposed through a RemoteEvent or client API.

### B6 — read-only cross-server observation

1. Owner joins Server A and remains connected with the R4 profile active.
2. The observer account joins a distinct Server B. Its JobId must differ from Server A.
3. The observer receives no profile and no Trove.
4. The server-only probe calls ProfileStore GetAsync for the exact R4 owner key.
5. A PASS requires:
   - A non-nil read-only view.
   - view.Session.PlaceId equals the isolated test PlaceId.
   - view.Session.JobId is non-empty and differs from Server B's JobId.
   - The R4 marker exists, has b3Confirmed=true, and its stored owner JobId matches the active-session JobId.
6. The probe never attempts StartSessionAsync, EndSession, Save, or a write. This is not a competing-session acquisition test.
7. The observer wait is bounded at 30 seconds. If the ProfileStore GetAsync call does not return before the watchdog, B6 is UNVERIFIED. Its single background read may remain pending until it completes or the server closes; it still performs no session acquisition or write.

Do not replace this read-only test with a competing StartSessionAsync call. The vendored ProfileStore implementation's normal session-start path can request a force-load and progress toward session takeover.

### B7 — real server-shutdown save and release

1. The owner remains connected to Server A after B3 and B6 evidence is captured.
2. Use the isolated experience's server-management control to shut down the owner server. Do not have the owner manually leave first; an ordinary PlayerRemoving release is not a server-shutdown test.
3. The probe listens to the active Profile's OnLastSave event:
   - Only reason "Shutdown" sets the R4 shutdown marker.
   - The marker records the shutdown JobId.
4. The probe listens to OnAfterSave and confirms that the exact R4 shutdown marker was included in the successfully saved snapshot.
5. Owner rejoins on a fresh JobId. B4 confirms the exact R4 marker is loaded. B7 passes only if the shutdown marker is present and its shutdown JobId differs from the rejoin JobId.
6. Owner leaves after evidence capture. B10 removes only the exact R4 owner key and verifies its absence.

**Known lifecycle risk:** the existing Data PlayerRemoving path calls Profile:EndSession() for an ordinary leave. If Roblox fires PlayerRemoving before ProfileStore's BindToClose shutdown save, the hook may observe reason "Manual", not "Shutdown". R4 deliberately does not change the shared Data release lifecycle to force a B7 result. If this occurs, record B7 UNVERIFIED and request a separate architecture decision before changing production-shared lifecycle behavior.

## Acceptance matrix

| ID | R4 purpose | Required evidence | Current R4 status |
|---|---|---|---|
| B1 | Exact place/namespace/identity guard | Live boot log at PlaceVersion 56+ | UNVERIFIED |
| B2 | Owner profile load | Live owner profile load log | UNVERIFIED |
| B3 | Exact marker save | Confirmed save marker for R4 | UNVERIFIED |
| B4 | Fresh-server rejoin | Same R4 marker, different JobId | UNVERIFIED |
| B5 | PlayerRemoving release | Already PASS in R3; not rerun in R4 | R3 PASS |
| B6 | Read-only active-session observation | Server A JobId read from Server B, exact marker/session match | UNVERIFIED |
| B7 | Shutdown save/release | Shutdown reason + OnAfterSave confirmation + fresh-server readback | UNVERIFIED |
| B10 | Exact-key cleanup | Exact R4 key removed and uncached absence readback | UNVERIFIED |

B8/B9 (real DataStore failures and throttling) are not included in this R4 live procedure. Their safe mock coverage and platform-level live evidence remain separate work.

## Owner's mobile execution sequence

1. Review this plan and the R4 source snapshot PR. The active Rustudio Edit DataModel currently contains the candidate but has unsaved changes.
2. Save the active Edit DataModel to the isolated Roblox test place and publish it. The guard requires published PlaceVersion 56 or later. Do not publish to the main experience.
3. Owner joins Server A. Confirm B1, B2 and B3. Keep the owner connected.
4. The designated observer account (UserId 1673651023) joins a second server with a different JobId. Capture B6 from Server B.
5. After capturing B6, use Creator Hub/server management to shut down Server A while the owner remains connected. If only a whole-experience shutdown is available, capture the Server B evidence first.
6. Owner rejoins. Capture B4 and B7. Then owner leaves to trigger B10 exact-key cleanup.
7. Capture the two JobIds, published PlaceVersion, and the B1/B2/B3/B4/B6/B7/B10 log lines. Do not manually delete any DataStore key.

## Stop conditions

Stop and mark the relevant check UNVERIFIED if the place/universe/version guard fails, the observer ID does not match, the owner profile marker is missing, the active-session metadata does not identify a distinct Server A JobId, GetAsync times out, shutdown reason is not "Shutdown", the save is not confirmed, or the rejoin marker is absent.

R4 is single-use. If B6/B7 is inconclusive and B10 cleanup runs, do not recreate the R4 key or reuse the R4 marker. A retry requires a new run marker and namespace.

## Preparation evidence and boundaries

See [[Batch B R4 Candidate Verification 2026-12-18]]. Exact sources are archived under [[03 Development/01 Phase 0 - Foundation/06 Source Snapshots/Phase 0 Source Snapshots Index]]. Live results belong in [[Batch B R4 Live Evidence and Closeout 2026-12-18]].

No R4 live DataStore call, save to Roblox, publish, production profile access, purchase, receipt, Robux spend, or main-place change has occurred during preparation.
