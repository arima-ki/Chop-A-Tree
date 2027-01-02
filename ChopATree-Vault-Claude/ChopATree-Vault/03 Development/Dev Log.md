# 2026-12-31 — D80 economy and Field Directory authority synchronization (ChatGPT / GitHub)

## Scope

Correct the documentation conflicts after securing the isolated Rustudio Version 80 source baseline. This was a documentation-only task.

## Changes prepared

- Updated the active Master Guide v1.5 with D80's 10× tier-income rule, D80 axe/expansion/totem prices and explicit note that Speed Upgrade prices are not rescaled. Clarified the D81 paid Luck interaction (paid Luck ×2 doubles natural Branch Luck before comparing weather/pet inputs), and the D84 rolled-size Colossal comparison.
- Synchronized the affected Field Directory pages and index, including Field 05's stale C59 OPEN sentence.
- Corrected dependent income examples and current references in Economy.md.
- Marked Economy Values and pre-D80 simulation/price outputs as historical.
- Kept D75 pet roster/restock/hatch rules and D52 Coin-pack formula/price points intact, while marking D75 egg bands, D52 worked examples and proposed pet-equip prices as pending D80 recalculation. Updated Field 07 and Field 13's stale highest-source wording to match D81.

## Evidence and boundaries

- D80 decisions already present in Decisions.md are used as the authority; no new economy values were invented.
- Version 80 source baseline remains separately archived on `baseline/rustudio-version-80-2026-12-31`, commit `aa2e0020469e1782fb6c9c6aac19bdd66cc1b2db`.
- Documentation writes are prepared on `docs/d80-economy-and-field-authority-sync-2026-12-31`, based on main `2761115c7c7bd879c92d9dcf76ff9ff18c41446c`.
- No Rustudio source, Config, place version, profile schema, DataStore, player data, assets, live settings or published experience changed.
- No gameplay, persistence, purchase, integration, mobile-performance or LIVE test was run.
- Post-D80 economy model calculations and independent review remain OPEN. D80's earlier model test record is not a test rerun in this task.

## Current status

Documentation corrections are committed on `docs/d80-economy-and-field-authority-sync-2026-12-31`. PR #122 later merged into main at `ead25ac8887d3fe8cdc08a4fb166498347a8d614` on 2026-12-31. GitHub read-back and comparison verify 21 documentation files changed on the branch. `main` remains at `2761115c7c7bd879c92d9dcf76ff9ff18c41446c`; the immutable Version 80 baseline remains at `aa2e0020469e1782fb6c9c6aac19bdd66cc1b2db`.

# D79 — Steal a Stump / Branch identity (2026-12-29)

**Owner-approved:** the official title is Steal a Stump; the plantable item is Branch. The existing 3-second stump conversion, specimen identity/provenance, Pre-planted waiting stage, Branch Luck (same D77 formula), Watering Pot, size roll, reveal, mutation, shovel, income, offline and Tree Index behavior remain unchanged. Current gameplay assets are owner/modeler supplied. This GitHub documentation update does not change Roblox code, ProfileSchema, DataStore, place version or published experience. Version 80 runtime remains pre-D79 and requires complete source export plus an isolated versioned migration review before Branch implementation.

---

# 2026-12-29 — D77 amended: C58-C60 tree reveal, shovel and persistence approved (ChatGPT / GitHub)

## Owner-approved specification

- **C58 silhouette roll:** accepted WaterSeed durably commits one server-generated size result before presentation. Sequence: 2.0-second water pour; 2.4-second decelerating four-silhouette reel; stop exactly on saved result/show label; enter Growing and start income; 1.2-second full-tree reveal. Labels: Small 2× BIG!, Medium 4× BIG!, Large 7× HUGE!, Gigantic 10× GIGANTIC!. These are display labels only; existing size odds and income multipliers are unchanged. No second RNG roll. Reduced-motion/static fallback shows the same result. Modelers supply visuals/animation.
- **Reference video:** 1000092702.mp4 is 43.03 seconds, 576×1024 at 30 fps. The relevant reveal visibly contains a central light/ring contraction, narrow flash and tree reveal. Intermediate silhouette frames cannot be individually distinguished at the captured resolution; the silhouette cycling itself follows the owner's written description. Other game's rarity, 1/n odds, luck, XP, currency and reward rules are excluded.
- **C59 permanent shovel removal:** Pre-planted Seed and Growing tree may be removed. No seed, stump, coins, refund, rollback or restoration. Capacity frees; Tree Index history persists. Watering is locked. If WaterSeed and Shovel race, the first durable transition wins.
- **C60 profile accounting and recovery:** per specimen logical fields are OnlineSeconds, actual OfflineSecondsCredited capped at 28,800, LastCheckpointAtUnix; in Watering save AcceptedAtUnix, LockedLuckValue, LockedLuckSource and RolledSize; on Growing save the Growing timestamp. Ready/session-locked connected time accrues at 100%, idle counts; every seed accrues independently. Clean leave flushes online seconds. Rejoin credits elapsed time from the last successful checkpoint as offline at 30% formula rate, limited to the remaining eight-hour cap. Unknown crash gap is conservatively offline. Use the existing single session-locked writer; staggered dirty-gated autosave, existing save-soon on Watering/Growing/removal, leave release and parallel BindToClose. No per-second writes, new DataStore or client-provided time.
- Watering lock/result must be durably saved before presentation begins or success is acknowledged. Recovery completes Growing from the stored result with no reroll/full reel replay. Shovel destruction is acknowledged only after durable save; ambiguous writes retry same idempotent transition and cannot resurrect destruction.
- Historical 2026-12-29 state: D77's Branch Luck and Colossal lifecycle were active; C61 was OPEN at that date. D93 later superseded highest-source-only size-luck stacking, and D84 later resolved the C61 Colossal mutation product and ×80 ceiling.

## Research and engineering basis

- AI Agent Vault/Complete Agent Optimization operating rules; Roblox DataStore Safety, System Builder and Secure Remotes skills.
- Knowledge references: Saving Correctly—Autosave and BindToClose; Session Locking and Profile Libraries; Data Schema Design and Migrations; UI Motion Language and Timing; Onboarding and FTUE.
- Principles applied: one session-locked profile writer, save checkpoints rather than per-second writes, no client clocks, no yields between validation and state commit, idempotent recovery, animation presentation separate from authoritative outcome, interruption/reduced-motion fallback, low-end phone validation.

## Changed

- Amended Master Guide v1.4, Field 05, Data and Remotes, Systems, Decisions D77 and Conflicts C58-C60.
- Updated Field 15 UX/analytics, animation/production standard, Modeler Handoff and Reference Study.
- Added the C58-C60 implementation contract report and updated Phase Tracker/Script Registry.
- D76 remains a separate pending proposal and is not approved by this entry.

## Verification / boundaries

- All changed documents were re-fetched from branch docs/d77-c58-c60-tree-roll-and-persistence-2026-12-29 after writes.
- Documentation only. No Rustudio source or current Explorer tree was inspected; no Luau, Config or physical ProfileSchema changed. No DataStore migration, player data, assets, animations, VFX, live configuration or Roblox place was changed.
- No compile, MOCK, STUDIO, INTEGRATION or LIVE test was run. C58-C60 are approved/ready-to-implement design contracts, not implemented or verified runtime behavior.
- Before coding, inspect actual Phase 1 inventory tool service, ProfileSchema/ProfileStore, profile writer and remote list. Map logical fields to the existing schema; only then plan any additive versioned migration and isolated tests.

# 2026-12-29 — D77 Watering Pot and Pre-planted Seed lifecycle approved (ChatGPT / GitHub)

## Approved design

- Every player has exactly one fixed Watering Pot in inventory immediately upon joining. It is neither purchasable nor upgradeable.
- Seed conversion remains the existing 3-second stump-to-seed process. Placing the resulting seed in the player's own plot creates the **Pre-planted Seed** stage; no automatic growth begins.
- The Pre-planted Seed HUD shows tree name, rarity, acquired mutations and current luck multiplier. Seed-age luck increases with elapsed time in this stage, including offline time, and remains until watering.
- Mutations can be acquired only during Pre-planted Seed. Multiple distinct types can accumulate; watering locks the set and ends mutation acquisition.
- Successful watering captures the current size-luck value, rolls size exactly once and immediately starts growth. The previous planting-time size roll and bottom-to-top layered-slice system are superseded. No top-to-bottom slice system is approved.
- Tree Index species discovery is recorded when the qualifying returner places the seed into Pre-planted Seed. Each distinct mutation is recorded when it is applied during that stage. D67 qualifying-returner provenance and D46 counting/milestone rules remain.
- Added OPEN items for time-luck formula/cap, Watering Pot reuse/refill/capacity/cooldown/equip behavior, target selection/offline mutation timing, Colossal compatibility, size labels/growth presentation, Pre-planted Seed shovel behavior and income-start timing.
- Preserved the pending, unapproved D76 pet-incubation proposal. This new watering mechanic is D77.

## Documentation and verification

- Updated the Master Guide and detailed field specifications, Index/HUD, Systems, Data and Remotes, Decisions, Conflicts, UX, Modeler Handoff, animation/production standard, and supporting reference notes.
- Marked the old bottom-to-top Tree Growth Vision as superseded rather than retaining it as active guidance.
- Documentation-only work on branch `docs/pre-planted-seed-watering-system-2026-12-29`. No Luau scripts, Config, physical DataStore schema, player data, visuals, animations, VFX, live configuration, or published place changed.
- Re-read each updated GitHub file after its write. No Roblox runtime, Studio, integration, persistence or LIVE test was run. Implementation remains unverified.

# 2026-12-28 — D75 ordinary Egg Shop and pet system approved (ChatGPT / GitHub)

## Approved design

- Approved the six ordinary egg coin-price bands and independent per-player hourly stock probabilities:
  - Wild — 600–1,800 Coins; 100%.
  - Enchanted — 75,000–225,000; 60%.
  - Ancient — 9,375,000–28,125,000; 30%.
  - Primal — 1,171,875,000–3,515,625,000; 15%.
  - Mystic — 146,484,375,000–439,453,125,000; 7.5%.
  - Eternal — 18,310,546,875,000–54,931,640,625,000; 3%.
- The price bands are 10–30 minutes of passive income from one matching-tier Common Small tree. One exact fixed price within each band remains unselected.
- Restock rolls are independent by egg tier and player, use server UTC hourly checkpoints, persist as at most one pending unit per tier and never expire. Offline missed checks use the cumulative chance equivalent but can create at most one unit per egg tier. There is no shared first-come-first-served shelf, paid restock or countdown pressure.
- Approved the full 30 ordinary pet roster, rarity mappings, signature passives/check chances/cooldowns/effects, mutation factor values, bonus-trait rules, egg hatch distributions and two-passive calculations from the owner-approved Pet Passive Design Research Draft v0.1.
- Added the owner decision as D75 and synchronized Master Guide v1.4, Field 13, Field 09 and Economy. Also aligned the Pet Index, Content Registry, engineering-readiness guide and Phase Tracker.
- Confirmed that the existing Coins wallet remains the only currency. Because Coin Developer Products can supply the same Coins spent on eggs, ordinary egg hatching is a Paid Random Item. D75 requires numerical stock/hatch odds disclosure and PolicyService restriction handling. Restricted accounts are blocked with a clear message; lookup failure fails closed. Pet trading and paid egg rerolls/restocks/odds boosts are not approved.
- Bloodmoon Egg remains separate under D74; its own egg/pet design values remain open.

## Boundaries and verification

- Exact single purchase price within each approved band, the selection weights among Quickened/Focused/Resonant/Lasting bonus traits, pet equip capacity, inventory capacity/overflow, duplicate handling and hatch presentation/duration remain open. The approved PDF gives the rarity-specific chance of receiving any bonus trait but not the distribution across trait types.
- Mutation-passive pre-growth target state and the later Tree Index event require separate seed-lifecycle integration.
- Owner/modelers provide egg/pet visual assets. Egg Shop UI remains not approved.
- No Watering Pot system or new seed-growth trigger was added.
- Documentation-only work. No Rustudio code, Config, profile schema, DataStore, UI, assets, live economy, purchase product, place version or publication was changed. No compile, MOCK, STUDIO, INTEGRATION or LIVE test was run.

---

# 2026-12-28 — D71 map-source reset and repository alignment

- Owner approved a completely new map built from a clean Blender scene under Modeler Handoff v1.7.
- Owner rejected both former map GLBs: `ChopATreeTest_Map.glb` and `ChopATreeTest_Map_REPAIRED_launch_6biomes (1).glb`. They are retired from current use and removed from the current repository tree; Git history is preserved.
- Canonical Master Guide v1.4, Field 01, Decisions and the map-dependent field specifications/standards/index were aligned to D71. The map modeler index and Phase Tracker now point to the clean Blender blockout workflow.
- The current base-map delivery excludes shop buildings, seed machines and hauling stations. Their separate D53/D65 owner/modeler asset decisions remain scheduled; this exclusion does not cancel them.
- **Current status:** documentation and asset-source cleanup only. No new Blender scene, map model, GLB export, Roblox import, placement, collision test, Play test, mobile test or publish was performed. The neutral blockout and measured area report remain the next owner/modeler deliverables.
- Old GLB audits and integration reports remain historical evidence and must not be used as current geometry, coordinate, hierarchy or anchor sources.

---

# 2026-12-28 — D70 plot expansion pricing calculation (ChatGPT / Rustudio / GitHub)

- Researched public descriptions of Grow a Garden's permanent ordered land expansions and Steal a Brainrot's rebirth-linked capacity/floor milestones. Adopted the transferable pattern only: ordered permanent capacity growth with later steps priced against broader player progression. Did not copy their currencies, rebirth/reset requirements, wait timers, Robux skips or floor rules.
- D70 calculated candidate prices against the Chop A Tree axe/biome progression: **240K, 240K, 90M, 110M, 23B, 4.1T, 700T, 790T** for the eight +4 capacity upgrades.
- Pricing uses fully planted Common Small baseline income, with stage anchors T2/T2/T3/T3/T4/T5/T6/T6 and target affordability of 4/4/6/6/8/10/12/12 minutes. At T2–T5 the raw cost is capped at 25% of the next axe price; Tier 6 has no next axe. Prices are rounded half-up to two significant figures. This is a pricing benchmark, not a hard axe unlock. Higher-quality specimens can make the same static price affordable sooner.
- Total full expansion cost is **1,494,123,200,480,000 coins**. Added-tree payback ranges from 8 minutes for U1/U2 to approximately 107.9 minutes for U8, assuming all four new positions are filled with Common Small trees at the stage rate.
- Updated the canonical Master Guide §5.4, Field 05, Field 09, Decisions (D70 calculation candidate), Economy Values, Economy Engineering Foundation and historical Simulation Results warning. The previous `3,000,000 × 1.9^n` curve is superseded.
- Updated the calculation-only Python model to derive/check the eight prices, enforce the early next-axe affordability ceiling, and simulate expansion purchases beyond Amber for measurement only. Added tests for the exact schedule, half-up rounding, price caps and payback. No purchase transaction code, coin deduction, remote, UI, timer, Robux option, or hard progression gate was added.
- Added the same eight prices as data-only `Config.Planting.ExpansionPrices` in the isolated test place. Rustudio Luau compile PASS; Edit DataModel formula check verified all eight prices, stage capacities, affordability and payback, and total cost.
- **Python CI update:** The first D70 run exposed two stale 36-tree sensitivity-report keys; corrected in commit `ee46a584d749afa7d475b56fcda18f46cee027a3`. On the corrected model, Actions run #20 completed Python 3.12 compilation PASS, economy model integrity checks **62 PASS / 0 FAIL**, and repository non-combat tests **68 PASS / 0 FAIL**. The separate progression workflow on the explicit expansion-only continuation revision passed compile, integrity checks and unit tests; its 200-seed progression report remains IN PROGRESS. The normal axe scenarios retain their Amber stop condition; only the dedicated expansion timing scenario continues to measure U7/U8. No model timing output is claimed until that step completes. No Play session or live player test was run.
- D70 numbers are a calculated candidate under the owner's request; final review/balance calibration remains open. The purchase process remains explicitly deferred.

# 2026-12-28 — D69 plot capacity and free-placement implementation (ChatGPT / Rustudio / GitHub)

- Owner approved D69: 8 starting planted trees; 8 expansion upgrades, each adding 4; 40 maximum per plot. Planting remains free placement on clear valid ground inside the player's own plot; no fixed planting pads. The previous 4-to-24 progression is superseded.
- Updated the canonical Master Guide v1.4, Field 05, Field 09, Field Directory index, Decisions (D69) and Economy Values. Old expansion prices are superseded; replacement prices remain OPEN pending recalibration against expected player income and separate owner approval. Existing economy simulation outputs that used 4-to-24 capacity are now explicitly historical.
- Updated isolated test-place Config and PlantingService. Config now uses 8 base capacity, +4 per expansion and 8 gameplay upgrades. ProfileSchema was deliberately left unchanged: its existing maximum of 10 remains a legacy validation ceiling so older stored expansion levels are not rejected. PlantingService clamps legacy levels 9–10 to effective capacity 40.
- Hardened free placement so the entire rotated planted-tree footprint must fit inside the plot bounding box, not just the requested center point. No map geometry, plot model, tree model, UI, animation or VFX was created or changed.
- Added D69 regression checks for all nine capacity states, legacy level-10 compatibility, non-grid free placement and rejection when a tree footprint would cross the plot boundary.
- Saved isolated `ChopATree_Phase0_Test` (PlaceId 122381743902063; UniverseId 10787052135) as PlaceVersion **79**. Save only; not published. Created a pre-change local backup at `ChopATree_Phase0_Test_v76_Pre_D69_PlotCapacity_Backup_20261228.rbxl`.
- **Compile:** Config, PlantingService, PlantingServiceTests and unchanged ProfileSchema — **4/4 PASS**.
- **Edit DataModel tests:** all capacity states 0–8 and legacy level 10 PASS; PlantingServiceTests **12 PASS / 0 FAIL**. Test fixtures and the temporary PlantSeed remote were removed. No Play session was started.
- **Not verified:** real PlantSeed remains fail-closed because PlantReachStuds is not approved/configured; physical plot Models/bounds and planted-tree templates are absent; actual plot geometry, client planting UI, purchase handling, six-player contention, mobile performance and real persistence remain unverified.
- Expansion purchase/coin charge was intentionally not enabled: D69 left the new price schedule OPEN. The previous 3,000,000 × 1.9^n formula must not be reused. No live economy, player profile, DataStore, product, Robux or production setting was touched.
- Updated the calculation-only economy model to use the D69 8/4/8 capacity, 36-versus-40 sensitivity scenarios and a fail-closed OPEN expansion-price schedule. The simulation explicitly excludes expansion purchases until prices are approved; old 4-to-24 price-based outputs are marked historical. Added a focused non-combat regression test; GitHub Actions verification is pending.
- Exported a focused exact v79 source delta (Config, PlantingService, PlantingServiceTests) and implementation evidence to the current GitHub branch. PR #96 was subsequently merged into main at `d130a51e0a4ba8f83d6eda3c01952efbe6db0df4`; D70 is isolated in draft PR #97. This is not a full Phase 1 source export and does not claim Main or every service was archived.

# 2026-12-27 — Repository audit and modeler handoff review (ChatGPT / GitHub)

- Read-only review of `main` after PR #94 merge (`4a4daa2a293050abe5b46837bbeb25d1d9b12bd3`): repository structure, current design/field docs, Phase 1 evidence, script registry, asset manifests, modeler reference folders, source mirror notices and GitHub workflows.
- Confirmed the approved D68 names are in canonical sources. Confirmed the approved launch world remains six biomes and six plots; an older top-view image depicting eight plots is superseded by the later six-plot owner requirement.
- Reconciled the production asset handoff agreement with already-approved D53/D65 scheduling: six seed-conversion machines, six corresponding hauling stations, and four shop building placements are modeler-owned schedule items. This does not claim assets exist or that shop UI is approved.
- Corrected the four map-reference paths in `asset_file_inventory.csv` to the current GitHub filenames while retaining their existing sizes and Git blob hashes. No image or GLB binary was renamed or modified.
- Added a repository root README and a modeler-specific handoff index. The index records actual binary references, current D68 public-facing names, the six-plot authority, the GLB/import caveats and missing visual-reference categories.
- Updated Phase 1 and continuity records to recognize PR #94 as merged and to keep v75 source-export status explicit.
- **Major open gaps:** the seven v75 service source files and current Config/Main are not exported as a matching versioned source snapshot; the repaired GLB is not Roblox import/scale/collision/mobile acceptance evidence; the checked-in anchor inventory lists 21 Tier 1 markers only and no six Colossal anchors; tree-growth slice count/layout/timing/easing/hierarchy is open; tree/biome, seed-machine, hauling-station, Tree Index, Player GUI and other reference folders contain no actual images.
- **Public-repo licensing risk:** the repo contains a partial mirrored LihFolk knowledge/optimization library. Its checked-in licenses restrict redistribution of notes/skills in whole or substantial part without written permission. No mirrored content was removed or altered; the owner must confirm the rights/permission before further distribution.
- **Verification:** repository/documentation review and manifest checks only. No Luau source, Config, Rustudio place, GLB, image, model, animation, VFX, player profile, DataStore, purchase, live configuration or published version was modified. No Play, import, compile, persistence or mobile performance test was run.
- Changes are isolated on `docs/repo-audit-modeler-handoff-2026-12-27` pending PR review. `main` is unchanged by this audit branch.

# 2026-12-27 — D66 lobby reciprocal exchange and D67 Tree Index qualification (ChatGPT / GitHub)

- Recorded D66 as an owner-approved design concept: after S6 auto-storage, a player may public-drop one already-Stored stump in the safe lobby and another player may claim that same unique specimen. Repeated separate one-stump handoffs can be player-directed reciprocation; the game does not match offers or guarantee a return stump.
- Added C52 for unresolved drop-zone, claim/reclaim, inventory-full, expiry/cleanup and recovery of an already-Stored lobby floor-drop specimen after server close/rejoin (not a Held stump disconnect; D96 governs carried-stump disconnects), and warning/confirmation UX. The exchange remains design-only and is not part of the current Phase 1 implementation slice.
- Recorded D67: Tree Index progress is triggered only when the same player who carried the specimen from a biome into the lobby converts it into a seed and successfully plants it. Lobby floor-drop/claim does not transfer Index eligibility; a claimant may still plant the specimen for normal gameplay/income.
- Updated the Master Guide, Decisions, Conflicts and Superseded, Systems, Economy, Content Registry, Tree Index UI specification, Data and Remotes, Field Directory index, Field03, Field04, Field05, Field11, Field15, Phase 1 implementation plan, Phase Tracker and Dev Log.
- **Verification:** documentation-only. No Rustudio code, Config, DataStore, player profile, asset, product, live setting or published place changed. No compile, Play, integration, persistence or LIVE test was run. Exact C52 behavior remains unimplemented and unverified.

---

# 2026-12-27 — D65 asset-schedule correction to D36 (ChatGPT / GitHub)

- D65 partially supersedes D36's original asset deferral: the owner/modeler schedule now includes one seed-conversion machine in front of each plot/base under D4 and the corresponding hauling station on the opposite side, as required for the approved first-session chop-to-plant path.
- D53's four shop building placements remain scheduled by the owner/modelers; shop UI remains not approved. D38 continues to reserve all model creation/import/placement to the owner and appointed modelers.
- Updated Master Guide §8.3/§11.1, Decisions D36/D65 supersession, Conflicts C49 references, Field05/Field06, Phase 1 implementation plan, Phase Tracker and Content Registry. Existing machine conversion duration remains 3 seconds; no system values changed.
- No assets were created/placed or verified. No Rustudio code, Config, place, DataStore, player profile, product, purchase or live-player state was changed. No compile, Play, integration, save or publish was performed.

---

# 2026-12-27 — D65 first-session onboarding, social progression and documentation reconciliation (ChatGPT / GitHub)

- Recorded D65 as an owner-approved design direction: first-time lobby spawn facing the biome gate; visible starter Basic/wooden axe, free bat and inventory; highlighted Axe selection with server-confirmed equip; one pointer to the first available Mossroot tree; required chop, stump pickup/carry and existing lobby auto-storage; plot → existing 3-second seed conversion → first planting; tutorial completes only after server-confirmed planting.
- D65 partially supersedes D36's asset deferral: one seed-conversion machine in front of each plot/base under D4 and a corresponding hauling station on the opposite side are now in the owner/modeler placement schedule for the first-session path. The hauling station becomes the first optional exploration prompt after planting; four shops, Tree Index and Pet Index remain optional discovery tips rather than a compulsory tour. Physical assets/placement remain owner/modeler work under D38 and are not verified placed or integrated.
- Approved the social-progression goal of making planted trees visible on normal plots, with visitors able to inspect truthful rarity and server-calculated passive income/second. Exact inspection UI remains open. No physical pedestals are restored (D59 remains rejected).
- Corrected D64-era contradictions: Master Guide opening summary, D49 Celestial factor description, ordinary Seraph Haven Secret species row; Decisions D49 wording; Conflicts D58/D63 historical schedule text; Content Registry's old seven-outcome/OPEN paragraph; Field04's old configurable/seven-outcome spawn clock; and Field15's rejected pedestal asset line.
- Recorded C49 lobby stump floor-drop/player trade as an OPEN proposal, not approval; existing S6 auto-storage remains active. Recorded C50 first-plant Large/Gigantic bonus as OPEN; existing size odds remain active. C51 records first-target availability and timing as implementation dependencies.
- Synchronized the Master Guide, Decisions, Conflicts and Superseded, Content Registry, Systems, Field Directory index, Field01, Field04, Field05, Field06, Field11 and Field15. Analytics funnel now includes server-confirmed first Axe equip.
- **Verification:** GitHub branch file updates returned successful commit/blob SHAs. Content fetch and phrase checks are being completed separately. No Rustudio source, Config, place, DataStore, player profile, asset, product or purchase was changed. No compile, Play, integration/mobile test, save or publish was performed.
- Work remains on `chatgpt/phase1-services-2026-12-27`; main unchanged, no PR or merge.

---

# 2026-12-27 — D64 global Colossal event and biome placement revision (ChatGPT / GitHub)

- Updated Master Guide v1.4 with D64: one globally synchronized 5% Colossal chance at every exact UTC hour boundary; same global result, variant and event ID across servers; separate local battle instances per server (not one shared health pool).
- Added the six Colossal variants and conditional shares: Natureroot Symph 40%, Emberheart Sovereign 25%, Cactussile Comb 15%, Prismcore Colossus 10%, Moonveil Elder 7%, Tree of Life 3%. Actual hourly chances are 2.00/1.25/0.75/0.50/0.35/0.15%, totalling 5%. Tree of Life is reserved for the rarest/highest-income Seraph Haven Colossal; the ordinary Seraph Haven Secret name is OPEN.
- Added six Colossal base-income multipliers and final locked specimen factors, with the ordinary-tree ×40 cap unchanged. Tree of Life is approximately 1.621T coins/second under the existing tier base-rate formula; this is a major economy-inflation risk for later progression simulation.
- Ordinary tree slots retain D63's fixed 15-second timer and six ordinary-rarity probabilities. D64 now defines random valid owner/modeler-authored candidate marker selection through each biome, filtered by actual model footprint and safe clearance. Mythical footprint target is 5–20% of usable biome area. Colossal event anchors are fixed at the far end of each home biome in front of its gate, with 30–40% footprint targets.
- Preserved safety/design boundaries: no model, VFX, animation, map marker or visual asset was created/placed. Actual map geometry, marker density, model bounds, six event anchors, collision/clearance, gate paths and mobile fit remain unverified until map integration/modeler assets.
- Colossal HP, combat balance, intended fight duration, event timeout/abandonment and next-hour cleanup remain OPEN. No axe-damage or combat tuning formula was adopted.
- Reconciled Decisions D64, Conflicts C42/C45/C46/C47, Systems, Economy, Data/Remotes, Field02, Field03, Field07, Field Directory index, Phase 1 plan, Script Registry and Phase Tracker. D63 remains the active ordinary tree vacancy/rarity decision; only its initial local Colossal interpretation is superseded.
- **Verification:** fetched and reviewed the changed documents on the working branch. This is documentation consistency verification only. No Rustudio source reread, Luau/Config change, compile, Play, integration test, DataStore/profile operation, asset placement, save or publish.
- The ordinary tree and Colossal event schedulers remain fail-closed until repaired-map candidate regions, supplied templates, event anchors and event timeout/next-hour cleanup contracts are validated.
- Work remains on `chatgpt/phase1-services-2026-12-27`; main unchanged, no PR, no merge.

---

# 2026-12-27 — D63 tree spawn probability and Colossal event design (HISTORICAL initial Colossal proposal; superseded by D64)

- Confirmed the fixed 15-second tree-slot vacancy timer in all six biomes. It starts immediately after server-confirmed tree destruction and remains independent of the stump's uncarried, carried, delivered or expired state.
- Replaced the former seven-outcome-per-slot concept with one categorical roll across six ordinary rarities: Common, Uncommon, Rare, Legendary, Mythical and Secret. Every ordinary tier has a non-zero probability in every biome; each row totals 100%.
- Recorded the calculated model in Master Guide v1.4 §5.6 and Field 03. D58's old values are used only as Tier 1 calibration weights. Each subsequent biome tier applies a 3% rarity-step factor before normalization. The table is a calculated starting balance, not an odds table verified from Steal An Egg or Sol's RNG and not validated against live telemetry.
- Server implementation contract: integer tickets out of 100,000; a single server-owned random draw and cumulative weighted ranges; the exact same table must drive any odds display. No independent percentage checks and no client-side selection.
- Historical D63 interpretation only: Colossal was initially described as a 5% chance after 60 minutes of server uptime in Seraph Haven, server-local with one active event. D64 superseded this with one globally synchronized 5% UTC-hour result and six variants; do not use this former interpretation as an active rule.
- Reconciled Master Guide v1.4, Decisions (D63), Conflicts and Superseded (C23/C41/C42/C45/C46/C47), Systems, Field 02, Field 03, Field 07, Field Directory index and Phase 1 implementation plan.
- Remaining gates: provide and inspect actual tree templates and slot/spawn markers; establish safe separation between a stump left behind and the replacement tree; provide a dedicated Seraph Haven Colossal event marker; decide Legendary/Mythical species names; resolve the Tree of Life name collision; confirm server-local versus global hourly event scope; and define Colossal event timeout/abandonment cleanup.
- No Luau, Config, Rustudio, map, model, visual asset, production place, DataStore, player profile, purchase, product or published version was changed. The actual spawn scheduler remains fail-closed.
- **Review method:** applied the Roblox System Builder, RNG/drop-table, probability, trend-game teardown and Council Method guidance. Reviewed player-facing rarity pacing, server-authoritative selection and long-tail probability risks. A formal three-agent Council was not run because no multi-agent delegation was available in this session.
- **Verification:** pure arithmetic check confirms all six ordinary probability rows total 100.000% and ticket totals are 100,000. This is not a code test or gameplay balance test. Rustudio source was not reread; no compile, Play, integration or LIVE test was run.
- Work is saved on `chatgpt/phase1-services-2026-12-27`, not merged or published. No PR was opened.

---

# 2026-12-27 — Owner decision and specification synchronization (ChatGPT / GitHub)

- Recorded owner decisions D60-D62 in Master Guide v1.4, Decisions and Conflicts and Superseded:
  - D60: Legendary stump lifetime is 30 seconds at every biome tier. Common/Uncommon/Rare remain 60s; Mythical/Secret and Colossal/event stumps remain 20s.
  - D61: the single Colossal specimen drops approximately 1–2m in front of the highest-damage eligible connected contributor; it remains contestable and is not auto-awarded to inventory.
  - D62: tree-slot vacancy timer starts immediately at chop; after that biome's fixed delay, server rolls a per-biome weighted pool containing six ordinary rarities plus Colossal Event. This occurs independently of stump carry/delivery/expiry.
- Reconciled the detailed Field Directory, Systems, Content Registry, Economy, Data/Remotes, Phase 1 plan, Economy work-order and handoff notes, Operating Rules, Working Agreement, AI onboarding and task protocol.
- Corrected stale OPEN/DRAFT claims for decisions already finalized under D43/D45-D58. Retained old economy simulations and dated reports as historical evidence, explicitly superseded where they relied on old global D58 spawn weights or pre-final decisions.
- Exact six per-biome vacancy delays and seven outcome probabilities per biome remain OPEN. The 15-second delay was only an example. Colossal active-event concurrency and safe placement near a lingering stump remain OPEN. Tree spawning must remain fail-closed pending these values and owner/modeler spawn-point interfaces.
- No Luau, Config, Rustudio place, Roblox assets, production configuration, DataStore/profile, purchase, product or published version was changed during this documentation pass. No Rustudio source re-read was completed because the prior session connection timed out.
- Existing v75 implementation evidence is not changed by this pass: 16/16 affected modules compile; 76 MOCK/Edit harness assertions PASS / 0 FAIL / 0 SKIP. No Play/LIVE integration is claimed.
- Full documentation changed-file scope and final branch compare are recorded in [[02 Phase 1 - Core Vertical Slice/04 Reports/Specification Synchronization Closeout 2026-12-27]]. Work remains on `chatgpt/phase1-services-2026-12-27`: main unchanged, branch unmerged, no PR created by this synchronization pass.

---

# 2026-12-26 — Progression report output-boundary fix (ChatGPT / GitHub Actions)

- Updated `fmt()` so a milestone that is not reached inside the 60-day simulation horizon prints `>60`, not the internal `999` sentinel.
- Added a 50th repository regression test verifying the output contains `>60` and not `999` for unreached milestones.
- PR #87 head run #51898537664 completed successfully: Python compilation PASS, **52 model integrity checks**, **50 repository unit tests**, and the 200-seed progression report PASS. The Option B Slow-profile Amber result now renders as `57 (53–>60)` instead of exposing the internal `999` sentinel.
- The unmodified progression simulation completed successfully in prior runs #51897548195 and #51898188060. No underlying progression calculations or model values changed in this display-only fix.

---
# 2026-12-26 — Progression baseline and sensitivity correction (ChatGPT / GitHub + GitHub Actions)

- Created the stacked follow-up branch `fix/economy-progression-baseline-sensitivity-stacked-2026-12-26` from the open draft PR #86 branch so the progression corrections can be reviewed after PR #86.
- Applied the verified progression model and 49-case repository test suite from `fix/economy-progression-baseline-and-sensitivity-2026-12-26`; added `.github/workflows/economy-progression-validation.yml`.
- Corrected E-01 structure: `rule` now controls income gating separately from `farm_policy`, which models the player's biome choice. The default reference is ungated and uses axe-tier farming only as a disclosed player-strategy assumption [ASM]. Higher-biome farming under the 90-second Common chop heuristic is a separate candidate strategy, with its proposed income-gate comparator clearly marked NOT APPROVED.
- Corrected E-02 structure: sample specimen rarity before chop-time calculation and apply the matching candidate rarity HP multiplier through `rarity_chop_extra_seconds()`. The six rarity HP values remain OPEN/CANDIDATE under Master Guide v1.4 §5.6.
- E-05: removed unapproved Index reward amounts, retaining only milestones (25/50/75/100); Index payouts remain excluded because D46 reward contents, amount and denominator are OPEN.
- E-09: added deterministic sensitivity outputs for extra tree, near-full plot, mutation, totem, six haul levels, offline caps, high balance near cap, goal rewards on/off and stump-loss cases. Goal completion is exposed as an explicit [ASM] input.
- GitHub Actions run #51897548195 on commit `ca3c8f387357238029a639de06180f7d8234f1da` completed successfully with Python 3.12: compilation PASS; `economy_model.py --no-sim` **52 PASS / 0 FAIL**; repository `unittest` **49 PASS / 0 FAIL**; `economy_model.py --runs 200` completed successfully.
- Average Common Small ungated reference: Obsidian day 3 (3–4), Supreme day 11 (10–11), Amber day 25 (24–25). Average full specimen candidate with all daily/weekly goals claimed [ASM]: Obsidian day 2 (2–3), Supreme day 6 (6–7), Amber day 13 (12–14). See [[Progression Baseline and Sensitivity Correction 2026-12-26]] for all profiles and scenario tables.
- The 90-second higher-biome farm strategy reaches axes much faster, so it is kept as a separate sensitivity scenario, not used as baseline. The proposed axe-tier income gate remains NOT APPROVED.
- No Roblox Luau, Config, Rustudio place, DataStore/player data, products, purchase grants, Robux settings, production settings, assets or published versions were changed. No Studio or LIVE gameplay tests were performed.
- **Verdict:** E-01/E-02 model structure corrected; E-05 intentionally excluded pending D46 inputs; E-09 mathematical coverage added. Economy Foundation remains NOT ACCEPTED; gameplay implementation remains on hold pending owner review and unresolved design inputs.
---

# 2026-12-26 — Direct economy model and repository test verification (GitHub Actions)

- Added `.github/workflows/economy-noncombat-tests.yml` on the post-merge follow-up branch; it checks out the repository, sets up Python 3.12, compiles the model/tests, runs `economy_model.py --no-sim`, then runs `python -m unittest -v test_economy_noncombat.py`. Workflow is path-filtered to the economy model/tests and itself; it uses read-only repository contents permission.
- GitHub Actions run #51896336760 on commit `68a9a62c6a8009d12db4f035742fd89107f4cb9a` completed successfully with `actions/checkout@v7` and `actions/setup-python@v7`.
- PR #86 head check run #51896512354 on commit `9009ea9aefbbdd681c3168daada5c7229c00c581` also completed successfully; the exact draft PR head reconfirmed 47/47 integrity checks and 37/37 repository tests with both workflow actions at v7.
- `python -m py_compile economy_model.py test_economy_noncombat.py`: PASS.
- `python economy_model.py --no-sim`: **47 PASS / 0 FAIL**; `run_checks()` and `tables()` executed. The `--no-sim` flag prevented the legacy progression report/simulation from running.
- `python -m unittest -v test_economy_noncombat.py`: **37 tests passed / 0 failed** against the actual imported repository module. Run log reported `Ran 37 tests` and `OK`.
- This is calculation/unit-test evidence only. Full progression timing/report, E-01/E-02/E-05/E-09, Studio/gameplay, persistence, multiplayer and purchases remain unverified. Economy acceptance and gameplay implementation hold remain unchanged.
- Follow-up PR #86 will carry the workflow and these evidence-record updates; PR #85 was already merged before the workflow file was added.

---

# 2026-12-26 — Non-combat economy helper correction pass (ChatGPT / GitHub + Python)

- Verified PR #84 is merged to main at `1fae43a29499272670e6b9c19d1daedac129efb7`; started follow-up branch `fix/economy-model-review-findings-2026-12-26`.
- Updated `economy_model.py`: replaced the single assumed coin-pack schedule with both D52 interpretations as candidates; removed the unverified 30,000 floor; parameterized pack calculations; added complete-grant cap-fit checking; strengthened finite/non-negative boundaries; rejected zero-size multipliers and duplicate/unknown mutation inputs; made the x40/totem test discriminating; guarded zero top damage in the Colossal helper; removed synthetic random Notorious and synthetic Colossal rewards from progression; removed coin-pack purchase injections from progression; disabled totems by default and labelled the two-copy/six-tree coverage as assumptions; marked carry slowdown as assumption; added the focused test command/source-status notes.
- Added `test_economy_noncombat.py` with 37 standard-library unittest cases. It is committed on the branch and uses `economy_model` import; it has **not yet been executed directly** against the repository module.
- Follow-up static source review found overflow in the operation order inside `walk_speed()` for extreme finite speed-point inputs and a possible non-finite `haul_points()` product for extreme paid multipliers. Reordered the walk-speed ratio calculation, clamped its result strictly below 48 to preserve the existing model invariant, added a finite-result guard to haul points, and added two regression tests (37 total). The repository test module remains unexecuted; this is a source-level correction, not a test PASS.
- Ran a standalone isolated Python formula harness from the same helper formulas/candidate constants: **31 PASS / 0 FAIL / 0 ERROR**. The harness was not an import of the GitHub module and did not execute the repository's 37-case unittest file.
- Verified candidate arithmetic through that harness: both pack schedules remain visibly distinct; 50R=9h implies 1000R=180h; 300R=9h implies 1000R=30h; at 322,000 coins/s the grants for those 1000R cases are 208,656,000,000 and 34,776,000,000 coins respectively. D52 still leaves the active payout schedule OPEN.
- The old 42 PASS / 0 FAIL output is now documented as historical/superseded for this correction branch. The full model `run_checks()`, `tables()`, `report()` and progression simulation have not been run. No new progression balance result is claimed.
- Remaining model findings: E-01 baseline still has axe-tier-gate uncertainty; E-02 rarity HP is still not included in progression chop timing; E-05 Index rewards remain excluded; E-09 sensitivity/scenario coverage is incomplete. D45/D47–D52 open design boundaries remain open.
- Updated Economy Values, Simulation Results, Implementation Handoff and work-order status to preserve the implementation hold and distinguish isolated formula evidence from direct module testing. Added [[Noncombat Economy Helper Correction and Verification 2026-12-26]].
- No Roblox Luau, Config, Rustudio place, DataStore, player profile, product ID, purchase, Robux, production setting, asset, map, animation, VFX or published version was changed. No Studio or LIVE gameplay test was performed.
- **Verdict:** PARTIAL NON-COMBAT CORRECTION / FULL ECONOMY FOUNDATION NOT ACCEPTED / IMPLEMENTATION HOLD REMAINS.

---

# 2026-12-26 — Rustudio stale FINAL3 plugin reload confirmed after restart (ChatGPT / Rustudio)

- A later Rustudio session readback showed a new process session (pid 22371) with the old local FINAL3 candidate plugin loaded again as running plugin ID 12. Its recorded errors again referenced missing ReplicatedStorage.Shared and a failed Server.Net require.
- This confirms the plugin file automatically loads again after a Rustudio restart/session restart; the prior unload was session-only.
- Unloaded plugin ID 12 again. Fresh plugin-list readback no longer included the FINAL3 plugin. The local .rbxm file was not deleted and remains at the Rustudio Plugins path; future restarts may load it again.
- The test place remains ChopATree_Phase0_Test PlaceId 122381743902063, version 69, Edit mode, 1,336 instances and unsaved_changes=false. Phase0Tests.Disabled remains true. No game place/script was changed or saved in this follow-up.
- To permanently prevent recurrence, the stale local plugin file needs a separate owner-approved cleanup decision; no deletion was performed.

---

# 2026-12-26 — Independent Economy Engineering review (ChatGPT)

- Completed a source-led independent review of Master Guide v1.4, D39–D55, Economy.md, the Economy Engineering work order, Economy Values, economy_model.py, Simulation Results and Implementation Handoff.
- Confirmed several calculations: base tier rates/HP and axe damage match the Master Guide; proposed rarity weights sum to 100%; rarity/size weighted arithmetic is consistent; the six-level hauling table matches the isolated candidate Config exactly and totals 113.136B; the historical pre-D74 Bloodmoon five-minute probability model yielded 20% per hour (superseded as an ordinary-weather schedule by D74); the 5,376 multiplier-combination count is correct; totem prices are within 3% of their stated base-payback derivation under the unverified six-covered-trees assumption.
- Marked entries for owner decision rather than silently accepting them as numeric-only decisions: universal axe-vs-tree chopping gate, axe-tier income cap, duplicate mutation stacking behavior, 30-minute theft-pair anti-farming rule, totem ownership/coverage cap, paid Speed effect, Colossal eligibility threshold, reward timing/overflow and leaderboard metrics. D45/D47/D48/D51/D52 leave important related parts OPEN.
- Identified coin-pack conflict: the model uses 300 Robux = 9 hours; Master Guide §6.1 proposes 50 Robux = 9 hours; D52 leaves the actual grant schedule/floor/overflow for approval. At 322,000 coins/s these imply 30h vs 180h for the 1,000 Robux pack. Owner's example payouts correspond to seconds, not hours. No pack grant is final.
- Model defects recorded in the review: reference progression still activates the new axe-tier income gate; rarity HP multipliers do not affect simulated chop time; pack simulation ignores pack_fits and silently clips at the balance cap; Colossal simulation does not exercise the helper/eligibility and zero top damage divides by zero; Index rewards are not simulated; Notorious is a flat 3% rather than arising from theft; negative/NaN coin and offline inputs can produce invalid outcomes; x40/totem test is not discriminating; required speed/tree-count/offline/late-game sensitivities are missing.
- Current simulation's Average profile reaching Amber around day 11 (versus the Master Guide target near day 24) is a warning, not a final balance conclusion: baseline and rarity HP defects make the comparisons incomplete. Keep final axe prices unchanged pending a corrected model and real playtest data.
- Created [[ChatGPT Independent Economy Review 2026-12-26]] with findings, exact coin-pack comparison, validated calculations, owner decision map, test defects and correction plan.
- Updated Economy Values, Simulation Results, Implementation Handoff and the work-order status to make the review hold and unresolved approvals explicit. No formula constant was silently promoted to a live value.
- This work changed GitHub documentation only. No economy_model.py source, Roblox scripts, Config, place, DataStore, player profile, product ID, purchase, Robux setting, UI or visual asset was changed. No live or Studio game tests were run for economy math.
- **Verdict: ChatGPT independent review is complete; Economy Engineering Foundation is NOT ACCEPTED yet.** Correct the model and regenerate simulation results, then re-review; owner review remains pending and no economy implementation is authorized by this work.

---

# 2026-12-26 — Rustudio stale local plugin isolated and unloaded (ChatGPT / Rustudio)

- Follow-up investigation of the client-labelled `[Loader] Data.init failed: DataStore can't be accessed from client` line found no client scripts under `StarterPlayerScripts`, `StarterCharacterScripts`, `StarterGui` or `ReplicatedFirst`; script-source searches found `Data.init()` only in the server Data module and the Phase 0 runner's wait/assertion.
- `mcp__Rustudio__list_plugins` identified an actively running local plugin: `user_ChopATree_Phase1_LocalDev_P1A5_Schema_v2_Candidate_FINAL3_20261217.rbxl.rbxm` (plugin ID 12; stored at `/data/user/0/io.github.rippelz.rustudio/files/data/rustudio/Plugins/ChopATree_Phase1_LocalDev_P1A5_Schema_v2_Candidate_FINAL3_20261217.rbxl.rbxm`). Rustudio recorded plugin errors for missing `ReplicatedStorage.Shared` and `[Loader] could not require Net`, consistent with stale-candidate startup messages observed earlier.
- Unloaded plugin ID 12 using Rustudio. It disappeared from the loaded-plugin list. The plugin file was **not deleted**; it remains on device and may load again after a Rustudio restart.
- Performed a separate short Studio Play startup with `Phase0Tests.Disabled=true` (no Phase 0 suites rerun). Current server Loader reported Net, PlotService, Data, Analytics and ReceiptService init/start success (Output seq518–523). The fresh error-level Output filter was empty (seq512 onward), and the client-labelled DataStore error did not recur.
- This before/after check strongly identifies the stale local plugin as the source of the previous client-labelled error for this session. Recheck after Rustudio restart because the plugin file remains installed in its plugin folder. No server/client code boundary or game script was changed to suppress the symptom.
- After stopping this short Play check, Rustudio returned to Edit mode with test-place version 69, 1,336 instances and `unsaved_changes=false`. The Phase 0 runner remains disabled.

---

# 2026-12-26 — Corrected Phase 0 Studio rerun and saved test-place v69 (ChatGPT / Rustudio)

- Resumed the isolated Android Rustudio place `ChopATree_Phase0_Test`, PlaceId `122381743902063`, UniverseId `10787052135`, version 68. Read-only preflight confirmed Edit mode, 1,336 instances, no Team Create, no File Sync project attached and no initial unsaved changes.
- Inspected `ServerScriptService.Server.Phase0Tests`, `Data`, `ProfileSchema`, Config, ProfileStore and the relevant test modules. The runner was disabled by default. The place uses development-only store/key names and the allowed live-place gate is limited to the isolated test place.
- Corrected only the stale regression expectation in `ServerScriptService.Server.Tests.DataTests`: for the fixture `stationTier=4`, `runMultiplierLevel=2`, previous output is `15 × 1.5 = 22.5` SP per haul. The lowest integrated rate preserving that output is 30 SP/haul (speed level 4), not level 3. This matches the already-merged candidate source in PR #76; it is a test assertion and description change, not a gameplay logic change.
- The corrected DataTests script compiled successfully. Before Play, preflight confirmed `RunService:IsStudio()`, PlaceId 122381743902063, `UseLiveStoreInStudio=false`, `SkipStudioDataStoreProbe=true`, ProfileStore `DataStoreState="NoAccess"`, and a disabled test runner. The runner itself asserted that the selected store was the in-memory ProfileStore mock and that live DataStore access was disabled.
- Full one-player Studio Play test result: **279 PASS / 0 FAIL / 12 LIVE-ONLY SKIP**. Output seq67–68 contains the two storage-safety PASS lines; seq497–506 contains the ten group summaries; seq507 contains the final total. A filtered search returned no `[Phase0] FAIL` lines.
- Module results: Safety 2/0/0; Core 28/0/1; Net 54/0/3; Data 77/0/4; Analytics 32/0/2; Receipt 32/0/2; NetRateStrikePolicy 18/0/0; AnalyticsMock 13/0/0; ReceiptLedger 15/0/0; Plot 8/0/0 (PASS/FAIL/SKIP).
- The 12 LIVE-ONLY skips were: live Loader failure behavior; detached-player queued-call behavior; actual client `RemoteEvent:FireServer` path; real network latency/reordering; cross-server held-profile contention; persistence across real server restarts; real DataStore failure/throttling/retry behavior; real server shutdown and `ProfileStore.IsClosing`; Creator Hub analytics delivery; analytics budget under concurrent users; actual Roblox `ProcessReceipt` purchase; and Roblox retry after `NotProcessedYet`.
- Fresh Output retains a client-labelled `[Loader] Data.init failed: DataStore can't be accessed from client` (seq51) tied to an older Rustudio source-bundle path. The exact source/origin is unresolved. The server-side test runner passed both safety assertions and completed against ProfileStore.Mock; no security boundary was changed to hide the client error. Deliberate test fixtures also emit expected errors/warnings (including FixtureFailRequire and FixtureFailInit at seq78/87); their associated assertions passed.
- Stopped Play, restored and re-read `Phase0Tests.Disabled=true`. Saved an isolated local backup copy at `/data/user/0/io.github.rippelz.rustudio/files/imports/ChopATree_Phase0_Test_v68_PostFix_PreCloudSaveBackup_20261226.rbxl` (264,563 bytes; 1,336 instances). Then used Rustudio Save; session readback confirmed **PlaceVersion 69**, Edit mode, 1,336 instances and `unsaved_changes=false`. This is a saved test-place version, **not published**.
- No main/production place, production DataStore key, player profile, live purchase, Developer Product ID, Robux, visual asset or live economy setting was touched. File Sync remains off and this session was not synchronized from GitHub.
- **Phase 0 remains NOT FULLY ACCEPTED.** The run is STUDIO evidence using mock/fake dependencies; it does not close the live-only acceptance criteria. Continue with controlled, separately owner-approved live test batches only after their exact target, data scope, cleanup and stop conditions are prepared. Keep the client-labelled Rustudio anomaly open for source-origin investigation.

---

# 2026-12-26 — Independent backend follow-up, migration correction and profile validation (ChatGPT)

- Claude's merged PR #75 was independently reviewed read-only. The candidate source compiled, but the old count-based speed migration did not preserve the actual legacy haul-output formula. The old permanent output was station rate × earned Run Multiplier; counting upgrade steps and dividing by two could map a legacy profile to weaker output.
- Updated the isolated Phase 0 candidate Config with the SET six-level hauling values from Economy Values: a fixed 1-second interval and seven rows (starting level 0 plus six paid upgrades). Legacy station and Run Multiplier rates remain explicitly available for migration only.
- Replaced `ProfileSchema.convertSpeedLevel` with rate-preserving mapping: choose the lowest integrated level whose SP-per-haul output is at least the previous legacy output. Temporary paid `speedBoost` remains separate and is not converted into permanent progression.
- Added recursive serializability validation before field-specific profile validation. It rejects nested Instances, unsupported value types, non-finite numbers, invalid UTF-8, unsupported key types, mixed/sparse tables, metatables, cycles and nesting beyond the project safety bound. It accepts valid Roblox buffer values; unknown future fields remain supported when serializable.
- Added regression coverage to DataTests for all 45 legacy combinations and malformed nested profile cases; CoreTests verifies the seven Config rows and deep freezing.
- **Compile:** Config, ProfileSchema, DataTests and CoreTests all returned `ok=true`.
- **Edit-DataModel MOCK:** 17 PASS / 0 FAIL. Coverage included all 45 legacy combinations, lowest-level mapping, monotonicity, the exact hauling table, deep freezing, normal nested tables, buffer acceptance and rejection of 11 malformed cases.
- **Full Studio Play result:** 278 PASS / 1 FAIL / 12 SKIP. The only failure was a stale DataTests example expecting speed level 3 for a profile whose prior haul output now correctly maps to level 4. The expected level and test description were corrected in the editor and synchronized to this branch; the changed DataTests module compiled.
- **Rerun still pending:** Rustudio disconnected/backgrounded during a subsequent local-backup operation. The session had unsaved changes; cloud save/re-open of the corrected state is not confirmed. A local `.rbxl` copy was saved before the final assertion correction, so it does not contain that last test edit. No Roblox publish occurred.
- Stale local plugin `user_ChopATree_Phase1_LocalDev_P1A5_Schema_v2_Candidate_FINAL3_20261217.rbxl.rbxm` was unloaded in the current Rustudio session. It auto-loads after restart; it was not deleted.
- Four candidate source files were synchronized to this documentation branch. No production place, production keys, player profiles, purchases, product IDs, Robux or visual assets were touched.

---

# 2026-12-26 — Backend corrections finished; economy values decided on paper (Claude)

- Backend: the audit and owner-listed findings are fixed. Studio 277 PASS / 0 FAIL / 12 LIVE-ONLY SKIP (2026-12-25). Details: Backend Correction Record in the candidate folder.
- ChatGPT's reported unsaved Studio edits were not found; equivalent checks were implemented and tested. The client-side `Data.init failed` error comes from a stray local plugin, not from the game.
- Economy: under the owner's 2026-12-25 delegation, OPEN values are filled in (Economy Values), with a simulation and one independent Claude review. Two new anti-shortcut rules are proposed as SET. Finding: approved pacing days and final axe prices no longer agree (Amber about day 11 for an Average player); final prices kept.
- No Config, gameplay, place publish, product, purchase or production data change for the economy work.
- Test place: the last five installed files were not confirmed saved to Roblox. Verify on next connection.
- Open: ChatGPT review, owner acceptance, all LIVE tests.

---

# 2026-12-25 — Economy Engineering first work order (ChatGPT / owner)

- Owner set the near-term priority: derive, document, simulate and independently review the complete economy mathematics before implementing the remaining gameplay systems. Models, map, animations, VFX and shop visuals are not prerequisites for formula work.
- Created the documentation work order **Economy Engineering Foundation**. It defines workstreams, approved mathematical anchors, open decisions, calculation format, scenario simulations, acceptance criteria and a strict no-implementation boundary.
- Claude's owner-shared screenshot showed the unified backend test report (275 PASS / 0 FAIL / 12 LIVE-ONLY SKIP), a reported clean-save rejoin, and the beginning of an independent backend review. The screenshot indicated economy work was next; it does not establish that the independent review or economy work is complete. Current sequence: close and record the independent review, then begin calculation-only Economy Engineering.
- GitHub status was rechecked: PR #65 is merged into main at `a988b4137fa106d5b82fdfd8452d5ac4550ce3d`; PR #66 is merged at `32f94a362f84cba221f5dec28cb14e3509ea75c7`. The older Phase Tracker statement that PR #65 was still open/DRAFT is corrected in this documentation branch.
- Source rules preserved: Master Guide v1.4 remains authoritative; its known formulas/approved values are identified separately from OPEN tables and PROPOSED values. In particular, the proposed 9-hour coin-pack income basis is not the same as the 8-hour offline base cap plus approved totem extensions. The proposed coin-pack payout arithmetic remains unresolved.
- Separate Rustudio QA in this session: recovered isolated `ChopATree_Phase0_Test` session displayed version 63. ChatGPT locally tightened v2 ProfileSchema validation (required `petIndex`, plot expansion, planted, totems and pedestals) and added regression cases in DataTests. Both scripts compiled; the subsequent Studio Play harness reported **275 PASS / 0 FAIL / 12 LIVE-ONLY SKIP**. The test runner was restored to `Disabled=true`; Play was stopped. A pre-edit backup and post-edit backup were created. Current Rustudio edits remain unsaved to the Roblox place and unpublished; they are not included in this GitHub documentation PR.
- Rustudio continues to emit the client-labelled `[Loader] Data.init failed: DataStore can't be accessed from client` error. Treat it as an unresolved source-context anomaly. Do not weaken the server/client boundary to silence it.
- This PR changes documentation only. No Roblox source was changed through GitHub, no Roblox place was saved or published by this PR, no production data was accessed, no purchases or Robux operations occurred, and no visual assets were created or modified.
- Next: finish the independent backend review; begin the Economy Engineering Foundation calculation inventory; derive formulas and run isolated scenario checks; submit for independent review; obtain owner review before any separate gameplay implementation task.

---

# 2026-12-24 — Unified Phase 0 backend installed and Studio-tested (Claude / Rustudio)

- Owner asked Claude to fix the findings of the 2026-12-22 backend audit. Exact v59 test place source was snapshotted first.
- Merged the three save-data copies, removed Batch B test-only code, aligned the v2 save format with Master Guide v1.4 and moved to development store names.
- Installed in ChopATree_Phase0_Test (PlaceId 122381743902063); saved as Roblox version 60. Studio Play: 251 PASS / 0 FAIL / 11 SKIP. Player join and mock save smoke test PASS.
- UNVERIFIED: all live-only behavior (real persistence, cross-server lock, shutdown save, receipts, six players). No publish, production place, production key or Robux operation.
- Branch `claude2/unified-backend-candidate-2026-12-23`. Details, decisions and rollback caveat: candidate folder README.

---

# 2026-12-19 — Batch B R4 partial live attempt and pause (ChatGPT / owner)

- Owner-authorized single-use R4 live sequence was attempted in isolated ChopATree_Phase0_Test, PlaceId 122381743902063, UniverseId 10787052135, published PlaceVersion 58. Namespace: P0_PlayerProfiles_BatchB_20261218_R4; exact owner key: P0B_R4_Player_1692466097; marker: P0B-20261218-R4.
- B1 PASS — screenshot-inspected in the friend's observer server. Exact place/universe/version, owner, namespace and designated no-profile observer configuration were accepted.
- B4 PASS — screenshot-inspected. Fresh owner JobId 2d8ed004-be64-4bd2-b388-46d767349978 read the confirmed marker from first owner JobId 2509235f-ae50-4441-b31d-49a9cc24f76.
- Direct B2/B3 PASS log lines were not captured in retained screenshots. B4 proves marker readback on a fresh server but does not substitute for the direct setup logs. R4 B5 was not run; R3 already supplied sequential PlayerRemoving evidence.
- B6 UNVERIFIED — observer server JobId fa6a92fb-29e3-41db-8f89-46cb7e861817 logged that the read-only view lacked the exact R4 confirmed marker or its JobId did not match the active session. B6 remains read-only GetAsync, not a competing StartSessionAsync test.
- B7 UNVERIFIED — fresh owner server log stated that no confirmed ProfileStore Shutdown save marker was found. No controlled-shutdown PASS is claimed.
- B10 UNVERIFIED; cleanup state UNKNOWN — owner left the fresh server, but no B10 evidence was obtained. The expected JobId was no longer listed. A different server JobId d335a768-6649-46ec-879d-1ee7775988ae appeared shut down and had no B10 result. No evidence confirms exact-key removal followed by uncached raw GetAsync absence readback.
- No manual key deletion was performed. No production data/place, other player key, purchase, receipt, analytics or Robux operation occurred.
- Owner requested pause and continuation on another day. R4 is consumed as a single-use run; do not replay its marker/key. A future attempt needs a fresh namespace/marker and fresh owner approval.
- Full record: [[06 Session Log/Batch B R4 Partial Live Attempt and Pause 2026-12-19|R4 partial live attempt and pause]]. Phase Tracker, Batch B Overview, Phase 0 Overview and Home were updated in the same documentation change.

---

# 2026-12-19 — R4 shutdown-aware release rework and Mock verification (ChatGPT / Rustudio)

- Resumed from the merged R4 pause checkpoint. Read the R4 plan, candidate verification, live evidence template, source archive, Phase Tracker and Batch B overview.
- Starting Rustudio: isolated PlaceId 122381743902063, UniverseId 10787052135, displayed v57, Edit mode, 1,334 instances, `unsaved_changes=false`. Final state: Edit mode, v57, 1,334 instances, `unsaved_changes=true`. No cloud save or publication.
- Removed the owner-only `PreserveProfileForShutdownTest` bypass from Config, Data, Main and Probe. Data now routes PlayerRemoving through a one-Heartbeat handoff, then calls `Profile:EndSession()` only when `ProfileStore.IsClosing` is false.
- DataTests now covers ordinary leave and simulated shutdown-handoff paths.
- Compiler: Config 2 functions, Data 29, Main 1, Probe 30, DataTests 34; all returned `ok=true` (**5/5 PASS**).
- Studio Play assertions: Studio true, `UseLiveStoreInStudio=false`, ProfileStore NoAccess, `storeIsMock()=true`. Data suite: **52 PASS / 0 FAIL / 4 LIVE-ONLY SKIP**. Output seq185/186 are new lifecycle PASS lines; seq218/219 are summaries.
- Roblox docs do not guarantee PlayerRemoving/BindToClose ordering; one Heartbeat is only a candidate mitigation. Actual shutdown remains unverified.
- Fresh Play emitted client-labelled `Data.init failed: DataStore can't be accessed from client` with an old bundle path (seq142–146); no project LocalScript/client caller found in the inspected hierarchy. Record as unresolved Rustudio source-context anomaly; do not weaken server/client boundaries.
- No R4 key/profile access, live B1/B2/B3/B4/B6/B7/B10, production edits, purchases, receipts, analytics, Robux or asset operation. Main PlaceId 99568640958553 untouched.
- Full record: [[06 Session Log/Batch B R4 Shutdown-Aware Review and MOCK Verification 2026-12-19|R4 shutdown-aware review and Mock verification]]; exact source archive: [[03 Development/01 Phase 0 - Foundation/06 Source Snapshots/Batch B/R4 Candidate 2026-12-19 Shutdown-Aware Release/README|R4 shutdown-aware source snapshot]]. Next step requires owner approval for saving/publishing and the single-use R4 live shutdown/cleanup procedure.

---

# 2026-12-18 — Batch B R3 keepalive build prepared and saved as version 54 (ChatGPT / Rustudio)

- Owner explicitly authorized isolated R3 preparation/publication and supplied keepalive UserId `1673651023`. Owner UserId remains `1692466097`; the keepalive is a no-profile account only.
- Reconciled the version conflict before editing: cloud version 53 was newer than version 48. Preserved version 53 and version 48 separately; did not force the stale version-48 file over version 53.
- Integrated the R3 test boot into version 53, preserving the current Phase 1 foundation configuration and `ProfileVersion = 2`. Config uses `P0_PlayerProfiles_BatchB_20261216_R3` / `P0B_R3_Player_`; exact owner key is `P0B_R3_Player_1692466097`; single-use marker is `P0B-20261216-R3`.
- Added a keepalive identity gate in `Server.Data.loadProfile` before Trove creation and before `StartSessionAsync`. The designated keepalive returns without a profile, Trove, or ProfileStore call. Other non-owner accounts remain rejected. Replaced Main with a guarded boot that starts only Data and the server-only Batch B probe; added the R3 probe module.
- Confirmed `Players.MaxPlayers = 6` and `Phase0Tests.Disabled = true`.
- Verification: **20/20 targeted MOCK assertions PASS** (including no-profile keepalive, zero `StartSessionAsync` calls, unknown-account rejection and invalid owner/keepalive overlap). **11 relevant scripts/modules compiled PASS**: Config, Data, Main, Probe, Loader, Trove, ProfileStore, Net, Analytics, PlotService and Phase0Tests. The R3 Studio guard condition was checked and blocks live startup in Studio.
- Saved the R3 candidate locally and to Roblox. Output confirmed save; reopened the latest cloud place and verified **version 54**, 1,334 instances, `unsaved_changes=false`, and the R3 source/config values persisted. Version 54 is **saved, not published**. The available Rustudio integration has no working Publish action; manual Studio publication and published-version verification remain outstanding.
- No R3 live DataStore request, player profile load, marker write, PlayerRemoving test, B4/B5/B10 execution or publication occurred. The R3 marker remains unused. R2 key was not read, written or deleted.
- Backups: `ChopATree_Phase1_FoundationAudit_v53_Pre_R3_Backup_20261218.rbxl`, `ChopATree_Phase0_Test_v48_R2_Restore_Pre_R3_Backup_20261218.rbxl`, and `ChopATree_Phase0_Test_v53_R3_KeepAlive_1673651023_PrePublish_20261218.rbxl`.
- Next: manually publish version 54 to the isolated Phase 0 place; verify the published version before joins; then execute B1–B5 + B10 with the keepalive present in Server A for B5 and Server B for B10. R2 remains untouched.

---

# 2026-12-18 — Phase 1 foundation audit and focused corrections (ChatGPT / Rustudio)

- Re-checked the isolated Android/Rustudio candidate and current repository authority. Used Nugget Concept Master Guide **v1.3**, not the older uploaded v1.1 guide. Inspected current Config, Analytics, ReceiptService, Data, ProfileStore, Loader, Net, PlotService, test modules and the current Phase 1 plan before editing.
- Created a recoverable copy before the changes. Corrected the candidate's Analytics custom-event allowlist to the exact 19 production event names in Master Guide v1.3 §7.6; replaced the old synthetic test event with an approved event; strengthened CoreTests to compare the exact list.
- Hardened Analytics.custom: omitted custom-event value is explicitly sent as 1; NaN and +/- infinity are rejected before service calls. Added mock assertions for the default and invalid values.
- Hardened ReceiptService.process to reject non-table receipts, invalid PlayerId/ProductId/PurchaseId fields, and malformed profile purchase history before attempting grants or indexing; added four malformed-input MOCK regressions.
- Latest Studio one-player test run after all edits: **198 PASS / 0 FAIL / 11 LIVE-ONLY SKIP**. Safety: mock store selected and ProfileStore reports NoAccess in Studio. PlotService suite after setting verification: **8 PASS / 0 FAIL / 0 SKIP**, including a Studio assertion that `Players.MaxPlayers` equals 6 and matches Config. All **24/24** server scripts/test modules compiled; shared Config compiled.
- Output review: the only filtered error was the deliberate FixtureFailRequire test fixture used to prove Loader fails closed. Other warnings came from intentional malformed payloads, rate-limit tests and mock fault injection. No failed assertions.
- Restored `Phase0Tests.Disabled=true`, stopped Play, and confirmed ProfileStore `SkipStudioDataStoreProbe=true`. Reopened the final saved file, reran the 198/0/11 Phase 0 suite, then stopped Play and saved the restored disabled state in place; Rustudio confirmed Edit mode and `unsaved_changes=false`. Saved candidate: `ChopATree_Phase1_FoundationAudit_SixPlayerVerified_Candidate_20261218.rbxl` (236,950 bytes, 1,333 instances). It is not attached to a Roblox place and was not published.
- Remaining gaps: the v1.3 schema lists `luckBoost`, but the guide does not fully define its stored shape and the template omits it; the local candidate's actual `Players.MaxPlayers` is now 6 and is tested, but no six-client or published-server test was performed; the map/physical plots are not present; no gameplay, live DataStore test, Creator Hub delivery or real receipt test is claimed.
- Receipt risk carried to Phase 3: same-process duplicate/simultaneous tests do not prove cross-server idempotency. Roblox documents possible concurrent ProcessReceipt delivery across servers; the current profile's recent purchase history is capped at 200. Confirm the durable ledger strategy before enabling products.
- No main v44 changes, cloud saves, publish, production profile access, purchases, Robux spend, or visual asset operations occurred. No autonomous subagents were available; concurrent tool inspections were used instead.
- Full report: [[02 Phase 1 - Core Vertical Slice/04 Reports/Phase 1 Foundation Audit and Corrections 2026-12-18]].

---

## 2026-12-17 — Post-merge publication verification and Phase 1 kickoff (ChatGPT / Rustudio + GitHub)

- Verified PR #36 is merged to `main` at merge commit `f8b5a8ae02b7e8fb92fe00e9b6eb0dafc3b5f350`.
- Reopened the isolated `ChopATree_Phase0_Test` place from Roblox and observed published PlaceVersion **50** (PlaceId `122381743902063`, UniverseId `10787052135`). This corrects the earlier Phase 0 note that described v50 as unpublished.
- Compared Config, Data, ReceiptService, ReceiptLedgerTests and AnalyticsMockTests against the merged archive: all five match byte-for-byte. Nine selected test-place scripts compiled `ok=true`.
- Re-ran the fake-only suites in the v50-matched Edit DataModel: Receipt Ledger **15/15 PASS, 0 FAIL**; Analytics **13/13 PASS, 0 FAIL**. Expected warnings were deliberate fake fault-injection cases.
- No live R3 DataStore request, player profile operation, Roblox receipt delivery/retry, Developer Product purchase, Robux spend, Creator Hub delivery or production DataStore operation was performed.
- **R3 live gate remains blocked:** Main/Config specify `KeepAliveUserId = 10755960263`, while the approval record says no keepalive UserId is verified and renewed exact-scope approval is required.
- Main experience `ChopAtree` was inspected as a local copy: PlaceId `99568640958553`, UniverseId `10781856284`, published PlaceVersion **44**. A local backup was confirmed at `/data/user/0/io.github.rippelz.rustudio/files/imports/ChopAtree_MainPlace_v44_PreRegression_Backup.rbxl`.
- Main-place audit: 16 selected server scripts compiled. Main starts Net, Data, Analytics and ReceiptService; no Phase 1 gameplay services were found. Workspace has only Camera, Terrain, the default Part and SpawnLocation; StarterGui and StarterPlayer scripts are empty.
- `ServerStorage.OriginStack_Parked` contains 1,119 imported components. Several use `rbxtemp://rustudio/import/...` mesh/texture references that Output reports cannot load as persistent local/cloud asset IDs. A temporary Moss Oak preview was removed after viewport screenshots could not verify it; parked originals were not altered.
- **New code-contract findings:** Game Bible v1.1 §7.3 specifies rate-limit overages should be dropped/logged, with strikes only above 3× allowed rate; current `Net.process` calls `reject` (and adds a strike) for every token-bucket overage. Game Bible §7.2 specifies `treeIndex`; current Data.newTemplate uses `encyclopedia` and ProfileVersion 1. These require a reviewed Net policy correction and safe profile migration before Phase 1 persistence; no code was changed here.
- Owner instruction starts Phase 1. This session completed readiness audit and documentation only; no gameplay script, map asset or main-place instance was changed, saved or published.
- Official map integration belongs to Claude #3. Phase 1 implementation must wait for approved map anchors and persistent Roblox asset IDs; further gates are in [[02 Phase 1 - Core Vertical Slice/Phase 1 Kickoff Audit]].
- Main-place runtime regression remains **UNVERIFIED**: bounded Studio harness did not reach test modules. Compile success is not runtime evidence.
- Rustudio later switched to generic `Place1` Baseplate (185 instances) and its session tools timed out; no edits were made to that unrelated place.

---

## 2026-12-17 — R3 candidate compile and fake-store verification (ChatGPT / Rustudio / GitHub)

- Reconciled the Batch B repository state: PR #24 had already been merged to `main` (merge commit `59a27030c518203fa7f1eac8d12b449181d46b77`), despite its title/body still saying draft. Its R3 candidate uses the separate proposed namespace `P0_PlayerProfiles_BatchB_20261216_R3`, prefix `P0B_R3_Player_`, exact owner key `P0B_R3_Player_1692466097`, and run ID `P0B-20261216-R3`. This did not update the open Studio place or authorize a live request.
- Compiled the merged R3 Probe, Data, Config, Main, and fake-store Harness through Roblox Studio's Luau compiler: all returned `ok=true`. Compiler results: Probe 27 functions / 1,528 instructions; Data 25 / 1,095; Config 2 / 142; Main 1 / 129; Harness 51 / 2,152.
- Found a test defect during review: H15 called `Data._test.keepAliveStatus`, but the helper was not exposed through the test seam. Added that one-line test-only export in PR #25; merged at `16ca3c17ecca0dba92a4e53a0f3a87acc67fbc41`.
- Re-ran the complete Studio fake-store harness using the R3 candidate Config/Data in the isolated test place's Edit DataModel: **16/16 PASS, 0 FAIL** (H0–H15), `storeRestored=true`, `liveStoreInStudio=false`. Output seq35 records the summary. This is MOCK/fake-store verification, not live DataStore evidence.
- Restored the original loaded Studio Config, Data, and Phase0BatchBProbe sources after the harness run. Readback confirms the open place remains on the R2 namespace/run ID and the original R2 boot configuration; no R3 source was left installed. Studio Save reported success in Output seq44; the final session readback is Edit mode, saved place version 48, `unsaved_changes=false`. No Publish was performed.
- PR #25 had no GitHub Actions workflow runs and no formal review submissions/threads at the time checked; manual compile and Studio fake-store evidence are recorded above.
- R2 remains consumed with unknown cleanup state; its key was not read, overwritten, or deleted. No R3 live DataStore request, owner join/rejoin, key cleanup, publication, production edit, purchase, receipt, or Robux operation occurred.
- R3 live execution remains blocked pending a renewed exact live-scope approval for the R3 namespace/key and a verified no-profile keepalive account if that path is required. B6 remains excluded; `ObserverUserId` stays nil. The next live run must capture first-server B5 evidence before any B4 rejoin, then perform B10 only after verified fresh-server rejoin and release.

---

## 2026-12-16 — R3 isolated namespace correction

- A follow-up preflight found that the retained R2 marker prevents an R3 run from using the original R2 key: the corrected probe intentionally refuses to overwrite a marker from another run.
- Updated only the R3 branch snapshots so Config, Main, and the probe target the new isolated namespace `P0_PlayerProfiles_BatchB_20261216_R3`, prefix `P0B_R3_Player_`, and exact owner key `P0B_R3_Player_1692466097`. This is separate from R2's untouched `P0_PlayerProfiles_BatchB_20261215` / `P0B_Player_1692466097`.
- Updated the approval record: the new R3 namespace/key and no-profile keepalive admission require explicit, renewed live-scope approval. R2 remains unknown-cleanup/retained; no read, overwrite, or delete was attempted.
- These are source/documentation edits on the review branch only. No live DataStore request, publish, Studio source edit, R3 run, or key cleanup occurred.

---

## 2026-12-16 — Batch B R3 remediation candidate prepared (ChatGPT / GitHub + Rustudio compiler)

- Created isolated branch `phase0-batch-b-r3-hardening-2026-12-16` from current `main`; `main` remains unchanged.
- Recorded the actual R2 outcome in the Batch B approval record: B1/B2/B3 PASS; B5 UNVERIFIED; B4/B10 NOT TESTED; exact-key cleanup not confirmed. R2 is consumed and must not be reused.
- Hardened the archived server-only probe for R3: single-use marker `P0B-20261216-R3`; B3 confirmation flag is only armed after the initial exact `Data.saveConfirmed` predicate succeeds; B4 and the release inspection reject unconfirmed markers; B2 bounded profile wait is 125 seconds; B5/B10 acceptance outcomes emit Warning-level evidence; B10 rechecks `ProfileStore.IsClosing` around yielding removal/readback and maps shutdown races to UNVERIFIED.
- Added a separate optional `KeepAliveUserId` path to the archived test Data source. It returns before Trove creation or any ProfileStore call. The field is nil in Config and Main, and the probe requires exact identity parity. `ObserverUserId` remains nil; B6 remains excluded; no real keeper account is configured.
- Added H15 to the existing Studio fake-store harness for keepalive identity validity, nil-disabled behavior, and owner/observer overlap rejection. H0–H14 historical result is 15/15 PASS. H15 has been compiler-checked but not executed.
- Rustudio Luau compiler returned `ok=true` for Probe, Data, Config, Main, and Harness. These are syntax/compile checks only, not runtime or live DataStore verification.
- Branch currently contains six modified Batch B source/approval files plus this Dev Log update. Draft PR review is pending. No edits were applied to the open Studio version 47 place; no save, publish, DataStore request, R3 live run, key cleanup, or production change occurred.
- R3 live execution remains blocked until the actual keeper account UserId is verified/configured and a renewed exact live-test scope is approved. Keep R2's exact key untouched until its active-session status can be safely established.

---

## 2026-12-16 — Final Batch B Studio regression, cleanup, and saved state

- Re-ran the complete H0–H14 fake-store harness after the final typed observer-guard validation. **15/15 PASS, 0 FAIL**; tool result returned `storeRestored=true` and `liveStoreInStudio=false`. Rustudio Output sequence 375 recorded `SUMMARY 15/15 PASS, 0 FAIL`.
- Actual Player Studio Mock checks: (1) owner already present when `Data.init()` ran, profile loaded via current-player enumeration, exact marker save confirmed through `OnAfterSave`, and `PlayerRemoving` cleared profile/Trove; (2) Data initialized with `playersAlreadyPresent=0`, then owner joined through the actual `PlayerAdded` event; output recorded profile load/save PASS and PlayerRemoving cleanup PASS.
- Synthetic observer guard recheck with fake identities: positive integer ID 42 was admitted with no Kick/profile/Trove/store call; unlisted ID 43 was kicked once with no profile/Trove/store call. Output sequences 210–211 record PASS. Temporary `ObserverUserId=42` and test Script were removed. Final Config has no `ObserverUserId`.
- Final active Data source (255 lines) compiled: PASS, 24 functions, 908 instructions at optimization level 1 (946 at O0). Observer branch requires a positive integer distinct from owner.
- Archived live probe draft compiles: PASS, 15 functions, 598 instructions at optimization level 1 (878 at O0). Corrected `OBSERVER_ID` reference, bounded waits, refuses marker overwrite, and requires different JobId for B4/B6 PASS. Not added to Studio/Main and not executed.
- Archived owner-only Batch B Main draft compiles: PASS, 1 function, 118 instructions at optimization level 1 (126 at O0). Refuses Studio/wrong place/wrong universe/wrong namespace and refuses any configured ObserverUserId. Archive only; no Studio Main changes.
- Temporary harness and observer test Scripts/ModuleScripts were deleted. Final Rustudio Explorer readback confirmed `Server.Tests` is empty. Main remains the original 11-line Tier A + Tier B boot; Data and ReceiptService were not added to it.
- Final Studio Save completed after cleanup: Output sequences 386 and 388 confirm Save to Roblox. Final session readback: Edit mode, version field `42`, `unsaved_changes=false`, 194 instances. Config has dedicated non-production test namespace, owner ID 1692466097, and no observer ID.
- Updated exact Data and Config working-source snapshots in this branch. Consolidated final mock evidence and Batch B plan. Current published version remains UNVERIFIED; Save is not Publish.
- **No live Batch B DataStore request, real player profile-key operation, fresh live server rejoin, B6 read-only live observation, live shutdown/throttling test, publish, production change, purchase, or Robux spend occurred.** D17 per-batch approval is still required before any live action.

---

- Final post-regression save: after rerunning H0–H14 against the 255-line typed-observer-guard Data module (15/15 PASS, 0 FAIL), the temporary harness was removed, Config was confirmed free of synthetic ObserverUserId, Main remained unchanged, and Server.Tests was empty. Rustudio Save completed; final session is version 42, Edit mode, unsaved_changes=false.

- Final safe save: invoked Rustudio Save after restoring Config to its original 93-line state with no ObserverUserId, removing temporary test scripts, and verifying Main unchanged. Rustudio reports version 40, Edit mode, `unsaved_changes=false`, 193 instances, and Server.Tests empty. This is a successful save to Roblox, not a verified publish.

- Prepared and compiled a guarded Batch B Main draft (1 function, 126 instructions). It refuses to start in Studio or outside the exact place/universe and dedicated namespace; on a valid live test server it starts only Data then the server-only Batch B probe. It remains archived in GitHub only; Studio Main is unchanged and the draft has not been executed.

## 2026-12-16 — Batch B observer bypass verification

- After adding the optional no-profile observer bypass to Data.loadProfile, reran the archived H0–H14 fake-store harness in Studio Play against the updated Data module: **15/15 PASS, 0 FAIL**, storeRestored=true, liveStoreInStudio=false.
- Ran a targeted synthetic observer test with temporary Config.ObserverUserId=42. Data._test.load returned without a profile-store request, Trove, profile, or Kick: **PASS**. Restored Config to its original 93-line source; synthetic ID removed. This is a synthetic test identity, not the designated second Roblox account.
- Data module compile: PASS (24 functions, 946 instructions). Probe compile: PASS (15 functions, 878 instructions); probe remains archive-only and not executed.
- Stopped Play, removed the temporary harness ModuleScript, and verified Server.Tests is empty; Edit DataModel is 193 instances. Main unchanged.
- B6 remains disabled until the real observer UserId is verified and configured. No live DataStore request, profile-key operation, or publish occurred.

---

## 2026-12-16 — Observer safeguard and Studio state re-audit

- Added an optional BatchBTest.ObserverUserId no-profile bypass at the start of Data.loadProfile. It only admits an observer ID distinct from the owner and returns before Trove creation and before any profile-store call. The observer ID is still unset; all other non-owner players remain rejected.
- Cleaned the archived Batch B probe to use one OBSERVER_ID variable. It remains nil, so B6 is fail-closed. Probe compilation: PASS, 15 functions / 878 instructions. It remains archived only, not inserted into Studio/Main and not executed.
- Re-read Studio Data, Config, Main, Tests tree. Data includes the optional observer branch; Config still has no observer ID configured; Main is unchanged and does not start Data; Server.Tests is empty.
- Archived the exact current Data source snapshot. The new observer branch is compile-verified but not behavior-tested with a designated observer because no second-account Roblox UserId is verified.
- Rustudio Output seq 42 reports a successful save to Roblox; session version is 38. The editor still reports unsaved_changes=true; published version and the remaining dirty-state cause are UNVERIFIED. Do not infer publish from Save.
- No Batch B live DataStore request, profile-key operation, publish, or production change occurred. D17's specific live-batch approval remains mandatory.

---

## 2026-12-16 — Preliminary Batch B probe draft and Studio Player check (superseded/retained)

- Initial server-only Batch B player-profile probe draft covered owner profile load, marker save, repeat-join readback, and a read-only second-server `ProfileStore:GetAsync` observation. Its 12-function / 640-instruction revision refused to overwrite a different existing marker; it has since been superseded by the corrected 15-function / 749-instruction draft recorded below. Neither draft was added to Studio/Main or executed.
- Source audit reconfirmed ProfileStore's `GetAsync` path calls native `DataStore:GetAsync` when live access is available; it does not invoke `StartSessionAsync`, `EndSession`, `Save`, or `UpdateAsync` for that read-only observation. This is code-path evidence only, not a live API test.

- Follow-up Studio Play check: actual owner Player loaded through a manual `Data.init()` call using ProfileStore.Mock (`Data._test.storeIsMock() == true`). A marker save was confirmed through `Data.saveConfirmed` / `OnAfterSave`; after arming a PlayerRemoving observer and stopping Play, both `Data.get(player)` and `Data.trove(player)` were nil. Rustudio Output sequences 35–38 show the PASS messages. This proves the real Player lifecycle wiring in Studio mock mode only, not live persistence. Main remained unchanged and Data was not added to its boot list.

## 2026-12-16 — Batch B owner gate and Studio fake-store execution (ChatGPT / Rustudio)

- Owner Roblox UserId `1692466097` was corroborated from Rustudio's signed-in account Output (`arima (@Roarlings123)` and avatar user ID). This resolves the previous audit's unverified-ID blocker.
- Implemented a temporary Batch B guard at the beginning of `Server.Data.loadProfile`: exact place/universe check, exact dedicated store/prefix check, Studio live-store prohibition, then owner UserId check. All checks occur before Trove creation and before `StartSessionAsync`.
- Updated isolated test-place Config to store `P0_PlayerProfiles_BatchB_20261215`, prefix `P0B_Player_`, owner `1692466097`, place `122381743902063`, universe `10787052135`; `UseLiveStoreInStudio=false` remains unchanged.
- Main was not modified. It still starts Net, Analytics, Tier A and Tier B only; Data and ReceiptService were not started.
- Implemented temporary server-only `Server.Tests.BatchBFakeStoreHarness`, kept outside Main, and manually ran it twice in Studio Run. The final run returned **15/15 PASS, 0 FAIL**, `storeRestored=true`, and `liveStoreInStudio=false`.
- H0 proved that a non-owner is rejected before any fake `StartSessionAsync` call and before Trove creation. H1–H14 passed: successful load, nil and thrown load, future and missing migrations, leave during load, session loss, explicit release, save confirmation success, predicate mismatch/throw, save throw, session end during save, and bounded timeout.
- Follow-up real-Player Studio Play integration: a server-side command called `Data.init()` for the signed-in owner Player after asserting exact place/universe, Studio mode, and `UseLiveStoreInStudio=false`. `Data._test.storeIsMock()` returned true; profile loaded through actual Players/current-player wiring; marker `P0B-STUDIO-MOCK-20261216-R1` was confirmed by `Data.saveConfirmed` / `OnAfterSave. After Play was stopped, Output confirmed `PlayerRemoving` cleared both `Data.get(player)` and `Data.trove(player)`. **STUDIO MOCK PASS**; no live DataStore access. Main remained unchanged.
- Re-audited the archived server-only Batch B probe draft. Corrected its B4 logic so a marker on the same JobId is PARTIAL, not a fresh-server PASS; existing conflicting/malformed markers are not overwritten; owner profile wait is bounded; B6 now requires a read-only `GetAsync` result with active `Session.PlaceId` matching the test place and a non-empty `Session.JobId` different from the observer JobId. Removed UserId from log output. Rustudio's Luau compiler returned `ok=true` (15 functions, 749 instructions); the draft remains in the GitHub archive only, not in Studio/Main and not executed.
- B6 requires a verified temporary ObserverUserId path. Data.loadProfile now includes a no-profile observer bypass before Trove creation and all profile-store calls; this passed a targeted Studio Play test using synthetic UserId 42 (zero store calls, no profile, no Trove, no Kick). The real observer ID remains unset, so B6 stays disabled/UNVERIFIED until that account is verified and configured in Config/probe. Updated the Batch B plan accordingly.
- Rustudio final readback after Studio Play: Edit mode, session version 38, 193 instances, `Server.Tests` empty, Main unchanged, Config still uses the dedicated namespace and `UseLiveStoreInStudio=false`; `unsaved_changes=true` remains unresolved. Output seq 42 records a successful Save to Roblox, but publish status is unverified. No publish, discard, or reload.
- Archived exact runner source at [[Phase0-Batch-B-Studio-Fake-Store-Harness-2026-12-16]], current test-place Data/Config working sources at [[Phase0-Batch-B-Test-Place-Data-Working-Source-2026-12-16]] and [[Phase0-Batch-B-Test-Place-Config-Working-Source-2026-12-16]], and evidence at [[Phase0 BatchB FakeStore Live Evidence]]. Updated the harness spec and Batch B plan. Documentation branch: `phase0-batch-b-studio-fake-results-2026-12-16`.
- **Important limitation:** Rustudio editor remains `unsaved_changes=true` after Auto-Recovery. Tests ran against the active recovered Edit DataModel, not a cleanly reloaded or independently verified published baseline. Output seq 42 records a successful Save to Roblox; no publish, discard, or reload occurred. No live DataStore access occurred. No Batch B persistent key was created/read/written.
- The mock tests do not prove real player-profile persistence, live cross-server locking, fresh-server rejoin, live throttling, or shutdown release. Batch B remains incomplete; D17's per-batch explicit approval is still required before any live DataStore execution or publish.
- Temporary harness module source was archived and the ModuleScript deleted from the live Studio tree; `Server.Tests` is empty again. Keep the owner gate and dedicated namespace as unactivated test-place preparation; do not add Data to Main before the remaining probe review and D17 approval.

---

## 2026-12-15 — Phase 0 Batch A preparation (ChatGPT / read-only inspection)

- Read current D17 in Decisions, Phase Tracker, Phase 0 Closeout, Script Registry, and the verified repaired-source manifest.
- Rustudio read-only inspection: Android session on `ChopATree_Phase0_Test`, place `122381743902063`, universe `10787052135`, Edit DataModel version field `28`, 193 instances, `unsaved_changes=true`, no Team Create session. Output included an Auto-Recovery message for 95 instances. No save, discard, source edit, Play, Run, or publish was performed.
- Inspected current live source: `ServerScriptService.Server.Main`, `Loader`, `Net`, `Phase0TierAProbe`, `Phase0TierBProbe`, `Analytics`, `ReplicatedStorage.Shared.Config`, and `StarterPlayer.StarterPlayerScripts.Phase0TierAClient`.
- Main currently starts Net, Analytics, Tier A probe, and Tier B probe. Player Data and ReceiptService are intentionally not started. Do not use Tier B controls during Batch A.
- Tier A client controls already cover T2 (one valid + four invalid payloads), T3a (15 requests at 2-second intervals), and T3b (10-request burst). Expected reports and safety limits are documented in the new Batch A plan.
- Loader failure injection has no dedicated current live probe. The plan proposes temporary test-only require/init failure fixtures, followed by exact restoration and a final normal-boot smoke test.
- T3a can test legitimate cadence under the actual mobile transport but the current probe does not collect numeric round-trip latency. The plan explicitly does not claim an RTT benchmark.
- Created [[Phase 0 Batch A Boot Network Test  Plan]] and linked it from Phase Tracker on branch `phase0-batch-a-plan-2026-12-15`.
- No code was changed. No live test was executed. No publish occurred. Plan status: DRAFT — OWNER APPROVAL REQUIRED.
- Execution blockers: reconcile Rustudio unsaved changes and confirm the exact published build before publishing or joining live servers. The branch is based on main merge commit `13f91fbfa79ba3e2d5cef89ab40bef468ec7f0fb`; main was not modified.

## 2026-12-15 — Phase 0 Tier B live cross-server session handoff (ChatGPT / owner-operated Roblox client)

- Ran the isolated synthetic ProfileStore session test in `ChopATree_Phase0_Test` (place `122381743902063`, universe `10787052135`, published version `27`).
- Test configuration read from Rustudio before publication: store `P0Accept_20261214`, synthetic key `P0T_LOCK_K4`, run ID `T6-20261215-R2`. These identifiers are source-verified from the pre-publish Studio readback; the in-game inspection panel did not display them.
- Owner-provided live inspection showed 25 records for the run: 18 `A_WRITE`, 1 `A_RELEASE`, 1 `B_ACQUIRED`, 3 `B_WRITE`, 1 `B_RELEASE`, and 1 `READBACK_RELEASE`. A sequence was 1–18; B sequence was 1–3.
- Two distinct server JobIds were observed: `43e45bc3-8109-49dd-8c29-ba58410b2abd` and `bf23d830-8ebf-41d6-8a16-e4602412d24a`. The final read-only inspection reported `activeSession=none` and `No records changed.`
- A separate live panel message confirmed: `A final External save is confirmed by OnAfterSave.`
- Verdict: **PASS for the synthetic cross-server ProfileStore session handoff and saved-record readback.** This does not complete all Phase 0 acceptance or all Batch B requirements. Actual restart/rejoin lifecycle, DataStore failure/throttling, shutdown release, and full player-profile integration remain outstanding.
- No production DataStore namespace, production player profile, purchase, or Robux spend was used.
- Updated the Phase Tracker on this isolated documentation branch and added [[Phase 0 Tier B Live Evidence]].
- Evidence limitation: screenshots were supplied in the conversation and described in the report, not committed as image assets. Rustudio disconnected during this documentation pass, so the exact Tier B probe/client source could not be re-exported or fingerprint-archived. Do not treat the evidence report as a substitute for a source archive.
- Next per D17: prepare Batch A's bounded test plan first; retain the remaining Batch B checks as open work. Each live batch still requires separate explicit owner approval.

---
title: Dev Log
tags:
  - development
  - log
created: 2026-12-12
---

# Dev Log

## 2026-12-18 — Six-plot server allocator and map-scope correction (ChatGPT / Rustudio + GitHub)

**Historical initial batch (later amended by D53/D65):** lobby, exactly six plots, and all six biome groups from the repaired GLB. Seed machines, hauling stations and shops were initially deferred. D53 later added four shop building placements to the owner/modeler schedule; D65 later added seed-conversion machines and hauling stations required for first-session onboarding. D38 asset ownership remains active.

### Local candidate changes

- Backed up the pre-edit local candidate to `ChopATree_Phase1_LocalDev_P1A5_Schema_v2_Candidate_PRE_SixPlot_20261218.rbxl` (231,446 bytes; 1,331 instances).
- Added `Config.World` with exactly six plot IDs, the six approved biome names and a six-player server-size target.
- Added `ServerScriptService.Server.PlotService`. It assigns one session plot per player, frees it on departure, refuses a seventh plot assignment, exposes ownership checks and can sync owner attributes to a matching plot Model after map import.
- Added `ServerScriptService.Server.Tests.PlotServiceTests` and wired `PlotService` into `Server.Main` after Net initialization.
- Saved updated local candidate copy to `ChopATree_Phase1_LocalDev_SixPlots_LobbySixBiomes_Candidate_20261218.rbxl` (234,549 bytes; 1,333 instances). The open working DataModel remains in Edit mode with unsaved edits relative to its originally opened file; the saved candidate copy is the explicit handoff artifact.

### Verification

- Focused plot suite: **7 PASS / 0 FAIL / 0 SKIP (MOCK)**.
- Existing Phase 0 regression suite rerun after the Main startup change: **170 PASS / 0 FAIL / 11 SKIP** in Rustudio Studio. All 11 skipped checks are LIVE-ONLY; `Phase0Tests.Disabled` was restored to `true`. ProfileStore reported Roblox API services unavailable, so no live DataStore was used.
- Config, PlotService, PlotServiceTests and Main all compiled successfully in Rustudio.

| Check | Result | Evidence / limit |
|---|---|---|
| Six ordered, unique plot IDs and six biome names | PASS | 7/7 focused MOCK checks |
| Six players receive distinct slots in the allocator test | PASS | MOCK only; not six real Studio clients |
| Duplicate assignment does not allocate a second plot | PASS | MOCK |
| Seventh player is refused when all six slots are occupied | PASS | MOCK |
| Leaving player releases its slot for reuse | PASS | MOCK |
| One player per plot ownership check | PASS | MOCK |
| Server startup | PASS | Rustudio Output shows Net, PlotService, Data, Analytics and ReceiptService init completed |
| One-player Studio assignment | PASS | Test player received Player attribute `PlotId = Plot_01` |
| Actual server maximum | UNVERIFIED / NOT SET | `Players.MaxPlayers` read as 60; Creator Dashboard place setting still needs to be changed to six |
| Repaired GLB import, lobby, six physical plots and six biomes in Workspace | SKIP | GLB bytes were not available at an importable local path in this Android/Rustudio session; current Workspace still has no map |
| Six-client Studio test | SKIP | Not performed |
| Mobile FPS/memory/collision/scale test | SKIP | Cannot be measured before import |
| Live DataStore or production test | SKIP | Not performed; Studio stated Roblox API services unavailable |

### Important implementation boundary

The allocator is a first server-side foundation, not a finished plot system. Physical plot models, plot boundaries, planting checks, growth, player-specific plot presentation and persistent assignment are not implemented yet. Ownership is allocated per server session; saved plot contents remain in the existing player profile model and were not modified here.

The 1,119-child `ServerStorage.OriginStack_Parked` collection was not moved. Its MeshParts include temporary `rbxtemp://` references; treating them as ready map assets would create broken references. The repaired map is the only accepted map source for the current batch; its coordinates are GLB units, not verified Roblox studs.

No map assets were uploaded, no production place was opened or changed, no game was published, no player data was touched, and no purchases or Robux were used.


## 2026-12-16 — Minimum published-version guard saved as version 47 (ChatGPT / Rustudio)

- Static audit found the guarded Main/probe did not reject the older version-45 publication, which contains retired R1 code. Added a minimum published place version of 46 to both Main and `Probe.livePlace()`; any server below version 46 now refuses to start or load a profile.
- Main compile **PASS**: 1 function, 125 optimized instructions / 133 O0. Probe compile **PASS**: 25 functions, 1,257 optimized / 1,434 O0.
- Studio Run guard **PASS** at Output seq102: Main refused startup in Studio. No DataStore request occurred.
- Save succeeded at Output seq112. Rustudio session: version 47, Edit mode, 195 instances, `unsaved_changes=false`. Local backup: `/data/user/0/io.github.rippelz.rustudio/files/imports/ChopATree_Phase0_Test_v47_R2_VersionGuard_PrePublish_Backup.rbxl` (119,558 bytes, 195 instances).
- Version 45 is the last observed Publish event. Version 47 is saved but not published. Rustudio MCP's `save` is save-only; `publish` produced no Publish event, and `publish_to_roblox` is not an available action. Publishing remains a manual Studio operation. No live DataStore request, owner profile load, marker write, rejoin, release check or key deletion occurred.

## 2026-12-16 — Corrected R2 guarded build saved as version 46 (ChatGPT / Rustudio)

- Created two local pre-publish backups of the corrected R2 guarded DataModel (both 119,470 bytes, 195 instances): the first was initially given a v45 filename before Save completed, then a correctly named copy was created at `/data/user/0/io.github.rippelz.rustudio/files/imports/ChopATree_Phase0_Test_v46_R2_Guarded_PrePublish_Backup.rbxl`.
- Rustudio Save completed at Output seq95. Session readback: Edit mode, place version 46, 195 instances, `unsaved_changes=false`.
- Version 45 remains the last observed Publish event (Output seq56); version 46 is saved but not yet published. No live DataStore request, owner profile load, marker write, rejoin, release check, or key deletion occurred.

## 2026-12-16 — Batch B shutdown-race correction and run-marker rotation (ChatGPT / Rustudio)

- Reconnected to the isolated test place, PlaceId `122381743902063`, UniverseId `10787052135`, Edit mode, version 45, 195 instances. The Output log contains a successful Publish event at seq56, followed by a separate Save confirmation error at seq58–59 (`revision 45 did not confirm isPublished=false`). Publish is observed; the later Save attempt failed. The editor still reports `unsaved_changes=true`.
- Confirmed Main, Data, Config and the original Batch B probe exactly matched their archived working-source snapshots before the correction.
- Static review found a shutdown race: B5/B10 checked `ProfileStore.IsClosing` before a yielding raw `GetAsync` but not after it returned. Added a post-read shutdown check so a shutdown that begins during the read fails closed and cannot be misattributed to PlayerRemoving.
- Rotated the single-use run marker from R1 to R2. R1 was conservatively retired during the probe correction; no live owner join or DataStore operation occurred. A publication without an owner join does not consume R2. New marker: `P0B-20261216-R2`.
- Updated Probe compiled in Studio: **PASS**, 25 functions, 1,233 optimized instructions / 1,424 O0. Studio Run guard **PASS** at Output seq90; Main refused to start in Studio. No DataStore request was made.
- Updated archived source and approval/status records on branch `phase0-batch-b-r2-shutdown-race-2026-12-16`. No live DataStore operation, key mutation/deletion, production change, or additional publication occurred.

## 2026-12-16 — Master Guide consistency and Batch B status reconciliation (ChatGPT)

- Took over the pending Master Guide synchronization while Claude accounts were unavailable. Created isolated branch `chatgpt/master-guide-batch-b-sync-2026-12-16` from Master Guide branch commit `266bc3ca086c8b5bd5e4329c02cd5cc021873988`; no merge to `main`.
- Re-read the full 680-line Master Guide v1.0 and linked vault notes. Found that the linked Phase Tracker, Dev Log, Home and AI Start Here still described the earlier D18/D17 state and did not include the newly approved Batch B B1–B5 + B10 scope.
- Reconciled Phase 0 status against the latest main-branch tracker and Batch B approval document. Preserved the distinction between Batch A's evidence-limited PASS, Studio MOCK results, owner-reported version-45 publication, and unverified live Batch B behavior.
- Updated the Master Guide's Phase 0 finishing section and synchronized the tracker/start pages and decision records. Older v0.3 tabs are explicitly marked historical/superseded rather than silently rewritten.
- Static inspection of the archived Batch B source found that its `ActiveSession` metadata layout and `ProfileStore:RemoveAsync` boolean contract match the upstream ProfileStore implementation. The exact vendored package revision is not present in the vault, so this is an upstream API cross-check, not a local runtime test.
- Rustudio reported its browser tab disconnected/backgrounded. No Studio edits or runtime tests were made.
- No live DataStore request, profile operation, key deletion, publication, production edit, purchase, receipt, Robux spend, or gameplay implementation occurred in this session.

## 2026-12-16 — Batch B guarded preflight staged and saved (ChatGPT / Rustudio / GitHub)

- Recorded the owner's explicit approval for B1–B5 + B10 only in [[Phase0 BatchB Approval Scope]]. B6, B7, B9 live request flooding, production, other player profiles, purchases/receipts, Robux, analytics delivery, and gameplay remain excluded.
- Merged PR #15 stale-marker remediation at `7079beda9c15137d7d4068190ea44ecef7dc2e24`; merged PR #16 B5 release/B10 exact-key cleanup and approved-scope update at `2a5e80d50b738312fcdc61f0477321b8fa3e3e27`.
- Reopened isolated test-place historical version 33. Its 85-line Config and 215-line Data sources matched their archived rollback files exactly after stripping Rustudio line-number display. Version 33 remains the exact Config/Data rollback baseline.
- Reopened isolated test-place version 44, verified its Batch B Config and 255-line Data guard, then installed the archived guarded Batch B Main and server-only probe. Config and Data were unchanged; `Server.Tests` remained empty.
- Final installed compilation: Main PASS (1 function, 118 optimized instructions / 126 O0); probe PASS (25 functions, 1,226 optimized / 1,417 O0); Data PASS (24 functions, 1,000 optimized / 946 O0); Config PASS (2 functions, 142 optimized / 379 O0).
- Studio Run guard test PASS: Output seq49 logged `[P0-BATCH-B] Main refused to start: wrong place, Studio, or unsafe namespace/config.` Main returned before Loader/Data/probe startup. This did not access a live DataStore.
- Rustudio Save completed to Roblox: Output seq54 confirms save; final session Edit mode, place version 45, 195 instances, `unsaved_changes=false`. This is a save, not Publish. Confirmed local copy: `ChopATree_Phase0_Test_v45_BatchB_Guarded_PrePublish_Backup.rbxl` (119,338 bytes, 195 instances).
- **No live Batch B DataStore request, profile-key read/write/delete, real player-profile load, fresh-server rejoin, PlayerRemoving release test, B10 cleanup, publication, production change, purchase, or Robux spend has occurred.** B1–B5 and B10 remain UNVERIFIED until the published guarded build is tested in live servers.
- Latest published version of the isolated test place remains UNVERIFIED. Confirm it in Creator Dashboard Version History and reconcile against saved version 45 before publishing. Do not infer publication from the saved version number.
- PR #16 merged while its Codex review status comment still reported `running`; `list_pull_request_reviews` returned no formal review submissions and `list_pull_request_review_threads` returned no inline threads. The PR patch was manually inspected, compiled in Studio, and the Studio guard was run. Do not describe the Codex review as completed/clean.
- Next: verify the exact published version; publish the approved guarded build only to the isolated place; run B2/B3, wait for B5 PASS before B4 rejoin, then verify B10 exact-key removal. After cleanup, restore and publish the exact rollback build.

---

## 2026-12-16 — Batch B implementation-readiness re-audit (ChatGPT / Rustudio + GitHub)

- Confirmed PR #11 is merged into `main` at merge commit `4f1317969b7337d1cba6208771c66a67d8709f8e`. No review submission or inline review thread was present when checked; the Codex review status comment still reported `running` at that time.
- Re-read the live Rustudio `Server.Data`, `Main`, `Config`, `Trove`, and `Loader` sources. `Data._test` exposes the expected injection/load/release seams; `Data.init` still hooks real player lifecycle events; `Main` still excludes Data and ReceiptService; `Config.Data.UseLiveStoreInStudio` remains false.
- Verified the fake-player compatibility assumption against the current `loadProfile`: before profile completion it accesses only `Parent`, `UserId`, `Name`, and `Kick`; the release test seam accepts the fake table identity directly. Trove's table cleanup supports fake signal connections implementing `Disconnect`.
- **New implementation blocker confirmed:** current `loadProfile` begins by checking the module's Trove map, then creates a Trove and calls `StartSessionAsync`; there is no owner UserId allowlist. H0 is therefore not currently runnable/passing. The mandatory owner check must be added before both operations. The exact owner UserId remains unverified and must not be inferred from avatar-loading logs.
- Rustudio remains Edit mode on place `122381743902063`, universe `10787052135`, published baseline version `33`, with `unsaved_changes=true`. File Sync reports no attached project. No save, discard, reload, source edit, Play, Run, or publish was performed. The dirty state remains unexplained.
- The Studio fake-store harness remains DESIGN ONLY. No tests were run. No live DataStore access, test-key creation, or Batch B publication occurred. D17's explicit live-batch approval remains required.


## 2026-12-15 — Batch B Studio fake-store harness design (ChatGPT / Rustudio source audit)

- Re-inspected current `Server.Data`, `Trove`, and vendored ProfileStore source. Confirmed `Data._test` exposes store injection, load, release, and mock-state seams; `Data.init` must not be called by the isolated harness because it hooks real PlayerAdded/PlayerRemoving and schedules profile loads for all players.
- Confirmed ProfileStore `GetAsync` uses native `DataStore:GetAsync` (not UpdateAsync) and transforms missing-profile defaults only in the returned in-memory value. This supports the non-mutating B6 session-metadata observation design.
- Added [[Phase0 BatchB FakeStore Harness]] specifying a disabled server-only Studio harness, fake player identities, fake profile/signals, deterministic event control, bounded timeouts, cleanup, and 14 acceptance cases covering load, migration, leave-during-load, session loss, release, and save-confirmation failure/success paths.
- The harness is a design document only: no test module was added to Rustudio, no Studio test was run, and no result is claimed.
- Updated the Batch B plan with the native GetAsync implementation evidence and linked the harness specification from Phase Tracker.
- Rustudio remains Edit mode, PlaceVersion 33, 193 instances, `unsaved_changes=true`; no save, discard, reload, source edit, Play, or publish was performed.
- No live DataStore access, test key creation, purchase, Robux spend, or production change occurred.


## 2026-12-15 — Batch B plan safety review corrections (ChatGPT / GitHub + Rustudio source audit)

- Checked PR #9 review status and inline Codex feedback. Review identified that the proposed owner-only probe ran too late: `Data.init` connects `PlayerAdded` and schedules `loadProfile` for every player, so a non-owner could trigger profile access before the probe's owner check.
- Updated the Batch B plan with a mandatory owner UserId allowlist check at the beginning of `Data.loadProfile`, before Trove creation or `StartSessionAsync`, covering both new and already-present players. Added B0 acceptance criteria. Exact owner UserId must be verified from the owner account, not guessed.
- Inspected vendored ProfileStore `StartSessionAsync` implementation. It sets a force-load request on the initial session conflict, can publish an end-session message on a subsequent retry, and its retry logic can progress to session stealing after the configured wait. It is not a safe passive contender probe.
- Replaced B6 with read-only `ProfileStore:GetAsync` observation from Server B, checking the stored active-session PlaceId/JobId while Server A holds the owner profile. The contender must not call `StartSessionAsync`, `EndSession`, `Save`, or any write path.
- Updated the Batch B plan and Phase Tracker. PR #9 was subsequently merged; the follow-up hardening and harness specification are now proposed in clean PR #11. No Rustudio source was edited, no DataStore was accessed, no key was created, and no publish occurred.
- Rustudio remains on PlaceVersion 33 in Edit mode with `unsaved_changes=true`; this unexplained state is untouched.


## 2026-12-15 — Phase 0 Batch B source audit and test plan (ChatGPT / Rustudio)

- Read current D17 decision, Phase Tracker, Data and Remotes contract, Technical Debt Register, Phase 0 save-hardening record, Tier B evidence, and archived DataTests.
- Rustudio read-only inspection: Android session on `ChopATree_Phase0_Test`, place `122381743902063`, universe `10787052135`, published baseline PlaceVersion `33`, Edit mode, 193 instances, `unsaved_changes=true`. No save, discard, reload, source edit, Play, or publish was performed during this audit.
- Current `Main` still starts Net, Analytics, Tier A, and Tier B; Data and ReceiptService remain excluded. `Server.Tests` exists but is empty.
- Current Config still uses `StoreName = "PlayerData"`, `KeyPrefix = "Player_"`, and `UseLiveStoreInStudio = false`. Data module is implemented but not active in Main. It uses ProfileStore session loading, UserId association, Reconcile, migration, OnSessionEnd, PlayerRemoving release, and OnAfterSave-based save confirmation.
- ProfileStore source inspection confirms a BindToClose path in live DataStore Access state: active profiles are saved with reason "Shutdown" and the shutdown handler waits for active load/save jobs. This is source evidence only, not live shutdown acceptance.
- Read-only DataStore API scan found live entry points only in Data, Phase0TierBProbe, and the ProfileStore package. Tier B uses separate synthetic store/key identifiers and is not the player Data store.
- Archived DataTests references TestKit and Fakes modules absent from the current repository tree. Do not restore DataTests alone and claim it is runnable.
- Prepared [[Phase0 BatchB Data Session Audit and Test Plan]] on branch `phase0-batch-b-data-session-plan-2026-12-15`. Proposed live namespace: `P0_PlayerProfiles_BatchB_20261215` / `P0B_Player_`. Plan covers owner-only server probe, save confirmation, fresh-server rejoin, controlled shutdown, Studio fake-store failures, exact-key cleanup, and source restoration.
- No Batch B source changes, live DataStore key creation, real player profile access, publish, purchase, or Robux spend occurred. The plan remains DRAFT; D17 requires explicit owner approval of the specific live batch before execution.


Newest first. Add one entry per session. Use the Session Log template.

## 2026-12-17 — Batch D isolated real receipt DataStore verification (ChatGPT / Rustudio)

- Owner approved the bounded no-purchase test in `ChopATree_Phase0_Test` (PlaceId `122381743902063`, UniverseId `10787052135`). Rustudio Output confirmed `DataStores: live`; the dedicated namespace was `P0_ReceiptLedger_Integration_20261217`. The Main experience and its DataStores were not used.
- Three generated synthetic receipt/claim keys were written using real Roblox `UpdateAsync` calls. All tests used synthetic receipt metadata and fake in-memory player/profile tables; the server had zero real Players.
- Normal receipt: first processing and duplicate replay both returned `PurchaseGranted`; ledger state was `granted`; synthetic grant count remained exactly 1.
- Ambiguous response: a wrapper deliberately raised a transport error after the real `UpdateAsync` committed. First processing returned `NotProcessedYet`; retry reclaimed the pending record, saved the synthetic grant once, completed the ledger, and duplicate replay returned `PurchaseGranted`. Ledger attempts=2; grant count=1.
- Contention: two independent `ReceiptService` module instances claimed the same real DataStore key concurrently in one server. Exactly one returned `CLAIMED`, one `BUSY`; claim release succeeded. This is same-server contention, not a two-server test.
- Stopped and restarted the Rustudio Play session. Both successful receipt records read back as `granted` from persistent DataStore. Removed the exact three generated keys with `RemoveAsync`; follow-up `GetAsync` checks confirmed all three absent.
- Existing Studio MOCK suite rerun: **15/15 PASS**. `ReceiptService` and `ReceiptLedgerTests` Luau compilation: PASS.
- The first combined harness attempt stopped after the normal case due an invalid test-only product key registration; no ambiguous-case write occurred in that attempt. The ambiguous scenario was rerun successfully with an isolated cloned `ReceiptService` and the configured `TEST` key. The correction and final outcomes are documented in [[01 Phase 0 - Foundation/05 Batch D - Receipts/Batch D Receipts Overview]].
- **Not tested:** actual `MarketplaceService.ProcessReceipt` platform delivery, an actual Developer Product purchase, real ProfileStore/player-profile integration, or simultaneous requests from two separate Roblox server JobIds. Do not mark these as PASS.
- No Robux was spent; no production profile was read or changed; no Main-place code, place version, or publication changed. Temporary service clones existed only in the Play DataModel. Rustudio was stopped and the published test-place version 50 reopened in Edit mode, 199 instances, `unsaved_changes=false`.
- Verdict: **PASS — scoped real DataStore ledger integration; PARTIAL — full Phase 0 receipt acceptance**. Phase 0 remains not fully accepted.

## 2026-12-15 — Phase 0 Batch A live execution and restoration (ChatGPT / owner-operated Roblox client)

- Owner authorized Batch A and subsequently granted authority for changes within the isolated test experience. All work remained on ChopATree_Phase0_Test, place 122381743902063, universe 10787052135.
- A0: reloaded published PlaceVersion 29 to resolve the unexplained unsaved edit state. Rustudio confirmed unsaved_changes=false; Main matched the baseline and Tests was empty.
- A4 require-failure: published version 31. Owner screenshot showed fixture JobId 25810fe3-5ef0-4fb2-a19b-55da10728577, expected require error, and Loader could not require BatchARequireFailure. PASS.
- A4 init-failure: published version 32. Owner screenshot showed JobId 1856a650-1f62-4ef1-83b1-12fb91624111, earlier Net/Analytics/Tier A/Tier B init success, expected fixture init error, and Loader BatchAInitFailure.init failed; no service start phase followed. PASS.
- T2 live RemoteEvent validation: screenshot showed 1 valid handled, 4 invalid rejected, 0 rate handlers; build TA2-20261214-2, JobId prefix aea757c1, version 29. PASS.
- T3a live cadence: screenshot showed 15 sent, 15 handled, 0 rejected/strikes; same JobId prefix aea757c1, version 29. PASS.
- T3b burst: screenshot showed 3 handled and 7 rejected from a 10-request burst; JobId prefix 9782133c, version 29. Outcome PASS; procedure PARTIAL because owner reported a misclick.
- Network type (Wi-Fi/mobile data) was not recorded; no numeric RTT is measured by the harness. Do not claim a latency benchmark.
- A5: restored Main to the original 11-line source and original four-module Loader order; deleted the temporary init fixture; re-read Main and confirmed Tests empty. Saved and reopened PlaceVersion 33 with unsaved_changes=false.
- Rustudio Studio Play on restored version 33 independently logged successful Net, Analytics, Tier A/Tier B init and start, and final boot-complete message. This is Studio corroboration, not live-server evidence.
- Owner reported a successful final live join with no errors and final message: “Tier A and Tier B probes started. PlayerData and ReceiptService were not started.” No screenshot was available because attachment capacity was exhausted. Record A1/A5 final live smoke as PASS, owner-reported, not screenshot-verified.
- Overall Batch A verdict: PASS WITH EVIDENCE LIMITATIONS. Full evidence: [[Phase 0 Batch A Live Evidence]]. Phase 0 overall remains incomplete; profile persistence, analytics delivery, receipts, and other acceptance checks remain open.
- No production place, production profile namespace, purchase, or Robux transaction was used.


## 2026-12-13 — Phase 0 save-confirmation hardening (ChatGPT)
- Re-inspected the live connected place and the verified Phase 0 source archive. The N1 defect was still present: an exception from `profile:Save()` escaped before `OnAfterSave` / `OnSessionEnd` listeners and the temporary BindableEvent were cleaned up.
- Updated `ServerScriptService.Server.Data` to catch a thrown `Profile:Save()`, warn, call `finish(false)`, and continue through the existing cleanup path.
- Added a MOCK regression test in `ServerScriptService.Server.Tests.DataTests` for a throwing `Profile:Save()`, followed by a recovery save check. Reset fake save mode to avoid a delayed stale-snapshot test callback contaminating the timeout test.
- Full Studio Play run: **161 passed, 0 failed, 11 LIVE-ONLY skipped**. Data module: 38 passed, 0 failed, 4 skipped. The previous 160/1/11 run was an intermediate test-harness setup failure; corrected test setup then passed.
- Test runner restored to `Enabled = false`. Server-only Run with runner disabled booted Net, Data, Analytics, and ReceiptService successfully. Team Create remained connected with no sync failures or unsynced edits.
- Saved the Roblox place. No publish, real DataStore access, purchase, or live server acceptance test was performed. The DataStore remained in Rustudio's in-memory Studio mode.
- Updated source archive fingerprints for Data and DataTests on branch `phase0-hardening-chatgpt-2026-12-13`; original pre-repair backup untouched. `main` was not modified.

## 2026-12-13 — Phase 0 closeout (Claude #2)
- Owner assigned Claude #2 as integration and Phase 0 closeout lead across three Claude accounts. Full evidence: [[Phase0-Closeout-Dec13|Phase 0 Closeout 2026-12-13]].
- The five Phase 0 repairs (Net duplicate names both ways, `Data.saveConfirmed` predicate guard, Analytics progression enum and level name, Analytics economy argument order, Analytics fake-service test harness) are present in the shared place and were verified in source.
- Fresh Studio run with Team Create connected: **159 passed, 0 failed, 11 skipped** (Core 23/0/1, Net 54/0/2, Data 36/0/4, Analytics 28/0/2, Receipt 18/0/2). Earlier history: 141/6/11, then a 159/0/11 run taken while Team Create was disconnected.
- `Phase0Tests` was set back to Enabled = false after the run; a server-only Run then booted cleanly.
- Pre-repair backup is in this repo at `ChopATree Backup (Phase 0)/Backup-2026-12-13/` (commit `a4399ef`); its files match `MANIFEST.md`. The repaired code is not in GitHub yet.
- Phase 0 verdict: Studio-verified, live acceptance outstanding. Open findings (F2 strikes on rate limits, F3 production store name, F5 to F8, N1 to N3) are in the closeout note. No gameplay was built; the map and `OriginStack_Parked` questions are unchanged.

## 2026-12-13 — Vault optimization branch prepared
- Created isolated branch `vault-optimization/2026-12-13` from the then-current `main` head `e19dccad074b5f443a4187c4e1a72b1ece6a93f1`.
- This branch consolidates the Phase 0 tracker and Dev Log updates, repairs navigation and agent handoffs, and adds an AI entry point, script registry, and technical-debt register.
- `main` was not modified. No branch was merged. The original pre-repair backup was not edited.
- The repaired Luau source was not available as verified GitHub content during this documentation pass; no repaired-code files or hashes were fabricated. See [[Phase0-Closeout-Dec13|Phase 0 Closeout]] and [[AI Start Here]]. This was accurate at the time; the archive was completed in the follow-up session below.
- Follow-up branch audit corrected the Phase Tracker closeout link, clarified the shared Working Agreement and GitHub verification procedure, and aligned this log with the Technical Debt Register. See [[Vault Optimization]].

## 2026-12-12 — Vault created; GitHub access check
- Owner asked for repo access to `arima-ki/ChopATree`. Claude had no GitHub connector or `add_repo` tool; unauthenticated requests failed. See [[Phase0 Session]].
- Owner confirmed `CLAUDE_SYNC_TEST.md` was inserted through GitHub (likely Project knowledge sync). Contents: "Created in Obsidian Android to test two-way synchronization."
- This vault was generated from everything Claude knew.

## Earlier (dates not recorded)
- Owner wanted development to start in Roblox Studio through Rustudio in the `ChopATree` place.
- Owner asked to scale the map to avatar (human) scale and remove the stacked-model bug in front of the entrance.
- Owner then said: "before anything else, implement phase 0" — workplace skeletons from the PDF (Loader, Config, Net, Data/ProfileStore, Analytics, receipt skeleton, anti-exploit basics), production-ready, with Studio kept in the foreground.
- **Outcome of these requests: not recorded. UNVERIFIED.**
- Design history: concept doc → GDD v0.2 → v0.3 commercial redesign (see Game Bible (removed 2026-12-28), [[Conflicts and Superseded]]).

## Open technical debt
Tracked in [[Technical Debt Register]]. Keep finding status, severity and next steps in that register rather than duplicating the list here.


## 2026-12-13 — Repaired Phase 0 source archived and verified

- Exported `Net`, `Data`, `Analytics`, `AnalyticsTests`, and `DataTests` directly from the live Rustudio Edit DataModel. No live source was edited, tests were not run, and the place was not published.
- Uploaded all five files plus README and manifest to `03 Development/Phase 0 Repaired Source/` on the isolated source-archive branch, then copied them into the combined vault review branch.
- Fetched each GitHub file back and verified its UTF-8 byte count, newline count, and rolling check hash against values computed from the live Studio source. All five matched.
- `DataTests` is unchanged and matches the pre-repair backup fingerprint. The other four are the repaired versions. The original pre-repair archive remains separate and untouched.
- Team Create was connected at final verification with no sync failures or unsynced edits. No merge to `main` was performed.
- Combined review branch: `vault-optimization-with-phase0-source/2026-12-13`. The source-only archive branch remains available separately.


## 2026-12-17 — Batch C/D mock implementation in isolated test place

- Added a dedicated per-PurchaseId receipt ledger candidate in the isolated test place's Rustudio Edit DataModel. The receipt handler remains outside Main and is not running at startup.
- The new receipt ledger test module passed 15/15 MOCK checks; the test module is preserved under Server.Tests in the Edit DataModel.
- Analytics mock test module passed 13/13; one additional Studio Play call using the actual local Player was accepted by the wrapper.
- Current Config, Data, ReceiptService and test modules were Luau-compiled successfully. The Batch B Data owner/place/universe/namespace/keepalive guard was restored from the guarded working-source snapshot and retained.
- The Edit DataModel was saved to the isolated test place as version 50 after a local backup; it remains unpublished. No real DataStore request, real receipt, purchase, Robux spend, or Creator Hub delivery occurred.
- Batch C/D live checks remain separately gated; do not mark Phase 0 fully accepted.


## 2026-12-17 — Isolated ProfileStore live-DataStore save/load round-trip

**Scope:** isolated ChopATree_Phase0_Test Edit DataModel only; published place version 50 / PlaceId 122381743902063 / UniverseId 10787052135. Used a dedicated synthetic ProfileStore namespace P0_ProfileRoundTrip_Test_20261217 and prefix P0_PROFILE_TEST_; no production profile store or production key was accessed.

- Rustudio Output confirmed DataStores: live before both Play runs. The ProfileStore module reached DataStoreState = Access and logged that Roblox API services were available.
- The first Play run used the real local Player through Data.init(). Data.saveConfirmed confirmed that the synthetic profile's sentinel coins = 7654321 was saved through ProfileStore OnAfterSave. The profile session was explicitly ended through Data._test.release.
- After stopping that Play run, a separate fresh Play run loaded the same synthetic profile key and read back coins = 7654321. The runner reported PASS and explicitly released the profile session.
- The release seam invokes the same internal release path used by PlayerRemoving, but the test did not simulate the actual PlayerRemoving event, a published live-server restart/rejoin, shutdown, throttling, or failure recovery.
- Cleanup ran in a separate server-only Run. ProfileStore:RemoveAsync returned success for the one exact synthetic key; a subsequent GetAsync returned nil. No other keys were enumerated or deleted.
- The temporary runner was removed. ReplicatedStorage.Shared.Config was restored byte-for-byte to the repository's Batch C/D source snapshot (UseLiveStoreInStudio = false, Batch B R3 store/prefix/guard intact) and compiles. The Studio Server.Data module matched its source snapshot exactly and was not edited.
- No Main-place edit, production DataStore operation, purchase, or Robux spend occurred. After removing the temporary runner, the published test-place v50 was reopened with discard of the remaining temporary Edit DataModel changes. Final Rustudio verification: Edit mode, 199-instance baseline, unsaved_changes = false, and no TEMP instances. No new place save or publish occurred.

**Result:** PASS for the narrow Phase 0 acceptance criterion “a profile saves and loads” using a synthetic profile through the real Data module and live Roblox DataStore API in Rustudio Studio Play. The cross-server held-profile criterion remains separately covered by [[Phase 0 Tier B Live Evidence]] (two distinct live JobIds). This test does not close Batch B R3 or all Phase 0 acceptance.

See [[Phase 0 Profile Round-Trip Live DataStore Evidence 2026-12-17]].


## 2026-12-17 — Batch C Creator Hub analytics probe attempt and rollback

- Published a one-shot server-side analytics probe to the isolated `ChopATree_Phase0_Test` as PlaceVersion 51. It was configured to emit only the allowlisted `AnalyticsSelfTest` event with value 42 for the designated test account, and to refuse Studio or any other place/universe.
- Temporarily disabled `ServerScriptService.Server.Main` during the probe window to avoid starting the separate Batch B profile/DataStore path. The owner joined the isolated test experience and then left.
- Creator Hub Analytics → Explore → View events was empty on the first inspection. Rustudio did not expose a hosted server log, so probe execution, Analytics.custom acceptance, and Creator Hub delivery remain **UNVERIFIED**. An empty first inspection is not a conclusive failure; controlled-concurrency budget behavior was not tested.
- Rolled back the isolated test place: removed the temporary probe, restored `Server.Main.Disabled=false`, and published clean PlaceVersion 52. Rustudio readback confirmed Edit mode, 199 instances, no TEMP objects, and `unsaved_changes=false`.
- The main experience was not opened, edited, saved or published. No DataStore calls, receipt processing, purchases, or Robux spend occurred.
- Verdict: probe publication and rollback PASS; hosted execution/submission UNVERIFIED; Creator Hub delivery UNVERIFIED; Batch C NOT ACCEPTED. See [[Batch C Creator Hub Delivery Attempt 2026-12-17]].


## 2026-12-17 — Phase 1 map package review and GLB-first correction

- Owner confirms the existing map model is `ChopATreeTest_Map.glb`. Claude #3 also named `ChopATreeTest_Map_REPAIRED_launch_6biomes.glb` as the repaired source used for its package. ChatGPT did not receive either GLB binary or the ZIP and has not independently inspected their geometry or file differences.
- Claude #3's owner-pasted README/report says its `build_native_map.luau` created 44 anchored parts in an unparented Studio folder in memory; it reports 8 zones, 8 plots, no duplicate names, and second-build refusal. This is a reported in-memory test only, not a place import, save, publish or playtest.
- Claude #3 reports the companion `.rbxmx` is valid XML but was never loaded by Studio (UNVERIFIED); `world_anchors.json` contains 9 anchors; `source_asset_manifest.csv` lists 860 meshes and 153 textures with no permanent asset IDs; the `rbxtemp://` scan covered only the test place, while the main experience remains UNKNOWN.
- Reported anchor gaps include assumed entrance strip, moved end wall (+960), bounds-only Mossroot spawn region, proposed lobby-as-delivery zone, and missing placed hauling-station / seed-machine copies. These remain PARTIAL / PROPOSED / MISSING pending inspection of actual source geometry and approved design.
- Corrected direction: the existing GLB is the visual source of truth. The 44-part builder is optional placeholder/anchor/collision material only if a demonstrated need exists; it must not replace or be integrated over the actual map by default. Preserve the original GLB and compare it explicitly with the repaired variant.
- Added [[02 Phase 1 - Core Vertical Slice/Phase 1 Map GLB Integration Handoff 2026-12-17]] with evidence boundaries, deliverables and independent follow-ups for Claude #1 (mobile import/asset pipeline feasibility) and Claude #2 (design/anchor QA). Claude #3 remains package owner. One active writer per task; other Claudes must not edit its package or Studio place.
- No Roblox place was opened, edited, imported into, saved or published during this documentation update. Main experience remains protected. Asset upload, permanent IDs, main-place `rbxtemp://` scan, actual GLB import, scale, playtest and mobile performance remain UNVERIFIED / UNKNOWN.


## 2026-12-17 — P1-A4 Net rate-strike policy implementation (ChatGPT / Rustudio / GitHub)

- Audited the live Edit DataModel in the isolated `ChopATree_Phase0_Test` v52 place and compared active `Net` with the prior validation-order-only candidate. The old candidate did not implement the 3× strike threshold.
- Created a local pre-change backup, then updated only `ServerScriptService.Server.Net` and `ReplicatedStorage.Shared.Config`; added a Studio-only `NetRateStrikePolicyTests` module under `ServerScriptService.Server.Tests`.
- `Config.Net.RateStrikeMultiplier = 3`. Net now validates sender and payload before token-bucket handling, counts valid attempts per player/per remote inside `StrikeWindowSeconds` (the attempt window expires only after the duration is exceeded, matching `addStrike`), drops/logs ordinary overages without strikes, and strikes only on over-limit calls after the calculated 3× threshold. Invalid payloads continue to add strikes. Player cleanup clears the added state.
- Studio deterministic suite: **18/18 PASS**. Existing Receipt Ledger MOCK: **15/15 PASS**. Existing Analytics MOCK: **13/13 PASS**. All 14 ServerScriptService LuaSourceContainers and Config compile: **15/15 PASS**.
- Actual client/server RemoteEvent test using the real `Config.RateLimits.SwingAxe`: 10 calls produced 2 accepted handler executions, 8 logged drops and 0 rate-limit strikes. A separate client/server malformed-then-valid payload test showed the invalid payload was rejected/struck and the next valid request reached its handler.
- Studio Play reported no runtime errors. Expected warnings came from deliberately rate-limited requests and injected fake failures in existing MOCK suites.
- Saved and reopened the local candidate at `ChopATree_Phase0_Test_v52_P1A4_Net_Strike_Policy_Candidate_FINAL3_20261217.rbxl`; final Edit session: 200 instances, `unsaved_changes=false`. The main published place and isolated published version 52 were not saved to or published. No live DataStore/profile/purchase/receipt/Robux operations occurred.
- Source, test and verification package recorded under [[README (P1-A4 Net Strike Policy)]]. P1-A4 is implemented and verified in the local candidate; it must be adopted/reverified in the Phase 1 local development place before Phase 1 remotes are added.


## 2026-12-17 — Phase 1 local candidate P1-A4 + P1-A5 profile schema v2

- Built a separate local development candidate from a local copy of main PlaceVersion 44; preserved a pre-change backup. No published place or production data was changed.
- Integrated P1-A4 Net policy and implemented Config profile version 2. The v1→v2 migration creates missing `treeIndex` and `petIndex`, preserves existing Index tables, and keeps any legacy `encyclopedia` field unchanged. It validates all relevant types before mutation and runs before ProfileStore `Reconcile()`.
- New v2 profiles do not include `encyclopedia`; the new canonical field is `treeIndex`. Legacy conversion remains pending because the actual persisted shape is not verified; no real profile was inspected. `petIndex` is only an empty schema placeholder, not pet gameplay.
- Verification on the saved/reopened FINAL2 candidate: Phase 0 suite **170 PASS / 0 FAIL / 11 SKIP**; P1-A4 Net suite **18/18 PASS**; 23/23 source compile checks; actual client/server transport accepted 2/10 valid burst calls, dropped 8 without strikes, and rejected/struck malformed payload while accepting the next valid call.
- All profile tests used the in-memory mock. No live DataStore, production profile, cloud save, publish, purchase, receipt, Robux or Creator Hub operation occurred. Main published PlaceVersion 44 remains unchanged and profile version 1.
- Candidate and evidence: [[README (P1 Local Dev Candidate)]].


## 2026-12-17 — Post-merge FINAL3 retest and source parity (ChatGPT / Rustudio + GitHub)

- Confirmed PR #49 merged to `main` at `9e71bfaa2e9bcd3bede3a9c8fc3eb957db451888`. The merge contains local candidate source snapshots and project documentation; it did not publish the Roblox experience or change production data.
- Codex's code review completed with no major findings. No completed separate security-review result was returned; this is not a security certification.
- Reopened `ChopATree_Phase1_LocalDev_P1A5_Schema_v2_Candidate_FINAL3_20261217.rbxl` in Rustudio Android and reran the full Phase 0 test runner: **170 PASS, 0 FAIL, 11 SKIP**.
- Module results: Core 23 PASS / 0 FAIL / 1 SKIP; Net 54 / 0 / 2; Data 47 / 0 / 4; Analytics 28 / 0 / 2; Receipt 18 / 0 / 2.
- Explicitly confirmed the new `migration-before-Reconcile preserves legacy data and existing Index records` regression as **PASS**.
- Rechecked all nine Luau source files against the merged GitHub `main` snapshots: **9/9 byte-for-byte identical**.
- Stopped Play, restored `Phase0Tests.Disabled=true`, and saved the same local candidate file. Final Rustudio session is Edit mode, `unsaved_changes=false`, with `roblox_place=null`.
- Tests used ProfileStore's in-memory mock; Roblox API services were unavailable. Eleven live-only checks remain SKIP, not PASS. No real player profile, production DataStore, cloud save, publish, purchase, receipt, Robux, or Creator Hub operation occurred.
- P1-A4 remains verified in this isolated candidate only; main published PlaceVersion 44 is unchanged.
- P1-A5 migration remains safe and non-destructive for the known schema. The legacy `encyclopedia` field remains intact when present, but semantic conversion to Tree Index is still pending because no verified runtime writer or representative persisted shape was found in repository code. Do not invent a conversion or inspect real production profiles.

---

## 2026-12-17 — Daily engineering retrospective and post-restart checkpoint

- Added [[Daily Engineering Retrospective 2026-12-17]] covering the owner-requested window from 06:00 PHT to approximately 22:24 PHT.
- Consolidates today's PRs #25–#49. PR #38 was an unmerged draft superseded by #39; PR #14 remains the one open historical Batch B review.
- Records Phase 0 evidence classes, Phase 1 kickoff, original/repaired GLB audit, Claude #1's limited original-file report, P1-A4/P1-A5 implementation and verification, and remaining blockers.
- Adds specific process lessons for ChatGPT and Claude agents, including the Local Plugin versus Open Place mistake, unsaved-state hard stop, requirement-level testing, and clear evidence labels.
- Post-restart Rustudio readback: open DataModel was isolated ChopATree_Phase0_Test v52, Edit mode, 200 instances, unsaved_changes=true. The FINAL3 filename had been imported as a local plugin; the plugin was running without reported plugin errors. This did not prove FINAL3 was open as a place.
- A copy of the open test-place state was saved to /data/user/0/io.github.rippelz.rustudio/files/imports/ChopATree_Phase0_Test_pre_candidate_open_backup_20261217.rbxl (132,897 bytes; 200 instances). Rustudio confirmed the open place was unchanged.
- Open Place for FINAL3 was refused because the current test-place session had unsaved changes. discard_changes was not used. No further Rustudio changes or cloud save/publish occurred in the final inspection.
- The earlier P1-A5 evidence still records the FINAL3 file as saved and reopened before restart. Next session must open that exact .rbxl with Open Place and verify before any further tests.
- No main-place edits, production DataStore/profile operations, permanent asset uploads, purchases, Robux spend, or publish occurred during this final checkpoint.

## 2026-12-18 — Phase 1 candidate Phase 0 integration and Studio mock isolation (ChatGPT / Rustudio)

- Loaded the ro-engineer skill and support references for implementation, security boundaries, code review and test evidence. Rustudio has one active Android Studio window and no Team Create session; no separate agent coordinator was exposed. Reviews were performed as separate engineering passes using the available connected tools.
- Confirmed PR #52 (D38) merged to `main` at `c538a6265bff2ae1a629f79ec2449ee4fbfcf991`. This is the base for the isolated documentation branch; no changes were merged back to main.
- Opened main `ChopAtree` PlaceId `99568640958553`, UniverseId `10781856284`, published version 44, as a local copy. Saved a separate pre-integration backup `ChopAtree_MainPlace_v44_PrePhase0Integration_20261218.rbxl` (226,124 bytes, 1,327 instances). No main-place script or instance was edited.
- Opened the separate Phase 1 six-plot local candidate. Saved a pre-patch backup `ChopATree_Phase1_SixPlot_PreMockIsolationPatch_20261218.rbxl` (234,551 bytes, 1,333 instances).
- Source inspection found ProfileStore's built-in Studio access probe calls `DataStoreService:GetDataStore("____PS"):SetAsync("____PS", os.time())`, separate from `Data` module's mock-store selection. The previous main-v44 local-copy Studio audit had reported Roblox API access available; the diagnostic key was not removed or modified.
- In the isolated Phase 1 candidate only, added the `SkipStudioDataStoreProbe` Studio-only ModuleScript attribute guard; final attribute is `true`. In this guarded Studio mode ProfileStore sets `DataStoreState="NoAccess"`; non-Studio server behavior remains on the original Access path.
- Hardened Phase0Tests to fail closed unless Data initialization completes, `Data._test.storeIsMock()==true`, and ProfileStore is `NoAccess`. The runner now reports these two safety checks and includes the P1-A4 suite.
- Edit-mode preflight: mock selection and NoAccess confirmed; synthetic v1→v2 migration, legacy data preservation, malformed fail-closed migration and v2 template checks PASS; PlotService MOCK **7/7 PASS**.
- One-player Studio Play regression: **190 PASS / 0 FAIL / 11 SKIP**. Module summary: Safety 2/0/0, Core 23/0/1, Net 54/0/2, Data 47/0/4, Analytics 28/0/2, Receipt 18/0/2, P1-A4 rate-strike 18/0/0. Profile safety assertions passed before the profile tests. No new ProfileStore API access probe message appeared in this run.
- Luau compiler sweep: all **24/24** Script/ModuleScript objects under `ServerScriptService.Server` compiled successfully.
- Stopped Play and restored `Phase0Tests.Disabled=true`. Saved final candidate `ChopATree_Phase1_SixPlots_Phase0Integrated_Candidate_20261218.rbxl` (235,516 bytes, 1,333 instances), reopened it, and confirmed Edit mode with `unsaved_changes=false`.
- Final saved candidate audit: ProfileStore guard attribute present; Config remains profile v2, six plots and six biomes; PlotService and P1-A4 modules/tests remain present; Workspace remains baseplate-only; parked 1,119-child asset folder unchanged; `Players.MaxPlayers=60`.
- No Roblox cloud save/publish, live profile persistence test, purchase, receipt, Robux, permanent asset upload or visual modification occurred. Main published PlaceVersion 44 remains untouched.
- Remaining: adopt P1-A4/P1-A5 only after a representative non-production legacy profile fixture and proper review; verify actual six-player place setting when approved; owner/modeler visual assets; gameplay systems; six-client, mobile-performance and all live-only acceptance checks.
- Full report: [[02 Phase 1 - Core Vertical Slice/04 Reports/Phase 1 Phase0 Candidate Integration and Mock Isolation 2026-12-18]].


---

## 2026-12-18 — Batch A and Batch B R3 evidence reconciliation (ChatGPT / GitHub)

- Reconciled Batch A against the original 11 LIVE-only checks. Batch A directly supports: (1) live Loader require/init failure behavior — PASS; (2) real client-to-server RemoteEvent validation — PASS; (3) rate limiting under actual mobile/network conditions — PARTIAL. T3a passed; T3b produced the expected 3 accepted / 7 rejected outcome, but the owner reported a misclick, so procedure fidelity remains PARTIAL. Network type was not recorded and no numeric RTT was measured. Batch A did not test checks 4–11.
- Reconciled the separately approved R3 live run. Published isolated test-place PlaceVersion was **55**; the archived integrated source snapshots are v54. B1–B5 and B10 passed. Server A JobId `e6ff2b2d-8441-4328-a2fa-87cb81116660`; Server B JobId `099f5faa-130c-4a05-842e-8fa6d2b781b4`.
- Evidence provenance: B1/B4/B10 were visually inspected in conversation screenshots; B2/B3 were owner-reported; B5 was owner-reported after its PASS line appeared in Creator Hub. The B5 screenshot was not retained in the repository. The report does not label all results as independently screenshot-verified.
- B10 confirmed removal of only `P0B_R3_Player_1692466097` from `P0_PlayerProfiles_BatchB_20261216_R3`, followed by uncached raw `GetAsync` absence readback. The log reported no other key changed. R2 key `P0B_Player_1692466097` remains untouched and its historical cleanup status remains unknown.
- The v54 Config snapshot confirms approved no-profile keepalive UserId `1673651023`; an earlier Phase Tracker value `10755960263` was stale and has been corrected in current status records.
- The owner reported accidentally tapping Publish twice. The evidence shows PlaceVersion 55 but does not show that the live sequence executed twice.
- Updated Batch A evidence crosswalk, R3 live closeout, approval record, Batch B overview, Phase 0 overview/evidence index, Phase Tracker, Home, AI Start Here and Master Guide v1.3 to preserve consistent, qualified status. No Roblox Studio action, save, publish, live DataStore operation, source-code edit, key manipulation or production change was performed during this documentation work.
- R3 B5/B4 demonstrates sequential PlayerRemoving release and rejoin on a distinct JobId. It does not prove simultaneous second-server contention or server-shutdown release. Phase 0 remains accepted for progression, not fully accepted.


---

## 2026-12-18 — Batch B2 / R4 preparation pause and resume checkpoint (ChatGPT / Rustudio / GitHub)

- Re-read the R4 preparation authorization, B6/B7 plan, candidate verification report and live evidence template. Clarified terminology: B2 (first profile load) was already demonstrated in R3; R4 is preparation for read-only B6 active-session observation and B7 real shutdown-save verification, with the required B1/B2/B3/B4/B10 setup/closeout. R3 B5 is not repeated.
- Verified PR #61 is merged into `main`; it records the Batch A/R3 evidence reconciliation, not R4 execution.
- Prepared five R4 current editor scripts: Config, Data, Main, Phase0BatchBProbe and DataTests. Main and Probe remain guarded for the exact isolated place/universe, namespace and identities, reject Studio, and require published PlaceVersion 56+. Current displayed published baseline is v55.
- Exported the actual five current Rustudio script sources to [[03 Development/01 Phase 0 - Foundation/06 Source Snapshots/Batch B/R4 Paused Candidate 2026-12-18/README|R4 paused current-source snapshot]]. The original R4 candidate baseline sources were also carried forward separately; neither archive overwrites the other.
- Current edited-source compile sweep: **5/5 PASS**. Latest Data module output: **50 PASS / 0 FAIL / 4 LIVE-ONLY SKIP**. The new deferred-release assertion was not located as an individual PASS line and remains UNVERIFIED.
- Read the vendored ProfileStore lifecycle: active profiles stay in its internal AutoSaveList until ended; BindToClose snapshots that list and invokes the shutdown save path; OnLastSave("Shutdown") precedes the final write and OnAfterSave follows the save. This supports the intended design but is not live proof.
- Review finding: the current Data module includes a B7-specific deferred PlayerRemoving release, gated by R4 Config and an owner-only Data._test seam. The written R4 plan states the shared release lifecycle will not be changed. Treat this as a plan deviation requiring review, not as an approved production change.
- B6 remains intentionally read-only GetAsync observation. The plan explicitly prohibits a competing StartSessionAsync attempt because ProfileStore's force-load path may progress toward takeover. Do not claim B6 proves second-server acquisition denial.
- Paused in Rustudio Edit mode with 1,334 instances and `unsaved_changes=true`; Output contains an earlier cloud-save event but the final saved version/source inclusion is unverified. No R4 live test, live R4 DataStore operation, verified final save, publication, production change or cleanup was performed.
- Next: inspect the current editor and source, compare both source archives, resolve the Data release deviation, rerun MOCK with the individual assertion visible, update verification, and stop for owner review. Saving/publishing and live testing require a separate exact owner decision.
- Full record: [[06 Session Log/Batch B2 R4 Preparation and Pause 2026-12-18|Batch B2 R4 pause and resume checkpoint]]. Current source archive: [[03 Development/01 Phase 0 - Foundation/06 Source Snapshots/Batch B/R4 Paused Candidate 2026-12-18/README|R4 paused current-source snapshot]].



---

## 2026-12-21 — Owner design revision and Master Guide v1.4 reconciliation (ChatGPT / GitHub)

**Scope:** documentation-only reconciliation of the owner's latest design approvals. No Roblox scripts, Rustudio instances, live place settings, player data, DataStores, purchases, assets, or published place were changed.

### Current authority and decisions

- Created the new canonical [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]] and recorded owner decisions D39–D55.
- D55 retires previous standalone Master Guide snapshots from the active repository workflow. Deleted the file 05 Sources/Historical Master Guide v1.0 Snapshot.md on the review branch. Git history is retained; no history rewrite or force-push was performed.
- The v0.3 PDF is treated as historical provenance, not an active working specification.
- This 2026-12-21 entry predates D65. Current status: D36 is partially superseded by D53 and D65. D53 approves four shop building placements; D65 adds one seed-conversion machine in front of each plot/base and the corresponding hauling station on the opposite side to the owner/modeler asset schedule for the first-session path. Shop UI remains unapproved. D38 visual asset ownership remains in force.

### Updated design/supporting records

- Master Guide v1.4.
- Decisions D39–D55.
- Conflicts and Superseded — current open register C20–C36.
- Systems — S1–S20 aligned to the owner rules; S3 remains DRAFT.
- Economy — final axe prices, integrated six-level hauling direction, hidden biome totems and coin-pack proposal separated from approved numbers.
- Content Registry — six rarity tiers, approved egg names/mapping, owner-led open production, approved audio cue inventory.
- Tree Index, Pet Index and HUD Specification.
- UX and Feel.
- Live Ops and Commercial.
- Data and Remotes.
- Game Bible historical banner and current authority reference.
- Game Identity and Inspirations.
- Game Knowledge Map and category indexes.
- AI Team and Handoffs, Working Agreement, Operating Rules, AI Start Here and Home — Codex is recorded as primary end-to-end engineering executor, ChatGPT independent reviewer and Claude optional second opinion. The records explicitly state that this does not grant actual GitHub/Rustudio account permissions or tool connectivity.
- Phase 1 Implementation Plan — updated for new gameplay rules, six-player server cap, shop-placement scope and Codex role.
- Phase Tracker — added a design-only checkpoint; no implementation status was changed.
- Source Index — points to v1.4 and no longer links to the retired v1.0 snapshot.
- Design/Hauling Station reference — old five-station/eight-level values marked superseded by D51.
- Design/BatSwing and StumpDropped reference — old carrier-only target model marked superseded by D42.

### Historical unresolved-issues snapshot — superseded by owner decisions and synchronization on 2026-12-27

The following list is preserved exactly as it appeared before the owner-approved D60-D62 updates and before the later D43-D58 synchronization. It is **not the current OPEN register**. Use the latest [[02 Game/06 Decisions and Governance/Conflicts and Superseded]] (C20-C44) and Master Guide v1.4 §12.2 for current status. Do not re-open resolved items based on this historical list.

1. Legendary stump lifetime for Tiers 1–3 remains unresolved. Tier 4+ Legendary stumps are Valuable and therefore use 20 seconds.
2. When an expired stump removes its source tree, the source tree does not respawn; whether the biome spawn slot can later be filled by a different tree remains open.
3. Coin-pack example grants conflict arithmetically with a nine-hour income basis. The linear schedule is PROPOSED only, not a final owner-approved payout.
4. Exact six-tier tree spawn/hatch odds and rarity-specific HP/income/pet benefit values are missing. Secret 0.01% remains an example only.
5. The mutation multipliers stack multiplicatively and vary by tree rarity, but the complete rarity-by-mutation matrix is not in the vault.
6. The integrated six-level hauling/speed progression and fixed one-second cycle are approved, but the final six-level price/output/movement table is absent from the old five-station/eight-level tables.
7. Hidden-totem exact locations, prices, higher-tier cooldown schedule, ownership/cap and final stat values remain open.
8. The four physical shop placements are approved; shop UI is not. Clarify whether the separate Robux catalog has a physical placement or remains a separate interface/stand concept.
9. Global leaderboard categories are approved; exact speed/stump/passive-income metric definitions, tie-breaks, cadence and global storage remain open.
10. Colossal reward values/eligibility remain open; clarify whether the physical stump/specimen and Celestial mutation are shared to all eligible participants or remain winner-only.
11. S3 contributor threshold and final owner-selection/tie rules remain DRAFT; disconnect before resolution removes reward/participation credit.
12. Chop echo is local-only but the sound design/trigger remains DRAFT.
13. Egg Shop acquisition, currency, contents, prices and odds remain owner-led OPEN production. Any randomized coin-funded egg outcome requires explicit owner approval and current Roblox paid-random policy review.
14. Existing temporary paid Speed effect must be reconciled with D51's integrated permanent six-level progression before implementation.
15. Tree Index mutation discovery trigger, species/mutation completion denominators and future-content denominator treatment remain open.
16. Codex's project role is recorded, but actual GitHub/Rustudio permissions and tool connectivity remain subject to real account verification.

### Engineering and verification status

- Branch: docs/owner-design-reconciliation-v1-4-2026-12-21
- Base: main at feec194e5d427f2fac1f39ffdb4a04873441f71c.
- Work consists of GitHub file edits and one approved file deletion on the separate review branch.
- No Roblox code compile, Studio Play, live test, save, publish or runtime QA was run because this task changed design documentation only.
- Obsidian sync is not confirmed. main remains unchanged.
- Core active design/process references were checked against the current v1.4 authority. Remaining v1.1–v1.3 references in dated Dev Log, Phase Tracker, evidence and handoff records are historical provenance, not active design instructions. At the time this historical entry was written, PR #65 was open/DRAFT for owner review. That status was superseded when PR #65 merged into main on 2026-12-21 at `a988b4137fa106d5b82fdfd8452d5ac4550ce3d`; the merged status is verified in the 2026-12-25 checkpoint above. Obsidian synchronization remains unverified.

**Status:** DOCUMENTATION RECONCILIATION READY FOR OWNER REVIEW — all edits remain on the isolated review branch pending owner review; no design change is implemented or runtime-verified by this log entry.



- **Economy integration closeout — 2026-12-26:** Owner confirmed PR #88 merged. Verified merge commit `900f827631aca81148f53edce6f70fdd3729dc5e`. The corrected workflow branch filter was revalidated by successful run [#51900396261](https://github.com/arima-ki/Chop-A-Tree/actions/runs/51900396261) on the exact PR #88 head: Python compile PASS, 52/52 integrity checks PASS, 50/50 unit tests PASS, and 200-seed candidate report PASS. This does not prove Studio/LIVE gameplay or accept the economy. Prepared [[Economy Owner Decision Review 2026-12-26]] covering D43 and D45–D52; D50 is already approved. No Roblox scripts, Config, place, DataStore, products, purchases, assets or published version changed.


## 2026-12-27 — Phase 1 gameplay services implemented in isolated test place

Owner-directed sequence completed in the Android Rustudio Edit DataModel: PlotService; TreeService and ChopService; CarryService and BatService; PlantingService and IncomeService. Test place PlaceId 122381743902063 / UniverseId 10787052135 saved as PlaceVersion 75, unsaved_changes=false. No publish or Play session.

### Source changes
- Config: approved rarity/stat values, stump timers, bat cooldown/immunity/knockback baseline, size distributions (Luck ×1/×2), mutation-by-rarity matrix, totem economic/extension values and income caps.
- Runtime: PlotService, TreeService, ChopService, CarryService, BatService, PlantingService and IncomeService; Main updated to require the services through the existing Loader.
- Tests: PlotServiceTests, TreeServiceTests, ChopServiceTests, CarryServiceTests, BatServiceTests, IncomeServiceTests and PlantingServiceTests.
- Existing v2 profile fields are reused. No schema version change, Data module rewrite, production store/key change or per-tick DataStore write.

### Verification
- Luau compiler: 16/16 affected Config, Main, service and test modules PASS.
- Fresh Edit-mode harness totals: Plot 13/13; Tree+Chop 24/24; Carry+Bat 21/21; Income+Planting 18/18. Total 76 PASS / 0 FAIL / 0 SKIP.
- Temporary Models/Parts, cloned Config modules and harness folders were removed. Original Config ModuleScript identity was restored. Final Rustudio session confirms version 75 and no unsaved changes.

### Deliberate limits
This is code/test-place implementation, not a complete playable loop. Ordinary spawning, chopping, stump pickup, bat attacks and planting fail closed where approved numeric inputs or owner-supplied assets/interfaces are absent. Seed Machine conversion remains deferred; delivered specimen status is Stored, while planting requires a converted Seed specimen. Weather size odds beyond Luck ×2 and totem spatial coverage remain OPEN. No Plot/biome/map assets, UI, tree-growth visuals, animation or VFX were authored.

No owner design conflict was silently resolved and no new design decision was added. No production place, player profile, DataStore key, purchase, receipt, product, Robux, publishing or live economy/config operation occurred. Full details: [[02 Phase 1 - Core Vertical Slice/04 Reports/Phase 1 Gameplay Services Implementation Evidence 2026-12-27]].


---

## 2026-12-27 — Service implementation recorded; specification synchronization opened

The owner-directed backend implementation sequence is complete in the isolated test place. The saved target is ChopATree_Phase0_Test (PlaceId 122381743902063, UniverseId 10787052135), PlaceVersion **75**, unsaved_changes=false. This was an Edit-mode save, not a publish. No agent-operated Play test occurred.

### Implemented in the test place

- ReplicatedStorage.Shared.Config: current approved ordinary-tree rarity/HP/income data, Luck ×1/×2 size odds, rarity-specific mutation factors, stump/bat configuration and income caps.
- ServerScriptService.Server.PlotService: six fixed session plot assignments and model binding.
- TreeService and ChopService: ordinary tree registration/stat/HP/contributor logic and server-side axe swing validation/damage.
- CarryService and BatService: stump state/identity/pickup/drop/expiry/delivery handling and server-selected bat combat validation.
- PlantingService and IncomeService: same-ID seed specimen planting checks, server-rolled size and server-derived passive/offline income.
- Main: wires these modules through the existing Loader. Seven dedicated service test modules are present under Server.Tests.

### Verification boundary

- Luau compilation: **16/16 PASS**.
- Fresh Edit-mode harnesses: **76 PASS / 0 FAIL / 0 SKIP** — Plot 13; Tree + Chop 24; Carry + Bat 21; Planting + Income 18.
- Fixtures were removed and the Config ModuleScript identity restored before the v75 save.
- No Play/client transport, six-player contention, live DataStore, real save/rejoin/shutdown, mobile performance or physical-asset integration was tested. See [[02 Phase 1 - Core Vertical Slice/04 Reports/Phase 1 Gameplay Services Implementation Evidence 2026-12-27]].

### Specification synchronization findings

The detailed Field Directory contains later 2026-12-26 owner instructions not yet propagated consistently into the Master Guide and Decisions: Legendary stump lifetime is 30 seconds at every biome tier (including Tier 4+), and a different tree may later occupy the vacated biome spawn slot. The detailed Colossal field also says the leading contributor chooses the drop location but does not automatically own the specimen, while Master Guide §5.13 and D48 still say the leader receives it. These are source-alignment issues; see [[02 Phase 1 - Core Vertical Slice/04 Reports/Specification Synchronization Audit 2026-12-27]].

Supporting documentation is stale in several other places: Systems.md still marks D43/S2/S10/S14-era values as OPEN/DRAFT; Economy.md still has pre-D45/D49/D51/D52/D58 placeholders/proposals; the Conflict Register still lists many finalized items as open; and Field 14's service build order differs from the current Main requires list. The current code-source snapshot is not yet archived in GitHub.

### Work-order precedence

The 2026-12-25 Economy Engineering Foundation order remains **NOT ACCEPTED** and is not cancelled. The owner's later 2026-12-27 instruction specifically authorized the services above, then placed specification synchronization first before more implementation. The service work did not accept the economic model, approve purchases/products or authorize production changes. Economy Engineering is recorded as paused behind the current specification-sync order until the owner sets the next priority.

No production place, production data, purchase, receipt, product ID, Robux operation, visual asset, UI, model, animation, VFX or live configuration was changed. All repository updates remain on branch chatgpt/phase1-services-2026-12-27; main was not modified.

## 2026-12-27 — D68 tree and biome name synchronization

Owner-approved labels were synchronized in the Master Guide, Field 02 (Biomes), Field 03 (Trees and Specimens), Content Registry, Systems, Decisions, Conflicts and Superseded, and Phase 1 implementation plan. Five ordinary Secret names are finalized; Autumn Grove's Secret remains OPEN. The six Colossal names are finalized. D64's 5% hourly schedule, variant shares, probabilities, base multipliers, footprints and rewards remain active. Its earlier open HP/timeout status was later resolved by D85/D86. Biome names are labels only: no map/GLB, atmosphere/theme, totem position, tree marker, event anchor, gameplay mechanic, model, visual, animation, VFX, runtime Config or Roblox place was changed. Asset creation/integration remains owner/modeler work. The documentation sync later merged into main through PR #94 at `4a4daa2a293050abe5b46837bbeb25d1d9b12bd3`.


## 2026-12-28 — D69-D71 and repository maintenance checkpoint

### Current project evidence

- **D71 map reset:** both previous map GLBs are rejected and removed from the current repository tree. The next map milestone is a neutral Blender blockout, measured area report and required views for owner approval. No new blockout or export is recorded.
- **D69 plot capacity:** the isolated test place was saved at v79 with 8 starting trees, eight +4 expansions and a 40-tree maximum. PlantingService tests report 12 PASS / 0 FAIL. No Play/LIVE acceptance or purchase path is claimed.
- **D70 price candidate:** Config was saved at test-place v80. The eight candidate prices remain pending owner review. GitHub Actions progression run #37 passed, including its 200-seed report step; non-combat run #28 also passed. This is repository-side calculation verification, not live economy acceptance.
- **Phase 1 services:** the seven server services are recorded as saved at test-place v75 with 16/16 compile and 76 MOCK/Edit-harness PASS. Play/client transport, six-player contention, real persistence, mobile performance and LIVE behaviour remain unverified.

### Repository maintenance

- PR #103 is merged; current `main` baseline at audit start was `67b5f35e47939019f7a3277c7b47a48dfa6f23c3`.
- Updated AI Start Here, Technical Debt Register, D69 report, Phase Tracker and D70 report on review branch `chore/reconcile-ai-start-tech-debt-branch-audit-2026-12-28`.
- Audited 115 branches and 103 PRs. No branch deletion or history rewrite was performed. Full findings are in [[06 Session Log/Repository Maintenance and Branch Audit 2026-12-28]].
- Checked 40 key navigation/index/README/source-snapshot entry documents and the updated AI Start Here. Two stale links were corrected. This is not a full vault-wide link scan.
- The public Owner Profile was reviewed but not changed; owner approval is needed before removing personal workflow/preferences details.

### Verification and limits

- GitHub Actions run #37: successful compile, integrity, unit-test and 200-seed report steps. Run #28: successful non-combat workflow.
- The review branch is not merged to `main`. No Rustudio source inspection, Studio Play, DataStore operation, publish or production change was performed during this repository-maintenance task.
- The current D70 schedule remains a candidate; D69 purchase handling remains deferred; D71 blockout remains pending.

## 2026-12-28 — PR #104 / #105 merged; PR #14 superseded

- PR [#104](https://github.com/arima-ki/Chop-A-Tree/pull/104) merged successfully. It refreshes AI Start Here, reconciles the Technical Debt Register and D69/D70/Phase Tracker evidence, records the 115-branch audit, and fixes two stale links. Merge commit: `a8be1cfbb6e545827f56e48ed57b96f2bc6b6c6a`.
- The owner noted that PR #14 had been awaiting merge since 2026-12-16. Review found it could not merge cleanly because its two target files had moved during the vault reorganization; GitHub reported the branch as dirty.
- The substantive PR #14 rollback-baseline clarification was ported into the current canonical Batch B plan and historical R2 approval scope through PR [#105](https://github.com/arima-ki/Chop-A-Tree/pull/105). PR #105 merged successfully at `c39856bd48728b289fddf52bbd53f1a57a0fdae8`.
- PR #14 was closed as superseded, not merged. Its branch remains preserved; no branch deletion or history rewrite occurred.
- Rechecked the Data rollback source archive: 215 lines and byte-identical to the current Verified Repaired Source Data archive. The Config baseline's historical 85-line byte-match and compile result remain recorded from 2026-12-16; they were not re-run against current Rustudio state.
- No Roblox place, script, live DataStore, player profile, production setting, or published build was changed by these repository operations.

## 2026-12-28: Map Brief v1.8 and workspace clean-up (Claude)

Docs only; no code, place or asset change. Added D72 (map brief v1.8) and D73 (roles), C53, Current Status. Rewrote Working Agreement, AI Start Here and Home; removed Game Bible, AI Team and Handoffs and the old redirect (all recoverable from Git history). Link check: only three older links to files outside the vault remain.


## 2027-01-01 — D92 gameplay clarification and integration checkpoint

- **Owner decisions recorded:** Watering Pot is a permanent server-granted entitlement; PC click/mobile tap waters an eligible Pre-planted Branch; every Shovel removal requires explicit target-specific confirmation; Tree Index species discovery occurs only when the qualifying specimen enters Growing and begins passive income; mutation discoveries are excluded; the Index records base income multiplier only and remains permanent after removal; all active Branch/weather/pet/purchased/event size-luck sources stack multiplicatively at watering; Branches and planted/growing trees cannot be stolen; only stump bat-hit theft remains biome-only; D92's original disconnect clause was superseded by owner-final D96: undelivered carried stumps drop into the world.
- **Documentation:** D92 was synchronized across Master Guide v1.5, Decisions, Field 04, Field 05, Field 07 and Field 11. PR [#127](https://github.com/arima-ki/Chop-A-Tree/pull/127) merged to main at `94bca979ec02aae6f1271ad35ba41c7ce69a517a`. GitHub read-back confirmed all six files contain D92.
- **Source review:** archived Version 80 and 81 CarryService and Version 84 Source-Batch-05 retain a `PlayerRemoving` path that calls `dropForPlayer(player, "Disconnect")`. This was initially recorded as P1-A12 under the superseded D92 wording. D96 confirms the archived drop behavior and withdraws P1-A12. Archived BatService code validates biome combat zones, safe lobby/entrance areas, line of sight and target state; a valid hit calls the carry drop path, which drops only if the target carries a stump. This is archived-source evidence, not proof of the current Rustudio place.
- **Luck math check:** the D92 product feeds the existing normalized weights `[80, 15L, 4.5L, 0.5L]`. The distribution stays valid for positive finite L; the asymptotic limits are 25% Large-or-Gigantic, 2.5% Gigantic and ×1.8125 expected size factor. This is a formula check only; full economy pacing has not been simulated.
- **Not verified:** current Rustudio source, Watering Pot grant/interaction, Shovel confirmation HUD, Tree Index writer, all luck providers, disconnect transaction recovery, real persistence, rejoining, session contention, cross-server behavior, six-player integration, mobile performance and LIVE behavior.
- **Environment:** Rustudio was disconnected/backgrounded during this review. No Luau, Config, profile schema, DataStore, asset, live setting, place save or publish operation was performed.
- **Knowledge integration:** relevant AI Agent Vault and AI Agent Knowledge guidance was reviewed, including System Builder, Secure Remotes, Anti-Exploit Review, DataStore Safety, Server Authority, Tools and Inventory, Saved Inventory and Debugging. A usable Complete Agent Optimization source document was not returned by Dropbox search; that corpus was not claimed as fully reviewed.
- **Next:** when Rustudio is reconnected, inspect the current CarryService against D96 and test world-drop behavior with isolated data. Do not change the approved disconnect rule.


## 2027-01-01 — D93 additive size-luck stacking

- **Owner approval:** Branch Luck remains the base multiplier. Weather, pet, purchased Luck and event luck contribute additive bonuses above ×1.00: `L_final = L_branch × [1 + (L_weather − 1) + (L_pet − 1) + (L_paid − 1) + (L_event − 1)]`. Inactive sources contribute ×1.00; paid Luck ×2.00 adds +1.00 to the external bonus sum and therefore doubles Branch Luck when acting alone.
- **Documentation changed:** D93 synchronized across Master Guide v1.5, Decisions, Field 05 and Field 07. The unchanged normalized size weights remain `[80, 15L, 4.5L, 0.5L]` over `80 + 20L`. Added a checked worked example: Branch ×7.99 with Weather ×1.25, Pet ×1.50, paid ×2.00 and Event ×1.30 produces `L_final=×24.3695`; size probabilities are Small 14.10%, Medium 64.43%, Large 19.33%, Gigantic 2.15%, expected size factor about ×1.698.
- **Verification:** Read back all four canonical design files on the D93 branch; confirmed the old multiplicative formula is absent from active rules and the D93 formula appears in all four. Arithmetic check confirms probabilities sum to 100% before display rounding. No runtime test was run.
- **Not changed / not verified:** No Luau, Config, profile schema, DataStore, assets, live settings, Roblox place, save or publish operation. Current Rustudio source remains inaccessible because the Rustudio browser tab is disconnected. Runtime provider integration and watering-time lock behavior remain UNVERIFIED.
- **Knowledge integration:** Reviewed relevant Complete Agent Optimization `AGENTS.md`/README/REVIEWERS guidance, AI Agent Vault index, AI Agent Knowledge `RNG Drops and Luck Systems`, `Probability and Statistics for Designers`, `Rarity Ladders and Drop Pacing Math`, and AI Agent Skills `Roblox System Builder`. The exact Complete Agent Optimization folder was found and its top-level operating documents were read; no claim that its full corpus was read.
- **Next:** inspect current Rustudio source after reconnect, then update the existing authoritative size-luck calculation path only after confirming the live service/config structure.


# 2027-01-01 — D94 additive mutation-income stacking and Branch lifecycle clarifications

## Scope
Resolve the mutation-income stacking method and record the owner clarifications for mutation eligibility, duplicate handling, permanence and plot-ground placement. Keep mutation income separate from D93 size luck. No Luau or Rustudio implementation was authorized in this task.

## Design decision
- Selected additive bonus stacking for ordinary Common-to-Secret trees: `MutationFactor = 1 + Σ(m_i − 1)`.
- The full ordinary income modifier remains `min(40, Rarity × Size × MutationFactor × (1 + TotemBonus))`.
- The 14 ordinary mutations retain their existing individual values. Repeated copies of the same mutation are ignored; distinct successful mutations remain attached to the specimen.
- Weather/pet mutation applications are allowed only while Pre-planted. Accepted watering closes the mutation window permanently.
- Notorious eligibility still requires the existing two qualifying stump steals before delivery; the mutation itself is attached when the qualifying Branch first enters Pre-planted.
- Free placement means any valid ground point inside the owner's plot only; wall, outside-ground, lobby and other non-ground targets are rejected.
- Tree Index remains species-only under D92. Colossal/Celestial mutation income remains separately gated by C61.

## Calculation result
- Catalogue: 14 distinct ordinary mutation types (five weather/stump, nine pet-sourced).
- Full-stack additive mutation-only factors: Common ×9.85; Uncommon ×10.55; Rare ×11.25; Legendary ×11.95; Mythical ×12.65; Secret ×13.35.
- Full-stack multiplicative factors before cap: approximately ×292.69 to ×939.03. This reaches the ordinary ×40 total cap in all 28 tested size/totem combinations at every rarity, including Common Small with no totem.
- Under D94, cap incidence for full-stack additive set: Common 9/28, Uncommon 12/28, Rare 18/28, Legendary 25/28, Mythical 28/28, Secret 28/28.
- Worked Tier 3 Rare Large example with Gilded, Breathfire and Windborne: additive mutation factor ×3.15; income 1,378.125 Coins/s before display rounding and without totem.

## Files changed
- Master Guide v1.5.
- Decisions.md (D94; D49 stacking method marked superseded; historical D77 mutation Index trigger marked superseded by D92).
- Field 03, 04, 05, 07, 08, 09, 13 and 15.
- `economy_model.py` and `test_economy_noncombat.py` (offline calculator only).
- Added `D94 Additive Mutation Income Stacking 2027-01-01.md` in Economy Engineering.

## Verification and limits
- Deterministic arithmetic was independently checked for the 14-mutation additive and multiplicative bounds and the 168 full-stack rarity/size/totem states.
- Draft PR [#130](https://github.com/arima-ki/Chop-A-Tree/pull/130) is open. Economy non-combat workflow run #38 completed successfully: Python 3.12 compilation, model integrity checks (`--no-sim`) and focused non-combat unit tests all passed. Economy progression workflow run #47 has also completed compilation, integrity checks and focused unit tests successfully; its 200-seed progression candidate report was still in progress at this checkpoint. The branch compare reports 23 commits ahead, 0 behind and 15 changed files.
- No Roblox Luau, Config, profile schema, DataStore, live player data, asset, Roblox place, live setting or published experience changed.
- No Rustudio action was performed. Runtime provider integration, persistence, plot-ground validation, HUD mutation display, watering-time lock, tree-income replication, multi-player races and mobile performance remain UNVERIFIED.
- PR #130 later merged the D94 documentation and calculator changes into main at `649096f4788ef15566215426db93117cffd0f0ab`.

## Next
Review the draft PR and its automated Python checks. After the owner accepts the design/docs, handle Luau/Rustudio implementation as a separate approved task using isolated data.


# 2027-01-01 — D95 mutation duplicate guard, watering arbitration and incubation HUD requirements

## Owner direction recorded

- Server checks the Branch's already-acquired mutation set before another chance roll. An existing mutation type is rejected before RNG; the same specimen cannot roll again for a mutation it already owns.
- Distinct mutation types may continue to accumulate during Pre-planted incubation.
- The Pre-planted Branch displays its current acquired mutation list in a right-side HUD/label, using the supplied Grow a Garden image as a reference for information purpose and placement direction only.
- Owner directed that the previously identified mutation risks be implemented: server-authoritative provider checks, duplicate-race prevention, watering-time closure, durable mutation persistence, server-truth HUD, D94 income integration, ownership/state validation, and mobile/six-player verification.

## Repository changes

- Added D95 decision/implementation requirements to Master Guide v1.5, Decisions, Field 03 and this Dev Log.
- Added the detailed D95 implementation contract and acceptance matrix under Phase 1 Reports.
- PR #131 later merged the D95 implementation contract into main at `94045bb936b3d04cf8f7384b8bcdb546b7728c8b`.

## Verification and boundaries

- Repository write receipts confirm the D95 report and synchronized documentation commits were created on the D95 branch.
- AI knowledge retrieval completed for Vault operating guidance, Complete Agent Optimization, system-builder, secure-remotes, DataStore-safety, HUD and reviewer guidance.
- Rustudio inspection was attempted but the browser tab was disconnected/backgrounded. Current place version, unsaved state, source and runtime were not inspected.
- No Luau, Config, profile schema, DataStore, player data, assets, Roblox place, live settings, save, publish or LIVE test changed.
- Runtime implementation, compile, MOCK, STUDIO, INTEGRATION and mobile acceptance remain NOT VERIFIED.

## Next

Reconnect Rustudio. Inspect the current place and the candidate backend branch together before any source write. Then map the D95 requirements onto existing mutation providers, profile writer, watering transition and HUD architecture. Implement the smallest compatible change and verify with isolated data.


## Version 84 candidate source review

Read-only review of the unmerged Version 84 backend candidate found that it is not D94/D95-complete: planting normalization deduplicates existing records but no mutation provider/application service is present; WateringService has no shared mutation commit boundary; and IncomeService still multiplies mutation factors instead of using D94 additive stacking. ProfileSchema already validates planted mutation records, so a schema migration must not be assumed. These are candidate-branch findings only, not current-place findings. No Luau source was changed.


# 2027-01-01 — D96 final disconnect rule and D97 weather/mutation redesign

## Owner-final D96
An undelivered carried stump drops into the world when its carrier disconnects. It is never returned to saved inventory. The server uses the normal Dropped transition and validated last carrier position/fallback; the normal category timer begins. If lobby delivery durably committed first, the stump remains Stored. The first durable transition wins. Disconnect drops are not thefts; death and out-of-bounds behavior remain separate.

- Synchronized the active rule in Master Guide v1.5, Field 04 and Decisions D96.
- Marked the D92 disconnect clause superseded and withdrew P1-A12 from active technical debt.
- Archived Version 80/81 and Version 84 disconnect-drop behavior agrees with D96. Current Rustudio source remains unverified.

## Delegated D97 weather/mutation balance
The proposed 25% chance every two minutes was not adopted. Five independent 25% checks would create a 76.2695% event-level strike chance. With Bloodmoon included in the same hourly budget and one successful strike capped per player/window, the 25% proposal would produce about 2.4998 strikes/hour, 119.5% above the prior 1.1388 baseline. Without that cap, the upper-bound expectation is 4.097/hour (about 3.6 times baseline).

D97 sets 10-minute weather windows. The hourly cycle starts with 10 minutes of Bloodmoon event weather, followed by five 10-minute ordinary-weather slots. Ordinary candidate chances are Galewind 31.3080339%, Midas Rain 14.5862069% and Thunderstorm 7.20%. A rarer-weather priority resolves multiple candidate successes.

Each active weather window has five player-level mutation pulses at elapsed minutes 0, 2, 4, 6 and 8. Each pulse is 8.183%, chosen so five independent attempts create a 34.7449% chance of at least one success. A player can receive at most one successful mutation strike per weather window. Failed checks can retry at the next pulse. The server excludes Branches already holding the weather mutation before rolling and uniformly selects one eligible Branch after success. No eligible Branch means no roll, queue or offline replay.

## Calculation and boundaries
- Previous ordinary baseline: 4.5552 selected weather windows/hour × 25% = 1.1388 expected player strikes/hour.
- D97 complete schedule: 2.2776 expected ordinary windows + one Bloodmoon window = 3.2776 windows/hour. A 34.7449% event-level success chance gives 3.2776 × 0.3474493532 = 1.1388 expected player strikes/hour.
- Expected ordinary-weather active time remains 22.776 minutes/hour.
- Bloodmoon remains a separate hourly event; Colossal's 30-minute battle window is unchanged.
- These are deterministic model calculations, not playtest or telemetry evidence.
- No Luau, Config, profile schema, DataStore, place, asset, live setting, player data, save or publication changed.
- D95 documentation PR #131 was already merged externally to main at `94045bb936b3d04cf8f7384b8bcdb546b7728c8b`. The D96/D97 follow-on is isolated on `docs/d96-d97-final-disconnect-weather-2027-01-01`; PR #132 merged into main at `8718a3737d3556e6c71fed55a64bd4fbec44007d` on 2027-01-01.

# 2027-01-01 — C43/C47/C48/C61 Colossal and size-luck review

## Owner-approved rules and independent balance check

- C43: D93's additive external size-luck formula resolves size odds dynamically for Galewind, Midas Rain, Thunderstorm, Bloodmoon and combinations of active sources. No separate hand-authored odds table is needed; roll and display derive from the same normalized weights.
- C47: D85/D86's HH:00–HH:30 UTC event window and unfinished-battle cleanup are confirmed owner-approved for implementation. Late joins during the window use the same global event ID/variant and the same cutoff; no instance starts after HH:30; unfinished progress is discarded and cleanup is idempotent.
- C48: D86/D87's common HP formula is 600 × ordinaryTreeHP(t) = 30,000 × 3^(t−1), with no additional per-variant HP factor. At 50% uptime with matched-or-better axes, 4/3/2 players require 15/20/30 minutes. The 2-player case reaches cutoff without completion.
- 800× was rejected. At 50% uptime, 4/3/2 players would require 20/26m40s/40m, missing the target for 3 players and the 30-minute deadline for 2 players.
- C61: D84's Colossal mutation formula remains multiplicative and caps the complete Colossal modifier at ×80. It includes five weather/stump factors from the Secret column and nine D94 pet-sourced fixed factors; each acquired mutation type counts once. Ordinary-tree D94 additive stacking remains separate.

## Corrected calculations

- Tree of Life's expected baseline modifier at the nine-hour Branch Luck point is ×17.0587 (~1.71M Coins/s at the 100,000 base rate).
- Correct per-size capped expectations at nine-hour Branch Luck and no active external D93 size-luck source: Stormbark ×61.3643 (~6.14M Coins/s; 18.63% of rolls cap); Crimson ×74.5071 (~7.45M Coins/s; 74.53% of rolls cap). The raw 14-type mutation product is ×939.0332; it caps at every size.
- Weather-only D93 probability examples are added to the Master Guide and Field 05. Each set sums to 100% before display rounding.

## Repository changes and verification boundary

- Updated Master Guide, Decisions D64/D84/D85/D86, Conflict Register C43/C47/C48/C61, Fields 03/05/07 and Economy.
- Expanded test_d84_colossal.py to test Branch Luck, D93 weather odds, the 14-type D84 product, the ×80 cap, six-tier HP values, 600× vs 800× group times and D87 reward-threshold reach.
- Updated both economy GitHub Actions workflows to compile and run the D84 test file.
- Automated CI results must be read before merge. Deterministic formula checks are not a LIVE economy or acquisition-frequency simulation.
- No Luau, Config, profile schema, DataStore, player data, assets, Roblox place, Rustudio save/publish, production setting, or LIVE test changed.

## Remaining validation

Current Rustudio source, server UTC synchronization, event teardown, mutation provider persistence, mutation acquisition frequency, event map/model integration, real player count/uptime patterns and low-end mobile performance remain UNVERIFIED. LIVE owner-run playtesting remains required for event feel and economy pacing.
# 2027-01-01 — D84 per-size cap expected-payout correction

The D84 formula and ×80 complete-modifier ceiling are correct. A correction was required in the first expected-payout examples in PR #133: the cap must be applied to each specimen's actual rolled-size result before averaging across specimens. Applying the cap after averaging the size multiplier overstates payout whenever only some sizes hit the cap.

At nine-hour Branch Luck, assuming no active external D93 size-luck source at accepted watering:
- Tree of Life baseline expected modifier: ×17.0587 (~1.71M Coins/s).
- One Stormbark: per-size factors ×42.50/×63.75/×80/×80; cap probability 18.63%; expected capped modifier ×61.3643 (~6.14M Coins/s).
- One Crimson: per-size factors ×58.4375/×80/×80/×80; cap probability 74.53%; expected capped modifier ×74.5071 (~7.45M Coins/s).
- Full 14 mutation types: raw mutation product ×939.0332; all four sizes reach ×80.
- Woodland cross-biome expected capped factors: Stormbark ×46.8615 (> next-biome typical Mythical ×35); Gilded ×29.8474 (< ×35).

Updated Master Guide, Decisions D84, Conflict C61, Fields 03/07, Economy, tests and balance report on follow-up branch `fix/d84-per-tree-cap-expectancy-2027-01-01`. New tests verify cap-before-averaging and the cross-biome examples. Non-combat Actions run #41 passed compilation, integrity checks and all 93 tests. Progression run #50 passed compile, integrity checks and focused tests; its 200-seed report remains in progress. PR #133's prior progression run #49 completed successfully. No approved mutation factors or cap values changed. No Luau, Config, profile schema, DataStore, place, asset, live setting or player data changed.
# 2027-01-01 — C43/C47/C48/C61 and D84 payout correction merged

- PR #133 merged into main at `05b4777ec991635066e7d828a2484c0f97d57d13`.
- PR #134 merged into main at `ab0572c4b95d7998f0f446ab4f33a2b4c3d4226e`.
- PR #133 closes C43/C47/C48/C61 against D93/D85/D86/D84 and adds deterministic Colossal/weather math tests.
- PR #134 corrects expected Colossal payouts by applying D84's ×80 ceiling per rolled-size specimen before averaging. The D84 formula and ceiling are unchanged.
- Non-combat CI: PR #133 run #40 passed with 92 tests; PR #134 run #41 passed with 93 tests. Progression CI: PR #133 run #49 completed successfully including 200-seed report. PR #134 run #50 passed compile, integrity and focused tests; 200-seed report remained in progress at this checkpoint.
- Corrected nine-hour, Branch-Luck-only Tree of Life examples: baseline ×17.0587; one Stormbark expected capped ×61.3643 (~6.14M Coins/s, 18.63% cap chance); one Crimson ×74.5071 (~7.45M Coins/s, 74.53% cap chance). Full 14-type mutation product ×939.0332 reaches ×80 at every size.
- Documentation, tests and CI trigger filters only. No Roblox runtime code, Config, profile schema, DataStore, assets, place, player data, Rustudio save/publish, live setting or LIVE test changed.

# 2027-01-02 — Version 90 Growing timestamp validation hardening

## Cause and change

`WateringService.completeGrowing()` previously changed the specimen to `Growing` before calling the injected time provider directly. A throwing clock could interrupt the transition after the in-memory stage change, leaving the per-specimen busy lock set. A non-finite or fractional value could also produce an invalid persisted timestamp.

The transition now resolves the time provider under `pcall` and validates a finite, non-negative whole Unix timestamp before applying the Growing state or crediting income. Invalid time releases the busy lock and returns without changing the specimen. The retry path validates an already-pending timestamp before confirming the saved Growing record. Four regression cases cover thrown, infinite and fractional values, then a valid retry.

## Files changed

- `ServerScriptService.Server.WateringService`
- `ServerScriptService.Server.Tests.WateringServiceTests`
- `runtime-snapshots/version-90-2027-01-02/Runtime-Source.md`
- `runtime-snapshots/version-90-2027-01-02/Test-Source.md`
- `runtime-snapshots/version-90-2027-01-02/QA-Report.md`
- `runtime-snapshots/version-90-2027-01-02/MANIFEST.json`
- Phase Tracker current checkpoint

## Verification

- Rustudio Luau bytecode compiler: WateringService PASS; WateringServiceTests PASS.
- Edit-mode MOCK harness: 58 PASS, 0 FAIL; 5 SKIP (two service/Remote boot checks and three physical-geometry Planting checks).
- All four timestamp regression cases PASS.
- Rustudio saved isolated PlaceVersion 90, Edit mode, `unsaved_changes=false`.
- No Play, real DataStore, cross-server, multi-client, mobile or LIVE test was run.

## Remaining blockers

The current place has no client scripts or StarterGui, no supplied Watering Pot Tool, no Shovel/Weather/Pet/Event services, no mutation HUD controller, and no physical map/plot/tree/stump/Branch/Converter assets. Planting reach and owned-converter validation remain intentionally fail-closed pending approved inputs. D97 global weather scheduling/provider integration, D95 mutation provider/HUD integration, Shovel durable removal, Watering Pot entitlement delivery and end-to-end persistence/recovery still require separate implementation and verification. The Phase Tracker retains the clean-map/modeler prerequisite and six-player/mobile gates.

## Repository boundary

The Version 90 source archive is incremental relative to the already-merged Version 89 snapshot in PR #135. It is not a complete place export and does not establish File Sync or canonical source integration. No production data, place, live setting, asset or publication was changed.

