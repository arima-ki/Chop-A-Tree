---
title: Phase 0 Batch D — Receipts
tags: [development, phase0, batch-d, receipts]
created: 2026-12-17
status: NOT VERIFIED — separate approval required
---

# Batch D — Receipts

## Objective

Verify real Developer Product receipt delivery and Roblox retry/idempotency in an isolated test experience with a specifically authorized test product.

## Current status

**NOT VERIFIED.** Fake-environment receipt tests do not prove real receipt delivery or platform retry behavior.

## Required before execution

- Prepare a dedicated receipt plan identifying the isolated experience, test product, expected grants and idempotency evidence.
- Define rollback and duplicate-delivery handling.
- Obtain separate, explicit owner approval before any purchase, receipt test or Robux spend.

Batch D is not covered by the Batch B R2 approval. See [[03 Development/01 Phase 0 - Foundation/00 Phase 0 Overview]], [[Decisions]] and [[Phase Tracker]].

## 2026-12-17 — Receipt ledger implementation and mock verification

**Scope:** isolated ChopATree_Phase0_Test Edit DataModel only. No publish, live DataStore request, Developer Product delivery, purchase, or Robux spend.

- Replaced the bounded 200-entry-only receipt deduplication approach with a dedicated per-PurchaseId ledger using UpdateAsync.
- Ledger states are pending and granted; claims use a unique token and a 120-second lease. Active claims are not taken over; expired claims can be reclaimed.
- The player profile stores a temporary pendingPurchases[PurchaseId] marker in the same confirmed profile save as the benefit. If the profile save succeeds but ledger completion fails, a later delivery reads the marker and completes the ledger without applying the benefit again.
- Existing purchases entries are still recognized as legacy evidence and can be backfilled into the ledger without granting again.
- Studio-only ReceiptLedgerTests passed **15/15 MOCK checks**: duplicate delivery, 205 receipts beyond the previous history cap, profile-save failure/retry, interrupted ledger completion recovery, two independent service instances contending for one receipt, lease expiry, metadata collision, legacy receipt migration, grant exception/retry, missing player/profile, ledger outage, malformed/overlong/unknown receipts, and pending-marker cleanup.
- Config, Data and ReceiptService compile checks PASS. ReceiptService is present in the isolated Edit DataModel but is **not started by Main**.
- **Not verified:** Roblox DataStore ledger behavior, real cross-server profile integration, actual ProcessReceipt delivery/retry, server shutdown/crash recovery, production grants, and real purchases. The fake UpdateAsync store is not proof of DataStore guarantees.
- **Design risks:** every successful receipt consumes ledger UpdateAsync requests plus ProfileStore saves; request-budget and latency behavior remain unmeasured. Grant callbacks must be synchronous, validate before mutation, and must not throw after mutating profile state.
- No real product IDs or grant functions were added. Live product rollout remains blocked pending integration and separately approved live testing.
