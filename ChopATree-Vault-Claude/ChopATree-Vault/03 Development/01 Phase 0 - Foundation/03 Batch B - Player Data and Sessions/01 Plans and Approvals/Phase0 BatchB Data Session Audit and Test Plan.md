---
title: Phase 0 Batch B Data and Session Audit and Test Plan
tags:
  - development
  - phase0
  - persistence
  - live-test
created: 2026-12-15
status: SOURCE PREPARATION PARTIAL — LIVE EXECUTION NOT AUTHORIZED
---

# Phase 0 Batch B — data and session audit / test plan

Date: 2026-12-15 (Asia/Manila)  
Target: `ChopATree_Phase0_Test` — place `122381743902063`, universe `10787052135`  
Last recorded rollback baseline: PlaceVersion `33` (historical from 2026-12-15; the current published version is not independently verified as of 2026-12-16).  
Latest Rustudio session readback: version `42`, Edit mode, `unsaved_changes=false`. Rustudio Output confirms a successful Save to Roblox; the editor is now clean. This does not establish publish status, which remains unverified. Do not publish until the D17 live-batch approval and all remaining safeguards are satisfied.

## 1. Objective

Complete the Phase 0 data/session acceptance gaps without touching production player data:

- Integrate the actual `Server.Data` player-profile module in the isolated test experience.
- Prove a real player profile save and reload across a fresh live server.
- From a second distinct live server, observe the active session owner for the same player key using ProfileStore's read-only `GetAsync` path. Do not attempt a competing `StartSessionAsync` acquisition in this test.
- Exercise leave/rejoin release and, where safely triggerable, server-shutdown release.
- Test Data module failure paths using Studio mock/fake stores, not production DataStores.
- Preserve the already-passed synthetic cross-server ProfileStore handoff as separate evidence.

This plan does not include receipts, purchases, Robux, analytics delivery, gameplay, production place changes, or production DataStore namespaces.

## 2. Current source audit — verified in Rustudio

| Area | Observed source state | Assessment |
|---|---|---|
| `Server.Data` | Uses `Config.Data.StoreName`; loads `KeyPrefix .. player.UserId`; starts sessions, adds UserId, reconciles, migrates, registers `OnSessionEnd`, exposes `get`, `waitFor`, `saveConfirmed`, and releases on `PlayerRemoving`. Recovered Edit source now also has the temporary BatchBTest place/namespace/owner guard before Trove creation and `StartSessionAsync`; a verified `ObserverUserId`, when configured, is returned before Trove creation and profile-store calls. | Implemented; fake-store H0–H14 15/15 PASS; actual Player Studio Mock `Data.init`/save/PlayerRemoving PASS; live profile integration remains unverified. |
| `Config.Data` | Current recovered Edit source uses `StoreName = "P0_PlayerProfiles_BatchB_20261215"`, `KeyPrefix = "P0B_Player_"`, `BatchBTest` target place/universe and owner UserId `1692466097`; `UseLiveStoreInStudio = false`. | Dedicated namespace is present in the recovered test-place editor and a save to Roblox is recorded at Output seq 42; publish status is not independently verified. Keep Studio mock protection false. |
| `Server.Main` | Current recovered Edit source starts Net, Analytics, Tier A and Tier B probes. It does not start Data or ReceiptService. | Main is unchanged; manual Studio Play integration called `Data.init` only in the test session. Do not infer the published Main from this unsaved editor state. |
| `Server.Analytics` | Requires Data; `funnel()` reads `Data.get(player)`. | If started alongside Data, Data must appear earlier in Loader order. No analytics delivery is part of Batch B. |
| `ProfileStore` | Live server sets DataStore access; Studio checks access and Data module selects `.Mock` while `UseLiveStoreInStudio=false`. Autosave period is 300 s. | Studio mock and live DataStore paths are distinct. |
| Shutdown | ProfileStore registers `game:BindToClose`; in Access state it marks `IsClosing`, calls `SaveProfileAsync(profile, true, nil, "Shutdown")` for active profiles, and waits for active load/save jobs. | Source inspection PASS; live shutdown behavior still requires a controlled server restart test. |
| Test seams | `Data._test` exposes `setStore`, `getStore`, `load`, `release`, and `storeIsMock`. | Useful for controlled Studio-only fake-store checks; never expose through a client remote. |
| Test folder | `Server.Tests` currently exists but is empty. | Archived DataTests references `TestKit` and `Fakes` modules that are not present in the repository tree; do not restore that file alone and claim it is runnable. |

A read-only scan of all current Lua source found DataStore entry points only in `Server.Data`, `Server.Phase0TierBProbe`, and the vendored ProfileStore library. The Tier B probe uses its separate synthetic store `P0Accept_20261214` and key `P0T_LOCK_K4`; it is not the player Data store.

## 3. Primary isolation configuration — present in recovered test-place Edit source; live use not authorized

Use these identifiers only in the isolated test-place configuration:

| Setting | Proposed value |
|---|---|
| DataStore name | `P0_PlayerProfiles_BatchB_20261215` |
| Player key prefix | `P0B_Player_` |
| Player key shape | `P0B_Player_<UserId>` |
| Run marker | `P0B-20261215-R1` |
| Studio live-store flag | `false` (must remain false) |

The exact store name and prefix must be read back from Config before any live join. The player key is derived by the Data module from the prefix and UserId; no client-supplied key is accepted.

The existing Tier B synthetic store remains separate. The production-looking `PlayerData` / `Player_` values must never be used by the Batch B live test.

## 4. Planned isolated test build — Main activation and live execution remain pending

Temporary test-place-only source changes:

1. The recovered Edit Config already contains the dedicated Batch B StoreName, KeyPrefix, owner ID, and exact place/universe guard. `UseLiveStoreInStudio=false` remains unchanged. This state is not proof of the currently published build.
2. Pending only after D17 authorization: replace the test-place Main boot list with the minimum Batch B services: `Data`, then a temporary server-only `Phase0BatchBProbe`. Current Main remains Tier A + Tier B and does not start Data or ReceiptService.
3. Add an exact place/universe guard in Main and in the probe: place ID must be `122381743902063`, universe ID must be `10787052135`. Refuse to start on any other place.
4. The primary probe is server-only and owner-only. It creates no client remote and accepts no client payloads. The owner profile is the only profile loaded through `Server.Data`.
5. On the first live join, wait for `Data.waitFor(player)`, write one namespaced marker under `data.stats.phase0BatchB`, and call `Data.saveConfirmed` with a predicate matching the exact run marker.
6. On a later join, read the same marker from the loaded player profile and compare the stored first JobId with the current JobId. A matching marker on a different JobId proves the player Data module loaded the saved profile on a fresh server.
7. For the cross-server session-observation check, keep the owner's profile active in Server A. Start Server B as a distinct live JobId using a second tester account only to keep the observer server alive. The Data source now has a separately verified temporary `ObserverUserId` bypass in `Config.Data.BatchBTest`: when configured to an ID distinct from the owner, `Data.loadProfile` returns for that observer before Trove creation and before `StartSessionAsync`, without kicking them; every other non-owner remains rejected. This branch passed a synthetic-ID Studio test; the real observer ID remains unset. The observer must never receive or modify a profile. Until the second account's exact Roblox UserId is verified and configured in both the Data guard and probe, B6 stays disabled/UNVERIFIED. The server-only B6 probe triggers only for that observer, and calls `ProfileStore.New` with the dedicated Batch B store then `GetAsync` on the owner's exact `P0B_Player_<UserId>` key. A PASS requires `view.Session.PlaceId` to equal the target test PlaceId and `view.Session.JobId` to be a non-empty JobId different from Server B's `game.JobId`; missing metadata, same JobId, absent key, or unavailable API is UNVERIFIED/FAIL as appropriate, never PASS. Vendored ProfileStore source confirms `ProfileStore:GetAsync` exposes `Session = {PlaceId, JobId}` and reaches native `DataStore:GetAsync`; do not call `StartSessionAsync`, `EndSession`, `Save`, or any write path from B. Capture B's server-side result from server Output/log evidence. After the read-only observation, have the owner leave Server A and confirm a fresh acquisition can succeed in the designated later step. If a second account/server cannot be arranged, mark this check UNVERIFIED rather than substituting the earlier synthetic Tier B test.
8. Log only the test run marker, outcome, place version, and JobId. Do not print the full UserId or profile contents.

No changes are planned to the ProfileStore library, receipt handling, production configuration, or gameplay systems.

## 5. Acceptance matrix

| ID | Check | Method | Pass condition |
|---|---|---|---|
| B0 | Owner-only Data load guard | Inspect `Data.loadProfile` and test with an unauthorized player before any DataStore path | Unauthorized UserIds are rejected before Trove creation and before `StartSessionAsync`; the guard covers both `PlayerAdded` and players already present at `Data.init`. No profile key is read or created for a non-owner. |\n| B1 | Namespace guard | Read back Config and Main before publish; inspect live boot logs | Exact test store/prefix and exact place/universe guard are present; production names absent from active Data config. |
| B2 | First player-profile load | Fresh live join | Data profile loads; server log identifies test run and confirms the expected profile fields exist. |
| B3 | Save confirmation | Probe writes one marker and calls `Data.saveConfirmed` | `OnAfterSave` predicate confirms the exact marker; log says SAVE_PASS. |
| B4 | Leave/rejoin persistence | Owner leaves; empty server is allowed to close; owner rejoins | Same marker loads from the test store on a different JobId; log says REJOIN_PASS. Same JobId is PARTIAL for persistence but does not prove a fresh server. |
| B5 | Session release on leave | Data's PlayerRemoving path plus subsequent successful profile acquisition | Rejoin acquires the same player key without a stale session lock. |
| B6 | Cross-server active-session observation | Owner holds profile in Server A; a second tester account starts distinct Server B, whose server-only probe uses ProfileStore `GetAsync` on the exact same dedicated key | B reads the profile's active-session metadata and confirms it identifies A's PlaceId/JobId; both JobIds recorded. B does not start, steal, end, or write a session. If second account/server unavailable, UNVERIFIED. |
| B7 | Server shutdown release | Keep owner connected while the isolated test server is restarted through the test experience's server-management control; then rejoin | ProfileStore shutdown save completes and the new server loads the saved marker. If a controlled restart cannot be initiated or observed, mark UNVERIFIED; do not substitute the ordinary PlayerRemoving path. |
| B8 | DataStore failure handling | Studio-only fake-store tests against Data._test seams | Throwing/nil load, migration refusal, leave-during-load, session loss, save throw, failed save predicate and timeout all return safely; no real DataStore. |
| B9 | Throttling behavior | Static review of ProfileStore retry/error path plus Studio fake failure simulation | Data layer fails closed and reports errors; no deliberate live request flooding. Real platform throttling remains UNVERIFIED unless naturally observed. |
| B10 | Cleanup | After evidence capture, release profile, confirm no active session, then remove only the exact test key from the dedicated Batch B store | Exact key deletion succeeds; no other keys/stores are touched. |

## 6. Test sequence and stop conditions

1. Reconcile Rustudio's dirty state without discarding recovered edits. PlaceVersion 33 is only a historical rollback record; re-verify the current published version before any restore or publish. Latest session readback is version 42 with `unsaved_changes=false`; the test-place source is saved to Roblox. This does not establish publish status.
2. Apply the temporary Config/Main/Data owner-allowlist/probe changes in the test place only; re-read every changed source and verify the exact namespace and guard. The Data guard must reject non-owner UserIds before any profile-loading side effect.
3. Run Studio Play first. Confirm `UseLiveStoreInStudio=false` selects ProfileStore.Mock and no real player DataStore key is touched.
4. Publish only the isolated test build after the Batch B live-test authorization gate is satisfied.
5. Run B1–B5 with the owner as the only profile subject. Do not load the second tester's profile or any production player profile.
6. Run B6 with a second tester account solely to instantiate the observation server; both servers must use the isolated test place, dedicated namespace, and exact target key. Server B uses only ProfileStore `GetAsync` to observe the active session metadata. Do not call `StartSessionAsync` from B: this vendored implementation initially requests a force-load, publishes an end-session message on a subsequent conflict retry, and can progress to session stealing after its configured wait period.
7. Run B7 only through a controlled restart of this test experience. Do not attempt to force shutdown from arbitrary scripts.
8. Run B8 in Studio mock mode. Do not induce real DataStore errors by flooding requests or repeatedly retrying.
9. Capture fresh server Output or owner-provided Developer Console evidence. Record both JobIds and published PlaceVersions.
10. Clean up only the exact Batch B test key after the readback evidence is recorded.
11. Restore the original Config and original 11-line Main byte-for-byte; remove the temporary probes; re-read all changed sources. Publish the restored test place only after confirming the temporary test namespace and probes are absent.

Stop immediately if the place/universe guard fails, the active Config shows `PlayerData` / `Player_`, any production identifier appears, DataStore access is unexpected, an unapproved player joins, profile load is ambiguous, a save cannot be confirmed, or the current source differs from the recorded baseline. The one explicitly designated second tester is permitted only as the Server B launcher for B6; the contender probe must not load or mutate that tester's profile.

## 7. Rollback and cleanup

- Historical rollback record: test PlaceVersion 33 (2026-12-15), not confirmed as the current published version on 2026-12-16. Before any rollback or publish, verify the actual current published version. Original Main is the 11-line Tier A + Tier B acceptance boot. The original pre-Batch-B Config baseline is archived in `09 Rollback and Recovery/Batch B/Phase0-Batch-B-Config-Rollback-Draft-2026-12-16.luau` (85 lines); the 2026-12-16 verification record states that reversing only the temporary `BatchBTest` block and restoring `StoreName = PlayerData` / `KeyPrefix = Player_` in the saved Config produced a byte-for-byte match. The original Data baseline is archived in `09 Rollback and Recovery/Batch B/Phase0-Batch-B-Data-Rollback-Baseline-2026-12-16.luau` (215 lines); it is byte-identical to the current `Verified Repaired Source/ServerScriptService/Server/Data.luau` archive. These are source-baseline facts, not proof of the current published place version or permission to perform a rollback. `UseLiveStoreInStudio=false` remains unchanged.
- The rollback is source restoration in the isolated test place only. Do not open or publish the production place.
- The Batch B profile key is temporary test data. Retain it only long enough to complete first-save, rejoin, and any required shutdown readback. Then remove only `P0B_Player_<UserId>` from `P0_PlayerProfiles_BatchB_20261215` after confirming its session is inactive.
- Do not use broad store clearing, prefix scans with deletion, or `RemoveAsync` on any key outside this one exact test key.
- If key removal cannot be confirmed, record the key as retained test data and do not claim cleanup PASS.

## 8. Approval gate and status

**Status: DRAFT — SOURCE AUDIT COMPLETE; LIVE EXECUTION NOT AUTHORIZED BY THIS DOCUMENT.**

The cross-server observation check is deliberately separate from the earlier synthetic Tier B handoff. It requires two distinct live JobIds and a read-only observation of the same dedicated player key while the real Data module holds it. A second tester account is needed only to start the second server; the probe itself uses `GetAsync`, not `StartSessionAsync`, and does not use that tester's profile. Source audit verified that this vendored `GetAsync` reaches the native `DataStore:GetAsync` path (ProfileStore lines 603–621); its missing-profile normalization runs only on the returned in-memory value and is not persisted. It can therefore observe the `MetaData.ActiveSession` tuple without acquiring or mutating the profile. By contrast, `StartSessionAsync` is not a passive contention check: it requests a force-load on the first conflict, can publish an end-session message on a subsequent conflict retry, and can progress to session stealing after its configured wait period. Therefore, using it as a contender would risk disrupting Server A and is prohibited for B6.

D17 requires the owner to approve each live-test batch after seeing its exact scope, place/universe, namespace, publish requirements, effects, safeguards, rollback/cleanup, and stop conditions. This document supplies those details. The owner's later general instruction to continue development authorizes preparation and reversible test-place work, but it does not silently waive D17's batch-specific live-test gate.

**Review correction (2026-12-15):** The owner-only probe alone does not prevent `Data.init` from loading a non-owner's profile: `Data.init` hooks `PlayerAdded` and schedules `loadProfile` for every current player. Before Data is started in Batch B, the isolated test build must include a strict owner UserId allowlist check at the very beginning of `loadProfile`, before creating a Trove or calling `StartSessionAsync`. The guard must also cover players already present when `Data.init` runs. Unauthorized players must be rejected/kicked without any DataStore request. The exact owner UserId must be verified from the owner account; do not infer or hard-code an unverified ID. Add a dedicated acceptance check for this guard before B2. (This was subsequently verified and implemented in the 2026-12-16 preparation pass; see section 9.) This is a required temporary test-place source change and must be reviewed in source before publish.

At the time of the 2026-12-15 source audit, no Batch B source changes, publish, real player DataStore access, test-key creation, purchase, or Robux spend had occurred. The later 2026-12-16 preparation changes and Studio mock evidence are recorded in section 9.


## 9. Preparation and Studio verification (2026-12-16)

**Status: Studio preparation and Mock tests PASS; live Batch B remains NOT RUN.**

### Owner and isolation configuration

- The owner Roblox UserId `1692466097` was corroborated by Rustudio's signed-in Roblox session: `arima (@Roarlings123)`, avatar load UserId `1692466097`.
- Current saved test-place Config uses:
  - Store: `P0_PlayerProfiles_BatchB_20261215`
  - Prefix: `P0B_Player_`
  - Place/universe: `122381743902063` / `10787052135`
  - Owner UserId: `1692466097`
  - `UseLiveStoreInStudio=false`
  - No `ObserverUserId` is configured.
- `Data.loadProfile` checks exact place/universe, exact store/prefix, and disabled Studio live-store mode before Trove creation or `StartSessionAsync`. Owner is admitted. If a separately verified, positive-integer observer ID distinct from owner is configured, it can remain connected without a profile, Trove, or store call; every other non-owner is kicked before those side effects.
- This no-profile observer path was tested with synthetic identity 42 (not a real account): ID 42 caused no Kick, profile, Trove, or fake-store call; ID 43 was kicked once and caused no profile, Trove, or store call. Output sequences 210–211 show PASS. The temporary `ObserverUserId=42` setting and test Script were removed; current Config has no observer ID.
- Main in Studio remains the original 11-line Tier A + Tier B boot. Data and ReceiptService are not started by Main.

### Studio Mock evidence

**H0–H14 final rerun: 15/15 PASS, 0 FAIL.** Output sequence 375 and the tool result confirm `passed=15`, `failed=0`, `storeRestored=true`, and `liveStoreInStudio=false`. The last run was against the final typed observer guard. Cases covered owner rejection, successful load, nil/throwing load, future/missing migrations, leave-during-load, session loss, explicit release, save success, predicate mismatch/throw, Save throw, session end during save, and bounded timeout. Expected failure-fixture warnings were contained. Exact runner source: [[Phase0-Batch-B-Studio-Fake-Store-Harness-2026-12-16]].

Two separate actual-Player Studio Play checks also passed using ProfileStore.Mock:
1. Owner was already present when `Data.init()` ran; profile loaded through current-player enumeration, `Data.saveConfirmed` received the matching `OnAfterSave` marker, and `PlayerRemoving` cleared profile and Trove.
2. A separate test initialized Data with `playersAlreadyPresent=0`; the owner then joined through the actual `PlayerAdded` event. Output confirmed `PASS trigger=PlayerAdded Data.get loaded and exact Mock save confirmed`, followed by `PASS PlayerRemoving cleared profile and Trove`.

These are Studio Mock/fake-store results only. They do not prove live DataStore persistence or live cross-server behavior.

### Source review and compiler checks

- Active `Server.Data`: Luau compile PASS, 24 functions, 908 instructions at optimization level 1 (946 at O0).
- Archived server-only player-profile probe: compile PASS, 15 functions, 598 instructions at optimization level 1 (878 at O0). It uses bounded waits, does not overwrite conflicting markers, requires a different JobId for B4 fresh-server PASS, and requires valid active-session PlaceId/JobId metadata plus a different observer JobId for B6. `OBSERVER_ID` remains nil. It is not in Studio/Main and has not been executed.
- Archived guarded Batch B Main draft: compile PASS, 1 function, 118 instructions at optimization level 1 (126 at O0). It is owner-only B2–B5, blocks Studio/wrong place/wrong universe/wrong namespace, and refuses to start if `ObserverUserId` is configured. It is not in Studio/Main and has not been executed. B6 requires a separate reviewed Main/probe draft after a real observer account is verified.
- Source archives: [[Phase0-Batch-B-Test-Place-Data-Working-Source-2026-12-16]], [[Phase0-Batch-B-Test-Place-Config-Working-Source-2026-12-16]], [[Phase0-Batch-B-Player-Profile-Probe-2026-12-16]], and [[Phase0-Batch-B-Main-Draft-2026-12-16]].

### Final editor state and cleanup

- All temporary runner Scripts/ModuleScripts were deleted; Rustudio confirmed `Server.Tests` has zero children.
- Final Config has no `ObserverUserId`; `UseLiveStoreInStudio=false`.
- Main remains unchanged; 194 instances are present, but no `BatchB`-named objects were found and the Tests folder is empty.
- Rustudio Save completed after cleanup. Output sequences 386 and 388 confirm `Saved new changes in "ChopATree_Phase0_Test" to Roblox.` Final session readback: Edit mode, version field `42`, `unsaved_changes=false`, 194 instances.
- This is a saved test-place working state, **not proof of publish**. No Publish action occurred; current published version remains UNVERIFIED.

## 10. Remaining blockers and live execution gates

- No real Batch B DataStore call was made. No live profile key was created, read, written, or deleted. No real owner profile acquisition, fresh-live-server rejoin, B6 second-server observation, live throttling test, or live shutdown/release test occurred.
- B6 remains disabled until the owner supplies a distinct second test account's verified Roblox UserId and that exact ID is configured consistently in Config and the probe. The observer must have no profile and no store calls.
- B2–B5 can be staged without B6, using the owner-only Main draft. The draft is not active in Studio and must not be published until D17 approval.
- Before live execution: verify the current published test-place version; review exact final source/diff; obtain D17's explicit approval for the exact Batch B live scope; then publish only the isolated test experience if the approved plan requires it. Stop on any wrong place/namespace, unexpected player, ambiguous profile load, unconfirmed save, or unexpected DataStore effect.
- No production place/data change, purchase, or Robux spend occurred.

**D17 remains binding:** the owner's general instruction to continue development does not replace explicit approval for this live-test batch. This document is the exact plan/safeguard package to present before any live DataStore access or publication.
