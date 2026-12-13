---
title: Phase Tracker
tags:
  - development
  - phases
  - status
created: 2026-12-12
updated: 2026-12-13
---

# Phase Tracker

> [!note] Update 2026-12-13 (Claude #2, evidence in [[Phase0-Closeout-Dec13|Phase 0 Closeout 2026-12-13]])
> The 2026-12-12 warning below said Phase 0 had no evidence because Claude could not reach the repo or the live place. That is no longer true. The live place has the Phase 0 modules and a test suite. The initial connected Studio run gave **159 passed, 0 failed, 11 skipped**; the 2026-12-13 save-confirmation hardening follow-up then gave **161 passed, 0 failed, 11 skipped** (MOCK and STUDIO only). The 11 skips are LIVE-ONLY checks. Phase 0 is **Studio-verified, live acceptance outstanding**; no acceptance item is fully proven.

> [!warning] Status was UNVERIFIED (2026-12-12, kept as history)
> The master doc says nothing is built. The owner asked for Phase 0 to be implemented in Studio via Rustudio, but **no evidence exists in this vault that any of it was built or tested**. Claude had no access to the repo or the live place. Replace "UNVERIFIED" with PASS / FAIL / PARTIAL / SKIP only after real evidence.

| Phase | Name | Exit condition | Status |
|---|---|---|---|
| 0 | Foundation | Loader, Net, ProfileStore saves, analytics wrapper, Config, receipt skeleton run on the server | Implemented; Studio-verified (latest 161/0/11, 2026-12-13); live acceptance outstanding. Was: Requested, UNVERIFIED |
| 1 | Core vertical slice | One plot, one biome, whole extraction loop with Greedmark on PC and Infinix Smart 9 | Not started |
| 2 | Competitive stability | Bat rules, stump recovery, anti-grief hold in 8-player tests; saves survive | Not started |
| 3 | Progression and economy | Axes, training, Run Multiplier, plots, both product types; economy re-run | Not started |
| 4 | Signature spectacle | Rare trees, one Colossal Tree Event, mutation showcase on baseline phone | Not started |
| 5 | Collection and social | Encyclopedia, showcase, rankings, challenges | Not started |
| 6 | Expansion and live ops | More species, World Tree Siege, Golden Tree Rush, seasons | Not started |

## Phase 0 checklist
Scope: Loader · Config · Net · Data (ProfileStore) · Analytics · receipt handler skeleton · anti-exploit basics. **No gameplay.**
Deliverables: modules, a test place, save round-trip tests, a test receipt product.
Acceptance:
- [ ] Bad remotes rejected: PARTIAL (2026-12-13). Simulated and validated calls pass; the real client-to-server RemoteEvent path and mobile latency are not tested.
- [ ] A profile saves and loads: PARTIAL. Studio mock / in-memory only; the real DataStore, restarts and throttling are not tested.
- [ ] A second server cannot load a held profile: UNVERIFIED. Needs two live servers.
- [ ] An analytics test event logs: PARTIAL. Studio accepts the calls; Creator Hub delivery is not verified.
- [ ] Receipt idempotency test passes: PARTIAL. Fake-environment tests pass; no real Developer Product purchase or Roblox retry observed.

Phase 0 exit ("all acceptance tests pass") is **not met**: each item above still has a live-only part. Details and the 11 LIVE-ONLY skips: [[Phase0-Closeout-Dec13|Phase 0 Closeout 2026-12-13]].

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
1. Review the verified source archive at [[03 Development/Phase 0 Repaired Source/README|Phase 0 Repaired Source Archive]]; its five files match fingerprints computed from the live Studio source. Do not use the pre-repair backup as repaired code.
2. Plan the remaining LIVE-ONLY acceptance tests in an isolated test place with a non-production store name. Obtain the owner's explicit approval before any publish, real DataStore, real purchase, or multi-server live test.
3. N1 (`Data.saveConfirmed` cleanup on thrown `Profile:Save`) was fixed and regression-tested in Studio on 2026-12-13; see [[Technical Debt Register]] and the Dev Log. Resolve the remaining Phase 0 engineering findings by severity and current-code evidence.
4. Do not begin Phase 1 until the owner explicitly accepts the remaining Phase 0 risk or the live-only exit criteria are completed.
