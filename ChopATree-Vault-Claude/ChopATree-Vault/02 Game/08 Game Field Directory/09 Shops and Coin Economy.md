---
title: Field Specification - Shops and Coin Economy
tags: [game, field, shops, coins, economy, purchases]
updated: 2026-12-28
authority: Master Guide v1.4; Decisions D19, D28, D50, D53, D56-D58 and D75
---

# Field 09 — Shops and Coin Economy

> [!important] Purpose
> This page contains the in-world shop categories, coin sources and sinks, final deterministic coin catalogs, income formula references, number safety and purchase-processing rules. A shop's physical placement approval does not approve its screen/UI design.

## 1. Currency and economic design

There is one ordinary in-game currency: **coins**.

Principles:
- Planted trees are the main engine of income.
- Trees pay coins per second; there is no fruit economy.
- Coins buy approved items. The ordinary Egg Shop is the specifically approved randomized coin-purchase exception under D75; other randomized coin outcomes require a separate owner decision.
- Passive income rewards specimen quality but is not the only way to progress.
- Economy state, prices, rewards and grants are server-owned.
- Visual rarity and economic value are related through explicit multipliers; do not assume a visual rarity automatically sets an arbitrary payout.

### Coin sources

Approved source categories:
- planted-tree passive income, online and offline;
- approved daily/weekly goal rewards, subject to the approval audit in [[12 Goals and Live Operations]];
- shared event reward pools such as Colossal;
- approved coin Developer Products.

### Coin sinks

Approved deterministic sink categories:
- coin-only axe purchases;
- the integrated six-level permanent hauling/speed progression;
- hidden biome totems;
- plot expansion;
- other deterministic shop items only when individually owner-approved.

There is no separate Run Multiplier purchase track.

A late-game sink gap is an accepted watch item (R3). A cosmetic coin shop may be considered in Phase 6 only if measured playtests show excessive coin accumulation. It is not approved launch stock and must not introduce random outcomes or gameplay advantages without approval.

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
| 3 | Arcane | 90 | 970,000 | FINAL |
| 4 | Obsidian | 270 | 7.3 billion | FINAL |
| 5 | Supreme | 810 | 9.7 trillion | FINAL |
| 6 | Amber | 2,430 | 2.3 quadrillion | FINAL |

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
| 2 | Emberleaf Pillar | 2.4 million | +30% | 3 hours | — |
| 3 | Sunscar Obelisk | 610 million | +45% | 4 hours | — |
| 4 | Glimmervault Spire | 130 billion | +60% | 6 hours | — |
| 5 | Moonwhisper Shrine | 25 trillion | +80% | 8 hours | +1 hour |
| 6 | Seraph Crown | 4 quadrillion | +100% | 12 hours | +2 hours |

Ownership is permanent and per-player, maximum two copies of each biome totem type per player. Cooldowns are personal. Each copy can affect up to six matching-tier trees in the owner's plot within its radius; overlapping same-tier copies count once per tree. The largest owned offline extension applies; extensions do not add. Full behavior and spatial-verification limits are in [[08 Totems]].

## 6. Plot expansion — coin prices (D69 / D70 calculation)

Each plot starts with capacity for **8 trees**. Eight expansions add **4 trees each**, for a final maximum of **40 trees per plot**.

**D70 calculated candidate schedule:**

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

**D70 pricing method — calculated candidate.** Use the conservative Common Small income baseline so the schedule does not depend on the still-open per-biome rarity distribution:
- Common Small income at axe/biome tier t: `125^(t − 1)` coins per second.
- Plot income benchmark: capacity before the upgrade × that tier's Common Small income.
- Raw price: benchmark plot income × target affordability minutes × 60.
- At tiers 2–5, cap the raw price at 25% of the next axe's price so a plot expansion does not crowd out the next axe. Tier 6 has no next axe, so this cap does not apply.
- Round the resulting coin price to **two significant figures, half-up** (not banker's rounding).

*The expected axe stage is a pricing reference, **not a hard unlock requirement**. The price is static. Players with stronger specimens, larger trees or mutations may afford it earlier; players with lower income may take longer. The target minutes are a balancing benchmark, not a guaranteed wait or a timer. No waiting period, Robux skip or rebirth gate is added.*

The eight upgrades cost **1,494,123,200,480,000 coins in total** if all are purchased. The added-tree payback assumes all four new capacity positions are filled with Common Small trees at the stated tier; it excludes the time required to obtain and plant those trees. These figures are a calculation candidate, not playtest results.

This is a one-time, finite progression sink: the total is **1,494,123,200,480,000 coins** for a fully expanded plot. It is not intended to solve all late-game currency inflation by itself. The old 3,000,000 × 1.9^n formula is superseded. Purchase handling, server-side deduction, UI, and any hard unlock requirements are not part of this calculation task.

## 6A. Egg Shop — approved ordinary coin catalogue and personal stock (D75)

The Egg Shop uses the existing Coins wallet. No second currency, token or egg-only balance is created.

| Egg | Egg tier | Approved price band (Coins) | Per-player stock chance/hour | Mean wait |
|---|---|---:|---:|---:|
| Wild | Common | 600–1,800 | 100% | 1.00 h |
| Enchanted | Uncommon | 75,000–225,000 | 60% | 1.67 h |
| Ancient | Rare | 9,375,000–28,125,000 | 30% | 3.33 h |
| Primal | Legendary | 1,171,875,000–3,515,625,000 | 15% | 6.67 h |
| Mystic | Mythical | 146,484,375,000–439,453,125,000 | 7.5% | 13.33 h |
| Eternal | Secret | 18,310,546,875,000–54,931,640,625,000 | 3% | 33.33 h |

Each price band is 10–30 minutes of one matching-tier Common Small tree's passive income, using `R(t)=125^(t-1)` Coins/second. The ranges are approved; choose one exact fixed Config price inside each range before enabling purchases.

**Stock contract:** independent server-UTC hourly chance checks are made for each egg tier only while that player's saved stock for the tier is empty. A success grants one stock unit; each player can hold at most one pending unit per tier. Stock is personal, saved and never expires. Another player's purchase does not affect it. After purchase, the tier next rolls at the next exact UTC hour. First evaluation occurs when personal shop data is initialized. Missed offline checks use `1-(1-p)^n` and can create at most one unit per tier. Persist the last evaluated UTC checkpoint so reconnects/server hops cannot reroll a checkpoint. Multiple egg tiers may restock in one check. No paid restock, reroll, paid extra stock slot or countdown pressure is approved.

Disclose stock odds and all final pet outcomes before Coins are spent. Since Coin Developer Products can supply the same Coins, hatching is a Paid Random Item and must use the PolicyService and odds controls in Master Guide §6.3 and Field 13. Restricted users are blocked with a clear message; policy lookup failure fails closed.

The price bands and stock chances are approved. One exact fixed price per band, shop interface, visual stock indicator and hatch presentation are not selected/approved by this decision.

## 7. Tree-income equation and examples

For biome tier t:
- base Common Small income is **125^(t − 1) coins per second**;
- rarity and size multipliers are taken from [[03 Trees and Specimens]];
- each distinct mutation type multiplies income;
- the applicable matching-tier totem adds its approved income bonus;
- the entire modifier product is capped at ×40.

**TreeIncome = TierBaseRate × min(40, Rarity × Size × MutationProduct × (1 + TotemBonus))**

Plot income is the sum of all planted-tree income rates.

### Example from the approved model

Tier 3 Rare Large with Gilded, no totem:
- Tier 3 base rate = 15,625 coins/second.
- Rare base-income multiplier = 1.75.
- Large size multiplier = 2.5.
- Gilded on Rare = 2.2.

**15,625 × 1.75 × 2.5 × 2.2 = 150,390.625 coins/second**

The model example reports **150,390 coins/second** after rounding down to whole coins. The exact UI tick/aggregation rounding strategy should be applied consistently by the server.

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

## 10. Deterministic coin-purchase and egg-hatch request contract

When a player requests a deterministic coin purchase, the server:
1. identifies the requested item in the approved server-owned catalog;
2. obtains its price from Config, never from the client;
3. validates player identity, item eligibility, ownership and current state;
4. checks the current server-owned coin balance;
5. performs the balance deduction and item grant as one protected transaction, without yielding between the critical check/deduct/grant sequence;
6. records the reason for the economy transaction for analytics/audit;
7. replicates the new balance and approved result to the client.

Reject unknown, draft or unapproved catalog keys. The approved Egg Shop requires a separate server-authoritative transaction: validate the player's own pending stock, fixed approved price, PolicyService eligibility, affordability and inventory capacity; debit Coins and record the egg/pet result in one recoverable idempotent operation. The server selects the pet using the approved hatch table. Never trust client-supplied price, stock, odds, rarity or pet key. No egg-only currency, paid restock or paid reroll is approved.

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

Do not treat any simulated date, income rate or playtime as a guarantee. Re-run the model against actual, isolated playtest evidence before changing approved prices.

## 11. Sources and dependencies

- Master Guide v1.4 §§3, 5.1–5.5, 5.8–5.14, 7.3–7.5.
- Decisions D28, D50, D53, D56 and D58.
- [[03 Trees and Specimens]], [[05 Plots and Growth]], [[06 Hauling and Speed]], [[08 Totems]], [[10 Monetization]], [[14 Data, Remotes, Persistence and Security]].
