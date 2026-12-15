---
title: Phase 0 Batch B Studio Fake-Store Live Evidence
tags:
  - development
  - phase0
  - testing
  - persistence
created: 2026-12-16
status: STUDIO MOCK PASS — LIVE DATASTORE TESTS NOT RUN
---

# Phase 0 Batch B — Studio fake-store evidence

Date: 2026-12-16 (Asia/Manila)  
Place: `ChopATree_Phase0_Test` — place `122381743902063`, universe `10787052135`  
Rustudio: Android, Edit → Run (server shown), editor PlaceVersion `36`

## Verdict

**PASS — 15/15 fake-store acceptance cases, 0 failures.**

The runner executed twice. The final run occurred after the dedicated Batch B store namespace and namespace guard were added. Both runs returned `passed=15`, `failed=0`, `total=15`, `storeRestored=true`, and `liveStoreInStudio=false`.

## Source changes prepared in the isolated test place

1. `ReplicatedStorage.Shared.Config` now identifies the proposed isolated namespace:
   - Store: `P0_PlayerProfiles_BatchB_20261215`
   - Key prefix: `P0B_Player_`
   - Batch B owner: Roblox UserId `1692466097`
   - Target place/universe: `122381743902063` / `10787052135`
   - `UseLiveStoreInStudio=false` remains unchanged.
2. `ServerScriptService.Server.Data.loadProfile` checks the Batch B configuration at the start of the function, before Trove creation and before `StartSessionAsync`. It refuses a wrong place/universe, wrong store name/prefix, or Studio configuration that enables live DataStores. It rejects any UserId other than the configured owner before creating a Trove or making a profile-store request.
3. `ServerScriptService.Server.Main` was not changed. The normal boot still starts Net, Analytics, Tier A and Tier B only; Data and ReceiptService remain intentionally stopped.
4. A temporary ModuleScript runner was added under `Server.Tests`, invoked manually in Studio Run, and was not registered in Main. Its exact source is archived at [[Phase0-Batch-B-Studio-Fake-Store-Harness-2026-12-16]].

The owner ID was independently corroborated by the Rustudio session Output: `Avatar of user 1692466097`, on the signed-in Roblox session `arima (@Roarlings123)`.

Exact current test-place working-source snapshots were archived before further editor changes: [[Phase0-Batch-B-Test-Place-Data-Working-Source-2026-12-16]] and [[Phase0-Batch-B-Test-Place-Config-Working-Source-2026-12-16]]. These are test-place working copies, not production source or a published build.\n\n## Case results

| ID | Case | Result |
|---|---|---|
| H0 | Non-owner is rejected before Trove creation and before fake-store call | PASS |
| H1 | Successful profile load, UserId association, reconciliation, and cleanup | PASS |
| H2 | Nil session result | PASS |
| H3 | Thrown session-load error | PASS |
| H4 | Future profile version rejected | PASS |
| H5 | Missing migration rejected | PASS |
| H6 | Player leaves during load; late profile is ended | PASS |
| H7 | Session loss clears profile and rejects connected player | PASS |
| H8 | Explicit release ends session and disconnects cleanup listener | PASS |
| H9 | Matching OnAfterSave snapshot confirms save | PASS |
| H10 | Nonmatching save predicate times out as false | PASS |
| H11 | Throwing save predicate returns false without hanging | PASS |
| H12 | Throwing Profile:Save returns false and cleans listeners | PASS |
| H13 | Session ending during save confirmation returns false | PASS |
| H14 | Missing OnAfterSave reaches bounded timeout and cleans listeners | PASS |

The expected warning logs for H3–H5 and H11–H12 were produced by deliberate failure fixtures; each associated test passed because the Data module contained the failure as expected.

## Isolation and cleanup evidence

- The harness asserted Studio mode, exact place/universe, and `UseLiveStoreInStudio=false` before running.
- It did not call `Data.init`, `ProfileStore.New`, real DataStore APIs, or client remotes. It injected a fake store through `Data._test.setStore` and called `Data._test.load` directly.
- H0 verified the unauthorized identity caused zero fake `StartSessionAsync` calls, no Data profile, and no retained Trove.
- The runner's returned summary confirmed `storeRestored=true`; it restored the original Data test-store reference even after all cases.
- After archiving the exact runner source, the temporary ModuleScript was deleted from Studio. Rustudio readback confirmed `Server.Tests` is empty again and the place is back to 193 instances.
- Main's boot Output confirmed: `Player Data and ReceiptService were not started.`
- No Batch B live DataStore key was created, read, or written. No publish, production change, purchase, or Robux transaction occurred.

## What this does not prove

This is a **STUDIO fake-store** result, not LIVE persistence evidence. It does not prove Roblox DataStore availability, native ProfileStore serialization, real player join/rejoin, persistence across a fresh live server, cross-server lock behavior for the actual Data player profile, live throttling, PlayerRemoving scheduling, or server-shutdown release. Those checks remain open under D17 and the Batch B plan.

The temporary test runner is a preparation artifact, not part of Main or the shipped game. Live Batch B execution and any publish still require the explicit per-batch owner approval specified by D17.
