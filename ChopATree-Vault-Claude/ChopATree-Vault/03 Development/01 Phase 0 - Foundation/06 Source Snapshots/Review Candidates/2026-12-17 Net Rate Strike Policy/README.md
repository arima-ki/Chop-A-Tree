# Phase 0 Net validation-order candidate — 2026-12-17

Status: **DRAFT / Studio-verified candidate; not merged**.

Base: `main` at `2c9bee38c65fd8ea1abd05b0a2a6f6688762b7c9`.

## Design authority
The uploaded Nugget Concept / Gameplan Hub v0.3 says every remote must check sender, types and ranges, then rate limit. It does not define a 3× abuse threshold or an alternative strike policy. This candidate does not change the existing strike behavior.

## Source change
- Move argument-count and payload validation before token-bucket access.
- Invalid payloads are rejected and struck before the rate limiter is evaluated.
- Invalid requests do not consume valid-call rate tokens.
- Preserve the current token bucket, rate-limit rejection logging, and existing strike behavior.
- Preserve PlayerRemoving cleanup and the existing kick threshold.

## Studio verification — 2026-12-17
- Candidate `Net.luau`: PASS compile — 34 functions, 907 optimized instructions (852 O0).
- Regression harness: **11/11 PASS** — 5 functions, 535 optimized instructions (436 O0).
- Actual client/server T2: **PASS** — `valid=1 rate=0 strikes=4`.
- Actual client/server T3a: **PASS** — `valid=0 rate=15 strikes=0`.
- Actual client/server T3b: **PASS** — `valid=0 rate=3 strikes=7`; seven over-limit calls rejected, existing strike behavior preserved.
- Full results and cleanup: [[Studio Verification Evidence 2026-12-17]].

No Main-place edit, publish, live DataStore operation, real purchase, or Robux spend is included. Keep this PR draft for review; do not merge until independently reviewed.
