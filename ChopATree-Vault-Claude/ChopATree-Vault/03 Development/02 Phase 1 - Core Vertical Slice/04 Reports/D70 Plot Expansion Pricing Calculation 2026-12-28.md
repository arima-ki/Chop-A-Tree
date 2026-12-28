---
title: D70 Plot Expansion Pricing Calculation 2026-12-28
tags: [economy, plot-expansion, progression, D70, calculation]
created: 2026-12-28
updated: 2026-12-28
status: calculated-candidate-owner-review-pending
---

# D70 Plot Expansion Pricing Calculation

## Purpose

D69 sets 8 starting trees, eight capacity upgrades of +4, and 40 maximum trees per plot. D70 calculates prices for those eight permanent upgrades, tying each price to the player's expected axe/biome progression rather than extending the superseded `3,000,000 × 1.9^n` curve.

## Research and adopted design pattern

**Grow a Garden.** Its reported permanent plot expansion sequence begins with two equal-priced side purchases, then proceeds to rear expansion stages with sequential prerequisites and larger prices. The useful pattern is a small early pair followed by more expensive ordered permanent space increases. Chop A Tree adopts the paired first price levels and later escalating costs. It does **not** copy the Sheckle currency, land layout, wait timers or Robux skip offers. Reference: https://bloxodes.com/wiki/grow-a-garden/plot-expansions (updated 17 November 2026).

**Steal a Brainrot.** Its reported base capacity and extra floors are tied to ordered rebirth milestones; additional capacity arrives as the player advances through a larger progression track. Chop A Tree adopts the principle that capacity growth should accompany wider progression, using axe/biome tier as its own stage anchor. It does **not** copy rebirths, reset requirements, cash resets, or floor mechanics. Reference: https://steal-a-brainrot.wiki/Rebirth_System (checked 23 December 2026, Update 80).

## D70 candidate prices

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

The actual affordability column reflects the rounded/capped final price divided by the Common Small income of the full plot at the reference axe tier. It can differ slightly from the target: upgrade 2 is lower because the next-axe priority ceiling caps its raw cost, while upgrade 5 rounds above its target. The target is a pricing benchmark, not a timer.

The eight prices sum to **1,494,123,200,480,000 coins (about 1.494 quadrillion)** per fully expanded plot.

## Calculation method

1. Use only Common Small tree income. D62 per-biome rarity weights remain OPEN, so pricing against an assumed rarity/size average would introduce an unapproved probability assumption.
2. For each upgrade, calculate the capacity **before** the upgrade: 8, 12, 16, 20, 24, 28, 32, 36.
3. Assign an expected axe-stage price anchor: T2, T2, T3, T3, T4, T5, T6, T6. These are calibration stages, **not hard unlock prerequisites**.
4. Calculate plot income at that stage: `capacity_before × 125^(tier − 1)` coins per second.
5. Multiply by the target affordability window (4, 4, 6, 6, 8, 10, 12, 12 minutes) and 60 seconds.
6. For T2–T5, cap the raw price at 25% of the next axe's cost to avoid making early plot expansion crowd out axe progression. T6 has no next axe and no such cap.
7. Round half-up to two significant figures and store the integer price.

### Example: Upgrade 2

- Capacity before upgrade: 12 trees.
- Stage anchor: Stone Axe / T2.
- Common Small income: `125^(2 − 1) = 125 coins/s per tree`.
- Full-plot baseline: `12 × 125 = 1,500 coins/s`.
- Four-minute raw price: `1,500 × 4 × 60 = 360,000 coins`.
- 25% next-axe ceiling: `970,000 × 0.25 = 242,500 coins`.
- Rounded candidate: **240,000 coins**.

### Added-tree payback

The payback column is the time for the four added Common Small trees, once all four spaces are planted, to earn the expansion price. It is **not** the time to afford the price and does not include the time spent obtaining or planting the four trees. This payback rises from 8 minutes early to about 108 minutes at the final upgrade, giving late capacity a longer-term value.

## What this copies — and what it does not

- **Adopted:** permanent ordered upgrades, a paired early step, more expensive later steps, and expansion price anchors that move with the player's progression.
- **Not adopted:** external currencies, rebirths, forced resets, construction timers, Robux skips, floors, or new plot geometry.
- Free-placement remains unchanged: the extra four trees may be planted anywhere on clear valid ground inside the player's own plot. No fixed planting pads are introduced.

## Implementation boundary

- The eight prices are present as data-only `Config.Planting.ExpansionPrices` in the isolated test-place Edit DataModel.
- The calculation-only Python economy model now uses the same schedule, derives it from stage inputs, and includes a Common Small expansion-progression scenario that continues after Amber to measure U7/U8.
- **No purchase process is implemented:** no remote, transaction, coin deduction, unlock gate, prompt, UI, timer or premium skip is added.
- The old expansion formula is superseded. Do not reintroduce it in a purchase service.

## Verification and open limits

- Rustudio Config compile: **PASS**.
- Rustudio Edit DataModel: **8/8** prices independently re-derived and matched; total and per-upgrade affordability/payback verified.
- Python 3.12 compile: **PASS**. Economy model integrity checks: **62 PASS / 0 FAIL**. Repository non-combat tests: **68 PASS / 0 FAIL** (workflow run #20). The separate progression-model workflow's later run #37 also passed compile, integrity checks, 68 unit tests and the 200-seed progression-report step. The timing report step is therefore **PASS** for that recorded D70 candidate run; this does not establish live player progression or approve the price schedule.
- Actual six-player performance, actual plot dimensions and real specimen distributions have not been measured. Common Small pricing is deliberately conservative; better rarity, size, mutations or totems can make prices affordable earlier.
- Price list is a calculated candidate from the owner's request. **Owner review is pending** before any purchase path or live Config change.
- Rustudio subsequently confirmed PlaceVersion **80**, Edit mode, and `unsaved_changes=false`; the Config save is verified. It was not published. The exact Config source is captured in the companion snapshot.

## Repository status

PR [#97](https://github.com/arima-ki/Chop-A-Tree/pull/97) merged into `main` on 2026-12-27 at merge commit `edaf982d159587d3ca49221a77657bbbbee29df9`. This merged the repository documentation and calculation-model work. It did not publish the Roblox test place, implement purchases or approve the candidate price schedule.
