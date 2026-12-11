---
title: Phase Tracker
tags:
  - development
  - phases
  - status
created: 2026-12-12
updated: 2026-12-12
---

# Phase Tracker

> [!warning] Status is UNVERIFIED
> The master doc says nothing is built. The owner asked for Phase 0 to be implemented in Studio via Rustudio, but **no evidence exists in this vault that any of it was built or tested**. Claude had no access to the repo or the live place. Replace "UNVERIFIED" with PASS / FAIL / PARTIAL / SKIP only after real evidence.

| Phase | Name | Exit condition | Status |
|---|---|---|---|
| 0 | Foundation | Loader, Net, ProfileStore saves, analytics wrapper, Config, receipt skeleton run on the server | Requested, UNVERIFIED |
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
- [ ] Bad remotes rejected
- [ ] A profile saves and loads
- [ ] A second server cannot load a held profile
- [ ] An analytics test event logs
- [ ] Receipt idempotency test passes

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
1. Inspect the actual Studio place and repo (Explorer hierarchy, scripts, errors).
2. Record what exists in [[Dev Log]].
3. Resolve [[Conflicts and Superseded]] items that affect Phase 0/1.
4. Build or verify Phase 0 modules, then test.
