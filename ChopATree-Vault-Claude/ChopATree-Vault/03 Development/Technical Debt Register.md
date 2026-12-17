---
title: Technical Debt Register
tags: [development, technical-debt]
created: 2026-12-13
updated: 2026-12-17
---

# Technical Debt Register

Findings transcribed from [[Phase0-Closeout-Dec13|Phase 0 Closeout — 2026-12-13]]. These are not approved repair tasks. Re-inspect current code before changing anything.

| ID | Finding | Severity | Status | Next step |
|---|---|---|---|---|
| F2 | Rate-limited calls count as strikes; test estimated about 13 lag stalls in 60 seconds could kick a SwingAxe user | Medium | RESOLVED IN ISOLATED v52 CANDIDATE; MAIN PLACE NOT YET ADOPTED | Full §7.3 policy implemented and Studio-verified in the isolated v52 local candidate (P1-A4). Main published PlaceVersion 44 remains untouched; adopt and reverify before Phase 1 remotes are added. |
| F3 | Store name `PlayerData` and key prefix `Player_` are production names; Studio flag is current protection | Medium | OPEN / owner approval | Design isolated non-production store naming before live testing |
| F5 | Grant atomicity ("validate first, mutate last") is documented but not enforced | Low now | OPEN | Review before Phase 3 economy grants |
| F6 | Analytics economy wrapper accepts six Roblox transaction names; game event mapping and additional argument validation incomplete | Low | OPEN | Define mappings and validation when economy events are implemented |
| F7 | Rate-limit and strike thresholds in Config replicate to clients | Low | OPEN | Review whether values should be server-only |
| F8 | `Reconcile()` runs before `migrate()` | Low | OPEN | Inspect migration invariants and propose safe order |
| N1 | If `profile:Save()` throws inside `saveConfirmed`, connections and BindableEvent may leak | Low | RESOLVED (2026-12-13) | `Data.saveConfirmed` now catches the exception, resolves false, and reaches the normal listener/event cleanup. Regression verified in Studio MOCK tests; see the 2026-12-13 hardening session. |
| N2 | Test modules/fakes are stored in place; inert while runner disabled and refuses outside Studio | Low | OWNER DECISION | Decide release packaging before publishing |
| N3 | `ServerStorage.Phase0Backup_20261213_ResumeAudit` reportedly contains two empty folders (3 instances) | Housekeeping | OWNER DECISION | Re-inspect before deletion; do not remove without approval |

Severity is not permission to edit. Assign owner and target phase when prioritized. Reproduce findings against current source before marking them current. Record fixes, tests and regressions in Dev Log.


## Phase 1 readiness findings (2026-12-17)

| ID | Finding | Severity | Status | Next step |
|---|---|---|---|---|
| P1-A1 | Parked imported meshes/textures contain `rbxtemp://rustudio/import/...` references; Output reports these are not persistent local/cloud asset IDs and placeholders appear. | Blocker for visual integration | OPEN — observed in main-place v44 | Reimport/upload required assets with persistent Roblox IDs; create a manifest and verify visual load before use. Preserve parked originals until rollback evidence exists. |
| P1-A2 | Main published PlaceVersion 44 has no integrated map in Workspace; official 3D map integration belongs to Claude #3. | Blocker for Phase 1 world integration | OPEN — observed v44 | Obtain approved map integration and verify player-scale paths, biome bounds, lobby safe zone, entrance strip, plot, station, seed-machine and delivery anchors. |
| P1-A3 | Main v44 has no Phase 1 gameplay services or client HUD/input scripts in the inspected Server/StarterGui/StarterPlayer containers. | High | OPEN — audit baseline | Implement in an isolated candidate after world anchors and asset IDs are stable; do not attach to production boot prematurely. |
| P1-A4 | Original `Net.process` routed every token-bucket overage through `reject`; Game Bible v1.1 §7.3 requires drops/logging and strikes only above 3× allowed rate. | High — remote reliability/security | IMPLEMENTED + STUDIO VERIFIED in isolated v52 local candidate; not yet adopted in main experience | Adopt the verified candidate source into the Phase 1 local development candidate before adding Phase 1 remotes. Main published PlaceVersion 44 remains untouched. Evidence: 18/18 Net tests, 15/15 receipt MOCK tests, 13/13 analytics MOCK tests, 15/15 script compiles and client/server transport checks. |
| P1-A5 | Current `Data.newTemplate` includes `encyclopedia`, omits `treeIndex`, and Config profile version is 1; Game Bible v1.1 §7.2 specifies Tree Index persistence. | High — persistence/schema | OPEN — schema mismatch | Design an explicit versioned migration and tests that preserve existing discovery history before implementing Tree Index or planting persistence. Do not rename/drop saved fields without migration evidence. |

These are observed readiness issues, not permission to edit/publish production code.