---
title: Steal a Stump Master Guide
tags:
  - game
  - master-guide
  - design
version: 1.5
created: 2026-12-15
updated: 2027-01-01
revision: D80–D97 — additive luck/income, final disconnect drop and calibrated weather cadence
supersedes: nugget_concept.pdf (master document v0.3)
source: owner decisions D1-D55, D59-D79 and D89-D96; owner-delegated decisions D56-D58, D63-D64, D70-D88 and D97; D80 tier economy, D93 size luck, D94 mutation income and D97 weather balance
---

# Steal a Stump: Master Guide v1.5

Version 1.5 remains the sole active readable design authority for **Steal a Stump**. D79 (2026-12-29) establishes Branch as the sole player-facing plantable-item identity without changing D77/C58-C60 mechanics. D80 (2026-12-29) changes ordinary biome-tier base income from 125× to 10× per tier and rescales the dependent axe, plot-expansion and totem prices; it supersedes the prior 125× values and dependent price schedules. Egg price bands, Coin-pack worked examples and remaining pet-value calculations require recalculation under D80 and must not be treated as current approved prices. D81-D94 record later Branch Luck, pet-passive, Colossal, lobby floor-stump and owner gameplay clarifications. D93 defines additive external size-luck bonuses. D94 supersedes D49's multiplicative ordinary-mutation income stacking with additive bonus stacking while preserving the approved per-mutation values and ×40 total-tree cap. Their active rules are reflected in the relevant sections and Decisions log. The complete PlaceVersion 80 Luau source baseline was archived in GitHub on 2026-12-31 at commit `aa2e0020469e1782fb6c9c6aac19bdd66cc1b2db` on branch `baseline/rustudio-version-80-2026-12-31`. The Version 80 runtime still contains pre-D79 implementation identifiers. Runtime identity migration remains unimplemented and requires physical profile-shape inspection plus isolated versioned migration tests. No code, physical profile schema, DataStore migration, place, asset or live setting changed in this documentation revision. C61's Colossal mutation product and ×80 complete-modifier ceiling are approved under D84; implementation and LIVE economy validation remain outstanding. D78 tree species identities remain approved. D71 map-source reset and the approved clean Blender rebuild remain in force. No new map geometry, import or runtime validation is claimed by this decision.

Only this guide is the current design authority. Do not use older Master Guide versions or the v0.3 PDF as active specifications. Supporting notes are secondary implementation references and must match this guide; where they differ, this guide and the latest owner-approved Decisions entries win. The Tree Index/Pet Index UI details remain in [[Tree Index, Pet Index and HUD Specification]].

## 0. How to read this guide

**Design status tags**

| Tag                | Meaning                                                                                                                      |
| ------------------ | ---------------------------------------------------------------------------------------------------------------------------- |
| APPROVED           | Decided by the owner, or decided under the owner's full-authority grant of 2026-12-15 (marked "v1.0 decision"). Build to it. |
| DEFERRED           | Parked for after launch. Not built, not designed further.                                                                    |
| REJECTED / REMOVED | Excluded. Do not reintroduce.                                                                                                |
| SCHEDULED          | Work or evidence that is owed and tied to a phase.                                                                           |

**Evidence labels** (for anything built or tested): PASS, FAIL, PARTIAL, SKIP, UNVERIFIED. A design is never evidence. A test is labelled MOCK, STUDIO or LIVE-ONLY.

**Three things stay separate:** design intent (this guide), implementation state (the Roblox place and the code), verification state (test results).

**Production responsibility boundary (D38).** The owner and appointed modelers own creation and in-Studio implementation/placement of all visual assets: 3D models, environment/map geometry, building and shop models, hauling stations, Branch Converters, visual designs, animations and VFX. ChatGPT does not create, redesign, animate, author VFX, import, move or position those assets. ChatGPT owns gameplay and server/client programming, data/remotes, security, technical requirements, and tests. It may inspect owner-provided assets for technical compatibility and connect code to their agreed names, attributes and structure after the owner/modelers have placed them. All code work must align with the owner's asset schedule and supplied designs.

**Tuning rule.** Every number in this guide is a launch value and is APPROVED. Numbers are changed only in `Config`, only after measured playtest data, and only with a recorded decision (Decision Record template). A change to a rule, not just a number, needs the owner. Simulation output in this guide is model output, never playtest data.

**Where facts live.** Rules in section 4, numbers in section 5, purchases in section 6, saves and remotes in section 7, assets in section 8, feel in section 9, growth in section 10, phases in section 11, decisions in section 12, risks in section 13.

## 1. The game

**D79 planting identity.** The player-facing plantable item is a **Branch**: a prepared, viable branch cutting that represents the same unique tree specimen carried home as a stump. The existing converter produces one Branch from one delivered stump in 3 seconds in the background. The Branch inherits the specimen's exact species, biome, rarity, mutations, unique identity and qualifying-returner provenance. No second specimen, random species selection, extra crafting step, new reward, probability change or economy change is introduced. The owner/modelers supply the Branch and Branch Converter visual assets; this guide does not prescribe geometry, palette, materials or animation. All D77/C58-C60 behavior is unchanged.

**Official title:** Steal a Stump. Roblox, PC and mobile, 6 players per server (D35).

**The hook.** Race the server to rare trees, compete for the physical stump, carry it home, convert it to a Branch, hold it in the Pre-planted Branch stage, and water it to begin growth and passive income. Other players' planted trees make rarity and income progress visible; the Tree Index records discoveries. Colossal events add shared spectacle around this extraction loop. D25's earlier one-hero framing is historical and superseded by D64.

**Identity rule.** The physical extraction and stump-theft loop is the product. Tree income, totems and weather exist to give the stump a reason to matter. A system that competes with extraction for attention is cut or deferred.

**The loop.** SEE, WANT, RACE, COMPETE, EXTRACT, SECURE, GROW, UPGRADE, DISCOVER MORE.

| Step | Player moment | System |
|---|---|---|
| SEE | Rare tree beam and one toast | S1 |
| WANT | Glowing stump, an Index gap, a rival's rank | S16, S17 |
| RACE | Run the track; speed matters | S11 |
| COMPETE | Damage race, then bat fights over the stump | S3, S5 |
| EXTRACT | The tree falls and the stump drops | S3, S4 |
| SECURE | Carry the stump across the lobby boundary | S4, S6 |
| GROW | Branch Converter, place as a Pre-planted Branch, manage mutations and Branch Luck, water to begin growth, then earn income per second | S7, S8, S10 |
| DISCOVER | Index entries and global boards | S16, S17 |
| UPGRADE | Axes, training, totems, expansion | S11, S13, S14 |
| DISCOVER MORE | Mutations, species, events, seasons | S15, S18 |

**Loop lengths.** Core loop: chop, fight, carry, deliver, convert, place a Pre-planted Branch, water it, then the growing tree pays every second; about 45 to 130 s per tree for an average player (model estimate). Session loop: hunt rare trees, train, buy the next axe, answer a weather strike. Meta loop: fill the Index and climb the global boards (days to weeks). Return loop: offline earnings (cap 8 h), daily goals, seasons.

**Pillars**
1. See it, want it, race for it.
2. The stump fight: competitive, readable, fair, never harassment.
3. Secure, prepare, water and show off. A stump is worth only what you bring home.
4. Spectacle that survives a phone. Effects scale down, never out.
5. Clear value: three Robux product types, each disclosed and fair, and a satisfying free game.
6. One game, two platforms: same rules, speed and fairness on PC and mobile.

**Originality.** Borrowed conventions: carry-and-steal bases and garden plots. Differentiators: physical extraction, stump provenance (the Notorious mutation), the stump-to-specimen pipeline, the Tree Index, rare-tree spectacles. Avoided: another game's mutation names and the rejected tree heart mechanic.

## 2. What changed in v1.0

This is the change record from the v0.3 PDF. Each row is APPROVED as a v1.0 decision.

| ID | Change | Why |
|---|---|---|
| D18 | Live playtesting was paused by the owner (2026-12-15); subsequent live work remains batch-gated. The owner approved the exact isolated Batch B scope B1–B5 + B10 on 2026-12-16, including two test-place-only publications and exact-key cleanup. This scoped approval does not authorize other batches or production activity. Supersedes D17's "immediate priority" wording. | Owner instruction |
| D19 | A third paid product category is allowed: one Luck Developer Product, 2x size luck, priced in Robux, with required odds disclosure. | Owner grant; section 6.3 |
| D20 | Totems lose size luck and mutation chance. They keep income bonus, plus offline-cap extension on the top two. | Roblox counts coin-bought luck as a paid probability modifier. One compliance surface (the Luck product) is simpler than two. |
| D21 | HISTORICAL — superseded in part by D40 (2026-12-21). The earlier egg/pet deferral is no longer the current production status. Egg Shop placement and egg names are approved; contents and pet production remain OPEN for owner-led definition. | Earlier launch scope; see current D40. |
| D22 | Speed product rules decided (section 6.2). | Was undecided |
| D23 | Coin pack rule decided, value ladder fixed (section 6.4). | Was undecided |
| D24 | Mutation income multipliers and the x40 income ceiling approved at the values in section 5.7. | Was undecided |
| D25 | HISTORICAL — Colossal trees were de-emphasised: Should instead of Must, one hero model, 15% of spectacle successes. | Superseded by D64: six biome-native Colossal variants above Secret and one globally synchronized 5% chance per UTC hour. |
| D26 | HISTORICAL — SUPERSEDED by D74 (2026-12-28). The former ordinary-weather Bloodmoon chance of 20% per hour and non-limited treatment are retired. Bloodmoon is now a separate first-release themed event with its own event weather, Bloodmoon Egg and multiple hatchable event pets. | Was undecided |
| D27 | HISTORICAL — plot capacity baseline: 4 starting trees, 10 expansions of 2, maximum 24. | Superseded by owner-approved D69 (2026-12-28): 8 starting trees, 8 expansions of 4, maximum 40. |
| D28 | Coin balance is capped at 9 quadrillion. | Number precision |
| D29 | Season length 28 days. Limited events run at least 48 hours. | Was undecided |
| D30 | Every v0.3 number that was provisional becomes an APPROVED launch value under the tuning rule above. | No holes |
| D31 | Phase 0 closure rule: two levels, "Accepted for progression" and "Fully accepted" (section 11.2). | Evidence honesty |

D1 to D17 remain as recorded in the vault Decisions note.

## 3. The world

**Lobby and safe zone.** The lobby is an open, natural home area with one continuous grass-and-earth ground plane; checkerboard/tile floors are excluded. Keep the centre open. No visible text, letters, numbers, logos, plaques or decorative writing are permitted. Remove the Steal a Stump title sign, TO THE WOODS sign/arch, circular title/portal feature and round planter/centrepiece. The route begins through a broad natural, unlettered landscape opening followed by the safe entrance strip. The lobby and entrance strip are bat-safe; entering a valid biome area ends lobby immunity immediately. The six fixed plots remain `Plot_01` through `Plot_06`, one player per plot. The approved arrangement is two equal banks of three plots separated by a shared horizontal aisle aligned with the biome route: the pair nearest the biomes is Plot_01/Plot_02, then Plot_03/Plot_04, with Plot_05/Plot_06 nearest spawn (D72). Plot identifiers are Blender hierarchy names only, not visible in-world signs. The lobby spawn plaza remains open and sits at the end of the lobby farthest from the biomes, facing them (D72).

**Plot expansion space (D69-D71).** Each of the six fixed plots starts with 8 planted-tree positions and supports eight sequential +4 expansions, reaching 12, 16, 20, 24, 28, 32, 36 and finally 40 positions. Reserve a separate maximum 40-tree envelope for every plot inside its own ownership boundary. Every neighbouring plot pair must retain a deliberate separation gap, including corners; the gap is not planting capacity. Shared paths, gates, lobby access and circulation must remain outside future expansion modules. The approved lobby arrangement is two equal banks of three plots with the shared horizontal aisle; the eight internal expansion-module shapes and dimensions remain OPEN until measured in the new clean Blender blockout against supplied gameplay-tree bounds and player clearance. Do not derive any dimensions from either retired map GLB. Show initial 8-tree and final 40-tree states for all six plots. Full expansion represents up to 240 potential planted-tree positions across the six-player server; mobile performance at that density remains to be measured.

**Four in-world shop placements are APPROVED:** Axe Shop, Egg Shop, Speed Multiplier Shop, and Equipment Shop. Only their placement is approved. Shop interfaces, layouts, windows, screen designs and interaction presentation are NOT APPROVED. The purchase-processing functionality is approved as an engineering capability, but every item, contents list, price, and currency must be individually owner-approved unless explicitly final elsewhere in this guide. The separate Robux product catalog is not automatically a fifth physical shop; its physical placement/presentation remains OPEN.

**Track and biomes.** The route begins at the open lobby and passes through a broad natural, unlettered entrance threshold and safe entrance strip, then six connected biome areas in this order: Woodland, Autumn Grove, Sandstone Valley, Crystal Peaks, Twilight Forest, Heaven's Garden. No named arch, text-bearing gate or circular portal monument is part of the approved map. The entrance strip is not a valid bat-combat area; bat attacks can target players only within biome areas.

**Totems.** Totems are removed from the Equipment Shop. Each biome has a hidden totem location in its area. A player who discovers the totem location may buy that biome's totem for a fixed coin price. Tier 1's initial purchase cooldown is 2 hours; higher-biome totems have longer cooldowns. Exact prices, higher-tier cooldown durations and ownership/cap rules are OPEN. Higher biomes provide better totems.

**Map production authority (D71).** There is no active source map GLB. The original `ChopATreeTest_Map.glb` and repaired `ChopATreeTest_Map_REPAIRED_launch_6biomes (1).glb` are rejected and removed from the current repository tree. The map must be created from a clean Blender scene under Map Brief v1.8 (D72; `Design/Modeler Handoff/v1.8`). No geometry, transforms, coordinates, hierarchy, markers, anchors or dimensions from the retired GLBs may be reused. The editable `.blend` is the primary working source. A neutral blockout, dimensioned views and measured area report must be submitted for owner approval before detailed modelling. A new GLB is an export deliverable from that approved scene, not an existing source map; Studio scale, collision, walkability and mobile performance remain unverified until a new export is actually imported and tested.

**Asset ownership.** Under D38, the owner and appointed modelers create and place visual assets. Engineering may inspect supplied assets and connect code to their agreed structure; it must not create, move or redesign the assets.

## 4. Systems

The server owns game outcomes, economy, inventory, progression and persistence. The client sends player intent and displays server-authoritative state. OPEN/DRAFT items below are not implementation authorization by themselves.

**S1 Spectacle Director (D64).** Server. At every exact UTC hour boundary (XX:00 UTC), the server derives the one global Colossal roll for that hour from the shared UTC hour key and a fixed server-only branch. The result is identical in every live server; servers do not make independent 5% rolls. The global chance of any Colossal is **5% per UTC hour**. If it succeeds, a second weighted selection chooses one of the six biome-native Colossal variants in §5.13. Every server uses the same hour key, selected variant and event ID, then hosts its own local battle instance at that variant's fixed home-biome event anchor. This is a synchronized schedule, **not one shared cross-server health bar**. The global event ID is derived from the UTC hour key and is the idempotency key for that event's rewards. The approved approximately 20-second arrival warning begins at the hour boundary; the physical tree appears after the warning. A failed roll means no Colossal variant appears anywhere for that UTC hour. The event anchor, clearance and model template must be supplied and validated before the scheduler is enabled. Event timeout/abandonment cleanup is owner-approved under C47/D85-D86; local implementation and cutoff tests remain unverified.

**S2 Per-biome tree-slot spawning (D62-D64).** Every biome has server-owned logical tree spawn slots. Each slot may have at most one living ordinary tree. When a tree is chopped and the server confirms its destruction, that slot's vacancy timer starts immediately and runs for a fixed **15 seconds in every biome**. The timer belongs to the logical slot, not the stump. At zero, the server makes exactly one weighted categorical roll from that biome's six ordinary rarity outcomes in §5.6. It then chooses a random valid ordinary spawn candidate from that biome's modeler-authored candidate-marker region, subject to the selected tree's measured footprint and clearance requirements. The replacement may appear at a different physical marker from the tree that was chopped; the logical slot and its timer remain the same. The original tree is never restored. Each slot has its own timer.

The slot timer continues regardless of whether the old stump remains on the ground, is picked up, is carried, is delivered to the lobby or expires. Stump pickup, delivery and expiry do not start, stop, reset or postpone the 15-second timer. The old stump must not be deleted, moved or absorbed by the replacement. Candidate markers must be distributed throughout the permitted biome area, and the server must exclude occupied positions, stump/drop clearance, other trees, structures, players, gates, protected paths and reserved Colossal event arenas. Larger tree models require larger valid clearances. The owner's approximate Mythical-tree footprint target is **5–20% of the usable biome ground area**; the actual footprint is measured from the supplied model's projected bounds, not guessed from height alone. Exact candidate regions, marker count, model bounds and clearances remain map/modeler dependencies.

If no valid candidate can safely fit the selected tree when the 15-second timer ends, the slot remains pending and retries only among newly valid candidates; it must never overlap or destroy a stump, shrink the model or silently substitute a smaller rarity. The map must provide enough candidate space for the maximum supported tree population. Colossal event anchors are separate, fixed positions at the far end of each home biome, in the designated clearing in front of that biome's gate; ordinary spawn candidates must exclude each Colossal arena.

The ordinary roll selects exactly one of **Common, Uncommon, Rare, Legendary, Mythical or Secret**. Every one of these six categories has a non-zero chance in every biome, and each row totals exactly 100%. **Colossal is not part of this ordinary table**; it is the separate globally synchronized hourly event in S1/S18. The Heaven's Garden ordinary Secret species is **Icarus' Promise** under D68; **Tree of Life** remains reserved for its Colossal variant. Autumn Grove's ordinary Secret species name remains OPEN. The server owns every rarity roll and candidate-position selection, and the same table supplies actual odds and displayed odds.

**S3 Chopping and participation — APPROVED rules (D43, D56).** The client sends swing intent only. The server validates equipped axe ownership/tier, cooldown, range, line of sight where applicable, tree-alive state, biome/event eligibility and payload integrity. For ordinary trees, the equipped axe must be at least one tier below the tree tier (`axeTier >= treeTier - 1`). The server derives damage from Config and applies no more than the tree's remaining HP; client-reported damage and overkill never count. A contributor qualifies at 10% of maximum tree HP, using `ceil(maximumHP × 0.10)` as the integer threshold. Only contributors still connected at reward resolution are eligible. The single initial stump award goes to the eligible connected contributor with the most server-applied damage. An exact tie goes to the contributor who first crossed the 10% threshold; a per-tree server action sequence resolves same-tick ties. A disconnected contributor receives no reward or participation credit. If no eligible connected contributor remains, the stump drops unassigned and follows normal carry/theft/expiry rules. Event-tree eligibility remains governed by its event-specific axe/biome rule. Chop echo remains DRAFT and is outside this economy decision.

**S4 Stump lifecycle.** Stump states remain Standing, Dropped, Held and Stored; one stump per player. All stump rarities remain stealable. The uncarried stump timer and the tree-slot vacancy timer are **separate clocks**.

Current approved stump lifetimes after each drop:
- Common, Uncommon and Rare: 60 seconds.
- Legendary at **every biome tier**: **30 seconds** (D60). This overrides the older Tier 4+ Valuable classification for Legendary.
- Mythical and Secret: 20 seconds.
- Colossal/event stumps and other event-only Valuable stumps: 20 seconds.

The stump timer starts when the stump becomes Dropped/un-carried, stops while Held/carried, and restarts with a fresh full duration on every later drop. Carried time does not count. Bat-hit, death, disconnect and out-of-bounds drops all use the same server-owned Dropped transition and start the stump's normal category lifetime. **Disconnect is a world drop, never inventory recovery:** if lobby delivery has not durably committed when the carrier disconnects, the exact held stump drops into the world at the validated last carrier position or approved fallback. If lobby delivery already durably committed first, the specimen remains Stored. The first durable transition wins; no stump is duplicated. Disconnect drops are not thefts. On expiry, the stump is destroyed; its source tree is not restored. A replacement tree may already have spawned in the independent tree slot. Branches and planted/growing trees are never stealable or transferable through combat. No other player's plot permits state-changing interactions; public viewing remains read-only. D66 adds a separate lobby-only public floor-drop state for already-Stored specimens; it has no timer and stays until claimed or the server closes (D89), so the biome-drop timer does not apply.

**S5 Bats and Greedmark.** Server. A player may bat-hit any other valid player they can see while both are in a valid biome area. The target does not need to be carrying a stump. Players inside the lobby are immune to bat attacks; entering a biome removes that lobby immunity. The entrance strip and lobby are not valid combat areas. Server validation includes cooldown, valid biome boundary, target state, attack range/cone as defined in Config, and **line of sight**. A successful hit applies the approved knockback/ragdoll behavior and drops a stump only when the target is carrying one. The stump is the only stealable specimen; Branches and planted/growing trees cannot be stolen. Bats cannot be used in the lobby, spawn plaza or entrance strip. The hit victim receives 3 seconds of immunity; a thief receives 2 seconds after pickup. Immunity blocks all incoming bat attacks for that player during the active window, even if the player is not carrying a stump. Only the hit victim and the thief receive their respective immunity; this is not a server-wide shield. Exact overlap behavior when the two immunity windows meet remains OPEN.

**S6 Lobby delivery and inventory.** When a carrier enters the lobby, the carried stump is automatically moved into that player's inventory. No extra delivery interaction is required. The server validates the zone transition and atomically stores the stump. Inventory retains the specimen's immutable provenance, including the player who completed its qualifying biome-to-lobby return. Delivery does not directly grant coins and does not itself unlock the Tree Index; under D92, the same qualifying returner must convert the specimen and place its Branch in their own plot, then successfully water it until it enters Growing and begins passive income. Only then is the species recorded in the Tree Index. Mutation discoveries do not count toward the Tree Index. The Index records the tree's base income multiplier only and remains permanent after shovel removal. Line-of-sight validation applies to bat combat, not as a substitute for the lobby-zone delivery check.

**D66 Lobby Stump Floor-Drop (Reciprocal Exchange) — APPROVED concept; details set by D88 and D89 (below).** After S6 has automatically stored a stump, its owner may voluntarily floor-drop that stored specimen as one public claimable object inside the safe lobby. Another player may claim that exact object into their inventory. Players can create a reciprocal item-for-item sequence by voluntarily repeating separate one-item drops and claims; the game does not pair offers, guarantee the return item, reserve an object for a named recipient, provide an offer window, escrow, matching, market listings, item prices or a fairness/value meter. This is a public floor-drop/claim interaction; players decide whether and how to reciprocate. A dropped object may be claimed by another eligible lobby player; the game does not guarantee recovery. Lobby drop/claim is not a biome delivery, theft, Notorious event or theft-leaderboard event, and it does not transfer the original returner's Tree Index eligibility. Only an already-Stored inventory specimen may be dropped; this cannot bypass extraction or lobby delivery. Any implementation must transfer one unique specimen atomically from inventory to one public object and from that object to one claimant, with server authority and duplicate protection.

#### Lobby floor-drop rules (D88, amended by D89 on 2026-12-30)

**Player rules**
- **Where:** on walkable lobby ground, about 4 studs in front of the owner. Not inside a plot and not within 8 studs of the entrance strip. No new map asset is needed.
- **Warning:** every drop asks to confirm: "Anyone can take this. It stays on the floor until someone does." For Mythical, Secret and Colossal, the Drop button must be held for 2 seconds.
- **Label:** species, rarity, owner name, and Notorious if it has it.
- **Retrieve (D89):** a ProximityPrompt is attached to the stump (E on a keyboard, press and hold on a phone). Any player within 8 studs, the owner included, holds it for **5 seconds**. Letting go or walking away restarts the hold. The stump goes straight into that player's Stored list.
- **No time limit (D89):** an unclaimed stump stays on the floor until someone gets it or the server closes. It does not despawn or return by itself, even if the owner leaves.
- **Server closes:** an unclaimed stump returns to its owner's Stored list.
- **Limits:** one floor stump per owner in a server, and at most 24 in a server. A drop over the limit is refused; nothing is ever removed to make room.
- **Full inventory:** there is no stored-stump limit today. If one is approved later, a full player is refused and the stump stays on the floor.
- **Credit:** a retrieval is not a theft, delivery, Notorious step, leaderboard point or Index unlock (D66, D67, D81).
- **Scope:** lobby floor-drops only. Stumps dropped in a biome keep the D60 timers.

**Server rules**
1. **Drop:** remove the specimen from the owner's save and wait for the save to be confirmed; only then create the floor stump. If not confirmed within 10 seconds, put it back and cancel.
2. **Hold check:** the server times the hold itself and accepts it only after 5 seconds (0.2-second tolerance), with the player still in range and their profile loaded. A client can fake a prompt trigger, so the client's hold is never trusted.
3. **Retrieve:** the first valid hold wins. Remove the floor stump and add the specimen to that player in one step, then save at once. Add by specimen ID, so it can never be added twice.
4. **Server close:** take every floor stump off the floor, then queue its return to the owner with `ProfileStore:MessageAsync`. The owner's message handler adds it once, by specimen ID.

- **Known limit:** floor stumps live in server memory. A server crash (not a normal shutdown), or a return message that fails during a DataStore outage, loses the stump. This design has no path that creates a second copy.
- **Needed before adoption:** isolated-data tests, then a two-player LIVE test in the test place covering retrieval, owner leaving and server shutdown.

**S7 Branch Converter and specimen conversion.** One Branch Converter remains scheduled in front of each plot/base. It converts one stump into a Branch in **3 seconds** and works in the background. Conversion preserves the same unique specimen identity and qualifying-returner provenance; it does not duplicate or reroll the specimen. Paid processing skips remain rejected unless separately changed. The converted Branch is then placed in the owner's plot and enters the Pre-planted Branch stage under S8.

**S8 Plots, Pre-planted Branches, Watering Pot and tree growth (D69, D77; C58-C60 finalized 2026-12-29).** There are six fixed plots, one per player. Each plot starts with capacity for 8 planted specimens and has 8 expansion upgrades, each adding 4 capacity, for a maximum of 40. A converted Branch is placed by free placement at any valid point on the ground surface inside its owner's plot; there are no fixed planting pads. Points on plot walls/vertical faces, outside the plot boundary, in the lobby or on any non-ground surface are invalid. The server validates plot ownership, Branch ownership, reach, plot-ground bounds, ground-surface contact, capacity, clear space and the full planted specimen footprint. Successful placement creates a **Pre-planted Branch**; it does not start growth or passive income. Its HUD shows tree name, rarity, acquired mutations and current **Branch Luck**.

Branch Luck starts at ×1.10 and follows §5.6: connected online profile-loaded time counts at 100% (online idle time counts); disconnected time counts at 30% up to 8 cumulative offline hours per specimen; active-equivalent time caps at 9 hours; Branch Luck caps at ×12.00 (the curve reaches about ×11.70 at 9 hours). It never decays or resets. Every Pre-planted Branch accrues independently and simultaneously while the player's profile is Ready; there is no shared timer or one-branch-at-a-time restriction.

Mutations may be added only while a specimen is in Pre-planted Branch. Multiple distinct mutation types may coexist; duplicate copies of the same type count once. Weather and pet mutation effects require a live server and an eligible Pre-planted target. Missed offline weather/pet checks are not replayed on rejoin. Growing specimens cannot receive new mutations.

Every player receives exactly one permanent Watering Pot automatically when their profile successfully loads on first join. The entitlement is irremovable and indestructible, cannot be dropped, traded, sold, consumed, destroyed, replaced or duplicated, and is reconciled after respawn. Watering input is a PC click or mobile tap on any eligible Pre-planted Branch in the player's own plot; the server verifies the permanent entitlement, profile readiness, ownership, range and PrePlanted state.

On the first valid WaterSeed request, the server atomically moves the specimen from PrePlanted to Watering, closes mutation eligibility, captures the D93 additive external-bonus result over Branch Luck, rolls size exactly once using §5.6 and stores the result. The locked result and Watering state must be durably saved before the client begins the reveal. The presentation sequence is: **2.0-second water-pour**, then a **2.4-second decelerating silhouette roll** cycling the four size silhouettes, then the reel stops on the already-locked result and displays its approved label, then a **1.2-second tree reveal/growth presentation**. The timings are initial presentation targets and must be checked on mobile. The visual reel never generates or changes the result.

Approved size announcement labels: Small = **×1**; Medium = **BIG! (income ×1.5)**; Large = **HUGE! (income ×2.5)**; Gigantic = **GIGANTIC! (income ×5)** (D81: each label shows the same size multiplier the grant uses) These are presentation labels only. They do not alter the existing size income factors ×1.00/×1.50/×2.50/×5.00, probability table, physical scale numbers or income formula. The modelers supply the species silhouette/reveal assets and animation; ChatGPT only connects the approved assets to the server-owned result.

When the silhouette reel stops on the stored result, the specimen enters Growing and passive income begins. The 1.2-second reveal presents the full tree at its approved final size; failure or absence of an animation must fall back to the correct static final tree and cannot block income. A player who rejoins during a saved Watering state does not reroll or replay the full reel: the server completes Growing from the persisted size result.

All six Colossal variants use the same Pre-planted Branch, mutation window, Branch Luck, Watering Pot and watering-time size-roll lifecycle. D77 supersedes D64's locked Gigantic size and old fixed final specimen factors. Colossal base-income multipliers and the Celestial event signature factor ×2.50 remain, but size now comes from the watering-time roll. D84 resolves the separate Colossal mutation formula and ×80 complete-modifier ceiling; it remains outside the ordinary-tree ×40 cap.

**Shovel removal (C59 — APPROVED):** a Pre-planted Branch may be shovel-removed. Once the server confirms the durable removal, that specimen is permanently destroyed: no branch, stump, coins, refund, rollback or restoration. It is removed from the active plot and does not consume plot capacity. Tree Index species-discovery history remains permanently recorded; mutation applications are not Tree Index entries. A Growing tree retains the existing shovel-removal/no-return rule. Watering is a locked transition: if shovel removal is durably accepted first, WaterSeed fails; if WaterSeed is durably accepted first and the specimen is Watering/Growing, shovel removal is rejected. The first committed state transition wins.

**Persistence (C60 — APPROVED):** logical specimen fields are `Stage`, `SeedLuck.OnlineSeconds`, `SeedLuck.OfflineSecondsCredited`, `SeedLuck.LastCheckpointAtUnix`, `Watering.AcceptedAtUnix`, `Watering.LockedLuckValue`, `Watering.LockedLuckSource`, `Watering.RolledSize`, and the Growing/Destroyed timestamps needed by the existing profile model. `OfflineSecondsCredited` stores actual disconnected seconds, capped at 28,800; the 0.30 factor is applied by the formula, not pre-applied to the saved value. The active online segment is held in server memory and checkpointed into the existing profile writer; clients never provide time.

Only a successfully Ready/session-locked profile accrues online time. Every Pre-planted Branch accrues independently and simultaneously. On clean leave, flush online seconds and write a trusted server checkpoint. On rejoin, credit the interval since the last successfully saved checkpoint as offline time at 30%, capped by the specimen's remaining eight-hour allowance. If a server crashes and the exact disconnect boundary is unknown, conservatively treat the uncheckpointed gap as offline. This may under-credit an interrupted online interval, but cannot grant more than the approved online-time value or double-credit an interval.

Use the existing single session-locked profile writer. Do not write every second or create a new DataStore. Flush accumulated online seconds through staggered dirty-gated autosave; use the existing save-soon path for Watering acceptance, Growing transition and shovel destruction; save/release on leave; save all profiles in parallel during BindToClose with the existing deadline. A Watering action must durably store mutation lock + luck source/value + one size result before its presentation is acknowledged. A shovel removal must be durably saved before the client receives successful destruction confirmation. On ambiguous save response, retry the same transition/id/result; never reroll or restore an acknowledged destruction. If persistence is unavailable, do not acknowledge the transition as successful. No migration is approved until the actual ProfileSchema is inspected and a versioned migration plan is reviewed.

The old bottom-to-top literal layered-slice system is **REJECTED** and superseded. No top-to-bottom layered-slice alternative is approved. Tree Index history persists after specimen removal.



**S10 Tree income (D56, D77).** Only a specimen that has entered **Growing** after its locked size silhouette has resolved produces coins per second. Pre-planted Branches and the Watering/silhouette-roll presentation do not earn income. A plot's passive income is the sum of its Growing trees. Income accrual and offline credit are server-authoritative. A watered/growing specimen earns using the lower of its own tree tier and the player's highest owned axe tier. Buying a higher axe automatically raises the income tier of already-planted specimens whose own tier is now eligible; the specimen is not rerolled or lost. Distinct mutation bonuses stack additively above ×1.00 as defined in §5.7. Index base-income display remains a reference value, not the player's effective income.

**S11 Hauling Station and permanent speed progression (D51).** One player-owned station. One completed haul interval is exactly 1.0 second and is fixed; upgrades never shorten it. The integrated progression has six upgrade levels. The final price/output/base-speed table is in §5.9. Upgrades affect normal movement, permanent progression and haul output. Carrying movement uses the permanent WalkSpeed curve with the approved tier-based slowdown in §5.9. Run Multiplier and Speed Points are not a separate upgrade track.

**S12 Speed products (D22/D51).** Existing tiers, prices, 60-active-minute duration and stored-time behavior remain unchanged. A paid 2×/4×/6×/8× tier multiplies Speed Points earned on each completed one-second haul only. It does not directly multiply current WalkSpeed, carrying speed, income, damage or combat outcomes. Points earned during paid time become permanent progression. The server calculates all points; the client cannot choose or grant a multiplier. Purchase UI and live activation remain separately gated.

**S13 Shops and purchases.** Four in-world shop placements are approved: Axe Shop, Egg Shop, Speed Multiplier Shop, Equipment Shop. Shop interfaces are not approved. The server-side purchase capability is approved: server resolves the item and price, checks eligibility and funds, deducts and grants atomically without trusting client-supplied amounts. Axe prices, hauling progression prices and the D52 coin-pack grant formula are finalized design values; other item lists/prices remain pending owner review. Product IDs, activation and live grants remain separately gated. Totems are not Equipment Shop stock; they are found in biome locations.

**S14 Totems (D45).** Totems remain hidden in their matching biomes and are purchased there with coins. Ownership and purchase cooldowns are per-player. A purchased copy is permanent; each player may own up to two copies of each biome totem. The cooldown starts after purchase and is personal per totem. Final prices, income bonuses and cooldowns are in §5.12. Each copy can affect up to six matching-tier trees in the owner's plot when those trees are within its configured coverage radius. Same-tier overlap counts once per tree. Totem bonuses are personal and do not affect another player's plot. Offline extensions do not add; only the highest owned extension applies, for a maximum 10-hour offline-credit window. Size luck and mutation chance remain removed. Exact world positions and radius dimensions require later spatial validation against the new owner-approved Blender blockout and later validated map export.

**S15 Mutations and weather (D24, D49, D57, D77, D84, D94, D95, D97).** A specimen may carry multiple distinct mutation types, but each type may be applied only once. Every successful distinct application remains permanently attached to that specimen. New weather- and pet-sourced mutation applications are allowed only while the specimen is a Pre-planted Branch; accepted watering closes the mutation window, and a Growing tree cannot be struck or mutated. A repeat hit for a mutation already present is ignored and cannot add another copy. Weather/pet checks require a live server; missed offline checks are not replayed after rejoin. Notorious qualification remains based on the existing D57 stump-theft count, but its mutation is attached when the qualifying Branch first enters Pre-planted state, not at lobby delivery, so all new mutation attachment follows the Pre-planted-only rule. The ordinary rarity-specific values are in §5.7 and apply to Common through Secret trees. D95 requires server-side duplicate prevention, serialized mutation/watering transitions, durable mutation persistence and a server-truth incubation HUD; D97 controls weather-window and pulse cadence.

Ordinary-tree income uses `rarity × size × additive mutation factor × (1 + applicable totem bonus)`, with the entire result capped at ×40. The mutation factor is `1 + Σ(each distinct mutation multiplier − 1)`. **Colossal income is the approved D84 exception:** multiply the variant base, the single size rolled at watering, Celestial ×2.50 and the product of each distinct acquired Colossal-eligible mutation multiplier; cap the complete Colossal modifier at ×80. Weather/stump mutations use their Secret-column values; the nine pet-sourced mutations use their D94 fixed values. Colossal excludes totems and remains outside the ordinary-tree ×40 cap. D94's additive formula applies to ordinary Common-to-Secret trees and does not replace D84.

Notorious eligibility is earned when one stump accumulates two qualifying steals while it is still in the biome chain (D57/D81). A qualifying steal is a successful bat-hit transfer of that stump; the stump may be dropped and carried again inside the biome between steals. The count stays with the specimen. Under D94, the Notorious mutation is attached when the qualifying Branch first enters Pre-planted state, not at lobby delivery, so its application follows the same mutation window as other new mutations. Each unordered player pair contributes at most one counted theft per rolling 30-minute period, in either direction; physical theft remains possible during the cooldown, but Notorious and leaderboard progression credit do not increase. Weather size luck remains separate from mutation income.



**S16 Tree Index and Pet Index (D46, D67, D77, D92).** The Tree Index records each distinct species only after the qualifying specimen reaches Growing and begins passive income. The same player who carries a specimen from a biome into the lobby, receives its automatic lobby storage, converts it to a Branch, places it in their own plot and waters it is the qualifying returner. Placement alone does not unlock the species. Mutation discoveries do not count toward the Tree Index and are excluded from the completion denominator. The qualifying-returner identity remains attached to the unique specimen through Branch conversion, planting and growth; a lobby floor-drop/claim never transfers it. Another player may claim, convert, place and grow an exchanged specimen for normal gameplay, but does not receive Index credit from it unless they were the original qualifying returner. First-discovery UTC timestamp is written at the server-confirmed Growing/income transition and is never overwritten. The Index records the species' base income multiplier only, excluding size, mutations, totems and temporary/player bonuses. Species discovery remains permanently recorded after shovel removal. The launch denominator is frozen to the approved launch species catalogue; each distinct species counts once. The 25%, 50%, 75% and 100% rewards use species-only completion. Later additions use a new versioned collection and do not reduce prior completion or reset earned claims. Milestone rewards remain 30, 60, 120 and 240 minutes of reward-income basis respectively; `rewardCoins = floor(rewardIncomeBasisPerSecond × 60 × rewardMinutes)`, where reward-income basis is the greater of current total passive income and base income for the player's highest owned axe tier. Free rewards are clipped to available room under the 9-quadrillion balance cap and are not queued. Pet Index presentation remains approved; pet content, species, abilities, passive values, hatch contents and designs remain owner-led OPEN production.

**S17 Global leaderboards (D47).** Four permanent global boards remain: highest permanent WalkSpeed, most stumps carried, most stumps stolen and highest current passive income (coins/second). Speed uses the D51 permanent WalkSpeed curve, excluding temporary paid-time multiplier and carrying slowdown; points permanently earned during paid time remain part of the player's actual progression. Carried count increases once per player per unique stump ID after successful lobby delivery. Stolen count increases only after a valid bat-hit transfer and successful lobby delivery, subject to D57. Passive income is the current server-calculated total of planted-tree income, including rarity, size, mutation and applicable totem modifiers, but excluding offline extensions. Equal scores share rank. Permanent counters update only on increase; current income is refreshed after relevant plot changes and throttled to at most one write per player per 60 seconds, plus join/leave reconciliation. Use server-owned global OrderedDataStores. No server challenges or seasonal reset.

**S18 Event types.**

**Six Colossal Tree Events — APPROVED (D64), event-only grade above Secret.** The six variants and all rarity/income/event-HP values are detailed in §5.13. Each UTC hour has one globally synchronized 5% chance roll. If it succeeds, the conditional variant table selects one result; every live server derives the same result and event ID and spawns its own local battle copy at the fixed home-biome event anchor. There is no per-server independent reroll and no shared cross-server health bar. The six event variants are:

- Woodland — **The Mother Tree**.
- Autumn Grove — **The Crimson Harvest**.
- Sandstone Valley — **The Living Oasis**.
- Crystal Peaks — **The Crystal Heart**.
- Twilight Forest — **The Nightwing Bloom**.
- Heaven's Garden — **Tree of Life**, the rarest and highest-income Colossal.

Colossal is never an ordinary Common-to-Secret spawn outcome. Icarus' Promise is the Heaven's Garden ordinary Secret species; Tree of Life remains the Heaven's Garden Colossal. Each variant has a fixed event anchor at the far end of its biome, just before the far natural edge of the biome. Target projected footprint grows from 30% of usable biome area in Woodland to 40% in Heaven's Garden. Owner/modelers provide the actual models, anchors and clearance; no assets or map placements are generated by AI.

The approximately 20-second warning, five presentation stages (arrival, bark at 70% remaining, branches at 40%, roots at 15%, collapse), dramatic fall and visible stump beam remain. Colossal event health and fight duration remain OPEN in §5.13 and are not inferred from ordinary tree values.

**Colossal rewards (D48, D61, D64).** The existing 10% maximum event HP contribution threshold, connected-at-resolution requirement, shared 10 income-minute base reward, up-to-20-minute contribution bonus and reward formula remain unchanged. One physical event specimen per local server event instance is dropped approximately 1–2 meters in front of the highest-damage eligible connected contributor using D43 tie-break; it remains contestable, is not auto-awarded and is never cloned within that instance. The global UTC-hour event ID prevents a player from claiming the same event's rewards more than once across server hops. Colossal stump uncarried lifetime remains 20 seconds.

The D85/D86 event-end and next-hour cleanup behavior is owner-approved under C47; keep the scheduler fail-closed until cutoff enforcement and idempotent cleanup are implemented and verified.

Other event types retain their separately marked statuses.



**S19 Eggs and pets.** Egg Shop is officially included and its placement is approved. Approved egg category names and rarity mapping: Wild—Common; Enchanted—Uncommon; Ancient—Rare; Primal—Legendary; Mystic—Mythical; Eternal—Secret. Egg names and category mappings are approved. Egg visual designs do not exist yet. Egg contents and pet contents/designs/abilities/passives are OPEN for owner-led production. Do not invent or add draft content suggestions in this section. The six-tier rarity ladder also applies to pets. Egg/pet currency, price, odds and specific acquisition details remain OPEN pending the owner's content and policy decisions.

**S20 Tap-chop timing.** Approved for a later phase after the core is stable. Server-side lag tolerance and anti-autoclick checks remain required.

## 5. Economy

All coin figures are in model units. Under D80, a Tier 1 Common Small tree pays 1 coin per second and each biome tier pays **10×** the previous tier: 1, 10, 100, 1,000, 10,000 and 100,000 coins per second.

### 5.1 Principles
Trees are the engine; income comes only from Growing trees. One currency; coins buy approved items. The ordinary Egg Shop is the explicitly approved randomized Coin-purchase exception under D75 and must follow the Paid Random Item policy gate in §6.3. Visual rarity is not economic rarity: explicit multipliers and caps govern value. Passive income rewards specimen quality and is never the only way to progress.

### 5.2 Sources and sinks

**Sources:** planted-tree passive income (online/offline), approved goal rewards, shared event reward pools and approved coin products.

**Sinks:** coin-only axe purchases, integrated six-level permanent hauling/speed progression, hidden biome totems, plot expansion and approved shop purchases. The **ordinary Egg Shop is an approved randomized coin-purchase exception** under D75: it uses existing Coins and approved pet hatch tables. No separate currency is created. Since Coin Developer Products can supply Coins, ordinary egg hatching is a Paid Random Item under §6.3 and Field 13.

A late-game sink gap remains an accepted watch item (R3).

### 5.3 Formulas (t = biome tier 1 to 6)

- Common Small base income rate: `R(t) = 10^(t-1)` coins per second. Under D80, the adjacent-tier ratio is 10×, not 125×.
- Tree income: `R(t) × rarityMultiplier × sizeMultiplier × MutationFactor × (1 + applicable totem income bonus)`, where `MutationFactor = 1 + Σ(m_i − 1)` for each distinct mutation. Mutation bonuses add above ×1.00; do not multiply mutation factors together. The approved individual rarity-specific and pet-sourced values remain in §5.7. Apply the existing ×40 cap to the complete ordinary-tree modifier after combining rarity, size, mutation and totem.
- Tree HP: `50 × 3^(t-1)`. Axe damage: `10 × 3^(axeTier-1)`. Swing cooldown: 0.6 s unless a later approved latency-tolerance rule changes the effective server validation.
- **D80 cross-biome value rule:** the top of the ordinary/event value range in biome N must exceed a typical Mythical tree in biome N+1. The comparison is a top-of-range rule only: a best Secret can reach ×40 against a typical Mythical at ×35; a typical Secret does not automatically exceed the next biome's typical Mythical. D80's original Tree of Life Colossal reference ×53.1 used D64's fixed-Gigantic assumption. D77 superseded that assumption; D84's current check uses the per-specimen rolled-size formula and applies the ×80 cap before averaging. At nine-hour Branch Luck, a Woodland Colossal with one Stormbark has expected capped modifier ×46.86 versus the next-biome typical Mythical ×35; Gilded alone has expected capped modifier ×29.85 and does not exceed it.
- Size odds use the normalized size table in §5.6. Under D93, all active eligible external size-luck bonuses add above the Branch Luck base: `L_final = L_branch × [1 + (L_weather − 1) + (L_pet − 1) + (L_paid − 1) + (L_event − 1)]`; inactive sources contribute ×1.00 and active paid Luck ×2.00 adds +1.00 to the external bonus sum. The former max-source odds examples are historical and must be recalculated from the combined formula before being displayed or used in economy simulations.
- Displayed odds "1 in N" must be derived from the actual server spawn/size/mutation probability tables and updated when those tables change.
- Permanent speed progression is one integrated six-level system with the fixed 1-second haul interval. The old SP/station-rate/effective-Run-Multiplier formula is superseded. The final movement-speed curve, haul output per cycle and carrying-speed calculation must be entered with the final six-level Config table before implementation. The previously established 48 WalkSpeed ceiling remains unless a later owner decision changes it.
- Stump carry slow-down remains active on top of upgraded speed. Its exact application/formula must be reconciled with the new integrated speed curve before implementation; do not assume the old `speed × (1 - 0.04 × tier)` formula is the final D51 implementation formula.
- Offline credit = total approved tree income × min(time away, 8 h + approved totem extension), with the existing server-side cap and balance safety.

### 5.4 Plot expansion (D69 capacity; D70 calculated price schedule)
Each plot starts with capacity for **8 planted trees**. There are **8 expansion upgrades**, each adding **4 trees**, for a maximum capacity of **40 planted trees per plot**. Capacity after each state: 8, 12, 16, 20, 24, 28, 32, 36 and 40.

**D80 re-scaled plot-expansion prices (Coins):**

| Upgrade | Capacity | Expected axe stage (reference only) | D80 price |
|---:|---:|---|---:|
| 1 | 8 → 12 | Stone (T2) | 19,000 |
| 2 | 12 → 16 | Stone (T2) | 19,000 |
| 3 | 16 → 20 | Arcane (T3) | 580,000 |
| 4 | 20 → 24 | Arcane (T3) | 720,000 |
| 5 | 24 → 28 | Obsidian (T4) | 12,000,000 |
| 6 | 28 → 32 | Supreme (T5) | 170,000,000 |
| 7 | 32 → 36 | Amber (T6) | 2,300,000,000 |
| 8 | 36 → 40 | Amber (T6) | 2,600,000,000 |

**D80 pricing status.** These are the delegated, re-scaled prices. They apply the 10× biome-tier base-income progression and replace the prior D70 schedule, which was based on 125× tier growth. D80's scaling preserves the original time-to-afford targets. The expected axe stage remains a pricing reference, not a hard unlock or purchase gate. The eight upgrades total **5,083,338,000 coins**. Historical D70 affordability and payback outputs must not be used as current model results. Purchase handling, coin deduction and client UI remain separate implementation work; no purchase handler is authorized by this specification.

### 5.5 Tiers
| Tier | Biome | Tree HP | Base rate per second (Common, Small) |
|---|---|---|---|
| 1 | Woodland | 50 | 1 |
| 2 | Autumn Grove | 150 | 10 |
| 3 | Sandstone Valley | 450 | 100 |
| 4 | Crystal Peaks | 1,350 | 1,000 |
| 5 | Twilight Forest | 4,050 | 10,000 |
| 6 | Heaven's Garden | 12,150 | 100,000 |

### 5.6 Tree and pet rarity tiers, sizes (D39, D58)

The approved ordinary rarity order for trees and pets is:

**Common → Uncommon → Rare → Legendary → Mythical → Secret**

Secret is the highest ordinary rarity. The finalized tree HP and base-income multipliers remain:

| Ordinary rarity | Tree HP multiplier | Base-income multiplier |
|---|---:|---:|
| Common | ×1.00 | ×1.00 |
| Uncommon | ×1.25 | ×1.25 |
| Rare | ×1.50 | ×1.75 |
| Legendary | ×2.00 | ×2.50 |
| Mythical | ×3.00 | ×3.50 |
| Secret | ×4.00 | ×5.00 |

**Per-biome ordinary tree replacement probabilities (D63):** the table is the chance of each exact ordinary rarity when one vacant tree slot completes its 15-second timer. Each roll returns exactly one result; the percentages are not independent checks.

| Biome tier | Biome | Delay | Common | Uncommon | Rare | Legendary | Mythical | Secret | Total |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | Woodland | 15 s | 61.000% | 25.000% | 10.000% | 3.000% | 0.900% | 0.100% | 100.000% |
| 2 | Autumn Grove | 15 s | 59.942% | 25.303% | 10.425% | 3.221% | 0.995% | 0.114% | 100.000% |
| 3 | Sandstone Valley | 15 s | 58.892% | 25.584% | 10.848% | 3.450% | 1.097% | 0.129% | 100.000% |
| 4 | Crystal Peaks | 15 s | 57.852% | 25.844% | 11.268% | 3.685% | 1.205% | 0.146% | 100.000% |
| 5 | Twilight Forest | 15 s | 56.823% | 26.083% | 11.685% | 3.926% | 1.319% | 0.164% | 100.000% |
| 6 | Heaven's Garden | 15 s | 55.803% | 26.301% | 12.098% | 4.174% | 1.440% | 0.184% | 100.000% |

**Calculation method.** D58's previous Common-to-Secret values are reused only as the Tier 1 calibration weights, not as one global spawn table: B = [61, 25, 10, 3, 0.9, 0.1]. For biome tier b = 1..6, set F(b) = 1 + 0.03 × (b − 1). For rarity index r = 0..5 (Common = 0, Secret = 5), calculate rawWeight(b,r) = B(r) × F(b)^r, then normalize: P(b,r) = 100 × rawWeight(b,r) / sum(all six raw weights in biome b). The five non-Common results are rounded to 0.001 percentage point; Common is the remainder so the displayed row totals exactly 100.000%.

**Server roll precision.** Store the six probabilities as integer tickets out of **100,000** (ticketCount = percentage × 1,000). Sum the ticket counts in each row and assert the total is exactly 100,000. Use one server-owned Random draw from 1 to 100,000 and cumulative ticket ranges to select one rarity. The same data source must supply the odds display. Do not run six separate percentage checks, roll on the client, or silently substitute another rarity when an approved template is missing.

**Rarity chase interpretation.** A chance is per completed tree-slot replacement roll, not a guaranteed number of minutes. For an outcome with per-roll chance p, P(at least one after n replacement rolls) = 1 − (1 − p)^n; the 90th-percentile roll count is ceil(log(0.10) / log(1 − p)), and the 99th percentile uses 0.01. For example, Secret is 1 in 1,000 at Woodland (p90 2,302 rolls; p99 4,603) and about 1 in 543 at Heaven's Garden (p90 1,251; p99 2,501). These are replacement-roll counts, not hours; actual time depends on how quickly players chop trees and how many spawn slots are active.

**Colossal is separate.** It is not a seventh ordinary rarity and is excluded from every row above. D64 replaces the old server-local check: the one global 5% roll is derived at each exact UTC hour boundary, then a conditional six-variant table chooses the home biome. The chance of each variant per UTC hour is shown in §5.13; the six chances sum to 5%.

Pet hatch probabilities, species and pet-benefit multipliers remain owner-led OPEN production; no pet odds or benefits are inferred from tree spawns.

| Size | Income multiplier | Base probability (Luck ×1) | Luck ×2 probability |
|---|---:|---:|---:|
| Small | ×1.00 | 80.0% | 66.7% |
| Medium | ×1.50 | 15.0% | 25.0% |
| Large | ×2.50 | 4.5% | 7.5% |
| Gigantic | ×5.00 | 0.5% | 0.8% |

Base size probabilities remain Small 80%, Medium 15%, Large 4.5% and Gigantic 0.5%. Size is rolled exactly once when a Pre-planted Branch is watered, not when it is placed. Branch Luck is finalized under D77.

Let A be cumulative connected online minutes while the specimen remains Pre-planted and the player's profile is loaded in a live game server. Online idle time counts; no movement or input detector is required. Let O be cumulative disconnected/offline minutes during the same stage, capped at 480 minutes (8 hours) per specimen.

Active-equivalent time T = min(540, A + 0.30 × min(O, 480)).

Branch Luck is continuous and has diminishing growth rates (D81 curve):

L_branch(T) = 1.10 + 10.90 × (1 − e^(−T / 150)), for 0 ≤ T ≤ 540 minutes.

L_branch is capped at ×12.00. The curve reaches ×11.70 at T = 540, so the cap is a safety ceiling only.

| Time example | A online min | O offline min | T | Branch Luck | Expected size factor |
|---|---:|---:|---:|---:|---:|
| Just placed | 0 | 0 | 0 | ×1.10 | ×1.18 |
| 20 minutes online | 20 | 0 | 20 | ×2.46 | ×1.31 |
| 1 hour online | 60 | 0 | 60 | ×4.69 | ×1.44 |
| 2 hours online | 120 | 0 | 120 | ×7.10 | ×1.52 |
| 8 hours offline | 0 | 480 | 144 | ×7.83 | ×1.54 |
| 1 hour online + 8 hours offline | 60 | 480 | 204 | ×9.20 | ×1.57 |
| 4 hours online | 240 | 0 | 240 | ×9.80 | ×1.58 |
| 9 hours online | 540 | 0 | 540 | ×11.70 | ×1.61 |

Compared with the just-placed value (×1.10, factor ×1.18): 1 hour online adds 22.4%, 9 hours online adds 36.6%, and 8 offline hours add 30.8%.
| 24 hours offline | 0 | 480 credited | 144 | ×2.30 |

The offline allowance is cumulative per branch and cannot refresh by reconnecting. Online and offline minutes accumulate across sessions. Branch Luck never decays or resets. Displayed Branch Luck is rounded to two decimals; the server uses full precision. The client never supplies elapsed time or luck. C60 approves the logical fields OnlineSeconds, actual OfflineSecondsCredited (max 28,800), LastCheckpointAtUnix and the saved Watering result fields, plus conservative offline treatment of an unknown crash gap and the existing session-locked writer/save strategy. Before code, inspect the actual ProfileSchema/ProfileStore and map these logical fields to the real schema; prepare an additive versioned migration only if the inspected schema requires it.

For effective size-luck value L_final, multiply only the non-Small weights, then normalize:

Weights = [80, 15 × L_final, 4.5 × L_final, 0.5 × L_final]
Total = 80 + 20 × L_final
Probability(size) = that size's weight / Total

**D93 additive external-bonus stacking rule (owner-approved 2027-01-01):** Additive external-bonus stacking (D93): Branch Luck is the base multiplier. Each external source contributes only its bonus above ×1.00, so `L_final = L_branch × [1 + (L_weather − 1) + (L_pet − 1) + (L_paid − 1) + (L_event − 1)]`. Inactive/unavailable sources contribute ×1.00 (zero added bonus); active paid Luck ×2.00 adds +1.00, so by itself it doubles Branch Luck. Do not multiply the external multipliers together. The server captures and locks the full-precision result at accepted watering and stores it with the single size result. This is a hybrid additive model, not a flat sum of the Branch base and external multipliers. The existing normalized weights remain `[80, 15 × L_final, 4.5 × L_final, 0.5 × L_final]`, with total `80 + 20 × L_final`. The probability function remains normalized for every positive finite `L_final`. As `L_final` grows, Large-or-Gigantic approaches 25%, Gigantic approaches 2.5%, and expected size factor approaches ×1.8125. These are mathematical bounds, not a balance target. Recalculate displayed odds and economy simulations from the D93 formula before release.

**D93 weather-only odds examples.** These examples assume that the named weather is the only active external size-luck source; pet, paid and event bonuses are ×1.00. The same formula also supports simultaneous sources. Probabilities are rounded to two decimal places.

| Weather source | Multiplier | Branch state | L_final | Small | Medium | Large | Gigantic |
|---|---:|---|---:|---:|---:|---:|---:|
| Galewind | ×1.50 | Fresh | ×1.65 | 70.80% | 21.90% | 6.57% | 0.73% |
| Galewind | ×1.50 | 9h online | ×17.5533 | 18.56% | 61.08% | 18.32% | 2.04% |
| Midas Rain | ×2.00 | Fresh | ×2.20 | 64.52% | 26.61% | 7.98% | 0.89% |
| Midas Rain | ×2.00 | 9h online | ×23.4043 | 14.60% | 64.05% | 19.22% | 2.14% |
| Thunderstorm | ×4.00 | Fresh | ×4.40 | 47.62% | 39.29% | 11.79% | 1.31% |
| Thunderstorm | ×4.00 | 9h online | ×46.8087 | 7.87% | 69.10% | 20.73% | 2.30% |
| Bloodmoon | ×7.00 | Fresh | ×7.70 | 34.19% | 49.36% | 14.81% | 1.65% |
| Bloodmoon | ×7.00 | 9h online | ×81.9152 | 4.66% | 71.51% | 21.45% | 2.38% |

**D93 worked example (illustrative):** Branch Luck ×7.99, Weather ×1.25, Pet ×1.50, paid Luck ×2.00 and Event ×1.30. External bonus sum = 0.25 + 0.50 + 1.00 + 0.30 = 2.05; the bracket is therefore 1 + 2.05 = 3.05. `L_final = 7.99 × 3.05 = ×24.3695`. Using the unchanged normalized weights gives Small **14.10%**, Medium **64.43%**, Large **19.33%** and Gigantic **2.15%** (rounding may make the displayed total differ slightly from 100%). Expected size factor is approximately **×1.698**. This is a worked formula example, not a target balance or a verified runtime output.

| Luck source at size roll | Chance Large or Gigantic | Expected size factor |
|---|---:|---:|
| Branch just placed ×1.10 | 5.39% | ×1.1752 |
| 20 min online ×2.46 | 9.52% | ×1.3095 |
| 1 h online ×4.69 | 13.50% | ×1.4387 |
| 8 h offline ×7.83 | 16.54% | ×1.5377 |
| 9 h online ×11.70 | 18.63% | ×1.6055 |

These are probability/expected-value calculations, not guarantees for an individual specimen. Expected size factor rises about 20.5% from initial Branch Luck to the online cap. Eight offline hours alone raise it about 10.4% from initial Branch Luck.

The paid Luck product contributes its ×2 multiplier to the combined D92 stack only for a watering transaction accepted while the boost is active. It does not alter mutation chance, tree-spawn chance, movement or combat. The same probability function must power both the server roll and any displayed odds.



### Watering-to-Growing silhouette-roll presentation (D77 C58 — APPROVED)

Size is rolled and durably stored by the server once when WaterSeed is accepted. The client does not roll again. After the 2.0-second water-pour completes, a 2.4-second size-reel presentation cycles the specimen's four size silhouettes at a fast rate, then progressively slows and stops exactly on the server-stored result. It displays the matching size announcement: Small **2× BIG!**; Medium **4× BIG!**; Large **7× HUGE!**; Gigantic **10× GIGANTIC!**. After the reel stops, the specimen enters Growing, passive income begins, and the 1.2-second full-tree reveal plays at the final owner/modeler-approved scale.

The announcement strings are presentation copy only; size income multipliers and normalized probabilities remain unchanged. The 2.4-second roll and 1.2-second reveal are initial owner-approved timing targets for mobile validation. The uploaded reference clip visibly shows a compact central light/ring contraction and flash followed by a tree reveal; intermediate silhouette changes are not individually clear at the clip's captured resolution. The silhouette-cycle requirement is based on the owner's explicit description. Do not copy the reference game's rarity text, 1/n odds, luck, currency, XP, prices or reward mechanics.

The client animates only the server-confirmed result. Silhouette cycling is presentation, not a second RNG process. A missing/failed animation falls back to the final tree/size display; it never blocks the Growing transition or income. Reduced-motion settings may replace cycling with a short fade to the already-locked result. Modelers supply the four size silhouettes/reveal animation and the final tree visuals; engineering must not create or redesign them.

### C60 Branch Luck accounting, profile saving and recovery — APPROVED

Per specimen, persist cumulative connected online seconds, cumulative actual disconnected seconds credited (0–28,800), and the last successfully saved server timestamp. Hold the current connected-session segment in server memory and add its elapsed time to each eligible Pre-planted Branch while the player's profile is Ready. Online idle time counts. Offline seconds are not pre-multiplied; the approved Branch Luck formula applies the 0.30 factor. Every branch has its own offline cap and grows its own clock concurrently.

On clean leave, flush the active online segment and checkpoint the profile. On successful profile load/rejoin, compute disconnected elapsed time from the last successfully saved checkpoint, credit only the remaining offline allowance, and reset the checkpoint to the current trusted server time. If the previous server crashed, treat the uncheckpointed gap conservatively as offline; never infer online activity from a client timestamp. Do not accrue while profile load is pending/failed/locked or after Watering begins.

Use the existing ProfileStore/session-lock module and one profile writer. Staggered dirty-gated autosave checkpoints active time; save-soon checkpoints important state transitions; leave and BindToClose use the existing release/shutdown paths. Do not create per-second writes or a separate DataStore. Watering must save Stage=Watering, mutation lock, source/value and the single size result before beginning its presentation. After the reel ends, save Stage=Growing. On recovery from a saved Watering state, complete Growing from the stored result without rerolling or replaying the full reel. Shovel destruction is acknowledged only after the removal is durably saved. Failed/ambiguous writes retain the same pending transition and retry idempotently; they never create a second roll or resurrect a durably destroyed branch.

These are approved logical fields and behavior, not permission to guess the current physical profile schema. Before code, inspect the exact local-candidate ProfileSchema/ProfileStore and all profile writers, then prepare an additive versioned migration only if the existing schema requires it. Do not touch production profiles or DataStore keys.

Legendary and Mythical ordinary tree species names remain OPEN for owner-led content production. Event trees, including Colossal Trees, are separate from ordinary rarity classifications.


### 5.7 Mutations and income stacking (D24, D49)

Ordinary mutations contribute additive bonuses above ×1.00. For each distinct mutation with approved multiplier `m_i`, calculate `MutationFactor = 1 + Σ(m_i − 1)`. Do not multiply mutation multipliers together. A single mutation retains its full approved multiplier; different mutations add their individual bonuses above ×1.00. Each mutation type may appear only once on a specimen, every successful distinct application is retained permanently, and a repeat hit for a type already present is ignored. Weather/pet mutations may be attached only while Pre-planted; accepted watering permanently closes the mutation window. The full ordinary-tree modifier `rarity × size × MutationFactor × (1 + applicable totem bonus)` remains capped at **×40**, after rarity, size, mutation and totem factors are combined.

| Mutation | Common | Uncommon | Rare | Legendary | Mythical | Secret |
|---|---:|---:|---:|---:|---:|---:|
| Windborne | ×1.50 | ×1.55 | ×1.60 | ×1.65 | ×1.70 | ×1.75 |
| Gilded | ×2.00 | ×2.10 | ×2.20 | ×2.30 | ×2.40 | ×2.50 |
| Stormbark | ×3.00 | ×3.20 | ×3.40 | ×3.60 | ×3.80 | ×4.00 |
| Crimson | ×4.00 | ×4.30 | ×4.60 | ×4.90 | ×5.20 | ×5.50 |
| Notorious | ×1.25 | ×1.30 | ×1.35 | ×1.40 | ×1.45 | ×1.50 |

**Pet-sourced ordinary mutation values (same factor at every ordinary rarity):**

| Mutation | Multiplier |
|---|---:|
| Mossbound | ×1.10 |
| Rootsong | ×1.20 |
| Aurora Veil | ×1.15 |
| Stoneheart | ×1.25 |
| Tempest Crown | ×1.25 |
| Phoenix Ash | ×1.25 |
| Starlit Bloom | ×1.30 |
| Eclipse Mark | ×1.25 |
| Breathfire | ×1.35 |


The Common column is owner-approved under D24; rarity-specific values were finalized under D49. Pet-sourced factors are the approved D75 values. D94 changes only how distinct mutations stack, not their individual values. Notorious eligibility still requires two qualifying steals of one stump before lobby delivery under D57; D94 moves attachment to the first Pre-planted Branch state.

Celestial is the event-exclusive Colossal signature mutation with factor ×2.50. Under D77, Colossal size is rolled through the same Pre-planted Branch/watering lifecycle, with size luck resolved under D93. Additional weather/pet mutation identities may be applied to a Colossal Pre-planted Branch. Their Colossal income factors are explicitly defined by D84's Secret-column weather/stump values and D94's fixed pet-sourced values. D94 additive stacking and the ordinary-tree ×40 cap do not define Colossal income; D84's distinct-mutation product and ×80 complete-modifier cap apply.

Colossal specimens remain outside the ordinary-tree ×40 cap. Weather size luck is a separate roll input, not a mutation income multiplier.



### 5.8 Axes
All six axes are purchased with coins only. There are no additional unlock requirements or mandatory previous-axe purchase gates. Buying a new axe equips/replaces the currently equipped axe. Any axe the player already owns may be re-equipped through the Axe Shop without paying again. Exact ownership/equipped persistence must be checked against the current profile schema before implementation.

| Axe | Damage | Price |
|---|---|---|
| 1 Basic | 10 | Free |
| 2 Stone | 30 | 2,000 |
| 3 Arcane | 90 | 77,600 |
| 4 Obsidian | 270 | 46,720,000 |
| 5 Supreme | 810 | 4,966,400,000 |
| 6 Amber | 2,430 | 94,208,000,000 |

### 5.9 Hauling Station and permanent speed progression (D51)

The haul interval is fixed at 1.0 second. The integrated permanent system has six upgrade levels; no separate Run Multiplier track exists.

| Level | Upgrade price | Speed Points per completed haul | Base WalkSpeed before points |
|---:|---:|---:|---:|
| 0 | Free | 1 | 16 |
| 1 | 36M | 2 | 17 |
| 2 | 200M | 5 | 18 |
| 3 | 900M | 12 | 19 |
| 4 | 4B | 30 | 20 |
| 5 | 18B | 80 | 21 |
| 6 | 90B | 240 | 22 |

Total upgrade price is **113,136,000,000 coins**. `WalkSpeed = (16 + level) + (32 - level) × points / (points + 40,000)`. The result approaches but never reaches 48; implementation must preserve a strict upper bound below 48 for finite inputs. `CarryingSpeed = WalkSpeed × (1 - 0.04 × stumpTier)`, giving a 4% slowdown per stump tier and 24% at Tier 6. Paid Speed multiplies Speed Points earned per completed haul only; see §6.2. This table and these formulas are design authority, not evidence of implementation.


### 5.10 Historical progression estimates (pre-D80 model; post-D80 rerun required)

The day-based estimates below are pre-D80 model outputs. D80 rescales the income-linked prices to preserve the original price-to-afford time anchors, but that does not independently validate these full day-based progression estimates under the new 10× tier-income curve. Retain the estimates as historical only until the post-D80 economy model is rerun and independently reviewed.

Average player: Obsidian near day 3, Supreme near day 10, Amber near day 24. The rounded prices land on day 4, day 11 and day 24 in the historical simulation. The old claim "Amber after 24 hours of play" is retired.

### 5.11 Historical simulation summary (pre-D80 model; not current pacing evidence)
**SUPERSEDED MODEL INPUTS:** The figures below were generated before D80 using the 125× tier-income progression and pre-D80 prices. They are retained as historical audit material only. Do not use their acquisition times, income/day projections or progression conclusions as current D80 evidence. D80 states that its rescaled axe, expansion and totem prices preserve the prior time-to-afford targets; the complete post-D80 economy simulation still needs to be rerun and independently reviewed. No new simulation or playtest is claimed by this documentation correction.

| Axe | Slow | Average | Active |
|---|---|---|---|
| Stone | 11 min, day 1 | 10 min, day 1 | 10 min, day 1 |
| Arcane | 25 min, day 2 | 45 min, day 1 | 44 min, day 1 |
| Obsidian | 45 min, day 4 | 105 min, day 4 | 90 min, day 2 |
| Supreme | 145 min, day 14 | 315 min, day 11 | 510 min, day 9 |
| Amber | 305 min, day 30 | 705 min, day 24 | 1,290 min, day 22 |

Average player income: day 1 500/s, day 3 375,000/s, day 7 46.9 million/s, day 14 5.9 billion/s, day 30 732 billion/s; HISTORICAL PRE-D69 OUTPUT: 4 trees on day 1, 24 from day 3; walk speed 16.9, 22.5, 46.2, 47.4, 47.8.

Findings. Progression is calendar-bound: an Active player plays 1.8 times the minutes of an Average player yet reaches Amber only 2 days sooner, so active play pays through better specimens, events and goals, not minutes (R2). The offline cap is the main pacing lever. The model uses only Common Small trees; real specimens add x1.34 on average, so real progression will be faster. Prices are re-solved after the first measured specimen distribution (Phase 3 exit).

### 5.12 Hidden biome totems (D45)

Totems are hidden in their matching biome and purchased with coins at the discovered location. Ownership and purchase cooldowns are per-player. A purchased copy is permanent. Each player may own up to two copies of each biome totem; the cooldown starts after purchase and applies per player/per totem.

| Totem | Price | Income bonus | Purchase cooldown | Offline extension |
|---|---:|---:|---:|---:|
| Mossroot Idol | 8,600 | +20% | 2 h | — |
| Emberleaf Pillar | 192,000 | +30% | 3 h | — |
| Sunscar Obelisk | 3,904,000 | +45% | 4 h | — |
| Glimmervault Spire | 66,560,000 | +60% | 6 h | — |
| Moonwhisper Shrine | 1,024,000,000 | +80% | 8 h | +1 h |
| Seraph Crown | 13,107,200,000 | +100% | 12 h | +2 h |

Each copy can affect up to six matching-tier trees in the owner's plot within its configured coverage radius. A tree receives its matching-tier bonus only once even when two same-tier copies overlap. Totem effects are personal and never affect another player's plot. Offline extensions do not stack; only the highest owned extension applies, for a maximum 10-hour offline-credit window. Size luck and mutation chance remain removed. The six-tree figure is a maximum coverage cap, not proof that the new map geometry provides six covered trees; exact locations and radius dimensions require Studio spatial validation.


### 5.13 Six Colossal Trees, Event HP and Rewards (D48, D61, D64)

Colossal is a rare, event-only tree grade **above all six ordinary rarities**. It is not a seventh ordinary tree rarity and does not appear in the ordinary tree-slot table. There are six biome-native Colossal identities, one for each biome. All servers derive one shared result at each UTC hour boundary: first a **5% chance of any Colossal**, then a conditional weighted selection of its variant.

### Global event and variant probabilities

| Biome tier | Home biome | Colossal variant | Share if a Colossal event succeeds | Actual chance per UTC hour | Colossal base-income multiplier | Target footprint of usable biome area |
|---:|---|---|---:|---:|---:|---:|
| 1 | Woodland | The Mother Tree | 40% | 2.00% | ×3.00 | 30% |
| 2 | Autumn Grove | The Crimson Harvest | 25% | 1.25% | ×3.25 | 32% |
| 3 | Sandstone Valley | The Living Oasis | 15% | 0.75% | ×3.50 | 34% |
| 4 | Crystal Peaks | The Crystal Heart | 10% | 0.50% | ×3.75 | 36% |
| 5 | Twilight Forest | The Nightwing Bloom | 7% | 0.35% | ×4.00 | 38% |
| 6 | Heaven's Garden | **Tree of Life** | 3% | **0.15%** | **×4.25** | **40%** |
| | **Total** | | **100%** | **5.00%** | |

The old fixed-Gigantic income factor and D64's per-variant HP-factor column are superseded. D77 supplies the watering-time size roll; D86 supplies one common HP formula for all six variants: `ColossalHP(t) = 600 × ordinaryTreeHP(t) = 30,000 × 3^(t−1)`. The six event base-income multipliers, global event probabilities and footprint targets remain unchanged.

### Synchronized UTC roll

Define the hour key as the Unix timestamp of the start of the current UTC hour: hourKey = floor(serverUnixTime / 3600) × 3600. Every server uses the same hour key, the same fixed server-only seed/salt and the same deterministic roll algorithm. That makes every server calculate the same global success/failure and the same selected variant, including after a server restart. Do not use each server's unseeded RNG, local timezone or device clock. The global event ID is stable for that UTC hour (for example, Colossal:<hourKey>). The server starts the approved approximately 20-second warning at XX:00 UTC and spawns the chosen variant at its home-biome fixed event anchor after the warning. Servers host separate local battle instances of the same globally selected event; damage/health is not shared between servers. Persist/validate a player's reward claim against the global event ID so hopping servers cannot grant the same event reward twice. Exact implementation and idempotency require review against the existing profile/session-lock architecture before code is written.

### Fixed Colossal spawn location and model footprint

Each biome reserves one **fixed Colossal event anchor at the far end of the biome, just before its far natural edge (D72: there are no gates between biomes)**, in a dedicated event clearing. The selected variant uses only its home biome's anchor; it is never placed at a random ordinary-tree marker. The model's target projected ground footprint is the percentage in the table, measured against the usable ground area of that biome. This is an owner/modeler scale target, not proof of fit in the new map; fit remains unverified until the owner approves the new Blender blockout and the supplied model bounds are checked. Keep the player approach, attack perimeter, escape route and the route past it navigable (the route splits around the clearing, D72) around the model. Reserve the entire event footprint so ordinary tree candidates cannot occupy it. Model bounds, route clearance, terrain fit and mobile performance remain unverified until the new Blender blockout and actual model are supplied.

### Colossal base income and D77 size lifecycle

A delivered Colossal specimen uses its home biome's Common Small base-income rate and its variant's Colossal base-income multiplier. Under D77 it then receives the actual size rolled when the Colossal Pre-planted Branch is watered and the event-exclusive Celestial signature factor ×2.50:

ColossalIncomePerSecond = 10^(homeBiomeTier − 1) × min(80, ColossalBaseMultiplier × RolledSizeMultiplier × 2.50 × ColossalMutationProduct)

D84 defines `ColossalMutationProduct` as the product of each distinct acquired Colossal-eligible mutation type once. The five weather/stump mutations use their Secret-column values: Windborne ×1.75, Gilded ×2.50, Stormbark ×4.00, Crimson ×5.50 and Notorious ×1.50. The nine pet-sourced mutations use their D94 rarity-independent values: Mossbound ×1.10, Rootsong ×1.20, Aurora Veil ×1.15, Stoneheart ×1.25, Tempest Crown ×1.25, Phoenix Ash ×1.25, Starlit Bloom ×1.30, Eclipse Mark ×1.25 and Breathfire ×1.35. A repeated type counts once. D94 additive stacking remains the ordinary-tree rule; it does not replace the D84 Colossal product. Totem bonuses remain excluded under D64. The ×80 ceiling applies after the Colossal base, rolled size, Celestial and mutation product are combined.

**Expected-factor check before any additional Colossal mutations:**

| Home biome | Colossal base × Celestial | Expected factor at Branch Luck ×1.10 | Expected factor at Branch Luck ×11.70 (9 hours) |
|---|---:|---:|---:|
| Woodland | ×7.5 | ×8.814 | ×12.041 |
| Autumn Grove | ×8.125 | ×9.549 | ×13.045 |
| Sandstone Valley | ×8.75 | ×10.283 | ×14.048 |
| Crystal Peaks | ×9.375 | ×11.018 | ×15.052 |
| Twilight Forest | ×10 | ×11.752 | ×16.055 |
| Heaven's Garden | ×10.625 | ×12.487 | ×17.059 |

These factors multiply the home-biome Common Small base income. They are **expected values across many specimens**, not a fixed multiplier on an individual tree; every specimen receives one discrete size result. Apply the ×80 cap to each specimen's rolled-size modifier first, then average across the size distribution: `E[modifier] = Σ P(size) × min(80, ColossalBaseMultiplier × SizeMultiplier × 2.50 × MutationProduct)`. Do not cap the product of the expected size factor and mutation product after averaging. The following mutation examples assume nine-hour Branch Luck and **no active D93 external size-luck source at the accepted watering instant**; the mutation already attached to the specimen does not itself imply that its source weather is still active. At nine-hour Branch Luck, Tree of Life's baseline expected modifier is ×17.0587. With one Stormbark, the per-size modifiers are ×42.50 / ×63.75 / ×80 / ×80; the expected capped modifier is ×61.3643 (about 6.14 million Coins/second), with 18.63% of size results reaching the cap. With one Crimson, per-size modifiers are ×58.4375 / ×80 / ×80 / ×80; the expected capped modifier is ×74.5071 (about 7.45 million Coins/second), with 74.53% of size results reaching the cap. The full 14-type mutation product is ×939.0332 before the complete-modifier cap and reaches ×80 at every size. These are deterministic probability-weighted expected values and upper bounds, not acquisition-frequency or live telemetry results. The ×80 cap bounds the Colossal's complete modifier at twice the ordinary ×40 ceiling. Colossal remains outside the ordinary-tree ×40 rule.

The Colossal scheduler, global 5% chance, conditional variant selection, event IDs, anchors and event rewards remain D64/D48/D61 rules. D77 changes the post-delivery specimen lifecycle, watering-time size roll and mutation window.

### Colossal event lifecycle (D85/D86 — OWNER-APPROVED FOR IMPLEMENTATION)

- **Global window:** the event window is fixed to the UTC hour: `HH:00` through `HH:30`. The global event ID is the UTC hour key; every server derives the same selected variant and ID.
- **Expiry:** at `HH:30`, every unfinished local battle closes with no specimen, coins or reward. Progress is not carried over or replayed. Damage and reward requests after closure are rejected. A win/reward counts only when the server-authoritative completion transition is durably committed before the cutoff; the cutoff wins a same-time race.
- **Late join:** while the window is active, a joining player may cause a fresh local instance to be created at zero progress, using the same global event ID/variant and the same fixed `HH:30` cutoff. A new instance is never started after the cutoff.
- **Empty servers:** no instance is kept for a server with no eligible players. Local instances do not share health or progress across servers.
- **Cleanup:** close the local event state, remove its event model and temporary effects, disconnect event-owned connections, cancel scheduled work and make closure idempotent. Tree Index history is unaffected.
- **Shutdown:** a server shutdown closes its local instance silently; battle progress is not persisted.
- **Implementation gate:** this lifecycle and cleanup rule are approved. The recurring scheduler remains fail-closed until the implementation and isolated integration tests prove cutoff enforcement, duplicate cleanup safety and event-ID reward idempotency.

### Colossal window, HP and damage eligibility (D86/D87 — OWNER-APPROVED FOR IMPLEMENTATION)

- **Window:** 30 minutes from the UTC hour. At 30 minutes an unfinished Colossal despawns with no specimen, no coins and no reward. The owner's 20–30 minute range is met at its upper bound.
- **Event HP:** 600 × 50 × 3^(t−1) = **30,000 × 3^(t−1)** for home tier t. Tier 1–6: 30,000 / 90,000 / 270,000 / 810,000 / 2,430,000 / 7,290,000.
- **Derivation:** ordinary HP(t) = 50 × 3^(t−1); axe damage(a) = 10 × 3^(a−1); swing cooldown 0.6 s. For N players with axes of tier t or higher and uptime u, fight time = 1,800 / (N × u) seconds.
- **Group check (matched-or-better axes):** at 50% uptime, 4 players finish in 15 minutes, 3 in 20 minutes, and 2 reach the 30-minute cutoff without finishing. At 30% uptime, 4 players require 25 minutes and 3 do not finish within the event window.
- **Damage (D87):** no axe tier is required. Every axe damages a Colossal with its normal damage, 10 × 3^(a−1). Against a matched hit, an axe one tier lower does one third and two tiers lower one ninth, so weak axes barely move the health bar.
- **Strong-axe cap (D87):** one swing never does more than a tier-t axe (the Colossal's home tier). Without this, a tier 6 axe would fell a tier 1 Colossal in 13 swings, about 8 seconds.
- **Reward reach:** at 50% uptime, reaching 10% takes 6 minutes with a matched or better axe, 18 minutes one tier below and 54 minutes two tiers below (outside the 30-minute window).
- **Reward eligibility:** unchanged, 10% of maximum event HP (Field 07 §6).
- **Supersedes:** the 10–20 minute target in Field 07, and D85's one-UTC-hour expiry.
- **Balance status:** 600× is the owner-approved HP multiplier. LIVE, owner-run playtesting is still required to validate encounter feel and observed completion rates; it is not a pending design approval.

### Historical C48 wording — SUPERSEDED BY D86/D87

The former OPEN statement that event health and completion-time values were not finalized predates D86/D87. The active specification is `ColossalHP(t) = 600 × ordinaryTreeHP(t)`, the 30-minute UTC-hour window, unrestricted axe-tier eligibility with the D87 per-swing home-tier cap, and the 10% contribution threshold. Do not use the historical OPEN wording as a current design gate. Keep the scheduler fail-closed only for implementation dependencies: the supplied map/model interfaces, cleanup behavior, global-event synchronization and verified server integration.

### Arrival, completion and physical specimen

The approved approximately 20-second warning, five event presentation stages (arrival; bark at 70% remaining HP; branches at 40%; roots at 15%; collapse), dramatic fall and visible stump beam remain. After defeat, one physical Colossal specimen for that local server event instance drops approximately 1–2 meters in front of the highest-damage eligible connected contributor using the D43 tie-break. The contributor determines the drop position, not guaranteed possession. It remains contestable and follows normal carry/delivery; it is not automatically inserted into inventory and is never cloned within that event instance. Its uncarried stump lifetime remains 20 seconds (D60). The existing D48 coin reward and 10% contribution eligibility rules remain unchanged; global event ID is used for idempotent per-player claims.

The D85/D86 event expiry and next-hour cleanup contract is approved under C47. An event closes at `HH:30` UTC, before the next hourly roll. No unfinished local battle overlaps or carries into the next event window.

Daily/weekly goal reward numbers remain separate from Colossal event rewards and global leaderboards.


### 5.14 Number safety (D28)
Coins are stored as a double. Balance is capped at 9,000,000,000,000,000 (9 quadrillion); accrual stops at the cap and offline credit is clipped to it. The cap is shown as MAX. Prices never exceed 5 quadrillion. Large numbers display in short notation (K, M, B, T, Qa).

## 6. Monetization

Three paid categories only (D19): Speed, Coin and Luck Developer Products. All prices are fixed and identical for every player. No countdown pressure, no fake scarcity, no popups outside the shop stand and shop button.

### 6.1 Catalog

The approved paid product categories remain **Speed, Coin and Luck Developer Products**. Product IDs are not created until a separately approved isolated workflow. Purchase UI is not approved.

| Product key | Type | Grant / current term | Price |
|---|---|---|---:|
| SPEED_2X, SPEED_4X, SPEED_6X, SPEED_8X | Speed | Tier 2, 4, 6, 8; 60 active minutes per purchase | 20 / 50 / 100 / 200 Robux |
| LUCK_2X | Luck | 2× size luck for 30 active minutes | 50 Robux |
| COIN packs | Coin | Income-scaled grant; 300 Robux equals 9 hours | 50 / 100 / 300 / 500 / 1,000 Robux |

**Final coin-pack rule (D52):** the 300 Robux pack equals 9 hours of current total passive income. Each 100 Robux therefore represents 3 income-hours. `grantCoins = max(600 × packRobux, floor(currentTotalPassiveIncomePerSecond × 32,400 × packRobux / 300))`. Income is sampled by the server when the receipt is processed, including planted-tree rarity, size, mutation and applicable totem modifiers. The client never supplies income or payout. **D80 example status:** the former worked-example table based on a 322,000 coins/second income snapshot is historical and is not a current payout reference after the 125× → 10× economy change. D80 leaves the Robux price points, grant formula, 300-Robux/9-hour anchor and 600-coins-per-Robux floor unchanged, but the worked examples must be recalculated from the post-D80 model before reuse.


Whole-coin payouts round down. Minimum grants are 600 coins per Robux and provide a baseline when current passive income is zero. The 9-quadrillion balance cap remains. If a paid grant exceeds available balance space, credit the available amount and durably queue the remainder by `PurchaseId`. Process the queued remainder when spending creates capacity. The receipt is acknowledged only after the entire entitlement or its pending remainder is durably recorded. Never silently discard or duplicate paid value. No product IDs, UI, live grants or purchase configuration are authorized by this documentation decision.


### 6.2 Speed product rules (D22/D51 — finalized integration)

The approved product tiers remain 2×, 4×, 6× and 8× at 20, 50, 100 and 200 Robux. Each purchase grants 60 minutes of active server time; time pauses while away. Same-tier purchases extend stored time, a higher tier replaces a lower active tier while retaining its remaining time, stored time is capped at 8 hours, and death/server-hop/rejoin do not erase stored time. A purchase already initiated must still be granted if it completes after the effective tier changes.

The effective multiplier applies only to Speed Points earned per completed one-second haul. It does not directly multiply current WalkSpeed, carrying speed, income or combat. Points earned remain permanent, so the paid period accelerates permanent progression rather than granting a temporary direct movement multiplier. The client cannot determine or grant the multiplier. Shop UI and purchase activation remain unapproved.


### 6.3 Luck product and Roblox policy (D19; ordinary Egg Shop D75)

Random eggs bought with in-game currency that can also be purchased with Robux are Paid Random Items. Existing Coin Developer Products therefore make the ordinary coin-priced Egg Shop a paid-random system, even though eggs are not sold directly for Robux. The approved design retains existing Coins and does not add another currency.

1. **Numeric disclosure:** before Coins are spent, disclose the stocked egg's exact stock-availability chance and every possible final pet outcome with its numerical percentage. Final outcomes include no-bonus and each possible compatible bonus-trait variant once selection weights are defined. If a player cannot receive duplicate copies of an outcome, recalculate the odds for that player's remaining obtainable outcomes before each purchase. Each complete hatch-outcome table must total 100%. Provide a clearly labelled **Odds** or **Details** control on each applicable purchase/hatch surface.
2. **One source of truth:** displayed odds and the server hatch roll read the same server-owned data.
3. **Restricted users:** the server checks `PolicyService:GetPolicyInfoForPlayerAsync()` and honors `ArePaidRandomItemsRestricted`. If true, hide/disable the egg interaction and reject requests with a clear unavailable message. If policy lookup fails, fail closed.
4. **Trading:** pet trading is not approved. A future pet-trading feature needs separate owner approval and the `IsPaidItemTradingAllowed` gate.
5. **Luck scope:** existing Robux Luck ×2 affects Branch size only. It does not modify pet rarity, stock chances or bonus-trait chances. No paid pet luck, bonus-trait boost, reroll, hatch skip or restock is approved.
6. **No empty outcome:** every hatch grants one defined pet.

The pre-existing size-luck disclosure and Luck ×2 duration/storage rules remain as approved in D19. A paid Luck boost applies only if active when the server accepts the WaterSeed request. Totems lose size luck and mutation chance (D20). Under D93, Branch Luck is the base and active weather, pet, purchased and event size-luck bonuses add above ×1.00; the server locks the resulting value at accepted watering. Branch Luck follows D81: ×1.10 starting, diminishing growth, 30% offline credit, an 8-hour cumulative offline cap and a ×12.00 ceiling (about ×11.70 at 9 hours).

### 6.4 Coin packs (D52 — finalized 2026-12-26)

The 300 Robux pack is the 9-hour anchor; each 100 Robux represents 3 income-hours. This avoids the 180-hour grant at 1,000 Robux that would result from using 50 Robux as the 9-hour anchor. The formula, minimum grants, worked examples, server receipt-time snapshot and cap/remainder rule are defined in §6.1. Income is sampled from server-owned state at receipt processing. Purchase IDs make grants idempotent. No Config, product ID, UI or live grant is authorized by this documentation decision.


### 6.5 Fairness
Paid products must not bother free players. Nothing paid affects bats or chases. The ordinary Egg Shop uses existing Coins under D75; because Coin Developer Products can supply the same Coins, ordinary egg hatching is a Paid Random Item and must follow the disclosure and PolicyService gates in §6.3. Direct Robux egg sales are not approved. D80 supersedes the D75 numerical egg price bands pending recalculation under the 10× tier economy; do not treat the former bands as current active prices. Excluded and REJECTED unless the owner explicitly changes them: gamepasses, subscriptions, undisclosed paid randomness, paid mutation chances, paid growth items, paid processing skips, paid event beacons, paid bat or combat advantages, paid display capacity, and any other Developer Product. Axe cosmetics and a purchasable Premium Hauler are DEFERRED. The tree heart reveal is REJECTED.

## 7. Data, remotes, purchases, security, analytics

### 7.1 Server modules (build order)
Loader (fixed start order), Config (every tunable number), Net (remote validation and rate limits), Data (ProfileStore, versioned, session locked), Analytics (one wrapper), ReceiptService (single receipt handler), then EconomyService, TreeService, ChopService, CarryService, BatService, PlotService, SpecimenService, SpectacleDirector, WeatherService, TrainingService. Rules: `--!strict` everywhere; one Trove per player; no polling loops; EconomyService recomputes a plot's rate when the plot changes and credits by elapsed time.

### 7.2 Save data (ProfileStore, version 2)
Not saved: a carried stump, a struck area, a training session. All times are server UTC.

| Field | Content |
|---|---|
| version | Number, migrations on load |
| coins, lastCreditedAt | Balance and last credit time |
| axe ownership / equipped axe | Purchased axe ownership and currently equipped axe; exact persisted identifiers require source inspection |
| integrated speed progression | Permanent six-level upgrade state and permanent speed/progression output; exact persisted identifiers and points representation require source inspection |
| speedBoost, luckBoost | Active tier or luck and remaining time |
| purchases | Recent PurchaseIds, saved with each grant |
| stumps, seeds (legacy internal profile key; player-facing name Branches) | Counts per species |
| wateringPot | Persistent entitlement for exactly one permanent inventory Watering Pot. Join/respawn reconciliation ensures exactly one usable tool instance across player inventory/character containers; it cannot be dropped, traded, consumed, refilled or duplicated. No purchase, upgrade, capacity, charge or gameplay cooldown. Exact representation must match the inspected inventory service. |
| specimens | Stable unique specimen IDs and qualifying-returner provenance; lifecycle state (PrePlanted/Watering/Growing). Per PrePlanted specimen: `OnlineSeconds`, `OfflineSecondsCredited` (actual offline seconds, capped at 28,800), and `LastCheckpointAtUnix` (trusted server timestamp). During Watering persist `AcceptedAtUnix`, `LockedLuckValue`, `LockedLuckSource` and exactly one `RolledSize`; on Growing persist `GrowingStartedAtUnix`. Destroyed specimens are durably removed from active plot/inventory records only after the profile save confirms; IDs are never reused. Preserve provenance and Index history independently. These are approved logical fields; physical field names must match the inspected schema. |
| plot | Expansion level, planted specimens and totems |
| treeIndex | Species discovery + first-discovery UTC timestamp only when the qualifying specimen enters Growing and begins passive income (D92); mutation discoveries are excluded. Preserve the species record permanently after specimen removal. |
| petIndex | Logical placeholder for owner-defined pet discovery/equipment records; species/content/passives are OPEN owner-led production, so no fabricated entries or migration assumptions |
| goals, season | Progress, season id and points |
| queue | Branch Converter queue |
| onboarding, stats | Step reached, counters |

**Version 2 compatibility rule (2026-12-17; D59 rejection):** v1→v2 creates missing `treeIndex` and `petIndex` tables without replacing existing Index records. If a v1 profile contains the legacy `encyclopedia` field, migration preserves it unchanged; new v2 profiles do not create that field and new systems must write to `treeIndex`. The exact legacy persisted record shape is not verified, so no conversion is attempted until a representative non-production fixture exists. Any old `plot.pedestals` key is now obsolete, ignored by gameplay, omitted from new profile templates and not validated as a required field. Do not delete or rewrite that legacy field in existing player saves as part of this documentation/code cleanup; a separate tested, versioned data migration would be required if physical removal from stored profiles is ever necessary. `petIndex` is a schema placeholder only; pet content, acquisition and equipment contracts remain OPEN for owner-led production. Do not infer an implementation schema or create pet ownership fields until the owner supplies the pet/equipment rules. The migration runs before ProfileStore `Reconcile()` so a missing version cannot be silently replaced by the current template version.

### 7.3 Remotes
Every remote goes through Net: check sender, types, ranges, then rate limit. The server re-checks everything.

| Remote | Server checks | Rate |
|---|---|---|
| SwingAxe | axe equipped, cooldown, range, tree alive | 2 per s |
| SwingBat | attacker and target are valid players inside biome areas, server line-of-sight, cooldown, range/cone, target immunity; target need not carry a stump | 1 per 3 s |
| PickupStump | distance, free stump, empty slot, not ragdolled | 4 per s |
| ConvertAll | has stumps, at own machine | 1 per s |
| PlantSeed (legacy internal remote name; player-facing action is Branch placement) | owns branch, profile Ready, own plot bounds, clear ground, reach and capacity; create PrePlanted only; no size roll/no automatic growth. Persist trusted server stage timestamp and initial Branch Luck accounting. | 4 per s |
| WaterSeed (D77 internal request name; player-facing action is watering a Branch) | owns exactly one permanent Pot/tool; profile Ready/session lock; target owned PrePlanted specimen in own plot/in range. Atomically enter Watering and close mutation eligibility; capture and persist the full-precision D93 additive external-bonus size-luck result; roll and persist one size result before presentation. After durable save play 2.0s pour + 2.4s decelerating silhouette reel. At reel stop enter Growing and start income, then play 1.2s reveal. Client only displays saved result. Recovery from Watering goes to Growing from saved result without reroll/full reel. | Bounded technical anti-spam; no gameplay cooldown |
| DestroyTree | profile Ready; own PrePlanted or Growing specimen; shovel equipped/owned, own plot, range and confirmation. Watering is locked. First durable WaterSeed/Destroyed transition wins. Permanently remove active specimen with no return/refund/rollback; persist before success acknowledgement; retry idempotently. | 2 per s |
| StartTraining, StopTraining | own station, inside lobby | 1 per s |
| Buy | known owner-approved item, server Config price, eligibility/funds; axe purchases have no sequential unlock gate; previously owned axes may be re-equipped without charge | 2 per s |
| BuyTotem | discovered hidden biome totem location, correct biome, server price, cooldown and ownership/cap rules | 1 per server-configured cooldown |
| PromptProduct | key exists, tier still helps, policy check for Luck | 1 per 2 s |
| ClaimGoal | goal complete, not claimed | 1 per s |

Server to client remotes carry display data only.

**Rate-limit policy (technical debt F2 resolved by decision).** A call over the rate limit is dropped and logged. It adds a strike only when the player exceeds three times the allowed rate inside the window; an ordinary lag burst never kicks. Invalid payloads add a strike each. Kick on strike threshold. The change and its tests were implemented and Studio-verified in the isolated Phase 0 test-place v52 local candidate on 2026-12-17; the main published experience was not modified or published.

### 7.4 Purchases and receipts
One receipt handler, registered exactly once with the currently supported receipt API (verify at implementation). It maps the product key to a grant. Idempotent and saved first: store the PurchaseId in the profile in the same update as the grant, and report granted only after the profile save is confirmed. If the player is not in the server, the profile is not loaded or the save fails, report not processed yet so Roblox retries. Never grant from the client; a client purchase-finished signal is for interface and analytics only.

### 7.5 Exploit matrix
| Attack | Defence |
|---|---|
| Speed hack or teleport | Server sets walk speed from SP, never above 48; samples position every 0.5 to 1 s; first flag moves the player back, repeats kick; allows for fling, ragdoll and lag |
| Instant carry or duplicated stumps | One holder per stump on a state machine; lobby entry is a server zone check |
| Remote spam or bad arguments | Net checks sender, types, ranges and rate; bad calls ignored and logged |
| Fake prompt trigger | Distance and state re-checked on the server |
| Cooldown bypass | Server timestamps |
| Editing coins or income | Client never sends amounts |
| Clock tampering | Server UTC only, capped credit |
| Duplicate or forged purchase | PurchaseId cache, grant once, only from the receipt handler |
| Boost time tampering | Boost state and countdown live on the server |
| Specimen duplication | Unique specimen IDs move atomically; watering immediately locks mutations and persists one size roll; Watering-state recovery reuses that result without rerolling |
| Rerolling size or mutation | Size rolls once on watering; mutation acquisition is limited to the Pre-planted Branch stage |
| Struck-area abuse | One area per strike, eligible Pre-planted Branches only, expires, checked against own plot |
| Event credit farming or AFK | Only validated hits in range count |
| Spoofed Index or board entries | Only the server writes them |
| Bat reach, auto-hit, ignoring ragdoll | Server range check, zone and stealable-stump rule |
| Planting in another plot | Plot ownership check |
| Paid-random restriction bypass | Policy check on the server at purchase and at grant |

No system stops every exploiter. The goal is to detect, correct and make cheating unrewarding.

### 7.6 Analytics
One server-side wrapper. The platform limit is 120 + 20 x CCU requests per minute, so log transactions and aggregates, never per-second ticks.
- **Onboarding funnel:** 1 joined, 2 starter Axe equipped, 3 first axe swing, 4 first tree felled, 5 first stump picked up, 6 first lobby delivery, 7 first Branch converted, 8 first Pre-planted Branch placed, 9 first WaterSeed accepted and specimen confirmed Growing, 10 bought the Stone axe, 11 first training session, 12 took part in a spectacle, 13 first stump stolen or lost.
- **Economy:** sources TreeIncome (aggregated), OfflineEarnings, GoalReward, CoinProduct; sinks AxeShop, Station, RunMultiplier, Totem, Expansion.
- **Progression:** path AxeTier, levels 1 to 6.
- **Custom (at most 100 names):** FirstAxeEquipped, TreeFelled, StumpDropped, StumpStolen, StumpDelivered, BatHit, Flung, SpectacleSpawned, SpectacleFelled, WeatherStruck, WeatherPlanted, SpecimenPlanted (Pre-planted Branch entry), SpecimenWatered (Growing transition confirmed), IndexTreeDiscovery, IndexPetDiscovery, ShopOpened, ProductPrompted, ProductGranted, BoostActivated, BoostExpired, GoalClaimed.
- **Health:** a sampled server memory event, and the Error Report checked one hour after every publish.

## 8. Content

Status of every asset is Not started unless the Script Registry or an asset record says otherwise. Names follow Type_Name_Variant (Tree_Mossroot_Common, UI_Card, SFX_ChopHit, Anim_SwingAxe). Source files stay separate from Roblox copies.

### 8.1 Species, rarity and totems

| Tier | Biome | Common | Uncommon | Rare | Legendary | Mythical | Secret | Hidden biome totem |
|---|---|---|---|---|---|---|---|---|
| 1 | Woodland | Moss Oak | Fernbark | Dewbirch | **Thorncrown Oak** | **Elderlight Yew** | The Worldroot | Mossroot Idol |
| 2 | Autumn Grove | Cinder Maple | Russet Elm | Flameash | **Copperflame Maple** | **Saffronveil Elm** | **The Last Ember** | Emberleaf Pillar |
| 3 | Sandstone Valley | Dune Palm | Sandcedar | Oasis Date | **Sirocco Acacia** | **Sunspire Tamarisk** | The Sunken Sun | Sunscar Obelisk |
| 4 | Crystal Peaks | Quartz Pine | Geode Spruce | Prism Fir | **Facetspire Pine** | **Starlattice Yew** | The Shattered Crown | Glimmervault Spire |
| 5 | Twilight Forest | Dusk Willow | Moonpetal | Whisperbark | **Gloamthorn Willow** | **Eclipseveil Cypress** | Evernight | Moonwhisper Shrine |
| 6 | Heaven's Garden | Halo Poplar | Dawn Aspen | Cloudbloom | **Suncrest Laurel** | **Empyrean Cypress** | Icarus' Promise | Seraph Crown |

D68 approves the ordinary Secret names for Woodland (**The Worldroot**), Sandstone Valley (**The Sunken Sun**), Crystal Peaks (**The Shattered Crown**), Twilight Forest (**Evernight**) and Heaven's Garden (**Icarus' Promise**). D78 approves the six-biome Legendary and Mythical names and the Autumn Grove Secret name (**The Last Ember**), completing the ordinary species-name roster. **Tree of Life** remains reserved for the Heaven's Garden Colossal event variant and must not appear in the ordinary Secret roster. Colossal event trees are separate event content, not an ordinary rarity column.

#### D78 — approved species concept identities

| Biome | Rarity | Approved species name | Approved concept identity |
|---|---|---|---|
| Woodland | Legendary | **Thorncrown Oak** | Ancient oak with a broad crown of upward-reaching thorn-like branches and moss-heavy limbs. |
| Woodland | Mythical | **Elderlight Yew** | Ancient yew with a tall sculptural trunk, arching roots and luminous foliage clusters. |
| Autumn Grove | Legendary | **Copperflame Maple** | Broad maple with a flame-shaped canopy and layered copper-red foliage. |
| Autumn Grove | Mythical | **Saffronveil Elm** | Towering elm with sweeping branches and layered curtains of golden-orange foliage. |
| Autumn Grove | Secret | **The Last Ember** | Ancient fire-survivor tree with a dark trunk contrasted against a brilliant ember-colored crown. |
| Sandstone Valley | Legendary | **Sirocco Acacia** | Wind-sculpted acacia with a broad uneven canopy and roots gripping exposed sandstone. |
| Sandstone Valley | Mythical | **Sunspire Tamarisk** | Towering desert tree with multiple upward-reaching crowns and a sculptural trunk. |
| Crystal Peaks | Legendary | **Facetspire Pine** | Pine with sharply defined tiered branches resembling naturally formed crystal spires. |
| Crystal Peaks | Mythical | **Starlattice Yew** | Tree with intricate lattice-like branches and star-shaped crystalline structures throughout its crown. |
| Twilight Forest | Legendary | **Gloamthorn Willow** | Twisted willow with arching branches, hanging foliage and thorn-like branch formations. |
| Twilight Forest | Mythical | **Eclipseveil Cypress** | Towering cypress whose upper branches curve outward like a vast veil around its crown. |
| Heaven's Garden | Legendary | **Suncrest Laurel** | Majestic laurel with a balanced radiant crown and upward-reaching branches. |
| Heaven's Garden | Mythical | **Empyrean Cypress** | Graceful towering cypress with a tall silhouette and layered cloud-like upper branches. |

The concept identity column records the approved high-level silhouette and theme direction, not final geometry, palette, materials, textures, effects, dimensions or production modelling instructions. Owner-appointed modelers retain visual-asset creation and execution under D38.

### 8.2 Visual standard by rarity

Common: shared kit mesh per biome and low-cost ambient effects. Uncommon: shared base mesh with distinct canopy material and one small particle. Rare: unique silhouette and restrained glow/fall effects. Legendary and Mythical: species names and high-level concept identities are APPROVED by D78; final model geometry, palette, materials, textures, attributes, effects and asset production remain owner/modeler work. Secret: the highest distinct rarity; five ordinary Secret names were approved by D68 and The Last Ember by D78, with its high-level concept identity approved; final species-specific models, attributes/passive treatment and VFX package remain owner/modeler production. Colossal event trees use their separate approved event-hero model/stage treatment and are not Secret rarity.

### 8.3 Items and progression
Axes: Basic, Stone, Arcane, Obsidian, Supreme, Amber (final coin-only prices in §5.8). Hauling/speed: one integrated permanent six-level upgrade path; fixed 1-second haul interval; no separate Run Multiplier track. Exact six-level cost/output table is not yet present in the vault. Totems: six biome-specific hidden purchase points, not Equipment Shop stock. Four approved building placements: Axe Shop, Egg Shop, Speed Multiplier Shop, Equipment Shop. Shop UI is not approved. Starter bat and shovel remain free; plot includes fence, planting ground and Expand Plot signboard. Under D65, the owner/modeler placement schedule includes one Branch Converter in front of each plot/base (the existing D4 arrangement) and the corresponding hauling station on the opposite side of that machine. The first-session path uses these supplied assets; engineering binds systems only after the owner/modeler assets and interfaces are inspected. D36's earlier deferral is superseded only for these onboarding-required machines/stations. The four shop building placements remain approved by D53; shop UI is still not approved.

### 8.4 Ordinary weather and Bloodmoon event weather
Ordinary weather consists of Galewind / Windborne, Midas Rain / Gilded, and Thunderstorm / Stormbark. Under D97, each weather state lasts exactly **10 minutes**. The hourly cycle begins with the scheduled 10-minute Bloodmoon event-weather window, followed by five 10-minute ordinary-weather selection windows. Ordinary selection and mutation-pulse rules are defined in Field 07. Weather may add its mapped mutation only to an eligible Pre-planted Branch; accepted watering closes mutation acquisition. Bloodmoon retains its separate Crimson mutation and ×7 size-luck mapping under D74/D93, with a 10-minute event-weather window under D97.

Other mutation looks: Stolen twice or more / Notorious: chain wraps and scarred bark. Colossal stump / Celestial: stars and a luminous canopy.

### 8.5 Specimen card
Rarity label, then the name (mutation, size, species), then income per second, then the "1 in N" line. Notorious trees add a "Stolen xN" badge. At most 12 cards draw at once.

### 8.6 Asset checklists
**Approved audio cue inventory (assets not yet created/verified):** chop hit, tree fall, stump pickup, bat swing, bat hit, fling, lobby entry, conversion tick, plant, income tick, purchase, three ordinary-weather stings, a separate Bloodmoon event-weather sting/theme, spectacle horn, Colossal stage sounds, discovery chime, HUD taps and map background audio. Chop echo is local-only and its sound-design details remain DRAFT.

**Visual/animation asset requirements:** swing axe, swing bat, carry (idle/walk), hauling animation, ragdoll/fling, plant, Colossal event stages/collapse; hit/fall effects, three ordinary-weather presentations, the separate Bloodmoon event-weather presentation (red sky/moon and foliage), totem indicators, Colossal pillar/tremor, mutation transformations; biome kits, ordinary trees, stumps, branches, axes, bat, shovel, hauling station, Branch Converter, four shop buildings, totems and Colossal hero kit. The owner/modelers create and supply all Bloodmoon assets; no visual assets are authored here.

**UI inventory:** HUD, toasts, specimen/tree cards, Tree Index, Pet Index presentation, equipped-pet display, leaderboards, goals and offline earnings display. Shop interfaces/windows and any Robux catalog screen require separate owner approval; the four shop building placements do not approve their UI.

### 8.7 Egg and pet production status — APPROVED CONTENT; PRICES PENDING D80 RECALCULATION

D75 still approves the six ordinary Egg Shop categories, personal hourly stock probabilities, all 30 ordinary pets, hatch distributions, signature passives, bonus traits and two-passive calculations. D80 supersedes the numerical D75 egg price bands because the underlying biome-income progression changed from 125× to 10×. The stock, hatch and pet-content rules remain approved to the stated extent; the old numeric price bands below are **HISTORICAL ONLY**, not current active prices. Field 13 is the detailed working reference.

| Egg | Tier | Historical D75 price band (Coins; superseded by D80) | Per-player stock chance/hour | Mean wait |
|---|---|---:|---:|---:|
| Wild | Common | 600–1,800 | 100% | 1.00 h |
| Enchanted | Uncommon | 75,000–225,000 | 60% | 1.67 h |
| Ancient | Rare | 9,375,000–28,125,000 | 30% | 3.33 h |
| Primal | Legendary | 1,171,875,000–3,515,625,000 | 15% | 6.67 h |
| Mystic | Mythical | 146,484,375,000–439,453,125,000 | 7.5% | 13.33 h |
| Eternal | Secret | 18,310,546,875,000–54,931,640,625,000 | 3% | 33.33 h |

The D75 pricing basis remains 10–30 minutes of one matching-tier Common Small tree's passive income, using `R(t)=10^(t-1)` Coins/second. The exact recalculated price band and one fixed price per egg remain OPEN until the post-D80 economy model is rerun and reviewed.

**Hatch odds by pet rarity** (each egg row totals 100%; each rarity maps to one pet within that egg):
| Egg | Common | Rare | Legendary | Mythical | Secret |
|---|---:|---:|---:|---:|---:|
| Wild | 70% | 22% | 6% | 1.5% | 0.5% |
| Enchanted | 62% | 25% | 9% | 3% | 1% |
| Ancient | 52% | 28% | 14% | 4.5% | 1.5% |
| Primal | 42% | 30% | 19% | 7% | 2% |
| Mystic | 32% | 28% | 23% | 14% | 3% |
| Eternal | 22% | 25% | 27% | 22% | 4% |

**Two-passive chance per hatch** (Secret pets have a guaranteed two-signature-passive pair):
| Egg | Exactly two passives / hatch | Approx. average |
|---|---:|---:|
| Wild | 0.840% | 1 in 119 |
| Enchanted | 1.399% | 1 in 71.5 |
| Ancient | 1.974% | 1 in 50.7 |
| Primal | 2.564% | 1 in 39 |
| Mystic | 3.714% | 1 in 26.9 |
| Eternal | 4.879% | 1 in 20.5 |

**Passive balance (D82):** the time-based income, axe and speed passives use the rarity uplift targets and the 3.00 active cap in Field 13 §5A. Voidbloom Dragon changes from ×3.30 to ×1.20 active, averaging about +8%.

**Approved roster:** Wild — Acorn Mouse, Mossback Toad, Verdant Stag, Elderbloom Owl, Worldroot Guardian; Enchanted — Dewdrop Fawn, Moonpetal Moth, Glowcap Fox, Willowlight Sprite, Enchanted Warden; Ancient — Rootback Turtle, Amber Lynx, Runestone Ram, Fossil Crown Stag, Elderstone Behemoth; Primal — Emberpaw Wolf, Thunderhorn Elk, Ironbark Bear, Sunscale Drake, Stormcrest Eagle; Mystic — Dreamroot Dryad, Aurora Serpent, Starveil Kitsune, Moonfire Phoenix, Celestial Kirin; Eternal — Everbound Guardian, Chrono Wyrm, Astral Behemoth, Eclipse Sovereign, Voidbloom Dragon. Exact passive values are defined in Field 13.

**Restock:** independent per-player checks on eligible server-UTC hourly checkpoints; at most one saved pending unit per tier; stock never expires; offline missed checks use equivalent cumulative probability but create at most one unit. No shared shelf, paid restock, paid reroll, paid stock slot or countdown pressure.

**Currency/compliance:** existing Coins only, no second currency. Coin Developer Products make ordinary egg hatching a Paid Random Item. Stock and hatch odds must be disclosed, and PolicyService must block restricted accounts. No direct Robux egg sale or paid hatch modifiers.

**Still OPEN / not implementation-ready:** one fixed price within each approved band; selection weights among Quickened, Focused, Resonant and Lasting (the PDF approves the chance of receiving one bonus trait but does not specify the chance distribution between trait types); maximum equipped pets; inventory capacity/overflow; duplicate handling; hatch presentation/duration; exact pet mutation-target selection among multiple Pre-planted Branches, offline event timing and tie-breaking; Egg Shop UI and visual assets. Owner/modelers supply visuals. D77 approves Watering Pot use as the branch-growth trigger; implementation remains unverified.

**Separate event category:** Bloodmoon Egg remains separate under D74; its acquisition, price, stock, event-pet roster and hatch odds remain OPEN.

## 9. UX and performance

Design for the phone first, then check on PC. Baseline test phone: Infinix Smart 9. Target at least 30 FPS on supported devices.

- HUD: existing approved Shop and Index entry points, currency/income, carry indicator, bat action and spectacle objective. The Pet Index/equipped-pet presentation remains an approved UI direction; no pet content may be fabricated.
- Four shop building placements are approved: Axe, Egg, Speed Multiplier and Equipment. Shop interfaces/windows and their visual layouts are NOT approved. Do not implement or author shop UI until separately approved.
- One contextual mobile action, large touch targets, minimum 14 px text, safe-area handling.
- Entering the lobby automatically stores the carried stump in inventory.
- Bat combat applies only within biome areas, never in the lobby or entrance strip; line-of-sight validation is required.
- Tree Index includes species discoveries only, first-discovery timestamps and milestones at 25%, 50%, 75% and 100%. Mutation discoveries are excluded. Species is recorded when the qualifying specimen enters Growing and begins passive income; only its base income multiplier is recorded.
- Audio cue inventory in Content Registry is approved for asset production. Actual audio assets/IDs and integration are not yet complete. Chop echo is local-only and remains DRAFT for sound design.
- Performance, mobile responsiveness and live behavior must be tested; design approval is not implementation evidence.

### 9.1 First-session onboarding and social progression visibility (D65)

For a first-time player, the intended path is:
1. Spawn in the lobby facing the front-gate/biome entrance.
2. Show the starter Basic Axe (the wooden starter axe), the free bat and inventory HUD immediately. Highlight the Axe slot until the player selects it and the server confirms that the axe is equipped.
3. Show one world pointer to an available tree in Woodland. The player must complete the first chop rather than being given a free specimen.
4. Guide the player to pick up and carry the stump into the lobby. The existing S6 rule automatically stores it on lobby entry.
5. Guide the player to their assigned plot and Branch Converter. The existing stump-to-Branch conversion remains 3 seconds. Place the branch as a Pre-planted Branch; it does not automatically grow or earn income. Show its tree name, rarity, mutations and Branch Luck.
6. Show the one permanent reusable Watering Pot entitlement in inventory and guide the player to click/tap the Pre-planted Branch. The server validates the entitlement, closes mutation eligibility, captures and locks the D93 additive external-bonus size-luck result and stores one size roll. Play the initial 2.0-second water-pour presentation target; after it completes, the specimen enters Growing and passive income begins. Complete onboarding only after the server confirms this Growing transition. The hauling station then becomes the first optional exploration prompt, positioned on the opposite side of the Branch Converter. The four shops, Tree Index and Pet Index remain optional contextual discoveries.

Use one objective and one pointer at a time. The first meaningful reward should arrive within the first 60 seconds. Completing the entire chop-to-water path within 60 seconds is a target to validate against real route length, tree availability and mobile playtests; do not claim it is achieved until measured. A new-player first tree must be reliably available without silently creating a second copy or bypassing normal server authority. Tutorial save/resume/skip behavior and exact first-target availability are implementation specifications still to be completed.

**Social progression:** other players' planted trees should provide visible status. Visitors should be able to identify a planted tree's rarity and inspect its truthful, server-calculated passive income per second. This uses the existing planted-tree/plot system; it does not reintroduce D59 physical pedestals. The exact in-world inspection presentation remains to be specified and approved. The display is actual game income, not an invented trade price or guaranteed exchange value.

**D66/D67/D77 follow-on rules:** D66 approves the public lobby floor-drop/claim sequence described under S6; players may repeat separate handoffs, but the game does not match the exchange or guarantee a return item. C52 keeps detailed drop/claim behavior open. D92 supersedes D77's mutation-discovery timing: the Tree Index records only species when the qualifying specimen enters Growing and begins passive income. Mutation applications are not Tree Index discoveries and do not count toward Index completion. A floor-drop claimant receives no qualifying-returner credit. D77 moves the size roll to Watering Pot use but does not approve a first-tree Large/Gigantic guarantee or boosted odds; C50 remains open.

## 10. Growth and live operations

The extraction loop remains the game's core. The global leaderboard system is approved with four boards: most speed, most stumps carried, most stumps stolen, and highest total passive income (coins/second). These boards rank players globally across servers. The former seasonal/weekly/server challenge ranking package is superseded; server challenges are not included for now.

Exact leaderboard metrics (for example, whether speed means current WalkSpeed or permanent Speed Points, and whether stump totals mean pickups or successful deliveries), tie-breaking, update cadence and persistence technology remain OPEN. Do not choose or implement metric definitions without owner review.

The Colossal Tree Event is fully approved as its own event classification and is not part of ordinary rarity. Its event presentation and content are final; shared participant rewards and contribution bonuses are approved, but numerical reward values await updated progression balance. Repeated completions can earn rewards again.

Daily/weekly goals and event-calendar framework are separate from the removed server challenge system. Do not reintroduce challenges through the leaderboard section.

## 11. Phases

### 11.1 Phase overview

> **Owner work-order override (updated by D53, D65 and D71 on 2026-12-28):** Create the new lobby, six plots, natural unlettered entrance and all six connected biome groups from a clean Blender scene under Map Brief v1.8 (D72). The current base-map deliverable contains no shop buildings or stations: do not include Axe/Egg/Speed Multiplier/Equipment Shop buildings, Branch Converters or hauling stations in this map export. D53's four shop-placement approvals and D65's one-branch-machine-per-plot / hauling-station-per-plot schedule remain separate owner/modeler asset requirements to be coordinated after the base-map blockout is approved; this does not cancel those gameplay decisions. No visual assets are created or placed by ChatGPT. D38 asset ownership remains unchanged.

| Phase | Name | Exit condition | Status |
|---|---|---|---|
| 0 | Foundation | Loader, Config, Net, Data, Analytics and the receipt skeleton run on the server | Accepted for progression, not fully accepted. Historical Studio regression: 161 passed, 0 failed, 11 LIVE-ONLY skipped. Batch A: PASS WITH EVIDENCE LIMITATIONS. R3 live Batch B evidence is recorded separately. R4 live attempt (PlaceVersion 58) was PARTIAL: B1 and B4 PASS; B2/B3 direct logs incomplete; B5 not run; B6/B7/B10 UNVERIFIED; cleanup UNKNOWN. R4 marker/key consumed; do not replay. See Phase Tracker and R4 session log. |
| 1 | Core vertical slice | Lobby, six fixed plots and a new clean-Blender six-biome map foundation, followed by the complete extraction loop | Local six-plot allocator implemented; new Blender blockout and physical map not yet delivered/owner-approved or integrated |
| 2 | Competitive stability | Stump recovery and anti-grief hold in six-player tests; saves survive | Not started |
| 3 | Progression and economy | Six coin-only axes; integrated six-level permanent hauling/speed progression; plot expansion; hidden biome totems; approved Speed, Coin and Luck products work; economy re-run | Not started |
| 4 | Signature spectacle | Rare trees and one Colossal Tree Event work on the baseline phone | Not started |
| 5 | Collection and social | Tree Index, Pet Index presentation and four global leaderboards work | Not started; server challenges are not included for now |
| 6 | Expansion and live operations | More species, World Tree Siege, Golden Tree Rush, seasons | Not started |

Launch candidate means phases 0 to 5 complete. Phase 6 is post-launch. Every phase passes a baseline-phone check before exit. The new clean-Blender map must include the lobby, six plots and all six connected biome groups; no retired GLB is a source. Full gameplay behavior and polish in every biome remain separate work and are not proven by map integration.

**Phases 1 to 5 in one line each.**
- **Phase 1:** S2 to S8, S10, scripted Secret tree and rival, first-session flow, mobile HUD, with Woodland as the first playable biome. The new map foundation must contain all six approved biome groups and six plots, using no geometry or coordinates from the retired GLBs. Kill criteria (APPROVED): at the six-player-per-server playtest, stop and fix if the median tester has not completed one chop-to-water loop in 5 minutes, fewer than half ask to keep playing after 10 minutes, fewer than half of valuable-stump carriers call the fight fair, or the Infinix Smart 9 stays under 30 FPS after one optimisation pass. Also no duplicated stumps.
- **Phase 2:** S4 and S5 edge cases, disconnect handling, entrance strip, rejoin saves, up to six concurrent players. No duplication or loss across all cases; griefing reports reviewed.
- **Phase 3:** Six coin-only axes; integrated six-level permanent hauling/speed progression with fixed one-second haul interval; plot expansion; hidden biome totems; full biome gameplay kits; approved paid Speed/Coin/Luck products after D51 interaction and coin-pack grant rules are resolved; isolated test purchases; and economy re-run on measured data.
- **Phase 4:** S1 Director, signature trees, chop echo, Greedmark beacon, weather and the launch mutations including Notorious; the Colossal Tree Event last (Should), with the Celestial mutation and the Tree of Life.
- **Phase 5:** Tree Index, Pet Index presentation, four global leaderboards, approved goals, offline toast, closed playtest and release checklist. Server challenges are not included.

**Cut order if behind:** 1 Colossal Tree Event, 2 chop echo, 3 tap-chop timing, 4 totem tiers 4 to 6, 5 daily and weekly goals. Server challenges are not in the current scope. Cannot cut: the extraction loop, saving, receipts, mobile controls, the first-session flow, server authority over coins, stumps and speed.

**Scope.** Must: extraction loop with Greedmark rules, six fixed plots with free placement, six axes, integrated six-level hauling/speed progression, six-biome map foundation, six functional biome kits, Branch Converter, per-second tree income, plot expansion, totems, weather with the launch mutation set, Tree Index, four global leaderboards, all three approved Robux product categories with compliant receipt handling, analytics, saving, anti-exploit basics, mobile controls and first-session flow. The current map foundation contains the lobby, six plots and six biome groups. The owner/modeler asset schedule also includes one Branch Converter in front of each plot/base and the corresponding hauling station on the opposite side, required for D65 first-session onboarding. Four shop building placements are approved for owner/modeler scheduling under D53; shop UI is not approved. Should: Colossal Tree Event, Greedmark beacon, chop echo, daily and weekly goals, scripted rival. Could: tap-chop timing, species behaviors. Not in current scope: server challenges, World Tree Siege, Golden Tree Rush, seasonal content beyond the framework, additional biomes, any other Robux products, prestige and newcomer shield. Egg/pet contents and gameplay timing remain OPEN for owner-led production; do not infer launch inclusion or exclusion from the shop placement decision.

**Definition of done (every feature).** Works on PC and phone, and with 2 or more clients (up to 6) for anything that replicates. Server authority kept; every remote validated and rate limited. Saved data round-trips on leave and rejoin. Feedback on two channels; no popup that appears by itself. Ten minutes on the Infinix Smart 9 with no FPS decay and flat memory. Analytics events added; no number outside Config. No duplicate system; names follow the registry.

**Release checklist (every build).** Smoke test, regression list, multi-client test, low-end phone test, save and load round trip, purchase test, and an Error Report check one hour after publish. Before launch, test-only modules (Phase0Tests, Tests folder, harness scripts) are removed from the published build.

**Ownership.** One owner per system. A handoff note says what changed, which files, what was tested, risks and the next action. A system that passes its phase is Stable and only its owner changes it. Roles (D73): the owner is project director and final authority; Claude is architect and code constructor; ChatGPT is independent reviewer and verifier and implements only when the owner assigns it. One active writer per task and one assistant in the live Rustudio place at a time. No dates are committed; phases are gated by evidence, not the calendar.

### 11.2 Phase 0 finishing process

**Scope.** Loader, Config, Net, Data (ProfileStore), Analytics, receipt handler skeleton, anti-exploit basics. No gameplay.

**Closure status (D31).** Phase 0 is **Accepted for progression**, not **Fully accepted**. Studio and source evidence supports progression. The original Phase 0 exit condition remains unmet because live evidence is incomplete. A document update or source compile is never a live test pass.

**Five acceptance criteria — current evidence**

| Criterion | Current evidence | Status |
|---|---|---|
| 1. Bad remotes are rejected | Batch A recorded T2 validation, T3a cadence, T3b burst outcome, require/init failure handling, restoration, and final boot in the isolated test place. T3b procedure is PARTIAL; network type and numeric RTT are UNVERIFIED; final A1/A5 live smoke was owner-reported without a screenshot, with Studio Play corroboration. | PARTIAL — evidence limitations remain |
| 2. A profile saves and loads | H0–H15 fake-store regression: 16/16 PASS, plus owner-reported R3 LIVE B2/B3 profile load and exact marker-save confirmation, owner-reported B5 PlayerRemoving release, and screenshot-inspected B4 rejoin on a different JobId. | PASS — the scoped isolated live profile load/save/rejoin path was demonstrated; this does not prove actual server-restart recovery or DataStore failure handling. |
| 3. A second server cannot load a held profile | R3 B5/B4 proved sequential PlayerRemoving release followed by rejoin in a different JobId. It did not attempt a second-server load while the first server still held the real owner profile. Tier B remains a narrow synthetic handoff result; B6 observer was excluded. | UNVERIFIED — simultaneous held-profile contention is not demonstrated |
| 4. An analytics test event logs | Studio wrapper and unit-test evidence exists. Creator Hub delivery and budget under real concurrency have not been verified. | PARTIAL |
| 5. Receipt idempotency passes | Fake-environment tests exist. No real Developer Product delivery or Roblox receipt retry was tested. | PARTIAL |

**Historical LIVE-ONLY checks.** Preserve the original eleven checks and their narrow evidence boundaries: (1) live Loader failure — PASS (Batch A); (2) real client RemoteEvent firing — PASS (Batch A T2); (3) rate limits under real latency — PARTIAL (T3a PASS, T3b procedure PARTIAL; network/RTT not recorded); (4) cross-server profile locking — PASS only for the narrow Tier B synthetic handoff, while actual simultaneous held-player-profile contention remains UNVERIFIED; (5) persistence across real server restarts — PARTIAL (synthetic round-trip plus R3 live save/release/rejoin across JobIds; no actual server restart); (6) real DataStore failures/throttling — SKIP; (7) session release on real server shutdown — SKIP (R3 B5 tested PlayerRemoving, not shutdown); (8) Creator Hub analytics delivery — UNVERIFIED; (9) analytics budget under real concurrency — NOT TESTED; (10) real Developer Product receipt delivery — NOT TESTED; (11) Roblox receipt retries — NOT TESTED. Batch A and R3 close only the exact behaviors demonstrated by their separate evidence records.

**Accepted for progression** means the new Blender source and owner-approved neutral blockout are saved, the new export is structurally checked and imported into the isolated test place, and the required Studio checks pass; remaining live work is scheduled. This level is met. **Fully accepted** requires PASS evidence for all five criteria from live-server behavior in the isolated test experience. This level is not met.

**Phase 0 work record**

| Step | Work | Current state |
|---|---|---|
| P0-1 | Studio verification of modules (MOCK/STUDIO) | PASS: 161 passed, 0 failed, 11 LIVE-ONLY skipped (historical aggregate) |
| P0-2 | Repaired source and test harness archive with hashes; preserve pre-repair backup | PASS; archived source fingerprints verified |
| P0-3 | Isolated test experience | Place 122381743902063; universe 10787052135 |
| P0-4 | Technical debt and hardening | F2 rate-limit strike-policy change implemented and Studio-verified in isolated v52 local candidate (2026-12-17); not published or adopted in main experience. Other findings remain tracked in Technical Debt Register. |
| P0-5 | Batch A boot/network | PASS WITH EVIDENCE LIMITATIONS (2026-12-15); see Phase Tracker and Batch A evidence note |
| P0-6 | Batch B data/session | Owner approved **B1–B5 + B10 only** on 2026-12-16. Studio preflight is complete; live execution has not occurred. |
| P0-7 | Batch C analytics delivery/budget | Scheduled before Phase 2 exit; separately gated |
| P0-8 | Batch D receipt delivery/retry | Scheduled before Phase 3 exit; separate approval and purchase/Robux controls required |
| P0-9 | Final Phase 0 acceptance report | After all required live criteria have evidence |

**Batch B exact approved boundary (2026-12-16).**

- Isolated experience only: PlaceId `122381743902063`, UniverseId `10787052135`.
- Owner profile subject: UserId `1692466097`.
- Dedicated DataStore: `P0_PlayerProfiles_BatchB_20261215`; prefix `P0B_Player_`; exact permitted key `P0B_Player_1692466097`.
- Profile version 1; `UseLiveStoreInStudio=false`; Studio must use ProfileStore.Mock. No observer ID is configured.
- Approved checks: B1 exact environment/namespace validation; B2 owner profile load; B3 one exact run-marker save with confirmed callback; B4 fresh-server rejoin and marker readback; B5 PlayerRemoving release verification; B10 removal and uncached absence readback of only the exact owner test key.
- Single-use run marker: `P0B-20261216-R2`. The previous R1 marker was conservatively retired during the probe correction; no live join or DataStore operation occurred. Publishing without an owner join does not consume R2; never reuse it after the first owner join/test attempt. Any retry requires a new marker and a newly reviewed/published guarded build.
- Rustudio Output seq56 records Publish success for version 45, followed by a separate Save confirmation error at seq58–59. The corrected R2 guarded build was subsequently saved as version 46 (Output seq95; 195 instances; `unsaved_changes=false`) and backed up locally. Version 46 is saved but not yet published. Independently verify the current Published version and actual live server metadata before any profile operation.
- Studio evidence: H0–H14 15/15 PASS, actual Player Mock lifecycle PASS, Main Studio guard PASS, and Main/Probe/Data/Config compile PASS. The probe's post-GetAsync shutdown re-check was added after static race review; updated Probe compile PASS (25 functions, 1,233 optimized instructions / 1,424 O0). These are MOCK/STUDIO/source results, not LIVE persistence evidence.
- No Batch B live DataStore request, owner profile load, marker write, fresh-server rejoin, live release, or exact-key deletion has occurred.

**Stop conditions.** Stop on any wrong place/universe/namespace, unexpected or malformed marker, non-owner profile load, ambiguous session state, unconfirmed save, unexpected DataStore response, shutdown during release verification, or unconfirmed deletion. No automatic retry. If deletion cannot be verified, retain and document the exact test key; never report cleanup PASS.

**Excluded from this approval.** B6 second-server observer, B7 controlled shutdown, B9 deliberate live request flooding, other player profiles, production place/data, purchases, receipts, Robux, analytics delivery, and gameplay changes. Batch C and D remain separately gated.

**Publication and rollback.** The approved Batch B work uses publications to the isolated test place only: the corrected guarded build and the restored build. The owner's later full-authority instruction authorizes additional test-place-only publications needed for this correction and restoration. Production is never included. After successful B10 evidence, restore the exact version-33 Data and Config baselines and the original 11-line Tier A + Tier B Main, remove the temporary probe, verify rollback, then publish the restored test place. The Data and Config rollback sources were compared against historical isolated test-place version 33 and match. Never access or publish the production place.

**Evidence rule.** Record PASS / FAIL / PARTIAL / SKIP / UNVERIFIED with environment MOCK / STUDIO / LIVE and the supporting artifact. Static review, compilation, Studio Mock, owner report, and live-server observation are distinct evidence types.
## 12. Decisions

## 12. Decisions

### 12.1 Approved decisions

Earlier decisions D1–D38 remain recorded for provenance, subject to the explicit supersessions below. D39–D55 are the 2026-12-21 owner decisions; D43 and D45–D52 were finalized on 2026-12-26 under the owner's direct approval and delegated authority. D56–D58 record additional economy/gameplay values; D60–D62 are owner approvals from 2026-12-27 and D63 is the owner-delegated spawn calculation recorded on 2026-12-27:

| ID | Owner-approved rule |
|---|---|
| D39 | Trees and pets use Common, Uncommon, Rare, Legendary, Mythical, Secret in that order. Secret is a distinct top rarity. 0.01% was an example only, not a final probability. |
| D40 | Egg Shop is officially included. Egg names: Wild/Common, Enchanted/Uncommon, Ancient/Rare, Primal/Legendary, Mystic/Mythical, Eternal/Secret. Original OPEN status is superseded by D75 for ordinary contents, prices, stock, hatch odds and passives; visual assets remain owner/modeler work. |
| D41 | Historical stump-lifetime baseline: Common/Uncommon/Rare 60 seconds; Valuable and Mythical/Secret 20 seconds; timer pauses while carried and resets on each drop. D60 supersedes the older Legendary duration; D62 defines the independent spawn-slot replacement clock. |
| D42 | Bat target eligibility is any visible valid player inside a biome, not only stump carriers. Lobby is safe; immunity ends on entering a biome. Line of sight is required. A hit victim has 3-second immunity; a thief has 2-second immunity. Immunity blocks all incoming bat attacks even when not carrying a stump and applies only to the affected player. |
| D43 | S3 contribution threshold is 10% of maximum tree HP from server-applied damage only (capped at remaining HP). Highest eligible connected contributor receives the one initial stump award; ties go to the contributor who first crossed threshold, with server action sequence resolving same-tick ties. Disconnect before resolution excludes reward and participation credit. |
| D44 | Existing audio cue inventory is approved for asset production. Chop echo is heard only by the individual player and is not replicated; sound design remains DRAFT for owner review. |
| D45 | Hidden biome totems have per-player permanent ownership, max two copies per type, personal cooldowns, no same-tier stacking, and up to six matching-tier trees covered per copy subject to map-radius validation. Prices/bonuses/cooldowns are finalized in §5.12. |
| D46 | HISTORICAL. The original delivery-triggered combined species/mutation discovery rule was superseded by D67's qualifying-returner pipeline and then by D92. Current Tree Index records species only when the qualifying specimen enters Growing and begins passive income; mutation applications are not Index entries and do not count toward the denominator. The frozen launch species denominator and 30/60/120/240 income-minute milestone rewards remain active. |
| D47 | Four permanent global boards: permanent WalkSpeed, unique secured stump deliveries, qualifying completed theft deliveries and current planted-tree income/second. Equal scores share rank. Server-owned OrderedDataStores; current income writes are throttled to one per player per 60 seconds. |
| D48 | Colossal eligibility is 10% maximum event HP in server-applied damage. Each eligible connected participant receives 10 shared income-minutes plus up to 20 contribution minutes. One Celestial physical specimen is part of the event; its drop position/contest rule is clarified by D61. All eligible participants receive shared coin reward and participation credit. Unique event IDs enforce idempotency; later events may reward again. |
| D49 | Complete per-rarity mutation values are recorded in §5.7. D94 supersedes D49's multiplicative stacking method only; the individual ordinary mutation values and ordinary-tree ×40 total modifier cap remain unchanged. Celestial remains a separate Colossal signature factor under the Colossal rules. |
| D50 | Axe prices are final and coin-only. No additional unlock requirements. Purchasing an axe equips/replaces the current axe; previously purchased axes can be re-equipped through the Axe Shop. |
| D51 | Six-level price/output/base-speed table, permanent WalkSpeed curve, 4%-per-stump-tier carry slowdown and paid-Speed-as-Speed-Points-per-haul interaction are finalized in §§5.9 and 6.2. Fixed one-second interval remains. |
| D52 | Five coin pack prices remain 50/100/300/500/1,000 Robux; 300 Robux is the 9-hour income anchor. The exact formula, minimum grants and PurchaseId-keyed cap remainder are in §6.1. |
| D53 | Four shop placements are approved: Axe, Egg, Speed Multiplier and Equipment. Shop interfaces are not approved. Purchase processing functionality is approved; specific item contents/prices require owner approval unless separately marked final. |
| D54 | HISTORICAL, superseded by D73 (2026-12-28). Codex is assigned a combined end-to-end engineering role covering code construction, architecture, repository edits, Rustudio operation (when connected), testing, verification and documentation. This records project authority only; actual GitHub/Rustudio account permissions and tool availability must be separately configured and verified. One active writer and one active Studio editor remain mandatory. |
| D55 | Master Guide v1.5 is the single active design authority. Earlier separate guide snapshots are retired from the current repository workflow; the v1.0 snapshot file is removed. Git commit history is retained and is not rewritten. |
| D56 | Ordinary tree chopping requires an equipped axe tier at least one below the tree tier. A planted specimen earns using the lower of its own tier and the player's highest owned axe tier; buying a higher axe raises eligible existing specimens' income tier without rerolling or losing the specimen. |
| D57 | A counted theft requires a successful bat-hit transfer and successful lobby delivery. Each unordered player pair may contribute at most one counted theft in a rolling 30-minute window, in either direction. Physical theft remains possible during the window; only Notorious and stolen-board progression credit are suppressed. |
| D58 | Tree HP multipliers are 1.00/1.25/1.50/2.00/3.00/4.00; base-income multipliers are 1.00/1.25/1.75/2.50/3.50/5.00. Size multipliers remain 1/1.5/2.5/5 with base odds 80/15/4.5/0.5%; paid Luck ×2 odds are 66.7/25/7.5/0.8%. The former uniform tree spawn percentages are superseded by D62's per-biome pools. Pet probabilities and benefits were OPEN at D58 and are approved later by D75. | DELEGATED DECISION 2026-12-26; spawn-selection portion superseded 2026-12-27. |
| D60 | Legendary stump lifetime is **30 seconds at every biome tier**, including Tier 4+ Legendary stumps previously classified as Valuable. Common/Uncommon/Rare remain 60 seconds; Mythical/Secret remain 20 seconds; Colossal/event stumps remain 20 seconds. | OWNER-APPROVED 2026-12-27. Supersedes the earlier Legendary part of D41 only. |
| D61 | The single physical Colossal specimen is dropped approximately **1–2 meters in front of the highest-damage eligible connected contributor**. This contributor chooses the drop location, not guaranteed possession. The specimen remains a single contestable world object and follows normal pickup/carry/delivery; it is not auto-inserted into inventory. | OWNER-APPROVED 2026-12-27. Clarifies the physical specimen portion of D48; D48 coin rewards and eligibility remain unchanged. |
| D62 | When a tree is chopped, its biome spawn slot immediately starts an independent vacancy timer. After the fixed delay for that biome, the server rolls the biome's weighted pool and replaces the tree in the same slot. The seven outcomes are Common, Uncommon, Rare, Legendary, Mythical, Secret and Colossal Tree Event. Replacement happens whether the old stump remains uncarried, is picked up, delivered, or expires; the stump timer does not control the slot timer. | OWNER-APPROVED 2026-12-27. Its lifecycle remains active; D63 fixes the delay and separates Colossal from ordinary rarity selection. |
| D63 | Every tree spawn slot uses a fixed **15-second vacancy timer** after the server confirms its tree has been chopped and destroyed. The timer starts immediately and is independent of the old stump remaining uncarried, being picked up/carried, being delivered or expiring. At zero, the server rolls one of six ordinary rarities from the biome-specific table: Common, Uncommon, Rare, Legendary, Mythical or Secret. The six probability rows and normalized formula are in §5.6 and Field 03. Colossal was initially described as a server-local hourly event; D64 supersedes that interim interpretation with one globally synchronized UTC-hour roll and six biome-native variants. | OWNER-DELEGATED CALCULATION / DESIGN DECISION 2026-12-27. The ordinary 15-second timer and six rarity tables remain active. D64 supersedes only the initial Colossal schedule/variant interpretation. |
| D64 | The Colossal grade consists of six biome-native variants above Secret: Natureroot Symph (Mossroot), Emberheart Sovereign (Emberleaf), Cactussile Comb (Sunscar), Prismcore Colossus (Glimmervault), Moonveil Elder (Moonwhisper), and Tree of Life (Seraph Haven). At each exact UTC hour boundary, one globally synchronized **5%** chance roll is derived from the shared UTC hour key and server-only deterministic seed; if it succeeds, conditional variant shares are 40/25/15/10/7/3%, making actual per-hour chances 2.00/1.25/0.75/0.50/0.35/0.15%. All live servers derive the same variant and global event ID but host separate local battle instances. Each variant has a fixed home-biome event anchor at the far end in front of that biome's gate; projected footprint targets are 30/32/34/36/38/40% of usable biome area. Ordinary tree replacements retain the 15-second timer but select a random valid candidate marker throughout the biome, filtered by actual model footprint and clearance; a logical slot may use a different physical marker on replacement. Mythical-tree target footprint is approximately 5–20% of usable biome ground area. Tree of Life is removed from the ordinary Seraph Haven Secret roster; its species name is OPEN. Colossal base-income multipliers ascend ×3.00/×3.25/×3.50/×3.75/×4.00/×4.25; D64 originally combined each base multiplier with locked Gigantic ×5 and Celestial ×2.5 to derive fixed factors ×37.5/×40.625/×43.75/×46.875/×50/×53.125; D77 supersedes this fixed-size/final-factor part. The base multipliers and Celestial ×2.5 remain. Colossal size is rolled at watering under D77, and D84 resolves the distinct-mutation Colossal product and the ×80 complete-modifier cap; Colossal remains outside the ordinary-tree ×40 cap. Existing D48 rewards and D61 physical specimen drop rules remain; the global UTC-hour event ID is the per-player idempotency key across server hops. D86/D87 resolve Colossal HP at 600× ordinary tree HP, the 30-minute UTC-hour event window, per-swing home-tier cap and 10% contribution threshold; owner-run LIVE playtesting remains acceptance validation. | OWNER-APPROVED DESIGN REVISION 2026-12-27. It supersedes D63's server-local/Seraph-only Colossal schedule and single Tree of Life variant. Random ordinary-marker regions, fixed event anchors, actual model footprints/clearance and event expiry/next-hour cleanup are owner-approved under D85/D86; runtime scheduler and cleanup verification remain gated until integration. No code or assets are implemented by this documentation decision. |
| D68 | Owner-approved biome identity and tree-name revision. Current biome names: Woodland (formerly Mossroot Glade), Autumn Grove (formerly Emberleaf Woods), Sandstone Valley (formerly Sunscar Dunes), Crystal Peaks (formerly Glimmervault), Twilight Forest (formerly Moonwhisper Grove), and Heaven's Garden (formerly Seraph Haven). Ordinary Secret names: Woodland — **The Worldroot**; Autumn Grove — **OPEN**; Sandstone Valley — **The Sunken Sun**; Crystal Peaks — **The Shattered Crown**; Twilight Forest — **Evernight**; Heaven's Garden — **Icarus' Promise**. Colossal event names, in biome order: **The Mother Tree**, **The Crimson Harvest**, **The Living Oasis**, **The Crystal Heart**, **The Nightwing Bloom**, and **Tree of Life**. Common/Uncommon/Rare names remain as currently recorded; Legendary/Mythical species names remain OPEN. This is a naming/identity revision only: D64's 5% global UTC-hour schedule, conditional shares, per-hour probabilities, base-income multipliers, footprints, event anchors and rewards remain unchanged by D68. The former unresolved HP/timeout wording in this historical D68 row was later superseded by owner-approved D85/D86 (30-minute expiry/cleanup and 600× ordinary-tree HP) and D87 (damage cap). The biome names do not change map appearance, GLB/source assets, biome theme/atmosphere, totem placements, tree spawn regions/markers, combat boundaries, specimens or mechanics. Modelers own all visual asset creation and placement; no models, visuals, animations or VFX are created or implemented by this decision. The selected names are approved design labels, not proof of asset or runtime integration. | OWNER-APPROVED 2026-12-27. Supersedes prior selected Secret and Colossal labels only to the stated extent; Autumn Grove Secret and all unselected rarity names remain OPEN. |
| D71 | **Map-source reset and clean Blender rebuild.** The owner rejects and retires both prior map files: `ChopATreeTest_Map.glb` and `ChopATreeTest_Map_REPAIRED_launch_6biomes (1).glb`. They are removed from the current repository tree and must not be reused as geometry, coordinate, dimension, hierarchy, marker or anchor sources. Build a completely new map from a clean Blender scene using the owner-approved Modeler Handoff v1.7: natural text-free lobby, six equal plots in the approved two-bank layout with a shared horizontal aisle, broad unlettered entrance and safe strip, and six connected biomes in the approved order. The current map deliverable excludes shop buildings, Branch Converters and hauling stations; their separately approved/scheduled asset work remains outside this base-map delivery. The owner/modelers must submit a neutral blockout, measured area report and required views for owner approval before detailed modelling. The editable Blender file is the working source; any new GLB is exported only from the approved new scene and must undergo later import/scale/collision/mobile validation. | OWNER-APPROVED 2026-12-28. Supersedes D37 and all prior GLB-first map instructions. Deletion applies to the current repository tree; Git history is not rewritten. No new map asset, import or runtime validation is implied. |
| D72 | **Map Brief v1.8.** Replaces handoff v1.7. Plot_01/Plot_02 are nearest the biomes, Plot_05/Plot_06 nearest spawn. Spawn plaza is at the lobby end farthest from the biomes, facing them. No gates between biomes: each Colossal anchor sits just before the biome's far natural edge and the route splits around the clearing. The base map reserves empty pads for Branch Converters, hauling stations and shops, a totem nook per biome, and includes invisible technical helpers (zones, spawn points, plot planting bounds, tree areas, anchors). Stud sizes in v1.8 are test values until the blockout is approved. | OWNER-APPROVED 2026-12-28 ("yes. Go on" to the proposed choices). Clearing shape at footprint targets remains OPEN (C53). Nothing imported or tested. |
| D73 | **Assistant roles.** Claude is architect and code constructor; ChatGPT is independent reviewer and verifier and implements only when the owner assigns it; one writer per task. Replaces the earlier Codex-primary wording. | Taken from the owner's Project instructions and applied 2026-12-28 under the owner's repository clean-up authority. Owner may reverse. |
| D74 | **First-release Bloodmoon themed event.** Bloodmoon is the first themed event included in the initial public release. It is a dedicated, event-only Bloodmoon weather experience and is excluded from the ordinary weather rotation. The separate event catalogue includes one dedicated **Bloodmoon Egg** and multiple distinct Bloodmoon-exclusive pet types that can be hatched from it. Preserve the earlier approved cadence that the event starts exactly once per hour; this is a recurring event start, not a 20% ordinary-weather probability. The event weather retains the approved Crimson identity and ×7 size-luck reference as event-owned effects. UTC start anchor/cross-server synchronization, phases/objectives, event-weather application/cleanup, event rewards and eligibility, event egg acquisition/currency/price/hatch odds, pet roster/count/names/rarities/abilities/passives/equip capacity, join/rejoin behavior, and server/remote contracts remain OPEN for detailed specification. The event and all supplied visual/audio assets must be integrated and tested before the first public release. Owner/modelers retain responsibility for the Bloodmoon visual/audio assets; this decision creates no assets and proves no implementation. | OWNER-APPROVED DESIGN SCOPE 2026-12-28. Supersedes the ordinary-weather and late-production/deferred status for Bloodmoon only to the extent stated. The former 1.84%-per-five-minute / 20%-per-hour ordinary-weather chance is retired. No code, Config, asset, runtime or release readiness is implied. |
| D75 | **Ordinary Egg Shop and pet system.** Approves six ordinary egg categories, independent personal hourly restock chances, all 30 ordinary pets, rarity assignments, hatch distributions, signature passives, bonus traits and two-passive calculations. The former price bands were based on the pre-D80 economy and are superseded by D80 pending recalculation; no current numerical egg price band is approved by D75 after D80. The exact fixed price for each egg remains OPEN. Each player has at most one personal pending stock unit per egg tier; stock persists until purchased and never expires. No shared shelf, paid restock or countdown pressure. Restock checks are independent per tier at server-UTC hourly checkpoints; offline missed checks use equivalent cumulative probability and grant at most one unit per tier. Uses existing Coins only; no second currency. Coin Developer Products make ordinary egg hatching a Paid Random Item: disclose stock and all final pet outcomes, use the same server-owned source for odds display and rolls, and gate with PolicyService/ArePaidRandomItemsRestricted. Restricted users are blocked; lookup failure fails closed. No direct Robux egg sale, paid pet-odds modifier, bonus reroll, paid restock, pet trade or paid hatch skip. Mutation passives target the Pre-planted Branch stage; exact target-selection and event timing details remain OPEN, while Tree Index mutation recording is defined by D77. Shop UI and visual assets remain unapproved/owner-modeler-supplied. Bloodmoon Egg remains separate under D74 with details OPEN. | OWNER-APPROVED DESIGN APPROVAL 2026-12-28. D80 later supersedes its six numerical price bands only; the content, stock and hatch rules remain active to the stated extent. |
| D80 | **Biome tier-income ratio and dependent coin-price recalculation.** Each biome tier pays 10× the previous tier: Common Small base income is Tier 1–6 = 1 / 10 / 100 / 1,000 / 10,000 / 100,000 Coins per second. The top of the value range in biome N must exceed a typical Mythical in biome N+1: best Secret comparison ×40 vs ×35; a typical Secret does not automatically exceed the next biome's typical Mythical. D80's original Tree of Life Colossal reference ×53.1 used D64's fixed-Gigantic assumption; D77 supersedes fixed Gigantic, and D84 records the current rolled-size/Colossal-mutation comparison. Re-scale income-linked axe, plot-expansion and totem prices by `(10/125)^(tier−1)` to preserve the intended price-to-afford anchors. New prices are in §§5.4, 5.8 and 5.12. Speed Upgrade prices are not rescaled. The 9-quadrillion balance cap remains, but the model no longer predicts the cap is reached in normal late play. Egg price bands, Coin-pack worked examples and remaining pet-value calculations require recalculation under the new economy. | DELEGATED CALCULATION 2026-12-29 under the owner's full authority over economy values. Supersedes the former 125× tier ratio and dependent price schedules; does not alter the existing profile schema or runtime Config. The pre-D84 fixed-Gigantic Tree of Life comparison is superseded by D84. |

D34–D38 remain active only to the extent not superseded: six fixed plots, six-player server target and owner/modeler asset ownership remain active; D37's repaired-GLB source selection is superseded and retired by D71. **D36 is partially superseded by D53 and D65:** D53 lifts the earlier shop-building deferral only for the four approved shop placements; D65 lifts the branch-machine and hauling-station deferral to the extent required for the first-session chop-to-plant path. D4's one-branch-machine-in-front-of-each-plot arrangement remains; the hauling station is to be placed on the opposite side of the corresponding Branch Converter. These assets are added to the owner/modeler schedule, not created or placed by ChatGPT. Shop interfaces remain NOT APPROVED. D38 continues to assign all visual asset creation/placement to the owner and appointed modelers. D21's egg/pet deferral is superseded by D40 only to the extent that Egg Shop is reopened and content is now OPEN for owner-led production; no egg/pet contents, pricing or acquisition method are invented here.

| D92 | Owner-approved 2027-01-01: permanent Watering Pot granted on successful profile load, PC/mobile click/tap watering, explicit target-specific Shovel confirmation on all platforms, no Branch/tree theft or cross-plot state-changing interactions, existing biome-only bat stump theft retained, undelivered carried stumps drop into the world on disconnect under owner-final D96; no inventory recovery, Tree Index records species only at Growing/income start and stores base multiplier only, and all active Branch/weather/pet/paid/event size-luck sources multiply together at watering. Supersedes conflicting D67/D77 discovery timing and max-source luck rules. The disconnect clause originally recorded here is superseded by owner-final D96. |

| D94 | **Additive ordinary mutation-income stacking and Pre-planted-only mutation window (delegated calculation; owner gameplay clarifications, 2027-01-01).** For ordinary Common-to-Secret trees, each distinct mutation contributes its bonus above ×1.00: `MutationFactor = 1 + Σ(m_i − 1)`. Do not multiply distinct mutation factors together. Existing rarity-specific and pet-sourced mutation values remain unchanged; one type can appear only once, successful distinct applications remain permanently attached, and a repeated hit is ignored. Weather/pet mutation additions occur only while the specimen is Pre-planted; watering locks the mutation set. Notorious eligibility remains earned by two qualifying stump steals before delivery, but its mutation is attached when the qualifying Branch first enters Pre-planted. The full `rarity × size × MutationFactor × (1 + totem bonus)` remains capped at ×40. Free placement is allowed at any valid point on the owner's plot ground only; not on walls, outside the plot, in the lobby or on other surfaces. Tree Index remains species-only under D92. Colossal/Celestial mutation income remains separate under C61. | DELEGATED FORMULA CHOICE explicitly assigned by the owner; placement and mutation-lifecycle details are owner clarifications. Supersedes D49's multiplication rule only, while preserving all existing individual mutation values and the ordinary ×40 cap. No Luau/Rustudio/runtime behavior is implied. |

### 12.2 Deferred, open and rejected

| Item | Current status | Boundary |
|---|---|---|
| Ordinary Egg Shop stock odds, roster, hatch odds and passive design | APPROVED by D75; numerical price bands superseded by D80 | Existing Coins only. Recalculate the six price bands and select fixed prices before purchase configuration. |
| Ordinary egg/pet implementation inputs | PARTLY OPEN | Bonus-trait selection weights among Quickened, Focused, Resonant and Lasting; max equipped pets; inventory/overflow; duplicate handling; hatch presentation/duration; and mutation-passive target/Index integration remain open. The approved PDF gives the chance of receiving any bonus trait but does not weight the four trait types. |
| Paid-random disclosure and eligibility | REQUIRED before implementation | Coin packs supply the same Coins used for eggs. Disclose stock and hatch odds; PolicyService gate; restricted accounts blocked; lookup failure fails closed. |
| Egg Shop UI and egg/pet assets | NOT APPROVED / owner-modeler work | Building placement is approved; interface/layout and all egg/pet visuals/models/animations remain owner/modeler-supplied. |
| Bloodmoon first-release event | APPROVED SCOPE / OPEN DETAIL | Event-only weather, Bloodmoon Egg and multiple exclusive pets; timing, rules, prices, odds, roster and rewards remain open under D74. |
| Shop interfaces/layouts | NOT APPROVED | Placement approval is not UI approval. |
| Ordinary tree spawn schedule | APPROVED by D63 | Fixed 15-second vacancy timer and six biome rarity tables remain active. |
| Colossal event placement and global schedule | DESIGN RESOLVED by D64/D85/D86; IMPLEMENTATION PENDING | Shared 5% check at each UTC hour boundary; C47's fixed HH:00–HH:30 window and unfinished-event cleanup are owner-approved for implementation. Runtime global sync, scheduler and idempotent cleanup remain unverified. |
| Colossal HP/fight duration | DESIGN RESOLVED by D86/D87; LIVE ACCEPTANCE PENDING | Common HP = 600 × ordinaryTreeHP(t), no per-variant HP factor; D87's home-tier per-swing cap and 10% contribution threshold apply. Owner-run LIVE testing remains required for encounter feel and completion-rate validation. |
| Totem spatial coverage | UNVERIFIED | Logical values approved; actual positions/radii need map validation. |
| Weather size-luck tables | OPEN numerical inputs | Base and Luck ×2 exist; ×1.5, ×4, ×7 remain needed. |
| Chop echo sound design | DRAFT | Exact sound characteristics/trigger remain open. |
| Legendary/Mythical ordinary tree names; Autumn Grove Secret | OPEN owner-led production | Do not invent names/assets. |
| First-session onboarding | APPROVED by D65 | Target availability, tutorial persistence and implementation remain to be verified. |
| Lobby stump floor-drop / player trading | APPROVED concept (D66); lifecycle set by D88 and D89 | No pet trading is approved. |
| First planted tree Large/Gigantic bonus | OPEN proposal (C50) | D77 moves the ordinary size roll to watering but does not guarantee or boost the first tree's size. Keep normal odds until a separate precise approval. |
| Runtime implementation and verification | Separate development status | Design approval is not implementation or test evidence. |

### D77 proposal — pending owner approval (2026-12-28; not active)

The owner requested a pet progression proposal after D75. The full proposal is in [[02 Game/08 Game Field Directory/13 Eggs and Pets]], §10. D75 remains the active design authority until an explicit owner approval replaces it.

- Pet inventory target: 60 owned copies, including equipped pets; duplicate hatches are allowed and each copy has a stable unique identity.
- Requested equip progression: start with 3 slots, purchase upgrades to 4, 5 and 6; maximum 6. Proposed Coin prices: **240,000; 45,000,000; 5,625,000,000** respectively (total **5,670,240,000**).
- Proposed plot incubation: three separate egg positions, with Wild 10m, Enchanted 20m, Ancient 40m, Primal 60m, Mystic 180m and Eternal 360m hatch times. See Field 13 for the proposed server-timestamp and claim behavior.
- Trait-rarity probabilities are not included. The current Coins wallet is Robux-purchasable through Coin Developer Products, so adding random trait outcomes would expand a paid-random item system. A deterministic trait method or genuinely non-paid reward path is required before that design can be reviewed.
- These are proposals, not approved final values, implementation instructions or runtime evidence. No code, Config, DataStore schema, assets, shop UI or live settings were changed.

### 12.3 Historical contradiction register

CR1–CR19 below record earlier reconciliations from v1.3 and remain historical. They do not override D39–D64. Where those old rows conflict with later owner decisions, the newer dated decision governs.

### 12.4 Reconciliation register — 2026-12-28

The detailed resolved/open register is maintained in [[02 Game/06 Decisions and Governance/Conflicts and Superseded]]. D75 resolves ordinary Egg Shop stock chances, pet roster, hatch odds and passive design; D80 supersedes its numerical egg price bands pending recalculation. Remaining implementation inputs and Bloodmoon open scope are summarized in §12.2.

## 13. Risks

| ID | Risk | Mitigation | Act when |
|---|---|---|---|
| R1 | Looks like a clone, weak hook | Lead with extraction and rare trees; renamed mutations | Low play-through rate |
| R2 | Passive income makes play optional | Income grows through specimens, events, goals | Active players progress no faster |
| R3 | Late-game sink gap | D80's revised economy model no longer predicts normal late play reaches the 9-quadrillion cap; retain sinks as a measured watch item, not as a confirmed live problem. | Post-D80 playtest/economy evidence shows sustained excess balances |
| R4 | Number precision | Cap 9 quadrillion, short notation (D28) | Before Phase 3 |
| R5 | Weak monetization value | Honest catalog, retune packs from data | Low conversion |
| R6 | Pay-to-win perception | Deterministic sinks, training-only speed, small luck effect | Complaints |
| R7 | Greedmark harassment or low population | Biome-only bat combat, lobby safe zone, line-of-sight validation and per-player immunity windows | Harassment reports or early drop at funnel steps 2 to 5 |
| R8 | Spectacle too heavy for phones | Effect tiers, budgets, 10-minute phone test | Under 30 FPS |
| R9 | Scope too big for four developers | Cut order, phases, functional kits | A phase slips |
| R10 | Announcement fatigue | One spectacle at a time, one toast | Players mute or ignore |
| R11 | Exploit surface | Net wrapper, server authority, exploit matrix | Odd log patterns |
| R12 | Receipt or data loss | Idempotent saved-first receipts, tests | Any missing grant |
| R13 | Free placement and Gigantic trees | Tree cap, simpler visitor models | Planting complaints |
| R14 | Originality overlap | Renamed mutations, own identity | Before art lock |
| R15 | Paid-random policy: Luck product or future changes in Roblox rules | Disclosure, live odds, restricted-account gating, re-check the policy page before Phase 3 and at every release | Policy change or enforcement notice |
| R16 | Phase 0 live criteria unproven while later phases proceed | Closure rule keeps the status honest; batches scheduled before Phase 2 and Phase 3 exits | A live test fails or a phase exit approaches |

**Verify before implementing.** Receipt API in current use, DataStore size and rate limits, ordered storage for boards, analytics API names and limits, ProximityPrompt behaviour on touch, StreamingEnabled behaviour, the Roblox paid-random-items policy text, and `PolicyService` field names.

## 14. Change control

- This guide v1.4 is the sole active design authority after the owner's latest instructions. Changes to a rule need the owner; changes to a numerical value need the owner's approval and a decision record. Do not consult retired guide snapshots as active input.
- Supporting notes (Systems, Economy, Data and Remotes, Content Registry, UX and Feel, Live Ops and Commercial, Decisions and indexes) are secondary references and must mirror this guide. Phase Tracker and Dev Log record implementation/evidence, not alternate design rules. Decisions records D39–D55 carry the 2026-12-21 owner updates.
- Implementation claims come from the live Roblox place and its tests, not from this guide.
- Every agent reads this v1.4 guide, Decisions, current relevant system notes, Phase Tracker, latest Dev Log and evidence records before development work. This guide is the only active master guide. Agents must not use v1.0, v1.1, v1.2 or v1.3 snapshots as working specifications.


## Historical Phase 0 Batch B guard correction — 2026-12-16

The isolated test-place Batch B guarded Main and server-only probe now require `game.PlaceVersion >= 46`, in addition to exact PlaceId, UniverseId, Studio and dedicated namespace checks. This blocks the older version-45 publication carrying retired R1 code. The corrected R2 build is saved as version 47 but remains unpublished; live Batch B is still unrun. No production place or data is in scope.


## D59 — REJECTED / REMOVED (owner decision, 2026-12-26)

The proposed base pedestal/showcase system is not part of Steal a Stump. Remove its gameplay rules, Index milestone unlocks, plot placement, saved state, remotes, models, UI and implementation requirements. Do not reintroduce it without a new explicit owner decision. The Tree Index, discovery history, Index milestone rewards and specimen information cards remain separate and are not rejected by D59.


## D95 — Mutation duplicate guard, persistence, watering arbitration and incubation HUD (owner-approved implementation requirements, 2027-01-01)

The server must check a specimen's authoritative mutation set **before evaluating another chance**. A mutation type already successfully attached to that Branch is ineligible for every later provider attempt on that specimen; reject it without another RNG roll, duplicate grant, income change or HUD change. Different mutation types remain eligible during Pre-planted incubation. A failed chance does not become ownership and may be attempted at a later valid opportunity. Concurrent attempts for the same specimen/type must serialize or use an in-flight reservation so only one chance is evaluated at a time.

Successful distinct mutations are permanently retained through watering, growth and rejoin. Mutation application is server-authoritative, non-yielding across check-and-commit, persisted through the existing session-locked profile writer and dirty-save path, and reflected in D94 additive income exactly once per type. No parallel writer, DataStore path or unnecessary migration is permitted.

Mutation application is allowed only while the specimen is Pre-planted. Mutation application and accepted watering share one server transition boundary: if mutation commits first, watering captures it; if watering commits first, later attempts fail. The accepted watering transition durably stores the locked mutation set through the existing writer before durable completion is acknowledged.

The Pre-planted Branch has a right-side HUD/label that displays its current successfully acquired mutation list, following the information purpose and placement direction of the owner's Grow a Garden reference image. The HUD is driven by server state, updates after successful commits and profile restoration, and handles empty/long lists without clipping. Mobile layout must respect safe areas and avoid blocking touch controls. The reference does not authorize copying another game's exact styling. Physical assets and final visual art remain owner/modeler supplied.

D95 does not alter D94 mutation values or additive stacking, D93 size-luck, D92 Tree Index species-only rules, Notorious qualification, or the separate C61 Colossal/Celestial rules. See the detailed **D95 Mutation Guard and Incubation HUD Implementation Contract** in Phase 1 Reports for the review sequence and acceptance tests. These are approved implementation requirements, not evidence of implemented or tested runtime behavior.


## D96 — Final stump disconnect rule (owner-final, 2027-01-01)

An undelivered stump held by a player who disconnects **must drop into the world** at the validated last carrier position or approved fallback. It starts the normal category lifetime. It is never returned to the disconnecting player's saved inventory. If lobby delivery already durably committed first, the stump remains Stored. The first durable transition wins; disconnect drops are not thefts. Death and out-of-bounds behavior remain separate. D96 supersedes the disconnect-to-inventory clause originally recorded in D92 and retires P1-A12. The archived disconnect-drop path is consistent with this final rule; current Rustudio conformance remains unverified.

## D97 — Ten-minute weather windows and calibrated mutation strikes (delegated balance decision, 2027-01-01)

The recurring 60-minute weather cycle uses the first 10 minutes for the scheduled Bloodmoon event-weather window and the following fifty minutes for five consecutive 10-minute ordinary-weather selection windows. Ordinary weather selection candidate chances per 10-minute slot are Galewind **31.3080339%**, Midas Rain **14.5862069%**, and Thunderstorm **7.20%**. If multiple candidates succeed, rarer weather wins (Thunderstorm, then Midas Rain, then Galewind); if none succeeds, the slot is clear. These calibrated chances preserve the prior ordinary-weather type mix and average ordinary-weather active minutes per hour.

Each active 10-minute weather window runs five player-level mutation checks at elapsed minutes **0, 2, 4, 6 and 8**. Each connected player with a Ready profile and at least one eligible Pre-planted Branch has an **8.183%** chance per check. A player may receive at most one successful mutation strike per weather window. Failed checks may retry at the next pulse. The server excludes Branches already holding the current weather mutation before rolling; after a success it selects one remaining eligible Branch uniformly. If none is eligible, it skips without rolling, queueing or offline replay. D95 duplicate prevention, persistence, watering arbitration and the mutation HUD remain mandatory. Across 2.2776 expected ordinary weather windows plus one hourly Bloodmoon window (3.2776 total windows per hour), five 8.183% checks produce a 34.7449% chance of one success per window and preserve the prior 1.1388 expected total player strikes per hour. The old 25%-per-five-minute one-shot rule is superseded. Bloodmoon uses the same pulse rule; its separate event schedule remains once per hour. Colossal's 30-minute battle window is unchanged.


D97 weather probabilities, expected hourly strikes and the rejected 25%-per-two-minute comparison are documented in [[03 Development/02 Phase 1 - Core Vertical Slice/04 Reports/D97 Weather Duration and Mutation Strike Probability 2027-01-01]].
