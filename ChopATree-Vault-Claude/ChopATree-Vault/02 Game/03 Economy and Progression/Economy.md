---
title: Economy
tags:
  - game
  - economy
created: 2026-12-12
updated: 2026-12-25
authority: Nugget Concept Master Guide v1.4; owner decisions D39-D55
---

# Economy and Progression

> [!important] Current authority
> [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]] is the sole design authority. Prices and formulas below distinguish owner-approved final values from OPEN data and proposals. A price is not approved merely because it appears in an old table.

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
| 3 | Arcane | 90 | 970,000 coins | FINAL |
| 4 | Obsidian | 270 | 7.3 billion coins | FINAL |
| 5 | Supreme | 810 | 9.7 trillion coins | FINAL |
| 6 | Amber | 2,430 | 2.3 quadrillion coins | FINAL |

These are the approved prices for the Axe Shop's eventual live implementation. The shop UI is not approved.

## 3. Hauling Station / permanent speed progression

Owner-approved rules:
- One completed haul = exactly 1.0 second. This interval is fixed.
- One integrated permanent speed progression with a maximum of 6 upgrade levels.
- Run Multiplier and Speed Points are not a separate upgrade track.
- Upgrades affect normal movement speed, progression/haul output and carrying movement.
- The carry slow-down still affects the player's movement while holding a real stump.

**Price-data blocker:** the old Economy table contains five named station tiers (Wooden, Iron, Amethyst, Diamond, Celestial) plus eight separate Run Multiplier levels. The old Hauling Station design note repeats those old structures. They conflict with the new integrated six-level model. The owner says the final six upgrade prices are approved, but the repository does not currently contain a six-level table. Do not use or copy the old five-tier/eight-level prices into Config. The final six prices and per-level output values must be transcribed from the owner's final source.

The old SP-to-WalkSpeed formula and carry-speed formula must also be reconciled to the integrated progression before coding. No new curve is invented here.

## 4. Mutation multipliers — APPROVED principle; missing rarity matrix

The owner confirms all mutation multipliers are final and approved, with values varying by tree rarity. Each mutation multiplies that tree's base income; multiple mutations on the same tree multiply each other.

`FinalTreeIncome = BaseIncome × RarityMultiplier × SizeMultiplier × MutationMultiplier₁ × MutationMultiplier₂ × ... × TotemModifier`

The previous single-value mutation list in v1.3 is not a complete rarity-by-mutation matrix and must not be treated as universal across Common, Uncommon, Rare, Legendary, Mythical and Secret. The exact approved matrix is missing from the current repository snapshot.

| Mutation | Existing name/source reference | Rarity-specific multiplier |
|---|---|---|
| Windborne | Galewind | OWNER-APPROVED VALUES NOT YET ENTERED |
| Gilded | Midas Rain | OWNER-APPROVED VALUES NOT YET ENTERED |
| Stormbark | Thunderstorm | OWNER-APPROVED VALUES NOT YET ENTERED |
| Crimson | Bloodmoon | OWNER-APPROVED VALUES NOT YET ENTERED |
| Notorious | Stump stolen at least twice | OWNER-APPROVED VALUES NOT YET ENTERED |
| Celestial | Colossal event reward | OWNER-APPROVED VALUES NOT YET ENTERED |

Weather luck remains a separate size-roll input and does not multiply mutation income.

## 5. Hidden biome totems

Totems are not Equipment Shop stock. They are hidden within their respective biome areas; finding the totem allows the player to buy it for a fixed coin cost.

- Tier 1 cooldown begins at 2 hours after a successful purchase.
- Higher biome tiers have better totems, higher prices and longer purchase cooldowns.
- Existing approved stat direction remains income bonuses, plus offline-cap extensions on the top two.
- Size luck and mutation chance remain removed.

| Biome tier | Totem | Current approved effect reference | Coin price | Buy cooldown |
|---:|---|---|---:|---|
| 1 | Mossroot Idol | Income +20% | OPEN | 2 hours |
| 2 | Emberleaf Pillar | Income +30% | OPEN | Longer than Tier 1 — exact duration OPEN |
| 3 | Sunscar Obelisk | Income +45% | OPEN | OPEN |
| 4 | Glimmervault Spire | Income +60% | OPEN | OPEN |
| 5 | Moonwhisper Shrine | Income +80%, offline cap +1 h | OPEN | OPEN |
| 6 | Seraph Crown | Income +100%, offline cap +2 h | OPEN | OPEN |

The old fixed prices were tied to the removed Equipment Shop model and are not current. Exact per-biome locations, prices, cooldown schedule, whether purchase is per-player or shared, and ownership/cap rules must be supplied before implementation.

## 6. Coin packs — PROPOSED, not approved final payouts

Owner direction:
- Pack amounts scale using the player's current total passive income.
- Five Robux prices are required: 50, 100, 300, 500 and 1,000.
- A 9-hour income basis replaces the previous 2-hour-small / 9-hour-large structure.

**Recommended simple baseline for owner review:** the 50 Robux pack grants 9 hours of current total passive income; larger packs scale linearly by Robux price.

`CoinsGranted = CurrentTotalPassiveIncomePerSecond × 32,400 × (PackPriceRobux / 50)`

At 322,000 coins per second:
- 9 hours = 322,000 × 32,400 = **10,432,800,000 coins**.

| Pack price | Proposed income-hours | Proposed coins at 322,000 coins/s | Status |
|---:|---:|---:|---|
| 50 Robux | 9 h | 10,432,800,000 | PROPOSED |
| 100 Robux | 18 h | 20,865,600,000 | PROPOSED |
| 300 Robux | 54 h | 62,596,800,000 | PROPOSED |
| 500 Robux | 90 h | 104,328,000,000 | PROPOSED |
| 1,000 Robux | 180 h | 208,656,000,000 | PROPOSED |

**Arithmetic conflict requiring owner review:** the other examples supplied for 322,000 coins/second were 200,000 coins at 100 Robux, 600,000 at 300 Robux and 3,000,000 at 1,000 Robux. These do not equal 9 hours of that income. The table above is a transparent recommendation, not a final approved payout schedule. Do not create product IDs, write Config values or enable real grants from this proposal.

## 6A. Existing approved Robux Speed and Luck products

These are separate Developer Products, not the permanent coin-purchased six-level hauling progression.

| Product tier | Price | Existing approved active duration |
|---|---:|---|
| Speed 2× | 20 Robux | 60 active minutes |
| Speed 4× | 50 Robux | 60 active minutes |
| Speed 6× | 100 Robux | 60 active minutes |
| Speed 8× | 200 Robux | 60 active minutes |
| Luck 2× | 50 Robux | 30 active minutes |

Existing approved duration handling:
- Speed: same-tier purchase extends; higher tier replaces while preserving remaining time; stored time cap is 8 hours; death/server hop/rejoin do not erase time.
- Luck: same product extends; stored time cap is 4 hours; countdown pauses while player is away.
- Luck affects only the size roll of fresh seeds planted while active and must follow the numeric odds disclosure and restricted-account protections in Master Guide v1.4 §6.3.

**Open integration issue:** D51 replaced the separate permanent Run Multiplier track with one integrated 6-level speed progression that also changes movement and hauling output. The older paid Speed rule (paid tier raises the effective training multiplier, max of earned and paid) must be reconciled with the new permanent progression before any Config, purchase grant or UI implementation. Keep the product price/duration record separate from the unresolved effect interaction.

## 7. Item and price approval map

This answers where the current item and price information lives:

| Shop / item category | Source location | Current approval state |
|---|---|---|
| Axe Shop — six axes | This file §2; Master Guide v1.4 §5.8 | Prices final/approved; UI not approved |
| Speed Multiplier Shop — integrated six-level speed progression | This file §3; Master Guide v1.4 §5.9 | System/maximum level approved; six exact price/output rows absent from old tables; must be supplied |
| Equipment Shop | Content Registry and Master Guide v1.4 §5.13 | Placement approved; contents and prices need owner review. Totems removed from this shop |
| Egg Shop — six approved egg names | Content Registry; Master Guide v1.4 §8.7 | Shop/name mapping approved; egg contents, visual designs, currency and prices OPEN |
| Hidden biome totems | This file §5; Master Guide v1.4 §5.12 | Hidden placement/purchase concept approved; prices and higher cooldowns OPEN |
| Robux coin packs | This file §6; Master Guide v1.4 §6.1/§6.4 | Five price points requested; payout table PROPOSED and not final |
| Paid speed products | Master Guide v1.4 §6.2 | Existing rules need reconciliation with new permanent speed progression |

The four shop building placements are approved. Their interfaces/windows are not approved. The server purchase-processing capability is approved, but only explicitly approved catalogs/prices may be implemented.

## 8. Number safety

Coins remain server-owned and subject to the existing balance cap unless a later owner decision changes it. Large values require safe arithmetic and clear short notation. Dynamic pack grants must use a server-computed passive-income snapshot at the time of grant, with appropriate validation and receipt idempotency.

## 9. Open numerical dependencies

Do not implement or tune these from stale data:
1. Full six-tier tree spawn/HP/income table.
2. Full six-tier pet rarity/odds/benefit table (owner content not yet supplied).
3. Complete mutation-by-rarity multiplier matrix.
4. Final six-level hauling cost/output table and movement/carry formula.
5. Totem prices and per-biome cooldown schedule.
6. Coin-pack payout formula and amounts.
7. Colossal shared-reward and contribution-bonus numbers.
8. Global leaderboard metric formulas and update cadence.



## 10. Economy Engineering work order — calculation-first (owner priority 2026-12-25)

The owner has set a new near-term work-order priority: complete the mathematical economy foundation **before implementing the remaining gameplay systems**. This is a calculation, documentation and simulation assignment; it does not change the active design authority or the phase feature definitions.

See [[03 Development/02 Phase 1 - Core Vertical Slice/07 Economy Engineering/Economy Engineering Foundation|Economy Engineering Foundation]] for scope, deliverables and acceptance criteria.

Rules for this work:
- Treat this file and Master Guide v1.4 as source material; do not silently replace OPEN or PROPOSED entries with guessed values.
- Derive technical formulas and conversions where the approved design gives enough information. Surface genuine game-design choices for the owner.
- Record formulas, source references, units, worked examples, bounds, interactions, rounding, assumptions and simulation evidence.
- Use documentation and isolated calculations only. No Roblox scripts, Config edits, gameplay services, UI, asset changes, Rustudio place changes, publishing, product IDs, purchases or production data operations are authorized.
- The Master Guide's 8-hour base offline cap plus approved totem extensions is distinct from the proposed 9-hour coin-pack income basis. Do not conflate them.
- Economy calculations must receive independent mathematical review before a separate implementation task is proposed.

This work order is a preparation gate. A completed formula or simulation is not a gameplay implementation or proof of live behavior.
