---
title: Phase 1 — Core Vertical Slice Implementation Plan
tags:
  - development
  - phase1
  - planning
created: 2026-12-17
updated: 2026-12-27
status: PARTIAL — selected backend services implemented in the isolated test place; physical map/assets, seed conversion, client layer, Play integration and Phase 1 acceptance remain open
---

# Phase 1 — Core Vertical Slice Implementation Plan

## 1. Authority and entry conditions

> [!important] Owner clarification checkpoint — 2026-12-27 (D60-D65)
> Current rules: Legendary stump lifetime is 30 seconds at every biome tier; each chopped logical spawn slot starts its fixed 15-second vacancy timer immediately and independently of the stump; at zero, one of six ordinary rarities is selected from the approved per-biome weighted table and a random valid owner/modeler-authored candidate marker is selected in that biome using actual model footprint and clearance. Colossal is one globally synchronized 5% roll at each UTC hour boundary; all servers derive the same variant and global event ID, then host separate local battle instances at the selected variant's fixed home-biome anchor in front of its gate. The six variants, conditional shares, actual per-hour chances and locked income factors are in Master Guide §5.13. Colossal HP/fight duration and timeout/next-hour cleanup remain OPEN. Do not enable spawning until the repaired map, candidate regions/density, tree templates/model bounds, six event anchors and safe clearances are supplied and validated.

> **D65 first-session and asset update:** the approved opening path requires supplied seed-conversion machines and hauling stations in the map/modeler asset schedule. One seed-conversion machine remains in front of each plot/base under D4; the corresponding hauling station is placed on the opposite side. The first player must complete axe equip → first-biome chop → stump pickup/carry → lobby auto-delivery → 3-second seed conversion → first planting. The first meaningful reward target is within 60 seconds; full-sequence timing remains unverified. D65 partially supersedes D36's earlier deferral of these asset categories only for this onboarding path. D38 still assigns asset creation and placement to the owner/modelers; no AI-created or AI-placed models are authorized.

**Phase 1 is authorized.** The owner explicitly directed implementation on 2026-12-18. Phase 0 is **Accepted for progression, not Fully accepted** under D31. Its remaining live-only checks stay open and must not be silently relabelled as passes.

**Owner's current asset batch:** the owner/modelers handle the repaired map's lobby, all six biome groups and exactly six plots, plus one seed-conversion machine in front of each plot/base and the corresponding hauling station on the opposite side as required by D65. Four shop building placements are approved under D53 (Axe, Egg, Speed Multiplier, Equipment); shop interfaces remain NOT APPROVED. D36's seed-machine/hauling-station deferral is superseded only for these D65 first-session requirements. Owner/modelers supply and place the physical assets under D38; engineering binds systems only after their structure and interfaces are inspected. Codex is the primary end-to-end engineering executor; ChatGPT independently reviews its work; Claude may provide an assigned second opinion. This plan records partial implementation; it does not claim the repaired map or these assets have been placed.

### Place targeting

- Production experience: `ChopATree`
- Production PlaceId: `99568640958553`
- Production UniverseId: `10781856284`
- Isolated Phase 0 test experience: `ChopATree_Phase0_Test`, PlaceId `122381743902063`, UniverseId `10787052135`

**Do not implement Phase 1 in the Phase 0 test place.** It is a baseplate-only test experience with Phase 0-specific owner/store guards. The production place was opened only as a local copy for read-only inspection; no production write or publish was made. Do not publish production or run live DataStore tests as part of this plan.

## 2. Phase 1 definition of done

Deliver one complete, playable vertical slice:

- One owned plot in the lobby.
- One functional biome: Woodland (Tier 1).
- Ordinary tree spawn and server-authoritative chopping.
- Tree fall, stump ownership, pickup, carry, bat contest, and delivery through the lobby gate.
- Stump conversion at the player's seed machine.
- Planting in the player's plot and server-authoritative per-second income.
- The D65 first-session path: server-confirmed starter axe equip, first-biome chop, stump pickup/carry and lobby auto-delivery, plot, 3-second seed conversion and first planting; first meaningful reward target within 60 seconds. Full sequence timing must be measured.
- The previously planned extended first-session content, including the scripted The Worldroot Secret tree and scripted rival encounter, remains a later sequence after the D65 opening path.
- A mobile-first HUD and controls that remain usable on PC and mobile.
- Greedmark behavior implemented to the approved rule set; no extra biomes or systems are pulled forward.

Phase 1 does not include the full six-biome gameplay rollout, paid-product/receipt integration, events beyond the scripted first-session Secret tree, Tree Index/Pet Index UI, pet gameplay, or Phase 2 competitive-hardening scope. The Egg Shop building placement is approved under D53, but its content, acquisition rules and interface remain OPEN/unapproved and are not part of this first playable slice.

## 3. System scope and ownership boundaries

| Workstream             | Required behavior                                                                                                  | Authority                                                                                                     |
| ---------------------- | ------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------- |
| World foundation       | Repaired-map lobby, all six biome groups, exactly six plot groups; one player assigned to each plot                | Server owns session plot assignment and ownership; physical boundaries must be verified from the imported map |
| S2 TreeService         | Each logical slot starts its fixed 15-second vacancy timer on server-confirmed tree destruction, independent of stump state. At zero, server selects one of six ordinary rarities from that biome's approved weighted table and randomly chooses a valid owner/modeler-authored candidate marker using actual model footprint/clearance. Colossal is a separate global 5% UTC-hour roll; all servers derive the same variant and global event ID, then host a local battle instance at its fixed home-biome gate-front anchor. Scheduler remains fail-closed until the repaired map, candidate regions/density, model templates/bounds, six event anchors, safe clearances and event timeout/next-hour cleanup are validated. Colossal HP/fight duration remain OPEN. | Server |
| S3 ChopService         | Validate axe/cooldown/range/alive state; server damage capped at remaining HP; 10% max-HP contributor threshold and highest eligible connected contributor/tie-break rules approved by D43; ordinary axe-tier gate D56 | Server |
| S4 StumpService        | Standing/Dropped/Held/Stored; one stump/player; validated carry. Stump timer pauses while carried and resets full on drop: Common–Rare 60s, Legendary all biome tiers 30s (D60), Mythical/Secret 20s, Colossal/event 20s. Separate tree-slot vacancy clock starts at chop (D62). | Server |
| S5 BatService          | Any valid visible player in biome areas; lobby/entrance strip safe; server line-of-sight, cooldown, range, zone and immunity validation | Server |
| S6 Delivery/Gate       | Server detects carrier entering lobby and automatically stores stump to inventory; no extra delivery prompt. D66 lobby floor-drop/claim is a later approved design concept, not part of this Phase 1 slice; do not implement until C52 lifecycle/UX requirements are specified. | Server |
| S7 SeedMachine         | Convert owned delivered stumps into seed/specimen inventory using approved rules                                   | Server                                                                                                        |
| S8 PlotService         | Plant only owned seeds inside owned plot; validate reach, ground and placement; uproot per approved rules          | Server                                                                                                        |
| S10 IncomeService      | Per-second income from planted trees; server time, caps and persistence-safe accrual                               | Server                                                                                                        |
| First-session Director | Guided 0–15 minute flow, scripted The Worldroot and rival; one scripted instance per player/session as specified  | Server owns state; client presents                                                                            |
| HUD/controllers        | Coins, income rate, carry state, objective, bat action, shop/upgrade prompts, leave; touch-first layout            | Client presentation/input                                                                                     |

Use existing Loader, Config, Net, Data, Analytics and Trove conventions. Inspect actual production-place modules and call sites before adding or changing any system. Do not create a parallel service architecture if an existing module already owns the responsibility.

## 4. Implementation sequence

### Gate 0 — Production-place preflight (no writes)

1. Open the exact production PlaceId and verify UniverseId and place name.
2. Record current published PlaceVersion, current edit state, unsaved changes and backup path.
3. Inspect Workspace hierarchy, ServerScriptService, ReplicatedStorage, StarterPlayer, StarterGui, ServerStorage and existing asset folders.
4. Inventory all scripts, remotes, packages, Config values, profile schema and boot order.
5. Locate the approved owner map/source assets and establish whether they are already present. Preserve source/parked collections.
6. Compare the actual place against Master Guide v1.4, current Decisions, Script Registry and asset records.
7. Produce a read-only gap report and rollback plan before implementation.

**Exit:** target identity confirmed; no unexplained source conflicts; backups and source ownership recorded; no production writes during preflight.

### Gate 1 — Small playable geometry slice

1. The owner/modelers create and place the new clean-Blender lobby (Map Brief v1.8, D71-D72), exactly six plot groups and all six biome groups. Four shop building placements are also owner-approved for owner/modeler scheduling; shop UI/interfaces remain unapproved. Preserve the original GLB unchanged as an archive. Codex/ChatGPT do not import, move, position or edit visual map assets.
2. Under D65, seed machines and hauling stations are now part of the owner/modeler asset schedule for the first-session path: one seed converter in front of each plot/base and a corresponding hauling station on the opposite side. The four shop building placements are approved, but their asset schedule is controlled by the owner/modelers. Do not create shop interfaces.
3. Keep parked temporary assets parked; the owner/modelers handle visual asset imports and replacements.
4. After the owner/modelers place the approved assets, Claude performs a read-only technical inspection of the hierarchy, required names, scale, plot spacing, lobby spawn, track entrance, collision, safe-zone boundary, pivots and walk routes. Any visual/model corrections go back to the owner/modelers.
5. Claude writes and tests gameplay code against the agreed asset names, attributes and interaction points; ChatGPT independently reviews the code and verification evidence. Measure phone performance in a comparable test; do not infer FPS from GLB triangle counts.

**Exit:** the owner/modelers have placed the lobby, exactly six plots and all six biome groups; technical compatibility and required model interfaces have been inspected; defects are documented for the owner/modelers; server/client code is bound and tested against the supplied structure; phone performance is measured. ChatGPT does not perform visual asset corrections or placement.

### Gate 2 — Extraction loop, server first

1. Implement tree spawn/despawn and deterministic test fixtures.
2. Implement swing request validation and damage contribution tracking.
3. Implement fall, ownership selection, stump spawn and state transitions.
4. Implement pickup and carry constraints; drop on hit, death, disconnect and out-of-bounds using the approved S4 lifecycle. **Disconnect specifically drops an undelivered carried stump into the world; it is never returned to saved inventory.** Preserve the first-durable-transition rule against lobby delivery.
5. Implement bat targeting against any valid visible player in a biome, line-of-sight checks, cooldown, lobby/entrance safety, per-player immunity and theft counting only when a stump is later picked up by another player.
6. Implement server-validated lobby delivery and conversion.

**Exit:** deterministic tests cover duplicate requests, invalid payloads, range/cone/line-of-sight and cooldown bypass, lobby/entrance rejection, valid non-carrier hits with no stump drop, victim immunity while not carrying, simultaneous bat hits, simultaneous pickup, disconnect, death, respawn, stump expiry/re-drop timer reset, out-of-bounds and duplicate stump prevention.

### Gate 3 — Planting and income

1. Implement seed inventory and conversion transaction.
2. Implement plot ownership and placement validation.
3. Implement plant, uproot and specimen identity rules.
4. Implement server-side income accrual, persistence-safe timestamps and caps.
5. Verify reconnect/rejoin and save failure behavior using isolated test data, not production player profiles.

**Exit:** no duplicate/lost stump or seed across tested transitions; income is server-derived and cannot be client-set; save/rejoin evidence is recorded.

### Gate 4 — First-session flow and UI

1. Implement the D65 first minute route in order: starter Axe highlighted → server-confirmed equip → available Woodland tree → chop → stump pickup/carry → automatic lobby storage → plot → 3-second seed conversion → first planting. Use one objective and one pointer at a time.
2. Measure when the first meaningful reward occurs and whether the entire sequence fits within 60 seconds on the repaired map and baseline phone; do not assume the target is achieved.
3. After first planting, introduce the hauling station as the first optional exploration destination; its modeler-supplied placement is opposite the seed-conversion machine. Introduce the four shops, Tree Index and Pet Index only through optional contextual tips; shop UI remains separately unapproved.
4. Add the 5–8 minute The Worldroot scripted Secret tree after the required D65 opening route.
5. Add the 8–12 minute scripted rival encounter that teaches bat/dodge without creating a general NPC combat framework.
6. Add the 12–15 minute Stone axe/training introduction only where supported by the approved Master Guide.
7. Implement touch-first HUD, responsive PC layout, safe-area handling, highlighted Axe equip state, a single guide pointer, clear carry/bat state and non-overlapping notifications.
8. Add analytics only through the existing wrapper; aggregate events, never per-second ticks.

**Exit:** first-time tester can complete the loop without verbal coaching; no HUD overlap or inaccessible touch targets on the baseline phone.

### Gate 5 — Validation and phase acceptance

- Unit/mock checks for state machines, ownership, economy mutations and malformed requests.
- Studio integration with one server/client and repeat join/leave/respawn cycles.
- Multiplayer tests with up to 6 concurrent players in one server for extraction contention and Greedmark fairness. Additional testers may rotate between sessions; the server capacity target remains six.
- Baseline phone target: Infinix Smart 9, minimum 30 FPS during representative gameplay.
- PC keyboard/mouse and mobile touch checks.
- Record exact place version, device, player count, test steps, output/log evidence and PASS/FAIL/PARTIAL/SKIP/UNVERIFIED.
- No test against production player profiles or destructive production DataStore keys.

**Phase 1 exit criteria:** the world foundation (lobby, six plots and six biome groups) is accepted first. Then the first playable extraction slice (one active plot and Woodland gameplay) must complete the chop-to-plant loop with Greedmark rules; playtest with up to six concurrent players; baseline phone maintains 30 FPS; no duplicated stumps in tests. If kill criteria fail, revise the loop rather than expanding scope.

## 5. Required design references

- Master Guide v1.4 is the sole current game-design authority. Older guide snapshots and the v0.3 PDF are not active workflow inputs.
- Systems S2–S8 and S10 define gameplay contracts.
- Sections 3–5 define lobby, track, economy and tuning constraints.
- Section 9 defines mobile/PC feel and first-session experience.
- Phase Tracker defines phase status; Decisions defines approved changes.
- Script Registry and Asset Index define existing ownership and asset state.

## 6. Security and engineering constraints

- Client sends intent only; server validates type, finite values, bounds, ownership, legal state, range and cooldown.
- Never accept client-supplied currency, damage, stump ownership, income or inventory totals.
- Every economy mutation records a reason and uses the existing persistence owner.
- Do not yield between a purchase check and its balance mutation.
- Use explicit state transitions and unique IDs to prevent duplication.
- Respect DataStore budgets; no save-per-tick or per-hit writes.
- Clean up connections, tasks and instances on player departure and respawn.
- Prefer strict Luau and typed public interfaces where compatible with existing code.
- Baseline-phone performance is a phase gate, not post-launch polish.

## 7. Risks and unresolved preflight questions

| Risk | Required treatment |
|---|---|
| Production place differs from isolated test place | Read-only inspection and source inventory before any write |
| Existing map/source assets are not integrated | Locate source, verify import/scale/collision, reversible sample |
| Current Main/Config are Phase 0 test-specific | Do not copy test-place guards or namespaces into production |
| Existing profile schema differs from Master Guide | Migration plan and compatibility review before Data writes |
| Concurrent stump state transitions | Server state machine plus contention tests |
| Mobile performance | Profile representative scenes on the baseline phone at every geometry/system gate |
| Unresolved tuning conflict | Do not inline-adjust; reconcile against Master Guide and Decisions |

## 8. Owner design revision alignment — 2026-12-21

> [!history] Historical snapshot, not the current numeric contract
> The bullets below preserve the plan's status as it was recorded on 2026-12-21. Later owner decisions D43, D46-D52, D58 and D60-D63 finalized or superseded multiple OPEN/DRAFT items in this dated list. Current spawn timing and odds are D63; chopping contribution is D43; Index rewards are D46; Colossal rewards are D48; mutation stacking is D49; axe/hauling values are D50-D51; rarity HP/income and size values are D58; stump timers are D60. Read Master Guide v1.4 and Decisions for current values. This historical list must not be used as a current implementation checklist.

This is a historical pre-D60/D92 draft list, not a current implementation checklist. The current design authority is Master Guide v1.5 and the latest Decisions. These recorded owner decisions affect Phase 1 planning but do not claim implementation:
- Six ordinary tree/pet rarities are approved; spawn odds and rarity-specific HP/income values remain OPEN.
- S3 contribution threshold and disconnect eligibility are DRAFT/OPEN. Do not implement reward qualification until exact threshold and ownership rules are approved.
- S4 current timers are 60 seconds for Common/Uncommon/Rare, 30 seconds for Legendary at every biome tier, and 20 seconds for Mythical/Secret and Colossal/event stumps (D60/D62). Timer stops while carried and restarts in full on every drop. Disconnect is a world drop under D96. Expiry removes the stump; its source tree does not respawn. This replaces the historical 20-second Valuable grouping and OPEN Legendary wording.
- S5 permits attacks against any visible valid player inside a biome, requires line of sight, and keeps lobby/entrance strip safe. Hit-victim and thief immunity rules follow v1.4.
- S6 automatically stores a carried stump when the carrier enters the lobby.
- Four shop building placements are approved; shop UI/interfaces are not. Totems are hidden biome purchases, not Equipment Shop stock.
- Tree Index counting and the frozen launch denominator/milestones remain approved under D46. D92 sets the current discovery trigger: the qualifying returner must convert, place and water the specimen until it enters Growing and begins income. The Index records species only; mutations are not Index discoveries. Floor-drop/claim does not transfer Index eligibility.
- Global leaderboards replace the previous ranking/challenge package: speed, stumps carried, stumps stolen, passive income. No server challenges for now.
- Colossal Tree Event design is final and separate from ordinary rarity; reward formula values still need rebalancing.
- Mutation income uses D94 additive stacking above ×1.00, preserving approved individual values and the ordinary ×40 cap. D95 requires server-side duplicate prevention, Pre-planted-only timing, durable persistence and the mutation HUD. D97 sets weather mutation pulse timing and chance.
- Axe prices are final coin-only. Integrated hauling/speed progression has six maximum levels and a fixed one-second cycle. The final six-level price/output table must be entered before implementation.
- Egg Shop and approved egg names are in scope for owner-led content production; egg contents and pet content remain OPEN. Do not invent entries.

These changes supersede conflicting v1.3-era plan text. The six-player server capacity target remains six; a test group may have more than six rotating participants, but no single server may exceed the target.

## 9. Read-only production-place preflight — 2026-12-17

**PASS — identity and inspection.** The connected Rustudio window opened the production experience as a **local copy**, not a live editing session:

- Place: `ChopAtree`
- PlaceId: `99568640958553`
- UniverseId: `10781856284`
- Loaded published version: **44**
- Local-copy state: Edit mode, 1,327 instances, `unsaved_changes=false`
- A separate local backup of the Phase 0 test place v50 was created before switching windows.

### Observed production-place structure

| Area | Observed state | Finding |
|---|---|---|
| Workspace | Camera, Terrain, one Part, one SpawnLocation | No lobby, plot, track or playable biome is currently assembled in Workspace |
| ServerScriptService | 24 entries including Server folder, Loader, Net, Data, Analytics, ReceiptService, Main, Phase0Tests and test modules | Foundation exists; no gameplay service modules are present |
| Main boot | Starts Net, Data, Analytics and ReceiptService in that order through Loader | Keep the existing service boot; do not replace it with test-place Main |
| ReplicatedStorage | Shared.Config and an empty Remotes folder | No client/server gameplay remotes currently exist |
| StarterPlayer | StarterPlayerScripts and StarterCharacterScripts are empty | No client controllers exist |
| StarterGui | Empty | No HUD exists |
| ServerStorage | `OriginStack_Parked` contains **1,119 MeshParts** | Asset source collection is parked; preserve it and inspect a reversible sample before moving/assembling anything |

### Parked Tier 1 and lobby source-asset inventory

- Name search found **184 Tier 1 MeshParts** and **51 `SRC_` MeshParts** in the parked collection.
- Candidate names include `T1_MossOak`, `T1_Dewbirch`, `T1_FernbarkOak`, `SRC_TreeA`, `SRC_TreeB`, `SRC_SeedMachine` and `SRC_HaulingStation`.
- One sampled Tier 1 MeshPart (`T1_MossOak_S_T1_Moss`) reports Size **41.15 × 26.25 × 42.65 studs**, Anchored=true and CanCollide=true. This scale needs comparison against the approved player/map scale before assembly.
- The same sample reports `rbxtemp://rustudio/import/1/gltf_2126.mesh` and `rbxtemp://rustudio/import/1/gltf_img_43.tex` for MeshId/TextureID. These are temporary Rustudio import references, **not verified Roblox asset IDs**. Do not assume these references will resolve in a published experience. Each selected source asset must be uploaded or otherwise resolved to a valid Roblox content ID and then re-opened/tested before use.

### Existing production configuration and compatibility risks

- Production Config still uses `PlayerData` and `Player_` for profiles. Do not copy the isolated test place's R3 namespace or owner/keepalive gates into production.
- Production Data schema is version 1 and contains the current profile fields, but it does not yet match all Master Guide v1.1 fields (for example, the guide specifies `treeIndex` and `petIndex`). Any future schema work needs a migration and compatibility plan.
- Production ReceiptService is the older bounded-history implementation using `purchases` with a 200-ID cap. The new per-PurchaseId ledger from Phase 0 Batch C/D is not installed in this production copy and must not be assumed to be deployed.
- Product IDs in production Config remain placeholders (0); no paid product rollout is ready.
- No Phase 1 gameplay scripts, remotes, client UI, or map assembly were found in the inspected locations.

**Preflight verdict: PASS for read-only inventory; asset readiness is PARTIAL.** The major next dependency is asset validation: select one approved Tier 1 tree and the lobby, hauling station, seed machine, and plot components; correct scale against player dimensions; replace temporary `rbxtemp://` references with verified Roblox asset IDs; then test a reversible sample. Do not mass-move the 1,119 MeshParts.

No live production server, production DataStore, profile record, purchase, receipt, Robux transaction or publish was accessed.

## 10. Current status

- Plan: prepared for owner review.
- Production-place read-only inspection: PASS; production local copy v44 inspected, no writes.
- Gameplay implementation: NOT STARTED.
- Studio integration tests: NOT STARTED.
- Multiplayer playtest: NOT STARTED.
- Phase 1 acceptance: NOT STARTED.

Production place was opened only as a local copy for read-only inspection; it was not modified or published. No live DataStore, purchase, receipt or Robux operation was performed.


### 2026-12-17 — isolated Phase 1 candidate update (P1-A4 + P1-A5)

A separate local candidate derived from a local copy of main PlaceVersion 44 now includes the approved P1-A4 Net rate-strike policy and a ProfileStore v1→v2 migration. This does not alter the production-place inventory above: main v44 remains version 1 and unchanged.

The candidate's migration creates missing `treeIndex` and `petIndex`, preserves legacy `encyclopedia` data unchanged, validates before mutation, and runs before `Reconcile()`. The exact legacy record shape is unknown, so semantic conversion is deferred. Full Phase 0 suite 170/0/11, P1-A4 suite 18/18, compile 23/23, and client/server transport checks passed. All persistence tests used the mock store; no production DataStore or real profile was accessed. Map/asset and gameplay gates remain open.


### 2026-12-18 — Foundation audit and candidate corrections

Master Guide **v1.3** is the current design authority. The older v1.1/v1.2 references in historical notes do not supersede it.

A read-only/focused audit of the current local candidate was followed by small candidate-only fixes:
- Analytics Config now matches the exact 19 custom event names in v1.3 §7.6; wrapper defaults omitted custom-event value to 1 and refuses non-finite values.
- ReceiptService validates receipt shape and required fields before lookup/grant; four malformed-input MOCK regressions were added.
- Latest one-player Studio regression: **198 PASS / 0 FAIL / 11 LIVE-ONLY SKIP**; separate PlotService suite **8 PASS / 0 FAIL / 0 SKIP**, including actual `Players.MaxPlayers` check; all 24 server scripts/test modules compile, Config separately compiles.
- Final local file copy: `ChopATree_Phase1_FoundationAudit_SixPlayerVerified_Candidate_20261218.rbxl` (236,950 bytes; 1,333 instances), reopened and saved cleanly in Edit mode with test runner disabled. Not connected to a Roblox place, cloud-saved or published.

**Foundation audit remains PARTIAL.** The v1.3 profile schema lists `luckBoost`, but its exact persisted shape is not fully defined in the guide and the current template omits it. The local candidate's actual `Players.MaxPlayers` property is now 6 and is verified against the Config target by a Studio test; no six-client or published-server test has been performed. Workspace does not contain the approved lobby/plot/biome visuals; physical binding, gameplay, six-player/multiplayer testing, mobile performance, Creator Hub analytics and real receipt/DataStore acceptance remain open. The 11 skipped tests remain LIVE-ONLY SKIP, not passes.

Receipt durability is a Phase 3 gate: same-process mocks do not establish cross-server receipt idempotency, and the current purchase history is capped at 200 IDs. Verify the design against Roblox's documented receipt callback behavior before enabling paid products.

Full evidence: [[02 Phase 1 - Core Vertical Slice/04 Reports/Phase 1 Foundation Audit and Corrections 2026-12-18]]. This does not complete Phase 0's remaining live criteria or Phase 1 acceptance.


## 11. Owner-authorized isolated service implementation exception — 2026-12-27

The original restriction in §1 against implementing Phase 1 in the Phase 0 test experience was superseded **only for the specific backend service sequence explicitly ordered by the owner on 2026-12-27**. The owner directed this bounded work in ChopATree_Phase0_Test (PlaceId 122381743902063, UniverseId 10787052135): PlotService; TreeService + ChopService; CarryService + BatService; then PlantingService + IncomeService. The place was saved as PlaceVersion 75, not published.

Evidence is in [[04 Reports/Phase 1 Gameplay Services Implementation Evidence 2026-12-27]]. The bounded implementation recorded 16/16 affected modules compiled and 76/76 fresh Edit-mode harness assertions passed. No actual Play test or physical-asset integration test was performed.

This is a **specific test-place engineering exception**, not general permission to use the Phase 0 test place as the production Phase 1 target. It does not waive production preflight, source/dependency inspection, owner/modeler asset ownership, DataStore isolation, owner-operated Play testing, or the prohibition on publishing without approval. The service batch also does not complete the Phase 1 definition of done: Seed Machine conversion, supplied plot/tree/stump assets and zones, first-session flow, client HUD/controls, real save/rejoin, multiplayer, phone performance and phase acceptance remain open.

**Current repository status after PR #94 (2026-12-27):** the D60-D68 specification synchronization and D68 naming updates have been merged into `main` at merge commit `4a4daa2a293050abe5b46837bbeb25d1d9b12bd3`. The prior instruction to perform specification synchronization before further implementation is complete; it is no longer pending. This does **not** complete Phase 1 acceptance or authorize additional place/code work by itself. Remaining dependencies include a reproducible v75 source export/fingerprint, owner/modeler delivery and inspection of the approved map/plot/tree/stump/seed-machine/hauling assets and interfaces, outstanding owner-approved interaction/spawn inputs, and owner-operated Play/integration/persistence/mobile testing. See the current Script Registry, service evidence and [[04 Reports/Specification Synchronization Closeout 2026-12-27]]. Historical plan text above remains historical where dated; do not treat it as a current source export or live acceptance record.

## 12. D68 — Owner-approved biome and tree naming revision (2026-12-27)

The public-facing biome labels now follow the D68 order: Woodland, Autumn Grove, Sandstone Valley, Crystal Peaks, Twilight Forest and Heaven's Garden. The first-biome scripted Secret content name is **The Worldroot**. The other selected ordinary Secret names are **The Sunken Sun**, **The Shattered Crown**, **Evernight** and **Icarus' Promise**; Autumn Grove's ordinary Secret name remains OPEN. The Colossal roster is **The Mother Tree**, **The Crimson Harvest**, **The Living Oasis**, **The Crystal Heart**, **The Nightwing Bloom** and **Tree of Life** in biome order. This revision changes names only; all D64 event math and gameplay rules remain unchanged. It does not create or place assets, change the repaired map/GLB, biome appearance, totems, markers, event anchors or runtime code. The active modeler-facing names are in the Master Guide, Field 02, Field 03 and Content Registry.
