# Phase 0 REPAIRED source backup (post-repair)

- Export date: 2026-12-13 (committed 2026-12-14, Asia/Manila)
- Roblox place: ChopAtree, Place ID 99568640958553, Universe ID 10781856284
- Exported by: Claude #2 (integration lead), read-only from the shared live Studio place via Rustudio `run_luau` (`.Source`)
- Team Create at export: connected, script_editing_mode live, sync_failed false, unsynced [], drafts [], pending_commits [], save_pending false
- Status: these are the POST-repair versions (Net duplicate-name check, Data.saveConfirmed pcall, Analytics progression/economy fixes, AnalyticsTests fake service).
- Test evidence for this source: 159 passed / 0 failed / 11 skipped (MOCK/STUDIO, Team Create connected, 2026-12-13 ~20:21 Manila). Live-only acceptance still outstanding.

## Relationship to the original backup
The pre-repair backup is `ChopATree Backup (Phase 0)/Backup-2026-12-13/` (commit a4399ef9aa27c2dabecab8ac799643de1e6e6b45 on main). It is untouched and must not be restored over these files.
Changed vs pre-repair: Net, Data, Analytics, AnalyticsTests. DataTests is byte-identical to the pre-repair copy (same SHA-256).

## Files
| Studio path | Repo file | Bytes | SHA-256 |
|---|---|---|---|
| ServerScriptService.Server.Net | ServerScriptService/Server/Net.luau | 6954 | 453d5dc831b962a543f959d52520a392d5b8b232942fc8bd176745e127be6d51 |
| ServerScriptService.Server.Data | ServerScriptService/Server/Data.luau | 5966 | 3ad523e16d5b142664c22d50ef642c89597bb0679e4165d72e979d5617701f08 |
| ServerScriptService.Server.Analytics | ServerScriptService/Server/Analytics.luau | 4528 | 3050b33eec211a8e167a09aa9725945cee91b2e09a368f54fcdc6f30ed8b3208 |
| ServerScriptService.Server.Tests.AnalyticsTests | ServerScriptService/Server/Tests/AnalyticsTests.luau | 8792 | 0876c6c05980ad0f37c7c7b66a3876688865caf3fca79b1156256d25c9ff7f4c |
| ServerScriptService.Server.Tests.DataTests | ServerScriptService/Server/Tests/DataTests.luau | 11240 | 2d5512c40daaf11669554fd97772abf1fcd9d4e06cc8fc214b8c428a0dcbf101 |

## Verification
Studio computed byte length plus two polynomial check hashes (base 31 and base 37, mod 2^32) over the live `.Source`. The repo files were recomputed locally and all five match on bytes and both hashes:
Net 2768486302/1676591428, Data 1611838448/594925724, Analytics 1720944973/235691077, AnalyticsTests 3035828286/3273703114, DataTests 4151228891/3424902551.
Limitation: the live comparison is against the read taken during this export. A second live re-read after writing the files was not possible because the Rustudio connection dropped. Check hashes are not cryptographic; SHA-256 above is of the repo files.
