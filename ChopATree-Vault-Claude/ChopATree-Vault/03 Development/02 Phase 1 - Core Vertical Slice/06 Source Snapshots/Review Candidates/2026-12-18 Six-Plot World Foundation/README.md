# Six-Plot World Foundation — Local Source Snapshot (2026-12-18)

**Status:** Implemented in the local Rustudio candidate; MOCK and compiler checks passed. The repaired GLB map itself is not yet imported.

## Exact Studio paths

| File in this snapshot | Studio path | Role |
|---|---|---|
| `Config.luau` | `ReplicatedStorage.Shared.Config` | Six plot IDs, six biome names and six-player target, preserving existing config |
| `PlotService.luau` | `ServerScriptService.Server.PlotService` | Server-owned session plot assignment and release |
| `PlotServiceTests.luau` | `ServerScriptService.Server.Tests.PlotServiceTests` | Isolated MOCK checks for six-slot rules |
| `Main.luau` | `ServerScriptService.Server.Main` | Starts PlotService through the existing Loader |

## Design

- Exactly six slots: `Plot_01` to `Plot_06`.
- One player receives one slot per server session.
- A slot is freed when its player leaves.
- The seventh assignment is refused.
- The server keeps the owner lookup table. A client-visible `PlotId` attribute is for display/lookup only; future gameplay checks must call the server-side owner API, not trust a client-supplied plot ID.
- When the matching physical plot Model is present in Workspace, PlotService can write `OwnerUserId` and `OwnerName` attributes to it.

## Verification

- MOCK: 7 PASS / 0 FAIL / 0 SKIP, including an assertion that the configured server-size target is six.
- STUDIO: Loader started Net, PlotService, Data, Analytics and ReceiptService. One test player received `PlotId = Plot_01`.
- STUDIO compiler: Config, PlotService, PlotServiceTests and Main all returned `ok = true`.
- Not tested: six real Studio clients, physical model binding, planting or plot boundaries, DataStore persistence, actual Roblox six-player server setting, map collision/scale, or mobile performance.

## Important limits

- Ownership is in-memory for the current server session; this module does not save plot assignment.
- It does not create or import physical map parts.
- The actual Roblox max-player setting must be set on the target place; this Config value is a target only.
- The repaired GLB, not this script snapshot, remains the sole visual map source.
- Seed machines, hauling stations and shops are deferred and are not part of this snapshot.

See [[Phase 1 Six Plot World Foundation Implementation 2026-12-18]] for the full evidence report.
