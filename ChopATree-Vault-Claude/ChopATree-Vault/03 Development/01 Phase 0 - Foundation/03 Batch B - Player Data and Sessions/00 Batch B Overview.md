---
title: Phase 0 Batch B — Player Data and Sessions
tags: [development, phase0, batch-b, overview]
created: 2026-12-17
status: R2 partial live result; R3 MOCK pass; live acceptance incomplete
---

# Batch B — Player Data and Sessions

## Current status

Batch B is **not complete**. Keep historical R2 live evidence separate from the later R3 candidate and fake-store tests.

| Run / record | Result | Boundary |
|---|---|---|
| R2 live run | B1/B2/B3 PASS; B5 UNVERIFIED; B4/B10 NOT TESTED. Exact-key cleanup is not confirmed. | Single-use R2 approval only. R2 is consumed; do not reuse the marker or assume cleanup. |
| Earlier Studio Mock lifecycle | H0–H14: 15/15 PASS; actual Player and PlayerAdded Mock lifecycle checks passed. | MOCK/STUDIO only; historical evidence. |
| R3 candidate | H0–H15: 16/16 PASS; candidate sources compiled. | MOCK/STUDIO only. No R3 live DataStore request, player join/rejoin, cleanup or publication. |

## Navigation

- Plan: [[ChopATree-Vault-Claude/ChopATree-Vault/03 Development/01 Phase 0 - Foundation/03 Batch B - Player Data and Sessions/01 Plans and Approvals/Phase0-Batch-B-Data-Session-Audit-and-Test-Plan-2026-12-15]]
- R2 live approval and historical run boundary: [[ChopATree-Vault-Claude/ChopATree-Vault/03 Development/01 Phase 0 - Foundation/03 Batch B - Player Data and Sessions/02 R2 - Historical Live Run/Phase0-Batch-B-Live-Approval-Scope-2026-12-16]]
- Historical Studio Mock evidence: [[ChopATree-Vault-Claude/ChopATree-Vault/03 Development/01 Phase 0 - Foundation/03 Batch B - Player Data and Sessions/03 Studio Mock Evidence/Phase0-Batch-B-Studio-Fake-Store-Live-Evidence-2026-12-16]]
- R3 candidate verification: [[ChopATree-Vault-Claude/ChopATree-Vault/03 Development/01 Phase 0 - Foundation/03 Batch B - Player Data and Sessions/04 R3 Candidate Verification (MOCK)/R3 Candidate Verification 2026-12-17]]
- Harness specification and runner: [[ChopATree-Vault-Claude/ChopATree-Vault/03 Development/01 Phase 0 - Foundation/07 Test Harnesses/Batch B/Phase0-Batch-B-Studio-Fake-Store-Harness-Spec-2026-12-15]] and [[ChopATree-Vault-Claude/ChopATree-Vault/03 Development/01 Phase 0 - Foundation/07 Test Harnesses/Batch B/Phase0-B-Studio-Fake-Store-Harness-2026-12-16]]
- Candidate and working source files: [[ChopATree-Vault-Claude/ChopATree-Vault/03 Development/01 Phase 0 - Foundation/06 Source Snapshots/README]]
- Rollback source candidates: [[ChopATree-Vault-Claude/ChopATree-Vault/03 Development/01 Phase 0 - Foundation/09 Rollback and Recovery/README]]

## Approval boundary

The 2026-12-16 approval applied to R2 only. It does not authorize R3. Any R3 live test requires a renewed, exact owner-approved scope before publication, live DataStore access, owner join/rejoin, or key cleanup. B6/B7 are not included; no observer/keepalive account is configured. Production places and data remain out of scope.

## Key precautions

- Do not reuse the R2 marker. R2 cleanup remains unconfirmed.
- Do not claim R3 live readiness from its 16/16 fake-store result.
- Keep `UseLiveStoreInStudio=false` and use ProfileStore.Mock in Studio.
- Do not change or restore source based only on a filename. Compare against the relevant manifest/baseline and current Studio source.
- PR #14's proposed rollback-baseline verification remains unmerged; treat its additional verification as pending until reviewed and merged.