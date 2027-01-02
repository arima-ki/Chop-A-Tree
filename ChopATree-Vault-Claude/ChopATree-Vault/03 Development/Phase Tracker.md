> [!important] 2027-01-02 — Rustudio Version 90 Watering timestamp hardening
> **Saved place:** `ChopATree_Phase0_Test`, PlaceId `122381743902063`, UniverseId `10787052135`, PlaceVersion **90**, Edit mode, `unsaved_changes=false`. This is the isolated development place; it is not published.
>
> **Changed:** `ServerScriptService.Server.WateringService` and `ServerScriptService.Server.Tests.WateringServiceTests`. The Growing transition now obtains the server timestamp under `pcall`, validates a finite non-negative whole Unix timestamp before mutating the specimen or crediting income, releases the per-specimen busy lock on invalid clock results, and validates an already-pending Growing timestamp before retrying its save. Added regression checks for a throwing clock, infinity, fractional Unix time and successful recovery on the next valid timestamp.
>
> **Verified:** both changed modules compile through Rustudio's Luau bytecode compiler. Targeted Version 90 Edit-mode harness: **58 MOCK PASS / 0 FAIL / 5 SKIP** across BranchLuck, Income, Mutation, Planting, PlantingRecovery, BranchConverter and Watering. The 5 skips are service/Remote boot checks (2) and geometry-backed Planting checks (3). Watering's newly added timestamp regressions all pass. Module clone-require checks pass. The warning that Planting remains fail-closed because `Planting.PlantReachStuds` is intentionally absent is expected, not a test failure.
>
> **Not verified:** no Play session, client/server transport, physical plot geometry, real DataStore persistence, real rejoin/session contention, cross-server recovery, six-player integration, mobile performance or LIVE test was run. Rustudio File Sync is OFF and no canonical source project is attached. The GitHub follow-up is an incremental snapshot of the two changed modules only; use the Version 89 snapshot for unchanged prior files. This is not a full place export or bidirectional source sync.
>
> **Still blocked by project inputs:** no supplied Watering Pot Tool/asset or Tool adapter; no Shovel service/confirmation controller; no Weather/Pet/Event provider services; no mutation HUD/client controller; no client scripts or StarterGui; no approved physical plots, tree/stump/Branch/Converter assets, map or spawn markers in this place. The existing Phase 1 world foundation and owner-run integration acceptance gates remain open. Do not mark these tasks complete based on the Version 90 mock suite.
>
> **Safety boundary:** no production profile, DataStore key, player data, live place, purchase, product, Robux, visual asset, publication or live setting was touched.
>
> **GitHub:** Version 90 incremental snapshot and this checkpoint are on `runtime/version-90-watering-timestamp-hardening-2027-01-02`; PR number is assigned after creation.

---

> [!important] 2026-12-31 — D80 economy / Field Directory synchronization (documentation only)
> **Changed:** Master Guide v1.5 and the detailed Field Directory pages were synchronized to D80's 10× tier-income ladder, cross-biome top-of-range rule, D80 axe/plot-expansion/totem prices, and unchanged Speed Upgrade prices. The Field 05 C59 OPEN sentence was marked superseded because C59 is approved. The 00 Field Directory authority/index was updated. Economy.md was aligned; Economy Values was clearly marked as a pre-D80 historical calculation record.
> **Price boundary:** D75 egg bands, D52 coin-pack examples and the D77 pet-equip proposal prices are retained as historical values only. Their post-D80 recalculations are still OPEN. No replacement values were invented.
> **Branch:** `docs/d80-economy-and-field-authority-sync-2026-12-31`. PR #122 merged into main at `ead25ac8887d3fe8cdc08a4fb166498347a8d614` on 2026-12-31. The branch is based on main and does not update main or the Version 80 baseline branch.
> **Verified:** 21 documentation files changed on this branch. GitHub read-back confirmed the current Master Guide, affected Field Directory pages, Decisions, Phase Tracker, Dev Log and Economy Values. `main` remains at `2761115c7c7bd879c92d9dcf76ff9ff18c41446c`; the Version 80 baseline remains at `aa2e0020469e1782fb6c9c6aac19bdd66cc1b2db`. PR #122 was merged into main at `ead25ac8887d3fe8cdc08a4fb166498347a8d614`; the main SHA shown below is the historical pre-merge checkpoint. D80's historical `economy_model.py` report (68 unit tests) is source-recorded evidence, not a new test in this documentation task.
> **Not verified:** post-D80 economy model recalculation/independent review; current in-game Config alignment; gameplay, persistence, purchases, mobile performance or LIVE behavior.
> **Boundary:** no Rustudio operation, Luau/Config edit, DataStore/profile change, player-data operation, asset change, publication or live setting change.
> **Next:** post-D80 economy-model recalculation and independent review remain a separate task; PR #122 is already merged.
>
> ---

> [!important] 2026-12-31 — D80 documentation corrections and Version 80 source baseline
> **Official identity:** Steal a Stump. **Plantable item:** Branch / Pre-planted Branch / Branch Luck / Branch Converter. D79 changes player-facing identity only; D77/C58-C60 gameplay rules remain unchanged.
> **Version 80 source baseline:** archived as 40 Luau source files plus manifest on GitHub branch `baseline/rustudio-version-80-2026-12-31`, commit `aa2e0020469e1782fb6c9c6aac19bdd66cc1b2db`. The matching full place export was saved to the owner's Android Downloads. This secures source recovery; it does not update the Version 80 runtime or implement Branch identity. Runtime migration still requires physical profile-shape inspection and isolated versioned migration tests.
> **D80-D84 documentation:** the 10× biome-tier income rule and dependent axe/expansion/totem prices are synchronized on this separate docs branch. D80 leaves Speed Upgrade prices unchanged. D81's paid Luck ×2 now doubles natural Branch Luck before the external-source comparison; weather and pet size-luck remain competing external inputs. D84 supersedes D80's earlier fixed-Gigantic Tree of Life comparison with the current rolled-size/Colossal-mutation comparison. D75 egg price bands, D52 coin-pack examples and the proposed D77 pet-equip prices are historical pending recalculation; no replacement prices are guessed.
> No Rustudio place, Config, code, DataStore, profile data, live setting, asset or published experience is changed by this documentation work.

> [!important] 2026-12-29 — D77 amended: C58-C60 owner-approved (documentation / implementation-ready)
> **Owner approval:** C58, C59 and C60 are now officially approved under D77. These are specifications ready to implement, not evidence of implemented code.
>
> **C58 — Tree-size reveal (display labels superseded by D83):** server commits one size result when WaterSeed is accepted. Presentation: 2.0-second pour → 2.4-second decelerating silhouette reel cycling the four size silhouettes → stop on the saved result/display label → Growing and passive income begin → 1.2-second full-tree reveal. Current labels/grants: Small has no label (×1 income); Medium is **BIG!** (×1.5); Large is **HUGE!** (×2.5); Gigantic is **GIGANTIC!** (×5). Labels/timings are presentation only; no second roll. Reduced-motion/static fallbacks preserve the same result. Owner/modelers supply assets.
>
> **C59 — Shovel removal:** a Pre-planted Branch or Growing tree can be shovel-removed permanently with no Branch, stump, coins, refund, rollback or restoration. Plot capacity is freed; Tree Index history remains. Watering is locked. WaterSeed and shovel races resolve by first durable transition.
>
> **C60 — Persistence/recovery:** per specimen save OnlineSeconds, actual OfflineSecondsCredited (max 28,800), LastCheckpointAtUnix; during Watering save AcceptedAtUnix, LockedLuckValue, LockedLuckSource and one RolledSize; save GrowingStartedAtUnix. Connected time counts while profile is Ready/session-locked; online idle counts; each seed accrues independently. Clean leave flushes online time. Rejoin credits time since the last successful checkpoint as offline, within remaining cap. Unknown crash gap is conservatively offline. Use existing single session-locked writer, staggered dirty-gated autosave, existing save-soon, leave release and parallel BindToClose. No per-second writes/new DataStore/client clocks. Watering result/mutation lock and shovel removal must be durably saved before acknowledgement; retries reuse the same transition/result and never reroll/resurrect destruction. Physical schema mapping requires inspection before code; additive migration only if required.
>
> **Changed:** Master Guide S8/§5.6/§7.2; Field 05; Data and Remotes; Systems; Decisions D77; Conflicts C58-C60; UX/analytics; animation production standard; Modeler Handoff; Reference Study; Script Registry; this tracker and Dev Log; added the detailed C58-C60 implementation contract report.
>
> **Verified:** branch files were re-fetched after updates. **Not verified:** no Rustudio Explorer/source inspection, Luau/Config changes, physical schema migration, inventory Pot, remote, roll, animation asset, autosave, crash recovery, shovel handler or Studio/runtime test. No production data, Roblox place, live config or publication touched.
>
> **Remaining OPEN:** C61 Colossal mutation-income mapping/payout simulation. C58 mobile timing and assets are implementation acceptance checks; C60 physical schema match and isolated persistence tests remain prerequisites to code completion.
>
> ---
>

> [!important] 2026-12-28 — D75 ordinary Egg Shop and pet design approval (documentation only)
> **Design status: CONTENT APPROVED; D80 PRICE OVERRIDE.** D75 still approves six ordinary Egg Shop categories, independent per-player hourly stock chances, all 30 pet species/rarities, hatch distributions, passive effects, bonus-trait odds and two-passive calculations. D80 supersedes the six D75 numerical price bands because the biome income ratio changed from 125× to 10×. The historical bands are not current purchase prices. Master Guide v1.5, Field 13, Field 09 and Economy mark them pending recalculation.
> **Currency:** existing Coins only; no additional currency. Because Coin Developer Products can supply Coins spent on eggs, ordinary egg hatching is a Paid Random Item. Stock/hatch odds disclosure and PolicyService eligibility checks are mandatory before implementation.
> **Still open:** re-derive the six egg-price bands under D80 and choose one fixed price per egg; bonus-trait selection weights among Quickened, Focused, Resonant and Lasting (the approved source does not assign weights); equipped-pet capacity; inventory capacity/overflow; duplicate handling; hatch presentation/duration; mutation-passive target-state and Tree Index event; owner/modeler assets; Egg Shop UI approval.
> **Historical D75 checkpoint (2026-12-28):** no Watering Pot system or new seed-growth trigger had been added at the time of D75. This statement was superseded by owner decision D77 on 2026-12-29; C58-C60 are now owner-approved in the newer checkpoint above. Bloodmoon Egg remains separate under D74.
> **Implementation/verification:** documentation only. No Rustudio code, Config, profile schema, DataStore, UI, assets, save, compile, MOCK/STUDIO/INTEGRATION/LIVE test, place version, publication, live configuration or player data changed.

---

> [!important] 2026-12-28 — D71 map-source reset (current authority)
> The owner rejected both previous map GLBs and approved a completely new map from a clean Blender scene under Modeler Handoff v1.7. Both GLB binaries have been removed from the current repository tree. D71 supersedes D37 and every GLB-first instruction below. Older GLB audits and integration reports remain historical evidence only; do not use their geometry, coordinates, node names, anchors or measurements.
>
> **Repository status:** D71 documentation and removal of the two GLB binaries merged through PR [#99](https://github.com/arima-ki/Chop-A-Tree/pull/99) on 2026-12-28 at merge commit `2827a9473d831a83d0acbbf4417f550d8106ef90`.
>
> **Current map status:** no new Blender blockout or export has been delivered or approved. The next map milestone is a neutral blockout, measured area report and required views for owner approval. Detailed modelling waits for that approval. The current base-map delivery excludes shop buildings, seed machines and hauling stations; their D53/D65 asset decisions remain separate and are not cancelled.
>
> **Six-plot layout:** exactly Plot_01–Plot_06; two equal banks of three; shared horizontal aisle aligned with the biome route; 8 starting tree capacity plus eight +4 expansions to 40 per plot; free placement; full 40-tree envelopes and separation gaps reserved.
>
> ---
>
> [!important] 2026-12-28 — D70 plot expansion price calculation (HISTORICAL; superseded by D80)
> **Historical D70 calculation:** eight pre-D80 prices — **240K, 240K, 90M, 110M, 23B, 4.1T, 700T, 790T** — for the D69 capacity states 8→12→16→20→24→28→32→36→40. This schedule used the old 125× tier-income model. D80 supersedes all eight prices with 19K, 19K, 580K, 720K, 12M, 170M, 2.3B and 2.6B. The former D70 affordability/payback outputs are historical only; the D80 price schedule is the current design value.
>
> **Changed:** synchronized Master Guide §5.4, Field 05, Field 09, Decisions (D70 candidate), Economy Values, Economy Engineering Foundation and historical Simulation Results. Added `Config.Planting.ExpansionPrices` as data-only values in the isolated Edit DataModel. Updated `economy_model.py` / tests to derive the schedule and simulate expansion progress after Amber. Purchase handling remains deferred.
>
> **Verified:** Rustudio Config compile PASS; independent Edit DataModel calculation matched all 8 prices, all capacity/stage/affordability/payback rows and total **1,494,123,200,480,000**. Python 3.12 compile PASS; economy integrity checks 62/62 PASS; repository non-combat unit tests 68/68 PASS (Actions run #20). The separate 200-seed progression report subsequently completed successfully in GitHub Actions run #37.
>
> **Not verified:** post-D80 progression model, live player progression, actual rarity/size distribution and six-player/mobile performance. The 200-seed Python report is pre-D80 historical evidence. The D70 price schedule was later superseded by D80. Rustudio later confirmed PlaceVersion **80** in Edit mode with unsaved_changes=false after the earlier Config edit. Save is verified; not published.
>
> **Boundary:** no purchase process, coin deduction, remotes, UI, timers, Robux skips, Play test, LIVE test or publish.
>
> See [[02 Phase 1 - Core Vertical Slice/04 Reports/D70 Plot Expansion Pricing Calculation 2026-12-28]] and [[02 Phase 1 - Core Vertical Slice/05 Source Snapshots/D70 Plot Expansion Pricing 2026-12-28/README]].
>
> **Repository status:** D70 documentation and calculation changes merged through PR [#97](https://github.com/arima-ki/Chop-A-Tree/pull/97) on 2026-12-27 at merge commit `edaf982d159587d3ca49221a77657bbbbee29df9`.
>
> ---
>
> [!important] 2026-12-28 — D69 plot capacity implementation (isolated test place v79)
> **Owner approval:** D69 replaces the previous 4-to-24 progression with 8 starting planted trees, 8 upgrades of +4, and 40 maximum per plot. Free-placement planting remains on clear valid ground within the owned plot; fixed planting pads are not used. Six plots and the six-player target remain unchanged.
>
> **Changed:** Config, PlantingService and PlantingServiceTests in the isolated `ChopATree_Phase0_Test` place. Capacity uses the nine states 8/12/16/20/24/28/32/36/40. Legacy stored expansion levels 9–10 remain schema-valid and resolve to the new 40-tree cap. PlantingService now checks the full rotated tree footprint against plot bounds. Exact D69 source delta is archived under [[02 Phase 1 - Core Vertical Slice/05 Source Snapshots/D69 Plot Capacity 2026-12-28/README]]. D70 adds the calculated eight-price schedule as Config reference data only; no purchase path is connected.
>
> **Saved:** PlaceVersion **79**, Edit mode, unsaved_changes=false at checkpoint; save only, not published. No production place, real profile, DataStore key, purchase, product, Robux, map/model asset or UI was changed.
>
> **Verification:** Config, PlantingService, PlantingServiceTests and unchanged ProfileSchema compile **4/4 PASS**. Edit DataModel capacity progression and legacy compatibility PASS. PlantingServiceTests **12 PASS / 0 FAIL**. The calculation model/test now use D69 capacity and D70 prices, stage-specific affordability and a Common Small expansion simulation. Rustudio Config compilation and the independent eight-price formula check PASS. Python 3.12 compile PASS; 62 integrity checks and 68 repository unit tests PASS on the D70 candidate branch. The 200-seed expansion progression report subsequently completed successfully in GitHub Actions run #37. No Play session was started.
>
> **Still OPEN / not verified:** purchase transaction/coin deduction/remotes/UI (intentionally deferred); PlantReachStuds (so real PlantSeed remains fail-closed); actual plot Models/bounds, planted-tree templates, physical plot expansion geometry, client controls/preview, six-player contention, mobile performance, real save/rejoin and LIVE behavior. D70 prices are calculated candidates pending owner review and later balance calibration; the old 3,000,000 × 1.9^n curve is superseded and must not be reused.
>
> **Repository boundary:** all documentation, source-delta exports and economy-model changes are on `chatgpt/plot-capacity-8-to-40-2026-12-28`; PR [#96](https://github.com/arima-ki/Chop-A-Tree/pull/96) merged into main on 2026-12-27 at merge commit `d130a51e0a4ba8f83d6eda3c01952efbe6db0df4`. No publish performed. See [[02 Phase 1 - Core Vertical Slice/04 Reports/D69 Plot Capacity Implementation Evidence 2026-12-28]].
>
> ---
>
> [!important] 2026-12-27 — Post-PR #94 repository audit and modeler handoff review
> **Merge verified:** D68 and the specification synchronization are on `main` through [PR #94](https://github.com/arima-ki/Chop-A-Tree/pull/94), merge commit `4a4daa2a293050abe5b46837bbeb25d1d9b12bd3`. Older entries below that say `main` was unchanged/unmerged are historical checkpoints.
>
> **Documentation changes proposed separately:** update the modeler asset schedule to reflect D53/D65; correct the map-reference manifest filenames; provide a root repository entry point and a modeler handoff index. This checkpoint is on `docs/repo-audit-modeler-handoff-2026-12-27` pending its own PR review/merge.
>
> **Confirmed gaps:** no matching v75 source export for the seven new Luau services/current Config/Main is in GitHub; the structural GLB audit is not Roblox import/performance acceptance; the anchor manifest lists 21 Tier 1 markers only and no verified six-biome spawn-anchor inventory or six Colossal anchors; tree-growth slice interface details remain unspecified; multiple visual-reference folders contain no actual images; and the public repo includes an external LihFolk mirror whose license restricts redistribution without written permission.
>
> **Verification:** repository and documentation review only. No Rustudio source was re-read; no Play/import/compile/persistence/mobile test was run; no Roblox place or asset was modified or published. See [[Design/Modeler Handoff/README]] for the asset and reference inventory.


> [!important] 2026-12-27 — D66 lobby stump floor-drop and D67 Tree Index qualification recorded
> **D66 Lobby Stump Floor-Drop (Reciprocal Exchange):** after S6 automatically stores a stump carried from a biome into the lobby, the owner may voluntarily place that stored stump on the lobby floor as one public claimable object. Another eligible lobby player may claim that same specimen into inventory. Players may repeat separate one-stump drops and claims to reciprocate; the game does not match offers or guarantee a return stump. The handoff is not a theft, Notorious event or new stump delivery. Exact drop zone, reclaim/claim permissions, inventory-full behavior, lifetime/cleanup and mobile confirmation remain OPEN under C52.
>
> **D67 Tree Index rule:** species/mutation progress is awarded only after the same player carries a stump into the lobby, converts that specimen into a seed and successfully plants it in their own plot. Delivery or conversion alone does not count. Floor-drop/claim transfers possession but never transfers the original returner's Tree Index eligibility.
>
> **Cross-file synchronization:** Master Guide, Decisions, Conflicts, Systems, Economy, Content Registry, Tree Index UI specification, Data and Remotes, Fields 03/04/05/11/15, Field Directory index, Phase 1 plan and Dev Log now record D66/D67. C49 is resolved by the approved floor-drop concept; C52 retains the operational details that must be specified before implementation.
>
> **Verification:** documentation-only. No Rustudio source, Config, DataStore, player profile, asset, purchase, live setting or published place changed. No compile, Play, integration or persistence test was run. Floor-drop code and D67 profile-field support remain unimplemented/unverified.
>
> **Repository boundary:** saved on `chatgpt/phase1-services-2026-12-27`; main unchanged and no PR/merge created.



> [!important] 2026-12-27 — D64 global Colossal and randomized biome spawn revision recorded
> **Globally synchronized Colossal schedule:** One shared 5% chance is derived at each exact UTC hour boundary. Every live server uses the same UTC hour key and deterministic server-only selection, so the success/failure, chosen biome-native variant and global event ID match across servers. Each server hosts its own local battle instance; there is no cross-server shared health pool. A player reward claim must be idempotent against the global event ID when switching servers.
>
> **Six event variants:** Natureroot Symph (Mossroot), Emberheart Sovereign (Emberleaf), Cactussile Comb (Sunscar), Prismcore Colossus (Glimmervault), Moonveil Elder (Moonwhisper), and Tree of Life (Seraph Haven). Conditional shares are 40/25/15/10/7/3%; actual per-hour chances are 2.00/1.25/0.75/0.50/0.35/0.15%. Tree of Life is reserved for the rarest/highest-income Seraph Haven Colossal; ordinary Seraph Haven Secret species name is OPEN.
>
> **Placement:** each Colossal uses a fixed anchor at the far end of its home biome, in front of its gate. Target model footprints are 30–40% of usable biome area. Ordinary tree slots keep the 15-second vacancy timer and the D63 six-rarity probability table, but the server selects a random valid owner/modeler-authored candidate marker throughout the biome using actual model footprint and clearance. Mythical model target footprint is approximately 5–20% of usable biome area. These are targets; map fit is UNVERIFIED.
>
> **Economy:** D64 defines six Colossal base-income multipliers ×3.00 through ×4.25 and final locked specimen factors ×37.5 through size roll (D77). The ordinary-tree ×40 cap is unchanged. Tree of Life's theoretical passive income is approximately 1.621 trillion coins/second at the current Seraph Haven base rate; this is a material balance/inflation risk for later simulation. Colossal HP/fight duration remain OPEN; the previous provisional axe-based proposal was not adopted.
>
> **Still OPEN / gated:** actual map candidate-marker regions/density, six gate-front event anchors, supplied model bounds and collision/clearance, mobile fit, Colossal timeout/abandonment and next-hour cleanup, Colossal HP/fight duration, plus the Seraph Haven ordinary Secret species name. No AI-created models or map markers.
>
> **Verification:** documentation only. No Rustudio source reread, Luau/Config change, compile, Play, integration test, DataStore/profile operation, asset placement, save or publish. Both actual schedulers remain fail-closed pending the listed map/modeler/event lifecycle contracts.
>
> **Repository boundary:** all documentation changes remain on `chatgpt/phase1-services-2026-12-27`; main is not changed. No PR or merge was created.

> [!history] Earlier 2026-12-27 checkpoint — D63 before D64
> Its initial per-server Seraph-only Colossal schedule and open global-scope interpretation were superseded by D64 above.
>
> [!important] 2026-12-27 — D63 tree spawn and Colossal event calculation recorded
> **Design decision:** every chopped tree slot starts an independent fixed 15-second vacancy timer immediately on server-confirmed destruction, whether or not its old stump has been picked up or delivered. After 15 seconds, one server-owned weighted roll selects exactly one ordinary tier (Common, Uncommon, Rare, Legendary, Mythical or Secret) from that biome's six-outcome table.
>
> **Numbers:** Master Guide v1.4 §5.6 and Field 03 now contain six per-biome probability rows, the normalized rarity-step formula, 100,000-ticket implementation scheme, and p90/p99 roll-count examples. Each row totals 100%; all six tiers are non-zero in all biomes. The prior D58 odds are reused only as Tier 1 calibration weights. The 3% rarity-step increase across biome tiers is a calculated starting balance, not competitor-reported odds or telemetry-validated final balance.
>
> **Colossal:** excluded from ordinary tree-slot rolls. Initial schedule is a 5% check per completed 60 minutes of server uptime, Seraph Haven only, with at most one active event per server. Server-local versus globally synchronized event scope is an explicit pre-implementation clarification.
>
> **Still OPEN / gated:** safe physical separation of the lingering stump from the replacement tree; approved spawn markers and tree templates; dedicated Seraph Haven event marker; Legendary/Mythical species names; the possible Tree of Life naming collision between Seraph Haven's Secret species and the Colossal hero; confirmation of server-local versus globally synchronized hourly Colossal checks; and a timeout/abandonment cleanup rule for unfinished events. Scheduler remains fail-closed until the actual map and modeler-supplied assets/interfaces are inspected and event lifecycle rules are settled. No code was changed or enabled in this documentation pass.
>
> **Verification:** documentation and arithmetic only. The probability table was recalculated independently and all 6 rows sum to 100.000%; integer tickets sum to 100,000 per row. No Rustudio source reread, compilation, Play, integration or LIVE test was performed. Existing v75 evidence remains separate.
>
> **Repository boundary:** work remains on `chatgpt/phase1-services-2026-12-27`; no PR, merge, main update, publish, production change or player-data operation was performed.

---
title: Phase Tracker
tags:
  - development
  - phases
  - status
created: 2026-12-12
updated: 2026-12-28
---


# Phase Tracker

> [!history] HISTORICAL — Earlier 2026-12-27 checkpoint D60-D62 before D63
> This checkpoint preserves the status recorded before D63. Its open numeric values and seven-outcome pool wording are obsolete; D63 finalized the 15-second delay and six ordinary rarities, and D64 separated Colossal into the globally synchronized event.
>
> [!important] 2026-12-27 — D60-D62 and specification synchronization recorded
> **Historical owner approvals recorded:** D60 Legendary stump lifetime is 30 seconds at every biome tier. D61 the single Colossal specimen drops approximately 1–2 meters in front of the highest-damage eligible connected contributor and remains contestable; it is not auto-granted. D62 began the independent tree-slot vacancy clock. The earlier seven-outcome/Colossal wording below is superseded by D63's six ordinary outcomes and D64's separate global Colossal event.
>
> **Specification propagation completed in the current review branch:** Master Guide v1.4, Decisions, Conflicts and Superseded, Field Directory (00, 02, 03, 04, 07), Systems, Content Registry, Economy, Data and Remotes, Phase 1 plan, Economy Foundation, Economy Values and historical simulation/handoff notes, Working Agreement, Operating Rules, AI Start Here and AI Agent Task Protocol were reconciled. Stale OPEN/DRAFT statuses that conflicted with D43/D45-D58 were corrected where appropriate. Historical reports remain historical.
>
> **Still OPEN:** six per-biome vacancy delays and seven probability values per biome; each row must total 100%. The 15-second delay was only an example. Colossal concurrency and spawn-over-stump placement constraints remain to resolve. The tree-spawn scheduler remains fail-closed until values and owner/modeler spawn-point interfaces are supplied.
>
> **Verification boundary:** this was a documentation/repository synchronization pass. No fresh Rustudio source read was possible in this pass; the connection had timed out in the preceding session. Existing v75 service implementation evidence remains 16/16 compile and 76 MOCK/Edit harness PASS / 0 FAIL / 0 SKIP, not Play or LIVE integration. Test place version 75 is recorded as saved, not published. Production and live player data were not touched.
>
> **Repository boundary:** current edits remain on branch `chatgpt/phase1-services-2026-12-27`; main is not to be changed or merged without owner approval. The final file-level synchronization summary and current compare result are recorded in [[02 Phase 1 - Core Vertical Slice/04 Reports/Specification Synchronization Closeout 2026-12-27]].

> [!important] 2026-12-27 — Phase 1 backend services saved; specification synchronization is now the active order
> Owner-directed service sequence completed in the isolated Android Rustudio test place: PlotService; TreeService + ChopService; CarryService + BatService; PlantingService + IncomeService. Target: ChopATree_Phase0_Test, PlaceId 122381743902063, UniverseId 10787052135, saved PlaceVersion **75**, unsaved_changes=false. This was a save, not a publish; the agent did not start Play.
>
> **Verification:** 16/16 affected Config/Main/service/test modules compiled. Fresh Edit-mode harnesses recorded 76 PASS / 0 FAIL / 0 SKIP (Plot 13; Tree+Chop 24; Carry+Bat 21; Planting+Income 18). These are MOCK/Edit-DataModel checks, not a Play or live integration test.
>
> **Boundaries:** spawning, chopping, stump pickup, bat attacks and planting remain fail-closed where approved numeric inputs or owner-supplied assets are absent. Seed Machine conversion, world models/zones, tree growth presentation, shovel behavior, client controls/HUD and real save/rejoin remain unverified or deferred. No production place, profile, DataStore, product, purchase, Robux, visual asset or publish was touched.
>
> **Current priority:** the owner has placed specification synchronization first before further service implementation. Reconcile the Master Guide, Decisions, Conflicts and Superseded, Systems index, Field Directory, Economy note and active work orders against the 2026-12-27 service evidence. The audit is recorded in [[02 Phase 1 - Core Vertical Slice/04 Reports/Specification Synchronization Audit 2026-12-27]]. Do not treat service installation as full Phase 1 acceptance or as economy-foundation acceptance.
>
> **Repository status:** all changes remain on branch chatgpt/phase1-services-2026-12-27; main is unchanged. The Rustudio connection timed out during the documentation audit, so a new source-code export/fingerprint check was not completed. Existing saved test-place state is reported by the earlier v75 evidence record; current live editor state was not re-read in this pass.

> [!important] 2026-12-26 — Phase 0 regression rerun PASS; isolated test place saved as v69
> ChatGPT resumed the isolated `ChopATree_Phase0_Test` in Android Rustudio (PlaceId `122381743902063`, UniverseId `10787052135`), opened at version 68. Read-only inspection confirmed no Team Create session, no attached File Sync project, and no initial unsaved changes.
>
> **Focused correction:** the in-place `ServerScriptService.Server.Tests.DataTests` legacy migration assertion was stale. The test fixture's old haul output is `15 × 1.5 = 22.5` SP/haul; the lowest current integrated rate that does not reduce it is 30 SP/haul, corresponding to speed level 4. The repository candidate already expected 4. The in-place assertion and description were aligned to that existing candidate; gameplay logic was not changed. The updated DataTests compiled successfully.
>
> **Safety gate:** Studio mode and the designated test PlaceId were confirmed; `Config.Data.UseLiveStoreInStudio=false`; ProfileStore's `SkipStudioDataStoreProbe=true`; ProfileStore `DataStoreState=NoAccess`. The server-side runner asserted that the in-memory ProfileStore mock was selected and that live DataStore access was disabled.
>
> **Full Studio Play:** **279 PASS / 0 FAIL / 12 LIVE-ONLY SKIP**. All ten groups completed. No `[Phase0] FAIL` lines were emitted. Module counts and all 12 skipped live-only cases are recorded in [[01 Phase 0 - Foundation/08 Evidence and Results/Phase 0 Studio Regression Rerun 2026-12-26|the dated evidence report]].
>
> Play was stopped; `Phase0Tests.Disabled=true` was restored and verified. A local `.rbxl` backup was created. The isolated Roblox test place was saved as **version 69** with `unsaved_changes=false`; this was a save, **not a publish**.
>
> **Runtime anomaly follow-up:** the original run's client-labelled `Data.init failed: DataStore can't be accessed from client` (seq 51) was traced to a stale FINAL3 local plugin. Rustudio listed `user_ChopATree_Phase1_LocalDev_P1A5_Schema_v2_Candidate_FINAL3_20261217.rbxl.rbxm` as running with matching startup errors. It was unloaded, not deleted. A new Play startup with the test runner disabled had no error-level Output and no recurrence of the client error. The plugin file remains on device and may auto-load after a Rustudio restart; recheck it after restart. No game server/client boundary was altered. Expected fixture-failure logs in the test run are intentional and covered by passing assertions.
>
> **Acceptance boundary:** this Studio rerun does not test live DataStore persistence, a second server contending for a held profile, real shutdown save, Creator Hub analytics delivery, concurrent-user analytics budget, real purchase receipts/retries, actual client `FireServer`, or real mobile latency. Phase 0 remains **NOT FULLY ACCEPTED** until its five original acceptance criteria have sufficient evidence. No main/production place, production data, purchases, product IDs, Robux, or visual assets were changed. See the 2026-12-26 Dev Log and dated evidence report.

> [!important] 2026-12-25 — Economy Engineering before remaining gameplay implementation
> **Owner work-order priority:** build and review the game's formulas, calculations, progression tables and economy simulations before implementing the remaining gameplay systems. This is a calculation/documentation/simulation phase only; it does not change the Master Guide's design authority, phase definitions or visual-asset ownership.
>
> **Immediate sequence:** finish Claude's currently reported independent review of the unified backend; record its findings and completion state; then proceed directly to the [[02 Phase 1 - Core Vertical Slice/07 Economy Engineering/Economy Engineering Foundation|Economy Engineering Foundation]]. Claude is assigned technical formula derivation and simulation within approved design; ChatGPT independently reviews the results. No Roblox gameplay code, Config edits, models, UI, place edits, publishing, live economy changes or production data operations are authorized by this work order.
>
> **Evidence context:** PR #65 merged to main at `a988b4137fa106d5b82fdfd8452d5ac4550ce3d` (Master Guide v1.4 / D39–D55 reconciliation). PR #66 merged at `32f94a362f84cba221f5dec28cb14e3509ea75c7`; its test-place report records v60 and 251 PASS / 0 FAIL / 11 SKIP. The owner-shared 2026-12-25 Claude screenshot showed the independent backend review had begun and economy work was next; it did not prove either task had completed.
>
> **Separate Rustudio QA checkpoint (ChatGPT, 2026-12-25):** opened the recovered isolated `ChopATree_Phase0_Test` session at displayed version 63. Local edits tightened v2 ProfileSchema validation for required `petIndex` and required nested plot fields, and added regression coverage. Studio Play reported **275 PASS / 0 FAIL / 12 LIVE-ONLY SKIP**; these local edits remain **unsaved to the Roblox place and unpublished**. The test runner was restored to `Disabled=true`. Local backup copies were created before and after these edits. Rustudio still emits a client-labelled `Data.init failed: DataStore can't be accessed from client` message; keep this anomaly unresolved and do not weaken server/client boundaries. These local Rustudio edits are separate from this documentation PR and are not represented as merged repository source.
>
> **Current economy boundary:** Master Guide v1.4 is authoritative. Existing approved formulas and values must be preserved; missing rarity/mutation/speed tables and proposed coin-pack arithmetic stay OPEN/PROPOSED. The 8-hour offline cap plus totem extensions must not be confused with the proposed 9-hour coin-pack income basis. See the new Economy Engineering Foundation work order.
>
> **No implementation in this work order.** A separate owner-reviewed gate is required before converting the completed mathematical specification into gameplay systems.

> [!important] 2026-12-24 — Unified backend candidate in the test place
> ChopATree_Phase0_Test saved version 60: one merged backend, v1.4 save format, development store names. Studio 251 PASS / 0 FAIL / 11 SKIP. Live-only checks UNVERIFIED; real game untouched. This supersedes the three-way source split noted in the 2026-12-22 audit. See Dev Log 2026-12-24.

> [!important] 2026-12-21 — Owner design revision checkpoint (documentation only)
> **Current design authority:** [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]]. Owner decisions D39–D55 are recorded in [[02 Game/06 Decisions and Governance/Decisions|Decisions]] and reconciled in [[02 Game/06 Decisions and Governance/Conflicts and Superseded|Conflicts and Superseded]].
>
> **Design changes now documented:** six ordinary tree/pet rarity tiers; stump expiry groupings and no source-tree respawn on expiry; open-biome player-vs-player bat targeting with line of sight and per-player immunity; automatic stump inventory delivery on lobby entry; reopened Egg Shop and six egg-name mappings; hidden biome totems; Tree Index species/mutation discovery and 25/50/75/100% milestones; four global leaderboards/no server challenges; final Colossal event design with shared and contribution rewards; multiplicative mutation stacking by rarity; final coin-only axe prices and re-equip behavior; fixed 1-second integrated six-level hauling progression; four shop building placements but no shop UI; Codex primary engineering executor with ChatGPT independent review.
>
> **Implementation status:** these are design approvals and documentation updates only. They do not establish that any Roblox gameplay, UI, economy values, visual assets or data migrations have been implemented or tested. No Rustudio source, place setting, production DataStore or published place was changed.
>
> **Open design/data blockers:** Legendary stump lifetime only for Tiers 1–3; whether an expired source-tree spawn slot remains vacant or may be filled by a different tree; six-tier spawn/hatch odds and rarity-specific HP/income/pet values (Secret 0.01% was an example only); mutation-by-rarity multiplier matrix; final six-level hauling cost/output/movement curve (owner says prices are final, but the exact six-row table is absent); totem prices/higher-biome cooldowns/location/ownership; coin-pack grant arithmetic and nine-hour interpretation; global leaderboard metric definitions/tie rules/update cadence/storage; Colossal reward values/eligibility and whether the physical stump/specimen/Celestial mutation is shared; S3 contributor threshold and ownership/tie rules; chop echo sound design; Egg Shop contents/currency/prices/odds/acquisition and paid-random policy review; temporary paid Speed effect under D51; Tree Index mutation discovery trigger and completion denominators; actual Codex GitHub/Rustudio permissions. See Conflicts and Superseded C20–C36.
>
> **Review branch / PR:** `docs/owner-design-reconciliation-v1-4-2026-12-21` · [PR #65](https://github.com/arima-ki/Chop-A-Tree/pull/65). **MERGED** to `main` on 2026-12-21 at `a988b4137fa106d5b82fdfd8452d5ac4550ce3d`. The old DRAFT/open status in this historical checkpoint is superseded by GitHub's merged PR record.


> [!warning] 2026-12-19 — Batch B R4 live attempt paused PARTIAL
> **Run:** isolated ChopATree_Phase0_Test, PlaceId 122381743902063, UniverseId 10787052135, published PlaceVersion 58. R4 was a single-use live run using DataStore P0_PlayerProfiles_BatchB_20261218_R4, exact owner key P0B_R4_Player_1692466097, marker P0B-20261218-R4.
> **Evidence:** B1 PASS (screenshot-inspected); B4 PASS (screenshot-inspected; fresh JobId 2d8ed004-be64-4bd2-b388-46d767349978 read the marker from first JobId 2509235f-ae50-4441-b31d-49a9cc24f76). Direct B2/B3 PASS logs were not retained; B4 confirms marker readback but does not replace those direct log captures. B5 was not run in R4 because R3 already supplied PlayerRemoving evidence.
> **Continue later:** B6 UNVERIFIED (observer read-only view lacked exact confirmed marker/JobId match); B7 UNVERIFIED (fresh server found no confirmed ProfileStore Shutdown save marker); B10 UNVERIFIED — cleanup state UNKNOWN (no exact-key removal plus uncached absence evidence). Do not treat server disappearance as key cleanup.
> **Run consumed:** do not replay this R4 key/marker. Next attempt requires a fresh namespace/marker and fresh owner approval. Full evidence and next-session procedure: [[06 Session Log/Batch B R4 Partial Live Attempt and Pause 2026-12-19|R4 partial live attempt and pause]].

> [!info] Historical checkpoint — 2026-12-19 R4 candidate rework before live execution
> **Rustudio:** isolated `ChopATree_Phase0_Test`, PlaceId `122381743902063`, UniverseId `10787052135`, Edit mode, 1,334 instances, published v57, `unsaved_changes=true`. Version 57 is the prior published source; today's edits remain unsaved/unpublished.
> **Fix:** removed the R4-only profile-preservation bypass. PlayerRemoving waits one Heartbeat, then normal release calls `Profile:EndSession()` unless `ProfileStore.IsClosing` is true. This is a candidate timing mitigation, not a guaranteed ordering solution.
> **Verification:** 5/5 edited scripts compile; Studio/Mock Data suite **52 PASS / 0 FAIL / 4 LIVE-ONLY SKIP**. Run asserted Studio, `UseLiveStoreInStudio=false`, `DataStoreState="NoAccess"`, and ProfileStore.Mock selected. Output seq185/186 cover the lifecycle cases; seq218/219 record totals.
> **Unresolved:** Roblox does not document deterministic ordering between PlayerRemoving and BindToClose; client-labelled Rustudio `Data.init` DataStore error remains an unresolved source-context anomaly.
> **Not done:** no cloud save/publication, no R4 live B1/B2/B3/B4/B6/B7/B10, no R4 key action, and no production data/place changes. B6 remains read-only GetAsync.
> **Owner gate:** approval required before saving/publishing this isolated candidate and running the one-use R4 live shutdown/cleanup sequence. Full record: [[06 Session Log/Batch B R4 Shutdown-Aware Review and MOCK Verification 2026-12-19|R4 shutdown-aware review and Mock verification]]. Source: [[03 Development/01 Phase 0 - Foundation/06 Source Snapshots/Batch B/R4 Candidate 2026-12-19 Shutdown-Aware Release/README|R4 shutdown-aware source snapshot]].

> [!important] 2026-12-18 — Foundation audit correction (ChatGPT / Rustudio)
> **Latest isolated candidate:** `ChopATree_Phase1_FoundationAudit_SixPlayerVerified_Candidate_20261218.rbxl` (236,950 bytes; 1,333 instances). This supersedes the earlier 190/0/11 test count in the preceding mock-isolation note: after analytics allowlist/default-value corrections and receipt boundary validation, the latest Studio run is **198 PASS / 0 FAIL / 11 LIVE-ONLY SKIP**. The separate PlotService suite is now **8/8 PASS** (7 MOCK assertions plus an actual Studio `Players.MaxPlayers` property check). All 24 server scripts/test modules compile; shared Config also compiles.
> **Local candidate corrections:** exact 19-event Master Guide v1.3 analytics allowlist; explicit custom-event default value 1 and rejection of NaN/infinite values; receipt table/field/profile-history validation; four receipt malformed-input tests. See [[02 Phase 1 - Core Vertical Slice/04 Reports/Phase 1 Foundation Audit and Corrections 2026-12-18]].
> **Open findings:** v1.3 profile schema lists `luckBoost`, but its exact stored shape is not defined in the guide and candidate template currently omits it; candidate `Players.MaxPlayers` is set to 6 and verified locally (not published); physical map/plot models are absent; gameplay and all live-only checks remain incomplete. Do not guess at the Luck schema or treat target config as an applied server cap.
> The saved candidate was reopened and then saved cleanly in place (`unsaved_changes=false`; 1,333 instances). `Players.MaxPlayers=6`; test runner `Disabled=true`; ProfileStore `SkipStudioDataStoreProbe=true`. It remains local with no attached Roblox place. Main v44 is untouched and no live DataStore, purchase or publish operation occurred.


> [!history] 2026-12-18 — Owner-approved six-plot world foundation (ChatGPT / Rustudio; current asset scope later amended by D53/D65)
> **Historical initial batch:** repaired-map lobby, all six biome groups and exactly six plots. At that time seed machines, hauling stations and shops were deferred; D53 later allowed four shop placements and D65 later added seed machines/hauling stations to the owner/modeler schedule for first-session onboarding. HISTORICAL INSTRUCTION — SUPERSEDED BY D71: the original and repaired GLBs are retired and removed from the current tree. Do not use either file for current map findings or integration.
> **Asset ownership (D38):** the owner and appointed modelers create, import, place and correct all visual assets, including map/building models, shops, hauling stations, seed machines, animations and VFX. ChatGPT does not create, import, move, position or modify visual assets. ChatGPT builds code, defines technical interfaces, performs read-only compatibility checks and tests the supplied models after they are placed. See [[Production Responsibilities and Asset Handoff Agreement]]. Align code work to the owner's asset delivery schedule.
>
> **Local implementation completed (PARTIAL):**
> - `ReplicatedStorage.Shared.Config.World` now defines six exact plot IDs (`Plot_01`–`Plot_06`), six approved biome names and a target server size of six.
> - Added `ServerScriptService.Server.PlotService` and started it from `Server.Main`. It assigns one unique session plot to each player, releases the plot on leave, provides server ownership checks, and updates plot-model owner attributes once the matching model exists.
> - Added isolated `PlotServiceTests`: **7/7 MOCK PASS, 0 FAIL, 0 SKIP**. Checks cover six unique assignments, repeat assignment, seventh-player refusal, plot reuse after leave and protection against claiming another player's plot.
> - A Rustudio Play run started `PlotService.init` successfully and the test player received the `PlotId = Plot_01` attribute. This was a one-player Studio check, not a six-player test.
> - Existing Phase 0 regression suite rerun after wiring PlotService: **170 PASS / 0 FAIL / 11 LIVE-ONLY SKIP** in Studio. `Phase0Tests.Disabled` was restored to true; Roblox API services were unavailable, so no live DataStore was used. Config, PlotService, PlotServiceTests and Main all compiled successfully.
>
> **Current blockers / honest limits:**
> - The open local candidate is not attached to a Roblox place (`roblox_place = null`). `Players.MaxPlayers` read as **60** in the Studio session. The actual six-player cap is a place setting and has not been applied. The script's six-slot fallback does not change that setting.
> - The local candidate has no lobby, biome geometry or plot models in `Workspace`; only the default base part and spawn remain. The parked asset folder has temporary `rbxtemp://` references and was not moved into the world.
> - The repaired GLB binary is in GitHub, but its bytes were not available at a Rustudio-local path in this session. No GLB import, upload, placement, scale/collision test, six-client test or phone performance measurement was performed.
> - `PlotService` does not yet implement planting, plot boundary checks, plot growth or saving; those depend on the verified physical plot models and later gameplay work.
> - Studio reported Roblox API services unavailable; no live DataStore access or player-profile test was performed.
>
> **Saved local files:**
> - Pre-edit backup: `/data/user/0/io.github.rippelz.rustudio/files/imports/ChopATree_Phase1_LocalDev_P1A5_Schema_v2_Candidate_PRE_SixPlot_20261218.rbxl` (231,446 bytes, 1,331 instances).
> - Updated candidate copy: `/data/user/0/io.github.rippelz.rustudio/files/imports/ChopATree_Phase1_LocalDev_SixPlots_LobbySixBiomes_Candidate_20261218.rbxl` (234,549 bytes, 1,333 instances).
>
> Implementation evidence: [[02 Phase 1 - Core Vertical Slice/04 Reports/Phase 1 Six Plot World Foundation Implementation 2026-12-18]].
>
> No production place, production data, publishing, purchases, Robux or permanent asset uploads were touched.
>

> [!important] 2026-12-17 — Daily engineering retrospective
> The owner requested a full retrospective from 06:00 PHT. The final Rustudio inspection occurred at approximately 22:24 PHT. The report consolidates today's PRs, Phase 0/Phase 1 evidence, map findings, unresolved blockers, AI-agent lessons, and the post-restart Rustudio checkpoint. Important correction: FINAL3 was imported as a Local Plugin, not verified open as a place. A separate v52 test-place backup was created; Open Place was then safely refused because unsaved changes were present. No discard, production edit, or publication occurred. See [[Daily Engineering Retrospective 2026-12-17]].

> [!important] 2026-12-17 — GLB-first map integration correction
> The owner confirms the existing visual map source is `ChopATreeTest_Map.glb`; Claude #3 also referenced a repaired variant, `ChopATreeTest_Map_REPAIRED_launch_6biomes.glb`. The 44-part native builder is only a reported in-memory placeholder layout, not the actual visual map and not a substitute for the GLB. Claude #3 reports 9 anchors, a manifest of 860 meshes + 153 textures with no permanent asset IDs, and a test-place-only `rbxtemp://` scan; the main-place scan remains UNKNOWN. Its `.rbxmx` was not loaded in Studio, and no map playtest occurred. Package files and GLB binaries have not been independently inspected in this session. Phase 1 map direction was GLB-first at that time; D71 supersedes this. The current direction is a clean Blender rebuild under Modeler Handoff v1.7. See [[02 Phase 1 - Core Vertical Slice/Phase 1 Map GLB Integration Handoff 2026-12-17]].


> [!important] Latest owner update (2026-12-17) — Batch C attempt and rollback
> A bounded one-shot analytics probe was published only to the isolated `ChopATree_Phase0_Test` as version 51. The owner joined the test experience; Creator Dashboard → Analytics → Explore → View events showed no event on the first inspection. Rustudio did not provide a hosted server log proving the probe executed or that the Analytics wrapper accepted the event. Creator Hub delivery therefore remains **UNVERIFIED**, not FAIL or PASS; controlled-concurrency budget behavior was not tested. The temporary probe was removed, `Server.Main.Disabled` restored to `false`, and the clean state was published as version **52** (199 instances, no TEMP objects, `unsaved_changes=false`). Main experience untouched. See [[Batch C Creator Hub Delivery Attempt 2026-12-17]].
> GitHub reports PR #43 merged at `b234e1c`. Its merged content is a review/evidence package and a candidate source snapshot under Review Candidates; it does not establish that candidate Net code was installed or published. GitHub's automated Codex review summary reports completed/no findings; formal review submissions and inline review threads are empty. See the PR and its evidence files.
> Historical note — PR #43's candidate moved payload validation before token-bucket access but preserved strike-on-every-rate-limit behavior. At the time of that review, P1-A4 remained OPEN and Master Guide v1.1 still marked F2 scheduled/not implemented. PR #43 did **not** resolve P1-A4. The subsequent complete correction is recorded in the latest owner update below and in the P1-A4 implementation package.

> [!important] Current owner update (2026-12-17)
> PR #36 is merged to `main` (merge commit `f8b5a8ae02b7e8fb92fe00e9b6eb0dafc3b5f350`). On 2026-12-17, Rustudio independently reopened `ChopATree_Phase0_Test` at published PlaceVersion 50. Config, Data, ReceiptService, ReceiptLedgerTests and AnalyticsMockTests exactly match the merged source snapshots; the nine selected test-place scripts compile. The v50-matched Edit DataModel mock rerun passed Receipt Ledger 15/15 and Analytics 13/13 (fake services/stores only). A separately approved Batch D test then confirmed `DataStores: live` in Rustudio on the isolated test place and passed synthetic receipt ledger tests against the dedicated `P0_ReceiptLedger_Integration_20261217` Roblox DataStore: normal grant/duplicate replay, simulated post-commit response loss and recovery, and same-server contention between two independent ReceiptService instances. Both successful records were read back after a fresh Play session; all three generated keys were removed and verified absent. No real player profile, actual MarketplaceService receipt delivery, Developer Product purchase, Robux spend, or Creator Hub delivery was used. The earlier 2026-12-17 R3 identity note is superseded: the v54 Config snapshot confirms the separately approved no-profile keepalive UserId `1673651023`, and the live run subsequently completed in PlaceVersion 55. The R3 marker is consumed; do not repeat the run. The main game remains published at PlaceVersion 44; Phase 1 kickoff has started on owner instruction, with map/asset and code-contract blockers recorded in [[Dev Log]] and [[02 Phase 1 - Core Vertical Slice/Phase 1 Kickoff Audit]].


## 2026-12-16 — Batch B guarded preflight in Rustudio (saved version 45; live not run)

**Status: STUDIO PREFLIGHT PASS — LIVE BATCH B NOT RUN.**

- The owner explicitly approved the exact isolated-test-place scope **B1–B5 + B10 only**. B6, B7, B9 live request flooding, production places/data, other player profiles, receipts, purchases, Robux, analytics delivery, and gameplay remain excluded. See [[Phase0 BatchB Approval Scope]].
- PR #15 stale-marker remediation merged into `main` at `7079beda9c15137d7d4068190ea44ecef7dc2e24`. PR #16 release/cleanup probe and approved-scope update merged at `2a5e80d50b738312fcdc61f0477321b8fa3e3e27`.
- Historical isolated test-place version 33 Config (85 lines) and Data (215 lines) were each compared against their archived rollback source; both matched exactly after stripping Rustudio's line-number display. These are the exact rollback baselines.
- Rustudio version 45 contains guarded Batch B `Main` and server-only `Phase0BatchBProbe`. Config remains on `P0_PlayerProfiles_BatchB_20261215` / `P0B_Player_`, owner UserId `1692466097`, exact test place/universe guards, no `ObserverUserId`, and `UseLiveStoreInStudio=false`. Data remains the 255-line guarded module. `Server.Tests` is empty.
- Luau compiler results: Main PASS (1 function, 118 optimized instructions / 126 O0); probe PASS (25 functions, 1,226 optimized / 1,417 O0); Data PASS (24 functions, 1,000 optimized / 946 O0); Config PASS (2 functions, 142 optimized / 379 O0).
- Studio Run guard test PASS: Output seq49 logged `[P0-BATCH-B] Main refused to start: wrong place, Studio, or unsafe namespace/config.` It returned before Loader, Data, or the Batch B probe startup. This is a Studio guard check, not a live test.
- Save-to-Roblox completed as isolated test-place version **45** (Output seq54); Edit mode, 195 instances, `unsaved_changes=false`. At the time of this preflight note, Save was confirmed. A later Output entry (seq56) records Publish success; a subsequent Save confirmation failed (seq58–59). Independent Creator Dashboard and live-server version verification remain outstanding. An app-local backup copy was confirmed at `ChopATree_Phase0_Test_v45_BatchB_Guarded_PrePublish_Backup.rbxl` (119,338 bytes, 195 instances).
- No Batch B live DataStore request, profile-key read/write/delete, real player profile load, fresh-server rejoin, production change, purchase, or Robux spend has occurred. A later Publish event is recorded at Output seq56. B1–B5 and B10 remain UNVERIFIED until the guarded build runs in published live servers.
- Output seq56 records a successful Publish event for version 45, followed by a separate Save confirmation error at seq58–59. The corrected R2 guarded build was saved as version 46 at Output seq95 (195 instances, `unsaved_changes=false`) and backed up locally. Version 46 was the saved R2 build before the version-floor safeguard. Version 47 is the current saved build and is not yet published. Independently verify the current Published entry and actual live server PlaceVersion; do not infer live-server version from the editor field alone.

> [!important] Update 2026-12-16 — D18 pause with scoped Batch B exception
> D18 paused general live playtesting. The owner subsequently approved only Batch B B1–B5 + B10 in the isolated test place. The latest verified Studio suite remains **161 passed, 0 failed, 11 LIVE-ONLY skipped**; no skipped check is a pass. Batch B's fake-store rerun passed **15/15, 0 failed**; actual Player current-player and PlayerAdded lifecycle checks passed in Studio Mock; the synthetic no-profile observer guard check also passed. These do not close live persistence criteria. No other live batch is authorized. See [[Decisions]] and the exact Batch B approval scope.

> [!warning] Historical status (2026-12-12, retained)
> The master doc said nothing was built. The owner asked for Phase 0 to be implemented in Studio via Rustudio, but no evidence existed in this vault at that time. That historical UNVERIFIED status is superseded by the evidence below.

| Phase | Name | Exit condition | Status |
|---|---|---|---|
| 0 | Foundation | Loader, Net, ProfileStore saves, analytics wrapper, Config, receipt skeleton run on the server, with all live-only acceptance checks proven | Implemented; accepted for progression, not fully accepted. Historical Studio suite 161/0/11; Batch A evidence-limited PASS; Tier B synthetic handoff LIVE PASS for its narrow check; Batch B R2 B1/B2/B3 PASS, B5 UNVERIFIED, B4/B10 not tested; R3 candidate published in test-place v50. Receipt MOCK 15/15 and Analytics MOCK 13/13 PASS; Batch D isolated real DataStore synthetic ledger cases and fresh-session cleanup PASS. An isolated ProfileStore save/load round-trip also passed against live Roblox DataStores in Rustudio Studio Play, using a dedicated synthetic store/key; fresh-session read-back and exact-key cleanup passed. This does not certify the Batch B R3 path or live-server restart, PlayerRemoving, failure/throttling, or shutdown behavior. Actual MarketplaceService delivery, Creator Hub delivery and other live acceptance remain incomplete. |
| 1 | Core vertical slice | Six-plot lobby and six-biome map foundation first; then one playable plot/biome extraction loop | Local six-plot allocator implemented and tested; new Blender blockout and physical world remain pending. |
| 2 | Competitive stability | Bat rules, stump recovery, anti-grief hold in six-player tests; saves survive | Not started; Phase 0 fully accepted criteria remain outstanding; R3 live activity requires a separate renewed approval |
| 3 | Progression and economy | Six coin-only axes; integrated six-level permanent hauling/speed progression; plot expansion; hidden biome totems; approved Speed, Coin and Luck products; economy re-run | Not started; includes real receipt/retry acceptance before real product rollout |

## Phase 0 checklist
Scope: Loader · Config · Net · Data (ProfileStore) · Analytics · receipt handler skeleton · anti-exploit basics. **No gameplay.**
Deliverables: modules, a test place, save round-trip tests, a test receipt product.
Acceptance:
- [ ] Bad remotes rejected: PARTIAL overall. Batch A live T2 payload validation PASS (1 valid handled, 4 invalid rejected); T3a cadence PASS (15/15, zero strikes); T3b burst outcome PASS (3 handled, 7 rejected) but procedure PARTIAL due reported misclick. Network type was not recorded and numeric RTT is not measured. See [[Phase 0 Batch A Live Evidence]].
- [x] A profile saves and loads: PASS (LIVE DataStore / Rustudio Studio Play; isolated synthetic namespace). The current Data module loaded the actual Studio Player through Data.init; Data.saveConfirmed confirmed the sentinel save; a fresh Play session loaded the same value; and the exact synthetic profile key was removed and verified absent. This was not a Batch B R3 run and does not prove actual PlayerRemoving, a live-server restart/rejoin, DataStore failure/throttling, or shutdown behavior. See [[Phase 0 Profile Round-Trip Live DataStore Evidence 2026-12-17]].
- [x] A second server cannot take over a held synthetic profile: PASS (LIVE, 2026-12-15). A released after 18 writes; a distinct server then acquired, wrote 3 records, released, and a later readback session released. See [[Phase 0 Tier B Live Evidence]].
- [ ] An analytics test event logs: PARTIAL. Studio accepts the calls; a published one-shot probe was attempted, but hosted execution/submission and Creator Hub delivery remain UNVERIFIED after an empty first View events check. Controlled-concurrency budget is NOT TESTED. See [[Batch C Creator Hub Delivery Attempt 2026-12-17]].
- [ ] Receipt idempotency test passes: PARTIAL. MOCK 15/15 PASS; scoped real DataStore synthetic tests PASS for grant/duplicate replay, ambiguous-response recovery, same-server claim contention between independent service instances, fresh-Play-session readback, and exact-key cleanup. Actual `MarketplaceService.ProcessReceipt` delivery, real ProfileStore integration, and two-server contention remain UNVERIFIED.

**Original Phase 0 exit condition ("all acceptance tests pass") remains NOT MET.** D18 paused general live playtesting; the owner later approved only Batch B B1–B5 + B10 in the isolated test place. The Tier B PASS closes only the synthetic cross-server session-handoff check; remaining PARTIAL/UNVERIFIED checks are not passes. The Phase 0 implementation is not certified as having completed all original acceptance criteria.

## Tier B live evidence (2026-12-15)

The synthetic cross-server ProfileStore handoff passed in the isolated test experience. The read-only inspection showed 25 saved records: 18 A_WRITE, 1 A_RELEASE, 1 B_ACQUIRED, 3 B_WRITE, 1 B_RELEASE, and 1 READBACK_RELEASE; two distinct server JobIds; and activeSession=none. A final external save was separately confirmed by OnAfterSave. Inspection did not change records. This closes the cross-server session-lock handoff check only; it does not close the remaining Batch B persistence/restart, failure/throttling, shutdown, or player-profile integration checks. Full details: [[Phase 0 Tier B Live Evidence]].

## Phase 0 Batch A live evidence (2026-12-15)

**Batch A: PASS WITH EVIDENCE LIMITATIONS.** In the isolated test place, live T2 validation, T3a cadence, T3b burst outcome, Loader require/init failure handling, restoration, and final boot were observed. T3b procedure is PARTIAL due a reported misclick; network type and numeric RTT remain UNVERIFIED; final A1/A5 live smoke was owner-reported without a screenshot, with Studio Play corroboration. Restored test place is PlaceVersion 33, with original Main restored and temporary fixtures removed. Full evidence: [[Phase 0 Batch A Live Evidence]].

## Phase 0 Batch B source audit and Studio preparation (2026-12-15 to 16)

> Historical snapshot: this section describes the earlier version-42 preparation state. Its statements that Main was unchanged and the guarded drafts were archive-only are superseded by the version-45 guarded preflight above.

The 2026-12-15 source audit found that `Server.Data` was implemented but not started by Main, the existing Config used the general `PlayerData` / `Player_` namespace, and ProfileStore's shutdown handler existed in source without live shutdown evidence. Codex review identified the need for an owner UserId guard at the very beginning of `Data.loadProfile`, before Trove creation or any profile-store call. It also found that `StartSessionAsync` is not a passive lock check because its force-load path can signal and later take over an active session; B6 uses read-only `GetAsync`.

On 2026-12-16, the test-place working source was prepared with the verified owner guard and dedicated namespace. Final H0–H14 fake-store regression passed **15/15, 0 failed** (Output seq375; `storeRestored=true`, `liveStoreInStudio=false`). Separate actual-Player Studio Mock checks passed through current-player enumeration, the real `PlayerAdded` event (Data initialized with zero players present), exact save confirmation, and `PlayerRemoving` cleanup. A synthetic observer guard test passed: fake ID42 allowed without profile/Trove/store call; fake ID43 rejected before those effects. This is synthetic identity evidence only, not real B6 evidence.

Current saved Edit source: owner UserId `1692466097`, dedicated store `P0_PlayerProfiles_BatchB_20261215`, prefix `P0B_Player_`, `UseLiveStoreInStudio=false`, no `ObserverUserId` configured. Data guard checks exact place/universe and namespace before Trove or ProfileStore; a positive integer observer ID distinct from owner can be admitted with no profile only when explicitly configured. Main remains unchanged (Tier A + Tier B only); Data and ReceiptService are not started by Main. Temporary tests were removed; `Server.Tests` is empty.

Active Data compile: PASS (24 functions, 908 instructions opt1 / 946 O0). Archived probe compile: PASS (15 functions, 598 opt1 / 878 O0); B4/B6 require a different JobId and valid active-session metadata. Archived guarded owner-only Main draft: PASS (1 function, 118 opt1 / 126 O0); refuses Studio, wrong place/universe/namespace, and configured observer IDs. Both drafts are archive-only, absent from Studio/Main, and unexecuted. B6 remains disabled until a real observer account UserId is verified and a separately reviewed B6 build is prepared.

Final Rustudio state after cleanup: Save succeeded (Output seq386 and 388); Edit mode, version field 42, `unsaved_changes=false`, 194 instances, `Server.Tests` empty. This is Save-to-Roblox evidence, not Publish; current published version remains UNVERIFIED. No live Batch B DataStore request/key/profile operation, live rejoin, live second-server observation, live throttling or shutdown test, publish, production change, purchase, or Robux spend occurred. Status: **STUDIO PREPARATION PASS — LIVE BATCH B NOT RUN; B1–B5 + B10 OWNER-APPROVED**.

See [[Phase0 BatchB Data Session Audit and Test Plan]], [[Phase0 BatchB FakeStore Live Evidence]], [[Phase0-Batch-B-Player-Profile-Probe-2026-12-16]], and [[Phase0-Batch-B-Main-Draft-2026-12-16]].

## Current Phase 0 acceptance work

| Batch | Current evidence | Current gate |
|---|---|---|
| A — boot/network | PASS WITH EVIDENCE LIMITATIONS. T3b procedure PARTIAL; network type and numeric RTT UNVERIFIED. | Preserve evidence; do not upgrade the verdict without new evidence. |
| Tier B — synthetic session handoff | LIVE PASS for the synthetic ProfileStore cross-server handoff only. | Keep separate from Batch B player-profile persistence. |
| B — player data/session | R2 B1/B2/B3 PASS; B5 UNVERIFIED; B4/B10 NOT TESTED; cleanup unknown. R3 B1–B5 and B10 PASS in isolated published PlaceVersion 55; B2/B3/B5 owner-reported, B1/B4/B10 screenshot-inspected. | R2 remains consumed and untouched; cleanup unknown. R3 was separately approved and its single-use marker is consumed; the exact R3 owner key was removed and absence verified. The v54 source snapshot confirms keepalive UserId 1673651023. B6/B7 remain excluded. |
| C — analytics | MOCK 13/13 PASS; published one-shot probe attempted in v51; first View events check empty and no hosted server log captured. Creator Hub delivery remains UNVERIFIED; controlled-concurrency budget NOT TESTED. | Wait for aggregation window; inspect again before considering a new bounded attempt. |
| D — receipts | New per-PurchaseId ledger compiles; MOCK suite 15/15 PASS. Batch D synthetic receipt processing against the dedicated real DataStore passed normal grant/duplicate replay, simulated post-commit response loss/recovery, and same-server contention between independent service instances. Fresh-session readback and exact cleanup passed. | Actual MarketplaceService delivery, real ProfileStore integration, and two-server contention remain UNVERIFIED. No real purchase or Robux spend was performed. |

The R2 approval is historical and single-use. It does not authorize a new R3 run. See [[Decisions]], [[Phase0 BatchB Approval Scope]], [[Dev Log]] and [[03 Development/01 Phase 0 - Foundation/00 Phase 0 Overview|Phase 0 Overview]].

## Phase 1 acceptance and active blockers
- [ ] **World foundation first:** receive and review the neutral clean-Blender blockout, measured area report and required views; obtain owner approval before detailed modelling. After a new GLB is exported from that approved scene, import and verify the lobby, exactly six physical plots and all six biome groups in the isolated test place.
- [ ] Connect the six physical plot Models to PlotService; test one unique owner per plot, visitor view-only behavior and server-side plot boundaries.
- [ ] One plot and Mossroot Glade complete the S2–S8/S10 extraction loop, including Greedmark rules, on PC and Infinix Smart 9.
- [ ] Six-player playtest passes approved kill criteria: median chop-to-plant loop within 5 minutes; at least half want to continue after 10 minutes; at least half of valuable-stump carriers rate the fight fair; Infinix Smart 9 holds at least 30 FPS after one optimisation pass; no duplicated stumps.
- [ ] First-session flow and mobile HUD are complete, including the scripted Elder Mossroot and rival sequence.
- [ ] Replicated systems pass 2+ clients (up to 6), leave/rejoin save round-trip, server authority and remote validation/rate-limit tests.

**Current blockers:** no new clean-Blender blockout or map export has been delivered. The old GLBs are retired and must not be fetched or re-imported. The local candidate is not linked to a Roblox place and its Workspace still has no approved lobby, physical plots or biome geometry. Parked imported meshes include unresolved `rbxtemp://` references and remain parked. The actual Roblox server maximum still reads 60; the six-player setting must be applied in the target place's settings. Plot boundaries, planting validation, new-map scale/collision, six-client testing and mobile performance remain unverified. Seed machines/hauling stations under D65 and shop buildings under D53 remain separate owner/modeler work, excluded from the current base-map delivery. Shop UI remains unapproved. Use Modeler Handoff v1.7 and Field 01 as current map instructions; the old Phase 1 GLB handoff is historical only.

## Every feature: definition of done
Works on PC and phone, and with 2+ clients (up to 6) · server authority kept, remotes validated and rate-limited · saves round-trip on leave and rejoin · feedback on two channels, no self-opening popup · ten minutes on Infinix with no FPS decay and flat memory · analytics added, no number outside Config · no duplicate system, names follow the registry.

## Release checklist (every build)
Smoke test · regression list · multi-client test · low-end phone test · save/load round trip · purchase test · Error Report check one hour after publish.

## Next action

Do not run R3 live DataStore tests until renewed exact-scope approval is recorded and the configured no-profile keepalive account is verified. Phase 1 is active: first obtain owner approval of the neutral blockout from a clean Blender scene under Modeler Handoff v1.7; only then proceed to detailed modelling, a new GLB export and isolated import/integration checks. Do not use the retired GLBs, their coordinates or their derived anchor inventory. Do not edit or publish the main experience until an isolated Phase 1 candidate passes its reviewed regression gate. Use this tracker, the Phase 1 Kickoff Audit and the latest Dev Log as navigation/status entry points.

Evidence links: Batch A [[Phase 0 Batch A Live Evidence]] · Batch B plan [[Phase0 BatchB Data Session Audit and Test Plan]] · Batch B Studio mock evidence [[Phase0 BatchB FakeStore Live Evidence]].


## Phase 0 Batch B Studio fake-store evidence (2026-12-16)

The Studio fake-store harness passed **15/15 cases, 0 failures**. It used `Data._test` with a fake injected store, did not call `Data.init`, and returned `storeRestored=true`; `UseLiveStoreInStudio=false` remained in effect. H0 proved non-owner rejection before any fake `StartSessionAsync` call or Trove creation. The test covered successful load, nil/throwing loads, migration rejection, leave-during-load, session loss, explicit release, and save-confirmation success/failure paths.

A separate Studio Play check then used the actual signed-in owner Player: `Data.init()` selected `ProfileStore.Mock`, the profile loaded through the real Players path, `Data.saveConfirmed` confirmed a marker through `OnAfterSave`, and stopping Play triggered `PlayerRemoving` cleanup (both profile and Trove read back as nil). This was Studio-only and did not add Data to Main or access live DataStores.

The owner UserId `1692466097` was corroborated from the active Rustudio Roblox session. The isolated test-place Config is now set to `P0_PlayerProfiles_BatchB_20261215` / `P0B_Player_`. `Data.loadProfile` checks the target place/universe and expected namespace, then rejects non-owner users before profile loading side effects. `Main` remains unchanged and does not start Data. See [[Phase0 BatchB FakeStore Live Evidence]] and [[Phase0-Batch-B-Studio-Fake-Store-Harness-2026-12-16]].

**Limitation:** the Rustudio editor remained `unsaved_changes=true` after Auto-Recovery. This was a Studio Run of the active recovered Edit DataModel, not a clean reloaded or published baseline. No publish, save, or discard occurred. No Batch B live DataStore key or player profile was accessed. Live Batch B is owner-approved for B1–B5 + B10 only; no live operation has occurred.


## 2026-12-16 — Batch B probe shutdown-race correction

Static review found that B5/B10 checked `ProfileStore.IsClosing` before a yielding raw `GetAsync` but not after it returned. Shutdown could begin while the read was in flight. The probe now re-checks `IsClosing` immediately after the read and fails closed before interpreting an inactive session. Updated Studio Luau compile: **PASS**, 25 functions, 1,233 optimized instructions / 1,424 O0. Studio Run guard: **PASS**, Main refused to start in Studio. No live DataStore operation occurred.


## 2026-12-16 — Current Batch B preflight correction

- Current single-use run marker: `P0B-20261216-R2`. R1 was conservatively retired during the probe correction; no live owner join or DataStore operation occurred. Publishing without an owner join does not consume R2; the first owner join/test attempt does.
- Probe's release verifier now checks `ProfileStore.IsClosing` both before and after the yielding uncached `GetAsync`; shutdown during the read fails closed.
- Updated Probe compile: PASS, 25 functions, 1,233 optimized instructions / 1,424 O0. Studio Run guard: PASS. Live Batch B remains NOT RUN.


## 2026-12-16 — Corrected R2 guarded build saved

- Rustudio Save completed at Output seq95. Current isolated test-place Edit DataModel: version 46, Edit mode, 195 instances, `unsaved_changes=false`.
- Local backup created: `/data/user/0/io.github.rippelz.rustudio/files/imports/ChopATree_Phase0_Test_v46_R2_Guarded_PrePublish_Backup.rbxl` (119,470 bytes, 195 instances). This is a local copy of the corrected R2 DataModel before version-46 save.
- Version 45 has the observed Publish event; version 46 is saved but not yet published. No live DataStore request or owner profile operation occurred.


## 2026-12-16 — Minimum published-version guard

- Static review identified that the prior guarded Main/probe checked PlaceId, UniverseId, Studio state and namespace but did not reject the older published version-45 build carrying retired R1 code.
- Added `MINIMUM_PLACE_VERSION = 46` to both Main and the probe. Main refuses startup when `game.PlaceVersion < 46`; the probe repeats the same floor before any owner profile flow. This permits the version-46+ corrected R2 build but blocks the old version-45 publication.
- Updated Studio compile: Main PASS (1 function, 125 optimized instructions / 133 O0); Probe PASS (25 functions, 1,257 optimized / 1,434 O0).
- Studio Run guard PASS at Output seq102: Main refused startup in Studio. Save succeeded at Output seq112; current place version 47, 195 instances, `unsaved_changes=false`. Correctly named local backup: `ChopATree_Phase0_Test_v47_R2_VersionGuard_PrePublish_Backup.rbxl` (119,558 bytes).
- Version 45 remains the last observed Publish event. Version 47 is saved, not published. Rustudio MCP's Save action does not publish; its `publish` action produced no Publish event. No live DataStore operation occurred.


## 2026-12-17 — Receipt ledger implementation and mock verification

**Scope:** isolated ChopATree_Phase0_Test Edit DataModel only. No publish, live DataStore request, Developer Product delivery, purchase, or Robux spend.

- Replaced the bounded 200-entry-only receipt deduplication approach with a dedicated per-PurchaseId ledger using UpdateAsync.
- Ledger states are pending and granted; claims use a unique token and a 120-second lease. Active claims are not taken over; expired claims can be reclaimed.
- The player profile stores a temporary pendingPurchases[PurchaseId] marker in the same confirmed profile save as the benefit. If the profile save succeeds but ledger completion fails, a later delivery reads the marker and completes the ledger without applying the benefit again.
- Existing purchases entries are still recognized as legacy evidence and can be backfilled into the ledger without granting again.
- Studio-only ReceiptLedgerTests passed **15/15 MOCK checks**: duplicate delivery, 205 receipts beyond the previous history cap, profile-save failure/retry, interrupted ledger completion recovery, two independent service instances contending for one receipt, lease expiry, metadata collision, legacy receipt migration, grant exception/retry, missing player/profile, ledger outage, malformed/overlong/unknown receipts, and pending-marker cleanup.
- Config, Data and ReceiptService compile checks PASS. ReceiptService is present in the isolated Edit DataModel but is **not started by Main**.
- **Not verified:** Roblox DataStore ledger behavior, real cross-server profile integration, actual ProcessReceipt delivery/retry, server shutdown/crash recovery, production grants, and real purchases. The fake UpdateAsync store is not proof of DataStore guarantees.
- **Design risks:** every successful receipt consumes ledger UpdateAsync requests plus ProfileStore saves; request-budget and latency behavior remain unmeasured. Grant callbacks must be synchronous, validate before mutation, and must not throw after mutating profile state.
- No real product IDs or grant functions were added. Live product rollout remains blocked pending integration and separately approved live testing.


## 2026-12-17 — Analytics mock and Studio verification

- Added a reusable Studio-only AnalyticsMockTests module. It passed **13/13 MOCK checks** covering custom-event allowlisting, recent-event recording, economy argument order, progression enum mapping, service failure handling, event-budget cap/drop accounting, the 50-entry recent-event ring, and window reset.
- A separate Studio Play call to Analytics.custom using the actual local Player returned accepted and recorded AnalyticsSelfTest in the wrapper's recent-event buffer (**STUDIO API-call acceptance**).
- **Not verified:** Creator Hub dashboard delivery or budget behavior with real concurrent users. Studio acceptance does not prove live delivery.
- No published server or real analytics delivery test was performed.


> [!important] Owner update (2026-12-17) — P1-A4 rate-strike policy candidate
> ChatGPT implemented the full Game Bible v1.1 §7.3 policy in an isolated local copy of `ChopATree_Phase0_Test` (published baseline v52). The candidate validates payloads before rate limiting, drops/logs ordinary overages without strikes, and applies rate-limit strikes only after valid attempts exceed 3× the configured per-remote allowance within the 60-second strike window. Invalid payloads still add strikes. The per-player/per-remote rate-window state is cleaned through the existing PlayerRemoving cleanup function.
> Studio evidence: Net policy suite 18/18 PASS; Receipt Ledger MOCK 15/15 PASS; Analytics MOCK 13/13 PASS; all 14 ServerScriptService LuaSourceContainers plus Config compile (15/15); actual client/server SwingAxe transport accepted 2 of 10 calls, logged 8 drops and added 0 rate-limit strikes. A separate actual transport check rejected an invalid payload and accepted a subsequent valid payload. The FINAL3 saved candidate was reopened and retested: Net policy suite 18/18 PASS, with source parity against GitHub verified for Net, Config and the test module. No runtime errors were recorded.
> Candidate file saved and reopened in Rustudio Android at `/data/user/0/io.github.rippelz.rustudio/files/imports/ChopATree_Phase0_Test_v52_P1A4_Net_Strike_Policy_Candidate_FINAL3_20261217.rbxl`; final Edit session had 200 instances and `unsaved_changes=false`. Pre-change backup is `ChopATree_Phase0_Test_v52_Pre_P1A4_Net_Backup_20261217.rbxl`. No Roblox Save/Publish, main-place edit, live DataStore, real profile, purchase, receipt, or Robux operation occurred. Main PlaceVersion 44 remains unchanged. Keepalive R3 gate remains unresolved and was not entered. Source snapshots and evidence are in [[README (P1-A4 Net Strike Policy)]].


## 2026-12-17 — Phase 1 local development candidate: P1-A4 + P1-A5

- Created a preserved pre-change backup from a local copy of main PlaceVersion 44, then a separate Phase 1 local development candidate. No published place or production profile was modified.
- Integrated the verified P1-A4 Net policy into this candidate and added ProfileStore schema version 2. The v1→v2 migration creates missing `treeIndex` and `petIndex` tables, validates all relevant types before any write, preserves existing Index tables, and retains a legacy `encyclopedia` field unchanged when present. It runs before `Profile:Reconcile()` so missing/invalid versions cannot be masked by the new template.
- New v2 profiles do not create `encyclopedia`; new discovery writes must use `treeIndex`. The legacy field's exact persisted structure is not verified, so semantic conversion to Tree Index is deliberately deferred. Pet Index is an empty schema placeholder; no pet gameplay or ownership was added.
- Reopened FINAL2 candidate: `ChopATree_Phase1_LocalDev_P1A5_Schema_v2_Candidate_FINAL3_20261217.rbxl`. Full Phase 0 suite: **170 PASS, 0 FAIL, 11 SKIP**. Dedicated P1-A4 suite: **18/18 PASS**. Selected source compile: **23/23 PASS**. Actual client/server transport: 10 SwingAxe requests → 2 accepted, 8 dropped, 0 rate strikes; malformed payload rejected/struck and subsequent valid payload accepted.
- Studio used ProfileStore's in-memory mock; Roblox API services were unavailable. No live DataStore, real profile, Roblox cloud save, publish, purchase, receipt, Robux or Creator Hub operation occurred. Eleven live-only tests remain skipped.
- Main published PlaceVersion 44 remains profile version 1 and unchanged. The R3 keepalive gate remains unresolved. No Phase 1 gameplay or map integration was added; map/asset readiness remains a separate blocker.
- Source/evidence package: [[README (P1 Local Dev Candidate)]].


## 2026-12-17 — PR #49 merge and FINAL3 verification refresh

- GitHub PR #49 (`feat: add Phase 1 profile schema v2 migration candidate`) is merged into `main` at merge commit `9e71bfaa2e9bcd3bede3a9c8fc3eb957db451888`. This merges repository source snapshots and documentation only; it does **not** publish or update the Roblox experience.
- Codex's code review completed with no major findings. A separate completed security-review result was not recorded; do not treat the code review as a security certification.
- Reopened the local FINAL3 candidate in Rustudio Android and reran the full Phase 0 suite: **170 PASS, 0 FAIL, 11 SKIP**. Module results: Core 23/0/1, Net 54/0/2, Data 47/0/4, Analytics 28/0/2, Receipt 18/0/2. The new migration-before-Reconcile regression passed.
- Compared all nine candidate Luau source files with the merged `main` source snapshots: **9/9 byte-for-byte matches**.
- Restored `Phase0Tests.Disabled=true`, stopped Play, and saved the local FINAL3 file. Final Rustudio state: Edit mode, `unsaved_changes=false`, local file only (`roblox_place=null`).
- All profile tests used ProfileStore's in-memory mock. Eleven live-only checks remain skipped. No production DataStore, real player profile, Roblox cloud save or publish was used.
- **P1-A4:** implemented and Studio-verified in the isolated candidate; main published PlaceVersion 44 remains unchanged.
- **P1-A5:** v1→v2 schema migration is implemented and Studio-verified in the isolated candidate. Legacy `encyclopedia` data is preserved unchanged. Semantic conversion to Tree Index remains **PARTIAL / pending** because no verified legacy writer or persisted data shape is available. Do not guess the schema or inspect production profiles; a representative non-production fixture is required.
- Phase 1 map/asset readiness and gameplay implementation remain separate open work.

## 2026-12-18 — Phase 1 local candidate: Phase 0 integration and Studio mock isolation

- Preserved the main v44 local audit copy at `/data/user/0/io.github.rippelz.rustudio/files/imports/ChopAtree_MainPlace_v44_PrePhase0Integration_20261218.rbxl` (226,124 bytes; 1,327 instances). Main experience was not changed.
- Opened the existing Phase 1 six-plot candidate and made a separate pre-patch backup at `ChopATree_Phase1_SixPlot_PreMockIsolationPatch_20261218.rbxl` (234,551 bytes; 1,333 instances).
- Found the bundled ProfileStore Studio diagnostic probe calls `DataStoreService:GetDataStore("____PS"):SetAsync("____PS", os.time())`. This probe is independent of the `Data` module's `ProfileStore.Mock` selection and could write to the experience's real DataStore namespace during Studio tests.
- Patched only the local Phase 1 candidate: the ProfileStore diagnostic probe now has a Studio-only `SkipStudioDataStoreProbe` attribute guard. The candidate ModuleScript has `SkipStudioDataStoreProbe=true`; with this guard, ProfileStore enters `NoAccess` in Studio and does not create a live DataStore handle. Production server behavior (`IsStudio=false`) retains the normal Access path.
- Hardened `ServerScriptService.Server.Phase0Tests`: it waits for store initialization and refuses to run unless `Data._test.storeIsMock()==true` and `ProfileStore.DataStoreState=="NoAccess"`. It reports both safety checks and now includes the dedicated P1-A4 rate-strike suite.
- Edit-mode preflight confirmed `usingMock=true`, ProfileStore `NoAccess`, v1→v2 fixture migration and legacy Encyclopedia preservation, malformed migration fail-closed behavior, v2 template fields, and **PlotServiceTests 7/7 MOCK PASS**.
- One-player Studio Play regression on the corrected local candidate completed: **190 PASS / 0 FAIL / 11 LIVE-ONLY SKIP**. This includes Phase 0 (170), safety (2), and P1-A4 (18). Dedicated P1-A4 policy checks were **18/18 PASS**. The 11 LIVE-ONLY checks remain SKIP, not PASS.
- Luau compiler checks for all 24 Script/ModuleScript objects in `ServerScriptService.Server`: **24/24 PASS**.
- Restored `Phase0Tests.Disabled=true`; stopped Play. Saved final candidate at `/data/user/0/io.github.rippelz.rustudio/files/imports/ChopATree_Phase1_SixPlots_Phase0Integrated_Candidate_20261218.rbxl` (235,516 bytes; 1,333 instances). Reopened it in Edit mode; Rustudio confirmed `unsaved_changes=false`, the test runner disabled, the probe attribute present and the code/config retained.
- Current candidate still reports `Players.MaxPlayers=60`; Workspace has no map visuals; `OriginStack_Parked` remains at 1,119 components and was not moved. No six-client test or live persistence test was run.
- **Prior-session DataStore disclosure:** the earlier main-v44 local-copy Studio audit emitted ProfileStore's API-access diagnostic message, which the source confirms follows the `____PS` probe. That diagnostic key was not deleted or modified. The corrected candidate test run suppressed the probe and confirmed mock + NoAccess before player-profile tests.
- No Roblox cloud save, publish, production script edit, player-profile DataStore test, purchase, receipt, Robux or visual-asset operation occurred. Main published PlaceVersion 44 remains untouched.
- Full evidence: [[02 Phase 1 - Core Vertical Slice/04 Reports/Phase 1 Phase0 Candidate Integration and Mock Isolation 2026-12-18]].


> [!important] 2026-12-27 — Phase 1 gameplay service implementation checkpoint (isolated test place v75)
> **Owner work order:** PlotService → TreeService/ChopService → CarryService/BatService → PlantingService/IncomeService. All four batches are installed in the isolated ChopATree_Phase0_Test (PlaceId 122381743902063, UniverseId 10787052135). Rustudio saved **PlaceVersion 75**, Edit mode, unsaved_changes=false. This was a save, not a publish. A pre-Batch-4 copy is preserved at `ChopATree_Phase0_Test_v74_Pre_PlantIncome_20261227.rbxl`.
>
> **Implementation:** six-slot session PlotService with automatic late-model binding; server tree registry/rarity/stat/HP/contributor logic; server SwingAxe validation; stump Dropped/Held/Stored lifecycle, pickup/drop/expiry and confirmed delivery; server bat target selection, safe zones, LOS, cooldown, immunity, ragdoll and knockback; seed/specimen validation and planting; passive income and capped offline credit. The existing Net, Data, Loader, Config and ProfileStore architecture is reused. New services are wired in Main.
>
> **Verification:** 16/16 affected modules compile. Fresh Edit-mode harnesses recorded **76 PASS / 0 FAIL / 0 SKIP**: PlotService 13, TreeService+ChopService 24, CarryService+BatService 21, IncomeService+PlantingService 18. The CarryService suite includes a disconnect-during-failed-delivery regression. Temporary fixtures/harnesses were removed and Config's original ModuleScript identity was restored.
>
> **Acceptance boundary:** these checks are fresh MOCK/STUDIO Edit-DataModel tests, not a Play test. No actual client/server transport, six-player contention, real profile save/rejoin, shutdown, offline rejoin, phone performance or live DataStore test is claimed. Map and modeler assets are not present in this test place. The implementation evidence and exact blockers are recorded in [[02 Phase 1 - Core Vertical Slice/04 Reports/Phase 1 Gameplay Services Implementation Evidence 2026-12-27]].
>
> **Still gated:** ordinary tree spawning has no approved per-biome delay/cap or supplied templates/markers; chopping lacks approved axe reach; stump pickup lacks approved pickup distance and supplied stump/character attachments; bat range/cone and zone tags are absent; planting lacks approved reach, plot models and planted-tree templates; Seed Machine conversion remains deferred; Weather Luck ×1.5/×4/×7 odds and totem spatial radii/anchors are OPEN. The corresponding paths fail closed rather than inventing values.
>
> **Authority:** no new gameplay design decision was made. Approved values were implemented from the active Master Guide/field specs and owner overrides; open values remain open. No production place, profile, DataStore, purchase, product, Robux or visual asset was changed. The detailed evidence is on branch `chatgpt/phase1-services-2026-12-27`; it has not been merged.

## 2026-12-27 — D68 naming checkpoint

- **Changed:** synchronized the six approved biome labels, five selected ordinary Secret names (Autumn Grove Secret remains OPEN), and six Colossal names across the canonical Master Guide and field/content/decision references.
- **Verified:** D64 numeric event contract and mechanics are retained unchanged in documentation; no visual assets or runtime code are part of the naming revision.
- **Not verified:** modeler asset naming/import, game Config/catalog runtime references, spawn integration, map appearance or live gameplay.
- **Repository status:** prepared on `chatgpt/phase1-services-2026-12-27`; PR/merge to `main` pending review.


> [!important] HISTORICAL / AMENDED CHECKPOINT — D92 owner gameplay rules and runtime readiness (2027-01-01)
> **Documentation merged:** D92 was recorded in PR #127. Its Watering Pot, shovel, Tree Index, plot-protection, bat-theft and size-luck rules remain active to the extent not superseded by later decisions.
> **Disconnect clause superseded:** D92's original disconnect-to-inventory wording is superseded by owner-final D96. The current rule is an undelivered Held stump drops into the world at the validated last carrier position/fallback. It is never returned to inventory. If lobby delivery durably committed first, it remains Stored. A disconnect drop itself is not theft.
> **P1-A12 withdrawn:** it was raised under the superseded D92 assumption. Archived Version 80/81 CarryService and Version 84 source call the drop path on PlayerRemoving; this behavior agrees with D96 and is not a defect on that basis. P1-A12 has been removed from active technical debt.
> **Not verified:** current Rustudio source and actual disconnect transaction timing, real persistence/rejoin, session contention/cross-server recovery, six-player integration and mobile performance.
> **Next:** when Rustudio is reconnected, inspect current CarryService against D96 and test leave-while-carrying and leave-during-delivery using isolated data. Do not implement a different disconnect rule.
>
> [!important] 2027-01-01 — D93 additive size-luck stacking
> **Owner-approved rule:** `L_final = L_branch × [1 + (L_weather − 1) + (L_pet − 1) + (L_paid − 1) + (L_event − 1)]`. Branch Luck is the base; external bonuses add above ×1.00. Paid Luck ×2 alone doubles Branch Luck. This supersedes D92's multiplicative stacking interpretation only.
> **Documentation:** D93 synchronized across Master Guide v1.5, Decisions, Field 05 and Field 07 on branch `docs/d93-additive-size-luck-stacking-2027-01-01`. Worked example and normalized size distribution were checked. PR #129 merged into main at `5781136259d55a76e3bfebfdc24863528820a8d0`.
> **Not verified:** runtime code/provider integration, watering-time snapshot, displayed odds, persistence and Studio/Play behavior. Rustudio is disconnected. No code, Config, schema, DataStore, place, asset or live setting changed.
> **Next:** reconnect Rustudio and inspect current size-roll service and provider dependencies before any runtime patch.


> [!important] 2027-01-01 — D94 additive mutation income / Pre-planted lifecycle clarification
> **Changed:** Master Guide v1.5, Decisions D94, Field 03/04/05/07/08/09/13/15, offline economy model and focused tests, and detailed D94 calculation report. Separate branch: `docs/d94-additive-mutation-income-2027-01-01`; PR #130 merged into main at `649096f4788ef15566215426db93117cffd0f0ab` on 2027-01-01.
> **Automated verification:** Economy non-combat workflow run #38 passed Python 3.12 compilation, `economy_model.py --no-sim` integrity checks and `test_economy_noncombat.py`. Progression workflow run #47 passed compilation, integrity checks and focused tests; 200-seed progression report was still in progress at checkpoint.
> **Decision:** ordinary mutation bonuses stack additively above ×1.00: `MutationFactor = 1 + Σ(m_i − 1)`. Existing 14 mutation values remain unchanged. Full ordinary tree modifier remains capped at ×40 after rarity, size, mutations and totem. D93 size-luck stacking remains separate and unchanged. Celestial/Colossal income remains under C61.
> **Owner clarifications recorded:** one copy per mutation type; distinct successful mutations remain permanently attached; new mutations can only be applied during Pre-planted incubation; watering closes mutation eligibility; repeats for an existing mutation are ignored. Planting permits any valid ground point on the player's own plot only, not walls, outside, lobby or non-ground. Tree Index remains species-only under D92. Notorious eligibility remains two qualifying stump steals before delivery, but its mutation is attached at first Pre-planted entry to comply with the mutation window.
> **Calculation:** full 14-mutation additive factors Common–Secret = ×9.85/×10.55/×11.25/×11.95/×12.65/×13.35. Former multiplicative full-stack factors = ×292.69/×378.71/×483.39/×609.58/×760.33/×939.03 before cap. D94 cap incidence across 28 size/totem combinations = 9/12/18/25/28/28 by rarity; old product hits cap 28/28 at every rarity. Worked Tier 3 Rare Large Gilded+Breathfire+Windborne = 1,378.125 Coins/s before display rounding.
> **Verification:** deterministic arithmetic and full-catalog upper-bound checks prepared for 168 rarity/size/totem states. Python 3.12 GitHub Actions checks are pending PR. No test is claimed PASS until CI evidence is read.
> **Not verified:** mutation providers and strike timing, HUD, planting bounds, watering lock, income integration, persistence, cross-server/player races, six-player integration, mobile performance or LIVE behavior.
> **Boundary:** no Luau, Config, profile schema, DataStore, live player data, assets, Roblox place, Rustudio save/publish or production setting changed. PR #130 subsequently merged; this dated checkpoint's unmerged status is historical.
> **Next:** inspect D94 PR and CI result; owner review before merge. Runtime implementation remains a separate approved task.


> [!important] 2027-01-01 — D95 mutation guard and incubation HUD implementation requirements
> **Owner direction:** the server must check a Branch's acquired mutation set before another chance roll. A type already acquired is rejected before RNG and cannot be rolled again for that specimen. Different mutation types can accumulate. The incubation Branch must display its current mutation list in a right-side HUD/label, following the supplied Grow a Garden reference's information purpose and placement direction.
> **Required implementation:** serialize same-specimen/same-type attempts; retain successful distinct mutations through growth and rejoin; make mutation application and watering share one non-yielding state boundary; persist through the existing session-locked writer; show server-truth HUD state; calculate D94 income from each committed type once; validate owner/state/range; keep the HUD readable and non-obstructive on mobile.
> **Changed:** added D95 requirements to Master Guide v1.5, Decisions, Field 03 and Dev Log; added the detailed D95 implementation contract and acceptance matrix under Phase 1 Reports. PR #131 merged into main at `94045bb936b3d04cf8f7384b8bcdb546b7728c8b` on 2027-01-01; the detailed implementation contract is now in main.
> **Verified:** GitHub accepted the D95 documentation writes on the feature branch. Relevant AI operating and engineering guidance was retrieved.
> **Not verified:** Rustudio is disconnected/backgrounded, so current place version/source/unsaved state are unknown. No runtime implementation, Luau compile, MOCK/STUDIO/INTEGRATION/LIVE test, profile persistence, mobile HUD or multiplayer race has been verified.
> **Boundary:** documentation only. No Luau, Config, profile schema, DataStore, player data, assets, place, live setting, save, publish or production action changed.
> **Next:** reconnect Rustudio and inspect current place plus the backend candidate source before implementing D95. Use isolated profiles and owner-operated Play for tests.


> **Candidate-source review:** read-only inspection of `gameplay/version-84-backend-foundations-2026-12-31` found no mutation provider/application service; PlantingService normalization only cleans existing mutation lists; WateringService has no shared mutation-commit lock; IncomeService still multiplies mutation factors (pre-D94); ProfileSchema already validates planted mutation records. These findings apply only to the candidate branch, not the current disconnected Rustudio place. No source was edited.


> [!important] 2027-01-01 — D96 final disconnect rule and D97 weather/mutation balance
> **D96:** owner-final. An undelivered carried stump drops into the world on disconnect; it is never returned to inventory. A prior durable lobby delivery remains Stored. Disconnect drops are not thefts. P1-A12 is retired.
> **D97:** ten-minute hourly weather structure: first 10 minutes Bloodmoon, then five 10-minute ordinary-weather slots. Ordinary candidate chances are Galewind 31.3080339%, Midas Rain 14.5862069% and Thunderstorm 7.20%, with rare-weather priority. Five mutation checks occur at elapsed minutes 0, 2, 4, 6 and 8; each is 8.183%, with at most one success per player per weather window and retry after a failed check. The 3.2776 expected weather windows/hour produce the preserved 1.1388 expected player strikes/hour.
> **Changed:** Master Guide, Decisions D96/D97, Fields 04/07, Systems S4/S15/S16, Economy Values, Technical Debt Register and D95 report. Added the D97 Weather Duration and Mutation Strike Probability calculation report under Phase 1 Reports.
> **Not verified:** current Rustudio source, WeatherService, mutation providers, persistence, HUD, mobile behavior or multiplayer races.
> **Boundary:** documentation only. No Luau, Config, DataStore, place, assets, live settings, player data, save, publish or LIVE test changed.
> **Repository:** D95 PR #131 was already merged externally to main at `94045bb936b3d04cf8f7384b8bcdb546b7728c8b`. D96/D97 follow-on work is on `docs/d96-d97-final-disconnect-weather-2027-01-01`; PR #132 merged into main at `8718a3737d3556e6c71fed55a64bd4fbec44007d` on 2027-01-01.
> **Next:** later inspect the current Rustudio place against D95-D97 and verify with isolated data and owner-operated Play.

> [!important] 2027-01-01 — C43/C47/C48/C61 Colossal and size-luck closeout
> **Owner confirmations:** C43 is resolved by D93's normalized dynamic size-probability formula. C47's fixed HH:00–HH:30 event window and unfinished-battle cleanup are owner-approved for implementation. C48's common 600× ordinary-tree HP formula is owner-approved for implementation. C61's D84 Colossal mutation product and ×80 complete-modifier ceiling are owner-approved.
> **Balance review:** 600× yields 15/20/30-minute matched-axe group times for 4/3/2 players at 50% uptime. The proposed 800× alternative yields 20/26m40s/40m and was rejected. D84's nine-hour Tree of Life baseline expected modifier is ×17.0587. After applying the ×80 cap per specimen before averaging, one Stormbark yields expected modifier ×61.3643 (~6.14M Coins/s; 18.63% of size rolls cap), while one Crimson yields ×74.5071 (~7.45M Coins/s; 74.53% cap probability). The raw all-14-type mutation product is ×939.0332 and reaches ×80 at every size.
> **Changed on correction branch:** Master Guide v1.5, Decisions D64/D84/D85/D86, Conflicts C43/C47/C48/C61, Fields 03/05/07, Economy, D84 math tests, both economy CI workflows and a detailed calculation report. The obsolete per-variant HP factors and stale OPEN/proposed text are superseded.
> **Verification:** PR #133 non-combat workflow run #40 passed compilation, integrity checks and 92 unit tests. Progression workflow run #49 passed compilation, integrity checks, focused tests and its 200-seed model report. No live telemetry or Roblox Play test is claimed.
> **Not verified:** Colossal runtime implementation, UTC cross-server scheduler, cleanup under real server lifecycle, mutation provider persistence/acquisition frequency, live economy pacing, physical event model/map fit and mobile/multiplayer integration.
> **Boundary:** documentation, tests and CI workflow only. No Luau, Config, profile schema, DataStore, player data, assets, Roblox place, Rustudio save/publish, live settings or LIVE test changed.
> [!important] 2027-01-01 — D84 per-specimen cap calculation correction
> **Correction:** PR #133's D84 formula and ×80 ceiling are unchanged. Its first expected-payout examples applied `min(80, …)` after averaging the size factor, which is not valid when only some size outcomes cap. The ×80 ceiling must be applied to each rolled-size specimen first; then multiply each result by its actual size probability and sum.
> **Correct expected payouts:** at nine-hour Branch Luck with no active D93 external size-luck source at watering, Tree of Life baseline expected modifier is ×17.0587. One Stormbark: size modifiers ×42.50/×63.75/×80/×80, expected capped modifier ×61.3643 (~6.14M Coins/s), 18.63% cap probability. One Crimson: ×58.4375/×80/×80/×80, expected capped modifier ×74.5071 (~7.45M Coins/s), 74.53% cap probability. All 14 distinct mutations reach ×80 at every size; raw product ×939.0332.
> **Changed:** Master Guide, Decisions D84, Conflict C61, Fields 03/07, Economy, D84 math tests and the Colossal balance report on `fix/d84-per-tree-cap-expectancy-2027-01-01`.
> **Verified:** deterministic calculations independently recomputed. PR #134 non-combat workflow run #41 passed compilation, integrity checks and 93 unit tests, including per-size cap ordering and Woodland next-biome comparison. PR #134 progression workflow run #50 has passed compile, integrity and focused tests; its 200-seed report is still running. This report is non-blocking for the focused D84 formula suite; the previous run #49 completed successfully on the same unchanged progression model.
> **Not verified:** mutation-acquisition frequency, live payout distribution, Roblox runtime, profile persistence and live-player economy pacing remain unverified.
> [!important] 2027-01-01 — C43/C47/C48/C61 and D84 payout correction merged
> **Merged:** PR #133 → `05b4777ec991635066e7d828a2484c0f97d57d13`; PR #134 → `ab0572c4b95d7998f0f446ab4f33a2b4c3d4226e`. `main` contains both decision/documentation synchronization and the per-specimen D84 cap expected-payout correction.
> **Verified:** PR #133 non-combat workflow #40 passed (92 tests); progression workflow #49 passed compile, integrity, focused tests and 200-seed model report. PR #134 non-combat workflow #41 passed (93 tests). Progression workflow #50 passed compile, integrity and focused tests; its 200-seed report remained in progress at this checkpoint. The D84 formula tests include cap-before-averaging and cross-biome comparison cases.
> **Correct D84 expected values:** Tree of Life baseline ×17.0587; Stormbark expected capped ×61.3643 (~6.14M Coins/s; 18.63% cap probability); Crimson ×74.5071 (~7.45M Coins/s; 74.53% cap probability). Assumes no active external D93 size-luck source at accepted watering. All 14 mutations cap at ×80 for every size.
> **Not verified:** Colossal scheduler, UTC synchronization, unfinished-event teardown, mutation-provider persistence/acquisition frequency, live economy pacing, model/map integration, six-player completion patterns and mobile performance.
> **Boundary:** documentation, Python tests and workflow trigger paths only. No Luau, Config, profile schema, DataStore, assets, Roblox place, Rustudio save/publish, live setting, player data or LIVE test changed.