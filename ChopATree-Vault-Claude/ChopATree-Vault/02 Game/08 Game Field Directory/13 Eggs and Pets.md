---
title: Field Specification - Eggs and Pets
tags: [game, field, eggs, pets, egg-shop, hatch, restock, bloodmoon]
updated: 2026-12-31
authority: Master Guide v1.5; Decisions D39-D40, D74-D77 and D80-D82; owner-approved Pet Passive Design Research Draft v0.1
---

# Field 13 — Eggs and Pets

> [!important] Current status
> The six ordinary Egg Shop categories, personal hourly stock chances, all 30 ordinary pets, hatch distributions, signature passives and bonus-trait design are **APPROVED by D75**. D80 supersedes D75's numerical egg price bands pending recalculation under the 10× tier-income model. D77 finalizes Branch Luck and confirms that size is rolled once when the Watering Pot action is accepted. Pet size-luck passives use the highest-source-only rule alongside Branch Luck; pet mutation passives may target only live-server Pre-planted Branches and cannot mutate Growing trees. Exact target-selection priority among multiple eligible branches remains OPEN. This is design approval only; it does not prove the shop UI, assets, pet models, passive service, save schema, Config or runtime behavior are implemented or verified. The Bloodmoon Egg remains separate under D74.

## 1. Free ordinary Egg stock and incubation (D75, D90)

The six ordinary Egg categories remain: Wild, Enchanted, Ancient, Primal, Mystic and Eternal. **Every ordinary Egg is a free personal-stock reward.** No Coin price, Robux price, paid restock, paid reroll, paid slot, paid hatch skip or paid probability modifier exists. The same Coins wallet remains; no egg-only currency is added.

| Egg | Egg tier | Per-player stock chance per eligible UTC hour | Mean wait while eligible | Hatch timer |
|---|---|---:|---:|---:|
| Wild | Common | 100% | 1.00 h | 10 min |
| Enchanted | Uncommon | 60% | 1.67 h | 20 min |
| Ancient | Rare | 30% | 3.33 h | 40 min |
| Primal | Legendary | 15% | 6.67 h | 60 min |
| Mystic | Mythical | 7.5% | 13.33 h | 180 min |
| Eternal | Secret | 3% | 33.33 h | 360 min |

**Personal stock rules**
- Each egg tier has an independent per-player chance at each eligible server-UTC hourly checkpoint. Chances do not sum to 100%; multiple tiers may stock in the same checkpoint.
- A check runs only while that player's saved pending stock for the tier is empty. A success creates exactly one stock unit; at most one pending unit per tier.
- Stock is personal and saved; another player's claim does not affect it. Stock never expires.
- After a player claims a stock unit into an incubator, that tier next becomes eligible at the next exact UTC-hour checkpoint.
- The first evaluation occurs when the player's personal shop state is initialized. Persist the last evaluated UTC checkpoint.
- For n missed eligible hourly checkpoints while offline and with no pending stock, chance is 1-(1-p)^n; a successful catch-up creates at most one pending unit for that tier.
- Mean waits are statistical averages, not promises or countdowns.

**Claim and incubation transaction**
- Three incubator positions are available per player, separate from equipped-pet capacity and tree-plot capacity.
- A free stocked Egg can be claimed only when an incubator position and one reserved pet-inventory slot are both available.
- On the first accepted claim, the server reserves one of the 60 pet-inventory slots, selects and durably saves exactly one hatch result, records a server-UTC ReadyAtUnix timestamp, consumes the pending stock unit and starts the hatch timer. This is one idempotent transaction. A retry reuses the same stored result.
- The result is not exposed until the timer completes and the player claims it. The Egg does not expire, and the completed position remains occupied until claimed.
- Offline time counts toward the hatch timer using server UTC. Client clocks never determine readiness.
- No paid timer skip, acceleration, reroll or restock is permitted.


## 2. Pet rarity and hatch odds

Egg tier and pet rarity are separate. Each ordinary egg has one Common, Rare, Legendary, Mythical and Secret pet outcome. There is no Uncommon pet outcome in these 30 ordinary eggs.

| Egg | Common | Rare | Legendary | Mythical | Secret |
|---|---:|---:|---:|---:|---:|
| Wild | 70% | 22% | 6% | 1.5% | 0.5% |
| Enchanted | 62% | 25% | 9% | 3% | 1% |
| Ancient | 52% | 28% | 14% | 4.5% | 1.5% |
| Primal | 42% | 30% | 19% | 7% | 2% |
| Mystic | 32% | 28% | 23% | 14% | 3% |
| Eternal | 22% | 25% | 27% | 22% | 4% |

Each rarity maps to the single pet of that rarity for the same egg in §3. These percentages are therefore also the final individual-pet outcome chances; each egg row totals exactly 100%. Server rolls and player-facing disclosures must use the same approved data.

## 3. Approved ordinary pet roster and signature passives

| Egg | Pet | Rarity | Signature passive(s) | Success chance / check interval | Approved effect |
|---|---|---|---|---|---|
| Wild | Acorn Mouse | Common | Pocket Harvest | 30% / 8 min | Tree passive coin income ×1.18 for 3 min. |
| Wild | Mossback Toad | Rare | Mossbound Mark | 0.9722% / 15 min | Applies Mossbound ×1.10 to one eligible Pre-planted Branch. |
| Wild | Verdant Stag | Legendary | Canopy Dividend | 20% / 14 min | Tree passive coin income ×2.16 for 3 min. |
| Wild | Elderbloom Owl | Mythical | Oracle's Nudge | 20% / 18 min | Adds +8 percentage points to one other equipped pet's next passive check. |
| Wild | Worldroot Guardian | Secret | Worldroot's Favor; Rootsong | 25% / 24 min; 2.7778% / 30 min | First: ×2.00 size luck on next eligible watering/size roll. Second: applies Rootsong ×1.20 to one eligible Pre-planted Branch. |
| Enchanted | Dewdrop Fawn | Common | Dewdash | 25% / 10 min | Speed Points per completed 1-second haul ×1.27 for 3 min; no direct WalkSpeed change. |
| Enchanted | Moonpetal Moth | Rare | Moonlit Seed | 18% / 12 min | ×1.40 size luck on next eligible watering/size roll. |
| Enchanted | Glowcap Fox | Legendary | Glowlink | 25% / 14 min | Adds +6 percentage points to one other equipped pet's next passive check. |
| Enchanted | Willowlight Sprite | Mythical | Willow Relay | 20% / 18 min | Reduces remaining cooldown of every other equipped pet by 12%; 50% base-cooldown floor. |
| Enchanted | Enchanted Warden | Secret | Warden's Chorus; Arcane Focus | 20% / 24 min; 15% / 30 min | First: reduces up to two other pets' remaining cooldowns by 30%, respecting the 50% floor. Second: adds +12 percentage points to one other pet's next scheduled check. |
| Ancient | Rootback Turtle | Common | Shellbreaker | 25% / 10 min | Axe damage against trees ×1.27 for 3 min; no bat/player-combat effect. |
| Ancient | Amber Lynx | Rare | Keen Instinct | 20% / 12 min | Adds +8 percentage points to one other equipped pet's next passive check. |
| Ancient | Runestone Ram | Legendary | Runic Force | 20% / 14 min | Axe damage against trees ×1.87 for 4 min; no bat/player-combat effect. |
| Ancient | Fossil Crown Stag | Mythical | Primordial Measure | 15% / 20 min | ×1.75 size luck on next eligible watering/size roll. |
| Ancient | Elderstone Behemoth | Secret | Bedrock Breaker; Stoneheart | 20% / 24 min; 2.7778% / 30 min | First: axe tree-damage ×3.00 for 4 min. Second: applies Stoneheart ×1.25 to one eligible Pre-planted Branch. |
| Primal | Emberpaw Wolf | Common | Pack Momentum | 25% / 10 min | Speed Points per completed 1-second haul ×1.20 for 4 min. |
| Primal | Thunderhorn Elk | Rare | Thunderstride | 20% / 12 min | Speed Points per completed 1-second haul ×1.45 for 4 min. |
| Primal | Ironbark Bear | Legendary | Ironbound | 18% / 15 min | Reduces one other equipped pet's remaining cooldown by 25%, respecting the 50% floor. |
| Primal | Sunscale Drake | Mythical | Solar Pulse | 15% / 20 min | Tree passive coin income ×3.00 for 4 min. |
| Primal | Stormcrest Eagle | Secret | Tempest Flight; Tempest Crown | 20% / 24 min; 2.7778% / 30 min | First: Speed Points per completed 1-second haul ×2.60 for 6 min. Second: applies Tempest Crown ×1.25 to one eligible Pre-planted Branch. |
| Mystic | Dreamroot Dryad | Common | Dreamseed | 20% / 12 min | ×1.25 size luck on next eligible watering/size roll. |
| Mystic | Aurora Serpent | Rare | Aurora Veil | 1.1667% / 18 min | Applies Aurora Veil ×1.15 to one eligible Pre-planted Branch. |
| Mystic | Starveil Kitsune | Legendary | Foxfire Fortune | 20% / 15 min | Tree passive coin income ×1.94 for 4 min. |
| Mystic | Moonfire Phoenix | Mythical | Phoenix Ash | 1.5556% / 20 min | Applies Phoenix Ash ×1.25 to one eligible Pre-planted Branch. |
| Mystic | Celestial Kirin | Mythical | Celestial Measure; Starlit Bloom | 20% / 25 min; 2.3333% / 30 min | First: ×3.14 size luck on next eligible watering/size roll. Second: applies Starlit Bloom ×1.30 to one eligible Pre-planted Branch. |
| Eternal | Everbound Guardian | Common | Steadfast Guard | 20% / 14 min | Axe tree-damage ×1.47 for 3 min; no bat/player-combat effect. |
| Eternal | Chrono Wyrm | Rare | Chrono Thread | 20% / 14 min | Reduces one other equipped pet's remaining cooldown by 20%, respecting the 50% floor. |
| Eternal | Astral Behemoth | Legendary | Astral Momentum | 15% / 18 min | Speed Points per completed 1-second haul ×2.20 for 5 min. |
| Eternal | Eclipse Sovereign | Mythical | Eclipse Mark | 1.7500% / 22 min | Applies Eclipse Mark ×1.25 to one eligible Pre-planted Branch. |
| Eternal | Voidbloom Dragon | Secret | Breath of Fortune; Breathfire | 30% / 20 min; 1.8519% / 20 min | First: tree passive coin income ×1.20 total for 30 min (D82). Second: applies Breathfire ×1.35 to one eligible Pre-planted Branch. |

## 4. Bonus traits and two-passive outcomes (D75, finalized D90)

Secret pets are guaranteed exactly their two named signature passives. They do not roll a bonus trait and cannot receive a third passive. Each non-Secret pet makes one separate bonus-trait check at hatch; a success grants exactly one compatible support trait.

| Pet rarity | Bonus-trait chance |
|---|---:|
| Common | 0.20% |
| Rare | 0.50% |
| Legendary | 1.00% |
| Mythical | 2.00% |
| Secret | Guaranteed two-signature-passive pair; no bonus roll |

There is no Uncommon pet outcome in the ordinary egg tables, so no Uncommon-pet bonus rate is defined.

- **Quickened:** reduces this pet's own passive cooldown by 10%; never below 50% of its original cooldown. It is not compatible with a pet whose signature passive is already a cooldown-reduction effect.
- **Focused:** adds +3 percentage points to this pet's own next eligible passive check; final chance is capped at 45%. It is not compatible with a pet whose signature passive is already a chance-support effect.
- **Resonant:** when this pet's signature passive succeeds, reduces one other equipped pet's remaining cooldown by 8%; no chain; respects the 50% floor. It is not compatible with a pet whose signature passive already supports cooldowns.
- **Lasting:** increases this pet's timed-buff duration by 12%; it does not increase mutation multipliers, mutation proc count, chance or target count. It is compatible only with a non-Secret pet whose signature creates a timed income, axe or Speed buff.

**Compatible trait pool**
- Quickened and Focused may be rolled only when their effect category does not duplicate the pet's signature passive category.
- Resonant is excluded from signature cooldown-support pets: Willowlight Sprite, Enchanted Warden, Ironbark Bear and Chrono Wyrm.
- Lasting is limited to non-Secret timed income/axe/Speed buff signatures. It is not compatible with mutation, size-luck, chance-support or cooldown-support signatures.
- After the rarity-specific bonus-trait check succeeds, choose uniformly from that pet's compatible pool. If the compatible pool is empty, the hatch receives no bonus trait.
- Secret pets retain their two signature passives and never receive a bonus trait.

For a non-Secret pet with k compatible traits and rarity chance q, the no-bonus outcome is 1-q, and each compatible trait is q/k. The hatch table, trait compatibility pool and final outcome probabilities must be generated from the same server-owned data. The complete disclosed outcomes for every Egg row must total 100%. Hatching is free under D90; odds remain visible for clarity and player trust.

| Egg | Chance of exactly two passives per hatch | Mean hatches | Median hatches | 90th percentile |
|---|---:|---:|---:|---:|
| Wild | 0.840% | 119.0 | 83 | 273 |
| Enchanted | 1.399% | 71.5 | 50 | 164 |
| Ancient | 1.974% | 50.7 | 35 | 116 |
| Primal | 2.564% | 39.0 | 27 | 89 |
| Mystic | 3.714% | 26.9 | 19 | 61 |
| Eternal | 4.879% | 20.5 | 14 | 47 |

Formula: P(two passives) = P(Common)×0.002 + P(Rare)×0.005 + P(Legendary)×0.010 + P(Mythical)×0.020 + P(Secret)×1.000. The 1-in-N values are averages, not guarantees or pity thresholds. No pity system is approved.


## 5. Shared passive behavior and limits (D82, D90)

- Each passive has its own server-owned success chance, interval and remaining cooldown. A failed check consumes the interval. Checks run only while the pet is equipped and the owner's profile is loaded in a live server. No offline pet-passive checks are replayed.
- Reapplying the same timed buff refreshes its duration; it does not add a second copy. Within the same stat category, only the strongest active multiplier applies; same-category pet buffs never multiply. Paid Speed and pet Speed are also strongest-source-only for Speed Points per completed one-second haul.
- Coin-income buffs affect the owner's Growing-tree passive income only. They do not increase stump value, hauling rewards or Robux Coin-pack grants. The timed pet income modifier is included inside the per-tree ×40 cap; the Coin-pack receipt snapshot excludes temporary timed pet-income buffs.
- Speed buffs affect Speed Points earned from completed one-second haul intervals only. They do not directly change WalkSpeed, carrying speed or haul frequency.
- Axe-damage buffs affect tree chopping only, not bat hits or player combat.
- **Size-luck pets:** a successful size-luck passive stores a one-use pending candidate for the next valid Watering. Pending candidates persist until consumed; only the highest pet size-luck value is retained, with stable pet ID breaking ties. A rejected or failed Watering does not consume it. The candidate is consumed only after the Watering state/result is durably committed. Effective size luck is the maximum of Branch Luck, the Branch's saved eligible weather-luck candidate and the pending pet size-luck candidate; sources do not multiply. There is no paid Luck source under D90.
- Mutation passives can target **Pre-planted Branches only**. Watering locks the mutation set. A pet-sourced mutation can occur only once per type per specimen; distinct mutation types multiply. No mutation is applied to a Watering or Growing specimen.

### 5A. Time-based pet passive balance (D82)

Each time-based multiplier passive follows the rarity average-uplift targets: Common 2%, Rare 3%, Legendary 5%, Mythical 6%, Secret 8% (per passive), subject to an active multiplier cap of ×3.00. Uptime is simulated from the approved check chance, interval and duration; reapplication refreshes rather than stacks. The active multipliers below are the D82 approved values.

| Pet | Rarity | Category | Active multiplier | Intended average uplift |
|---|---|---|---:|---:|
| Acorn Mouse | Common | income | ×1.18 | 2% |
| Rootback Turtle | Common | axe | ×1.27 | 2% |
| Everbound Guardian | Common | axe | ×1.47 | 2% |
| Dewdrop Fawn | Common | speed | ×1.27 | 2% |
| Emberpaw Wolf | Common | speed | ×1.20 | 2% |
| Verdant Stag | Legendary | income | ×2.16 | 5% |
| Thunderhorn Elk | Rare | speed | ×1.45 | 3% |
| Runestone Ram | Legendary | axe | ×1.87 | 5% |
| Sunscale Drake | Mythical | income | ×3.00 | 6% target, capped |
| Starveil Kitsune | Legendary | income | ×1.94 | 5% |
| Astral Behemoth | Legendary | speed | ×2.20 | 5% |
| Elderstone Behemoth | Secret | axe | ×3.00 | 6.7% at cap |
| Stormcrest Eagle | Secret | speed | ×2.60 | 8% |
| Voidbloom Dragon | Secret | income | ×1.20 | 8% |

### 5B. Branch mutation passives (D90)

Each equipped mutation pet runs **one global check per pet per interval**, not an independent chance per Branch. The interval chance is derived from its expected successful applications over nine eligible online hours:

PerCheckChance = TargetApplications ÷ floor(540 ÷ IntervalMinutes)

| Pet | Rarity | Mutation | Factor | Interval | Expected applications per 9 eligible online hours | Chance per check |
|---|---|---|---:|---:|---:|---:|
| Mossback Toad | Rare | Mossbound | ×1.10 | 15 min | 0.35 | 0.9722% |
| Aurora Serpent | Rare | Aurora Veil | ×1.15 | 18 min | 0.35 | 1.1667% |
| Moonfire Phoenix | Mythical | Phoenix Ash | ×1.25 | 20 min | 0.42 | 1.5556% |
| Eclipse Sovereign | Mythical | Eclipse Mark | ×1.25 | 22 min | 0.42 | 1.7500% |
| Celestial Kirin | Mythical | Starlit Bloom | ×1.30 | 30 min | 0.42 | 2.3333% |
| Worldroot Guardian | Secret | Rootsong | ×1.20 | 30 min | 0.50 | 2.7778% |
| Elderstone Behemoth | Secret | Stoneheart | ×1.25 | 30 min | 0.50 | 2.7778% |
| Stormcrest Eagle | Secret | Tempest Crown | ×1.25 | 30 min | 0.50 | 2.7778% |
| Voidbloom Dragon | Secret | Breathfire | ×1.35 | 20 min | 0.50 | 1.8519% |

**Target and transaction rules**
- A successful check applies exactly one mutation to one eligible Pre-planted Branch. If no eligible target exists, the check remains due and no chance interval is consumed. If a valid target exists and the roll fails, the interval is consumed.
- Target the eligible Branch with the fewest pet-sourced mutation types; tie-break by oldest PrePlantedAt, then stable specimen ID. This distributes successful procs across waiting Branches.
- A Branch already carrying that mutation type is not eligible for that pet's check. Duplicate mutation types count once. No mutation is added after Watering.
- Pet checks run only while the owner is online, the profile is Ready and the pet is equipped. Offline checks are not replayed. The nine-hour target is **eligible online time with an eligible Branch present**, not offline Branch Luck time.
- One pet can apply its mutation to more than one Branch over time, but never more than once on the same Branch. The target check chance is per pet interval, not per Branch.
- Tree Index records the mutation on the same server-confirmed application transaction.

### 5C. Support passives and targeting (D90)

- Chance-support passives add their approved percentage points to **one other equipped pet's next scheduled check only**. Target the pet with the nearest next check time; ties use stable pet ID. No self-support, no chained support and no immediate reroll. Final check probability is capped at 45%.
- Cooldown-support passives reduce one other equipped pet's remaining cooldown; target the pet with the greatest remaining cooldown, ties by stable pet ID. No self-support, no chain. The reduced cooldown cannot fall below 50% of the target's base interval. A target receives at most one support cooldown reduction in any 10-minute window.
- Quickened modifies only its own pet's cooldown, with the same 50% floor. Focused adds +3 percentage points to its own next eligible check; the final chance remains capped at 45%. Resonant applies its 8% cooldown reduction only when its own signature passive succeeds. Lasting extends only its own timed income/axe/speed buff by 12%, not a mutation, size-luck, chance-support or cooldown-support effect.

### 5D. Size-luck source examples

| Highest source used | Small | Medium | Large | Gigantic |
|---|---:|---:|---:|---:|
| Branch just placed ×1.10 | 78.43% | 16.18% | 4.85% | 0.54% |
| Dreamroot Dryad ×1.25 | 76.18% | 17.86% | 5.36% | 0.60% |
| Moonpetal Moth ×1.40 | 74.08% | 19.44% | 5.83% | 0.65% |
| Fossil Crown Stag ×1.75 | 69.56% | 22.83% | 6.85% | 0.76% |
| Worldroot Guardian ×2.00 | 66.67% | 25.00% | 7.50% | 0.83% |
| Celestial Kirin ×3.14 | 56.03% | 32.98% | 9.89% | 1.10% |
| Branch Luck 9 h ×11.70 | 25.47% | 55.89% | 16.77% | 1.86% |
| Bloodmoon ×7.00 (when valid) | 36.36% | 47.73% | 14.32% | 1.59% |

Displayed Small percentages may be adjusted by at most 0.01 percentage point as the remainder so the row totals exactly 100%; server calculations use full precision.


## 6. Free-random-reward boundary (D90)

The ordinary Egg system is a **free personal-stock reward**. No Coin, Robux or Robux-funded purchase is required to obtain an ordinary Egg or roll its pet result. Coin Developer Products are limited to deterministic purchases; no Coin Developer Product can buy or influence a random hatch.

- No direct Robux Egg sale, Coin-priced Egg, paid stock/restock, paid incubator position, paid timer skip, paid hatch skip, paid reroll, paid pet-odds modifier or paid bonus-trait boost.
- The free stock chance and complete hatch/bonus-trait outcome odds remain visible to players for transparency. Display and server roll share the same server-owned tables.
- The server saves exactly one hatch result when the free Egg is committed into an incubator. Timer completion only unlocks claiming; it never rerolls.
- Pet trading is not approved. Any future trading or purchase-funded random reward requires a new owner decision and a fresh review of current Roblox policy before design or implementation.
- Because this path contains no Robux or Robux-purchasable currency payment for an Egg or its probability, the paid-random-item PolicyService purchase gate is not used for this free reward path. Re-open that gate if the acquisition path changes.


## 7. Pet Index, assets and shop presentation

Pet Index presentation remains approved: it appears below Tree Index; a left-side control switches between them; locked entries show silhouettes; unlocked entries show pet name, rarity, approved passive and first-discovered/unlocked date where applicable. The equipped-pet HUD is a compact display of server-confirmed owned/equipped pets and their approved benefits.

Pet and egg visual designs, models, icons, rigs and animations remain owner/modeler-supplied. Egg Shop building placement is approved; its screen/interface/layout is not approved.

Maximum equipped pets, inventory capacity/overflow, duplicate-pet handling, exact hatch presentation/duration and one exact fixed price per band remain open before implementation.

## 8. Bloodmoon Egg — separate first-release event category (D74)

The Bloodmoon Egg remains separate from the six ordinary eggs. Its own price/currency/acquisition, pet roster, pet rarities/passives, hatch odds, event reward rules and detailed integration remain OPEN. Do not copy ordinary egg price, stock, hatch or passive values into Bloodmoon.

## 9. Sources and approval trail

- Master Guide v1.5 §§5.2–5.7, 6.1–6.5, 8.7 and 12; Decisions D80-D90.
- Decisions D39–D40, D74, D75, D82 and D90.
- D90 pet mutation distribution and size-luck interaction model; MOCK calculations, not Roblox runtime evidence.
- Pet Passive Design Research Draft v0.1, approved by the owner after review.
- Roblox Creator Hub paid random item guidelines: https://create.roblox.com/docs/production/monetization/paid-random-items.

## 10. Pet inventory, equip upgrades and incubation — APPROVED by D90

### 10.1 Inventory and duplicates
- Pet inventory capacity is **60 owned pet copies per player**, including equipped pets and reserved pets inside incubators. Incubating Eggs reserve one future pet slot: ownedPetCopies + incubatingEggReservations ≤ 60.
- Duplicate hatches are allowed. Each copy has a stable server-generated unique ID. Duplicates are never automatically deleted, merged or converted.
- Only **one copy of a species may be equipped at a time**. Additional copies remain in inventory. Pet Index discovery is per species and does not create duplicate Index entries.
- Start with **3 equipped-pet slots**; permanent upgrades reach 4, 5 and 6. Maximum 6.
- Each player has **three separate Egg incubator positions**, independent of equipped-pet capacity and plot tree slots.

### 10.2 Pet Equip Upgrade — final D80-recalculated Coin prices

These upgrades live within the existing Equipment Shop category; they do not create a new physical shop building.

| Purchase | Equip capacity | Coin price |
|---|---:|---:|
| Starting capacity | 3 | Free |
| Upgrade 1 | 3 → 4 | 19,200 |
| Upgrade 2 | 4 → 5 | 288,000 |
| Upgrade 3 | 5 → 6 | 2,880,000 |

**Total cost to reach six equipped pets: 3,187,200 Coins.**

Calculation basis: eight starting tree slots and the approved Common Small reference rate. Price = 8 × R(t) × 60 × targetMinutes; slot 4 uses Tier 2 ×4 minutes, slot 5 Tier 3 ×6 minutes, slot 6 Tier 4 ×6 minutes. D80 sets R(t)=10^(t−1) Coins/second: 8×10×240=19,200; 8×100×360=288,000; 8×1,000×360=2,880,000. These are deterministic Coin sinks and cannot grant a random outcome.

**Server capacity note:** six players × six equipped pets permits up to **36 active pet representations** in one server. This is a maximum design count, not proof of mobile performance. Actual modeler-supplied pets must be inspected, distance-culled and profiled on a real Android device.

### 10.3 Free Egg claim and incubation flow

The stock chances and hatch times are defined in §1. A player may claim a pending free Egg only when an incubator position and pet-inventory reservation are available.

1. The server validates that the player has pending stock, an empty incubator position and available inventory capacity.
2. In one idempotent transaction, the server consumes the pending stock unit, reserves one pet slot, rolls one hatch outcome from the server-owned table, saves the outcome and saves a server-UTC ReadyAtUnix timestamp.
3. The timer continues while offline using server UTC. Client clocks cannot accelerate or delay it.
4. The result remains hidden until the timer is complete and the player claims it. The result is already saved; completion and claim never reroll.
5. The completed Egg never expires. It remains in its incubator position until claimed.
6. Claim transfers the reserved pet copy into inventory and frees the incubator position. A retry is idempotent.

No Robux/Coin purchase, paid timer reduction, paid hatch skip, paid reroll or paid incubator capacity exists.

### 10.4 Bloodmoon Egg boundary

Bloodmoon Egg remains a separate D74 event-earned category. Its acquisition path, event stock/cadence, roster and odds remain OPEN. It must not become a paid random purchase or be funded by Robux-purchased Coins without a fresh design and current Roblox policy review.

### 10.5 Presentation boundary

Physical Eggs, incubator positions, pets, models, icons, rigs, animations and shop interface are owner/modeler supplied. This decision defines server-side identity, inventory, timing, odds and transaction rules only. No assets or visual UI are created or approved here.




> **Status:** Proposal submitted 2026-12-28; not active design authority. Its numerical price calculations use the pre-D80 125× tier-income schedule and are historical only. D80 explicitly returns pet-value calculations for re-derivation; no current pet-equip prices are approved by this proposal. No Config, code, save schema, UI, assets or live settings are changed by this proposal.

### 10.1 Owner-confirmed constraints and proposed inventory behavior

- Pet inventory capacity: **60 owned pet copies per player**. Equipped pets count inside the 60; equipping does not create extra storage.
- Duplicate hatches are allowed. Each copy is a separate pet instance with a unique server-generated ID. Duplicate copies are not automatically deleted, merged or converted. The Pet Index unlocks a species once; later copies do not create duplicate species entries.
- Proposed safety rule: one copy of a species may be equipped at a time. Whether duplicate species may be equipped simultaneously remains open for owner confirmation.
- Egg incubation reserves one future pet-storage space per incubating egg. The proposed capacity check is: **owned pet copies + incubating eggs ≤ 60**. This prevents a completed egg from exceeding the pet inventory limit.
- The owner has requested a starting equip capacity of **3**, with permanent upgrades to **4, 5 and 6**; **6 is the maximum**. These are design constraints for this proposal. The exact purchase values below remain pending approval.

### 10.2 Pet Equip Upgrade — proposed Coin prices

Add a **Pet Equip Upgrade** section within the existing Equipment Shop. This is a new shop category, not a new physical shop building.

| Purchase | Equip capacity | Proposed price |
|---|---:|---:|
| Starting capacity | 3 | Free |
| Upgrade 1 | 3 → 4 | 240,000 Coins |
| Upgrade 2 | 4 → 5 | 45,000,000 Coins |
| Upgrade 3 | 5 → 6 | 5,625,000,000 Coins |

**Total cost to reach six equipped pets:** 5,670,240,000 Coins.

**Calculation basis.** Use the existing plot's eight starting tree positions and the approved Common Small income reference R(t)=10^(t−1) Coins/second. Proposed price = 8 × R(t) × 60 × target minutes.

- Slot 4: Historical pre-D80 Tier 2 benchmark, 4 minutes: 8 × 125 × 240 = 240,000.
- Slot 5: Historical pre-D80 Tier 3 benchmark, 6 minutes: 8 × 15,625 × 360 = 45,000,000.
- Slot 6: Historical pre-D80 Tier 4 benchmark, 6 minutes: 8 × 1,953,125 × 360 = 5,625,000,000.

These proposed prices are historical and are not approved for implementation. Re-derive the prices and test their affordability under D80 before the proposal can be reconsidered. The tier remains a pricing benchmark only, not an axe unlock requirement; no Robux purchase or second currency is proposed.

**Server-size implication.** Six players × six equipped pets means up to **36 active pet followers** in one server. This is a capacity ceiling, not proof of mobile performance. Local rendering, distance culling and real-device profiling remain required.

### 10.3 Plot egg incubation — proposed simple flow

The following incubation times use the owner's example values for Steal a Stump. They are not claims about Grow a Garden's current timers.

| Egg | Egg tier | Proposed hatch time |
|---|---|---:|
| Wild | Common | 10 minutes |
| Enchanted | Uncommon | 20 minutes |
| Ancient | Rare | 40 minutes |
| Primal | Legendary | 60 minutes |
| Mystic | Mythical | 180 minutes (3 hours) |
| Eternal | Secret | 360 minutes (6 hours) |

Proposed behavior:

1. Each plot has **three egg incubation positions**, separate from the three starting pet-equip slots and separate from tree-planting capacity. The owner/modeler must reserve those positions; no model or visual design is created by this proposal.
2. A player can purchase an egg only when an incubation position and a pet-inventory reservation are both available. The purchase places the egg directly into the open plot position; no portable egg inventory is introduced.
3. The hatch timer starts when the egg is placed. The server stores a UTC ready timestamp, so the timer continues while the player is offline and cannot be changed by the client clock.
4. The timing and persistence of the hatch result must be reconciled with the active D75 hatch-transaction contract before implementation. This proposal does not add or change any random-roll behavior.
5. When ready, the egg stays in its position until the player interacts to claim it. It does not expire. Claiming transfers the reserved pet into the player's 60-copy inventory and frees the egg position.
6. No hatch animation or special reveal is specified in this proposal.

The three incubation positions are a proposal inspired by Grow a Garden's separation of active pet slots, egg slots and stored-pet inventory. Grow a Garden's current guide describes placing an egg on the plot to start its timer and interacting with it when ready; its own egg times differ from the schedule above. See the research references in §11.

### 10.4 Trait probability boundary — not submitted for approval

The owner requested a new three-rarity trait system (six Common, four Rare and three Legendary traits) with random assignment probabilities. **No trait probability table or random trait-roll rule is included in this D77 proposal.** The existing Egg Shop uses Coins that can also be obtained through Coin Developer Products; Roblox classifies eggs purchased with Robux or Robux-purchasable in-game currency as paid random items. Adding random trait outcomes would expand that paid-random reward table. Do not add or tune such a roll under this proposal. A deterministic trait assignment or a genuinely non-paid reward path would need to be defined before a trait-acquisition design can be reviewed. D75's currently approved trait rules remain active unless and until the owner approves a compliant replacement.

### 10.5 Approval boundary

Pending owner review: the exact equip-upgrade prices; one-active-copy-per-species rule; three incubation positions; timer schedule; offline timer behavior; roll timing at placement; reservation/overflow rule; and any future deterministic trait approach. D75's approved egg price bands, stock probabilities, pet roster and hatch distributions are not changed here. Exact fixed egg purchase prices remain open.

