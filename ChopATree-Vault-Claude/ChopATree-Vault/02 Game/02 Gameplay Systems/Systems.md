---
title: Systems
tags:
  - game
  - systems
created: 2026-12-12
updated: 2026-12-27
authority: Nugget Concept Master Guide v1.4; owner decisions D39-D63
---

# Gameplay Systems

> [!important] Current authority
> [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]] is the sole design authority. This file is a focused system index and must not introduce alternate numbers or statuses. Design approval is not proof of implementation or verification.

**Server authority:** the server validates and owns tree health, chopping, rewards, stump state, pickups, theft, bat hits, inventory, tree income, purchases, progression, discovery and persistence. Clients send intent and render server-approved state.

## S1 — Spectacle Director (D63)

Initial recommendation: each live server makes one independent **5% Colossal-event roll after every complete 60 minutes of server uptime**. This is server-local, not globally synchronized; confirm scope before implementation. If the roll succeeds and no Colossal is active, the server starts the approved approximately 20-second warning, then spawns one event in **Seraph Haven only** at a dedicated event location. Recommended initial cap: at most one Colossal event may be active per server; confirm this with the event timeout and cleanup rule. A successful roll while one is active is discarded, not queued. The event location and safe clearance marker must be supplied and validated before enabling the scheduler.

## S2 — Per-biome tree-slot spawning (D62-D63)

Each biome has server-owned tree spawn slots; each slot may have at most one living ordinary tree. When the server confirms a tree is destroyed by chopping, that slot's vacancy timer starts immediately for a fixed **15 seconds in every biome**. At zero, the server performs exactly one weighted categorical roll using the six ordinary probabilities in Master Guide §5.6 and Field 03, then spawns a new tree in the same slot. The old source tree is never restored.

The timer is independent from the stump. It continues whether the stump remains uncarried, is picked up/carried, is delivered or expires. Each slot has its own clock. Stump actions never start, stop, reset or delay the timer. The six ordinary outcomes—Common, Uncommon, Rare, Legendary, Mythical and Secret—each have a non-zero probability in every biome and each row totals 100%. Colossal is excluded from this table and uses the separate Seraph Haven hourly event schedule in S1/S18.

The server performs each roll with its own RNG and one shared configuration table for both selection and displayed odds. It must prevent duplicate destruction callbacks from starting duplicate timers or spawning multiple replacements. Do not delete or move an old stump to make room. Safe tree/stump spatial separation and approved tree templates are prerequisites; if they are missing, keep spawning fail-closed.## S3 — Chopping and contribution (D43, D56) — APPROVED
The client sends swing intent only. The server validates axe ownership/tier, cooldown, range and tree state, then applies server-computed damage capped at remaining HP. Ordinary-tree axe eligibility is `axeTier >= treeTier - 1`. A contributor qualifies at `ceil(maximumTreeHP × 0.10)` server-applied damage. The single initial ordinary stump drops at the highest-damage eligible connected contributor; ties use first threshold crossing, then per-tree action sequence for same-tick ties. A player disconnected at reward resolution receives no stump, reward or participation credit. No client damage or overkill is counted.

**Chop echo [DRAFT sound proposal]:**
- Proposed trigger: on Tier 5–6 biome trees, after every fifth server-accepted swing by one player.
- Playback: send the cue only to the player whose accepted swing completed the trigger; play it locally on that player's client.
- Suggested sound: short low woody resonance (approximately 0.4–0.7 seconds) with a subtle airy echo tail, quieter than the normal chop impact.
- Do not parent a replicated sound to Workspace or broadcast the cue to other players.
- This is a sound-design proposal, not a finalized asset or implementation contract.

## S4 — Stump lifecycle (D41, D60, D62) — APPROVED
States: Standing, Dropped, Held and Stored. One stump per player. All stump rarities remain stealable. Stump timers are independent from tree-slot vacancy timers.

- Common/Uncommon/Rare: 60 seconds.
- Legendary, every biome tier: **30 seconds** (D60).
- Mythical/Secret: 20 seconds.
- Colossal/event stump: 20 seconds.

The stump timer starts on Dropped/un-carried, pauses while Held/carried, and resets to a full category lifetime on every later drop. Bat-hit, death, disconnect and out-of-bounds drops use the same behavior. On expiry the stump is destroyed; its source tree does not return. The independent spawn-slot timer still proceeds and may already have produced a replacement tree. The previous stump, if still uncarried, remains a separate object.

A different player's pickup after a bat-hit drop is theft; death/disconnect are not thefts. All state changes, placement and expiry are server-owned.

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

## S10 — Tree income (D49, D56)
Trees produce passive coins per second. Server calculates total plot income and saved/offline accrual. Income uses the lower of the planted tree's own tier and the player's highest owned axe tier. The full rarity-by-mutation matrix is recorded in Master Guide §5.7 and Field 03; distinct mutation types multiply, duplicate copies count once, and the full rarity × size × mutation product × applicable totem modifier is capped at ×40. Config integration and runtime verification remain engineering tasks.

## S11 — Hauling Station and permanent speed progression (D51) — APPROVED
Fixed haul interval: exactly 1.0 second. Integrated permanent progression has levels 0–6; final prices, Speed Points per haul, base WalkSpeed, permanent WalkSpeed curve and 4%-per-stump-tier carry slowdown are in Master Guide §5.9 and Field 06. The old five-station/eight-Run-Multiplier model is superseded. Implementation and physical station asset remain separate status items.

## S12 — Paid Speed products (D51) — DESIGN APPROVED
Existing 2×/4×/6×/8× tiers multiply Speed Points earned per completed one-second haul only. Earned points are permanent. They do not directly multiply WalkSpeed, carrying speed, income, damage or combat. Product IDs, UI, activation and live grants remain gated.

## S13 — Shops and purchase capability
Four physical shop placements are approved: **Axe Shop, Egg Shop, Speed Multiplier Shop and Equipment Shop**. Shop interfaces/windows are not approved. Server-side purchase processing is approved as a capability: resolve item and price on the server, validate eligibility/funds, deduct and grant without yielding or trusting client-supplied values. Item catalogs and prices require owner review unless specifically marked final in the Master Guide.

## S14 — Totems (D45) — LOGIC AND VALUES APPROVED
Totems are hidden biome purchases, not Equipment Shop stock. All six prices, income bonuses, purchase cooldowns and offline extensions are in Master Guide §5.12 and Field 08. Ownership is permanent/per-player, max two copies per totem type, personal cooldown, up to six matching-tier trees per copy, same-tier overlap counts once. Exact map positions/radii and actual coverage remain UNVERIFIED pending spatial validation. Size luck and mutation chance remain removed.

## S15 — Mutations and weather (D49) — MUTATION VALUES APPROVED
Distinct mutation types may coexist and multiply; duplicate copies of the same type count once. The full rarity-specific matrix and ×40 complete-product cap are in Master Guide §5.7 and Field 03. Celestial is exclusive to the Colossal event specimen. Weather luck is a separate size-roll input; base and Luck ×2 size tables are published, while ×1.5/×4/×7 distributions remain OPEN.

## S16 — Tree Index and Pet Index (D46) — TREE INDEX RULES APPROVED
Species and mutation types are separate discovery entries recorded on successful lobby delivery. The launch denominator is frozen/versioned, and rewards at 25/50/75/100% are 30/60/120/240 reward-income minutes. Pet Index presentation is approved; pet contents/designs/abilities/passives, acquisition and values remain owner-led OPEN production. Profile-schema/migration review and runtime verification remain.

## S17 — Global leaderboards (D47) — METRICS APPROVED
Four permanent boards: permanent WalkSpeed; unique stump IDs successfully delivered; qualifying bat-hit thefts successfully delivered subject to D57; current server-calculated planted-tree income per second excluding offline extensions. Equal scores share rank. Permanent counters update only on increase; income writes are throttled to at most one per player per 60 seconds plus join/leave reconciliation. Server-owned OrderedDataStores are the design. Runtime and cross-server behavior remain unverified. No server challenges or seasonal reset.

## S18 — Colossal Tree Event (D48, D61-D63)
Fully APPROVED and final as a separate event classification, never an ordinary Common–Secret rarity. Under D63, its trigger is a 5% server-local roll at each completed 60-minute server-uptime interval; it can spawn only in Seraph Haven. At most one event may be active per server, and a successful roll during an active event is discarded. It does not consume or replace an ordinary tree slot. Final presentation/content (details governed by Master Guide v1.4 §S18):
- Large hero-tree silhouette distinct from ordinary spawns.
- Approximately 20-second pre-spawn warning with ground tremor and visible beam/pillar plus approved strong event audio.
- Five damage/presentation stages: arrival, bark at 70% remaining HP, branches at 40%, roots at 15%, collapse.
- Dramatic collapse/fall; valuable Colossal stump with a visible column beam.
- One Tree of Life hero model and one shared Colossal kit; no per-biome hero variants.
- Existing event HP model uses eligible combined DPS × target time × engagement factor.

Rewards are shared among eligible participants with individual contribution bonuses; the approved 10% event HP threshold, 10 shared income-minutes, up to 20 contribution minutes and idempotent repeat-event rule are in Master Guide §5.13/Field 07. The single Celestial physical specimen drops approximately 1–2 meters in front of the highest-damage eligible connected contributor and remains contestable; it is not auto-awarded. The 15-second delay and six ordinary rarity probability rows are approved by D63. A dedicated Seraph Haven event spawn marker, safe stump/tree clearance, model templates and map compatibility remain OPEN/UNVERIFIED until supplied and tested.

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
