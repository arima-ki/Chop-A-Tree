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
| F2 | Rate-limited calls count as strikes; test estimated about 13 lag stalls in 60 seconds could kick a SwingAxe user | Medium | OPEN | Review abuse protection versus mobile latency; propose measured policy |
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
| P1-A1 | Parked imported meshes/textures contain `rbxtemp://rustudio/import/...` references; Rustudio Output reports they cannot load as local/cloud asset IDs and shows placeholders. | Blocker for visual integration | OPEN — observed in main-place v44 | Reimport/upload source meshes and textures to persistent Roblox asset IDs; verify every asset reference and visual load before use. Preserve the parked originals until a verified manifest/rollback exists. |
| P1-A2 | Main published PlaceVersion 44 has no integrated map in Workspace; the official 3D map integration is assigned to Claude #3. | Blocker for Phase 1 world integration | OPEN — observed in main-place v44 | Obtain the approved map integration and verify player-scale paths, Mossroot Glade boundaries, plot anchors and safe lobby/track zones before wiring gameplay systems. |
| P1-A3 | Main published PlaceVersion 44 has no Phase 1 gameplay services or client HUD/input scripts in the inspected Server/StarterGui/StarterPlayer containers. | High | OPEN — audit baseline | Implement Phase 1 against the approved S2–S8/S10 contracts in an isolated local candidate; do not attach gameplay to the production boot until regression and map-anchor checks pass. |

These are readiness findings, not approval to change the live map or production place.