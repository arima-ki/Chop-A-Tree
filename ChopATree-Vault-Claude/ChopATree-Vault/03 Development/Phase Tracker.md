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

> [!note] Update 2026-12-14 — owner-approved live-test deferral
> The owner decided to defer the remaining Phase 0 LIVE-ONLY acceptance checks into Phases 2–3 so Phase 1 development can proceed. This is a scheduling/risk-acceptance decision, **not a test pass** and not a claim that Phase 0 met its original exit condition. The latest connected Studio suite remains **161 passed, 0 failed, 11 LIVE-ONLY skipped**. See [[Decisions#Approved development-process decision|D16]] and [[Phase0-Closeout-Dec13|Phase 0 Closeout]].

> [!warning] Historical status (2026-12-12, retained)
> The master doc said nothing was built. The owner asked for Phase 0 to be implemented in Studio via Rustudio, but no evidence existed in this vault at that time. That historical UNVERIFIED status is superseded by the evidence below.

| Phase | Name | Exit condition | Status |
|---|---|---|---|
| 0 | Foundation | Loader, Net, ProfileStore saves, analytics wrapper, Config, receipt skeleton run on the server | Implemented; Studio-verified (161/0/11, 2026-12-13); live acceptance deferred by owner into Phases 2–3 |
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

## Deferred live-test schedule (D16)
| Target phase | Checks to complete | Restrictions |
|---|---|---|
| Phase 2 | Real server boot/Loader failure; real client RemoteEvent; rate limits under real/mobile latency; real DataStore save/load across restarts; DataStore failures/throttling; session release on shutdown; cross-server profile lock; Creator Hub analytics delivery and budget under real concurrency | Isolated test experience and non-production store/key namespace only. Obtain explicit owner approval for each test batch before enabling actions, publishing, accessing live test DataStores, or launching multiple servers. |
| Phase 3 | Real Developer Product receipt delivery and Roblox retry/idempotency | Isolated test experience/product only; explicit owner approval before purchase or receipt testing. No production product or Robux spend without separate explicit authorization. |

**Per-batch approval rule:** Before each batch, provide exact scope, place/universe, store/key namespace, publishing/purchase requirements, expected effects, safeguards, cleanup/rollback and stop conditions. Wait for the owner's explicit approval. Re-approval is required if scope changes.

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
1. Proceed with Phase 1 Core Vertical Slice planning/implementation under the owner's D16 risk acceptance; do not represent Phase 0 live acceptance as passed.
2. Keep all 11 LIVE-ONLY checks visible as deferred work and schedule them in the Phase 2/3 matrix above.
3. Before each live-test batch, present its bounded test plan and wait for explicit owner approval; the standing deferral is not execution authorization.
4. Re-inspect current code and resolve technical debt by severity and evidence; see [[Technical Debt Register]].
