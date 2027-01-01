---
title: Economy
tags:
  - game
  - economy
created: 2026-12-12
updated: 2026-12-31
authority: Nugget Concept Master Guide v1.5; owner decisions D39-D89; D80 economy recalculation
---

# Economy and Progression

> [!important] Current authority
> [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.5]] is the sole design authority. Prices and formulas below distinguish owner-approved final values from OPEN data and proposals. A price is not approved merely because it appears in an old table.

## 1. Economy principles

- Server owns balances, income, purchases, inventory, speed progression, stump rewards and saves.
- Clients send requests only; they never supply the authoritative price, grant, balance or income rate.
- Purchases validate eligibility and funds on the server, then deduct/grant without yielding between the critical balance operations.
- Passive income is derived from planted trees and the approved multipliers.
- Mutation income multipliers stack multiplicatively on the same tree.
- Use exact values from the approved Config source; do not recreate stale tables from memory.

## 2. Axe prices — FINAL / APPROVED

All axes are bought with coins only. There are no additional unlock requirements or sequential purchase gates. A player may buy any approved axe if they can afford its price. Buying an axe equips/replaces the currently equipped axe. Any previously purchased axe can be re-equipped through the Axe Shop without paying again.

| # | Axe | Damage | Price | Status |
|---:|---|---:|---:|---|
| 1 | Basic | 10 | Free | FINAL |
| 2 | Stone | 30 | 2,000 coins | FINAL |
| 3 | Arcane | 90 | 77,600 coins | FINAL (D80) |
| 4 | Obsidian | 270 | 46,720,000 coins | FINAL (D80) |
| 5 | Supreme | 810 | 4,966,400,000 coins | FINAL (D80) |
| 6 | Amber | 2,430 | 94,208,000,000 coins | FINAL (D80) |

D80 re-scales these income-linked axe prices from the prior 125× tier model to the 10× model while preserving intended time-to-afford. Damage and the Free Basic axe are unchanged. The shop UI is not approved.

## 3. Hauling Station / permanent speed progression — FINAL / APPROVED (D51)

- One completed haul interval is exactly **1.0 second**. Upgrades never shorten the interval.
- One integrated permanent progression has levels 0 through 6. The old five-station/eight-Run-Multiplier model is superseded.
- Upgrades affect normal movement, Speed Points earned per haul and carrying movement.
- Paid Speed multiplies Speed Points per completed haul only; it does not directly change WalkSpeed, carry speed, income or combat.

| Level | Upgrade price | Speed Points per completed haul | Base WalkSpeed before points |
|---:|---:|---:|---:|
| 0 | Free | 1 | 16 |
| 1 | 36 million | 2 | 17 |
| 2 | 200 million | 5 | 18 |
| 3 | 900 million | 12 | 19 |
| 4 | 4 billion | 30 | 20 |
| 5 | 18 billion | 80 | 21 |
| 6 | 90 billion | 240 | 22 |

Total cost: **113,136,000,000 coins**.

**WalkSpeed formula**

WalkSpeed = (16 + L) + (32 - L) × P / (P + 40,000)

L is permanent upgrade level (0–6); P is permanent Speed Points. The curve approaches but never reaches 48 for finite non-negative inputs.

**Carrying formula**

CarryingSpeed = WalkSpeed × (1 - 0.04 × stumpTier)

The slowdown is 4% per stump tier (up to 24% at Tier 6). It does not alter the one-second haul interval or paid Speed Point reward.

The station model is owner/modeler work and remains deferred until the asset is supplied. The system values are approved; Config use and runtime behavior require separate implementation/test evidence.

## 4. Mutation multipliers — FINAL / APPROVED (D49, D82, D84, D90)

Each distinct ordinary or pet-sourced mutation type multiplies a tree's income once. Distinct mutation types multiply one another; duplicate copies of the same mutation type count once.

| Mutation | Common | Uncommon | Rare | Legendary | Mythical | Secret |
|---|---:|---:|---:|---:|---:|---:|
| Windborne | ×1.50 | ×1.55 | ×1.60 | ×1.65 | ×1.70 | ×1.75 |
| Gilded | ×2.00 | ×2.10 | ×2.20 | ×2.30 | ×2.40 | ×2.50 |
| Stormbark | ×3.00 | ×3.20 | ×3.40 | ×3.60 | ×3.80 | ×4.00 |
| Crimson | ×4.00 | ×4.30 | ×4.60 | ×4.90 | ×5.20 | ×5.50 |
| Notorious | ×1.25 | ×1.30 | ×1.35 | ×1.40 | ×1.45 | ×1.50 |

Pet-sourced mutation factors (fixed, independent of ordinary rarity):

| Pet mutation | Factor |
|---|---:|
| Mossbound | ×1.10 |
| Rootsong | ×1.20 |
| Aurora Veil | ×1.15 |
| Stoneheart | ×1.25 |
| Tempest Crown | ×1.25 |
| Phoenix Ash | ×1.25 |
| Starlit Bloom | ×1.30 |
| Eclipse Mark | ×1.25 |
| Breathfire | ×1.35 |

Ordinary Growing-tree income:

`EffectiveModifier = min(40, rarity × size × ordinaryMutationProduct × petMutationProduct × (1 + applicableTotemBonus) × strongestActivePetIncomeModifier)`

Same-category pet income buffs are strongest-source-only, not multiplied. Temporary timed pet income buffs affect Growing-tree passive income inside the per-tree ×40 cap but are excluded from Coin-pack receipt snapshots. Only Growing specimens earn.

Celestial is not an ordinary mutation-matrix row. It is exclusive to Colossal event specimens and contributes ×2.50. Colossal specimens use their biome-native base multiplier, the D77 size roll, the Secret column for each distinct ordinary mutation, and the fixed pet mutation factors above. The complete Colossal modifier is separately capped at ×80. Totem bonuses do not apply to Colossal specimens.

The six Colossal base multipliers are ×3.00, ×3.25, ×3.50, ×3.75, ×4.00 and ×4.25 from Woodland through Heaven's Garden. At the 9-hour Branch Luck point, expected size factor is ×1.6055. Tree of Life therefore has an expected base modifier about ×17.06 before extra mutations. Woodland Colossal with Gilded is about ×30.1; Woodland Colossal with Stormbark is about ×48.2 and may exceed a next-biome typical Mythical ×35 benchmark. The absolute ×80 cap contains extreme combinations. These are modeled design values, not live observed payouts.

Weather luck changes the size probability distribution; it does not multiply mutation income. Mutations are applied during Pre-planted only and Watering locks the mutation set. D90 pet mutation applications target Pre-planted Branches only, using one global check per pet per interval and a bounded expected number of applications per nine eligible online hours; detailed schedule and targeting are in Field 13.


## 5. Hidden biome totems — FINAL / APPROVED (D45)

Totems are hidden in their matching biome and purchased with coins at their discovered location. They are not Equipment Shop stock. Ownership and cooldowns are per-player and per totem type. Each purchase is permanent; each player may own up to two copies of each totem type.

| Biome tier | Totem | Price | Matching-tree income bonus | Purchase cooldown | Offline extension |
|---:|---|---:|---:|---:|---:|
| 1 | Mossroot Idol | 8,600 | +20% | 2 hours | — |
| 2 | Emberleaf Pillar | 192,000 | +30% | 3 hours | — |
| 3 | Sunscar Obelisk | 3,904,000 | +45% | 4 hours | — |
| 4 | Glimmervault Spire | 66,560,000 | +60% | 6 hours | — |
| 5 | Moonwhisper Shrine | 1,024,000,000 | +80% | 8 hours | +1 hour |
| 6 | Seraph Crown | 13,107,200,000 | +100% | 12 hours | +2 hours |

Each copy may affect up to six matching-tier planted trees in the owner's plot, within its configured coverage radius. A tree receives the matching-tier bonus once even if two copies overlap. Offline extensions do not stack: only the highest owned extension applies, giving a maximum 10-hour offline window (8-hour base + 2-hour extension).

Exact world locations, radius dimensions and actual coverage remain **UNVERIFIED** until inspected against the repaired map in Rustudio. The six-tree cap is not proof that current geometry places six eligible trees within each radius.

## 6. Coin packs — FINAL / APPROVED design formula (D52, D80, D90)

Five Robux price points remain approved: **50, 100, 300, 500 and 1,000 Robux**. The 300-Robux pack represents 9 hours of eligible current passive income; every 100 Robux represents 3 income-hours.

Authoritative formula:

`grantCoins = max(600 × packRobux, floor(eligiblePassiveIncomePerSecond × 32,400 × packRobux / 300))`

The server samples eligible passive income when the receipt is processed. The snapshot includes Growing-tree rarity, rolled size, ordinary/pet mutation and applicable totem modifiers, and the strongest applicable pet income effect. Temporary timed pet-income buffs are excluded under D90. The client supplies neither income nor grant amount.

**Current D80 worked reference:** Tier 6 Common Small = 100,000 Coins/second.

| Pack price | Income hours | Example grant at 100,000 Coins/s | Minimum grant |
|---:|---:|---:|---:|
| 50 Robux | 1.5 | 540,000,000 | 30,000 |
| 100 Robux | 3 | 1,080,000,000 | 60,000 |
| 300 Robux | 9 | 3,240,000,000 | 180,000 |
| 500 Robux | 15 | 5,400,000,000 | 300,000 |
| 1,000 Robux | 30 | 10,800,000,000 | 600,000 |

These are reference examples, not guaranteed player-specific grants. The server uses each player's actual eligible passive income at receipt time.

Whole-coin grants round down. Minimum is 600 Coins per Robux. If a grant exceeds available room under the **9-quadrillion balance cap**, credit available room and durably record the remaining entitlement by Roblox PurchaseId. Process the remainder as spending creates capacity. A receipt is acknowledged only after the grant and any pending remainder are durably recorded. Receipt processing is idempotent.


## 6C. Ordinary Egg stock, Coin purchase and incubation (D75, D91)

The six ordinary Egg categories remain: Wild, Enchanted, Ancient, Primal, Mystic and Eternal. Under D91, ordinary Eggs use personal stock followed by fixed Coin purchase. Prices: Wild 1,200; Enchanted 12,000; Ancient 120,000; Primal 1,200,000; Mystic 12,000,000; Eternal 120,000,000 Coins. No direct Robux Egg sale, paid restock, paid reroll, paid skip or paid pet-probability modifier is approved.

| Egg | Egg tier | Per-player stock chance/hour | Mean wait | Hatch timer |
|---|---|---:|---:|---:|
| Wild | Common | 100% | 1.00 h | 10 min |
| Enchanted | Uncommon | 60% | 1.67 h | 20 min |
| Ancient | Rare | 30% | 3.33 h | 40 min |
| Primal | Legendary | 15% | 6.67 h | 60 min |
| Mystic | Mythical | 7.5% | 13.33 h | 180 min |
| Eternal | Secret | 3% | 33.33 h | 360 min |

Each tier has an independent server-UTC hourly check only while that player's saved stock for the tier is empty. A success grants one pending unit; at most one pending unit per tier per player. Stock is personal, saved and never expires. Another player's claim does not affect it. After a player claims a stocked Egg into an incubator, that tier becomes eligible at the next exact UTC-hour checkpoint. Persist the last evaluated checkpoint; missed offline checks use 1-(1-p)^n and can create at most one pending unit per tier. Multiple tiers may stock in the same checkpoint. Mean waits are statistical averages, not guarantees.

A player purchases a stocked Egg only if one of three incubator positions, one reserved pet-inventory slot and sufficient Coins are available. The server validates personal stock, fixed price, balance, PolicyService eligibility and capacity, then deducts Coins, rolls exactly one hatch result, consumes the stock unit, reserves pet capacity and durably saves the result plus server-UTC ReadyAtUnix in one recoverable idempotent transaction. The timer continues offline. The result stays hidden until timer completion and player claim; claim transfers the saved pet into inventory and frees the incubator. No reroll.

Display stock odds and all possible hatch/bonus-trait outcomes. The displayed probabilities and server roll must use the same server-owned data. Because Coin Developer Products can supply Coins, Coin-purchased Eggs are Paid Random Items and must retain the D75 PolicyService gate and full numerical stock/hatch/bonus-trait disclosure. Pet inventory/equip detail is in Field 13. Bloodmoon Egg remains separate and OPEN under D74.


## 6A. Robux Speed products — APPROVED; paid Luck removed by D90

These Developer Products are separate from the permanent coin-purchased six-level hauling progression.

| Product tier | Price | Active duration per purchase |
|---|---:|---:|
| Speed 2× | 20 Robux | 60 minutes |
| Speed 4× | 50 Robux | 60 minutes |
| Speed 6× | 100 Robux | 60 minutes |
| Speed 8× | 200 Robux | 60 minutes |

Duration rules:
- Time is active server time; it pauses while the player is away.
- Same-tier purchases extend stored time.
- A higher tier replaces a lower active tier while retaining remaining time.
- Stored Speed time is capped at 8 hours.
- Death, server-hop and rejoin do not erase stored time.
- A purchase already initiated must still be granted even if the effective tier changes before receipt completion.

**LUCK_2X is retired.** D90 removes the 50-Robux ×2 size-luck product, its 30-minute duration, active HUD indicator, paid-odds disclosure and PolicyService purchase gate. No paid chance modifier or paid random reward path exists in the approved catalog.

Paid Speed affects Speed Points earned per completed one-second haul only. It does not directly multiply WalkSpeed, carrying speed, income, damage or combat. D51 interaction remains unchanged.


## 6B. Lobby Stump Floor-Drop (Reciprocal Exchange, D66)

The lobby floor-drop is an item-transfer feature, not a coin market or formal trade service:
- A player can only public-drop a stump that S6 has already delivered and stored in their inventory.
- Another player can claim the same unique specimen into inventory; the game does not create a second copy.
- Players may voluntarily repeat separate one-item drops/claims to reciprocate, but the game does not pair offers, guarantee the other side, show prices/fairness estimates, or provide market listings/escrow.
- The handoff does not create coins, affect passive income directly, count as a fresh biome delivery, or count as theft/Notorious progress.
- Retrieval (5-second hold), no-time-limit and server-close rules are set by D88 as amended by D89 (Field 04). The system must be server-authoritative and duplicate-safe.
- This is an in-game specimen handoff. It does not create coins, a price, a listing, a matched offer or a guaranteed return item.

## 7. Item and price approval map

This answers where the current item and price information lives:

| Shop / item category | Source location | Current approval state |
|---|---|---|
| Axe Shop — six axes | This file §2; Master Guide v1.5 §5.8 | D80 prices final/approved; UI not approved |
| Speed Multiplier Shop — integrated six-level speed progression | This file §3; Master Guide v1.5 §5.9 | Six-level table and formulas APPROVED; D80 does not rescale Speed Upgrade prices; shop interface/activation still gated |
| Equipment Shop | Content Registry and Master Guide v1.5 §5.13 | Placement approved; contents and prices need owner review. Totems removed from this shop |
| Egg stock and pets | Field 13; Master Guide v1.5 §8.7 | D75 stock, roster and hatch odds remain; D91 confirms fixed Coin prices and retains D75's stock/hatch odds; D90 resolves capacity/equip/proc rules; UI/assets remain unapproved |
| Hidden biome totems | This file §5; Master Guide v1.5 §5.12 | D80 prices and D45 effects/cooldowns/ownership APPROVED; physical spatial validation UNVERIFIED |
| Robux Coin packs | This file §6; Master Guide v1.5 §6.1/§6.4 | D52 formula, minimum and pending-remainder design APPROVED; D80 100,000 Coins/s worked reference synchronized; product integration remains gated |
| Paid Speed products | Master Guide v1.5 §6.2 | D51 effect interaction APPROVED; product creation/activation remains gated |

The four shop building placements are approved. Their interfaces/windows are not approved. The server purchase-processing capability is approved, but only explicitly approved catalogs/prices may be implemented.

## 8. Number safety

Coins remain server-owned and subject to the existing balance cap unless a later owner decision changes it. Large values require safe arithmetic and clear short notation. Dynamic pack grants must use a server-computed passive-income snapshot at the time of grant, with appropriate validation and receipt idempotency.

## 9. Open numerical and production dependencies

Do not infer or invent these from older tables:
1. Owner/modeler-authored ordinary spawn-candidate regions and marker density for each biome; actual tree model bounds, 5–20% Mythical footprint target validation, stump clearance and gate/safe-path exclusions.
2. Pet capacity and acquisition design are resolved by D90: 60-copy inventory cap, 3→6 equipped slots, three incubators, duplicate retention, personal stock, fixed Coin purchase and hatch-once durable claim. Runtime integration and real-device performance remain unverified.
3. Weather, Branch and pet size-luck share the single normalized size-probability function in Master Guide §5.6. D90 removes the paid Luck ×2 product and uses highest-source-only; no separate hard-coded odds table may drift from the server function.
4. Totem world locations/radius dimensions and actual matching-tier coverage; logical values are approved, geometry is not verified.
5. Bloodmoon detailed event rules: duration, exact UTC/global schedule synchronization, phases/objectives, how event weather applies Crimson/×7, rewards/claim/idempotency, Bloodmoon Egg acquisition/currency/price/hatch odds, pet roster/rarities/abilities/passives/equip capacity, and remote contract. The first-release event-only weather + Bloodmoon Egg + multiple hatchable pet types are approved by D74; these detailed values/rules remain OPEN.
6. Pet mutation-passive target, interval chance, Branch selection and Tree Index transaction are defined by D90; implementation and integration remain unverified. Bloodmoon Egg acquisition, event timing, roster and odds remain OPEN under D74.
7. Colossal event timeout/abandonment and next-UTC-hour cleanup behavior (C47); fixed event-anchor coordinates and 30–40% model-footprint fit remain UNVERIFIED until the repaired map and models are integrated. Colossal HP and fight duration remain OPEN for separate gameplay review.
8. Runtime implementation and verification: design approval does not prove code, UI, model integration, persistence or live behavior.

## 10. Economy Engineering work order — PAUSED behind specification synchronization (owner priority 2026-12-27)

The original 2026-12-25 calculation-first Economy Engineering assignment remains **NOT ACCEPTED and PAUSED**, not cancelled. The owner later directed the isolated Phase 0 backend service sequence on 2026-12-27; those services were saved in test-place version 75 and are recorded in the Phase 1 service evidence report. The current owner priority is to synchronize the specifications first. No economy model acceptance, new product implementation, production Config update, live grant, purchase, publishing or production data operation is authorized by this work-order note.

Continue to use this file and Master Guide v1.5 as the source for approved economy formulas. Under D80, the active base-income progression is 10× per tier and the new axe/totem prices in §§2 and 5 are authoritative. The older egg bands and coin-pack example values are historical pending recalculation. Preserve historical model/test reports as historical evidence. Any result based on the former uniform D58 tree-spawn percentages is superseded for spawn-wait and per-biome spawn simulation; do not treat it as current per-biome balance evidence until D62's exact delay and probability rows are approved.

The Master Guide's 8-hour base offline cap plus approved totem extensions is distinct from the coin-pack income-hours in D52. They must not be conflated. A separate owner-approved work order is required to resume model synchronization/acceptance or implement economy configuration.

### Historical work-order snapshot — Economy-first priority (owner instruction 2026-12-25; superseded 2026-12-27)

> [!warning] Historical priority — not the active work order
> This section preserves the original 2026-12-25 economy-first task. On 2026-12-27 the owner placed full specification synchronization ahead of further implementation. The current status is recorded in §10 above and [[03 Development/02 Phase 1 - Core Vertical Slice/07 Economy Engineering/Economy Engineering Foundation]]. The earlier economy-first instruction is not the current execution order.

Original 2026-12-25 assignment:
- Complete the mathematical economy foundation before implementing the remaining gameplay systems. This was a calculation, documentation and simulation assignment, not a change to the active design authority.
- Use the then-current Master Guide version and this note as the governing sources for that historical 2026-12-25 assignment; it does not override D80 or current Master Guide v1.5.
- Record formulas, units, worked examples, bounds, interactions, rounding, assumptions and simulation evidence.
- The assignment prohibited Roblox scripts, Config edits, services, UI, asset changes, Rustudio place changes, publishing, product IDs, purchases and production data operations while it was active.
- The Master Guide's 8-hour base offline cap plus approved totem extensions is distinct from D52 coin-pack income-hours.

The assignment was not accepted as a final Economy Engineering model and is now PAUSED, not cancelled. A later owner instruction is required to resume it. A completed formula or simulation is not gameplay implementation or proof of live behavior.
