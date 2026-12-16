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

- Historical rollback record: test PlaceVersion 33 (2026-12-15), not confirmed as the current published version on 2026-12-16. Before any rollback or publish, verify the actual current published version. Original Main is the 11-line Tier A + Tier B acceptance boot. Original pre-Batch-B Config values were `PlayerData` / `Player_`; the current recovered Edit Config uses the dedicated Batch B namespace and is archived in the working-source snapshot. `UseLiveStoreInStudio=false` remains unchanged.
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


## 9. Preparation implementation and Studio fake-store result (2026-12-16)

**Status: partial source preparation complete; live Batch B not executed.**

Owner account identity was corroborated by Rustudio Output on the signed-in account `arima (@Roarlings123)`: avatar load reported UserId `1692466097`. This matches the UserId supplied by the owner.

The isolated test-place Edit DataModel was updated as follows:

- `Config.Data.StoreName = "P0_PlayerProfiles_BatchB_20261215"`.
- `Config.Data.KeyPrefix = "P0B_Player_"`.
- `Config.Data.UseLiveStoreInStudio = false` remains set.
- `Config.Data.BatchBTest` identifies the exact target place `122381743902063`, universe `10787052135`, owner UserId `1692466097`, and expected store/prefix.
- `Data.loadProfile` now checks the exact place/universe, exact DataStore name/prefix, and disabled Studio live-store setting, then rejects every non-owner before Trove creation and before `StartSessionAsync`. The checks are at the beginning of the function.
- `Main` remains the original Tier A + Tier B boot and does not start Data or ReceiptService.

Exact source snapshots of the isolated test-place working Data and Config modules are archived at [[Phase0-Batch-B-Test-Place-Data-Working-Source-2026-12-16]] and [[Phase0-Batch-B-Test-Place-Config-Working-Source-2026-12-16]]. They are not production-source replacements and were not published.

The B6 read-only observer path is fail-closed until a second test account is explicitly verified: the archived probe has `OBSERVER_ID = nil`, and runs only when that exact verified ID matches Config.Data.BatchBTest.ObserverUserId. The Data module's no-profile bypass was tested with synthetic UserId 42; no real observer account is configured. The owner profile path remains restricted to UserId `1692466097`.

A guarded Batch B Main draft is archived at [[Phase0-Batch-B-Main-Draft-2026-12-16]]. It compiles successfully with the Rustudio Luau compiler (1 function, 126 instructions). It refuses to start in Studio or outside the exact test place/universe and namespace, and starts only Data followed by the server-only Batch B probe. The guarded Main draft also refuses to start if any ObserverUserId is configured, keeping this approval strictly owner-only B2–B5. It is not inserted into Studio/Main and has not been executed.

A server-only Batch B player-profile probe draft is archived at [[Phase0-Batch-B-Player-Profile-Probe-2026-12-16]]. It compiles successfully with the Rustudio Luau compiler (15 functions, 878 instructions). It is not present in the Studio place, not registered in Main, and has not been run; its owner profile write and non-owner read-only `GetAsync` paths remain unexecuted until the D17 live-test approval.

A temporary server-only `Server.Tests.BatchBFakeStoreHarness` was run manually in Studio Run and returned **15/15 PASS, 0 FAIL** on the final run. H0–H14 covered owner rejection, successful load, nil/throwing loads, future/missing migrations, leave-during-load, session loss, explicit release, save success, predicate mismatch/throw, save throw, session ending during save, and timeout. The runner restored the previous injected store reference. Its exact source and full evidence are linked here:

- [[Phase0-Batch-B-Studio-Fake-Store-Harness-2026-12-16]]
- [[Phase0-Batch-B-Studio-Fake-Store-Live-Evidence-2026-12-16]]

A follow-up Studio Play integration check also passed using one actual owner Player. A server-side command asserted Studio mode, the exact place/universe, and `UseLiveStoreInStudio=false`, then called `Data.init()` manually. `Data._test.storeIsMock()` returned true; the owner's profile loaded through the real Players/current-player path. A namespaced in-memory marker was confirmed by `Data.saveConfirmed` / `OnAfterSave`. After arming a `PlayerRemoving` observer and stopping Play, Output confirmed both `Data.get(player)` and `Data.trove(player)` were cleared. Main remained unchanged; Data was not added to the boot list. This is **STUDIO MOCK** evidence for actual Player lifecycle wiring, not live persistence.

The archived server-only player-profile probe draft was also re-audited and hardened: B2 now uses a bounded profile wait; existing reserved markers are not overwritten; B4 only passes when the stored marker's first JobId differs from the rejoin JobId; B6 only passes when read-only `GetAsync` returns active `Session.PlaceId` for the target place and a non-empty `Session.JobId` different from Server B's JobId. Rustudio's Luau compiler accepted this draft (`ok=true`, 15 functions, 598 instructions at optimization level 1; 878 at O0). It is not in the Studio tree or Main and has not been executed.

B6 has an additional account prerequisite: the current Data guard kicks every non-owner, which could empty and close Server B before its read-only observation completes. A separately verified `ObserverUserId` must be added to the temporary Batch B configuration and Data gate as a no-profile observer: it may remain connected to keep Server B alive, but must return before Trove creation and all profile-store calls. The probe runs B6 only for that exact observer. The no-profile observer code path was tested with synthetic ID 42, but the real observer identity/path has not been verified. Until the owner supplies a distinct second account UserId and that exact configured identity is checked, B6 remains disabled/UNVERIFIED.

A second, distinct actual-Player integration test specifically verified the `PlayerAdded` event path. The temporary Script measured `Players:GetPlayers()` before `Data.init()` and logged `playersAlreadyPresent=0 mockStore=true`; the owner joined afterward. Output confirmed `PASS trigger=PlayerAdded Data.get loaded and exact Mock save confirmed`, followed by `PASS PlayerRemoving cleared profile and Trove`. The temporary script compiled (7 functions, 369 instructions), was removed, and `Server.Tests` was verified empty.

The no-profile observer exception was then tested separately with fake player tables, not actual accounts. With temporary `ObserverUserId=42`, fake observer 42 was not kicked and received no Trove/profile; the fake store call count remained zero. Fake non-owner 43 was kicked once, also with zero store calls/Trove/profile. Output sequences 184–185 record both PASS results. The temporary Config value and Script were removed; final Config has no observer ID. This verifies the synthetic guard branch only, not a real B6 observer account.

**Evidence limitation:** tests ran against the recovered Edit DataModel, with Studio Mock/fake stores, not a published/live build. After all temporary scripts and the synthetic observer ID were removed, Studio Save completed successfully (Output seq 190 and 192); final readback was version field 40, `unsaved_changes=false`, 193 instances, and `Server.Tests` empty. No Publish action occurred; the current published version remains UNVERIFIED. The temporary harness and one-off test scripts were archived or documented, then removed; Main was never changed.

No Batch B live DataStore request, test-key creation/read/write, real player-profile acquisition, fresh-server rejoin, second-server observation, shutdown test, purchase, or Robux spend occurred. The namespace and owner gate are currently isolated test-place preparation only. Before live execution, still required: reconcile the editor dirty state, complete the Batch B server-only probe and exact source review, restore/verify the intended temporary test build, then obtain the explicit D17 batch-specific owner approval. Do not publish or start the live Batch B test without that approval.


## 2026-12-16 follow-up — observer isolation and editor-state reconciliation

- Added a no-profile observer bypass to Data.loadProfile: only a configured BatchBTest.ObserverUserId distinct from the owner is allowed to remain connected, and it returns before Trove creation and before StartSessionAsync. The real observer ID remains unset; all other non-owner accounts are still rejected. The bypass passed a targeted Studio Play test using synthetic UserId 42: zero store calls, no profile, no Trove, no Kick.
- Removed a duplicate observer-ID variable from the archived probe. The single OBSERVER_ID remains nil, and B6 stays disabled until the same verified ID is added to Config and the probe.
- Recompiled the corrected archived probe with Rustudio Luau compiler: ok=true, 15 functions, 598 instructions at optimization level 1 (878 at O0). The `OBSERVER_ID` name is now consistent. The probe remains an archive-only draft; it is not in Studio/Main and has not been executed.
- Re-read current Studio source: Main is unchanged; Server.Tests remains empty. Data source is now 253 lines and includes the optional no-profile observer branch. Updated the archived Data working-source snapshot.
- Rustudio saved the cleaned test-place source to Roblox; Output sequences 190 and 192 confirm save completion. Latest session readback is version 40, Edit mode, `unsaved_changes=false`; `Server.Tests` is empty and Config has no ObserverUserId. Save is not proof of publish. Current published version remains UNVERIFIED.
- No Batch B live DataStore operation, profile key creation/read/write, publish, or production change occurred. D17 live-test approval remains required.
