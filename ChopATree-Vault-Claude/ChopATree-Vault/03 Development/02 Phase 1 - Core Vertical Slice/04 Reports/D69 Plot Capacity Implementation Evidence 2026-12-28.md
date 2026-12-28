---
title: D69 Plot Capacity Implementation Evidence 2026-12-28
tags: [development, phase1, plots, planting, rustudio, evidence]
created: 2026-12-28
updated: 2026-12-28
status: isolated-test-place-implementation
---

# D69 Plot Capacity Implementation Evidence — 2026-12-28

## Approved design

D69 approves 8 starting planted-tree capacity, 8 expansion upgrades of +4 each, maximum 40 trees per plot, and free-placement planting on clear valid ground inside the player's own plot. Fixed planting pads are not used. The six fixed plots and six-player target remain unchanged.

## Changed

- `ReplicatedStorage.Shared.Config`: `Planting.BaseCapacity = 8`, `CapacityPerExpansion = 4`, `MaxExpansion = 8`.
- `ServerScriptService.Server.PlantingService`: effective capacity follows the nine approved states from 8 to 40. Legacy stored expansion values 9–10 remain schema-valid and are clamped to the new maximum instead of rejecting old profiles or reducing capacity.
- `PlantingService`: free placement now checks all four corners of the rotated tree footprint against the plot bounding box, not only the requested center point.
- `PlantingServiceTests`: added progression, legacy compatibility, arbitrary non-grid placement and plot-edge footprint tests.
- Documentation synchronized in Master Guide v1.4, Field 05, Field 09, Field Directory index, Decisions (D69), Economy Values, Economy Engineering Foundation, historical Simulation Results, Phase Tracker and Dev Log.
- Calculation-only `economy_model.py` now uses D69's 8/4/8 capacity inputs and 36-versus-40 sensitivity scenarios. Expansion purchases are disabled in the model until the new price schedule is approved; the old price curve is not reused.

## Verification

| Check | Result | Evidence |
|---|---|---|
| Config compile | PASS | Luau compiler `ok=true` |
| PlantingService compile | PASS | Luau compiler `ok=true` |
| PlantingServiceTests compile | PASS | Luau compiler `ok=true` |
| ProfileSchema compile | PASS | Luau compiler `ok=true`; schema source unchanged |
| Capacity progression | PASS | Edit DataModel check: levels 0–8 resolve to 8, 12, 16, 20, 24, 28, 32, 36, 40 |
| Legacy profile compatibility | PASS | ProfileSchema validates stored expansion level 10; effective capacity is clamped to 40 |
| Planting tests | PASS | 12 PASS / 0 FAIL; includes non-grid free placement and rejection when the tree footprint crosses plot bounds |
| Cleanup | PASS | Workspace fixtures removed; ReplicatedStorage.Remotes contains no leftover PlantSeed test remote |

**Test class:** Edit DataModel / MOCK-STUDIO fixtures. The test-only reach override was used to exercise planting. This is not a Play test.

## Not verified

- At the time of the original D69 session, no matching GitHub Actions result had returned. Subsequent D70 candidate runs #37 (progression) and #28 (non-combat) passed; run #37 includes the Python compile, 62 integrity checks, 68 unit tests and 200-seed report. This verifies the later combined D69/D70 Python candidate, not a D69-only run or Roblox runtime behaviour.
- The production gameplay planting request remains fail-closed because `Planting.PlantReachStuds` is intentionally absent pending an approved value.
- Actual owner/modeler plot Models, their final bounds, planted-tree templates and map integration are absent from this test place.
- Physical plot expansion/geometry has not been created or changed.
- Expansion purchase/coin charge is not implemented: D69 leaves new prices OPEN pending recalculation and separate owner approval. The old 3,000,000 × 1.9^n curve is superseded and must not be reused.
- No client UI/preview, six-player contention, mobile performance, real persistence, LIVE test or publishing was performed.

## D70 pricing follow-up

D70 adds a calculated candidate eight-price schedule tied to axe-stage Common Small plot income. See [[D70 Plot Expansion Pricing Calculation 2026-12-28]]. The Config entry is reference data only; the purchase transaction/process remains deferred. Rustudio Config compile and the isolated Luau price derivation check passed; later GitHub Actions run #37 passed the D70 progression report, including the 200-seed step.

## Repository review

- GitHub PR [#96](https://github.com/arima-ki/Chop-A-Tree/pull/96) merged into `main` on 2026-12-27 at merge commit `d130a51e0a4ba8f83d6eda3c01952efbe6db0df4`.

## Save state and target

- Place: `ChopATree_Phase0_Test`, PlaceId `122381743902063`, UniverseId `10787052135`.
- Saved PlaceVersion: `79`.
- Save only; not published.
- No production place, player profile, DataStore key, live purchase, product, Robux or production configuration was touched.
- Exact changed-source snapshot: [[03 Development/02 Phase 1 - Core Vertical Slice/05 Source Snapshots/D69 Plot Capacity 2026-12-28/README]].
