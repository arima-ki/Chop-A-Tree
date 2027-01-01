---
title: Field Specification - Shops and Coin Economy
tags: [game, field, shops, coins, economy, purchases]
updated: 2026-12-31
authority: Master Guide v1.5; Decisions D19, D28, D50, D53, D56-D58, D75 and D80
---

# Field 09 — Shops and Coin Economy

> [!important] Purpose
> This page contains the in-world shop categories, coin sources and sinks, final deterministic coin catalogs, income formula references, number safety and purchase-processing rules. A shop's physical placement approval does not approve its screen/UI design.

## 1. Currency and economic design

There is one ordinary in-game currency: **Coins**.

Principles:
- Planted trees are the main engine of income.
- Trees pay Coins per second; there is no fruit economy.
- Coins buy deterministic, approved progression and equipment. Ordinary Eggs are free personal-stock rewards; hatching is not a Coin sink.
- Passive income rewards specimen quality but is not the only way to progress.
- Economy state, prices, rewards and grants are server-owned.
- Visual rarity and economic value are related through explicit multipliers; do not assume a visual rarity automatically sets an arbitrary payout.
- Random rewards must not be funded by Robux or Robux-purchasable Coins. Ordinary pet hatches remain free-stock only under D90.

### Coin sources

Approved source categories:
- planted-tree passive income, online and offline;
- approved daily/weekly goal rewards, subject to the approval audit in [[12 Goals and Live Operations]];
- shared event reward pools such as Colossal;
- approved Coin Developer Products.

### Coin sinks

Approved deterministic sink categories:
- coin-only axe purchases;
- the integrated six-level permanent hauling/speed progression;
- hidden biome totems;
- plot expansion;
- pet-equip capacity upgrades from 3 to 6;
- other deterministic shop items only when individually owner-approved.

Ordinary Eggs, incubator claims and pet hatching are not Coin sinks under D90. There is no separate Run Multiplier purchase track.

A late-game sink gap is an accepted watch item (R3). A cosmetic Coin shop may be considered in Phase 6 only if measured playtests show excessive Coin accumulation. It is not approved launch stock and must not introduce random outcomes or gameplay advantages without approval.


## 2. Approved physical shop placements

The four approved in-world placements are:
1. Axe Shop.
2. Egg Shop.
3. Speed Multiplier Shop.
4. Equipment Shop.

**Only physical placement is approved.** Interfaces, windows, screen layouts and interaction presentation remain NOT APPROVED. Purchase processing as a server capability is approved, but only catalogs and prices explicitly marked final may be configured.

Totems are not Equipment Shop items. They are hidden purchases inside their corresponding biomes.

## 3. Axe Shop — final coin catalog

All six axes are coin-only. There are no mandatory sequential purchase gates and no extra unlock requirements. A player can buy any axe when they can afford it. Buying an axe equips/replaces the currently equipped axe. A previously purchased axe can be re-equipped through the Axe Shop without another charge.

| Axe tier | Axe | Damage | Coin price | Approval |
|---:|---|---:|---:|---|
| 1 | Basic | 10 | Free | FINAL |
| 2 | Stone | 30 | 2,000 | FINAL |
| 3 | Arcane | 90 | 77,600 | FINAL (D80) |
| 4 | Obsidian | 270 | 46,720,000 | FINAL (D80) |
| 5 | Supreme | 810 | 4,966,400,000 | FINAL (D80) |
| 6 | Amber | 2,430 | 94,208,000,000 | FINAL (D80) |

The damage progression follows:

**AxeDamage(a) = 10 × 3^(a − 1)**

Axe ownership and the currently equipped axe must be persisted using the actual inspected Data profile schema. Do not assume a field name or perform a live migration based only on this design table.

## 4. Speed Multiplier Shop — permanent progression

The Speed Multiplier Shop represents the **permanent coin-purchased six-level hauling/speed progression**, not the paid Robux Speed product.

| Level | Upgrade price | Speed Points per completed one-second haul | Base WalkSpeed before points |
|---:|---:|---:|---:|
| 0 | Free | 1 | 16 |
| 1 | 36 million | 2 | 17 |
| 2 | 200 million | 5 | 18 |
| 3 | 900 million | 12 | 19 |
| 4 | 4 billion | 30 | 20 |
| 5 | 18 billion | 80 | 21 |
| 6 | 90 billion | 240 | 22 |

Total cost of all six upgrades: **113,136,000,000 coins**. The completed haul interval remains exactly one second at every level.

The permanent WalkSpeed formula and carrying slowdown are documented in [[06 Hauling and Speed]]. Do not restore the superseded five-station/eight-level Run Multiplier model.

## 5. Hidden biome totems — coin purchases

Totems are found and purchased in their corresponding biomes, not in the Equipment Shop.

| Biome tier | Totem | Price | Income bonus | Personal purchase cooldown | Offline extension |
|---:|---|---:|---:|---:|---:|
| 1 | Mossroot Idol | 8,600 | +20% | 2 hours | — |
| 2 | Emberleaf Pillar | 192,000 | +30% | 3 hours | — |
| 3 | Sunscar Obelisk | 3,904,000 | +45% | 4 hours | — |
| 4 | Glimmervault Spire | 66,560,000 | +60% | 6 hours | — |
| 5 | Moonwhisper Shrine | 1,024,000,000 | +80% | 8 hours | +1 hour |
| 6 | Seraph Crown | 13,107,200,000 | +100% | 12 hours | +2 hours |

Ownership is permanent and per-player, maximum two copies of each biome totem type per player. Cooldowns are personal. Each copy can affect up to six matching-tier trees in the owner's plot within its radius; overlapping same-tier copies count once per tree. The largest owned offline extension applies; extensions do not add. Full behavior and spatial-verification limits are in [[08 Totems]].

## 6. Plot expansion — coin prices (D69 / D70 calculation)

Each plot starts with capacity for **8 trees**. Eight expansions add **4 trees each**, for a final maximum of **40 trees per plot**.

**D80 re-scaled plot-expansion prices (Coins):**

| Upgrade | Capacity | Expected axe stage (reference only) | D80 price |
|---:|---:|---|---:|
| 1 | 8 → 12 | Stone (T2) | 19,000 |
| 2 | 12 → 16 | Stone (T2) | 19,000 |
| 3 | 16 → 20 | Arcane (T3) | 580,000 |
| 4 | 20 → 24 | Arcane (T3) | 720,000 |
| 5 | 24 → 28 | Obsidian (T4) | 12,000,000 |
| 6 | 28 → 32 | Supreme (T5) | 170,000,000 |
| 7 | 32 → 36 | Amber (T6) | 2,300,000,000 |
| 8 | 36 → 40 | Amber (T6) | 2,600,000,000 |

These D80 prices replace the pre-D80 D70 schedule that used 125× biome-tier income. D80's 10× tier ratio rescales income-linked prices while preserving the original time-to-afford targets. Expected axe stage is a reference only, not a purchase gate. The eight upgrades total **5,083,338,000 Coins**. Former D70 affordability/payback outputs are historical and are not current model evidence. Purchase handling, coin deduction and UI remain separate implementation work.

## 6A. Ordinary Egg stock and incubation — free personal rewards (D75, D90)

The six ordinary Egg categories use the existing personal-stock chance system. Under D90, **ordinary Eggs are free**: no Coin price, Robux price, paid restock, paid reroll, paid hatch skip, paid incubator position or paid probability modifier exists. The historical D75 price bands below are retired and must not be configured.

| Egg | Egg tier | Per-player stock chance/hour | Mean wait | Hatch timer |
|---|---|---:|---:|---:|
| Wild | Common | 100% | 1.00 h | 10 min |
| Enchanted | Uncommon | 60% | 1.67 h | 20 min |
| Ancient | Rare | 30% | 3.33 h | 40 min |
| Primal | Legendary | 15% | 6.67 h | 60 min |
| Mystic | Mythical | 7.5% | 13.33 h | 180 min |
| Eternal | Secret | 3% | 33.33 h | 360 min |

**Stock contract**
- Each tier has an independent server-UTC hourly check while the player's saved pending stock for that tier is empty. A success creates exactly one pending unit; at most one pending unit per tier per player.
- Stock is personal, saved and never expires. Another player's claim does not affect it.
- After a player claims a stocked Egg into an incubator, that tier becomes eligible again at the next exact UTC-hour checkpoint.
- First evaluation occurs when personal shop data is initialized. Persist the last evaluated UTC checkpoint. Missed offline checks use 1-(1-p)^n and can create at most one pending unit per tier.
- Multiple tiers may stock in the same hourly checkpoint. Mean waits are statistical averages, not promises or countdowns.

**Free claim and hatch transaction**
- Each player has three incubator positions, separate from equipped-pet capacity and plot tree capacity.
- Claim is allowed only when the player has a pending free stock unit, an empty incubator and one reserved pet-inventory slot.
- The server rolls and durably saves exactly one hatch result when it accepts the incubator claim, consumes the pending stock unit, reserves pet inventory capacity and records server-UTC ReadyAtUnix. This is one idempotent transaction; retries reuse the same saved result.
- The hatch timer continues offline using server UTC. The result is hidden until the timer completes and the player claims it. A completed Egg never expires and remains in its incubator until claimed.
- Claim transfers the already-saved pet copy into inventory and frees the incubator position. It never rerolls.
- No paid timer skip, acceleration, reroll, restock or extra incubator position is permitted.

Display the stock odds and every possible pet/bonus-trait outcome clearly. The displayed odds and server roll must use the same server-owned hatch table. Because the D90 acquisition path contains no Coin or Robux payment for the random outcome, it is a free reward path, not a paid purchase. Any future paid random access, purchase-funded restock/skip/reroll or pet trading proposal requires a new owner decision and a fresh review of current Roblox policy.

D90 also resolves pet inventory/equip progression: 60 owned pet copies including equipped and incubating reservations; duplicate copies remain unique, but only one copy of a species may be equipped at once. Start with 3 equip slots; deterministic Coin upgrades to 4/5/6 cost 19,200 / 288,000 / 2,880,000. Field 13 is the detailed source. Pet assets and Egg Shop interface remain owner/modeler production.


## 7. Tree-income equation and examples

For biome tier t:
- base Common Small income is **10^(t − 1) coins per second**;
- rarity and size multipliers are taken from [[03 Trees and Specimens]];
- each distinct mutation type multiplies income;
- the applicable matching-tier totem adds its approved income bonus;
- the entire modifier product is capped at ×40.

**TreeIncome = TierBaseRate × min(40, Rarity × Size × MutationProduct × (1 + TotemBonus))**

Plot income is the sum of all Growing-tree income rates.

### Example from the approved model

Tier 3 Rare Large with Gilded, no totem:
- Tier 3 base rate under D80 = 100 coins/second.
- Rare base-income multiplier = 1.75.
- Large size multiplier = 2.5.
- Gilded on Rare = 2.2.

**100 × 1.75 × 2.5 × 2.2 = 962.5 coins/second**

At a whole-coin display boundary, flooring gives **962 coins/second**. The server's accrual and display rounding strategy must be applied consistently.

## 8. Effective tier and offline income

A planted tree earns using the lower of its own tree tier and the player's highest owned axe tier:

**PayingTier = min(TreeTier, HighestOwnedAxeTier)**

Buying a higher axe automatically increases the paying tier of already-planted trees when eligible. It does not reroll or delete the specimen. See [[05 Plots and Growth]].

Base offline credit is 8 hours, extended by the highest applicable totem, to a maximum of 10 hours:

**OfflineCoins = TotalApprovedTreeIncomePerSecond × min(TimeAway, 8h + HighestTotemExtension)**

All time is server UTC. Offline credit is clipped to the 9-quadrillion balance cap.

## 9. Coin cap, safe display and arithmetic

- Balance cap: **9,000,000,000,000,000 coins (9 quadrillion)**.
- Balance is stored as a double.
- Accrual stops at the cap.
- Offline credit and free rewards are clipped to available room.
- Balance displays **MAX** at the cap.
- Short notation: K, M, B, T, Qa.
- Prices never exceed 5 quadrillion coins.
- Avoid trusting any client-supplied balance, amount, price or income number.
- Paid coin products are treated differently from free rewards: unpaid paid value must be durably preserved by PurchaseId, not discarded. See [[10 Monetization]].

## 10. Deterministic coin-purchase and free Egg-claim request contracts

When a player requests a deterministic Coin purchase, the server:
1. identifies the requested item in the approved server-owned catalog;
2. obtains its price from Config, never from the client;
3. validates player identity, item eligibility, ownership and current state;
4. checks the current server-owned Coin balance;
5. performs the balance deduction and item grant as one protected transaction, without yielding between the critical check/deduct/grant sequence;
6. records the reason for the economy transaction for analytics/audit;
7. replicates the new balance and approved result to the client.

Reject unknown, draft or unapproved catalog keys.

The free Egg claim is a separate server-authoritative transaction and **does not debit Coins**:
1. validate the player's own pending stock unit, one empty incubator position and one available/reserved pet-inventory slot;
2. roll exactly one hatch result on the server and durably save it with the claim, stock consumption, inventory reservation and server-UTC ReadyAtUnix;
3. make the operation idempotent; a retry returns the same saved result and cannot reroll or consume another stock unit;
4. reveal/transfer the saved pet only after the hatch timer is complete and the player claims it;
5. release the inventory reservation and incubator position in the same durable claim transaction.

Never trust client-supplied stock, odds, rarity, pet key, timer, price or result. No Egg purchase, paid restock, paid timer skip, paid reroll or paid probability modifier exists under D90.


## 10. Progression pacing targets and economy simulation

These figures are from the Master Guide's economy model. They are **simulation outputs, not measured player behavior or playtest evidence**.

### Approved pacing targets

The intended average-player milestones are:
- Obsidian axe near Day 3.
- Supreme axe near Day 10.
- Amber axe near Day 24.

The simulation's rounded purchase timings place the Average profile near Day 4 for Obsidian, Day 11 for Supreme and Day 24 for Amber. These differences are retained as model output; do not rewrite the target based on the model alone. The old statement “Amber after 24 hours of play” is retired.

### Simulation profile assumptions

| Profile | Efficiency | Stumps lost | Day 1 playtime | Later playtime |
|---|---:|---:|---:|---:|
| Slow | 50% | 25% | 25 minutes | 20 minutes every other day |
| Average | 70% | 15% | 45 minutes | 30 minutes daily |
| Active | 90% | 10% | 90 minutes | 60 minutes daily |

Shared assumptions:
- Biome distances: **60–410 studs**.
- Modelled loop duration before efficiency: **26–77 seconds**.
- Plot capacity: **8 trees initially, expanding to 40** under D69. This simulation baseline predates D69 and is not a current affordability result.
- Offline credit: capped at 8 hours in this simulation baseline.
- Purchase order: axe first, then training and plot expansion, with expansion spending limited to up to 25% of the next axe price. This expansion-spending constraint is a historical simulation assumption, not an approved D69 price rule.
- The model used Common Small trees only; it did not model the full rarity/size/mutation distribution.

### Modelled axe purchase times

| Axe | Slow profile | Average profile | Active profile |
|---|---|---|---|
| Stone | 11 minutes, Day 1 | 10 minutes, Day 1 | 10 minutes, Day 1 |
| Arcane | 25 minutes, Day 2 | 45 minutes, Day 1 | 44 minutes, Day 1 |
| Obsidian | 45 minutes, Day 4 | 105 minutes, Day 4 | 90 minutes, Day 2 |
| Supreme | 145 minutes, Day 14 | 315 minutes, Day 11 | 510 minutes, Day 9 |
| Amber | 305 minutes, Day 30 | 705 minutes, Day 24 | 1,290 minutes, Day 22 |

### Average-profile model outputs

| Time point | Modelled passive income |
|---|---:|
| Day 1 | 500 coins/second |
| Day 3 | 375,000 coins/second |
| Day 7 | 46.9 million coins/second |
| Day 14 | 5.9 billion coins/second |
| Day 30 | 732 billion coins/second |

Other Average-profile outputs:
- HISTORICAL MODEL OUTPUT (pre-D69): plot capacity reached 4 trees on Day 1 and 24 trees from Day 3. Re-run after expansion prices are approved; do not use this as the 8-to-40 progression forecast.
- Modelled WalkSpeed at the corresponding checkpoints: **16.9, 22.5, 46.2, 47.4 and 47.8**.

### Interpretation and limitations

- Progression is calendar-bound in this model. The Active profile plays about **1.8 times** as many minutes as the Average profile yet reaches Amber only about two days earlier.
- Active play is therefore expected to pay through better specimens, spectacles and goals, not simply through more minutes played.
- The offline cap is a major pacing lever.
- The model assumes only Common Small trees. The guide estimates real specimens add about **×1.34** on average, which would make real progression faster.
- Prices are to be re-solved after the first measured specimen distribution at the Phase 3 exit.

**D80 status:** the numerical progression snapshots in this section were generated under the earlier 125× tier-income model. They are retained as historical evidence only and are not current post-D80 pacing results. The post-D80 model still needs a fresh run and independent review.

Do not treat any simulated date, income rate or playtime as a guarantee. Re-run the model against actual, isolated playtest evidence before changing approved prices.

## 11. Sources and dependencies

- Master Guide v1.5 §§3, 5.1–5.5, 5.8–5.14, 7.3–7.5; Decisions D80.
- Decisions D28, D50, D53, D56 and D58.
- [[03 Trees and Specimens]], [[05 Plots and Growth]], [[06 Hauling and Speed]], [[08 Totems]], [[10 Monetization]], [[14 Data, Remotes, Persistence and Security]].
