---
title: Phase 1 Gameplay Services Implementation Evidence — 2026-12-27
tags: [development, phase1, services, rustudio, test-place, evidence]
created: 2026-12-27
updated: 2026-12-27
status: IMPLEMENTED IN ISOLATED TEST PLACE — ASSET AND PLAY INTEGRATION OPEN
---

# Phase 1 Gameplay Services Implementation Evidence — 2026-12-27

## 1. Scope and target

Owner work order, implemented in the requested sequence:

1. PlotService.
2. Tree spawning and chopping.
3. Stump carrying and bat combat.
4. Planting and tree income.

Target: ChopATree_Phase0_Test, PlaceId 122381743902063, UniverseId 10787052135. Rustudio Android Edit DataModel. The place was saved as PlaceVersion 75 with unsaved_changes=false. This was a save, not a publish. No Play session was started by the agent.

A local pre-batch rollback copy was created from PlaceVersion 74:
 /data/user/0/io.github.rippelz.rustudio/files/imports/ChopATree_Phase0_Test_v74_Pre_PlantIncome_20261227.rbxl

Earlier rollback copies exist for the PlotService and Tree/Chop milestones. The parked asset collection was preserved; no geometry, model, animation, VFX, or UI asset was created, moved, or modified.

## 2. Implemented modules

| Studio path | Responsibility | Implementation boundary |
|---|---|---|
| ReplicatedStorage.Shared.Config | Central configuration for world, rarities, planting, mutations, totems, stump timers, bat rules and income | Uses existing approved values; missing/open values are absent and fail closed |
| ServerScriptService.Server.PlotService | Six fixed session plot assignments and Workspace model binding | Session ownership only; does not create or place plot models |
| ServerScriptService.Server.TreeService | Ordinary tree rarity selection, stat calculation, identity registry, server HP and contributor tracking | Timed spawn remains disabled until approved caps/delays and supplied spawn markers/templates exist |
| ServerScriptService.Server.ChopService | SwingAxe request handling, axe ownership/tier validation, server cooldown, distance and line-of-sight validation, server-calculated damage | Rejects real swings while approved axe reach is absent |
| ServerScriptService.Server.CarryService | Stump identity/state, pickup, carry/drop, expiry, death/disconnect recovery and saved lobby delivery | Requires owner-supplied stump templates/attachments, pickup distance and tagged delivery zones |
| ServerScriptService.Server.BatService | Server target selection, biome/safe-zone checks, line of sight, cooldown, immunity, ragdoll and knockback | Rejects bat attacks until approved hit range/cone and tagged zones/tool assets exist |
| ServerScriptService.Server.PlantingService | Seed/specimen validation, owned-plot placement checks, one-time size roll, same-ID specimen transfer and planted-model restore | Requires a Seed-status specimen, plant reach, plot model/ground and supplied planted-tree template |
| ServerScriptService.Server.IncomeService | Server-derived planted-tree income, mutation/size/rarity multipliers, fractional remainder, offline accrual and balance cap | Uses Data's existing profile/autosave owner; live persistence and totem spatial coverage are not verified |
| ServerScriptService.Server.Main | Existing Loader bootstrap extended with the new services | Compiles; full runtime startup was not exercised in Play |

Seven dedicated service test modules were added under ServerScriptService.Server.Tests. Existing Phase 0 tests and the profile schema were not replaced. The profile version and DataStore names were not changed.

## 3. Verification evidence

### Compile

Rustudio Luau compiler: 16/16 PASS for:
- Config and Main.
- PlotService, TreeService, ChopService, CarryService, BatService, IncomeService and PlantingService.
- PlotServiceTests, TreeServiceTests, ChopServiceTests, CarryServiceTests, BatServiceTests, IncomeServiceTests and PlantingServiceTests.

### Fresh Edit-mode test harnesses

| Batch | Assertions | PASS | FAIL | SKIP |
|---|---|---:|---:|---:|
| PlotService | Allocation, ownership, full capacity, release/reassignment, late model binding and duplicate model rejection | 13 | 0 | 0 |
| TreeService + ChopService | Rarity/stat calculations, registration, HP clamp, contributor threshold/tie, axe ownership/tier, cooldown, range and LOS | 24 | 0 | 0 |
| CarryService + BatService | Stump state transitions, one holder, expiry, delivery identity, save rollback, disconnect recovery, bat target/safe-zone/LOS/cooldown/immunity/ragdoll | 21 | 0 | 0 |
| IncomeService + PlantingService | D56 income tier, mutation/size products, ×40 cap, fractional credit, offline cap, seed ownership, one-time size, specimen identity, plot ownership/capacity and fail-closed odds | 18 | 0 | 0 |
| **Total** |  | **76** | **0** | **0** |

The harnesses used fresh ModuleScript clones to avoid cached require() results. Fake player/profile records were used for data logic; temporary empty Workspace Models/Parts were used for Instance, raycast, overlap and physics checks. Temporary fixtures and harnesses were removed afterward, and the original Config ModuleScript identity was restored.

These are MOCK/STUDIO Edit-DataModel checks. They are not a Play test, real client/server transport test, six-player contention test, DataStore persistence/rejoin test, shutdown test, or mobile performance measurement.

## 4. Deliberate activation gates and missing integration inputs

The code does not fabricate missing design numbers or substitute test fixtures for actual game assets.

- Tree spawning: disabled. Per-biome respawn delays and alive caps are not approved/configured; the place has no tagged TreeSpawnPoint markers or owner-supplied ServerStorage tree templates. Legendary and Mythical ordinary tree species names are still OPEN.
- Chopping: Chopping.AxeRangeStuds is not configured, so real swing requests are rejected even though axe, ownership, cooldown, tree-state, server damage and LOS checks are implemented.
- Carrying: Stumps.PickupDistanceStuds is not configured. The place has no supplied stump templates, stump CarryAttachment, character StumpCarryPoint, or LobbyDeliveryZone tag. CarryService requires those interfaces.
- Bat combat: BatRangeStuds and ConeHalfAngleDegrees are not configured. Actual biome, lobby and entrance zone tags and the equipped Bat Tool are not present. Knockback/immunity/ragdoll logic is installed but not validated in owner-operated Play.
- Planting: Planting.PlantReachStuds is not configured; no Plot_01–Plot_06 world Models or PlantedTreeTemplates exist in this test place. The test injected approved test plot/template fixtures only.
- Seed conversion: the Seed Machine/conversion service remains deferred and is NOT implemented in this batch. Delivery stores a unique specimen with status Stored. Planting requires the later conversion system to change that specimen to status Seed and update the aggregate seed count without changing the ID. Planting tests used isolated fake Seed-status specimens.
- Weather luck: the active source has size tables only for Luck ×1 and ×2. Weather ×1.5, ×4 and ×7 size distributions remain OPEN; planting rejects a roll when the active weather source has no approved table.
- Totems: approved income and offline-extension values are in Config. Spatial coverage radius/anchors are still open and no map placement is integrated. IncomeService's totem income provider defaults to zero until valid spatial coverage is supplied. T5/T6 offline extension is based on existing profile ownership data.
- Tree growth slices, shovel/uproot behavior, physical map geometry, client controllers and HUD are not implemented by this service batch.

## 5. Design and data boundaries

No new gameplay design decision was made in this implementation. The services use current owner-approved rules and existing v2 profile fields:
- stumps, specimens, seeds, plot.planted, plot.totems, coins, lastCreditedAt and stats.
- One specimen ID is preserved across stump inventory, future seed conversion and planted state.
- Client payloads are intent/identity/position only; server computes rarity, damage, income, size, cooldown, state and ownership.
- Data remains the only profile/persistence owner. Income mutates the in-memory session profile; it does not write a DataStore every second.
- No production player profile, live DataStore key, purchase, receipt, product, Robux or live economy action was used.

## 6. Status and next gate

**Changed:** all four requested service batches are present in the isolated test place, wired through the existing Loader/Main, and saved as PlaceVersion 75.

**Verified:** 16/16 compile; 76/76 fresh Edit-harness assertions PASS; temporary test harnesses removed; Config restored; save confirmed with no unsaved changes.

**Not verified:** actual Play behavior, client remote transport, integrated world/asset interfaces, six-player multiplayer, DataStore save/rejoin/shutdown, real offline accrual across sessions, bat physics on live character rigs, and mobile performance.

**Next gate:** owner/modelers provide the repaired map and named model interfaces; owner supplies the outstanding approved values. Then perform an owner-operated Play integration pass in the isolated test place. Do not publish or switch to production as part of this gate.
