# Phase 0 repaired source archive manifest

Captured: 2026-12-13
Roblox place: ChopAtree
Place ID: 99568640958553
Universe ID: 10781856284
Capture method: Rustudio MCP `get_source`, independently fingerprinted from each live `.Source` property in the Edit DataModel.
Team Create at capture and final verification: connected; Live Scripting; `sync_failed=false`; no unsynced edits, drafts, or pending commits.

These are the five **current repaired source files**, not the pre-repair originals. They were read from the live shared place and uploaded to this branch. The uploaded GitHub contents were fetched back and their UTF-8 byte counts, newline counts, and rolling check hashes were compared against fingerprints computed inside Studio. All five matched.

| Studio path | Archive path | Bytes | Newlines | Rolling check hash | Git blob SHA |
|---|---|---:|---:|---:|---|
| `ServerScriptService.Server.Net` | `ServerScriptService/Server/Net.luau` | 6954 | 226 | 2768486302 | `c09cbf561f25d3020d07515f0952f1029af2a3fc` |
| `ServerScriptService.Server.Data` | `ServerScriptService/Server/Data.luau` | 5966 | 208 | 1611838448 | `650b41f5e0b75c74c2c3d81fda96b23d6471748e` |
| `ServerScriptService.Server.Analytics` | `ServerScriptService/Server/Analytics.luau` | 4528 | 168 | 1720944973 | `cbda91641fbab99ff39f2f1969f3662d3efd5f1b` |
| `ServerScriptService.Server.Tests.AnalyticsTests` | `ServerScriptService/Server/Tests/AnalyticsTests.luau` | 8792 | 140 | 3035828286 | `4a47e85c3ff05ddcc38e90b181a7562dd3a9a5f4` |
| `ServerScriptService.Server.Tests.DataTests` | `ServerScriptService/Server/Tests/DataTests.luau` | 11240 | 217 | 4151228891 | `7ebdc4603912f95b1c9745166504f70cf2f6bb7b` |

## Important distinctions

- `DataTests.luau` is unchanged from the pre-repair backup; its fingerprint matches the original backup manifest exactly.
- The other four files contain the repaired versions. Their fingerprints differ from the pre-repair originals.
- The original pre-repair backup remains separate and untouched. It contains known defects and must not be restored over these repaired live scripts.
- This archive operation did not write to Roblox Studio, change any live scripts, run tests, publish the place, or modify the repository's `main` branch.
- This manifest uses Studio-computed rolling check hashes plus Git blob SHA identifiers. The Git blob SHA is not represented as a SHA-256 checksum.
