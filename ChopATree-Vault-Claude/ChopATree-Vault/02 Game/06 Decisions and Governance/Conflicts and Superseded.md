---
title: Conflicts and Superseded
tags:
  - game
  - decisions
  - governance
  - reconciliation
created: 2026-12-12
updated: 2026-12-29
authority: Steal a Stump Master Guide v1.5 and Decisions D39-D79
---

# Conflicts and Superseded

> [!important] Active authority
> [[02 Game/00 Overview/Nugget Concept Master Guide|Steal a Stump Master Guide v1.5]] is the sole active Master Guide. [[Decisions]] records owner-approved changes. Supporting notes must match these records. Retired guide versions and the v0.3 PDF are not active design inputs.

## 1. Rules for resolving conflicts

1. Latest explicit owner instruction/decision governs design.
2. Master Guide v1.4 is the sole consolidated design authority.
3. Decisions records the dated owner decision history and supersessions.
4. Focused supporting notes provide detail but cannot create a conflicting rule.
5. Code/runtime evidence establishes implementation state, not design intent.
6. Phase Tracker, Dev Log and evidence records establish verification status, not approval.

Do not silently fill missing prices, odds, thresholds, formulas or behavior. Preserve unresolved items as OPEN and ask the owner before implementation where the issue changes player-visible behavior or economy.

## 2. Retired guide versions

- The separate **Historical Master Guide v1.0 Snapshot.md** is removed from the current repository workflow by owner decision D55.
- The current Master Guide file is now v1.4 and replaces the previous working version.
- Older versions may remain visible in Git commit history for provenance. Repository history has not been rewritten.
- The old v0.3 concept PDF and earlier source tabs are not current design authority.
- Do not recreate or re-import old guide snapshots into the active vault.

## 3. Previously resolved conflicts

The earlier CR1–CR19 entries were resolved under prior owner decisions D1–D38. They remain historical audit context only. Where a previous resolution conflicts with D39–D65, the latest dated owner decision governs.

Important new supersessions:
- D21's old egg/pet deferral is superseded in part by D40: Egg Shop/name mapping approved; egg and pet content remain OPEN owner-led production.
- Earlier carrier-only bat targeting is superseded by D42.
- Earlier stump lifetime groupings are superseded by D41; D60 fixes Legendary at 30 seconds at every biome tier, and D62 separately defines the tree-slot vacancy/replacement clock.
- Old Equipment Shop totem stock/prices are superseded by D45.
- Earlier ranking/challenge package is superseded by D47.
- Earlier Colossal event reward split is superseded by D48; D61 clarifies the physical specimen drop position and contestable ownership.
- Earlier one-mutation/additive income approach is superseded by D49.
- Earlier five station tiers/eight Run Multiplier levels are superseded by D51.
- Earlier two coin packs and 2-hour/9-hour small/large package logic are superseded by D52's five price points, final payout formula and 9-hour income basis.
- D58's former uniform global ordinary-tree spawn shares were replaced by D62's per-biome model; D63 finalized the six ordinary-rarity rows and the 15-second delay. D64 superseded the interim server-local/Seraph-only Colossal interpretation with one globally synchronized UTC-hour roll and six biome-native variants. Colossal is not an ordinary spawn-table outcome.
- Previous separate AI role split is revised by D54; one active writer and one Studio editor still apply.

## 4. Resolved conflicts and current open dependencies — 2026-12-27

The IDs below are retained for traceability. **RESOLVED** means the design rule is settled; implementation, map fit, tests or account access may still be unverified. **OPEN** means the design or required numeric input is genuinely absent. **DRAFT** means a proposal only. D77 supersedes the former planting-time size roll and bottom-to-top layered-slice growth direction; D79 changes the plantable-item identity to Branch without changing D77 behavior.

| ID | Topic | Current status | Current disposition / remaining work |
|---|---|---|---|
| C20 | Legendary stump lifetime | RESOLVED by D60 | Legendary is 30 seconds at every biome tier. This overrides the old Tier 4+ Valuable 20-second classification for Legendary only. |
| C21 | Expired stump and source-tree slot | RESOLVED by D62 | The source tree is never restored. The same spawn slot starts its independent vacancy timer at chop and later receives a different tree/event outcome. Stump handling does not control the slot. |
| C22 | Historical source-tree respawn wording | RESOLVED by D62 | Replacement is a new tree instance in the same slot; the original chopped tree is not restored. |
| C23 | Ordinary tree-slot timing and rarity probabilities | RESOLVED by D63 | Fixed 15-second timer in every biome; six ordinary outcomes with finalized per-biome percentages and a normalized weighted-roll formula in Master Guide §5.6 / Field 03. Config integration, safe spawn markers and supplied templates remain engineering dependencies. |
| C24 | Rarity-specific mutation multipliers | RESOLVED by D49 | The complete matrix is in Master Guide §5.7 and Field 03. Config/model integration and regression tests remain engineering work. |
| C25 | Permanent hauling/speed schedule | RESOLVED by D51 | Seven rows (levels 0–6), fixed one-second haul, total 113.136B, WalkSpeed curve, carry slowdown and paid Speed interaction are defined in Master Guide §5.9/§6.2 and Field 06. Code/runtime use remains unverified. |
| C26 | Totem prices and cooldowns | RESOLVED by D45 | All six price, income, cooldown and offline-extension values are in Master Guide §5.12 and Field 08. Exact map positions/radii and actual six-tree coverage remain UNVERIFIED. |
| C27 | Physical Robux catalog placement | OPEN | Four physical shop placements are approved; the separate Robux catalog's in-world placement/presentation is not decided. Do not assume a fifth shop building. |
| C28 | Unapproved shop stock and interfaces | OPEN / NOT APPROVED | Shop UI is not approved. Contents and prices remain owner-approved only where explicitly final in the Master Guide/Economy. |
| C29 | Global leaderboard metrics | RESOLVED by D47 | Permanent WalkSpeed, unique stump deliveries, qualifying completed theft deliveries and current planted-tree income/second are defined. Live OrderedDataStore behavior still requires testing. |
| C30 | Colossal reward split and physical specimen | RESOLVED by D48 and D61 | Coin rewards go to every eligible connected contributor; one physical Celestial specimen is dropped 1–2m in front of the highest-damage eligible connected contributor and remains contestable. No automatic inventory award. |
| C31 | Ordinary tree contribution threshold and initial stump award | RESOLVED by D43 | 10% maximum tree HP in server-applied damage; highest eligible connected contributor; deterministic threshold-crossing tie-break. |
| C32 | GitHub/Rustudio permissions | OPEN operational verification | Project role documentation does not grant account permissions. Verify actual connectors/session access before claiming. |
| C33 | Chop echo sound design | DRAFT | Local-only routing is approved; final trigger/sound characteristics and asset remain unapproved. |
| C34 | Egg/pet acquisition and paid-random boundary | OPEN owner-led production | Egg names/shop are approved; contents, species, abilities, currency, prices, odds, acquisition and equip capacity are not. Any randomized purchase path needs explicit approval and current policy review. |
| C35 | Paid Speed vs permanent speed progression | RESOLVED by D51 | Paid multipliers affect Speed Points per completed one-second haul only. No direct movement, carry, income or combat boost. Product IDs/activation remain gated. |
| C36 | Tree Index discovery/denominator | RESOLVED by D46 | Species and mutation types are separate entries; launch denominator frozen/versioned; milestone rewards are defined. Profile schema/migration and runtime verification remain engineering tasks. |
| C37 | Totem ownership/cap/stacking | RESOLVED logically by D45 | Per-player permanent ownership, max two copies/type, personal cooldown, max six matching-tier trees per copy, same-tier overlap counts once. Spatial coverage remains UNVERIFIED pending map inspection. |
| C38 | Global leaderboard scoring and update policy | RESOLVED by D47 | Metrics, tie rank, server-owned OrderedDataStores and income write throttle are defined. API budget, cross-server behavior and runtime tests remain. |
| C39 | Mutation matrix and stacking | RESOLVED by D49 | Matrix and ×40 full-product cap are defined; distinct mutation types multiply, duplicate copies count once; Celestial is Colossal-only. |
| C40 | Coin-pack formula and cap overflow | RESOLVED by D52 | 300 Robux = 9 income-hours; each 100 Robux = 3 hours; 600 coins/Robux floor; receipt-time income snapshot; PurchaseId-keyed pending remainder. Product IDs, purchases and live grants remain unauthorized. |
| C41 | Ordinary rarity/size data | PARTLY SUPERSEDED by D63 | D58 HP/income multipliers and base/Luck ×2 size probabilities remain. Its former tree-spawn distribution is now used only as the Tier 1 calibration vector for D63's per-biome tables. Pet probabilities/benefits remain OPEN. |
| C42 | Colossal and randomized spawn spatial clearance | PARTLY RESOLVED by D64 | Six fixed Colossal event anchors and 30–40% target footprints are defined, and ordinary tree candidates are randomized across each biome using model-footprint filtering. Still OPEN: actual map regions, candidate-marker density, supplied model dimensions, gate clearance and stump/tree clearance. Do not enable either scheduler until the repaired map and modeler assets are inspected. |
| C43 | Weather size-luck distributions | OPEN numerical data | Base and Luck ×2 distributions are present. The ×1.5, ×4 and ×7 distributions need approved, complete size probability tables before those odds are displayed. |
| C44 | Ordinary tree species names and content | RESOLVED by D78 | Common/Uncommon/Rare names remain as recorded. D68 approved five ordinary Secret names; D78 approves all six Legendary names, all six Mythical names and Autumn Grove Secret The Last Ember, completing the roster. D78 also approves high-level concept identity directions for these 13 species. Final geometry, palettes, materials, effects, models and visual assets remain owner/modeler production under D38 and are not created or verified by this decision. Tree of Life remains the Heaven's Garden Colossal variant. |
| C45 | Tree of Life ordinary Secret vs Colossal identity | RESOLVED by D64 and D68 | Tree of Life remains the Heaven's Garden Colossal variant; Icarus' Promise is the ordinary Heaven's Garden Secret. Keep event content and the ordinary Secret roster separate. |
| C46 | Colossal global hourly schedule | RESOLVED by D64 | One 5% chance is evaluated at each exact UTC hour boundary. All servers derive the same result, variant and global event ID from the same UTC hour key and server-only deterministic selection. Each server hosts a local battle instance; there is no shared cross-server health pool. Client local timezones do not control the roll. |
| C47 | Colossal event expiration/recovery | OPEN event lifecycle | No event end/abandonment timeout or next-hour cleanup rule is approved. Define what happens to an unfinished local battle when a new UTC hour begins, how empty servers recover and whether the local event is despawned. Do not enable the recurring scheduler until this rule is approved. |
| C48 | Colossal event health and intended duration | OPEN gameplay/balance contract | D64 defines the synchronized event schedule, six variants and their income/footprint values, but no final Colossal HP formula or fight-duration guarantee is approved. Keep event HP/combat tuning out of the current implementation contract until separately reviewed. Do not derive HP from the income multiplier or ordinary-tree HP. |
| C49 | Lobby Stump Floor-Drop (Reciprocal Exchange) | RESOLVED by D66 (concept approved) | After S6 automatically stores a delivered stump, its owner may public-drop that stored stump as one claimable lobby object. Another eligible player may claim the same specimen. Players may repeat separate one-stump drops and claims to reciprocate; the game does not match separate drops, guarantee a return stump, reserve an object for a named recipient or provide an offer/market interface. C52 tracks the remaining lifecycle and UX details. |
| C50 | First planted tree size bonus | OPEN proposal | The owner is considering making the first planted tree roll Large or Gigantic ("BIG/HUGE") to create an early reward moment. No guaranteed size, boosted odds, mapping of BIG/HUGE to the approved size names, or one-time grant is approved. Keep the existing size table active until a precise, truthful, economy-simulated rule is approved. |
| C51 | First-session target availability and timing | OPEN implementation dependency under D65 | The onboarding route is approved, but the first eligible Tier 1 tree must be available to a new player without cloning a specimen or granting a free bypass. Exact first-target allocation/protection, safe shared-tree behavior, route length and full-loop timing must be specified and measured on the repaired map/mobile device. |
| C52 | Lobby floor-drop implementation details | OPEN implementation specification under D66 | Define the safe lobby drop region, whether the dropper can reclaim an unclaimed specimen, claim eligibility/range and first-claim behavior, inventory-full response, drop lifetime/cleanup, disconnect/rejoin recovery, user warning/confirmation and mobile interaction. Preserve one unique specimen ID and server-authoritative atomic removal/create/claim; do not create duplicate stumps or automatically match a dropped stump with a return item. No code or live behavior is authorized until this specification is completed and reviewed. |
| C53 | Colossal clearing depth | OPEN layout check | At the D64 footprint targets a round footprint nearly fills the depth of a biome. Map Brief v1.8 §4: blockout shows the fit; owner picks oval clearing, deeper biome or larger map. |
| C54 | Pre-planted Branch and watering-triggered growth lifecycle | RESOLVED core flow by D77 | A placed branch waits in Pre-planted Branch; mutation acquisition is allowed only in this state; watering locks mutations/current size luck, rolls size once and immediately starts growth. The former bottom-to-top layered-slice system is rejected; no top-to-bottom system is approved. Implementation remains unverified. |
| C55 | Watering Pot use lifecycle | RESOLVED by D77 | Exactly one permanent reusable Watering Pot per player is ensured immediately on join. It is non-purchasable, non-upgradeable, non-consumable, non-refillable, unlimited-capacity and has no gameplay cooldown. Equip it and tap/click any eligible Pre-planted Branch in the player's plot. It can water multiple branches one at a time. Physical tool/model and water VFX remain owner/modeler assets; server entitlement and remote implementation remain unverified. |
| C56 | Elapsed-time Branch Luck formula | RESOLVED by D77 | Branch Luck starts ×1.10. Let A = cumulative connected online minutes with profile loaded while Pre-planted (online idle time counts); O = cumulative disconnected minutes, capped at 480 per specimen. T = min(540, A + 0.30×min(O,480)). L_branch: 0–20 min = 1.10+0.015T; 20–60 min = 1.40+0.0125(T−20); 60–540 min = 1.90+(2.30/480)(T−60); cap ×4.20. Offline credit is 30%, at most 8 cumulative hours per specimen. It accumulates across sessions without decay/reset. Size luck uses the highest applicable source only. Display precision 2 decimals; server uses full precision. Profile persistence, save cadence, crash/rejoin accounting and runtime verification remain technical work. |
| C57 | Colossal lifecycle and Icarus' Promise example | PARTLY RESOLVED by D77 | Colossal specimens are confirmed to use the same Pre-planted Branch, Branch Luck, mutation window, Watering Pot and watering-time size roll. D77 supersedes D64's locked-Gigantic size/fixed final Colossal factors while retaining event base multipliers and Celestial ×2.50. Active D68 identity remains: Icarus' Promise is the ordinary Heaven's Garden Secret; Tree of Life is the Heaven's Garden Colossal. Do not reclassify Icarus' Promise based on the illustrative owner example. “Gold” is not a newly approved mutation name; the current mutation is Gilded unless clarified. Additional Colossal mutation-income values and payout simulation remain OPEN under C61. |
| C58 | Size announcement labels and silhouette-roll growth presentation | RESOLVED / OWNER-APPROVED under D77 (2026-12-29) | Approved presentation: 2.0-second water pour → 2.4-second decelerating reel cycling the four size silhouettes → stop on the single server-saved result and show label → enter Growing/start passive income → 1.2-second full-tree reveal. Labels: Small “2× BIG!”, Medium “4× BIG!”, Large “7× HUGE!”, Gigantic “10× GIGANTIC!”. Labels/timings are presentation only; actual multipliers/odds remain unchanged. Reel is not another RNG roll. Low-motion fallback fades to the same result; missing assets do not block growth/income. Modelers supply assets; engineering connects them. Mobile timing/performance validation remains unverified. |
| C59 | Pre-planted Branch removal | RESOLVED / OWNER-APPROVED under D77 (2026-12-29) | Shovel may permanently destroy a PrePlanted Branch or Growing tree. No branch, stump, coins, refund, rollback or restoration. Removed specimen frees plot capacity; Tree Index history persists; specimen ID is never reused. Watering is locked against shovel removal. WaterBranch and shovel requests race by first durable state transition: committed shovel first rejects WaterBranch; committed Watering first rejects shovel. Server saves removal through the existing profile writer before success acknowledgement. Failure/ambiguous save is not acknowledged; retry is idempotent. No production player data or migration implied. |
| C60 | Branch Luck connected-time accounting, profile saving and crash recovery | OWNER-APPROVED / READY TO IMPLEMENT under D77 (2026-12-29); code/schema unverified | Logical per-specimen saved state: Stage; OnlineSeconds; actual OfflineSecondsCredited capped at 28,800; LastCheckpointAtUnix; during Watering AcceptedAtUnix, LockedLuckValue, LockedLuckSource, RolledSize; GrowingStartedAtUnix. A Ready/session-locked profile accrues online time; idle counts and each PrePlanted Branch accrues independently. Clean leave flushes/checkpoints online time. Rejoin credits elapsed time since the last successful checkpoint as offline, at 30% formula rate and within remaining 8-hour allowance. Unknown uncheckpointed crash gap is conservatively offline. No client clock/time/luck. Use existing single session-locked profile writer only; staggered dirty-gated autosave, existing save-soon on Watering/result/Growing/shovel transitions, leave release and parallel BindToClose. No per-second writes/new DataStore. Watering mutation lock + one roll must be durably saved before presentation/ack; recovery goes straight to Growing from stored result, no reroll/reel replay. Shovel removal is acknowledged only after durable save; ambiguous writes retry same operation idempotently and cannot resurrect destruction. Inspect actual schema/inventory service before code, map logical fields to physical schema and add an additive versioned migration only if required. Isolated tests only; implementation/runtime remain unverified. |
| C61 | Colossal income and mutation balance after watering-time size roll | OPEN balance gate under D77 | D77 removes locked Gigantic size and the old fixed final factors ×37.5/×40.625/×43.75/×46.875/×50/×53.125. Colossal base-income multipliers and Celestial ×2.50 remain; size uses the D77 size table and Branch Luck. The expected factor before additional mutations ranges from ×8.814 to ×15.047 for Tree of Life depending on Branch Luck. Ordinary Common-to-Secret mutation multipliers do not define Colossal mutation-income values. Build a separate simulation for all six Colossal variants, Branch Luck values, size results and each eligible Colossal mutation before any new Colossal mutation-income value or compensating base-rate change is approved. Do not reuse the old locked-Gigantic payout assumptions. |
| C62 | Plantable-item identity and conversion model | RESOLVED by D79 | The current plantable item is Branch, a prepared viable branch cutting representing the same unique specimen carried home as a stump. The Branch Converter preserves the existing one-to-one, 3-second background conversion and all D77 behavior. Model/asset delivery is owner/modeler work. Current v80 implementation remains pre-D79 and requires exact-source inspection plus isolated, versioned profile migration before runtime adoption. |

## 5. Reconciliation rules for supporting notes

- Keep supporting notes short enough to avoid becoming competing master specifications.
- Each supporting note must link to Master Guide v1.5 and state its own scope.
- If a note repeats a number, copy it exactly from the Master Guide/Economy and include its approval status.
- If a value is absent, label it OPEN; do not preserve an outdated table as if it were current.
- Historical Phase 0/Phase 1 test reports keep their original dates and evidence labels. Do not rewrite past test results to reflect new design decisions.
- Design approval, code implementation, saving, publishing and test verification remain separate states.
