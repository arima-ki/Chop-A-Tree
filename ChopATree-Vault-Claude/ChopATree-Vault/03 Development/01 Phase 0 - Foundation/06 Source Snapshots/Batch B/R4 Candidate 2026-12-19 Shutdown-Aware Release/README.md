---
title: R4 shutdown-aware candidate source snapshot — 2026-12-19
tags: [source-snapshot, phase0, batch-b, r4, shutdown]
created: 2026-12-19
status: EDIT-DATAMODEL SNAPSHOT — NOT SAVED OR PUBLISHED
---

# R4 shutdown-aware candidate source snapshot — 2026-12-19

This archive captures the five exact script sources read from the Rustudio Edit DataModel after the 2026-12-19 shutdown-aware lifecycle rework.

## Capture boundary

- Place: `ChopATree_Phase0_Test`
- PlaceId: `122381743902063`
- UniverseId: `10787052135`
- Displayed published PlaceVersion at capture: **57**
- Rustudio mode: **Edit**
- Instance count: **1,334**
- `unsaved_changes=true` — these five edited sources were still unsaved to the Roblox place when captured.
- The capture is a repository source archive only. It does not claim that these sources are present in published PlaceVersion 57.

## Files captured

| File | Rustudio source path | Lines | Characters |
|---|---|---:|---:|
| `Phase0-Batch-B-R4-Current-Config.luau` | `game.ReplicatedStorage.Shared.Config` | 116 | 3718 |
| `Phase0-Batch-B-R4-Current-Data.luau` | `game.ServerScriptService.Server.Data` | 323 | 10998 |
| `Phase0-Batch-B-R4-Current-Main.luau` | `game.ServerScriptService.Server.Main` | 46 | 1851 |
| `Phase0-Batch-B-R4-Current-Probe.luau` | `game.ServerScriptService.Server.Phase0BatchBProbe` | 494 | 19805 |
| `Phase0-Batch-B-R4-Current-DataTests.luau` | `game.ServerScriptService.Server.Tests.DataTests` | 364 | 18742 |

## Lifecycle change represented

The previous R4-only profile-preservation bypass was removed. `Data.releaseAfterPlayerRemoving` now waits one Heartbeat, then delegates to `release`. The release function calls `Profile:EndSession()` for ordinary departures, but does not race ProfileStore's own final release when `ProfileStore.IsClosing` is already true. This is a candidate mitigation for the PlayerRemoving/BindToClose ordering window, not a guarantee of live shutdown ordering.

## Verification attached to this snapshot

- Luau compiler: **5/5 scripts returned `ok=true`** after the final test change.
- Studio Play with ProfileStore.Mock: **52 PASS / 0 FAIL / 4 LIVE-ONLY SKIP**. Output sequence 218 records the module summary; sequence 219 records the suite summary. Output sequence 185 and 186 contain the two relevant ordinary-leave/shutdown-handoff regression PASS lines.
- Pre-test guards asserted `RunService:IsStudio()`, `Config.Data.UseLiveStoreInStudio == false`, `ProfileStore.DataStoreState == "NoAccess"`, and `Data._test.storeIsMock() == true`.
- The four LIVE-ONLY skips are not passes. They cover cross-server lock contention, persistence through real server restarts, real DataStore faults/throttling, and an actual ProfileStore shutdown.
- The R4 B1/B2/B3/B4/B6/B7/B10 live procedure has not run.

## Not done

No cloud save of these edits, no new publication, no live R4 DataStore request, no R4 key read/write/removal, and no production place/data change occurred. Main PlaceId `99568640958553` was not touched.

Continue from the dated session log: [[06 Session Log/Batch B R4 Shutdown-Aware Review and MOCK Verification 2026-12-19]].
