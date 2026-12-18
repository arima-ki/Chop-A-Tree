---
title: Nugget Concept Master Guide
tags:
  - game
  - master-guide
  - design
version: 1.3
created: 2026-12-15
supersedes: nugget_concept.pdf (master document v0.3)
source: nugget_concept.pdf v0.3, vault Decisions D1-D38, owner instructions through 2026-12-18
---

# Chop A Tree: Master Guide v1.3

This guide replaces the v0.3 concept PDF as the single readable reference for how the game works, why, and where production stands. Version 1.3 retains the 2026-12-17 Index, Pet Index and HUD decisions (D32–D33), records the 2026-12-18 six-plot, six-player and map-scope overrides (D34–D37), and defines the owner/modeler versus engineering responsibilities for visual assets (D38). The owner's later explicit decisions supersede conflicting older plot-count and world-work-order text. Explicit OPEN/DEFERRED items remain marked as such; in particular, pet acquisition and gameplay are not approved by the Index presentation update.

The PDF stays in the vault as a historical snapshot. When this guide and the PDF disagree, this guide wins. Supporting vault tabs are maintained as secondary references and must be reconciled with this guide. The 2026-12-17 Index and HUD update is also detailed in [[Tree Index, Pet Index and HUD Specification]].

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

**Production responsibility boundary (D38).** The owner and appointed modelers own creation and in-Studio implementation/placement of all visual assets: 3D models, environment/map geometry, building and shop models, hauling stations, seed machines, visual designs, animations and VFX. ChatGPT does not create, redesign, animate, author VFX, import, move or position those assets. ChatGPT owns gameplay and server/client programming, data/remotes, security, technical requirements, and tests. It may inspect owner-provided assets for technical compatibility and connect code to their agreed names, attributes and structure after the owner/modelers have placed them. All code work must align with the owner's asset schedule and supplied designs.

**Tuning rule.** Every number in this guide is a launch value and is APPROVED. Numbers are changed only in `Config`, only after measured playtest data, and only with a recorded decision (Decision Record template). A change to a rule, not just a number, needs the owner. Simulation output in this guide is model output, never playtest data.

**Where facts live.** Rules in section 4, numbers in section 5, purchases in section 6, saves and remotes in section 7, assets in section 8, feel in section 9, growth in section 10, phases in section 11, decisions in section 12, risks in section 13.

## 1. The game

**Placeholder title:** Chop A Tree. Roblox, PC and mobile, 6 players per server (D35).

**The hook.** Race the server to rare trees, fight other players for the stump with bats, carry it home to grow it, and show off the rarest trees on the map. Colossal trees are a bonus spectacle, not the headline (decision D25).

**Identity rule.** The physical extraction and stump-theft loop is the product. Tree income, totems and weather exist to give the stump a reason to matter. A system that competes with extraction for attention is cut or deferred.

**The loop.** SEE, WANT, RACE, COMPETE, EXTRACT, SECURE, GROW, DISPLAY, UPGRADE, DISCOVER MORE.

| Step | Player moment | System |
|---|---|---|
| SEE | Rare tree beam and one toast | S1 |
| WANT | Glowing stump, an Index gap, a rival's rank | S16, S17 |
| RACE | Run the track; speed matters | S11 |
| COMPETE | Damage race, then bat fights over the stump | S3, S5 |
| EXTRACT | The tree falls and the stump drops | S3, S4 |
| SECURE | Carry the stump through the lobby gate | S4, S6 |
| GROW | Seed machine, plant, income per second | S7, S8, S10 |
| DISPLAY | Pedestals, Index, boards | S9, S16, S17 |
| UPGRADE | Axes, training, totems, expansion | S11, S13, S14 |
| DISCOVER MORE | Mutations, species, events, seasons | S15, S18 |

**Loop lengths.** Core loop: chop, fight, carry, deliver, convert, plant, then the tree pays every second; about 45 to 130 s per tree for an average player (model estimate). Session loop: hunt rare trees, train, buy the next axe, answer a weather strike. Meta loop: fill the Index, build a showcase, climb boards (days to weeks). Return loop: offline earnings (cap 8 h), daily goals, seasons.

**Pillars**
1. See it, want it, race for it.
2. The stump fight: competitive, readable, fair, never harassment.
3. Secure, grow, show off. A stump is worth only what you bring home.
4. Spectacle that survives a phone. Effects scale down, never out.
5. Clear value: three Robux product types, each disclosed and fair, and a satisfying free game.
6. One game, two platforms: same rules, speed and fairness on PC and mobile.

**Originality.** Borrowed conventions: carry-and-steal bases and garden plots. Differentiators: physical extraction, stump provenance (the Notorious mutation), the stump-to-specimen pipeline, the base showcase, rare-tree spectacles. Avoided: another game's mutation names and the rejected tree heart mechanic.

## 2. What changed in v1.0

This is the change record from the v0.3 PDF. Each row is APPROVED as a v1.0 decision.

| ID | Change | Why |
|---|---|---|
| D18 | Live playtesting was paused by the owner (2026-12-15); subsequent live work remains batch-gated. The owner approved the exact isolated Batch B scope B1–B5 + B10 on 2026-12-16, including two test-place-only publications and exact-key cleanup. This scoped approval does not authorize other batches or production activity. Supersedes D17's "immediate priority" wording. | Owner instruction |
| D19 | A third paid product category is allowed: one Luck Developer Product, 2x size luck, priced in Robux, with required odds disclosure. | Owner grant; section 6.3 |
| D20 | Totems lose size luck and mutation chance. They keep income bonus, plus offline-cap extension on the top two. | Roblox counts coin-bought luck as a paid probability modifier. One compliance surface (the Luck product) is simpler than two. |
| D21 | Eggs and pets are DEFERRED past launch. If ever built they are earn-only. The split-balance gate is dropped. | Removes the policy risk and a second ledger. |
| D22 | Speed product rules decided (section 6.2). | Was undecided |
| D23 | Coin pack rule decided, value ladder fixed (section 6.4). | Was undecided |
| D24 | Mutation income multipliers and the x40 income ceiling approved at the values in section 5.7. | Was undecided |
| D25 | Colossal trees are de-emphasised: Should instead of Must, one hero model, 15% of spectacle successes, thumbnail and hook no longer lead with them. | Owner grant |
| D26 | Bloodmoon is an ordinary launch weather at 20% per hour. Not limited, no scarcity. | Was undecided |
| D27 | Plot size: starts with room for 4 trees, 10 expansions of 2 trees each, up to 24. | Was undecided |
| D28 | Coin balance is capped at 9 quadrillion. | Number precision |
| D29 | Season length 28 days. Limited events run at least 48 hours. | Was undecided |
| D30 | Every v0.3 number that was provisional becomes an APPROVED launch value under the tuning rule above. | No holes |
| D31 | Phase 0 closure rule: two levels, "Accepted for progression" and "Fully accepted" (section 11.2). | Evidence honesty |

D1 to D17 remain as recorded in the vault Decisions note.

## 3. The world

**Lobby.** A bat-free safe zone on a checkered-grass island with a fence. The current world foundation uses exactly six fixed plot groups, `Plot_01` through `Plot_06`, with one player assigned to each plot. Retain the approved plot-owner display requirement where its source model exists. The CHOP A TREE spawn sign stands on a stone plaza at the bottom centre. The plaza is the spawn point and where the first-session trail begins. The round planter at the centre is decoration. The Sell Stand, Upgrade shop and Egg shop do not exist. Seed machines, hauling stations and the four shops are deferred from the current map batch and must not be placed during this work. Players respawn at the front of the lobby.

**Track.** A wooden arch (TO THE WOODS) at the top of the lobby, with a pale bat-free strip in front. A central walkway with white crossing lines and tree fields on both sides runs through six biomes in order: Mossroot Glade (green forest), Emberleaf Woods (orange autumn), Sunscar Dunes (sand), Glimmervault (blue-violet crystal with a cyan water lane), Moonwhisper Grove (dark teal with violet flowers), Seraph Haven (white castle). Bats work only on the track beyond the entrance strip.

**Map ownership.** For the current world implementation, the repaired file `ChopATreeTest_Map_REPAIRED_launch_6biomes (1).glb` is the sole map source (D37). Keep the original GLB unchanged as an archive; do not mix geometry or anchors from it into current findings. Do not replace the repaired visual map with a native placeholder layout. Its coordinates are GLB units, not confirmed Roblox studs; verify scale, player clearance and collision in Studio before using any coordinates as gameplay bounds.

**Why six biomes.** Six tiers carry the axe line, tree value and progression length. Biomes launch as functional kits and are polished over time.

## 4. Systems

One contract per system. "Server" means the Roblox server is the authority and the client only presents.

**S1 Spectacle Director.** Server. One scheduler for every server-wide attraction. Rolls every 3 minutes: starts at 10%, plus 10% per miss, never over 30%, about 11 minutes on average. A success picks Signature (85%) or Colossal (15%, D25), about one Colossal per 73 minutes. One spectacle at a time; the next roll waits for it to end. Tier choice: pick a tier where at least one present player can chop the tree (axe tier at least tree tier minus 1), weighted to the highest such tier, so secret trees exist in every biome. Announcements: one server-wide toast and a map marker; weather messages go only to the struck player. Event HP is computed at spawn from the present players (S18). Every event type ships dark behind a boolean flag with UTC start and end times. No persistence.

**S2 Ordinary tree spawning.** Server. Trees spawn on timers, never by player action. Each biome has a concurrent-tree cap (tiers 1 to 6: 14, 12, 10, 8, 6, 4) and a respawn delay of 15 s times the tier. Types: Common, Uncommon, Rare. Secret trees spawn only through S1.

**S3 Chopping, damage, stages.** Server. The client sends swings only. The server checks the axe, cooldown (0.6 s with latency tolerance), range and that the tree is alive, then computes damage. Stump owner: the present player with the most damage at the fall (present means connected and inside the biome). A tie goes to whoever reached the total first. If the top contributor left, the next present contributor wins. If nobody is present the stump spawns unclaimed at the tree. The stump spawns beside the winner. Event trees show five stages by remaining HP: arrival, bark damage (70% left), branch damage (40%), root damage (15%), collapse. Ordinary trees only shake and fall. Chop echo: chopping a Tier 5 or 6 tree sends a sound ring every 5 swings.

**S4 Stump lifecycle.** Tree damage tracked, owner picked, stump spawns beside them, pickup by ProximityPrompt (server re-checks distance, free stump, empty slot, not ragdolled). One stump per player; carry slow-down by tier. The Greedmark beacon shows on Tier 3 and higher stumps. Every stump tier is stealable. A hit, death, leaving the game or leaving the map drops the stump where the player is, moved to valid ground if needed. A pickup by a different player after a bat-hit drop is a theft: the stolen counter rises (cap 3) and the new carrier is immune to bats for 2 s. Deaths and disconnects are not thefts. Ordinary unclaimed stumps despawn after 60 s. Valuable ones (Tier 4 and higher, or event) stay until picked up or the server closes, with a beam. Out of bounds: the server moves the stump back; repeats drop it and move the player back. A server state machine allows only Standing, Dropped, Held, Stored; other transitions are rejected and logged.

**S5 Bats and Greedmark.** Server. Every player has a bat. A hit works only on a player carrying a stealable stump, only beyond the entrance strip, never in the lobby or while training. Cooldown 3 s. A hit flings the victim 10 m (about 35 studs) with a ragdoll of at least 1 s and drops the stump. The victim is immune for 3 s and a new thief for 2 s. Input: one bat button on mobile and one key on PC, same range and cone. A veteran can still take a newcomer's Tier 1 stump (risk R7); the newcomer shield stays REJECTED.

**S6 Lobby delivery and inventory.** Entering the lobby zone anywhere moves the stump into inventory. Ordinary stumps and seeds are counts per species. Special stumps (Tier 4 and higher, event, or stolen at least once) are individual records (species, tier, stolen count, event origin). Delivery triggers the Tree Index discovery check and an analytics event. Delivery gives no coins. Saved.

**S7 Seed machine.** One per base. Converts one stump into one seed of the same species in 3 s; Convert All runs in the background. A seed keeps its provenance. A stump leaves inventory when its 3 s starts; an unfinished queue resumes after rejoin. Paid processing skips are REJECTED.

**S8 Plots, planting, shovel.** Six fixed plots (`Plot_01` through `Plot_06`), one owner per plot (D34). Others may enter and view only. Planting is free placement on clear ground in the player's own plot, checked by the server. Size is rolled once, when a fresh seed is planted, then locked. A mutation can be applied only to fresh seeds (a struck tile, or an origin the stump carried). A planted tree never rerolls. The shovel destroys a tree and returns nothing, after one confirm tap. The Index retains lifetime discovery history and bests, so destroying a planted specimen never removes a discovery. There is no storage. Plot size per D27.

**S9 Base showcase.** Pedestals show a trophy replica of one of the player's best Index-recorded specimens as a non-producing display, with their own cap separate from tree capacity. Visitors view species, mutation, size and owner. Pedestals unlock through Index collection milestones and are never sold. A replica needs no item, so destroying a tree never removes a trophy. Visitors see simplified models beyond a distance.

**S10 Tree income.** Server. Each planted tree pays coins per second from the moment it is planted. A plot's income is the sum of its trees. Lazy accrual: balance equals the saved balance plus total rate times the time since the last update, refreshed on any plot change, purchase or leave. Offline: on rejoin the server credits total rate times the time away, capped at 8 h plus totem extension, shown as one toast. Every planted tree and pedestal carries a card: rarity label, name, income per second, and a truthful "1 in N" line worked out from the real tables. Odds are informational and never promise a drop.

**S11 Hauling training and speed.** One station per player. E starts training, Leave ends it. SP per second equal station rate times the effective training multiplier. SP are permanent. Walk speed = 16 + 32 x SP / (SP + 40,000), approaching 48, never reaching it. The server cap is 48 and carry slow-down applies on top. Effective multiplier = the larger of the earned Run Multiplier total and the active paid speed tier. Training grants speed only, never coins or items.

**S12 Speed products.** See section 6.2.

**S13 Shops.** Prices come from server config. Check, deduct and grant without yielding. Axes, stations and multiplier levels are bought in order. Coins buy deterministic benefits only: axes, stations, multiplier levels, plot expansion and totems. The Robux Shop shows the full catalog at fixed prices, identical for every player; it highlights packs by progression but never hides a product and never prices by spending history. Receipt rules in section 7.

**S14 Totems.** A totem affects only trees of its own tier inside its radius; a plot holds one of each tier. Attributes (D20): income bonus, and an offline-cap extension on the top two. Table in section 5.12.

**S15 Mutations and weather.** A tree carries one mutation. Each weather rolls on its own timer. When one triggers, each online player has a 25% chance of being struck: "Your land has been struck!" and a small area appears at a random clear spot on their own plot, never on a tree. A plot with no clear ground is skipped. The area disappears after about 5 minutes if unplanted. Only fresh seeds can use it. Weather luck is free and shifts only the size roll; the income multiplier of a mutation is separate (section 5.7). Bloodmoon: ordinary weather per D26.

**S16 Index.** The former Encyclopedia is renamed and redesigned as the Index, with two sections: Tree Index and Pet Index. The Tree Index contains every tree type currently in the game. Locked entries show a recognizable silhouette or blank/obscured model shape; unlocked entries show the proper tree UI image/model and are selectable. The selected tree panel shows name, description, first-unlocked date, rarity and general base passive income per second. That income is a catalogue reference only: exclude mutation multipliers, totem bonuses, player-specific bonuses and temporary effects. First-unlock history is permanent and is not erased if a planted specimen is destroyed. Tree discovery is distinct from inventory and planted specimens. The Pet Index appears below the Tree Index in the overall Index UI and is reached by a left-side navigation control. It contains all pet types currently defined in the game, grouped by rarity. Locked entries show silhouettes; unlocked entries show pet name, rarity, passive benefits and date unlocked when obtained through hatching. Pet species, abilities, benefit values, rarity weights, hatching/acquisition rules and equipment capacity remain OPEN/DEFERRED; do not invent them. The Index's UI presentation is owner-approved, but this does not bring pets or eggs into launch implementation. Tree and pet discovery history is server-owned. Milestones at 25, 50, 75 and 100% reward status, pedestal slots and board points, never a new currency. See [[Tree Index, Pet Index and HUD Specification]].

| Mutation | Source and player action | Status |
|---|---|---|
| Stormbark, Crimson, Gilded, Windborne | Weather strike: plant a fresh seed on the struck tile | Launch |
| Notorious | Win a stump stolen twice or more and deliver it | Launch |
| Celestial | Colossal event: win and deliver the Colossal stump | Phase 4 |
| Corrupted | Biome hazard | DEFERRED |
| Aging trees | Growth-driven | REJECTED |

**S17 Rankings, challenges, goals.** Boards: lifetime (species, mutations, greatest specimen), seasonal (event contribution, greatest specimen of the season, stumps delivered), weekly rising (discoveries in 7 days, so newer players can place). Greatest specimen order: tier, species rarity, size class, mutation. Season length 28 days (D29). Server challenges are shared goals with targets that scale with player count (at least 1), so low-population servers finish them. Goals: three daily and one weekly, rewarded in coins scaled to current plot income. A missed day costs only that day's reward. Boards use ordered storage.

**S18 Event types.**

| Type | Status | Rule |
|---|---|---|
| Signature tree | APPROVED | Defined in S1 |
| Colossal Tree Event | APPROVED, Phase 4, Should | A signature variant with a huge silhouette, S3 stages, arrival warning (ground tremor and beam about 20 s before spawn), strong audio, a collapse and a valuable stump. HP at spawn = target time x eligible damage rate x engagement factor (section 5.13). The winner delivers a Colossal Stump that becomes a specimen locked to Gigantic and Celestial with Colossal origin. One hero model (Tree of Life) and one shared colossal kit; no per-biome hero variants (D25). Participants with at least a 10% damage share get a small coin pool; the stump goes only to the winner. |
| World Tree Siege | DEFERRED, Phase 6 | Colossal event with shared credit |
| Golden Tree Rush | DEFERRED, Phase 6 | Timed event through the Director |
| Seasonal framework | APPROVED, Phase 6 | Season-keyed data pack; entries return in a later season |
| Species behaviors (Rootbound, Heat-building) | DEFERRED | Not launch requirements |

**S19 Eggs and pets.** Pet and egg gameplay/acquisition remain DEFERRED past launch under D21. The owner has separately approved the Pet Index presentation and equipped-pet HUD specification (D33); this does not approve pet implementation, hatching, egg shops, pet abilities, benefit values, rarity weights or equipment capacity. If ever built: earn-only, never bought with coins or Robux, odds disclosed.

**S20 Tap-chop timing.** A single-tap timing mark per swing gives bonus damage. Built only after the core is stable, with server lag tolerance and an anti-autoclick check.

## 5. Economy

All coin figures are in model units: a Tier 1 Common Small tree pays 1 coin per second and each tier pays 125 times the one before.

### 5.1 Principles
Trees are the engine; income comes only from planted trees. One currency; coins buy deterministic items only. Visual rarity is not economic rarity: mutation multipliers are small and capped. Passive income rewards specimen quality and is never the only way to progress.

### 5.2 Sources and sinks
Sources: tree income (online and offline), goal rewards, small event pools, coin products. Sinks: axes, stations, Run Multiplier levels, totems, plot expansion. Once the last axe, station and level are bought, only totems and expansion remain and both are cheap next to late income. This sink gap is accepted at launch and watched as risk R3. The response, if coins pile up, is a cosmetic coin shop in Phase 6 (no gameplay effect, priced from measured income); nothing that touches random outcomes.

### 5.3 Formulas (t = tier 1 to 6)
- Tier rate R(t) = 125^(t-1) coins per second.
- Tree income = R(t) x type x size x (1 + (mutation - 1) + totem income bonus), with type x size x bucket never above the x40 ceiling.
- Tree HP = 50 x 3^(t-1). Axe damage = 10 x 3^(axe-1), swing cooldown 0.6 s.
- Walk speed = 16 + 32 x SP / (SP + 40,000). SP per second = station rate x effective multiplier.
- Luck multiplies the weight of every size above Small, then odds are renormalised to 100%. Effective luck is the single largest source (weather or Luck product); sources never multiply.
- Odds line "1 in N" = 1 / (P(species) x P(size) x P(mutation source)) from the real tables.
- Carry slow-down: speed x (1 - 0.04 x tier).
- Offline credit = total rate x min(time away, 8 h + totem extension).

### 5.4 Plot expansion
Start with room for 4 trees. Ten expansions, each adds room for 2 trees (4 to 24). Cost of expansion n (n = 0 to 9) = 3,000,000 x 1.9^n.

### 5.5 Tiers
| Tier | Biome | Tree HP | Base rate per second (Common, Small) |
|---|---|---|---|
| 1 | Mossroot Glade | 50 | 1 |
| 2 | Emberleaf Woods | 150 | 125 |
| 3 | Sunscar Dunes | 450 | 15,625 |
| 4 | Glimmervault | 1,350 | 1.95 million |
| 5 | Moonwhisper Grove | 4,050 | 244 million |
| 6 | Seraph Haven | 12,150 | 30.5 billion |

### 5.6 Species types and sizes
| Type | Wild spawn | HP | Income |
|---|---|---|---|
| Common | 61% | x1 | x1 |
| Uncommon | 28% | x1.25 | x1.25 |
| Rare | 11% | x1.5 | x1.75 |
| Secret | Director only | x2 | x3 |

Average wild type multiplier is x1.15.

| Size | Income | Base chance |
|---|---|---|
| Small | x1 | 80% |
| Medium | x1.5 | 15% |
| Large | x2.5 | 4.5% |
| Gigantic | x5 | 0.5% |

| Luck | Small | Medium | Large | Gigantic | Average size multiplier |
|---|---|---|---|---|---|
| x1 | 80% | 15% | 4.5% | 0.5% | x1.16 |
| x1.5 | 72.7% | 20.5% | 6.1% | 0.7% | x1.22 |
| x2 | 66.7% | 25% | 7.5% | 0.8% | x1.27 |
| x4 | 50% | 37.5% | 11.3% | 1.3% | x1.41 |
| x7 | 36.4% | 47.7% | 14.3% | 1.6% | x1.52 |

Displayed odds are rounded; they are shown with the line "Probabilities are rounded; displayed values may not total exactly 100%."

### 5.7 Mutations and inflation control (D24)
Weather luck values (D15) shift only the size roll. Income multipliers are separate and smaller:

| Mutation | Source | Luck (size roll) | Income multiplier |
|---|---|---|---|
| Windborne (Galewind) | Strike | x1.5 | x1.5 |
| Gilded (Midas Rain) | Strike | x2 | x2 |
| Stormbark (Thunderstorm) | Strike | x4 | x3 |
| Crimson (Bloodmoon) | Strike | x7 | x4 |
| Notorious | Stump stolen twice or more | none | x1.25 |
| Celestial | Colossal stump | locked to Gigantic | x2.5 |

Expected income multiplier of an average wild specimen (type x size x mutation), against an ordinary average of x1.34: Windborne x2.1, Gilded x2.9, Stormbark x4.9, Crimson x7.0, Notorious x1.7. A Colossal specimen is Secret x3 x Gigantic x5 x (1 + 1.5) = x37.5. Worst case before the ceiling: x3 x5 x (1 + 3 + 1.0 totem) = x75, so the x40 ceiling trims only the rarest paths. Scale check: a Tier 4 tree at the ceiling pays 78 million per second, Tier 5 9.8 billion, Tier 6 1.2 trillion.

### 5.8 Axes
| Axe | Damage | Price |
|---|---|---|
| 1 Basic | 10 | Free |
| 2 Stone | 30 | 2,000 |
| 3 Arcane | 90 | 970,000 |
| 4 Obsidian | 270 | 7.3 billion |
| 5 Supreme | 810 | 9.7 trillion |
| 6 Amber | 2,430 | 2.3 quadrillion |

### 5.9 Hauling stations and Run Multiplier
| Station | SP per second | Price |
|---|---|---|
| Wooden | 1 | Free |
| Iron | 2.5 | 36 million |
| Amethyst | 6 | 300 million |
| Diamond | 15 | 3 billion |
| Celestial | 40 | 24 billion |

| Level | Bonus | Total multiplier | Price |
|---|---|---|---|
| 1 | +0.25 | x1.25 | 24 million |
| 2 | +0.25 | x1.5 | 75 million |
| 3 | +0.5 | x2 | 240 million |
| 4 | +0.5 | x2.5 | 750 million |
| 5 | +0.5 | x3 | 2.4 billion |
| 6 | +1 | x4 | 7.5 billion |
| 7 | +1 | x5 | 21 billion |
| 8 | +1 | x6 | 54 billion |

The earned ceiling stays x6 and the paid ceiling x8 (no change to approved Run Multiplier numbers). Minutes of continuous training to reach walk speed 36 (66,667 SP): Wooden 1,111 / 556 / 278 / 185 / 139 at x1 / x2 / x4 / x6 / x8; Iron 444 / 222 / 111 / 74 / 56; Amethyst 185 / 93 / 46 / 31 / 23; Diamond 74 / 37 / 19 / 12 / 9; Celestial 28 / 14 / 7 / 4.6 / 3.5.

### 5.10 Pacing targets (APPROVED)
Average player: Obsidian near day 3, Supreme near day 10, Amber near day 24. The rounded prices land on day 4, day 11 and day 24 in simulation. The old claim "Amber after 24 hours of play" is retired.

### 5.11 Simulation summary (model output, not playtest data)
Profiles: Slow (50% efficiency, 25% stumps lost, 25 min day 1 then 20 min every other day), Average (70%, 15%, 45 min then 30 min daily), Active (90%, 10%, 90 min then 60 min daily). Assumptions: biome distances 60 to 410 studs, loop times 26 to 77 s before efficiency, plot capacity 4 to 24, offline credit capped at 8 h, buying order axe first then training and expansion up to 25% of the next axe price.

| Axe | Slow | Average | Active |
|---|---|---|---|
| Stone | 11 min, day 1 | 10 min, day 1 | 10 min, day 1 |
| Arcane | 25 min, day 2 | 45 min, day 1 | 44 min, day 1 |
| Obsidian | 45 min, day 4 | 105 min, day 4 | 90 min, day 2 |
| Supreme | 145 min, day 14 | 315 min, day 11 | 510 min, day 9 |
| Amber | 305 min, day 30 | 705 min, day 24 | 1,290 min, day 22 |

Average player income: day 1 500/s, day 3 375,000/s, day 7 46.9 million/s, day 14 5.9 billion/s, day 30 732 billion/s; 4 trees on day 1, 24 from day 3; walk speed 16.9, 22.5, 46.2, 47.4, 47.8.

Findings. Progression is calendar-bound: an Active player plays 1.8 times the minutes of an Average player yet reaches Amber only 2 days sooner, so active play pays through better specimens, events and goals, not minutes (R2). The offline cap is the main pacing lever. The model uses only Common Small trees; real specimens add x1.34 on average, so real progression will be faster. Prices are re-solved after the first measured specimen distribution (Phase 3 exit).

### 5.12 Totems (D20)
Price = 7,200 x 6 x R(t) x income bonus (as a fraction): the totem pays for itself in 2 hours on a group of 6 trees of its tier.

| Totem | Tier | Radius (share of plot width) | Attributes | Price |
|---|---|---|---|---|
| Mossroot Idol | 1 | 15% | Income +20% | 8,640 |
| Emberleaf Pillar | 2 | 20% | Income +30% | 1.62 million |
| Sunscar Obelisk | 3 | 25% | Income +45% | 304 million |
| Glimmervault Spire | 4 | 32% | Income +60% | 50.6 billion |
| Moonwhisper Shrine | 5 | 40% | Income +80%, offline cap +1 h | 8.4 trillion |
| Seraph Crown | 6 | 50% | Income +100%, offline cap +2 h | 1.3 quadrillion |

The totem prices are not part of the pace simulation; they are re-checked against measured income at the Phase 3 exit. All prices stay far under the 9 quadrillion balance cap (D28).

### 5.13 Spectacle and goal numbers
Event HP = target time x combined damage per second of eligible players x engagement factor. Target 75 s, engagement 0.6. Eligible means axe tier at least tree tier minus 1 and inside the biome at spawn. Example: 4 players with Obsidian axes (450 damage per second each) give HP = 75 x 1,800 x 0.6 = 81,000. Participation pool = 900 s x R(t) x 3, split by share, 10% share to qualify; small on purpose because the reward is status. Daily goal reward = 10 minutes of current income, weekly = 60 minutes.

### 5.14 Number safety (D28)
Coins are stored as a double. Balance is capped at 9,000,000,000,000,000 (9 quadrillion); accrual stops at the cap and offline credit is clipped to it. The cap is shown as MAX. Prices never exceed 5 quadrillion. Large numbers display in short notation (K, M, B, T, Qa).

## 6. Monetization

Three paid categories only (D19): Speed, Coin and Luck Developer Products. All prices are fixed and identical for every player. No countdown pressure, no fake scarcity, no popups outside the shop stand and shop button.

### 6.1 Catalog
| Key | Type | Grant | Price |
|---|---|---|---|
| SPEED_2X, SPEED_4X, SPEED_6X, SPEED_8X | Speed | Speed tier 2, 4, 6, 8 for 60 active minutes | 20, 50, 100, 200 Robux |
| COINS_30K | Coin | Larger of 30,000 and 2 hours of current income | 50 Robux |
| COINS_100K | Coin | Larger of 100,000 and 9 hours of current income | 200 Robux |
| LUCK_2X | Luck | 2x size luck for 30 active minutes | 50 Robux |

Roblox product IDs are created when Phase 3 starts, in the isolated test universe first. The 1,000,000 coin pack is REMOVED.

### 6.2 Speed product rules (D22)
Model 1 (APPROVED): a paid tier raises the effective training multiplier only. The walk-speed formula, the 48 cap, carry slow-down and bat rules never change, so paying never changes movement directly. Effective multiplier = the larger of earned and paid; nothing compounds and x8 is the ceiling. Rules:
- Duration: 60 minutes of active time per purchase (time the player is in a server). The countdown pauses while the player is away.
- Same tier extends the time. A higher tier replaces a lower active one and keeps the remaining time. If a lower-tier purchase was already initiated before a higher tier became active and its receipt completes afterward, the server honors it as stored time to run after the higher tier ends.
- Stored time is capped at 8 hours.
- Death, server hop and rejoin change nothing; state lives in the profile.
- The shop disables starting a new purchase for any tier that does not exceed the current effective multiplier, with the reason. If an already-initiated purchase completes after the effective tier changes and it no longer helps immediately, the server still grants it as stored time (the player paid).
- Honest expectation: the speed ladder is a low-ticket early-game convenience because the earned multiplier reaches x2 at level 3.

### 6.3 Luck product and Roblox policy (D19)
Roblox counts luck boosts as paid probability modifiers. Rules the product must meet:
1. **Numeric disclosure before purchase.** The Robux Shop card shows the size odds without and with the boost (x1: 80 / 15 / 4.5 / 0.5%; x2: 66.7 / 25 / 7.5 / 0.8%), with the rounding line from 5.6.
2. **Live odds.** While the boost is active the HUD shows "Luck x2 active" and the planting card shows the current odds, updated dynamically.
3. **Restricted accounts.** The server checks `PolicyService:GetPolicyInfoForPlayerAsync()`. If `ArePaidRandomItemsRestricted` is true, the Luck product is hidden from the shop and any purchase request is refused with a message. Speed and coin products are unaffected.
4. **Scope.** The boost shifts only the size roll of fresh seeds planted while it is active. It does not touch mutation chance, spawn rates, combat or movement. Effective luck is the larger of the boost and weather luck; sources never multiply.
5. **No other paid luck.** Totem luck is removed (D20), eggs are deferred (D21), and coins buy no random outcomes. This product is the only paid probability modifier.
6. **Time.** 30 minutes of active time; same product extends; stored time capped at 4 hours; the countdown pauses while away.

Effect size: x2 luck lifts the average size multiplier from x1.16 to x1.27, about 9.5% more income on trees planted during the boost. It is a small advantage by design.

### 6.4 Coin packs (D23)
Each pack grants the larger of its starting amount and a number of hours of the player's current plot income (read at the moment of grant): 2 hours for the small pack, 9 hours for the large pack. If nothing is planted, the starting amount is granted. The large pack costs 22.2 Robux per income-hour against 25 for the small pack, which fixes the value ladder. The shop shows the exact amount before purchase. Because the pack scales with income it always buys a few hours of play: it helps but never buys an axe. Coin packs matter mostly in week 1.

### 6.5 Fairness
Paid products must not bother free players. Coins buy deterministic items only. Nothing paid affects bats or chases. Excluded and REJECTED: gamepasses, subscriptions, paid eggs, paid RNG other than the disclosed Luck product, paid mutation chances, paid growth items, paid processing skips, paid event beacons, paid bat or combat advantages, paid display capacity, any other Developer Product. Axe cosmetics and a purchasable Premium Hauler are DEFERRED. The tree heart reveal is REJECTED.

## 7. Data, remotes, purchases, security, analytics

### 7.1 Server modules (build order)
Loader (fixed start order), Config (every tunable number), Net (remote validation and rate limits), Data (ProfileStore, versioned, session locked), Analytics (one wrapper), ReceiptService (single receipt handler), then EconomyService, TreeService, ChopService, CarryService, BatService, PlotService, SpecimenService, SpectacleDirector, WeatherService, TrainingService. Rules: `--!strict` everywhere; one Trove per player; no polling loops; EconomyService recomputes a plot's rate when the plot changes and credits by elapsed time.

### 7.2 Save data (ProfileStore, version 2)
Not saved: a carried stump, a struck area, a training session. All times are server UTC.

| Field | Content |
|---|---|
| version | Number, migrations on load |
| coins, lastCreditedAt | Balance and last credit time |
| axeTier, stationTier, runMultiplierLevel | 1 to 6, 1 to 5, 0 to 8 |
| sp | Speed Points |
| speedBoost, luckBoost | Active tier or luck and remaining time |
| purchases | Recent PurchaseIds, saved with each grant |
| stumps, seeds | Counts per species |
| specimens | Records for special items |
| plot | Expansion level, planted specimens, totems, pedestals |
| treeIndex | Per-tree discovery state and first-unlocked UTC timestamp; lifetime collection history |
| petIndex | Per-pet discovery state and first-unlocked UTC timestamp where applicable; equipped state only when pet gameplay is approved |
| goals, season | Progress, season id and points |
| queue | Seed machine queue |
| onboarding, stats | Step reached, counters |

**Version 2 compatibility rule (2026-12-17):** v1→v2 creates missing `treeIndex` and `petIndex` tables without replacing existing Index records. If a v1 profile contains the legacy `encyclopedia` field, migration preserves it unchanged; new v2 profiles do not create that field and new systems must write to `treeIndex`. The exact legacy persisted record shape is not verified, so no conversion is attempted until a representative non-production fixture exists. `petIndex` is a schema placeholder only; pet acquisition, ownership and gameplay remain deferred. The migration runs before ProfileStore `Reconcile()` so a missing version cannot be silently replaced by the current template version.

### 7.3 Remotes
Every remote goes through Net: check sender, types, ranges, then rate limit. The server re-checks everything.

| Remote | Server checks | Rate |
|---|---|---|
| SwingAxe | axe equipped, cooldown, range, tree alive | 2 per s |
| SwingBat | cooldown 3 s, biome zone, range, target holds stealable stump | 1 per 3 s |
| PickupStump | distance, free stump, empty slot, not ragdolled | 4 per s |
| ConvertAll | has stumps, at own machine | 1 per s |
| PlantSeed | owns it, inside own plot, clear ground, in reach | 4 per s |
| DestroyTree | own tree, shovel, confirm flag | 2 per s |
| PlacePedestal, RemovePedestal | owns both, pedestal unlocked | 4 per s |
| StartTraining, StopTraining | own station, inside lobby | 1 per s |
| Buy | price from Config, order rule, funds, deduct and grant without yielding | 2 per s |
| PlaceTotem | owns it, inside own plot, one per tier | 4 per s |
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
| Specimen duplication | Specimens have ids and move in one transaction; size and mutation locked after the first roll |
| Rerolling size or mutation | Only fresh seeds roll |
| Struck-area abuse | One area per strike, fresh seeds only, expires, checked against own plot |
| Event credit farming or AFK | Only validated hits in range count |
| Spoofed Index or board entries | Only the server writes them |
| Bat reach, auto-hit, ignoring ragdoll | Server range check, zone and stealable-stump rule |
| Planting in another plot | Plot ownership check |
| Paid-random restriction bypass | Policy check on the server at purchase and at grant |

No system stops every exploiter. The goal is to detect, correct and make cheating unrewarding.

### 7.6 Analytics
One server-side wrapper. The platform limit is 120 + 20 x CCU requests per minute, so log transactions and aggregates, never per-second ticks.
- **Onboarding funnel:** 1 joined, 2 first swing, 3 first tree felled, 4 stump picked up, 5 reached the lobby, 6 first seed converted, 7 first tree planted, 8 bought the Stone axe, 9 first training session, 10 took part in a spectacle, 11 first stump stolen or lost.
- **Economy:** sources TreeIncome (aggregated), OfflineEarnings, GoalReward, CoinProduct; sinks AxeShop, Station, RunMultiplier, Totem, Expansion.
- **Progression:** path AxeTier, levels 1 to 6.
- **Custom (at most 100 names):** TreeFelled, StumpDropped, StumpStolen, StumpDelivered, BatHit, Flung, SpectacleSpawned, SpectacleFelled, WeatherStruck, WeatherPlanted, SpecimenPlanted, IndexTreeDiscovery, IndexPetDiscovery, ShopOpened, ProductPrompted, ProductGranted, BoostActivated, BoostExpired, GoalClaimed.
- **Health:** a sampled server memory event, and the Error Report checked one hour after every publish.

## 8. Content

Status of every asset is Not started unless the Script Registry or an asset record says otherwise. Names follow Type_Name_Variant (Tree_Mossroot_Common, UI_Card, SFX_ChopHit, Anim_SwingAxe). Source files stay separate from Roblox copies.

### 8.1 Species and totems (working names, APPROVED as launch names)
| Tier | Biome | Palette | Common | Uncommon | Rare | Secret | Totem |
|---|---|---|---|---|---|---|---|
| 1 | Mossroot Glade | Greens, browns | Moss Oak | Fernbark | Dewbirch | Elder Mossroot | Mossroot Idol |
| 2 | Emberleaf Woods | Oranges, reds | Cinder Maple | Russet Elm | Flameash | Phoenix Bough | Emberleaf Pillar |
| 3 | Sunscar Dunes | Golds, terracotta | Dune Palm | Sandcedar | Oasis Date | Mirage Baobab | Sunscar Obelisk |
| 4 | Glimmervault | Cyans, violets | Quartz Pine | Geode Spruce | Prism Fir | Prism Colossus | Glimmervault Spire |
| 5 | Moonwhisper Grove | Indigo, pale violet | Dusk Willow | Moonpetal | Whisperbark | Eclipse Yew | Moonwhisper Shrine |
| 6 | Seraph Haven | White, gold, sky pink | Halo Poplar | Dawn Aspen | Cloudbloom | Tree of Life | Seraph Crown |

Each species is one mesh scaled to four sizes.

### 8.2 Visual standard by rarity
Common: one shared kit mesh per biome, ambient leaf drift, lowest cost. Uncommon: the shared mesh with a unique canopy material and one small particle. Rare: a unique silhouette, soft glow, falling leaves, a distinct sting. Secret: a unique hero model, distance beacon column, arrival effect, hero fall sequence, announcement horn. Colossal: one huge hero model with damage-stage variants, ground tremor warning, light pillar, stage effects, collapse, valuable stump with a column beam. Mutation transformation: one moment when a seed is planted on a struck tile.

Hero effects play once per event and may be rich. Ambient effects run all the time and must be cheap and scalable.

**Production priority (D25):** 1 falls and stump drops; 2 the six Secret trees including the Tree of Life; 3 the six mutation transformations; 4 the six Rare trees; 5 biome environment kits; 6 Uncommon variants; 7 the Common kits; 8 the shared colossal kit.

### 8.3 Items and progression
Axes (Basic, Stone, Arcane, Obsidian, Supreme, Amber), stations (Wooden, Iron, Amethyst, Diamond, Celestial), Run Multiplier levels 1 to 8 on one stand, six totems, starter bat and shovel (free), plot (fence, planting ground, Expand Plot signboard, pedestals), lobby (six fixed plots and spawn sign). The seed machines, hauling stations and four shops remain planned game content but are deferred from the current map batch.

### 8.4 Mutation looks
Thunderstorm / Stormbark: blue storm, lightning, electric veins. Bloodmoon / Crimson: red sky and moon, red foliage. Midas Rain / Gilded: golden rain, metallic leaves. Galewind / Windborne: swirling wind, drifting leaves. Stolen twice or more / Notorious: chain wraps and scarred bark. Colossal stump / Celestial: stars and a luminous canopy.

### 8.5 Specimen card
Rarity label, then the name (mutation, size, species), then income per second, then the "1 in N" line. Notorious trees add a "Stolen xN" badge. At most 12 cards draw at once.

### 8.6 Asset checklists
Animations: swing axe, swing bat, carry (idle and walk), hauling loop, ragdoll and fling, plant, colossal stages and collapse. UI: HUD (coins, +rate, carry, bat button, objective arrow, boost indicators, Leave), toast, specimen card, four shop windows, Robux catalog with odds panel, seed machine panel, pedestal tooltip, Tree Index, Pet Index, equipped-pet HUD, boards, goals, offline earnings toast. Audio: chop hit, tree fall, stump pickup, bat swing, bat hit, fling, lobby entry, convert tick, plant, income tick, purchase, four weather stings, spectacle horn, colossal stage sounds, discovery chime. VFX: hit sparks, fall dust, Greedmark beacon, fling trail, weather effects, struck-area indicator, totem ring, colossal pillar and tremor, mutation transformations. Models: biome kits, trees, stumps, seeds, axes, bat, shovel, stations, seed machine, shops, fence and sign, totems, pedestals, the Tree of Life and the shared colossal kit.

### 8.7 Deferred content
Egg names kept for later: Wild, Enchanted, Ancient, Primal, Mystic, Eternal. Pets are not designed.

## 9. UX and performance

Design for the phone first, check on PC. Baseline test phone Infinix Smart 9. Target at least 30 FPS on every supported device.

- **HUD:** left-side Shop and Index entry points; bottom-left coin balance and income-rate display; carry indicator, bat button, objective arrow while a spectacle is active, small indicators for active speed and luck boosts, Leave during training only. The right-side panel is reserved for equipped-pet cards showing pet icon, name, rarity and passive benefit. It is a compact equipped summary, not the full Pet Index. Do not assume an equipment capacity; it remains OPEN. Pet state and benefits are server-authoritative. If pets are not implemented, this panel remains an approved future UI specification and must not display fabricated pets. Mobile uses one contextual action button; everything else is a ProximityPrompt or a tap in the world.
- **Windows** (four shops, catalog, Index with Tree Index and Pet Index navigation, goals, boards) appear only when the player taps something and close with one tap. They never appear by themselves.
- **Notifications:** one single-line toast at the top, about 4 s, one at a time.
- **Touch targets** are large and never overlap. Text at least 14 px. Respect safe areas.
- **Planting** is tap-to-plant with a ghost showing valid or invalid ground. The shovel asks one confirm tap.
- **Purchase clarity:** the catalog lists every product with its effect in plain words and what it does for this player now. A speed tier that would not help is disabled with the reason. The Luck card shows the odds panel. No product is hidden; no countdowns.
- **Feedback:** every action gets two channels (visual and audio) within about 50 ms.
- **Effects:** Hero, Standard and Ambient tiers. Quality High, Medium, Low chosen by device; Low keeps silhouettes, beams and sounds and drops secondary particles and screen effects. StreamingEnabled for the track, a tree cap per biome, pooled and limited particles, hit effects on the client only. A smooth-rendering option is in Settings (APPROVED).
- **Performance test:** a 10-minute session on the Infinix Smart 9 with no FPS decay and flat memory. Exact memory, texture and particle budgets are set from the first baseline-phone profile and recorded in Config notes; they are not guessed here.
- **Index entries:** locked tree and pet entries use recognizable silhouettes; unlocked entries reveal their proper image/model. Rarity must not rely on colour alone. Tree and pet cards share a consistent layout and remain readable on mobile.
- **Equipped pets:** the right-side HUD uses compact cards/labels for each equipped pet: icon, name, rarity and passive benefit. Capacity remains OPEN.
- **UI inspiration:** use the owner-supplied Roblox screenshot only for the left Shop button, left Index button, bottom-left currency display, and right-side Animals panel reinterpreted as equipped-pet cards. Ignore Daily Rewards, level bar, bottom-right boosts and unrelated elements. Treat it as layout inspiration, not a pixel-perfect spec.
- **Accessibility:** colour is never the only signal; every sound has a visual twin; screen shake can be turned off.

## 10. Growth and live operations

Targets for retention and revenue are set from playtest baselines, never guessed.

| Objective | Design | Platform measure | Custom measure |
|---|---|---|---|
| Robux revenue | Three product types, clear value, disclosed odds | Conversion, Robux spent, spend days | Conversion and adoption by product |
| Acquisition | Thumbnail, trailer, description from the best moment | Visits, play-through rate | Funnel steps 1 to 5 |
| CCU | Spectacle and bat fights make each minute different | Concurrent users | Spectacle participation |
| Retention | Offline earnings, daily goals, collection, events | Retention, play days | Return rate, goal completion |
| Meaningful playtime | Active goals and hunts, not waiting | Playtime | Time in the extraction loop |
| Social status | Boards, showcases, shared challenges | Co-play | Challenges, thefts, discoveries |

**Packaging (D25).** Icon and thumbnail: players fighting over a glowing stump under a rare tree, readable at phone size with a strong silhouette and one bright colour theme. Trailer: a rare-tree arrival, the stump fight, planting and the income card, then a showcase. Description: one hook line, then only shipped features; no unshipped claims; odds are not claimed.

**First session (APPROVED).** The first loop finishes within 5 minutes; the first rare tree within about 8.

| Time | Moment | System | Funnel |
|---|---|---|---|
| 0 to 60 s | Spawn at the sign, follow a glowing trail through the gate, first swing | S3 | 1, 2 |
| 1 to 3 min | Tree falls, pick up the stump, carry it through the gate | S3, S4 | 3, 4, 5 |
| 3 to 5 min | Convert, plant, income starts with +rate readout and first card | S7, S8, S10 | 6, 7 |
| 5 to 8 min | Scripted Secret tree (Elder Mossroot), one announcement, easier HP | S1 | 10 |
| 8 to 12 min | Scripted rival NPC tries to take the Secret stump; teaches bat and dodge (first-session exception to the Tier 3 beacon rule) | S4, S5 | 11 |
| 12 to 15 min | Buy the Stone axe, try the station, teaser of the next axe | S11, S13 | 8, 9 |

**Session goals.** 0 to 5 min first loop; 5 to 15 min first rare tree, first stump fight, Stone axe; 15 to 30 min Arcane axe, first station upgrade, first milestone, first daily goal; 30 to 60 min a Notorious chance, first pedestal; 60 min and up boards, season points, server challenge. Return: offline earnings, daily goals, events.

**Retention.** Three daily goals, one weekly goal, no streak penalty. Offline earnings capped at 8 h. Avoided: waiting as the retention strategy, punishing absence, countdown pressure.

**Events and seasons.** Every event runs through the Spectacle Director and ships dark behind a flag with UTC start and end. Limited events run at least 48 hours. Seasons last 28 days (D29). Bloodmoon is ordinary weather (D26).

**Discovery notes.** Roblox ranking uses play-through rate, first-play bounce, playtime, play days and spend; players who leave between about 61 and 180 seconds hurt ranking (verify in Creator Hub). Spectacles and challenges are expected to raise co-play but nothing guarantees discovery; measure first, then tune.

## 11. Phases

### 11.1 Phase overview

> **Owner work-order override (2026-12-18):** Build the repaired map's lobby, all six biome groups and exactly six plots first. Seed machines, hauling stations and shops are deferred to a later batch. Map import and visual acceptance are separate from gameplay-system completion.

| Phase | Name | Exit condition | Status |
|---|---|---|---|
| 0 | Foundation | Loader, Config, Net, Data, Analytics and the receipt skeleton run on the server | Implemented. Historical Studio regression: 161 passed, 0 failed, 11 LIVE-ONLY skipped. Accepted for progression, not fully accepted. Batch A: PASS WITH EVIDENCE LIMITATIONS. R3 live Batch B: B1–B5 and B10 PASS in isolated PlaceVersion 55; B2/B3/B5 owner-reported, B1/B4/B10 screenshot-inspected. R2 remains consumed with cleanup unknown; further Phase 0 acceptance work remains. |
| 1 | Core vertical slice | Lobby, six fixed plots and six-biome map foundation, followed by the complete extraction loop | World foundation started 2026-12-18; local six-plot allocator implemented; repaired GLB import and physical map remain unverified |
| 2 | Competitive stability | Stump recovery and anti-grief hold in six-player tests; saves survive | Not started |
| 3 | Progression and economy | Axes, training, Run Multiplier, plots, Speed, Coin and Luck products work; economy re-run | Not started |
| 4 | Signature spectacle | Rare trees, the mutation showcase and one Colossal Tree Event work on the baseline phone | Not started |
| 5 | Collection and social | Tree Index, Pet Index presentation, showcase, rankings and challenges work | Not started |
| 6 | Expansion and live operations | More species, World Tree Siege, Golden Tree Rush, seasons | Not started |

Launch candidate means phases 0 to 5 complete. Phase 6 is post-launch. Every phase passes a baseline-phone check before exit. The repaired launch map's six visual biome groups are included in the owner-prioritized world foundation. Full gameplay behavior and polish in every biome remain separate work and are not proven by map integration.

**Phases 1 to 5 in one line each.**
- **Phase 1:** S2 to S8, S10, scripted Secret tree and rival, first-session flow, mobile HUD, with Mossroot Glade as the first playable biome. The map foundation must still contain all six repaired-map biome groups and six plots. Kill criteria (APPROVED): at the six-player-per-server playtest, stop and fix if the median tester has not completed one chop-to-plant loop in 5 minutes, fewer than half ask to keep playing after 10 minutes, fewer than half of valuable-stump carriers call the fight fair, or the Infinix Smart 9 stays under 30 FPS after one optimisation pass. Also no duplicated stumps.
- **Phase 2:** S4 and S5 edge cases, disconnect handling, entrance strip, rejoin saves, up to six concurrent players. No duplication or loss across all cases; griefing reports reviewed.
- **Phase 3:** Six axes, stations, Run Multiplier, plot expansion, totems, full biome gameplay kits, the Robux Shop and all three product types, tested with isolated test purchases; the economy model re-run on measured data.
- **Phase 4:** S1 Director, signature trees, chop echo, Greedmark beacon, weather and the launch mutations including Notorious; the Colossal Tree Event last (Should), with the Celestial mutation and the Tree of Life.
- **Phase 5:** Index, showcase, rankings, server challenges, goals, offline toast, closed playtest, release checklist.

**Cut order if behind:** 1 Colossal Tree Event, 2 chop echo, 3 server challenges, 4 tap-chop timing, 5 totem tiers 4 to 6, 6 daily and weekly goals. Cannot cut: the extraction loop, saving, receipts, mobile controls, the first-session flow, server authority over coins, stumps and speed.

**Scope.** Must: extraction loop with Greedmark rules, six fixed plots with free placement, six axes, hauling training and Run Multiplier, six-biome map foundation, six functional biome kits, seed machine, per-second tree income, plot expansion, totems, weather with the launch mutation set, Tree Index, base showcase, basic rankings, all three Robux product types with receipts, analytics, saving, anti-exploit basics, mobile controls, first-session flow. The current map batch places only the lobby, six plots and six biome groups; seed machines, hauling stations and shops are excluded until a later owner-approved batch. Should: Colossal Tree Event, Greedmark beacon, chop echo, daily and weekly goals, server challenges, the scripted rival. Could: tap-chop timing, species behaviors. Won't at launch: World Tree Siege, Golden Tree Rush, seasonal content beyond the framework, eggs and pets, biomes 7 and up, any other Robux product, prestige, newcomer shield.

**Definition of done (every feature).** Works on PC and phone, and with 2 or more clients (up to 6) for anything that replicates. Server authority kept; every remote validated and rate limited. Saved data round-trips on leave and rejoin. Feedback on two channels; no popup that appears by itself. Ten minutes on the Infinix Smart 9 with no FPS decay and flat memory. Analytics events added; no number outside Config. No duplicate system; names follow the registry.

**Release checklist (every build).** Smoke test, regression list, multi-client test, low-end phone test, save and load round trip, purchase test, and an Error Report check one hour after publish. Before launch, test-only modules (Phase0Tests, Tests folder, harness scripts) are removed from the published build.

**Ownership.** One owner per system. A handoff note says what changed, which files, what was tested, risks and the next action. A system that passes its phase is Stable and only its owner changes it. Roles: owner is project director and final authority; ChatGPT is the active implementation/operator and verification lead for Rustudio, GitHub and project records; Claude accounts provide separate design/documentation, architecture and independent QA/code-review work. One active writer per task; no parallel edits to the same files or live Studio place. Only one assistant edits the live Rustudio place at a time. No dates are committed; phases are gated by evidence, not the calendar.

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

**Accepted for progression** means the Studio checks pass, repaired source is archived and verified, and remaining live work is scheduled. This level is met. **Fully accepted** requires PASS evidence for all five criteria from live-server behavior in the isolated test experience. This level is not met.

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

### 12.1 Approved decisions
| # | Decision |
|---|---|
| D1 | HISTORICAL — eight fixed plots; superseded by D34 on 2026-12-18 |
| D2 | Free-placement planting on the player's own plot |
| D3 | The lobby is the finish line for stumps |
| D4 | Seed machine in front of every base, 3 s per stump, in the background |
| D5 | Fling 10 m, bat cooldown 3 s |
| D6 | Six axes: Basic, Stone, Arcane, Obsidian, Supreme, Amber |
| D7 | Hauling training with five stations and an 8-level Run Multiplier |
| D8 | Six biomes with the approved names; totems named after them |
| D9 | Trees pay coins per second; fruit, collecting and the Sell Stand are removed |
| D10 | Paid categories limited and exact (amended by D19): no gamepasses, subscriptions, other RNG or other products |
| D11 | Speed tiers and prices, coin pack sizes and the first two pack prices |
| D12 | Four shops; the owner's map is the official look |
| D13 | Baseline phone Infinix Smart 9; text beats images |
| D14 | Newcomer shield and prestige rejected; tap-chop timing approved for later |
| D15 | Weather luck x4, x7, x2, x1.5; Bloodmoon at 20% per hour |
| D16 | Historical: deferral of Phase 0 live checks into Phases 2 and 3. Reflected in P0-6 to P0-8 |
| D17 | Historical: Phase 0 live testing as the immediate priority. Superseded by D18 |
| D18 to D31 | Section 2 |
| D34 to D37 | Owner-approved 2026-12-18 overrides: six plots, six players per server target, current map scope and repaired GLB source |

Also approved: bats hit only stump carriers of any tier; shovel destroys, no storage; mutation income multipliers separate from weather luck; the pacing targets and 8 h offline cap; the smooth-rendering option; paid products must not bother free players; the purple stand is the Robux Shop; the scripted first-session rival and Secret tree.

### 12.2 Deferred and rejected
| Item | Status | Reason |
|---|---|---|
| Eggs and pets | DEFERRED | Random rewards; earn-only if ever built |
| World Tree Siege, Golden Tree Rush, seasons beyond the framework | DEFERRED | Production cost |
| Species behaviors, Corrupted mutation | DEFERRED | Not launch requirements |
| Paid Premium Hauler, axe cosmetics | DEFERRED | Outside the three product types |
| Per-biome Colossal hero models | DEFERRED | D25 |
| Totem size luck and mutation chance | REMOVED | D20 |
| Tree heart reveal, newcomer shield, prestige, Robux plot-steal, sprinklers, treadmills, Upgrade shop, Sell Stand, fruit economy, aging trees, storage, direct movement-speed boost model | REJECTED or REMOVED | Owner decisions or audit |
| Gamepasses, subscriptions, other paid RNG, paid mutation chances, paid growth, processing skips, event beacons, combat advantages, display capacity, other Developer Products, a 1,000,000 coin pack | REJECTED | Owner direction |

### 12.3 Contradiction register (resolved)
| ID | Conflict | Resolution |
|---|---|---|
| CR1 | Coins could not be bought, now they can | Coin products stand; coins buy deterministic items only |
| CR2 | Coin eggs became indirect paid random items | Eggs deferred, earn-only (D21) |
| CR3 | Totem luck bought with Robux-derived coins | Totem luck and mutation chance removed (D20); one disclosed Luck product (D19) |
| CR4 | Fruit economy vs per-second income | S10 replaces fruit everywhere |
| CR5 | Five shops vs four | Four shops |
| CR6 | Run Multiplier x6 vs speed products x8 | Model 1, effective = larger of earned and paid |
| CR7 | One number as luck and income | Separate multipliers (5.7) |
| CR8 | Bats hit anyone | Carriers of any stump tier only |
| CR9 | Shovel destroys vs a collection game | Shovel destroys, no storage; lifetime bests kept |
| CR10 | Signature trees only in Tiers 4 to 6 | Director picks eligible tiers; scripted first tree |
| CR11 | Bloodmoon limited and tied to the paid egg | Ordinary weather (D26) |
| CR12 | Offline cap as growth | Cap 8 h, active goals added |
| CR13 | Stump counts only vs provenance | Counts plus records |
| CR14 | Amber after 24 h | Retired, prices re-solved |
| CR15 | Coin packs in thousands vs trillions per second | 125x scale, packs scale with income (D23) |
| CR16 | Training as AFK retention | Speed only, never coins |
| CR17 | Six biomes at launch vs production cost | Functional kits in Phase 3, polish later |
| CR18 | Colossal as the headline vs production cost | De-emphasised (D25) |
| CR19 | Paid luck rejected vs owner grant for a 2x luck product | Allowed as the only paid probability modifier with disclosure (D19) |

## 13. Risks

| ID | Risk | Mitigation | Act when |
|---|---|---|---|
| R1 | Looks like a clone, weak hook | Lead with extraction and rare trees; renamed mutations | Low play-through rate |
| R2 | Passive income makes play optional | Income grows through specimens, events, goals | Active players progress no faster |
| R3 | Late-game sink gap | Accepted at launch; cosmetic coin shop in Phase 6 if coins pile up | Coins pile up |
| R4 | Number precision | Cap 9 quadrillion, short notation (D28) | Before Phase 3 |
| R5 | Weak monetization value | Honest catalog, retune packs from data | Low conversion |
| R6 | Pay-to-win perception | Deterministic sinks, training-only speed, small luck effect | Complaints |
| R7 | Greedmark harassment or low population | Carrier-only bats, immunity windows, scripted rival | Early drop at funnel steps 2 to 5 |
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

- This guide is the design authority after the owner's instructions. Changes to a rule need the owner; changes to a number need measured data and a decision record.
- The vault tabs (Game Bible, Systems, Economy, Data and Remotes, Content Registry, UX and Feel, Live Ops and Commercial, Decisions, Risk Register, Phase Tracker) are updated from this guide; the Phase Tracker and Decisions notes carry D18 to D31.
- Implementation claims come from the live Roblox place and its tests, not from this guide.
- Every assistant reads this guide, the Decisions note, the Phase Tracker and the Dev Log before development work, and records handoffs in the Dev Log.


## Phase 0 Batch B guard correction — 2026-12-16

The isolated test-place Batch B guarded Main and server-only probe now require `game.PlaceVersion >= 46`, in addition to exact PlaceId, UniverseId, Studio and dedicated namespace checks. This blocks the older version-45 publication carrying retired R1 code. The corrected R2 build is saved as version 47 but remains unpublished; live Batch B is still unrun. No production place or data is in scope.
