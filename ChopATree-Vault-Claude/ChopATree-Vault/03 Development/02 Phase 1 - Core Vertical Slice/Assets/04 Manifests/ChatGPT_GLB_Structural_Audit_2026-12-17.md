# ChatGPT GLB Structural Audit — 2026-12-17

**Scope:** Independent, read-only structural inspection of the two GLB files currently stored in the Phase 1 Assets folders. This is an asset-file audit, not a Roblox Studio import test, visual-fidelity approval, or performance benchmark.

## Source files

| Role | Repository path | Git blob SHA | File size |
|---|---|---|---:|
| Original source | `01 Original Map/ChopATreeTest_Map.glb` | `af8403f7df40353a000ebc5bf36d880a82837d2a` | 13,977,136 bytes |
| Repaired candidate | `02 Repaired Map/ChopATreeTest_Map_REPAIRED_launch_6biomes (1).glb` | `f83b3f84c4a90622eac177e0320d5c02ebb24c91` | 13,973,464 bytes |

The repaired filename includes a duplicate-download suffix `(1)`. This audit does not rename it.

## GLB container and structural results

| Check | Original | Repaired candidate |
|---|---:|---:|
| GLB magic | `glTF` | `glTF` |
| GLB version | 2 | 2 |
| Declared container length matches actual byte length | PASS | PASS |
| JSON chunk | 3,206,968 bytes | 3,203,296 bytes |
| Embedded BIN chunk | 10,770,140 bytes | 10,770,140 bytes |
| Total glTF nodes | 16,033 | 16,054 |
| Nodes reachable from the default scene | 16,033 | 6,769 |
| Reachable mesh nodes | 12,894 | 5,320 |
| Mesh definitions | 1,288 | 1,255 |
| Primitive definitions | 1,600 | 1,567 |
| Materials | 334 | 334 |
| Textures | 214 | 214 |
| Images | 210 | 210 |
| Accessors | 5,363 | 5,363 |
| Buffer views | 5,573 | 5,573 |

### Interpretation

1. Both files are structurally valid GLB 2 containers at the header/chunk level. This does not guarantee that every importer will accept them.
2. The repaired candidate has 9,264 fewer nodes reachable from its default scene than the original (16,033 versus 6,769), and 7,574 fewer reachable mesh nodes (12,894 versus 5,320). That is a substantial scene-graph reduction.
3. The repaired candidate still contains 16,054 total node records. Therefore, it has not simply deleted all non-launch content from the file. The distinction between scene-reachable content and retained staging/source nodes matters to importers and asset-processing tools.
4. The repaired candidate retains the same counts of materials, textures, images, accessors, and buffer views as the original. This is consistent with retaining shared source geometry/material payload data while changing the scene graph, but counts alone do not prove byte-for-byte identity or unchanged appearance.
5. The mesh and primitive definition counts are lower in the repaired candidate. The exact mapping of every removed/retained mesh to the six launch biomes still requires a complete mesh-reference and geometry comparison.

## Preliminary decision

**Repaired candidate: PARTIAL — suitable for continued technical validation, NOT approved for Studio integration yet.**

Reasons:
- The default-scene reduction is meaningful and supports the stated launch-scope optimization direction.
- The file still retains a large total node inventory and a staging/source collection. Confirm that the target Roblox import path imports only intended default-scene content and does not materialize unwanted staging nodes.
- No direct Roblox Studio/Rustudio import has been performed as part of this audit.
- No visual side-by-side review of all source and repaired geometry, transforms, materials, texture assignments, collision behavior, or scale has been completed.
- No Android transfer/import test, permanent Roblox asset-ID verification, or mobile performance benchmark has been completed.

## Required next gates

1. **Manifest reconciliation:** Claude #3 (package owner) must provide or verify the source asset manifest, world anchors, and repaired-map package manifest against this exact repaired filename and Git blob SHA. Resolve the reported 860-versus-893 mesh discrepancy; do not silently choose one count.
2. **Scene-graph verification:** Confirm that only the intended six launch biomes plus lobby, entrance strip, plots, track, and required markers are reachable in the default scene. Explicitly document what remains in staging/source nodes and whether the importer will include it.
3. **Geometry/material comparison:** Compare transforms, mesh/accessor references, material assignments, image/texture references, and bounds. Record all intentional changes and any unexplained differences.
4. **Anchor verification:** Verify the nine required anchors against actual map geometry. Label each source-derived, proposed, assumed, or missing. Do not treat placeholder templates at origin as placed gameplay stations.
5. **Import gate:** Only after the above checks, test a representative small zone in the approved isolated Phase 1 candidate place. Do not use the Phase 0 test place for Phase 1 implementation unless the project plan is formally reconciled. Keep the production place untouched.
6. **Runtime gate:** Confirm returned asset IDs, persistence after reload, no temporary asset references, collision/walkability, and mobile performance on the target device.

## Explicit non-claims

- This audit does not claim the repaired map visually matches the original.
- It does not claim the six-biome scene is fully correct or complete.
- It does not claim the map imports successfully into Roblox.
- It does not claim 30 FPS or any other performance target.
- It does not authorize saving, publishing, or modifying any Roblox place.

**Evidence level:** Direct structural inspection of repository-hosted GLB bytes and parsed glTF JSON. Roblox runtime evidence: UNVERIFIED.
