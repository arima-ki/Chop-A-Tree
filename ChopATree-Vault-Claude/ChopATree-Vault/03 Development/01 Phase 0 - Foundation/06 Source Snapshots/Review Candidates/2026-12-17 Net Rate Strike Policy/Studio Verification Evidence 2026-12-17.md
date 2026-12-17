# Phase 0 Net validation-order candidate — Studio verification

Date: 2026-12-17
Place: `ChopATree_Phase0_Test`, PlaceId `122381743902063`, UniverseId `10787052135`, published version 50.
Mode: Rustudio Android, isolated Studio Play.
Branch: `phase0/net-rate-strike-candidate-2026-12-17`.
Base main commit: `2c9bee38c65fd8ea1abd05b0a2a6f6688762b7c9`.

## Design basis
The uploaded Nugget Concept / Gameplan Hub v0.3 requires remote sender, argument type and range checks before rate limiting. It does not define a 3× abuse threshold or a separate strike policy. This candidate preserves the existing rate-limit strike behavior and changes only validation order.

## Compilation
- Candidate `Server.Net`: PASS — 35 functions, 990 optimized instructions.
- Regression harness: PASS — 6 functions, 649 optimized instructions (previous candidate harness; the validation-order-only harness is separately compiled and run below).

## Regression harness
The validation-order-only harness is required to pass before merge. It checks:
1. Ten-call burst remains 3 accepted / 7 rate-limited, with existing 7 strikes.
2. Malformed payload after token exhaustion is rejected as malformed.
3. Valid over-limit request remains rejected with existing strike behavior.
4. Invalid payload does not consume valid-call tokens.
5. Extra and missing arguments are rejected and struck.

## Previous candidate-only results (NOT evidence for this narrowed candidate)
A superseded candidate changed the strike policy and passed 12/12 tests plus T2/T3a/T3b. Those results do not apply to the narrowed validation-order-only candidate and must not be cited as its acceptance evidence.

## Cleanup
After the superseded candidate test, the original verified Net source was restored, temporary harness removed, and published version 50 reopened. Final observed state at that cleanup: Edit mode, 199 instances, no temporary module, `unsaved_changes=false`. The narrowed candidate still requires a fresh Studio run.

No Save/Publish, Main-place change, production DataStore operation, real receipt delivery, purchase, or Robux spend occurred.
