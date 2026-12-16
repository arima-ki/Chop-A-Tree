---
title: Phase 0 Batch B Studio Mock and Player Lifecycle Evidence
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
Rustudio: Android; fake-store Run and Player lifecycle checks were executed in the recovered Edit session; cleaned test place subsequently saved successfully with session version field `40` (not a publish verification)

## Verdict

**PASS — 15/15 fake-store acceptance cases, 0 failures; separate real-Player Studio lifecycle check also PASS.**

The runner executed twice. The final run occurred after the dedicated Batch B store namespace and namespace guard were added. Both runs returned `passed=15`, `failed=0`, `total=15`, `storeRestored=true`, and `liveStoreInStudio=false`. A separate Studio Play check then verified the actual owner Player lifecycle through `Data.init`, `ProfileStore.Mock`, `Data.saveConfirmed`, and `PlayerRemoving` cleanup.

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

Exact current test-place working-source snapshots were archived before further editor changes: [[Phase0-Batch-B-Test-Place-Data-Working-Source-2026-12-16]] and [[Phase0-Batch-B-Test-Place-Config-Working-Source-2026-12-16]]. These are test-place working copies, not production source or a published build.

## Fake-store case results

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

## Real Player lifecycle integration (Studio Mock)

**PASS — one actual Studio Player loaded, saved, and released through the real Data module.**

- Started a Studio Play session with one local player. The server-side command asserted `RunService:IsStudio()`, the exact test place/universe, `UseLiveStoreInStudio=false`, and the owner's actual Roblox UserId.
- Called `Data.init()` manually in the Play server; `Main` remained unchanged and does not start Data.
- Asserted `Data._test.storeIsMock() == true`. The Data module selected `ProfileStore.Mock`; this was not a live DataStore profile session.
- The real owner Player's profile became available through the actual `Players:GetPlayers()` path inside `Data.init`.
- Wrote marker `P0B-STUDIO-MOCK-20261216-R1` under `stats.phase0BatchBStudioMock` and called `Data.saveConfirmed`. The exact marker and JobId predicate was confirmed by `OnAfterSave`; returned `saveConfirmed=true`.
- Armed a `Players.PlayerRemoving` observer, then stopped the Play session. Output confirmed: `[P0-B-STUDIO-PLAYER] PASS PlayerRemoving released profile and cleaned Trove.` The observer checked that both `Data.get(player)` and `Data.trove(player)` were nil after the Data module's removal handling.
- Output also confirmed the server returned to Edit mode after the 14.9-second Play session, with no Studio Play errors.

The ProfileStore package printed its general “Roblox API services available” diagnostic, but the Data module's test seam explicitly reported `storeIsMock=true`; the test used the in-memory Mock object. No real Batch B key was accessed.

## PlayerAdded event integration (Studio Mock)

**PASS — Data initialized before the owner joined; the actual PlayerAdded event loaded the profile.**

- A temporary Script under `Server.Tests` recorded `Players:GetPlayers()` before initialization and found **0 players already present**.
- It asserted exact Studio place/universe, `UseLiveStoreInStudio=false`, and `Data._test.storeIsMock() == true`, then called `Data.init()` before the owner joined.
- Output sequence 69: `Data.init complete. playersAlreadyPresent=0 mockStore=true.`
- Output sequence 73: `PASS trigger=PlayerAdded Data.get loaded and exact Mock save confirmed.`
- The test wrote marker `P0B-STUDIO-PLAYERADDED-20261216-R2` and checked it using `Data.saveConfirmed` / `OnAfterSave`.
- Output sequence 81: `PASS PlayerRemoving cleared profile and Trove.`
- Output sequence 82: Studio returned to Edit mode after the 7.3-second Play session. The temporary Script was deleted; final readback showed `Server.Tests` empty.

The temporary Script compiled in the Roblox Luau compiler (`ok=true`, 7 functions, 369 instructions). This test verifies the actual PlayerAdded event path plus save and leave cleanup in Studio Mock; it does not test live persistence.

## Synthetic observer allowlist guard (Studio fake-player test)

**PASS — synthetic observer admitted without a profile; unrelated non-owner rejected.**

- Temporarily set `Config.Data.BatchBTest.ObserverUserId = 42` only for this fake-player Run check.
- The test injected a fake store whose `StartSessionAsync` throws if invoked, then called `Data._test.load` with synthetic player identities 42 and 43.
- Output sequence 184: synthetic observer 42 was not kicked, had no Trove, received no profile, and caused zero fake-store calls.
- Output sequence 185: unlisted player 43 was kicked once, had no Trove/profile, and caused zero fake-store calls.
- The temporary Script was deleted immediately after the Run. The `ObserverUserId=42` Config line was removed. Final Config readback has **no ObserverUserId configured**, `UseLiveStoreInStudio=false`; `Server.Tests` is empty.
- This is a fake-player guard test only. It does not verify a real second account or authorize B6. B6 remains disabled until a distinct observer account's Roblox UserId is verified and configured.

## Saved working state (not published)

After the temporary observer test was removed and Config restored, Studio Save completed successfully twice:
- Output sequence 190: `Saved new changes in "ChopATree_Phase0_Test" to Roblox.`
- Output sequence 192: same successful save confirmation.
- Final Rustudio session readback: Edit mode, session version field `40`, `unsaved_changes=false`, 193 instances; `Server.Tests` total 0.
- `Main` remains the 11-line Tier A + Tier B boot. Data and ReceiptService were not added to Main.

These are successful save-to-Roblox confirmations for the isolated test-place working state. No Publish action was run and the current published version remains **UNVERIFIED**.

## Isolation and cleanup evidence

- The harness asserted Studio mode, exact place/universe, and `UseLiveStoreInStudio=false` before running.
- It did not call `Data.init`, `ProfileStore.New`, real DataStore APIs, or client remotes. It injected a fake store through `Data._test.setStore` and called `Data._test.load` directly.
- H0 verified the unauthorized identity caused zero fake `StartSessionAsync` calls, no Data profile, and no retained Trove.
- The runner's returned summary confirmed `storeRestored=true`; it restored the original Data test-store reference even after all cases.
- After archiving the exact runner source, the temporary ModuleScript was deleted from Studio. Rustudio readback confirmed `Server.Tests` is empty again and the place is back to 193 instances.
- Main's boot Output confirmed: `Player Data and ReceiptService were not started.`
- No Batch B live DataStore key was created, read, or written. No publish, production change, purchase, or Robux transaction occurred.

## Follow-up: actual Player lifecycle in Studio Play (2026-12-16)

A separate server-side Studio Play check exercised the actual signed-in owner Player through the normal `Data.init()` lifecycle, without adding Data to Main:

- The server asserted Studio mode, the exact place/universe, and `UseLiveStoreInStudio=false`, then called `Data.init()` manually.
- `Data._test.storeIsMock()` returned true; the active Data store was ProfileStore.Mock, not the live DataStore.
- Output sequence 35: `[P0-B-STUDIO-PLAYER] PASS real Player loaded through Data.init + ProfileStore.Mock.`
- Output sequence 36: `[P0-B-STUDIO-PLAYER] PASS save marker confirmed through Data.saveConfirmed / OnAfterSave.`
- Output sequence 37 armed the `PlayerRemoving` cleanup observer.
- Output sequence 38: `[P0-B-STUDIO-PLAYER] PASS PlayerRemoving released profile and cleaned Trove.`
- After Play stopped, both `Data.get(player)` and `Data.trove(player)` were nil. The edit DataModel returned to Edit mode.
- Main remained unchanged; Data and ReceiptService were not added to the normal boot list.

**Result: STUDIO MOCK PASS** for actual Player join/load, save-confirmation wiring, and PlayerRemoving cleanup. This is distinct from the 15-case fake-player harness. It still does not establish persistence between separate live servers.

## Follow-up regression and observer isolation checks (2026-12-16)

After adding the optional no-profile observer bypass to Data.loadProfile, the archived H0–H14 harness was restored temporarily under Server.Tests and rerun in Studio Play against the current Data source:

- **15/15 PASS, 0 FAIL**; storeRestored=true; liveStoreInStudio=false.
- Main was unchanged. The harness was removed after the run; Rustudio confirmed Server.Tests empty and the Edit DataModel returned to 193 instances.

A separate targeted observer test temporarily set a synthetic observer ID (42) in Config, started Studio Play, and called Data._test.load with a fake player identity. Assertions passed: **zero StartSessionAsync calls, no profile, no Trove, and no Kick**. Studio Play was stopped and the synthetic Config value was removed; Config was restored to its original 93-line source. This verifies the no-profile bypass logic using a synthetic identity only. It does not identify or authorize a real second test account.

The current Data source compiled successfully after the change (24 functions, 934 instructions). The archived probe compiles (15 functions, 879 instructions) but remains archive-only and unexecuted. B6 is still disabled because no real observer UserId is configured.

## What this does not prove

The 15-case suite is a **STUDIO fake-store** result. The follow-up actual-Player check is also **STUDIO MOCK** evidence. Together they do not prove persistence across separate live servers, native live DataStore write/read behavior, cross-server locking for the actual player profile, live throttling, or server-shutdown release. Those checks remain open under D17 and the Batch B plan.

The temporary fake-store harness and follow-up observer/PlayerAdded scripts were archived or documented, then removed from Studio. Final Explorer readback confirmed `Server.Tests` is empty; Main was not changed. Live Batch B execution and any publish still require the explicit per-batch owner approval specified by D17.
