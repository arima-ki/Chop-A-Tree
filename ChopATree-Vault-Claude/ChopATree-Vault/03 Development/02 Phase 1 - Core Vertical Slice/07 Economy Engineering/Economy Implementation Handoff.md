---
title: Economy Implementation Handoff
tags: [economy, handoff, config]
created: 2026-12-26
status: not approved for implementation; independent review corrections and owner decisions remain open; hauling gameplay service not implemented
---

# Economy Implementation Handoff

> [!warning] Implementation hold — 2026-12-26
> This is a candidate mapping, not an implementation authorization.
> **Follow-up correction status — 2026-12-26:** the non-combat helper and progression-model corrections are on the stacked draft branch. Full progression validation passed in GitHub Actions runs [#51897548195](https://github.com/arima-ki/Chop-A-Tree/actions/runs/51897548195) and [#51898188060](https://github.com/arima-ki/Chop-A-Tree/actions/runs/51898188060): Python compilation, **52/52 model integrity checks**, the then-current repository unit tests, and the 200-seed candidate report. A report-format regression fix added a 50th test so unreached milestones render as `>60`, not an internal `999`. The latest PR-head run [#51898537664](https://github.com/arima-ki/Chop-A-Tree/actions/runs/51898537664) completed successfully: compilation PASS, **52/52 integrity checks**, **50/50 unit tests**, and the formatting-only 200-seed replay PASS. Unreached milestones print `>60`, not the internal `999` sentinel. E-01/E-02 are corrected at model-structure level; E-05 Index payouts remain excluded because D46 reward amounts/denominator are OPEN. Required E-09 sensitivities are mathematical model output, not playtest evidence. The handoff remains blocked; see [[Progression Baseline and Sensitivity Correction 2026-12-26]] and [[Noncombat Economy Helper Correction and Verification 2026-12-26]]. D43, D45 and D47–D52 retain documented open boundaries. No gameplay service or production schema is authorized.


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
2. **PROPOSED / OWNER DECISION REQUIRED:** a universal ordinary-tree chopping gate of `axeTier >= treeTier - 1` is new game behavior; the current design source does not establish it for every ordinary tree.
3. **PROPOSED / OWNER DECISION REQUIRED:** using `min(treeTier, best owned axe tier)` changes the approved income behavior; do not implement without the owner's explicit decision.
4. The x40 ceiling is applied per tree, totem bonus included.
5. The 9e15 balance cap is approved. Coin-pack fit checks must be tested separately; the grant schedule, floor, overflow/remainder behavior and offer eligibility remain OPEN under D52.
6. **PROPOSED / OWNER DECISION REQUIRED:** one counted theft per unordered player pair per 30 minutes is a new anti-farming rule.
7. Server-side reward grants must be validated and idempotent, but exact eligibility, timing, overflow and marker rules must follow the relevant approved reward design; Index and Colossal details remain OPEN.

## Save fields this would need (new schema version and migration)

- Legacy `sp` becomes the hauling speed points (value unchanged).
- Proposed totem ownership/count and purchase-time fields — D45 ownership/cap rules remain OPEN; do not add these fields before a separately approved schema/migration task.
- Proposed goal/Index reward markers — exact reward conditions, Index denominator and persistence behavior need design review.
- Proposed paid coin remainder field — coin-pack grant/overflow behavior is not approved under D52.
- Per-specimen rarity/size/mutation data as required by the approved specimen schema; theft count/provenance shape must follow an approved D47 metric definition.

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
