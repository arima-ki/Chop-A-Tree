---
title: Phase 1 Map GLB Integration Handoff
tags:
  - development
  - phase1
  - map
  - assets
  - handoff
created: 2026-12-17
updated: 2026-12-17
status: PARTIAL — package reported by Claude #3; source files not independently inspected
---

# Phase 1 Map GLB Integration Handoff

## Purpose

Record the corrected Phase 1 map integration direction and the first package report from Claude #3. This note preserves the distinction between the owner's existing 3D source map, a repaired GLB, and a native placeholder layout. It is a handoff/evidence record, not approval to import, save, publish, or modify a Roblox place.

## Source-of-truth correction

The owner confirms that the existing map model is already available:

- Original source: `ChopATreeTest_Map.glb`
- Repaired variant reported by Claude #3: `ChopATreeTest_Map_REPAIRED_launch_6biomes.glb`

**The existing 3D map is the visual source of truth. Do not reconstruct or replace its geometry with the 44-part native placeholder builder.** The original GLB must remain preserved. The repaired GLB must be compared against the original, and its changes must be explained rather than silently treated as authoritative.

The owner has not supplied either GLB binary to this ChatGPT session as of this note. Therefore ChatGPT has not independently inspected the GLB geometry, node hierarchy, transforms, embedded/external textures, or repaired-file differences. Claude #3's package report below is attributed to Claude #3, not independently verified here.

## Claude #3 package report (owner-pasted response, 2026-12-17)

Claude #3 reported:

- A native builder `build_native_map.luau` generated 44 anchored parts in an unparented/detached Studio folder in memory.
- Reported memory-run result: 44 parts, 8 zones, 8 plots, no duplicate names, and a second build refused. The place was reportedly untouched.
- `ChopATree_Phase1_NativeMap.rbxmx` contains the same 44 parts. It is valid XML according to Claude #3, but Studio did not load it; model import and tag/attribute encoding remain UNVERIFIED.
- `world_anchors.json` contains 9 anchors.
- `source_asset_manifest.csv` lists 860 meshes and 153 textures with hashes; no permanent Roblox asset IDs exist in that manifest according to the report.
- `RBXTEMP_REPORT.md` and `scan_content_refs.luau` cover a scan performed only on the isolated test place.
- The main experience was not opened for this scan; its current `rbxtemp://` state remains UNKNOWN.

### Reported anchor findings

| Anchor | Claude #3 report | Evidence status |
|---|---|---|
| Lobby safe zone | Derived from `Lobby_Ground` | Reported source-derived; not independently checked |
| Entrance strip | Bat-free rule assumed from design documentation | PARTIAL |
| Biome boundaries | Derived from source | Reported source-derived; not independently checked |
| Plot_01 boundary | Derived from source | Reported source-derived; not independently checked |
| Track boundary | End wall moved by +960 | PARTIAL; movement is an assumption requiring geometry review |
| Mossroot spawn region | Bounds only; no source tree-spawn markers | PARTIAL |
| Delivery zone | Proposed equal to lobby zone | PROPOSED; not an approved placement decision |
| Hauling station | One template at origin; no placed copy | MISSING PLACEMENT |
| Seed machine | One template at origin; no placed copy | MISSING PLACEMENT |

The report also says that 8 seed machines, 8 hauling stations, 4 shops and a spawn sign are not placed; plots 07–08 have footprints only. These are package-report claims and require source-file inspection.

### Reported verification limits

- The 44-part builder was reportedly executed in memory only. This is not a place import, integration, save, publish, or gameplay test.
- The `.rbxmx` was not loaded in Studio.
- No visual meshes or textures have permanent uploaded asset IDs.
- The test-place scan found zero `rbxtemp://` references, but the test place reportedly contains no map meshes. This does not establish the main experience is clean.
- Scale, 2-stud floor steps, walking, jumping, streaming, and phone performance were not playtested.
- Rustudio Android file transfer/import constraints remain unresolved.

## Correct integration direction

1. Preserve `ChopATreeTest_Map.glb` as the original source.
2. Compare the original and repaired GLBs. Document every geometry, hierarchy, transform, material and texture change.
3. Use the existing 3D map as the visual map. Do not substitute the 44-part native layout.
4. Retain the 44-part builder only as an optional, separate placeholder/anchor/collision layer if a demonstrated integration need exists. It must not overlap or replace the visual map by default.
5. Derive anchor positions from the actual map geometry wherever possible. Label source-derived, proposed, assumed, and missing anchors separately.
6. Identify all temporary references and produce a source-to-permanent-asset-ID manifest. Never invent IDs or claim uploads succeeded without readback.
7. Demonstrate an import workflow that is actually usable through Rustudio on Android. A desktop-only workflow is not an acceptable completion for this owner.
8. Use the isolated test place for any future import/integration test. Keep the main experience untouched.

## Next deliverables from Claude #3

- Original-versus-repaired GLB comparison with exact file hashes and a clear explanation of which file is the approved visual source.
- Inventory of nodes/meshes/materials/textures and whether assets are embedded or external.
- Android/Rustudio-compatible import procedure, tested only in the isolated test place and reported with exact evidence. If not possible, explain the precise blocker and a practical owner-side transfer path.
- Updated world-anchor manifest with coordinates, coordinate system, source node, confidence/status, and evidence for all required anchors.
- Asset manifest with source node/path, asset type, current reference, permanent Roblox asset ID (blank until verified), upload status, and verification method.
- Separate report of all `rbxtemp://` references found in the original source, repaired source, isolated test place, and main experience. Do not open or modify the main place without a separate explicit read-only inspection scope.
- Clear PASS / FAIL / PARTIAL / UNVERIFIED statuses. No import, playtest, or publish claim without execution evidence.

## Follow-up assignments for the other Claude accounts

These are independent review tasks. Claude #1 and Claude #2 must not edit Claude #3's package, the Roblox place, or the same files. Return findings as separate review notes or messages; do not change the package.

### Claude #1 — import and asset-pipeline feasibility review

Review the proposed GLB-to-Roblox path for practical feasibility on Rustudio Android. Focus on:
- whether the original/repaired GLB can be imported through the owner's actual mobile workflow;
- mesh/texture upload constraints and permanent asset-ID requirements;
- whether the 860 mesh / 153 texture manifest represents unique source assets or repeated instances;
- how to preserve source-to-asset traceability and avoid re-uploading duplicates;
- exact limitations, required owner actions, and a minimally risky import sequence.

Do not invent capabilities, asset IDs, or success evidence. Do not modify Studio or GitHub files. Return a concise technical review with PASS / FAIL / PARTIAL / UNVERIFIED per item.

### Claude #2 — design, geometry and anchor QA review

Independently review the reported 9 anchors against the current Nugget Concept Master Guide v1.1, approved Decisions, and the available owner map references. Focus on:
- whether the reported anchors satisfy the approved gameplay/world contracts;
- which anchor placements are actually supported by source evidence;
- whether the +960 end-wall move, lobby-as-delivery-zone, and origin station/machine templates are unsupported assumptions;
- missing placement requirements for plots, shops, hauling stations, seed machines and spawn sign;
- which coordinates must be confirmed from the actual GLB rather than inferred from documentation.

Do not redesign or reconstruct the map. Do not edit Claude #3's files or any Roblox place. Return a review with evidence citations/paths and PASS / FAIL / PARTIAL / UNVERIFIED per anchor.

### Claude #3 — package owner

Continue the corrected GLB-first package work. Keep the original model intact, compare it with the repaired variant, and do not integrate the 44-part builder as the visual map. Incorporate independent review findings only after resolving disagreements against source evidence; record unresolved conflicts rather than silently choosing.

## Current decision and gate

**Decision:** GLB-first integration. The original map model, not the native placeholder builder, is the visual source of truth.

**Not approved by this note:** changing the original GLB, uploading assets, importing into either Roblox place, editing/publishing the main experience, or treating proposed anchor coordinates as approved.

**Current status:** PARTIAL. Claude #3 reports a package and an in-memory builder test, but the package files and GLB binaries have not been independently inspected in this session. The main-place temporary-reference scan, actual GLB import, persistent asset upload, world-scale verification, and playtesting remain UNVERIFIED or UNKNOWN.

## Evidence and provenance

- Claude #3 package description and README were pasted by the owner into ChatGPT on 2026-12-17.
- Reported source model names: `ChopATreeTest_Map.glb` and `ChopATreeTest_Map_REPAIRED_launch_6biomes.glb`.
- Claude #3's abbreviated original-source hash in its README was `ed4e0eb6...57c4`; this is incomplete and must not be used as a verified checksum.
- No package ZIP, GLB, Luau builder, JSON, CSV, or XML file was available for independent binary/source inspection during this documentation update.


## Independent technical review received from Claude #2 (owner-pasted, 2026-12-17)

Claude #2 reports directly parsing the owner's original `ChopATreeTest_Map.glb` attachment dated 2026-12-14 (13,977,136 bytes). It reports SHA-256 `ed4e0eb6…d357c4`, matching the abbreviated hash in Claude #3's README. This corroborates the original-file identity between the two reports, but ChatGPT has not independently parsed the binary. Claude #2 explicitly did not inspect the repaired GLB, Claude #3's manifest, anchors, RBXMX, or builder.

### Reported original-GLB measurements

- 1,288 unique meshes and 12,894 mesh nodes.
- 1.02 million aggregate triangles; largest individual mesh 3,596 triangles.
- 214 glTF texture objects and 210 embedded PNG image objects (the differing counts are not necessarily contradictory: glTF texture objects can reference image objects; manifest semantics still need checking).
- 334 materials; 120 reportedly have no base-colour texture.
- Scene bounds reported as 831 × 201 × 3,168 glTF units; stud conversion UNVERIFIED.
- Claude #2 reports all 210 images embedded and no external image references.
- Claude #2's estimated launch-six subset: 5,927 mesh nodes, ~535,000 triangles, up to 6,119 parts if multi-material meshes split by material. This is a reconstruction from the original, not a measurement of the repaired GLB.
- The reported original has ten biome groups (T1–T10); the current launch scope is six.
- Reported duplication: 12 identical-geometry groups, 42 redundant meshes; two identical images; 21 meshes appear across more than one prefix group.
- Claude #2 could not reproduce Claude #3's 860 unique mesh count; its own launch-six reconstruction found 893 unique meshes (851 after merging identical geometry). The 860 / 153 manifest counts therefore remain PARTIAL until the repaired GLB and manifest are compared directly.

### Technical assessment

| Item | Current status | Qualification |
|---|---|---|
| Original GLB structure and file identity | PASS — per Claude #2 | Not independently reproduced in ChatGPT; hash is abbreviated in the pasted report |
| Individual mesh triangle budget | PASS — per reported measurements | Roblox Creator Hub specifies a 20,000-triangle limit per individual mesh; aggregate scene triangle count is a separate performance concern |
| Original file size against Open Cloud model upload limit | PASS — conditional | Original is ~13.98 MB; Creator Hub currently documents up to 20 MB per asset content upload. This does not prove the Rustudio upload path or Android file transfer works |
| Texture dimensions | PASS — per reported measurements | The largest reported image is 256×256; Creator Hub's image upload limit is below 8000×8000 |
| Rustudio upload / Android transfer | UNVERIFIED | No upload or phone transfer was tested; an upload would create a Roblox asset |
| Permanent mesh/texture IDs | PARTIAL | A model upload returns a Model asset/package; Creator Hub docs do not establish that every internal MeshPart/texture receives a separate reusable ID |
| Full import as-is for target mobile device | FAIL as a proposed plan; performance itself UNVERIFIED | Large instance count is a credible risk, but part count alone is not a measured 30 FPS failure |
| 860 mesh / 153 texture manifest | PARTIAL | The reported original/launch-six reconstruction does not reproduce the mesh count; repaired source and manifest are needed |

Roblox Creator Hub's current general modeling specification says individual meshes cannot exceed 20,000 triangles. Its Open Cloud asset usage guide lists `.glb` as a supported Model upload format, with one asset content upload up to 20 MB, and says custom 3D models import as a Model container containing one or more MeshParts. Sources reviewed: https://create.roblox.com/docs/art/modeling/specifications and https://create.roblox.com/docs/cloud/guides/usage-assets. This documentation supports format/size/individual-mesh checks, not Android transfer, Rustudio-specific upload behavior, import fidelity, instance performance, or reusable per-mesh asset-ID behavior.

### Next technical gate

Do not upload the entire model yet. First obtain the repaired GLB and actual manifest, compare source hashes/node/mesh/material/image counts, and produce a reduced, zone-based candidate that preserves the source appearance and keeps independently interactive objects separate. The candidate must be measured and reviewed before any upload. Then test one small representative zone in the isolated test place, record its returned asset ID and reload behavior, and benchmark on the target phone. No actual import, upload, or FPS test has passed yet.

## Rustudio session safety observation (ChatGPT read-only check, 2026-12-17)

After the owner pasted Claude #2's report, ChatGPT queried the currently open Rustudio window. It confirmed:
- Isolated place: `ChopATree_Phase0_Test`, PlaceId `122381743902063`, published version 52.
- Edit mode; 199 instances.
- `unsaved_changes=true`; the most recent undo label reported by session info was `Delete`.
- The exact change responsible was not identified. This differs from the previously verified clean state (`unsaved_changes=false`).

**Safety instruction:** Do not save or publish this session. Do not blindly undo because the exact deletion/change is unknown. Keep the current session untouched until the owner/agent identifies what caused the unsaved state and compares it with the clean v52 baseline. This observation is not evidence that Claude #2 caused the change.
