---
title: Field Specification - Plots and Growth
tags: [game, field, plots, planting, growth, income, seeds]
updated: 2026-12-28
authority: Master Guide v1.4; Decisions D28, D36, D56, D58, D65, D69; owner clarifications
---

# Field 05 — Plots and Growth

> [!important] Purpose
> This page defines plot capacity, free-placement planting, seed conversion, size locking, tree growth presentation rules, shovel behavior, income generation and offline credit. The values are the design specification; the implementation and actual map connections must be verified separately.

## 1. Plot ownership and starting capacity

- There are exactly six fixed plots, one per player.
- Each plot starts with room for **8 planted trees**.
- There are **8 expansions**.
- Every expansion adds room for **4 more trees**.
- Maximum capacity is therefore **40 trees per plot**.

| Plot state | Tree capacity |
|---|---:|
| Starting plot | 8 |
| After 1 expansion | 12 |
| After 2 expansions | 16 |
| After 3 expansions | 20 |
| After 4 expansions | 24 |
| After 5 expansions | 28 |
| After 6 expansions | 32 |
| After 7 expansions | 36 |
| After 8 expansions | **40** |

**D70 calculated candidate expansion prices:**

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

The actual affordability column reflects the rounded/capped final price divided by the Common Small income of the full plot at the reference axe tier. It can differ slightly from the target: upgrade 2 is lower because the next-axe priority ceiling caps its raw cost, while upgrade 5 rounds above its target. The target is a pricing benchmark, not a timer.

The previous 3,000,000 × 1.9^n formula is superseded. This schedule does not implement or approve a purchase handler. Prices are static reference values; the expected axe stage is a pricing benchmark, not a purchase lock.

The existing profile field `plot.expansion` already stores the expansion level. Its schema compatibility must be preserved; the current gameplay limit is 8.

## 2. Planting rules

- Planting is **free placement** on any clear valid ground within the player's own plot; there are no fixed planting pads.
- The server validates that the player owns the plot, owns the seed, is within valid reach and is placing it on clear valid ground inside the owned plot bounds.
- No planting on another player's plot.
- Capacity is a separate limit from placement position: the player may choose any valid clear location until the current capacity is reached.
- Size is rolled exactly once when the seed is planted.
- That size is locked to the specimen and cannot be rerolled.
- Mutation records can coexist on one tree when the distinct mutation types are valid; duplicate copies of the same mutation type count once.
- Under D67, planting is the Tree Index trigger only when this player is the qualifying returner for this exact specimen; a floor-drop claimant can plant for normal income but receives no Index credit from it.
- A planted specimen's effective income tier depends on the player's highest owned axe tier (D56; see Section 6).

The mobile planting interaction is tap-to-plant with a ghost preview that shows valid or invalid ground. This is a UX requirement, not proof that the client preview is implemented. The server-side free-placement validation is implemented in the isolated test-place PlantingService; map-bound integration remains unverified because owner-supplied plot models and tree templates are absent. The current bounds check uses the supplied plot Model's bounding box; before integration, verify that this box matches the actual plantable ground. If decorative geometry makes it larger than the planting surface, the owner/modeler must provide a dedicated invisible plantable-bounds volume for the server to validate against. No such asset is created by AI.

## 3. Seed machine and specimen conversion

The original approved seed-machine rule (D4) specifies:
- one seed machine in front of each base/plot;
- a stump-to-seed conversion duration of **3 seconds per stump**;
- conversion works in the background.

**D36 deferral superseded in part by D65:** the seed-conversion machine is now included in the owner/modeler asset schedule because the approved first-session flow requires a new player to convert their first delivered stump before planting. Preserve D4's one machine in front of each plot/base arrangement and the existing 3-second-per-stump conversion. The corresponding machine assets and exact interface must be supplied/placed by the owner/modelers under D38; engineering inspects the placed asset and implements/binds the server system after its interface is confirmed. The system is not yet implemented or verified. This does not authorize AI asset creation/placement.

Conversion must preserve specimen provenance. The stump is not duplicated: the server moves the same specimen identity through the conversion and inventory states. Under D67, the specimen's qualifying-returner identity is preserved through conversion and is not changed by any earlier lobby floor-drop/claim. A player may still convert an exchanged specimen for normal gameplay, but only the qualifying returner can receive Tree Index credit by later planting it. Paid processing skips remain rejected unless an explicit new owner decision reverses that restriction.

**D65 first-session use:** the first delivered stump is guided to the player's assigned plot's seed-conversion machine, converted using this same 3-second rule, then planted. The tutorial completes only after the server confirms the first planted tree. D65 does not change conversion duration, provenance, planting rules or size odds. Under D67, the first successful planting also triggers any eligible Tree Index discovery. A special first-plant Large/Gigantic result remains an OPEN proposal under C50.

The exact conversion queue, batch-size behavior, and UI are not further specified here. Do not create extra queue behavior from assumptions.

## 4. Tree growth presentation

Approved growth presentation rule: tree growth is built **from the bottom upward in literal layered slices**. Each tree chunk grows according to its growth amount; growth is not a single trunk-to-leaves animation or a whole-tree scale effect.

Design intent:
- represent the tree as ordered growth slices/layers;
- reveal or extend the layers from the bottom upward;
- apply growth amount to the relevant chunk/layers;
- preserve the tree's species, size and mutation identity while it grows.

The exact number of slices, slice height, growth duration, chunk layout, easing and asset hierarchy are not specified in this design field. Those are technical/asset integration details to define against the owner's supplied tree models. Do not invent a universal slice count or author the models/animations; owner/modelers provide the assets under D38.

## 5. Shovel and planted-tree removal

- The shovel destroys a planted tree.
- Destroying a tree returns **nothing**: no seed, stump, coins or storage entry.
- Specimen discovery history remains in the Tree Index even after a planted tree is destroyed.
- Stump storage is removed from the design.
- Mobile UX requires one confirmation tap before destroying a planted tree.

The server validates tree ownership, shovel eligibility and confirmation before destruction. The client cannot ask to destroy another player's tree.

## 6. Passive income and effective income tier

Each planted tree generates coins per second. Plot income is the sum of the current income rates of all planted trees in that plot.

For a tree:
- its biome tier determines the base income rate;
- its ordinary rarity determines the rarity multiplier;
- its locked size determines the size multiplier;
- each distinct mutation applies its own rarity-specific multiplier;
- applicable matching-tier totem income bonus is applied;
- the combined modifier is capped at ×40.

**TreeIncomePerSecond = TierBaseRate × min(40, Rarity × Size × MutationProduct × (1 + TotemBonus))**

See [[03 Trees and Specimens]] for every rarity, size and mutation value, and [[08 Totems]] for the bonus by biome.

### D56 effective tier rule

A planted specimen earns using the lower of:
- the specimen's own biome/tree tier; and
- the player's highest owned axe tier.

**PayingTier = min(TreeTier, HighestOwnedAxeTier)**

This affects the tier base income rate. It does not reroll or replace the planted specimen.

Example: a player owns the Arcane axe (Tier 3) and plants a Tier 4 tree. It initially earns using Tier 3 base rate. When the player later buys the Obsidian axe (Tier 4), the existing planted tree begins earning at Tier 4 base rate. The tree's species, size and mutations are not rerolled or lost.

Buying a higher axe can therefore raise income from existing trees whose own tier was previously above the player's axe tier.

### Plot income

**PlotIncomePerSecond = sum(TreeIncomePerSecond for every active planted tree in the plot)**

EconomyService must recalculate the plot's rate when the plot changes, rather than running an unnecessary per-frame recalculation. Currency is credited from elapsed time using server-owned timestamps.

## 7. Offline income

Base offline credit is **8 hours**. Approved totems can extend this to a maximum of **10 hours**.

**OfflineWindow = min(TimeAway, 8 hours + HighestOwnedTotemExtension)**

**OfflineCoins = TotalApprovedTreeIncomePerSecond × OfflineWindowInSeconds**

- Offline extensions do not stack; the highest owned extension applies.
- The server computes the away time with server UTC timestamps.
- Offline credit is clipped to the available space beneath the 9-quadrillion coin cap.
- Accrual stops at the balance cap.
- Offline extensions apply to passive tree income, not to Developer Product coin-pack income-hours.

## 8. Coin balance and display limits

- Balance cap: **9,000,000,000,000,000 coins (9 quadrillion)**.
- Stored as a double.
- When the balance reaches the cap, display **MAX**.
- Large coin amounts use short notation: K, M, B, T and Qa.
- Prices must never exceed **5 quadrillion coins**.
- Passive accrual and free rewards are clipped to available balance space. Paid coin products use a separate PurchaseId-keyed remainder queue; see [[10 Monetization]].

## 9. Sources and dependencies

- [[02 Game/00 Overview/Nugget Concept Master Guide|Master Guide v1.4]] S7–S10; §§5.1–5.5, 5.14, 7.2.
- [[02 Game/06 Decisions and Governance/Decisions|Decisions]] D27, D28, D36, D56 and D65.
- [[03 Trees and Specimens]], [[06 Hauling and Speed]], [[08 Totems]], [[09 Shops and Coin Economy]], [[10 Monetization]], [[14 Data, Remotes, Persistence and Security]].
