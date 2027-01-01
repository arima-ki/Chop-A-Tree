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

## 4. Mutation multipliers — FINAL / APPROVED (D49)

Each distinct mutation type multiplies the tree's base income using the tree's ordinary rarity column. Distinct mutation types multiply each other. Duplicate copies of the same mutation type count once.

FinalTreeIncome = BaseIncome × RarityMultiplier × SizeMultiplier × MutationProduct × (1 + applicableTotemBonus)

| Mutation | Common | Uncommon | Rare | Legendary | Mythical | Secret |
|---|---:|---:|---:|---:|---:|---:|
| Windborne | ×1.50 | ×1.55 | ×1.60 | ×1.65 | ×1.70 | ×1.75 |
| Gilded | ×2.00 | ×2.10 | ×2.20 | ×2.30 | ×2.40 | ×2.50 |
| Stormbark | ×3.00 | ×3.20 | ×3.40 | ×3.60 | ×3.80 | ×4.00 |
| Crimson | ×4.00 | ×4.30 | ×4.60 | ×4.90 | ×5.20 | ×5.50 |
| Notorious | ×1.25 | ×1.30 | ×1.35 | ×1.40 | ×1.45 | ×1.50 |

The full combined modifier is capped after multiplication:

EffectiveModifier = min(40, rarity × size × mutation product × (1 + applicable totem bonus))

Celestial is not an ordinary mutation-matrix row. It is exclusive to Colossal event specimens. D64 defines six biome-native Colossal base-income multipliers: ×3.00, ×3.25, ×3.50, ×3.75, ×4.00 and ×4.25 from Woodland through Heaven's Garden. Under D77 and D84, a Colossal specimen rolls size once at watering and uses Celestial ×2.50. Its D84 mutation product counts each distinct acquired type once: weather/stump types use Secret-column values (Windborne ×1.75, Gilded ×2.50, Stormbark ×4.00, Crimson ×5.50, Notorious ×1.50) and the nine D94 pet-sourced types use their fixed values (Mossbound ×1.10, Rootsong ×1.20, Aurora Veil ×1.15, Stoneheart ×1.25, Tempest Crown ×1.25, Phoenix Ash ×1.25, Starlit Bloom ×1.30, Eclipse Mark ×1.25, Breathfire ×1.35). D94 additive stacking applies to ordinary trees; D84's Colossal exception remains multiplicative. The complete Colossal modifier (base × size × Celestial × mutation product) is capped at ×80. Totem bonuses stay excluded (D64).

Tree of Life uses Heaven's Garden's Common Small base rate (10^5 = 100,000 Coins/second). Its expected value before extra mutations is ×17.0587 at the 9-hour Branch Luck point, about **1.71 million Coins/second**. The examples assume no active D93 external size-luck source at the accepted watering instant; the stored mutation can remain after its source weather ends. The ×80 ceiling applies to each specimen after its actual size roll, before cohort averaging. With one Secret-column Stormbark strike (×4.00), the per-size modifiers are ×42.50 / ×63.75 / ×80 / ×80; the expected capped modifier is ×61.3643, about **6.14 million Coins/second**, and 18.63% of size rolls hit the cap. With one Crimson strike (×5.50), the per-size modifiers are ×58.4375 / ×80 / ×80 / ×80; the expected capped modifier is ×74.5071, about **7.45 million Coins/second**, and 74.53% of size rolls hit the cap. The all-14-type raw mutation product is ×939.0332 and it hits the ×80 cap at every size. These are deterministic probability-weighted expected-value/upper-bound calculations, not an acquisition-frequency or live-economy simulation; include the per-specimen ×80 ceiling in coin-cap and progression analysis before release.

Weather luck is a separate size-roll input and does not multiply mutation income.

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

## 6. Coin packs — FINAL / APPROVED design formula (D52)

The five approved price points are **50, 100, 300, 500 and 1,000 Robux**. The 300 Robux pack is the 9-hour income anchor; each 100 Robux represents 3 income-hours.

grantCoins = max(600 × packRobux, floor(currentTotalPassiveIncomePerSecond × 32,400 × packRobux / 300))

The server samples current total passive income when the receipt is processed. That snapshot includes the income of planted trees after approved rarity, size, mutation and applicable totem modifiers. The client never supplies the income or grant amount.

**Historical pre-D80 worked example — not a current payout reference.** The former 322,000-coins/second snapshot was based on the 125× tier-income model. D80 leaves the D52 formula, Robux price points and minimum grants unchanged, but requires worked examples to be re-derived under the 10× tier economy.

| Pack price | Historical income basis | Historical grant at 322,000 coins/s | Minimum grant |
|---:|---:|---:|---:|
| 50 Robux | 1.5 h | 1,738,800,000 | 30,000 |
| 100 Robux | 3 h | 3,477,600,000 | 60,000 |
| 300 Robux | 9 h | 10,432,800,000 | 180,000 |
| 500 Robux | 15 h | 17,388,000,000 | 300,000 |
| 1,000 Robux | 30 h | 34,776,000,000 | 600,000 |

Whole-coin grants round down. The minimum is 600 coins per Robux. If a paid grant exceeds available room under the **9-quadrillion balance cap**, credit available room and durably record the remaining entitlement under the Roblox PurchaseId. Process the remainder when spending creates capacity. A receipt is acknowledged only after its entire entitlement or pending remainder has been durably recorded. Grant processing must be idempotent.

**Approval boundary:** D52 finalizes the design formula and remainder rule. It does not create Product IDs, approve purchase UI/configuration, activate live grants or authorize a live purchase test.

## 6C. Ordinary Egg Shop — APPROVED CONTENT; PRICE BANDS PENDING D80 RECALCULATION

The ordinary Egg Shop uses the existing Coins wallet; no additional currency is created.

| Egg | Egg tier | Historical D75 price band (superseded by D80; Coins) | Per-player stock chance/hour | Mean wait |
|---|---|---:|---:|---:|
| Wild | Common | 600–1,800 | 100% | 1.00 h |
| Enchanted | Uncommon | 75,000–225,000 | 60% | 1.67 h |
| Ancient | Rare | 9,375,000–28,125,000 | 30% | 3.33 h |
| Primal | Legendary | 1,171,875,000–3,515,625,000 | 15% | 6.67 h |
| Mystic | Mythical | 146,484,375,000–439,453,125,000 | 7.5% | 13.33 h |
| Eternal | Secret | 18,310,546,875,000–54,931,640,625,000 | 3% | 33.33 h |

D75's price-band method used 10–30 minutes of one matching-tier Common Small tree's passive income, using `R(t)=10^(t-1)` Coins/second. D80 supersedes the old numerical bands after changing the tier ratio to 10×; the recalculated bands and one exact fixed price per egg remain OPEN.

Each tier has independent server-UTC hourly checks only while the player's own stock is empty. A successful check grants one unit; at most one pending unit per tier per player. Stock is saved and never expires or depends on another player's activity. After purchase, the tier is eligible again at the next UTC hour checkpoint. Missed offline checks use `1-(1-p)^n`, granting at most one pending unit for that tier. No paid restock, paid reroll, extra paid stock slot or countdown pressure is approved.

The detailed ordinary pet roster, rarity assignments, hatch distributions, signature passives, bonus traits and two-passive calculations are in [[../08 Game Field Directory/13 Eggs and Pets]] and Master Guide §8.7.

Coins can be purchased through Coin Developer Products, so ordinary egg hatching is a Paid Random Item. Disclose stock and every possible pet outcome before spending Coins; display odds and server rolls must use the same server-owned data. Gate with `PolicyService:GetPolicyInfoForPlayerAsync()` and `ArePaidRandomItemsRestricted`; restricted users are blocked with a clear message and policy lookup failure fails closed. No direct Robux egg sale, second currency, paid pet luck, paid bonus trait, paid reroll or paid restock is approved.

Maximum equipped pets, inventory capacity/overflow, duplicate handling, exact hatch presentation/duration, exact single price selection and mutation-passive target/Tree Index integration remain open. Bloodmoon Egg remains separate and open under D74.

## 6A. Existing approved Robux Speed and Luck products

These Developer Products are separate from the permanent coin-purchased six-level hauling progression.

| Product tier | Price | Active duration per purchase |
|---|---:|---:|
| Speed 2× | 20 Robux | 60 minutes |
| Speed 4× | 50 Robux | 60 minutes |
| Speed 6× | 100 Robux | 60 minutes |
| Speed 8× | 200 Robux | 60 minutes |
| Luck 2× | 50 Robux | 30 minutes |

- Speed: same-tier purchases extend; a higher tier replaces the active tier while preserving remaining time; stored time is capped at 8 hours; death, server hop and rejoin do not erase it.
- Luck: same product extends; stored time is capped at 4 hours; countdown pauses while the player is away.
- Luck affects only fresh seed size rolls during active time and must follow Master Guide §6.3's truthful numeric odds disclosure and PolicyService restrictions.
- **D51 paid Speed interaction is final:** the multiplier changes Speed Points earned per completed one-second haul only. Points earned are permanent. It does not directly multiply WalkSpeed, carrying speed, income, damage or combat.
- Product IDs, UI, purchase activation and live grant testing remain gated by separate owner authorization.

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
| Egg Shop — six ordinary eggs and pets | Field 13; Master Guide v1.5 §8.7 | D75 stock, roster, hatch odds and passive rules remain approved; D80 supersedes numerical price bands pending recalculation; UI remains unapproved |
| Hidden biome totems | This file §5; Master Guide v1.5 §5.12 | D80 prices and D45 effects/cooldowns/ownership APPROVED; physical spatial validation UNVERIFIED |
| Robux coin packs | This file §6; Master Guide v1.5 §6.1/§6.4 | D52 formula, minimum and pending-remainder design APPROVED; D80 worked examples require recalculation; product integration remains gated |
| Paid speed products | Master Guide v1.5 §6.2 | D51 effect interaction APPROVED; product creation/activation remains gated |

The four shop building placements are approved. Their interfaces/windows are not approved. The server purchase-processing capability is approved, but only explicitly approved catalogs/prices may be implemented.

## 8. Number safety

Coins remain server-owned and subject to the existing balance cap unless a later owner decision changes it. Large values require safe arithmetic and clear short notation. Dynamic pack grants must use a server-computed passive-income snapshot at the time of grant, with appropriate validation and receipt idempotency.

## 9. Open numerical and production dependencies

Do not infer or invent these from older tables:
1. Owner/modeler-authored ordinary spawn-candidate regions and marker density for each biome; actual tree model bounds, 5–20% Mythical footprint target validation, stump clearance and gate/safe-path exclusions.
2. Maximum equipped pets, inventory capacity/overflow, duplicate-pet handling and exact hatch presentation/duration remain OPEN. Ordinary pet species, hatch odds and passive design are approved by D75.
3. Runtime integration of D93's dynamic weather size odds (Galewind ×1.5, Midas Rain ×2, Thunderstorm ×4, Bloodmoon ×7) and proof that the displayed odds use the exact same server function as the watering roll. The governing formula and representative probabilities are documented in the Master Guide and Field 05; no separate fixed per-weather probability table is required.
4. Totem world locations/radius dimensions and actual matching-tier coverage; logical values are approved, geometry is not verified.
5. Bloodmoon detailed event rules: duration, exact UTC/global schedule synchronization, phases/objectives, how event weather applies Crimson/×7, rewards/claim/idempotency, Bloodmoon Egg acquisition/currency/price/hatch odds, pet roster/rarities/abilities/passives/equip capacity, and remote contract. The first-release event-only weather + Bloodmoon Egg + multiple hatchable pet types are approved by D74; these detailed values/rules remain OPEN.
6. Ordinary mutation-passive target-state and later Tree Index event remain open pending separate seed-lifecycle integration. Bloodmoon Egg acquisition, price, hatch odds and event-pet content remain OPEN under D74.
7. C47's 30-minute event timeout and unfinished-event cleanup are owner-approved under D85/D86; runtime cutoff enforcement, cleanup/idempotency tests and fixed event-anchor coordinates/model-footprint fit remain UNVERIFIED until map/model integration. C48's 600× HP and D87 fight/damage rules are owner-approved; LIVE pacing/feel validation remains required.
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
