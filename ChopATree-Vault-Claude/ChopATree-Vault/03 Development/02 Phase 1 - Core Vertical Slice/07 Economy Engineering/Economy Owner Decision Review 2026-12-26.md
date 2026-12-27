---
title: Economy Owner Decision Review 2026-12-26
tags: [economy, decisions, review, progression]
created: 2026-12-26
status: CLOSED 2026-12-26; historical review superseded by owner Decisions D60-D62 on 2026-12-27
authority: Master Guide v1.4; Decisions D43-D62; owner delegation 2026-12-26; Economy Engineering Foundation
---

# Economy Owner Decision Review — 2026-12-26

> [!warning] Historical decision brief — current authority is D60-D62 (2026-12-27)
> This review's recommendation text below is preserved as historical reasoning. Its D43/D45-D58 questions were closed by the dated decisions recorded in Master Guide v1.4 and Decisions. D60 fixes Legendary stump lifetime to 30 seconds at every biome tier; D61 makes the Colossal specimen a contestable world object dropped 1–2 meters in front of the highest-damage eligible connected contributor; D62 establishes independent per-biome slot vacancy timers and seven-outcome weighted pools. Exact per-biome delays and probabilities remain OPEN. This report is not the active spec or implementation work order. Economy Engineering remains NOT ACCEPTED / PAUSED until a separately directed model-sync/acceptance task.

> [!important] Status
> This review began as a decision brief. On 2026-12-26 the owner explicitly approved the 10% D43 contribution threshold and delegated the remaining recommendations in this review to ChatGPT. The review is CLOSED: its 2026-12-26 decisions are recorded in Master Guide v1.4 and Decisions D43-D58; later owner decisions D60-D62 were separately recorded on 2026-12-27. The original recommendation paragraphs below are retained as historical reasoning, not active OPEN decisions. The Economy Engineering Foundation remains NOT ACCEPTED pending current-model CI and independent review. No Roblox implementation, Config changes, product IDs, purchases, production-data operations or publishing are authorized by this document.

## 1. Why this review exists

The corrected economy model integrated into `main` under PR #88 was the starting point for this review. The current PR #90 branch synchronizes the calculation model to the decisions finalized on 2026-12-26; its CI status is tracked separately and must not be confused with the older successful PR #88 run.

The purpose here is to make each blocker understandable, show its effect on players, and recommend a safe default where the evidence is sufficient.

## 2. Current verified engineering state

- PR #86, #87 and #88 are merged.
- PR #88 merge commit: `900f827631aca81148f53edce6f70fdd3729dc5e`.
- The corrected branch-filter push run [#51900396261](https://github.com/arima-ki/Chop-A-Tree/actions/runs/51900396261) completed successfully on the exact PR #88 head.
- That workflow completed Python compilation, all 52 model integrity checks, all 50 repository unit tests, and the 200-seed candidate progression report.
- The results are model/code verification only. No Roblox Studio, LIVE gameplay, DataStore, purchase, or player-behavior test was performed.
- Economy Engineering remains **NOT ACCEPTED** until the remaining source/decision gaps are resolved and the owner reviews the complete foundation.

## 3. Decision register

### D43 — Chopping participation and stump winner

**Already decided**
- S3 is under owner review.
- A contributor must reach a threshold of the tree's health/damage.
- A contributor who disconnects before reward resolution is excluded from that tree's reward and participation credit.

**Still needs an owner rule**
1. Exact contribution threshold.
2. Who receives the single physical stump when several players contribute.
3. How an exact tie is resolved.
4. Any remaining participation/eligibility details before S3 implementation.

**Recommendation for discussion**
- Track only damage the server actually applied, capped at the tree's remaining HP. Do not count client-reported damage or overkill.
- Consider a **10% of maximum tree HP** contributor threshold. With the approved HP/damage progression, a same-tier axe swing deals 20% of that tier's tree HP; on a Tier 6 tree, a one-tier-lower axe deals about 6.67%, so two accepted swings reach the proposed 10% threshold. This is inclusive enough for a six-player server while filtering extremely small contributions.
- Award the one physical stump to the eligible connected player with the highest applied damage. The tie rule remains an owner choice; do not silently use last-hit or random selection.
- A disconnected contributor's already-applied damage should remain part of the tree's HP history, but that player receives no reward or participation credit, consistent with D43.

**Why this matters:** This decides whether chopping feels cooperative, competitive, or dominated by the final hit. The threshold also affects how many players can qualify.

**Status:** FINALIZED 2026-12-26 — see Master Guide v1.4 S3 and Decisions D43.

### D45 — Hidden biome totem ownership and coverage

**Already decided**
- Totems are hidden in their corresponding biomes and purchased with coins at their discovered locations.
- Tier 1 starts with a two-hour purchase cooldown; higher tiers have better totems, higher prices and longer cooldowns.
- Totems provide income bonuses; the top two also extend offline credit. Size luck and mutation chance remain removed.

**Still needs an owner rule**
- Is a purchase personal to the player or shared/world-owned?
- How many copies can one player own or have active?
- Can multiple same-tier totems affect the same tree, and do their bonuses stack?
- Exact hidden locations and the final coverage rule.

**Candidate assumptions found in Economy Values**
- Up to two copies of each totem per player.
- Each totem affects same-tier trees within its radius.
- Overlapping same-tier totems count once, not twice.
- The payback calculations assume up to six covered trees of the matching tier.

These are not all established by D45. The six-tree coverage assumption must also be checked against the actual placed map and radius; it is not proven by the Python model.

**Recommendation for discussion**
- Prefer per-player cooldown and ownership so one player's purchase cannot permanently block every other player from the same biome totem.
- Keep same-tier overlap non-stacking unless there is a strong reason to make placement optimization a major gameplay system.
- Do not finalize the two-copy cap or six-tree coverage until the real map geometry and player plot capacity are checked.

**Status:** LOGICAL RULES FINALIZED 2026-12-26 — see Master Guide §5.12 and Decisions D45. Actual map radii/coverage remain UNVERIFIED.

### D46 — Tree Index denominator and milestone rewards

**Already decided**
- Tree Index tracks species and mutation discoveries.
- First-discovery timestamps persist.
- Collection completion rewards and 25%, 50%, 75% and 100% milestones are part of the design.

**Still needs an owner rule**
- What counts as one completion entry: each species, each mutation type, or each species/mutation combination?
- Are species and mutations one combined percentage or separate completion tracks?
- What happens to the denominator when new content is added later?
- Exact reward contents and amounts.

**Recommendation for discussion**
- Use a clearly listed launch collection with a versioned denominator. New content should not silently erase previously earned milestone rewards or make a player's displayed percentage unexpectedly fall.
- Prefer counting species and mutation discoveries as distinct catalog entries, rather than every possible species × mutation combination, unless the owner deliberately wants the much larger completion target.
- Keep reward claims once-only and server-authoritative.

**Status:** FINALIZED 2026-12-26 — see Tree Index specification, Master Guide S16 and Decisions D46. Launch catalog count must still be snapshotted.

### D47 — Global leaderboard definitions

**Already decided**
- Four global boards: highest speed, most stumps carried, most stumps stolen, and highest total passive income (coins per second).
- No server challenges for now.
- These are global boards, not weekly/seasonal rankings.

**Still needs an owner rule**
- Whether speed means permanent progression speed or temporary effective speed including paid boosts.
- Whether carried means picked up, or successfully delivered to the lobby.
- Whether stolen means a bat-hit pickup or a stump successfully stolen and delivered.
- Whether passive income is the current live rate or the highest rate ever recorded.
- Tie rules, update cadence, retention and global persistence behavior.

**Recommendation for discussion**
- Speed: rank permanent progression speed only; exclude temporary boosts so the board measures lasting progress.
- Carried: count each unique stump successfully delivered to the player's inventory/lobby, not every pickup/drop.
- Stolen: count a theft only after the thief successfully delivers that stump; a hit or temporary pickup alone should not count.
- Passive income: rank the player's current server-calculated total coins/second from planted trees.
- Use server-owned records and a global OrderedDataStore design; update on meaningful changes with throttling, not every frame. Define ties as equal rank unless the owner wants a deterministic secondary order.

**Status:** FINALIZED 2026-12-26 — see Master Guide S17 and Decisions D47. OrderedDataStore budget and real cross-server behavior remain untested.

### D48 — Colossal Tree Event rewards

**Already decided**
- Colossal is a separate event classification.
- Event content and presentation are approved.
- Event rewards are shared among participants, with individual contribution bonuses.
- Repeated completions can reward players again.

**Still needs an owner rule**
- Exact eligibility threshold.
- Exact shared reward pool and contribution bonus curve.
- Whether the physical stump/specimen and Celestial mutation go to every eligible participant or only one winner.
- How D43 contributor eligibility interacts with Colossal eligibility.

**Recommendation for discussion**
- Make the coin reward shared among all eligible contributors, then add a capped contribution bonus based on valid server-recorded damage.
- Treat the physical stump as a single physical object: award it to the highest eligible contributor, while all eligible participants receive the shared coin reward and event participation credit. This best preserves the physical carry-and-secure loop without cloning the same physical stump into many inventories.
- Keep the Celestial mutation attached to the single physical specimen unless the owner explicitly wants every participant to receive a separate specimen.
- Reuse D43's contributor rules where possible instead of creating a second unrelated eligibility system.

**Status:** FINALIZED 2026-12-26 — see Master Guide S18/§5.13 and Decisions D48.

### D49 — Mutation stacking and rarity matrix

**Already decided**
- A tree can have multiple mutations.
- Each mutation multiplies base income.
- Different mutations stack multiplicatively, not additively.
- Values differ by tree rarity.

**Missing source data**
- The complete rarity-by-mutation matrix is absent from Master Guide v1.4.
- Economy Values contains a candidate table for Windborne, Gilded, Stormbark, Crimson and Notorious, but no Celestial row.
- Economy Values also says the owner's own per-rarity list, if available, replaces the candidate table.

**Recommendation for discussion**
- Do not copy a single multiplier across all rarities.
- Keep each distinct mutation type multiplicative as approved.
- For duplicate copies of the same mutation type on one tree, the simplest safe default is one instance per type (duplicates do not multiply again). This is not explicitly settled by D49 and needs owner confirmation.
- Before any Config work, reconcile the candidate matrix against the owner's source list and add the missing Celestial row.

**Status:** FINALIZED 2026-12-26 — see Master Guide §5.7 and Decisions D49. The full combined income modifier cap remains ×40.

### D50 — Axe prices and ownership

**Already decided**
- All six axe prices are final and coin-only.
- No mandatory sequential purchase gate or extra unlock requirement.
- Buying an axe equips it; previously owned axes can be re-equipped without paying again.

**Remaining work**
- Engineering must inspect the actual profile schema before implementing owned/equipped axe persistence.

**Status:** APPROVED — no new design decision requested here.

### D51 — Integrated permanent speed and hauling

**Already decided**
- One integrated permanent progression, maximum six upgrade levels.
- Haul interval is fixed at exactly one second.
- Upgrades affect normal movement, progression/haul output and carrying movement.
- Carry slow-down remains active.
- Old separate Run Multiplier and five-station/eight-level progression are superseded.

**Final delegated table recorded in Master Guide §5.9**
| Level | Price | Points per 1-second haul | WalkSpeed before points |
|---:|---:|---:|---:|
| 0 | Free | 1 | 16 |
| 1 | 36M | 2 | 17 |
| 2 | 200M | 5 | 18 |
| 3 | 900M | 12 | 19 |
| 4 | 4B | 30 | 20 |
| 5 | 18B | 80 | 21 |
| 6 | 90B | 240 | 22 |

The table is now the final delegated six-level table in Master Guide §5.9. Its total price is 113.136B coins. The permanent WalkSpeed curve, 4%-per-stump-tier carrying slowdown and paid-Speed-to-haul-points interaction are also finalized there.

**Still needs an owner rule**
- Exact interaction between temporary paid Speed products and permanent levels.
- Exact carrying-speed slow-down formula.
- Confirmation that the candidate six-level table is the owner's final source.

**Recommendation for discussion**
- Keep the one-second haul interval fixed.
- Keep permanent progression separate from temporary product time in the leaderboard.
- Do not restore the old five-tier/eight-level system or old carry formula.
- Resolve the paid Speed effect before creating product grants or purchase UI.

**Status:** FINALIZED 2026-12-26 — see Master Guide §§5.9 and 6.2 and Decisions D51. Runtime product behavior remains unimplemented and untested.

### D52 — Coin-pack income formula

**Already decided**
- Five price points: 50, 100, 300, 500 and 1,000 Robux.
- Payouts scale from the player's current total passive income.
- A nine-hour income basis was requested.

**Conflicting interpretations**
- Master Guide §6.1 proposes 50 Robux = 9 hours. That makes 1,000 Robux = 180 hours.
- The earlier Economy Values candidate uses 300 Robux = 9 hours. That makes 1,000 Robux = 30 hours.
- The owner's example payouts (200,000 at 100 Robux; 600,000 at 300; 3,000,000 at 1,000) do not match either schedule at 322,000 coins/second. They represent only about 0.62, 1.86 and 9.32 seconds of that income.

At 322,000 coins/second:
- 9 hours = 10,432,800,000 coins.
- 1,000 Robux at the 50-Robux/9-hour schedule = 208,656,000,000 coins.
- 1,000 Robux at the 300-Robux/9-hour schedule = 34,776,000,000 coins.

**Recommendation for discussion**
- Keep the five price points and server-calculated income snapshot.
- Do not add an unapproved minimum grant floor.
- Select one nine-hour anchor explicitly before setting product amounts.
- Define what happens if the grant would exceed the 9-quadrillion balance cap. Never silently clip a paid grant; the receipt path must preserve the full entitlement safely and idempotently.
- Do not create product IDs, UI or live grants until the formula, rounding and cap/remainder rule are approved.

**Status:** FINALIZED 2026-12-26 — 300 Robux is the nine-hour anchor; formula/minimum and PurchaseId-keyed paid remainder are in Master Guide §6.1 and Decisions D52. No product IDs or purchase activation are authorized.

## 4. Historical recommended order (superseded on 2026-12-26)

1. D43 — contributor threshold and stump winner; this affects the core chopping loop.
2. D45 — totem ownership/cap/coverage; this affects income multipliers and payback calculations.
3. D46 — Index denominator and rewards; this affects progression simulation.
4. D48 — Colossal eligibility and physical reward ownership; depends partly on D43.
5. D47 — leaderboard definitions and global measurement.
6. D49 — confirm the owner matrix and duplicate-type rule.
7. D51 — reconcile the six-level source table, carrying formula and temporary Speed interaction.
8. D52 — resolve the coin-pack anchor and cap behavior.

D50 is already approved. D44 is an audio production decision, not an economy blocker.

## 5. Implementation gate

No Roblox gameplay implementation is authorized by this review. All decision items in this review are now recorded, but the Economy Engineering Foundation remains **NOT ACCEPTED** until the updated model and tests pass current CI and receive independent review. Any Roblox Luau/Config implementation still requires a separate authorized task and must follow the project safety gates.

No Roblox scripts, Config, Rustudio place, DataStore, player profile, product ID, purchase, Robux setting, asset or published version was changed while preparing this brief.


## 6. Owner delegation closeout — 2026-12-26

The owner explicitly approved the recommended **10% of maximum tree HP** ordinary-tree contribution threshold and then delegated the remaining recommendations in this review to ChatGPT. The decisions below are now recorded in Master Guide v1.4 and Decisions:

| Decision | Final outcome |
|---|---|
| D43 | 10% maximum-HP contribution from server-applied damage; single initial stump to highest eligible connected contributor; deterministic first-threshold sequence tie-break. |
| D45 | Personal permanent totem ownership, maximum two copies per biome totem, personal cooldown, six-tree maximum coverage subject to spatial verification, no same-tier stacking; final prices, bonuses and cooldowns. |
| D46 | Species and mutation types count as distinct combined Index entries; launch denominator frozen/versioned; 30/60/120/240 income-minute rewards. |
| D47 | Four permanent global boards with finalized metrics, equal-score rank, server-owned persistence design and throttled current-income updates. |
| D48 | 10% event-HP eligibility; 10 shared income-minutes plus up to 20 contribution minutes; one physical Celestial specimen to the top eligible contributor. |
| D49 | Full rarity-specific mutation matrix; unique mutation types stack multiplicatively; duplicate types count once; complete income modifier product capped at ×40. |
| D50 | Already owner-approved; no change made. |
| D51 | Final six-level price/output/movement table, carry slowdown formula and paid Speed interaction. |
| D52 | 300 Robux = 9 income-hours; 600 coins/Robux minimum; server receipt-time income snapshot; PurchaseId-keyed pending paid remainder above cap. |
| D56 | Ordinary-tree chop gate and planted-tree income-tier cap based on highest owned axe. |
| D57 | Counted theft requires bat-hit transfer plus successful lobby delivery; each unordered player pair counts at most once per rolling 30 minutes for Notorious/leaderboard progression; physical theft remains possible. |
| D58 | Final ordinary-tree rarity spawn/HP/income values and base/Luck ×2 size probabilities. Pet odds and benefits remain owner-led OPEN content. |

### Remaining non-decision dependencies

- Pet and egg contents, hatch/acquisition odds and pet benefit values remain owner-led OPEN production.
- Legendary and Mythical ordinary tree species names remain OPEN.
- Tier 1–3 Legendary stump lifetime and whether an expired source slot can be replaced remain OPEN because the historical owner instructions conflict.
- Totem world positions, actual radius dimensions and actual matching-tier tree coverage remain UNVERIFIED pending repaired-map spatial inspection in Rustudio.
- The exact launch Tree Index catalog count must be snapshotted from the approved Content Registry before implementation.
- Model CI for this finalized decision set and independent model review remain pending. Old PR #88 CI evidence predates these decisions.

### Scope boundary

This closeout authorizes repository documentation and calculation-model work only. It does not authorize Roblox Luau/Config changes, production player-data/profile changes, live product IDs or purchase configuration, actual purchase grants, live economy changes, publishing or Robux spending. No Roblox Studio, multiplayer, DataStore, cross-server leaderboard, purchase or LIVE test is claimed.
