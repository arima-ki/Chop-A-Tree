---
title: Conflicts and Superseded
tags:
  - game
  - decisions
  - governance
  - reconciliation
created: 2026-12-12
updated: 2026-12-27
authority: Nugget Concept Master Guide v1.4 and Decisions D39-D63
---

# Conflicts and Superseded

> [!important] Active authority
> [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]] is the sole active Master Guide. [[Decisions]] records owner-approved changes. Supporting notes must match these records. Retired guide versions and the v0.3 PDF are not active design inputs.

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

The earlier CR1–CR19 entries were resolved under prior owner decisions D1–D38. They remain historical audit context only. Where a previous resolution conflicts with D39–D62, the latest dated owner decision governs.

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
- D58's former uniform global ordinary-tree spawn shares were replaced by D62's per-biome model, then D63 reused the former values only as the Tier 1 calibration weights for six finalized ordinary-rarity rows. D63 removes Colossal from ordinary tree-slot rolls and gives it a separate Seraph Haven hourly schedule.
- Previous separate AI role split is revised by D54; one active writer and one Studio editor still apply.

## 4. Resolved conflicts and current open dependencies — 2026-12-27

The IDs below are retained for traceability. **RESOLVED** means the design rule is settled; implementation, map fit, tests or account access may still be unverified. **OPEN** means the design or required numeric input is genuinely absent. **DRAFT** means a proposal only.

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
| C42 | Colossal event and spawn/stump spatial clearance | PARTLY RESOLVED by D63 | One active Colossal event maximum per live server; independent 5% hourly trigger in Seraph Haven only; a successful roll during an active event is discarded. Still OPEN: dedicated event spawn marker, ordinary tree/stump separation and verified clearances for all supplied spawn points. Do not enable the scheduler until these interfaces are validated. |
| C43 | Weather size-luck distributions | OPEN numerical data | Base and Luck ×2 distributions are present. The ×1.5, ×4 and ×7 distributions need approved, complete size probability tables before those odds are displayed. |
| C44 | Legendary/Mythical species names and content | OPEN owner-led production | Tree species names and visual requirements remain owner/modeler content; do not invent. The six-tier probability rates do not approve species names or models. |
| C45 | Tree of Life naming identity | OPEN owner decision/content clarification | The Seraph Haven Secret species roster already calls its ordinary Secret tree “Tree of Life”, while the separate Colossal event also uses one Tree of Life hero model. Keep the ordinary Secret and Colossal event as distinct content IDs/specimens; owner must confirm whether the shared display name is intentional or whether one requires a new name. Do not invent a replacement name or merge the two content records. |
| C46 | Colossal hourly schedule scope | OPEN implementation interpretation | D63 recommends a 5% check after each completed 60 minutes of server uptime on each live server. The owner said “5% per hour” but did not specify whether all servers share one global event schedule or each server rolls independently. Confirm before implementation; the current documentation labels server-local as the initial recommendation, not a confirmed global policy. |
| C47 | Colossal event expiration/recovery | OPEN event lifecycle | The single-active-event cap prevents overlapping Colossals, but no duration/abandonment/cleanup rule says what happens if players never complete the event. Define event timeout, server-empty behavior and cleanup before enabling the recurring event scheduler, so an orphaned event cannot block all later hourly checks indefinitely. |

## 5. Reconciliation rules for supporting notes

- Keep supporting notes short enough to avoid becoming competing master specifications.
- Each supporting note must link to Master Guide v1.4 and state its own scope.
- If a note repeats a number, copy it exactly from the Master Guide/Economy and include its approval status.
- If a value is absent, label it OPEN; do not preserve an outdated table as if it were current.
- Historical Phase 0/Phase 1 test reports keep their original dates and evidence labels. Do not rewrite past test results to reflect new design decisions.
- Design approval, code implementation, saving, publishing and test verification remain separate states.
