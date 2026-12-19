---
title: Phase 0 Batch B — Player Data and Sessions
tags: [development, phase0, batch-b, overview]
created: 2026-12-17
updated: 2026-12-19
status: R4 live attempt PARTIAL; B6, B7 and B10 UNVERIFIED; continuation required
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

| R4 live attempt (2026-12-19) | **PARTIAL — B1/B4 PASS; B6/B7/B10 UNVERIFIED.** | Published isolated PlaceVersion 58. B2/B3 direct logs not retained; B5 not repeated. Exact-key cleanup state UNKNOWN. R4 marker/key consumed; do not replay. See [[06 Session Log/Batch B R4 Partial Live Attempt and Pause 2026-12-19|R4 partial live attempt and pause]]. |

## R4 live attempt — partial closeout (2026-12-19)

The shutdown-aware candidate was saved/published as isolated test-place PlaceVersion **58** and the owner-authorized single-use R4 live sequence was attempted. Result: **PARTIAL — EVIDENCE INCOMPLETE**.

- **B1 PASS** — screenshot-inspected; exact place/universe/version and designated owner/observer configuration accepted.
- **B4 PASS** — screenshot-inspected; fresh JobId 2d8ed004-be64-4bd2-b388-46d767349978 read the marker from first JobId 2509235f-ae50-4441-b31d-49a9cc24f76.
- **B2/B3:** direct PASS log lines were not retained. B4 confirms marker readback, but direct setup evidence remains incomplete.
- **B5 NOT RUN in R4:** not repeated because R3 already supplied sequential PlayerRemoving evidence.
- **B6 UNVERIFIED:** observer server fa6a92fb-29e3-41db-8f89-46cb7e861817 reported that the read-only view lacked the exact confirmed marker or the JobId did not match the active session.
- **B7 UNVERIFIED:** fresh-server profile load found no confirmed ProfileStore Shutdown save marker. No controlled-shutdown PASS was demonstrated.
- **B10 UNVERIFIED; cleanup state UNKNOWN:** owner left the fresh server, but no B10 log confirmed removal of the exact R4 owner key and uncached absence readback. The expected server was no longer listed; a different shut-down server had no B10 entry. Server disappearance is not proof of key removal.
- No manual DataStore deletion was performed. No production data/place, other player key, purchases, receipts, analytics or Robux were touched.

**Continuation:** R4 is single-use and consumed. Do not replay the same R4 marker/key. A future live attempt requires a fresh namespace and marker plus fresh owner approval. Continue B6, B7 and B10 after reviewing [[06 Session Log/Batch B R4 Partial Live Attempt and Pause 2026-12-19|R4 partial live attempt and pause]].

## R4 original paused candidate — historical checkpoint (2026-12-18)

This following section preserves the **2026-12-18 pause state** and is historical. It was superseded by the 2026-12-19 shutdown-aware rework and Mock verification in [[06 Session Log/Batch B R4 Shutdown-Aware Review and MOCK Verification 2026-12-19|R4 shutdown-aware review and Mock verification]]. The updated source snapshot is [[03 Development/01 Phase 0 - Foundation/06 Source Snapshots/Batch B/R4 Candidate 2026-12-19 Shutdown-Aware Release/README|R4 shutdown-aware source snapshot]]. The candidate remains unsaved/unpublished at published baseline v57. All R4 live checks remain UNVERIFIED.

- Preparation authorization: [[01 Plans and Approvals/Batch B R4 Preparation Authorization and Scope 2026-12-18]]
- B6/B7 design and owner procedure: [[05 R4 Candidate/Batch B R4 B6-B7 Candidate Plan 2026-12-18]]
- Baseline R4 candidate verification: [[05 R4 Candidate/Batch B R4 Candidate Verification 2026-12-18]]
- Live evidence template (still unrun): [[05 R4 Candidate/Batch B R4 Live Evidence and Closeout 2026-12-18]]
- Current Rustudio source export: [[03 Development/01 Phase 0 - Foundation/06 Source Snapshots/Batch B/R4 Paused Candidate 2026-12-18/README|R4 paused current-source snapshot]]
- Complete pause/resume notes: [[06 Session Log/Batch B2 R4 Preparation and Pause 2026-12-18|Batch B2 R4 pause and resume checkpoint]]

**Important distinctions:** B2 profile load already passed in R3; R4 uses B1/B2/B3 as setup and then targets B4/B6/B7/B10. R3 B5 remains separate. B6 is read-only GetAsync observation only; it does not test a competing StartSessionAsync attempt. The current Data deferred-release path is a deviation from the written plan and needs review before any save/publish/live operation.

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
