# Phase 0 Net validation-order candidate — Studio verification

Date: 2026-12-17
Place: `ChopATree_Phase0_Test`, PlaceId `122381743902063`, UniverseId `10787052135`, published version 50.
Mode: Rustudio Android, isolated Studio Play.
Branch: `phase0/net-rate-strike-candidate-2026-12-17`.
Base main commit: `2c9bee38c65fd8ea1abd05b0a2a6f6688762b7c9`.

## Design basis
The uploaded Nugget Concept / Gameplan Hub v0.3 requires remote sender, argument type and range checks before rate limiting. It does not define a 3× abuse threshold or a separate strike policy. This candidate preserves the existing rate-limit strike behavior and changes only validation order.

## Compilation
- Candidate `Server.Net`: **PASS** — 34 functions, 907 optimized instructions (852 O0).
- `NetValidationOrderTests`: **PASS** — 5 functions, 535 optimized instructions (436 O0).

## Deterministic regression harness
**PASS — 11/11, 0 failed.**
1. Ten-call burst remains 3 accepted / 7 rate-limited.
2. Existing rate-limit strike behavior remains 7 strikes for those seven rejected calls.
3. Malformed payload after token exhaustion is rejected as malformed.
4. Malformed payload adds its validation strike.
5. Valid over-limit request remains rejected.
6. Valid over-limit request keeps existing strike behavior.
7. Invalid payload is rejected before any valid request.
8. Three valid calls still fit the full bucket after one invalid call.
9. Extra argument is rejected.
10. Missing argument is rejected.
11. Both argument-count errors are struck.

## Actual Studio client-to-server transport
- T2: server report `valid=1 rate=0 strikes=4`; four malformed payloads rejected before the handler.
- T3a: server report `valid=0 rate=15 strikes=0`; fifteen valid calls at two-second intervals.
- T3b: server report `valid=0 rate=3 strikes=7`; ten immediate calls, three handled and seven rejected by the existing token-bucket behavior. The seven rate-limit rejections were logged and counted as strikes, as before.
- These are Studio transport tests, not published live-server tests. Studio JobId was blank; no cross-server claim is made.

## Cleanup and restoration
- Stopped Studio Play.
- Restored `ServerScriptService.Server.Net` from the original verified source snapshot.
- Removed temporary `TEMP_NetValidationOrderTests` ModuleScript.
- Reopened published isolated test-place version 50 with discard of temporary Edit DataModel changes.
- Final state: Edit mode, 199 instances, no TEMP test module, `unsaved_changes=false`.
- No Save or Publish action occurred.
- Main experience, production DataStores, receipt processing, purchases and Robux were untouched.

## Verdict
**STUDIO CANDIDATE VERIFICATION: PASS.**
**PRODUCTION ACCEPTANCE / MERGE: NOT YET APPROVED.**
This is a candidate for independent review; Phase 0 overall remains NOT ACCEPTED because analytics Creator Hub delivery and full receipt acceptance remain unverified, alongside the other documented gaps.
