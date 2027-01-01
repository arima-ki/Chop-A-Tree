---
title: Field Specification - Plots, Branches and Growth
tags: [game, field, plots, planting, growth, income, branches]
updated: 2027-01-01
authority: Master Guide v1.5; Decisions D28, D36, D56, D58, D65, D69, D77, D79-D80 and D92-D97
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

These D80 prices replace the pre-D80 D70 schedule that used 125× biome-tier income. The delegated recalculation uses a 10× tier ratio and preserves the prior time-to-afford target. Expected axe stage is a price reference only, never an unlock requirement. Total cost for all eight upgrades: **5,083,338,000 Coins**. The former D70 actual-affordability and added-tree-payback outputs are historical and must not be reused as current model evidence. Purchase processing, coin deduction and UI remain separate implementation work.

## 2. Branch placement and the Pre-planted Branch stage

- Planting remains **free placement**: the player may choose any valid point on the ground surface inside their own plot; there are no fixed planting pads.
- The selected point must be on the plot's designated ground surface and inside its horizontal ground footprint. Plot walls, vertical faces, outside/adjacent areas, the lobby and all non-ground surfaces are invalid.
- The server validates plot ownership, Branch ownership, reach, capacity, ground-surface contact, plot-ground bounds and clear space. The planted specimen's full footprint must remain on valid ground inside the same plot.
- Successful placement creates a **Pre-planted Branch**. It does not start growth or passive income.
- Its compact in-world HUD/card shows **tree name, rarity, acquired mutations and current Branch Luck multiplier**. The uploaded game screenshot is an information-hierarchy reference only; do not copy its egg odds, XP/level fields, art or layout.
- The stage persists across sessions. Branch Luck starts at **×1.10** and rises with cumulative connected online time while the player's profile is loaded in a live server. Online idle time counts; no movement/input detector is required.
- Offline time contributes at 30% of the online rate, capped at 8 cumulative offline hours per specimen. Active-equivalent time caps at 9 hours. Branch Luck never decays, resets or expires.
- New weather/pet mutation applications can occur only while the specimen is Pre-planted. Multiple distinct types may accumulate; each type can be attached only once, and every successful distinct application remains permanently attached to the specimen.
- If a Branch already carries a mutation, another strike/check for that same type is ignored; it cannot duplicate, replace or reroll the mutation. Successful applications of other distinct types are retained.
- Accepted watering closes the mutation window permanently. A Watering or Growing specimen cannot be struck or receive any new mutation. Missed offline weather/pet checks are not replayed on rejoin; only reduced-rate offline Branch Luck advances.
- Notorious eligibility remains based on the D57 stump-theft count; under D94, the mutation is attached when the qualifying Branch first enters Pre-planted, not at lobby delivery.
- **Tree Index discovery** is recorded only when the qualifying returner's specimen enters Growing and begins passive income after watering. Mutation discoveries do not count toward the Tree Index. The Index records only the species and its base income multiplier; it excludes size, mutations, totems and temporary/player bonuses. Discovery remains permanent after later shovel removal.
- A claimant of an exchanged specimen may place and grow it for normal gameplay, but does not inherit the original qualifying-returner identity or Tree Index eligibility.
- ~~Whether a Pre-planted Branch can be removed by the shovel remains OPEN under C59.~~ **SUPERSEDED 2026-12-29:** C59 is APPROVED; an eligible Pre-planted Branch or Growing tree may be permanently shovel-removed under §5 below.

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

**D93 additive external-bonus stacking (OWNER-APPROVED):** Additive external-bonus stacking (D93): Branch Luck is the base multiplier. Each external source contributes only its bonus above ×1.00, so `L_final = L_branch × [1 + (L_weather − 1) + (L_pet − 1) + (L_paid − 1) + (L_event − 1)]`. Inactive/unavailable sources contribute ×1.00 (zero added bonus); active paid Luck ×2.00 adds +1.00, so by itself it doubles Branch Luck. Do not multiply the external multipliers together. The server captures and locks the full-precision result at accepted watering and stores it with the single size result. This is a hybrid additive model, not a flat sum of the Branch base and external multipliers. Keep the existing normalized weights `[80, 15 × L_final, 4.5 × L_final, 0.5 × L_final]` and denominator `80 + 20 × L_final`. The Large-or-Gigantic probability approaches 25%, Gigantic approaches 2.5%, and expected size factor approaches ×1.8125 as effective luck grows; these are mathematical bounds, not balance targets.

**D93 worked example (illustrative):** Branch Luck ×7.99, Weather ×1.25, Pet ×1.50, paid Luck ×2.00 and Event ×1.30. External bonus sum = 0.25 + 0.50 + 1.00 + 0.30 = 2.05; the bracket is therefore 1 + 2.05 = 3.05. `L_final = 7.99 × 3.05 = ×24.3695`. Using the unchanged normalized weights gives Small **14.10%**, Medium **64.43%**, Large **19.33%** and Gigantic **2.15%** (rounding may make the displayed total differ slightly from 100%). Expected size factor is approximately **×1.698**. This is a worked formula example, not a target balance or a verified runtime output.

**D93 weather-only size odds (examples).** Each row assumes the named weather is the only active external size-luck source; other pet, paid and event sources contribute ×1.00. If sources overlap, apply their bonuses together using the D93 formula above, then derive odds from the same normalized weights.

| Weather | Multiplier | Branch stage | L_final | Small | Medium | Large | Gigantic |
|---|---:|---|---:|---:|---:|---:|---:|
| Galewind | ×1.50 | Fresh | ×1.65 | 70.80% | 21.90% | 6.57% | 0.73% |
| Galewind | ×1.50 | 9h online | ×17.5533 | 18.56% | 61.08% | 18.32% | 2.04% |
| Midas Rain | ×2.00 | Fresh | ×2.20 | 64.52% | 26.61% | 7.98% | 0.89% |
| Midas Rain | ×2.00 | 9h online | ×23.4043 | 14.60% | 64.05% | 19.22% | 2.14% |
| Thunderstorm | ×4.00 | Fresh | ×4.40 | 47.62% | 39.29% | 11.79% | 1.31% |
| Thunderstorm | ×4.00 | 9h online | ×46.8087 | 7.87% | 69.10% | 20.73% | 2.30% |
| Bloodmoon | ×7.00 | Fresh | ×7.70 | 34.19% | 49.36% | 14.81% | 1.65% |
| Bloodmoon | ×7.00 | 9h online | ×81.9152 | 4.66% | 71.51% | 21.45% | 2.38% |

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

- The server automatically grants exactly **one Watering Pot entitlement** when the player's profile successfully loads on first join; it is reconciled after respawn without duplication.
- The entitlement is permanent, irremovable and indestructible. The Pot cannot be dropped, traded, sold, consumed, destroyed, replaced by another item or duplicated. It has no charges, capacity, refill, purchase, upgrade or gameplay cooldown.
- Watering input is a PC click or mobile tap on an eligible Pre-planted Branch inside the player's own plot. The server verifies the permanent Pot entitlement, profile readiness, target ownership, range and PrePlanted state. The same Pot can water any number of eligible Branches, one at a time.
- The physical Pot model remains owner/modeler-supplied. The entitlement and click/tap request are server-authoritative.
- The Branch model, Branch Converter model, Watering Pot model and water-pour VFX are supplied by the owner/modelers; no asset is created here.

### Watering transition and timing (D77 C58-C60 — APPROVED)

On the first valid server-confirmed Watering Pot action:

1. Validate the one-pot entitlement/tool, specimen identity, own-plot ownership, range, profile Ready/session lock and PrePlanted state.
2. Atomically change the specimen to Watering. This immediately closes its mutation window.
3. Capture every active eligible size-luck source for this Branch. Add each external bonus above ×1.00 over the Branch Luck base: `L_final = L_branch × [1 + (L_weather − 1) + (L_pet − 1) + (L_paid − 1) + (L_event − 1)]`. Inactive or unavailable sources contribute ×1.00; active paid Luck ×2.00 adds +1.00 to the external bonus sum. Lock the combined full-precision value at this watering transaction.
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

**D65 first-session use, updated by D77/C58/D92:** the first delivered stump is guided to the player's assigned plot's Branch Converter, converted using this same 3-second rule and placed in the plot as a Pre-planted Branch. The qualifying returner's species enters the Tree Index only after watering completes and the specimen enters Growing/income. Mutation Index entries are not recorded. The tutorial introduces the permanent Watering Pot and completes only after the server confirms the transition into Growing. D77/C58 do not approve a guaranteed first-tree size or boosted odds; C50 remains OPEN.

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
- The removed specimen frees plot capacity. Any previously recorded species Tree Index discovery remains permanently recorded. Mutations are not Tree Index discoveries.
- A specimen in Watering is locked and cannot be shoveled. If shovel removal commits first, WaterSeed is rejected; if WaterSeed commits first, shovel removal is rejected. The first durable transition wins.
- PC and mobile both require an explicit target-specific confirmation before removal. The first Shovel click/tap only opens the confirmation HUD; it never deletes the tree or Branch. The HUD identifies the exact target and offers Confirm and Cancel. Cancel or dismissal leaves the specimen untouched.

The server validates player/profile readiness, specimen ownership, own-plot membership, range, shovel eligibility and a one-use, short-lived server confirmation authorization bound to that exact specimen. It revalidates state at commit and durably saves removal through the existing profile writer before confirming success to the client. A stale, replayed or mismatched confirmation is rejected. A failed or ambiguous save does not acknowledge destruction; retry is idempotent. A removed specimen ID is never reused. The client cannot remove another player's specimen.

## 6. Passive income and effective income tier

Only a specimen that has entered Growing after its silhouette reel resolves produces coins per second. A Pre-planted Branch, water-pour presentation and silhouette-roll presentation produce no income. Plot income is the sum of the current income rates of all Growing trees in that plot.

For a tree:
- its biome tier determines the base income rate;
- its ordinary rarity determines the rarity multiplier;
- its locked size determines the size multiplier;
- each distinct mutation contributes its approved bonus above ×1.00 to the additive mutation factor;
- applicable matching-tier totem income bonus is applied;
- the combined modifier is capped at ×40.

**MutationFactor = 1 + Σ(each distinct mutation multiplier − 1)**

**TreeIncomePerSecond = TierBaseRate × min(40, Rarity × Size × MutationFactor × (1 + TotemBonus))**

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
