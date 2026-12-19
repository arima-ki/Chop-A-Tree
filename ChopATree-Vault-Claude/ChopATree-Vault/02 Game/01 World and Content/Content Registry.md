---
title: Content Registry
tags:
  - game
  - content
  - assets
  - copilot-conversation
created: 2026-12-12
source: nugget_concept.pdf (Content Registry tab)
epoch: 1797641907467
modelKey: ""
---

> [!warning] Historical v0.3 reference — Master Guide v1.1 governs
> This note preserves the earlier v0.3 structure and may contain superseded numbers, OPEN/DRAFT/PROPOSED labels, or design rules. Before making a design or implementation decision, consult [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.1]] v1.1. Where this note differs, the Master Guide wins. This banner does not certify any feature as implemented or tested.

# Content Registry

Everything is **Not started**. Statuses: Not started · In progress · Imported · Integrated · Verified. Source files stay separate from Roblox copies. Naming: `Type_Name_Variant` (e.g. `Tree_Mossroot_Common`, `UI_Card`, `SFX_ChopHit`, `Anim_SwingAxe`). Tree names are working names (DRAFT). Each species is one mesh scaled to four sizes.

## Biomes, species, totems
| Tier | Biome | Palette | Common | Uncommon | Rare | Secret | Totem |
|---|---|---|---|---|---|---|---|
| 1 | Mossroot Glade | Greens, browns | Moss Oak | Fernbark | Dewbirch | Elder Mossroot | Mossroot Idol |
| 2 | Emberleaf Woods | Oranges, reds | Cinder Maple | Russet Elm | Flameash | Phoenix Bough | Emberleaf Pillar |
| 3 | Sunscar Dunes | Golds, terracotta | Dune Palm | Sandcedar | Oasis Date | Mirage Baobab | Sunscar Obelisk |
| 4 | Glimmervault | Cyans, violets | Quartz Pine | Geode Spruce | Prism Fir | Prism Colossus | Glimmervault Spire |
| 5 | Moonwhisper Grove | Indigo, pale violet | Dusk Willow | Moonpetal | Whisperbark | Eclipse Yew | Moonwhisper Shrine |
| 6 | Seraph Haven | White, gold, sky pink | Halo Poplar | Dawn Aspen | Cloudbloom | Tree of Life | Seraph Crown |

## Visual standard by rarity
| Class                   | Model                                      | Effects and audio                                                            |
| ----------------------- | ------------------------------------------ | ---------------------------------------------------------------------------- |
| Common                  | One shared kit mesh per biome              | Ambient leaf drift, standard fall sound                                      |
| Uncommon                | Shared mesh, unique canopy material        | One small ambient particle                                                   |
| Rare                    | Unique silhouette                          | Soft glow, falling leaves, fall dust, distinct sting                         |
| Secret                  | Unique tree model                          | Distance beacon column, arrival effect, hero fall, announcement horn         |
| Colossal                | Huge hero model with damage-stage variants | Ground tremor, light pillar, stage effects, collapse, stump with column beam |
| Mutation transformation | Mutated look                               | One transformation moment on planting                                        |

**Production priority:** 1 Tree of Life + shared colossal kit · 2 falls and stump drops · 3 six Secret trees · 4 six mutation transformations · 5 six Rare trees · 6 biome environment kits · 7 Uncommon variants · 8 Common kits.

## Items
Axes: Basic, Stone, Arcane, Obsidian, Supreme, Amber · Stations: Wooden, Iron, Amethyst, Diamond, Celestial · Run Multiplier levels 1–8 on one stand · six totems · bat and shovel free for everyone · plot: fence, planting ground, Expand Plot signboard, pedestals.

## Mutation looks
Stormbark: blue storm, lightning veins · Crimson: red sky/moon, red foliage · Gilded: golden rain, metallic leaves · Windborne: swirling wind, drifting leaves · Notorious: chain wraps, scarred bark · Celestial: stars, luminous canopy · Corrupted: DEFERRED.

## Specimen card
Rarity label → name (mutation, size, species) → income/s → "1 in N" line. Notorious adds "Stolen ×N". Wild rare trees show the card when targeted.

## Index and pet UI assets (owner-approved design, 2026-12-17)
- Tree Index: per-species UI image/rendered model; locked silhouette/obscured model; unlocked detail panel.
- Pet Index: per-pet icon/model; locked silhouette; unlocked detail panel. Do not create pet assets/species until pet content is approved.
- Equipped-pet HUD: compact pet icon/card with name, rarity and passive benefit; capacity OPEN.
- UI inspiration: owner screenshot selects only Shop, Index, bottom-left currency and right-side Animals/equipped-pet area. See [[Tree Index, Pet Index and HUD Specification]].

## APPROVED content
Eggs: Wild (Common), Enchanted (Uncommon), Ancient (Rare), Primal (Rare), Mystic (Legendary), Eternal (Mythic). Pets not designed.

## Asset checklists
- **Animations:** swing axe, swing bat, carry (idle/walk), hauling loop, ragdoll and fling, plant, shovel, colossal stages and collapse
- **UI:** HUD (coins, +rate, carry, bat button, objective arrow, boost indicator, Leave), toast, specimen card, four shop windows, Robux catalog, seed machine panel, pedestal tooltip, Tree Index, Pet Index, equipped-pet HUD, boards, goals, offline earnings toast
- **Audio:** chop hit, tree fall, pickup, bat swing/hit, fling, lobby entry, convert tick, plant, income tick, purchase, four weather stings, spectacle horn, colossal stage sounds, discovery chime, hud taps, map's background audio.
- **VFX:** hit sparks, fall dust, Greedmark beacon, fling trail, weather, struck-area indicator, totem radius ring, colossal pillar + tremor, mutation transformations
- **Models:** biome kits, trees, stumps, seeds, axes, bat, shovel, stations, seed machine, shops, fence and sign, totems, pedestals, Colossal hero models

See [[Asset Pipeline]].
