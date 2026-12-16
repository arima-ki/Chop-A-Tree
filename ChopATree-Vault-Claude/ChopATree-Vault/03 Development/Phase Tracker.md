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

> [!important] Owner update (2026-12-16)
> Rustudio Output seq56 records Publish success for version 45. The corrected R2 guarded build with a minimum-version guard is now saved as version 47 (Output seq112; 195 instances; `unsaved_changes=false`) but is not yet published. Version 46 was the saved R2 build before the version-floor safeguard. The current live server PlaceVersion/PlaceId/UniverseId/JobId remain unverified. No Batch B live DataStore operation has occurred.


## 2026-12-16 — Batch B guarded preflight in Rustudio (saved version 45; live not run)

**Status: STUDIO PREFLIGHT PASS — LIVE BATCH B NOT RUN.**

- The owner explicitly approved the exact isolated-test-place scope **B1–B5 + B10 only**. B6, B7, B9 live request flooding, production places/data, other player profiles, receipts, purchases, Robux, analytics delivery, and gameplay remain excluded. See [[Phase0-Batch-B-Live-Approval-Scope-2026-12-16]].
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
| 0 | Foundation | Loader, Net, ProfileStore saves, analytics wrapper, Config, receipt skeleton run on the server, with all live-only acceptance checks proven | Implemented; Studio suite 161/0/11 (2026-12-13); Tier B synthetic handoff PASS (2026-12-15); Batch B fake-store harness 15/15 PASS (2026-12-16); live player-profile and other live acceptance remain outstanding; B1–B5 + B10 approved; live execution not run |
| 1 | Core vertical slice | One plot, one biome, whole extraction loop with Greedmark on PC and Infinix Smart 9 | Not started; may proceed under D16 risk acceptance |
| 2 | Competitive stability | Bat rules, stump recovery, anti-grief hold in 8-player tests; saves survive | Not started; Phase 0 fully accepted criteria remain outstanding; Batch B B1–B5 + B10 is the only active approved live scope |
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

**Original Phase 0 exit condition ("all acceptance tests pass") remains NOT MET.** D18 paused general live playtesting; the owner later approved only Batch B B1–B5 + B10 in the isolated test place. The Tier B PASS closes only the synthetic cross-server session-handoff check; remaining PARTIAL/UNVERIFIED checks are not passes. The Phase 0 implementation is not certified as having completed all original acceptance criteria.

## Tier B live evidence (2026-12-15)

The synthetic cross-server ProfileStore handoff passed in the isolated test experience. The read-only inspection showed 25 saved records: 18 A_WRITE, 1 A_RELEASE, 1 B_ACQUIRED, 3 B_WRITE, 1 B_RELEASE, and 1 READBACK_RELEASE; two distinct server JobIds; and activeSession=none. A final external save was separately confirmed by OnAfterSave. Inspection did not change records. This closes the cross-server session-lock handoff check only; it does not close the remaining Batch B persistence/restart, failure/throttling, shutdown, or player-profile integration checks. Full details: [[Phase0-Tier-B-Live-Evidence-2026-12-15]].

## Phase 0 Batch A live evidence (2026-12-15)

**Batch A: PASS WITH EVIDENCE LIMITATIONS.** In the isolated test place, live T2 validation, T3a cadence, T3b burst outcome, Loader require/init failure handling, restoration, and final boot were observed. T3b procedure is PARTIAL due a reported misclick; network type and numeric RTT remain UNVERIFIED; final A1/A5 live smoke was owner-reported without a screenshot, with Studio Play corroboration. Restored test place is PlaceVersion 33, with original Main restored and temporary fixtures removed. Full evidence: [[Phase0-Batch-A-Live-Evidence-2026-12-15]].

## Phase 0 Batch B source audit and Studio preparation (2026-12-15 to 16)

> Historical snapshot: this section describes the earlier version-42 preparation state. Its statements that Main was unchanged and the guarded drafts were archive-only are superseded by the version-45 guarded preflight above.

The 2026-12-15 source audit found that `Server.Data` was implemented but not started by Main, the existing Config used the general `PlayerData` / `Player_` namespace, and ProfileStore's shutdown handler existed in source without live shutdown evidence. Codex review identified the need for an owner UserId guard at the very beginning of `Data.loadProfile`, before Trove creation or any profile-store call. It also found that `StartSessionAsync` is not a passive lock check because its force-load path can signal and later take over an active session; B6 uses read-only `GetAsync`.

On 2026-12-16, the test-place working source was prepared with the verified owner guard and dedicated namespace. Final H0–H14 fake-store regression passed **15/15, 0 failed** (Output seq375; `storeRestored=true`, `liveStoreInStudio=false`). Separate actual-Player Studio Mock checks passed through current-player enumeration, the real `PlayerAdded` event (Data initialized with zero players present), exact save confirmation, and `PlayerRemoving` cleanup. A synthetic observer guard test passed: fake ID42 allowed without profile/Trove/store call; fake ID43 rejected before those effects. This is synthetic identity evidence only, not real B6 evidence.

Current saved Edit source: owner UserId `1692466097`, dedicated store `P0_PlayerProfiles_BatchB_20261215`, prefix `P0B_Player_`, `UseLiveStoreInStudio=false`, no `ObserverUserId` configured. Data guard checks exact place/universe and namespace before Trove or ProfileStore; a positive integer observer ID distinct from owner can be admitted with no profile only when explicitly configured. Main remains unchanged (Tier A + Tier B only); Data and ReceiptService are not started by Main. Temporary tests were removed; `Server.Tests` is empty.

Active Data compile: PASS (24 functions, 908 instructions opt1 / 946 O0). Archived probe compile: PASS (15 functions, 598 opt1 / 878 O0); B4/B6 require a different JobId and valid active-session metadata. Archived guarded owner-only Main draft: PASS (1 function, 118 opt1 / 126 O0); refuses Studio, wrong place/universe/namespace, and configured observer IDs. Both drafts are archive-only, absent from Studio/Main, and unexecuted. B6 remains disabled until a real observer account UserId is verified and a separately reviewed B6 build is prepared.

Final Rustudio state after cleanup: Save succeeded (Output seq386 and 388); Edit mode, version field 42, `unsaved_changes=false`, 194 instances, `Server.Tests` empty. This is Save-to-Roblox evidence, not Publish; current published version remains UNVERIFIED. No live Batch B DataStore request/key/profile operation, live rejoin, live second-server observation, live throttling or shutdown test, publish, production change, purchase, or Robux spend occurred. Status: **STUDIO PREPARATION PASS — LIVE BATCH B NOT RUN; B1–B5 + B10 OWNER-APPROVED**.

See [[Phase0-Batch-B-Data-Session-Audit-and-Test-Plan-2026-12-15]], [[Phase0-Batch-B-Studio-Fake-Store-Live-Evidence-2026-12-16]], [[Phase0-Batch-B-Player-Profile-Probe-2026-12-16]], and [[Phase0-Batch-B-Main-Draft-2026-12-16]].

## Active Phase 0 live-test plan (scoped Batch B approval)
| Batch | Checks to complete | Restrictions |
|---|---|---|
| A — boot/network | **PASS WITH EVIDENCE LIMITATIONS (2026-12-15).** T2, T3a, T3b outcome, require/init failure, restoration, and final boot outcome observed. T3b procedure PARTIAL; network type/RTT UNVERIFIED. | Completed in isolated test place only; restored stable version 33. See [[Phase0-Batch-A-Live-Evidence-2026-12-15]]. |
| B — data/session | **Approved scope: B1–B5 + B10 only.** Studio preflight PASS: guarded Main/probe installed, all relevant scripts compile, Studio Run guard refuses activation. Version 45 has a Publish event; corrected R2 build is saved as version 47 but not yet published. Live player-profile load/save/rejoin/release and exact-key cleanup remain UNVERIFIED. | Dedicated non-production store/key only. Publish version 47 to the isolated test place, then verify the actual live server metadata before any profile operation. B6, B7, B9, production data, purchases/receipts, analytics delivery, and gameplay are excluded. |
| C — analytics | Creator Hub event delivery and analytics budget under controlled concurrency | Isolated test experience; define expected event/dashboard evidence. |
| D — receipts | Real Developer Product receipt delivery and Roblox retry/idempotency | Separate batch; isolated test product; explicit approval before any purchase or Robux spend. |

**Per-batch approval rule:** The owner explicitly approved Batch B's exact B1–B5 + B10 scope on 2026-12-16, initially including two publications to the isolated test place and removal of only the dedicated owner test key. The owner's later full-authority instruction of 2026-12-16 authorizes additional test-place-only publications needed to correct the guarded build and restore the place. This does not extend to B6, B7, B9 live request flooding, other batches, production data, purchases, receipts, Robux, analytics delivery, or gameplay. Any material scope change requires fresh approval. Batches C and D remain separately gated.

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
1. Verify the latest **published** version of the isolated test place in Creator Dashboard Version History. Version 45 has a Publish event; version 46 is the corrected saved build and is not yet published. Publish version 46 and independently verify the live server metadata before any profile operation.
2. Publish the saved version-47 corrected R2 guarded Batch B build to the isolated test place only. Confirm the actual live server's PlaceVersion, PlaceId, UniverseId, JobId, and exact configuration before any profile load.
3. Execute only the approved sequence: owner first join B2/B3; owner leaves and waits for first-server B5 PASS before rejoining; fresh-JobId marker readback B4; owner leaves the rejoin server and the probe performs exact-key B10 cleanup. Stop on any guard, save, session, shutdown, or deletion ambiguity. No automatic retry.
4. After B10 evidence, restore the exact version-33 Data/Config baselines and original 11-line Tier A + Tier B Main, remove the temporary probe, verify rollback, then publish the restored isolated test place. This restoration publication remains test-place-only.
5. Keep B6/B7/B9, production data, purchases/receipts, Robux, analytics delivery, and gameplay outside this batch.

Evidence links: Batch A [[Phase0-Batch-A-Live-Evidence-2026-12-15]] · Batch B plan [[Phase0-Batch-B-Data-Session-Audit-and-Test-Plan-2026-12-15]] · Batch B Studio mock evidence [[Phase0-Batch-B-Studio-Fake-Store-Live-Evidence-2026-12-16]].


## Phase 0 Batch B Studio fake-store evidence (2026-12-16)

The Studio fake-store harness passed **15/15 cases, 0 failures**. It used `Data._test` with a fake injected store, did not call `Data.init`, and returned `storeRestored=true`; `UseLiveStoreInStudio=false` remained in effect. H0 proved non-owner rejection before any fake `StartSessionAsync` call or Trove creation. The test covered successful load, nil/throwing loads, migration rejection, leave-during-load, session loss, explicit release, and save-confirmation success/failure paths.

A separate Studio Play check then used the actual signed-in owner Player: `Data.init()` selected `ProfileStore.Mock`, the profile loaded through the real Players path, `Data.saveConfirmed` confirmed a marker through `OnAfterSave`, and stopping Play triggered `PlayerRemoving` cleanup (both profile and Trove read back as nil). This was Studio-only and did not add Data to Main or access live DataStores.

The owner UserId `1692466097` was corroborated from the active Rustudio Roblox session. The isolated test-place Config is now set to `P0_PlayerProfiles_BatchB_20261215` / `P0B_Player_`. `Data.loadProfile` checks the target place/universe and expected namespace, then rejects non-owner users before profile loading side effects. `Main` remains unchanged and does not start Data. See [[Phase0-Batch-B-Studio-Fake-Store-Live-Evidence-2026-12-16]] and [[Phase0-Batch-B-Studio-Fake-Store-Harness-2026-12-16]].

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
