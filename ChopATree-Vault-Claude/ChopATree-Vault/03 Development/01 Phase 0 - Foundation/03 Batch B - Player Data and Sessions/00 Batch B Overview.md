---
title: Phase 0 Batch B — Player Data and Sessions
tags: [development, phase0, batch-b, overview]
created: 2026-12-17
updated: 2026-12-18
status: R3 B1–B5 and B10 live pass; broader Batch B acceptance remains incomplete
---

# Batch B — Player Data and Sessions

## Current status

Batch B has **partial acceptance evidence; it is not fully complete**. Keep the historical R2 run, R3 MOCK/STUDIO candidate verification, and the later R3 live execution as separate evidence units.

| Run / record | Result | Boundary |
|---|---|---|
| R2 live run | B1/B2/B3 PASS; B5 UNVERIFIED; B4/B10 NOT TESTED. Exact-key cleanup is not confirmed. | Historical, single-use R2 approval only. R2 is consumed; its key remains untouched. |
| Earlier Studio Mock lifecycle | H0–H14: 15/15 PASS; actual Player and PlayerAdded Mock lifecycle checks passed. | MOCK/STUDIO only; historical evidence. |
| R3 candidate fake-store verification | H0–H15: 16/16 PASS; original candidate sources compiled. | MOCK/STUDIO only; see [[R3 Candidate Verification]]. |
| R3 v54 source preparation | Saved source snapshots and integrated test build; 20/20 targeted MOCK checks PASS; 11 relevant scripts/modules compile PASS. | Preparation/source evidence only. The published live server evidence is PlaceVersion 55. |
| R3 live execution | B1–B5 and B10 PASS in isolated PlaceVersion 55. | Evidence provenance varies; B2/B3/B5 are owner-reported. See the dated R3 live closeout. |

## Navigation

- Plan: [[Phase0 BatchB Data Session Audit and Test Plan]]
- R2 live approval and historical run boundary: [[Phase0 BatchB Approval Scope]]
- Historical Studio Mock evidence: [[Phase0 BatchB FakeStore Live Evidence]]
- R3 candidate MOCK/STUDIO verification: [[R3 Candidate Verification]]
- R3 live evidence and closeout: [[05 R3 Live Evidence and Closeout/Batch B R3 Live Evidence and Closeout 2026-12-18]]
- Harness specification and runner: [[Phase0 BatchB FakeStore Harness]] and [[03 Development/01 Phase 0 - Foundation/07 Test Harnesses/Batch B/Phase0-Batch-B-Studio-Fake-Store-Harness-2026-12-16]]
- Candidate and working source files: [[03 Development/01 Phase 0 - Foundation/06 Source Snapshots/Phase 0 Source Snapshots Index]]
- Rollback source candidates: [[03 Development/01 Phase 0 - Foundation/09 Rollback and Recovery/Phase 0 Rollback and Recovery Index]]

## Approval boundary

The original 2026-12-16 approval applied to R2 only. R3 had a separate exact owner authorization on 2026-12-18 for preparation/publication and B1–B5 + B10 in the isolated test place. That single-use R3 run has now completed and its marker is consumed. This record does not authorize another R3 run or expand the scope to B6/B7, production places/data, other player profiles, purchases, receipts, analytics delivery or Robux.

## Key precautions

- Do not reuse the R2 marker. R2 cleanup remains unconfirmed; its exact key is untouched.
- Do not reuse the R3 marker. B10 removed the exact R3 owner key and verified its absence; do not manually delete or recreate it.
- R3 B5/B4 demonstrated sequential PlayerRemoving release and fresh-JobId rejoin. It did not test a competing second server while the first profile was still held.
- The live test used the approved no-profile keepalive UserId `1673651023`; the v54 Config snapshot confirms this value. Do not substitute the stale `10755960263` value that appeared in an earlier status note.
- Keep `UseLiveStoreInStudio=false` and use ProfileStore.Mock in Studio.
- Do not change or restore source based only on a filename. Compare against the relevant manifest/baseline and current Studio source.
- PR #14's proposed rollback-baseline verification remains a separate historical proposal; do not treat it as evidence for R3.

## Remaining Batch B acceptance

R3's successful single-owner load/save/release/rejoin path is real LIVE evidence, but broader Phase 0 acceptance still requires review of simultaneous cross-server lock denial, server-shutdown release, real DataStore failure/throttling, and persistence through actual server restart conditions. These are not retroactively covered by B1–B5/B10. Any new live test requires a separate exact scope, isolated namespace/key strategy, rollback and cleanup plan, and owner approval.
