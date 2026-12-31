> [!important] 2026-12-31 — D77 Watering and recovery candidate
> **Baseline:** immutable Version 81 snapshot `9b4ba368c2e257f01789baabaa736c1eabe82d3e`; owner-approved D77/C58-C60 lifecycle contract. Working branch: `gameplay/d77-core-lifecycle-2026-12-31`, source checkpoint `523ea4396cb976a6719d1faf0e0d212379fb5da3`.
> **Changed paths:** `ServerScriptService.Server.BranchLuckService`; `ServerScriptService.Server.Data`; `ServerScriptService.Server.ProfileSchema`; `ServerScriptService.Server.IncomeService`; `ServerScriptService.Server.PlantingService`; `ServerScriptService.Server.WateringService`; `ServerScriptService.Server.Phase0Tests`; `ServerScriptService.Server.Tests.BranchLuckServiceTests`; `ServerScriptService.Server.Tests.IncomeServiceTests`; `ServerScriptService.Server.Tests.PlantingRecoveryTests`; `ServerScriptService.Server.Tests.PlantingServiceTests`; `ServerScriptService.Server.Tests.WateringServiceTests`; `ReplicatedStorage.Shared.Config`.
> **Verification:** 16/16 targeted D77 lifecycle and test sources compile. Focused Edit-mode checks: Watering 6/6 (4 MOCK, 2 STUDIO/Edit); BranchLuck MOCK 8/8; Income MOCK 12/12; Planting 12/12 (8 MOCK, 4 STUDIO/Edit); PlantingRecovery MOCK 3/3; additional Data/ProfileSchema/BranchLuck lifecycle harness MOCK 9/9. Temporary modules/fixtures were removed; Rustudio instance count returned to 231. No Play or real DataStore/LIVE verification.
> **Remaining gates:** supplied Watering Pot Tool/equip adapter and approved reach; client WateringCommitted presentation; Shovel durable Destroyed transition; supplied Branch/tree assets and Branch Converter; Tree Index/mutation writes; live Weather/Pet/Event provider integration. Read-only Version 83 asset audit found no Watering/Pot Tool, Branch model, tree model or related template folder. Candidate is not merged or published.
>
> ---

> [!important] 2026-12-31 — Version 81 core-loop recovery candidate
> **Source baseline:** Version 81 is archived in `baseline/rustudio-version-81-2026-12-31`, commit `9b4ba368c2e257f01789baabaa736c1eabe82d3e`; 40/40 scripts match Version 80. Working source changes are on `gameplay/core-loop-recovery-2026-12-31`, head `1dedd66c2b5e4a505ed4026e82c205a994e6e2a1`.
> **Changed paths:** `ReplicatedStorage.Shared.Config`; `ServerScriptService.Server.TreeService`; `ServerScriptService.Server.CarryService`; `ServerScriptService.Server.Tests.TreeServiceTests`; `ServerScriptService.Server.Tests.IncomeServiceTests`; `ServerScriptService.Server.Phase0Tests`.
> **Verification:** all six compile. Focused Edit DataModel tests 25/25 PASS (21 MOCK, 4 STUDIO-tagged fixture checks). Candidate place copy saved locally; current cloud place is unsaved, not published.
> **Implementation status:** D80/D78/D63 data and immediate source-tree slot release are present in the candidate. Runtime spawning remains disabled: missing assets/markers, missing approved cap, and D64 random candidate selection contract still block it. D77 planting/watering/Branch Luck/shovel and Growing-only income are not implemented. No source entry here implies live gameplay verification.
>
> ---

> [!important] D79 — identity status (2026-12-29)
> Current approved identity is Steal a Stump / Branch. The player-facing item/inventory is Branch / Branches; the waiting stage is Pre-planted Branch; the displayed modifier is Branch Luck. Preserve internal compatibility identifiers (`profile.seeds`, remote `PlantSeed`, D77 request name `WaterSeed`, specimen status `Seed` and logical persistence namespace `SeedLuck.*`) unless a separate technical migration is explicitly approved. D77 functionality is unchanged. **Runtime warning:** Rustudio test place PlaceVersion 80 remains pre-D79; its complete current source is not archived as one matching repository snapshot. Do not assume Branch visual assets or D77 watering/persistence are implemented. Inspect/export every current service, remote, ProfileSchema/ProfileStore and writer before code; design and test any schema migration only on isolated data. No code or place changes were made by this documentation update.

> [!important] 2026-12-29 — D77/C58-C60 approved design contract; implementation not verified
> **Approved lifecycle:** stump conversion → Pre-planted Branch → permanent inventory Watering Pot → Watering (internal D77 request name `WaterSeed`; mutation window closes and one server size result is saved) → 2.0-second pour → 2.4-second decelerating four-silhouette reel → show matching label → Growing/income begins → 1.2-second full-tree reveal. Labels: Small 2× BIG!, Medium 4× BIG!, Large 7× HUGE!, Gigantic 10× GIGANTIC!. Labels and timings are presentation only; size probabilities/income factors are unchanged. The reel is not a second RNG roll.
> **C59:** shovel removal permanently destroys Pre-planted or Growing specimens with no return/refund/rollback; frees capacity; preserves Tree Index history. Watering is locked; first durable Watering/Destroyed transition wins.
> **C60:** each Pre-planted specimen accumulates OnlineSeconds while a profile is Ready/session-locked (idle counts) and actual OfflineSecondsCredited (max 28,800), with LastCheckpointAtUnix. Watering saves AcceptedAtUnix, LockedLuckValue/Source and one RolledSize. Use existing single session-locked profile writer, staggered dirty-gated autosave, save-soon for Watering/Growing/shovel transitions, leave save and parallel BindToClose. Unknown uncheckpointed crash gap is conservatively offline. No per-second writes, new DataStore or client-supplied time. Watering/shovel outcomes are acknowledged only after durable save; retries are idempotent.
> **Implementation gates:** no physical schema names are assumed. Inspect actual current inventory service, ProfileSchema/ProfileStore, writer, loader and remote list before code. Plan an additive migration only if the inspected schema needs it. Use isolated test data only. C61 Colossal mutation-income mapping/payout simulation remains OPEN.
> **Code/source status:** documentation only. No scripts, Config, physical profile schema, DataStore, player data, assets, animation, VFX, live setting or Roblox place was changed. No compile, Play, MOCK, STUDIO, INTEGRATION or LIVE test was run. Current Rustudio behavior remains unverified.
>
> ---
>

> [!important] 2026-12-27 — D66/D67 design-only status
> **Lobby Stump Floor-Drop (Reciprocal Exchange, D66):** the design allows a player to floor-drop one stump already stored by S6 and another eligible lobby player to claim that same specimen. Exact drop/claim lifecycle requirements remain OPEN under C52. This is not implemented by this documentation change.
>
> **Tree Index qualification (D67):** a discovery is awarded only after the same player carries the stump from a biome into the lobby, converts it into a Branch and successfully plants it. Floor-drop/claim does not transfer the original returner's Index eligibility.
>
> **Code/evidence status:** no scripts, modules, Config values or remotes were added or edited for D66/D67. Existing runtime support is UNVERIFIED. Inspect the current Rustudio source and profile schema before planning any implementation; do not treat these design notes as code evidence.

---
title: Script Registry
tags: [development, scripts, registry]
created: 2026-12-13
updated: 2026-12-29
---

# Script Registry

> [!important] 2026-12-28 — D70 calculated plot-expansion prices (Config reference data)
> D70 adds the eight calculated expansion prices to `Config.Planting.ExpansionPrices` as **data only**. The values are indexed 1–8 and match the D70 calculation report. No purchase handler, coin write, remote, UI, timer, Robux skip or hard axe gate was added.
>
> **Focused source snapshot:** [[02 Phase 1 - Core Vertical Slice/05 Source Snapshots/D70 Plot Expansion Pricing 2026-12-28/README]] contains the exact inspected Rustudio `Config.luau` source. The Python model and tests are in the Economy Engineering folder.
>
> **Verification:** Config Luau compile PASS; Edit DataModel independently derived and matched 8/8 prices, all affordability/payback rows and the 1,494,123,200,480,000 total. Python 3.12 compile PASS; economy integrity checks 62/62 PASS; repository non-combat unit tests 68/68 PASS (Actions run #20). The separate 200-seed progression timing step remains IN PROGRESS. Rustudio subsequently confirmed PlaceVersion **80** in Edit mode with `unsaved_changes=false`. Save verified; not published.
>
> See [[02 Phase 1 - Core Vertical Slice/04 Reports/D70 Plot Expansion Pricing Calculation 2026-12-28]] and PR [#97](https://github.com/arima-ki/Chop-A-Tree/pull/97), an open draft.
>
> ---
>


> [!important] 2026-12-28 — D69 plot capacity source delta (saved test place v79)
> The owner approved D69: 8 starting trees, 8 upgrades of +4, maximum 40; free placement remains on clear ground in the owned plot with no fixed pads. Rustudio test place `ChopATree_Phase0_Test` (PlaceId `122381743902063`, UniverseId `10787052135`) was saved as PlaceVersion **79**, not published.
>
> **Focused source snapshot exported:** `05 Source Snapshots/D69 Plot Capacity 2026-12-28/` contains the exact v79 `Config.luau`, `PlantingService.luau` and `PlantingServiceTests.luau`. The snapshot is a D69 delta, not a full export of every Phase 1 service or Main. The previous v75 full-service source-export gap remains only partially resolved.
>
> **Changed runtime contracts:** Config sets 8 / +4 / 8; PlantingService clamps legacy saved levels 9–10 to effective capacity 40 and checks the full rotated tree footprint against plot bounds; planting remains free placement. ProfileSchema was not changed; its schema-validation ceiling of 10 is retained for backward compatibility.
>
> **Verification:** 4/4 affected/related modules compile; capacity levels 0–8 and legacy level 10 pass; PlantingServiceTests **12 PASS / 0 FAIL** in Edit DataModel. No Play, six-player, real persistence, physical map, mobile performance or LIVE test was run. PlantReachStuds remains OPEN and the real PlantSeed path remains fail-closed.
>
> **Still gated:** expansion purchase/coin charge remains disabled until the D70 candidate schedule is owner-reviewed and the separate purchase process is specified and authorized. No physical plot geometry, models, UI, live economy or production setting was changed.
>
> See [[02 Phase 1 - Core Vertical Slice/04 Reports/D69 Plot Capacity Implementation Evidence 2026-12-28]] and [[02 Phase 1 - Core Vertical Slice/05 Source Snapshots/D69 Plot Capacity 2026-12-28/README]].
>
> ---
>
> [!important] HISTORICAL — 2026-12-27 v75 source-export status
> The v75 Phase 1 service inventory and its 16/16 compile + 76 MOCK/Edit harness results are now documented on `main` through PR #94. The implementation evidence was recorded from the Rustudio test place; **the seven v75 service source files and their current Config/Main source still have not been exported as a matching versioned GitHub snapshot**. The checked-in 2026-12-23 PlaceVersion 59 source archive and earlier review candidates are not substitutes for v75. The exact v75 source must be exported and fingerprinted before a future code review can claim source-to-runtime parity.
>
> The older dated note below stating that the registry update was not merged was accurate at that earlier checkpoint; PR #94 later merged the documentation into `main`. This note does not claim that Rustudio source was reread, that v75 was published, or that v75 passed Play/LIVE tests.


> [!important] 2026-12-27 — Latest isolated test-place service inventory (reported saved version 75)
> Later additions/changes to the older inventory below are recorded in [[02 Phase 1 - Core Vertical Slice/04 Reports/Phase 1 Gameplay Services Implementation Evidence 2026-12-27]] and the current Phase Tracker.
>
> **Services installed in the isolated Phase 0 test place:** `ReplicatedStorage.Shared.Config`; `ServerScriptService.Server.PlotService`, `TreeService`, `ChopService`, `CarryService`, `BatService`, `PlantingService`, `IncomeService`; `Main` updated through the existing Loader.
>
> **Seven test modules:** PlotServiceTests, TreeServiceTests, ChopServiceTests, CarryServiceTests, BatServiceTests, IncomeServiceTests and PlantingServiceTests. The saved place was reported as PlaceVersion 75 with `unsaved_changes=false`; this was a save, not a publish. Existing evidence: 16/16 affected modules compile; 76 MOCK/Edit harness PASS / 0 FAIL / 0 SKIP.
>
> **Spawn readiness:** TreeService's actual scheduler remains deliberately disabled/fail-closed. D63 fixes the vacancy timer at 15 seconds in all six biomes and supplies six ordinary rarity tables plus the 100,000-ticket weighted-roll method. D64 defines the global 5% Colossal roll at each UTC hour boundary, six biome-native variants, stable global event ID and local per-server battle instances. Ordinary tree replacement now uses random valid owner/modeler-authored candidate markers filtered by actual model footprint and clearance. Implementation still requires the repaired map, candidate-marker regions/density, approved tree templates/model bounds, six fixed Colossal event anchors, safe stump/tree/gate clearance and approved event timeout/next-hour cleanup. Colossal HP/fight duration also remain OPEN. Do not enable either scheduler until these dependencies are supplied and inspected.
>
> **Important verification caveat:** the current Rustudio source was not re-read during this documentation synchronization because the tool connection timed out in the preceding session. This checkpoint references the dated v75 evidence report; it is not a new source fingerprint or Play/LIVE verification. Re-read actual Rustudio Explorer/source before the next code write.

Inventory transcribed from the Phase 0 closeout report. Refresh from live Explorer before editing. This is not proof of current state.

| Studio path | Type / role | Evidence reported |
|---|---|---|
| `ServerScriptService.Server.Main` | Script; entry point calling Loader | Current Phase 1 local candidate starts Net, PlotService, Data, Analytics and ReceiptService in that order; Studio startup observed 2026-12-18 |
| `ServerScriptService.Server.Loader` | ModuleScript; initialization/startup | Present; read during closeout |
| `ServerScriptService.Server.Net` | ModuleScript; remote validation/rate limits | Historical repaired source archive retained; new P1-A4 local candidate implemented and Studio-verified 2026-12-17 (see candidate source package below) |
| `ServerScriptService.Server.Data` | ModuleScript; ProfileStore lifecycle/save | Present; current source verified (6,117 bytes; hash `725688264`; includes N1 exception cleanup) |
| `ServerScriptService.Server.Analytics` | ModuleScript; analytics wrapper | Present; repaired source verified |
| `ServerScriptService.Server.ReceiptService` | ModuleScript; ProcessReceipt | Present; startup observed |
| `ServerScriptService.Server.Trove` | ModuleScript; cleanup | Present; read during closeout |
| `ServerScriptService.Server.Phase0Tests` | Script; Studio-only runner | Present; disabled after run |
| `ServerScriptService.Server.Tests.CoreTests` | ModuleScript; core tests | Included in 159/0/11 run |
| `ServerScriptService.Server.Tests.NetTests` | ModuleScript; network tests | Included in 159/0/11 run |
| `ServerScriptService.Server.Tests.DataTests` | ModuleScript; data tests | Current source verified (11,959 bytes; hash `178192633`); includes throwing-`Profile:Save()` regression. It matched the pre-repair backup only at the original archive capture. |
| `ServerScriptService.Server.Tests.AnalyticsTests` | ModuleScript; analytics tests | Repaired harness verified |
| `ServerScriptService.Server.Tests.ReceiptTests` | ModuleScript; receipt tests | Included in 159/0/11 run |
| `ServerScriptService.Server.Tests.TestKit` | ModuleScript; test utilities | Read during closeout |
| `ServerScriptService.Server.Tests.Fakes` | ModuleScript; fake services/fixtures | Read during closeout |
| `ReplicatedStorage.Shared.Config` | ModuleScript; frozen configuration | Local Phase 1 candidate includes six plot IDs, six biome names and six-player target; `UseLiveStoreInStudio = false` |
| `ServerScriptService.Server.Packages.ProfileStore` | Package; persistence dependency | Present; size/hash noted, not fully reviewed |
| `ServerScriptService.Server.PlotService` | ModuleScript; server-owned session plot allocation | Added in the local Phase 1 candidate 2026-12-18; 7/7 MOCK PASS; one-player Studio assignment observed | 
| `ServerScriptService.Server.Tests.PlotServiceTests` | ModuleScript; isolated plot allocator tests | Added 2026-12-18; 7/7 MOCK PASS; no DataStore/player-profile use |

## Runtime-created structures
- `ReplicatedStorage.Remotes` is created at runtime by Net. Zero children during a server-only Run was reported as expected because no remote is registered yet.
- No gameplay remotes were registered in the Phase 0 state described by the closeout report.

## Production responsibility boundary — D38

The owner and appointed modelers own all visual asset creation and in-Studio placement: models, map/environment geometry, visual designs, animations and VFX. ChatGPT owns code, technical interfaces, read-only compatibility inspection and gameplay tests against supplied assets. ChatGPT must not create, import, move, position or modify visual assets. See [[Production Responsibilities and Asset Handoff Agreement]] and [[02 Game/00 Overview/Nugget Concept Master Guide|Steal a Stump Master Guide v1.5]].

## Change protocol
Before editing, record exact Studio path, class, source fingerprint, owner/agent, status, dependencies and tests. After editing, record the new fingerprint and evidence. Re-read current Studio source; this registry is not a substitute.


## Verified source archive

The following five scripts were exported from the live Rustudio Edit DataModel and compared against Studio-computed byte count, newline count and rolling check hash. See [[03 Development/01 Phase 0 - Foundation/06 Source Snapshots/Verified Repaired Source/Repaired Source Archive Overview|archive overview]] and [[03 Development/01 Phase 0 - Foundation/06 Source Snapshots/Verified Repaired Source/MANIFEST|archive manifest]]. The verified archive is stored at `03 Development/01 Phase 0 - Foundation/06 Source Snapshots/Verified Repaired Source/`. Its source contents are preserved unchanged by the folder migration.

| Studio path | Archived file | Verification |
|---|---|---|
| `ServerScriptService.Server.Net` | `ServerScriptService/Server/Net.luau` | PASS; 6,954 bytes; hash `2768486302` |
| `ServerScriptService.Server.Data` | `ServerScriptService/Server/Data.luau` | PASS; 6,117 bytes; hash `725688264` |
| `ServerScriptService.Server.Analytics` | `ServerScriptService/Server/Analytics.luau` | PASS; 4,528 bytes; hash `1720944973` |
| `ServerScriptService.Server.Tests.AnalyticsTests` | `ServerScriptService/Server/Tests/AnalyticsTests.luau` | PASS; 8,792 bytes; hash `3035828286` |
| `ServerScriptService.Server.Tests.DataTests` | `ServerScriptService/Server/Tests/DataTests.luau` | PASS; 11,959 bytes; hash `178192633`; includes N1 regression test |


## 2026-12-17 isolated Phase 0 Batch C/D Edit DataModel

The latest Rustudio Explorer inspection of ChopATree_Phase0_Test found:
- ReplicatedStorage.Shared.Config: current Config with the receipt-ledger settings.
- ServerScriptService.Server.Data: current guarded Batch B Data source with the pendingPurchases profile field.
- ServerScriptService.Server.ReceiptService: durable per-PurchaseId ledger candidate. It is not started by Main.
- ServerScriptService.Server.Tests.ReceiptLedgerTests: Studio-only MOCK regression suite; 15/15 PASS.
- ServerScriptService.Server.Tests.AnalyticsMockTests: Studio-only MOCK suite; 13/13 PASS.

Current source snapshots are preserved in [[README (P0 Batch C&D Mock Implementation)]]. The Edit DataModel was saved and subsequently published to the isolated test place as PlaceVersion 50 (observed by reopening the Roblox place on 2026-12-17). Config, Data, ReceiptService and both mock suites match the merged GitHub snapshots. Fake-only suites do not establish live DataStore, Roblox receipt-delivery or Creator Hub delivery behavior. These tests do not establish live DataStore, Roblox receipt-delivery, or Creator Hub delivery behavior.


## 2026-12-17 — Main experience PlaceVersion 44 inventory (Rustudio read-only audit)

**Target:** `ChopAtree`, PlaceId `99568640958553`, UniverseId `10781856284`, latest observed published PlaceVersion **44**. Rustudio opened it as a local copy; no main-place scripts or instances were edited, saved or published.

| Area | Observed state | Evidence/status |
|---|---|---|
| Server bootstrap | `Main` starts Net, Data, Analytics and ReceiptService through Loader. | Source read; compile PASS. |
| Phase 0 tests | `Phase0Tests` runner is disabled by default; existing Core, Net, Data, Analytics and Receipt test modules remain. | Explorer/source inspection. |
| Phase 1 server systems | TreeService, ChopService, CarryService, BatService, PlotService, SpecimenService and EconomyService absent in this snapshot. | NOT PRESENT. |
| Client gameplay | StarterGui, StarterPlayerScripts and StarterCharacterScripts empty. | No HUD or gameplay input scripts found. |
| World | Workspace contains Camera, Terrain, default Part and SpawnLocation only. | Not an integrated map. |
| Imported content | `ServerStorage.OriginStack_Parked` contains 1,119 components. Several mesh/texture properties reference `rbxtemp://rustudio/import/...` paths unavailable as persistent cloud/local assets. | Parked; not publish-ready. |

All 16 selected server scripts compiled `ok=true`; this is compile evidence only. Main-place Studio runtime regression did not reach its test modules and is UNVERIFIED. Official map integration belongs to Claude #3.

## 2026-12-17 P1-A4 isolated local candidate

Rustudio reopened the isolated `ChopATree_Phase0_Test` at published version 52, then created a separate local candidate. Current local candidate state:

| Studio path | Type / role | Evidence |
|---|---|---|
| `ServerScriptService.Server.Net` | ModuleScript; remote validation and rate limiting | Updated for validation-before-rate-limit and 3× strike policy; compile PASS; Studio Net suite 18/18 PASS; client/server transport PASS; 8,025 bytes; Git blob `7a09c42a11e23cbb8eac18cfb5f3cdb315f253f8` |
| `ReplicatedStorage.Shared.Config` | ModuleScript; frozen configuration | Adds `Net.RateStrikeMultiplier = 3`; compile PASS; 3,786 bytes; Git blob `11cd7a57c4e9dbed8c344b2e9c6480a68f734614` |
| `ServerScriptService.Server.Tests.NetRateStrikePolicyTests` | ModuleScript; Studio-only regression suite | 18/18 PASS; not loaded by Main; 5,867 bytes; Git blob `d6c8be566c3670b9160e6e7f26f52264130b05cd` |

The exact source and test snapshots are stored in [[README (P1-A4 Net Strike Policy)]]. The candidate is a local file, not a Roblox-published version. Main experience PlaceVersion 44 and published isolated version 52 remain unchanged. The R3 keepalive gate was not entered. The pre-change local backup is preserved separately.


## 2026-12-17 Phase 1 local development candidate — P1-A4 + P1-A5

Candidate file: `ChopATree_Phase1_LocalDev_P1A5_Schema_v2_Candidate_FINAL3_20261217.rbxl` (local Rustudio file only). It was derived from a local copy of main PlaceVersion 44 with a preserved pre-change backup. The candidate is not published; main v44 remains unchanged.

| Studio path | Candidate source snapshot | Bytes / Git blob | Verification |
|---|---|---|---|
| `ReplicatedStorage.Shared.Config` | `Config.luau` | 3,015 / `72b51a3066ed1b5da39cd6c7a1b7473afd8e1531` | ProfileVersion 2; RateStrikeMultiplier 3; mock DataStore flag false |
| `ServerScriptService.Server.Net` | `Net.luau` | 8,025 / `7a09c42a11e23cbb8eac18cfb5f3cdb315f253f8` | P1-A4; 18/18 policy tests |
| `ServerScriptService.Server.Data` | `Data.luau` | 7,467 / `daaa975227d8aa986d3548b2cd2fff644f685126` | v1→v2 migration; migration before Reconcile; legacy field preserved |
| `ServerScriptService.Server.Tests.Fakes` | `Fakes.luau` | 3,955 / `fbfee0a477c41e4e6f1360e4fa607296fba73b01` | Legacy v1 and missing-version fixtures |
| `ServerScriptService.Server.Tests.DataTests` | `DataTests.luau` | 16,274 / `34616a77e776be2ef8d001e0d3db4c217a8e458d` | 47/47 Data assertions; migration, preservation through Reconcile, idempotency and fail-closed cases |
| `ServerScriptService.Server.Tests.CoreTests` | `CoreTests.luau` | 7,293 / `5d9e602ced2d3974dfb99c94df8858328dbd46a4` | Config v2 assertions |
| `ServerScriptService.Server.Tests.NetTests` | `NetTests.luau` | 13,426 / `33402ff2d3826daaeca586f4111d89369d860d89` | Updated cleanup and lag-burst expectations |
| `ServerScriptService.Server.Phase0Tests` | `Phase0Tests.server.luau` | 1,391 / `8d440b7026e9795de0b61b9874bd4bfb979fe064` | Disabled in saved candidate; full suite run manually |
| `ServerScriptService.Server.Tests.NetRateStrikePolicyTests` | `NetRateStrikePolicyTests.luau` | 5,867 / `d6c8be566c3670b9160e6e7f26f52264130b05cd` | 18/18 PASS |

All nine candidate source files were fetched from GitHub and compared byte-for-byte with the reopened Rustudio candidate; all matched exactly. Full Phase 0 suite: 170 PASS / 0 FAIL / 11 SKIP. Selected source compilation: 23/23 PASS. Actual client/server transport: 2 accepted / 8 dropped / 0 rate-limit strikes for an ordinary burst; malformed payload rejected and struck, subsequent valid request accepted.

The legacy `encyclopedia` field is retained unchanged when present, but its exact saved shape is not verified. No conversion to Tree Index is claimed. All persistence tests used ProfileStore's in-memory mock. No production DataStore, real player profile, cloud save or publish was used.

Full source/evidence package: [[README (P1 Local Dev Candidate)]].


## 2026-12-18 — Six-plot local candidate source snapshot

The current local Phase 1 candidate is saved at:

`/data/user/0/io.github.rippelz.rustudio/files/imports/ChopATree_Phase1_LocalDev_P1A5_Schema_v2_Candidate_FINAL3_20261217.rbxl`

A separate clean candidate copy is also saved as:

`/data/user/0/io.github.rippelz.rustudio/files/imports/ChopATree_Phase1_LocalDev_SixPlots_LobbySixBiomes_Candidate_20261218.rbxl`

Pre-edit backup:

`/data/user/0/io.github.rippelz.rustudio/files/imports/ChopATree_Phase1_LocalDev_P1A5_Schema_v2_Candidate_PRE_SixPlot_20261218.rbxl`

Exact current sources were archived in [[README (6 Plot Foundation)]]. The six-plot allocator is in-memory per server session; it does not save plot ownership, implement planting, or set the actual Roblox server maximum. In the Studio session, `Players.MaxPlayers` remained 60.

**Current world status:** Workspace still has no imported lobby, plot models or biome geometry. The repaired GLB import is pending; the parked 1,119-child asset collection contains temporary references and remains untouched. Branch Converters, hauling stations and shops are deferred from this batch. See [[02 Phase 1 - Core Vertical Slice/04 Reports/Phase 1 Six Plot World Foundation Implementation 2026-12-18]].

## 2026-12-18 — Phase 1 candidate: Phase 0 mock isolation and integration

**Final saved local candidate:**
`/data/user/0/io.github.rippelz.rustudio/files/imports/ChopATree_Phase1_SixPlots_Phase0Integrated_Candidate_20261218.rbxl`

**Pre-patch backup:**
`/data/user/0/io.github.rippelz.rustudio/files/imports/ChopATree_Phase1_SixPlot_PreMockIsolationPatch_20261218.rbxl`

Candidate-only changes:
- `ServerScriptService.Server.Packages.ProfileStore`: Studio-only `SkipStudioDataStoreProbe` attribute guard; in guarded Studio mode the library state is `NoAccess`, so a live DataStore handle is not created. Final ModuleScript attribute: `SkipStudioDataStoreProbe=true`.
- `ServerScriptService.Server.Phase0Tests`: fail-closed assertions require the initialized `Data` module to have selected ProfileStore.Mock and the library to be `NoAccess`; adds safety checks and the dedicated P1-A4 regression suite.
- Existing candidate Config, P1-A4 Net policy, P1-A5 Data v2 migration, PlotService and tests retained.

**Final evidence:** 190 PASS / 0 FAIL / 11 LIVE-ONLY SKIP for the one-player Studio regression runner; separate PlotService MOCK suite 7/7 PASS; all 24 ServerScriptService script containers compile. Final candidate reopened cleanly in Edit mode (1,333 instances; `unsaved_changes=false`), with Phase0Tests disabled.

This is not adopted into the main experience. Main v44 remains untouched, `Players.MaxPlayers` remains 60, and map visuals are absent pending owner/modeler placement. No live profile/DataStore test or publication was performed. Source and patch fragment: [[README (P0 Mock Isolation Candidate)]]. Full evidence: [[02 Phase 1 - Core Vertical Slice/04 Reports/Phase 1 Phase0 Candidate Integration and Mock Isolation 2026-12-18]].


## 2026-12-18 — Phase 1 foundation audit corrections (local candidate only)

**Final saved local candidate:** `ChopATree_Phase1_FoundationAudit_SixPlayerVerified_Candidate_20261218.rbxl` (236,950 bytes; 1,333 instances).

| Studio path | Latest local-candidate change | Latest evidence |
|---|---|---|
| `ReplicatedStorage.Shared.Config` | Analytics custom-event allowlist aligned to Master Guide v1.3 §7.6 (19 exact production names). | Luau compile PASS; exact-list assertion PASS. |
| `ServerScriptService.Server.Analytics` | Custom event default value 1 is explicit; non-finite values rejected. | Luau compile PASS; Analytics suite includes default/NaN/infinity tests. |
| `ServerScriptService.Server.Tests.CoreTests` | Exact Analytics event-set assertion. | Luau compile PASS; Studio suite PASS. |
| `ServerScriptService.Server.Tests.AnalyticsTests` | Replaced synthetic event name; refuses old names; validates default and non-finite values. | Luau compile PASS; Analytics module 32 PASS / 0 FAIL / 2 LIVE-ONLY SKIP. |
| `ServerScriptService.Server.ReceiptService` | Validates receipt table and required fields plus profile purchase-history type before processing. | Luau compile PASS; Receipt module 22 PASS / 0 FAIL / 2 LIVE-ONLY SKIP. |
| `ServerScriptService.Server.Tests.ReceiptTests` | Four malformed receipt-input cases. | Luau compile PASS; all four new tests PASS. |
| `ServerScriptService.Server.Tests.PlotServiceTests` | Six-plot allocator regressions plus actual place player-cap assertion. | 8 PASS / 0 FAIL / 0 SKIP; includes Studio check `Players.MaxPlayers == Config.World.TargetMaxPlayersPerServer == 6`. |

**Latest verification:** full Studio Phase 0/safety/P1-A4 runner **198 PASS / 0 FAIL / 11 LIVE-ONLY SKIP**; PlotService suite **8 PASS / 0 FAIL / 0 SKIP**, including Studio `Players.MaxPlayers == 6`; 24/24 server scripts/test modules compile; Config separately compiles. Test runner restored disabled, ProfileStore Studio probe guard still enabled.

**Open contract/readiness items:** Master Guide v1.3 includes `luckBoost` in the v2 profile field list, but the current template has no `luckBoost` and the guide does not fully define its exact saved shape. The candidate's actual `Players.MaxPlayers` has now been set to 6 and verified by a Studio test; no six-client test or published-place setting change was performed. Workspace has no map/plot models; gameplay and Phase 1 acceptance remain open. Real receipt cross-server idempotency and Creator Hub delivery remain unverified.

**Candidate-only status:** the final `.rbxl` was reopened and saved in place; Rustudio confirms Edit mode, 1,333 instances and `unsaved_changes=false`. It remains a local Android/Rustudio file with `roblox_place=null`; no cloud save or publish. Main v44 and GitHub main code are unchanged. Full evidence: [[02 Phase 1 - Core Vertical Slice/04 Reports/Phase 1 Foundation Audit and Corrections 2026-12-18]].


## 2026-12-27 — Isolated test-place Phase 1 gameplay services (PlaceVersion 75)

**Current observed Rustudio Edit DataModel:** ChopATree_Phase0_Test, PlaceId 122381743902063, UniverseId 10787052135, saved PlaceVersion 75. These are present in the test place and started through Main/Loader. The table records installation/compile/test evidence, not proof of Play or asset integration.

| Studio path | Type / role | Current implementation and evidence |
|---|---|---|
| ServerScriptService.Server.PlotService | ModuleScript; six-slot session plot allocation | Six fixed IDs, player-to-plot ownership, automatic late model binding, duplicate model fail-closed. 13/13 fresh harness assertions PASS. |
| ServerScriptService.Server.TreeService | ModuleScript; tree registry, rarity/stat math, HP and contribution tracking | Six rarity weights/formulas, registered tree identity, server damage/HP and D43 contributor resolution. Ordinary spawn remains disabled pending approved delays/caps and supplied spawn assets. |
| ServerScriptService.Server.ChopService | ModuleScript; SwingAxe validation/damage | Uses Net, owned/equipped axe, D56 minimum axe tier, registered tree state, server cooldown, distance and LOS; server calculates damage. Real requests fail closed while AxeRangeStuds is absent. |
| ServerScriptService.Server.CarryService | ModuleScript; stump state machine and delivery | Dropped/Held/Stored, pickup/drop/expiry, one holder, lifecycle recovery, confirmed inventory save. Requires pickup distance, tags, owner stump templates and carry attachments. 12/12 fresh regression assertions PASS. |
| ServerScriptService.Server.BatService | ModuleScript; server bat combat | Server-selected valid target, zones, LOS, cooldown, immunity, ragdoll/knockback. Requires approved range/cone, zone tags and owner Bat tool. 9/9 fresh assertions PASS. |
| ServerScriptService.Server.PlantingService | ModuleScript; owned-plot specimen planting | Validates legacy internal specimen status `Seed` (displayed to players as Branch), ownership, capacity, reach, clear ground and template; locks size and transfers specimen ID to plot.planted. Requires PlantReachStuds, actual plot models and supplied templates. 8/8 fresh assertions PASS. |
| ServerScriptService.Server.IncomeService | ModuleScript; passive/offline tree income | Server formula, highest-owned axe tier, mutation/size/rarity modifiers, ×40 cap, fractional remainder, 8–10-hour offline limit and nine-quadrillion coin cap. 10/10 fresh assertions PASS. Actual totem spatial modifier is not connected. |
| ServerScriptService.Server.Main | Script; Loader bootstrap | Requires Net, PlotService, Data, Analytics, ReceiptService, TreeService, ChopService, CarryService, BatService, IncomeService and PlantingService. Compile PASS. |
| ServerScriptService.Server.Tests.PlotServiceTests | ModuleScript | 13 PASS / 0 FAIL / 0 SKIP. |
| ServerScriptService.Server.Tests.TreeServiceTests | ModuleScript | Part of Tree+Chop suite; tree checks passed. |
| ServerScriptService.Server.Tests.ChopServiceTests | ModuleScript | Part of Tree+Chop suite; chop checks passed. |
| ServerScriptService.Server.Tests.CarryServiceTests | ModuleScript | 12 PASS / 0 FAIL / 0 SKIP. Includes failed-save/disconnect drop regression. |
| ServerScriptService.Server.Tests.BatServiceTests | ModuleScript | 9 PASS / 0 FAIL / 0 SKIP. |
| ServerScriptService.Server.Tests.IncomeServiceTests | ModuleScript | 10 PASS / 0 FAIL / 0 SKIP. |
| ServerScriptService.Server.Tests.PlantingServiceTests | ModuleScript | 8 PASS / 0 FAIL / 0 SKIP. |

**Combined evidence:** affected Config/Main/services/tests compile 16/16; fresh Edit-harness checks total 76 PASS / 0 FAIL / 0 SKIP. No Play, live DataStore, real profile save/rejoin, client remote transport or mobile performance test was performed. Asset and numeric gates are listed in [[02 Phase 1 - Core Vertical Slice/04 Reports/Phase 1 Gameplay Services Implementation Evidence 2026-12-27]].

The owner/modelers still own all visual assets. No models, map geometry, UI, animations or VFX were created/modified by ChatGPT. The place was saved, not published. This registry update is on branch `chatgpt/phase1-services-2026-12-27`, not merged to main.


## 2026-12-27 — Source snapshot and startup-order follow-up

The v75 service inventory above is installation/compile/mock-harness evidence. **The seven new Luau service source files and the current Config/Main source have not yet been exported as a versioned source snapshot in this repository.** During the 2026-12-27 specification audit, the Rustudio connection timed out before a fresh read/export could be completed. Do not infer source fingerprints, hashes, or byte counts from the registry table. The saved v75 place is the reported implementation location; the GitHub source archive is still a follow-up deliverable.

**Startup-order discrepancy for review:** the recorded v75 Main requires list begins Net, PlotService, Data, Analytics, ReceiptService, and then Tree/Chop/Carry/Bat/Income/Planting. Field 14's documented sequence places Data before PlotService and names EconomyService and SpecimenService, while the current implementation names IncomeService and PlantingService. This registry note does not decide that the current order is defective or require renaming. Re-read the live Main and service dependency graph in Rustudio, then reconcile Field 14 and the registry before any production adoption.


## 2026-12-27 — D65 first-session onboarding design recorded (not implemented)

D65 adds a design-only first-session onboarding path: first-time spawn facing the front-gate/biome entrance; visible starter Basic/wooden axe, free bat and inventory; server-confirmed axe equip; guided first tree chop; stump pickup and carry; existing automatic lobby storage; plot, existing 3-second Branch conversion and first planting; optional post-plant discovery prompts. The hauling station's relative position is the opposite side of the Branch Converter. Other players' planted trees are intended to be visible as social progression with truthful rarity and server-calculated income/second inspection.

**No onboarding controller, tutorial remotes, tutorial UI, HUD highlight, pointer, inventory interaction or first-session analytics implementation is recorded by this entry.** These are design requirements only. The test-place v75 evidence above does not prove they are implemented. Lobby floor-drop/trading (C49) and the first-plant Large/Gigantic bonus (C50) remain OPEN proposals. No Rustudio source was reread or changed, no Config was changed, and no Play, compile, save or publish was performed.
