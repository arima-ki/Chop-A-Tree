---
title: Net Validation-Order Candidate Review — 2026-12-17
tags: [development, phase0, net, review, evidence]
created: 2026-12-17
status: PARTIAL — VALIDATION ORDER ONLY; STRIKE POLICY MISMATCH OPEN
---

# Net validation-order candidate review

## Compared artifacts

- Active source: `ServerScriptService.Server.Net` in published isolated test-place version **52**, inspected in Rustudio Edit mode.
- Candidate source: PR #43 archived snapshot at `Review Candidates/2026-12-17 Net Rate Strike Policy/Net.luau`.
- Candidate source SHA: `eb8637bd2eac00f6d0f9ddb67512d1af1b746ced`.
- PR #43 merge commit: `b234e1ccc47350ef39f45ab1f7583bed25aec97d`.

## Observed implementation difference

The active v52 `process` function:
1. Validates that the sender is a Player.
2. Reads/creates the player's token bucket, replenishes it, checks the limit, and consumes a token.
3. Only then checks argument count and invokes argument validators.

The archived candidate:
1. Validates that the sender is a Player.
2. Checks argument count and validates all payloads.
3. Only then reads/creates and consumes the token bucket.

Therefore, in active v52, malformed requests can consume a valid-call token; when the bucket is empty, the request may be rejected as rate-limited before its payload is validated. The candidate changes that ordering. This is a genuine source difference, and its recorded regression tests specifically cover it.

## Design reconciliation

Master Guide v1.1 §7.2 says every remote checks sender, types and ranges, then rate limit.

Master Guide v1.1 §7.3 separately states:
- an over-limit call is dropped and logged;
- a strike is added only when the player exceeds three times the allowed rate inside the window;
- an ordinary lag burst does not add a strike;
- invalid payloads add a strike each;
- kick occurs at the configured strike threshold.

The repository also contains unresolved status signals:
- Master Guide v1.1's Phase 0 work record still describes F2's strike-policy change as scheduled/not implemented.
- Technical Debt Register P1-A4 is OPEN and states that active `Net.process` sends every token-bucket overage through `reject`, which adds a strike.
- The approved Decisions table (D1–D33) does not contain a separate explicit decision entry defining the 3× rate-strike rule; the numeric rule is stated in Master Guide §7.3.

Accordingly, treat §7.3 as the current design requirement to reconcile, while preserving the explicit OPEN status in Technical Debt Register P1-A4 until source and tests implement and verify it.

## Candidate verdict

| Requirement | Result |
|---|---|
| Sender check before payload/rate handling | PASS in active and candidate |
| Payload count/type validation before rate limiting | FAIL in active v52; candidate snapshot implements this order |
| Invalid payloads avoid consuming valid-call tokens | FAIL in active v52; candidate tests this behavior |
| Rate-limit strikes only above 3× allowed rate | NOT IMPLEMENTED by candidate; active source still strikes every rate-limit rejection |
| Ordinary lag burst does not add strikes | NOT IMPLEMENTED by candidate |
| Existing candidate Studio compile/regression evidence | PASS, scoped to the candidate snapshot and recorded Studio environment |
| Candidate deployed to active test place or main experience | NO — candidate remains an archived snapshot |

**Overall: PARTIAL.** PR #43's candidate is a validation-order correction only. Its README originally said the Gameplan did not define a 3× threshold; that statement conflicts with Master Guide v1.1 §7.3 and is corrected by the accompanying README amendment. The candidate must not be treated as a complete resolution of P1-A4 or approved for deployment without a separate reviewed policy implementation and tests.

## Current safety/state

- Isolated test place is published as version **52**, clean rollback state.
- `Server.Main.Disabled=false`; no temporary probe remains.
- Main experience was not modified.
- No DataStore, purchase, receipt, or Robux test was performed in this source comparison.
