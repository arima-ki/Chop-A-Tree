---
title: Phase 0 Rollback and Recovery Index
tags: [development, phase0, rollback, recovery]
created: 2026-12-17
---

# Phase 0 Rollback and Recovery

## Immutable pre-repair backup

[[ChopATree-Vault-Claude/ChopATree-Vault/03 Development/01 Phase 0 - Foundation/09 Rollback and Recovery/Pre-repair Backup/MANIFEST (Phase0)]] inventories the original pre-repair scripts and their known defects. Preserve this directory byte-for-byte. It is historical rollback material only; do not restore these files over the repaired source.

## Batch B rollback source candidates

`Batch B/` contains the archived Config rollback draft and Data rollback baseline associated with the isolated test-place version-33 baseline.

**Verification caveat:** PR #14 (`Verify Batch B exact rollback baselines`) remains open and unmerged on GitHub. It proposes additional verification of the exact Config and Data rollback baselines. The unmerged claims are not silently adopted as main-branch evidence. Before any future restoration, review PR #14, verify the exact source bytes against the intended Studio baseline, and obtain an approved rollback plan.

## Recovery rule

Never overwrite a working Studio source from a filename alone. Confirm the intended place/universe, source version, fingerprint, backup integrity and explicit scope. If the source or sync state is ambiguous, stop and preserve the current state.