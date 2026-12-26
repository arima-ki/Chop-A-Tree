---
title: Phase 0 Studio Regression Rerun 2026-12-26
tags: [development, phase0, evidence, studio, testing]
created: 2026-12-26
status: verified-studio-run
---

# Phase 0 Studio Regression Rerun — 2026-12-26

## Verdict

**STUDIO PASS — 279 PASS / 0 FAIL / 12 LIVE-ONLY SKIP.**

This is a successful one-player Studio regression run using the in-memory ProfileStore mock and mock/fake test dependencies. It is not live DataStore, cross-server, shutdown, analytics-delivery or purchase evidence. Phase 0 remains **NOT FULLY ACCEPTED**.

## Environment

- Test type: **STUDIO**.
- Device/editor: Rustudio on Android.
- Place: `ChopATree_Phase0_Test`.
- PlaceId: `122381743902063`.
- UniverseId: `10787052135`.
- Place version before the run: 68.
- Place version after the final save: **69**.
- Initial state: Edit mode, 1,336 instances, no unsaved changes.
- Team Create: not connected.
- File Sync: off; no project attached.
- Test runner: `ServerScriptService.Server.Phase0Tests`, disabled by default.

## Correction under test

The in-place `ServerScriptService.Server.Tests.DataTests` regression example used:

- `stationTier = 4`
- `runMultiplierLevel = 2`

The legacy output formula is:

`15 SP/haul × 1.5 = 22.5 SP/haul`

The integrated progression has rates 1, 2, 5, 12, 30, 80 and 240 SP per haul. The lowest level that does not reduce 22.5 is 30 SP/haul, which is **speedLevel 4** (zero-based). The in-place test had incorrectly expected 3.

The test description and expected value were corrected to level 4, matching the already-merged source snapshot from PR #76. The only change made for this rerun was that test assertion/description; gameplay logic was not changed. The resulting DataTests source compiled successfully.

## Safety preflight

Read-only checks and the test runner's own assertions confirmed:

| Guard | Observed value |
|---|---|
| `RunService:IsStudio()` | `true` |
| `game.PlaceId` | `122381743902063` |
| `Config.Data.UseLiveStoreInStudio` | `false` |
| ProfileStore `SkipStudioDataStoreProbe` attribute | `true` |
| ProfileStore `DataStoreState` | `NoAccess` |
| Runner's selected store | `Data._test.storeIsMock() == true` during Play |
| Runner's live-store assertion | PASS |
| `Phase0Tests.Disabled` before run | `true`; temporarily enabled only for this run |

The server runner emitted:
- Output seq67: `[Phase0] PASS [STUDIO] Safety: Data selected the in-memory ProfileStore mock`.
- Output seq68: `[Phase0] PASS [STUDIO] Safety: ProfileStore live DataStore access is disabled for this candidate`.

Therefore the Phase0 Data suite's player-profile assertions used the Studio in-memory mock, not a real Roblox DataStore. The no-access diagnostic guard also prevented ProfileStore's optional Studio probe from writing its diagnostic key.

## Results

Final Output line (seq507):

`[Phase0] DONE 279 passed, 0 failed, 12 skipped`

No `[Phase0] FAIL` lines were returned by the Output filter.

| Test group | PASS | FAIL | SKIP |
|---|---:|---:|---:|
| Safety | 2 | 0 | 0 |
| Core | 28 | 0 | 1 |
| Net | 54 | 0 | 3 |
| Data | 77 | 0 | 4 |
| Analytics | 32 | 0 | 2 |
| Receipt | 32 | 0 | 2 |
| NetRateStrikePolicy | 18 | 0 | 0 |
| AnalyticsMock | 13 | 0 | 0 |
| ReceiptLedger | 15 | 0 | 0 |
| Plot | 8 | 0 | 0 |
| **Total** | **279** | **0** | **12** |

Module summaries are Output seq497–506. Compared with the previous 278 PASS / 1 FAIL result, the corrected assertion now passes, producing 279 PASS / 0 FAIL. The two storage-safety assertions are included in the run's Safety group.

## LIVE-ONLY skipped checks

These 12 checks were deliberately skipped because Studio cannot prove the actual live platform behaviour:

1. Loader failure behaviour during a real live-server boot.
2. A queued remote call from a player who has already left.
3. The real client-to-server `RemoteEvent.OnServerEvent` path using a client `FireServer`.
4. Rate limits and kicks under real mobile/network latency and reordering.
5. A second server being unable to load a profile held by another server.
6. Profile persistence across real server restarts.
7. Real DataStore failures, throttling and save retries.
8. Session release during real server shutdown (`ProfileStore.IsClosing`).
9. Events appearing on the Creator Hub analytics dashboard.
10. Analytics budget scaling with real concurrent players.
11. Roblox invoking `MarketplaceService.ProcessReceipt` for an actual Developer Product purchase.
12. Roblox retry behaviour after `NotProcessedYet`.

A SKIP is not a pass and none of these behaviours is upgraded by this Studio result.

## Runtime Output caveats

- The original regression run's Output seq51 contained a client-labelled `[Loader] Data.init failed: DataStore can't be accessed from client` message. A read-only plugin inventory then identified an obsolete local plugin named `user_ChopATree_Phase1_LocalDev_P1A5_Schema_v2_Candidate_FINAL3_20261217.rbxl.rbxm` (plugin ID 12) as actively running, with recorded errors matching the stale `ReplicatedStorage.Shared` and `Server.Net` startup messages. The plugin was unloaded (not deleted). A follow-up Play startup with `Phase0Tests.Disabled=true` then showed all current server services initializing normally and no fresh error-level Output, including no recurrence of the client-labelled DataStore error (Output seq512–530; error filter empty). This controlled before/after evidence strongly identifies the stale local plugin as the source of the earlier anomaly for this session. The plugin file remains on device and may load again after a Rustudio restart; verify plugin state after restart. No server/client boundary was changed.
- Output seq78 and seq87 contain expected test-fixture errors: `FixtureFailRequire` deliberately throws during the Loader regression, and `FixtureFailInit` deliberately fails its `init()` regression. The associated tests passed.
- Other warnings from Net, Data, Analytics and Receipt tests are deliberate invalid-payload or fault-injection scenarios. No Phase0 FAIL assertion was emitted.

## Saved state and recovery

- Play was stopped and Rustudio returned to Edit mode.
- `ServerScriptService.Server.Phase0Tests.Disabled` was restored to `true` and re-read after the run.
- A local backup copy was saved at:

  `/data/user/0/io.github.rippelz.rustudio/files/imports/ChopATree_Phase0_Test_v68_PostFix_PreCloudSaveBackup_20261226.rbxl`

  Rustudio reported 264,563 bytes and 1,336 instances. The filename says v68 because it was copied from the v68 session before the cloud-place Save.
- Rustudio Save then completed. A fresh session readback confirmed Edit mode, PlaceVersion **69**, 1,336 instances and `unsaved_changes=false`.
- This is a saved isolated test-place version. **It was not published.**

## Acceptance limits and remaining work

This run is not enough to close Phase 0. The original fully-accepted gate still requires adequate evidence for all five criteria:

1. Invalid remote requests are rejected.
2. A player profile saves and loads.
3. A second server cannot take over a held profile.
4. An analytics test event is delivered and visible in Creator Hub.
5. Receipt idempotency is verified.

This Studio run contributes regression evidence for the code paths and mock seams; it does not independently prove all live-only platform behaviours. Any future live batch needs its own exact owner-approved target, namespace, expected writes, rollback, cleanup and stop conditions.

No main/production place, production DataStore key, production player profile, purchase, product ID, Robux, live economy setting, visual asset or production configuration was changed. No Roblox publish occurred.
