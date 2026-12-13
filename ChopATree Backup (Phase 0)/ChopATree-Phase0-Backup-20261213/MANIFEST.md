# Chop A Tree: Phase 0 pre-repair backup (2026-12-13)

Exact copies of the shared Rustudio place scripts BEFORE any Phase 0 repair is reapplied.
Place: ChopAtree (place 99568640958553, universe 10781856284). Team Create connected, nothing unsynced, when captured.
Source of truth for each file: the live script's `.Source`, read through Rustudio.

| Studio path | File in this folder | Bytes | Newlines | Check hash* | SHA-256 |
|---|---|---|---|---|---|
| `ServerScriptService.Server.Net` | `ServerScriptService/Server/Net.luau` | 6924 | 226 | 4034927473 | `d6fc229bc5444a9daea120256f04e42f81c9532e440adeb37b38f080057bf46c` |
| `ServerScriptService.Server.Data` | `ServerScriptService/Server/Data.luau` | 5708 | 201 | 4061455007 | `47a672062fb7bc74b80acecfef928bbef6a5744723f8e9b035e3d9cccb31aabc` |
| `ServerScriptService.Server.Analytics` | `ServerScriptService/Server/Analytics.luau` | 3704 | 139 | 351908704 | `03c2bc22e67d4964d9b1eb29f60927a71cd7c2073f65e9b6f3e15ffb9f5b1349` |
| `ServerScriptService.Server.Tests.AnalyticsTests` | `ServerScriptService/Server/Tests/AnalyticsTests.luau` | 4701 | 86 | 3939522608 | `52f94ff033f3b3b0cdac18335aed7a291ed5cb4f3cedec93a66e7886603b68b3` |
| `ServerScriptService.Server.Tests.DataTests` | `ServerScriptService/Server/Tests/DataTests.luau` | 11240 | 217 | 4151228891 | `2d5512c40daaf11669554fd97772abf1fcd9d4e06cc8fc214b8c428a0dcbf101` |

*Check hash: h = (h*31 + byte) mod 2^32 over the whole source. The same value was computed inside Studio (run_luau, read-only) and on these files; all five matched, so each file is byte-identical to the live script at capture time.

## Restore (one script at a time, with Team Create connected)
1. Confirm Team Create is connected with nothing unsynced.
2. Open the target script in Rustudio and replace its whole source with the matching `.luau` file.
3. Confirm it synced, then compare its length against the Bytes column.

## Known defects in these originals (not yet repaired)
- Net.register does not check clientEvents (line 162).
- Data.saveConfirmed: a throwing check is not caught (lines 166-168).
- Analytics.progression uses Enum.AnalyticsProgressionStatusType, which does not exist (line 117).
- Analytics.economy passes endingBalance before amount (lines 103-111).
- AnalyticsTests funnel-failure tests depend on fake players (lines 49-57).
These are the files as found. Do not treat them as correct.
