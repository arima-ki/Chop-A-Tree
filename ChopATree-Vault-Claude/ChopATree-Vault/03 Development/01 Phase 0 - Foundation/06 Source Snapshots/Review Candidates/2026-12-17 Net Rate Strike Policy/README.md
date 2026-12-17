# Phase 0 Net validation-order candidate — 2026-12-17

Status: **DRAFT / Studio-verified candidate; not merged**.

Base: `main` at `2c9bee38c65fd8ea1abd05b0a2a6f6688762b7c9`.

## Design authority
The uploaded Nugget Concept / Gameplan Hub v0.3 says every remote must check sender, types and ranges, then rate limit. It does **not** define a 3× rate-abuse threshold or an alternative strike policy. This candidate therefore does not change the existing strike behavior.

## Source change
- Move argument-count and payload validation before token-bucket access.
- Invalid payloads are rejected and struck before the rate limiter is evaluated.
- Invalid requests do not consume valid-call rate tokens.
- Preserve the current token bucket, rate-limit rejection logging, and existing strike behavior.
- Preserve PlayerRemoving cleanup and the existing kick threshold.

## Required / observed tests
- Ten-call burst remains 3 accepted / 7 rate-limited; existing 7 strikes remain unchanged.
- Malformed payload after bucket exhaustion is rejected as malformed first.
- A malformed request does not consume a valid-call token.
- Extra and missing arguments are rejected.
- Actual Studio client/server T2, T3a and T3b are required after candidate installation.

No Main-place edit, publish, live DataStore operation, real purchase, or Robux spend is included.
