---
title: Systems
tags:
  - game
  - systems
created: 2026-12-12
updated: 2026-12-21
authority: Nugget Concept Master Guide v1.4; owner decisions D39-D55
---

# Gameplay Systems

> [!important] Current authority
> [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]] is the sole design authority. This file is a focused system index and must not introduce alternate numbers or statuses. Design approval is not proof of implementation or verification.

**Server authority:** the server validates and owns tree health, chopping, rewards, stump state, pickups, theft, bat hits, inventory, tree income, purchases, progression, discovery and persistence. Clients send intent and render server-approved state.

## S1 — Spectacle Director
One server scheduler manages server-wide spectacles. The previously approved Signature/Colossal selection behavior remains in the Master Guide. Event trees are separate from the ordinary rarity system. The Colossal Tree Event is a fully approved separate event classification.

## S2 — Ordinary tree spawning
Server-owned timed spawns. Ordinary tree and pet rarity order: **Common → Uncommon → Rare → Legendary → Mythical → Secret**. Secret is the distinct highest ordinary rarity. The former four-rarity probability/multiplier table is superseded; exact six-tier odds and rarity-specific values are OPEN. Colossal/event trees are not ordinary rarity entries.

## S3 — Chopping and contribution [DRAFT]
The client sends swing intent. The server validates axe, cooldown, distance/range, tree state and request integrity, then applies damage and tracks contribution.

Owner direction: a player counts as a contributor only after reaching a specific threshold of the tree's total health/damage. The exact threshold and final owner-selection/tie rules remain DRAFT for later owner review. A player who disconnects before reward resolution is excluded from that tree's reward and participation credit entirely.

**Chop echo [DRAFT sound proposal]:**
- Proposed trigger: on Tier 5–6 biome trees, after every fifth server-accepted swing by one player.
- Playback: send the cue only to the player whose accepted swing completed the trigger; play it locally on that player's client.
- Suggested sound: short low woody resonance (approximately 0.4–0.7 seconds) with a subtle airy echo tail, quieter than the normal chop impact.
- Do not parent a replicated sound to Workspace or broadcast the cue to other players.
- This is a sound-design proposal, not a finalized asset or implementation contract.

## S4 — Stump lifecycle
States: Standing, Dropped, Held and Stored. One stump per player. All stump rarities remain stealable.

**Uncarried lifetime:**
- Common, Uncommon and Rare: 60 seconds.
- Valuable (existing Tier 4+ or event category) and Mythical/Secret: 20 seconds.
- Legendary from Tier 4+ biomes is Valuable and therefore uses 20 seconds. Legendary from Tiers 1–3 remains OPEN because the earlier wording grouped all Legendary with the 60-second tiers, while later wording specified only Common/Uncommon/Rare.

The timer begins immediately when a stump becomes Dropped/un-carried. Picking it up stops the timer. Every subsequent drop starts a fresh full timer. Carried time does not count. On expiry the stump disappears and its source tree does not respawn. Whether the biome spawn slot can later be replenished by a different tree remains OPEN.

Bat hit, death, disconnect and out-of-bounds drops all start/restart the timer. A different player's later pickup after a bat-hit drop is a theft; death/disconnect are not thefts. Server validates all state transitions and valid-ground placement.

## S5 — Bat combat
A player may target any other valid player they can see inside a biome, not only a stump carrier. The target may be carrying a stump or not. Lobby and entrance strip are safe; entering a biome ends lobby immunity. Line-of-sight validation is required.

Existing 3-second victim immunity and 2-second thief immunity remain. Immunity blocks all incoming bat attacks during its window, even when the player is not carrying a stump. Only the affected victim/thief receives the corresponding immunity.

If the target carries a stump, a successful hit drops it through S4. If the target carries nothing, no stump transition occurs. Exact range/cone values and immunity-window overlap behavior must come from approved Config/owner decisions; do not infer them from knockback distance.

## S6 — Lobby delivery and inventory
Entering the lobby automatically stores the carrier's stump into their inventory. No extra delivery interaction is required. The server verifies the lobby-zone transition and performs the inventory update. Delivery itself does not grant coins. Discovery can update the Tree Index when its criteria are met.

## S7 — Seed machine
Future conversion system: preserve approved stump-to-seed provenance and current conversion design unless a newer owner decision changes it. Shop/seed-machine implementation remains tied to the phase plan and owner/modeler asset delivery.

## S8 — Plots, planting and shovel
Six fixed plots, one owner per plot. Server validates planting ownership, clear ground and placement. The shovel destroys a planted tree and returns nothing. No storage. Discovery history is independent of inventory and planted specimens.

## S9 — Base showcase
Pedestals display non-producing replicas of Index-recorded specimens. Their unlock/reward behavior follows the Tree Index milestone specification. They are not inventory items and cannot be sold.

## S10 — Tree income
Trees produce passive coins per second. Server calculates total plot income and saved/offline accrual. Mutation multipliers stack multiplicatively on the affected tree's base income. The complete rarity-by-mutation matrix is still required before Config implementation.

## S11 — Hauling Station and permanent speed progression
Fixed haul interval: exactly 1.0 second. Integrated permanent speed progression: maximum 6 upgrade levels. Run Multiplier/Speed Points are not a separate upgrade track. Upgrades affect normal movement, progression/haul output and carrying movement; stump carry slow-down remains active.

The owner says the six upgrade prices are final, but the current legacy tables contain five station tiers and eight Run Multiplier levels, not the final six-level schedule. Exact six-level costs, output values and movement/carry formula must be entered from the owner's final source before use.

## S12 — Paid speed products
Reconcile the existing Robux Speed products against the new permanent six-level progression before creating UI, Config or product grants. The existing receipt safeguards remain mandatory. No paid effect may bypass server authority.

## S13 — Shops and purchase capability
Four physical shop placements are approved: **Axe Shop, Egg Shop, Speed Multiplier Shop and Equipment Shop**. Shop interfaces/windows are not approved. Server-side purchase processing is approved as a capability: resolve item and price on the server, validate eligibility/funds, deduct and grant without yielding or trusting client-supplied values. Item catalogs and prices require owner review unless specifically marked final in the Master Guide.

## S14 — Totems
Totems are hidden inside their corresponding biome areas, not sold in the Equipment Shop. Finding the location allows purchase for a fixed coin cost. Tier 1 buy cooldown starts at 2 hours; higher biomes have better totems, higher prices and longer cooldowns. Exact prices, higher-tier cooldowns, locations, ownership caps and final stat values are OPEN. Existing size luck/mutation chance remain removed.

## S15 — Mutations and weather
Multiple mutations may coexist on one tree. Each mutation multiplier applies to base tree income; multiple multipliers multiply each other (not add). Values vary by tree rarity. The complete rarity-by-mutation matrix is missing from the current source and must be supplied before implementation. Weather luck is separate from mutation income multipliers.

## S16 — Tree Index and Pet Index
Tree Index records species and mutation discoveries, persistent first-discovery timestamps, and lifetime collection state. Index/collection rewards at 25%, 50%, 75% and 100% are approved; reward contents and milestone denominator need values. Pet Index presentation is approved, but pet contents/designs/abilities/passives remain open for owner-led production.

## S17 — Global leaderboards
Four global boards:
1. Most speed.
2. Most stumps carried.
3. Most stumps stolen.
4. Highest total passive income (coins per second).

No server challenges for now. Exact metric definitions, tie-breaking, update cadence and global persistence mechanism are OPEN. Keep daily/weekly goals separate; they are not leaderboard challenges.

## S18 — Colossal Tree Event
Fully APPROVED and final as a separate event classification, never an ordinary Common–Secret rarity. Final presentation/content (details governed by Master Guide v1.4 §S18):
- Large hero-tree silhouette distinct from ordinary spawns.
- Approximately 20-second pre-spawn warning with ground tremor and visible beam/pillar plus approved strong event audio.
- Five damage/presentation stages: arrival, bark at 70% remaining HP, branches at 40%, roots at 15%, collapse.
- Dramatic collapse/fall; valuable Colossal stump with a visible column beam.
- One Tree of Life hero model and one shared Colossal kit; no per-biome hero variants.
- Existing event HP model uses eligible combined DPS × target time × engagement factor.

Rewards are shared among participants, with individual bonuses based on relative contribution. Repeat completions can reward the same player again. Numeric reward/bonus values and eligibility threshold await updated progression/economy balance. **OPEN:** whether the physical Colossal stump/specimen and Celestial mutation are shared to all eligible participants or remain winner-only, due to the earlier winner-stump rule.

## S19 — Eggs and pets
Egg Shop inclusion and placement are approved. Egg names/mapping:
- Wild — Common
- Enchanted — Uncommon
- Ancient — Rare
- Primal — Legendary
- Mystic — Mythical
- Eternal — Secret

Egg visual designs are not created. Egg contents and pet contents/designs/abilities/passives remain OPEN for owner-led production. Do not add draft suggestions or invented content to this section. Currency, prices, odds and acquisition mechanics remain OPEN.

## S20 — Tap-chop timing
Approved for a later phase after the core is stable. Server-side lag tolerance and anti-autoclick validation remain required.
