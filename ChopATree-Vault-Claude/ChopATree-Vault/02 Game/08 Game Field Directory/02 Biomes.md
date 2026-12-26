---
title: Field - Biomes
tags: [game, field, biomes]
updated: 2026-12-26
---

# Field 02 — Biomes

## Scope
The six biome identities and order, tier-specific ordinary content, tree spawn zones, combat boundaries, and biome-linked features such as hidden totems and weather presentation.

## Approved biome order

| Tier | Biome |
|---:|---|
| 1 | Mossroot Glade |
| 2 | Emberleaf Woods |
| 3 | Sunscar Dunes |
| 4 | Glimmervault |
| 5 | Moonwhisper Grove |
| 6 | Seraph Haven |

## Rules and dependencies
- Biomes are ordered progression areas beyond the lobby entrance strip.
- The lobby and entrance strip are excluded from bat combat; biome areas are valid combat regions subject to server validation and line of sight.
- Ordinary trees use the six-rarity ladder Common → Uncommon → Rare → Legendary → Mythical → Secret.
- Totems are hidden in their corresponding biome; see [[08 Totems]].
- Weather can affect fresh seed size rolls; see [[07 Weather and Events]] and [[03 Trees and Specimens]].
- The repaired six-biome map is the authoritative map asset source for current world work.

## Content registry
Existing ordinary species names are maintained in [[../01 World and Content/Content Registry|Content Registry]] and the Master Guide. Keep species naming and rarity assignment there; this page tracks biome ownership and spatial responsibilities.

## OPEN / verification needs
- Verify exact biome region bounds against the repaired map in Studio.
- Verify each spawn point and totem location against real geometry before code uses coordinates.
- Do not invent legendary/mythical species names or assign them to a biome without an approved content decision.
- Event-specific Bloodmoon content is tracked separately and must not be mixed into ordinary biome rarity tables without approval.

## Implementation / verification
- Design: six biomes and order APPROVED.
- Implementation: inspect current map and spawn code.
- Verification: geometry and combat boundaries require Studio evidence.

## Sources
- [[../00 Overview/Nugget Concept Master Guide|Master Guide v1.4]] §3 and §8.
- [[../01 World and Content/Content Registry|Content Registry]].
- [[../06 Decisions and Governance/Decisions|Decisions]] D34-D38, D39, D45.
