# Phase 1 GLB Independent Structural Audit — 2026-12-17

## Scope and method

ChatGPT independently fetched and parsed both committed GLB files from the repository's `main` branch. This is a file-structure audit only. It does not claim Roblox Studio import, visual fidelity after import, collision correctness, scale validation, mobile performance, or gameplay acceptance.

Reference-image folder was also reviewed. It contains four files:
- `Zrzut_ekranu_2026-11-11_163615.png`
- `fcf3d0c1b071c616f07e7be9a9c53e25.jpg`
- `image-3.png`
- `image-4.png`

The images are treated as owner-provided visual references, not as proof of GLB geometry or Studio state.

## Repository inputs

| Role | File | Bytes | Git blob SHA |
|---|---|---:|---|
| Original source | `01 Original Map/ChopATreeTest_Map.glb` | 13,977,136 | `af8403f7df40353a000ebc5bf36d880a82837d2a` |
| Repaired candidate | `02 Repaired Map/ChopATreeTest_Map_REPAIRED_launch_6biomes (1).glb` | 13,973,464 | `f83b3f84c4a90622eac177e0320d5c02ebb24c91` |

The repaired filename's `(1)` suffix is retained. No rename was made.

## Structural comparison

| Metric | Original | Repaired candidate |
|---|---:|---:|
| glTF version | 2.0 | 2.0 |
| Nodes | 16,033 | 16,054 |
| Scene-reachable nodes | 16,033 | 6,769 |
| Scene-reachable mesh nodes | 12,894 | 5,320 |
| Mesh definitions | 1,288 | 1,255 |
| Materials | 334 | 334 |
| Textures | 214 | 214 |
| Embedded images | 210 | 210 |
| Scene triangle estimate | 1,018,432 | 469,888 |
| Unreachable/orphan nodes | 0 | 9,285 |
| Unreachable/orphan mesh nodes | 0 | 7,574 |

Triangle estimate is derived from glTF index accessor counts for mesh instances reachable from the default scene. It is a structural estimate, not a Roblox-rendered triangle counter or a performance benchmark.

### Geometry payload preservation

The GLB binary chunk was byte-for-byte identical between the two files. Material, texture, image, accessor, buffer-view and buffer JSON definitions also compare equal. This indicates the repaired candidate did not rewrite the embedded geometry payload; it changes the scene/node organization and mesh references/definitions around that payload.

The repaired candidate has 33 fewer mesh definitions and 21 additional named grouping nodes. Do not interpret that as proof that every visible object is identical in Studio; importer behavior remains untested.

### Six-biome launch scoping

The repaired default scene has three top-level roots:
- `Map_Lobby`
- `Map_Track_Biomes01to06`
- `STAGING_Sources_And_Species_NotPlayfield`

The repaired file includes named biome groups 01–10. The six launch biome groups are under the track root. Biome 07–10 groups are retained as staging/orphaned content rather than being reachable from the default scene. This is consistent with a six-biome launch scene while preserving later-biome source content in the file.

The repaired file also contains an explicitly named `_Templates_AtOrigin_NotInScene_Redundant` orphan group. This must not be imported into the live playfield as though it were placed gameplay geometry.

## Findings

- Original GLB parses as glTF 2.0: **PASS**.
- Repaired GLB parses as glTF 2.0: **PASS**.
- Repaired default scene is scoped to lobby + biome groups 01–06: **PASS (structural)**.
- Later biome groups 07–10 are retained outside the default scene: **PASS (structural)**.
- Embedded binary geometry chunk preserved byte-for-byte: **PASS**.
- Material/texture/image/accessor/buffer definitions preserved: **PASS**.
- Scene mesh-node count reduced from 12,894 to 5,320: **PASS (structural reduction)**.
- Scene triangle estimate reduced from 1,018,432 to 469,888: **PASS (structural reduction)**.
- Visual fidelity after Roblox import: **UNVERIFIED**.
- Correct Roblox stud scale, collision, anchoring and walkability: **UNVERIFIED**.
- Permanent Roblox asset IDs / import fidelity: **UNVERIFIED**.
- Android/Rustudio import workflow: **UNVERIFIED**.
- Mobile FPS, memory and streaming behavior: **UNVERIFIED**.

## Recommendation

Use the repaired GLB as the **preferred Phase 1 import candidate**, not as an approved production asset. Keep the original GLB unchanged as the immutable source. Do not import the entire candidate into the Phase 0 test place or the main production place.

Next technical gate:
1. Confirm a dedicated Phase 1 isolated place is designated; current Rustudio Phase 0 test place is not automatically approved for Phase 1 implementation.
2. Import a small representative sample in that approved isolated place, starting with lobby entry + one plot + entrance strip + first biome lane.
3. Verify returned asset IDs, visual/material fidelity, scale, collision and anchor alignment.
4. Measure mobile performance on the target Android device before expanding the import.
5. Create/complete the source-to-Roblox asset manifest only after permanent IDs actually exist. Never invent IDs.

## Evidence boundary

This report establishes GLB structure and default-scene organization from the committed binary files. It does not establish that the model has been imported into Roblox, that any asset ID is permanent, or that Phase 1 map acceptance criteria have passed.
