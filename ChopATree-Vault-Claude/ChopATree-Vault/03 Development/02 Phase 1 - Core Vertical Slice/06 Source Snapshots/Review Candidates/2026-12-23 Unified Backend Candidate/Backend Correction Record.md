---
title: Backend Correction Record
tags: [backend, migration, testing, release]
created: 2026-12-26
status: candidate; not published, not live-tested
---

# Backend Correction Record (2026-12-24 to 2026-12-26)

Ready for isolated LIVE testing: **not yet**. The updated candidate has passed focused Edit-MOCK checks and compilation, but the full Studio Play harness and a confirmed saved test-place state are still outstanding. Ready for production: **no**.

## 1. What was wrong and what was fixed

| # | Found | Fix |
|---|---|---|
| 1 | Rate list had `PlaceTotem`; v1.4 totems are bought where found | Replaced with `BuyTotem` (1 per second, network anti-spam only). No buy handler: hidden locations and the handler design are not built |
| 2 | Old `stationTier` accepted 1-7; version 1 only had 1-5 | Old ranges now come from `Data.Legacy` (station 1-5, run multiplier 0-8) |
| 3 | Speed conversion treated old upgrade counts as equivalent although station rate and earned multiplier multiplied together | Rate-preserving migration chooses the lowest integrated level whose SP-per-haul output is at least the old output; section 2 |
| 4 | Axe ownership rule unverified | A v1 axe tier N owns axes 1 to N (the v1 design sold them in order) |
| 5 | Nested fields in open v2 records could contain values ProfileStore cannot safely persist | Recursive serializability validation checks the complete profile before field-specific validation; section 3 |
| 6 | "Grant everything or nothing" was only a written rule | A failed or yielding grant is rolled back |
| 7 | Departed players stayed in Net's tables | Calls from departed senders are dropped |
| 8 | A failed boot could leave a half-working server | Boot now fails closed |
| 9 | Studio runs could probe real DataStores | Probe skipped by code |

## 2. Migration formulas

Runs once when a version 1 save is loaded. It reads old data, builds the new fields, validates the whole result, then writes. A failure leaves the save exactly as it was. Loading again changes nothing.

`oldOutput = StationSPPerHaul[stationTier] × RunMultiplierByLevel[runMultiplierLevel + 1]`

`new speedLevel = lowest level L where Hauling.Levels[L + 1].spPerHaul >= oldOutput`

The six-level output table is the SET table in [[Economy Values]] and is present in the isolated test candidate's Config.Hauling. The new level is selected by output, not by counting old purchases. For every legacy profile, the migration preserves or increases permanent SP earned per completed one-second haul, without granting a higher level than necessary.

| Old station, earned multiplier | Old SP / haul | New level | New SP / haul |
|---|---:|---:|---:|
| 1, 0 (Wooden ×1) | 1 | 0 | 1 |
| 1, 1 (Wooden ×1.25) | 1.25 | 1 | 2 |
| 2, 0 (Iron ×1) | 2.5 | 2 | 5 |
| 1, 8 (Wooden ×6) | 6 | 3 | 12 |
| 5, 8 (Celestial ×6) | 240 | 6 | 240 |

- All 45 legacy combinations (5 station tiers × 9 earned multiplier levels) were exercised by the focused Edit-MOCK test. Every result selected the lowest matching new output and the mapping was monotonic across both legacy tracks.
- `axeTier` 4 becomes owned axes 1, 2, 3, 4. Coins and speed points (`sp`) are unchanged. Legacy fields stay in the save.
- The temporary paid `speedBoost` is not converted into a permanent `speedLevel`; it remains a separate timed profile field.
- An isolated LIVE-data inventory is still required before any production adoption. No production profile was read.

## 3. Data safety and compatibility

- A version 1 save missing `coins`, `axeTier`, `stationTier`, `runMultiplierLevel` or `sp` is refused (the player is removed; the save is untouched). **Check the published game's template has all five before adoption.**
- An old server cannot read a version 2 save. It removes the player.
- ProfileStore expects serializable data. ProfileSchema.validate now recursively rejects unsupported nested values (Instances, userdata, functions/threads), non-finite numbers, invalid UTF-8 strings/keys, unsupported key types, mixed array/dictionary tables, sparse or invalid numeric indices, metatables, cyclic references, and nesting deeper than 100 levels. It explicitly accepts Roblox buffer values. The depth value is a project safety bound, not a claim about a DataStore platform limit.
- Field-specific validation still runs after the serializability pass. Unknown future fields are allowed only when their nested values are serializable (including supported buffer values); they are not silently discarded.
- Focused Edit-MOCK tests demonstrated acceptance of normal nested dictionaries/arrays and rejection of the listed malformed cases. A full profile-size measurement and a 4 MB boundary test remain outstanding; do not claim a profile-size guard exists.

## 4. Tests

**Claude-reported historical run (2026-12-25):** 277 PASS, 0 FAIL, 12 SKIP (208 MOCK, 69 STUDIO; 12 LIVE-ONLY). ChatGPT did not fully reproduce that report.

**ChatGPT focused independent verification (2026-12-26):** four changed Luau modules compiled successfully (Config, ProfileSchema, DataTests, CoreTests); DataTests also compiled after correcting its legacy expectation. A separate Edit-DataModel MOCK harness executed the current Config and a fresh ProfileSchema module: **17 PASS, 0 FAIL**, covering the seven hauling rows, deep freezing, all 45 legacy migrations, monotonic/rate-preserving mapping, normal nested values, acceptance of nested buffers, and rejection of 11 malformed serialization cases. This is focused MOCK evidence, not a complete Phase 0 suite.

The full Studio Play Phase 0 harness did run in the isolated test place after the source updates. Result: **278 PASS, 1 FAIL, 12 SKIP**. The only failure was the old DataTests fixture `v1 progress carries over...`, which still expected the retired count-based migration to produce level 3. For that fixture (stationTier 4, Run Multiplier level 2), the legacy output is 15 × 1.5 = 22.5 SP/haul, so the lowest preserving current level is level 4 (30 SP/haul). The fixture expectation and description were corrected to level 4 in Rustudio and synchronized to this branch. **The full Studio Play harness has not yet been rerun after that test correction.**

Rustudio disconnected/backgrounded during the subsequent backup step. The latest readable session before disconnection was Edit mode, place version 67, `unsaved_changes=true`; a local copy had already been created before the stale assertion was fixed, so it does not contain the final DataTests correction. Confirmed cloud save/re-open of the current final state remains UNVERIFIED.

**UNVERIFIED:** rerun of full Studio Play after the test correction, confirmed saved-state re-open, real persistence, two servers on one save, shutdown saves, analytics delivery, real receipts, real remote traffic, six players and phone frame rate. No live profile or purchase test was performed.

## 5. Changed files (against `main`)

`Config`, `Data`, `Loader`, `Main`, `Net`, `ProfileSchema`, `ReceiptService`, tests `CoreTests`, `DataTests`, `Fakes`, `NetTests`, `ReceiptLedgerTests`, `ReceiptTests`, this record, the README and test logs. This follow-up branch updates the candidate snapshot for Config, ProfileSchema, CoreTests and DataTests to match the current inspected Rustudio source.

## 6. Rollback and recovery

Before adoption: keep a copy of the published place file and its version number (44 at the last check).

After adoption, **fix forward**: publishing the old game again removes every migrated player. If one player's save is damaged, restore that key from DataStore version history to the last version before the problem. Purchases made after that point would be lost from the save, so check the receipt ledger first. **This restore has not been tried**; try it in test L2.

## 7. Isolated LIVE test plan

Test place only: `ChopATree_Phase0_Test`, PlaceId 122381743902063. Development store names only. **Each batch needs the owner's yes.** Never the production place or keys.

Before L1: sync the four changed candidate source files, confirm the test place exactly matches this folder, verify the candidate has been saved and re-opened, keep the test runner disabled for any save/publish step, and run the full Studio Play harness with UseLiveStoreInStudio=false and the mock-store guards passing. A separate owner-approved test-place publication and a server-only profile probe are still required before LIVE batches. This branch does not authorize production adoption.

| Batch | Test | Pass means | Needs |
|---|---|---|---|
| L1 | Join, leave, rejoin a new save | Same values in a different server | One account |
| L2 | Seed a fake v1 record on a test-only key, join, then restore the old version | Correct conversion; restore works | One account |
| L3 | Shut down the server while joined, rejoin | Save present, no stuck lock | One account |
| L4 | Open the same save from two servers | Second waits or is refused; no overwrite | Second account |
| L5 | Analytics events | Appear in Creator Hub (can take a day) | One account |
| L6 | Real test purchase, then forced retry | Granted exactly once | A test product and Robux: separate approval |
| L7 | Six players | No errors, acceptable phone frame rate | Six players |

After each batch: delete only the exact test keys, confirm they are gone, remove the probe.

Stop on any wrong place, unexpected save, unconfirmed save or unexplained kick.

## 8. Production sequence (later, owner-controlled)

1. All batches pass and the owner approves.
2. Read the published game's real v1 template; confirm the five fields in section 3.
3. In a reviewed change: production `StoreName`, `KeyPrefix`, allowed PlaceId and ledger name; remove `Phase0Tests` and the `Tests` folder.
4. Back up the place. Publish at a quiet time and restart **all** servers so no old server runs beside new ones.
5. Watch errors and kicks for an hour. If migration refusals appear, stop and fix forward.

## 9. Where ChatGPT's request was not followed

| Request | What was done instead, and why |
|---|---|
| Implement the `BuyTotem` handler | Contract only. Prices were open then, and locations still are |
| Economy note: leave open values for the owner | The owner's later delegation replaced that; values are decided on paper only |
| Earlier unsaved Studio edits | The 2026-12-26 session recovered the isolated test place at version 66; four focused candidate edits were applied in Rustudio, compiled and exercised through Edit-MOCK. The current session still reports unsaved changes, so cloud persistence is not claimed. |
| Client errors from the local development plugin | The exact stale `ChopATree_Phase1_LocalDev...rbxm` plugin was confirmed to be a separate old place bundle. It was unloaded from the current Rustudio session; it auto-loads again after restart. Its file has not been deleted. |
