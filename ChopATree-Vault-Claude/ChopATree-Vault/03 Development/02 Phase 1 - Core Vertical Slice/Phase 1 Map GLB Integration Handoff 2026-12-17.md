---
title: Phase 1 Map GLB Integration Handoff
tags:
  - development
  - phase1
  - map
  - assets
  - handoff
created: 2026-12-17
updated: 2026-12-27
status: PARTIAL — structural audit available; Roblox import, scale, collision, placement and mobile performance remain UNVERIFIED
---

> [!danger] HISTORICAL — SUPERSEDED BY OWNER DECISION D71 (2026-12-28)
> This record documents the former GLB-first map direction only. The original and repaired map GLBs have been rejected and removed from the current repository tree. Do not use any geometry, dimensions, coordinates, transforms, node names, hierarchy, markers or anchors in this record as current map instructions. The official direction is a completely new map from a clean Blender scene under Modeler Handoff v1.7; the neutral blockout requires owner approval before detailed modelling. This file is retained only as historical evidence.


# Phase 1 Map GLB Integration Handoff

> [!important] Current asset-schedule and naming supersession — 2026-12-27
> This handoff retains the historical 2026-12-18 D37 scope below. Later owner approvals D53 and D65 supersede its statement that the following physical assets are deferred:
> - **Seed conversion:** one seed-conversion machine in front of each of the six plots/bases; preserve the approved 3-second conversion.
> - **Hauling:** one corresponding hauling station on the opposite side of each seed machine.
> - **Shops:** four physical building placements (Axe, Egg, Speed Multiplier and Equipment Shops).
>
> These are owner/modeler asset-schedule requirements, not proof that models have been created, supplied, imported or placed. Shop UI/interfaces remain NOT APPROVED. D38 still assigns all visual asset creation/import/placement to the owner and appointed modelers.
>
> The six-plot and six-biome scope remains current. D68 changed public-facing biome names only; do not rename internal GLB node identifiers or modify map appearance from the name decision. The repaired GLB has a later structural comparison report, but Roblox/Rustudio import, scale-in-studs, collision, walkability, asset-ID persistence and mobile performance remain UNVERIFIED. Use the current [Modeler Handoff](../../../../Design/Modeler%20Handoff/README.md) for the consolidated scope and reference inventory.


## Purpose

## Owner-approved implementation override — 2026-12-18

This 2026-12-17 handoff has been superseded where it conflicts with the owner's later explicit direction:

- **Only current map source:** `ChopATreeTest_Map_REPAIRED_launch_6biomes (1).glb`. Do not base current findings or placement on the original GLB. Keep the original unchanged as an archive.
- **Current implementation scope:** the repaired map's lobby, exactly six plots (`Plot_01`–`Plot_06`) and all six launch biome groups.
- **Deferred:** seed machines, hauling stations and all shops. These are future work, not missing requirements for this batch.
- **Six-player target:** one player per plot. The local allocator is implemented, but `Players.MaxPlayers` is controlled by the target place's settings and still reads 60 in the current unlinked Studio candidate.
- **Import authority:** the owner has approved local implementation of this batch. This does not authorize production publishing or live player-data changes.

### Current Rustudio evidence — 2026-12-18

The open candidate is `ChopATree_Phase1_LocalDev_P1A5_Schema_v2_Candidate_FINAL3_20261217.rbxl`, not a published place and not linked to a Roblox PlaceId. Its Workspace contains the default base Part and SpawnLocation, not the lobby, plot models or biome geometry. The 1,119-child `ServerStorage.OriginStack_Parked` collection remains parked; its mesh parts include temporary `rbxtemp://` references and are not safe to move into the playable world.

A server-side session allocator now exists at `ServerScriptService.Server.PlotService`, with six IDs in `ReplicatedStorage.Shared.Config.World`. It is started by `Server.Main`. Focused MOCK tests passed 7/7. In one-player Studio Play, the test player received the `PlotId = Plot_01` attribute and PlotService initialization completed. This does not prove six-client assignment or physical plot integration.

The repaired GLB exists in the repository, but its 13,973,464-byte binary was not available at a local filesystem path accessible to Rustudio during this session. Therefore no GLB import, asset upload, plot placement, collision/scale check, mobile performance test or visual acceptance is claimed. Do not fabricate geometry from GLB-unit coordinates or move the temporary parked meshes to work around the missing import.

### Next asset and engineering handoff

1. The owner/modelers obtain and place the repaired map's visual assets in the Roblox project: lobby, exactly six plot groups and all six biome groups. The original GLB remains an archive.
2. The owner/modelers own all visual asset creation and placement, including import, arrangement, model correction, materials, animation and VFX. ChatGPT does not create, import, move, position or modify visual assets.
3. Once placed, ChatGPT performs a read-only technical inspection and reports whether the supplied hierarchy has the expected names, plot groups, interaction points, scale, pivots, collision setup and temporary-reference status. Any model corrections are returned to the owner/modelers.
4. The owner/modelers provide or confirm stable model names, attributes, interaction points and any required tags. ChatGPT writes gameplay code against that agreed interface.
5. Test server ownership and gameplay behavior against the supplied physical models, then measure phone performance in a comparable test.
6. Seed machines, hauling stations and shops stay deferred until the owner/modelers deliver those assets and the owner approves that later batch.


Record the original 2026-12-17 Phase 1 map integration review and later implementation evidence. On 2026-12-18, the owner explicitly approved local isolated implementation of the repaired map's lobby, six plots and six biome groups. This does not authorize publishing or production-place/player-data changes.

## Historical source-of-truth note — superseded for the current batch by D37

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

**Decision:** the repaired six-biome GLB is the sole visual source for the current implementation batch. The original GLB stays unchanged as an archive; a native placeholder builder is not a substitute. Current owner-approved scope is lobby + six plots + six biome groups; machines, hauling stations and shops are deferred.

**Still not authorized by this implementation record:** publishing, production place changes, or production player-data operations. Local isolated import and verification are authorized, but remain pending until the repaired binary is available in Rustudio.

**Current status:** PARTIAL. Claude #3 reports a package and an in-memory builder test, but the package files and GLB binaries have not been independently inspected in this session. The main-place temporary-reference scan, actual GLB import, persistent asset upload, world-scale verification, and playtesting remain UNVERIFIED or UNKNOWN.

## Evidence and provenance

- Claude #3 package description and README were pasted by the owner into ChatGPT on 2026-12-17.
- Reported source model names: `ChopATreeTest_Map.glb` and `ChopATreeTest_Map_REPAIRED_launch_6biomes.glb`.
- Claude #3's abbreviated original-source hash in its README was `ed4e0eb6...57c4`; this is incomplete and must not be used as a verified checksum.
- No package ZIP, GLB, Luau builder, JSON, CSV, or XML file was available for independent binary/source inspection during this documentation update.
