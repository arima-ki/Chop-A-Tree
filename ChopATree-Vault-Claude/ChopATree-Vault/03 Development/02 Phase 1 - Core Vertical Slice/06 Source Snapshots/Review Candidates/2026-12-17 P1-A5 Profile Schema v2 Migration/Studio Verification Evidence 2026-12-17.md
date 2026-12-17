# Studio Verification Evidence — P1-A4 + P1-A5 Candidate — 2026-12-17

## Test classification

- Main test run: **STUDIO + MOCK**.
- Profile persistence dependency: **MOCK** only. Rustudio Output reported Roblox API services unavailable, and `Config.Data.UseLiveStoreInStudio=false`.
- Remote transport check: **STUDIO**, one local client connected to the local server.
- No LIVE test was performed.

## Candidate identity

- Main source PlaceId: `99568640958553`.
- Source published PlaceVersion: `44`.
- Pre-change backup: `ChopATree_Phase1_LocalDev_Main_v44_PreP1A5_Backup_20261217.rbxl`.
- Final local candidate: `ChopATree_Phase1_LocalDev_P1A5_Schema_v2_Candidate_FINAL3_20261217.rbxl`.
- Path: `/data/user/0/io.github.rippelz.rustudio/files/imports/ChopATree_Phase1_LocalDev_P1A5_Schema_v2_Candidate_FINAL3_20261217.rbxl`.
- Saved and reopened in Rustudio; `unsaved_changes=false`.
- Saved candidate settings: Main enabled; Phase0Tests disabled; mock DataStore mode enforced.

## Source changes in the candidate

- `ReplicatedStorage.Shared.Config`: `Net.RateStrikeMultiplier=3`; `Data.ProfileVersion=2`; `UseLiveStoreInStudio=false`.
- `ServerScriptService.Server.Net`: full P1-A4 policy, including per-player/per-remote rate-window cleanup.
- `ServerScriptService.Server.Data`: v1→v2 migration, strict version validation, migration-before-Reconcile ordering, and non-destructive legacy field preservation.
- `Data.newTemplate`: adds independent `treeIndex` and `petIndex` tables; does not create a new `encyclopedia` field.
- Tests updated for schema v2, migration, load order, and P1-A4 behavior.

## Verification results

| Verification | Result |
|---|---:|
| Phase 0 suite — Core | 23 PASS, 0 FAIL, 1 SKIP |
| Phase 0 suite — Net | 54 PASS, 0 FAIL, 2 SKIP |
| Phase 0 suite — Data | 47 PASS, 0 FAIL, 4 SKIP |
| Phase 0 suite — Analytics | 28 PASS, 0 FAIL, 2 SKIP |
| Phase 0 suite — Receipt | 18 PASS, 0 FAIL, 2 SKIP |
| **Phase 0 total** | **170 PASS, 0 FAIL, 11 SKIP** |
| Dedicated P1-A4 Net policy suite | **18/18 PASS** |
| Selected source compile check | **23/23 PASS** |
| Actual client/server transport | **PASS** |

### Migration-specific checks

All passed:

1. v1 migration creates missing Tree Index and Pet Index tables.
2. Existing legacy Encyclopedia sentinel data survives unchanged, including nested values.
3. Existing Tree Index and Pet Index tables are not replaced.
4. Re-running migration on v2 is idempotent.
5. Malformed table fields fail closed without partial field writes.
6. Missing profile version fails closed.
7. A v1 profile is migrated before ProfileStore Reconcile; existing Tree/Pet Index records and the legacy Encyclopedia field survive Reconcile unchanged.
8. The load path preserves the v1 legacy field and reaches v2 before Reconcile.
9. A missing-version profile is rejected before Reconcile can mask the missing version.

### Net policy checks

All 18 assertions passed, including ordinary burst handling, malformed payload strikes, the strict 3× threshold, exact 60-second window boundary, window reset, kick threshold, and cleanup.

### Actual RemoteEvent transport check

- Client sent 10 valid calls to a temporary SwingAxe-rate remote.
- Server accepted 2 and dropped/logged 8.
- No rate-limit strikes were added for the ordinary burst.
- Client then sent a malformed payload; server rejected it and added one strike.
- A subsequent valid payload reached the handler.
- Observed counters: `burstAccepted=2`, `payloadAccepted=1`, `strikes=1`.
- Temporary remotes, counters and per-player Net state were removed after the test.

### Output and compile notes

- All 23 selected LuaSourceContainers plus Config compiled successfully.
- The only error-level Output lines were the deliberate `FixtureFailRequire:2: require boom` test fixture, used to verify Loader failure handling. They were expected by the Core test; the suite reported zero failures.
- The test runner was restored to `Disabled=true` before saving the final candidate.
- No unsaved changes remained after reopening the saved file.

## Skips and limits

The 11 skipped tests are live-only checks. They are not counted as passes. They include real DataStore retry/failure behavior, server shutdown behavior, Creator Dashboard analytics delivery, real purchase receipt delivery/retry, and other live-only paths.

No real profile was loaded, modified or deleted. No production DataStore was accessed. No Roblox cloud save or publish occurred.

## Remaining issue

The exact persisted shape of legacy `encyclopedia` data remains unverified. This candidate preserves the entire field unchanged, but does not convert it into Tree Index records. The compatibility adapter remains a separate, fixture-dependent task.
