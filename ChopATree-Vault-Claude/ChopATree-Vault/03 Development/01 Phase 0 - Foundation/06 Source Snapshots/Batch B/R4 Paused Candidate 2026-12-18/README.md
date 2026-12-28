---
title: R4 Paused Candidate Source Snapshot Manifest
tags: [phase0, batch-b, r4, source-snapshot, paused]
created: 2026-12-18
status: EDIT-BUFFER SNAPSHOT — NOT SAVED/PUBLISHED VERIFICATION
---

# R4 Paused Candidate — current Rustudio source snapshot

Captured from the active Rustudio Edit DataModel on 2026-12-18 after the R4 shutdown-preparation edits.

**Capture state:** PlaceId `122381743902063`; UniverseId `10787052135`; displayed published PlaceVersion `55`; Edit mode; 1,334 instances; `unsaved_changes=true`. Rustudio Output contains a prior cloud-save event, but the saved version and inclusion of the final edits are not confirmed. This folder is therefore the verified text export of the current editor buffer, not a saved Roblox place or published build.

| Rustudio script path | Archived file | Source lines |
|---|---|---:|
| `ReplicatedStorage.Shared.Config` | [[Phase0-Batch-B-R4-Current-Config.luau]] | 117 |
| `ServerScriptService.Server.Data` | [[Phase0-Batch-B-R4-Current-Data.luau]] | 324 |
| `ServerScriptService.Server.Main` | [[Phase0-Batch-B-R4-Current-Main.luau]] | 47 |
| `ServerScriptService.Server.Phase0BatchBProbe` | [[Phase0-Batch-B-R4-Current-Probe.luau]] | 500 |
| `ServerScriptService.Server.Tests.DataTests` | [[Phase0-Batch-B-R4-Current-DataTests.luau]] | 340 |

## Snapshot relationship

- This folder is separate from the [baseline R4 source snapshot](https://github.com/arima-ki/Chop-A-Tree/tree/main/ChopATree-Vault-Claude/ChopATree-Vault/03%20Development/01%20Phase%200%20-%20Foundation/06%20Source%20Snapshots/Batch%20B/R4%20Candidate).
- The original `R4 Candidate` folder remains the baseline candidate snapshot from the R4 preparation branch.
- These `R4 Current` files capture the later shutdown-deferral changes actually present in Rustudio at pause.
- Do not overwrite either archive. Compare these five files against both the baseline R4 source and a fresh Rustudio read before continuing.
- The files are text exports; they do not establish that the place was durably saved, reopened, or published.

## Verification

All five current source files compiled in Rustudio with `get_bytecode` (`ok=true`) on 2026-12-18. Compilation confirms syntax/compiler acceptance only; it does not verify runtime lifecycle or live DataStore behavior.

## Safety

No ProfileStore package source was changed. Do not use this candidate in the main experience. The live R4 marker is single-use and remains unconsumed because no R4 live owner join/test was performed.
