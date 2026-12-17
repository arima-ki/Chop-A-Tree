---
title: Phase 0 Profile Round-Trip Live DataStore Evidence — 2026-12-17
tags:
  - development
  - phase0
  - data
  - live-datastore
  - evidence
created: 2026-12-17
status: PASS — isolated synthetic profile round-trip; broader lifecycle checks remain open
---

# Phase 0 ProfileStore — live DataStore save/load evidence

Date: 2026-12-17 (Asia/Manila)  
Test type: LIVE DataStore API through Rustudio Studio Play; isolated synthetic profile namespace  
Target: ChopATree_Phase0_Test, PlaceId 122381743902063, UniverseId 10787052135, published place version 50.

## Objective

Verify the Phase 0 acceptance criterion: **a profile saves and loads**. The test exercised the current ServerScriptService.Server.Data module and ProfileStore package using the actual local Player, but directed all profile access to a dedicated synthetic store/key. It did not use the production profile namespace.

## Isolated namespace

| Setting | Value |
|---|---|
| ProfileStore name | P0_ProfileRoundTrip_Test_20261217 |
| Key prefix | P0_PROFILE_TEST_ |
| Profile key | Prefix + runtime test Player UserId (not reproduced in this report) |
| Sentinel | coins = 7654321 |
| Studio config during test | UseLiveStoreInStudio = true; temporary test-only Config without the Batch B owner guard |

Rustudio Output confirmed DataStores: live before each relevant run. The runner checked ProfileStore.DataStoreState == "Access" and checked that Data._test.storeIsMock() == false. ProfileStore logged that Roblox API services were available.

## Execution and observations

### 1. Save run

- Data.init() initialized the current Data module against the actual Studio Player.
- The loaded profile was confirmed to be from the isolated synthetic store/key.
- The runner set the sentinel coins = 7654321.
- Data.saveConfirmed returned true only after OnAfterSave observed a snapshot containing that exact sentinel.
- Output then confirmed the profile session was explicitly released.

### 2. Fresh Play-session read-back

- The first Play session was stopped.
- A separate new Play session started with live DataStore mode again.
- Data.init() loaded the same Player's profile from the same synthetic store/key.
- The fresh session read coins = 7654321 and emitted:
  - [P0-PROFILE-ROUNDTRIP-VERIFY] INFO ... loadedCoins=7654321
  - [P0-PROFILE-ROUNDTRIP-VERIFY] PASS: Fresh Play session loaded the exact sentinel value saved in the prior session.
- The profile session was explicitly released.

### 3. Exact-key cleanup

- Cleanup ran in a separate server-only Run after the profile session had been released.
- The script checked DataStoreState == "Access".
- It read the exact synthetic key and confirmed the expected sentinel before deletion. If the key had been absent or contained a different value, the script would have aborted without deleting.
- ProfileStore:RemoveAsync returned true for that one key.
- A subsequent ProfileStore:GetAsync returned nil.
- Cleanup result: PASS, verifiedAbsent = true, exactKeyOnly = true.

## Result

**PASS — The narrow “a profile saves and loads” acceptance criterion is met** for a synthetic profile through the current Data module and live Roblox DataStore API in Rustudio Studio Play.

This is not the same as a published live-server lifecycle test. The session was released with Data._test.release, which uses the same internal release implementation as PlayerRemoving, but the actual PlayerRemoving event was not exercised. The test also does not prove:
- published live-server restart/rejoin behavior;
- server-shutdown save handling;
- DataStore outage, throttling, or retry behavior;
- full Batch B R3 owner-gated startup/integration;
- production profile behavior.

The separate criterion “a second server cannot take over a held synthetic profile” remains supported by [[Phase 0 Tier B Live Evidence]] (2026-12-15), which records two distinct live Roblox JobIds and the synthetic ProfileStore handoff.

## Restoration and safety

- The temporary test runner was deleted.
- ReplicatedStorage.Shared.Config was restored byte-for-byte to the repository snapshot Batch C-D Mock Implementation 2026-12-17/Config.luau; UseLiveStoreInStudio = false, the Batch B R3 store/prefix and guard were restored. Config bytecode compilation passed.
- ServerScriptService.Server.Data matched the repository snapshot Batch C-D Mock Implementation 2026-12-17/Data.luau byte-for-byte; Data was not edited.
- Main remained guarded and refused startup in Studio.
- No Main-place edits, place save, publish, production DataStore keys, purchases, or Robux spend occurred.
- After all tests, the temporary runner was removed and the published test-place version 50 was reopened with discard of the remaining temporary Edit DataModel changes. Final Rustudio verification: Edit mode, PlaceVersion 50, 199 instances (the pre-test baseline), unsaved_changes = false; a whole-DataModel search found no TEMP instances. No new place save or publish was performed.

## Acceptance boundary

This PASS is limited to the save/load criterion. It does not make Phase 0 fully accepted: bad-remotes verification remains PARTIAL, analytics delivery remains PARTIAL, and receipt idempotency remains PARTIAL pending actual MarketplaceService delivery and other live-only checks.
