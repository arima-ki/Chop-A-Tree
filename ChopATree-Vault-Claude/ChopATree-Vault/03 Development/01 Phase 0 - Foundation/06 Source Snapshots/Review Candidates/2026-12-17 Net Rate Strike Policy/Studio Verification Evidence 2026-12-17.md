# Phase 0 Net rate-strike policy candidate — Studio verification

Date: 2026-12-17
Place: `ChopATree_Phase0_Test` — PlaceId `122381743902063`, UniverseId `10787052135`, published version 50.
Mode: Rustudio Android, isolated Studio Play session.
Candidate branch: `phase0/net-rate-strike-candidate-2026-12-17`.
Base main commit: `2c9bee38c65fd8ea1abd05b0a2a6f6688762b7c9`.

## Results

### Luau compilation
- Candidate `Server.Net`: PASS — 35 functions, 990 optimized instructions (942 O0).
- `NetRateStrikePolicyTests`: PASS — 6 functions, 649 optimized instructions (543 O0).

### Deterministic regression harness
**PASS — 12/12, 0 failed.**
1. Ten-call burst: 3 accepted, 7 dropped.
2. Ordinary burst adds zero strikes.
3. Malformed payload after tokens are exhausted is rejected.
4. Malformed payload still adds one strike before rate limiting.
5. Valid over-limit call is dropped without another strike.
6. Exactly 3× allowed attempts adds no strike.
7. First attempt beyond 3× adds one strike.
8. Wrong payload type is rejected.
9. Invalid payload adds one strike.
10. 25th excessive-rate strike invokes the captured kick once.
11. First abuse window records one strike.
12. New 60-second window does not inherit the previous window's strike state.

Test-fixture correction: the first harness draft used an 8-character string validator with the 9-character test string `sustained`. That fixture caused its own payload to fail validation and was corrected to a 12-character limit before the 12/12 run. The initial fixture run is not counted as a product-code failure.

### Real Studio client-to-server transport
- T2: server report `valid=1 rate=0 strikes=4`; four malformed payloads rejected before the handler.
- T3a: server report `valid=0 rate=15 strikes=0`; fifteen valid calls at two-second intervals.
- T3b: server report `valid=0 rate=3 strikes=0`; ten immediate calls, three handled and seven dropped. The seven dropped calls were logged; no rate-limit strikes were added.

These are Studio transport tests, not published live-server tests. Studio JobId was blank; no cross-server claim is made.

## Cleanup and restoration
- Stopped Studio Play.
- Restored `ServerScriptService.Server.Net` from the original verified source snapshot.
- Removed temporary `TEMP_NetRateStrikePolicyTests` ModuleScript.
- Reopened published isolated test-place version 50 with discard of temporary Edit DataModel changes.
- Final state: Edit mode, 199 instances, no TEMP test module, `unsaved_changes=false`.
- No Save or Publish action occurred.
- Main experience, production DataStores, real purchases and Robux were untouched.

## Verdict

**STUDIO CANDIDATE VERIFICATION: PASS.**
**PRODUCTION ACCEPTANCE / MERGE: NOT YET APPROVED.**

The candidate still requires code review against the exact Game Bible policy, updated Tier A client T3b verdict in the branch, review of counter semantics for remotes with differing rates, and merge approval. Phase 0 overall remains NOT ACCEPTED because analytics Creator Hub delivery and actual MarketplaceService receipt delivery remain unverified, alongside the other documented gaps.
