---
title: Noncombat Economy Helper Correction and Verification 2026-12-26
tags: [economy, verification, noncombat, qa, simulation]
created: 2026-12-26
status: direct repository verification passed (37 unit tests; 47 model integrity checks); full progression simulation and owner acceptance pending
authority: Nugget Concept Master Guide v1.4; Economy Engineering Foundation work order
---

# Non-combat Economy Helper Correction and Verification — 2026-12-26

> [!warning] Historical Bloodmoon test assumption — superseded by D74 (2026-12-28)
> The 37-test report below records a test of the former 20%-per-hour ordinary-weather probability. That was a valid test of the then-current helper, not a current Bloodmoon schedule. D74 removes Bloodmoon from ordinary weather and retains an exactly-once-per-hour event start. The test has been replaced on the D74 branch by an event-only/exclusion assertion.

## Verdict

**PARTIAL — non-combat helper formulas remain candidates. The isolated formula harness passed 31/31; direct GitHub Actions verification then passed Python compilation, 47/47 model integrity checks, and the actual 37-case repository unittest suite. The full progression/report simulation and owner acceptance remain pending; the Economy Engineering Foundation is still NOT ACCEPTED.**

This pass focuses on currency boundaries, tree income multipliers, size odds, passive-income calculations, offline credit, coin-pack arithmetic, weather-rate arithmetic and totem-payback assumptions. It does not make new game-design decisions.

## Changes made on the correction branch

Branch: `fix/economy-model-review-findings-2026-12-26`

### `economy_model.py`

- Changed the section label from **SET** to **delegated numerical candidates**; candidate calculations are not automatically approved gameplay rules.
- Replaced the single selected coin-pack schedule with two separately named candidates:
  - Master Guide proposal: 50 Robux = 9 hours (1,000 Robux = 180 hours).
  - Previous model proposal: 300 Robux = 9 hours (1,000 Robux = 30 hours).
  - Neither schedule is active. The unverified 30,000-coin floor was removed.
- Reworked `pack_coins(income_per_s, hours)` so hours are an explicit input and no hidden floor is applied.
- Added `pack_fits(balance, grant)`, which says whether the complete grant fits under the 9 quadrillion balance cap. It does not silently trim a paid grant.
- Hardened non-negative/finite validation for tree multipliers, size luck, coin balances, pack inputs, offline income/time, reward values and Colossal helper inputs.
- Rejects zero/negative tree size multipliers, unknown or duplicate mutation inputs, NaN/infinite/negative currency inputs and invalid oversized time values.
- Added a discriminating x40 check: Secret × Gigantic is 25 before totem; a +100% totem becomes 50 before the ceiling and is capped to 40.
- Added a guard so the Colossal helper returns zero for zero top damage rather than dividing by zero. Its 5% contribution threshold remains provisional and the helper is not used by the progression simulation.
- Removed the flat random Notorious addition and 30-minute theft-pair rule from the model path. Theft-derived mutation provenance remains unmodelled because the required game rule is not approved.
- Removed synthetic Colossal reward income from the progression simulation because D48 leaves eligibility and reward amounts open.
- Removed coin-pack purchases from progression simulation because D52 leaves the payout schedule and overflow rules open.
- Totems are disabled by default in progression simulation. A separate Average-profile row can enable the current two-copy/six-tree cap/coverage assumptions; those values are explicitly labelled assumptions because D45 leaves ownership/copy limits and actual map radius open.
- Marked the 4%-per-tier carrying slowdown as a simulation assumption, not an approved D51 formula.
- Added the focused helper test command to the model's header.

### `test_economy_noncombat.py`

Added a reusable **37-case** standard-library `unittest` suite for non-combat helpers. It covers the weighted multipliers, odds normalization, 5,376 multiplier combinations, x40 cap ordering, mutation input validation, coin cap and pack-fit boundaries, both pack interpretations, offline caps, Colossal zero-top-damage guard, Bloodmoon event rate, hauling candidate price total, and totem payback under the six-tree assumption.

The repository suite was executed against the actual imported `economy_model.py` module by GitHub Actions run **#51896336760** on Python **3.12.16**. Result: **37 tests, all passed**. The workflow used the repository checkout, compiled both source files, and ran the suite with `python -m unittest -v test_economy_noncombat.py`.

The same workflow then ran on the exact PR #86 head in pull-request check run **#51896512354** (commit `9009ea9aefbbdd681c3168daada5c7229c00c581`) and passed again. Its log reconfirmed `47 passed, 0 failed` from `--no-sim` and `Ran 37 tests ... OK`, using the updated v7 actions.

### Follow-up source-review fixes — 2026-12-26

A second source-level review found two extreme-input overflow paths in the same non-combat helpers:
- `walk_speed()` previously multiplied a very large finite speed-point input by the speed range before dividing, allowing an intermediate infinity. It now computes the bounded ratio first and clamps just below 48 so extreme floating-point rounding cannot violate the existing strict-below-cap invariant.
- `haul_points()` now rejects a non-finite result if a finite but excessively large paid multiplier overflows the points calculation.
- Added two regression cases covering extreme finite speed points and overflowing paid multipliers. The repository suite now contains **37 test methods**.

**Verification result:** the later CI run passed the updated speed-helper edge cases as part of the 37-test actual-module suite. This upgrades those two source-level fixes from static-only review to direct unit-test evidence.

## Independent isolated formula harness

I ran a separate Python harness containing the non-combat helper formulas and candidate constants from this branch. It is not an import of the GitHub source file and is not the same as executing the new repository unittest module.

<badge>31 PASS / 0 FAIL / 0 ERROR</badge>

Passed checks covered:
- Rarity and size weights; size odds normalization and the existing x2 disclosure.
- Weighted rarity, size and combined multipliers.
- Multiplicative mutation stacking, duplicate/unknown mutation rejection and all 5,376 rarity/size/mutation/totem combinations staying finite and at or below x40.
- Totem bonus applied before the x40 cap.
- Negative and NaN coin inputs rejected; balance capped at 9 quadrillion.
- Exact-fit coin pack allowed; one-coin-over pack refused.
- Both 9-hour pack interpretations preserved without selecting one; worked arithmetic at 322,000 coins/s.
- No hidden minimum coin-pack floor.
- Offline credit: negative time pays zero; 8-hour base and 10-hour maximum extension; infinite income and oversized time rejected.
- Colossal helper zero-top-damage guard.
- Bloodmoon probability compounding to 20% per hour.
- Six-level hauling candidate price total of 113.136 billion.
- Totem candidate payback formula within 3% when assuming six covered same-tier trees.

**Evidence limitation:** the 31/31 standalone harness remains separate from repository execution. A separate GitHub Actions run now provides direct evidence for compilation and all 37 repository unit tests. Neither this suite nor `--no-sim` validates full progression balance, Roblox runtime behavior, DataStore persistence, multiplayer behavior, or real purchases.

## Previous results are superseded

The older `42 passed, 0 failed` check output and the progression tables below it were generated before this correction branch. They include now-removed assumptions and stale test assertions. They must be treated as **historical output only**, not as current verification for this branch.

No new full progression table has been generated.

## Findings that remain open

| Finding | Current status |
|---|---|
| E-01 — progression baseline still uses the axe-tier income gate in the existing candidate pathway | OPEN; the report labels the run as needing a separate gate review. A clean design-authority-aligned baseline has not been regenerated. |
| E-02 — rarity HP multipliers are not included in simulated chopping time | OPEN; full progression timing has not been corrected or revalidated in this pass. |
| E-05 — Index milestone rewards are not simulated | OPEN; denominator/eligibility and once-only behavior need design inputs. |
| E-09 — full work-order sensitivity/scenario coverage | OPEN; tree-count, speed-level, extra-mutation, near-full plot and high-balance/offline-return scenarios still need a safe, explicit model plan. |
| D45 — totem ownership/copy cap, physical radius and coverage | OPEN; current two-copy/six-tree values remain assumptions only. |
| D47/D48 — leaderboard and Colossal eligibility/reward behavior | OPEN; not promoted to active simulation rules. |
| D49 — duplicate identical mutation semantics | OPEN; duplicate input is rejected instead of guessed. |
| D51 — carrying slowdown and temporary paid Speed interaction | OPEN; 4%/tier carry slowdown is marked assumption only. |
| D52 — coin-pack grant formula, floor, overflow/remainder and offer eligibility | OPEN; both interpretations are shown for arithmetic comparison only. |

The current model still includes the legacy full progression/report path. **Do not interpret its axe-progression rows as accepted balance results.** `run_checks()` and `tables()` have now executed through `python economy_model.py --no-sim` and produced 47 PASS / 0 FAIL. The full `report()` and progression simulation were deliberately not run because E-01/E-02/E-05/E-09 remain open.

## Implementation and production boundary

This work changed only the economy calculation candidate and supporting GitHub documentation/tests on the isolated branch. It did not change:
- Roblox Luau gameplay scripts or Config.
- The Rustudio place, saved place version or published version.
- DataStores, player profiles or production data.
- Developer Product IDs, shop UI, real purchases, Robux settings or live economy.
- Visual assets, models, animations, VFX or map placements.

No Studio or LIVE gameplay test was performed for these economy calculations.

## Next acceptance work

1. Resolve E-01/E-02/E-05/E-09 and complete the missing progression/sensitivity model coverage without promoting unresolved gameplay rules to approved values.
2. Run a syntax/compile check of the full `economy_model.py`.
3. Correct or explicitly isolate E-01 and E-02 before relying on progression output.
4. Add the remaining required non-combat sensitivities and disclose every simulation assumption.
5. Regenerate results from the corrected source; retain live/open design decisions without inventing rules.
6. Complete another independent mathematical review and update the Economy, Values, Results, Handoff and work-order records together.
7. Keep gameplay implementation on hold until the work-order acceptance gate passes and the owner separately authorizes implementation.

**Current status: NON-COMBAT HELPER CORRECTION PASS PARTIAL / FULL ECONOMY FOUNDATION NOT ACCEPTED / IMPLEMENTATION HOLD REMAINS.**
