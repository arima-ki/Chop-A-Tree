---
title: Game Bible
tags:
  - game
  - design
  - authority
created: 2026-12-12
source: nugget_concept.pdf master v0.3
---

> [!warning] Historical v0.3 reference — [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]] v1.1 governs
> This note preserves the earlier v0.3 structure and may contain superseded numbers, OPEN/DRAFT/PROPOSED labels, or design rules. Before making a design or implementation decision, consult [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.1]] v1.1. Where this note differs, the Master Guide wins. This banner does not certify any feature as implemented or tested.

# Game Bible

Historical source: `nugget_concept.pdf` ("Chop a Tree: Gameplan Hub", master v0.3 commercial redesign, 61 pages). This note preserves the original source-derived structure only. Current design authority: [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.1]] v1.1, together with approved entries in [[Decisions]]. Roblox, PC + mobile, up to 6 concurrent players per server (current owner-approved target). This historical note is not evidence of implementation or testing.

## Tags used in the master doc
| Tag | Meaning |
|---|---|
| APPROVED | Owner decision |
| PROPOSED | Recommendation, not approved |
| OPEN | Owner has not decided. Nothing invented |
| DRAFT | Untested number. Simulation = model output, never playtest |
| DEFERRED / REJECTED / REMOVED | Parked, declined, taken out |

Historical v0.3 authority order (preserved for provenance): 1) owner's v0.3 directions, 2) active v0.2 sections, 3) proposals. This historical order does not supersede the current Master Guide or approved Decisions.

## Hook
Race the whole server to rare and colossal trees, fight other players for the stump with bats, carry it home to grow and show off the rarest trees.

**Loop:** SEE → WANT → RACE → COMPETE → EXTRACT → SECURE → GROW → DISPLAY → UPGRADE → DISCOVER MORE

**Commercial north star:** Robux revenue, acquisition and CCU, retention, meaningful session length, visual spectacle, social status. Mobile usability, clear feedback, purchase clarity, and performance stay mandatory.

> [!important] Identity rule
> The physical extraction and stump-theft loop **is** the product. Tree income, totems, and weather exist to give the stump a reason to matter. A system that competes with it for attention is cut or deferred.

## Pillars
1. See it, want it, race for it.
2. The stump fight: readable and fair, never harassment.
3. Secure, grow, show off.
4. Spectacle that survives a phone: effects scale down, never out.
5. Clear value: two Robux product types, no random paid outcomes, a satisfying free game.
6. One game, two platforms: same rules, speed, fairness.

## Loops
| Loop | Content | Length |
|---|---|---|
| Core | Chop, fight, carry, deliver, convert, plant, tree pays coins/s | ~45–130 s per tree (model estimate) |
| Session | Hunt signature trees, train, buy next axe, answer weather strike | |
| Meta | Fill encyclopedia, showcase, boards | Days–weeks |
| Social | Bat fights, challenges, colossal events | Every few minutes |
| Return | Offline earnings (cap 8 h, DRAFT), daily goals, seasons | Daily |

## World (owner map, approved look)
- **Lobby:** bat-free safe zone. 6 fixed plots (3 left, 3 right). One hauling station and one seed machine in front of each base. Four shops: Axe (red), Run Multiplier (blue), Equipment (orange), Robux Shop (purple). CHOP A TREE spawn sign. Respawn at the lobby front.
- **Not existing:** Sell Stand, Upgrade shop, Egg shop.
- **Track:** wooden arch gate (TO THE WOODS), then six biomes in order: Mossroot Glade, Emberleaf Woods, Sunscar Dunes, Glimmervault, Moonwhisper Grove, Seraph Haven. Bats work only on the track beyond a short bat-free entrance strip.
- Six tiers carry the axe line, tree value, and progression length. Biomes launch as functional greybox kits, polished later.
- OPEN: plaza purpose (round planter with stump and sapling), plot flag signs, walkway/field widths. Owner mentioned "a couple of changes" to the map; only known one is the Sell stand removal.

## Scope
**Launch candidate** = Production phases 0–5 complete. Phase 6 is live ops.
- **Must:** extraction loop with Greedmark rules, 6 plots with free placement, six axes, hauling training and Run Multiplier, six functional biomes, seed machine, per-second tree income, plot expansion, totems, one Colossal Tree Event, weather with launch mutations, tree index, base showcase, basic rankings, both Robux product types with receipts, analytics, saving, anti-exploit basics, mobile controls, first-session flow.
- **Should:** Greedmark beacon, chop echo, daily/weekly goals, server challenges, scripted rival in first session.
- **Could:** tap-chop timing (approved for after core is stable), species behaviors.
- **Won't (launch):** World Tree Siege, Golden Tree Rush, seasonal content beyond framework, Egg shop, biomes 7+, any other Robux product, prestige, newcomer shield.
- **Cut order if behind (PROPOSED):** chop echo → server challenges → second hero tree model → tap-chop timing → totem tiers 4–6 → daily/weekly goals. **Cannot cut:** extraction loop, saving, receipts, mobile controls, first-session flow, server authority over coins, stumps, speed.

## Kill criteria (DRAFT, Phase 1 playtest, 8 testers)
Stop and fix before building more if:
- median tester has not completed one chop-to-sell loop in 5 minutes
- fewer than half ask to keep playing after 10 minutes
- fewer than half of valuable-stump carriers say the fight felt fair
- Infinix Smart 9 stays under 30 FPS after one optimisation pass

## Originality
Borrowed conventions: carry-and-steal bases, garden plots. Our differentiators: physical extraction, stump provenance (Notorious), colossal events, stump-to-specimen pipeline, base showcase. Avoid another game's mutation names and the rejected tree-heart mechanic.

## Historical source note
All operational and design rules in this v0.3-derived document are historical. Use only Master Guide v1.4, current Decisions and the latest evidence records for present-day work.

Related: [[Systems]] · [[Economy]] · [[Decisions]] · [[Conflicts and Superseded]]
