# Phase 1 Local Development Candidate — P1-A4 Net Policy + P1-A5 Profile Schema v2

**Status:** Implemented and Studio-verified in an isolated local candidate. Not published. Not adopted into the main Roblox place.

## Candidate and backup

- Source experience: main place `99568640958553`, observed published PlaceVersion `44`.
- Pre-change backup: `ChopATree_Phase1_LocalDev_Main_v44_PreP1A5_Backup_20261217.rbxl`.
- Final candidate: `ChopATree_Phase1_LocalDev_P1A5_Schema_v2_Candidate_FINAL3_20261217.rbxl`.
- Final candidate path: `/data/user/0/io.github.rippelz.rustudio/files/imports/ChopATree_Phase1_LocalDev_P1A5_Schema_v2_Candidate_FINAL3_20261217.rbxl`.
- The candidate was saved, reopened in Rustudio Android, and confirmed with `unsaved_changes=false`.
- `ServerScriptService.Server.Main.Disabled=false`; `Phase0Tests.Disabled=true` in the saved candidate.
- `Config.Data.UseLiveStoreInStudio=false`. Studio tests used ProfileStore's in-memory mock; no live DataStore was used.

## P1-A4 — Net rate-limit policy

The candidate includes the merged P1-A4 policy:

- Validate sender and payload before rate-bucket handling.
- Drop and log ordinary valid-request overages without strikes.
- Add a rate-limit strike only after valid attempts exceed 3× the configured allowance during the strike window.
- Continue striking malformed payloads.
- Clean both token-bucket and rate-window state on PlayerRemoving.
- Keep the existing remote API, handler dispatch, per-remote token-bucket rates and kick threshold.

The multiplier is `Config.Net.RateStrikeMultiplier = 3`.

## P1-A5 — profile schema v2

The candidate changes `Config.Data.ProfileVersion` from 1 to 2.

The v2 template includes:

- `treeIndex = {}` — canonical new Tree Index discovery state.
- `petIndex = {}` — empty schema placeholder only; no pet acquisition, pet ownership or pet gameplay is implemented.
- No new `encyclopedia` field in new profiles.

The v1 → v2 migration:

1. Validates all relevant fields before writing any of them.
2. Creates `treeIndex` and `petIndex` only when missing.
3. Preserves existing Tree/Pet Index tables and their records through both migration and ProfileStore `Reconcile()`, without replacement.
4. Preserves a legacy `encyclopedia` field exactly as stored when it exists. It does not rename, clear, or transform that field.
5. Fails closed if an existing Index or legacy Encyclopedia field is not a table, avoiding destructive coercion.
6. Runs **before** `Profile:Reconcile()`. This prevents the new template from filling a missing version with the current version and hiding an unknown schema.
7. Rejects missing, invalid, zero, fractional, non-finite, or future profile versions.

### Explicit legacy-data limitation

The repository has no verified runtime writer or exact persisted record schema for the old `encyclopedia` field. Historical design notes describe discovery metadata, but they do not establish the exact saved key/value structure. The migration therefore preserves that field unchanged rather than guessing how to convert it.

**Legacy Encyclopedia → Tree Index semantic conversion remains pending.** Existing records are retained in the original field, but this candidate does not claim they are already displayed by the new Tree Index. A conversion adapter requires a verified, non-production fixture for the exact legacy shape.

## Verification

See [Studio Verification Evidence 2026-12-17.md](./Studio%20Verification%20Evidence%202026-12-17.md).

- Full Phase 0 deterministic/Studio suite: **170 PASS, 0 FAIL, 11 SKIP**.
- Dedicated P1-A4 Net policy suite: **18/18 PASS**.
- Actual client/server RemoteEvent transport: **PASS**.
- Selected source compilation: **23/23 PASS**.
- Final saved candidate reopened with no unsaved changes.

## Scope and safety

- No changes to the published main place.
- No Roblox Save to cloud or Publish.
- No production DataStore keys, real player profiles, purchases, receipts, Robux or Creator Hub actions.
- No live-server, cross-server, 8-player or mobile-device performance tests.
- The R3 keepalive test remains blocked and was not entered.
- No map integration or Phase 1 gameplay services were added. Workspace still has only the base camera, terrain, default part and spawn location; 1,119 components remain parked under `ServerStorage.OriginStack_Parked`.

## Adoption gate

This is a verified **local development candidate**, not a production migration. Before any live adoption:

1. Verify the actual legacy Encyclopedia record shape using an approved non-production fixture.
2. Decide whether a compatibility adapter is required for displaying old discoveries in Tree Index.
3. Reverify migration against a representative v1 profile fixture.
4. Integrate the candidate into the approved Phase 1 development place and rerun acceptance tests.
5. Obtain separate approval before any published-place or live DataStore migration.
