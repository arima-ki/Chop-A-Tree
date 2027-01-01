---
title: Systems
tags:
  - game
  - systems
created: 2026-12-12
updated: 2026-12-29
authority: Nugget Concept Master Guide v1.4; owner decisions D39-D77
---

# Gameplay Systems

> [!important] Current authority
> [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]] is the sole design authority. This file is a focused system index and must not introduce alternate numbers or statuses. Design approval is not proof of implementation or verification.

**Server authority:** the server validates and owns tree health, chopping, rewards, stump state, pickups, theft, bat hits, inventory, tree income, purchases, progression, discovery and persistence. Clients send intent and render server-approved state.

## S1 — Globally synchronized Colossal event director (D64)

At each exact UTC hour boundary (XX:00 UTC), all live servers derive the same global 5% Colossal chance result from the same UTC hour key and fixed server-only deterministic seed. If successful, the same conditional six-variant table selects one biome-native Colossal and every server derives the same global event ID. Each server hosts its own local battle instance at the selected variant's fixed home-biome event anchor; this is not a shared cross-server health pool. The approved approximately 20-second warning begins at XX:00 UTC, and the tree appears after that warning. A failed roll produces no Colossal anywhere for that UTC hour. Local timezone and client device time do not determine the roll.

| Home biome | Colossal variant | Share after success | Actual global chance/hour |
|---|---|---:|---:|
| Woodland | The Mother Tree | 40% | 2.00% |
| Autumn Grove | The Crimson Harvest | 25% | 1.25% |
| Sandstone Valley | The Living Oasis | 15% | 0.75% |
| Crystal Peaks | The Crystal Heart | 10% | 0.50% |
| Twilight Forest | The Nightwing Bloom | 7% | 0.35% |
| Heaven's Garden | Tree of Life | 3% | 0.15% |

Use the global UTC-hour event ID for idempotent per-player reward claims across server hops. A fixed event anchor exists at the far end of each home biome, in front of its gate. Event timeout/abandonment and next-hour cleanup remain OPEN (C47); keep the scheduler disabled until resolved and the six event anchors/models are supplied and validated.

## S2 — Per-biome tree-slot spawning and randomized candidate placement (D62-D64)

Each biome has server-owned logical tree spawn slots; each slot may have at most one living ordinary tree. When the server confirms a tree is destroyed by chopping, that logical slot's vacancy timer starts immediately for a fixed **15 seconds in every biome**. The timer is independent from the stump and continues whether the stump remains uncarried, is picked up/carried, is delivered or expires. Each slot has its own clock. Stump actions never start, stop, reset or delay the timer.

At zero, the server performs exactly one weighted categorical roll using the six ordinary probabilities in Master Guide §5.6 and Field 03. It then selects one random valid candidate marker from the modeler-authored permitted spawn region of that same biome. The logical slot remains the same, but the replacement may appear at a different physical marker. Candidate selection is filtered by the selected model's actual projected footprint and required clearance. Exclude current trees, dropped stumps, players, structures, safe zones, gate routes and fixed Colossal event arenas. The approximate owner target for a Mythical model is 5–20% of usable biome ground area; modeler dimensions and map geometry must validate the actual fit.

If no candidate safely fits at the 15-second point, the slot becomes pending and retries among newly valid candidates. Never delete or move an old stump, overlap it, shrink the tree or silently substitute a different rarity to force a spawn. The repaired map must provide sufficient candidate positions for the intended maximum tree population. Candidate regions, marker density, actual bounds and clearances remain OPEN/UNVERIFIED until map integration and modeler asset inspection. The actual spawn scheduler remains fail-closed until those interfaces exist.

## S3 — Chopping and contribution (D43, D56) — APPROVED
The client sends swing intent only. The server validates axe ownership/tier, cooldown, range and tree state, then applies server-computed damage capped at remaining HP. Ordinary-tree axe eligibility is `axeTier >= treeTier - 1`. A contributor qualifies at `ceil(maximumTreeHP × 0.10)` server-applied damage. The single initial ordinary stump drops at the highest-damage eligible connected contributor; ties use first threshold crossing, then per-tree action sequence for same-tick ties. A player disconnected at reward resolution receives no stump, reward or participation credit. No client damage or overkill is counted.

**Chop echo [DRAFT sound proposal]:**
- Proposed trigger: on Tier 5–6 biome trees, after every fifth server-accepted swing by one player.
- Playback: send the cue only to the player whose accepted swing completed the trigger; play it locally on that player's client.
- Suggested sound: short low woody resonance (approximately 0.4–0.7 seconds) with a subtle airy echo tail, quieter than the normal chop impact.
- Do not parent a replicated sound to Workspace or broadcast the cue to other players.
- This is a sound-design proposal, not a finalized asset or implementation contract.

## S4 — Stump lifecycle (D41, D60, D62, D96) — APPROVED
States: Standing, Dropped, Held and Stored. One stump per player. All stump rarities remain stealable. Stump timers are independent from tree-slot vacancy timers.

- Common/Uncommon/Rare: 60 seconds.
- Legendary, every biome tier: **30 seconds** (D60).
- Mythical/Secret: 20 seconds.
- Colossal/event stump: 20 seconds.

The stump timer starts on Dropped/un-carried, pauses while Held/carried, and resets to a full category lifetime on every later drop. Bat-hit, death, disconnect and out-of-bounds drops all use the same server-owned Dropped transition and start the normal category lifetime. **Disconnect is always a world drop for an undelivered Held stump; it is never inventory recovery.** If lobby delivery already durably committed first, the specimen remains Stored. The first durable transition wins; no specimen is duplicated. Disconnect drops are not thefts. On expiry the stump is destroyed; its source tree does not return. The independent spawn-slot timer still proceeds and may already have produced a replacement tree. The previous stump, if still uncarried, remains a separate object.

A different player's pickup after a bat-hit drop is theft; death/disconnect are not thefts. All state changes, placement and expiry are server-owned. D96 supersedes the disconnect-to-inventory clause originally written under D92 and retires P1-A12.

## S5 — Bat combat
A player may target any other valid player they can see inside a biome, not only a stump carrier. The target may be carrying a stump or not. Lobby and entrance strip are safe; entering a biome ends lobby immunity. Line-of-sight validation is required.

Existing 3-second victim immunity and 2-second thief immunity remain. Immunity blocks all incoming bat attacks during its window, even when the player is not carrying a stump. Only the affected victim/thief receives the corresponding immunity.

If the target carries a stump, a successful hit drops it through S4. If the target carries nothing, no stump transition occurs. Exact range/cone values and immunity-window overlap behavior must come from approved Config/owner decisions; do not infer them from knockback distance.

## S6 — Lobby delivery, inventory and reciprocal exchange (D66)
Entering the lobby automatically stores the carrier's stump into their inventory. No extra delivery interaction is required. The server verifies the lobby-zone transition and performs the inventory update. Delivery itself does not grant coins. D65 uses this automatic storage step in first-time onboarding. After that storage, D66 approves an owner-initiated public lobby floor-drop of one stored stump and a claim by another eligible player into inventory. Repeating separate drops/claims allows players to reciprocate through their own sequence; there is no offer matching or guaranteed return. Drop zone, retrieval, lifetime and server-close return are set by D88 and D89. The handoff is not a theft, another biome delivery, or a Tree Index unlock; D67 requires the original qualifying returner to convert and plant. All specimen movement remains server-owned and duplicate-safe.

## S7 — Branch Converter
Each plot has one planned Branch Converter that converts a delivered stump into a Branch in **3 seconds**. Conversion preserves the specimen's unique identity and qualifying-returner provenance. After conversion, the player places the branch in their plot to enter Pre-planted Branch. The owner/modelers supply the machine asset; implementation and runtime behavior remain unverified.

## S8 — Plots, planting and shovel
Six fixed plots, one owner per plot. A branch placed on valid clear ground in its owner's plot enters **Pre-planted Branch** and does not grow or earn income automatically. Each player receives exactly one permanent inventory Watering Pot; it is not purchasable, upgradeable, consumable, refillable, charge-limited or subject to a gameplay cooldown, and has no water capacity. It cannot be dropped, traded or duplicated. The HUD shows tree name, rarity, acquired mutations and Branch Luck. Branch Luck follows the D77 curve: connected online profile-loaded time at 100%; offline time at 30% up to 8 cumulative offline hours per branch; 9 active-equivalent hours; ceiling ×12.00 (about ×11.70 at 9 hours, D81). It never decays or resets. Every Pre-planted Branch accrues independently; online idle time counts. Mutations may be added only during Pre-planted Branch; missed offline weather/pet mutation checks are not replayed. WaterSeed atomically closes mutation eligibility, captures highest eligible luck and stores one size roll. After the confirmed save, the 2.0-second pour plays, followed by a 2.4-second decelerating silhouette reel. It stops on the saved result and shows the approved size label: Small 2× BIG, Medium 4× BIG, Large 7× HUGE, Gigantic 10× GIGANTIC. These labels are presentation only. On reel stop, the specimen enters Growing, passive income begins, and the 1.2-second full-tree reveal plays. Growing trees cannot receive new mutations. The client never rolls size. A saved Watering state recovers directly to Growing with its stored size and no reroll/full-reel replay. Pre-planted and Growing specimens can be shovel-removed permanently with no return, refund, rollback or restoration; Tree Index history persists. Watering is locked against shovel removal. The first durable state transition wins if watering and shovel requests race. The previous bottom-up layered-slice growth design is rejected; no top-to-bottom layered system is approved. C60 time accounting and save/recovery use the existing session-locked profile writer, with no per-second writes or new DataStore; details are in Data/Remotes and Master Guide §7.2.

## S10 — Tree income (D49, D56)
Only Growing trees produce passive coins per second; income begins when the silhouette reel resolves and the specimen enters Growing. Pre-planted Branches, water-pour and silhouette-roll presentations earn no income. The server calculates total plot income and saved/offline accrual. Income uses the lower of the growing specimen's own tier and the player's highest owned axe tier. The full rarity-by-mutation matrix is recorded in Master Guide §5.7 and Field 03; distinct mutation types multiply, duplicate copies count once, and the full rarity × size × mutation product × applicable totem modifier is capped at ×40. Config integration and runtime verification remain engineering tasks.

## S11 — Hauling Station and permanent speed progression (D51) — APPROVED
Fixed haul interval: exactly 1.0 second. Integrated permanent progression has levels 0–6; final prices, Speed Points per haul, base WalkSpeed, permanent WalkSpeed curve and 4%-per-stump-tier carry slowdown are in Master Guide §5.9 and Field 06. The old five-station/eight-Run-Multiplier model is superseded. Implementation and physical station asset remain separate status items.

## S12 — Paid Speed products (D51) — DESIGN APPROVED
Existing 2×/4×/6×/8× tiers multiply Speed Points earned per completed one-second haul only. Earned points are permanent. They do not directly multiply WalkSpeed, carrying speed, income, damage or combat. Product IDs, UI, activation and live grants remain gated.

## S13 — Shops and purchase capability
Four physical shop placements are approved: **Axe Shop, Egg Shop, Speed Multiplier Shop and Equipment Shop**. Shop interfaces/windows are not approved. Server-side purchase processing is approved as a capability: resolve item and price on the server, validate eligibility/funds, deduct and grant without yielding or trusting client-supplied values. Item catalogs and prices require owner review unless specifically marked final in the Master Guide.

## S14 — Totems (D45) — LOGIC AND VALUES APPROVED
Totems are hidden biome purchases, not Equipment Shop stock. All six prices, income bonuses, purchase cooldowns and offline extensions are in Master Guide §5.12 and Field 08. Ownership is permanent/per-player, max two copies per totem type, personal cooldown, up to six matching-tier trees per copy, same-tier overlap counts once. Exact map positions/radii and actual coverage remain UNVERIFIED pending spatial validation. Size luck and mutation chance remain removed.

## S15 — Mutations and weather (D94-D97) — RULES APPROVED
For ordinary Common-to-Secret trees, each distinct mutation contributes its bonus above ×1.00: MutationFactor = 1 + Σ(m_i − 1). The full ordinary-tree modifier remains capped at ×40. Existing mutation values are unchanged. Each unique specimen may hold one copy of each mutation type; distinct types can coexist.

The server checks the specimen's authoritative mutation set **before** a chance roll. A type already acquired on that Branch is rejected before RNG. A failed chance may retry at a later eligible pulse/opportunity. A successful mutation is permanently attached and cannot be rolled/applied again to that Branch. Weather and pet mutation effects apply only during Pre-planted incubation; accepted watering closes the window and Growing trees cannot receive new mutations. The D95 implementation contract requires a server-side duplicate guard, same-specimen/provider race protection, durable save through the existing profile writer, watering arbitration and a server-fed right-side mutation HUD.

D97 weather windows last 10 minutes. The hourly cycle begins with the 10-minute Bloodmoon event-weather window, followed by five 10-minute ordinary-weather selection windows. Each active weather window runs five player-level mutation checks at elapsed minutes 0, 2, 4, 6 and 8. Each connected, profile-Ready player with an eligible Pre-planted Branch has an 8.183% chance per pulse and can receive at most one successful strike during that event window. The hourly budget includes 2.2776 expected ordinary weather windows and one Bloodmoon window; this yields a 34.7449% success chance per window and 1.1388 expected strikes per player-hour. Failed checks may retry at the next pulse. Before rolling, the server excludes Branches already holding the active weather mutation. After a successful roll, one remaining eligible Branch is selected uniformly. If none is eligible, skip without a chance roll, queue or offline replay. See Field 07 and the D97 calculation report.

Size luck remains separate from mutation income. Watering uses D93's additive external-source formula and normalized weights [80, 15L, 4.5L, 0.5L] / (80 + 20L). Celestial remains the Colossal signature factor ×2.50; further Colossal mutation-income mappings remain governed separately by C61.

## S16 — Tree Index and Pet Index (D46, D67, D92) — TREE INDEX RULES APPROVED
The Tree Index records each distinct **species only** when the qualifying returner has carried the specimen from a biome into the lobby, received the same specimen through delivery/conversion, placed its Branch in their own plot and successfully watered it until it enters Growing and begins passive income. Placement alone does not unlock the species. Mutation discoveries are not Tree Index entries and do not count toward its denominator or milestones. The qualifying-returner identity remains attached to the unique specimen through conversion, planting and growth; a lobby floor-drop/claim does not transfer Index eligibility. Discovery is permanent after later shovel removal. The Index records the tree's base income multiplier only, excluding size, mutations, totems and temporary/player bonuses. Existing launch denominator and milestone rewards remain unchanged. Pet Index presentation is approved; pet content and values remain owner-led OPEN production. Profile-schema/migration review and runtime verification remain.

## S17 — Global leaderboards (D47) — METRICS APPROVED
Four permanent boards: permanent WalkSpeed; unique stump IDs successfully delivered; qualifying bat-hit thefts successfully delivered subject to D57; current server-calculated planted-tree income per second excluding offline extensions. Equal scores share rank. Permanent counters update only on increase; income writes are throttled to at most one per player per 60 seconds plus join/leave reconciliation. Server-owned OrderedDataStores are the design. Runtime and cross-server behavior remain unverified. No server challenges or seasonal reset.

## S18 — Six Colossal Tree Events (D48, D61, D64)

Colossal is an event-only grade above Secret, not an ordinary Common–Secret spawn outcome. One globally synchronized 5% chance is checked at each UTC hour boundary. On success, a conditional six-variant table selects The Mother Tree (Woodland), The Crimson Harvest (Autumn Grove), The Living Oasis (Sandstone Valley), The Crystal Heart (Crystal Peaks), The Nightwing Bloom (Twilight Forest) or Tree of Life (Heaven's Garden). The conditional shares are 40/25/15/10/7/3%; actual global per-hour chances are 2.00/1.25/0.75/0.50/0.35/0.15%.

All servers derive the same event ID and variant, then host separate local instances at the fixed event anchor at the far end of the selected home biome, in front of its gate. Target model footprints grow from 30% to 40% of usable biome area. These are map/modeler targets, not verified measurements. Owner/modelers supply the actual models and anchors; no AI-created assets.

All six Colossal variants enter Pre-planted Branch after conversion and use the same Branch Luck, mutation window, Watering Pot and one-time size roll at watering. D77 supersedes the former fixed-Gigantic size and final specimen factors, while the six Colossal base-income multipliers and Celestial ×2.50 signature factor remain. Icarus' Promise remains the ordinary Heaven's Garden Secret; Tree of Life remains the Heaven's Garden Colossal. Colossal mutation-income mappings beyond Celestial remain OPEN under C61. The ordinary-tree ×40 modifier cap remains unchanged; Colossal remains outside that cap.

The approximately 20-second warning, five event presentation stages (arrival, bark at 70% remaining HP, branches at 40%, roots at 15%, collapse), dramatic fall and visible stump beam remain. **Colossal event HP and intended fight duration remain OPEN** for separate gameplay review; no new HP or damage formula is approved under D64.

D48 shared rewards, 10% eligibility threshold, reward calculation and idempotency rule remain unchanged. D61's one contestable physical specimen per local server event instance still drops approximately 1–2 meters in front of the highest-damage eligible connected contributor; it is not auto-awarded and is not cloned within that instance. The global UTC-hour event ID prevents repeat reward claims across server hops. Colossal stump uncarried lifetime remains 20 seconds under D60.

Event end/abandonment timeout and next-hour overlap behavior remain OPEN (C47). Do not enable the recurring event scheduler until the lifecycle rule, map anchors and model interfaces are settled.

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

## S21 — First-session onboarding and social progression visibility (D65)

For first-time players, the intended onboarding path is: spawn in the lobby facing the front-gate/biome entrance; show the starter Basic Axe (the wooden starter axe), free bat and inventory HUD; highlight the Axe slot until it is selected and the server confirms equip; guide to an available first-biome tree; require the player to chop it; guide pickup/carry to the lobby; use the existing S6 automatic lobby storage; guide to the player's plot; convert the delivered stump into a Branch using the existing 3-second conversion; place it in the plot as a Pre-planted Branch; then use the Watering Pot to begin growth. The tutorial completes only after the server confirms the watering transition into Growing.

After watering the first Pre-planted Branch, the hauling station—positioned on the opposite side of the Branch Converter—is the first optional exploration prompt. The four shops, Tree Index and Pet Index are introduced through contextual optional tips, not a forced tour. Use one objective and one pointer at a time. The first meaningful reward is targeted within 60 seconds; completing the whole chop-to-water loop within 60 seconds is an unverified target requiring route/map/mobile playtesting. First-tree availability must be reliable without cloning trees or bypassing server ownership.

Other players' planted trees are intended as visible social progression. Visitors should be able to see planted specimens and inspect truthful, server-calculated rarity and passive income per second. The exact world/UI inspection presentation remains to be specified; D59 physical pedestals remain rejected.

C49 lobby stump floor-drop/trading and C50 first-tree Large/Gigantic size bonus remain OPEN proposals. D77 specifies that ordinary size rolls occur at watering, but it does not approve a first-tree guarantee or boosted odds. Neither is authorized by S21. No new shop UI, pet content, models, animations or VFX are approved by this onboarding decision.
