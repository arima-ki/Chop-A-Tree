---
title: Economy Values
tags: [economy, decisions, formulas]
created: 2026-12-25
updated: 2026-12-26
status: candidate values under independent review; not in the game
authority: Master Guide v1.4; owner economy delegation of 2026-12-25
---

# Economy Values

> [!important] What this is
> On 2026-12-25 the owner wrote: *"You have the authority to make the formulas, calculations, and values for the game's economy and multiplier strikes."* Under that, the OPEN numbers below are now filled in. **Nothing here is in the game.** No Config, script, product or live data was changed. The owner can overrule any line.
>
> "Multiplier strikes" is read as **weather strikes** (the events that give a tree an income multiplier).
>
> [!warning] ChatGPT independent review — 2026-12-26
> This document is a calculation candidate, not an implementation approval. The independent review found material model defects and several SET entries that introduce game rules or product/reward behavior not settled by Master Guide v1.4 / D39–D52. Read [[ChatGPT Independent Economy Review 2026-12-26]] before using any value. Keep the six-level speed numbers and other delegated numerical values as candidates; keep the universal chop gate, axe-tier income gate, 30-minute theft rule, duplicate-mutation rule, totem ownership/coverage, paid Speed behavior, Colossal threshold, exact leaderboard metrics and coin-pack grant formula out of implementation until resolved. No game code or Config changes are authorized by this review.
>
> [!warning] Follow-up correction pass — 2026-12-26
> The non-combat helper and progression-model corrections have direct CI evidence. Full 200-seed candidate progression reports completed successfully in runs [#51897548195](https://github.com/arima-ki/Chop-A-Tree/actions/runs/51897548195) and [#51898188060](https://github.com/arima-ki/Chop-A-Tree/actions/runs/51898188060), with Python compilation and 52/52 model integrity checks passing. A report-format correction added a 50th regression test for displaying unreached milestones as `>60` instead of an internal `999`; latest PR-head run [#51898537664](https://github.com/arima-ki/Chop-A-Tree/actions/runs/51898537664) completed successfully: compilation PASS, 52/52 integrity checks, 50/50 unit tests and the 200-seed report replay PASS. The report now renders unreached milestones as `>60` instead of an internal `999` sentinel. E-01/E-02 model structure and E-09 sensitivity coverage are corrected in the candidate model; E-05 Index rewards remain excluded pending D46 reward amounts and denominator. Rarity/size/mutation/speed values still require their documented authority status and are not made production-approved by a green test run. See [[Progression Baseline and Sensitivity Correction 2026-12-26]].

Labels: **APPROVED** = already in Master Guide v1.4, unchanged. **SET** = decided under the delegation. **OPEN** = deliberately left for the owner.

Source of every calculation candidate: `economy_model.py` in this folder. Current corrected progression results: [[Progression Baseline and Sensitivity Correction 2026-12-26]]. Historical pre-correction results: [[Economy Simulation Results]].

## 0. Read these first

| # | Finding | What it means | What was done |
|---|---|---|---|
| 1 | **No rule stopped a starter player from earning end-game income.** A Basic axe could chop a Tier 4 tree in 81 seconds, and any player can pick up a dropped stump of any tier. | In the simulation the last axe arrives on **day 2** instead of day 11. Friends or a second account could also hand over valuable stumps. | Two **new game rules** added (section 1). Tell me if you disagree with them. |
| 2 | **Your approved pacing days and your final axe prices no longer agree.** The days were calculated with plain trees only. Rare, big and mutated trees are the main reason an Average player now earns much faster; goals, events and totems add to it. | An Average player reaches Amber about **day 11**, not day 24. A Slow player reaches it about day 29, close to the old Slow figure of 30. | Your final prices are **kept**. Decide again after playtest data (section 9). |
| 3 | **Late game, coins hit the 9 quadrillion limit in a few hours.** A full Tier 6 plot fills it in about 2.4 hours. | Endgame players have nothing to save for, and large coin packs cannot fit. | Packs that would not fit are not offered. More things to spend on are needed before launch of Tier 6. |
| 4 | Coin pack examples of 200k / 600k / 3M coins at 322,000 per second equal only about 1 to 9 **seconds** of income. | They cannot be used. | Replaced by the rule in section 7. |

## 1. The two safety rules (SET)

1. **Chopping:** you can damage a tree only if your axe tier is at least the tree tier **minus 1**. This is the rule already written for rare-tree events, now used for all trees.
2. **Earning:** a planted tree earns at the **lower** of its own tier and your best owned axe tier.

`paying tier = smaller of (tree tier, your axe tier)`

Rule 2 changes how the approved income formula picks its tier, so it is a **new rule**, not just a number.

*Example:* you own the Arcane axe (tier 3) and plant a Common tier 4 tree. It earns 15,625 per second (tier 3). When you buy Obsidian it wakes up and earns 1,953,125. Nothing is lost, and a big stump no longer skips tiers. A small shortcut remains: a gifted rare tree keeps its rarity, worth about 1 to 2 days at most in the simulation.

## 2. Trees

| Rarity | Spawn chance | Income | Tree health | About 1 in |
|---|---:|---:|---:|---:|
| Common | 61% | ×1.00 | ×1.00 | 2 |
| Uncommon | 25% | ×1.25 | ×1.25 | 4 |
| Rare | 10% | ×1.75 | ×1.50 | 10 |
| Legendary | 3% | ×2.50 | ×2.00 | 33 |
| Mythical | 0.9% | ×3.50 | ×3.00 | 111 |
| Secret | 0.1% | ×5.00 | ×4.00 | 1,000 |

SET. Common, Uncommon and Rare income and health keep the old approved numbers, and Common keeps its 61% share. Legendary and Mythical tree **names** stay OPEN.

- **Sizes (APPROVED, now confirmed as final):** Small ×1 (80%), Medium ×1.5 (15%), Large ×2.5 (4.5%), Gigantic ×5 (0.5%). Keeping them means the published luck odds stay true.
- **Base income and health (APPROVED):** `125^(tier−1)` coins per second and `50 × 3^(tier−1)` health.
- **Limit (APPROVED):** rarity × size × mutations × (1 + totem) can never pass **×40**. All 5,376 combinations were tested.

**Income formula**

`coins per second = 125^(paying tier − 1) × smaller of (40, rarity × size × each mutation × (1 + totem bonus))`

*Example:* tier 3, Rare (1.75), Large (2.5), Gilded on a Rare tree (2.2), no totem: 15,625 × 1.75 × 2.5 × 2.2 = **150,390 per second**.

## 3. Mutations (SET; the Common column is APPROVED)

| Mutation | Common | Uncommon | Rare | Legendary | Mythical | Secret |
|---|---:|---:|---:|---:|---:|---:|
| Windborne | 1.50 | 1.55 | 1.60 | 1.65 | 1.70 | 1.75 |
| Gilded | 2.00 | 2.10 | 2.20 | 2.30 | 2.40 | 2.50 |
| Stormbark | 3.00 | 3.20 | 3.40 | 3.60 | 3.80 | 4.00 |
| Crimson | 4.00 | 4.30 | 4.60 | 4.90 | 5.20 | 5.50 |
| Notorious (stolen 2+ times) | 1.25 | 1.30 | 1.35 | 1.40 | 1.45 | 1.50 |

Your guide says you have your own per-rarity mutation list, not yet written down. **If you have it, it replaces this table.**

**Anti-farming (SET):** a theft counts only **once per pair of players every 30 minutes**, in either direction. Two friends batting each other can no longer make a tree Notorious, or climb the stolen board.

- Different mutations multiply each other. The **same** mutation never counts twice.
- **Celestial** (Colossal tree only) is ×2.5 on a Colossal base of ×3, locked Gigantic ×5: **×37.5**, the approved figure.

## 4. Weather strikes (multiplier strikes)

The game rolls for weather every 5 minutes. Only one starts per roll; the rarer one wins a tie.

| Weather | Mutation given | Chance per roll | Times per hour | Size luck (APPROVED) |
|---|---|---:|---:|---:|
| Galewind | Windborne | 25% | about 2.4 | ×1.5 |
| Midas Rain | Gilded | 12% | about 1.3 | ×2 |
| Thunderstorm | Stormbark | 6% | about 0.7 | ×4 |
| Bloodmoon | Crimson | 1.84% | about 0.2 (**exactly 20% per hour**, APPROVED) | ×7 |

- When weather starts, each online player has a **25%** chance to be struck (APPROVED).
- The struck area lasts **5 minutes** (APPROVED) and takes **one** fresh seed (SET).
- Result: a player is struck about **1.17 times per hour** of play. The weather sky effect lasts 3 minutes (SET).
- Luck changes only the size roll. Luck sources never multiply each other (APPROVED).

## 5. Permanent speed: six levels (SET)

| Level | Price | Speed points per 1-second haul | Walk speed with no points | Hauling time to reach walk speed 36 |
|---:|---:|---:|---:|---:|
| 0 | Free | 1 | 16 | 1,111 min |
| 1 | 36M | 2 | 17 | 528 min |
| 2 | 200M | 5 | 18 | 200 min |
| 3 | 900M | 12 | 19 | 79 min |
| 4 | 4B | 30 | 20 | 30 min |
| 5 | 18B | 80 | 21 | 10 min |
| 6 | 90B | 240 | 22 | 3 min |

`walk speed = (16 + level) + (32 − level) × points ÷ (points + 40,000)` — it gets close to 48 and never passes it.

`carrying speed = walk speed × (1 − 0.04 × stump tier)` — a tier 6 stump slows you by 24%.

- Old speed points carry over unchanged.
- Total price is 113.1B, matching the old 113.3B. Level 6 gives 240 points per second, the old maximum.
- If you have your own six prices written down, they replace this table. None were found in the project.

**Paid speed (2×, 4×, 6×, 8×)** — SET, **check this one before any product is created**: it multiplies the points earned per haul, nothing else. It never raises the 48 limit, income or combat. Prices and durations are unchanged.

## 6. Totems (prices and cooldowns SET; bonuses APPROVED)

| Totem | Price | Income bonus | Wait before buying it again | Pays for itself in |
|---|---:|---:|---:|---:|
| Mossroot Idol | 8,600 | +20% | 2 h | about 1.4 h |
| Emberleaf Pillar | 2.4M | +30% | 3 h | about 2.1 h |
| Sunscar Obelisk | 610M | +45% | 4 h | about 2.9 h |
| Glimmervault Spire | 130B | +60% | 6 h | about 3.7 h |
| Moonwhisper Shrine | 25T | +80%, offline +1 h | 8 h | about 4.2 h |
| Seraph Crown | 4Qa | +100%, offline +2 h | 12 h | about 4.3 h |

- Up to **2 of each** per player. Each boosts only trees of its own tier inside its radius (radius shares APPROVED).
- A tree inside two same-tier totems gets the bonus once.
- Offline extensions do not add up: the best one counts, so the longest offline time is **10 hours**.
- Hidden locations stay OPEN (map design).

## 7. Coin packs (SET formula; Robux prices APPROVED)

Your "9 hours" is the **300 Robux** pack. Every pack scales evenly from it: **each 100 Robux = 3 hours** of your income.

`coins = larger of (minimum, income per second × hours × 3600)`

| Pack | Hours of your income | Minimum coins |
|---:|---:|---:|
| 50 R | 1.5 | 30,000 |
| 100 R | 3 | 60,000 |
| 300 R | **9** | 180,000 |
| 500 R | 15 | 300,000 |
| 1000 R | 30 | 600,000 |

*Example at 322,000 per second:* 100 R = 322,000 × 10,800 = **3.48 billion**.

Why not 9 hours for 50 R: then 1000 R would be 180 hours, more than a week of normal income.

**Honest note on paying to skip:** an Average player who buys the 1000 R pack on day 3 reaches Supreme on day 4 instead of 6, and Amber on day 9 instead of 11. The rejected 180-hour version gives day 3 and day 8. Bought on day 10, either saves about one day.

Rules for the future purchase code: the server reads income at the moment of granting; a pack that would not fit under the coin limit is **not offered**; if a paid grant still cannot fit, the rest is saved and added when there is room (needs one new save field).

## 8. Rewards and boards (SET)

`reward = minutes × 60 × larger of (your income per second, base income of your axe tier)`

| Reward | Minutes of your income |
|---|---:|
| Daily goal (3 per day) | 10 each |
| Weekly goal | 60 |
| Index 25% / 50% / 75% / 100% (once each) | 30 / 60 / 120 / 240 |
| Colossal tree, shared part | 10 |
| Colossal tree, contribution bonus | up to 20 × (your damage ÷ top damage) |

- Rewards are **paid the moment they are earned**; they cannot be saved up to claim after buying a better axe.
- A free reward that does not fit under the coin limit is cut off at the limit (late game, Index 100% is larger than the limit). Only paid purchases keep the remainder.
- Colossal rewards need at least **5%** of the tree's health in damage.
- Who keeps the physical Colossal stump stays **OPEN** (a design choice, not a number). Suggestion: the top damager keeps it, coins are shared.
- Boards: **speed** = total speed points; **carried** = stumps delivered; **stolen** = stolen stumps delivered; **income** = current coins per second. A tie goes to whoever got there first.

## 9. Option B: later last axes (not active)

| Axe | Final price (active) | Option B |
|---|---:|---:|
| Obsidian | 7.3B | 27B |
| Supreme | 9.7T | 22T |
| Amber | 2.3Qa | 5Qa |

| Day reached | Average: target | Average: final | Average: B | Slow: old figure | Slow: final | Slow: B |
|---|---:|---:|---:|---:|---:|---:|
| Obsidian | 3 | 2 | 3 | 4 | 7 | 9 |
| Supreme | 10 | 6 | 9 | 14 | 15 | 23 |
| Amber | 24 | 11 | 18 | 30 | 29 | 45 |

**Recommendation: keep your final prices for now.** Option B helps your Average player but makes casual (Slow) players much slower, and casual players are the ones who quit. Your guide already plans to re-solve prices after the first real playtest data. Amber cannot reach day 24 for an Average player anyway without breaking the 5 quadrillion price limit.

## 10. Plot expansion, seeds, offline (APPROVED, unchanged)

- Expansion n (0 to 9): `3,000,000 × 1.9^n`; 4 plots of room growing to 24.
- One stump makes one seed.
- Offline: `income × smaller of (time away, 8 h + best totem extension)`.
- Balance limit 9 quadrillion.

## 11. Still OPEN (not economy numbers, or yours by rule)

- Egg and pet content, odds and prices (you asked that nothing be invented).
- Who keeps the Colossal stump; the chop-contribution threshold; how long tier 1–3 Legendary stumps last; whether an expired stump's tree slot refills.
- Legendary and Mythical tree names.

## 12. Limits of this work

- These are **model results, not playtest data**. Loop times, stump loss and theft rates are assumptions.
- Walk speed does not shorten loop time in the model, so real progress may be a little faster.
- With plain trees only, the model matches your old days for Average and Active players, but **not for Slow** (Amber day 55 against 30).
- Index rewards and competition for rare trees are not simulated.
- Eggs, pets and paid products other than coin packs are not modelled.
- A second Claude reviewed the maths on 2026-12-26: the arithmetic held, and its findings are fixed above. ChatGPT's review and your acceptance are still open.



## 13. Post-merge workflow revalidation — 2026-12-26

PR #88 was merged into `main` at `900f827631aca81148f53edce6f70fdd3729dc5e`. The workflow's corrected push-branch filter was then exercised by [GitHub Actions run #51900396261](https://github.com/arima-ki/Chop-A-Tree/actions/runs/51900396261) on the exact PR #88 head. The complete job succeeded:

- Python 3.12 compilation: PASS.
- Model integrity checks: 52/52 PASS.
- Repository unit tests: 50/50 PASS.
- Corrected 200-seed candidate progression report: PASS.

This is repository/model verification only. It does not prove Roblox Studio or LIVE gameplay, approve any candidate values, resolve owner decisions, or authorize Config/gameplay implementation. See [[Economy Owner Decision Review 2026-12-26]] for the remaining decision register.
