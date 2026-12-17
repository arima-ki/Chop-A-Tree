---
title: Script Registry
tags: [development, scripts, registry]
created: 2026-12-13
updated: 2026-12-17
---

# Script Registry

Inventory transcribed from the Phase 0 closeout report. Refresh from live Explorer before editing. This is not proof of current state.

| Studio path | Type / role | Evidence reported |
|---|---|---|
| `ServerScriptService.Server.Main` | Script; entry point calling Loader | Present; startup observed |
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
| `ReplicatedStorage.Shared.Config` | ModuleScript; frozen configuration | Present; `UseLiveStoreInStudio = false` |
| `ServerScriptService.Server.Packages.ProfileStore` | Package; persistence dependency | Present; size/hash noted, not fully reviewed |

## Runtime-created structures
- `ReplicatedStorage.Remotes` is created at runtime by Net. Zero children during a server-only Run was reported as expected because no remote is registered yet.
- No gameplay remotes were registered in the Phase 0 state described by the closeout report.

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

Current source snapshots are preserved in [[03 Development/01 Phase 0 - Foundation/06 Source Snapshots/Batch C-D Mock Implementation 2026-12-17/README]]. The Edit DataModel was saved and subsequently published to the isolated test place as PlaceVersion 50 (observed by reopening the Roblox place on 2026-12-17). Config, Data, ReceiptService and both mock suites match the merged GitHub snapshots. Fake-only suites do not establish live DataStore, Roblox receipt-delivery or Creator Hub delivery behavior. These tests do not establish live DataStore, Roblox receipt-delivery, or Creator Hub delivery behavior.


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

The exact source and test snapshots are stored in [[03 Development/01 Phase 0 - Foundation/06 Source Snapshots/Review Candidates/2026-12-17 P1-A4 Net Rate Strike Policy Implementation/README]]. The candidate is a local file, not a Roblox-published version. Main experience PlaceVersion 44 and published isolated version 52 remain unchanged. The R3 keepalive gate was not entered. The pre-change local backup is preserved separately.
