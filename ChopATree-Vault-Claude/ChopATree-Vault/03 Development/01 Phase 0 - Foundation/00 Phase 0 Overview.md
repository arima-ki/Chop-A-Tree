---
title: Phase 0 — Foundation Overview
tags: [development, phase0, overview, navigation]
created: 2026-12-17
updated: 2026-12-18
status: Accepted for progression — not fully accepted
---

# Phase 0 — Foundation

> [!important] Current verdict
> **Accepted for progression; not Fully accepted.** The original Phase 0 exit condition requires all five acceptance criteria to pass. The live evidence remains incomplete. A mock pass, source compile, saved place, or documentation update does not substitute for a live acceptance result.


> [!warning] 2026-12-18 — Batch B R4 preparation paused
> R4 has not run live. The current Rustudio editor is at the isolated test place, PlaceVersion 55, with `unsaved_changes=true`; the R4 candidate requires PlaceVersion 56+. Five current scripts compile, but the new deferred-release assertion remains individually UNVERIFIED. Review the Data release lifecycle deviation before continuing. See [[03 Development/01 Phase 0 - Foundation/03 Batch B - Player Data and Sessions/05 R4 Candidate/Batch B R4 B6-B7 Candidate Plan 2026-12-18]], [[06 Session Log/Batch B2 R4 Preparation and Pause 2026-12-18|Batch B2 R4 pause and resume checkpoint]] and [[03 Development/01 Phase 0 - Foundation/06 Source Snapshots/Batch B/R4 Paused Candidate 2026-12-18/README|R4 paused current-source snapshot]].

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
| Batch B R3 candidate fake-store | H0–H15 16/16 PASS in MOCK/STUDIO. | Compile and fake-store candidate verification only; not LIVE evidence. See [[R3 Candidate Verification]]. |
| Batch B R3 live execution | B1–B5 and B10 PASS in isolated published PlaceVersion 55; B2/B3/B5 owner-reported, B1/B4/B10 screenshot-inspected. | The R3 run used its separately approved namespace/marker; B10 removed only the exact R3 owner key and verified absence. R3's sequential release/rejoin does not test simultaneous held-profile contention or server shutdown. See [[05 R3 Live Evidence and Closeout/Batch B R3 Live Evidence and Closeout 2026-12-18]]. |
| Batch C — analytics | Attempted; Creator Hub delivery UNVERIFIED | A one-shot probe was published to isolated test-place v51; first View events inspection was empty and no hosted execution log was captured. Controlled-concurrency budget remains untested. Clean rollback published as v52. See [[Batch C Creator Hub Delivery Attempt 2026-12-17]]. |
| Batch D — receipts | Not fully tested | Real receipt delivery and Roblox retry/idempotency remain outstanding; separate approval is required before purchase/Robux testing. |

## Critical distinctions

### Tier B is not Batch B

Tier B records a synthetic cross-server ProfileStore session-lock handoff. Batch B tests the actual player-profile service and its lifecycle. A Tier B PASS must not be used as evidence that Batch B persistence passed.

### R2 is not R3

- **R2** was the single-use live run covered by the 2026-12-16 approval. Recorded result: B1/B2/B3 PASS; B5 UNVERIFIED; B4/B10 NOT TESTED; exact-key cleanup is unconfirmed. R2 is consumed and must not be reused.
- **R3** used a separate namespace and single-use run marker under a distinct 2026-12-18 owner approval. The H0–H15 fake-store regression remains 16/16 PASS in MOCK/STUDIO; separately, B1–B5 and B10 passed in isolated published PlaceVersion 55. R2 remains a separate historical run.
- R3 B5 confirmed PlayerRemoving release before B4 rejoined on a different JobId. This is sequential release/rejoin evidence, not a simultaneous held-profile contention test or a real server-shutdown test. B10 removed only the exact R3 owner key and verified absence.

### Repaired source is not the pre-repair backup

The verified repaired archive and the original pre-repair backup are separate artifacts. Keep both intact. The original backup contains known defects and must not be restored over the repaired source.

## Original 11 LIVE-only checks — reconciled status (2026-12-18)

| # | Original LIVE-only check | Current status | Evidence and exact boundary |
|---:|---|---|---|
| 1 | Live Loader failure behavior | PASS | Batch A live require-failure and init-failure fixtures. |
| 2 | Real client-to-server RemoteEvent firing | PASS | Batch A T2 used the real client `FireServer` path and rejected four invalid payloads. |
| 3 | Rate limits under real mobile/network latency | PARTIAL | T3a passed; T3b reached the expected 3 accepted / 7 rejected outcome but procedure fidelity is PARTIAL due to a reported misclick. Network type and numeric RTT were not recorded/measured. |
| 4 | Cross-server profile locking | PASS — Tier B synthetic handoff only | The prior synthetic handoff result remains narrow. R3's sequential release then different-JobId rejoin does not test a competing server while the profile is still held; actual player-profile contention remains unverified. |
| 5 | Persistence across real server restarts | PARTIAL | Synthetic live-DataStore round-trip evidence and R3's real owner-profile save/release/rejoin across different JobIds exist. No actual Roblox server restart/recovery test was run. |
| 6 | Real DataStore failures and throttling | SKIP | No controlled real-service failure/throttling test. |
| 7 | Session release during real server shutdown | SKIP | R3 B5 tested PlayerRemoving/player departure, not server shutdown. |
| 8 | Creator Hub analytics delivery | UNVERIFIED | No confirmed hosted event-delivery evidence. |
| 9 | Analytics budget under real concurrency | NOT TESTED | No controlled concurrency run. |
| 10 | Real Developer Product receipt delivery | NOT TESTED | No actual MarketplaceService receipt delivery. |
| 11 | Roblox receipt retry/idempotency behavior | NOT TESTED | No real platform retry test. |

Batch A directly addresses checks 1–3 only; R3 adds evidence to the profile lifecycle but does not close simultaneous lock contention or server-shutdown requirements. This crosswalk preserves the distinction between a narrowly passing subtest and full acceptance of a broader criterion.

## Navigation

| Area | Entry point |
|---|---|
| Batch A | [[03 Development/01 Phase 0 - Foundation/01 Batch A - Boot and Network/00 Batch A Overview]] |
| Tier B synthetic handoff | [[03 Development/01 Phase 0 - Foundation/02 Tier B - Synthetic Cross-Server Handoff/00 Tier B Overview]] |
| Batch B player data/session | [[03 Development/01 Phase 0 - Foundation/03 Batch B - Player Data and Sessions/00 Batch B Overview]] |
| Batch C analytics | [[03 Development/01 Phase 0 - Foundation/04 Batch C - Analytics/Batch C Analytics Overview]] |
| Batch D receipts | [[03 Development/01 Phase 0 - Foundation/05 Batch D - Receipts/Batch D Receipts Overview]] |
| Source snapshots | [[03 Development/01 Phase 0 - Foundation/06 Source Snapshots/Phase 0 Source Snapshots Index]] |
| Test harnesses | [[03 Development/01 Phase 0 - Foundation/07 Test Harnesses/Phase 0 Test Harnesses Index]] |
| Evidence index | [[03 Development/01 Phase 0 - Foundation/08 Evidence and Results/Phase 0 Evidence Index]] |
| Rollback/recovery | [[03 Development/01 Phase 0 - Foundation/09 Rollback and Recovery/Phase 0 Rollback and Recovery Index]] |
| Historical closeout | [[03 Development/01 Phase 0 - Foundation/10 Historical Closeout/Phase0-Closeout-Dec13]] |

## Authority and current status

- [[Phase Tracker]] is the phase-level acceptance/status record. This overview is the navigation and relationship index.
- [[Dev Log]] is the chronological engineering record; its newest dated entry takes precedence over stale historical snapshots.
- [[Decisions]] is the authority for approved decisions and test-scope permissions.
- Batch A, Tier B, R2, R3 MOCK and any future live runs remain separate evidence units.
- PR #14, which proposes additional Batch B rollback-baseline verification, is still open on GitHub. Its proposed changes are not part of `main` unless that PR is reviewed and merged.

## Phase 0 fully-accepted gate

Phase 0 is not fully accepted until the five original acceptance criteria have sufficient evidence: bad remotes rejected; a profile saves and loads; a second server cannot take over a held profile; an analytics test event is delivered; and receipt idempotency is verified. Retain every unresolved PARTIAL, SKIP or UNVERIFIED result until the exact missing behavior is tested.

**Do not infer approval for a live action from this overview.** Each live batch requires an exact, current owner-approved scope, target, namespace, expected effects, rollback, cleanup and stop conditions.