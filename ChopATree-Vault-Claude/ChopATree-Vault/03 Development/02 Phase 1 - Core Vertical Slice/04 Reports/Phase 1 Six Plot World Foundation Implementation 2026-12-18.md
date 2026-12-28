---
title: Phase 1 Six Plot World Foundation Implementation Report
tags:
  - development
  - phase1
  - map
  - plots
  - evidence
created: 2026-12-18
updated: 2026-12-18
status: PARTIAL — local allocator implemented and tested; repaired map import pending
---

> [!danger] HISTORICAL — SUPERSEDED BY OWNER DECISION D71 (2026-12-28)
> This record documents the former GLB-first map direction only. The original and repaired map GLBs have been rejected and removed from the current repository tree. Do not use any geometry, dimensions, coordinates, transforms, node names, hierarchy, markers or anchors in this record as current map instructions. The official direction is a completely new map from a clean Blender scene under Modeler Handoff v1.7; the neutral blockout requires owner approval before detailed modelling. This file is retained only as historical evidence.


# Phase 1 Six Plot World Foundation Implementation Report — 2026-12-18

## 1. Owner-approved scope

**Visual asset responsibility boundary (D38):** the owner and appointed modelers create and place all 3D models, environment/map geometry, shop/station/seed-machine models, visual designs, animations and VFX. ChatGPT does not author, import, move, position or modify these visual assets. ChatGPT handles gameplay/code, technical requirements, read-only compatibility checks and tests against the supplied asset structure. Shops, hauling stations and seed machines are modeler-owned future assets and remain deferred from this current batch.

The current implementation batch contains only:

1. The lobby.
2. Exactly six fixed plots, `Plot_01` through `Plot_06`.
3. All six launch biome groups in the repaired map.

Seed machines, hauling stations and all shops are deferred to a later batch. They are not part of this implementation acceptance checklist.

The repaired GLB `ChopATreeTest_Map_REPAIRED_launch_6biomes (1).glb` is the sole source for current map findings and integration. The original GLB is preserved unchanged as an archive. Do not mix original-file geometry, anchors or coordinates into this work.

## 2. Changes actually implemented

### Config

Updated `ReplicatedStorage.Shared.Config` with:

- `World.TargetMaxPlayersPerServer = 6` (a target only; not the Roblox place setting).
- Exact plot IDs: `Plot_01` through `Plot_06`.
- Exact biome names: Mossroot Glade, Emberleaf Woods, Sunscar Dunes, Glimmervault, Moonwhisper Grove and Seraph Haven.

Existing rate limits, data settings, products and analytics configuration were retained.

### PlotService

Added `ServerScriptService.Server.PlotService`:

- Assigns one distinct plot ID per player for that server session.
- Does not assign a second plot when the same player is processed twice.
- Releases the assignment when the player leaves.
- Refuses a seventh assignment when all six plots are occupied.
- Exposes server-side owner checks and plot lookup.
- When physical plot Models with the expected names are later present in Workspace, can sync `OwnerUserId` and `OwnerName` attributes onto them.

This is only the server-side assignment foundation. It does not implement planting, plot bounds, shovel rules, plot growth or plot-data saving. No player profile schema or saved data was modified.

### Startup and tests

- Added `PlotService` to `ServerScriptService.Server.Main` startup after `Net` initialization.
- Added `ServerScriptService.Server.Tests.PlotServiceTests` with isolated fake-player tests.

## 3. Verification results

| Requirement | Test type | Result | Evidence and limit |
|---|---|---|---|
| Exactly six unique plot IDs in the correct order | MOCK | PASS | Focused test checked all six exact IDs |
| Exactly six approved biome names in the correct order | MOCK | PASS | Focused test checked all six names |
| Six fake players receive one distinct plot each | MOCK | PASS | Six-player assignment fixture |
| Repeated assignment does not allocate another plot | MOCK | PASS | Same fake player assigned twice |
| Seventh fake player is refused when all plots are taken | MOCK | PASS | Expected refusal and no PlotId attribute |
| A leaving player's slot becomes reusable | MOCK | PASS | Plot_03 assigned to the next fake player |
| A player cannot claim another owner's plot | MOCK | PASS | Ownership comparison tests |
| Focused test total | MOCK | **7 PASS / 0 FAIL / 0 SKIP** | A fresh test harness was used; not a multi-client Studio test |
| Existing Phase 0 regression suite | STUDIO/MOCK | **170 PASS / 0 FAIL / 11 SKIP** | Full existing runner completed in 4.7 seconds. All 11 skips are live-only. `Phase0Tests.Disabled` was restored to `true` after the run. Studio reported API services unavailable; no live DataStore was used. |
| Server startup | STUDIO | PASS | Rustudio Output showed Net, PlotService, Data, Analytics and ReceiptService initialization completed |
| Luau compile checks for Config, PlotService, its tests and Main | STUDIO compiler | PASS | All four scripts returned `ok = true` from the Studio compiler |
| One live Studio player is assigned | STUDIO | PASS | Test player received `PlotId = Plot_01` |
| Actual server capacity is six | STUDIO / place setting | **NOT SET / UNVERIFIED** | `Players.MaxPlayers` read as 60. The current file is not attached to a Roblox place; the actual cap must be set in that place's settings. |
| Physical lobby, plots and six biomes exist in Workspace | STUDIO | SKIP | The current candidate has no map geometry or plot Models in Workspace |
| Six-player Studio test | STUDIO | SKIP | Not run |
| Scale, collision, walk routes and mobile performance | STUDIO/device | SKIP | Cannot test before map import |
| Production DataStore or production place | LIVE | SKIP | No production place, player data or live service was touched |

MOCK success proves the allocator logic against test doubles. It does not prove six real clients, physical plot integration, saved ownership, or the Roblox server cap.

## 4. Map integration blocker

The current Rustudio Edit session was opened from:

`ChopATree_Phase1_LocalDev_P1A5_Schema_v2_Candidate_FINAL3_20261217.rbxl`

It is a local file with no attached Roblox PlaceId. Workspace still contains only the default base Part and SpawnLocation; no lobby, biome geometry or physical plot Models are present.

The `ServerStorage.OriginStack_Parked` folder contains 1,119 children. MeshParts in that folder include temporary `rbxtemp://rustudio/import/...` mesh and texture references. The folder was left parked; it was not moved to Workspace.

The repaired GLB is present in GitHub at 13,973,464 bytes ([open the repaired GLB in the repository](https://github.com/arima-ki/Chop-A-Tree/blob/main/ChopATree-Vault-Claude/ChopATree-Vault/03%20Development/02%20Phase%201%20-%20Core%20Vertical%20Slice/Assets/02%20Repaired%20Map/ChopATreeTest_Map_REPAIRED_launch_6biomes%20(1).glb)), but its binary was not available at a local path accessible to Rustudio during this session. The map was not imported, uploaded or edited. No visual map result is claimed.

Do not substitute the native placeholder builder or create approximate geometry from the GLB coordinates. The audited coordinates are GLB units, not yet confirmed Roblox studs.

## 5. Saved local files

| File | Size | Instances | Purpose |
|---|---:|---:|---|
| `ChopATree_Phase1_LocalDev_P1A5_Schema_v2_Candidate_PRE_SixPlot_20261218.rbxl` | 231,446 bytes | 1,331 | Pre-edit rollback copy |
| `ChopATree_Phase1_LocalDev_SixPlots_LobbySixBiomes_Candidate_20261218.rbxl` | 234,549 bytes | 1,333 | Updated local candidate |

Both files are in Rustudio's imports folder:

`/data/user/0/io.github.rippelz.rustudio/files/imports/`

The exact current `Config`, `PlotService`, `PlotServiceTests` and `Main` source files are also preserved in the GitHub branch at [[README (6 Plot Foundation)]]. The updated candidate is a local save copy, not published or synchronized to a Roblox place.

## 6. Remaining implementation work

1. Make the repaired GLB binary available in a location Rustudio can access on Android.
2. Import it into the isolated local Phase 1 candidate only.
3. Confirm the imported hierarchy has the lobby, exactly six plots and all six biome groups.
4. Verify scale against a Roblox character before using map coordinates as studs.
5. Verify the lobby spawn, plot ground/bounds, walkways, gate and bat-free entrance strip.
6. Check collisions, anchoring, materials, textures and temporary asset references.
7. Measure FPS and memory on the target phone using a repeatable test.
8. Bind each physical plot Model to PlotService and then implement server-side plot-boundary and planting checks.
9. Set the actual server cap to six in the target Roblox place settings, then run a six-client test.

## 7. Deferred by owner

Do not implement or place any of these in the current batch:

- Seed machines.
- Hauling stations.
- Shops.

They remain future work, not cancelled features.

## 8. Production safety

No production place was opened or changed. No live player profile or DataStore key was accessed. Nothing was published. No asset was uploaded to Roblox. No purchase or Robux spend occurred.

**Overall result: PARTIAL.** The local six-slot server allocator is written and tested. The lobby, physical six plots, six-biome map import, actual six-player cap, and mobile map checks remain incomplete.
