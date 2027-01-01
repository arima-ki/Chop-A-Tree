---
title: D94 Additive Mutation Income Stacking
tags: [game, economy, mutation, income, balance, d94]
created: 2027-01-01
authority: Master Guide v1.5; Decisions D49, D75, D92-D94
status: DELEGATED FORMULA CHOICE / DOCUMENTED; runtime unverified
---

# D94 — Additive Mutation Income Stacking

## 1. Decision

For ordinary Common-to-Secret trees, distinct mutation bonuses stack additively above ×1.00. They do not multiply one another.

`MutationFactor = 1 + Σ(m_i - 1)`

Where each `m_i` is the approved rarity-specific or pet-sourced multiplier for one distinct mutation present on the specimen.

The ordinary tree income equation remains:

`TreeIncomePerSecond = TierBaseRate × min(40, Rarity × Size × MutationFactor × (1 + TotemBonus))`

The ×40 cap applies after rarity, size, additive mutation factor and applicable totem modifier are combined. No existing individual mutation value, rarity value, size value, totem bonus, biome base rate or cap value is changed by D94.

This is a formula choice explicitly delegated by the owner. The owner supplied and approved the mutation-window and placement clarifications in the same work order. The current Roblox runtime has not been changed or verified.

## 2. Why additive stacking was selected

The current ordinary catalogue contains 14 distinct mutation types: five weather/stump mutations and nine pet-sourced mutations.

If all 14 existing factors were multiplied together, their mutation-only products before the ordinary-tree cap would range from approximately ×292.69 on Common to ×939.03 on Secret. Even a Common Small tree with no totem would immediately exceed the existing ×40 total-tree cap. Every rarity would hit the cap in every tested size/totem combination. That means the player would stop receiving any income benefit from later mutations once the cap was reached.

Additive bonus stacking preserves the full value of a mutation when it is the only mutation, gives each additional distinct mutation a meaningful increase, and delays total-cap saturation at lower rarities and lower size/totem combinations. It retains the existing ×40 ceiling for extreme combinations.

The additive rule is not a simple sum of multiplier labels. The baseline ×1.00 is counted once, so each mutation contributes only its bonus above ×1.00. A single ×2.00 mutation still produces ×2.00, not ×3.00.

## 3. Approved mutation values retained

### Weather / stump mutation values

| Mutation | Common | Uncommon | Rare | Legendary | Mythical | Secret |
|---|---:|---:|---:|---:|---:|---:|
| Windborne | ×1.50 | ×1.55 | ×1.60 | ×1.65 | ×1.70 | ×1.75 |
| Gilded | ×2.00 | ×2.10 | ×2.20 | ×2.30 | ×2.40 | ×2.50 |
| Stormbark | ×3.00 | ×3.20 | ×3.40 | ×3.60 | ×3.80 | ×4.00 |
| Crimson | ×4.00 | ×4.30 | ×4.60 | ×4.90 | ×5.20 | ×5.50 |
| Notorious | ×1.25 | ×1.30 | ×1.35 | ×1.40 | ×1.45 | ×1.50 |

### Pet-sourced mutation values

The pet-sourced values are constant across all six ordinary rarities.

| Mutation | Multiplier |
|---|---:|
| Mossbound | ×1.10 |
| Rootsong | ×1.20 |
| Aurora Veil | ×1.15 |
| Stoneheart | ×1.25 |
| Tempest Crown | ×1.25 |
| Phoenix Ash | ×1.25 |
| Starlit Bloom | ×1.30 |
| Eclipse Mark | ×1.25 |
| Breathfire | ×1.35 |

Celestial ×2.50 is a Colossal-only signature factor. It is not included in this ordinary mutation catalogue or D94 formula. Colossal mutation income remains separate under C61.

## 4. Player example: Gilded + Breathfire + Windborne

The player's example uses the current catalogue identities Midas Rain → Gilded and Galewind → Windborne, together with the pet-sourced Breathfire mutation. The phrase “Windgale” in the discussion is interpreted as the existing Windborne identity; it is not a new mutation name.

| Rarity | Additive MutationFactor | Previous multiplicative product (before cap) |
|---|---:|---:|
| Common | ×2.85 | ×4.05 |
| Uncommon | ×3.00 | ×4.39425 |
| Rare | ×3.15 | ×4.752 |
| Legendary | ×3.30 | ×5.12325 |
| Mythical | ×3.45 | ×5.508 |
| Secret | ×3.60 | ×5.90625 |

For the Rare specimen:

`1 + (2.20 - 1) + (1.35 - 1) + (1.60 - 1) = 3.15`

Tier 3 Rare Large, with no totem:

- Tier 3 Common Small base rate: 100 Coins/second.
- Rare income factor: ×1.75.
- Large size factor: ×2.50.
- Gilded Rare: ×2.20.
- Breathfire: ×1.35.
- Windborne Rare: ×1.60.

`100 × 1.75 × 2.50 × 3.15 = 1,378.125 Coins/second`

The former multiplicative method would produce:

`100 × 1.75 × 2.50 × 2.20 × 1.35 × 1.60 = 2,079 Coins/second`

Both values are before display rounding. The additive result is lower but leaves room for more distinct mutation bonuses to matter.

## 5. Full 14-mutation ceiling comparison

All 14 distinct ordinary mutation types are included in this comparison. The mutation factor shown is the mutation subtotal only; rarity, size and totem are not included yet.

| Rarity | D94 additive factor | Previous multiplicative product before cap |
|---|---:|---:|
| Common | ×9.85 | ×292.69 |
| Uncommon | ×10.55 | ×378.71 |
| Rare | ×11.25 | ×483.39 |
| Legendary | ×11.95 | ×609.58 |
| Mythical | ×12.65 | ×760.33 |
| Secret | ×13.35 | ×939.03 |

### How often the full ×40 cap binds

There are 28 tested ordinary-tree states per rarity: four size outcomes multiplied by seven totem states (no totem, then the six approved bonuses ×0.20/0.30/0.45/0.60/0.80/1.00).

| Rarity | D94 additive: cap reached | Previous multiplication: cap reached |
|---|---:|---:|
| Common | 9 / 28 | 28 / 28 |
| Uncommon | 12 / 28 | 28 / 28 |
| Rare | 18 / 28 | 28 / 28 |
| Legendary | 25 / 28 | 28 / 28 |
| Mythical | 28 / 28 | 28 / 28 |
| Secret | 28 / 28 | 28 / 28 |

The full-stack additive factor can still reach the ×40 cap at high rarities, sizes and totem strengths. The purpose is not to remove the cap. It is to avoid making the cap automatic for every full-mutation build before rarity, size and totems are even considered.

This is an exhaustive deterministic boundary analysis of the 28 combinations per rarity, not a playtest or a simulation of mutation acquisition frequency.

## 6. Mutation lifecycle rules

- A specimen may accumulate multiple distinct mutation types while it is a Pre-planted Branch.
- One mutation type can be attached only once to a specimen.
- If a Branch already has a mutation, a later strike/check for that same mutation is ignored. It cannot duplicate, replace or reroll the mutation.
- Every successful distinct application remains attached permanently to that specimen through watering and growth.
- Accepted watering closes the mutation window. A Watering/Growing specimen cannot be struck or receive another mutation.
- Weather and pet mutation checks require a live server. Missed offline weather/pet checks are not replayed after rejoin.
- Notorious eligibility continues to require the existing two qualifying stump steals before lobby delivery. Under the Pre-planted-only mutation rule, the Notorious mutation is attached when the qualifying Branch first enters Pre-planted state, not at lobby delivery.
- Mutation applications do not create Tree Index discoveries. Under D92, the Tree Index records species only when the qualifying specimen enters Growing and begins passive income.

## 7. Planting placement boundary

Planting remains free placement, not fixed pads. The player may choose any valid point on the ground surface inside their own plot.

Invalid targets include:
- Any point outside the plot's ground footprint.
- Plot walls, vertical faces or other non-ground surfaces.
- The lobby, entrance or any area outside the player's own plot.
- Any position where the full planted specimen footprint would extend outside the plot or overlap invalid/occupied space.

The server must validate plot ownership, Branch ownership, reach, plot-ground bounds, ground-surface contact, capacity, clear space and specimen footprint. Client position claims are not authoritative.

## 8. Keep the systems separate

D93 size luck and D94 mutation income solve different problems.

- D93 combines Branch Luck with active weather, pet, purchased and event size-luck bonuses above ×1.00. The server locks the full-precision result at accepted watering and uses it for one size roll.
- D94 combines distinct mutation-income bonuses above ×1.00. Its result is used in the ordinary tree-income calculation after the tree's size is known.
- A weather event may have both a size-luck input and a mutation identity. Those are separate fields and must not be treated as one multiplier.
- Pet size-luck passives are not pet mutations. Pet mutation passives such as Breathfire contribute to D94, not D93.
- Timed pet income effects such as Breath of Fortune remain separate timed buffs and still count under the existing total-tree income cap. D94 does not redesign their duration or uptime.

## 9. Implementation and verification boundary

Changed in this documentation branch:
- Master Guide v1.5 and the affected Field Directory pages: Fields 03, 04, 05, 07, 08, 09, 13 and 15.
- Decisions D94.
- The offline economy calculator's mutation catalogue and stacking function.
- Focused tests for additive stacking, all 14 mutation types, duplicate rejection and the ordinary ×40 cap.
- This detailed D94 calculation report and the project checkpoint.

Not changed:
- No Roblox Luau service, Config, profile schema, DataStore, player data, remote, asset, Roblox place, live setting, paid product or published experience.
- No Rustudio save or publish operation.
- No Colossal/Celestial mutation-income formula.

Verification must distinguish local deterministic/model tests from real game behavior. This report does not claim that mutation providers, HUD updates, watering locks, planting bounds, income replication, persistence, multiplayer contention or mobile performance are implemented or tested.
