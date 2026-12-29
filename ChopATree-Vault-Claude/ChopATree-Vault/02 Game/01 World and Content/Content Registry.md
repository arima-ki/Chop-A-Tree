---
title: Content Registry
tags:
  - game
  - content
  - assets
created: 2026-12-12
updated: 2026-12-29
authority: Steal a Stump Master Guide v1.5; owner decisions D39-D79
---

# Content Registry

> [!important] Current authority
> [[02 Game/00 Overview/Nugget Concept Master Guide|Steal a Stump Master Guide v1.5]] governs all design rules. This registry tracks content identity and asset state. A named or approved asset requirement is not evidence that an asset has been created, imported, integrated or verified.

## Status vocabulary

- **Design APPROVED:** owner has approved the content/category/rule.
- **OPEN production:** owner will provide the detailed content or design later. Do not invent content.
- **DRAFT:** proposal only; not final.
- **Not started / In progress / Imported / Integrated / Verified:** asset-production pipeline states. These describe actual asset work, not design approval.

## Biomes, tree species and hidden totems

| Biome tier | Biome | Common | Uncommon | Rare | Legendary | Mythical | Secret | Hidden totem |
|---:|---|---|---|---|---|---|---|---|
| 1 | Woodland | Moss Oak | Fernbark | Dewbirch | **Thorncrown Oak** | **Elderlight Yew** | The Worldroot | Mossroot Idol |
| 2 | Autumn Grove | Cinder Maple | Russet Elm | Flameash | **Copperflame Maple** | **Saffronveil Elm** | **The Last Ember** | Emberleaf Pillar |
| 3 | Sandstone Valley | Dune Palm | Sandcedar | Oasis Date | **Sirocco Acacia** | **Sunspire Tamarisk** | The Sunken Sun | Sunscar Obelisk |
| 4 | Crystal Peaks | Quartz Pine | Geode Spruce | Prism Fir | **Facetspire Pine** | **Starlattice Yew** | The Shattered Crown | Glimmervault Spire |
| 5 | Twilight Forest | Dusk Willow | Moonpetal | Whisperbark | **Gloamthorn Willow** | **Eclipseveil Cypress** | Evernight | Moonwhisper Shrine |
| 6 | Heaven's Garden | Halo Poplar | Dawn Aspen | Cloudbloom | **Suncrest Laurel** | **Empyrean Cypress** | Icarus' Promise | Seraph Crown |

The six ordinary rarity tiers are **Common, Uncommon, Rare, Legendary, Mythical, Secret**. D68 approves the five existing ordinary Secret names; D78 approves all six Legendary names, all six Mythical names and the Autumn Grove Secret name (**The Last Ember**), completing the ordinary species-name roster. **Tree of Life** remains the Heaven's Garden Colossal, a separate event-only grade above Secret and not an ordinary tree-slot outcome. The six ordinary spawn outcomes and per-biome odds remain in Field 03; the Colossal event schedule remains D64.

### Approved ordinary tree concept identities — D78

| Biome | Rarity | Approved species name | Approved concept identity |
|---|---|---|---|
| Woodland | Legendary | **Thorncrown Oak** | Ancient oak with a broad crown of upward-reaching thorn-like branches and moss-heavy limbs. |
| Woodland | Mythical | **Elderlight Yew** | Ancient yew with a tall sculptural trunk, arching roots and luminous foliage clusters. |
| Autumn Grove | Legendary | **Copperflame Maple** | Broad maple with a flame-shaped canopy and layered copper-red foliage. |
| Autumn Grove | Mythical | **Saffronveil Elm** | Towering elm with sweeping branches and layered curtains of golden-orange foliage. |
| Autumn Grove | Secret | **The Last Ember** | Ancient fire-survivor tree with a dark trunk contrasted against a brilliant ember-colored crown. |
| Sandstone Valley | Legendary | **Sirocco Acacia** | Wind-sculpted acacia with a broad uneven canopy and roots gripping exposed sandstone. |
| Sandstone Valley | Mythical | **Sunspire Tamarisk** | Towering desert tree with multiple upward-reaching crowns and a sculptural trunk. |
| Crystal Peaks | Legendary | **Facetspire Pine** | Pine with sharply defined tiered branches resembling naturally formed crystal spires. |
| Crystal Peaks | Mythical | **Starlattice Yew** | Tree with intricate lattice-like branches and star-shaped crystalline structures throughout its crown. |
| Twilight Forest | Legendary | **Gloamthorn Willow** | Twisted willow with arching branches, hanging foliage and thorn-like branch formations. |
| Twilight Forest | Mythical | **Eclipseveil Cypress** | Towering cypress whose upper branches curve outward like a vast veil around its crown. |
| Heaven's Garden | Legendary | **Suncrest Laurel** | Majestic laurel with a balanced radiant crown and upward-reaching branches. |
| Heaven's Garden | Mythical | **Empyrean Cypress** | Graceful towering cypress with a tall silhouette and layered cloud-like upper branches. |

The concept identities are approved high-level direction only. Final geometry, palette, materials, textures, effects, dimensions and 3D asset production remain owner/modeler work; this approval does not mean any model exists or has been integrated.

### Six biome-native Colossal variants — APPROVED D64; names revised by D68

| Home biome | Colossal identity | Share after global Colossal success | Actual chance per UTC hour | Base-income multiplier | D77 size roll | Target usable-biome footprint |
|---|---|---:|---:|---:|---:|---:|
| Woodland | The Mother Tree | 40% | 2.00% | ×3.00 | size roll (D77) | 30% |
| Autumn Grove | The Crimson Harvest | 25% | 1.25% | ×3.25 | size roll (D77) | 32% |
| Sandstone Valley | The Living Oasis | 15% | 0.75% | ×3.50 | size roll (D77) | 34% |
| Crystal Peaks | The Crystal Heart | 10% | 0.50% | ×3.75 | size roll (D77) | 36% |
| Twilight Forest | The Nightwing Bloom | 7% | 0.35% | ×4.00 | size roll (D77) | 38% |
| Heaven's Garden | **Tree of Life** | 3% | **0.15%** | **×4.25** | **size roll (D77)** | **40%** |

The global Colossal trigger is 5% once per UTC hour. The variant shares are conditional on that trigger succeeding and total 100%; the actual hourly chance is 5% multiplied by the listed share. Tree of Life is the rarest, highest-income Colossal. Each variant uses a fixed event anchor at the far end of its home biome, in front of that biome's gate. This is an event anchor, not an ordinary random spawn point.

The percentage is a target projected ground footprint measured against usable biome ground area, not a confirmed fit or a model volume. Actual model bounds, gate approach, attack perimeter, escape paths and mobile performance must be checked after the owner/modelers supply the six assets and the repaired map is integrated. The AI does not create the models, visuals or effects.

## Lobby Stump Floor-Drop (Reciprocal Exchange) — APPROVED D66 (design only)

- A stump must first be carried into the lobby and automatically stored under S6.
- Its owner may then public-drop that one stored specimen in the safe lobby; another player may claim the same unique specimen.
- Players may repeat separate item drops/claims to reciprocate. This is not a paired trade function, auction, shop, market listing or guaranteed exchange.
- No specimen model, visual treatment or special exchange UI is approved here. Exact lobby zone, claim/reclaim and lifetime/cleanup behavior remain OPEN under C52.
- This is a gameplay/content rule only; it does not approve a new stump model, visual treatment or separate exchange UI.

## Approved rarity order

| Order | Rarity | Tree system | Pet system |
|---:|---|---|---|
| 1 | Common | APPROVED | APPROVED |
| 2 | Uncommon | APPROVED | APPROVED |
| 3 | Rare | APPROVED | APPROVED |
| 4 | Legendary | APPROVED | APPROVED |
| 5 | Mythical | APPROVED | APPROVED |
| 6 | Secret | APPROVED — distinct highest rarity | APPROVED — distinct highest rarity |

D62-D63 supersede the former uniform D58 spawn percentages. Every biome has a fixed **15-second** logical-slot vacancy timer and one weighted categorical roll across exactly six ordinary outcomes: Common, Uncommon, Rare, Legendary, Mythical and Secret. The finalized per-biome percentages and normalized calculation are in Master Guide §5.6 and Field 03; every row totals 100.000%, and all six outcomes are non-zero. D58's former percentages are retained only as the Tier 1 calibration weights. Colossal is excluded from ordinary tree-slot rolls and is handled by D64's separate globally synchronized UTC-hour event. Ordinary pet hatch probabilities and passive benefits are approved by D75 and detailed in Field 13. Bonus-trait selection weights, duplicate handling and complete player-specific final-outcome odds remain implementation dependencies.

## Tree and event visual standard

| Category | Current approved direction | Asset state |
|---|---|---|
| Common | Shared low-cost tree kit per biome | Not started / asset status requires verification |
| Uncommon | Shared base mesh with distinct canopy/material detail | Not started / asset status requires verification |
| Rare | Distinct silhouette and restrained effects | Not started / asset status requires verification |
| Legendary | Six species names and high-level concept identities approved by D78; final model geometry, visual execution and effects remain owner/modeler production | Names/concepts APPROVED by D78; models/assets not supplied or verified |
| Mythical | Six species names and high-level concept identities approved by D78; final model geometry, visual execution and effects remain owner/modeler production | Names/concepts APPROVED by D78; models/assets not supplied or verified |
| Secret | Six ordinary Secret names approved across D68 and D78; The Last Ember's high-level concept identity approved by D78; final models, attributes/passive treatment and VFX remain owner/modeler production | Names/concepts APPROVED; models/assets not supplied or verified |
| Colossal Tree Events | Six biome-native event variants above Secret, one globally selected variant at each successful D64 UTC-hour roll; ~20-second warning, five stages (arrival, 70% bark, 40% branches, 15% roots, collapse), dramatic fall, valuable stump/column beam. Each has a fixed end-of-biome anchor; footprint targets rise from 30% to 40% of usable biome area. Tree of Life is the Heaven's Garden variant and the rarest/highest-income Colossal. | D64's event values remain unchanged; D68 approves the current Colossal names. Actual model dimensions, anchor positions, map fit, event HP and runtime remain separate/gated. AI does not create assets. |
| Mutation transformation | Per-mutation visual transformation when applicable | Asset state requires verification |

## First-session physical asset schedule — APPROVED D65

The owner/modeler asset schedule includes:
- **Branch conversion:** one Branch Converter in front of each plot/base, preserving the existing D4 arrangement and 3-second stump-to-Branch conversion.
- **Hauling:** the corresponding hauling station on the opposite side of the Branch Converter, as directed by D65.

These placements support the first-session chop-to-plant path and the first optional exploration prompt after planting. D65 partially supersedes D36's earlier deferral of these asset categories. Owner/modelers create, import and place the physical assets under D38. Actual asset files, positions, hierarchy/interfaces and integration status remain unverified until supplied and inspected. This is not authorization for ChatGPT to create or place assets, and it does not approve shop UI.

## First-session physical asset schedule — APPROVED D65

The owner/modeler asset schedule includes:
- **Branch conversion:** one Branch Converter in front of each plot/base, preserving the existing D4 arrangement and 3-second stump-to-Branch conversion.
- **Hauling:** the corresponding hauling station on the opposite side of the Branch Converter, as directed by D65.

These placements support the first-session chop-to-plant path and the first optional exploration prompt after planting. D65 partially supersedes D36's earlier deferral of these asset categories. Owner/modelers create, import and place the physical assets under D38. Actual asset files, positions, hierarchy/interfaces and integration status remain unverified until supplied and inspected. This is not authorization for ChatGPT to create or place assets, and it does not approve shop UI.

## Approved shop locations and shop scope

Four in-world shop placements are approved:
1. Axe Shop.
2. Egg Shop.
3. Speed Multiplier Shop.
4. Equipment Shop.

Only placement is approved. Shop interfaces/layouts/windows are not approved. The purchase-processing capability is approved, but each shop's contents and prices need owner approval unless specifically final in the Master Guide/Economy. Totems are not Equipment Shop stock; they are hidden in biome locations.

## Ordinary Egg Shop catalogue — APPROVED (D75)

| Egg | Egg category | Common pet | Rare pet | Legendary pet | Mythical pet | Secret pet |
|---|---|---|---|---|---|---|
| Wild | Common | Acorn Mouse | Mossback Toad | Verdant Stag | Elderbloom Owl | Worldroot Guardian |
| Enchanted | Uncommon | Dewdrop Fawn | Moonpetal Moth | Glowcap Fox | Willowlight Sprite | Enchanted Warden |
| Ancient | Rare | Rootback Turtle | Amber Lynx | Runestone Ram | Fossil Crown Stag | Elderstone Behemoth |
| Primal | Legendary | Emberpaw Wolf | Thunderhorn Elk | Ironbark Bear | Sunscale Drake | Stormcrest Eagle |
| Mystic | Mythical | Dreamroot Dryad | Aurora Serpent | Starveil Kitsune | Moonfire Phoenix | Celestial Kirin |
| Eternal | Secret | Everbound Guardian | Chrono Wyrm | Astral Behemoth | Eclipse Sovereign | Voidbloom Dragon |

The six category names and mappings remain approved. All five pet outcomes for each ordinary egg, their rarities, hatch odds and passive systems are approved by D75 and detailed in [[../08 Game Field Directory/13 Eggs and Pets]]. Egg visual assets are not designed. The Egg Shop building placement is approved; its interface and screen layout are not.

## Ordinary pets — DESIGN APPROVED / VISUAL ASSETS OPEN (D75)

All 30 ordinary pets, egg mappings, pet rarity assignments, signature passive values, check chances, cooldowns, effect durations, bonus-trait rules and hatch odds are APPROVED by D75. Complete details are in [[../08 Game Field Directory/13 Eggs and Pets]].

| Egg | Common | Rare | Legendary | Mythical | Secret |
|---|---|---|---|---|---|
| Wild | Acorn Mouse | Mossback Toad | Verdant Stag | Elderbloom Owl | Worldroot Guardian |
| Enchanted | Dewdrop Fawn | Moonpetal Moth | Glowcap Fox | Willowlight Sprite | Enchanted Warden |
| Ancient | Rootback Turtle | Amber Lynx | Runestone Ram | Fossil Crown Stag | Elderstone Behemoth |
| Primal | Emberpaw Wolf | Thunderhorn Elk | Ironbark Bear | Sunscale Drake | Stormcrest Eagle |
| Mystic | Dreamroot Dryad | Aurora Serpent | Starveil Kitsune | Moonfire Phoenix | Celestial Kirin |
| Eternal | Everbound Guardian | Chrono Wyrm | Astral Behemoth | Eclipse Sovereign | Voidbloom Dragon |

**Asset state:** all pet/egg models, icons, visual designs, rigs and animations remain owner/modeler-supplied. Design approval does not prove assets exist, are imported, integrated or verified.

**Still open:** maximum equipped pets, inventory capacity/overflow, duplicate-pet handling, exact hatch presentation/duration and mutation-passive target/Tree Index integration. These must be specified separately before implementation.

## Items and price source

- **Axe items and final prices:** [[../03 Economy and Progression/Economy|Economy]] §2.
- **Integrated six-level hauling/speed progression:** Master Guide §5.9 and Economy §3; six upgrade rows, output and movement formulas are approved under D51. Implementation/runtime remains separate.
- **Totem names/effects and values:** Master Guide §5.12, Economy §5 and Field 08. Prices, income bonuses, cooldowns, offline extensions and logical ownership limits are approved; physical map locations/radii and actual coverage remain UNVERIFIED.
- **Ordinary Egg Shop and pets:** this registry and Field 13; D75 approves the six price bands, personal hourly stock chances, roster, hatch odds and passives. One fixed price per band remains OPEN.
- **Coin packs:** Master Guide §6.1/§6.4 and Economy §6; D52 payout formula/minimum/overflow handling is approved as design; Product IDs, UI, activation and live grant integration remain gated.
- **Shop placements/UI status:** Master Guide v1.5 §3 and §5.13.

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
- Branch conversion tick.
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
- **UI assets:** HUD, toasts, specimen/tree cards, Index screens, leaderboard display, future shop interfaces (NOT APPROVED yet), Pet Index/equipped-pet presentation (design approved; ordinary pet content approved by D75; equip/inventory rules remain open).
- **VFX:** hit/fall effects, Greedmark beacon, fling trail, weather/struck area, totem cues, Colossal event pillar/tremor/stages, mutation transformations.
- **Models:** biome kits, ordinary trees by rarity, stumps, branches, axes, bat, shovel, hauling station, Branch Converter, four shop buildings, hidden totems, Colossal event hero assets.

Visual models, placement, animation and VFX remain owner/modeler work under D38. Use the appropriate asset review and approval workflow before importing, uploading or saving assets.

## Branch item identity — D79 APPROVED

The plantable inventory item is **Branch**, a prepared viable branch cutting that represents the exact unique specimen carried home as a stump. One existing Branch Converter per plot converts one delivered stump into one Branch in the unchanged 3-second background process. Preserve the same specimen ID, species, biome, rarity, mutations and qualifying-returner provenance. The Branch is then free-placed as a Pre-planted Branch, where the unchanged D77 Branch Luck/mutation/watering lifecycle applies. Modelers supply the Branch and Converter assets; no model geometry, palette, materials, animation or VFX are created by ChatGPT. D79 does not claim code, save schema or assets are implemented.
