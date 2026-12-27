---
title: Content Registry
tags:
  - game
  - content
  - assets
created: 2026-12-12
updated: 2026-12-27
authority: Nugget Concept Master Guide v1.4; owner decisions D39-D62
---

# Content Registry

> [!important] Current authority
> [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]] governs all design rules. This registry tracks content identity and asset state. A named or approved asset requirement is not evidence that an asset has been created, imported, integrated or verified.

## Status vocabulary

- **Design APPROVED:** owner has approved the content/category/rule.
- **OPEN production:** owner will provide the detailed content or design later. Do not invent content.
- **DRAFT:** proposal only; not final.
- **Not started / In progress / Imported / Integrated / Verified:** asset-production pipeline states. These describe actual asset work, not design approval.

## Biomes, tree species and hidden totems

| Biome tier | Biome | Common | Uncommon | Rare | Legendary | Mythical | Secret | Hidden totem |
|---:|---|---|---|---|---|---|---|---|
| 1 | Mossroot Glade | Moss Oak | Fernbark | Dewbirch | OPEN | OPEN | Elder Mossroot | Mossroot Idol |
| 2 | Emberleaf Woods | Cinder Maple | Russet Elm | Flameash | OPEN | OPEN | Phoenix Bough | Emberleaf Pillar |
| 3 | Sunscar Dunes | Dune Palm | Sandcedar | Oasis Date | OPEN | OPEN | Mirage Baobab | Sunscar Obelisk |
| 4 | Glimmervault | Quartz Pine | Geode Spruce | Prism Fir | OPEN | OPEN | Prism Colossus | Glimmervault Spire |
| 5 | Moonwhisper Grove | Dusk Willow | Moonpetal | Whisperbark | OPEN | OPEN | Eclipse Yew | Moonwhisper Shrine |
| 6 | Seraph Haven | Halo Poplar | Dawn Aspen | Cloudbloom | OPEN | OPEN | Tree of Life | Seraph Crown |

The six ordinary rarity tiers are **Common, Uncommon, Rare, Legendary, Mythical, Secret**. The Legendary and Mythical tree names have not yet been supplied; keep them OPEN. The Colossal Tree Event remains a distinct event classification, not an ordinary rarity; D62 makes it a selectable event outcome in each biome's per-slot weighted spawn pool.

## Approved rarity order

| Order | Rarity | Tree system | Pet system |
|---:|---|---|---|
| 1 | Common | APPROVED | APPROVED |
| 2 | Uncommon | APPROVED | APPROVED |
| 3 | Rare | APPROVED | APPROVED |
| 4 | Legendary | APPROVED | APPROVED |
| 5 | Mythical | APPROVED | APPROVED |
| 6 | Secret | APPROVED — distinct highest rarity | APPROVED — distinct highest rarity |

The former uniform D58 tree spawn percentages are superseded by D62. Each biome now requires its own fixed respawn delay and seven-outcome weighted probability row (six ordinary rarities plus Colossal Event); all exact values remain OPEN, and each row must total 100%. The owner's 15-second delay was an example only. Tree HP/income multipliers remain approved in Master Guide §5.6/Field 03. Pet hatch probabilities and benefits remain owner-led OPEN production.

## Tree and event visual standard

| Category | Current approved direction | Asset state |
|---|---|---|
| Common | Shared low-cost tree kit per biome | Not started / asset status requires verification |
| Uncommon | Shared base mesh with distinct canopy/material detail | Not started / asset status requires verification |
| Rare | Distinct silhouette and restrained effects | Not started / asset status requires verification |
| Legendary | Visual standard and species content not yet supplied | OPEN production |
| Mythical | Visual standard and species content not yet supplied | OPEN production |
| Secret | Highest ordinary rarity; unique strong visual design, attributes/passive treatment and overall VFX package | OPEN by species; asset status requires verification |
| Colossal Tree Event | Separate event hero content and one weighted spawn-pool outcome per biome slot; ~20-second tremor/beam warning, five stages (arrival, 70% bark, 40% branches, 15% roots, collapse), dramatic fall, valuable stump with column beam, Tree of Life hero model + shared Colossal kit; not an ordinary rarity tier | Final owner-approved event design and D62 pool classification; per-biome probabilities/delay OPEN; asset creation/integration/verification remain separate and must be evidenced |
| Mutation transformation | Per-mutation visual transformation when applicable | Asset state requires verification |

## Approved shop locations and shop scope

Four in-world shop placements are approved:
1. Axe Shop.
2. Egg Shop.
3. Speed Multiplier Shop.
4. Equipment Shop.

Only placement is approved. Shop interfaces/layouts/windows are not approved. The purchase-processing capability is approved, but each shop's contents and prices need owner approval unless specifically final in the Master Guide/Economy. Totems are not Equipment Shop stock; they are hidden in biome locations.

## Egg names and category mapping — APPROVED

| Egg name | Rarity | Name status | Contents | Visual design |
|---|---|---|---|---|
| Wild | Common | APPROVED | OPEN owner-led production | Not designed |
| Enchanted | Uncommon | APPROVED | OPEN owner-led production | Not designed |
| Ancient | Rare | APPROVED | OPEN owner-led production | Not designed |
| Primal | Legendary | APPROVED | OPEN owner-led production | Not designed |
| Mystic | Mythical | APPROVED | OPEN owner-led production | Not designed |
| Eternal | Secret | APPROVED | OPEN owner-led production | Not designed |

Egg names and rarity mapping are approved. Do not create draft egg contents, pet contents or new pet suggestions in this registry until the owner supplies them.

## Pets — OPEN owner-led production

The six-tier pet rarity ladder is approved. Pet species, visual designs, passive abilities, values, acquisition/egg contents, odds and equip capacity remain OPEN. The Pet Index/equipped-pet presentation is a separate approved UI direction; do not fabricate entries or content.

## Items and price source

- **Axe items and final prices:** [[../03 Economy and Progression/Economy|Economy]] §2.
- **Integrated six-level hauling/speed progression:** Master Guide §5.9 and Economy §3; six upgrade rows, output and movement formulas are approved under D51. Implementation/runtime remains separate.
- **Totem names/effects and values:** Master Guide §5.12, Economy §5 and Field 08. Prices, income bonuses, cooldowns, offline extensions and logical ownership limits are approved; physical map locations/radii and actual coverage remain UNVERIFIED.
- **Egg names:** this registry; egg contents/prices remain OPEN.
- **Coin packs:** Master Guide §6.1/§6.4 and Economy §6; D52 payout formula/minimum/overflow handling is approved as design; Product IDs, UI, activation and live grant integration remain gated.
- **Shop placements/UI status:** Master Guide v1.4 §3 and §5.13.

## Mutation looks

The currently named mutation identities remain:
- Stormbark: blue storm/lightning visual language.
- Crimson: red sky/moon and red foliage.
- Gilded: golden rain and metallic leaves.
- Windborne: swirling wind and drifting leaves.
- Notorious: chain wraps/scarred bark.
- Celestial: luminous/starry event-related appearance.

These descriptions are legacy visual references. The owner-approved numerical mutation multipliers stack multiplicatively and differ by tree rarity. Do not assign a universal numerical value from the old single-value table to every rarity.

## Approved audio cue inventory — OPEN FOR ASSET PRODUCTION

The owner approved the audio cue inventory below. Asset files, sound IDs, rights/licence evidence, final mix levels and integration have not thereby been completed.

- Chop hit.
- Tree fall.
- Stump pickup.
- Bat swing.
- Bat hit.
- Fling.
- Lobby entry / automatic stump storage.
- Seed conversion tick.
- Plant.
- Income tick.
- Purchase.
- Four weather stings.
- Spectacle horn.
- Colossal event stage sounds.
- Discovery chime.
- HUD tap sounds.
- Map background audio.

**Chop echo — DRAFT proposal:** local-only playback for the individual player whose validated swing triggers it; not replicated to other players. Suggested starting sound is a short low wooden resonance with a subtle echo tail, quieter than the normal chop impact. Suggested trigger remains every fifth accepted swing on Tier 5–6 biome trees, pending owner review of the exact sound and trigger.

## Remaining asset checklists

- **Animations:** swing axe, swing bat, stump carry idle/walk, hauling pose/loop, ragdoll/fling, plant, Colossal event stages/collapse.
- **UI assets:** HUD, toasts, specimen/tree cards, Index screens, leaderboard display, future shop interfaces (NOT APPROVED yet), Pet Index/equipped-pet presentation (design approved; content open).
- **VFX:** hit/fall effects, Greedmark beacon, fling trail, weather/struck area, totem cues, Colossal event pillar/tremor/stages, mutation transformations.
- **Models:** biome kits, ordinary trees by rarity, stumps, seeds, axes, bat, shovel, hauling station, seed machine, four shop buildings, hidden totems, Colossal event hero assets.

Visual models, placement, animation and VFX remain owner/modeler work under D38. Use the appropriate asset review and approval workflow before importing, uploading or saving assets.
