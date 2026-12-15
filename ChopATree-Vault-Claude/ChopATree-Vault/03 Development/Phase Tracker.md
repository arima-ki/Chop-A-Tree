---
title: Phase Tracker
tags:
  - development
  - phases
  - status
created: 2026-12-12
updated: 2026-12-14
---

# Phase Tracker

> [!important] Update 2026-12-15 — live playtesting paused (D18)
> The owner paused live playtesting on 2026-12-15. D18 supersedes D17's "immediate priority" wording; the Phase 0 live batches stay scheduled (A, B, C before Phase 2 exits; D, receipts, before Phase 3 exits). The latest verified Studio suite remains **161 passed, 0 failed, 11 LIVE-ONLY skipped**; no skipped check is a pass. Phase 0 is **Accepted for progression** (Studio-verified) and **not Fully accepted** (live evidence outstanding). The full finishing process, closure rule (D31) and evidence table are in [[Nugget Concept Master Guide#11.2 Phase 0 finishing process|Master Guide 11.2]]. Phase 1 begins on the owner's instruction. See [[Decisions]].

> [!warning] Historical status (2026-12-12, retained)
> The master doc said nothing was built. The owner asked for Phase 0 to be implemented in Studio via Rustudio, but no evidence existed in this vault at that time. That historical UNVERIFIED status is superseded by the evidence below.

| Phase | Name | Exit condition | Status |
|---|---|---|---|
| 0 | Foundation | Loader, Net, ProfileStore saves, analytics wrapper, Config, receipt skeleton run on the server, with all live-only acceptance checks proven | Implemented; Studio-verified (161/0/11, 2026-12-13); live acceptance outstanding; active priority under D17 |
| 1 | Core vertical slice | One plot, one biome, whole extraction loop with Greedmark on PC and Infinix Smart 9 | Not started; may proceed under D16 risk acceptance |
| 2 | Competitive stability | Bat rules, stump recovery, anti-grief hold in 8-player tests; saves survive | Not started; includes scheduled Phase 0 live-test batches per D16 |
| 3 | Progression and economy | Axes, training, Run Multiplier, plots, both product types; economy re-run | Not started; includes real receipt/retry acceptance before real product rollout |

## Phase 0 checklist
Scope: Loader · Config · Net · Data (ProfileStore) · Analytics · receipt handler skeleton · anti-exploit basics. **No gameplay.**
Deliverables: modules, a test place, save round-trip tests, a test receipt product.
Acceptance:
- [ ] Bad remotes rejected: PARTIAL (2026-12-13). Simulated and validated calls pass; the real client-to-server RemoteEvent path and mobile latency are not tested.
- [ ] A profile saves and loads: PARTIAL. Studio mock / in-memory only; the real DataStore, restarts and throttling are not tested.
- [ ] A second server cannot load a held profile: UNVERIFIED. Needs two live servers.
- [ ] An analytics test event logs: PARTIAL. Studio accepts the calls; Creator Hub delivery is not verified.
- [ ] Receipt idempotency test passes: PARTIAL. Fake-environment tests pass; no real Developer Product purchase or Roblox retry observed.

**Original Phase 0 exit condition ("all acceptance tests pass") remains NOT MET.** Owner-approved decision D16 defers the live-only portions; it does not convert PARTIAL/UNVERIFIED checks into PASS. The Phase 0 implementation is accepted for continued development progression, not certified as having completed all original acceptance criteria.

## Phase 0 live-test plan (batches kept from D17; paused by D18)
| Batch | Checks to complete | Restrictions |
|---|---|---|
| A — boot/network | Real test-server boot/Loader failure; real client RemoteEvent validation; rate limits under real/mobile latency | Isolated test experience only; publish only after the exact batch plan is presented and approved. |
| B — data/session | Non-production DataStore persistence across restarts; failures/throttling; shutdown session release; cross-server profile lock using two distinct live servers | Dedicated non-production store name and key prefix only; never production namespaces. |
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
1. Resume Phase 0 live-acceptance work immediately. Inspect the current test harness and prepare Batch A's bounded test plan.
2. Preserve all 11 historical LIVE-ONLY skips as SKIP/UNVERIFIED until actually tested.
3. Obtain explicit owner approval for each live-test batch before execution; D17 changes priority, not execution authorization.
4. Re-inspect current code and resolve technical debt by severity and evidence; see [[Technical Debt Register]].
