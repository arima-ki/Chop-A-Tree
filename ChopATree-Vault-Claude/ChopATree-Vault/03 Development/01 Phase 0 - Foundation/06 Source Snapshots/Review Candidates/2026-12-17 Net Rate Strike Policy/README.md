# Phase 0 Net validation-order candidate — 2026-12-17

Status: **MERGED as an evidence package; candidate not adopted or installed.**

Base: `main` at `2c9bee38c65fd8ea1abd05b0a2a6f6688762b7c9`.

## Design authority

Master Guide v1.1 §7.2 requires sender and payload checks (types/ranges) before rate limiting. Master Guide v1.1 §7.3 separately specifies that an over-limit call is dropped/logged and adds a strike only when the player exceeds three times the allowed rate inside the window; invalid payloads add a strike each.

The implementation status is not fully reconciled in the vault: Master Guide v1.1's Phase 0 work record still describes F2 as scheduled/not implemented., and Technical Debt Register P1-A4 remains OPEN for the current source/design mismatch.

## Source change represented by this candidate

- Move argument-count and payload validation before token-bucket access.
- Invalid payloads are rejected and struck before the rate limiter is evaluated.
- Invalid requests do not consume valid-call rate tokens.
- Preserve the existing token bucket, rate-limit rejection logging, and existing strike behavior.
- Preserve PlayerRemoving cleanup and the existing kick threshold.

**Important limitation:** this candidate preserves a strike for every rate-limit rejection (including ordinary over-limit calls). It does **not** implement the separate Master Guide §7.3 rule for applying strikes only above 3× the allowed rate. It is therefore a validation-order candidate only and does not resolve Technical Debt P1-A4 or complete the Net policy correction. See [[Net Validation-Order Candidate Review 2026-12-17]].

## Studio verification — 2026-12-17

- Candidate `Net.luau`: PASS compile — 34 functions, 907 optimized instructions (852 O0).
- Regression harness: **11/11 PASS** — 5 functions, 535 optimized instructions (436 O0).
- Actual client/server T2: **PASS** — `valid=1 rate=0 strikes=4`.
- Actual client/server T3a: **PASS** — `valid=0 rate=15 strikes=0`.
- Actual client/server T3b: **PASS** — `valid=0 rate=3 strikes=7`; seven over-limit calls rejected and struck under preserved behavior.
- Full results and cleanup: [[Studio Verification Evidence 2026-12-17]].

PR #43 merged the candidate snapshot and evidence files only. The active `ServerScriptService.Server.Net` was not replaced, and the candidate was not published to either experience. No Main-place edit, live DataStore operation, real purchase, or Robux spend is included.
