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
| `ServerScriptService.Server.Net` | ModuleScript; remote validation/rate limits | Present; repaired source verified |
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

Current source snapshots are preserved in [[03 Development/01 Phase 0 - Foundation/06 Source Snapshots/Batch C-D Mock Implementation 2026-12-17/README]]. The Edit DataModel was saved to the isolated test place as version 50 after a local backup; it remains unpublished. These tests do not establish live DataStore, Roblox receipt-delivery, or Creator Hub delivery behavior.
