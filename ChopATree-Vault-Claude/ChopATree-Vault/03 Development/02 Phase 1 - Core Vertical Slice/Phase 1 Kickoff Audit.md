---
title: Phase 1 Kickoff Audit
tags:
  - development
  - phase1
  - readiness
created: 2026-12-17
updated: 2026-12-17
status: KICKOFF — READINESS AUDIT COMPLETE; GAMEPLAY IMPLEMENTATION NOT STARTED
---

> [!danger] HISTORICAL — SUPERSEDED BY OWNER DECISION D71 (2026-12-28)
> This record documents the former GLB-first map direction only. The original and repaired map GLBs have been rejected and removed from the current repository tree. Do not use any geometry, dimensions, coordinates, transforms, node names, hierarchy, markers or anchors in this record as current map instructions. The official direction is a completely new map from a clean Blender scene under Modeler Handoff v1.7; the neutral blockout requires owner approval before detailed modelling. This file is retained only as historical evidence.


# Phase 1 Kickoff Audit

## Current disposition

**Phase 1 kickoff is authorized by the owner's instruction on 2026-12-17.** This audit confirms the current baseline and identifies prerequisites. It does not claim Phase 1 gameplay is implemented.

- Main experience: `ChopAtree`, PlaceId `99568640958553`, UniverseId `10781856284`, latest observed published PlaceVersion **44**.
- Isolated Phase 0 test experience: `ChopATree_Phase0_Test`, PlaceId `122381743902063`, UniverseId `10787052135`, published PlaceVersion **50**.
- PR #36 is merged to `main` at `f8b5a8ae02b7e8fb92fe00e9b6eb0dafc3b5f350`.
- The main-place local copy was confirmed at v44 in Edit mode with `unsaved_changes=false` before the Rustudio window later changed to a generic Baseplate. The local pre-inspection backup is `/data/user/0/io.github.rippelz.rustudio/files/imports/ChopAtree_MainPlace_v44_PreRegression_Backup.rbxl`.
- No Phase 1 gameplay code, map assets, or main-place instances were changed, saved or published in this audit.

## Phase 0 post-merge verification

The isolated test-place v50 source was checked after publication:

| Check | Result | Evidence class |
|---|---|---|
| PR #36 merged | PASS | GitHub merge commit readback |
| PlaceVersion 50 published | PASS | Rustudio reopened the Roblox place and reported version 50 |
| Config/Data/ReceiptService/ReceiptLedgerTests/AnalyticsMockTests match merged source snapshots | PASS | Byte-for-byte source comparisons |
| Config, Main, Loader, Data, Analytics, ReceiptService, Phase0BatchBProbe, ReceiptLedgerTests, AnalyticsMockTests compile | PASS | Luau compiler `ok=true` |
| Receipt ledger mock suite | PASS — 15/15 | MOCK; fake UpdateAsync store and fake profile environment |
| Analytics mock suite | PASS — 13/13 | MOCK; injected fake AnalyticsService |
| Live DataStore, receipt, purchase, Robux and Creator Hub checks | UNVERIFIED / NOT RUN | No live operation performed |

**Phase 0 remains Accepted for progression, not Fully accepted.** The published v50 test place has an R3-specific Main/Config. Its live guard requires the exact test place/universe and uses the R3 namespace. R3 also specifies `KeepAliveUserId = 10755960263`; the approval record states that no keepalive UserId is verified and renewed exact-scope approval is required. Do not run a live server/profile operation from this test place until that mismatch is resolved through the approval process. The R2 approval is consumed and cannot be reused.

## Main-place v44 audit

| Area | Observed baseline | Status |
|---|---|---|
| Server scripts | 16 selected server scripts compiled successfully. Main starts Net, Data, Analytics and ReceiptService. | Compile PASS; no gameplay runtime pass claimed |
| Phase 1 gameplay services | No TreeService, ChopService, CarryService, BatService, PlotService, SpecimenService or EconomyService found in the inspected Server folder. | NOT PRESENT |
| Client gameplay | StarterGui, StarterPlayerScripts and StarterCharacterScripts were empty. | NOT PRESENT |
| Workspace | Camera, Terrain, default Part and SpawnLocation only. | NOT an integrated map |
| Parked content | 1,119 components under `ServerStorage.OriginStack_Parked`. | Parked; not integrated |
| Mesh/texture validity | Rustudio Output reports multiple `rbxtemp://rustudio/import/...` mesh/texture references are not valid local/cloud asset IDs; placeholders are displayed. | FAIL for publish-ready use |

A six-piece Tier 1 Moss Oak candidate was inspected in the parked content, but no visual acceptance was recorded. A temporary preview clone was removed; parked originals were not altered. Asset preview screenshots could not establish appearance, and the imported asset references remain unresolved.

## Authority and ownership boundaries

- The Game Bible assigns official 3D map integration to **Claude #3**. The map is the visual source of truth; do not reconstruct or replace it from guesses.
- One active writer per task and one active Studio editor. Do not edit the same files or live Studio place concurrently.
- This audit was read-only with respect to the main place. Further Phase 1 code work should use a separate local development candidate and reviewed source changes; it must not touch the published v44 place until the map, asset IDs, and acceptance checks are ready.
- Do not activate the R3 Phase 0 live boot while the keepalive/approval discrepancy remains.

## Phase 1 scope from the Game Bible

Phase 1 is the **Core Vertical Slice**: S2–S8 and S10, a scripted Secret tree and rival, first-session flow, mobile HUD, and Mossroot Glade. It must demonstrate one plot and one biome with the full extraction loop and Greedmark rules on PC and the Infinix Smart 9.

| Contract | Phase 1 implementation requirement |
|---|---|
| S2 Ordinary tree spawning | Server-owned timer spawning; per-biome cap and respawn delay from Config; ordinary Common/Uncommon/Rare trees only. Secret trees are not part of ordinary random spawning. |
| S3 Chopping | Client sends swing intent only. Server validates axe, cooldown (0.6 s with latency tolerance), range and tree state, then calculates damage and resolves the stump owner by the approved damage/presence/tie rules. |
| S4 Stump lifecycle | Server state machine only: Standing, Dropped, Held, Stored. Enforce one stump per player, validated pickup, drop/recovery on hit/death/leave, theft rules, and tier-specific carry slowdown. |
| S5 Bats / Greedmark rules | Server validates bat cooldown, zone, range and target state. Bats work only beyond the lobby entrance strip and never in the safe lobby/training areas. |
| S6 Delivery / inventory | Lobby entry is server-validated; delivery updates counts or individual provenance records and triggers Index/analytics hooks. Delivery gives no coins. |
| S7 Seed machine | One stump becomes one same-species seed after 3 seconds; queue state persists and resumes; no paid processing skips. |
| S8 Plot / planting / shovel | Eight fixed plots; visitors view only; server validates ownership, range and clear placement. Size is rolled once on fresh seed planting and then locked. Shovel removal returns nothing. |
| S10 Tree income | Per-second tree income is server-authoritative and lazily accrued; offline credit is capped at 8 hours plus approved totem extension. |

All tunables belong in Config. Every client remote passes through Net for sender/type/range/rate validation and is re-checked by the server. No client-supplied damage, coin amount, ownership, tree size or mutation may become authoritative.

## Implementation gates and build order

1. **Map and asset readiness:** receive Claude #3's approved map integration; identify exact Mossroot Glade spawn region, lobby safe zone, entrance strip, track boundary, one plot boundary, hauling station and seed-machine anchor. Reimport and upload required tree assets with permanent Roblox asset IDs. Maintain a manifest mapping source mesh/texture to asset IDs and verify each reference loads.
2. **World contract:** define stable CollectionService tags/attributes or explicit folders for tree spawn volumes, plots, stations, lobby delivery zone and biome boundaries. Agree these with the map integrator before wiring services. Do not infer world coordinates from the current baseplate.
3. **Server loop:** implement the minimum dependency chain in isolated candidate code: TreeService (S2), ChopService (S3), CarryService (S4), BatService (S5), PlotService / SpecimenService (S6–S8), EconomyService (S10). Preserve the approved Loader/Config/Net/Data/Analytics/Trove architecture. No duplicate services.
4. **Client presentation:** implement mobile and PC input plus minimal HUD/feedback only after remote contracts are fixed. Client predicts/presents; server decides.
5. **First-session content:** implement the first five-minute extraction loop, then the scripted Elder Mossroot, rival encounter and remaining onboarding beats. Do not use paid prompts or random product rewards.
6. **Verification:** compiler and deterministic MOCK suites first; Studio Play with 2 clients; full 8-player cases; PC/mobile input; save/load rejoin; no duplicate stump tests; Infinix Smart 9 performance/memory test; eight-tester playtest against kill criteria.

## Approved Phase 1 kill criteria

At the eight-tester playtest, stop and fix if any of these occur:

- Median tester has not completed one chop-to-plant loop within 5 minutes.
- Fewer than half want to continue playing after 10 minutes.
- Fewer than half of valuable-stump carriers rate the fight fair.
- Infinix Smart 9 remains below 30 FPS after one optimisation pass.
- Any duplicated stump occurs.

Feature definition of done also requires PC and phone compatibility, 2+ clients (up to 8) for replicated features, server authority, validated/rate-limited remotes, leave/rejoin save round-trip, two-channel feedback without unsolicited popups, ten minutes on Infinix Smart 9 with no FPS decay and flat memory, analytics, Config-only tuning values, and no duplicate systems.

## Immediate next actions

- Map owner / Claude #3: supply the approved map integration and the stable world anchors listed above.
- Asset pipeline: reimport/upload the Tier 1 tree assets and all required dependencies with persistent IDs; confirm them in Rustudio before use.
- Implementation: start with an isolated TreeService + ChopService contract and deterministic fake-world tests once map anchors and asset requirements are fixed.
- Release: no main-place changes or publish until the local candidate passes the gates and the owner reviews the build.


## Additional source-contract findings

### P1-A4 — Net rate-limit behavior

The original implementation sent every token-bucket overage to `reject`, adding a strike for ordinary mobile lag bursts. A complete correction is now implemented in the isolated Phase 0 test-place v52 local candidate and Studio-verified on 2026-12-17. It validates payloads before rate limiting, drops/logs ordinary overages without strikes, and adds rate-limit strikes only after valid attempts exceed 3× the configured per-remote allowance inside the strike window. Invalid payloads still add strikes.

Evidence: `NetRateStrikePolicyTests` 18/18 PASS; Receipt Ledger MOCK 15/15 PASS; Analytics MOCK 13/13 PASS; 15/15 selected scripts compile; actual client/server RemoteEvent burst accepted 2/10 SwingAxe calls, logged 8 drops and added 0 strikes. Final saved candidate: `ChopATree_Phase0_Test_v52_P1A4_Net_Strike_Policy_Candidate_FINAL3_20261217.rbxl`; reopened successfully with 200 instances and `unsaved_changes=false`. The reopened candidate's Net suite passed 18/18 again, and Net/Config/test source matched the GitHub snapshot byte-for-byte. See [[README (P1-A4 Net Strike Policy)]] and its Studio verification report.

**Scope limit:** this is an isolated local candidate, not a change to the main published experience (PlaceVersion 44) and not a published test-place update. Adopt and reverify the candidate source in the Phase 1 local development place before registering Phase 1 remotes.

### P1-A5 — profile schema migration

Main published PlaceVersion 44 still has `Data.newTemplate` with `encyclopedia = {}` but no `treeIndex`, and Config `ProfileVersion = 1`. The separate Phase 1 local development candidate now implements schema v2 and a v1→v2 migration. It creates missing `treeIndex`/`petIndex` tables, preserves an existing legacy `encyclopedia` value unchanged, validates all relevant types before mutation, and runs before `Profile:Reconcile()`. The exact persisted legacy `encyclopedia` shape is unverified, so conversion into Tree Index is deliberately pending; do not inspect production profiles or guess the record format. Pet Index is a schema placeholder only; pet acquisition/state remains deferred.



## HISTORICAL — 2026-12-17 GLB-first map integration update (superseded by D71)

The owner confirms that the existing model `ChopATreeTest_Map.glb` is already available. Claude #3 also referenced a repaired variant, `ChopATreeTest_Map_REPAIRED_launch_6biomes.glb`. The existing 3D model remains the visual source of truth; the 44-part native builder is not a replacement and must remain separate as an optional placeholder/anchor layer only if justified.

Claude #3's package report is recorded with limitations in [[Phase 1 Map GLB Integration Handoff 2026-12-17]]. In summary, it reports a 44-part in-memory builder pass, 9 anchors, 860 mesh / 153 texture manifest entries with no permanent IDs, a test-place-only temporary-reference scan, and an `.rbxmx` file not loaded by Studio. Its reported anchors include assumptions/proposals and missing station/machine placements. These are owner-pasted report claims, not independently verified package results.

**Updated gate:** do not integrate the native placeholder as the visual map. First compare original and repaired GLBs, inspect the actual source geometry and embedded/external assets, resolve permanent asset IDs, establish geometry-backed anchors, and demonstrate an Android/Rustudio-compatible import in the isolated test place. Main-place temporary-reference status remains UNKNOWN until a separately scoped read-only scan is completed. No place was changed as part of this documentation update.


### P1-A5 owner update — local schema v2 candidate (2026-12-17)

The owner-approved next step has been implemented in a separate Phase 1 local development candidate derived from a local copy of main PlaceVersion 44. A pre-change backup is preserved. The candidate also incorporates the verified P1-A4 Net policy.

- `Config.Data.ProfileVersion = 2`; `Data.newTemplate` adds independent `treeIndex` and `petIndex` tables and does not create a new `encyclopedia` field.
- The v1→v2 migration preserves any legacy `encyclopedia` field exactly as found, never overwrites existing Index records, validates all relevant types before writing, and executes before `Profile:Reconcile()`.
- MOCK migration tests prove legacy nested values survive, existing Index tables remain intact, migration is idempotent, malformed fields fail closed without partial writes, and missing versions are rejected before Reconcile can mask the missing version.
- Verification on saved/reopened candidate: full Phase 0 suite 170 PASS / 0 FAIL / 11 SKIP; P1-A4 suite 18/18 PASS; 23/23 source compile; client/server transport PASS.
- Limitation: no exact legacy Encyclopedia saved record schema was found in runtime code or verified fixtures. Its raw field is retained, but conversion/display in the new Tree Index is not claimed. A fixture-backed adapter remains pending.
- No production DataStore/profile, live Roblox save/publish, purchase, receipt or Robux action occurred. Main PlaceVersion 44 remains untouched at profile version 1. See [[README (P1 Local Dev Candidate)]].
