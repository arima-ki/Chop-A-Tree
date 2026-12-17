---
title: Independent Phase 1 GLB Comparison Audit
tags:
  - development
  - phase1
  - map
  - asset-audit
created: 2026-12-17
updated: 2026-12-17
status: Binary inspection complete; Studio import and gameplay verification UNVERIFIED
---

# Independent Phase 1 GLB Comparison Audit

## Purpose and scope

This is an independent, read-only comparison of the two GLB files currently stored in the Phase 1 Assets folders. It is separate from Claude #2's integration handoff and does not replace the package-owner record. It does not approve a Roblox import or change the game's design.

Files inspected directly from GitHub `main`:

| File | Bytes | GitHub blob SHA |
|---|---:|---|
| `01 Original Map/ChopATreeTest_Map.glb` | 13,977,136 | `af8403f7df40353a000ebc5bf36d880a82837d2a` |
| `02 Repaired Map/ChopATreeTest_Map_REPAIRED_launch_6biomes (1).glb` | 13,973,464 | `f83b3f84c4a90622eac177e0320d5c02ebb24c91` |

These are GitHub blob identifiers, not SHA-256 checksums.

## Executive findings

- **GLB parsing: PASS.** Both files have a valid `glTF` binary header, glTF version 2, one default scene, and a valid JSON chunk.
- **Embedded dependencies: PASS.** Both files contain one embedded binary buffer, 214 texture objects, and 210 embedded images. No external buffer URI or external image URI was found.
- **Six-biome default scene: PASS structurally.** The repaired default scene has a lobby root, a track root containing biomes 1–6, and a staging root. Biomes 7–10 remain serialized in the file but are not reachable from the default scene.
- **Geometry payload reduction: FAIL.** The complete 10,770,140-byte binary buffer is byte-for-byte identical between the two files. The repaired file is only 3,672 bytes smaller because its JSON chunk is smaller.
- **Duplicate mesh consolidation: PASS structurally.** The repaired JSON removes 33 mesh definitions. Each removed definition was matched to a remaining mesh with identical raw primitive attribute/index bytes, material index, and primitive mode.
- **Eight-plot lobby requirement: FAIL against current design.** The repaired default scene contains six plot groups and six plot markers, while Master Guide v1.1 requires eight fixed plots.
- **Phase 1 equipment placement: FAIL for current package placement.** One seed-machine source model and one hauling-station source model exist in the staging group at `(-400, 0, 300)`; neither is placed at the active plot.
- **Roblox import, asset-ID persistence, scale, collision, mobile performance: UNVERIFIED.** Parsing a GLB is not a Roblox import or Studio playtest.

## Structural comparison

| Metric | Original | Repaired |
|---|---:|---:|
| File bytes | 13,977,136 | 13,973,464 |
| JSON chunk bytes | 3,206,968 | 3,203,296 |
| Embedded BIN bytes | 10,770,140 | 10,770,140 |
| BIN byte differences | — | 0 |
| Nodes in JSON | 16,033 | 16,054 |
| Mesh definitions | 1,288 | 1,255 |
| Mesh primitives | 1,600 | 1,567 |
| Accessors | 5,363 | 5,363 |
| Buffer views | 5,573 | 5,573 |
| Materials | 334 | 334 |
| Textures | 214 | 214 |
| Images | 210 | 210 |

The repaired file adds 21 organizational nodes and reduces the mesh-definition/primitive tables by 33. The binary buffer, accessors, buffer views, materials, textures, and images are unchanged. This is a metadata/hierarchy cleanup, not a reduction in embedded geometry/texture payload.

The 33 removed mesh definitions are exact data duplicates of retained definitions:

- 25 plot parts from Plot 02, 04, 05, 07 and 08 reuse the corresponding Plot 01 definitions.
- Two T1 flower leaf meshes reuse the retained pink-flower leaf mesh.
- Six T4 crystal-cluster components reuse the retained cyan-cluster components.

The deduplication is data-identical at the raw accessor level. It should reduce duplicate mesh definitions on import if the importer respects shared mesh references, but it does not reduce the GLB BIN payload or node-instance count by itself.

## Repaired default-scene contents

The repaired file's default scene has three roots:

| Root | Descendant nodes | Mesh nodes | Indexed triangles* |
|---|---:|---:|---:|
| `Map_Lobby` | 1,238 | 976 | 88,378 |
| `Map_Track_Biomes01to06` | 5,377 | 4,212 | 358,590 |
| `STAGING_Sources_And_Species_NotPlayfield` | 154 | 132 | 22,920 |
| **Default scene total** | **6,769** | **5,320** | **469,888** |

*Triangle values are calculated from glTF index-accessor counts across reachable mesh instances. They are not Roblox rendering statistics, a frame-rate benchmark, or proof of collision/physics cost.

The six biome groups inside the track root are:

| Biome | Descendant nodes | Mesh nodes | Indexed triangles* |
|---|---:|---:|---:|
| 01 Mossroot Glade | 948 | 724 | 64,274 |
| 02 Emberleaf Woods | 1,568 | 1,260 | 77,468 |
| 03 Sunscar Dunes | 607 | 422 | 37,568 |
| 04 Glimmervault | 632 | 504 | 23,868 |
| 05 Moonwhisper Grove | 923 | 759 | 111,522 |
| 06 Seraph Haven | 673 | 521 | 36,544 |

The four later biome groups (07–10) and `_Templates_AtOrigin_NotInScene_Redundant` are present in the GLB node array but are not reachable from the default scene. They remain in the serialized JSON/buffer, so the file itself is not a physically pruned six-biome package.

The staging group is reachable from the default scene. Its name says `NotPlayfield`, but the group is still a default-scene root. It contains the source seed machine, hauling station, tree/prop examples and axe source. It should not be assumed to be excluded automatically by a Roblox importer.

## Map and anchor observations

All coordinates below are source GLTF coordinates/units. Conversion to Roblox studs, player scale, pivots, collision and walkability have not been verified.

| Item | Repaired GLB evidence |
|---|---|
| Player spawn | `SpawnPoint` at `(178, 1, 282)` |
| Track gate marker | `Marker_TrackGate` at `(178, 0.5, 22)` |
| Bat-free entrance strip | `EntranceStrip_BatFree`; geometry bounds `(48, -48, 0)` to `(308, 0, 24)` |
| Plot groups | Six active roots: `Plot_01` to `Plot_06` |
| Plot markers | Six active markers: `Marker_Plot_01` to `Marker_Plot_06` |
| Mossroot spawn markers | 21 source nodes: 3 fields × 7 positions, under `Biome_01_MossrootGlade` |
| Seed machine source | One `SRC_SeedMachine` under staging, world position `(-400, 0, 300)` |
| Hauling station source | One `SRC_HaulingStation` under staging, world position `(-400, 0, 300)` |
| Track end set | Group `Track_EndSet_MovedToEndOfBiome06` has translation `(0, 0, 960)` and contains `T6_CathedralFacade_P`, `T6_TreeOfLife_Display`, and `Track_EndWall` |

The track end-set translation moves those end assets 960 GLTF units toward the lobby relative to the ten-biome source layout. The resulting wall geometry bounds are approximately `(-72, -48, -1448)` to `(428, 96, -1440)`, near the end of Tier 6 spawn rows. This is geometrically coherent for a six-biome track. However, Master Guide v1.1 says the only recorded map change is removal of the Sell Stand; the +960 change is not separately recorded as an approved decision. Keep it as **approval UNVERIFIED** until the package owner/owner records the rationale or decision.

Only one existing node's own local transform changed in the direct node comparison: `LMT_GroundFill` receives `(0, -0.05, 0)`. The track-end relocation is performed by the new parent group transform, not by changing the end-wall node's local translation.

## Reference-image comparison

Four files exist in `03 Map References` and were visually inspected:

- `image-3.png`: perspective view of the lobby, plots, gateway and raised multi-biome track. It visibly shows six plot beds (three on each side) and four coloured shop/stall structures.
- `image-4.png`: top-down map view. It shows eight plot beds (four on each side) and the long central track.
- `fcf3d0c1b071c616f07e7be9a9c53e25.jpg`: earlier fenced-lobby layout with six plot beds (three on each side).
- `Zrzut_ekranu_2026-11-11_163615.png`: a separate raised, tree-lined green corridor/track view; it does not resolve the lobby plot-count disagreement.

The images and GLB are not fully consistent: the perspective screenshot and earlier fenced layout show six plots, the top-down image shows eight, and the repaired GLB has six active plot groups/markers. Master Guide v1.1 currently requires eight. Do not silently treat six as the approved final lobby count.

No dedicated named shop/kiosk group appears in the repaired lobby hierarchy. The perspective reference image visibly includes four stalls, but their presence/identity was not independently reconciled to named GLB nodes. This is a reference-to-asset traceability gap, not proof that every visible shop mesh is absent.

## Design and Phase 1 contract check

Master Guide v1.1 currently requires:

- Eight fixed plots, four on each side.
- One hauling station and one seed machine at each plot/base.
- Four shops (Axe, Run Multiplier, Equipment, Robux Shop).
- A bat-free lobby and a pale bat-free strip before the track.
- Six biomes in order: Mossroot, Emberleaf, Sunscar, Glimmervault, Moonwhisper, Seraph.

The Phase 1 Implementation Plan deliberately narrows the first playable slice to one plot, one functional biome (Mossroot Glade), the lobby entry, one seed machine, one hauling station, the bat-free strip and a working route through the lobby gate. It does not call for integrating all six biome gameplay systems in Phase 1.

Accordingly, the repaired GLB is a useful six-biome visual candidate, but it is not yet a ready Phase 1 import package. The minimum Phase 1 export/sample should contain only the lobby slice and Mossroot Glade plus the selected plot/equipment and the necessary gate/track segment. Exclude or separately stage the other biomes, source prototypes, and unused templates. Preserve the full original and repaired GLBs unchanged.

## Acceptance matrix

| Check | Status | Evidence / limitation |
|---|---|---|
| Both GLBs parse as glTF 2.0 | PASS | Headers, chunk sizes and JSON parse validated |
| Embedded textures; no external URI dependency | PASS | 214 textures, 210 images; no external image/buffer URIs |
| Repaired default scene limits track to six biome groups | PASS | Six biome roots are children of track root; 07–10 are outside default scene |
| Duplicate mesh-definition consolidation is data-identical | PASS | 33 removed definitions match retained primitive accessor bytes/material/mode |
| Embedded geometry payload materially reduced | FAIL | BIN buffer is identical; file shrinks only 3,672 bytes |
| Eight required active plots | FAIL | Six plot roots and six markers in repaired default scene |
| Seed machine and hauling station placed at active plot | FAIL | One source of each in staging at `(-400, 0, 300)` |
| Four named shop groups traceable in GLB | PARTIAL | Four stalls visible in perspective reference; no dedicated named kiosk/shop group found |
| End-set +960 relocation is approved | UNVERIFIED | Geometrically aligns to end of Tier 6; approval not recorded in Master Guide |
| Roblox importer uses only the GLB default scene | UNVERIFIED | No import executed |
| Permanent Roblox mesh/texture asset IDs | UNVERIFIED | No asset upload/readback performed |
| Rustudio Android workflow | UNVERIFIED | Rustudio browser tab was disconnected/backgrounded during attempted session inspection |
| Player scale, collision, walk route, streaming | UNVERIFIED | Requires isolated Studio import and playtest |
| Infinix Smart 9 30 FPS target | UNVERIFIED | No imported-map performance capture or device playtest |

## Recommended next gate

1. Preserve both GLBs as source assets; do not overwrite either.
2. Resolve the six-versus-eight plot discrepancy against the approved Master Guide and have the package owner record the canonical final map/reference.
3. Record/approve or reject the +960 end-set move; do not infer approval from geometric plausibility alone.
4. Have the package owner provide a Phase 1-only lobby + Mossroot sample, with one plot and one correctly placed source-derived seed machine/hauling station. Keep the full six-biome candidate parked.
5. Before importing, verify the Android/Rustudio transfer route. Import only into a separately designated Phase 1 candidate place, not `ChopATree_Phase0_Test` and not the production place.
6. After import, inspect the actual instance count, MeshPart/TextureID references, `rbxtemp://` references, collision, anchors, and player route; then profile on the Infinix Smart 9. Do not treat GLB triangle counts as an FPS verdict.

## Work performed and boundaries

- Fetched both binary files from GitHub and parsed the GLB container and JSON.
- Compared the complete embedded BIN chunks, mesh definitions, primitives, accessor bytes, materials, images, nodes, default-scene reachability and selected node transforms/bounds.
- Retrieved and visually inspected all four map-reference images.
- Cross-checked the findings against Master Guide v1.1, the Phase 1 Implementation Plan and the existing GLB handoff.
- No GLB was edited. No Roblox asset was uploaded. No place was opened, edited, saved or published. No source file, package or manifest was deleted.
- Rustudio inspection could not proceed because its browser tab reported disconnected/backgrounded. The existing unresolved unsaved deletion in the Phase 0 test session remains a separate stop condition.

This audit is an independent evidence record. Claude #2 retains ownership of the integration handoff and coordination; Claude #3 retains ownership of the actual GLB package.