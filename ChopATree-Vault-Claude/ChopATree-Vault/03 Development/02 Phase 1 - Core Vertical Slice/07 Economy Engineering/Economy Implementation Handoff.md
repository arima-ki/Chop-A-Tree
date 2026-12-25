---
title: Economy Implementation Handoff
tags: [economy, handoff, config]
created: 2026-12-26
status: proposal for a later task; no code written
---

# Economy Implementation Handoff

For the later coding task, after the owner accepts [[Economy Values]]. Nothing here is implemented.

## Proposed Config map

Copy values from `economy_model.py`; do not retype them from a document.

| Proposed Config key | Model name |
|---|---|
| `Trees.BaseRate`, `Trees.BaseHealth` | `base_rate`, `tree_hp` |
| `Trees.Rarity` | `RARITY` |
| `Trees.Sizes` | `SIZES` |
| `Trees.Mutations`, `Trees.IncomeCeiling` | `MUTATION`, `CELESTIAL_MULT`, `INCOME_CEILING` |
| `Axes` | `AXE_PRICE`, `axe_damage`, `SWING` |
| `Plot` | `expansion_price`, `PLOT_START`, `PLOT_STEP`, `EXPANSIONS` |
| `Weather` | `WEATHER_ROLL_MIN`, `WEATHER`, `STRIKE_CHANCE`, `STRIKE_AREA_MIN`, `WEATHER_LUCK` |
| `Hauling` | `SPEED`, `SP_HALF`, `WALK_CAP`, `CARRY_SLOW_PER_TIER` |
| `Totems` | `TOTEM_*`, `OFFLINE_EXT_H` |
| `Rewards` | `GOAL_*`, `INDEX_REWARD_MIN`, `COLOSSAL_*` |
| `CoinPacks` | `PACK_HOURS`, `PACK_FLOOR` |
| `Theft.PairWindowMinutes` | `THEFT_PAIR_MINUTES` |

## Server rules the code must keep

1. Server computes every rate, price, roll and grant. The client sends intent only.
2. Damage is rejected when `axeTier < treeTier - 1`.
3. Income uses `min(treeTier, best owned axe tier)`; recompute a plot when an axe is bought.
4. The x40 ceiling is applied per tree, totem bonus included.
5. Coins never pass 9e15. A pack that would not fit is not offered.
6. Theft count: one per player pair per 30 minutes.
7. Rewards are granted when earned, once, with a saved marker.

## Save fields this would need (new schema version and migration)

- Legacy `sp` becomes the hauling speed points (value unchanged).
- Totems owned per tier and each purchase time.
- Reward markers for goals and Index milestones.
- Unpaid remainder of a paid coin grant.
- Per specimen: rarity, size, mutations, theft count.

## Dependencies and order

| Step | Needs |
|---|---|
| 1. Trees, axes, income with the two new rules | Owner accepts the two rules |
| 2. Plot expansion, offline, rewards | Step 1 |
| 3. Hauling levels | Owner confirms no other six-price list exists |
| 4. Weather and mutations | Step 1; owner's mutation list if one exists |
| 5. Totems | Hidden locations from map design |
| 6. Paid products (coin, speed, luck) | Policy check, owner approval, receipt LIVE tests |

## One migration point to revisit

Old test profiles convert purchases to `speedLevel` by count: `ceil(((station-1)+runMultiplier)/2)`. With the new output table a player with only station upgrades would haul slower than before. No real player could have bought these (version 1 had no purchase path), so the code is unchanged. **Before release, check real saved data.** If any non-zero values exist, use "the lowest level whose output is at least the old rate"; the old fields are kept, so this can still be applied.
