---
title: Field Specification - Shops and Coin Economy
tags: [game, field, shops, coins, economy, purchases]
updated: 2026-12-26
authority: Master Guide v1.4; Decisions D19, D28, D50, D53 and D56-D58
---

# Field 09 — Shops and Coin Economy

> [!important] Purpose
> This page contains the in-world shop categories, coin sources and sinks, final deterministic coin catalogs, income formula references, number safety and purchase-processing rules. A shop's physical placement approval does not approve its screen/UI design.

## 1. Currency and economic design

There is one ordinary in-game currency: **coins**.

Principles:
- Planted trees are the main engine of income.
- Trees pay coins per second; there is no fruit economy.
- Coins buy deterministic approved items. Do not add unapproved random coin outcomes.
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

## 6. Plot expansion — coin prices

Each plot starts with four tree slots. Ten expansions add two slots each, for a final maximum of 24 trees.

For expansion index n = 0 to 9:

**ExpansionCost(n) = 3,000,000 × 1.9^n coins**

The expansion formula is approved. The source guide does not define an explicit rounding/display policy for non-integer intermediate results; this must be handled consistently in the eventual implementation without altering the mathematical model silently.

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

## 10. Purchase request contract

When a player requests a deterministic coin purchase, the server:
1. identifies the requested item in the approved server-owned catalog;
2. obtains its price from Config, never from the client;
3. validates player identity, item eligibility, ownership and current state;
4. checks the current server-owned coin balance;
5. performs the balance deduction and item grant as one protected transaction, without yielding between the critical check/deduct/grant sequence;
6. records the reason for the economy transaction for analytics/audit;
7. replicates the new balance and approved result to the client.

Reject unknown, draft or unapproved catalog keys. Do not implement unapproved Equipment Shop stock, egg prices, egg odds, egg currency or shop UI.

## 11. Sources and dependencies

- Master Guide v1.4 §§3, 5.1–5.5, 5.8–5.14, 7.3–7.5.
- Decisions D28, D50, D53, D56 and D58.
- [[03 Trees and Specimens]], [[05 Plots and Growth]], [[06 Hauling and Speed]], [[08 Totems]], [[10 Monetization]], [[14 Data, Remotes, Persistence and Security]].
