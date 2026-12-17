---
title: Systems
tags:
  - game
  - systems
created: 2026-12-12
source: nugget_concept.pdf (Systems tab)
---

> [!warning] Historical v0.3 reference — Master Guide v1.2 governs
> This note preserves the earlier v0.3 structure and may contain superseded numbers, OPEN/DRAFT/PROPOSED labels, or design rules. Before making a design or implementation decision, consult [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.2]]. Where this note differs, the Master Guide wins. This banner does not certify any feature as implemented or tested.

# Systems S1–S20

> **Current world batch (owner-approved 2026-12-18):** lobby, six repaired-map biome groups and six plots only. Seed machines, hauling stations and shops are deferred. The design notes below preserve the wider game plan; they are not proof that deferred systems exist in Studio.

Server is authority; the client only presents. Numbers marked DRAFT are untested. Numbers live in [[Economy]], saves and remotes in [[Data and Remotes]].

## S1 Spectacle Director (PROPOSED)
- One scheduler for signature trees, Colossal events, and later Golden Tree Rush, World Tree Siege, seasons. Only one spectacle at a time.
- Rolls every 3 min. Chance starts 10%, +10% per miss, never over 30 (DRAFT), about 11 min average. Success = Signature (default) or Colossal (25% of successes, DRAFT).
- Tier choice (PROPOSED): a tier where at least one present player can chop the tree (axe tier ≥ tree tier − 1), weighted to the highest. Secret trees exist in every biome.
- One server-wide toast + map marker. Weather messages go only to the struck player.
- Event-tree HP computed at spawn from present players. Every event type ships dark behind a boolean flag with UTC start/end. No persistence.

## S2 Ordinary tree spawning (KEEP)
Timers only, never player action. Per-biome cap and respawn delay. Types Common/Uncommon/Rare; Secret only via S1.

## S3 Chopping (ChopService)
- Client sends swings only. Server checks axe, cooldown, range, tree alive.
- Stump owner = most damage among players present at the fall (present = connected and inside biome, PROPOSED). Tie → first to reach total. Top contributor left → next present contributor. Nobody present → unclaimed at tree. Stump spawns beside the winner (APPROVED).
- Event trees have five stages by remaining HP: arrival, bark (70%), branch (40%), root (15%), collapse (DRAFT).
- Chop echo (APPROVED, Should): Tier 5–6 tree sends a sound ring every 5 swings (DRAFT).

## S4 Stump lifecycle
Pickup by ProximityPrompt (server rechecks distance, free stump, empty slot, not ragdolled). One stump per player; carry slow-down by tier. Greedmark beacon on Tier 3+ stumps. **Every stump tier is stealable (APPROVED).** Hit, death, leaving game or map drops the stump. Anyone may pick up; a pickup by a different player after a bat-hit drop is a **theft**: stolen counter +1 (cap 3), new carrier immune 2 s (DRAFT). Deaths and disconnects are not thefts. Ordinary unclaimed stumps despawn after 60 s (DRAFT); Tier 4+ or event stumps stay with a beam. Server state machine: Standing tree → Dropped → Held → Stored; other transitions rejected and logged.

## S5 Bats and Greedmark (BatService)
Hit works **only on a player carrying a stealable stump**, only in biome zones beyond the entrance strip, never in lobby, strip, or while training. Cooldown 3 s. Fling 10 m (~35 studs) with ragdoll ≥ 1 s (DRAFT) and the stump drops. Victim immune 3 s, new thief 2 s (DRAFT). One bat button on mobile, one key on PC. Known risk R7: a veteran can still take a newcomer's Tier 1 stump.

## S6 Lobby delivery and specimens
Entering the lobby zone anywhere moves the stump into inventory. Ordinary stumps are counts (no limit). Special stumps (Tier 4+, event, or stolen ≥ 1) are individual records. Delivery triggers a Tree Index discovery check and analytics event.

## S7 Seed machine (KEEP; DEFERRED FROM CURRENT WORLD BATCH)
Future design: one per base. 3 s per stump → seed of the same species. Convert All runs in the background. Seed keeps provenance. Queue saved with timestamps and resumes after rejoin. Paid skips REJECTED. Do not place or integrate seed machines in the current lobby/map batch.

## S8 Plots, planting, shovel (MODIFY — SIX FIXED PLOTS)
Six fixed plots named `Plot_01` through `Plot_06`; one owner per plot. Others view only. Free placement on clear ground in own plot, server-checked. Size rolled once at first planting, then locked. Mutation only on fresh seeds. Shovel destroys a tree and returns nothing, after a confirm tap. **Storage REMOVED.** Expand Plot signboard (steps/start size OPEN). Implementation note (2026-12-18): the local candidate now has server-side session plot assignment; physical plot models are not yet imported and planting validation is not implemented.

## S9 Base showcase (PROPOSED)
Pedestal shows a trophy replica of a best recorded specimen. Non-producing, own cap, unlocked by Tree Index milestones, never sold.

## S10 Tree income (replaces fruit)
Each planted tree pays coins/s from planting. No fruit, no collecting, no Sell Stand, no growth wait. Rate from tier, type, size, mutation, totems. Lazy accrual: balance = saved + total rate × time since last update. Offline credit capped at 8 h with one toast. Delivering a stump gives no coins. Each tree/pedestal has a card: rarity, name, income/s, truthful "1 in N".

## S11 Hauling training and speed
One station per player (own only). SP/s = station rate × effective multiplier. Walk speed = 16 + 32 × SP ÷ (SP + 40,000); server cap 48. Effective multiplier = larger of earned Run Multiplier and active paid tier. Grants no coins or items.

## S12 Speed products (model APPROVED)
Four Developer Products: 2×, 4×, 6×, 8×. Model 1: paid tier raises the training multiplier only; WalkSpeed formula, 48 cap, carry slow-down, bat rules unchanged. No compounding. Duration/expiry/stacking OPEN (PROPOSED defaults in [[Decisions]]).

## S13 Shops (DEFERRED FROM CURRENT WORLD BATCH)
Future design: four shops — Axe, Run Multiplier, Equipment (totems + shovel), Robux Shop. Prices from server config. Check, deduct, grant without yielding. Coins buy deterministic items only. Robux Shop shows the full catalog at fixed, identical prices; highlights by progression but never hides products. Do not place or integrate shops in the current lobby/map batch. Hauling stations are also deferred.

## S14 Totems
One per tier per plot, affects only its own tier within radius. Attributes: income bonus, size luck, mutation chance (top), offline-cap extension (top two). Luck attributes need the OPEN gate.

## S15 Mutations and weather
Each weather rolls on its own timer. When triggered, each online player has 25% chance of being struck: "Your land has been struck!", a small clear area on their own plot, never on a tree, gone after ~5 min (DRAFT). Fresh seeds only. Weather luck shifts only the size roll. Bloodmoon is the featured launch weather (limit rule OPEN).

## S16 Tree Index (PROPOSED; supersedes Encyclopedia)
Records discovery and lifetime collection history, not possession. Species discovered on first delivery, grown on first planting. Milestones 25/50/75/100% reward status, pedestal slots, board points; never a currency. The legacy profile field `encyclopedia` is compatibility-only and is not the canonical new save field.

| Mutation | Source | Status |
|---|---|---|
| Stormbark, Crimson, Gilded, Windborne | Weather strike, fresh seed on struck tile | Launch |
| Notorious | Deliver a stump stolen ≥ 2 times | Launch |
| Celestial | Win and deliver the Colossal stump | Phase 4 |
| Corrupted | Biome hazard | DEFERRED |
| Aging trees | | REJECTED |

## S17 Rankings, challenges, goals (PROPOSED)
Boards: lifetime, seasonal, weekly "rising". Server challenges scale with player count. Three daily + one weekly goal, coin rewards scaled to income. Missed day costs only that day's reward.

## S18 Event types
- **Colossal Tree Event** (PROPOSED, Phase 4): huge silhouette, five stages, arrival warning (~20 s tremor + beam, DRAFT), collapse, valuable stump. Winner delivers a Colossal Stump → specimen locked to Gigantic + Celestial. Flagship hero: Tree of Life.
- **World Tree Siege** (DEFERRED, Phase 6): shared credit, 10% qualifies, reward never the stump.
- **Golden Tree Rush** (DEFERRED, Phase 6). **Seasonal framework** (PROPOSED, Phase 6). **Species behaviors** (DEFERRED).

## S19 Eggs and pets
Owner kept them. No Egg shop among the first four; placement OPEN; pets not designed. Needs the OPEN gate (split balance or earn-only) and a Roblox policy check before building.

## S20 Tap-chop timing
Approved for after the core is stable. Server-side lag tolerance and anti-autoclick check.
