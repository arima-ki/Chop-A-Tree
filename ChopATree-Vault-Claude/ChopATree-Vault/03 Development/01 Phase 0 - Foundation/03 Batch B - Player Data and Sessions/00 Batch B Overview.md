---
title: Phase 0 Batch B — Player Data and Sessions
tags: [development, phase0, batch-b, overview]
created: 2026-12-17
status: R2 partial live result; R3 version 54 saved/prepared but unpublished; live acceptance incomplete
---

# Batch B — Player Data and Sessions

## Current status

Batch B is **not complete**. Keep historical R2 live evidence separate from the later R3 candidate and fake-store tests.

| Run / record | Result | Boundary |
|---|---|---|
| R2 live run | B1/B2/B3 PASS; B5 UNVERIFIED; B4/B10 NOT TESTED. Exact-key cleanup is not confirmed. | Single-use R2 approval only. R2 is consumed; do not reuse the marker or assume cleanup. |
| Earlier Studio Mock lifecycle | H0–H14: 15/15 PASS; actual Player and PlayerAdded Mock lifecycle checks passed. | MOCK/STUDIO only; historical evidence. |
| R3 candidate | H0–H15: 16/16 PASS; original candidate sources compiled. | MOCK/STUDIO only; distinct from the later v54 integration. |\n| R3 version-54 preparation | Saved to Roblox as version 54; 20/20 targeted MOCK checks PASS; 11 relevant scripts/modules compile PASS. | Not published. No live R3 DataStore request or B1–B5/B10 test has occurred; marker remains unused. |

## Navigation

- Plan: [[Phase0 BatchB Data Session Audit and Test Plan]]
- R2 live approval and historical run boundary: [[Phase0 BatchB Approval Scope]]
- Historical Studio Mock evidence: [[Phase0 BatchB FakeStore Live Evidence]]
- R3 candidate verification: [[R3 Candidate Verification]]
- Harness specification and runner: [[Phase0 BatchB FakeStore Harness]] and [[03 Development/01 Phase 0 - Foundation/07 Test Harnesses/Batch B/Phase0-Batch-B-Studio-Fake-Store-Harness-2026-12-16]]
- Candidate and working source files: [[03 Development/01 Phase 0 - Foundation/06 Source Snapshots/Phase 0 Source Snapshots Index]]
- Rollback source candidates: [[03 Development/01 Phase 0 - Foundation/09 Rollback and Recovery/Phase 0 Rollback and Recovery Index]]

## Approval boundary

The 2026-12-16 approval applied to R2 only. It does not authorize R3. Any R3 live test requires a renewed, exact owner-approved scope before publication, live DataStore access, owner join/rejoin, or key cleanup. B6/B7 are not included; no observer/keepalive account is configured. Production places and data remain out of scope.

## Key precautions

- Do not reuse the R2 marker. R2 cleanup remains unconfirmed.
- Do not claim R3 live readiness from its 16/16 fake-store result.
- Keep `UseLiveStoreInStudio=false` and use ProfileStore.Mock in Studio.
- Do not change or restore source based only on a filename. Compare against the relevant manifest/baseline and current Studio source.
- PR #14's proposed rollback-baseline verification remains unmerged; treat its additional verification as pending until reviewed and merged.

## R3 version-54 next steps

The latest saved isolated test-place build is version 54. It uses DataStore `P0_PlayerProfiles_BatchB_20261216_R3`, prefix `P0B_R3_Player_`, owner key `P0B_R3_Player_1692466097`, marker `P0B-20261216-R3`, and owner-designated no-profile keepalive UserId `1673651023`. The keepalive must stay in Server A until B5 PASS, then join Server B and stay until B10 PASS. Version 54 is **saved but not published**; verify publication before any live join. R2 remains untouched.
