---
title: Phase Tracker
tags:
  - development
  - phases
  - status
created: 2026-12-12
updated: 2026-12-16
---

# Phase Tracker

> [!important] Update 2026-12-15 — Phase 0 live testing reinstated
> Owner decision D17 supersedes D16's scheduling deferral. Phase 0 live-test preparation and acceptance are now the immediate development priority. The latest verified Studio suite remains **161 passed, 0 failed, 11 LIVE-ONLY skipped**; no skipped check is a pass. On 2026-12-16, Batch B's final Studio fake-store rerun passed **15/15, 0 failed**; actual Player current-player and PlayerAdded lifecycle checks passed in Studio Mock; the synthetic no-profile observer guard check also passed. These do not close live persistence criteria. Prepare bounded test batches and obtain explicit approval for each live batch before execution. See [[Decisions#Approved development-process decision|D17]].

> [!warning] Historical status (2026-12-12, retained)
> The master doc said nothing was built. The owner asked for Phase 0 to be implemented in Studio via Rustudio, but no evidence existed in this vault at that time. That historical UNVERIFIED status is superseded by the evidence below.

| Phase | Name | Exit condition | Status |
|---|---|---|---|
| 0 | Foundation | Loader, Net, ProfileStore saves, analytics wrapper, Config, receipt skeleton run on the server, with all live-only acceptance checks proven | Implemented; Studio suite 161/0/11 (2026-12-13); Tier B synthetic handoff PASS (2026-12-15); Batch B fake-store harness 15/15 PASS (2026-12-16); live player-profile and other live acceptance remain outstanding; active priority under D17 |
| 1 | Core vertical slice | One plot, one biome, whole extraction loop with Greedmark on PC and Infinix Smart 9 | Not started; may proceed under D16 risk acceptance |
| 2 | Competitive stability | Bat rules, stump recovery, anti-grief hold in 8-player tests; saves survive | Not started; Phase 0 live-acceptance work is currently prioritized under D17 |
| 3 | Progression and economy | Axes, training, Run Multiplier, plots, both product types; economy re-run | Not started; includes real receipt/retry acceptance before real product rollout |

## Phase 0 checklist
Scope: Loader · Config · Net · Data (ProfileStore) · Analytics · receipt handler skeleton · anti-exploit basics. **No gameplay.**
Deliverables: modules, a test place, save round-trip tests, a test receipt product.
Acceptance:
- [ ] Bad remotes rejected: PARTIAL overall. Batch A live T2 payload validation PASS (1 valid handled, 4 invalid rejected); T3a cadence PASS (15/15, zero strikes); T3b burst outcome PASS (3 handled, 7 rejected) but procedure PARTIAL due reported misclick. Network type was not recorded and numeric RTT is not measured. See [[Phase0-Batch-A-Live-Evidence-2026-12-15]].
- [ ] A profile saves and loads: PARTIAL. Tier B proves a synthetic live ProfileStore handoff across two JobIds. Batch B H0–H14 fake-store tests passed 15/15. Separate actual-Player Studio Mock checks verified current-player loading, the actual PlayerAdded event path, save confirmation, and PlayerRemoving cleanup. Synthetic observer guard also passed with fake identities. Actual player-profile persistence across a fresh live server, live DataStore failure/throttling, live session release, shutdown, and live integration remain untested.
- [x] A second server cannot take over a held synthetic profile: PASS (LIVE, 2026-12-15). A released after 18 writes; a distinct server then acquired, wrote 3 records, released, and a later readback session released. See [[Phase0-Tier-B-Live-Evidence-2026-12-15]].
- [ ] An analytics test event logs: PARTIAL. Studio accepts the calls; Creator Hub delivery is not verified.
- [ ] Receipt idempotency test passes: PARTIAL. Fake-environment tests pass; no real Developer Product purchase or Roblox retry observed.

**Original Phase 0 exit condition ("all acceptance tests pass") remains NOT MET.** D17 supersedes D16's scheduling deferral and reinstates Phase 0 live acceptance as the immediate priority. The Tier B PASS closes only the synthetic cross-server session-handoff check; remaining PARTIAL/UNVERIFIED checks are not passes. The Phase 0 implementation is not certified as having completed all original acceptance criteria.

## Tier B live evidence (2026-12-15)

The synthetic cross-server ProfileStore handoff passed in the isolated test experience. The read-only inspection showed 25 saved records: 18 A_WRITE, 1 A_RELEASE, 1 B_ACQUIRED, 3 B_WRITE, 1 B_RELEASE, and 1 READBACK_RELEASE; two distinct server JobIds; and activeSession=none. A final external save was separately confirmed by OnAfterSave. Inspection did not change records. This closes the cross-server session-lock handoff check only; it does not close the remaining Batch B persistence/restart, failure/throttling, shutdown, or player-profile integration checks. Full details: [[Phase0-Tier-B-Live-Evidence-2026-12-15]].

## Phase 0 Batch A live evidence (2026-12-15)

**Batch A: PASS WITH EVIDENCE LIMITATIONS.** In the isolated test place, live T2 validation, T3a cadence, T3b burst outcome, Loader require/init failure handling, restoration, and final boot were observed. T3b procedure is PARTIAL due a reported misclick; network type and numeric RTT remain UNVERIFIED; final A1/A5 live smoke was owner-reported without a screenshot, with Studio Play corroboration. Restored test place is PlaceVersion 33, with original Main restored and temporary fixtures removed. Full evidence: [[Phase0-Batch-A-Live-Evidence-2026-12-15]].

## Phase 0 Batch B source audit and Studio preparation (2026-12-15 to 16)

The 2026-12-15 source audit found that `Server.Data` was implemented but not started by Main, the existing Config used the general `PlayerData` / `Player_` namespace, and ProfileStore's shutdown handler existed in source without live shutdown evidence. Codex review identified the need for an owner UserId guard at the very beginning of `Data.loadProfile`, before Trove creation or any profile-store call. It also found that `StartSessionAsync` is not a passive lock check because its force-load path can signal and later take over an active session; B6 uses read-only `GetAsync`.

On 2026-12-16, the test-place working source was prepared with the verified owner guard and dedicated namespace. Final H0–H14 fake-store regression passed **15/15, 0 failed** (Output seq375; `storeRestored=true`, `liveStoreInStudio=false`). Separate actual-Player Studio Mock checks passed through current-player enumeration, the real `PlayerAdded` event (Data initialized with zero players present), exact save confirmation, and `PlayerRemoving` cleanup. A synthetic observer guard test passed: fake ID42 allowed without profile/Trove/store call; fake ID43 rejected before those effects. This is synthetic identity evidence only, not real B6 evidence.

Current saved Edit source: owner UserId `1692466097`, dedicated store `P0_PlayerProfiles_BatchB_20261215`, prefix `P0B_Player_`, `UseLiveStoreInStudio=false`, no `ObserverUserId` configured. Data guard checks exact place/universe and namespace before Trove or ProfileStore; a positive integer observer ID distinct from owner can be admitted with no profile only when explicitly configured. Main remains unchanged (Tier A + Tier B only); Data and ReceiptService are not started by Main. Temporary tests were removed; `Server.Tests` is empty.

Active Data compile: PASS (24 functions, 908 instructions opt1 / 946 O0). Archived probe compile: PASS (15 functions, 598 opt1 / 878 O0); B4/B6 require a different JobId and valid active-session metadata. Archived guarded owner-only Main draft: PASS (1 function, 118 opt1 / 126 O0); refuses Studio, wrong place/universe/namespace, and configured observer IDs. Both drafts are archive-only, absent from Studio/Main, and unexecuted. B6 remains disabled until a real observer account UserId is verified and a separately reviewed B6 build is prepared.

Final Rustudio state after cleanup: Save succeeded (Output seq386 and 388); Edit mode, version field 42, `unsaved_changes=false`, 194 instances, `Server.Tests` empty. This is Save-to-Roblox evidence, not Publish; current published version remains UNVERIFIED. No live Batch B DataStore request/key/profile operation, live rejoin, live second-server observation, live throttling or shutdown test, publish, production change, purchase, or Robux spend occurred. Status: **STUDIO PREPARATION PASS — LIVE BATCH B NOT RUN; D17 APPROVAL REQUIRED**.

See [[Phase0-Batch-B-Data-Session-Audit-and-Test-Plan-2026-12-15]], [[Phase0-Batch-B-Studio-Fake-Store-Live-Evidence-2026-12-16]], [[Phase0-Batch-B-Player-Profile-Probe-2026-12-16]], and [[Phase0-Batch-B-Main-Draft-2026-12-16]].

## Active Phase 0 live-test plan (D17)
| Batch | Checks to complete | Restrictions |
|---|---|---|
| A — boot/network | **PASS WITH EVIDENCE LIMITATIONS (2026-12-15).** T2, T3a, T3b outcome, require/init failure, restoration, and final boot outcome observed. T3b procedure PARTIAL; network type/RTT UNVERIFIED. | Completed in isolated test place only; restored stable version 33. See [[Phase0-Batch-A-Live-Evidence-2026-12-15]]. |
| B — data/session | **Synthetic cross-server handoff: PASS; Studio fake-store harness: 15/15 PASS; actual Player Studio Mock lifecycle: PASS (2026-12-16).** Owner gate, dedicated namespace, and corrected/compiled probe draft prepared. Live player-profile persistence, real restart/rejoin, read-only second-server observation, controlled shutdown, and live DataStore failure/throttling remain open. B6 additionally needs a verified observer UserId with a no-profile allowlist path. | Dedicated non-production store and key prefix; Edit state saved cleanly (version field 42), published version UNVERIFIED; B6 needs a verified real observer ID; D17 batch-specific approval required before any live DataStore use or publish. |
| C — analytics | Creator Hub event delivery and analytics budget under controlled concurrency | Isolated test experience; define expected event/dashboard evidence. |
| D — receipts | Real Developer Product receipt delivery and Roblox retry/idempotency | Separate batch; isolated test product; explicit approval before any purchase or Robux spend. |

**Per-batch approval rule:** Work may begin now on inspection, planning, safeguards and test-place readiness. Before executing each batch, present exact scope, place/universe, store/key namespace, publishing/purchase requirements, expected effects, safeguards, cleanup/rollback and stop conditions. Wait for explicit owner approval. Reapproval is required if scope changes. Start with non-purchase tests; receipt testing remains separately gated.

## Phase 1 acceptance (for later)
- [ ] 8-tester playtest passes the kill criteria (see [[Game Bible]])
- [ ] 30 FPS on Infinix Smart 9
- [ ] No duplicated stumps in tests
Systems: S2–S8, S10, scripted Secret tree and rival, first-session flow, mobile HUD.

## Every feature: definition of done
Works on PC and phone, and with 2+ clients (up to 8) · server authority kept, remotes validated and rate-limited · saves round-trip on leave and rejoin · feedback on two channels, no self-opening popup · ten minutes on Infinix with no FPS decay and flat memory · analytics added, no number outside Config · no duplicate system, names follow the registry.

## Release checklist (every build)
Smoke test · regression list · multi-client test · low-end phone test · save/load round trip · purchase test · Error Report check one hour after publish.

## Next action
1. Reconcile Rustudio's unexplained `unsaved_changes=true` state without discarding recovered work. Re-read the Data/Config diffs; the temporary harness has been removed and `Server.Tests` verified empty.
2. Verify a second observer account UserId or explicitly mark B6 UNVERIFIED; complete the no-profile observer guard and re-audit the corrected probe. The owner gate and dedicated namespace are prepared; H0–H14 passed 15/15 and the actual Player Studio Mock lifecycle passed. Obtain D17's explicit batch-specific owner approval before any live DataStore access or publishing.
3. Preserve all 11 historical LIVE-ONLY skips as SKIP/UNVERIFIED until actually tested.
4. Obtain explicit owner approval for each live-test batch before execution; D17 changes priority, not execution authorization.
5. Re-inspect current code and resolve technical debt by severity and evidence; see [[Technical Debt Register]].

Evidence links: Batch A [[Phase0-Batch-A-Live-Evidence-2026-12-15]] · Batch B plan [[Phase0-Batch-B-Data-Session-Audit-and-Test-Plan-2026-12-15]] · Batch B Studio mock evidence [[Phase0-Batch-B-Studio-Fake-Store-Live-Evidence-2026-12-16]].


## Phase 0 Batch B Studio fake-store evidence (2026-12-16)

The Studio fake-store harness passed **15/15 cases, 0 failures**. It used `Data._test` with a fake injected store, did not call `Data.init`, and returned `storeRestored=true`; `UseLiveStoreInStudio=false` remained in effect. H0 proved non-owner rejection before any fake `StartSessionAsync` call or Trove creation. The test covered successful load, nil/throwing loads, migration rejection, leave-during-load, session loss, explicit release, and save-confirmation success/failure paths.

A separate Studio Play check then used the actual signed-in owner Player: `Data.init()` selected `ProfileStore.Mock`, the profile loaded through the real Players path, `Data.saveConfirmed` confirmed a marker through `OnAfterSave`, and stopping Play triggered `PlayerRemoving` cleanup (both profile and Trove read back as nil). This was Studio-only and did not add Data to Main or access live DataStores.

The owner UserId `1692466097` was corroborated from the active Rustudio Roblox session. The isolated test-place Config is now set to `P0_PlayerProfiles_BatchB_20261215` / `P0B_Player_`. `Data.loadProfile` checks the target place/universe and expected namespace, then rejects non-owner users before profile loading side effects. `Main` remains unchanged and does not start Data. See [[Phase0-Batch-B-Studio-Fake-Store-Live-Evidence-2026-12-16]] and [[Phase0-Batch-B-Studio-Fake-Store-Harness-2026-12-16]].

**Limitation:** the Rustudio editor remained `unsaved_changes=true` after Auto-Recovery. This was a Studio Run of the active recovered Edit DataModel, not a clean reloaded or published baseline. No publish, save, or discard occurred. No Batch B live DataStore key or player profile was accessed. Live Batch B remains gated by D17 owner approval.
