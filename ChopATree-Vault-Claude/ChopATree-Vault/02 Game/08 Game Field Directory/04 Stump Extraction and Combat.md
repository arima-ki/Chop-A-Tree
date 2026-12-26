---
title: Field - Stump Extraction and Combat
tags: [game, field, stump, combat]
updated: 2026-12-26
---

# Field 04 — Stump Extraction and Combat

## Scope
Chopping validation, contributor eligibility, tree felling outcome, stump states, drop timers, carrying, bat combat, theft credit, and lobby delivery.

## Current approved baseline
- Client sends swing/attack intent; server validates target, distance, cooldown, equipment, state, and other eligibility.
- Ordinary tree contributor threshold is 10% of maximum HP using server-applied damage. Highest eligible connected contributor receives the initial ordinary stump under D43, subject to tie rules.
- Stump states: Standing, Dropped, Held, Stored. One carried stump per player.
- Common/Uncommon/Rare stump lifetime: 60 seconds. Tier 4+ Valuable and Mythical/Secret lifetime: 20 seconds under the current Master Guide snapshot.
- Timer starts on drop, stops while carried, and restarts at full duration after a later drop.
- Bat attacks may target any valid visible player in a biome, not only carriers. Lobby and entrance strip are safe. Line of sight is required.
- Successful bat hit drops a carried stump; lobby entry automatically delivers it into inventory.
- Counted theft requires bat-hit transfer plus successful lobby delivery; D57 pair cooldown suppresses counted progression, not physical theft.

## Owner-confirmed updates — PENDING SYNC (2026-12-26)
- **Legendary stump lifetime is 30 seconds after every drop.** This resolves the previously open Legendary Tier 1–3 case and overrides the old Tier 4+ interpretation for Legendary. Confirm exact category handling in the Master Guide update.
- When a stump expires, its original source tree does not respawn, but **another tree may later occupy the vacant spawn slot**.

These two rules are owner-confirmed but not yet merged into Master Guide/Decisions. Do not treat this field page as proof that code has been updated.

## OPEN / verification needs
- Confirm how all stump categories are represented in code and how the 30-second Legendary timer is applied across tiers.
- Confirm slot refill scheduling and ensure a different tree identity is spawned rather than reviving the expired source tree.
- Bat immunity overlap handling remains open in the existing design.
- Verify theft pair cooldown and lobby delivery with isolated tests; do not use real player profiles.

## Sources
- [[../00 Overview/Nugget Concept Master Guide|Master Guide v1.4]] §4, S3-S6, S18.
- [[../06 Decisions and Governance/Decisions|Decisions]] D41-D43, D57.
- [[../02 Gameplay Systems/Systems|Systems]].
