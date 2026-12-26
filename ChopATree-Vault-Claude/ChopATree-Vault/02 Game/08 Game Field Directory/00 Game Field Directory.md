---
title: Game Field Directory
tags: [game, directory, field-tracking]
updated: 2026-12-26
authority: Nugget Concept Master Guide v1.4 and Decisions D1-D58, subject to newer owner instructions
---

# Game Field Directory

> [!important] Purpose
> This directory separates Chop A Tree into independently maintainable design fields. Each field has its own page, scope, linked source documents, open questions, and change log. Use it to find where a change belongs and track its status without searching the entire Master Guide.

## How this directory works

- **This is an index and field tracker, not a replacement Master Guide.**
- The **Nugget Concept Master Guide v1.4** remains the active design authority. **Decisions.md** records decision history and supersessions.
- Each field page summarizes its area and points to the authoritative details. If a field page and the Master Guide conflict, the Master Guide and latest explicit owner instruction win; update the field page afterward.
- Never interpret a field page's planned work as proof that it is implemented or tested.
- Every change should identify: design decision, affected field, dependencies, implementation state, verification evidence, and documentation updates.

## Status vocabulary

| Status | Meaning |
|---|---|
| APPROVED | Design rule is approved. It may still be unimplemented. |
| OPEN | Owner decision or required detail is missing. |
| DEFERRED | Intentionally postponed. |
| REJECTED | Do not reintroduce. |
| IMPLEMENTED | Present in the current place/code; cite inspected evidence. |
| VERIFIED | Behavior passed the stated test type; cite evidence. |
| PENDING SYNC | Owner gave a newer instruction, but the Master Guide/Decisions have not yet been formally reconciled. |

## Field map

| Field | Covers | Tracker |
|---|---|---|
| 01 World Foundation | Lobby, plots, map, spawn, safe zones, shops/buildings placement | [[01 World Foundation]] |
| 02 Biomes | Six biome identities, tier boundaries, spawn areas, biome content | [[02 Biomes]] |
| 03 Trees and Specimens | Tree tiers, species, sizes, mutations, growth and specimen rules | [[03 Trees and Specimens]] |
| 04 Stump Extraction and Combat | Chopping, contributor eligibility, stump lifecycle, carrying, bats, theft, delivery | [[04 Stump Extraction and Combat]] |
| 05 Plots and Growth | Plot ownership, planting, shovel, seed conversion, slots, passive tree production | [[05 Plots and Growth]] |
| 06 Hauling and Speed | Hauling station, permanent movement progression, paid Speed interaction | [[06 Hauling and Speed]] |
| 07 Weather and Events | Weather schedule/effects, Bloodmoon, Colossal and future event frameworks | [[07 Weather and Events]] |
| 08 Totems | Discovery, purchase, ownership, effects, cooldowns and plot targeting | [[08 Totems]] |
| 09 Shops and Coin Economy | Axe/Egg/Speed/Equipment shops, coin balances, prices, purchases | [[09 Shops and Coin Economy]] |
| 10 Monetization | Gamepasses policy, Developer Products, receipts, caps, restrictions | [[10 Monetization]] |
| 11 Index and Showcase | Tree/Pet Index, discovery records, specimen cards, pedestals, leaderboards | [[11 Index and Showcase]] |
| 12 Goals and Live Operations | Daily/weekly goals, seasons, recurring/limited events and operations | [[12 Goals and Live Operations]] |
| 13 Eggs and Pets | Egg catalog, hatch rules, pet roster, abilities, equip capacity | [[13 Eggs and Pets]] |

## Primary source documents

- [[../00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]] — sole active design authority.
- [[../06 Decisions and Governance/Decisions|Decisions]] — D1-D58 and later decision records.
- [[../06 Decisions and Governance/Conflicts and Superseded|Conflicts and Superseded]] — known conflicts and retired rules.
- [[../01 World and Content/Content Registry|Content Registry]] — names and content registry.
- [[../02 Gameplay Systems/Systems|Systems]] — system-level behavior and engineering notes.
- [[../03 Economy and Progression/Economy|Economy]] — economy tables and calculations.
- [[../04 Collection and Player UI/Tree Index, Pet Index and HUD Specification|Tree Index, Pet Index and HUD Specification]] — collection UI and showcase references.
- [[../05 Technical Architecture/Data and Remotes|Data and Remotes]] — persistence and network contracts.
- [[../07 Live Operations and Commercial|Live Operations and Commercial]] — consult current folder contents when planning operations/commercial work.

## New owner instructions awaiting formal source synchronization — 2026-12-26

These are direct owner instructions newer than the current Master Guide/Decisions snapshot. They are recorded here so they are not lost, but the source authority must be reconciled before implementation:

1. **Legendary stump lifetime:** 30 seconds after every drop.
2. **Spawn-slot refill:** after a stump expires, the original tree does not respawn, but a different tree may later occupy that biome spawn slot.
3. **Weather luck mapping:** owner approves the existing mapping of weather luck multipliers.
4. **Coin balance cap:** 9 quadrillion coins is confirmed.
5. **Bloodmoon redesign:** Bloodmoon is to become a limited-time recurring event that occurs exactly once every hour. It will have its own event content, including a separate egg-shop list, event pattern/appearance and pets. Full content is intentionally left open for late-production design. A dedicated event field is maintained in [[07 Weather and Events]].
6. **Paid multiplier hour caps:** the owner's phrase approving "2x speed, 2x coin, and 2x luck multiplier hour cap" needs exact interpretation against existing product duration/storage rules. Do not silently change any cap or create a new product from this phrase.

The Bloodmoon direction conflicts with D26's older ordinary-weather rule. The new owner instruction takes precedence, but D26 and the Master Guide must be formally amended in the source-of-truth documents.

## Change workflow

1. Open the field page that owns the requested change.
2. Identify linked systems and dependencies.
3. Check the Master Guide and Decisions for current authority.
4. Record the owner decision or delegated technical decision in Decisions.
5. Update the Master Guide if the active rule changes.
6. Update the affected field page and any cross-field references.
7. Implement only when authorized; record code paths/commit/PR.
8. Test and record MOCK/STUDIO/LIVE evidence separately.
9. Update this index if fields or dependencies change.

## Field-page template

Each page should maintain: purpose, boundaries, current approved rules, OPEN/DEFERRED items, dependencies, implementation state, verification state, change log, and authoritative links.
