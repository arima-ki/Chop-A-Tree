---
title: Decisions
tags:
  - game
  - decisions
created: 2026-12-12
source: owner decisions D1-D55 and D59-D68; delegated decisions D56-D58 and D63-D64; 2026-12-26 finalizations recorded in Master Guide v1.4
---

# Decisions

> [!important] Current decision authority
Master Guide v1.4 is the sole active design authority. D60-D68 are the current 2026-12-27 owner/delegated updates: D60-D63 settle stump/tree-slot timers and the six ordinary rarity tables; D64 defines the globally synchronized six-variant Colossal event; D65 approves the first-session onboarding path and planted-tree social-visibility direction; D66 approves the public lobby floor-drop/claim concept as separate player-initiated handoffs; D67 sets Tree Index qualification at successful planting by the same player who carried that specimen from biome to lobby. D58's former global spawn shares remain Tier 1 calibration weights only. D25, D41 and the superseded portions of D58 remain historical provenance, not active rules. Detailed lobby exchange lifecycle remains OPEN under C52, and the first-plant size bonus remains OPEN under C50. Documentation does not authorize live Config, purchases, DataStore or production changes.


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


Historical baseline approvals (later supersessions are recorded below): pacing targets and 8 h offline cap · bats originally hit only stump carriers (SUPERSEDED by D42, which allows any visible valid player in a biome) · shovel destroys, no storage · mutation income multipliers separate from weather luck (principle; exact values PROPOSED at that time) · smooth-rendering option in Settings · paid products must not bother free players · purple stand was historically identified as the Robux Shop (physical placement of the current Robux catalog remains OPEN under C27).

Owner responses recorded in the doc: not technically a clone of Grow a Garden (kept as perception risk R1); passive income acceptable while sustained CCU holds (R2 on watch list).

## Resolved by the Master Guide (2026-12-15)
> [!success] v0.3 questions reconciled; later updates recorded separately
> The owner granted full authority on 2026-12-15; the v0.3 questions were addressed in [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]] (sections 2 and 12). D32–D33 are separate owner-confirmed presentation updates dated 2026-12-17. D34–D38 record the later world-foundation and production-responsibility overrides dated 2026-12-18. Do not treat an OPEN/DEFERRED design item as approved for implementation.

| # | Decision (details in the Master Guide) |
|---|---|
| D18 | Live playtesting paused by the owner (2026-12-15). Phase 0 live batches stay scheduled: A, B, C before Phase 2 exits, D (receipts) before Phase 3 exits. Supersedes D17's "immediate priority". |
| D19 | A third paid category is allowed: one Luck Developer Product (LUCK_2X, 2x size luck, 30 active minutes, 50 Robux) with numeric odds disclosure, live odds, and hiding it for accounts where `ArePaidRandomItemsRestricted` is true. It is the only paid probability modifier. |
| D20 | Totems lose size luck and mutation chance; they keep income bonus and the offline-cap extension on the top two. |
| D21 | HISTORICAL — superseded in part by D40 (2026-12-21). The earlier launch deferral/earn-only direction remains provenance only; Egg Shop inclusion and egg names are now approved, while egg and pet content are OPEN for owner-led production. |
| D22 | Speed products: 60 active minutes per purchase, same tier extends, higher tier replaces and keeps time, stored time capped at 8 h, death/hop/rejoin change nothing. |
| D23 | Coin packs: larger of the starting amount and 2 h (small) or 9 h (large) of current income; the large pack fixes the value ladder. |
| D24 | Mutation income multipliers (Windborne x1.5, Gilded x2, Stormbark x3, Crimson x4, Notorious x1.25, Celestial x2.5) and the x40 ceiling approved. |
| D25 | HISTORICAL — Colossal trees were de-emphasised: Should instead of Must, one hero model (Tree of Life), 15% of spectacle successes. | Superseded by D64: six biome-native Colossal variants above Secret and one globally synchronized 5% chance per UTC hour. |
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
| D33 | Approve the Pet Index presentation and equipped-pet HUD design only. The Pet Index sits below the Tree Index in the overall Index interface, is navigated from the left side, groups pets by rarity, uses locked silhouettes, and reveals name, rarity, passive benefits and hatch unlock date when unlocked. The right-side HUD panel shows equipped pet icon, name, rarity and passive benefit. Pet species/content, abilities, benefit values, rarity weights, acquisition/hatching rules, equip capacity and gameplay implementation remain OPEN for owner-led production under D40. Do not invent content. |

D32–D33 supersede only the former Encyclopedia naming/presentation and the absence of a defined Index/HUD presentation. D34–D38 are the owner's 2026-12-18 overrides for plot count, server capacity target, current world-batch scope, repaired-map source and production asset responsibility. See [[Tree Index, Pet Index and HUD Specification]] and [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]].


## Owner-approved world foundation overrides — 2026-12-18

| # | Decision |
|---|---|
| D34 | Exactly six fixed plots, named by the repaired map as `Plot_01` through `Plot_06`, with one player assigned to each. This supersedes D1's eight-plot layout. Do not invent a different plot arrangement or add seventh/eighth plots. |
| D35 | Target a maximum of six concurrent players per server, one player per plot. This is a capacity target, not a measured performance improvement. Roblox's actual `Players.MaxPlayers` value must be set in the target place's settings; the local PlotService provides a six-slot fallback but cannot change that engine setting. |
| D36 | ORIGINAL 2026-12-18 work-order boundary: the initial world batch comprised the lobby, all six biome groups and six plots; seed machines, hauling stations and shops were initially deferred to later asset scheduling. **Current status:** the shop-building portion was partly superseded by D53, and the seed-machine/hauling-station deferral was partly superseded by D65 for the first-session chop-to-plant path. The original decision is retained for history; see the explicit supersession below. | HISTORICAL BASELINE — no longer the complete current asset schedule. D53/D65 are the later controlling updates; D38 modeler ownership remains active. |
| D37 | Use only `ChopATreeTest_Map_REPAIRED_launch_6biomes (1).glb` for the current map implementation and its findings. Preserve the original GLB unchanged as an archive; do not combine source geometry or coordinates from the original with the repaired candidate. |
| D38 | The owner and appointed modelers own creation and in-Studio placement/implementation of all visual assets: 3D models, map/environment geometry, buildings, shops, hauling stations, seed machines, visual design, animations and VFX. ChatGPT must not create, redesign, animate, author VFX, import, move or position visual assets. ChatGPT owns programming, server/client systems, data/remotes, security, technical asset requirements, compatibility inspection and tests; it may connect scripts to the owner/modeler-supplied asset structure after those assets have been placed. Engineering work must align with the owner's asset schedule and designs. |


## Owner-approved design revisions — 2026-12-21 (D39–D55)

> These decisions supersede conflicting older design rows where explicitly stated. The canonical specification is [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]]. Design approval does not establish implementation or verification.

| ID | Owner decision | Status / boundary |
|---|---|---|
| D39 | Tree and pet rarity order is **Common → Uncommon → Rare → Legendary → Mythical → Secret**. Secret is a distinct rarity above Mythical and the highest ordinary rarity. | APPROVED. Exact spawn/hatch odds and rarity-specific numerical multipliers remain OPEN. The mentioned 0.01% Secret chance is an example, not a final value. |
| D40 | Egg Shop is officially included. Approved egg names and mapping: Wild—Common; Enchanted—Uncommon; Ancient—Rare; Primal—Legendary; Mystic—Mythical; Eternal—Secret. | APPROVED shop inclusion, placement and names. Egg visual designs do not yet exist. Egg contents and pet content/design remain OPEN owner-led production. Do not invent draft contents. Currency, prices, odds and acquisition mechanics remain OPEN. Supersedes D21's prior egg/pet deferral only to this stated extent. |
| D41 | Historical stump-lifetime baseline: Common/Uncommon/Rare = 60 seconds; Valuable (Tier 4+ biome/event) and Mythical/Secret = 20 seconds. Timer starts on drop/un-carried, pauses while carried, and resets on every drop. Expiry destroys the stump; the source tree is not restored. | HISTORICAL BASELINE. At D41, Legendary lifetime and later replacement of the vacant biome slot remained unresolved. D60 later sets Legendary to 30 seconds at every biome tier; D62 later defines independent tree-slot replacement. |
| D42 | Bats can target any visible valid player inside biome areas, not only stump carriers. Lobby is safe; entering a biome ends lobby immunity. Line of sight is required. The hit victim receives 3 seconds of immunity and a thief receives 2 seconds. Immunity blocks all incoming bat hits even when that player carries no stump; only the affected player receives it. | APPROVED. Immunity-window overlap handling remains OPEN. |
| D43 | S3 chopping contribution threshold is 10% of maximum tree HP from server-applied damage only, capped at remaining HP. The highest-damage eligible connected contributor receives the one initial stump award; ties go to the contributor who first crossed threshold, with per-tree server action sequence resolving same-tick ties. Disconnect before resolution excludes reward and participation credit. | FINALIZED 2026-12-26 by explicit owner approval. |
| D44 | Existing audio cue inventory is approved. Chop echo is local-only to the player and is not replicated to other players. | Cue inventory APPROVED for asset production. Chop echo sound-design specifics are DRAFT; see Systems and Content Registry. |
| D45 | Hidden biome totems use per-player permanent ownership, maximum two copies per biome type, and per-player/per-totem purchase cooldowns. Each copy may affect up to six matching-tier trees in the owner's plot within its configured radius; overlapping same-tier copies do not stack. Prices, bonuses, cooldowns and offline extensions are finalized in Master Guide §5.12. | FINALIZED 2026-12-26 under delegated authority. Exact map locations/radii still require spatial validation. |
| D46 | Species and mutation discoveries are separately recorded; combined completion counts each distinct launch species and each distinct launch mutation type once, not species × mutation combinations. Launch denominator is frozen; future additions use a new versioned collection. Milestone rewards are 30/60/120/240 reward-income minutes at 25/50/75/100%. | FINALIZED 2026-12-26 under delegated authority. The original delivery-time discovery trigger is superseded by D67; its collection counting, denominator and reward rules remain active. |
| D47 | Four permanent global boards use permanent WalkSpeed, unique secured stump deliveries, qualifying completed theft deliveries and current planted-tree income/second. Equal scores share rank. Server-owned OrderedDataStores; current-income updates are throttled to one write per player per 60 seconds, with event-driven refreshes. | FINALIZED 2026-12-26 under delegated authority. |
| D48 | Colossal eligibility is 10% maximum event HP in server-applied damage and connected at resolution. Each eligible participant receives 10 shared reward-income minutes plus up to 20 contribution minutes scaled by damage/top eligible damage. One Celestial physical specimen is part of the event; all eligible participants receive coin reward and event participation credit. Unique event IDs enforce idempotency; later events may reward again. | FINALIZED 2026-12-26 under delegated authority. D61 later clarifies the single specimen's drop position and contestable, non-auto-award handling. |
| D49 | Complete per-rarity mutation matrix is recorded in Master Guide §5.7. Distinct mutation types stack multiplicatively; duplicate copies count once; the full ordinary-tree rarity × size × mutation product × applicable totem modifier is capped at ×40. Celestial remains exclusive to Colossal specimens; its locked event factor is variant-specific under D64, not one universal ×37.5 factor. Notorious is awarded after two qualifying completed thefts, subject to D57. | FINALIZED 2026-12-26 under delegated authority; the single-factor wording is superseded by D64's six variant factors. |
| D50 | All six axe prices are final, coin-only and require no additional unlock condition or sequential purchase gate. A player may buy any approved axe if they can afford its price. Buying it equips/replaces the current axe; any previously purchased axe can be re-equipped through the Axe Shop without paying again. | APPROVED. Current axe table in Master Guide v1.4 and Economy is the price authority. Persist owned-axe and equipped-axe state using the actual inspected profile schema. |
| D51 | Six-level price/output/base-speed table, permanent WalkSpeed curve, 4%-per-stump-tier carry slowdown and paid-Speed-as-Speed-Points-per-haul interaction are finalized in Master Guide §§5.9 and 6.2. Fixed one-second interval remains. | FINALIZED 2026-12-26 under delegated authority. |
| D52 | Five coin pack prices remain 50/100/300/500/1,000 Robux; 300 Robux is the 9-hour income anchor. Formula, 600-coins-per-Robux minimum, receipt-time server income snapshot and PurchaseId-keyed cap remainder are recorded in Master Guide §6.1. | FINALIZED 2026-12-26 under delegated authority. No live product activation. |
| D53 | Four shop placements are approved: Axe Shop, Egg Shop, Speed Multiplier Shop and Equipment Shop. Shop interfaces are not approved. Purchase-processing functionality is approved; specific items and prices require owner approval unless separately marked final. | APPROVED. Do not create shop UI. |
| D54 | Codex receives a combined end-to-end engineering role covering architecture/planning, implementation-code writing, repository edits, Rustudio operations when connected, tests, verification and documentation. | Project role assignment APPROVED. This document cannot grant actual GitHub collaborator rights or Rustudio tool/session access. Verify external account permissions and connected tool availability before claiming operational access. One active writer/task and one active Studio editor remain mandatory. |
| D55 | Nugget Concept Master Guide v1.4 is the sole active design authority. Earlier separate Master Guide snapshots are removed from the current repository workflow. | APPROVED. The v1.0 snapshot file is deleted in the current change branch. Git history is retained; no force-push/history rewrite is authorized or performed. |
| D56 | Ordinary tree chopping requires an equipped axe tier at least one below the tree tier. A planted specimen earns using the lower of its own tier and the player's highest owned axe tier; buying a higher axe raises eligible existing specimens' income tier without rerolling or losing the specimen. | DELEGATED DECISION 2026-12-26. |
| D57 | A counted theft requires a successful bat-hit transfer and successful lobby delivery. Each unordered player pair may contribute at most one counted theft in a rolling 30-minute window, in either direction. Physical theft remains possible during the window; only Notorious and stolen-board progression credit are suppressed. | DELEGATED DECISION 2026-12-26. |
| D58 | The former global ordinary-tree spawn shares were Common 61%, Uncommon 25%, Rare 10%, Legendary 3%, Mythical 0.9%, Secret 0.1%. D62 supersedes their use as one global live spawn table; D63 retains the vector only as Tier 1 calibration weights for the six per-biome tables. D58's tree HP multipliers remain 1.00/1.25/1.50/2.00/3.00/4.00; base-income multipliers remain 1.00/1.25/1.75/2.50/3.50/5.00. Size multipliers remain 1/1.5/2.5/5 with base odds 80/15/4.5/0.5%; Luck ×2 odds are 66.7/25/7.5/0.8%. Pet probabilities and benefits remain OPEN. | DELEGATED DECISION 2026-12-26; global spawn-share portion is historical calibration input only, not the active spawn table. |

### Explicit supersessions

- D21's prior egg/pet deferral is superseded only by D40's approved Egg Shop/name scope and OPEN production status; it does not authorize invented contents, prices, odds or visuals.
- Earlier carrier-only bat targeting is superseded by D42.
- Earlier long-lived valuable stump behavior and stump lifetime groupings are superseded by D41; D60 resolves Legendary at 30 seconds across all biome tiers, and D62 defines the independent tree-slot replacement clock.
- Earlier Equipment Shop totem stocking/pricing is superseded by D45.
- Earlier seasonal/weekly/server challenge ranking package is superseded by D47.
- Earlier one-mutation-per-tree/additive income treatment is superseded by D49.
- Earlier separate five-station/eight-level speed progression is superseded by D51.
- Previous two-pack / 2-hour-small / 9-hour-large coin-pack schedule is superseded by D52's five price points, final formula, 9-hour anchor and PurchaseId-keyed pending-remainder rule; product integration remains gated.
- Earlier separate Claude/ChatGPT role split is revised by D54's combined Codex task scope, without removing the one-writer and one-Studio-editor safeguards.
- D36's initial asset deferral is partially superseded by D53 and D65. D53 approves the four shop building placements for owner/modeler scheduling. D65 adds the seed-conversion machine in front of each plot/base under the existing D4 arrangement and the corresponding hauling station on the opposite side of that machine, because both are required by the approved first-session path. These assets must be scheduled and placed by the owner/modelers; ChatGPT does not create, import, move or position them. Shop interfaces remain unapproved. D38 visual-asset ownership remains in force.
- D60 resolves the Legendary stump-duration ambiguity preserved in D41: 30 seconds at every biome tier.
- D61 clarifies the physical specimen portion of D48: it drops 1–2 meters in front of the highest-damage eligible connected contributor and remains contestable; it is not auto-awarded.
- D62 replaces D58's former uniform global spawn shares with per-biome weighted pools and resolves the source-slot lifecycle; exact per-biome delays and probabilities remain OPEN.


## Owner rejection — 2026-12-26

| ID | Owner decision | Status / boundary |
|---|---|---|
| D59 | The proposed base pedestal/showcase system is rejected and removed from Chop A Tree. It must not be part of gameplay, Index rewards, plot contents, saved data, remotes, models, UI or implementation requirements. | REJECTED / REMOVED. Do not reintroduce without a new explicit owner decision. This does not reject the Tree Index, its discovery/milestone rewards, or specimen information cards. |


## Owner approvals — 2026-12-27

| ID | Decision | Status / supersession |
|---|---|---|
| D60 | Legendary stumps have an uncarried lifetime of **30 seconds at every biome tier**. The timer starts when Dropped/un-carried, pauses while Held/carried, and resets to a full 30 seconds on each subsequent drop. Common/Uncommon/Rare remain 60 seconds; Mythical/Secret remain 20 seconds; Colossal/event stumps remain 20 seconds. | OWNER-APPROVED 2026-12-27. Supersedes the older Legendary part of D41; event-category stumps other than ordinary Legendary keep the 20-second event lifetime. |
| D61 | The one physical Colossal specimen is dropped approximately **1–2 meters in front of the highest-damage eligible connected contributor**. This contributor selects the drop location, not guaranteed possession. The specimen remains a single contestable world object and follows normal pickup/carry/delivery. It is not automatically placed in that contributor's inventory and is never cloned. | OWNER-APPROVED 2026-12-27. Clarifies D48 physical specimen handling; D48 coin rewards and event eligibility remain unchanged. |
| D62 | When a tree is chopped, the tree's biome spawn slot immediately starts its own vacancy timer. After the fixed delay for that biome, the server rolls that biome's weighted spawn pool and replaces the tree in the same slot. Outcomes are Common, Uncommon, Rare, Legendary, Mythical, Secret or the Colossal Tree Event. Replacement happens regardless of whether the previous stump remains uncarried, is carried/delivered, or expires. The slot timer is independent from stump timers; the source tree is never restored. | OWNER-APPROVED 2026-12-27. Its lifecycle remains active; D63 fixes the delay and separates Colossal from ordinary rarity selection. |
| D63 | Every tree spawn slot uses a fixed **15-second vacancy timer** after the server confirms its tree has been chopped and destroyed. The timer starts immediately and is independent of the old stump remaining uncarried, being picked up/carried, being delivered or expiring. At zero, the server rolls one of six ordinary rarities from the biome-specific table: Common, Uncommon, Rare, Legendary, Mythical or Secret. The six probability rows and normalized formula are in Master Guide §5.6 and Field 03. Colossal was initially described as a server-local hourly event; D64 supersedes that interim interpretation with one globally synchronized UTC-hour roll and six biome-native variants. | OWNER-DELEGATED CALCULATION / DESIGN DECISION 2026-12-27. The ordinary 15-second timer and six rarity tables remain active. D64 supersedes only the initial Colossal schedule/variant interpretation. |
| D64 | One global **5% Colossal chance** is evaluated at each exact UTC hour boundary. All live servers use the same UTC hour key and server-only deterministic selection, so the success/failure, chosen variant and global event ID are identical across servers; each server hosts its own local battle instance. On success, the conditional variant shares are 40/25/15/10/7/3%, producing actual per-hour variant chances of 2.00/1.25/0.75/0.50/0.35/0.15%. Six Colossal variants above Secret are approved: Natureroot Symph (Mossroot), Emberheart Sovereign (Emberleaf), Cactussile Comb (Sunscar), Prismcore Colossus (Glimmervault), Moonveil Elder (Moonwhisper) and Tree of Life (Seraph Haven). Their fixed event anchors are at the far end of each home biome in front of its gate; target footprints are 30/32/34/36/38/40% of usable biome area. Ordinary tree spawn slots keep D63's 15-second timer and rarity table but choose a random valid modeler-authored candidate marker in their biome, filtered by model footprint and clearance; Mythical models have an approximate 5–20% usable-area footprint target. Tree of Life is removed from the ordinary Seraph Haven Secret roster, whose species name is OPEN. Colossal base-income multipliers ascend ×3.00/×3.25/×3.50/×3.75/×4.00/×4.25; with locked Gigantic ×5 and Celestial ×2.5, final factors are ×37.5/×40.625/×43.75/×46.875/×50/×53.125, outside the ordinary-tree ×40 cap. D48 rewards and D61 contestable physical specimen placement remain unchanged; the global event ID is the idempotency key for each player's reward across server hops. Colossal HP, combat balance and completion-time values remain OPEN for separate gameplay review. | OWNER-APPROVED DESIGN REVISION 2026-12-27. Supersedes D25's earlier one-hero/15%-of-spectacle-successes framing, plus D63's server-local Seraph-only schedule and one-variant interpretation. Map/modeler marker geometry, actual model footprints, gate clearance and event timeout/next-hour cleanup remain implementation gates. No code, map or model assets are implemented by this documentation decision. |
| D65 | **First-session onboarding and social progression visibility.** A first-time player spawns in the lobby facing the front-gate/biome entrance. The player immediately sees the starter Basic Axe (the wooden starter axe), the free bat and inventory HUD; the Axe slot is highlighted until the player selects it and the server confirms equip. One guide pointer then leads to an available first-biome tree. The player chops it, is guided to pick up and carry its stump, and enters the lobby; existing automatic lobby delivery stores the specimen. The next pointer leads to the player's assigned plot, the seed-conversion machine and the first planting. The existing 3-second stump-to-seed conversion remains unchanged. Tutorial completion occurs only after the server confirms the first tree is planted. The hauling station is positioned on the opposite side of the seed-conversion machine and is the first optional exploration prompt after planting; the four shops, Tree Index and Pet Index are introduced through optional, contextual discovery rather than a forced tour. One objective and one pointer are shown at a time. Other players' planted trees are an intended social-progression surface: visitors should be able to see the planted specimens and read truthful, server-calculated rarity and passive income information; the exact inspection presentation is not approved here. This does not restore the rejected physical pedestal/showcase system (D59). **The first meaningful reward is targeted within the first 60 seconds; completing the full chop-to-plant sequence within 60 seconds is an aspiration to validate, not a verified guarantee.** The first-plant Large/Gigantic bonus remains OPEN under C50; no hidden odds change is approved. D66 separately approves a minimal public lobby floor-drop/claim sequence using separate player-initiated handoffs; exact lifecycle details remain OPEN under C52. D67 moves Tree Index credit from delivery to successful planting by the same qualifying returner. | OWNER-APPROVED DESIGN DIRECTION 2026-12-27. This approves the onboarding sequence, social-visibility goal and owner/modeler asset scheduling for the seed-conversion machines and hauling stations described above. It does not authorize ChatGPT to create/place those assets, and it does not itself approve a floor-drop matching interface, first-plant size guarantee, new shop UI or new pet content. D66/D67 are separate later approvals recorded below. Map/modeler coordinates and assets, first-tree availability under concurrent joins, tutorial save/skip/resume behavior, exact reward timing, and server/client implementation contracts require follow-up specification and testing. |

| D66 | **Lobby Stump Floor-Drop (Reciprocal Exchange).** After a stump has been delivered into the safe lobby and automatically stored under S6, its owner may voluntarily drop that stored specimen as one public claimable stump object inside the lobby. Another eligible player may claim that same specimen into their inventory. Players can create a reciprocal item-for-item sequence by repeating separate one-stump drops and claims; the game does not pair offers, guarantee a return stump, reserve an object for a named recipient, or provide offer matching, escrow, listings, pricing or a market interface. This is a public floor-drop/claim interaction; players decide whether and how to reciprocate. It cannot bypass the biome-to-lobby extraction and auto-storage step. A lobby drop/claim is not a bat-hit theft, Notorious event, new delivery or theft-board credit, and it does not transfer Tree Index eligibility. | OWNER-APPROVED DESIGN 2026-12-27. The concept is approved. Exact drop zone, claim eligibility, intended-recipient handling, dropper reclaim, inventory-full behavior, expiry/cleanup, warning/confirmation UI and recovery remain OPEN under C52. The game does not match separate stump drops or guarantee a return stump. Do not implement until C52 is specified. |
| D67 | **Tree Index qualification requires the complete personal return-to-plant pipeline.** The same player must carry the specimen from a biome into the lobby, let S6 automatically store it, convert that same specimen into a seed and successfully plant it in their own plot. Tree Index species/mutation discovery and milestone progress occur only on server-confirmed planting, not on delivery or conversion alone. A stolen stump qualifies for the player who actually completes the biome-to-lobby carry, provided that same player later converts and plants it. Lobby floor-drop/claim does not transfer the original returner's Index qualification; a claimant may still plant the specimen for normal gameplay/income but receives no Index progress from it. Existing species/mutation counting, frozen denominator and milestone rewards from D46 remain unchanged. | OWNER-APPROVED DESIGN 2026-12-27. Supersedes D46 only as to the discovery trigger and clarifies specimen provenance; profile-field implementation, migration and test requirements remain unverified. |
| D68 | Owner-approved biome identity and tree-name revision. Current biome names: Woodland (formerly Mossroot Glade), Autumn Grove (formerly Emberleaf Woods), Sandstone Valley (formerly Sunscar Dunes), Crystal Peaks (formerly Glimmervault), Twilight Forest (formerly Moonwhisper Grove), and Heaven's Garden (formerly Seraph Haven). Ordinary Secret names: Woodland — **The Worldroot**; Autumn Grove — **OPEN**; Sandstone Valley — **The Sunken Sun**; Crystal Peaks — **The Shattered Crown**; Twilight Forest — **Evernight**; Heaven's Garden — **Icarus' Promise**. Colossal event names, in biome order: **The Mother Tree**, **The Crimson Harvest**, **The Living Oasis**, **The Crystal Heart**, **The Nightwing Bloom**, and **Tree of Life**. Common/Uncommon/Rare names remain as currently recorded; Legendary/Mythical species names remain OPEN. This is a naming/identity revision only: D64's 5% global UTC-hour schedule, conditional shares, per-hour probabilities, base/final multipliers, footprints, event anchors, rewards and unresolved HP/timeout rules remain unchanged. The biome names do not change map appearance, GLB/source assets, biome theme/atmosphere, totem placements, tree spawn regions/markers, combat boundaries, specimens or mechanics. Modelers own all visual asset creation and placement; no models, visuals, animations or VFX are created or implemented by this decision. The selected names are approved design labels, not proof of asset or runtime integration. | OWNER-APPROVED 2026-12-27. Supersedes prior selected Secret and Colossal labels only to the stated extent; Autumn Grove Secret and all unselected rarity names remain OPEN. |

These are design approvals, not implementation or test evidence.These are design approvals, not implementation or test evidence.