# Dropbox Knowledge Application — Batch 05: Data, Persistence, Receipts and Leaderboards

**Status:** Original Chop A Tree engineering crosswalk. Source notes remain in the owner's Dropbox; raw copies are removed from this repository by the 2026-12-28 cleanup branch.
**Date:** 2026-12-26.
**Source section:** LihFolk Vault V2 / AI Agent Knowledge / 04 Data and Persistence.
**Game design authority:** Nugget Concept Master Guide v1.4.
**Implementation evidence:** current repository Script Registry, Phase Tracker, merged PR #75 and PR #76, and the isolated source snapshots stored in the repository.
**Scope:** player profiles, session ownership, migrations, purchases/receipts, leaderboards, ephemeral server state, external services and data privacy.

> [!important] Design / candidate / verification boundary
> Master Guide v1.4 defines the intended schema and purchase rules. GitHub also stores isolated Phase 0/Phase 1 candidate source snapshots. A candidate file in the repository is not proof that the corresponding ModuleScript is installed in the current Roblox place, started by Main, saved in Rustudio, cloud-saved or published. Verify the actual target place before integrating any of this.

## 1. Dropbox source coverage

The external Dropbox source section contains 15 notes at `/AI Agent Knowledge/04 Data and Persistence/` in the recorded inventory. Those source files are not stored in this repository after the 2026-12-28 cleanup. Use the [owner's Dropbox source folders](https://www.dropbox.com/scl/fo/2i2s8wk3r6hdmb371pn2n/APDoeh2SPNR3D-6W8lInv4s?rlkey=248leeo603cobtx72pc8uz9id&st=pwysyp9v&dl=0) to retrieve the original notes. This document preserves the Chop A Tree-specific engineering crosswalk, not a copy of those source notes.

**Source notes referenced by this crosswalk:**
- `Trading Systems Without Duplication.md`
- `MemoryStore Service.md`
- `Purchase Data and Receipts.md`
- `Serial-Numbered Limited Items - Atomic Counters.md`
- `Open Cloud APIs.md`
- `Session Locking and Profile Libraries.md`
- `Schema Migrations - Worked Case Studies.md`
- `OrderedDataStores and Leaderboards.md`
- `DataStore Fundamentals.md`
- `Global State and Live Config.md`
- `HttpService and External APIs.md`
- `Player Privacy and Data Deletion.md`

**Other source notes in the same Dropbox section:**
- `Data Loss Prevention and Recovery.md`
- `Data Schema Design and Migrations.md`
- `Saving Correctly - Autosave and BindToClose.md`

The file names above identify the original Dropbox source notes; they are not repository paths. Any historical GitHub mirror/transfer checks from the 2026-12-26 batch are superseded by this cleanup. The original Dropbox files remain untouched.

## 2. Chop A Tree's authoritative profile contract

Master Guide v1.4 §7.2 specifies **ProfileStore, schema version 2**. The profile is the durable player record; runtime state and temporary interactions are not automatically persisted.

| Profile domain | Master Guide v1.4 intent |
|---|---|
| Schema | Version number; migrations run on load. |
| Currency | `coins` and `lastCreditedAt`. |
| Axes | Owned axes and equipped axe. The exact persisted identifiers must be confirmed from the current schema before changing them. |
| Permanent progression | Integrated six-level speed progression and its durable progress. Do not reintroduce the superseded separate station-tier and Run Multiplier tracks. |
| Temporary boosts | `speedBoost` and `luckBoost` state/timing, subject to the exact approved saved shape and implementation contract. |
| Purchases | Purchase history associated with grants. Candidate receipt handling additionally uses a temporary `pendingPurchases` marker; see §6. |
| Inventory | Stump and seed counts by species, plus special specimen records. |
| Plot | Expansion level, planted specimens, totems and pedestals. |
| Index | `treeIndex` discovery state and first-unlocked UTC time; `petIndex` is currently a schema placeholder only. |
| Long-term systems | Goals, season identity/points, seed-machine queue, onboarding progress and statistics. |

**Explicitly not saved:** a currently carried stump, a struck area, or an active training session. These are session/world state, not durable inventory.

### Compatibility rules

The existing documented v1→v2 migration creates missing `treeIndex` and `petIndex` tables without replacing existing Index data. If an old v1 profile has `encyclopedia`, preserve it unchanged. New v2 profiles do not create that legacy field; new discovery writes use `treeIndex`.

The legacy `encyclopedia` record shape is not verified. Do not convert it based on guesses or a newly invented fixture. Obtain a representative, sanitized, non-production fixture first.

`petIndex` does not authorize pet contents, pet ownership, equipment slots or abilities. Those rules remain open for owner-led production. Do not expand the schema from assumptions.

The Master Guide's saved field list is a design contract, not proof that every field exists in the current place's ProfileSchema. Check the actual template and validation before changing it.

## 3. One owner for player data

Use the project's existing `ServerScriptService.Server.Data` boundary as the intended access point. Gameplay services should use its public profile functions rather than opening their own DataStores.

Current candidate source evidence shows this pattern:

- `Data.init()` selects the profile store and connects player lifecycle.
- `Data.get(player)` returns the loaded profile data, or nil if it is not ready.
- `Data.waitFor(player)` waits for a profile to become available while the player remains present.
- `Data.saveConfirmed(player, check, timeoutSeconds)` requests a save and confirms that the saved snapshot contains the expected condition.
- A per-player Trove owns lifecycle cleanup.
- ProfileStore owns its session lifecycle and final close behavior; the Data wrapper avoids racing its final shutdown release.

These interfaces were inspected in the isolated Unified Backend Candidate snapshot. Before implementation, confirm that the active place's module exposes the same interface and that its Main actually starts it.

**Do not create a second profile manager, second session-lock system or independent writer.** The source vault's generic lease example teaches the safety properties; it is not a reason to replace the project's existing ProfileStore integration.

## 4. Load, session and save safety

The non-negotiable outcomes are:

- A profile is usable only after its session is successfully acquired and its data has been validated/migrated.
- A locked, failed, malformed or future-version profile is not a new player.
- A profile that did not load successfully must never be saved as a default profile over existing data.
- A player who leaves during load must not be allowed to finish loading into stale session state.
- A lost session must stop further writes from that server.
- Save/close work must not race two independent releases of the same profile.

The inspected candidate uses ProfileStore's `StartSessionAsync`, a cancel callback tied to player departure, migration before `Reconcile()`, and `Profile:EndSession()` for ordinary departure. Its `PlayerRemoving` path waits one Heartbeat so ProfileStore can establish whether shutdown is underway; ProfileStore performs the final shutdown save/release when `IsClosing` is true.

Treat those details as **candidate implementation evidence**, not proof of the current open place. Avoid changing lifecycle code without reading the actual installed ProfileStore package, Data module, boot order and shutdown behavior.

### Save cadence and passive income

- Do not write a DataStore once per coin tick, swing, tree damage event or UI update.
- Use server timestamps and the approved income formula/cap to determine credit; store the resulting balance and `lastCreditedAt` through the profile owner.
- Keep transient world state out of the persisted profile unless the Master Guide explicitly promotes it to durable state.
- Let the established profile library manage autosave cadence and shutdown. Do not layer an unrelated manual saver over it.
- Consider DataStore budgets before adding any new periodic write. Budget numbers in the source notes are dated October 2026 and some are explicitly disputed; do not hard-code them from this mirror.

## 5. Schema migration policy

Every migration must be deterministic, non-yielding, defensive against historical shapes and safe under retry.

For Chop A Tree:

1. Read and validate the stored version before reconciling defaults. Reconcile must not hide a missing, malformed or future schema version.
2. Apply ordered version steps to a player-owned profile copy. Never edit a migration step after release; add a new step instead.
3. Validate parent tables and field types before indexing nested data.
4. Preserve unknown legacy fields unless an approved migration defines how to transform or retire them.
5. Record an audit reason when value is removed or converted.
6. Refuse a future schema that the running server cannot understand; do not silently overwrite it.
7. Test each migration against sanitized historical fixtures, including missing fields and malformed shapes.
8. Test idempotency: rerunning a failed/partial load must not duplicate grants or repeatedly convert values.

### PR #76 — verified merged correction, still candidate-scoped

GitHub confirms PR #76 is merged at `1820f6918b098a12ea5549f5aae4a28dc8e8206f`. It added recursive profile serializability validation and corrected v1 hauling/speed conversion in the development candidate.

The speed migration now chooses the lowest integrated level whose new SP-per-haul output is at least the old station-rate × earned Run Multiplier output. It preserves existing SP, coins and legacy fields, and keeps the temporary paid speed boost separate from permanent progression.

**Verification limits reported by PR #76:**
- Focused Edit-DataModel MOCK: 17 PASS / 0 FAIL.
- Config, ProfileSchema, DataTests and CoreTests compile checks passed.
- Full Phase 0 Studio Play recorded 278 PASS / 1 FAIL / 12 SKIP. The failure was a stale example expectation; the assertion was corrected and compiled, but the full Play suite was not rerun.
- Final corrected source save/reopen was not confirmed.
- No live DataStore, cross-server session lock, shutdown persistence, real receipt, production place or publication test was performed.

A merge confirms the repository change, not a completed production deployment or a fully accepted runtime test.

## 6. Purchases and receipt idempotency

The design authority requires one receipt dispatcher, server-side grants, and a durable record before a purchase is acknowledged. A client purchase-finished event is UI/analytics information, never proof that an item should be granted.

The source reference highlights why `PurchaseId` must be the idempotency key: Roblox can retry unresolved receipts, and callbacks can overlap across servers. Never use a client-provided ProductId, userId, grant amount or price as the authority for the grant.

### Chop A Tree's candidate receipt protocol

The repository contains an isolated candidate `ReceiptService.luau` with a more developed two-layer protocol:

1. It claims the `PurchaseId` in a dedicated ledger using `UpdateAsync`, a unique claim token and a lease.
2. It validates the receipt and loaded profile, resolves the ProductId through a server-owned product map, and uses a registered synchronous grant callback.
3. The grant and a `pendingPurchases[PurchaseId]` marker are saved together in the player profile through `Data.saveConfirmed()`.
4. The ledger is then marked granted. If ledger completion fails after the profile save, the saved marker lets a later delivery finish the ledger without applying the grant again.
5. Only after durable completion does the handler return `PurchaseGranted`. Unresolved/error paths return `NotProcessedYet`.

This is candidate-specific implementation detail. The temporary `pendingPurchases` marker is not permission to invent a permanent profile field outside the approved schema; confirm its candidate template/migration before integration.

**Critical readiness warning:** the Phase Tracker explicitly records that ReceiptService was present in the isolated Edit DataModel but was **not started by Main** at the time of that evidence. Its MOCK tests do not prove actual `MarketplaceService.ProcessReceipt` platform delivery, real cross-server contention, real ProfileStore integration or production grants. Inspect Main's current startup path before treating receipts as active.

No product IDs, grant catalog, Developer Product rollout, Robux purchase or production grant is authorized by this crosswalk. Keep the live purchase gate closed until the owner-approved product map and the full isolated acceptance plan are satisfied.

## 7. Leaderboards are indexes, not player-data storage

The Master Guide lists four intended global leaderboards:

- Highest speed.
- Most stumps carried.
- Most stumps stolen.
- Highest passive income.

An `OrderedDataStore` can provide a sortable ranking index, but the player's profile and server-calculated state remain the source of truth.

For the four boards:

- Derive scores from server-owned profile/game state, never client submissions.
- Update on a deliberate interval or meaningful change, not on every second/tick.
- Skip writes for profiles that did not load successfully.
- Cache and stagger reads per server; provide a safe fallback if the board is unavailable.
- Treat the public board as recoverable derived data. A correction to the profile should be able to repair the index.
- Keep exact score definitions, update cadence, tie-breaks and reset behavior aligned with the approved leaderboard specification before implementation.

Do not use the leaderboard as the primary saved counter. No global leaderboard writer or board runtime has been proven by this documentation batch.

## 8. MemoryStore, global state and cross-server boundaries

Use MemoryStore for short-lived coordination (for example, ephemeral server presence or a live queue) only where an approved feature needs it. Its contents expire and can be flushed; it is not a durable player profile, inventory, purchase ledger or permanent counter.

MessagingService is also not a durable record. If a future global event or cross-server feature uses messages, pair them with a durable source of truth and a reconciliation path for servers that miss, duplicate or receive delayed messages.

Current Chop A Tree does not need a new MemoryStore/MessagingService architecture merely to support the core extraction loop. Do not add it without a defined cross-server requirement.

## 9. Features in the source notes that are not current Chop A Tree requirements

The Data and Persistence folder also covers systems that are not approved game scope today:

- **Player trading:** stump theft is a gameplay action, not an inventory trade between two profiles. No general player-to-player trading or escrow feature is approved. Do not build one from the source's trade design.
- **Serial-numbered limited items:** no serial-numbered inventory category is approved. Do not add global mint counters or per-serial records unless the design changes.
- **Open Cloud / external HTTP:** no external backend, webhook, public admin API or Open Cloud data-management tool is approved for the current core slice. Do not introduce API keys, secrets or external calls into the place.
- **Dynamic global config:** retain the existing project Config authority. A live-config service and kill switches may be useful for a future live-ops feature, but are not a reason to add a new data writer now.
- **Privacy/deletion workflows:** keep a documented inventory of stores, user-id references and derived indexes so an approved platform deletion request can be handled end to end. Before implementation, verify current Creator Hub / Roblox requirements; a note snapshot is not legal or platform-policy confirmation.

## 10. Required validation matrix

| Test | Expected result | Evidence category |
|---|---|---|
| Fresh profile | New profile created only after a successful read/claim that returns no prior data | MOCK + STUDIO isolated |
| Load failure | Failed/locked profile never saves defaults over old data | MOCK fault injection + STUDIO |
| Session contention | A second server cannot write while another valid session owns the profile | Separate LIVE test; mocks do not prove cross-server |
| Migration | Every supported historical fixture migrates once, preserves required legacy data and rejects future/malformed versions | MOCK + STUDIO |
| Serialization | Nested values are accepted/rejected according to the exact schema rules | MOCK + compiler; boundary tests |
| Leave/shutdown | No lost save, duplicate release or stale callback | STUDIO then isolated LIVE |
| Receipt retry | Duplicate/concurrent delivery of one PurchaseId grants at most once | MOCK first; actual platform and cross-server verification still required |
| Ledger outage | Receipt remains unresolved until the grant is durably recoverable | MOCK fault injection + isolated LIVE |
| Leaderboard | Values match server-derived profile scores and can be rebuilt | MOCK + STUDIO |
| Data deletion | Every store and derived index holding the user id is covered | Process test with synthetic identity; verify current platform requirements |

Report MOCK, STUDIO and LIVE separately. A mock ledger is not Roblox DataStore. A compiled ModuleScript is not a verified save path. An isolated candidate is not the production place.

## 11. Implementation gate and current evidence

Before future code changes:
- Inspect the actual target place, current `Data`, `ProfileSchema`, `ProfileStore`, `ReceiptService`, `Main`, Config and all call sites.
- Confirm the single player-data writer and single ProcessReceipt assignment.
- Confirm current profile version and migration order.
- Confirm receipt startup wiring; the repository evidence says the candidate ReceiptService was not started by Main.
- Run isolated MOCK and STUDIO tests with a test store; never use production player profiles or production DataStore keys for debugging.
- Update Script Registry, Phase Tracker, Dev Log and acceptance evidence with actual results.

This batch does not authorize a profile migration, production DataStore access, a live purchase test, product activation or publishing.

## 12. Source references

All paths are relative to `Dropbox /AI Agent Knowledge/`:

- `04 Data and Persistence/DataStore Fundamentals.md`
- `04 Data and Persistence/Session Locking and Profile Libraries.md`
- `04 Data and Persistence/Saving Correctly - Autosave and BindToClose.md`
- `04 Data and Persistence/Data Schema Design and Migrations.md`
- `04 Data and Persistence/Schema Migrations - Worked Case Studies.md`
- `04 Data and Persistence/Data Loss Prevention and Recovery.md`
- `04 Data and Persistence/Purchase Data and Receipts.md`
- `04 Data and Persistence/Trading Systems Without Duplication.md`
- `04 Data and Persistence/OrderedDataStores and Leaderboards.md`
- `04 Data and Persistence/MemoryStore Service.md`
- `04 Data and Persistence/Serial-Numbered Limited Items - Atomic Counters.md`
- `04 Data and Persistence/Global State and Live Config.md`
- `04 Data and Persistence/Open Cloud APIs.md`
- `04 Data and Persistence/HttpService and External APIs.md`
- `04 Data and Persistence/Player Privacy and Data Deletion.md`

Project references:
- `02 Game/00 Overview/Nugget Concept Master Guide.md` — §§5, 7.2, 7.4, 7.6 and leaderboard design.
- `03 Development/Script Registry.md`
- `03 Development/Phase Tracker.md`
- Merged PR #75 — backend corrections / economy values, paper and candidate evidence.
- Merged PR #76 — profile validation and output-preserving speed migration, candidate evidence.

## 13. Verification limits

This began as a documentation/reference batch on 2026-12-26. Its historical transfer notes described 12 source notes written to matching GitHub paths and five representative text comparisons. The 2026-12-28 cleanup branch removes those raw source copies; the original Dropbox files remain untouched.

No Rustudio place, runtime script, production DataStore, player profile, receipt, purchase, live config, asset or published experience was changed. No Studio tests, live persistence tests, cross-server tests, real ProcessReceipt tests or leaderboard integration tests were run in this batch.
