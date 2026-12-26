---
title: Economy Simulation Results
tags: [economy, simulation]
created: 2026-12-25
status: historical pre-correction output; superseded for the current model branch
---

# Economy Simulation Results

> [!danger] Current status after correction branch — 2026-12-26
> The old **42 PASS / 0 FAIL** output and all progression tables below are historical results from the pre-correction model. They are **not current verification** for the corrected branch. The revised full model, its `run_checks()`, `tables()`, and `report()` have not been executed. A separate isolated non-combat formula harness passed 31/31 checks, but it did not import the GitHub source module. The new 35-case repository test file is present but has not yet been run directly. See [[Noncombat Economy Helper Correction and Verification 2026-12-26]].

> [!warning] Independent review status — 2026-12-26
> The 42 existing checks are internal consistency checks, not full Economy Engineering acceptance. The independent review identified defects in the reference baseline, rarity-adjusted chop timing, pack-fit simulation, Colossal/Index/Notorious pathways, numerical boundary validation and the x40/totem test. The progression outputs below are **PROVISIONAL MODEL OUTPUT** and must be regenerated after corrections. See [[ChatGPT Independent Economy Review 2026-12-26]].

Made by `python3 -B economy_model.py --runs 200` in this folder. Seeded, so it repeats exactly.
Days are "median (10th-90th percentile)" across 200 seeded runs per row.

## Integrity checks: 42 passed, 0 failed

- PASS: rarity odds total 100%
- PASS: size odds total 100%
- PASS: every luck level keeps size odds at 100%
- PASS: x2 luck odds match the approved disclosure 66.7/25/7.5/0.8
- PASS: rarity ladder: spawn chance falls
- PASS: rarity ladder: income rises
- PASS: rarity ladder: HP rises or holds
- PASS: mutation matrix: Common column equals approved D24
- PASS: mutation matrix never falls as rarity rises
- PASS: 5,376 multiplier combinations never exceed x40
- PASS: plot income with totems never passes x40 per tree
- PASS: two friends can count only one theft per 30 minutes
- PASS: a second counted theft needs a different pair
- PASS: one pack gives exactly 9 hours
- PASS: Colossal specimen equals the approved x37.5
- PASS: duplicate mutation does not stack
- PASS: Bloodmoon is exactly 20% per hour
- PASS: speed prices rise
- PASS: speed output rises
- PASS: level 6 output equals the old maximum 40 x 6 = 240/s
- PASS: six-level total price within 1% of the old 113.3B
- PASS: walk speed never reaches 48
- PASS: walk speed rises with level at any speed points
- PASS: every price is at or under 5Qa
- PASS: totem prices rise
- PASS: totem cooldown starts at 2h and rises
- PASS: totem 1 price within 3% of its payback formula
- PASS: totem 2 price within 3% of its payback formula
- PASS: totem 3 price within 3% of its payback formula
- PASS: totem 4 price within 3% of its payback formula
- PASS: totem 5 price within 3% of its payback formula
- PASS: totem 6 price within 3% of its payback formula
- PASS: pack hours rise with price
- PASS: bigger pack is never worse value per Robux
- PASS: balance never passes the cap
- PASS: negative time away pays nothing
- PASS: offline pay stops at the cap
- PASS: income gate: a high-tier tree pays your axe tier
- PASS: chop gate: one tier above your axe at most
- PASS: Colossal reward needs 5% damage
- PASS: paid speed multiplies points per haul only
- PASS: pack is value per Robux equal for all five

## Derived tables

Average rarity multiplier x1.209; average size x1.163; average wild tree x1.41
Weather events per hour: Crimson 0.22, Stormbark 0.71, Gilded 1.33, Windborne 2.44; total 4.69; strikes per player per hour 1.17

| Rarity | 1 in N spawns | median wait | 9 of 10 see one within | 99 of 100 within |
|---|---|---|---|---|
| Rare | 10 | 7 trees | 22 | 44 |
| Legendary | 33 | 23 trees | 76 | 152 |
| Mythical | 111 | 77 trees | 255 | 510 |
| Secret | 1,000 | 693 trees | 2,302 | 4,603 |

| Level | Price | Points per haul | Walk at 0 pts | Minutes of hauling to walk 36 | with 8x boost |
|---|---|---|---|---|---|
| 0 | Free | 1 | 16 | 1,111 | 138.9 |
| 1 | 36M | 2 | 17 | 528 | 66.0 |
| 2 | 200M | 5 | 18 | 200 | 25.0 |
| 3 | 900M | 12 | 19 | 79 | 9.8 |
| 4 | 4B | 30 | 20 | 30 | 3.7 |
| 5 | 18B | 80 | 21 | 10 | 1.3 |
| 6 | 90B | 240 | 22 | 3 | 0.4 |

| Totem | Price | Bonus | Cooldown | Pays back (6 average trees) |
|---|---|---|---|---|
| Mossroot Idol | 8.6K | +20% | 2 h | 1.4 h |
| Emberleaf Pillar | 2.4M | +30% | 3 h | 2.1 h |
| Sunscar Obelisk | 610M | +45% | 4 h | 2.9 h |
| Glimmervault Spire | 130B | +60% | 6 h | 3.7 h |
| Moonwhisper Shrine | 25T | +80% | 8 h | 4.2 h |
| Seraph Crown | 4Qa | +100% | 12 h | 4.3 h |

| Player stage | Income/s (24 average trees) | 50 R | 100 R | 300 R | 500 R | 1000 R | Seconds to fill 9Qa |
|---|---|---|---|---|---|---|---|
| Tier 1 | 33.7 | 182K | 364K | 1.09M | 1.82M | 3.64M | 267T |
| Tier 2 | 4.22K | 22.8M | 45.5M | 137M | 228M | 455M | 2.13T |
| Tier 3 | 527K | 2.85B | 5.69B | 17.1B | 28.5B | 56.9B | 17.1B |
| Tier 4 | 65.9M | 356B | 712B | 2.13T | 3.56T | 7.12T | 137M |
| Tier 5 | 8.24B | 44.5T | 88.9T | 267T | 445T | 889T | 1.09M |
| Tier 6 | 1.03T | 5.56Qa | 11.1Qa | 33.4Qa | 55.6Qa | 111Qa | 8.74K |
## Day each axe is reached: median (10th-90th percentile)

| Scenario | Stone | Arcane | Obsidian | Supreme | Amber |
|---|---|---|---|---|---|
| Slow, reference (Common Small only, v1.4 method) | 1 (1-1) | 3 (3-3) | 7 (7-7) | 23 (23-25) | 55 (53-55) |
| Average, reference (Common Small only, v1.4 method) | 1 (1-1) | 1 (1-2) | 3 (3-4) | 11 (10-11) | 25 (24-25) |
| Active, reference (Common Small only, v1.4 method) | 1 (1-1) | 1 (1-1) | 2 (2-2) | 9 (9-9) | 22 (22-22) |
| Slow, FULL new values | 1 (1-1) | 3 (1-3) | 7 (5-7) | 15 (13-17) | 29 (25-31) |
| Average, FULL new values | 1 (1-1) | 1 (1-1) | 2 (2-3) | 6 (5-6) | 11 (10-12) |
| Active, FULL new values | 1 (1-1) | 1 (1-1) | 2 (2-2) | 5 (4-5) | 8 (7-9) |
| Average, always farms one biome ahead | 1 (1-1) | 1 (1-1) | 2 (2-2) | 6 (5-6) | 10 (9-11) |
| Average, NO gates (why the two rules are needed) | 1 (1-1) | 1 (1-1) | 1 (1-1) | 1 (1-1) | 2 (2-2) |
| Slow, FULL values with OPTION B prices (not active) | 1 (1-1) | 3 (1-3) | 9 (7-9) | 23 (23-25) | 45 (41-47) |
| Average, FULL values with OPTION B prices (not active) | 1 (1-1) | 1 (1-1) | 3 (3-4) | 9 (9-10) | 18 (16-19) |
| Active, FULL values with OPTION B prices (not active) | 1 (1-1) | 1 (1-1) | 3 (2-3) | 7 (6-8) | 13 (12-14) |

## Sensitivity (Average player)

| Change | Stone | Arcane | Obsidian | Supreme | Amber |
|---|---|---|---|---|---|
| No rarity multipliers | 1 (1-1) | 1 (1-1) | 3 (2-3) | 7 (6-8) | 13 (12-14) |
| No size roll | 1 (1-1) | 1 (1-1) | 3 (2-3) | 7 (6-7) | 13 (12-13) |
| No weather or mutations | 1 (1-1) | 1 (1-1) | 2 (2-3) | 6 (5-7) | 11 (11-12) |
| No totems | 1 (1-1) | 1 (1-1) | 2 (2-3) | 6 (6-7) | 13 (12-14) |
| Loses 40% of stumps | 1 (1-1) | 1 (1-1) | 3 (2-3) | 7 (6-7) | 12 (11-13) |
| Loses no stumps | 1 (1-1) | 1 (1-1) | 2 (2-2) | 5 (5-6) | 10 (9-11) |

## Coin packs: Average player buys one pack once

| Pack and day bought | Stone | Arcane | Obsidian | Supreme | Amber |
|---|---|---|---|---|---|
| 50 R (1.5 h) on day 3 | 1 (1-1) | 1 (1-1) | 2 (2-3) | 6 (5-6) | 11 (10-12) |
| 100 R (3.0 h) on day 3 | 1 (1-1) | 1 (1-1) | 2 (2-3) | 6 (5-6) | 11 (10-12) |
| 300 R (9.0 h) on day 3 | 1 (1-1) | 1 (1-1) | 2 (2-3) | 5 (5-6) | 10 (9-11) |
| 500 R (15.0 h) on day 3 | 1 (1-1) | 1 (1-1) | 2 (2-3) | 5 (5-6) | 10 (9-11) |
| 1000 R (30.0 h) on day 3 | 1 (1-1) | 1 (1-1) | 2 (2-3) | 4 (4-6) | 9 (8-11) |
| 50 R (1.5 h) on day 10 | 1 (1-1) | 1 (1-1) | 2 (2-3) | 6 (5-6) | 11 (10-11) |
| 100 R (3.0 h) on day 10 | 1 (1-1) | 1 (1-1) | 2 (2-3) | 6 (5-6) | 11 (10-11) |
| 300 R (9.0 h) on day 10 | 1 (1-1) | 1 (1-1) | 2 (2-3) | 6 (5-6) | 10 (10-11) |
| 500 R (15.0 h) on day 10 | 1 (1-1) | 1 (1-1) | 2 (2-3) | 6 (5-6) | 10 (10-10) |
| 1000 R (30.0 h) on day 10 | 1 (1-1) | 1 (1-1) | 2 (2-3) | 6 (5-6) | 10 (10-10) |
| REJECTED option: 1000 R = 180 h on day 3 | 1 (1-1) | 1 (1-1) | 2 (2-3) | 3 (3-6) | 8 (7-11) |
| REJECTED option: 1000 R = 180 h on day 10 | 1 (1-1) | 1 (1-1) | 2 (2-3) | 6 (5-6) | 10 (10-10) |
