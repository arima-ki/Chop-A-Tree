---
title: Conflicts and Superseded
tags:
  - game
  - decisions
  - governance
  - reconciliation
created: 2026-12-12
updated: 2026-12-21
authority: Nugget Concept Master Guide v1.4 and Decisions D39-D55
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

The earlier CR1–CR19 entries were resolved under prior owner decisions D1–D38. They remain historical audit context only. Where a previous resolution conflicts with D39–D55, the 2026-12-21 decision governs.

Important new supersessions:
- D21's old egg/pet deferral is superseded in part by D40: Egg Shop/name mapping approved; egg and pet content remain OPEN owner-led production.
- Earlier carrier-only bat targeting is superseded by D42.
- Earlier valuable-stump persistence and timer groupings are superseded by D41.
- Old Equipment Shop totem stock/prices are superseded by D45.
- Earlier ranking/challenge package is superseded by D47.
- Earlier Colossal event reward split is superseded by D48.
- Earlier one-mutation/additive income approach is superseded by D49.
- Earlier five station tiers/eight Run Multiplier levels are superseded by D51.
- Earlier two coin packs and 2-hour/9-hour small/large package logic are superseded by D52, pending final payout confirmation.
- Previous separate AI role split is revised by D54; one active writer and one Studio editor still apply.

## 4. Active open conflicts and missing data

| ID | Conflict / missing link | What is confirmed | What remains OPEN |
|---|---|---|---|
| C20 | Legendary stump lifetime | Common/Uncommon/Rare = 60 s; Valuable Tier 4+/event and Mythical/Secret = 20 s | Tier 4+ Legendary is Valuable and uses 20 s. Legendary from Tiers 1–3 remains unresolved because owner wording conflicted between 60 s generally and limiting that group to Common–Rare. |
| C21 | Stump expiry and tree respawn | Expired stump disappears; source tree does not respawn | Does the biome slot remain vacant permanently, or may a different tree later spawn in that slot? |
| C22 | Coin-pack example arithmetic | Five requested prices and 9-hour income basis | Example payouts at 322,000 coins/s do not equal 9 hours. Proposed linear table in Master Guide §6.1 awaits owner approval. |
| C23 | Six-tier rarity weights | Common→Uncommon→Rare→Legendary→Mythical→Secret; Secret highest | Exact spawn/hatch weights and rarity-specific HP/income/pet benefit values. 0.01% Secret was an example only. |
| C24 | Mutation multipliers | Multiplicative stacking approved; values differ by tree rarity | Complete rarity-by-mutation matrix is absent from the current repository. |
| C25 | Hauling speed progression | Integrated permanent progression, max 6 levels, fixed 1-second haul | Exact six upgrade price/output rows, movement-speed curve, carry formula and paid-speed interaction are not represented in the old five-tier/eight-level tables. |
| C26 | Hidden biome totems | Hidden biome locations; buy with fixed coins; Tier 1 cooldown 2 h; higher tiers better/more expensive/longer cooldown | Exact prices, per-tier cooldowns, location placement, ownership/cap and stat values. |
| C27 | Four shop placements vs Robux catalog | Four physical placements approved: Axe, Egg, Speed Multiplier, Equipment; UI not approved | Is the Robux catalog a separate HUD/stand or another physical location? Do not assume a fifth shop building. |
| C28 | Shop purchase authorization vs unapproved catalog | Server purchase-processing capability approved; axe prices final | Other shop item contents/prices need explicit owner approval. Shop interfaces are not approved. |
| C29 | Global leaderboard metric definitions | Four global boards approved | Define speed metric, carried/stolen counting rule, passive-income snapshot, ties, update cadence and global storage. |
| C30 | Colossal event rewards | Event content final; shared participant rewards, relative contribution bonuses and repeat completions approved | Eligibility threshold, bonus curve and numeric values. Clarify whether the Colossal stump/specimen and Celestial mutation are granted to all eligible participants or remain winner-only, because the older spec awarded the physical stump to the winner. |
| C31 | S3 contributor rules | Health/damage contribution threshold; disconnect before resolution excludes credit/reward | Exact threshold, tie-break and final reward/ownership procedure. S3 remains DRAFT. |
| C32 | Codex permissions | Combined end-to-end engineering role recorded in vault | Actual GitHub permissions and Rustudio connection/tool access must be configured and verified externally. Documentation does not grant account rights. |
| C33 | Chop echo | Local-only playback to the triggering player; not replicated | Sound design and asset remain DRAFT. The proposed short woody resonance/echo and every-five-swings trigger require owner review. |
| C34 | Egg Shop acquisition and paid-random boundary | Egg Shop placement and six egg names/mappings approved; egg/pet contents are OPEN owner-led production | Currency, prices, odds, acquisition method and whether any coin-funded egg outcome is randomized are not decided. Coin packs can be Robux-funded, so any future randomized egg outcome requires current Roblox paid-random-item policy review and explicit owner approval before implementation. Direct Robux egg sales are not approved. |
| C35 | Existing paid Speed products vs D51 permanent progression | Existing Robux Speed price/duration/storage terms remain recorded; D51 approves one integrated permanent six-level speed/hauling system | The old D22 "paid tier raises training multiplier / max(earned, paid)" interaction may not map to D51. Define exactly how temporary paid Speed changes movement, speed progression and haul output before Config or product grant implementation. |
| C36 | Tree Index mutation discovery trigger | Species and mutation discovery tracking plus persistent first-discovery timestamps are approved; 25/50/75/100% milestone rewards approved | Species discovery timing is recorded in the existing S16 design. Exact mutation discovery trigger, whether mutation completion has a separate percentage denominator, and how future new content affects percentages must be owner-confirmed before implementation. |

## 5. Reconciliation rules for supporting notes

- Keep supporting notes short enough to avoid becoming competing master specifications.
- Each supporting note must link to Master Guide v1.4 and state its own scope.
- If a note repeats a number, copy it exactly from the Master Guide/Economy and include its approval status.
- If a value is absent, label it OPEN; do not preserve an outdated table as if it were current.
- Historical Phase 0/Phase 1 test reports keep their original dates and evidence labels. Do not rewrite past test results to reflect new design decisions.
- Design approval, code implementation, saving, publishing and test verification remain separate states.
