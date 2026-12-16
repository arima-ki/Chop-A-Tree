---
title: Phase 0 — Foundation Overview
tags: [development, phase0, overview, navigation]
created: 2026-12-17
updated: 2026-12-17
status: Accepted for progression — not fully accepted
---

# Phase 0 — Foundation

> [!important] Current verdict
> **Accepted for progression; not Fully accepted.** The original Phase 0 exit condition requires all five acceptance criteria to pass. The live evidence remains incomplete. A mock pass, source compile, saved place, or documentation update does not substitute for a live acceptance result.

## Purpose and scope

Phase 0 establishes the server foundation: Loader, Config, Net, Data/ProfileStore, Analytics, receipt-handler skeleton, anti-exploit foundations, and a dedicated test experience. Phase 0 has no gameplay scope.

The evidence labels in this vault are deliberately narrow: PASS, FAIL, PARTIAL, SKIP, UNVERIFIED; environment labels must distinguish MOCK, STUDIO and LIVE.

## Current acceptance snapshot

| Area | Current result | What the result proves — and does not prove |
|---|---|---|
| Historical Studio regression | 161 passed, 0 failed, 11 LIVE-ONLY skipped | Studio suite result only; skipped live checks are not passes. |
| Batch A — boot/network | PASS WITH EVIDENCE LIMITATIONS | Live payload validation, cadence, burst outcome, Loader failure branches and restoration were observed. T3b procedure is PARTIAL; network type and numeric RTT are UNVERIFIED. |
| Tier B — synthetic session handoff | LIVE PASS for its narrow synthetic test | Proves the recorded synthetic ProfileStore handoff across distinct JobIds. It does not prove actual player-profile persistence. |
| Batch B R2 — player data/session | B1/B2/B3 PASS; B5 UNVERIFIED; B4/B10 NOT TESTED | R2 is consumed. Exact-key cleanup is not confirmed. Do not reuse the R2 marker or assume cleanup. |
| Batch B R3 candidate | H0–H15 16/16 PASS in MOCK/STUDIO | R3 candidate compile and fake-store harness only. No R3 live DataStore request, owner join/rejoin, key cleanup or publication occurred. |
| Batch C — analytics | Not fully tested | Creator Hub event delivery and analytics budget under controlled concurrency remain outstanding. |
| Batch D — receipts | Not fully tested | Real receipt delivery and Roblox retry/idempotency remain outstanding; separate approval is required before purchase/Robux testing. |

## Critical distinctions

### Tier B is not Batch B

Tier B records a synthetic cross-server ProfileStore session-lock handoff. Batch B tests the actual player-profile service and its lifecycle. A Tier B PASS must not be used as evidence that Batch B persistence passed.

### R2 is not R3

- **R2** was the single-use live run covered by the 2026-12-16 approval. Recorded result: B1/B2/B3 PASS; B5 UNVERIFIED; B4/B10 NOT TESTED; exact-key cleanup is unconfirmed. R2 is consumed and must not be reused.
- **R3** uses a separate candidate namespace and run marker. Its H0–H15 fake-store regression passed 16/16 in Studio MOCK. R3 was not live-tested. The R2 approval does not authorize R3.
- The R3 candidate sources were not left installed in Studio. The R2 Config/Data/probe state was restored and saved as isolated test-place version 48. No Publish was performed.

### Repaired source is not the pre-repair backup

The verified repaired archive and the original pre-repair backup are separate artifacts. Keep both intact. The original backup contains known defects and must not be restored over the repaired source.

## Navigation

| Area | Entry point |
|---|---|
| Batch A | [[ChopATree-Vault-Claude/ChopATree-Vault/03 Development/01 Phase 0 - Foundation/01 Batch A - Boot and Network/00 Batch A Overview]] |
| Tier B synthetic handoff | [[ChopATree-Vault-Claude/ChopATree-Vault/03 Development/01 Phase 0 - Foundation/02 Tier B - Synthetic Cross-Server Handoff/00 Tier B Overview]] |
| Batch B player data/session | [[ChopATree-Vault-Claude/ChopATree-Vault/03 Development/01 Phase 0 - Foundation/03 Batch B - Player Data and Sessions/00 Batch B Overview]] |
| Batch C analytics | [[ChopATree-Vault-Claude/ChopATree-Vault/03 Development/01 Phase 0 - Foundation/04 Batch C - Analytics/README]] |
| Batch D receipts | [[ChopATree-Vault-Claude/ChopATree-Vault/03 Development/01 Phase 0 - Foundation/05 Batch D - Receipts/README]] |
| Source snapshots | [[ChopATree-Vault-Claude/ChopATree-Vault/03 Development/01 Phase 0 - Foundation/06 Source Snapshots/README]] |
| Test harnesses | [[ChopATree-Vault-Claude/ChopATree-Vault/03 Development/01 Phase 0 - Foundation/07 Test Harnesses/README]] |
| Evidence index | [[ChopATree-Vault-Claude/ChopATree-Vault/03 Development/01 Phase 0 - Foundation/08 Evidence and Results/Phase 0 Evidence Index]] |
| Rollback/recovery | [[ChopATree-Vault-Claude/ChopATree-Vault/03 Development/01 Phase 0 - Foundation/09 Rollback and Recovery/README]] |
| Historical closeout | [[ChopATree-Vault-Claude/ChopATree-Vault/03 Development/01 Phase 0 - Foundation/10 Historical Closeout/Phase0-Closeout-Dec13]] |

## Authority and current status

- [[Phase Tracker]] is the phase-level acceptance/status record. This overview is the navigation and relationship index.
- [[Dev Log]] is the chronological engineering record; its newest dated entry takes precedence over stale historical snapshots.
- [[Decisions]] is the authority for approved decisions and test-scope permissions.
- Batch A, Tier B, R2, R3 MOCK and any future live runs remain separate evidence units.
- PR #14, which proposes additional Batch B rollback-baseline verification, is still open on GitHub. Its proposed changes are not part of `main` unless that PR is reviewed and merged.

## Phase 0 fully-accepted gate

Phase 0 is not fully accepted until the five original acceptance criteria have sufficient evidence: bad remotes rejected; a profile saves and loads; a second server cannot take over a held profile; an analytics test event is delivered; and receipt idempotency is verified. Retain every unresolved PARTIAL, SKIP or UNVERIFIED result until the exact missing behavior is tested.

**Do not infer approval for a live action from this overview.** Each live batch requires an exact, current owner-approved scope, target, namespace, expected effects, rollback, cleanup and stop conditions.