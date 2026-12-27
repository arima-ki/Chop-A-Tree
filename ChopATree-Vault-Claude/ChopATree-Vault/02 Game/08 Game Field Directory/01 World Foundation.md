---
title: Field Specification - World Foundation
tags: [game, field, world, map, lobby, plots]
updated: 2026-12-27
authority: Master Guide v1.4; Decisions D34-D38, D53 and D65; later explicit owner instructions
---

# Field 01 — World Foundation

> [!important] Purpose
> This is the actual world/layout specification: player experience, world order, safe zones, plot assignment, map-source rules and asset ownership. It is not just a link list.
>
> **Design status is not implementation evidence.** The six-player target and six-plot design are approved. Map import, placement, collision, performance and gameplay connections must be verified separately.

## 1. Game identity and core loop

**Game:** Chop A Tree  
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
| GROW | Convert to a seed, plant it and earn coins per second | Plots and Growth |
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

- The lobby is the checkered-grass island and is a **bat-safe zone**.
- The CHOP A TREE sign and plaza are the general spawn/trail area.
- For first-time onboarding (D65), place the player spawn on the lobby side facing the front-gate/biome entrance so the first target is immediately legible. Exact spawn transform and visual line of sight are map/modeler integration details; do not use unverified coordinates.
- The round planter is decoration.
- A player inside the lobby cannot be hit by a bat.
- Entering a valid biome area ends lobby immunity immediately.
- Lobby entry is also the automatic stump-delivery boundary: a carrier entering the lobby has the stump stored by the server without another button or prompt. A public lobby floor-drop/trading feature is not approved; S6 automatic storage remains active (C49).

### Route from lobby to biomes

The approved route order is:

1. Lobby and spawn plaza.
2. Wooden arch marked **TO THE WOODS**.
3. Clearly defined entrance strip.
4. Six biome areas in the approved order (see [[02 Biomes]]).

The entrance strip is **not** a valid bat-combat area. Bat attacks can target players only within valid biome areas.

### Plot layout

- Exactly **six fixed plots** exist: Plot_01 through Plot_06.
- One player owns each plot.
- No seventh or eighth plot may be added without a new owner decision.
- Six plots align with the six-player server target.
- Physical assignment and repaired-map placement must use the repaired map's actual names and hierarchy, not inferred coordinates from the archived map.

## 3. Approved shop building placements

Four in-world building placements are approved:

1. Axe Shop.
2. Egg Shop.
3. Speed Multiplier Shop.
4. Equipment Shop.

Only the physical placements are approved. Their interfaces, layouts, windows, screens and interaction presentation are **NOT APPROVED** by placement approval. The separate Robux Developer Product catalog is not automatically a fifth physical shop; its physical location and presentation remain open.

Totems are not Equipment Shop stock. They are hidden in the matching biome and purchased at their discovered locations (see [[08 Totems]]).

## 4. Map source and asset responsibilities

### Sole current map source

Use only:

**ChopATreeTest_Map_REPAIRED_launch_6biomes (1).glb**

The original GLB remains an unchanged archive. Do not combine source geometry, placement or coordinates from the original with the repaired candidate (D37).

Before relying on map coordinates for gameplay, verify in Studio:
- scale and orientation;
- plot and lobby boundaries;
- player clearance and walkable surfaces;
- collision and anchoring;
- biome and entrance-strip boundaries;
- streaming behavior;
- device performance, especially on the baseline phone.

### Asset ownership boundary (D38)

The owner and appointed modelers own creation and in-Studio placement of:
- 3D models and environment/map geometry;
- buildings and shop models;
- seed machines and hauling stations;
- visual design, animations and VFX.

Engineering may inspect owner-provided assets for technical compatibility and connect code to their agreed names, attributes and hierarchy after the owner/modelers place them. Engineering must not create, redesign, animate, author VFX, import, move or position those assets.

## 5. Implementation and verification checklist

| Requirement | Design status | Implementation / verification required |
|---|---|---|
| Six fixed plot identities | APPROVED | Check repaired map hierarchy and current PlotService |
| Six-player server target | APPROVED target | Verify actual place setting and real server behavior |
| Lobby and entrance-strip safe zones | APPROVED | Test server combat-boundary checks |
| Six-biome route order | APPROVED | Inspect actual map placement and traversal |
| Four shop building placements | APPROVED | Owner/modeler asset work; no shop UI approval |
| Repaired GLB as sole map source | APPROVED | Verify imported hierarchy, scale and collision |

## 6. Sources and dependencies

- [[02 Game/00 Overview/Nugget Concept Master Guide|Master Guide v1.4]] §§1, 3, 8, 9, 11.
- [[02 Game/06 Decisions and Governance/Decisions|Decisions]] D34–D38, D53 and D65.
- [[02 Biomes]], [[04 Stump Extraction and Combat]], [[05 Plots and Growth]], [[14 Data, Remotes, Persistence and Security]], [[15 UX, Analytics and Mobile Performance]].
