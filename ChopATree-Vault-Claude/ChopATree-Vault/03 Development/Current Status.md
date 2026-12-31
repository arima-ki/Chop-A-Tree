# Current Status — STEAL A STUMP

> **Updated:** 2026-12-31. Official identity: **STEAL A STUMP**. Player-facing planting item: **Branch**. Existing internal compatibility identifiers remain unchanged.

## Now
Backend foundations are being advanced in an isolated Rustudio test-place candidate while the map and modeler assets are unavailable. The Version 84 source is archived; D77 backend work is on a separate GitHub candidate branch.

## State
| Area | Current status |
|---|---|
| Test place | `ChopATree_Phase0_Test`, PlaceId `122381743902063`, observed Version 85, Android/Rustudio Edit |
| Version 84 source | 40 Lua source containers archived on a dedicated baseline branch; source-only, not a native place export |
| D77 backend candidate | Implemented in isolated working place and separate GitHub branch; not merged or production-adopted |
| Luau compile | 48/48 active source containers PASS |
| Individual Edit tests | 96/96 MOCK/STUDIO checks PASS |
| Tree-slot timer | Existing 15-second vacancy start on tree felling verified; no source change required |
| Assets / map | Branch, tree, stump, converter and Watering Pot assets are absent from the inspected test place |
| Runtime integration | Blocked by assets, approved distances, client presentation and physical interaction adapters |
| Real persistence / multiplayer / mobile performance | UNVERIFIED |
| Production place and profiles | Not touched |
| Save state | Save action invoked, but later Rustudio session inspection still reported `unsaved_changes=true`; do not treat the current place as confirmed saved |

## Current backend foundations
- v2→v3 additive migration preserves legacy planted trees as Growing.
- Data remains the single profile writer; Branch Luck checkpoints through the existing ProfileStore lifecycle.
- New placements are PrePlanted and do not roll size or earn income.
- Income is restricted to durable Growing records.
- Watering locks one result and remains fail-closed without a Pot adapter and approved reach.
- Branch conversion has a one-specimen transaction primitive; physical interaction remains disabled.

## Next blockers
1. Supply the Branch/tree/stump/converter/Watering Pot assets and map hierarchy.
2. Approve physical reach/range values and define the converter interaction adapter.
3. Implement/verify shovel removal, Tree Index writes and client watering presentation.
4. Run owner-operated Play/integration tests, then isolated persistence/rejoin/shutdown checks under a separate approved plan.

See [[Dev Log]], [[Phase Tracker]], [[Script Registry]] and [[01 Phase 0 - Foundation/08 Evidence and Results/Backend Foundations Candidate Evidence 2026-12-31]].
