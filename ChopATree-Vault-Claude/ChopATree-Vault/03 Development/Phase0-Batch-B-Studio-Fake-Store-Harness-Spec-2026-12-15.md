---
title: Phase 0 Batch B Studio Fake-Store Harness Specification
tags:
  - development
  - phase0
  - testing
  - persistence
created: 2026-12-15
status: IMPLEMENTED AND EXECUTED IN STUDIO — 15/15 PASS; LIVE TESTS NOT RUN
---

# Phase 0 Batch B — Studio fake-store harness specification

## 1. Purpose and boundary

Specify and preserve a deterministic Studio-only harness for exercising the real `Server.Data` lifecycle through its existing `Data._test` seams, without touching live DataStores or enabling Data in the published test-place boot.

Implementation and execution evidence is recorded in [[Phase0-Batch-B-Studio-Fake-Store-Live-Evidence-2026-12-16]]. The final 15-case runner passed 15/15, 0 FAIL against the final typed observer guard; it was kept out of `Main` and then removed. Exact source is archived at [[Phase0-Batch-B-Studio-Fake-Store-Harness-2026-12-16]]. After all temporary scripts and the synthetic observer ID were removed, Studio Save succeeded; final Edit state is version field 42, `unsaved_changes=false`, `Server.Tests` empty. No Publish action occurred.

## 2. Source facts verified

- `Data._test` exposes `setStore`, `getStore`, `load`, `release`, and `storeIsMock`.
- `Data._test.load` calls the real private `loadProfile` function. It uses the injected store, real Trove cleanup, migration logic, profile event connections, and module-owned profile/trove tables.
- `Data.init` creates a store and hooks `Players.PlayerAdded` / `PlayerRemoving`, and also schedules loads for already-present players. The harness must not call `Data.init`; it must inject its fake store and invoke `Data._test.load` directly with controlled test-player objects.
- `Data.migrate` is public and can be tested directly. Current migrations table is empty, so a lower profile version without a registered migration must fail closed.
- `Data.saveConfirmed` waits for `OnAfterSave`, ends false on session loss, handles a thrown predicate as false, and handles a thrown `profile:Save()` as false.
- `Trove.Clean` disconnects registered connections and destroys owned instances.
- ProfileStore's live `GetAsync` uses the native `DataStore:GetAsync` path; this is relevant only to B6 and not used by this Studio harness.

## 3. Harness architecture

A temporary server-only test module under `Server.Tests` may:
1. Require `Server.Data` but never call `Data.init`.
2. Save the current injected store reference using `Data._test.getStore()`.
3. Set a deterministic fake store using `Data._test.setStore(fakeStore)`.
4. Use unique table-backed fake player identities with `UserId`, `Name`, and mutable `Parent` fields. The fake object can provide a `Kick` method that records the reason. This avoids joining/kicking real Studio players and avoids any client remote.
5. Use fake profile objects with `Data`, `AddUserId`, `Reconcile`, `EndSession`, `Save`, and signal-compatible `OnSessionEnd` / `OnAfterSave` events. A small test signal can implement `Connect`, connection `Disconnect`, and `Fire`.
6. Run each case with a fresh fake player and profile; assert observable state via `Data.get(player)`, fake-store call counts, profile method counts, Kick records, and save confirmation results.
7. Release every successfully loaded fake profile in a finally-style cleanup path, restore the previous store reference, and report per-case PASS/FAIL/SKIP.
8. Keep the runner disabled by default and outside `Main`. It must be explicitly invoked only in Studio Edit/Play with `UseLiveStoreInStudio=false`. It must assert Studio and fake-store injection before any test begins.

Do not call `Data.init`, `ProfileStore.New`, real DataStore APIs, or any client-facing RemoteEvent from the harness. The fake store is the only source of profile sessions.

## 4. Required cases

| ID | Scenario | Fake behavior | Required assertion |
|---|---|---|---|
| H0 | Non-owner allowlist rejection | Call the real `Data._test.load` with a fake player identity whose UserId is not on the temporary test-place allowlist | Store `StartSessionAsync` call count remains zero; no profile is exposed; unauthorized player is rejected; no Trove is retained. This validates the early guard independently of the later owner probe. The allowlisted owner ID must be verified from the owner account, never guessed. |
|---|---|---|---|
| H1 | Successful load | Return a valid active fake profile | Data becomes available; AddUserId and Reconcile called once; no Kick. |
| H2 | Nil session | Return nil | No profile exposed; player receives load-failure Kick; Trove entry is cleaned. |
| H3 | Thrown session load | Throw from StartSessionAsync | pcall boundary contains error; no profile exposed; player receives load-failure Kick; no leaked Trove. |
| H4 | Future profile version | Return profile version above Config.Data.ProfileVersion | Migration fails closed; profile EndSession called; no profile exposed; player receives migration-failure Kick. |
| H5 | Missing migration | Return a lower version with no migration registered | Migration fails closed; EndSession called; no profile exposed. |
| H6 | Leave during load | Hold StartSessionAsync; set fake player's Parent away from Players before returning profile | Returned profile is immediately ended; no profile exposed; Trove cleaned; no Kick attempt is required for a departed player. |
| H7 | Session loss | Load successfully, then fire OnSessionEnd | Data.get becomes nil; active player receives session-ended Kick. Then call `Data._test.release` to simulate the PlayerRemoving cleanup path and assert the Trove connection is disconnected. |
| H8 | Explicit release | Load successfully, then call Data._test.release | EndSession called once; Data.get becomes nil; Trove cleaned. |
| H9 | Save confirmation success | Fake Save fires OnAfterSave with matching snapshot | Data.saveConfirmed returns true. |
| H10 | Save predicate mismatch | Fire OnAfterSave with nonmatching snapshot until timeout | Returns false; listeners disconnected. |
| H11 | Save predicate throws | Fire OnAfterSave and throw inside check | Returns false without waiting for timeout; listeners disconnected. |
| H12 | Save throws | Fake Save throws | Returns false; warning path reached; listeners disconnected. |
| H13 | Session ends during save confirmation | Fire OnSessionEnd before matching OnAfterSave | Returns false; listeners disconnected. |
| H14 | Save confirmation timeout | Do not fire OnAfterSave | Returns false at a short deterministic test timeout; listeners disconnected. |

## 5. Determinism and cleanup requirements

- No arbitrary long waits. Use explicit BindableEvents or test signals to control when a fake load returns and when fake save events fire.
- Each case must have a bounded timeout so a broken signal cannot hang the Studio runner.
- The runner must fail if the fake store is not the injected store, if a real store factory is called, or if the environment is not Studio.
- Track fake store StartSessionAsync call count and exact keys. No test should use a real UserId-derived production key.
- The harness must not mutate Config, publish, or change the published Main boot list.
- Restore the previous injected store even after assertion failure. Ensure all fake profiles are ended and all test connections are disconnected.
- Because Data's internal maps are module-local and have no reset API, use unique fake player table identities per case and explicitly release each loaded identity. Do not add a production reset API merely for tests.

## 6. Known limitations / required code review

- The fake player approach relies on the current `loadProfile` implementation only using the `Parent`, `UserId`, `Name`, and `Kick` members of the Player object. Re-audit this before implementation.
- The test signal must match the subset of RBXScriptSignal used by Data: `Connect` returning a connection with `Disconnect`, plus `Fire` for the fake profile.
- A fake `Reconcile` must be intentional: to test migration, it must not silently repair the version field before `Data.migrate` runs.
- This harness does not prove Roblox DataStore availability, throttling, native ProfileStore serialization, cross-server session locking, actual PlayerRemoving scheduling, server shutdown, or live save/rejoin behavior.
- B6 remains a separate live test using ProfileStore `GetAsync` from a second JobId. Do not use `StartSessionAsync` as a contender because its force-load flow can request and later steal the active session.

## 7. Status

**IMPLEMENTED AND EXECUTED — STUDIO MOCK PASS (15/15, 0 FAIL). LIVE BATCH B NOT RUN.**

Execution details and limitations: [[Phase0-Batch-B-Studio-Fake-Store-Live-Evidence-2026-12-16]]. Exact runner source: [[Phase0-Batch-B-Studio-Fake-Store-Harness-2026-12-16]]. The runner remained outside `Main`; it was manually required only in Studio Run. Its fake-store reference was restored at completion. The temporary runner was then removed from Studio, and Explorer confirmed `Server.Tests` is empty. The final cleaned Edit state was saved successfully to Roblox (version field 42, `unsaved_changes=false`); this is not a Publish verification. The Data owner gate and dedicated test namespace remain unactivated by Main. Live Batch B still requires D17's separate explicit approval.
