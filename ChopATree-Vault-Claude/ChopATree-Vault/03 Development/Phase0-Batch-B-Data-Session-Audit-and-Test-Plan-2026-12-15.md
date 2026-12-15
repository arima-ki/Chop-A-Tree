---
title: Phase 0 Batch B Data and Session Audit and Test Plan
tags:
  - development
  - phase0
  - persistence
  - live-test
created: 2026-12-15
status: DRAFT — OWNER APPROVAL REQUIRED
---

# Phase 0 Batch B — data and session audit / test plan

Date: 2026-12-15 (Asia/Manila)  
Target: `ChopATree_Phase0_Test` — place `122381743902063`, universe `10787052135`  
Current published baseline: PlaceVersion `33`  
Current live editor state: Edit mode; `unsaved_changes=true` remains unexplained. Do not discard or publish that state until reconciled.

## 1. Objective

Complete the Phase 0 data/session acceptance gaps without touching production player data:

- Integrate the actual `Server.Data` player-profile module in the isolated test experience.
- Prove a real player profile save and reload across a fresh live server.
- Exercise leave/rejoin release and, where safely triggerable, server-shutdown release.
- Test Data module failure paths using Studio mock/fake stores, not production DataStores.
- Preserve the already-passed synthetic cross-server ProfileStore handoff as separate evidence.

This plan does not include receipts, purchases, Robux, analytics delivery, gameplay, production place changes, or production DataStore namespaces.

## 2. Current source audit — verified in Rustudio

| Area | Observed source state | Assessment |
|---|---|---|
| `Server.Data` | Uses `Config.Data.StoreName`; loads `KeyPrefix .. player.UserId`; starts sessions, adds UserId, reconciles, migrates, registers `OnSessionEnd`, exposes `get`, `waitFor`, `saveConfirmed`, and releases on `PlayerRemoving`. | Implemented; full live player integration not yet proven. |
| `Config.Data` | `StoreName = "PlayerData"`; `KeyPrefix = "Player_"`; `UseLiveStoreInStudio = false`. | Store identifiers are not suitable for a deliberate live test. Keep Studio mock protection false. |
| `Server.Main` | Starts Net, Analytics, Tier A and Tier B probes. It does not start Data or ReceiptService. | Current published baseline deliberately excludes player Data. |
| `Server.Analytics` | Requires Data; `funnel()` reads `Data.get(player)`. | If started alongside Data, Data must appear earlier in Loader order. No analytics delivery is part of Batch B. |
| `ProfileStore` | Live server sets DataStore access; Studio checks access and Data module selects `.Mock` while `UseLiveStoreInStudio=false`. Autosave period is 300 s. | Studio mock and live DataStore paths are distinct. |
| Shutdown | ProfileStore registers `game:BindToClose`; in Access state it marks `IsClosing`, calls `SaveProfileAsync(profile, true, nil, "Shutdown")` for active profiles, and waits for active load/save jobs. | Source inspection PASS; live shutdown behavior still requires a controlled server restart test. |
| Test seams | `Data._test` exposes `setStore`, `getStore`, `load`, `release`, and `storeIsMock`. | Useful for controlled Studio-only fake-store checks; never expose through a client remote. |
| Test folder | `Server.Tests` currently exists but is empty. | Archived DataTests references `TestKit` and `Fakes` modules that are not present in the repository tree; do not restore that file alone and claim it is runnable. |

A read-only scan of all current Lua source found DataStore entry points only in `Server.Data`, `Server.Phase0TierBProbe`, and the vendored ProfileStore library. The Tier B probe uses its separate synthetic store `P0Accept_20261214` and key `P0T_LOCK_K4`; it is not the player Data store.

## 3. Primary isolation configuration — proposed, not yet applied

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

## 4. Proposed isolated test build

Temporary test-place-only source changes:

1. Change only `Config.Data.StoreName` and `Config.Data.KeyPrefix` to the proposed Batch B values. Keep all other Config fields unchanged, especially `UseLiveStoreInStudio=false`.
2. Replace the test-place `Main` boot list with the minimum Batch B services: `Data`, then a temporary server-only `Phase0BatchBProbe`. Do not start Tier A, Tier B, Net, or ReceiptService in this build. Analytics is not required for this test and is omitted.
3. Add an exact place/universe guard in Main and in the probe: place ID must be `122381743902063`, universe ID must be `10787052135`. Refuse to start on any other place.
4. The probe is server-only and owner-only. It creates no client remote and accepts no client payloads.
5. On the first live join, wait for `Data.waitFor(player)`, write one namespaced marker under `data.stats.phase0BatchB`, and call `Data.saveConfirmed` with a predicate matching the exact run marker.
6. On a later join, read the same marker from the loaded player profile and compare the stored first JobId with the current JobId. A matching marker on a different JobId proves the player Data module loaded the saved profile on a fresh server.
7. Log only the test run marker, outcome, place version, and JobId. Do not print the full UserId or profile contents.

No changes are planned to the ProfileStore library, receipt handling, production configuration, or gameplay systems.

## 5. Acceptance matrix

| ID | Check | Method | Pass condition |
|---|---|---|---|
| B1 | Namespace guard | Read back Config and Main before publish; inspect live boot logs | Exact test store/prefix and exact place/universe guard are present; production names absent from active Data config. |
| B2 | First player-profile load | Fresh live join | Data profile loads; server log identifies test run and confirms the expected profile fields exist. |
| B3 | Save confirmation | Probe writes one marker and calls `Data.saveConfirmed` | `OnAfterSave` predicate confirms the exact marker; log says SAVE_PASS. |
| B4 | Leave/rejoin persistence | Owner leaves; empty server is allowed to close; owner rejoins | Same marker loads from the test store on a different JobId; log says REJOIN_PASS. Same JobId is PARTIAL for persistence but does not prove a fresh server. |
| B5 | Session release on leave | Data's PlayerRemoving path plus subsequent successful profile acquisition | Rejoin acquires the same player key without a stale session lock. |
| B6 | Server shutdown release | Keep owner connected while the isolated test server is restarted through the test experience's server-management control; then rejoin | ProfileStore shutdown save completes and the new server loads the saved marker. If a controlled restart cannot be initiated or observed, mark UNVERIFIED; do not substitute the ordinary PlayerRemoving path. |
| B7 | DataStore failure handling | Studio-only fake-store tests against Data._test seams | Throwing/nil load, migration refusal, leave-during-load, session loss, save throw, failed save predicate and timeout all return safely; no real DataStore. |
| B8 | Throttling behavior | Static review of ProfileStore retry/error path plus Studio fake failure simulation | Data layer fails closed and reports errors; no deliberate live request flooding. Real platform throttling remains UNVERIFIED unless naturally observed. |
| B9 | Cleanup | After evidence capture, release profile, confirm no active session, then remove only the exact test key from the dedicated Batch B store | Exact key deletion succeeds; no other keys/stores are touched. |

## 6. Test sequence and stop conditions

1. Reconcile the unexplained Rustudio dirty flag without discarding unverified edits. Preserve PlaceVersion 33 as the rollback baseline.
2. Apply the temporary Config/Main/probe changes in the test place only; re-read every changed source and verify the exact namespace and guard.
3. Run Studio Play first. Confirm `UseLiveStoreInStudio=false` selects ProfileStore.Mock and no real player DataStore key is touched.
4. Publish only the isolated test build after the Batch B live-test authorization gate is satisfied.
5. Run B1–B5 with the owner as the only tester. Do not use the friend's profile or any production player profile.
6. Run B6 only through a controlled restart of this test experience. Do not attempt to force shutdown from arbitrary scripts.
7. Run B7 in Studio mock mode. Do not induce real DataStore errors by flooding requests or repeatedly retrying.
8. Capture fresh server Output or owner-provided Developer Console evidence. Record JobIds and published PlaceVersions.
9. Clean up only the exact Batch B test key after the readback evidence is recorded.
10. Restore the original Config and original 11-line Main byte-for-byte; remove the temporary probe; re-read all three. Publish the restored test place only after confirming the temporary test namespace and probe are absent.

Stop immediately if the place/universe guard fails, the active Config shows `PlayerData` / `Player_`, any production identifier appears, DataStore access is unexpected, a non-owner player joins, profile load is ambiguous, a save cannot be confirmed, or the current source differs from the recorded baseline.

## 7. Rollback and cleanup

- Rollback baseline: published test PlaceVersion 33; original Main is the 11-line Tier A + Tier B acceptance boot; original Config values are `PlayerData` / `Player_` and `UseLiveStoreInStudio=false`.
- The rollback is source restoration in the isolated test place only. Do not open or publish the production place.
- The Batch B profile key is temporary test data. Retain it only long enough to complete first-save, rejoin, and any required shutdown readback. Then remove only `P0B_Player_<UserId>` from `P0_PlayerProfiles_BatchB_20261215` after confirming its session is inactive.
- Do not use broad store clearing, prefix scans with deletion, or `RemoveAsync` on any key outside this one exact test key.
- If key removal cannot be confirmed, record the key as retained test data and do not claim cleanup PASS.

## 8. Approval gate and status

**Status: DRAFT — SOURCE AUDIT COMPLETE; LIVE EXECUTION NOT AUTHORIZED BY THIS DOCUMENT.**

D17 requires the owner to approve each live-test batch after seeing its exact scope, place/universe, namespace, publish requirements, effects, safeguards, rollback/cleanup, and stop conditions. This document supplies those details. The owner's later general instruction to continue development authorizes preparation and reversible test-place work, but it does not silently waive D17's batch-specific live-test gate.

No Batch B source changes, publish, real player DataStore access, test key creation, purchase, or Robux spend have occurred during this audit.
