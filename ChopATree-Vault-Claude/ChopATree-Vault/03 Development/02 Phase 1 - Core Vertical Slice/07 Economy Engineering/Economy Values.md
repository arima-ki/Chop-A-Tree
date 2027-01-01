---
title: Economy Values
tags: [economy, decisions, formulas]
created: 2026-12-25
updated: 2026-12-31
status: delegated economy values finalized in documentation; model synchronization and independent acceptance pending; not in the game
authority: Historical calculation record; current authority Master Guide v1.5 and Decisions D80-D84
---

# Economy Values

> [!warning] Historical / superseded calculation record
> This file contains pre-D80 economy calculations and simulation outputs retained for audit history. D80 supersedes the 125× biome-tier income ratio with a 10× ratio and replaces income-linked axe, plot-expansion and totem prices. D80 also requires egg price bands, Coin-pack worked examples and remaining pet-value calculations to be re-derived. Do not use pre-D80 numerical price tables or simulations as current design values. Current approved prices and formulas are maintained in Master Guide v1.5 and the relevant Field Directory pages. The presence of any model tests or historical CI output here does not establish the post-D80 economy model as accepted or implemented.

> [!important] What this is
> On 2026-12-25 the owner delegated technical formulas, calculations and values for the game's economy and multiplier strikes. The numerical decisions finalized by the 2026-12-26 delegation are recorded in Master Guide v1.5 and Decisions. **Nothing here proves that any value has been installed in the game.** No Config, script, product or live data was changed by this calculation file. D60-D62 were separately owner-approved on 2026-12-27; this file now treats the old D58 global tree spawn percentages as historical/superseded and per-biome delay/weight inputs as OPEN.
>
> "Multiplier strikes" is read as **weather strikes** (the events that give a tree an income multiplier).
>
> [!warning] ChatGPT independent review — 2026-12-26
> This is still a calculation/model specification, not a gameplay implementation. The independent review identified and documented material model defects; the owner then explicitly approved the 10% chopping threshold and delegated the remaining D43/D45-D52 recommendations plus additional D56-D57 safeguards to ChatGPT on 2026-12-26. Those decisions are now recorded in Master Guide v1.5 and Decisions. The model must be synchronized to those decisions, rerun, independently reviewed and accepted before the Economy Foundation can pass. No Roblox Luau, Config, product IDs, purchase configuration, player data or live economy was changed or authorized.
>
> [!warning] Follow-up correction pass — 2026-12-26
> The non-combat helper and progression-model corrections have CI evidence from the earlier model revision. Runs #51897548195 and #51898188060 passed the 200-seed report; latest prior PR-head run #51898537664 passed compilation, 52/52 integrity checks, 50/50 repository tests and the 200-seed report. E-01/E-02/E-09 were corrected. E-05 previously excluded Index rewards because D46 was open; D46 is now finalized and must be added to the next model revision. The then-current model revision did not test all newly approved D43/D45-D52 and D56-D58 decisions. D60-D62 were approved later on 2026-12-27 and are not covered by the earlier model runs. A green historical run does not verify the current decision set or the new per-biome spawn schedule.

Labels: **APPROVED** = present in current Master Guide v1.5/Decisions; **HISTORICAL / SUPERSEDED** = retained for audit only; **OPEN** = a required design value or implementation input has not been supplied.

Source of every calculation candidate: `economy_model.py` in this folder. Current corrected progression results: [[Progression Baseline and Sensitivity Correction 2026-12-26]]. Historical pre-correction results: [[Economy Simulation Results]].

## 0. Read these first

| # | Finding | What it means | What was done |
|---|---|---|---|
D56 now sets the ordinary-tree axe-tier chop gate and the planted-tree income-tier cap.
| 2 | **Your approved pacing days and your final axe prices no longer agree.** The days were calculated with plain trees only. Rare, big and mutated trees are the main reason an Average player now earns much faster; goals, events and totems add to it. | An Average player reaches Amber about **day 11**, not day 24. A Slow player reaches it about day 29, close to the old Slow figure of 30. | Your final prices are **kept**. Decide again after playtest data (section 9). |
| 3 | **Late game, coins hit the 9 quadrillion limit in a few hours.** A full Tier 6 plot fills it in about 2.4 hours. | Endgame players have nothing to save for, and large coin packs cannot fit. | A grant that exceeds the current balance capacity is credited as far as possible and its paid remainder is preserved in a PurchaseId-keyed pending queue. Late-game sinks are still needed before Tier 6 launch. |
| 4 | Coin pack examples of 200k / 600k / 3M coins at 322,000 per second equal only about 1 to 9 **seconds** of income. | They cannot be used. | Replaced by the rule in section 7. |

## 1. Safety rules (D56)

1. **Chopping gate:** an ordinary tree can be damaged only if the equipped axe tier is at least the tree tier minus one. In code: `axeTier >= treeTier - 1`. Event trees continue to use their separate event eligibility rule.
2. **Income tier:** a planted tree earns at the lower of its own tier and the player's highest owned axe tier: `payingTier = min(treeTier, highestOwnedAxeTier)`. Buying a higher axe raises eligible existing planted trees to the new paying tier; it does not reroll, delete or replace the specimen.

*Example:* a player owns the Arcane axe (tier 3) and plants a Tier 4 tree. The tree earns using Tier 3 base income. When the player buys Obsidian (tier 4), the existing tree begins earning at Tier 4 base income. Nothing is lost.


## 2. Trees

| Ordinary rarity | Base-income multiplier | Tree HP multiplier |
|---|---:|---:|
| Common | ×1.00 | ×1.00 |
| Uncommon | ×1.25 | ×1.25 |
| Rare | ×1.75 | ×1.50 |
| Legendary | ×2.50 | ×2.00 |
| Mythical | ×3.50 | ×3.00 |
| Secret | ×5.00 | ×4.00 |

These HP/income values remain APPROVED under D58. **The old single global spawn percentages are HISTORICAL / SUPERSEDED by D62** and must not be used as current probabilities:

| Ordinary rarity | Former global D58 spawn share | Current status |
|---|---:|---|
| Common | 61% | SUPERSEDED for current spawn selection |
| Uncommon | 25% | SUPERSEDED for current spawn selection |
| Rare | 10% | SUPERSEDED for current spawn selection |
| Legendary | 3% | SUPERSEDED for current spawn selection |
| Mythical | 0.9% | SUPERSEDED for current spawn selection |
| Secret | 0.1% | SUPERSEDED for current spawn selection |

D62 requires one fixed vacancy delay and a separate seven-outcome weighted pool for each of the six biomes: the six ordinary rarities plus Colossal Tree Event. The exact per-biome delays and probabilities are OPEN and are maintained in Master Guide §5.6 / Field 03. The owner mentioned 15 seconds only as an example. Each biome probability row must total 100%. Colossal remains an event classification, not an ordinary rarity.

Legendary and Mythical tree **names** remain OPEN owner-led content.

- **Sizes (APPROVED, now confirmed as final):** Small ×1 (80%), Medium ×1.5 (15%), Large ×2.5 (4.5%), Gigantic ×5 (0.5%). Keeping them means the published luck odds stay true.
- **Base income and health (APPROVED):** `10^(tier−1)` coins per second and `50 × 3^(tier−1)` health.
- **Limit (APPROVED):** rarity × size × mutations × (1 + totem) can never pass **×40**. All 5,376 combinations were tested.

**Income formula**

`coins per second = 10^(paying tier − 1) × smaller of (40, rarity × size × each mutation × (1 + totem bonus))`

*Example:* tier 3, Rare (1.75), Large (2.5), Gilded on a Rare tree (2.2), no totem: 15,625 × 1.75 × 2.5 × 2.2 = **150,390 per second**.

## 3. Mutations (D24, D49)

| Mutation | Common | Uncommon | Rare | Legendary | Mythical | Secret |
|---|---:|---:|---:|---:|---:|---:|
| Windborne | 1.50 | 1.55 | 1.60 | 1.65 | 1.70 | 1.75 |
| Gilded | 2.00 | 2.10 | 2.20 | 2.30 | 2.40 | 2.50 |
| Stormbark | 3.00 | 3.20 | 3.40 | 3.60 | 3.80 | 4.00 |
| Crimson | 4.00 | 4.30 | 4.60 | 4.90 | 5.20 | 5.50 |
| Notorious (two qualifying completed thefts of the same specimen) | 1.25 | 1.30 | 1.35 | 1.40 | 1.45 | 1.50 |

The Common column is already owner-approved under D24. The remaining rarity-specific values are finalized under the owner's 2026-12-26 delegation. Different mutation types multiply; the same type can count only once on a specimen.

**The ×40 ceiling applies to the complete income modifier:** `min(40, rarityMultiplier × sizeMultiplier × mutationProduct × (1 + applicableTotemBonus))`. It does not cap only the mutation product. This matches the approved D24 income ceiling. Celestial is exclusive to the Colossal specimen: Colossal base ×3 × locked Gigantic size ×5 × Celestial ×2.5 = **×37.5**. Celestial is not an ordinary mutation row.

**D57 anti-farming:** a counted theft requires a successful bat-hit transfer and successful lobby delivery. Each unordered pair of players counts at most one theft in a rolling 30-minute window, in either direction. Physical theft still works during that window; only Notorious and stolen-board progression credit are suppressed.


## 4. Weather and mutation strikes — D97

The recurring hourly weather structure is:
- First 10 minutes: scheduled Bloodmoon event-weather window (once per hour under D74).
- Remaining 50 minutes: five consecutive 10-minute ordinary-weather selection windows.
- Each selected weather state lasts exactly 10 minutes. Clear slots have no active weather.

At the start of each ordinary window, the server makes one candidate-selection pass. If more than one candidate succeeds, rarer weather wins: Thunderstorm, then Midas Rain, then Galewind.

| Ordinary weather | Mutation | Candidate chance per 10-minute slot | Effective selected chance | Expected windows/hour |
|---|---|---:|---:|---:|
| Galewind | Windborne | 31.3080339% | 24.816% | 1.2408 |
| Midas Rain | Gilded | 14.5862069% | 13.536% | 0.6768 |
| Thunderstorm | Stormbark | 7.20% | 7.20% | 0.3600 |
| Clear | None | — | 54.448% | 2.7224 |

The candidate chances are calibrated from the previous effective selected probabilities (Galewind 20.68%, Midas Rain 11.28%, Thunderstorm 6.00% per five-minute roll) so the five ordinary selection windows/hour preserve the original hourly weather type mix. The old schedule selected about 4.5552 weather windows/hour, each lasting 5 minutes. D97 selects about 2.2776 windows/hour, each lasting 10 minutes. Both produce **22.776 expected ordinary-weather active minutes/hour**.

### Player-level mutation checks
Every active weather window, including Bloodmoon, has five checks at elapsed minutes 0, 2, 4, 6 and 8. Each connected player with a Ready profile and at least one eligible Pre-planted Branch has an **8.183%** chance per check. At most one successful weather-mutation strike is allowed per player per window. A failed check may retry at the next pulse.

The pulse chance is calibrated against the complete hourly schedule, including Bloodmoon:
- Expected ordinary weather windows/hour: 2.2776.
- Scheduled Bloodmoon event-weather windows/hour: 1.
- Total expected active weather windows/hour: 3.2776.
- Target expected strike rate: the previous ordinary-weather baseline, 1.1388 player strikes/hour.
- Required success chance per weather window: 1.1388 / 3.2776 = **34.7449%**.
- Five independent checks: P(at least one) = 1 - (1 - q)^5.
- Required pulse chance: q = 1 - (1 - 0.3474493532)^(1/5) = **0.0818305365**, or **8.183%**.
- Expected strikes/hour: 3.2776 × 0.3474493532 = **1.1388**.

A proposed 25% chance every two minutes is rejected:
- 1 - 0.75^5 = **76.2695%** chance per 10-minute event.
- With one successful strike maximum per player/event: 3.2776 × 0.7626953125 = **2.4998** expected strikes/hour, approximately **119.5% above** the baseline.
- Without the one-success cap, the upper-bound expected number is 3.2776 × (5 × 0.25) = **4.097** strikes/hour, about **3.6 times** the baseline, assuming eligible Branches remain for each pulse.

Before each roll, the server excludes Branches already holding the active weather's mutation. No eligible Branch means skip without RNG, queue or offline replay. On a successful roll, uniformly select one eligible Branch and apply that mutation once. The same mutation may exist on different Branches, but only once per Branch. The player-level success cap prevents one weather window from striking several of the player's Branches. D94 distinct-type stacking, D95 duplicate prevention and watering closure all remain active.

Bloodmoon is included in the 3.2776 weather windows/hour and uses the same 8.183% pulse rule. Colossal's separate 30-minute battle duration remains unchanged.

**Evidence boundary:** all values above are deterministic model calculations. They are not playtest data, live event telemetry or proof of WeatherService implementation.

## 5. Permanent speed: six levels (D51)

| Level | Price | Speed points per 1-second haul | Walk speed with no points |
|---:|---:|---:|---:|
| 0 | Free | 1 | 16 |
| 1 | 36M | 2 | 17 |
| 2 | 200M | 5 | 18 |
| 3 | 900M | 12 | 19 |
| 4 | 4B | 30 | 20 |
| 5 | 18B | 80 | 21 |
| 6 | 90B | 240 | 22 |

`WalkSpeed = (16 + level) + (32 - level) × points / (points + 40,000)`. The curve approaches but never reaches 48. `CarryingSpeed = WalkSpeed × (1 - 0.04 × stumpTier)`, so Tier 6 carrying applies a 24% slowdown.

Total upgrade price: **113,136,000,000 coins**. Old speed points carry over unchanged. The fixed one-second haul interval does not change at any level.

**Paid Speed products:** existing 2×/4×/6×/8× tiers (20/50/100/200 Robux), 60 active minutes, same-tier extension, higher-tier replacement retaining remaining time, and 8-hour stored-time cap remain. The multiplier applies only to Speed Points earned per completed haul; those points are permanent. It does not directly multiply current WalkSpeed, carry speed, income or combat. See D22/D51. This is a design rule, not live product authorization.


## 6. Totems (D45)

| Totem | Price | Income bonus | Purchase cooldown | Offline extension | Approx. payback |
|---|---:|---:|---:|---:|---:|
| Mossroot Idol | 8,600 | +20% | 2 h | — | 1.4 h |
| Emberleaf Pillar | 2.4M | +30% | 3 h | — | 2.1 h |
| Sunscar Obelisk | 610M | +45% | 4 h | — | 2.9 h |
| Glimmervault Spire | 130B | +60% | 6 h | — | 3.7 h |
| Moonwhisper Shrine | 25T | +80% | 8 h | +1 h | 4.2 h |
| Seraph Crown | 4Qa | +100% | 12 h | +2 h | 4.3 h |

- Ownership and cooldowns are per-player. Each copy is permanent; a player may own up to two copies of each biome totem.
- Each copy affects up to six matching-tier planted trees in the owner's plot within its configured radius. A tree receives the bonus only once even if two same-tier copies overlap.
- Offline extensions do not add. The largest owned extension applies, making the maximum offline-credit window 10 hours (8-hour base + 2-hour extension).
- Totem effects are personal and do not affect another player's plot. Size luck and mutation chance remain removed.
- The approximate payback estimates assume the copy covers six matching-tier trees. Exact world locations, radius dimensions and actual map coverage remain UNVERIFIED until spatial validation in Rustudio against the repaired map.


## 7. Coin packs (D52)

The **300 Robux** pack is the 9-hour anchor. Every 100 Robux represents 3 hours of the player's current total passive income.

`grantCoins = max(600 × packRobux, floor(currentTotalPassiveIncomePerSecond × 32,400 × packRobux / 300))`.

| Pack | Income hours | Minimum coins | Grant at 322,000 coins/s |
|---:|---:|---:|---:|
| 50 Robux | 1.5 | 30,000 | 1,738,800,000 |
| 100 Robux | 3 | 60,000 | 3,477,600,000 |
| 300 Robux | 9 | 180,000 | 10,432,800,000 |
| 500 Robux | 15 | 300,000 | 17,388,000,000 |
| 1,000 Robux | 30 | 600,000 | 34,776,000,000 |

Income is sampled from server-owned planted-tree progression when the receipt is processed; the client never supplies income or grant amount. The formula uses whole coins and rounds down. Minimum grant equals 600 coins per Robux.

The coin balance cap remains 9 quadrillion. If the complete paid grant does not fit, credit the available space and durably queue the remaining entitlement by Roblox `PurchaseId`. Process the remainder as the player spends coins and capacity becomes available. The receipt is acknowledged only after the grant and any remainder are durably recorded. Receipt processing must be idempotent; never lose or duplicate paid value.


## 8. Rewards and boards (D43, D46-D48)

`rewardIncomeBasisPerSecond = max(currentTotalPassiveIncomePerSecond, baseIncomeForHighestOwnedAxeTier)`.
`rewardCoins = floor(rewardIncomeBasisPerSecond × 60 × rewardMinutes)`.

| Reward | Income-basis minutes | Eligibility / measurement |
|---|---:|---|
| Daily goal (3 per day) | 10 each | Existing approved goal rules |
| Weekly goal | 60 | Existing approved goal rules |
| Tree Index 25% / 50% / 75% / 100% | 30 / 60 / 120 / 240 | Combined launch species + mutation-type completion; one claim per milestone |
| Colossal shared base | 10 | Each eligible contributor at 10% maximum event HP in server-applied damage |
| Colossal contribution bonus | Up to 20 | `20 × participantDamage / highestEligibleDamage` minutes |

- The initial ordinary-tree stump award goes to the highest-damage eligible connected contributor after the 10% maximum-tree-HP threshold. Ties go to the contributor who first crossed the threshold; server sequence resolves same-tick ties. Damage is server-applied and capped at remaining HP. Disconnect before reward resolution excludes reward and participation credit.
- One physical Colossal stump/specimen exists. The highest-damage eligible connected contributor determines its drop position: approximately 1–2 meters in front of that player. The specimen remains a single contestable world object; the contributor does not automatically receive it in inventory. It carries Celestial. All eligible participants receive the shared base reward plus their own contribution bonus and event participation credit. Repeated future events may reward the same player; event IDs prevent duplicate claims for the same event. (D61; supersedes the earlier winner-award wording.)
- Free rewards are paid when earned and clipped at the 9-quadrillion balance cap; they are not queued. Paid coin packs are different and preserve overflow through a pending receipt remainder.
- Global boards: **speed** = permanent D51 WalkSpeed (points permanently earned during paid time remain included; temporary multiplier and carrying slowdown are not); **carried** = unique stump IDs delivered by each player; **stolen** = qualifying bat-hit thefts successfully delivered, subject to D57; **income** = current server-calculated total planted-tree coins/second, excluding offline extensions.
- Equal leaderboard scores share rank. Permanent counters update only when increased. Current income updates after relevant plot changes with at most one write per player per 60 seconds, plus join/leave reconciliation. Use server-owned global OrderedDataStores; no seasonal reset or server challenges.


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

## 10. Plot expansion, seeds, offline (D69 / D70)

- Plot capacity: **8 starting trees**, 8 expansions of +4 each, **40 maximum** per plot.
- Historical pre-D80 D70 candidate prices: `240,000; 240,000; 90,000,000; 110,000,000; 23,000,000,000; 4,100,000,000,000; 700,000,000,000,000; 790,000,000,000,000`. Superseded by D80's re-scaled expansion prices in Master Guide §5.4 and Field 05.
- Price basis: Common Small plot income at the expected axe stage × 4–12 target minutes × 60 seconds; 25% of the next axe price is a ceiling at tiers 2–5; round half-up to two significant figures. Full derivation and payback are recorded in Master Guide §5.4 and Field 05.
- Expected axe tiers by expansion: `2, 2, 3, 3, 4, 5, 6, 6`; these are pricing reference stages, **not hard purchase gates**.
- Total one-time cost for all eight expansions: **1,494,123,200,480,000 coins**.
- The previous `3,000,000 × 1.9^n` formula is superseded. Purchase transaction/handler is deferred; values are calculation/config data only.
- One stump makes one seed.
- Offline: `income × smaller of (time away, 8 h + best totem extension)`.
- Balance limit 9 quadrillion.
- Earlier 4-to-24 simulation outputs and values using the old expansion curve remain historical; use the D70-updated model and tests for the new candidate schedule.

## 11. Still OPEN (owner-led content or unverified world inputs)

- Egg and pet contents, abilities, passive values, odds, prices, acquisition and equipment capacity remain owner-led OPEN production. Nothing is invented here.
- Legendary and Mythical tree species names remain OPEN owner-led content.
- D60 resolves Legendary stump lifetime at 30 seconds for every biome tier.
- D62 resolves the tree-slot replacement lifecycle: the vacancy clock starts immediately at chop and is independent of the stump. A different tree/event replaces the source in the same slot after the configured delay, regardless of stump carry/delivery/expiry.
- Exact per-biome vacancy delays and seven-outcome probability rows remain OPEN; the 15-second example is not final.
- Colossal active-event concurrency and safe tree/stump spawn-point overlap remain OPEN implementation-facing constraints.
- Totem world positions, coverage radius dimensions and actual number of matching-tier plot trees inside each radius remain UNVERIFIED pending repaired-map spatial inspection.
- The exact launch species/mutation catalog count must be snapshotted from the approved Content Registry before Index milestone implementation. The counting rule itself is finalized in D46.


## 12. Limits of this work

- These are **model results, not playtest data**. Loop times, stump loss and theft rates are assumptions.
- Walk speed does not shorten loop time in the model, so real progress may be a little faster.
- With plain trees only, the model matches your old days for Average and Active players, but **not for Slow** (Amber day 55 against 30).
- D46 Index reward values and counting rules are now finalized, but the progression model does not yet simulate Index rewards. Add them to the next model revision and test the effects; competition for rare trees is still not simulated.
- Eggs, pets and paid products other than coin packs are not modelled.
- The owner approved D43/D45-D52 and D56-D58 on 2026-12-26 and D60-D62 on 2026-12-27. The Economy Foundation is still NOT ACCEPTED: the model must be synchronized to the current full decision set, including the per-biome D62 delays and spawn tables, rerun and independently reviewed. Historical simulation results remain model output, not playtest evidence.



## 13. Post-merge workflow revalidation — 2026-12-26

PR #88 was merged into `main` at `900f827631aca81148f53edce6f70fdd3729dc5e`. The workflow's corrected push-branch filter was then exercised by [GitHub Actions run #51900396261](https://github.com/arima-ki/Chop-A-Tree/actions/runs/51900396261) on the exact PR #88 head. The complete job succeeded:

- Python 3.12 compilation: PASS.
- Model integrity checks: 52/52 PASS.
- Repository unit tests: 50/50 PASS.
- Corrected 200-seed candidate progression report: PASS.

This is repository/model verification only. It does not prove Roblox Studio or LIVE gameplay, approve any candidate values, resolve owner decisions, or authorize Config/gameplay implementation. See [[Economy Owner Decision Review 2026-12-26]] for the remaining decision register.


Detailed D97 derivation and the rejected 25%-per-two-minute comparison: [[03 Development/02 Phase 1 - Core Vertical Slice/04 Reports/D97 Weather Duration and Mutation Strike Probability 2027-01-01]].
