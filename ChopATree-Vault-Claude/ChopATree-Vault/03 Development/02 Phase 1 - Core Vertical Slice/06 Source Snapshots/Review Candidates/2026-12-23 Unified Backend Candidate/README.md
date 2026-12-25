# Unified Backend Candidate (2026-12-23, corrected 2026-12-25)

> Current facts, formulas, test plan and rollback: [[Backend Correction Record]].

One merged copy of the Phase 0 backend, replacing the three separate save-data copies found in the
2026-12-22 backend audit. First installed in the isolated test place as Roblox version 60; the corrections came after.
**Not published to the real game.**

## What changed against the previous test place (v59 snapshot, one folder up)

| Area | Change |
|---|---|
| Boot | `Main` starts the real services (Net, PlotService, Data, Analytics, ReceiptService). The used-up R4 live-test boot is gone. |
| Test-only code | `Phase0BatchBProbe`, the `BatchBTest` config and the observer code paths are removed. |
| Save format | Schema v2 now follows Master Guide v1.4: `ownedAxes`, `speedLevel`, `speedBoost`, `luckBoost`. Old values are kept on migrated profiles. A damaged profile is rejected, never overwritten. |
| Store names | `ChopATree_Dev_Profiles_v2` / `Dev_Player_` / `ChopATree_Dev_ReceiptLedger_v1`. Live servers outside the test place kick instead of loading data. |
| Purchases | Durable receipt ledger (Batch C-D) replaces the history-only handler. In Studio it is always in-memory. All product IDs are still 0. |
| Small fixes | Shutdown-aware profile release; one rate-limit warning per player per window; v1.4 analytics event names. |

## Evidence

| Check | Result |
|---|---|
| 2026-12-24 install: 27 scripts in version 60 matched this folder (length and Adler-32) | PASS at that time |
| Studio Play tests after corrections ([log](Test%20Run%202026-12-25%20Studio.log)) | PASS: 277 passed, 0 failed, 12 skipped |
| Studio smoke test: one player joins, new v2 profile loads, `saveConfirmed` returns true | PASS (in-memory store) |
| Independent read-only review (separate Claude agent, both rounds) | No data-loss or double-grant path found in normal live operation; static reading only |
| Real DataStore persistence, cross-server lock, shutdown save, real receipts, six players | UNVERIFIED (needs live tests, owner approval per batch) |

The first Studio run had 7 failures: fake buyers in the receipt tests had no matching `UserId`.
The service was right to refuse them; the tests were fixed.

## Decisions made during the merge (under the owner's delegated authority)

- v2 was redefined rather than bumped to v3. No real player has a v2 save; the only known one is the Batch B R4 test key in its own test store, which this build does not read.
- `ownedAxes` = every tier up to the old `axeTier` (version 1 sold axes in order).
- `speedLevel` = `ceil(((stationTier - 1) + runMultiplierLevel) / 2)`.
- `luckBoost` and `speedBoost` are stored as `{ tier, remaining }`.

## Before this ever reaches the real game

1. **Rollback locks out migrated players.** A v1 server refuses a v2 profile and kicks. After adoption,
   fix forward; do not republish the old version.
2. `runMultiplierLevel` counts toward `speedLevel`; `sp` is preserved unchanged. Not checked against the published place.
3. Store names and `AllowedLivePlaceIds` are development values and must be changed deliberately.
4. A grant that yields or errors is rolled back (enforced since 2026-12-24).
5. Coin pack amounts and the six-level speed table were decided on paper on 2026-12-25 (see Economy Values) but are not in Config, so coin packs still grant no amount.
