---
title: Decisions
tags:
  - game
  - decisions
created: 2026-12-12
source: nugget_concept.pdf (Decisions & Risks tab)
---

# Decisions

## Original approvals (D1–D15; superseded rows are marked)
| # | Decision |
|---|---|
| D1 | HISTORICAL — eight fixed plots, four left and four right; superseded by D34 on 2026-12-18 |
| D2 | Free-placement planting on the player's own plot |
| D3 | The lobby is the finish line for stumps |
| D4 | Seed machine in front of every base, 3 s per stump, in the background |
| D5 | Fling 10 m, bat cooldown 3 s |
| D6 | Six axes: Basic, Stone, Arcane, Obsidian, Supreme, Amber |
| D7 | Hauling training with five stations and an 8-level Run Multiplier |
| D8 | Six biomes with approved names; totems named after them |
| D9 | Trees pay coins per second; fruit, collecting, Sell Stand removed |
| D10 | Original baseline: two paid categories. Amended by D19 to permit exactly one Luck Developer Product; the current approved catalog is Speed, Coin and Luck only. No gamepasses, subscriptions or other paid products. |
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

| D17 | **Superseded by D18 (2026-12-15, owner paused live playtesting).** Phase 0 live-testing work was reinstated as the immediate development priority (owner decision, 2026-12-15). D17 supersedes D16's scheduling deferral. Prepare and execute the remaining Phase 0 LIVE-ONLY acceptance work in bounded batches, starting with non-purchase checks. The original Phase 0 exit condition remains unmet until evidence proves each criterion. Every live-test batch still requires a specific test plan and the owner's explicit approval before execution. This decision does not authorize publishing, live DataStore access, multi-server actions, purchases, or Robux spending by itself. |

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

## Resolved by the Master Guide (2026-12-15)
> [!success] v0.3 questions reconciled; later updates recorded separately
> The owner granted full authority on 2026-12-15; the v0.3 questions were addressed in [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.3]] (sections 2 and 12). D32–D33 are separate owner-confirmed presentation updates dated 2026-12-17. D34–D38 record the later world-foundation and production-responsibility overrides dated 2026-12-18. Do not treat an OPEN/DEFERRED design item as approved for implementation.

| # | Decision (details in the Master Guide) |
|---|---|
| D18 | Live playtesting paused by the owner (2026-12-15). Phase 0 live batches stay scheduled: A, B, C before Phase 2 exits, D (receipts) before Phase 3 exits. Supersedes D17's "immediate priority". |
| D19 | A third paid category is allowed: one Luck Developer Product (LUCK_2X, 2x size luck, 30 active minutes, 50 Robux) with numeric odds disclosure, live odds, and hiding it for accounts where `ArePaidRandomItemsRestricted` is true. It is the only paid probability modifier. |
| D20 | Totems lose size luck and mutation chance; they keep income bonus and the offline-cap extension on the top two. |
| D21 | Eggs and pets deferred past launch; earn-only if ever built. The split-balance gate is dropped. |
| D22 | Speed products: 60 active minutes per purchase, same tier extends, higher tier replaces and keeps time, stored time capped at 8 h, death/hop/rejoin change nothing. |
| D23 | Coin packs: larger of the starting amount and 2 h (small) or 9 h (large) of current income; the large pack fixes the value ladder. |
| D24 | Mutation income multipliers (Windborne x1.5, Gilded x2, Stormbark x3, Crimson x4, Notorious x1.25, Celestial x2.5) and the x40 ceiling approved. |
| D25 | Colossal trees de-emphasised: Should instead of Must, one hero model (Tree of Life), 15% of spectacle successes, packaging no longer leads with them. |
| D26 | Bloodmoon is ordinary weather at 20% per hour; not limited. |
| D27 | Plots start with room for 4 trees, 10 expansions of 2 trees each, 24 maximum. |
| D28 | Coin balance capped at 9 quadrillion. |
| D29 | Season length 28 days; limited events at least 48 hours. |
| D30 | All provisional v0.3 numbers are approved launch values under the tuning rule. |
| D31 | Phase 0 closure rule: "Accepted for progression" (met) and "Fully accepted" (needs live PASS evidence for all five criteria; not met). |

Also resolved: plaza is the spawn and trail start; flag signs show the plot owner's name; storage removed; the earned Run Multiplier ceiling stays x6 against the paid x8; specimen cards capped at 12 on screen; team roles recorded in the Master Guide; no calendar dates are committed.

## Rejected and deferred
- **REJECTED:** tree-heart reveal, newcomer shield, prestige, Robux plot-steal, sprinklers, treadmills, Upgrade shop, Sell Stand, fruit economy, aging trees, direct movement-speed boost model, gamepasses, subscriptions, paid RNG/luck/mutation chances/growth/processing skips/event beacons/combat advantages, other Developer Products, paid display capacity.
- **DEFERRED:** pet/egg gameplay, acquisition, hatching, species/ability design and implementation; World Tree Siege, Golden Tree Rush, seasons beyond framework, species behaviors (Rootbound, Heat-building), Corrupted mutation, paid Premium Hauler, axe cosmetics.

## Change log v0.2 → v0.3 (summary)
Income: fruit → per-second tree income. Shops: five → four. Monetization: paid random egg removed; speed and coin products added. Bats: any player → carriers only. Signature trees: Tiers 4–6 only → Spectacle Director in any biome. Mutations: separate income multipliers. Pace: "Amber after 24 h" retired. Offline: 8 h. First session: scripted rare tree and rival.

Template for new decisions: see Templates folder (Decision Record).


## 2026-12-16 — Scoped Batch B live approval

The owner explicitly approved **B1–B5 + B10 only** in the isolated Phase 0 test place. The original approval included two publications to that isolated test place only. The owner's later full-authority instruction authorizes any additional test-place-only publication required for the corrected guarded build and restoration. It permits one owner's test profile/key only: DataStore `P0_PlayerProfiles_BatchB_20261215`, exact key `P0B_Player_1692466097`, prefix `P0B_Player_`, owner UserId `1692466097`, PlaceId `122381743902063`, UniverseId `10787052135`.

B6 observer/second account, B7 controlled shutdown, B9 deliberate live request flooding, production place/data, other profiles, purchases, receipts, Robux, analytics delivery and gameplay are excluded. Batches C and D remain separately gated. See [[Phase0 BatchB Approval Scope]].

This is a narrow exception to D18's general pause/scheduling decision. It does not authorize other live testing. The owner reports version 45 saved and published; independent Published-version and live-server verification remains required before any DataStore operation.


## Owner-approved design updates — 2026-12-17

| # | Decision |
|---|---|
| D32 | Replace the user-facing Encyclopedia with the **Index**, containing a Tree Index and Pet Index. Tree entries show silhouettes while locked and reveal the proper tree image/model when unlocked. Selecting an unlocked tree shows name, description, first-unlocked date, rarity and general base passive income per second. The displayed rate excludes mutations, totems, player-specific bonuses and temporary multipliers. Tree discovery history persists independently of current inventory and planted specimens. |
| D33 | Approve the Pet Index presentation and equipped-pet HUD design only. The Pet Index sits below the Tree Index in the overall Index interface, is navigated from the left side, groups pets by rarity, uses locked silhouettes, and reveals name, rarity, passive benefits and hatch unlock date when unlocked. The right-side HUD panel shows equipped pet icon, name, rarity and passive benefit. Pet acquisition, hatching, egg systems, species, abilities, benefit values, rarity weights, equip capacity and pet gameplay implementation remain DEFERRED/OPEN under D21. |

D32–D33 supersede only the former Encyclopedia naming/presentation and the absence of a defined Index/HUD presentation. D34–D37 are the owner's 2026-12-18 overrides for plot count, server capacity target, current world-batch scope and repaired-map source. See [[Tree Index, Pet Index and HUD Specification]] and [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.2]].


## Owner-approved world foundation overrides — 2026-12-18

| # | Decision |
|---|---|
| D34 | Exactly six fixed plots, named by the repaired map as `Plot_01` through `Plot_06`, with one player assigned to each. This supersedes D1's eight-plot layout. Do not invent a different plot arrangement or add seventh/eighth plots. |
| D35 | Target a maximum of six concurrent players per server, one player per plot. This is a capacity target, not a measured performance improvement. Roblox's actual `Players.MaxPlayers` value must be set in the target place's settings; the local PlotService provides a six-slot fallback but cannot change that engine setting. |
| D36 | Current world implementation batch is limited to the lobby, all six biome groups and the six plots. Seed machines, hauling stations and shops are deliberately deferred to a later batch; their future design is not cancelled. |
| D37 | Use only `ChopATreeTest_Map_REPAIRED_launch_6biomes (1).glb` for the current map implementation and its findings. Preserve the original GLB unchanged as an archive; do not combine source geometry or coordinates from the original with the repaired candidate. |
| D38 | The owner and appointed modelers own creation and in-Studio placement/implementation of all visual assets: 3D models, map/environment geometry, buildings, shops, hauling stations, seed machines, visual design, animations and VFX. ChatGPT must not create, redesign, animate, author VFX, import, move or position visual assets. ChatGPT owns programming, server/client systems, data/remotes, security, technical asset requirements, compatibility inspection and tests; it may connect scripts to the owner/modeler-supplied asset structure after those assets have been placed. Engineering work must align with the owner's asset schedule and designs. |
