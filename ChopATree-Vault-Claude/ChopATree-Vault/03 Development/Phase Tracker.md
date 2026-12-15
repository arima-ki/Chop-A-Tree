---
title: Phase Tracker
tags:
  - development
  - phases
  - status
created: 2026-12-12
updated: 2026-12-16 # Philippines local date (UTC+8); corresponding UTC date is 2026-12-15
---

# Phase Tracker

> [!important] Update 2026-12-15 — Phase 0 live testing reinstated
> Owner decision D17 supersedes D16's scheduling deferral. Phase 0 live-test preparation and acceptance are now the immediate development priority. The latest verified Studio suite remains **161 passed, 0 failed, 11 LIVE-ONLY skipped**; no skipped check is a pass. Prepare bounded test batches and obtain explicit approval for each batch before execution. See [[Decisions#Approved development-process decision|D17]].

> [!warning] Historical status (2026-12-12, retained)
> The master doc said nothing was built. The owner asked for Phase 0 to be implemented in Studio via Rustudio, but no evidence existed in this vault at that time. That historical UNVERIFIED status is superseded by the evidence below.

| Phase | Name | Exit condition | Status |
|---|---|---|---|
| 0 | Foundation | Loader, Net, ProfileStore saves, analytics wrapper, Config, receipt skeleton run on the server, with all live-only acceptance checks proven | Implemented; Studio-verified (161/0/11, 2026-12-13); Tier B synthetic cross-server handoff PASS (2026-12-15); other live acceptance outstanding; active priority under D17 |
| 1 | Core vertical slice | One plot, one biome, whole extraction loop with Greedmark on PC and Infinix Smart 9 | Not started; may proceed under D16 risk acceptance |
| 2 | Competitive stability | Bat rules, stump recovery, anti-grief hold in 8-player tests; saves survive | Not started; Phase 0 live-acceptance work is currently prioritized under D17 |
| 3 | Progression and economy | Axes, training, Run Multiplier, plots, both product types; economy re-run | Not started; includes real receipt/retry acceptance before real product rollout |

## Phase 0 checklist
Scope: Loader · Config · Net · Data (ProfileStore) · Analytics · receipt handler skeleton · anti-exploit basics. **No gameplay.**
Deliverables: modules, a test place, save round-trip tests, a test receipt product.
Acceptance:
- [ ] Bad remotes rejected: PARTIAL overall. Batch A live T2 payload validation PASS (1 valid handled, 4 invalid rejected); T3a cadence PASS (15/15, zero strikes); T3b burst outcome PASS (3 handled, 7 rejected) but procedure PARTIAL due reported misclick. Network type was not recorded and numeric RTT is not measured. See [[Phase0-Batch-A-Live-Evidence-2026-12-15]].
- [ ] A profile saves and loads: PARTIAL. Tier B now proves a synthetic live ProfileStore save/readback across two server JobIds; actual restart/rejoin lifecycle, DataStore failures/throttling, shutdown release, and full player-profile integration remain untested.
- [x] A second server cannot take over a held synthetic profile: PASS (LIVE, 2026-12-15). A released after 18 writes; a distinct server then acquired, wrote 3 records, released, and a later readback session released. See [[Phase0-Tier-B-Live-Evidence-2026-12-15]].
- [ ] An analytics test event logs: PARTIAL. Studio accepts the calls; Creator Hub delivery is not verified.
- [ ] Receipt idempotency test passes: PARTIAL. Fake-environment tests pass; no real Developer Product purchase or Roblox retry observed.

**Original Phase 0 exit condition ("all acceptance tests pass") remains NOT MET.** D17 supersedes D16's scheduling deferral and reinstates Phase 0 live acceptance as the immediate priority. The Tier B PASS closes only the synthetic cross-server session-handoff check; remaining PARTIAL/UNVERIFIED checks are not passes. The Phase 0 implementation is not certified as having completed all original acceptance criteria.

## Tier B live evidence (2026-12-15)

The synthetic cross-server ProfileStore handoff passed in the isolated test experience. The read-only inspection showed 25 saved records: 18 A_WRITE, 1 A_RELEASE, 1 B_ACQUIRED, 3 B_WRITE, 1 B_RELEASE, and 1 READBACK_RELEASE; two distinct server JobIds; and activeSession=none. A final external save was separately confirmed by OnAfterSave. Inspection did not change records. This closes the cross-server session-lock handoff check only; it does not close the remaining Batch B persistence/restart, failure/throttling, shutdown, or player-profile integration checks. Full details: [[Phase0-Tier-B-Live-Evidence-2026-12-15]].

## Phase 0 Batch A live evidence (2026-12-15)

**Batch A: PASS WITH EVIDENCE LIMITATIONS.** In the isolated test place, live T2 validation, T3a cadence, T3b burst outcome, Loader require/init failure handling, restoration, and final boot were observed. T3b procedure is PARTIAL due a reported misclick; network type and numeric RTT remain UNVERIFIED; final A1/A5 live smoke was owner-reported without a screenshot, with Studio Play corroboration. Restored test place is now confirmed published as PlaceVersion 34, with original Main restored and temporary fixtures removed. Full evidence: [[Phase0-Batch-A-Live-Evidence-2026-12-15]].

## Phase 0 Batch B source audit and test plan (2026-12-15)

The current Rustudio source was inspected read-only. `Server.Data` is implemented but is not started by the current Main. Config still contains `PlayerData` / `Player_`; `UseLiveStoreInStudio=false`. ProfileStore's source contains the shutdown save/release handler, but this is not live shutdown evidence. The isolated Batch B plan proposes a dedicated store `P0_PlayerProfiles_BatchB_20261215` and prefix `P0B_Player_`, save-confirmation, fresh-server rejoin, controlled shutdown, Studio fake-store failure checks, exact-key cleanup, and source restoration. Codex review identified that an owner-only probe does not stop `Data.init` from loading non-owner profiles; the plan now requires an allowlist check at the start of `Data.loadProfile`, before any profile side effect, plus a B0 rejection test. Source review also found that `StartSessionAsync` is not a passive lock check: it requests force-load and can message/steal the active session. B6 is therefore changed to read-only `GetAsync` session-metadata observation from Server B. No Batch B code was changed, no live DataStore key was created, and no publish occurred. Status: **DRAFT — OWNER APPROVAL REQUIRED BEFORE LIVE EXECUTION**. See [[Phase0-Batch-B-Data-Session-Audit-and-Test-Plan-2026-12-15]] and [[Phase0-Batch-B-Studio-Fake-Store-Harness-Spec-2026-12-15]].

## Active Phase 0 live-test plan (D17)
| Batch | Checks to complete | Restrictions |
|---|---|---|
| A — boot/network | **PASS WITH EVIDENCE LIMITATIONS (2026-12-15).** T2, T3a, T3b outcome, require/init failure, restoration, and final boot outcome observed. T3b procedure PARTIAL; network type/RTT UNVERIFIED. | Completed in isolated test place only; restored stable version 33. See [[Phase0-Batch-A-Live-Evidence-2026-12-15]]. |
| B — data/session | **Synthetic cross-server lock handoff: PASS.** Batch B source audit and test plan prepared; live player-profile integration, real restart/rejoin, controlled shutdown, and live DataStore failure/throttling evidence remain open. | Dedicated non-production store and key prefix; D17 batch-specific approval before live execution. |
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
1. Batch B readiness re-audit confirms the fake-store seams but the owner UserId guard is still absent from `Data.loadProfile`; H0 is executable as a negative test but cannot pass until that guard is implemented. Verify the exact owner UserId and reconcile Rustudio's editor state before implementation. No live Batch B execution without D17 approval.
2. Batch A is executed and restored: [[Phase0-Batch-A-Live-Evidence-2026-12-15]]. Batch B source audit and test plan are prepared: [[Phase0-Batch-B-Data-Session-Audit-and-Test-Plan-2026-12-15]]. Obtain D17's batch-specific owner approval before any Batch B live execution.
3. Preserve all 11 historical LIVE-ONLY skips as SKIP/UNVERIFIED until actually tested.
4. Obtain explicit owner approval for each live-test batch before execution; D17 changes priority, not execution authorization.
5. Re-inspect current code and resolve technical debt by severity and evidence; see [[Technical Debt Register]].
