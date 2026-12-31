# D77 lifecycle candidate — 2026-12-31

Complete 42-script Luau source snapshot based on the immutable Version 81 baseline plus the accepted core-loop overlay. Unchanged source files retain their original Git blobs.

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
- Watering Pot Tool creation and reconciliation, WaterSeed remote, equipped-tool validation, the actual Watering request transaction and approved interaction reach.
- Live Weather/Pet/Event provider wiring.
- Shovel interaction and durable Destroyed transition.
- Branch asset adapter, full tree asset wiring, tree reveal, silhouette reel, animation and VFX.
- Tree Index discovery and mutation-application writes.
- Roblox place import/save, client presentation listener, owner-operated Play, Studio integration and LIVE DataStore verification.

## Verification
Static source assertions only. Luau compile, MOCK, STUDIO, Play, integration and LIVE tests have not been run. This is not a release recommendation. The open Rustudio Version 83 editor session was not modified.