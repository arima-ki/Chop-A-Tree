---
title: Field Specification - Monetization
tags: [game, field, monetization, developer-products, robux]
updated: 2026-12-31
authority: Master Guide v1.5; Decisions D10, D19, D22, D28, D52, D75, D77 and D80-D82; later owner clarification
---

# Field 10 — Monetization

> [!important] Purpose and restrictions
> This page contains the approved paid-product categories, tiers, prices, duration rules, coin formula, Luck policy gate and receipt safeguards. It does not authorize Product IDs, purchase UI, live product activation, purchases, receipt tests or changes to production economy configuration.

## 1. Approved monetization catalog (D90)

Exactly **two paid categories** remain approved, both as Developer Products:
1. Speed.
2. Coin.

**Removed by D90:** the Luck ×2 product. There are no paid size-luck products, paid mutation/rarity chances, paid Egg access, paid pet hatch, paid restock, paid reroll, paid bonus-trait boost or other paid random-outcome modifiers.

**Gamepasses are rejected** under the current approved policy. Subscriptions and all other Developer Product categories are not approved. Do not add more categories without a new owner decision.

The in-world four-shop list is separate. A physical Robux product location is not automatically approved as a fifth shop, and purchase UI remains NOT APPROVED. Product IDs, purchase UI/configuration, live grants and live purchase tests remain separately gated.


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

## 3. Retired Luck Developer Product — removed by D90

The former LUCK_2X product (×2 size luck for 30 active minutes at 50 Robux) is **retired and must not be configured, displayed, granted or retained as an active product**.

Reason: size luck changes a random size outcome. Selling that probability modifier, including through Robux-purchased access, creates a paid-random-item pathway. D90 removes the paid probability product instead of preserving it behind a restricted-account gate.

D90 size-luck sources are Branch Luck, a weather candidate saved on a fresh Branch when planted on an active struck area, a pending one-use pet size-luck candidate, and Bloodmoon ×7 when valid. They compete by maximum; they never multiply. Effective size luck is resolved and saved on the server when WaterSeed is durably accepted. No paid luck source exists.

The previous LUCK_2X odds table, active HUD label, duration/stacking rules, PolicyService purchase gate and purchase activation logic are historical and superseded. Do not use them in Config, UI or server code.


## 4. Coin Developer Products (D52, D90)

Five Robux price points are approved:
**50, 100, 300, 500 and 1,000 Robux.**

The **300 Robux pack = 9 hours** of eligible current passive income. Therefore every 100 Robux represents three income-hours.

### Authoritative grant formula

**grantCoins = max(600 × packRobux, floor(eligiblePassiveIncomePerSecond × 32,400 × packRobux / 300))**

Where:
- eligible passive income is sampled from server-owned Growing-tree state when the receipt is processed;
- include permanent rarity, rolled size, ordinary/pet mutation and applicable totem modifiers;
- include only the strongest active pet income buff for the passive-income calculation;
- exclude temporary timed pet-income buffs from the Coin-pack snapshot under D90;
- 32,400 is the number of seconds in nine hours;
- the result is rounded down to whole Coins;
- the minimum is 600 Coins per Robux;
- client-supplied income and grant amounts are never accepted.

### D80 worked example — current reference, not a guaranteed player grant

At the D80 Tier 6 Common Small reference of **100,000 Coins/second**:

| Price | Income hours | Example grant | Minimum grant |
|---:|---:|---:|---:|
| 50 Robux | 1.5 hours | 540,000,000 | 30,000 |
| 100 Robux | 3 hours | 1,080,000,000 | 60,000 |
| 300 Robux | 9 hours | 3,240,000,000 | 180,000 |
| 500 Robux | 15 hours | 5,400,000,000 | 300,000 |
| 1,000 Robux | 30 hours | 10,800,000,000 | 600,000 |

The 100,000 Coins/second example is a reference anchor only. The server samples each player's eligible passive income at receipt processing. The old 322,000 Coins/second examples are historical pre-D80 values and must not be presented as current grants.

### Balance cap and paid remainder

Coin balance is capped at **9 quadrillion**. When a paid grant is larger than the available balance space:
1. credit the amount that fits;
2. store the remaining paid entitlement in a durable pending queue keyed by Roblox PurchaseId;
3. process the remainder as later spending creates balance capacity;
4. acknowledge the receipt only after the granted amount and pending remainder are durably recorded.

Never silently discard paid value. Never grant the same PurchaseId twice. Paid Coin remainder handling differs from free goals/Index rewards, which are clipped and not queued.


## 5. Purchase receipt security

- Use exactly one server receipt handler, registered once with the currently supported Roblox receipt API (verify the API at implementation time).
- The server resolves product key and grant value.
- Store the PurchaseId with the entitlement in the same durable profile update as the grant/remainder record.
- Acknowledge as granted only after the profile save is confirmed.
- If the player is absent, profile is not loaded or save fails, return not processed so Roblox can retry.
- A client purchase-finished message is for UI/analytics only. It never grants value.
- Receipt processing must be idempotent.
- A product already initiated must still be granted after a tier changes.

## 6. Rejected, deferred and prohibited product categories (D90)

Do not introduce without a new explicit owner decision:
- Gamepasses.
- Subscriptions.
- Paid luck, size probability or mutation/rarity chance.
- Paid Egg/pet access, paid random outcomes, paid restock, paid reroll or paid bonus traits.
- Paid combat or bat advantages.
- Paid growth items.
- Paid Branch-processing skips.
- Paid event beacons.
- Paid display capacity.
- Additional Developer Product categories.
- Unapproved paid movement-speed direct multiplier.

Also rejected/removed from earlier designs:
- Robux plot-steal.
- Treadmills.
- Tree-heart reveal.
- Direct movement-speed boost model.

Deferred:
- Axe cosmetics.
- Purchasable Premium Hauler.

Ordinary Eggs use free personal stock under D90. A Coin Developer Product cannot be used to buy an Egg or influence any random hatch outcome. The free Egg stock and hatch tables remain visible for clarity and player trust. Any future paid-random path or pet trading requires a new owner decision and a fresh review of current Roblox policy before design or implementation.


## 7. Ambiguous later “2× multiplier hour cap” wording

On 2026-12-26 the owner mentioned a possible “2× speed, 2× coin, and 2× luck multiplier hour cap” change. Its intended meaning was ambiguous. D90 removes the paid Luck product entirely; this does not resolve the separate wording about Speed or Coin time caps. Do not:
- change the current Speed 8-hour stored-time cap;
- invent a Coin time-multiplier product;
- alter approved Speed prices or durations;
- treat this phrase as a completed new product approval.

The Speed/Coin cap wording remains OPEN for exact owner clarification.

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
