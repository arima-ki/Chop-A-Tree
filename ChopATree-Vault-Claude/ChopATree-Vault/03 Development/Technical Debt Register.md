---
title: Technical Debt Register
tags: [development, technical-debt]
created: 2026-12-13
updated: 2026-12-18
---

# Technical Debt Register

Findings transcribed from [[Phase0-Closeout-Dec13|Phase 0 Closeout — 2026-12-13]]. These are not approved repair tasks. Re-inspect current code before changing anything.

| ID | Finding | Severity | Status | Next step |
|---|---|---|---|---|
| F2 | Rate-limited calls count as strikes; test estimated about 13 lag stalls in 60 seconds could kick a SwingAxe user | Medium | RESOLVED IN ISOLATED PHASE 1 LOCAL CANDIDATE; MAIN PLACE NOT ADOPTED | Full §7.3 policy is integrated and Studio-verified in the Phase 1 local candidate. Main published PlaceVersion 44 remains untouched. |
| F3 | Store name `PlayerData` and key prefix `Player_` are production names; Studio flag is current protection | Medium | OPEN / owner approval | Design isolated non-production store naming before live testing |
| F5 | Grant atomicity ("validate first, mutate last") is documented but not enforced | Low now | RESOLVED IN CANDIDATE (2026-12-24); not published | ReceiptService rolls back a failing or yielding grant; MOCK tests |
| F6 | Analytics economy wrapper accepts six Roblox transaction names; game event mapping and additional argument validation incomplete | Low | OPEN | Define mappings and validation when economy events are implemented |
| F7 | Rate-limit and strike thresholds in Config replicate to clients | Low | OPEN | Review whether values should be server-only |
| F8 | `Reconcile()` runs before `migrate()` | Low | RESOLVED IN PHASE 1 LOCAL CANDIDATE; MAIN PLACE NOT ADOPTED | Migration now runs before `Reconcile()` in the isolated candidate; MOCK tests verify missing versions fail closed and v1 legacy fields survive. Main v44 remains unchanged. |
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
| P1-A4 | Original `Net.process` routed every token-bucket overage through `reject`; Game Bible v1.1 §7.3 requires drops/logging and strikes only above 3× allowed rate. | High — remote reliability/security | IMPLEMENTED + STUDIO VERIFIED in isolated Phase 1 local candidate; not adopted in main experience | The Phase 1 local candidate contains the policy and its regression suite. Evidence: full Phase 0 suite 170 PASS/0 FAIL/11 SKIP, dedicated Net policy 18/18 PASS, 23/23 source compiles, and client/server transport PASS. Main published PlaceVersion 44 remains untouched. |
| P1-A5 | Main v44 `Data.newTemplate` includes `encyclopedia`, omits `treeIndex`, and Config profile version is 1; §7.2 specifies Tree Index persistence. | High — persistence/schema | PARTIAL — v1→v2 migration implemented in Phase 1 local candidate; legacy conversion pending; main v44 unchanged | Migration creates `treeIndex`/`petIndex`, preserves any legacy `encyclopedia` value unchanged, validates before writing, and runs before Reconcile. Do not inspect production profiles. Verify exact legacy shape with a non-production fixture before writing a conversion adapter or adopting to live. |

These are observed readiness issues, not permission to edit/publish production code.

| P1-A6 | ProfileStore's bundled Studio API-access probe unconditionally writes `____PS` to the experience's DataStore namespace, even when the game Data module later selects ProfileStore.Mock. | Blocker for safe Studio testing of main-derived candidates | RESOLVED IN ISOLATED PHASE 1 CANDIDATE; MAIN PLACE NOT ADOPTED | Candidate-only `SkipStudioDataStoreProbe=true` guard suppresses the Studio probe and forces ProfileStore `NoAccess`; the hardened Phase0Tests runner refuses to run unless Data selected Mock and ProfileStore is NoAccess. The corrected candidate passed 190/0/11 with 24/24 compile. The earlier diagnostic key was not deleted; do not attempt cleanup without an exact scoped plan. |

  
## 2026-12-18 — Foundation audit findings (local candidate)

| ID | Finding | Severity | Status | Next step |
|---|---|---|---|---|
| P1-A7 | Candidate Analytics custom-event allowlist contained superseded names and a test-only event instead of the exact Master Guide v1.3 §7.6 list; wrapper did not explicitly pass the documented default custom-event value. | Medium | RESOLVED IN ISOLATED LOCAL CANDIDATE; MAIN NOT ADOPTED | Config now contains the exact 19 production names; Analytics.custom explicitly defaults to 1 and rejects non-finite values. Core/Analytics tests verify exact names, old-name refusal, default and invalid values. Latest Studio suite 198/0/11. |
| P1-A8 | v2 profile template omits `luckBoost`, which is listed in Master Guide v1.3 §7.2. | High — schema completeness / future paid Luck feature | OPEN — exact field shape not fully specified by the guide | Confirm the authoritative saved shape and migration behavior before adding the field. Do not invent the contract or ship paid Luck before this is resolved. |
| P1-A9 | Receipt idempotency is tested with same-process mocks, but cross-server concurrent ProcessReceipt delivery is not proven; recent purchase history is capped at 200 IDs. | High — Phase 3 purchase integrity | OPEN — live/cross-server behavior unverified | Before real products, verify cross-server session/receipt locking and define durable retention for PurchaseIds. Roblox documents that the same receipt may be processed on different servers in some join/switch scenarios. Do not treat MOCK concurrency as proof. |
| P1-A10 | Candidate Config targets six players, but the actual Rustudio `Players.MaxPlayers` property read 60. | Blocker for six-player acceptance | RESOLVED IN ISOLATED LOCAL CANDIDATE; NOT PUBLISHED | Set candidate `Players.MaxPlayers=6`, read the property back, and added a Studio test comparing it with Config. PlotService suite now 8/8 PASS. The published main place remains unchanged; no six-client test was run. |
| P1-A11 | ReceiptService accepted field access before verifying malformed receipt input. | Medium — receipt boundary safety | RESOLVED IN ISOLATED LOCAL CANDIDATE; MAIN NOT ADOPTED | Validate table shape, finite integer PlayerId/ProductId, PurchaseId string, and purchase-history table before indexing or granting. Added four MOCK regressions; Receipt module 22 PASS / 0 FAIL. |

2026-12-24 update (unified candidate, test place v60): F3 resolved there with development store names; F8 (migrate before Reconcile) carried over and tested; F5 was open then and was enforced in the candidate later the same day. The published game is unchanged.
