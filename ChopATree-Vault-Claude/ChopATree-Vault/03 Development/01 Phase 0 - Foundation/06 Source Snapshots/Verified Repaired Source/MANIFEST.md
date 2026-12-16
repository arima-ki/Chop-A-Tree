# Phase 0 repaired source archive manifest

Captured: 2026-12-13
Roblox place: ChopAtree
Place ID: 99568640958553
Universe ID: 10781856284
Capture method: Rustudio MCP `get_source`, independently fingerprinted from each live `.Source` property in the Edit DataModel.
Team Create at capture and final verification: connected; Live Scripting; `sync_failed=false`; no unsynced edits, drafts, or pending commits.

These are the five **current source files**, not the pre-repair originals. The original archive capture was performed from the live shared place and matched Studio fingerprints. On 2026-12-13, `Data` and `DataTests` received a follow-up save-confirmation hardening change in the live place. Their updated GitHub copies were fetched back and independently matched against fresh Studio-computed byte counts, newline counts, and rolling check hashes. The other three files retain their previously verified fingerprints.

| Studio path | Archive path | Bytes | Newlines | Rolling check hash | Git blob SHA |
|---|---|---:|---:|---:|---|
| `ServerScriptService.Server.Net` | `ServerScriptService/Server/Net.luau` | 6954 | 226 | 2768486302 | `c09cbf561f25d3020d07515f0952f1029af2a3fc` |
| `ServerScriptService.Server.Data` | `ServerScriptService/Server/Data.luau` | 6117 | 214 | 725688264 | `34989d60bb6487fa241671868d6fa565940bc718` |
| `ServerScriptService.Server.Analytics` | `ServerScriptService/Server/Analytics.luau` | 4528 | 168 | 1720944973 | `cbda91641fbab99ff39f2f1969f3662d3efd5f1b` |
| `ServerScriptService.Server.Tests.AnalyticsTests` | `ServerScriptService/Server/Tests/AnalyticsTests.luau` | 8792 | 140 | 3035828286 | `4a47e85c3ff05ddcc38e90b181a7562dd3a9a5f4` |
| `ServerScriptService.Server.Tests.DataTests` | `ServerScriptService/Server/Tests/DataTests.luau` | 11959 | 233 | 178192633 | `9389e43832850dde59e98e9b4c783eeafdeb59ac` |

## Important distinctions

- `DataTests.luau` was unchanged from the pre-repair backup at the original archive capture, but now also contains a regression test for a throwing `Profile:Save()`.
- `Data.luau` contains the save-confirmation exception cleanup fix added on 2026-12-13.
- `Net`, `Analytics`, and `AnalyticsTests` retain the previously verified repaired versions.
- The original pre-repair backup remains separate and untouched. It contains known defects and must not be restored over these repaired live scripts.
- The original archive capture did not write to Roblox Studio. The 2026-12-13 follow-up did change only `Data` and `DataTests`, ran the full Studio test suite, saved the place, and did not publish it. This review branch does not modify `main`.
- This manifest uses Studio-computed rolling check hashes plus Git blob SHA identifiers. The Git blob SHA is not represented as a SHA-256 checksum.
