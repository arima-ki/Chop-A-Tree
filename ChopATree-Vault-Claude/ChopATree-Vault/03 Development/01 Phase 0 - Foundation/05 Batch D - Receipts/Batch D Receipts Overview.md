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

**MOCK PASS; SCOPED REAL DATASTORE INTEGRATION PASS; FULL RECEIPT ACCEPTANCE PARTIAL.** The 15-case receipt mock suite passed again, and the bounded Batch D integration used the confirmed live Roblox DataStore backend in the isolated test experience. Synthetic receipt processing, duplicate replay, ambiguous-response recovery, same-server contention between independent service instances, fresh-Play-session readback, and exact-key cleanup passed. This does not prove actual MarketplaceService receipt delivery, real ProfileStore/player-profile integration, or cross-server contention between distinct Roblox server JobIds.

## Completed integration scope and remaining gates

**Completed:**
- Isolated to `ChopATree_Phase0_Test` (PlaceId `122381743902063`, UniverseId `10787052135`) and dedicated ledger `P0_ReceiptLedger_Integration_20261217`; Main place and player-profile namespace were not used.
- Confirmed Rustudio Output reported `DataStores: live` before writing.
- Used synthetic receipt metadata and fake in-memory player/profile tables with direct `ReceiptService.process()` calls; no real Player joined.
- Verified normal grant + duplicate replay; ambiguous response after a real committed `UpdateAsync` + recovery; same-server contention between two independent service instances; readback after Play session restart; and exact-key cleanup.
- Removed only the three unique synthetic test keys created by this test and confirmed each was absent afterward.

**Still required for broader acceptance:**
- Two-server contention using distinct Roblox server JobIds remains UNVERIFIED; the completed contention test used two service instances in one server.
- Real ProfileStore/player-profile integration and controlled server shutdown/restart recovery remain UNVERIFIED.
- Actual `MarketplaceService.ProcessReceipt` platform delivery remains UNVERIFIED. Direct calls to `ReceiptService.process()` do not simulate Roblox delivering a purchase receipt. No purchase or Robux spend was performed or authorized by this test.
- Keep any future receipt test isolated to the same test experience and a dedicated test namespace. Never use Main experience profiles or the production-intended `ChopATree_ReceiptLedger_v1` namespace for synthetic test writes.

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
| Real Roblox DataStore UpdateAsync | PASS — scoped isolated synthetic receipt cases | Fresh-session persistence readback and exact-key cleanup |
| Real cross-server DataStore contention | NOT VERIFIED | Two distinct Roblox server JobIds; current PASS is two service instances in one server |
| Ambiguous UpdateAsync outcome | PASS — injected lost response after real commit | Real DataStore record recovered on retry; grant count remained one |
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

The scoped real DataStore ledger integration is verified. Batch D remains **PARTIAL** until real ProfileStore integration, two-server contention, controlled shutdown/restart recovery, and the separate MarketplaceService platform-delivery evidence are addressed. The actual platform purchase path is not proven by synthetic receipt inputs. No production place, production profile, or Main experience may be used for these tests.


## 2026-12-17 — Initial real DataStore access preflight (BLOCKED; read-only)

**Environment:** Rustudio Android, isolated test experience PlaceId `122381743902063`, UniverseId `10787052135`, PlaceVersion 50, Studio Run server.

- A read-only `GetAsync` probe was run against the approved dedicated namespace `P0_ReceiptLedger_Integration_20261217`, key `READ_ONLY_ACCESS_PROBE`.
- Probe output: `RunService:IsStudio() = true`, expected PlaceId/UniverseId matched, `GetAsync` returned successfully with `nil`, and `DataStoreService.Sandboxed = false`.
- **Critical runtime warning:** Rustudio Output explicitly stated: `DataStores, MemoryStores and Messaging stay in memory for this Play session only`, and identified the Rustudio `Use live DataStores` setting or Experience Settings `Enable Studio Access to API Services` as the route to real data.
- Therefore the successful nil read is only from Rustudio's in-memory Play store. It does not establish a Roblox backend read, persistence, or a real DataStore request.
- No `UpdateAsync`, `SetAsync`, `RemoveAsync`, ledger record, or probe key was written. No real DataStore write or cleanup was performed.
- Run was stopped; Rustudio returned to Edit mode. PlaceVersion 50 and the existing scripts were not changed or published.

**Preflight verdict: BLOCKED / LIVE DATASTORE TEST SKIPPED.** The connected Rustudio MCP controls do not expose the Experience Settings / Rustudio live-DataStore toggle. Do not attempt writes until the test experience's Studio API access is enabled and the Rustudio session confirms live DataStore mode rather than in-memory mode.

Roblox's current documentation says Studio access is disabled by default and must be enabled for a separate test experience. It warns that Studio uses the experience's live DataStores, so this must never be enabled for the Main experience. See https://create.roblox.com/docs/cloud-services/data-stores.


## 2026-12-17 — Isolated real DataStore integration (PASS for scoped checks)

**Runtime evidence:** Rustudio Output emitted `DataStores: live` before the run (and again after a new Play session). The server was Studio, PlaceId `122381743902063`, UniverseId `10787052135`, with zero real Players present. The test used only `P0_ReceiptLedger_Integration_20261217`, synthetic receipt IDs, fake in-memory player/profile tables, and direct calls to `ReceiptService.process()`.

### Case 1 — Real DataStore grant and duplicate replay

- A unique synthetic PurchaseId was confirmed absent before use.
- First `ReceiptService.process()` returned `PurchaseGranted`; its real `UpdateAsync` ledger entry reached `granted`.
- Replaying the same receipt returned `PurchaseGranted` again without a second grant.
- Fake profile grant counter remained exactly **1**; profile save callback ran twice (grant marker save and marker cleanup).
- Result: **PASS — real DataStore ledger + synthetic profile seam**.

### Case 2 — Ambiguous UpdateAsync response and retry

- A second unique PurchaseId was used with a wrapper that performed the real Roblox `UpdateAsync`, then deliberately threw once to simulate a lost transport response after commit.
- First call returned `NotProcessedYet`; the real ledger retained the pending claim. The handler's best-effort release succeeded.
- Second delivery reclaimed the released pending record, applied the synthetic grant once, saved the fake profile marker, and changed the real ledger state to `granted`.
- A duplicate replay returned `PurchaseGranted` with no second grant.
- Final ledger `attempts=2`; fake profile grant counter **1**; fake profile save callback count **2**.
- Result: **PASS — real DataStore ambiguous-response recovery under the injected transport fault**.

### Case 3 — Atomic claim contention between independent service instances

- Two independent clones of `ReceiptService` simultaneously called the claim helper against the same unique real DataStore key.
- Exactly one returned `CLAIMED`; the other returned `BUSY`. The stored record had `attempts=1`.
- The winning synthetic claim was released; the exact key was removed and a subsequent `GetAsync` returned nil.
- Result: **PASS — real DataStore atomic claim contention within one Roblox server**.
- Limitation: this is not a two-server test. Actual cross-server contention remains UNVERIFIED.

### Fresh-session persistence and cleanup

- The normal-grant and ambiguous-response records were checked in a new Rustudio Play session after stopping the original Run session.
- Both records were read back from the persistent test DataStore in state `granted`; the normal case had one attempt and the ambiguous case had two.
- `RemoveAsync` was called only for those two exact generated test keys. A following `GetAsync` confirmed each was absent.
- The contention test key was independently removed and confirmed absent immediately after its case.
- No other keys were enumerated, changed, or deleted.

### Harness correction transparently recorded

An initial combined harness attempt passed the normal-grant case, then stopped before the ambiguous scenario because its setup tried to register a nonexistent product key (`TEST_AMBIGUOUS`). No ambiguous record was written by that failed attempt. The ambiguous test was rerun successfully using an isolated cloned `ReceiptService` module and the configured `TEST` product key.

### Scope and limitations

- **Passed:** direct receipt-processing logic using real Roblox DataStore `UpdateAsync`; duplicate replay; simulated post-commit response loss; same-server contention between independent service instances; fresh-Play-session readback; exact-key cleanup.
- **Not tested:** actual Roblox `MarketplaceService.ProcessReceipt` callback delivery, a real Developer Product transaction, actual ProfileStore/player-profile persistence integration, and simultaneous claims from two separate Roblox server JobIds.
- No real Player profile was read or changed. No Developer Product was created or purchased. No Robux was spent. No place was saved or published. Main experience was untouched.
- The temporary cloned service modules existed only in the Play DataModel and disappeared when Play stopped. The test-place Edit DataModel was not modified by the integration harness.

**Verdict:** Receipt ledger now has **PASS — MOCK**, **PASS — real isolated DataStore integration for the scoped synthetic cases**, and **PASS — cross-session readback/cleanup**. Full Phase 0 receipt acceptance remains PARTIAL because the actual MarketplaceService callback/receipt-delivery path and real profile integration have not been tested. Cross-server contention is also still UNVERIFIED.
