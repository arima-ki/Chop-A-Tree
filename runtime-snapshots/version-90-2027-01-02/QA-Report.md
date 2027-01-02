# Version 90 QA report — 2027-01-02

## Target

- Place: `ChopATree_Phase0_Test`
- PlaceId: `122381743902063`
- UniverseId: `10787052135`
- Saved PlaceVersion: `90`
- DataModel: Edit
- Save state after final test/save: `unsaved_changes=false`
- Publish state: not published
- File Sync: OFF; no project attached

## Change reviewed

`WateringService.completeGrowing()` previously assigned the Growing state and then called `timeProvider()` directly for `GrowingStartedAtUnix`. A throwing clock could interrupt the transition after the in-memory stage change, while an invalid value could become a bad timestamp.

The current code resolves the timestamp under `pcall` and validates it as finite, non-negative and whole before changing the specimen or crediting income. Invalid time clears the per-specimen busy flag and leaves the record in Watering. The pending-save retry path also validates an existing Growing timestamp before attempting durable confirmation.

Regression coverage added:
1. A throwing clock leaves the specimen in Watering with no partial Growing fields.
2. An infinite timestamp is rejected.
3. A fractional timestamp is rejected.
4. A valid subsequent timestamp commits Growing and clears the pending marker.

## Compiler evidence

| Module | Result | Compiler statistics |
|---|---|---|
| `WateringService` | PASS | 62 functions; 2,414 optimized instructions; 18,201 bytecode bytes |
| `WateringServiceTests` | PASS | 22 functions; 1,095 optimized instructions; 9,496 bytecode bytes |

Rustudio `get_bytecode` returned `ok=true` for both modules using optimization level 1.

## Edit-mode test evidence

Seven suites were clone-required and run against the current Edit DataModel.

| Suite | MOCK PASS | FAIL | STUDIO SKIP |
|---|---:|---:|---:|
| BranchLuck | 9 | 0 | 0 |
| Income | 13 | 0 | 0 |
| Mutation | 10 | 0 | 0 |
| Planting | 8 | 0 | 3 |
| PlantingRecovery | 3 | 0 | 0 |
| BranchConverter | 7 | 0 | 0 |
| Watering | 8 | 0 | 2 |
| **Total** | **58** | **0** | **5** |

The five skips are:
- Watering remote registration and service initialization (two checks; service boot not run in Edit mode).
- Physical plot placement/footprint validation (three checks; the approved physical plot geometry is not present).

All four new timestamp regression checks passed.

The Planting suite emitted the expected fail-closed warning because `Config.Planting.PlantReachStuds` is absent. The corresponding MOCK assertion passed; planting is not considered integrated or playable.

The BranchConverter suite confirms its expected fail-closed behavior until a server-side owned-converter validator exists.

## Scope limits

- No Play or Run session was started.
- No real DataStore or player profile was read/written.
- No rejoin, shutdown, session contention, cross-server or six-client test was performed.
- No mobile performance test was performed.
- No asset, visual, UI, production setting, live place or published experience was changed.
- File Sync is OFF. This archive is incremental and does not create canonical bidirectional source integration.

## Repository acceptance

This report records a targeted backend hardening and its mock evidence. It does not close Phase 1's world foundation, client HUD, Watering Pot Tool integration, Shovel interaction, weather/pet/event provider integration, real persistence, multiplayer, or mobile acceptance gates.
