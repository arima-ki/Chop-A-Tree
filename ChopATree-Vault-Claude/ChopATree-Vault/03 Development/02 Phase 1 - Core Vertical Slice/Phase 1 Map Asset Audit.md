# Phase 1 Map Asset Audit

> [!history] Historical preliminary audit snapshot — 2026-12-17
> This report records the preliminary findings at its audit date. The later [[04 Reports/Phase 1 GLB Independent Structural Audit 2026-12-17]] independently parsed and compared the committed GLBs, and the repository now contains `asset_file_inventory.csv` plus `repaired_glb_anchor_inventory.csv` under `Assets/04 Manifests`. Therefore the old §2 statement that no manifest files were present is historical, not the current repository inventory. The later structural audit still does **not** certify Roblox/Rustudio import, scale in studs, collisions, gameplay placement or mobile performance. The old eight-plot Game Identity description is also superseded by the current owner-approved six-plot scope. Use the current [[Design/Modeler Handoff/README]] for the consolidated modeler-facing status.

> [!danger] HISTORICAL — SUPERSEDED BY OWNER DECISION D71 (2026-12-28)
> This record documents the former GLB-first map direction only. The original and repaired map GLBs have been rejected and removed from the current repository tree. Do not use any geometry, dimensions, coordinates, transforms, node names, hierarchy, markers or anchors in this record as current map instructions. The official direction is a completely new map from a clean Blender scene under Modeler Handoff v1.7; the neutral blockout requires owner approval before detailed modelling. This file is retained only as historical evidence.

**Audit date:** 2026-12-17  
**Repository:** `arima-ki/Chop-A-Tree`  
**Branch:** `main`  
**Audit type:** Independent preliminary asset and integration-readiness review  
**Status:** **NOT READY — PARTIAL / UNVERIFIED ITEMS REMAIN**

> This document records only evidence available from repository inspection and previously supplied technical reports. It is not a certification that the map imports correctly or performs acceptably in Roblox. The GLB binary comparison and visual review were not completed to a level that supports full approval.

## 1. Scope and evidence standard

Reviewed:
- Uploaded original and repaired GLB repository entries and reported byte sizes.
- Four uploaded map-reference image entries.
- Existing Phase 1 handoff, implementation-plan, Game Bible, Approved Decisions, asset-pipeline and kickoff-audit context previously reviewed in this project.
- Technical feasibility findings supplied by Claude #1 and package/anchor claims supplied by Claude #3, clearly distinguished from independent verification.

Evidence labels:
- **PASS:** directly verified against the available source.
- **PARTIAL:** some evidence exists, but the acceptance condition is not fully demonstrated.
- **FAIL:** current evidence conflicts with an explicit requirement or the proposed state is inadequate.
- **UNVERIFIED:** evidence is absent or was not independently checked.

## 2. Repository asset inventory

Assets root:

`03 Development/02 Phase 1 - Core Vertical Slice/Assets/`

| Folder | Uploaded content | Finding |
|---|---|---|
| `01 Original Map` | `ChopATreeTest_Map.glb` — 13,977,136 bytes | PASS — repository entry and size observed |
| `02 Repaired Map` | `ChopATreeTest_Map_REPAIRED_launch_6biomes (1).glb` — 13,973,464 bytes | PASS — repository entry and size observed |
| `03 Map References` | Four image files (one JPG, three PNGs) | PASS — repository entries observed; visual interpretation remains partial |
| `04 Manifests` | No manifest files; only placeholder | FAIL — required traceability evidence is not present in this folder |

The repaired file's `(1)` suffix is retained as uploaded. Do not rename or overwrite it until the package owner confirms the canonical filename and hash.

## 3. Original GLB — technical review

Claude #1 supplied a technical report stating:
- File size: 13,977,136 bytes.
- 1,288 unique meshes and 12,894 mesh nodes.
- Approximately 1.02 million triangles in aggregate.
- Largest individual mesh: 3,596 triangles.
- 214 glTF texture objects and 210 embedded PNG images.
- 334 materials.
- Ten biome groups (T1–T10), while the launch scope is six.

These are **owner-supplied technical findings, not independently reproduced measurements in this audit**.

| Check | Result | Notes |
|---|---|---|
| Original file exists in repository | PASS | Path and byte size verified |
| File size below 20 MB | PASS | Conditional only; this does not establish successful Roblox/Rustudio import |
| Per-mesh 20,000-triangle limit | PARTIAL | Reported largest mesh is below limit; source report not independently reproduced |
| Aggregate geometry / instance load | PARTIAL | High aggregate mesh-node count is a material risk; no device benchmark proves a frame-rate failure |
| Embedded textures / external references | PARTIAL | Report says images are embedded; full independent package validation remains outstanding |
| World scale / studs conversion | UNVERIFIED | Reported bounds are not a verified Roblox-stud scale |
| Android/Rustudio transfer and import | UNVERIFIED | No successful import evidence |

## 4. Repaired GLB — review

The repaired GLB exists in the repository and is 3,672 bytes smaller than the original.

**A small file-size difference does not prove geometry correctness, six-biome selection, transform preservation, or optimization.** The full original-to-repaired comparison is still incomplete. In particular, this audit does not certify:
- that only intended launch content is included;
- that later-biome content is excluded from the playable scene rather than merely moved into staging/orphan nodes;
- that all transforms, mesh references, material assignments and texture references are preserved;
- that duplicated or redundant geometry was removed safely;
- that all expected landmarks and playable routes remain intact.

Claude #1 previously reported it did not inspect the repaired GLB. The package-side report from Claude #3 is useful evidence but is not a substitute for an independently reproducible comparison.

**Finding: UNVERIFIED — do not approve the repaired GLB for Studio integration yet.**

## 5. Reference images

Four files are present in `03 Map References`:
- `Zrzut_ekranu_2026-11-11_163615.png`
- `fcf3d0c1b071c616f07e7be9a9c53e25.jpg`
- `image-3.png`
- `image-4.png`

The project’s existing Game Identity documentation describes the intended map as a fenced, checkered-grass lobby island with eight plots arranged in two rows of four, base stations and shop stalls around the edges, a central stump/planter, a front CHOP A TREE sign, and a TO THE WOODS gateway leading to a separate raised woodland route.

The images are project references, not proof that the uploaded GLB matches every design requirement. A complete annotated image-by-image landmark review remains outstanding. Do not substitute generated concept imagery for the owner’s actual map references.

**Finding: PARTIAL.**

## 6. Required landmark / anchor review

The project design and prior Phase 1 review identify these checks:

| Landmark | Current finding | Evidence gap / required action |
|---|---|---|
| Lobby safe zone | PARTIAL | Verify actual fence and safe-zone geometry; confirm bat-free behavior boundary |
| Entrance strip | PARTIAL | Verify pale bat-free strip in front of TO THE WOODS arch, dimensions and collision |
| Six launch biome boundaries | UNVERIFIED | Verify six intended launch biomes, order, boundaries and playable route |
| Plot_01 | PARTIAL | Verify one complete plot, exact bounds and plantable area against map geometry |
| Track boundary | FAIL for proposed +960 end-wall move | No approved decision or geometric validation supports this move; preserve source boundary pending evidence |
| Mossroot Glade spawn region | PARTIAL | Bounds alone do not establish valid tree-spawn markers/volume |
| Delivery zone | PARTIAL | Lobby destination concept is supported; exact delivery boundary must be verified |
| Hauling station | FAIL for claimed placement | Package report says template at origin and no confirmed placed copy; verify actual placement |
| Seed machine | FAIL for claimed placement | Package report says template at origin and no confirmed placed copy; verify actual placement |

The FAIL findings concern the currently claimed/available placement evidence, not proof that no such objects exist in any unreviewed asset.

## 7. Manifest and asset identity

Previously supplied Claude #3 package report states:
- `source_asset_manifest.csv` lists 860 meshes and 153 textures.
- No permanent Roblox asset IDs are recorded.
- `world_anchors.json` contains nine anchors.
- The reported mesh count differs from Claude #1's reported reconstructed launch-six count (893 unique meshes / 851 after identical-geometry merging). The difference is unresolved.

The manifest files are not currently present in the repository's `04 Manifests` folder.

| Requirement | Result |
|---|---|
| Source-to-output asset traceability | PARTIAL |
| Mesh-count reconciliation | UNVERIFIED |
| Permanent Roblox mesh/texture IDs | FAIL — none evidenced in supplied manifest report |
| Nine anchor records independently checked against GLB | UNVERIFIED |
| Repaired GLB manifest matches actual binary | UNVERIFIED |

Do not invent asset IDs or infer that a mesh has been uploaded because it appears in a CSV.

## 8. Roblox import and mobile performance

- Individual mesh triangle counts reportedly fit the stated per-mesh limit, but this does not establish safe aggregate scene complexity.
- Original GLB size is below 20 MB, but successful upload/import through Rustudio on Android has not been demonstrated.
- Permanent per-mesh and texture IDs are not evidenced.
- No successful round-trip reload test is recorded for this asset package.
- No representative-device benchmark establishes frame time, memory use, streaming behavior, collision quality, or touch navigation.

**Result: UNVERIFIED.** No claim of 30 FPS failure or success is justified without measurement.

## 9. Integration gates

Do not integrate the repaired map into a live place until all applicable checks pass:

1. **Package integrity:** validate both GLB headers/chunks, embedded buffer lengths, image references and hashes.
2. **Original-to-repaired diff:** report node/mesh/material/image counts, hierarchy changes, transforms, mesh assignment changes, geometry buffer changes and removed/added content.
3. **Six-biome scope:** identify the exact six launch biome roots and prove later content is excluded from the active scene or clearly segregated as non-playable staging.
4. **Landmark verification:** map the lobby, eight plots, entrance strip, Mossroot spawn region, delivery route and track boundary to actual geometry.
5. **Anchor reconciliation:** compare every world anchor with source geometry; label each source-derived, proposed, assumed or missing.
6. **Manifest reconciliation:** resolve 860 vs. 893/851 mesh-count discrepancy and create source-to-permanent-ID traceability.
7. **Import proof:** demonstrate Android/Rustudio-compatible import in a designated isolated Phase 1 candidate; verify stable reload and absence of temporary references.
8. **Gameplay and performance:** test collision, scale, touch navigation, streaming and performance on the target mobile device.

## 10. Place-safety and governance

The currently open Rustudio Phase 0 test session was previously observed with an unexplained unsaved deletion. Do not save, publish or undo that session blindly. The Phase 1 implementation plan also says Phase 1 must not be implemented in the Phase 0 test place. These constraints must be reconciled by designating a separate Phase 1 isolated candidate before Studio integration.

The production place remains out of scope and must remain untouched.

## 11. Final recommendation

**Overall: NOT READY FOR INTEGRATION.**

- Repository asset presence: **PASS**.
- Original map technical feasibility: **PARTIAL** (based partly on a supplied report).
- Repaired map correctness: **UNVERIFIED**.
- Six-biome selection: **UNVERIFIED**.
- Landmark/anchor placement: **PARTIAL / FAIL items listed above**.
- Manifest and permanent IDs: **FAIL / UNVERIFIED**.
- Rustudio import and mobile performance: **UNVERIFIED**.

**Recommended next action:** complete a reproducible, low-payload GLB structural diff and reconcile the source manifest and anchor file with the repaired binary. Only then select a small representative import sample for the approved isolated Phase 1 place. Do not import the full map or alter the production place at this stage.

## 12. Audit limitations

This is a preliminary audit record, not a completed visual, geometric, import or performance certification. No Roblox Studio edits, imports, saves, publishes, purchases or Robux spending were performed as part of this audit.
