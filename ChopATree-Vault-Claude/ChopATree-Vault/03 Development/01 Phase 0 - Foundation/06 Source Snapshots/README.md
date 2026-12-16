---
title: Phase 0 Source Snapshots Index
tags: [development, phase0, source, archive]
created: 2026-12-17
---

# Phase 0 Source Snapshots

Use this index to distinguish source snapshots by purpose and test run. A file being stored here does not mean it is installed, current in Studio, or safe to publish.

## Verified repaired Phase 0 source

[[ChopATree-Vault-Claude/ChopATree-Vault/03 Development/01 Phase 0 - Foundation/06 Source Snapshots/Verified Repaired Source/README]] and [[ChopATree-Vault-Claude/ChopATree-Vault/03 Development/01 Phase 0 - Foundation/06 Source Snapshots/Verified Repaired Source/MANIFEST]] contain the five repaired scripts exported from the live shared Studio place and fingerprint-verified against the recorded Studio values. This archive is separate from the original pre-repair backup.

## Batch B R2 working-source snapshot

`Batch B/R2 Test-Place Working Source/` contains the Config and Data snapshots for the R2-era isolated test-place setup. These are historical working-source records, not proof of the current published build.

## Batch B R3 candidate

`Batch B/R3 Candidate/` contains the R3 guarded Main and server-only profile probe candidate. These are repository candidate snapshots. R3 was compile-checked and tested with the Studio fake-store harness, but no live R3 execution or publication occurred.

## Do not confuse

- The repaired Phase 0 archive is not the same as the Batch B test-place source snapshots.
- The R2 working-source files are not R3 candidate files.
- The R3 candidate files are not the final sources left in Studio; the R2 Config/Data/probe were restored and saved as version 48 after the harness run.
- Rollback source candidates are indexed separately in [[ChopATree-Vault-Claude/ChopATree-Vault/03 Development/01 Phase 0 - Foundation/09 Rollback and Recovery/README]].

Never infer runtime state from a filename or archive location. Re-read live Studio source before any code change.