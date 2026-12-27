---
title: Field Specification - Biomes
tags: [game, field, biomes, progression, trees]
updated: 2026-12-27
authority: Master Guide v1.4; Decisions D34-D38 and D58-D63
---

# Field 02 — Biomes

> [!important] Purpose
> The six-biome order, tier values, ordinary-tree species roster, combat boundaries and biome-linked totem locations are recorded here. Values are design specifications, not proof of imported geometry or live spawns.

## 1. Approved biome order and tier data

| Tier | Biome | Tree HP | Common Small base income / second | Hidden biome totem |
|---:|---|---:|---:|---|
| 1 | Mossroot Glade | 50 | 1 | Mossroot Idol |
| 2 | Emberleaf Woods | 150 | 125 | Emberleaf Pillar |
| 3 | Sunscar Dunes | 450 | 15,625 | Sunscar Obelisk |
| 4 | Glimmervault | 1,350 | 1.95 million | Glimmervault Spire |
| 5 | Moonwhisper Grove | 4,050 | 244 million | Moonwhisper Shrine |
| 6 | Seraph Haven | 12,150 | 30.5 billion | Seraph Crown |

The route is Lobby → TO THE WOODS arch → entrance strip → Tier 1 through Tier 6 in the order shown. No different biome order is approved.

## 2. Ordinary tree species roster

| Tier | Biome | Common | Uncommon | Rare | Legendary | Mythical | Secret |
|---:|---|---|---|---|---|---|---|
| 1 | Mossroot Glade | Moss Oak | Fernbark | Dewbirch | OPEN | OPEN | Elder Mossroot |
| 2 | Emberleaf Woods | Cinder Maple | Russet Elm | Flameash | OPEN | OPEN | Phoenix Bough |
| 3 | Sunscar Dunes | Dune Palm | Sandcedar | Oasis Date | OPEN | OPEN | Mirage Baobab |
| 4 | Glimmervault | Quartz Pine | Geode Spruce | Prism Fir | OPEN | OPEN | Prism Colossus |
| 5 | Moonwhisper Grove | Dusk Willow | Moonpetal | Whisperbark | OPEN | OPEN | Eclipse Yew |
| 6 | Seraph Haven | Halo Poplar | Dawn Aspen | Cloudbloom | OPEN | OPEN | Tree of Life |

**Legendary and Mythical species names remain OPEN owner-led content.** Do not invent replacements or fill these cells with guesses. Colossal event trees are a separate event classification and are not additional ordinary rarity names.

## 3. Tier scaling formulas

For biome tier t, where t is 1 through 6:

- Tree HP: **50 × 3^(t − 1)**.
- Tier 1 Common Small base income: **1 coin/second**.
- Common Small base income by tier: **125^(t − 1) coins/second**.

Rarity, size, mutations, effective axe tier and totem bonuses are applied separately in [[03 Trees and Specimens]] and [[05 Plots and Growth]].

## 4. Per-biome tree spawn slots (D62-D63)

Each biome has fixed server-owned tree spawn slots. When the server confirms a tree has been chopped and destroyed, that slot's vacancy timer starts immediately and runs for **15 seconds in all six biomes**. At zero, the server makes one weighted roll from the six ordinary rarity probabilities in [[03 Trees and Specimens]] and spawns a new tree in the same slot. The old tree is never restored.

The countdown is independent of the stump. It continues if the old stump remains uncarried, is picked up, carried, delivered to the lobby or expires. No stump action may start, stop, reset or delay the slot timer. Each spawn slot has its own timer; a chop in one slot does not affect another.

The six ordinary tiers—Common, Uncommon, Rare, Legendary, Mythical and Secret—all have non-zero spawn probabilities in every biome. Colossal is not an ordinary rarity and is not part of these slot rolls. It uses a separate 5% hourly check per live server and can appear only in Seraph Haven; see [[07 Weather and Events]].

The probability table and calculation are maintained in [[03 Trees and Specimens]]. Legendary and Mythical species names remain OPEN until supplied by the owner. Tree spawn positions, stump drop positions and safe clearance must be verified against the repaired map before the scheduler is enabled.

## 5. Biome combat boundaries

- **Lobby:** safe; bat targets are invalid.
- **Entrance strip:** safe; bat targets are invalid.
- **Biome areas:** valid bat-combat regions, subject to server checks for area membership, range/cone, line of sight, cooldown and target immunity.
- Entering a valid biome ends lobby immunity immediately.

The physical map's exact zone boundaries must be validated against the repaired GLB in Studio. Do not make up coordinates from the archived map.

## 6. Hidden biome totems

Each biome has a hidden purchase location corresponding to the totem named in the table. A player discovers the location and purchases that biome's totem there with coins. Totems are not Equipment Shop stock.

Totem price, income bonus, cooldown, personal ownership cap and offline extension are in [[08 Totems]]. Their exact world coordinates and coverage radius must be tested against the repaired map; the approved maximum of six matching-tier trees per copy is a design cap, not proof that the current geometry fits six trees inside the radius.

## 7. Weather and events in biome context

Weather may affect the size roll of a fresh seed. This is not the same as a tree's mutation income multiplier. Bloodmoon is no longer ordinary weather: the owner redirected it on 2026-12-26 into its own recurring limited-time event, scheduled to begin exactly once per hour. Its separate pattern, appearance, event eggs, pets and player/remote behavior belong in [[07 Weather and Events]] and [[13 Eggs and Pets]]; those event details are intentionally deferred for late production.

## 8. Sources and dependencies

- [[02 Game/00 Overview/Nugget Concept Master Guide|Master Guide v1.4]] §§3, 5.5, 8.1.
- [[02 Game/01 World and Content/Content Registry|Content Registry]] — species names and content status.
- [[02 Game/06 Decisions and Governance/Decisions|Decisions]] D34–D38 and D58–D63.
- [[01 World Foundation]], [[03 Trees and Specimens]], [[07 Weather and Events]], [[08 Totems]].
