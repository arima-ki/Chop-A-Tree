---
title: Batch B2 / R4 Preparation and Pause — 2026-12-18
tags: [session-log, phase0, batch-b, r4, paused, handoff]
created: 2026-12-18
status: PAUSED — RESUME TOMORROW; OWNER PARTICIPATION REQUIRED LATER
---

# Batch B2 / R4 preparation and pause — 2026-12-18

## Session outcome

**Production/test execution paused at the preparation boundary.** R4 has not been run live. The next work session must resume from the exact editor and evidence state below rather than treating this candidate as saved, published, or tested live.

The owner's instruction was to proceed with Batch B work using the ro-engineer workflow, avoid routine progress interruptions, and stop when the next required step belonged to the owner. The existing R4 authorization clarifies that B2 (first owner profile load) already passed in R3; the current R4 preparation is for the remaining read-only B6 observation and B7 shutdown-save evidence, with B1/B2/B3/B4/B10 as setup/closeout steps. R3 B5 remains separate and is not repeated.

## Work performed today

### Repository and evidence review

- Confirmed the repository is `arima-ki/Chop-A-Tree`, default branch `main`.
- Re-checked PR **#61** and verified it is closed and merged into `main` at 2026-12-18 11:49:01 UTC (merge commit `f1fb291d0f7bcc1856080552f02425d1dd7de2e7`). It reconciles Batch A and R3 evidence. It does not perform or prove any R4 live action.
- Other 2026-12-18 work is already recorded in the existing same-day Dev Log and Phase Tracker entries: Phase 1 foundation audit/corrections, six-plot world foundation, Phase 0 candidate integration and Studio mock isolation, and Batch A/R3 evidence reconciliation. This R4 note adds the later preparation/pause checkpoint rather than duplicating those earlier records.
- Read the R4 preparation authorization, B6/B7 candidate plan, candidate verification report, and live evidence template from the R4 preparation branch.
- Confirmed that the R4 baseline branch is a candidate/source branch, not the place's published build. It is 15 commits ahead of `main`, 0 behind at the time of inspection.
- Loaded and applied the ro-engineer implementation/review guidance. Inspected the current Data, Config, Main, Probe, DataTests and vendored ProfileStore source in Rustudio.

### Rustudio source preparation

Five scripts in the isolated test place's Edit DataModel were modified:

| Script | Work recorded |
|---|---|
| `ReplicatedStorage.Shared.Config` | Added `BatchBTest.PreserveProfileForShutdownTest = true` as a test-only switch for the R4 shutdown path. |
| `ServerScriptService.Server.Data` | Added a per-player deferred-release flag; the test seam `Data._test.setPreserveForShutdownTest` can arm it only when the Batch B flag is enabled and the player is the configured owner. The first PlayerRemoving release then clears Data/Trove references but skips `profile:EndSession()` for that armed owner so ProfileStore can retain the active profile for BindToClose. |
| `ServerScriptService.Server.Main` | Kept strict isolated-place, universe, namespace, owner and observer gates; requires PlaceVersion 56 or later, rejects Studio, and requires the shutdown-test flag before starting only Data and the server-only probe. |
| `ServerScriptService.Server.Phase0BatchBProbe` | On confirmed B3 save, arms the shutdown hold. B6 remains a bounded read-only `ProfileStore:GetAsync` observation from the designated no-profile observer. B7 observes `OnLastSave("Shutdown")`, confirms the shutdown marker through `OnAfterSave`, and requires a fresh-server marker readback. |
| `ServerScriptService.Server.Tests.DataTests` | Added a MOCK fixture for the deferred PlayerRemoving path, asserting Data/Trove references clear while the mock profile's EndSession count remains zero; the fixture then ends its own mock profile. |

The current five-script source was exported to a separate archive; see [[03 Development/01 Phase 0 - Foundation/06 Source Snapshots/Batch B/R4 Paused Candidate 2026-12-18/README|R4 paused candidate source manifest]].

### Compile and test evidence

- Rustudio compiler check: **5/5 current edited scripts returned `ok=true`** (Config, Data, Main, Phase0BatchBProbe, DataTests).
- Latest Data module Output summary: **50 PASS / 0 FAIL / 4 LIVE-ONLY SKIP**.
- The exact newly added assertion message for the R4 deferred-release fixture was not found in the inspected Output results. Therefore the aggregate Data result is recorded, but that specific new assertion remains **UNVERIFIED** until a fresh run produces its own matching PASS line.
- No R4 B1/B2/B3/B4/B6/B7/B10 live run occurred. All R4 live checks remain **UNVERIFIED**. R3 B5 remains the existing separate R3 PASS.
- The R4 source branch's earlier verification report states a 6/6 compile pass for its prior snapshot and a 50/0/4 Data MOCK/STUDIO run. This session separately recompiled the five current edited scripts; do not conflate the earlier report with this later source delta.

### ProfileStore lifecycle inspection

The vendored ProfileStore source was read around its save and shutdown implementation:

- Active profiles are added to the internal `AutoSaveList` when a session is established.
- They are removed from that list when the profile session is ended/released.
- On server shutdown, ProfileStore's `BindToClose` handler sets `ProfileStore.IsClosing`, copies the active list, and invokes `SaveProfileAsync(profile, true, nil, "Shutdown")` for each still-active profile.
- `OnLastSave` with reason `"Shutdown"` fires before the final save write. `OnAfterSave` fires after the save result is received.
- This supports the intended mechanism: if the test-only PlayerRemoving path does not call `EndSession()`, the profile should still be in ProfileStore's internal active list for BindToClose. It is not proof that the real server shutdown will complete and save successfully; B7 still needs live evidence and fresh-server readback.

## Important plan deviation / review item

The original R4 plan explicitly said it would **not change the shared Data PlayerRemoving release lifecycle** to force a B7 result. The current Rustudio candidate adds an armed, owner-only, test-config-gated exception inside `Data.release` that skips `EndSession()` for the first owner departure.

This is restricted by the R4 Config flag and the private `Data._test` seam, and the guarded Main requires the same flag. Nevertheless, it changes the shared Data module's release behavior in the candidate and is a deviation from the written plan. Before any save/publish/live run, review whether this test seam is acceptable, whether the guard is sufficiently fail-closed, and whether its scope should be redesigned. It must not be silently adopted into main or production.

## What was learned

1. A source branch snapshot and the active Studio editor can diverge. The original R4 source archive did not contain the later shutdown-deferral edits. Future work must export the actual current Rustudio source and compare it against both the original baseline and the current editor before making further changes.
2. A successful Luau compiler result proves the script compiles; it does not prove that PlayerRemoving, ProfileStore BindToClose, DataStore persistence, or shutdown save ordering works.
3. The ProfileStore BindToClose implementation uses its own active-profile list. Clearing the game's `profiles[player]` table is not itself the same as ending ProfileStore's session.
4. B6 is deliberately read-only. It demonstrates Server B can observe Server A's active-session metadata and marker through `GetAsync`; it does **not** attempt a competing `StartSessionAsync` and therefore does not prove second-server takeover denial. The R4 plan explicitly prohibits a competing acquisition attempt because ProfileStore's force-load path may progress toward takeover. Preserve this exact evidence boundary.
5. A test assertion should be matched to a fresh, specific Output line before it is reported as individually PASS. An aggregate test count is not enough to claim a new assertion passed.
6. PlaceVersion guards are useful deployment safeguards: R4 requires version 56+, while the published baseline at pause is 55, so the current published server cannot start this candidate.
7. A cloud-save log entry and the editor's `unsaved_changes` indicator are separate evidence. A prior save event was present in Output, but the saved version and whether it included every final edit were not confirmed.

## Improvements required before resuming live work

- Re-inspect the exact open Rustudio session, place, mode, version, instance count, `unsaved_changes`, Output and current source. Do not assume Android app/editor state survived the pause.
- Compare the five archived R4-current source files with a fresh Rustudio export and with the original R4 baseline snapshots. Review every change, particularly the Data release deviation.
- Re-run the isolated Data MOCK tests and capture a fresh Output line for the new deferred-release assertion. Keep `UseLiveStoreInStudio=false`; never let these tests touch live DataStores.
- Review R4 B6/B7 acceptance with the owner. B6 is read-only and cannot be described as a competing session-lock rejection test.
- Confirm B7's actual shutdown sequence: the owner must remain in Server A after B3/B6; the server must be shut down through the isolated experience's server-management control, not by the owner manually leaving; a fresh JobId must read back the shutdown marker after the confirmed save.
- Check the new Data release test seam's cleanup and non-test behavior. If the candidate is saved, confirm it is reopened cleanly and `unsaved_changes=false` before considering publication.
- The next user participation point is the owner's review/decision on the candidate and, only after separate approval, the isolated-place save/publish and two-account/server-management procedure.

## Cautions and hard boundaries for the next session

- Target only `ChopATree_Phase0_Test` (PlaceId `122381743902063`, UniverseId `10787052135`). Never switch this candidate to the main experience.
- R4 requires published PlaceVersion **56 or later**. The inspected place reported version 55; do not try to run R4 against v55.
- Exact R4 namespace: `P0_PlayerProfiles_BatchB_20261218_R4`; prefix `P0B_R4_Player_`; exact owner key `P0B_R4_Player_1692466097`; marker `P0B-20261218-R4`; owner UserId `1692466097`; designated observer UserId `1673651023`.
- The observer ID was owner-confirmed earlier but was not independently identity-verified. It is a no-profile observer only; other non-owner accounts must be rejected.
- R4 is single-use. Do not reuse R2/R3/R4 markers or keys; do not manually delete keys. B10 may remove only the exact R4 owner key after its planned evidence sequence, with uncached absence readback. If the run is inconclusive and cleanup occurs, a retry needs a fresh namespace/marker and separate approval.
- Do not publish or run a live test without renewed, exact owner approval covering the published build, test accounts, sequence, namespace, cleanup, rollback and stop conditions. This preparation permission is not a blanket release approval.
- No purchases, receipt tests, Robux, analytics delivery, economy changes, production DataStores, or production profiles are part of this R4 work.
- If the armed owner leaves but the server is not shut down, the ProfileStore session may remain active until the server closes. Follow the plan's server-management shutdown sequence; do not treat an ordinary player departure as B7 evidence.
- Investigate the separate client Output error `DataStore can't be accessed from client` by tracing why the client startup path attempts `Data.init`. Do not call DataStore APIs from a LocalScript/client context.
- Do not assume R3 B5 or Tier B synthetic handoff proves R4 B6/B7.

## Pause / resume checkpoint

**Paused:** 2026-12-18, after local candidate preparation, source export, compiler checks, and ProfileStore shutdown-path inspection.

**Resume tomorrow from this order:**

1. Inspect the current Rustudio session and verify the exact active place/editor state.
2. Compare all five current snapshots to fresh Rustudio source and the original R4 baseline.
3. Resolve/review the Data release lifecycle deviation.
4. Run the final isolated MOCK regression and verify the specific new assertion in Output.
5. Update the candidate verification report from actual evidence.
6. Stop at the owner-review gate. Only after the owner separately approves save/publish/live execution may the R4 live procedure proceed.

**Current decision:** no R4 save, publish, live DataStore operation, live test, or cleanup was performed during this paused session. Preserve the editor state; do not discard changes or reopen an older version until its exact state has been inspected.


## Owner update — test place published and Rustudio safe-to-leave check (2026-12-18, 21:38)

The owner reported publishing the isolated test place. Rustudio evidence was then inspected:

- Output seq 2311 at 21:25:03: `Published new changes in "ChopATree_Phase0_Test" to Roblox.`
- Output seq 2316 at 21:38:16: `Saved new changes in "ChopATree_Phase0_Test" to Roblox.`
- Fresh `session_info`: PlaceId `122381743902063`, UniverseId `10787052135`, displayed PlaceVersion **57**, Edit mode, loading=false, `unsaved_changes=false`, 1,337 instances, no other Rustudio windows.
- No active Play session was reported.

**Status update:** the isolated test place is now published at the displayed version 57 and the editor has no pending unsaved changes. Rustudio is safe to leave without losing editor changes. This is not evidence that R4 live B6/B7 was executed or passed. The prior Data MOCK run remains 50 PASS / 0 FAIL / 4 LIVE-ONLY SKIP, and the new deferred-release assertion still lacks individually inspected PASS output. Do not treat publication as live test verification.
