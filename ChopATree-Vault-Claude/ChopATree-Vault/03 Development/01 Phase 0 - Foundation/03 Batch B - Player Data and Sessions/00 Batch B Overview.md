---
title: Phase 0 Batch B — Player Data and Sessions
tags: [development, phase0, batch-b, overview]
created: 2026-12-17
updated: 2026-12-19
status: R3 B1–B5 and B10 live pass; R4 shutdown-aware candidate Mock verified; broader Batch B acceptance remains incomplete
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

| R4 candidate follow-up (2026-12-19) | **CANDIDATE REWORKED / MOCK VERIFIED** — 5 compiler PASS; Data 52 PASS / 0 FAIL / 4 LIVE-ONLY SKIP. | Rustudio Edit DataModel only; published baseline v57, current edits unsaved; no R4 LIVE run or DataStore action. See [[06 Session Log/Batch B R4 Shutdown-Aware Review and MOCK Verification 2026-12-19|R4 shutdown-aware review and Mock verification]]. |

## R4 follow-up — shutdown-aware candidate (2026-12-19)

The previous test-only profile-preservation bypass was removed. The candidate now waits one Heartbeat before PlayerRemoving release and checks `ProfileStore.IsClosing`: ordinary departures still call `Profile:EndSession()`; during closing, ProfileStore retains responsibility for its final save. This is a timing mitigation, not proof of actual callback ordering.

- Compiler: **5/5 PASS**.
- Studio/Mock Data: **52 PASS / 0 FAIL / 4 LIVE-ONLY SKIP**; test asserted Studio, live store disabled, ProfileStore NoAccess, and Mock selected.
- Output seq185/186 contain the normal-leave and shutdown-handoff regression PASS lines; seq218/219 contain suite totals.
- Roblox does not guarantee the ordering of PlayerRemoving relative to BindToClose callbacks. Actual shutdown remains unverified.
- Rustudio Edit DataModel remains v57, 1,334 instances, `unsaved_changes=true`; edits not saved/published.
- No R4 live key or profile accessed. B1/B2/B3/B4/B6/B7/B10 remain UNVERIFIED. B6 remains read-only GetAsync.

See [[06 Session Log/Batch B R4 Shutdown-Aware Review and MOCK Verification 2026-12-19|R4 shutdown-aware review and Mock verification]] and [[03 Development/01 Phase 0 - Foundation/06 Source Snapshots/Batch B/R4 Candidate 2026-12-19 Shutdown-Aware Release/README|R4 shutdown-aware source snapshot]].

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
