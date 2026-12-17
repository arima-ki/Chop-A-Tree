# P1-A4 Net rate-strike policy — Studio verification evidence

Date: 2026-12-17  
Operator: ChatGPT via Rustudio on Android  
Test place: `ChopATree_Phase0_Test`, PlaceId `122381743902063`, UniverseId `10787052135`, published baseline v52  
Candidate: `ChopATree_Phase0_Test_v52_P1A4_Net_Strike_Policy_Candidate_FINAL3_20261217.rbxl`  
Mode: Studio Edit / Studio Play (server and local client).

## Change under test

The local candidate modifies only:

- `ServerScriptService.Server.Net`
- `ReplicatedStorage.Shared.Config`
- Adds `ServerScriptService.Server.Tests.NetRateStrikePolicyTests` as a Studio-only test module.

The implementation validates payloads before rate limiting; ordinary over-limit calls are dropped and logged without strikes; rate-limit strikes begin only after valid attempts exceed 3× the remote's configured allowance within the 60-second strike window. Invalid payloads continue to add strikes. The token-bucket rate limits, remote APIs, handler dispatch and kick threshold remain unchanged.

## Evidence

| Test | Type | Result | What it establishes |
|---|---|---|---|
| NetRateStrikePolicyTests | STUDIO deterministic | **PASS — 18/18** | Ordinary burst, invalid payload order, invalid-token non-consumption, extra/missing arguments, exact 3× boundary, above-3× strike, window reset, kick threshold, cleanup |
| ReceiptLedgerTests | MOCK in Studio | **PASS — 15/15** | Existing receipt-ledger fake-store regressions remain green |
| AnalyticsMockTests | MOCK in Studio | **PASS — 13/13** | Existing analytics fake-service regressions remain green |
| All selected server scripts + Config compile | Compile | **PASS — 15/15** | All 14 LuaSourceContainers under ServerScriptService and ReplicatedStorage.Shared.Config compiled |
| Client-to-server RemoteEvent burst using Config.RateLimits.SwingAxe | STUDIO transport | **PASS** | 10 client calls produced 2 accepted handler executions, 8 logged drops, 0 rate-limit strikes |
| Client-to-server invalid then valid payload | STUDIO transport | **PASS** | Invalid string payload was rejected and struck; subsequent valid payload reached handler, demonstrating invalid payload did not consume the valid-call token |

### Deterministic Net assertions (18/18)

1. Ten-call SwingAxe burst accepts 2 and drops 8.
2. Ordinary burst adds no rate-limit strikes.
3. Only accepted requests reach the handler.
4. Malformed payload is validated before rate-limit handling.
5. Malformed payload still adds one strike.
6. Valid over-limit request is dropped without an ordinary-burst strike.
7. Invalid request is rejected and struck.
8. Invalid request does not consume a valid-call token.
9. Extra argument is rejected.
10. Missing argument is rejected.
11. Both argument-count errors add strikes.
12. Calls at 2× and 3× allowance are dropped without strikes.
13. First rate-limited call above 3× allowance adds one strike.
14. Exact 60-second boundary remains inside the strike window.
15. Rate-attempt window resets after more than 60 seconds.
16. New window requires exceeding 3× again and expired strikes reset.
17. 25 over-3× strikes reach the configured kick threshold once.
18. Player cleanup clears token-bucket and rate-window state.

## Runtime observations

- Studio Play returned `output_errors=[]`.
- Final error-level Output query returned no lines.
- Rate-limit warning lines were expected test evidence.
- Receipt and Analytics suites intentionally emitted warnings for injected fake failures and invalid test events; both suites reported all assertions passing.
- The test place's Main script refused the live R3 boot in Studio as designed. No R3 live profile path was entered.
- `ServerScriptService.Server.Main.Disabled` remained `false`.

## Saved candidate and restoration

- Pre-change backup: `/data/user/0/io.github.rippelz.rustudio/files/imports/ChopATree_Phase0_Test_v52_Pre_P1A4_Net_Backup_20261217.rbxl`.
- Candidate saved to: `/data/user/0/io.github.rippelz.rustudio/files/imports/ChopATree_Phase0_Test_v52_P1A4_Net_Strike_Policy_Candidate_FINAL3_20261217.rbxl`.
- The saved local candidate was reopened successfully in Rustudio; the reopened session reports 200 instances and `unsaved_changes=false`.
- Final reopened session: Edit mode, 200 instances, `unsaved_changes=false`.
- `Net`, `Config`, and the test module were re-read from the reopened file.
- No Save or Publish action to Roblox occurred.

## Limitations / not tested

- No published live-server test.
- No cross-server rate-limit state test (rate-limit state is server-local by design).
- No multi-player concurrency or 8-player load test.
- No production DataStore, player profile, MarketplaceService receipt, purchase, Robux, or Creator Hub operation.
- This proves the local isolated candidate behavior, not adoption in the main published experience.
- The main experience PlaceVersion 44 and its source remain untouched.


## Repository source parity

After reopening the FINAL3 local candidate, all three source files were fetched from the GitHub implementation branch and compared byte-for-byte with Rustudio's current source. All three matched exactly. The Net policy suite was rerun from the reopened file and passed 18/18 with 0 failures:

| File | Bytes | Git blob SHA | Parity |
|---|---:|---|---|
| `Net.luau` | 8,025 | `7a09c42a11e23cbb8eac18cfb5f3cdb315f253f8` | PASS — identical |
| `Config.luau` | 3,786 | `11cd7a57c4e9dbed8c344b2e9c6480a68f734614` | PASS — identical |
| `NetRateStrikePolicyTests.luau` | 5,867 | `d6c8be566c3670b9160e6e7f26f52264130b05cd` | PASS — identical |


## Known limitation — existing F7

The new multiplier is stored in `ReplicatedStorage.Shared.Config`, so clients can read it. This is not a security boundary: all rate limiting and strike decisions remain server-side. Existing Technical Debt F7 (review whether replicated rate-limit/strike thresholds should be server-only) remains OPEN and was not changed as part of P1-A4.
