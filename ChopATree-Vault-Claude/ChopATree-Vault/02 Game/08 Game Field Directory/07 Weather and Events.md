---
title: Field - Weather and Events
tags: [game, field, weather, events]
updated: 2026-12-26
---

# Field 07 — Weather and Events

## Scope
Ordinary weather, luck modifiers, scheduled event cadence, event-specific state, event presentation, event rewards and deferred event content.

## Ordinary weather
- Weather luck affects the fresh-seed size roll only where explicitly defined; it is distinct from mutation income multipliers.
- The four existing weather luck multipliers are ×4, ×7, ×2 and ×1.5. Owner approved the existing mapping on 2026-12-26. Preserve the mapping from the current authoritative source; do not remap by guess.
- Existing D15/D26 rule classified Bloodmoon as ordinary weather at 20% per hour. This has now been superseded by the new owner direction below.

## Bloodmoon — NEW OWNER DIRECTION (PENDING MASTER GUIDE SYNC)
**Bloodmoon is to become a limited-time recurring event that starts exactly once every hour.**

It is intended to have its own independent event content and systems, including:
- A dedicated event egg-shop list/catalog.
- Unique event pattern and appearance.
- Event-specific pets.
- Event-specific player and remote events, rather than only modifying a player's planted seed.
- A reserved design area for the complete content package, which is intentionally deferred until late production.

**Do not invent the content now.** This page reserves the system boundary and the future specification checklist. No event shop inventory, pet roster, rewards, odds, event duration, exact start-minute, stacking/overlap rules, remote names or UI behavior are approved here.

"Exactly every 1-hour" establishes a 60-minute recurring cadence. The scheduler's clock anchor, server startup behavior, missed-window handling and cross-server synchronization must be designed later so the event is globally predictable rather than independently drifting per server.

## Colossal Tree Event
Colossal is a separate event classification, not an ordinary rarity. Its current approved event design and reward rules remain in Master Guide v1.4 §S18 / D48. The latest owner clarification about physical specimen placement/distribution must be reconciled with the winner-only wording before implementation.

## Late-production Bloodmoon specification checklist
- Global schedule and clock source.
- Event active duration and transition phases.
- Server/client state machine and remotes.
- Eligibility, participation and anti-exploit validation.
- Event egg catalog, currencies, prices and odds.
- Pet roster, abilities, passives and equip interactions.
- Event-specific tree/specimen/mutation rules, if any.
- Unique appearance, sound and event pattern (owner/modeler-created).
- Rewards, inventory provenance, Index and leaderboard interactions.
- Mobile performance, recovery, telemetry and test plan.

## Sources
- [[../00 Overview/Nugget Concept Master Guide|Master Guide v1.4]] §§5, 6, 8, S1, S15, S18.
- [[../06 Decisions and Governance/Decisions|Decisions]] D15, D26, D48, D58.
