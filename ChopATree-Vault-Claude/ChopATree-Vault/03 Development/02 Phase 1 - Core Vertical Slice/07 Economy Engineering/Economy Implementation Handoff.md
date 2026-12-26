---
title: Economy Implementation Handoff
tags: [economy, handoff, config]
created: 2026-12-26
status: partial development-candidate implementation; integrated speed values and profile migration are present in the isolated test candidate; hauling gameplay service not implemented
---

# Economy Implementation Handoff

This is the implementation map for the SET economy model. The owner has delegated formula, calculation and numerical-value decisions. The six-level speed table is now copied into Config.Hauling in the isolated Phase 0 candidate, and the v1 profile migration preserves old SP-per-haul output. The remaining economy systems are not implemented. No production Config, production place, live purchase or production profile was changed.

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
| `Hauling` | `Config.Hauling.Levels` (integrated purchase price, SP/haul output and base walk-speed rows); `HaulIntervalSeconds` remains 1. Carry slowdown and paid multiplier interaction still need system-level reconciliation before movement implementation. |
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
| 3. Hauling levels | Six-level numeric table is SET and represented in test Config; implement the server-authoritative station/session service, upgrade purchase validation, movement curve, carry interaction and regression tests |
| 4. Weather and mutations | Step 1; owner's mutation list if one exists |
| 5. Totems | Hidden locations from map design |
| 6. Paid products (coin, speed, luck) | Policy check, owner approval, receipt LIVE tests |

## Legacy speed migration — implemented in the isolated candidate

The old count-based mapping `ceil(((station-1)+runMultiplier)/2)` was not output-equivalent. The old v1 system calculated permanent SP per haul as station rate × earned Run Multiplier. The current `ProfileSchema.convertSpeedLevel` maps that result to the lowest new `Config.Hauling.Levels` row whose `spPerHaul` is at least the old output. It leaves stored `sp`, coins and legacy fields unchanged; timed paid `speedBoost` is not converted into permanent progression.

Focused Edit-MOCK verification exercised all 45 combinations and confirmed no output downgrade, the lowest matching level and monotonic progression. Before production adoption, inspect only the approved migration evidence under a separately reviewed data plan; no production profile was read during this work.
