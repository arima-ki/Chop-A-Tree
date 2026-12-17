# Phase 0 Net rate-strike policy candidate — 2026-12-17

Status: **DRAFT / NOT INSTALLED / NOT COMPILED / NOT TESTED**.

Base: `main` at `2c9bee38c65fd8ea1abd05b0a2a6f6688762b7c9`.

## Source change

- Preserve the token bucket: all over-limit calls are still dropped and logged.
- Count all attempts per Player and registered remote over Config.Net.StrikeWindowSeconds.
- Add a strike only when a rate-limited request occurs after the total attempts exceed three times that remote's configured allowance in the same window.
- Validate argument count and payload types before rate limiting, as specified in Master Guide §7.3.
- Invalid payloads continue to add a strike immediately, even after the token bucket is empty, and invalid requests do not consume valid-call rate tokens.
- Clear token-bucket and abuse-window state on PlayerRemoving.
- Keep the existing kick threshold and strike window unchanged.

For the Tier A rate probe (3 calls per 5 seconds) with a 60-second strike window:
- 36 calls = configured allowance.
- 108 calls = 3x threshold; no rate-limit strike.
- The 109th call is the first possible rate-limit strike.
- The ten-request test burst remains 3 accepted / 7 dropped, with zero strikes.

## Required Studio tests

Run `NetRateStrikePolicyTests` in an isolated Studio Play session with a local Player. Expected checks:
1. Ten-call ordinary burst: 3 accepted, 7 dropped, zero strikes.
2. Exactly 108 attempts at 3x allowance: zero strikes.
3. 109th attempt: one strike.
4. Wrong payload type after the token bucket is empty: rejected and adds one strike.
5. A valid over-limit call after that invalid request is still dropped and does not add another strike.
6. 133 valid calls in the same window: 25th excessive-rate strike invokes the captured kick once.
7. New 60-second window resets abuse and strike accounting.

Then update Tier A client T3b verdict to expect `rate=3` and `strikes=0`. Re-run T2, T3a and T3b through actual client-to-server RemoteEvents.

No Main-place modification, publish, live server test, DataStore operation, receipt test, purchase, or Robux spend is part of this candidate.


## Studio verification

The candidate now compiles in Rustudio and the deterministic regression harness passed 12/12. Actual Studio client/server T2, T3a and T3b also passed. Full results and cleanup evidence are in [[Studio Verification Evidence 2026-12-17]]. This is candidate verification only; the PR remains draft and Phase 0 overall remains NOT ACCEPTED.
