---
title: Technical Debt Register
tags: [development, technical-debt]
created: 2026-12-13
updated: 2026-12-28
---

# Technical Debt Register

Findings transcribed from [[Phase0-Closeout-Dec13|Phase 0 Closeout — 2026-12-13]]. These are not approved repair tasks. Re-inspect current code before changing anything.

| ID | Finding | Severity | Status | Next step |
|---|---|---|---|---|
| F2 | Rate-limited calls count as strikes; test estimated about 13 lag stalls in 60 seconds could kick a SwingAxe user | Medium | RESOLVED IN ISOLATED PHASE 1 LOCAL CANDIDATE; MAIN PLACE NOT ADOPTED | Full §7.3 policy is integrated and Studio-verified in the Phase 1 local candidate. Main published PlaceVersion 44 remains untouched. |
| F3 | Store name `PlayerData` and key prefix `Player_` are production names; Studio flag is current protection | Medium | RESOLVED IN ISOLATED TEST-PLACE CANDIDATE (v60 development store names); production adoption not verified | Keep production isolated; verify the exact current test-place Config before any future live test |
| F5 | Grant atomicity ("validate first, mutate last") is documented but not enforced | Low now | RESOLVED IN CANDIDATE (2026-12-24); not published | ReceiptService rolls back a failing or yielding grant; MOCK tests |
| F6 | Analytics economy wrapper accepts six Roblox transaction names; game event mapping and additional argument validation incomplete | Low | OPEN | Define mappings and validation when economy events are implemented |
| F7 | Rate-limit and strike thresholds in Config replicate to clients | Low | OPEN | Review whether values should be server-only |
| F8 | `Reconcile()` runs before `migrate()` | Low | RESOLVED IN PHASE 1 LOCAL CANDIDATE; MAIN PLACE NOT ADOPTED | Migration now runs before `Reconcile()` in the isolated candidate; MOCK tests verify missing versions fail closed and v1 legacy fields survive. Main v44 remains unchanged. |
| N1 | If `profile:Save()` throws inside `saveConfirmed`, connections and BindableEvent may leak | Low | RESOLVED (2026-12-13) | `Data.saveConfirmed` now catches the exception, resolves false, and reaches the normal listener/event cleanup. Regression verified in Studio MOCK tests; see the 2026-12-13 hardening session. |
| N2 | Test modules/fakes are stored in place; inert while runner disabled and refuses outside Studio | Low | OWNER DECISION | Decide release packaging before publishing |
| N3 | `ServerStorage.Phase0Backup_20261213_ResumeAudit` reportedly contains two empty folders (3 instances) | Housekeeping | OWNER DECISION | Re-inspect before deletion; do not remove without approval |

Severity is not permission to edit. Assign owner and target phase when prioritized. Reproduce findings against current source before marking them current. Record fixes, tests and regressions in Dev Log.


## Current reconciliation — 2026-12-28

This pass reconciles the register against the current repository records and dated test-place evidence. It is **not** a fresh Rustudio source inspection or a production-place audit. The seven Phase 1 services are recorded as saved at test-place v75; D69 planting changes are recorded at v79; D70 Config data is recorded at v80. These are isolated test-place saves, not published production changes. The complete matching v75 service-source set plus Config/Main is not present as one repository snapshot.

### Current implementation blockers

| Area | Current evidence | Remaining debt / acceptance gap |
|---|---|---|
| D69 plot capacity | Isolated test-place v79; 8 starting capacity, eight +4 expansions, 40 maximum; 12 PlantingService tests PASS | Purchase transaction and coin deduction are not implemented. PlantReachStuds, plot Models/bounds, planted-tree templates, client UI/preview, six-player contention, mobile performance and LIVE behaviour remain unverified. |
| D70 expansion prices | Config saved at v80; all 8 prices independently re-derived. GitHub Actions progression run #37 and non-combat run #28 succeeded; run #37's 200-seed report step completed successfully. | Prices remain a calculated candidate pending owner review. No purchase remote, charge, unlock gate, prompt, UI or timer exists. The superseded 3,000,000 × 1.9^n curve must not be reused. |
| D71 map | Both previous GLBs rejected and removed from the current repository tree. | No new Blender blockout/export has been delivered or approved. Old GLB measurements and anchors are invalid for current production. |
| Phase 1 service integration | v75 evidence: 16/16 compile and 76 MOCK/Edit-harness PASS | No Play/client transport, six-player contention, real save/rejoin/shutdown, phone performance or LIVE acceptance. |

### CI evidence boundary

The two economy workflows are enabled. The latest recorded D70 progression run (#37) passed its compile, integrity, unit-test and 200-seed report steps; non-combat run #28 also passed. These runs validate the Python calculation/model code on the D70 branch. They do not verify Rustudio gameplay, DataStore persistence, purchases, production Config or live player behaviour. The current main commit has no combined commit-status entries in the inspected GitHub status endpoint.

### Register handling

- Keep candidate-only fixes labelled as candidate-only; do not describe them as production-adopted.
- Keep OPEN findings open when the current source or required runtime evidence is unavailable.
- Do not delete the archived backup instances under N3 without a new exact inspection and owner approval.
- No Roblox code, place, profile, DataStore, live setting or asset was changed by this register update.

## Phase 1 readiness findings (2026-12-17)

| ID | Finding | Severity | Status | Next step |
|---|---|---|---|---|
| P1-A1 | Parked imported meshes/textures contain `rbxtemp://rustudio/import/...` references; Output reports these are not persistent local/cloud asset IDs and placeholders appear. | Blocker for visual integration | OPEN — historical v44 observation; D71 retires the old map GLBs but does not prove Studio asset cleanup or new persistent IDs | Re-audit only after the new owner/modeler assets are supplied; require persistent IDs, manifest and visual-load evidence. Preserve any rollback originals until approved. |
| P1-A2 | Main published PlaceVersion 44 has no integrated map in Workspace; the earlier GLB-first integration route was retired by D71. | Blocker for Phase 1 world integration | SUPERSEDED BY D71 — old GLB-first path rejected; new map blockout still not delivered | Follow Modeler Handoff v1.7: neutral blockout, measured area report and required views for owner approval before detailed modelling or import. |
| P1-A3 | Main v44 has no Phase 1 gameplay services or client HUD/input scripts in the inspected Server/StarterGui/StarterPlayer containers. | High | PARTIAL — seven server services saved in isolated test-place v75; no client HUD/input or full matching source export in main | Continue only against approved assets/interfaces; export the exact current service set and complete Play/client integration before acceptance. Production adoption is not verified. |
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


## 2026-12-31 — D77/backend readiness findings (isolated candidate)

| ID | Finding | Severity | Status | Disposition |
|---|---|---|---|---|
| P1-D77-01 | Watering Pot Tool/equip adapter and approved `WaterReachStuds` are absent. | High — blocks watering integration | OPEN / FAIL-CLOSED | WateringService denies new watering unless the entitlement/equip adapter validates and an approved positive reach is supplied. Do not guess the distance. |
| P1-D77-02 | Branch/tree/stump/Branch Converter templates and physical converter interface are absent. | High — blocks integrated loop | OPEN | BranchConverterService contains a single-specimen transaction only; no remote, queue or model interaction is enabled. Modeler assets and a server-side owned-converter adapter are required. |
| P1-D77-03 | Shovel destruction, durable first-transition arbitration and no-refund removal are not implemented in the test-place source. | High — blocks final planted lifecycle | OPEN | Add only against approved C59/C60 contracts; tests must cover Watering-vs-Destroyed first-writer and durable save confirmation. |
| P1-D77-04 | Tree Index and mutation discovery writes are not implemented. | Medium — blocks collection acceptance | OPEN | Add server-side discovery at approved moments after the associated durable transition; retain specimen identity/provenance. |
| P1-D77-05 | Weather/Pet/Event luck providers are not connected to WateringService. | Medium — blocks complete luck source competition | PARTIAL | Watering accepts provider outputs and BranchLuckService compares sources by max; live providers remain absent. |
| P1-D77-06 | Real ProfileStore persistence, join/rejoin, session contention, shutdown and cross-server recovery remain unverified. | High — blocks production readiness | UNVERIFIED | Studio harnesses use ProfileStore.Mock. Prepare an isolated non-production persistence plan before any live test; never use production keys. |
| P1-D77-07 | Client watering presentation, full-tree reveal and gameplay UI are absent. | High — blocks playable loop | OPEN / ASSET-DEPENDENT | Implement only against approved client contracts and modeler-supplied assets; server begins income only after durable Growing confirmation. |
| P1-D77-08 | Physical ranges remain open: planting reach, pickup distance, axe reach, bat range/cone and spawn cap/clearance. | High — security/integration gates | OPEN / FAIL-CLOSED | Retain fail-closed guards until owner-approved values/map geometry exist. |

**Verification note:** 48/48 active source containers compile and 96/96 isolated MOCK/STUDIO Edit checks pass. This does not prove Play integration, actual DataStore persistence, multiplayer, LIVE behaviour or mobile performance. No production code/data was touched.
