# D77 lifecycle candidate — 2026-12-31

Complete 42-script Luau source snapshot based on the immutable Version 81 baseline plus the accepted core-loop overlay. Unchanged source files retain their original Git blobs.

## Current checkpoint — source committed, compile pending

- Latest source checkpoint: `b1f1e7d8cca69da795b486c619ad309ddaab47d9` (connection registry correction, saved-snapshot regression expansion and local type-narrowing refinement).
- WateringService registers the server-side WaterSeed request and WateringCommitted event through the existing Net service; Net initializes first in the Loader order.
- Watering locks one server-generated size/luck result in Stage `Watering`, confirms it with the existing ProfileStore `OnAfterSave` snapshot, and then schedules the Growing transition at 4.4 seconds.
- Growing income remains blocked while `GrowingCommitPending=true`; income is enabled only after the Growing save is confirmed.
- Fixed a missing typed `connections` registry used by WateringService.init().
- WateringServiceTests compare cloned saved-state snapshots for Watering, Growing pending state, failed persistence and same-roll retry; snapshot records are captured in locals before strict-mode assertions.
- These latest Watering source/test edits are committed and read back from GitHub. Rustudio compile and the new Watering test suite remain UNVERIFIED because the Rustudio browser MCP session is still disconnected.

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

## Not implemented / integration gates
- Watering Pot Tool creation, inventory/respawn reconciliation and actual equipped-Tool adapter; the current server validator deliberately fails closed.
- Approved WaterReachStuds / target interaction distance; absent or invalid reach makes WaterSeed reject.
- Client listener for WateringCommitted and all client-side reveal/presentation wiring.
- Live Weather/Pet/Event provider wiring; Watering's injected provider currently defaults to no external bonus.
- Shovel interaction and durable Destroyed transition, including the first-durable-transition race rule.
- Supplied Branch/tree asset adapters, Branch Converter wiring, full tree asset binding, silhouette reel, reveal, animation and VFX.
- Tree Index discovery and mutation-application writes.
- Rustudio import/save, compile, isolated test execution, owner-operated Play, Studio integration and LIVE persistence verification.
## Verification
- GitHub source commits and branch read-back confirm the current WateringService declaration fix and stronger saved-snapshot regression assertions.
- Static inspection confirms the service boot order (Net → Data → BranchLuckService → WateringService) and that ProfileStore `OnAfterSave` passes the last successfully saved snapshot.
- Earlier pre-Watering milestone evidence remains: 14/14 then-changed Luau scripts compiled; Branch Luck, profile migration/provenance and Growing-only income focused MOCK harnesses passed. This does not cover the new Watering source.
- The latest candidate Luau set compiled 15/15 in Rustudio using inline source. Focused MOCK suites passed: Watering 4/4, BranchLuck 8/8, Income 12/12. Planting passed 12/12 (8 MOCK, 4 STUDIO/Edit) using candidate Net registration. This is not a Play, real ProfileStore/DataStore, integration or LIVE pass.
- Candidate only; main and the Version 81 baseline remain unchanged. Version 83 is untouched.
