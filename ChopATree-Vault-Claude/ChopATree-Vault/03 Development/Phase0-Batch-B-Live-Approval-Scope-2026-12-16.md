---
title: Phase 0 Batch B live approval scope
tags:
  - development
  - phase0
  - persistence
  - approval
created: 2026-12-16
status: PREPARED — NOT AUTHORIZED
---

# Phase 0 Batch B — proposed live scope for owner approval

This document defines the smallest useful live Batch B test. It is a request for explicit D17 authorization, not authorization by itself.

## Target and exact identifiers

| Item | Exact value |
|---|---|
| Experience | ChopATree_Phase0_Test |
| Place ID | 122381743902063 |
| Universe ID | 10787052135 |
| Owner profile subject | Roblox UserId 1692466097 |
| DataStore | P0_PlayerProfiles_BatchB_20261215 |
| Key prefix | P0B_Player_ |
| Exact owner key | P0B_Player_1692466097 |
| Run marker | P0B-20261216-R1 |
| Studio live-store flag | false; Studio must use ProfileStore.Mock |

Only the isolated test place is in scope. Production places, production DataStores, other players' profiles, receipts, purchases, Robux, analytics delivery, and gameplay are excluded.

## Exact live checks included

- B1 — Verify exact place, universe, DataStore name, key prefix, owner ID, and live-only configuration before activation.
- B2 — On the owner's first live join, load only UserId 1692466097's profile through Server.Data.
- B3 — Write one marker to stats.phase0BatchB and require Data.saveConfirmed to confirm the exact runId, placeId, universeId, and first JobId.
- B4 — Owner leaves; after the first server releases/closes, owner rejoins. The same marker must load on a different JobId.
- B5 — Confirm PlayerRemoving release and successful reacquisition of the same exact key.
- B10 — After evidence capture and confirmation that the session is inactive, remove only P0B_Player_1692466097 from P0_PlayerProfiles_BatchB_20261215. If deletion cannot be confirmed, retain and document the one test key; never claim cleanup PASS.

B6 (second-server observer) and B7 (controlled shutdown) are explicitly excluded from this proposed batch. B6 remains disabled until a second Roblox account's exact UserId is verified and configured. B7 requires a separate controlled-restart plan and approval. B8 Studio fake-store testing is already complete; B9 is static review only, with no deliberate live request flooding.

## Required temporary test build

- Replace Main only in the isolated test place with the archived guarded Main draft.
- Add the archived server-only Batch B probe.
- Main must refuse to start in Studio or on any place/universe/namespace mismatch.
- Main starts only Data and the Batch B probe; it does not start Tier A, Tier B, Net, Analytics, or ReceiptService for this batch.
- Data.loadProfile enforces the exact place/universe and namespace, rejects every non-owner before Trove creation and profile-store calls, and preserves the optional no-profile observer bypass only when a verified distinct ObserverUserId is configured. For this batch no observer ID is configured; all non-owner accounts remain rejected.
- UseLiveStoreInStudio remains false. No Studio test may access live DataStores.
- No client remotes, client payloads, or client-supplied keys are involved.

## Publication scope

The approved batch includes two publications, both to the isolated test place only:

1. Publish the guarded temporary Batch B build after verifying the current published version and all exact source/config guards.
2. After B1–B5 and exact-key cleanup, restore original Config and Main, remove the temporary probe, verify the rollback, and publish the restored isolated test place. This second publication is part of the rollback and prevents the temporary Batch B boot from remaining the published test-place build.

Neither publication touches the production place.

## Effects and limits

The approved live operation would create or update only the exact dedicated owner key above. It will persist one test marker in that profile. The owner will join and leave the isolated test experience and rejoin on a fresh server. No other profile is to be loaded or modified.

This test is a real DataStore operation and will create persistent test data. It is not a production profile test. No Robux or purchase is involved.

## Rollback and cleanup

- Stop immediately on wrong place/universe, wrong namespace, unexpected existing marker, non-owner profile load, missing/ambiguous profile, unconfirmed save, or unexpected DataStore response.
- Do not automatically retry a failed profile acquisition or save.
- Do not run B6/B7 or any additional live checks under this approval.
- After B2–B5 evidence is captured, confirm the profile session is inactive and delete only the exact key P0B_Player_1692466097 from the dedicated store.
- Restore the original Data module from [[Phase0-Batch-B-Data-Rollback-Baseline-2026-12-16]] and the original 11-line Tier A + Tier B Main. The exact original Config source is archived at [[Phase0-Batch-B-Config-Rollback-Draft-2026-12-16]]. Verification performed 2026-12-16: reversing only the BatchBTest block and restoring `StoreName = PlayerData` / `KeyPrefix = Player_` in the active saved Config produced an 85-line source that matched this rollback file byte-for-byte. The file now contains only that exact original Config source (no draft disclaimer header). The original Data rollback file is 215 lines and was independently verified byte-for-byte by removing only the temporary Batch B guard from the current 255-line Data source and comparing it to `Phase 0 Repaired Source/ServerScriptService/Server/Data.luau` on main. Before rollback publication, re-verify exact current sources against both archived baselines; if either differs, stop and do not publish. Remove the temporary probe and verify all changed sources.
- Save and publish the restored isolated test place as the second, rollback publication included in this approval.
- Never open or publish the production place.

## Rollback source evidence

- Original Data baseline (215 lines) is byte-for-byte verified against the current Batch B Data source after removing only the temporary guard block.
- Original Config baseline (85 lines) is byte-for-byte verified against the current saved Batch B Config after removing the BatchBTest block and restoring the original `PlayerData` / `Player_` identifiers. The rollback source compiles (2 functions, 139 instructions opt1 / 361 O0).
- Original Main is the current unchanged 11-line Tier A + Tier B boot; no reconstruction is needed.
- Original Main is the current unchanged 11-line Tier A + Tier B boot.

## Current readiness

- Owner UserId verified: 1692466097.
- Owner guard and dedicated namespace prepared and saved to test place version 42.
- H0–H14 fake-store suite: 15/15 PASS, including regression after the observer guard change.
- Synthetic observer bypass: PASS; no real observer account configured.
- Actual Player Studio Mock lifecycle: PASS for load, confirmed save callback, and PlayerRemoving cleanup.
- Active Data: compile PASS; 24 functions, 908 instructions opt1 / 946 O0.
- Guarded owner-only Main draft: compile PASS; 1 function, 118 instructions opt1 / 126 O0.
- Player-profile probe draft: compile PASS; 15 functions, 598 instructions opt1 / 878 O0.
- Current Studio Main remains unchanged; Data is not started by normal boot.
- Current published place version is not independently verified.
- No Batch B live DataStore key has been created, read, or written.

## Approval required

D17 requires explicit approval after review of this exact scope, target, namespace, publish requirement, effects, safeguards, rollback, cleanup, and stop conditions.

**Status: NOT AUTHORIZED. Do not activate Main, publish, join live for Batch B, or access the live DataStore until the owner explicitly approves this exact B1–B5 + B10 scope.**
