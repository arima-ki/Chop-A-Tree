---
title: Field Specification - World Foundation
tags: [game, field, world, map, lobby, plots]
updated: 2026-12-31
authority: Master Guide v1.5; Decisions D34-D38, D53, D65, D71, D72 and D80; Map Brief v1.8
---

# Field 01 — World Foundation

> [!important] Purpose
> This is the actual world/layout specification: player experience, world order, safe zones, plot assignment, map-source rules and asset ownership. It is not just a link list.
>
> **Design status is not implementation evidence.** The six-player target and six-plot design are approved. Map import, placement, collision, performance and gameplay connections must be verified separately.

## 1. Game identity and core loop

**Game:** Steal a Stump  
**Platform:** Roblox, PC and mobile  
**Target server size:** 6 concurrent players (D35), one player per fixed plot.

**Core hook:** Players race through the world to find rare trees, compete for the tree's stump, use bats to contest dropped stumps, carry a stump home, grow it for passive income, and display valuable discoveries.

**Product identity:** Physical extraction and stump competition are the core product. Tree income, totems and weather serve the stump loop. Other players' planted trees should be visible as social progression: rarity and truthful passive income make personal plot progress legible. This uses the normal planted-tree plot surface, not physical pedestals (D59 remains rejected). A system that competes with extraction for attention should be cut or deferred.

### Main player loop

| Step | Player experience | Related field |
|---|---|---|
| SEE | Notice a rare-tree beam and a single toast | Trees and Events |
| WANT | See a valuable stump, an Index gap or a rival's rank | Trees and Index |
| RACE | Run the track; permanent speed matters | Hauling and Speed |
| COMPETE | Contribute damage, then contest the dropped stump | Stump Extraction and Combat |
| EXTRACT | Fell the tree and release the stump | Stump Extraction and Combat |
| SECURE | Carry the stump through the lobby boundary | Stump Extraction and Combat |
| GROW | Convert to a Branch, plant it and earn coins per second | Plots and Growth |
| DISPLAY | Show planted-tree rarity/income progress, discoveries and ranks | Plots, Index and Leaderboards |
| UPGRADE | Buy axes, train permanent speed, obtain totems and expand | Economy and Totems |
| DISCOVER MORE | Find species, mutations, events and collection progress | Trees, Events and Index |

The guide's model estimate for an average player is approximately **45–130 seconds per tree loop**. This is an estimate, not a measured playtest result.

### Design pillars

1. See it, want it, race for it.
2. The stump contest should be competitive, readable and fair, never harassment.
3. Secure, grow and show off: a stump matters when the player brings it home.
4. Spectacle must remain usable on a phone. Effects may scale down, but essential gameplay information remains visible.

## 2. Physical world layout

### Lobby and spawn

- The lobby uses one continuous natural grass-and-earth ground plane; checkerboard, tile-grid and arena-style floors are excluded.
- Keep the lobby centre and spawn plaza open. Remove the STEAL A STUMP title sign, TO THE WOODS sign/arch, circular title/portal feature and round planter/centrepiece.
- No visible words, letters, numbers, logos, plot plaques, expansion signboards or decorative writing anywhere in the map.
- The spawn faces the natural entrance opening and first-biome route. The exact transform and line of sight are measured and shown in the new Blender blockout, not copied from either retired GLB.
- The lobby is a **bat-safe zone**. A player inside cannot be hit by a bat; entering a valid biome ends lobby immunity immediately.
- Lobby entry remains the automatic stump-delivery boundary: a carrier entering the lobby has the stump stored by the server without another button or prompt. D66 approves a separate voluntary public floor-drop/claim concept for already-Stored specimens; its rules are set by D88 and D89. It does not replace automatic S6 delivery or transfer Tree Index eligibility.

### Route from lobby to biomes

The approved route order is:

1. Open lobby and spawn plaza.
2. Broad natural, unlettered landscape opening; no named arch, text sign or portal monument.
3. Clearly defined **safe entrance strip**.
4. Six connected biome areas in the approved order (see [[02 Biomes]]).

The entrance strip is **not** a valid bat-combat area. Bat attacks can target players only within valid biome areas.

### Plot layout

- Exactly **six fixed plots** exist: Plot_01 through Plot_06.
- One player owns each plot.
- No seventh or eighth plot may be added without a new owner decision.
- Six plots align with the six-player server target.
- Use the clean Blender scene's exact collection/object names `Plot_01` through `Plot_06`; do not carry over any names or hierarchy from the retired GLBs.
- The approved lobby arrangement is two equal banks of three plots, separated by a **horizontal shared aisle** aligned with the biome route. Nearest the biomes are Plot_01 (left) and Plot_02 (right), then Plot_03/Plot_04, with Plot_05/Plot_06 nearest spawn (D72). The spawn plaza is at the lobby end farthest from the biomes. All six plots must be equal in footprint, fencing, gate width and general treatment.

**D80 re-scaled plot-expansion prices (Coins):**

| Upgrade | Capacity | D80 price |
|---:|---:|---:|
| 1 | 8 → 12 | 19,000 |
| 2 | 12 → 16 | 19,000 |
| 3 | 16 → 20 | 580,000 |
| 4 | 20 → 24 | 720,000 |
| 5 | 24 → 28 | 12,000,000 |
| 6 | 28 → 32 | 170,000,000 |
| 7 | 32 → 36 | 2,300,000,000 |
| 8 | 36 → 40 | 2,600,000,000 |

Total: **5,083,338,000 Coins**. These D80 prices supersede the pre-D80 D70 candidate schedule. The expected axe stages remain reference points only, not unlock requirements. See [[05 Plots and Growth]] for pricing status and the D80 affordability boundary. No purchase handler or live economy setting is authorized by this specification.

### Plot expansion footprint and inter-plot spacing (D69-D70; price values superseded by D80)

Each of the six plots must be laid out to support its full progression before detailed map dressing is accepted:

| State | Capacity |
|---|---:|
| Starting plot | 8 trees |
| After upgrade 1 | 12 trees |
| After upgrade 2 | 16 trees |
| After upgrade 3 | 20 trees |
| After upgrade 4 | 24 trees |
| After upgrade 5 | 28 trees |
| After upgrade 6 | 32 trees |
| After upgrade 7 | 36 trees |
| After upgrade 8 | **40 trees** |

There are eight sequential capacity upgrades, each adding four planting positions. The map must reserve a complete maximum-capacity envelope for each plot from the start. The actual land area may be revealed or unlocked in stages, but the map must not require a later plot to invade another player's parcel or a shared route to fit the new positions.

**Required spatial relationship:** each plot's maximum 40-tree envelope stays within its own ownership boundary. Every neighboring plot pair must retain a deliberate separation gap at the narrowest point, including corners. That gap is not planting space and cannot be consumed by an expansion. Keep public paths, gates, lobby access, station approaches and service circulation outside all future expansion modules.

The internal shape and direction of the eight four-position expansion modules are **not yet specified**. The modeler should propose a consistent adjoining-module arrangement in the new clean Blender blockout and show the initial 8-tree state and final 40-tree state. Do not copy coordinates, dimensions or plot geometry from either retired GLB.

**Measurements still required from the new Blender blockout/modeler:** each plot's origin and orientation; starting and final envelope dimensions; the eight module footprints; tree-to-tree spacing; plot-to-plot minimum gap; clear path widths; gate clearances; and actual usable ground/bounds. No stud dimensions or minimum gap are approved until measured against supplied tree models and the avatar reference proxy in the new scene. Planting validation must use the actual plantable surface, not merely a decorative plot model's bounding box.

At full expansion, the six plots support up to **240 planted-tree positions** in total (6 plots × 40). Include that maximum in the map's visual-density and mobile-performance review; it is a capacity target, not verified simultaneous runtime performance.

## 3. Approved shop placements — excluded from the current map export

Four in-world building placements are approved:

1. Axe Shop.
2. Egg Shop.
3. Speed Multiplier Shop.
4. Equipment Shop.

Only their physical placement decisions are approved; interfaces, layouts, windows, screens and interaction presentation are **NOT APPROVED**. However, the current Map Brief v1.8 explicitly excludes shop buildings and stations. Do not include the four shop building models in that map export. Their separate owner/modeler asset placement is coordinated after the base-map blockout is approved. The separate Robux Developer Product catalog is not automatically a fifth physical shop.

Totems are not Equipment Shop stock. They are hidden in the matching biome and purchased at their discovered locations (see [[08 Totems]]).

## 4. Map source and asset responsibilities

### Official map creation direction (D71)

There is **no active map GLB source**. The original `ChopATreeTest_Map.glb` and repaired `ChopATreeTest_Map_REPAIRED_launch_6biomes (1).glb` are rejected, retired and removed from the current repository tree. Do not reuse their geometry, transformations, coordinates, dimensions, node names, hierarchy, spawn markers, event anchors or other derived measurements.

The official direction is to create a **completely new map from a clean Blender scene**, following [Map Brief v1.8](../../../../Design/Modeler%20Handoff/v1.8/Chop%20A%20Tree%20-%20Map%20Brief%20v1.8.md) (D72). The editable `.blend` is the working source. The modeler must first deliver a neutral blockout, top-down and player-eye/elevation views, a measured area report and unresolved assumptions. The owner must approve that blockout before detailed terrain, landmarks, materials or environment dressing begin.

The v1.8 brief proposes, but does not yet finalize, the long overall footprint, approximate 1:3.2 width-to-length ratio, central-route share, biome area shares and each biome's 85/15 core-to-transition split. Keep those values labelled **PROPOSED** until the owner approves the measured blockout. Exact stud dimensions and clearances remain open until measured from the new scene and actual supplied asset bounds.

A new GLB may be exported only from the approved new Blender scene. That new GLB is a delivery output for later Roblox import validation, not a source file that currently exists or is already approved for integration. No old GLB geometry or coordinates may be used to fill measurement gaps.

### Current map-delivery boundary

The current v1.8 base-map delivery includes the lobby, six equal plots, natural unlettered entrance and safe strip, continuous route and six connected biome regions. It excludes gameplay tree models, stumps, pets, characters, scripts, UI, shop buildings, Branch Converters and hauling stations. D53's four shop placements and D65's seed-machine/hauling-station asset schedule remain separate approved/scheduled work; they are not cancelled, but their models are not part of this base-map export and must be coordinated as a later asset-placement pass.

### Validation after the new export

Before relying on new map coordinates for gameplay, verify in the isolated Studio/Rustudio place:
- scale and orientation against the reference avatar;
- lobby and all six plot boundaries;
- actual plantable surfaces and maximum 40-tree envelopes;
- player clearance, walkable surfaces and continuous route;
- collision, anchoring and decorative-object collision settings;
- safe lobby/entrance-strip and six biome boundaries;
- ordinary tree candidate regions and six Colossal clearings after owner/modeler anchors are supplied;
- streaming and baseline-phone performance.

No Roblox import, placement, collision, mobile or runtime validation is implied by the Blender blockout or GLB export alone.

### Asset ownership boundary (D38)

The owner and appointed modelers own creation and in-Studio placement of:
- 3D models and environment/map geometry;
- buildings and shop models;
- Branch Converters and hauling stations;
- visual design, animations and VFX.

Engineering may inspect owner-provided assets for technical compatibility and connect code to their agreed names, attributes and hierarchy after the owner/modelers place them. Engineering must not create, redesign, animate, author VFX, import, move or position those assets.

## 5. Implementation and verification checklist

| Requirement | Design status | Implementation / verification required |
|---|---|---|
| Six fixed plot identities | APPROVED | Check new Blender hierarchy and current PlotService integration |
| Six-player server target | APPROVED target | Verify actual place setting and real server behavior |
| Lobby and entrance-strip safe zones | APPROVED | Test server combat-boundary checks |
| Six-biome route order | APPROVED | Inspect actual map placement and traversal |
| Four shop building placements | APPROVED, but excluded from v1.8 base-map export | Coordinate as separate owner/modeler assets after map-blockout approval; no shop UI approval |
| New clean-Blender map source (D71) | OWNER-APPROVED DIRECTION | Review neutral blockout first; later verify new export hierarchy, scale and collision in isolated Studio |

## 6. Sources and dependencies

- [[02 Game/00 Overview/Nugget Concept Master Guide|Master Guide v1.5]] §§1, 3, 5.4, 8, 9, 11; Decision D80.
- [[02 Game/06 Decisions and Governance/Decisions|Decisions]] D34–D38, D53, D65, D71 and D72.
- [[02 Biomes]], [[04 Stump Extraction and Combat]], [[05 Plots and Growth]], [[14 Data, Remotes, Persistence and Security]], [[15 UX, Analytics and Mobile Performance]].
