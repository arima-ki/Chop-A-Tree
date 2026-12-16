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

# Phase 0 Batch B — Studio Mock and Player Lifecycle Evidence

Date: 2026-12-16 (Asia/Manila)  
Target: `ChopATree_Phase0_Test` — place `122381743902063`, universe `10787052135`  
Owner: `1692466097` (corroborated by Rustudio signed-in account `arima (@Roarlings123)`)

## Verdict

**Studio preparation: PASS. Live Batch B: NOT RUN.**

The latest H0–H14 fake-store run passed **15/15, 0 failures** against the final typed observer guard. Separate Studio Mock tests also verified actual Player current-player loading, actual `PlayerAdded` loading, save confirmation, `PlayerRemoving` cleanup, and the no-profile synthetic observer guard.

## Current saved test-place state

- `Config.Data.StoreName = "P0_PlayerProfiles_BatchB_20261215"`
- `Config.Data.KeyPrefix = "P0B_Player_"`
- `Config.Data.UseLiveStoreInStudio = false`
- `Config.Data.BatchBTest` contains the exact place/universe, owner UserId, and expected store/prefix. **No `ObserverUserId` is configured.**
- `Data.loadProfile` guards the exact place/universe, exact store/prefix, and Studio live-store flag before Trove creation or `StartSessionAsync`. It admits the owner. A separately configured positive-integer observer ID (distinct from owner) may remain connected without profile loading, Trove creation, or store calls; all other non-owners are kicked before those side effects.
- `Main` remains the original 11-line Tier A + Tier B boot. It does not start Data or ReceiptService.
- `Server.Tests` is empty; all temporary harness scripts/modules were removed after testing.
- Rustudio final state: Android, Edit mode, version field `42`, `unsaved_changes=false`, 194 instances. Output sequences 386 and 388 confirm successful Save to Roblox.
- Save is not Publish. No Publish action was run; current published version remains **UNVERIFIED**.

Exact current source snapshots:
- [[Phase0-Batch-B-Test-Place-Data-Working-Source-2026-12-16]]
- [[Phase0-Batch-B-Test-Place-Config-Working-Source-2026-12-16]]

## H0–H14 fake-store acceptance

**Latest run: 15/15 PASS, 0 FAIL** (Output sequence 375; tool result also returned `storeRestored=true`, `liveStoreInStudio=false`).

| ID | Scenario | Result |
|---|---|---|
| H0 | Non-owner rejected before Trove creation and fake-store call | PASS |
| H1 | Successful profile load, UserId association, reconciliation and release | PASS |
| H2 | Nil session | PASS |
| H3 | Thrown load | PASS |
| H4 | Future profile version rejected | PASS |
| H5 | Missing migration rejected | PASS |
| H6 | Leave during load; late profile ended | PASS |
| H7 | Session loss clears profile and rejects connected player | PASS |
| H8 | Explicit release ends session and cleans listener/Trove | PASS |
| H9 | Matching `OnAfterSave` snapshot confirms save | PASS |
| H10 | Predicate mismatch times out false | PASS |
| H11 | Throwing predicate returns false | PASS |
| H12 | Throwing `Profile:Save` returns false | PASS |
| H13 | Session ends during save confirmation | PASS |
| H14 | Missing `OnAfterSave` reaches bounded timeout | PASS |

The runner used an injected fake store and `Data._test` seams. It did not call `Data.init`, `ProfileStore.New`, a real DataStore API, or a client remote. Expected failure-fixture warnings for H3–H5 and H11–H12 were contained; the associated cases passed. The runner restored the previous store reference. Exact source: [[Phase0-Batch-B-Studio-Fake-Store-Harness-2026-12-16]].

## Actual Player lifecycle — Studio Mock

Two distinct Studio Play checks passed:

1. **Current-player enumeration path:** the owner Player was already present when `Data.init()` was manually called. `Data._test.storeIsMock()` returned true, profile loaded, marker `P0B-STUDIO-MOCK-20261216-R1` was confirmed by `Data.saveConfirmed` / `OnAfterSave`, and `PlayerRemoving` cleared both `Data.get(player)` and `Data.trove(player)`. Output sequences 35–38 record the PASS messages.
2. **Actual PlayerAdded event path:** temporary startup Script recorded `Players:GetPlayers()` **before** `Data.init()`; it was zero. After `Data.init()`, the owner joined through `PlayerAdded`. Output sequence 69 recorded `playersAlreadyPresent=0 mockStore=true`; sequence 73 confirmed `PlayerAdded` loaded the profile and the exact Mock save marker; sequence 81 confirmed PlayerRemoving cleanup; sequence 82 returned Studio to Edit. Marker: `P0B-STUDIO-PLAYERADDED-20261216-R2`.

Both checks used ProfileStore.Mock in Studio, not the live player DataStore. Data was manually initialized only inside the temporary Studio test scripts; Main was not changed.

## Synthetic observer guard — fake-player test

**PASS** after the final positive-integer validation was added to the optional observer branch.

With a temporary `ObserverUserId=42` in Config, the test called `Data._test.load` using synthetic identities:
- ID 42: not kicked; no profile; no Trove; zero fake-store calls.
- ID 43: kicked once; no profile; no Trove; zero fake-store calls.

Output sequences 210–211 record both PASS results. The temporary Config value and Script were removed afterward. Final Config has no `ObserverUserId`. This is not a real second account and does not qualify as B6 evidence.

## Compile checks and archived live-test drafts

- Active `Server.Data`: Luau compile PASS, 24 functions, 908 instructions at optimization level 1 (946 at O0).
- Corrected server-only probe draft: compile PASS, 15 functions, 598 instructions at optimization level 1 (878 at O0). The observer identifier is consistent (`OBSERVER_ID`). It is archived only; not inserted into Studio/Main and not executed.
- Guarded Batch B Main draft: compile PASS, 1 function, 118 instructions at optimization level 1 (126 at O0). It is an owner-only B2–B5 draft; it refuses to start if `ObserverUserId` is configured. It is archived only; not inserted into Studio/Main and not executed.
- Drafts: [[Phase0-Batch-B-Player-Profile-Probe-2026-12-16]] · [[Phase0-Batch-B-Main-Draft-2026-12-16]].

B6 requires a real second account's verified Roblox UserId, a matching Config/probe value, and an owner-approved live test plan. Until then B6 remains disabled/UNVERIFIED. The owner-only Main draft does not enable B6.

## What remains UNVERIFIED / not run

No real Batch B DataStore request was made. No live profile key was created, read, written, or deleted. No live player profile was acquired; no fresh-live-server rejoin, live cross-server observation, live throttling, or live shutdown/release test occurred. No publish, production change, purchase, or Robux spend occurred.

The Studio tests establish code-path behavior in Mock/fake-store conditions only. They do not establish real Roblox DataStore persistence, ProfileStore's live serialization/session lock, or server shutdown behavior.

**D17 remains binding:** explicit owner approval of the exact Batch B live scope is required before any publish or live DataStore action. The exact plan and safeguards are in [[Phase0-Batch-B-Data-Session-Audit-and-Test-Plan-2026-12-15]].
