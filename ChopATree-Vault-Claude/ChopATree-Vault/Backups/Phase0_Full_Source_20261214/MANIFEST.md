# Phase 0 full source archive — 2026-12-14

## Capture scope and safety

- Repository: `arima-ki/Chop-A-Tree`
- Base: `main` at `95f3ba8f25ce3232bc9a1dbcd4eb653ea164af30` (PR #2 merge commit)
- Branch: `phase0-full-source-2026-12-14`
- Roblox experience: `ChopAtree`
- Place ID: `99568640958553`
- Universe ID: `10781856284`
- Capture mode: Rustudio Android, Edit DataModel, connected Team Create, Live Scripting.
- At each Studio read: Place ID and Universe ID were checked; Team Create was connected, `sync_failed=false`, with no unsynced edits, drafts, pending commits, or pending save.
- Studio was not edited. No Play or Run session was started. `Phase0Tests.Enabled` was not changed. Nothing was published.
- The 17 files below were read from live `.Source`. ProfileStore was read in five numbered chunks and concatenated before verification.
- The five already-archived files were re-read and compared against their current `main` archive copies. All five matched the Studio byte/newline/two-hash fingerprints and exact source content (including the final newline where present).
- The pre-repair backup folder was not modified. `main` was not modified. This branch is not merged.

## Verification method

For each script, Studio computed UTF-8 byte length and two rolling checks over the source bytes:
- `H31 = (H31 * 31 + byte) mod 2147483647`
- `H131 = (H131 * 131 + byte) mod 2147483629`

The reconstructed source was independently checked locally against those byte counts and both hashes. SHA-256 was then computed locally. After the branch commit, all 17 new files were re-fetched; each returned Git blob SHA matched the uploaded blob SHA and each UTF-8 byte length matched the capture. The recorded SHA-256 values are the local pre-upload digests.

## Newly archived source (17 files)

| Studio path | Archive path (relative to this folder) | Bytes | Newlines | H31 | H131 | SHA-256 |
|---|---|---:|---:|---:|---:|---|
| `ServerScriptService.Server.Loader` | `ServerScriptService/Server/Loader.luau` | 1233 | 40 | 1440313675 | 2084912035 | `1635c1df08d4d8de47ccdd99e70a0d17edf86ef13720f22120b67ae5dc809e92` |
| `ServerScriptService.Server.Main` | `ServerScriptService/Server/Main.luau` | 234 | 9 | 1476600935 | 1242565848 | `5a8e66f8f2fa29910627f5c0987755106caae9ce48d5e335fd38e8ec36b06489` |
| `ReplicatedStorage.Shared.Config` | `ReplicatedStorage/Shared/Config.luau` | 2988 | 85 | 720827526 | 630652313 | `dfe0f754263fd4566e06608dd06badc6b87d123521294f3266508f1ea87881e1` |
| `ServerScriptService.Server.ReceiptService` | `ServerScriptService/Server/ReceiptService.luau` | 4739 | 128 | 772680782 | 517074810 | `d9156e65732d79ab4e1fd21f81ff2be127141c6226e50abe0252d332a10cb263` |
| `ServerScriptService.Server.Trove` | `ServerScriptService/Server/Trove.luau` | 1407 | 56 | 1080466422 | 1040314237 | `01c89c37e15ad9feefdfbcd233f49305215ffbe85380e22f509933f436c2994c` |
| `ServerScriptService.Server.Packages.ProfileStore` | `ServerScriptService/Server/Packages/ProfileStore.luau` | 64654 | 2242 | 1432635729 | 1689252594 | `ad43737203688b8e88cab34ebe8c483000c157e53bfb41e35f1b49ee89d0c95f` |
| `ServerScriptService.Server.Phase0Tests` | `ServerScriptService/Server/Phase0Tests.luau` | 1392 | 32 | 958054932 | 804714646 | `f420b6555a45afa683e9e2b425e2c7bce627629a223c69b1c7e4a659c42594da` |
| `ServerScriptService.Server.Tests.TestKit` | `ServerScriptService/Server/Tests/TestKit.luau` | 1671 | 55 | 1814399425 | 454470433 | `576e16e31cef857fc2f9583ae13eb5c3f76f790b203fc2e7df2ac6acc4972d96` |
| `ServerScriptService.Server.Tests.Fakes` | `ServerScriptService/Server/Tests/Fakes.luau` | 3612 | 132 | 1093766786 | 1327013067 | `d0883df92f57ab5bd0871f31933fb1c68e99c2c39b7137091d9b429d1434ca03` |
| `ServerScriptService.Server.Tests.FixtureLog` | `ServerScriptService/Server/Tests/FixtureLog.luau` | 34 | 2 | 1151906690 | 1615147275 | `b291724bab22f5f093e5dc912318a7a368b008ef0ec527fc1cd50f3f7e333332` |
| `ServerScriptService.Server.Tests.FixtureA` | `ServerScriptService/Server/Tests/FixtureA.luau` | 173 | 6 | 157349164 | 770403242 | `a04637459ceaa5ce1a9c2a260ad35ed04a4f0a09ed84ee7dbbee6a393debe811` |
| `ServerScriptService.Server.Tests.FixtureB` | `ServerScriptService/Server/Tests/FixtureB.luau` | 173 | 6 | 1102942879 | 95645672 | `50aeeeb70199572c72aface342d18562ed83622a97b6a1f3727e0d165feb9fad` |
| `ServerScriptService.Server.Tests.FixtureFailInit` | `ServerScriptService/Server/Tests/FixtureFailInit.luau` | 64 | 4 | 1821972075 | 477101508 | `fc76d2a46d9401424134ab195a8d2d3b953db28c1e869f6b42d402af501fd7f2` |
| `ServerScriptService.Server.Tests.FixtureFailRequire` | `ServerScriptService/Server/Tests/FixtureFailRequire.luau` | 42 | 3 | 138469926 | 861700663 | `123e9bf5ae9095c995073e14bfbd1292eb29e8c5b27b2f226a54b1546a9b29b1` |
| `ServerScriptService.Server.Tests.CoreTests` | `ServerScriptService/Server/Tests/CoreTests.luau` | 7222 | 116 | 2106871895 | 2134682847 | `d9ad7fb7bccd0eaae87bd9552a2f0eb41fd79e9331f27754485eb9a9bd2ec157` |
| `ServerScriptService.Server.Tests.NetTests` | `ServerScriptService/Server/Tests/NetTests.luau` | 13425 | 244 | 714768218 | 1033593832 | `23c24c31e195cc64a4058803e1aa0cb6c07d115dc723a1c74d134385fdfb92d8` |
| `ServerScriptService.Server.Tests.ReceiptTests` | `ServerScriptService/Server/Tests/ReceiptTests.luau` | 7858 | 151 | 852650651 | 603731332 | `2ef130226abd06773a686d7854922d06b1e6604d7b86c370f285866295ef067f` |

## Five previously archived scripts — verified against live Studio

These remain in the existing `03 Development/Phase 0 Repaired Source/` archive on `main`; they were not duplicated here.

| Studio path | Existing main archive path | Bytes | Newlines | H31 | H131 | SHA-256 | Result |
|---|---|---:|---:|---:|---:|---|---|
| `ServerScriptService.Server.Net` | `03 Development/Phase 0 Repaired Source/ServerScriptService/Server/Net.luau` | 6954 | 226 | 458446855 | 1326074121 | `e575d9d66fed358fceb9fb32fd30d000bd8cb65046e30bdbb03da0465989958d` | PASS |
| `ServerScriptService.Server.Data` | `03 Development/Phase 0 Repaired Source/ServerScriptService/Server/Data.luau` | 6117 | 214 | 2091864944 | 254881458 | `984edfc55e8f57bcb3f7b5cd7f5c1d55828cf6d284b62e620aa39bd45d862c07` | PASS |
| `ServerScriptService.Server.Analytics` | `03 Development/Phase 0 Repaired Source/ServerScriptService/Server/Analytics.luau` | 4528 | 168 | 394936398 | 1528998379 | `e2df93fb89bf041f83393deabcd11bbb763382685f8669c914270eb922c44cf2` | PASS |
| `ServerScriptService.Server.Tests.AnalyticsTests` | `03 Development/Phase 0 Repaired Source/ServerScriptService/Server/Tests/AnalyticsTests.luau` | 8792 | 140 | 748622804 | 1432591169 | `b324c77fafbdaf71be8ac35e4e8d58b3a335926c9aaf51ca9fdb99efb0eee7a9` | PASS |
| `ServerScriptService.Server.Tests.DataTests` | `03 Development/Phase 0 Repaired Source/ServerScriptService/Server/Tests/DataTests.luau` | 11959 | 233 | 833033004 | 271694697 | `a7b0d048049a0f8bd71f6b7699246e83cbab77f8f08e5390ce073c78ba5dd013` | PASS |

## Live Studio script inventory and metadata

Attributes and tags were `null` for every inventoried script. For ModuleScripts, `Enabled` and `RunContext` are not applicable.

| Studio path | Class | Parent path | Enabled | RunContext | Attributes / tags |
|---|---|---|---|---|---|
| `ServerScriptService.Server.Main` | Script | `ServerScriptService.Server` | true | Legacy | none |
| `ServerScriptService.Server.Loader` | ModuleScript | `ServerScriptService.Server` | n/a | n/a | none |
| `ServerScriptService.Server.Net` | ModuleScript | `ServerScriptService.Server` | n/a | n/a | none |
| `ServerScriptService.Server.Data` | ModuleScript | `ServerScriptService.Server` | n/a | n/a | none |
| `ServerScriptService.Server.Analytics` | ModuleScript | `ServerScriptService.Server` | n/a | n/a | none |
| `ServerScriptService.Server.ReceiptService` | ModuleScript | `ServerScriptService.Server` | n/a | n/a | none |
| `ServerScriptService.Server.Trove` | ModuleScript | `ServerScriptService.Server` | n/a | n/a | none |
| `ServerScriptService.Server.Phase0Tests` | Script | `ServerScriptService.Server` | false | Legacy | none |
| `ServerScriptService.Server.Packages.ProfileStore` | ModuleScript | `ServerScriptService.Server.Packages` | n/a | n/a | none |
| `ServerScriptService.Server.Tests.TestKit` | ModuleScript | `ServerScriptService.Server.Tests` | n/a | n/a | none |
| `ServerScriptService.Server.Tests.Fakes` | ModuleScript | `ServerScriptService.Server.Tests` | n/a | n/a | none |
| `ServerScriptService.Server.Tests.FixtureLog` | ModuleScript | `ServerScriptService.Server.Tests` | n/a | n/a | none |
| `ServerScriptService.Server.Tests.FixtureA` | ModuleScript | `ServerScriptService.Server.Tests` | n/a | n/a | none |
| `ServerScriptService.Server.Tests.FixtureB` | ModuleScript | `ServerScriptService.Server.Tests` | n/a | n/a | none |
| `ServerScriptService.Server.Tests.FixtureFailInit` | ModuleScript | `ServerScriptService.Server.Tests` | n/a | n/a | none |
| `ServerScriptService.Server.Tests.FixtureFailRequire` | ModuleScript | `ServerScriptService.Server.Tests` | n/a | n/a | none |
| `ServerScriptService.Server.Tests.CoreTests` | ModuleScript | `ServerScriptService.Server.Tests` | n/a | n/a | none |
| `ServerScriptService.Server.Tests.NetTests` | ModuleScript | `ServerScriptService.Server.Tests` | n/a | n/a | none |
| `ServerScriptService.Server.Tests.DataTests` | ModuleScript | `ServerScriptService.Server.Tests` | n/a | n/a | none |
| `ServerScriptService.Server.Tests.AnalyticsTests` | ModuleScript | `ServerScriptService.Server.Tests` | n/a | n/a | none |
| `ServerScriptService.Server.Tests.ReceiptTests` | ModuleScript | `ServerScriptService.Server.Tests` | n/a | n/a | none |
| `ReplicatedStorage.Shared.Config` | ModuleScript | `ReplicatedStorage.Shared` | n/a | n/a | none |

## Script tree completeness

The live tree query searched every descendant of the requested services for `LuaSourceContainer`:

- `ServerScriptService`: 21 scripts (the 21 paths listed above under ServerScriptService).
- `ReplicatedStorage`: 1 script (`ReplicatedStorage.Shared.Config`).
- `StarterPlayer`: 0 scripts.
- Total: 22 scripts. No script descendants were omitted from the inventory.

## Explicitly not done

- No Studio source/property edits.
- No changes to `Phase0Tests.Enabled`.
- No Play or Run.
- No Roblox save or publish.
- No production DataStore access.
- No changes to the existing pre-repair backup.
- No merge to `main`.
- No Phase 1 work.
