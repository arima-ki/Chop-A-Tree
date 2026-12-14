---
title: Decisions
tags:
  - game
  - decisions
created: 2026-12-12
source: nugget_concept.pdf (Decisions & Risks tab)
---

# Decisions

## Approved (D1–D15)
| # | Decision |
|---|---|
| D1 | Eight fixed plots, four left, four right |
| D2 | Free-placement planting on the player's own plot |
| D3 | The lobby is the finish line for stumps |
| D4 | Seed machine in front of every base, 3 s per stump, in the background |
| D5 | Fling 10 m, bat cooldown 3 s |
| D6 | Six axes: Basic, Stone, Arcane, Obsidian, Supreme, Amber |
| D7 | Hauling training with five stations and an 8-level Run Multiplier |
| D8 | Six biomes with approved names; totems named after them |
| D9 | Trees pay coins per second; fruit, collecting, Sell Stand removed |
| D10 | Two paid categories only; no gamepasses, subscriptions, paid RNG, other products |
| D11 | Speed tiers/prices, coin pack sizes, first two pack prices |
| D12 | Four shops; the owner's map is the official look |
| D13 | Baseline phone Infinix Smart 9; text beats images |
| D14 | Newcomer shield and prestige rejected; tap-chop timing approved for later |
| D15 | Weather luck ×4, ×7, ×2, ×1.5; Bloodmoon at 20% per hour |

## Approved development-process decision

| # | Decision |
|---|---|
| D16 | **HISTORICAL — superseded 2026-12-15.** The owner originally deferred Phase 0 live-acceptance testing into Phases 2–3. Retained below for auditability; D17 now governs scheduling. |

### D16 historical schedule (superseded by D17)

The following schedule records the 2026-12-14 deferral and is retained as historical context only.

| Target phase | Deferred live checks | Gate |
|---|---|---|
| Phase 2 — Competitive stability | Real server boot/Loader failure behavior; real client-to-server RemoteEvent validation; rate limiting under real/mobile latency; profile save/load persistence across restarts; DataStore failure/throttling behavior; session release on shutdown; cross-server profile lock; Creator Hub analytics delivery and analytics budget under real concurrency | Prepare and present a bounded test plan for each batch. Obtain explicit owner approval before enabling test actions, publishing, accessing a live test DataStore, or starting multiple live servers. Use only the isolated test experience and a non-production store/key namespace. |
| Phase 3 — Progression and economy | Real Developer Product receipt delivery and Roblox receipt retries/idempotency | Test only against an isolated test experience and explicitly authorized test product. Obtain explicit owner approval before any purchase or receipt test. Never use production products or spend Robux without separate explicit authorization. |

**Approval protocol:** Owner approval is required separately for each live-testing batch, not once for the entire schedule. Before asking, the AI must provide the exact checks, target place/universe, store and key namespace (if applicable), whether publishing or purchases are involved, expected effects, safeguards, rollback/cleanup, and stop conditions. If scope changes, stop and request approval again.

| D17 | **Phase 0 live-testing work is reinstated as the immediate development priority (owner decision, 2026-12-15).** D17 supersedes D16's scheduling deferral. Prepare and execute the remaining Phase 0 LIVE-ONLY acceptance work in bounded batches, starting with non-purchase checks. The original Phase 0 exit condition remains unmet until evidence proves each criterion. Every live-test batch still requires a specific test plan and the owner's explicit approval before execution. This decision does not authorize publishing, live DataStore access, multi-server actions, purchases, or Robux spending by itself. |

### D17 active Phase 0 live-test plan

| Batch | Checks | Constraints |
|---|---|---|
| A — boot/network | Real test-server boot/Loader failure; real client-to-server RemoteEvent validation; rate limits under real/mobile latency | Isolated test experience only. |
| B — data/session | Non-production DataStore persistence across restarts; failures/throttling; shutdown session release; cross-server profile lock using two distinct live servers | Dedicated non-production store name and key prefix only. |
| C — analytics | Creator Hub event delivery and analytics budget under controlled concurrency | Isolated test experience; define expected dashboard evidence. |
| D — receipts | Real Developer Product receipt delivery and Roblox retry/idempotency | Separate batch, isolated test product; separate approval before any purchase or Robux spend. |

**D17 execution protocol:** Begin immediately with source inspection, bounded test-plan preparation, safeguards, and test-place readiness. Before each live batch, present exact checks, target place/universe, store/key namespace, publish requirements, purchase/Robux implications, expected effects, safeguards, rollback/cleanup, and stop conditions. Wait for the owner's explicit approval of that batch before enabling actions or executing it. Reapproval is required if scope changes.

**Evidence rule:** Preserve the historical 161 passed / 0 failed / 11 LIVE-ONLY skipped result. The 11 skips remain SKIP/UNVERIFIED until the corresponding live behavior is actually observed. Documentation changes are not test passes.


Also approved: pacing targets and 8 h offline cap · bats hit only stump carriers, any stump tier · shovel destroys, no storage · mutation income multipliers separate from weather luck (principle; exact values PROPOSED) · smooth-rendering option in Settings · paid products must not bother free players · purple stand is the Robux Shop.

Owner responses recorded in the doc: not technically a clone of Grow a Garden (kept as perception risk R1); passive income acceptable while sustained CCU holds (R2 on watch list).

## Open owner decisions
> [!question] Blocking
> 1. **Gate for eggs, pets, and totem luck/mutation:** split balance (purchased coins cannot buy them) or earn-only. Verify against Roblox paid-random-item policy.
> 2. **Speed product rules:** duration, expiry, stacking, upgrades, death, rejoin, server hop, permanence. PROPOSED defaults: temporary and counted in active time; higher tier replaces lower and keeps remaining time; same tier extends; death changes nothing; countdown pauses while away.
> 3. **Coin packs:** confirm the scaling rule and the value-ladder fix; decide coin display scale and pack sizes together.
> 4. **Mutation income multipliers:** exact values PROPOSED.

> [!question] Not blocking
> Bloodmoon limit rule · season length · plot starting size and expansion steps · plaza purpose · flag signs · Colossal share · storage cap · scripted rival · hero tree · map changes · team roles and timeline · whether to lower the earned Run Multiplier ceiling (×6) below the paid ceiling (×8).

## Rejected and deferred
- **REJECTED:** tree-heart reveal, newcomer shield, prestige, Robux plot-steal, sprinklers, treadmills, Upgrade shop, Sell Stand, fruit economy, aging trees, direct movement-speed boost model, gamepasses, subscriptions, paid RNG/luck/mutation chances/growth/processing skips/event beacons/combat advantages, other Developer Products, paid display capacity.
- **DEFERRED:** eggs and pets, World Tree Siege, Golden Tree Rush, seasons beyond framework, species behaviors (Rootbound, Heat-building), Corrupted mutation, paid Premium Hauler, axe cosmetics.

## Change log v0.2 → v0.3 (summary)
Income: fruit → per-second tree income. Shops: five → four. Monetization: paid random egg removed; speed and coin products added. Bats: any player → carriers only. Signature trees: Tiers 4–6 only → Spectacle Director in any biome. Mutations: separate income multipliers. Pace: "Amber after 24 h" retired. Offline: 8 h. First session: scripted rare tree and rival.

Template for new decisions: see Templates folder (Decision Record).
