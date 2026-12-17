---
title: Phase 0 Batch D — Receipts
tags: [development, phase0, batch-d, receipts]
created: 2026-12-17
status: NOT VERIFIED — live integration remains separately gated
---

# Batch D — Receipts

## Objective

Verify Developer Product receipt idempotency: one unique `PurchaseId` must produce no more than one durable grant, even when processing is repeated, interrupted, or attempted concurrently.

## Current status

**MOCK PASS; LIVE INTEGRATION NOT VERIFIED.** The receipt ledger mock suite passed again in Rustudio on 2026-12-17. This proves the tested logic against its injected fake store and fake profile environment. It does not prove Roblox DataStore behavior, cross-server behavior against Roblox services, or actual MarketplaceService receipt delivery.

## Required before live integration

- Keep the test isolated to `ChopATree_Phase0_Test` (PlaceId `122381743902063`, UniverseId `10787052135`). Never use Main experience player profiles or its DataStore namespace.
- Prepare a dedicated receipt-integration runner and a separate, uniquely named test ledger namespace. Do not reuse the production-intended `ChopATree_ReceiptLedger_v1` namespace for test writes.
- Use synthetic receipt metadata and a fake in-memory player/profile environment to exercise `ReceiptService.process()` against the isolated test DataStore. This can test real `UpdateAsync` behavior without buying a product or changing a real player's profile.
- Define unique test keys, expected records, request-budget/latency observations, and cleanup/retention. Remove only the exact test keys created by that run after evidence is captured; verify cleanup.
- Obtain explicit, scoped approval for the exact test place, DataStore namespace, key strategy, test runner, and cleanup before making any real DataStore request.
- Keep actual MarketplaceService purchase delivery separate. It cannot be proven by a synthetic receipt passed directly to `process()`. No Robux purchase is needed for the DataStore ledger test, and no purchase is authorized by this plan.

## 2026-12-17 — Receipt ledger implementation and original mock verification

**Scope:** isolated ChopATree_Phase0_Test Edit DataModel only. No publish, live DataStore request, Developer Product delivery, purchase, or Robux spend.

- Replaced the bounded 200-entry-only receipt deduplication approach with a dedicated per-PurchaseId ledger using `UpdateAsync`.
- Ledger states are pending and granted; claims use a unique token and a 120-second lease. Active claims are not taken over; expired claims can be reclaimed.
- The player profile stores a temporary `pendingPurchases[PurchaseId]` marker in the same confirmed profile save as the benefit. If the profile save succeeds but ledger completion fails, a later delivery reads the marker and completes the ledger without applying the benefit again.
- Existing `purchases` entries are still recognized as legacy evidence and can be backfilled into the ledger without granting again.
- Studio-only `ReceiptLedgerTests` passed **15/15 MOCK checks**: duplicate delivery, 205 receipts beyond the previous history cap, profile-save failure/retry, interrupted ledger completion recovery, two independent service instances contending for one receipt, lease expiry, metadata collision, legacy receipt migration, grant exception/retry, missing player/profile, ledger outage, malformed/overlong/unknown receipts, and pending-marker cleanup.
- Config, Data and ReceiptService compile checks PASS. ReceiptService is present in the isolated Edit DataModel but is **not started by Main**.
- No real product IDs or grant functions were added.

## 2026-12-17 — Fresh Rustudio rerun and cleanup

**Environment:** Rustudio Android, `ChopATree_Phase0_Test`, PlaceId `122381743902063`, UniverseId `10787052135`, published version 50. Test executed in server-only Run mode.

- A temporary server Script invoked the existing `ReceiptLedgerTests` module. The runner was removed immediately after the run.
- **15/15 MOCK checks passed; 0 failed.** Output reported `grantCount=210`, `ledgerRecords=213`, and `pendingMarkersRemaining=0`.
- All 15 named assertions printed PASS, including same-server duplicate, 205 receipts beyond the old history cap, failed profile save/retry, interrupted ledger completion, two service instances contending for one receipt, lease recovery, metadata collision, legacy migration, grant exception/retry, missing player/profile, ledger outage, malformed/overlong/unknown receipts, and pending-marker cleanup.
- The intentional warnings in Output were fault injection from the test: fake ledger-completion outage, fake grant exception, missing grant for a deliberately unmapped test product, fake ledger outage, malformed receipt, and unknown product. They were expected branches; the suite completed with 0 failures.
- Main's Batch B startup guard refused to start in Studio, as expected. The receipt test called the module's `process()` with injected fake dependencies; it did not register or invoke the real `MarketplaceService.ProcessReceipt` callback.
- Luau bytecode compilation succeeded for `ServerScriptService.Server.ReceiptService` (25 functions, 1,415 instructions) and `ServerScriptService.Server.Tests.ReceiptLedgerTests` (14 functions, 1,241 instructions).
- The editor was restored by reopening published version 50. Final Rustudio state: Edit mode, 199 instances, `unsaved_changes=false`. No place version was published or changed.

## Roblox platform semantics to account for

- Current Roblox documentation still supports the single server-side `MarketplaceService.ProcessReceipt` callback. `BindReceiptHandler` is a newer alternative; this implementation currently uses the legacy callback API.
- Roblox documents that `NotProcessedYet` does **not** trigger a timed retry mechanism. An unresolved receipt can be delivered again when the player initiates another Developer Product purchase or rejoins the experience; the player must be on a server for the callback to fire.
- The callback can yield without a platform timeout. Tests and operational monitoring must therefore account for waits, profile availability, and the player's return to a server.
- `UpdateAsync` is the appropriate primitive when multiple servers may contend for the same record; its callback must not yield. Roblox also documents that a failed request can have an unknown final write outcome, so the test plan must cover ambiguous outcomes and safe rereads/retries.
- Reference: https://create.roblox.com/docs/reference/engine/classes/MarketplaceService
- Reference: https://create.roblox.com/docs/cloud-services/data-stores
- Reference: https://create.roblox.com/docs/cloud-services/data-stores/best-practices

## Remaining verification

| Check | Status | Evidence needed |
|---|---|---|
| Mock duplicate/idempotency behavior | PASS — MOCK | Fresh 15/15 Rustudio run |
| Luau compilation | PASS | Current Rustudio bytecode compile |
| Real Roblox DataStore UpdateAsync | NOT VERIFIED | Scoped test against dedicated test namespace |
| Real cross-server DataStore contention | NOT VERIFIED | Two live test servers using the same isolated receipt key |
| Ambiguous UpdateAsync outcome | NOT COVERED BY CURRENT SUITE | Test store commits then simulates lost response; live test observes safe recovery |
| Real ProfileStore + receipt ledger integration | NOT VERIFIED | Isolated owner profile round-trip and restart/rejoin evidence |
| MarketplaceService.ProcessReceipt callback delivery | NOT VERIFIED | Callback evidence from an actual Roblox Developer Product transaction |
| Server shutdown/crash recovery | NOT VERIFIED | Controlled interruption test in isolated test environment |
| Production grants / real purchases | NOT AUTHORIZED | Separate release and purchase approval; not needed for the current no-purchase ledger test |

## Known integration blockers

- `ReceiptService` is present in the isolated Edit DataModel but is **not started by Main** and has no grant callbacks registered.
- The live product IDs in `Config.Products` remain `0`; the `TEST` entry uses `productId = -1` and is mapped only in Studio. There is no configured live test Developer Product.
- The published version 50 `Main` is still the Batch B profile-test boot. It is not the receipt integration boot.
- The current `ReceiptLedgerTests` suite injects a fake `UpdateAsync` store. Its cross-service concurrency assertion does not establish Roblox's real cross-server DataStore behavior.
- Roblox documents that an unsuccessful DataStore write can have an unknown final outcome. The current suite does not explicitly simulate a write that commits but whose response is lost.
- Ledger traffic and latency remain unmeasured. Each successful receipt uses ledger `UpdateAsync` calls plus player-profile saves; test request budget and latency before any real rollout.
- Grant callbacks must be synchronous, validate all preconditions before mutation, and must not throw after changing profile data.

## Exit condition

Batch D remains **NOT VERIFIED** until the isolated real-DataStore integration test is completed and its records/cleanup are checked. Actual MarketplaceService delivery remains a separate platform-level proof. No production place, production profile, or Main experience may be used for these tests.


## 2026-12-17 — Real DataStore access preflight (BLOCKED; read-only)

**Environment:** Rustudio Android, isolated test experience PlaceId `122381743902063`, UniverseId `10787052135`, PlaceVersion 50, Studio Run server.

- A read-only `GetAsync` probe was run against the approved dedicated namespace `P0_ReceiptLedger_Integration_20261217`, key `READ_ONLY_ACCESS_PROBE`.
- Probe output: `RunService:IsStudio() = true`, expected PlaceId/UniverseId matched, `GetAsync` returned successfully with `nil`, and `DataStoreService.Sandboxed = false`.
- **Critical runtime warning:** Rustudio Output explicitly stated: `DataStores, MemoryStores and Messaging stay in memory for this Play session only`, and identified the Rustudio `Use live DataStores` setting or Experience Settings `Enable Studio Access to API Services` as the route to real data.
- Therefore the successful nil read is only from Rustudio's in-memory Play store. It does not establish a Roblox backend read, persistence, or a real DataStore request.
- No `UpdateAsync`, `SetAsync`, `RemoveAsync`, ledger record, or probe key was written. No real DataStore write or cleanup was performed.
- Run was stopped; Rustudio returned to Edit mode. PlaceVersion 50 and the existing scripts were not changed or published.

**Preflight verdict: BLOCKED / LIVE DATASTORE TEST SKIPPED.** The connected Rustudio MCP controls do not expose the Experience Settings / Rustudio live-DataStore toggle. Do not attempt writes until the test experience's Studio API access is enabled and the Rustudio session confirms live DataStore mode rather than in-memory mode.

Roblox's current documentation says Studio access is disabled by default and must be enabled for a separate test experience. It warns that Studio uses the experience's live DataStores, so this must never be enabled for the Main experience. See https://create.roblox.com/docs/cloud-services/data-stores.
