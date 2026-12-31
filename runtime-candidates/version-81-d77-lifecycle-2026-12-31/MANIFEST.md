# D77 lifecycle candidate — 2026-12-31

Complete 45-script Luau source snapshot based on the immutable Version 81 baseline plus the accepted core-loop overlay. Unchanged source files retain their original Git blobs.

## Current checkpoint — source compiled; focused and recovery mocks passed

- Latest source checkpoint: `523ea4396cb976a6719d1faf0e0d212379fb5da3` (D77 Watering recovery regression coverage, test seam and Phase0 suite registration).
- WateringService registers the server-side WaterSeed request and WateringCommitted event through the existing Net service; Net initializes first in the Loader order.
- Watering locks one server-generated size/luck result in Stage `Watering`, confirms it with the existing ProfileStore `OnAfterSave` snapshot, and then schedules the Growing transition at 4.4 seconds.
- Growing income remains blocked while `GrowingCommitPending=true`; income is enabled only after the Growing save is confirmed.
- Fixed a missing typed `connections` registry used by WateringService.init(). Also corrected the WateringService test reset so it preserves the live `started` state; `sendCommitted` now only calls Net.send for a real Player instance, preventing fake test players from sending client remotes.
- WateringServiceTests compare cloned saved-state snapshots for Watering, Growing pending state, failed persistence and same-roll retry; they also verify the WaterSeed/WateringCommitted RemoteEvents and that the test reset preserves the initialized service.
- PlantingService exposes a test-only recovery seam. PlantingRecoveryTests exercises Watering→Growing recovery and already-Growing pending recovery against a fake ProfileStore profile. The new suite is included in Phase0Tests.

## Included
- Additive profile schema v3 and v2 → v3 migration.
- Legacy v2 planted trees migrate to Growing while preserving their existing size, multiplier, identity, mutations, placement and provenance.
- Confirmed lobby delivery stamps qualifyingReturnerUserId in the same save-confirmed record; PrePlanted records clone the full specimen so sourceTreeId, returner, theft history and acquisition metadata survive.
- One permanent Watering Pot entitlement field. The physical Tool and join/respawn reconciliation remain asset integration work.
- Data lifecycle hooks observe the existing ProfileStore session. Branch Luck is checkpointed through ProfileStore.OnSave; no second writer or per-second persistence calls.
- D77 time model: T = min(540, A + 0.30 × min(O, 480)); offline credit is stored as actual seconds and capped at 28,800 per specimen.
- D81 exponential curve: L = 1.10 + 10.90 × (1 − e^(−T/150)), capped at ×12.00.
- Paid Luck ×2 doubles natural Branch Luck before comparison with weather, pet and event size-luck sources.
- D77 size weights: 80 / 15L / 4.5L / 0.5L; normalized by 80 + 20L.
- New placements enter PrePlanted with SeedLuck fields and no size roll.
- Planting fails closed until the owner/modeler-supplied Branch asset adapter is connected. No unapproved planting reach was added.
- Only Growing specimens generate passive income.
- Recovery of a committed Watering state uses its stored RolledSize, confirms the Growing save, and does not reroll.
- PlantingRecoveryTests covers both persisted Watering and GrowingCommitPending rejoin paths; Phase0Tests includes the suite.

## Not implemented / integration gates
- Watering Pot Tool creation, inventory/respawn reconciliation and actual equipped-Tool adapter; the current server validator deliberately fails closed.
- Read-only audit of the current Version 83 DataModel found no Watering/Pot Tool, Branch model, tree model or related template folder; asset integration was not attempted.
- Approved WaterReachStuds / target interaction distance; absent or invalid reach makes WaterSeed reject.
- Client listener for WateringCommitted and all client-side reveal/presentation wiring.
- Live Weather/Pet/Event provider wiring; Watering's injected provider currently defaults to no external bonus.
- Shovel interaction and durable Destroyed transition, including the first-durable-transition race rule.
- Supplied Branch/tree asset adapters, Branch Converter wiring, full tree asset binding, silhouette reel, reveal, animation and VFX.
- Tree Index discovery and mutation-application writes.
- Candidate import/save into the actual place, owner-operated Play, full Studio integration and LIVE persistence verification.
## Verification
- GitHub read-back confirms the current source and documentation checkpoints on the candidate branch.
- Static review confirms Loader order (Net → Data → BranchLuckService → WateringService), ProfileStore OnAfterSave snapshot confirmation, and BranchLuck's Data lifecycle hooks.
- Rustudio inline-source compile: 16/16 targeted D77 lifecycle and test sources PASS at optimization level 0.
- Focused Edit-mode results: Watering 6/6 PASS (4 MOCK, 2 STUDIO/Edit); BranchLuck MOCK 8/8 PASS; Income MOCK 12/12 PASS; Planting 12/12 PASS (8 MOCK, 4 STUDIO/Edit); PlantingRecovery MOCK 3/3 PASS.
- Additional Data/ProfileSchema/BranchLuck lifecycle harness: MOCK 9/9 PASS, including v2→v3 migration, migration idempotence, provenance rejection, offline credit, before-save online checkpoint and session-end cleanup.
- Temporary test modules and Workspace fixtures were destroyed. Rustudio returned to 231 instances; no named test artifacts or test remotes remained. Existing unsaved Version 83 state remains unsaved; no permanent place changes were made.
- No Play, real ProfileStore/DataStore save/rejoin/shutdown, multi-player contention, full integration or LIVE pass is claimed. Candidate remains unmerged; main and the Version 81 baseline are unchanged.
