# D70 Plot Expansion Pricing — Source Snapshot

**Date:** 2026-12-28  
**Target:** Rustudio Android, `ChopATree_Phase0_Test`  
**PlaceId:** `122381743902063`  
**UniverseId:** `10787052135`  
**Session-reported version at inspection:** `79`  
**Mode:** Edit DataModel  
**Status:** isolated development candidate; not published.

## Included source

- `Config.luau` — current full `ReplicatedStorage.Shared.Config` snapshot, including `Planting.ExpansionPrices` as data-only reference values. There is no purchase handler or transaction code in this change.

The calculation model and tests remain in the Economy Engineering folder:
- `economy_model.py`
- `test_economy_noncombat.py`

## Calculated candidate schedule

| Upgrade | Capacity | Expected axe stage | Target affordability | Actual affordability | Price | Added-tree payback |
|---:|---:|---|---:|---:|---:|---:|
| 1 | 8 → 12 | Stone (T2) | 4.00 min | 4.00 min | 240,000 | 8.0 min |
| 2 | 12 → 16 | Stone (T2) | 4.00 min | 2.67 min | 240,000 | 8.0 min |
| 3 | 16 → 20 | Arcane (T3) | 6.00 min | 6.00 min | 90,000,000 | 24.0 min |
| 4 | 20 → 24 | Arcane (T3) | 6.00 min | 5.87 min | 110,000,000 | 29.3 min |
| 5 | 24 → 28 | Obsidian (T4) | 8.00 min | 8.18 min | 23,000,000,000 | 49.1 min |
| 6 | 28 → 32 | Supreme (T5) | 10.00 min | 10.00 min | 4,100,000,000,000 | 70.0 min |
| 7 | 32 → 36 | Amber (T6) | 12.00 min | 11.95 min | 700,000,000,000,000 | 95.6 min |
| 8 | 36 → 40 | Amber (T6) | 12.00 min | 11.98 min | 790,000,000,000,000 | 107.9 min |

## Method

Prices use Common Small plot income only, because D62 per-biome rarity weights remain OPEN. Each cost is based on the capacity before that upgrade multiplied by the Common Small income rate at its expected axe tier and a 4–12 minute affordability target. Tiers 2–5 have a ceiling of 25% of the next axe price; Tier 6 has no next axe. The capped raw value is rounded half-up to two significant figures.

The stage anchor is a price calibration reference, not a hard requirement to own that axe before buying. The prices are static. Better specimens can make them affordable sooner.

- Sum of eight prices: **1,494,123,200,480,000 coins**.
- Purchase handling, coin deduction, UI, remote validation, wait timers and Robux skips are not included.

## Verification

- Rustudio Luau compilation for Config: **PASS**.
- Edit DataModel formula check: **8/8 prices matched** the independently derived schedule; capacities, affordability benchmarks, marginal paybacks and total cost matched.
- Python 3.12 compile: **PASS**; economy model integrity checks: **62 PASS / 0 FAIL**; repository non-combat unit tests: **68 PASS / 0 FAIL** (Actions run #20). The separate 200-seed multi-profile progression report remains **IN PROGRESS**, so its timing output is not yet verified.
- No Play session or LIVE test was run.

## Save-state limitation

The Config source was inspected and verified in the open Rustudio Edit DataModel. Rustudio subsequently confirmed PlaceVersion **80**, Edit mode, and `unsaved_changes=false`. The Config save is verified; it was not published. The GitHub source snapshot is the reproducible record of the Config candidate.

## External progression references

- Grow a Garden plot-expansion guide (updated 17 November 2026): https://bloxodes.com/wiki/grow-a-garden/plot-expansions
- Steal a Brainrot Rebirth System guide (checked 23 December 2026, Update 80): https://steal-a-brainrot.wiki/Rebirth_System

These community guides are references for the progression pattern only; the game's own live panels remain authoritative where values may change.
