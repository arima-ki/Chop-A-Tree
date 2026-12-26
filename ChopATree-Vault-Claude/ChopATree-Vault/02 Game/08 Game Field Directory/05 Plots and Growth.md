---
title: Field - Plots and Growth
tags: [game, field, plots, growth]
updated: 2026-12-26
---

# Field 05 — Plots and Growth

## Scope
Plot ownership, tree placement, shovel behavior, seed conversion, planted tree slots, tree growth, passive income and offline earnings.

## Current design baseline
- Exactly six fixed plots, one per player.
- Planting is free on clear ground within the player's own plot and is server-validated.
- Size is rolled once when planting and remains locked for that specimen.
- Shovel destroys a planted tree and returns nothing; storage is removed.
- Plot begins with four tree slots; ten expansions add two each, reaching 24.
- Passive income is the sum of planted trees' server-calculated income per second.
- Planted specimen effective tier is limited by the lower of its own tree tier and the player's highest owned axe tier (D56).
- Base offline credit is 8 hours, with approved totem extensions; currency accrual is server-owned.

## Seed machine
The seed-machine conversion concept is a separate later production system. Existing design references specify a three-second conversion and background queue; paid skips remain rejected. Physical machine placement is deferred from the current world batch unless the owner changes the schedule.

## Growth visual
The intended tree growth is bottom-to-top in layered slices per chunk. The visual asset/animation is supplied and implemented by owner/modelers; engineering can connect growth state to the agreed model structure.

## OPEN / verification needs
- Verify planted-tree slot allocation, ownership checks, overlap checks and income recalculation in code.
- Verify offline credit uses the correct timestamps and caps; mock tests do not prove live DataStore behavior.
- Verify that destroying a specimen does not erase its Tree Index discovery history.

## Sources
- [[../00 Overview/Nugget Concept Master Guide|Master Guide v1.4]] §§4, 5, 10.
- [[../06 Decisions and Governance/Decisions|Decisions]] D27, D34, D36, D56.
- [[../03 Economy and Progression/Economy|Economy]].
- [[../../Design/Tree Growth Vision — Bottom-to-Top Layered Growth|Tree Growth Vision]].
