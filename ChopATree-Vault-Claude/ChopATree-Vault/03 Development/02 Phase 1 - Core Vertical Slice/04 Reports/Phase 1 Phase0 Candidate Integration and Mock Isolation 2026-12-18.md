---
title: Phase 1 Phase 0 Candidate Integration and Mock Isolation
tags:
  - development
  - phase1
  - phase0
  - persistence
  - security
created: 2026-12-18
updated: 2026-12-18
status: PARTIAL — local candidate saved and verified; production adoption not performed
---

# Phase 1 — Phase 0 candidate integration and Studio mock isolation

## Summary

A local, isolated Phase 1 candidate was updated to integrate the six-plot foundation, P1-A4 remote rate-strike policy and P1-A5 profile schema v2 migration, and to prevent ProfileStore's optional Studio diagnostic write from touching the experience's real DataStore namespace during candidate testing.

**Final local candidate:**

`/data/user/0/io.github.rippelz.rustudio/files/imports/ChopATree_Phase1_SixPlots_Phase0Integrated_Candidate_20261218.rbxl`

Rustudio confirmed the saved file was reopened in Edit mode with **1,333 instances** and `unsaved_changes=false`. It is a local file, not a Roblox-linked place. It was not saved to Roblox or published.

## Candidate changes

### 1. ProfileStore Studio diagnostic probe guard

The bundled ProfileStore library contained an optional Studio API-access probe:

`DataStoreService:GetDataStore("____PS"):SetAsync("____PS", os.time())`

This probe is separate from the `Data` module's profile-store selection. Therefore, even when `Config.Data.UseLiveStoreInStudio=false` selects `ProfileStore.Mock` for player profiles, the library's independent probe could still write the `____PS` diagnostic key in the current experience's DataStore namespace.

Candidate-only changes:

- Added a Studio-only `SkipStudioDataStoreProbe` attribute guard around the diagnostic probe.
- Set `ServerScriptService.Server.Packages.ProfileStore.SkipStudioDataStoreProbe=true`.
- When the guard is enabled in Studio, ProfileStore sets `DataStoreState` to `NoAccess`; it does not create a live DataStore handle.
- Non-Studio server behavior remains on the existing `Access` path. The guard is scoped to `RunService:IsStudio()`.

This prevents future candidate Studio runs from repeating that diagnostic DataStore write. It does not delete or modify any existing DataStore key.

### 2. Fail-closed Phase 0 test runner

`ServerScriptService.Server.Phase0Tests` now:

1. Waits for `Data.init()` to finish selecting its store.
2. Refuses to continue if no store was selected.
3. Refuses to continue unless `Data._test.storeIsMock()` returns true.
4. Refuses to continue unless `ProfileStore.DataStoreState == "NoAccess"`.
5. Records two explicit safety assertions in the Phase 0 test summary.
6. Runs the dedicated `NetRateStrikePolicyTests` suite and incorporates its 18 results into the summary.

The script was restored to `Disabled=true` after testing and confirmed disabled in the final reopened candidate.

### 3. Existing engineering work retained

The final candidate retains:

- `Config.World`: six exact plot IDs, six approved biome names and a six-player target.
- `ServerScriptService.Server.PlotService`: session-only server-side six-slot plot allocation.
- `Config.Net.RateStrikeMultiplier=3` and the P1-A4 payload validation / rate-strike policy.
- `Config.Data.ProfileVersion=2` and the P1-A5 v1→v2 migration.
- Migration-before-`Profile:Reconcile()`, with legacy `encyclopedia` preserved unchanged where present.
- Existing Phase 0 tests and the dedicated Net and Plot test modules.

The legacy `encyclopedia` shape remains unknown. Semantic conversion into Tree Index is not claimed. The Pet Index remains only a schema placeholder, not pet gameplay.

## Verification evidence

| Check | Result | Evidence class |
|---|---:|---|
| Edit-mode mock isolation preflight | PASS | STUDIO |
| DataStore diagnostic guard state | PASS | STUDIO |
| v1→v2 legacy fixture and data preservation | PASS | MOCK |
| Malformed migration fails closed without partial writes | PASS | MOCK |
| New profile v2 template shape | PASS | MOCK |
| PlotService suite | **7 PASS / 0 FAIL** | MOCK |
| Phase 0 + safety + P1-A4 regression runner | **190 PASS / 0 FAIL / 11 SKIP** | STUDIO / MOCK |
| Dedicated P1-A4 regression suite | **18 PASS / 0 FAIL** | STUDIO |
| ServerScriptService script compile sweep | **24/24 PASS** | COMPILE |
| Final saved candidate reopened | PASS; 1,333 instances; no unsaved changes | FILE |

The 190 passing checks are composed of the established 170-check Phase 0 suite, two new mock-safety checks and the 18 P1-A4 checks. The seven PlotService mock checks were run separately and are not included in the 190 total.

The 11 skipped checks remain LIVE-ONLY skips. They cover behavior Studio cannot prove, including cross-server profile locks, persistence across actual server restarts, live DataStore failure/throttling and shutdown behavior, real client-to-server network latency, Creator Hub event delivery and real Roblox purchase/receipt callbacks. They are not passes.

Expected warnings in the run were produced by deliberate test fixtures: rate-limit cases, fake DataStore failures, simulated save failures and deliberately throwing handlers/grants. Their corresponding regression assertions passed.

## DataStore safety disclosure and scope

During the prior read-only audit task, a Studio Play session on a local copy of main PlaceVersion 44 emitted ProfileStore's “Roblox API services available” diagnostic message. The bundled probe source confirms that this message follows the diagnostic `____PS` DataStore write described above. This was not a player profile key. No deletion or cleanup was attempted.

The corrected Phase 1 candidate was then tested with the diagnostic probe suppressed and a fail-closed runner. Both the edit-mode preflight and the Play test confirmed:

- `Data._test.storeIsMock() == true`
- `ProfileStore.DataStoreState == "NoAccess"`

No live player-profile DataStore access was part of the corrected candidate regression run. No attempt was made to clean up the earlier diagnostic key.

The candidate changes did not touch the published main place, production profile keys, purchases, receipts, Robux or live economy. No Roblox cloud save or publish was performed.

## Remaining work and limits

- Main published PlaceVersion 44 remains unchanged and still uses profile schema v1 and the older Net source.
- The actual `Players.MaxPlayers` property in the local candidate still reads **60**. The six-player platform setting remains pending.
- Workspace still contains only Camera, Terrain, a default Part and SpawnLocation. The lobby, six plot models and six biome visuals have not been placed.
- `ServerStorage.OriginStack_Parked` still contains 1,119 components, including temporary `rbxtemp://` references; they were not moved or modified.
- Plot allocation is session-only. Planting, boundary checks, tree/chop/carry/bat systems and client HUD/input are not complete.
- No six-client or six-player concurrency test was run.
- No mobile FPS/memory measurement or map scale/collision test was performed.
- No live DataStore, cross-server, analytics delivery or actual Roblox receipt acceptance is claimed.
- The legacy Encyclopedia-to-Tree-Index conversion remains pending a verified non-production fixture.

**Disposition: PARTIAL.** The isolated candidate's Phase 0 regression and Studio mock-isolation checks pass. Production adoption, Phase 1 gameplay, world assets and all live-only acceptance work remain open.

## Reproducible source snapshot

The focused source snapshot and patch fragment are archived at [[02 Phase 1 - Core Vertical Slice/06 Source Snapshots/Review Candidates/2026-12-18 Phase0 Studio Mock Isolation/README]]. It contains the complete final `Phase0Tests.luau` source and the exact ProfileStore probe-guard replacement block plus required attribute.
