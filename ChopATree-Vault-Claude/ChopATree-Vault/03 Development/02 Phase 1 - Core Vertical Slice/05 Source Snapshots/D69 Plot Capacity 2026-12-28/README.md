# D69 Plot Capacity Source Snapshot — 2026-12-28

**Target:** isolated Roblox test place `ChopATree_Phase0_Test`  
**PlaceId:** `122381743902063`  
**UniverseId:** `10787052135`  
**Saved PlaceVersion:** `79`  
**Mode:** Rustudio Android, Edit DataModel  
**Status:** saved to the isolated test place; not published.

This is a focused source snapshot of the three files changed for D69. It is not a complete export of every Phase 1 service.

## Included files

- `Config.luau` — D69 capacity values: 8 starting trees, +4 per upgrade, 8 upgrades.
- `PlantingService.luau` — capacity calculation clamps legacy stored expansion levels 9–10 to the new 40-tree cap; free placement additionally checks the complete rotated tree footprint remains within the plot bounding box.
- `PlantingServiceTests.luau` — capacity progression, legacy-profile compatibility, non-grid free placement and plot-edge footprint checks.

## Profile compatibility

`ProfileSchema` was not changed. `Config.Data.MaxPlotExpansions` remains 10 as a legacy profile-validation ceiling so existing version-2 profiles with stored levels 9–10 are not rejected. The active gameplay limit is `Config.Planting.MaxExpansion = 8`; effective capacity is capped at 40.

## Verification

- Luau compile: Config, PlantingService, PlantingServiceTests and unchanged ProfileSchema — **4/4 PASS**.
- Edit DataModel capacity checks — all nine states from level 0 through 8 PASS; legacy stored level 10 validates and resolves to capacity 40.
- PlantingServiceTests — **12 PASS / 0 FAIL**.
- The test-only planting reach override was used. The active Config still has no approved `PlantReachStuds`, so the live PlantSeed request remains fail-closed.
- No Play session was started. No DataStore profile, live purchase, production place, UI, model, map geometry or visual asset was changed.

## Remaining work

- Expansion purchase prices are OPEN under D69; no coin charge or purchase handler is enabled.
- Physical plot dimensions, actual plot models, planted-tree templates and map integration are not present/verified in this test place.
- Client planting controls/preview and six-player/mobile performance remain unverified.
