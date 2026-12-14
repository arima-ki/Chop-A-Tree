# Pre-Claude-3 checkpoint (2026-12-14)

Exact copies of the scripts in the open Rustudio window **ChopATree_Phase0_Test** (place 122381743902063, universe 10787052135, loaded version 13, `unsaved_changes = true`, no Team Create, no File Sync) taken BEFORE Claude #3 edited anything.

| Studio path | File | Bytes | Newlines | Check hash* | SHA-256 |
|---|---|---|---|---|---|
| `ServerScriptService.Server.Main` | `ServerScriptService/Server/Main.luau` | 408 | 10 | 2847630975 | `3163ff6c492106d146f6dcafc5a27019eca897c9fe83647cd11d51ddf86d3cb6` |
| `ServerScriptService.Server.Phase0TierAProbe` | `ServerScriptService/Server/Phase0TierAProbe.luau` | 2418 | 72 | 335147712 | `7c8eae9a8c711d257c6e6b60ab36d29ad93f8185a337424728744779aa3cc72c` |
| `StarterPlayer.StarterPlayerScripts.Phase0TierAClient` | `StarterPlayer/StarterPlayerScripts/Phase0TierAClient.luau` | 5862 | 173 | 3047853940 | `851a883a98ac3aa4f95e22d8bb81b580c1c77a6b872b8e894e52d83e83c6ecf8` |
| `StarterPlayer.StarterPlayerScripts.Phase0TierBClient` | `StarterPlayer/StarterPlayerScripts/Phase0TierBClient.luau` | 3609 | 102 | 3942603812 | `a863be02b148e0bedde372436f49ff9aefa26f49daa22478a0eac2f33f9cd8db` |
| `ServerScriptService.Server.Phase0TierBProbe` | NOT EXPORTED | 19789 | 573 | 48115427 | not computed |

*Check hash: h = (h*31 + byte) mod 2^32 over the whole source, computed in Studio (read-only) and on these files; all four exported files matched the live scripts before any edit.

## Phase0TierBProbe (fingerprint only)
The file was not exported in full. Claude #3 made exactly two insertions; both can be removed by hand to return to the pre-edit fingerprint above:
1. After `local RUN_ID = "T6-20261214-R2"` remove the blank line, the 2 comment lines and `local ACTIONS_ENABLED = false` that follow it.
2. In the `remote.OnServerEvent` handler remove the block `if not ACTIONS_ENABLED then send(player, "DEFERRED: ..."); return end` that sits before `local now = os.clock()`.

## Not captured
- A full place copy was NOT saved: `save_place` (copy) needed an on-device approval that timed out, so no .rbxlx exists.
- Non-script instances were not exported. Scripts not listed here (Net, Data, Analytics, Config, Loader, Trove, ProfileStore, Phase0TierBProbe) were not changed by Claude #3 except TierBProbe above.
- The saved version 13 and the GitHub source were not compared: version 13's source and the repo's script files cannot be read with the available tools.
