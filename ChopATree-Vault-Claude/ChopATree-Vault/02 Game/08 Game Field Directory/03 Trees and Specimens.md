---
title: Field Specification - Trees and Specimens
tags: [game, field, trees, specimens, rarity, mutations]
updated: 2026-12-27
authority: Master Guide v1.4; Decisions D39, D49, D56-D62
---

# Field 03 — Trees and Specimens

> [!important] Purpose
> This page holds the ordinary tree data tables, rarity and size probabilities, income multipliers, mutation matrix, species roster, event-specimen distinction and specimen-card fields. A tree's design values do not prove that its spawn, damage, income or UI is implemented.

## 1. Ordinary rarity ladder, tree stats and per-biome spawn pool

Both trees and pets use the ordinary rarity order **Common → Uncommon → Rare → Legendary → Mythical → Secret**. Secret is the distinct highest ordinary rarity. Colossal is an event outcome, not an ordinary rarity.

| Ordinary rarity | Tree HP multiplier | Base-income multiplier | Status |
|---|---:|---:|---|
| Common | ×1.00 | ×1.00 | APPROVED |
| Uncommon | ×1.25 | ×1.25 | APPROVED |
| Rare | ×1.50 | ×1.75 | APPROVED |
| Legendary | ×2.00 | ×2.50 | APPROVED |
| Mythical | ×3.00 | ×3.50 | APPROVED |
| Secret | ×4.00 | ×5.00 | APPROVED |

### Per-biome slot delay and weighted tree selection (D62)

When a tree is chopped, the living tree leaves its spawn slot and the vacancy timer begins immediately. Once the fixed delay for that biome expires, the server rolls the slot's per-biome weighted pool. The roll selects one of the six ordinary rarities or a Colossal Tree Event. A new tree/event occupies the same slot. This replacement is independent of the earlier stump's status: the stump may still be on the ground, may have been picked up, may have been delivered, or may have expired.

| Biome tier | Biome | Vacancy delay | Common | Uncommon | Rare | Legendary | Mythical | Secret | Colossal Event |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | Mossroot Glade | OPEN | OPEN | OPEN | OPEN | OPEN | OPEN | OPEN | OPEN |
| 2 | Emberleaf Woods | OPEN | OPEN | OPEN | OPEN | OPEN | OPEN | OPEN | OPEN |
| 3 | Sunscar Dunes | OPEN | OPEN | OPEN | OPEN | OPEN | OPEN | OPEN | OPEN |
| 4 | Glimmervault | OPEN | OPEN | OPEN | OPEN | OPEN | OPEN | OPEN | OPEN |
| 5 | Moonwhisper Grove | OPEN | OPEN | OPEN | OPEN | OPEN | OPEN | OPEN | OPEN |
| 6 | Seraph Haven | OPEN | OPEN | OPEN | OPEN | OPEN | OPEN | OPEN | OPEN |

The exact six delays and per-biome probabilities remain OPEN. The 15-second delay mentioned by the owner was an example, not a final value. Every biome's seven-outcome probability row must total 100%. The former uniform D58 spawn percentages are historical only and are superseded by D62. D58's HP and base-income multipliers above remain approved.

The server performs every roll. Clients cannot request a spawn or choose the selected rarity/event. Pet hatch odds and pet benefits remain OPEN and are not inferred from tree spawns.

## 2. Base tree formulas

For biome tier t from 1 to 6:

- Common Small base income rate: **R(t) = 125^(t − 1)** coins per second.
- Base tree HP: **HP(t) = 50 × 3^(t − 1)**.
- Axe damage by axe tier a: **Damage(a) = 10 × 3^(a − 1)**.
- Standard swing cooldown: **0.6 seconds**, unless a separately approved server latency-tolerance rule changes validation behavior.

Axe eligibility for an ordinary tree is **axeTier ≥ treeTier − 1** (D56). The server supplies damage from Config, clamps applied damage to the tree's remaining HP and never trusts client-reported damage or overkill.

## 3. Size rolls

Size is rolled **once when the seed is planted** and is then locked for that specimen. A player cannot reroll an already-planted tree by replanting it, changing the display or manipulating a client request.

| Size | Income multiplier | Base probability (Luck ×1) | Luck ×2 probability |
|---|---:|---:|---:|
| Small | ×1.00 | 80.0% | 66.7% |
| Medium | ×1.50 | 15.0% | 25.0% |
| Large | ×2.50 | 4.5% | 7.5% |
| Gigantic | ×5.00 | 0.5% | 0.8% |
| **Total** | — | **100%** | **100%** |

- The paid Luck product affects only fresh seeds planted while the boost is active.
- Weather and paid Luck are alternative size-luck sources. The **single largest applicable value** is used; the sources do not multiply together.
- Size luck does not change ordinary tree spawn rates, mutation chance, movement or combat.
- The average size multiplier is **×1.16** at Luck ×1 and approximately **×1.27** at Luck ×2, about a **9.5%** average increase for trees planted during the boost.
- Displayed odds must match the actual server probability tables. A visible 1-in-N value must be derived from the real table, not hand-entered marketing text.

## 4. Mutation income matrix

Distinct mutation types can coexist on one tree. Each distinct type multiplies the tree's income; duplicate copies of the same type count only once.

| Mutation | Common | Uncommon | Rare | Legendary | Mythical | Secret |
|---|---:|---:|---:|---:|---:|---:|
| Windborne | ×1.50 | ×1.55 | ×1.60 | ×1.65 | ×1.70 | ×1.75 |
| Gilded | ×2.00 | ×2.10 | ×2.20 | ×2.30 | ×2.40 | ×2.50 |
| Stormbark | ×3.00 | ×3.20 | ×3.40 | ×3.60 | ×3.80 | ×4.00 |
| Crimson | ×4.00 | ×4.30 | ×4.60 | ×4.90 | ×5.20 | ×5.50 |
| Notorious | ×1.25 | ×1.30 | ×1.35 | ×1.40 | ×1.45 | ×1.50 |

The Common column preserves D24. The rarity-specific values were finalized under the 2026-12-26 delegated decisions (D49). The complete income-modifier product is capped **after multiplication**:

**EffectiveModifier = min(40, rarityMultiplier × sizeMultiplier × mutationProduct × (1 + applicableTotemBonus))**

The ×40 limit applies to the **whole modifier product**, not just the mutation subtotal.

### Notorious

Notorious is awarded after **two qualifying completed thefts of the same specimen**, subject to D57:
- a qualifying theft requires a successful bat-hit transfer and successful lobby delivery;
- each unordered player pair contributes at most one counted theft in a rolling 30-minute window, in either direction;
- physical theft remains possible during that window, but Notorious and stolen-board progression credit are suppressed for that pair during the window.

### Celestial — Colossal-only

Celestial is not an ordinary mutation-matrix row. It is exclusive to the Colossal event specimen and uses the fixed combined factor:

**Colossal base × locked Gigantic size × Celestial factor = 3 × 5 × 2.5 = ×37.5**

Ordinary weather mutations do not also apply to that Colossal specimen.

## 5. Species roster

| Tier | Biome | Common | Uncommon | Rare | Legendary | Mythical | Secret |
|---:|---|---|---|---|---|---|---|
| 1 | Mossroot Glade | Moss Oak | Fernbark | Dewbirch | OPEN | OPEN | Elder Mossroot |
| 2 | Emberleaf Woods | Cinder Maple | Russet Elm | Flameash | OPEN | OPEN | Phoenix Bough |
| 3 | Sunscar Dunes | Dune Palm | Sandcedar | Oasis Date | OPEN | OPEN | Mirage Baobab |
| 4 | Glimmervault | Quartz Pine | Geode Spruce | Prism Fir | OPEN | OPEN | Prism Colossus |
| 5 | Moonwhisper Grove | Dusk Willow | Moonpetal | Whisperbark | OPEN | OPEN | Eclipse Yew |
| 6 | Seraph Haven | Halo Poplar | Dawn Aspen | Cloudbloom | OPEN | OPEN | Tree of Life |

Legendary and Mythical ordinary species names remain OPEN owner-led content. Do not invent names.

## 6. Mutation appearance references

The current identity/visual references are:
- **Windborne / Galewind:** swirling wind and drifting leaves.
- **Gilded / Midas Rain:** golden rain and metallic leaves.
- **Stormbark / Thunderstorm:** blue storm, lightning and electric veins.
- **Crimson / Bloodmoon:** red sky and moon, red foliage. Its future event treatment requires reconciliation with the new Bloodmoon event direction.
- **Notorious:** chain wraps and scarred bark.
- **Celestial:** stars and a luminous canopy on the Colossal specimen.

The owner/modelers create visuals, animations and VFX under D38. These descriptions do not authorize AI creation of visual assets.

## 7. Rarity presentation standard

| Rarity | Approved direction |
|---|---|
| Common | Shared low-cost tree kit per biome; low-cost ambient effects |
| Uncommon | Shared base mesh with distinct canopy material and one small particle |
| Rare | Unique silhouette and restrained glow/fall effects |
| Legendary | Species and visual/effect standard OPEN until owner content is supplied |
| Mythical | Species and visual/effect standard OPEN until owner content is supplied |
| Secret | Highest ordinary rarity; strongest distinct visual design, attributes/passive treatment and VFX package; species-specific details remain open |
| Colossal event | One separate Tree of Life hero model and shared Colossal kit; never a Secret-rarity variant |

## 8. What is a specimen?

A **specimen** is the particular tree/stump/seed identity that is carried through the game loop. It is not just a display card. The specimen carries the tree's relevant identity and provenance, including its species, ordinary rarity or event classification, locked size, mutation records and unique identity where required for safe inventory movement. The same specimen moves through the stump → inventory → seed/conversion → planted-tree pipeline; the game must not duplicate it during transfer.

The exact profile serialization field layout must match the real Data schema. This page defines logical content, not permission to migrate live player data.

## 9. Specimen card — exact displayed information

A **specimen card** is a compact UI information card that represents one specimen. It is not a physical pedestal and it does not itself store, plant or generate the tree.

Display order from the Master Guide:
1. Rarity label.
2. Name, composed from mutation, size and species.
3. Income per second.
4. The 1-in-N line, calculated from the actual approved probability tables.

Additional behavior:
- Notorious specimens add a **Stolen ×N** badge.
- At most **12 cards** draw at once.

The Tree Index detail panel is a different UI surface: it shows species name, description, first-discovery UTC date/time, rarity and general base passive income per second, excluding mutations, totems, player-specific bonuses and temporary multipliers. See [[11 Index and Showcase]].

## 10. Sources and dependencies

- [[02 Game/00 Overview/Nugget Concept Master Guide|Master Guide v1.4]] §§4 (S2, S10, S15, S18), 5.3, 5.5–5.7, 8.1–8.5.
- [[02 Game/06 Decisions and Governance/Decisions|Decisions]] D39, D49 and D56-D62.
- [[03 Development/02 Phase 1 - Core Vertical Slice/07 Economy Engineering/Economy Values|Economy Values]] — supporting calculation record; do not use its superseded Bloodmoon ordinary-weather status.
- [[02 Biomes]], [[04 Stump Extraction and Combat]], [[05 Plots and Growth]], [[07 Weather and Events]], [[11 Index and Showcase]].
