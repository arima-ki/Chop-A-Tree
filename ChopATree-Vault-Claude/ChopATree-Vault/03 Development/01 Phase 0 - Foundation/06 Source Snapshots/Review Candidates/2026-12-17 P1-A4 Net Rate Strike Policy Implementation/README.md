# P1-A4 Net rate-strike policy implementation candidate

Date: 2026-12-17  
Base: `main` at `b74c66b742db6b20067d41bd8da9c2fd41f588cc`  
Target used for Studio verification: isolated `ChopATree_Phase0_Test`, PlaceId `122381743902063`, UniverseId `10787052135`, published baseline version 52.  
Candidate file: `ChopATree_Phase0_Test_v52_P1A4_Net_Strike_Policy_Candidate_FINAL2_20261217.rbxl`.

## Status

**Implemented and Studio-verified in an isolated local candidate. Not published. Not installed in the main experience.**

This package supersedes the earlier 2026-12-17 validation-order-only candidate as the complete P1-A4 implementation candidate. The earlier candidate deliberately preserved strike-on-every-rate-limit behavior and did not resolve the full policy.

## Approved behavior

Master Guide v1.1 §7.3 requires:

- Validate sender, argument count, types and ranges before rate limiting.
- Drop and log calls that exceed a remote's token-bucket limit.
- Add a strike for a rate-limited call only after the player's valid request attempts exceed 3× that remote's configured allowance within the strike window.
- Continue adding a strike for each invalid payload.
- Preserve the configured strike threshold.

## Implementation

- `Config.Net.RateStrikeMultiplier = 3` is the single tunable multiplier.
- `Net.process` validates arguments before accessing rate-limit state.
- Each remote tracks valid request attempts per player in `Config.Net.StrikeWindowSeconds`.
- The strike threshold is calculated from that remote's configured `count / per` rate and the configured multiplier.
- Ordinary rate-limit overages are logged and dropped without strikes.
- Overages after the 3× threshold add strikes.
- Per-player rate-window state is removed by the existing PlayerRemoving cleanup path and is explicitly covered by the cleanup regression assertion.
- Existing handler dispatch, token-bucket algorithm, remote registration API and kick threshold are preserved.

The attempt window is anchored to the first valid attempt and resets only after more than the configured strike-window duration has elapsed. Exactly 60 seconds remains inside the window, matching the existing `addStrike` expiry rule. Counting is per player, per remote, matching the existing per-player/per-remote token-bucket design.

## Files

- `Net.luau` — candidate server implementation; 8,025 bytes; Git blob SHA `7a09c42a11e23cbb8eac18cfb5f3cdb315f253f8`.
- `Config.luau` — exact isolated test-place Config snapshot, including the new multiplier; 3,786 bytes; Git blob SHA `11cd7a57c4e9dbed8c344b2e9c6480a68f734614`.
- `NetRateStrikePolicyTests.luau` — Studio-only deterministic regression suite (18 assertions); 5,867 bytes; Git blob SHA `d6c8be566c3670b9160e6e7f26f52264130b05cd`.

All three archived source files were fetched back from this branch and compared byte-for-byte with the reopened Rustudio local candidate; all three comparisons were identical.

## Safety boundary

- Local isolated test-place copy only.
- No main experience edit.
- No save or publish to Roblox.
- No production DataStore access, real player profile operation, purchase, receipt, or Robux spend.
- Main experience PlaceVersion 44 remains unchanged.
- The R3 keepalive gate remains unresolved and was not entered. Studio startup guard prevented the R3 live path.

See `Studio Verification Evidence 2026-12-17.md` for test types, results and limitations.


## Known configuration exposure (existing F7)

`Config` lives in `ReplicatedStorage.Shared`, so `Config.Net.RateStrikeMultiplier` is readable by clients. It is not treated as a secret or as a client-side security control; only the server uses it to decide when to add strikes. The existing F7 finding about replicated rate-limit/strike thresholds remains OPEN. Moving these values into a server-only configuration module is outside the P1-A4 scope and requires a separate architecture review.
