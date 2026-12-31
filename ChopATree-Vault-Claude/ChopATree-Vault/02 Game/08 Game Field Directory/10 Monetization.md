---
title: Field Specification - Monetization
tags: [game, field, monetization, developer-products, robux]
updated: 2026-12-31
authority: Master Guide v1.5; Decisions D10, D19, D22, D28, D52, D75, D77 and D80-D82; later owner clarification
---

# Field 10 — Monetization

> [!important] Purpose and restrictions
> This page contains the approved paid-product categories, tiers, prices, duration rules, coin formula, Luck policy gate and receipt safeguards. It does not authorize Product IDs, purchase UI, live product activation, purchases, receipt tests or changes to production economy configuration.

## 1. Approved monetization catalog

Exactly **three paid categories** are approved, all as Developer Products:
1. Speed.
2. Coin.
3. Luck.

**Gamepasses are rejected** under the current approved policy. Subscriptions and all other Developer Product categories are also not approved. Do not add more categories without an explicit owner decision.

The in-world four-shop list is separate. A physical Robux product location is not automatically approved as a fifth shop, and purchase UI remains NOT APPROVED.

## 2. Speed Developer Products

| Product key | Multiplier | Price | Active time per purchase |
|---|---:|---:|---:|
| SPEED_2X | ×2 | 20 Robux | 60 minutes |
| SPEED_4X | ×4 | 50 Robux | 60 minutes |
| SPEED_6X | ×6 | 100 Robux | 60 minutes |
| SPEED_8X | ×8 | 200 Robux | 60 minutes |

Duration behavior:
- Time is **active server time**; it pauses while the player is away.
- A same-tier purchase extends the stored time for that tier.
- A higher-tier purchase replaces a lower active tier while retaining its remaining time.
- Stored Speed time is capped at **8 hours**.
- Death, server-hop and rejoin do not erase stored time.
- A purchase already initiated must still be granted even if the effective tier changes before the receipt completes.

### Effect boundary

The paid multiplier applies only to **Speed Points earned per completed one-second haul**. Points earned during paid time are permanent progression.

It does **not** directly multiply:
- current WalkSpeed;
- carrying speed;
- passive tree income;
- axe damage;
- bat damage or combat outcomes.

See [[06 Hauling and Speed]] for the integrated permanent six-level progression. The paid product is not a separate permanent upgrade track.

## 3. Luck Developer Product

| Product key | Effect | Price | Active time |
|---|---|---:|---:|
| LUCK_2X | ×2 size luck for size rolls made when Pre-planted Branches are watered | 50 Robux | 30 active minutes |

Duration behavior:
- The timer counts active time and pauses while the player is away.
- Buying the same product extends its stored time.
- Stored Luck time is capped at **4 hours**.

Effect:
- Changes only the size roll when a Pre-planted Branch is watered while the boost is active.
- Does not change tree spawn probability, mutation chance, movement, combat or damage.
- Effective size luck is resolved when the server accepts the WaterBranch request using the highest applicable source only: max(1.00, Branch Luck, weather luck, pet size luck), where Branch Luck is doubled while paid Luck ×2 is active (D81). Weather and pet sources never multiply each other. D77 Branch Luck starts at ×1.10, grows with connected online profile-loaded time, credits offline time at 30% up to 8 cumulative hours per branch, and reaches about ×11.70 after 9 active-equivalent hours (ceiling ×12.00, D81). Paid Luck ×2 is therefore always worth about +5% to +10% over natural Branch Luck (D81), and it must still be active when WaterBranch is accepted.
- It is the only currently approved paid probability modifier.

### Required odds disclosure

Before purchase, show the numeric size odds without and with the boost:

| Size | Fresh Branch ×1.10 (no paid Luck) | Paid Luck ×2 on a fresh Branch (×2.20) |
|---|---:|---:|
| Small | 78.43% | 64.52% |
| Medium | 16.18% | 26.61% |
| Large | 4.85% | 7.98% |
| Gigantic | 0.54% | 0.89% |

While active:
- HUD shows **Luck ×2 active**.
- The Pre-planted Branch HUD shows the current luck multiplier. Any displayed size odds must use the server's effective luck value and approved probability calculation.
- Odds must match the actual server size table.

### Restricted-account policy gate

The server checks **PolicyService:GetPolicyInfoForPlayerAsync()**. If **ArePaidRandomItemsRestricted** is true:
- hide the Luck product from that player's shop view;
- refuse any Luck purchase request;
- return a clear restriction message.

Speed and Coin products are unaffected by this Luck-specific restriction check.

### Effect size

The approved average size multiplier is approximately:
- Fresh Branch without paid Luck (×1.10): **1.18**.
- Paid Luck ×2 on a fresh Branch (×2.20): **1.29**.

That is about **9.6% more average income** on a fresh Branch watered during the boost. After a 9-hour wait the boost still adds about 5.5% (D81), before other modifiers.

## 4. Coin Developer Products (D52)

Five Robux price points are approved:
**50, 100, 300, 500 and 1,000 Robux.**

The **300 Robux pack = 9 hours** of current total passive income. Therefore every 100 Robux represents three income-hours.

### Authoritative grant formula

**grantCoins = max(600 × packRobux, floor(currentTotalPassiveIncomePerSecond × 32,400 × packRobux / 300))**

Where:
- current income is sampled from server-owned planted-tree state when the receipt is processed;
- 32,400 is the number of seconds in nine hours;
- the result is rounded down to whole coins;
- the minimum is 600 coins per Robux;
- client-supplied income and grant amounts are never accepted.

### Historical worked example — pre-D80 only

The following pre-D80 example used a 322,000 coins/second income snapshot. It is retained only for audit history. D80 changes the biome-tier income ratio from 125× to 10× and explicitly requires Coin-pack worked examples to be re-derived. Do not use the old grants below as current prices or payout examples. The D52 grant formula, 300-Robux/9-hour anchor, 600-coins-per-Robux minimum and Robux price points remain unchanged.

| Price | Historical income basis | Historical grant at 322,000 coins/s | Minimum grant |
|---:|---:|---:|---:|
| 50 Robux | 1.5 hours | 1,738,800,000 | 30,000 |
| 100 Robux | 3 hours | 3,477,600,000 | 60,000 |
| 300 Robux | 9 hours | 10,432,800,000 | 180,000 |
| 500 Robux | 15 hours | 17,388,000,000 | 300,000 |
| 1,000 Robux | 30 hours | 34,776,000,000 | 600,000 |

### Balance cap and paid remainder

Coin balance is capped at **9 quadrillion**. When a paid grant is larger than the available balance space:
1. credit the amount that fits;
2. store the remaining paid entitlement in a durable pending queue keyed by Roblox PurchaseId;
3. process the remainder as later spending creates balance capacity;
4. acknowledge the receipt only after the granted amount and pending remainder are durably recorded.

Never silently discard paid value. Never grant the same PurchaseId twice. Paid coin remainder handling differs from free goals/Index rewards, which are clipped and not queued.

## 5. Purchase receipt security

- Use exactly one server receipt handler, registered once with the currently supported Roblox receipt API (verify the API at implementation time).
- The server resolves product key and grant value.
- Store the PurchaseId with the entitlement in the same durable profile update as the grant/remainder record.
- Acknowledge as granted only after the profile save is confirmed.
- If the player is absent, profile is not loaded or save fails, return not processed so Roblox can retry.
- A client purchase-finished message is for UI/analytics only. It never grants value.
- Receipt processing must be idempotent.
- A product already initiated must still be granted after a tier changes.

## 6. Rejected, deferred and prohibited product categories

Do not introduce without a new explicit owner decision:
- Gamepasses.
- Subscriptions.
- paid combat or bat advantages;
- paid mutation chance;
- paid growth items;
- paid branch-processing skips;
- paid event beacons;
- paid display capacity;
- additional Developer Product categories;
- paid-random egg outcomes or direct Robux egg purchases;
- unapproved paid movement-speed direct multiplier.

Also rejected/removed from earlier designs:
- Robux plot-steal;
- treadmills;
- tree-heart reveal;
- direct movement-speed boost model.

Deferred:
- Axe cosmetics.
- Purchasable Premium Hauler.

The ordinary Egg Shop uses existing Coins under D75; its D75 numerical price bands are superseded by D80 and remain OPEN pending recalculation under the 10× tier economy. Because Coin Developer Products can supply the same Coins, hatching is a Paid Random Item and must comply with the odds-disclosure and PolicyService gates in §6.3 before implementation. Direct Robux egg sales and additional paid-random mechanics are not approved.

## 7. Ambiguous later “2× multiplier hour cap” wording

On 2026-12-26 the owner mentioned a possible “2× speed, 2× coin, and 2× luck multiplier hour cap” change. Its intended meaning was ambiguous. Do not:
- change the current Speed 8-hour stored-time cap;
- change the current Luck 4-hour stored-time cap;
- invent a Coin time-multiplier product;
- alter approved prices or durations;
- treat this phrase as a completed new product approval.

This stays OPEN for exact clarification.

## 8. What this document does not authorize

Documentation of an approved product is not permission to:
- create or activate Product IDs;
- build the Robux product UI;
- change live product configuration;
- test actual purchases or spend Robux;
- alter production player data;
- publish a place.

Those are separately gated actions requiring the relevant explicit approval.

## 9. Sources and dependencies

- Master Guide v1.5 §§6.1–6.5, 7.4 and 7.5; Decisions D75 and D80.
- Decisions D10, D19, D22, D28 and D52.
- [[06 Hauling and Speed]], [[09 Shops and Coin Economy]], [[14 Data, Remotes, Persistence and Security]].
