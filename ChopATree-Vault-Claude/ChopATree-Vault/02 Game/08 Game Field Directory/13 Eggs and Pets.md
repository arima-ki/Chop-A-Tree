---
title: Field Specification - Eggs and Pets
tags: [game, field, eggs, pets, egg-shop, hatch, restock, bloodmoon]
updated: 2027-01-01
authority: Master Guide v1.5; Decisions D39-D40, D74-D77, D80-D82 and D92-D94; owner-approved Pet Passive Design Research Draft v0.1
---

# Field 13 — Eggs and Pets

> [!important] Current status
> The six ordinary Egg Shop categories, personal hourly stock chances, all 30 ordinary pets, hatch distributions, signature passives and bonus-trait design are **APPROVED by D75**. D80 supersedes D75's numerical egg price bands pending recalculation under the 10× tier-income model. D77 finalizes Branch Luck and confirms that size is rolled once when the Watering Pot action is accepted. D93 supersedes highest-source-only size-luck selection: active pet size-luck contributes additively above ×1.00 with Branch Luck, weather, purchased Luck and event luck. Pet mutation passives may target only live-server Pre-planted Branches and cannot mutate Growing trees. Exact target-selection priority among multiple eligible branches remains OPEN. This is design approval only; it does not prove the shop UI, assets, pet models, passive service, save schema, Config or runtime behavior are implemented or verified. The Bloodmoon Egg remains separate under D74.

## 1. Ordinary Egg Shop catalogue, prices and restock

The Egg Shop uses the existing **Coins** balance. No second currency, token, gem balance or egg-only wallet is created.

| Egg | Egg tier | Historical D75 price band (superseded by D80; Coins) | Per-player stock chance per eligible hour | Mean wait while eligible |
|---|---|---:|---:|---:|
| Wild | Common | 600–1,800 | 100% | 1 hour |
| Enchanted | Uncommon | 75,000–225,000 | 60% | 1.67 hours |
| Ancient | Rare | 9,375,000–28,125,000 | 30% | 3.33 hours |
| Primal | Legendary | 1,171,875,000–3,515,625,000 | 15% | 6.67 hours |
| Mystic | Mythical | 146,484,375,000–439,453,125,000 | 7.5% | 13.33 hours |
| Eternal | Secret | 18,310,546,875,000–54,931,640,625,000 | 3% | 33.33 hours |

**Historical D75 price calculation — superseded by D80.** The egg tier maps to its corresponding biome/tree tier (t=1..6). Common Small reference income remains `R(t)=10^(t-1)` Coins per second under D80. D75's 10–30-minute method is retained as the pricing basis, but the old numeric bands below are not current approved prices and must be recalculated:
- Minimum = `R(t) × 60 × 10`.
- Maximum = `R(t) × 60 × 30`.

The former D75 numerical price bands are superseded by D80. Recalculate the six bands under the post-D80 economy and select one fixed purchase price per band before enabling purchases. A player's price must not randomly change between visits.

**Restock contract.**
- Each egg tier has an independent per-player probability roll at each eligible hourly check. The chances do not sum to 100%; multiple tiers may stock in the same check.
- A check runs only while that player's saved stock for the tier is empty. A successful check grants exactly one stock unit. Each player can hold at most one pending stock unit per egg tier.
- Stock is personal and saved, not shared across a server. Another player's purchase does not affect it.
- Stock never expires or disappears at a later hourly check. It remains until that player buys it.
- After purchase, that tier next becomes eligible at the next exact UTC-hour checkpoint, not again in the same check.
- The first evaluation occurs when the player's personal shop data is initialized. Later checks use server UTC checkpoints. Client clocks and server hopping cannot create extra rolls.
- For (n) missed eligible hourly checks while a player is offline and that tier has no pending stock, the equivalent cumulative chance is `1-(1-p)^n`. A successful catch-up creates at most one unit for that tier, not one unit per missed hour. Persist the last evaluated UTC hour.
- Stock odds and pet hatch odds are separate. Both must be disclosed before Coins are spent.
- No paid restock, paid reroll, paid extra stock slot or Robux-based stock boost is approved.

Mean waits are statistical averages, not deadlines or guarantees. This model avoids disappearing stock, countdown pressure and first-come-first-served competition.

## 2. Pet rarity and hatch odds

Egg tier and pet rarity are separate. Each ordinary egg has one Common, Rare, Legendary, Mythical and Secret pet outcome. There is no Uncommon pet outcome in these 30 ordinary eggs.

| Egg | Common | Rare | Legendary | Mythical | Secret |
|---|---:|---:|---:|---:|---:|
| Wild | 70% | 22% | 6% | 1.5% | 0.5% |
| Enchanted | 62% | 25% | 9% | 3% | 1% |
| Ancient | 52% | 28% | 14% | 4.5% | 1.5% |
| Primal | 42% | 30% | 19% | 7% | 2% |
| Mystic | 32% | 28% | 23% | 14% | 3% |
| Eternal | 22% | 25% | 27% | 22% | 4% |

Each rarity maps to the single pet of that rarity for the same egg in §3. These percentages are therefore also the final individual-pet outcome chances; each egg row totals exactly 100%. Server rolls and player-facing disclosures must use the same approved data.

## 3. Approved ordinary pet roster and signature passives

| Egg | Pet | Rarity | Signature passive(s) | Success chance / check interval | Approved effect |
|---|---|---|---|---|---|
| Wild | Acorn Mouse | Common | Pocket Harvest | 30% / 8 min | Tree passive coin income ×1.18 for 3 min. |
| Wild | Mossback Toad | Rare | Mossbound Mark | 8% / 15 min | Applies Mossbound ×1.10 to one eligible Pre-planted Branch. |
| Wild | Verdant Stag | Legendary | Canopy Dividend | 20% / 14 min | Tree passive coin income ×2.16 for 3 min. |
| Wild | Elderbloom Owl | Mythical | Oracle's Nudge | 20% / 18 min | Adds +8 percentage points to one other equipped pet's next passive check. |
| Wild | Worldroot Guardian | Secret | Worldroot's Favor; Rootsong | 25% / 24 min; 4% / 30 min | First: ×2.00 size luck on next eligible watering/size roll. Second: applies Rootsong ×1.20 to one eligible Pre-planted Branch. |
| Enchanted | Dewdrop Fawn | Common | Dewdash | 25% / 10 min | Speed Points per completed 1-second haul ×1.27 for 3 min; no direct WalkSpeed change. |
| Enchanted | Moonpetal Moth | Rare | Moonlit Seed | 18% / 12 min | ×1.40 size luck on next eligible watering/size roll. |
| Enchanted | Glowcap Fox | Legendary | Glowlink | 25% / 14 min | Adds +6 percentage points to one other equipped pet's next passive check. |
| Enchanted | Willowlight Sprite | Mythical | Willow Relay | 20% / 18 min | Reduces remaining cooldown of every other equipped pet by 12%; 50% base-cooldown floor. |
| Enchanted | Enchanted Warden | Secret | Warden's Chorus; Arcane Focus | 20% / 24 min; 15% / 30 min | First: reduces up to two other pets' remaining cooldowns by 30%, respecting the 50% floor. Second: adds +12 percentage points to one other pet's next scheduled check. |
| Ancient | Rootback Turtle | Common | Shellbreaker | 25% / 10 min | Axe damage against trees ×1.27 for 3 min; no bat/player-combat effect. |
| Ancient | Amber Lynx | Rare | Keen Instinct | 20% / 12 min | Adds +8 percentage points to one other equipped pet's next passive check. |
| Ancient | Runestone Ram | Legendary | Runic Force | 20% / 14 min | Axe damage against trees ×1.87 for 4 min; no bat/player-combat effect. |
| Ancient | Fossil Crown Stag | Mythical | Primordial Measure | 15% / 20 min | ×1.75 size luck on next eligible watering/size roll. |
| Ancient | Elderstone Behemoth | Secret | Bedrock Breaker; Stoneheart | 20% / 24 min; 4% / 30 min | First: axe tree-damage ×3.00 for 4 min. Second: applies Stoneheart ×1.25 to one eligible Pre-planted Branch. |
| Primal | Emberpaw Wolf | Common | Pack Momentum | 25% / 10 min | Speed Points per completed 1-second haul ×1.20 for 4 min. |
| Primal | Thunderhorn Elk | Rare | Thunderstride | 20% / 12 min | Speed Points per completed 1-second haul ×1.45 for 4 min. |
| Primal | Ironbark Bear | Legendary | Ironbound | 18% / 15 min | Reduces one other equipped pet's remaining cooldown by 25%, respecting the 50% floor. |
| Primal | Sunscale Drake | Mythical | Solar Pulse | 15% / 20 min | Tree passive coin income ×3.00 for 4 min. |
| Primal | Stormcrest Eagle | Secret | Tempest Flight; Tempest Crown | 20% / 24 min; 4% / 30 min | First: Speed Points per completed 1-second haul ×2.60 for 6 min. Second: applies Tempest Crown ×1.25 to one eligible Pre-planted Branch. |
| Mystic | Dreamroot Dryad | Common | Dreamseed | 20% / 12 min | ×1.25 size luck on next eligible watering/size roll. |
| Mystic | Aurora Serpent | Rare | Aurora Veil | 10% / 18 min | Applies Aurora Veil ×1.15 to one eligible Pre-planted Branch. |
| Mystic | Starveil Kitsune | Legendary | Foxfire Fortune | 20% / 15 min | Tree passive coin income ×1.94 for 4 min. |
| Mystic | Moonfire Phoenix | Mythical | Phoenix Ash | 7% / 20 min | Applies Phoenix Ash ×1.25 to one eligible Pre-planted Branch. |
| Mystic | Celestial Kirin | Secret | Celestial Measure; Starlit Bloom | 20% / 25 min; 4% / 30 min | First: ×3.14 size luck on next eligible watering/size roll. Second: applies Starlit Bloom ×1.30 to one eligible Pre-planted Branch. |
| Eternal | Everbound Guardian | Common | Steadfast Guard | 20% / 14 min | Axe tree-damage ×1.47 for 3 min; no bat/player-combat effect. |
| Eternal | Chrono Wyrm | Rare | Chrono Thread | 20% / 14 min | Reduces one other equipped pet's remaining cooldown by 20%, respecting the 50% floor. |
| Eternal | Astral Behemoth | Legendary | Astral Momentum | 15% / 18 min | Speed Points per completed 1-second haul ×2.20 for 5 min. |
| Eternal | Eclipse Sovereign | Mythical | Eclipse Mark | 8% / 22 min | Applies Eclipse Mark ×1.25 to one eligible Pre-planted Branch. |
| Eternal | Voidbloom Dragon | Secret | Breath of Fortune; Breathfire | 30% / 20 min; 2.3% / 20 min | First: tree passive coin income ×1.20 total for 30 min (D82). Second: applies Breathfire ×1.35 to one eligible Pre-planted Branch. |

## 4. Bonus traits and two-passive outcomes

Secret pets are guaranteed exactly their two named signature passives. They do not roll a bonus trait and cannot receive a third passive. Each non-Secret pet makes one separate bonus-trait check at hatch; a success grants exactly one compatible support trait.

| Pet rarity | Bonus-trait chance |
|---|---:|
| Common | 0.20% |
| Rare | 0.50% |
| Legendary | 1.00% |
| Mythical | 2.00% |
| Secret | Guaranteed two-signature-passive pair; no bonus roll |

There is no Uncommon pet outcome in the ordinary egg tables, so no Uncommon-pet bonus rate is defined.

- **Quickened:** reduces this pet's own passive cooldown by 10%; never below 50% of its original cooldown.
- **Focused:** adds +3 percentage points to this pet's passive activation chance; final chance capped at 45%.
- **Resonant:** on this pet's signature-passive success, reduces one other equipped pet's remaining cooldown by 8%; no chain; respects the 50% floor.
- **Lasting:** increases this pet's timed-buff duration by 12%; does not increase mutation multipliers or target count.

Exactly one bonus trait can be granted. A bonus trait cannot duplicate the pet's existing effect category. No third passive, bonus rerolls or Robux/paid-currency bonus-trait boosts are approved.

| Egg | Chance of exactly two passives per hatch | Mean hatches | Median hatches | 90th percentile |
|---|---:|---:|---:|---:|
| Wild | 0.840% | 119.0 | 83 | 273 |
| Enchanted | 1.399% | 71.5 | 50 | 164 |
| Ancient | 1.974% | 50.7 | 35 | 116 |
| Primal | 2.564% | 39.0 | 27 | 89 |
| Mystic | 3.714% | 26.9 | 19 | 61 |
| Eternal | 4.879% | 20.5 | 14 | 47 |

Formula: `P(two passives) = P(Common)×0.002 + P(Rare)×0.005 + P(Legendary)×0.010 + P(Mythical)×0.020 + P(Secret)×1.000`. The 1-in-N values are averages, not guarantees or pity thresholds. No pity system is approved.

## 5. Shared passive behavior and limits

- Each passive has its own success chance and check interval. For example, 25% every 10 minutes means one independent 25% check every 10 minutes; a failed check still consumes that interval.
- Reapplying the same timed buff refreshes its duration; it does not add a second copy. Within the same stat category, only the strongest active multiplier applies; same-category pet buffs do not multiply together.
- Coin-income buffs affect the owner's planted-tree passive income only. They do not increase stump value, hauling rewards or Robux coin-pack grants. Pet coin effects count inside the existing per-tree ×40 modifier cap.
- Speed buffs affect Speed Points earned from completed one-second haul intervals only. They do not directly change WalkSpeed, carrying speed or haul frequency.
- Axe-damage buffs affect tree chopping only, not bat hits or player combat.
- Size luck affects one eligible watering/size roll for a Pre-planted Branch. Base distribution: Small 80%, Medium 15%, Large 4.5%, Gigantic 0.5%. For effective luck `L`, use weights `[80, 15×L, 4.5×L, 0.5×L]`, then divide each weight by `(80 + 20×L)`. Only non-Small weights are multiplied. Under D93, `L_final = L_branch × [1 + (L_weather − 1) + (L_pet − 1) + (L_paid − 1) + (L_event − 1)]`; inactive/unavailable sources contribute ×1.00. Paid Luck ×2 adds +1.00 to the external bonus sum and doubles Branch Luck when it is the only external source. The server captures and locks full-precision `L_final` when watering is accepted. Branch Luck starts at ×1.10, counts connected online profile-loaded time at 100%, credits disconnected time at 30% up to 8 cumulative offline hours per specimen, caps active-equivalent time at 9 hours and caps at ×12.00 (about ×11.70 at 9 hours). The full curve and examples are in Master Guide §5.6 / Field 05. Pet size-luck values remain source inputs, not mutation-income factors.

### 5A. Time-based pet passive balance (D82)

Each time-based multiplier passive is set so its expected average uplift follows the rarity targets: Common 2%, Rare 3%, Legendary 5%, Mythical 6%, Secret 8% (each Secret passive). The active multiplier is capped at ×3.00 so buffs stay noticeable. Where the cap binds, the average uplift is lower than the target. Uptime is simulated from each approved chance, check interval and duration (refresh, not stack). Same-category rules in §5 still apply.

| Pet | Rarity | Category | Uptime (simulated) | Previous active × | Previous average uplift | New active × | New average uplift |
|---|---|---|---:|---:|---:|---:|---:|
| Acorn Mouse | Common | income | 11.3% | ×1.15 | 1.7% | ×1.18 | 2.0% |
| Rootback Turtle | Common | axe | 7.5% | ×1.15 | 1.1% | ×1.27 | 2.0% |
| Everbound Guardian | Common | axe | 4.3% | ×1.20 | 0.9% | ×1.47 | 2.0% |
| Dewdrop Fawn | Common | speed | 7.5% | ×1.15 | 1.1% | ×1.27 | 2.0% |
| Emberpaw Wolf | Common | speed | 10.0% | ×1.15 | 1.5% | ×1.20 | 2.0% |
| Verdant Stag | Legendary | income | 4.3% | ×1.35 | 1.5% | ×2.16 | 5.0% |
| Thunderhorn Elk | Rare | speed | 6.7% | ×1.30 | 2.0% | ×1.45 | 3.0% |
| Runestone Ram | Legendary | axe | 5.7% | ×1.30 | 1.7% | ×1.87 | 5.0% |
| Sunscale Drake | Mythical | income | 3.0% | ×1.50 | 1.5% | ×3.00 | 6.0% |
| Starveil Kitsune | Legendary | income | 5.3% | ×1.30 | 1.6% | ×1.94 | 5.0% |
| Astral Behemoth | Legendary | speed | 4.2% | ×1.35 | 1.5% | ×2.20 | 5.0% |
| Elderstone Behemoth | Secret | axe | 3.3% | ×1.60 | 2.0% | ×3.00 | 6.7% |
| Stormcrest Eagle | Secret | speed | 5.0% | ×1.80 | 4.0% | ×2.60 | 8.0% |
| Voidbloom Dragon | Secret | income | 40.5% | ×3.30 | 93.2% | ×1.20 | 8.0% |

Not yet rebalanced: Branch-applied one-shot passives (Rootsong, Stoneheart, Tempest Crown, Starlit Bloom, Aurora Veil, Phoenix Ash, Eclipse Mark, Mossbound, Breathfire), cooldown and percentage-point support effects, and size-luck pets. Their application timing needs an owner rule before they can be balanced.

| Historical D81 highest-source-only examples — superseded by D93; not current size-roll odds | Small | Medium | Large | Gigantic |
|---|---:|---:|---:|---:|
| Branch just placed ×1.10 | 78.43% | 16.18% | 4.85% | 0.54% |
| Dreamroot Dryad ×1.25 | 76.18% | 17.86% | 5.36% | 0.60% |
| Moonpetal Moth ×1.40 | 74.08% | 19.44% | 5.83% | 0.65% |
| Fossil Crown Stag ×1.75 | 69.56% | 22.83% | 6.85% | 0.76% |
| Worldroot Guardian ×2.00 (reference value) | 66.67% | 25.00% | 7.50% | 0.83% |
| Celestial Kirin ×3.14 | 56.03% | 32.98% | 9.89% | 1.10% |
| Branch Luck 9 h ×11.70 | 25.47% | 55.89% | 16.77% | 1.86% |
| Bloodmoon ×7.00 (when eligible) | 36.36% | 47.73% | 14.32% | 1.59% |

Displayed Small values are adjusted by at most 0.01 percentage point as the remainder so each displayed row totals exactly 100.00%; server rolls use full-precision values.

The ×3.14 example raises Gigantic from 0.50% to about 1.10%, not to 3.14% or 1.57%. The formula normalizes all four outcomes to 100%.

- Pet-sourced mutation factors are Mossbound ×1.10, Rootsong ×1.20, Aurora Veil ×1.15, Stoneheart ×1.25, Tempest Crown ×1.25, Phoenix Ash ×1.25, Starlit Bloom ×1.30, Eclipse Mark ×1.25 and Breathfire ×1.35. These are fixed at every ordinary rarity. Under D94, distinct mutation bonuses add above ×1.00 using `MutationFactor = 1 + Σ(m_i − 1)`; they do not multiply one another. A mutation type may appear only once per specimen and successful applications remain permanently attached. A repeat check cannot select a Branch already carrying that type. These effects target one eligible Pre-planted Branch and cannot be added after watering. Mutation applications do not update the species-only Tree Index and do not count toward its denominator. Mutation checks run only while a live server can process them; offline missed pet mutation checks are not replayed. The oldest eligible Pre-planted Branch remains the selection priority where currently specified. Whether a pending effect may target a branch already in Pre-planted at the time the check first becomes due, and tie-breaking between equal-age branches, remain OPEN.
- Cooldown reductions affect remaining cooldown only and never reduce a pet below 50% of its base cooldown. Support affects only the owner's other equipped pets; it cannot target itself, chain or force an immediate check. A pet can receive at most one cooldown reduction in any 10-minute window.
- Chance support adds percentage points to the target's next scheduled check only; there is no immediate reroll and final chance is capped at 45%.
- The server owns pet rolls, check cadence, cooldown timestamps, target selection, effect duration and passive results. The client displays state only. Stable unique pet IDs and recoverable save/load behavior are required.

### Voidbloom Dragon calculation details

The active approved example remains **Breath of Fortune: 30% every 20 minutes to grant ×3.30 total tree passive income for 30 minutes**, plus **Breathfire: 2.3% every 20 minutes** to apply Breathfire ×1.35 to the oldest eligible Pre-planted Branch. Watering closes that branch's mutation window. Both passives have independent checks on the same 20-minute cadence.

**Breath of Fortune calculations:**
- Checks per hour: `60 ÷ 20 = 3`.
- Expected activations per hour: `3 × 30% = 0.9`.
- Chance of at least one activation in one hour: `1-(1-0.30)^3 = 65.70%`.
- Mean wait to first activation: `20 ÷ 0.30 = 66.7 minutes`.
- Approximate steady-state active-time fraction: **40.5%**.
- Approximate average multiplier before the existing cap: `1+(3.30-1)×0.405 = ×1.93`.
- Uptime calculation: `0.5×[1-(0.70²)] + 0.5×0.30 = 0.405`.

A successful repeat refreshes the same 30-minute buff; it does not stack another ×3.30 multiplier.

**Balancing alternatives from the approved review, not selected as the active default:**
1. Keep ×3.30 but reduce duration to 10 minutes: approximately 15% expected uptime and ×1.35 average multiplier before caps.
2. Keep the 30-minute duration but restrict the effect to one selected planted tree instead of the whole plot.

The owner-approved active example remains ×3.30 total for 30 minutes unless a later owner decision selects one of these alternatives. The full-plot version is a high-balance-risk effect and needs economy simulation before launch.

**Breathfire calculations:**
- Checks per hour: `60 ÷ 20 = 3`.
- Expected applications per hour: `3 × 2.3% = 0.069`.
- Mean time to first success: `20 ÷ 0.023 = 869.6 minutes`, approximately **14 hours 29 minutes**.
- Chance of at least one application in one hour: `1-(1-0.023)^3 = 6.74%`.
- Chance in eight hours: `1-(1-0.023)^24 = 42.79%`.
- Chance in twelve hours: `1-(1-0.023)^36 = 56.73%`.

A mutation check does not consume its chance interval when no valid target exists; it waits until the oldest eligible Pre-planted Branch exists. A target already carrying that mutation is not selected. When an application succeeds, the server permanently adds that mutation to the specimen's mutation set. It does not create a Tree Index entry; the Tree Index records species only when the qualifying specimen enters Growing and begins passive income under D92.

### Bonus-trait selection distribution — OPEN

The approved PDF defines four bonus traits and the rarity-specific chance of receiving one bonus trait, but it does not specify the selection probabilities among Quickened, Focused, Resonant and Lasting after that roll succeeds. Do not assume equal weights or invent a distribution. Before implementation, define the compatible trait pool and each trait's selection probability, then calculate and disclose complete final outcome odds. The passive concepts and rarity-specific chance of any extra trait are approved; the final trait-selection distribution remains an open dependency for compliant implementation.

## 6. Paid-random-item eligibility and disclosure

Because existing Coin Developer Products can supply Coins, and the same Coins buy eggs that hatch into random pets, ordinary egg hatching is a **Paid Random Item** under Roblox policy even though the Egg Shop itself charges Coins. The existing Coins wallet is retained; no additional currency is introduced.

Before a player spends Coins:
1. Disclose the stocked egg's exact stock probability and every possible final pet outcome with its numerical percentage. The final outcomes must include no-bonus and each possible bonus-trait variant once the bonus-trait selection weights are defined. Each complete hatch-outcome table must total 100%.
2. Provide a clearly labelled **Odds** or **Details** control on each applicable purchase/hatch surface; do not rely on a standalone information symbol.
3. Generate displayed odds and server rolls from the same server-owned tables.
4. Query `PolicyService:GetPolicyInfoForPlayerAsync(player)` on the server, wrap the yielding call in `pcall`, and honor `ArePaidRandomItemsRestricted`. Cache the result for that player/session so the service is not repeatedly queried. If true, hide/disable the egg interaction and reject hatch requests with a clear unavailable message. If policy retrieval fails, fail closed and do not allow the paid-random interaction until a valid policy result is available.
5. Do not add pet trading. Any future pet-trading feature requires separate owner approval and must respect `IsPaidItemTradingAllowed`.
6. Every hatch grants one defined pet outcome; no empty/no-reward outcome is approved.
7. If duplicate pets or owned-outcome exclusions mean a player cannot obtain a second copy of an outcome, the displayed odds must be recalculated for that player's remaining obtainable outcomes before each purchase. The duplicate-pet rule is still OPEN, so the final player-specific odds behavior cannot be implemented until it is decided.

No direct Robux egg sale, paid pet-rarity luck, paid bonus-trait boost, paid reroll, paid hatch skip or paid restock is approved. Existing Luck ×2 affects Branch size only, not pet rarity, stock chances or bonus-trait odds.

## 7. Pet Index, assets and shop presentation

Pet Index presentation remains approved: it appears below Tree Index; a left-side control switches between them; locked entries show silhouettes; unlocked entries show pet name, rarity, approved passive and first-discovered/unlocked date where applicable. The equipped-pet HUD is a compact display of server-confirmed owned/equipped pets and their approved benefits.

Pet and egg visual designs, models, icons, rigs and animations remain owner/modeler-supplied. Egg Shop building placement is approved; its screen/interface/layout is not approved.

Maximum equipped pets, inventory capacity/overflow, duplicate-pet handling, exact hatch presentation/duration and one exact fixed price per band remain open before implementation.

## 8. Bloodmoon Egg — separate first-release event category (D74)

The Bloodmoon Egg remains separate from the six ordinary eggs. Its own price/currency/acquisition, pet roster, pet rarities/passives, hatch odds, event reward rules and detailed integration remain OPEN. Do not copy ordinary egg price, stock, hatch or passive values into Bloodmoon.

## 9. Sources and approval trail

- Master Guide v1.5 §§5.2–5.5, 6.3–6.5, 8.7 and 12; Decisions D80-D82.
- Decisions D39–D40, D74 and D75.
- Pet Passive Design Research Draft v0.1, approved by the owner after review.
- Roblox Creator Hub paid random item guidelines: https://create.roblox.com/docs/production/monetization/paid-random-items.

## 10. D77 proposal — pet slots and egg incubation (PENDING OWNER APPROVAL)

> **Status:** Proposal submitted 2026-12-28; not active design authority. Its numerical price calculations use the pre-D80 125× tier-income schedule and are historical only. D80 explicitly returns pet-value calculations for re-derivation; no current pet-equip prices are approved by this proposal. No Config, code, save schema, UI, assets or live settings are changed by this proposal.

### 10.1 Owner-confirmed constraints and proposed inventory behavior

- Pet inventory capacity: **60 owned pet copies per player**. Equipped pets count inside the 60; equipping does not create extra storage.
- Duplicate hatches are allowed. Each copy is a separate pet instance with a unique server-generated ID. Duplicate copies are not automatically deleted, merged or converted. The Pet Index unlocks a species once; later copies do not create duplicate species entries.
- Proposed safety rule: one copy of a species may be equipped at a time. Whether duplicate species may be equipped simultaneously remains open for owner confirmation.
- Egg incubation reserves one future pet-storage space per incubating egg. The proposed capacity check is: **owned pet copies + incubating eggs ≤ 60**. This prevents a completed egg from exceeding the pet inventory limit.
- The owner has requested a starting equip capacity of **3**, with permanent upgrades to **4, 5 and 6**; **6 is the maximum**. These are design constraints for this proposal. The exact purchase values below remain pending approval.

### 10.2 Pet Equip Upgrade — proposed Coin prices

Add a **Pet Equip Upgrade** section within the existing Equipment Shop. This is a new shop category, not a new physical shop building.

| Purchase | Equip capacity | Proposed price |
|---|---:|---:|
| Starting capacity | 3 | Free |
| Upgrade 1 | 3 → 4 | 240,000 Coins |
| Upgrade 2 | 4 → 5 | 45,000,000 Coins |
| Upgrade 3 | 5 → 6 | 5,625,000,000 Coins |

**Total cost to reach six equipped pets:** 5,670,240,000 Coins.

**Calculation basis.** Use the existing plot's eight starting tree positions and the approved Common Small income reference R(t)=10^(t−1) Coins/second. Proposed price = 8 × R(t) × 60 × target minutes.

- Slot 4: Historical pre-D80 Tier 2 benchmark, 4 minutes: 8 × 125 × 240 = 240,000.
- Slot 5: Historical pre-D80 Tier 3 benchmark, 6 minutes: 8 × 15,625 × 360 = 45,000,000.
- Slot 6: Historical pre-D80 Tier 4 benchmark, 6 minutes: 8 × 1,953,125 × 360 = 5,625,000,000.

These proposed prices are historical and are not approved for implementation. Re-derive the prices and test their affordability under D80 before the proposal can be reconsidered. The tier remains a pricing benchmark only, not an axe unlock requirement; no Robux purchase or second currency is proposed.

**Server-size implication.** Six players × six equipped pets means up to **36 active pet followers** in one server. This is a capacity ceiling, not proof of mobile performance. Local rendering, distance culling and real-device profiling remain required.

### 10.3 Plot egg incubation — proposed simple flow

The following incubation times use the owner's example values for Steal a Stump. They are not claims about Grow a Garden's current timers.

| Egg | Egg tier | Proposed hatch time |
|---|---|---:|
| Wild | Common | 10 minutes |
| Enchanted | Uncommon | 20 minutes |
| Ancient | Rare | 40 minutes |
| Primal | Legendary | 60 minutes |
| Mystic | Mythical | 180 minutes (3 hours) |
| Eternal | Secret | 360 minutes (6 hours) |

Proposed behavior:

1. Each plot has **three egg incubation positions**, separate from the three starting pet-equip slots and separate from tree-planting capacity. The owner/modeler must reserve those positions; no model or visual design is created by this proposal.
2. A player can purchase an egg only when an incubation position and a pet-inventory reservation are both available. The purchase places the egg directly into the open plot position; no portable egg inventory is introduced.
3. The hatch timer starts when the egg is placed. The server stores a UTC ready timestamp, so the timer continues while the player is offline and cannot be changed by the client clock.
4. The timing and persistence of the hatch result must be reconciled with the active D75 hatch-transaction contract before implementation. This proposal does not add or change any random-roll behavior.
5. When ready, the egg stays in its position until the player interacts to claim it. It does not expire. Claiming transfers the reserved pet into the player's 60-copy inventory and frees the egg position.
6. No hatch animation or special reveal is specified in this proposal.

The three incubation positions are a proposal inspired by Grow a Garden's separation of active pet slots, egg slots and stored-pet inventory. Grow a Garden's current guide describes placing an egg on the plot to start its timer and interacting with it when ready; its own egg times differ from the schedule above. See the research references in §11.

### 10.4 Trait probability boundary — not submitted for approval

The owner requested a new three-rarity trait system (six Common, four Rare and three Legendary traits) with random assignment probabilities. **No trait probability table or random trait-roll rule is included in this D77 proposal.** The existing Egg Shop uses Coins that can also be obtained through Coin Developer Products; Roblox classifies eggs purchased with Robux or Robux-purchasable in-game currency as paid random items. Adding random trait outcomes would expand that paid-random reward table. Do not add or tune such a roll under this proposal. A deterministic trait assignment or a genuinely non-paid reward path would need to be defined before a trait-acquisition design can be reviewed. D75's currently approved trait rules remain active unless and until the owner approves a compliant replacement.

### 10.5 Approval boundary

Pending owner review: the exact equip-upgrade prices; one-active-copy-per-species rule; three incubation positions; timer schedule; offline timer behavior; roll timing at placement; reservation/overflow rule; and any future deterministic trait approach. D75's approved egg price bands, stock probabilities, pet roster and hatch distributions are not changed here. Exact fixed egg purchase prices remain open.

