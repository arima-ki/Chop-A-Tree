# Current Status — Steal a Stump

> **D79 identity:** official game title Steal a Stump; plantable item Branch. Existing D77 planting/growth mechanics are unchanged. Documentation synchronization is in progress; current Rustudio PlaceVersion 80 remains pre-D79 and has not been edited, saved or published by this task. Branch assets remain owner/modeler supplied. Runtime Branch implementation and safe data migration remain unverified.

---
title: Current Status
tags: [status]
updated: 2026-12-28
---

# Current Status

One page. Replace lines when they change; history belongs in [[Dev Log]] and [[Phase Tracker]].

## Now
**Creating the new map.** Brief: `Design/Modeler Handoff/v1.8` (D72). Next: the modeler's grey-box blockout for owner approval. No new map exists yet.

## State
| Area | State |
|---|---|
| Phase 0 (foundation) | Accepted for progression, not fully accepted |
| Phase 1 services (plots, chopping, carry, bat, planting, income) | In the test place; MOCK and Edit tests only. GitHub does not hold a full matching copy of this code |
| Plot capacity 8 to 40 (D69) | In the test place; not tested with a real map |
| Expansion prices (D70) | Calculated candidate; no purchase feature |
| Saving, two servers, shutdown, real purchases, 6 players, phone speed | UNVERIFIED (need live tests) |
| Production game | Not touched |

## Before the new map can be connected
- Planting code must use each plot's `PlantableBounds` box instead of the whole plot model.
- Zone, spawn, tree-area and anchor helpers from the brief must be read by the code.
- Export the current test-place code to GitHub.

## Open owner choices
[[Conflicts and Superseded]] holds the list, including C53 (giant tree clearing depth).

## Do not touch without approval
Production place and data, live tests, publishing, purchases.
