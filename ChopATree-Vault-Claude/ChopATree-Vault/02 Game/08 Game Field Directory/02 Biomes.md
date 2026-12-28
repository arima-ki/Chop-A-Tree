---
title: Field Specification - Biomes
tags: [game, field, biomes, progression, trees]
updated: 2026-12-28
authority: Master Guide v1.4; Decisions D34-D38, D58-D64, D68 and D71
---

# Field 02 — Biomes

> [!important] Purpose
> The six-biome order and D68 public-facing names, tier values, ordinary-tree species roster, combat boundaries and biome-linked totem locations are recorded here. D68 changes labels only; it does not change map appearance, GLB assets, biome atmosphere, totem placements, spawn regions, markers, event anchors or mechanics. Values are design specifications, not proof of imported geometry or live spawns.

## 1. Approved biome order and tier data

| Tier | Biome | Tree HP | Common Small base income / second | Hidden biome totem |
|---:|---|---:|---:|---|
| 1 | Woodland | 50 | 1 | Mossroot Idol |
| 2 | Autumn Grove | 150 | 125 | Emberleaf Pillar |
| 3 | Sandstone Valley | 450 | 15,625 | Sunscar Obelisk |
| 4 | Crystal Peaks | 1,350 | 1.95 million | Glimmervault Spire |
| 5 | Twilight Forest | 4,050 | 244 million | Moonwhisper Shrine |
| 6 | Heaven's Garden | 12,150 | 30.5 billion | Seraph Crown |

The route is Lobby → natural, unlettered entrance opening → safe entrance strip → Tier 1 through Tier 6 in the order shown. No different biome order is approved.

## 2. Ordinary tree species roster

| Tier | Biome | Common | Uncommon | Rare | Legendary | Mythical | Secret |
|---:|---|---|---|---|---|---|---|
| 1 | Woodland | Moss Oak | Fernbark | Dewbirch | OPEN | OPEN | The Worldroot |
| 2 | Autumn Grove | Cinder Maple | Russet Elm | Flameash | OPEN | OPEN | OPEN |
| 3 | Sandstone Valley | Dune Palm | Sandcedar | Oasis Date | OPEN | OPEN | The Sunken Sun |
| 4 | Crystal Peaks | Quartz Pine | Geode Spruce | Prism Fir | OPEN | OPEN | The Shattered Crown |
| 5 | Twilight Forest | Dusk Willow | Moonpetal | Whisperbark | OPEN | OPEN | Evernight |
| 6 | Heaven's Garden | Halo Poplar | Dawn Aspen | Cloudbloom | OPEN | OPEN | Icarus' Promise |

**Legendary and Mythical species names remain OPEN owner-led content in every biome.** The Autumn Grove Secret species name also remains OPEN. D68 approves the ordinary Secret names for Woodland (**The Worldroot**), Sandstone Valley (**The Sunken Sun**), Crystal Peaks (**The Shattered Crown**), Twilight Forest (**Evernight**) and Heaven's Garden (**Icarus' Promise**). **Tree of Life** remains the Heaven's Garden Colossal variant. Colossal event trees are a separate event-only grade above Secret, not additional ordinary rarity names.

## 3. Tier scaling formulas

For biome tier t, where t is 1 through 6:

- Tree HP: **50 × 3^(t − 1)**.
- Tier 1 Common Small base income: **1 coin/second**.
- Common Small base income by tier: **125^(t − 1) coins/second**.

Rarity, size, mutations, effective axe tier and totem bonuses are applied separately in [[03 Trees and Specimens]] and [[05 Plots and Growth]].

## 4. Per-biome tree spawn slots and randomized ordinary placement (D62-D64)

Each biome has fixed server-owned logical tree spawn slots. When the server confirms a tree has been chopped and destroyed, that logical slot's vacancy timer starts immediately and runs for **15 seconds in all six biomes**. The clock is independent of the stump and continues if the old stump remains uncarried, is picked up/carried, is delivered to the lobby or expires. No stump action may start, stop, reset or delay the slot timer.

At the end of 15 seconds, the server rolls exactly one ordinary rarity from the six-outcome table in [[03 Trees and Specimens]], then randomly selects one valid candidate marker from the modeler-authored spawn region for that biome. This means a slot keeps its own timer and identity, but its replacement tree may appear at a different physical location within the same biome. Do not force every replacement back to the previous tree's exact coordinate.

Candidate markers must be spread through permitted biome areas. The server filters candidates by the selected tree model's projected footprint and safety clearance, and excludes current trees, dropped stumps, players, structures, gate routes, safe areas and reserved Colossal event arenas. Larger models require more spacing and fewer candidate markers will qualify. The owner's approximate Mythical-tree footprint target is **5–20% of usable biome ground area**; the actual footprint is measured from the supplied model's projected bounds, not guessed from model height alone.

If no marker safely fits at the 15-second point, the logical slot becomes pending and retries when a candidate becomes free. It must never overlap or delete the old stump, move an old stump to create room, shrink a tree or substitute a different rarity. Enough candidate space must be supplied for the planned maximum ordinary tree population. Exact marker density, model bounds and spatial clearances remain OPEN until map integration and modeler asset inspection.

## 5. Six Colossal event anchors (D64)

Every biome has one fixed Colossal event anchor at the far end of the biome, in the designated clearing **just before that biome's far natural edge** (D72: no gates; the route splits around the clearing). The globally selected Colossal variant determines which biome anchor is used. This event anchor never rotates with ordinary tree candidates and must be excluded from ordinary spawning.

| Tier | Home biome | Colossal variant | Target ground footprint |
|---:|---|---|---:|
| 1 | Woodland | The Mother Tree | 30% |
| 2 | Autumn Grove | The Crimson Harvest | 32% |
| 3 | Sandstone Valley | The Living Oasis | 34% |
| 4 | Crystal Peaks | The Crystal Heart | 36% |
| 5 | Twilight Forest | The Nightwing Bloom | 38% |
| 6 | Heaven's Garden | Tree of Life | 40% |

These are design targets for the projected footprint against usable biome ground area, not verified map measurements. The event arena must leave a navigable player approach, attack perimeter and route past the clearing. Actual marker coordinates, collision clearance, model dimensions and performance can only be verified after the new clean Blender blockout is approved, its new export is integrated, and owner/modeler models are supplied.



## 6. Biome combat boundaries

- **Lobby:** safe; bat targets are invalid.
- **Entrance strip:** safe; bat targets are invalid.
- **Biome areas:** valid bat-combat regions, subject to server checks for area membership, range/cone, line of sight, cooldown and target immunity.
- Entering a valid biome ends lobby immunity immediately.

The physical map's exact zone boundaries must be authored from the new clean Blender scene and validated against its later approved export in isolated Studio. Do not reuse coordinates from either retired GLB.

## 7. Hidden biome totems

Each biome has a hidden purchase location corresponding to the totem named in the table. A player discovers the location and purchases that biome's totem there with coins. Totems are not Equipment Shop stock.

Totem price, income bonus, cooldown, personal ownership cap and offline extension are in [[08 Totems]]. Their exact world coordinates and coverage radius must be tested against the new owner-approved map build; the approved maximum of six matching-tier trees per copy is a design cap, not proof that the current geometry fits six trees inside the radius.

## 8. Weather and events in biome context

Weather may affect the size roll of a fresh seed; this is not the same as a tree's mutation income multiplier. Bloodmoon is excluded from ordinary weather and is the first themed event in the first public release. It has its own unique event weather, a dedicated Bloodmoon Egg and multiple distinct event-pet types hatchable from that egg. The previously approved event start cadence is exactly once per hour; duration and UTC/cross-server schedule details remain open. Full event rules belong in [[07 Weather and Events]] and [[13 Eggs and Pets]], and must be finalized before launch.

## 9. Sources and dependencies

- [[02 Game/00 Overview/Nugget Concept Master Guide|Master Guide v1.4]] §§3, 5.5, 8.1.
- [[02 Game/01 World and Content/Content Registry|Content Registry]] — species names and content status.
- [[02 Game/06 Decisions and Governance/Decisions|Decisions]] D34–D38 and D58–D64.
- [[01 World Foundation]], [[03 Trees and Specimens]], [[07 Weather and Events]], [[08 Totems]].
