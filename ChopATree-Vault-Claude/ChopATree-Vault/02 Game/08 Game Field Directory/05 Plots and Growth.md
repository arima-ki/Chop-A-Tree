---
title: Field Specification - Plots, Branches and Growth
tags: [game, field, plots, planting, growth, income, branches]
updated: 2026-12-29
authority: Master Guide v1.5; Decisions D28, D36, D56, D58, D65, D69, D77, D79; owner clarifications
---

# Field 05 — Plots and Growth

> [!important] Purpose
> This page defines plot capacity, free-placement Branch placement, Branch conversion, the Pre-planted Branch stage, Watering Pot rules, watering-time size rolls, tree growth presentation, shovel behavior, income generation and offline credit. D79 changes the plantable item's identity and supplied model only; all D77/C58-C60 behavior and values remain unchanged. D77 supersedes the former planting-time size roll and bottom-up layered growth direction. The values are the design specification; the implementation and actual map connections must be verified separately.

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
- Common Small income at axe/biome tier t: `10^(t − 1)` coins per second.
- Plot income benchmark: capacity before the upgrade × that tier's Common Small income.
- Raw price: benchmark plot income × target affordability minutes × 60.
- At tiers 2–5, cap the raw price at 25% of the next axe's price so a plot expansion does not crowd out the next axe. Tier 6 has no next axe, so this cap does not apply.
- Round the resulting coin price to **two significant figures, half-up** (not banker's rounding).

*The expected axe stage is a pricing reference, **not a hard unlock requirement**. The price is static. Players with stronger specimens, larger trees or mutations may afford it earlier; players with lower income may take longer. The target minutes are a balancing benchmark, not a guaranteed wait or a timer. No waiting period, Robux skip or rebirth gate is added.*

The eight upgrades cost **1,494,123,200,480,000 coins in total** if all are purchased. The added-tree payback assumes all four new capacity positions are filled with Common Small trees at the stated tier; it excludes the time required to obtain and plant those trees. These figures are a calculation candidate, not playtest results.

The actual affordability column reflects the rounded/capped final price divided by the Common Small income of the full plot at the reference axe tier. It can differ slightly from the target: upgrade 2 is lower because the next-axe priority ceiling caps its raw cost, while upgrade 5 rounds above its target. The target is a pricing benchmark, not a timer.

The previous 3,000,000 × 1.9^n formula is superseded. This schedule does not implement or approve a purchase handler. Prices are static reference values; the expected axe stage is a pricing benchmark, not a purchase lock.

The existing profile field `plot.expansion` already stores the expansion level. Its schema compatibility must be preserved; the current gameplay limit is 8.

## 2. Branch placement and the Pre-planted Branch stage

- Planting remains **free placement** on any clear valid ground within the player's own plot; there are no fixed planting pads.
- The server validates plot ownership, branch ownership, reach, capacity, bounds and clear ground.
- Successful placement creates a **Pre-planted Branch**. It does not start growth or passive income.
- Its compact in-world HUD/card shows **tree name, rarity, acquired mutations and current Branch Luck multiplier**. The uploaded game screenshot is an information-hierarchy reference only; do not copy its egg odds, XP/level fields, art or layout.
- The stage persists across sessions. Branch Luck starts at **×1.10** and rises with cumulative connected online time while the player's profile is loaded in a live server. Online idle time counts; no movement/input detector is required.
- Offline time contributes at 30% of the online rate, capped at 8 cumulative offline hours per specimen. Active-equivalent time caps at 9 hours. Branch Luck never decays, resets or expires.
- Mutations can be applied only while the specimen is Pre-planted. Multiple distinct mutation types may accumulate, but each type counts once.
- Weather and pet mutation effects may target eligible Pre-planted Branches only while a live server is processing the event/check. Growing trees cannot be mutated. Missed offline weather/pet checks are not replayed on rejoin; only reduced-rate offline Branch Luck advances.
- **Species Tree Index discovery** is recorded when the qualifying returner places the converted Branch into Pre-planted Branch. **Mutation Index discovery** is recorded when each distinct mutation is successfully applied during that stage. Watering ends mutation acquisition.
- A claimant of an exchanged specimen may place and grow it for normal gameplay, but does not inherit the original qualifying-returner identity or Tree Index eligibility.
- Whether a Pre-planted Branch can be removed by the shovel remains OPEN under C59.

### Branch Luck formula (D77 terms; active curve is D81, labels D83)

Let A be cumulative **connected online minutes** while the specimen is Pre-planted and the player's profile is loaded in a live game server. This deliberately counts online idle time; the design rewards being in-game while waiting and does not require movement or repeated button presses. Let O be cumulative disconnected/offline minutes during the same stage, capped at 480 minutes (8 hours) per specimen.

T = min(540, A + 0.30 × min(O, 480))

T is active-equivalent time in minutes.

Branch Luck is continuous and has diminishing growth rates (D81 curve):

L_branch(T) = 1.10 + 10.90 × (1 − e^(−T / 150)), for 0 ≤ T ≤ 540 minutes.

L_branch is capped at ×12.00. The curve reaches ×11.70 at T = 540, so the cap is a safety ceiling only.

| Time example | A online min | O offline min | T | Branch Luck | Expected size factor |
|---|---:|---:|---:|---:|---:|
| Just placed | 0 | 0 | 0 | ×1.10 | ×1.18 |
| 20 minutes online | 20 | 0 | 20 | ×2.46 | ×1.31 |
| 1 hour online | 60 | 0 | 60 | ×4.69 | ×1.44 |
| 2 hours online | 120 | 0 | 120 | ×7.10 | ×1.52 |
| 8 hours offline | 0 | 480 | 144 | ×7.83 | ×1.54 |
| 1 hour online + 8 hours offline | 60 | 480 | 204 | ×9.20 | ×1.57 |
| 4 hours online | 240 | 0 | 240 | ×9.80 | ×1.58 |
| 9 hours online | 540 | 0 | 540 | ×11.70 | ×1.61 |
| 24 hours offline | 0 | 480 credited | 144 | ×7.83 | ×1.54 |

Compared with the just-placed value (×1.10, factor ×1.18): 1 hour online adds 22.4%, 9 hours online adds 36.6%, and 8 offline hours add 30.8%.

The offline allowance is cumulative per branch and cannot refresh on rejoin. Online minutes accumulate across sessions. Branch Luck never decays or resets. The displayed value is rounded to two decimals; the server uses full precision. The client never supplies elapsed time or luck. C60 keeps the existing internal logical persistence namespace `SeedLuck` (OnlineSeconds, actual OfflineSecondsCredited capped at 28,800, LastCheckpointAtUnix and the saved Watering roll fields); the player-facing label is Branch Luck, conservative offline treatment of an unknown crash gap, and the existing session-locked writer/save strategy. Before code, inspect the actual ProfileSchema/ProfileStore and map these logical fields to the real schema; use an additive versioned migration only if the inspected schema requires it.

For effective size-luck value L_final, multiply only the non-Small weights, then normalize:

Weights = [80, 15 × L_final, 4.5 × L_final, 0.5 × L_final]
Total = 80 + 20 × L_final
Probability(size) = size weight / Total

Use the highest applicable source only: L_final = max(1.00, L_branch, L_weather, L_pet), where L_branch is replaced by 2 × L_branch while paid Luck ×2 is active (D81). Weather and pet sources never multiply each other. Bloodmoon ×7 remains a possible event-owned size-luck source and can exceed Branch Luck when it is the higher valid source (D81).

| Luck source at size roll | Chance Large or Gigantic | Expected size factor |
|---|---:|---:|
| Branch just placed ×1.10 | 5.39% | ×1.18 |
| 20 min online ×2.46 | 9.52% | ×1.31 |
| 1 h online ×4.69 | 13.50% | ×1.44 |
| 8 h offline ×7.83 | 16.54% | ×1.54 |
| 9 h online ×11.70 | 18.63% | ×1.61 |
| Paid Luck ×2 on a fresh Branch ×2.20 | 8.87% | ×1.29 |

These are expected-value calculations, not guarantees for an individual specimen. Expected size factor rises about 36.6% from initial Branch Luck to 9 online hours. Eight offline hours alone raise it about 30.8% (D81).

### Watering Pot — permanent reusable tool (D77 — APPROVED)

- Every player receives exactly **one Watering Pot** in their inventory immediately upon joining.
- It is permanent and reusable. It is not purchasable, upgradeable, consumable, refillable, charge-limited or subject to a gameplay cooldown. It has no water capacity.
- The player equips the pot and taps/clicks any eligible Pre-planted Branch inside their own plot. The same pot can water any number of their branches, one at a time.
- It cannot be dropped, traded or duplicated. Join-time reconciliation ensures one copy without creating extras.
- The Branch model, Branch Converter model, Watering Pot model and water-pour VFX are supplied by the owner/modelers; no asset is created here.

### Watering transition and timing (D77 C58-C60 — APPROVED)

On the first valid server-confirmed Watering Pot action:

1. Validate the one-pot entitlement/tool, specimen identity, own-plot ownership, range, profile Ready/session lock and PrePlanted state.
2. Atomically change the specimen to Watering. This immediately closes its mutation window.
3. Capture full-precision Branch Luck and eligible external size-luck sources. Use the highest applicable source only: L_final = max(1.00, L_branch, L_weather, L_pet), with L_branch doubled while paid Luck ×2 is active (D81). Luck sources do not multiply. Bloodmoon ×7 remains a higher source when valid.
4. Make and store exactly one server-side size roll using the existing normalized probability function. Store the final luck source/value and size result with the Watering state.
5. Durably save the Watering state, mutation lock and single size result through the existing session-locked profile writer **before** starting the presentation. A repeated, stale or concurrent request cannot reroll or reopen mutations.
6. After the save is confirmed, play the **2.0-second water-pour presentation**.
7. Immediately after the pour, play the **2.4-second decelerating silhouette roll**. Cycle the four size silhouettes quickly at first, then slow down. The reel must stop on the already-stored server result; it is not another RNG roll.
8. When the reel stops, display the approved announcement label and transition to Growing. **Passive income begins at this Growing transition.** Play the **1.2-second full-tree reveal/growth presentation** using the final owner/modeler-approved tree size.

Approved display labels: Small = **×1**; Medium = **BIG! (income ×1.5)**; Large = **HUGE! (income ×2.5)**; Gigantic = **GIGANTIC! (income ×5)** (D81: labels show the size multipliers the grant uses) These labels do not change the underlying income multipliers, size odds or physical-scale numbers. The 2.4-second roll and 1.2-second reveal are initial presentation targets for mobile validation. The uploaded reference clip shows a central light/ring contraction and flash followed by a tree reveal; the owner's described cycling silhouettes define the roulette requirement because the intermediate silhouettes are not individually clear in the captured footage. Ignore the reference game's rarity, luck, 1/n odds, XP, currency and reward rules.

If the server closes while the specimen is in a saved Watering state, recovery completes Growing from the stored size result. Do not reroll or replay the full silhouette reel. If the animation asset is missing or fails, show the correct final tree and size immediately; presentation failure must not block income. Mutations never reopen.

The silhouette reel is presentation of a size result already chosen and saved by the server. A missing or interrupted animation never changes specimen state or the stored result. Reduced-motion settings may replace cycling movement with a short fade to the same server-locked result.

## 3. Branch Converter and specimen conversion

The original approved branch-machine rule (D4) specifies:
- one Branch Converter in front of each base/plot;
- a delivered-stump-to-Branch conversion duration of **3 seconds per stump**;
- conversion works in the background.

**D36 deferral superseded in part by D65:** the Branch Converter is now included in the owner/modeler asset schedule because the approved first-session flow requires a new player to convert their first delivered stump before planting. Preserve D4's one machine in front of each plot/base arrangement and the existing 3-second-per-stump conversion. The corresponding machine assets and exact interface must be supplied/placed by the owner/modelers under D38; engineering inspects the placed asset and implements/binds the server system after its interface is confirmed. The system is not yet implemented or verified. This does not authorize AI asset creation/placement.

Conversion must preserve specimen provenance. The stump is not duplicated: the server moves the same specimen identity through the conversion and inventory states. Under D67, the specimen's qualifying-returner identity is preserved through conversion and is not changed by any earlier lobby floor-drop/claim. A player may still convert an exchanged specimen for normal gameplay, but only the qualifying returner can receive Tree Index credit by later planting it. Paid processing skips remain rejected unless an explicit new owner decision reverses that restriction.

**D65 first-session use, updated by D77/C58:** the first delivered stump is guided to the player's assigned plot's Branch Converter, converted using this same 3-second rule and placed in the plot as a Pre-planted Branch. Species Tree Index discovery occurs at confirmed placement for the qualifying returner. The tutorial then introduces the permanent Watering Pot and completes only after the server confirms the water pour, silhouette reel stop and transition into Growing. Distinct mutation Index entries are recorded when each mutation is applied during Pre-planted Branch. D77/C58 do not approve a guaranteed first-tree size or boosted odds; C50 remains OPEN.

The exact conversion queue, batch-size behavior, and UI are not further specified here. Do not create extra queue behavior from assumptions.

## 4. Tree growth presentation after watering — C58 APPROVED

- A Pre-planted Branch does not grow by itself. Successful watering is the only growth trigger.
- The sequence is 2.0-second water pour → 2.4-second decelerating silhouette roll → stop on the stored size and show its announcement → enter Growing/passive income → 1.2-second full-tree reveal.
- Labels: Small **×1**; Medium **BIG! (income ×1.5)**; Large **HUGE! (income ×2.5)**; Gigantic **GIGANTIC! (income ×5)** (D81). These are display labels only; existing size income multipliers remain ×1.00/×1.50/×2.50/×5.00 and the size probability formula remains unchanged.
- The reel rapidly cycles among four candidate size silhouettes, slows progressively and stops exactly on the one server-rolled result. It does not make another random roll and the client cannot choose or alter the outcome.
- Passive income begins at the Growing state transition when the reel stops, not when the 1.2-second reveal completes.
- The captured reference clip visibly shows a central light/ring contraction and flash followed by a tree reveal. Intermediate silhouette changes are not individually clear at the captured resolution; the silhouette-cycle requirement is based on the owner's explicit description.
- The former **bottom-to-top literal layered-slice system is REJECTED**. No top-to-bottom layered-slice alternative is approved.
- If the presentation asset is missing or interrupted, show the correct final tree and size without delaying income. Reduced-motion settings may replace the moving reel with a short fade to the same result.
- Owner/modelers supply the Pot model, water VFX, four silhouette states/presentation, tree models and full-tree reveal animation. Engineering connects supplied assets and must not create or redesign them.

## 5. Shovel and planted-tree removal — C59 APPROVED

- The shovel can remove an eligible **Pre-planted Branch** or **Growing** tree in the player's own plot.
- Removal permanently destroys the specimen. It returns **nothing**: no branch, stump, coins, refund, rollback or restoration. Its mutations and remaining Branch Luck are lost with it.
- The removed specimen frees plot capacity. Tree Index species/mutation discovery history remains permanently recorded.
- A specimen in Watering is locked and cannot be shoveled. If shovel removal commits first, WaterSeed is rejected; if WaterSeed commits first, shovel removal is rejected. The first durable transition wins.
- Mobile UX requires one confirmation before removal.

The server validates player/profile readiness, specimen ownership, own-plot membership, range, shovel eligibility and confirmation. It durably saves removal through the existing profile writer before confirming success to the client. A failed or ambiguous save does not acknowledge destruction; the same removal is retried idempotently. A removed specimen ID is never reused. The client cannot remove another player's specimen.

## 6. Passive income and effective income tier

Only a specimen that has entered Growing after its silhouette reel resolves produces coins per second. A Pre-planted Branch, water-pour presentation and silhouette-roll presentation produce no income. Plot income is the sum of the current income rates of all Growing trees in that plot.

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

- [[02 Game/00 Overview/Nugget Concept Master Guide|Master Guide v1.5]] S7–S10; §§5.1–5.5, 5.14, 7.2.
- [[02 Game/06 Decisions and Governance/Decisions|Decisions]] D27, D28, D36, D56 and D65.
- [[03 Trees and Specimens]], [[06 Hauling and Speed]], [[08 Totems]], [[09 Shops and Coin Economy]], [[10 Monetization]], [[14 Data, Remotes, Persistence and Security]].
