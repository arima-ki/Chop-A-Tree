---
title: Field - World Foundation
tags: [game, field, world]
updated: 2026-12-26
---

# Field 01 — World Foundation

## Scope
The shared physical world and its structural rules: lobby, spawn, six plots, player-to-plot assignment, map source, safe areas, entrance track, and approved building placements.

## Current design baseline
- Six-player server target and exactly six fixed plots: `Plot_01`–`Plot_06`, one player per plot (D34-D35).
- Lobby is a bat-safe zone. The entrance strip is also not a valid bat-combat area.
- Six biome groups follow the entrance strip in the approved order; see [[02 Biomes]].
- The repaired six-biome map GLB is the sole current map source; original GLB remains archived (D37).
- Four physical shop placements are approved: Axe, Egg, Speed Multiplier and Equipment. Shop interfaces/layouts are not approved (D53).
- Owner/modelers create and place map geometry, buildings and all visual assets. Engineering may inspect compatibility and connect code after placement (D38).

## Boundaries
This page does not define each biome's tree catalog, totem stats, shop inventories, UI, or server implementation. Those belong to their dedicated fields.

## OPEN / verification needs
- Verify map scale, pivots, collision, clearances, spawn routing, biome boundaries and mobile performance in the target place.
- Shop building placement approval does not approve shop UI or product catalogs.
- Physical assets being present does not prove scripts recognize them.

## Implementation / verification
- Design: APPROVED baseline above.
- Implementation: consult current place and Phase Tracker; do not infer from map approval.
- Verification: UNVERIFIED unless a specific Studio/LIVE evidence record is linked.

## Change log
- 2026-12-26: Created modular tracker.
- New map changes require owner/modeler asset work; do not create, import, move or position models from this workflow.

## Sources
- [[../00 Overview/Nugget Concept Master Guide|Master Guide v1.4]] §3, D34-D38, D53.
- [[../06 Decisions and Governance/Decisions|Decisions]] D34-D38, D53.
- [[../03 Development/Phase Tracker|Phase Tracker]].
