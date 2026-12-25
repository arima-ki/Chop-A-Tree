---
title: Backend Correction Record
tags: [backend, migration, testing, release]
created: 2026-12-26
status: candidate; not published, not live-tested
---

# Backend Correction Record (2026-12-24 to 2026-12-26)

Ready for isolated LIVE testing: **yes, after the steps in section 7**. Ready for production: **no**.

## 1. What was wrong and what was fixed

| # | Found | Fix |
|---|---|---|
| 1 | Rate list had `PlaceTotem`; v1.4 totems are bought where found | Replaced with `BuyTotem` (1 per second, network anti-spam only). No buy handler: hidden locations and the handler design are not built |
| 2 | Old `stationTier` accepted 1-7; version 1 only had 1-5 | Old ranges now come from `Data.Legacy` (station 1-5, run multiplier 0-8) |
| 3 | Speed conversion ignored the run multiplier | New formula, section 2 |
| 4 | Axe ownership rule unverified | A v1 axe tier N owns axes 1 to N (the design of that time sold them in order) |
| 5 | Version 2 saves were barely checked | Every field checked; all original v2 fields required; bad data refused and never overwritten |
| 6 | "Grant everything or nothing" was only a written rule | A failed or yielding grant is rolled back |
| 7 | Departed players stayed in Net's tables | Calls from departed senders are dropped |
| 8 | A failed boot could leave a half-working server | Boot now fails closed |
| 9 | Studio runs could probe real DataStores | Probe skipped by code |

## 2. Migration formulas

Runs once when a version 1 save is loaded. It reads old data, builds the new fields, validates the whole result, then writes. A failure leaves the save exactly as it was. Loading again changes nothing.

`speedLevel = ceil(((stationTier − 1) + runMultiplierLevel) × 6 / 12)`

| Old station, run multiplier | New level |
|---|---:|
| 1, 0 (bought nothing) | 0 |
| 2, 0 | 1 |
| 3, 0 | 1 |
| 5, 0 | 2 |
| 3, 4 | 3 |
| 1, 8 | 4 |
| 5, 8 (everything) | 6 |

- All 45 old combinations are tested.
- `axeTier` 4 becomes owned axes 1, 2, 3, 4. Coins and speed points (`sp`) are unchanged. Old fields stay in the save.
- Version 1 had no way to buy speed upgrades, so real players should all convert to 0. **Unverified against live data.**
- A better rule may be needed once the six-level output table is adopted: see [[Economy Implementation Handoff]].

## 3. Data safety and compatibility

- A version 1 save missing `coins`, `axeTier`, `stationTier`, `runMultiplierLevel` or `sp` is refused (the player is removed; the save is untouched). **Check the published game's template has all five before adoption.**
- An old server cannot read a version 2 save. It removes the player.
- ProfileStore itself replaces a save whose top-level record is malformed (it warns). Recovery is through DataStore version history.
- Saves stay small: validation takes 0.05 ms on an empty save and 4 ms with 5,000 items (434 KB, about a tenth of the 4 MB limit). Measured on the phone in Studio. No optimisation was needed. An item limit is advisable in Phase 1.

## 4. Tests

Roblox Studio, 2026-12-25: **277 PASS, 0 FAIL, 12 SKIP** (208 MOCK, 69 STUDIO; skips are LIVE-ONLY). Log: `Test Run 2026-12-25 Studio.log`. The two red lines in the log are deliberate failure fixtures. A Studio smoke test with a real player loaded a valid new v2 save (temporary storage).

**UNVERIFIED:** real persistence, two servers on one save, saving at shutdown, analytics delivery, real receipts, real remote traffic, six players, phone frame rate. A departed sender in Net cannot be faked in Studio and was checked by reading only.

An independent Claude reviewer found no way to lose a save or grant twice in normal play.

## 5. Changed files (against `main`)

`Config`, `Data`, `Loader`, `Main`, `Net`, `ProfileSchema` (new), `ReceiptService`, tests `CoreTests`, `DataTests`, `Fakes`, `NetTests`, `ReceiptLedgerTests`, `ReceiptTests`, this record, the README and two test logs.

## 6. Rollback and recovery

Before adoption: keep a copy of the published place file and its version number (44 at the last check).

After adoption, **fix forward**: publishing the old game again removes every migrated player. If one player's save is damaged, restore that key from DataStore version history to the last version before the problem. Purchases made after that point would be lost from the save, so check the receipt ledger first. **This restore has not been tried**; try it in test L2.

## 7. Isolated LIVE test plan

Test place only: `ChopATree_Phase0_Test`, PlaceId 122381743902063. Development store names only. **Each batch needs the owner's yes.** Never the production place or keys.

Before L1: confirm the test place matches this folder, save to Roblox, turn the test runner off, publish the test place, and build a small temporary server-only probe that prints profile version, coins and save result (not built yet).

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
| Its unsaved Studio edits | Not found in Studio; the same checks were written and tested here |
| Unexplained client error `Data.init failed` | Cause found: the stray plugin `ChopATree_Phase1_LocalDev...rbxm` runs a whole old copy of the game, including on the client. Not game code. Delete the plugin file |
