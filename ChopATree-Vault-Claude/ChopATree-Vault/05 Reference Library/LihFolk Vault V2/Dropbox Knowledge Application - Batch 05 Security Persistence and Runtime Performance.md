# Chop A Tree — Security, Persistence and Runtime Performance Crosswalk

**Date:** 2026-12-26  
**Type:** Original project-specific engineering crosswalk using LihFolk Vault V2 source references.  
**Authority:** Nugget Concept Master Guide v1.4, approved decisions, current source and fresh Rustudio evidence.  
**Status:** Engineering requirements and test plan; not evidence that every current module passes.

## 1. Objective

The source library provides detailed patterns for server authority, remote abuse prevention, DataStore safety, session ownership and network/runtime cost. This document maps those principles to Chop A Tree's existing foundation and planned gameplay services.

Do not use this document as a reason to replace the current architecture. Inspect the latest code, module callers and runtime first. Preserve the current single-owner boundaries:

- Main/Loader owns the approved startup sequence.
- Net owns remote construction/validation/rate limiting.
- Data owns profile loading/saving and session ownership.
- Analytics owns telemetry wrappers.
- ReceiptService owns the single approved purchase-receipt path.
- Trove/lifecycle cleanup owns per-player connections and tasks.

The exact current file paths and dependencies must be refreshed from Rustudio before implementation.

## 2. Remote boundary: every client entry point is untrusted

RemoteEvents and RemoteFunctions are obvious entry points, but they are not the only ones. Touch events, ProximityPrompt.Triggered, ClickDetector.MouseClick and client-owned physics can also be manipulated or triggered unexpectedly.

For every server entry point:

1. Identify the player from the server callback context; never accept a client-provided user ID as identity.
2. Apply a cheap per-player/action rate limit before expensive lookups, raycasts or profile operations.
3. Validate argument count, type, shape, string length and numeric constraints.
4. Reject NaN, positive/negative infinity, out-of-range values and fractional counts/tiers where only integers are valid.
5. Resolve item, tree, plot and station IDs from server-owned registries.
6. Check ownership, permissions, distance, zone membership, line of sight and current game state.
7. Use a lock/idempotency token for operations that may yield or move valuable state.
8. Apply server-owned state changes.
9. Return the authoritative result only to the relevant client.
10. Track bounded rejection counters without flooding Output or revealing validation details to a suspected exploiter.

A validator should be pure: it must not yield or mutate game state. The actual action handler may use a lock if it must yield, but the lock must be released on every success and failure path.

### Entry point audit map

| Entry point | Required checks |
|---|---|
| RemoteEvent.OnServerEvent | Player identity, rate, argument shape, finite numbers, ownership, range/state |
| RemoteFunction.OnServerInvoke | Same checks plus bounded execution; avoid unnecessary client/server invoke waits |
| ProximityPrompt.Triggered | Player identity, server distance, active prompt, permissions, current state |
| ClickDetector.MouseClick | Player identity, range, rate and state |
| BasePart.Touched | Real server-side overlap/state check; touch callbacks are not proof of a valid transaction |
| Tool.Activated / combat intent | Equipped ownership, cooldown, character state, target and range |
| Character/physics events | Server checks of expected zone, ownership and movement/state; do not trust client-reported position as proof |

Never use a server-to-client InvokeClient flow as a dependency for a critical server operation. A client can fail to respond, return invalid data or leave a server thread waiting. Prefer server-owned state and event-based client notifications.

## 3. Rate limiting and concurrency

A single remote can be rate-limited and still be exploited through another remote that changes the same value. Group locks by the resource being protected, not just by remote name.

Examples of shared resources:

- Inventory-moving actions: equip, delete, sell, convert and transfer.
- Stump lifecycle: pickup, drop, bat-hit drop, delivery and cleanup.
- Economy: purchases, rewards, conversion and passive-income claims.
- Player progression: permanent upgrades, temporary boosts and reward claims.

Use separate rate limits for different actions and budgets. A UI refresh request may have a different allowance from an inventory transfer. Reject floods cheaply and count the reason; do not immediately kick on one malformed request or print unbounded warnings.

No yield should occur between a simple balance/ownership check and its related in-memory transaction. If an operation must yield, acquire a lock before the critical sequence and implement a bounded timeout/recovery strategy.

## 4. Player data and session ownership

### 4.1 Loading states

Data loading must distinguish:

- Loading.
- Ready and session-owned.
- Locked by another active session.
- Failed/unavailable.
- Releasing.
- Released/lost.

A DataStore call failing is not the same as a key being new. Never replace a potentially existing profile with defaults after a failed read. A player should not make purchases, receive rewards or mutate saved inventory until the profile is loaded and owned.

### 4.2 Session leases

The source profile notes explain why a lease is safer than a lock that can only be released by the server that created it:

- A session owner stores a unique token and expiration.
- The owner renews the lease during safe save/autosave operations.
- A crashed server eventually loses its lease.
- A save is fenced by the token so an old server cannot overwrite a newer owner's data.
- Lease verification and profile write must occur in the same UpdateAsync transaction.

The source includes example lease lengths and renewal intervals from one reference project. Those are not automatically correct for Chop A Tree. Keep the current approved ProfileStore/session-locking implementation; do not replace it with a new handwritten lease module without a full architecture review.

### 4.3 UpdateAsync discipline

UpdateAsync transforms can run more than once and cannot yield. Treat the callback as a pure transformation of the supplied old value and fixed captured inputs.

Do not place these side effects inside the transform:

- Firing remotes.
- Granting items/rewards in live memory.
- Incrementing outer-scope counters.
- Logging a success that may be repeated.
- Calling other yielding services.

If the transform returns metadata/user IDs, preserve them according to the current API contract. The source notes warn that returning only the value can clear existing key metadata/user IDs. Recheck the current Roblox API documentation when implementing.

### 4.4 Save/lifecycle safety

- Use one profile writer.
- Do not save on every coin tick or every chop hit.
- Use a bounded autosave schedule and final release path.
- Coordinate autosave, PlayerRemoving and BindToClose so they cannot write inconsistent snapshots.
- Stop saving if session ownership is lost.
- Make save errors visible to the owner/dev log without exposing player data.
- Keep profile validation before serialization.
- Maintain deterministic, idempotent schema migrations.
- Test only with isolated test data and test keys.

PR #76 added recursive serializability validation and rate-preserving legacy hauling migration in the development candidate; its merge does not prove a full Studio rerun or live persistence correctness. Keep the documented pending Studio verification separate from the MOCK result.

## 5. Inventory and economy integrity

The server owns all saved inventory, currency and upgrade state. A runtime Tool or model is a representation of an equipped item, not the saved inventory itself.

- Store stable identities for unique items/specimens that require provenance or per-copy state.
- Use server catalogue definitions for price, rarity and stats.
- Do not accept client-provided item power, price or currency delta.
- Keep ordered arrays dense; use stable string IDs where per-item identity is required.
- Do not replicate every player's full inventory to every other client.
- Send each player their own inventory snapshot/diff through an owner-only channel.
- Never grant Developer Product value through a normal client remote or purchase-prompt-finished UI event.
- Keep the existing single receipt owner and idempotent grant rules.

For any economy action, record the source, destination, amount/item, preconditions, retryability and persistence outcome. A sale, conversion, purchase, reward or delivery must not partially apply if a second request arrives.

## 6. Network and replication budget

### 6.1 Replicate only what changes

- Do not send per-frame state over remotes.
- Throttle high-frequency aim/input streams and only send meaningful changes where the feature requires it.
- Send a compact event/state change rather than a full inventory or full world state.
- Use full snapshots for initial join/resync, then bounded deltas for later changes.
- Use reliable communication for purchases, inventory and other state that must arrive.
- Use unreliable communication only for disposable cosmetic/continuous data where dropping a packet is acceptable.

### 6.2 Replication audience

- Private player inventory and personal UI state should replicate only to that player.
- Nearby effects should not use FireAllClients when only nearby players can see them.
- Use local client rendering for cosmetic effects and local feedback.
- Do not place large asset libraries in ReplicatedStorage simply because a client might need some of them; replicate only join-time essentials and load other content when required by the approved architecture.
- Avoid large/frequently changing attributes on Player or Workspace; they replicate broadly.

The source network note includes specific measured streaming radii and payload thresholds from a reference project. Those values are not Chop A Tree configuration. Profile our actual scene and device before setting any limits.

## 7. Memory and runtime cost

Every player-owned connection, task, temporary model, emitter, sound and UI object must have a cleanup owner.

- Use one Trove/cleanup scope per player/character/system where compatible with current architecture.
- Disconnect event connections on player leave and character replacement.
- Cancel repeating tasks on state changes.
- Pool short-lived effects when repeated creation/destruction becomes measurable.
- Cap active effects and temporary objects.
- Avoid scans of all players/instances every frame when an event can update the needed state.
- Avoid per-frame allocations and repeated descendant searches.
- Profile worst-case menus and effects, not only idle gameplay.
- Remove temporary debug/test remotes from live configurations.

A static source scan can identify likely loops, unprotected calls and leaked connections. It cannot prove a memory or network issue exists. Use Developer Console, MicroProfiler and real device evidence to confirm.

## 8. Chop A Tree system-specific risk map

| System | High-risk failure | Required invariant |
|---|---|---|
| Tree/chop | Duplicate damage or extraction | Server validates cadence, axe ownership and tree state |
| Stump lifecycle | Two carriers or duplicated stump | One identity, one state, one carrier |
| Bat/drop | Invalid target or drop location | Server zone/range/LOS/cooldown validation |
| Lobby delivery | Repeated storage or phantom inventory item | One server-validated transition to Stored |
| Seed conversion | Consumed stump without seed, or duplicate seed | One atomic server transaction |
| Plant/income | Client-chosen placement or passive rate | Server plot ownership and Config-derived income |
| Axe shop | Double charge or client price manipulation | One non-yielding purchase transaction; free re-equip where approved |
| Hauling | Duplicate payout per interval | Server-owned interval and output state |
| Egg/pet | Duplicate hatch or fabricated pet | Approved content table; server-owned roll and inventory change |
| Analytics | Telemetry outage breaks gameplay | Protected best-effort instrumentation |
| Leaderboards | Stale or forged score | Profile-derived server score and controlled write path |

## 9. Test and evidence matrix

| Test | Type | Expected result |
|---|---|---|
| Zero, extra, malformed and wrong-type remote arguments | MOCK/STUDIO | Rejected without server errors or state changes |
| NaN, infinities, huge numbers, fractional tiers and oversized strings | MOCK/STUDIO | Rejected before expensive work |
| Rapid duplicate remote requests | MOCK/STUDIO | Rate-limited/idempotent; no duplicate currency/item |
| Two remotes mutate the same inventory/stump | MOCK/STUDIO | Shared lock prevents interleaving |
| Player leaves during an in-flight action | STUDIO | Clean cancellation/recovery; no orphaned ownership |
| DataStore load transient failure | MOCK/STUDIO isolated key | Profile is not treated as a new player |
| Another session owns the profile | MOCK/STUDIO isolated key | Join is safely locked; old owner cannot overwrite new owner |
| UpdateAsync transform retries | MOCK | No duplicated side effects or counters |
| Autosave and PlayerRemoving overlap | MOCK/STUDIO isolated key | Serialized save/release outcome |
| BindToClose with several players | STUDIO isolated key | Bounded cleanup and accurate save status |
| Repeated inventory updates | STUDIO | Only owner receives private inventory changes |
| Six-player high-activity scene | STUDIO | Network, memory and frame-time evidence recorded |
| Player leaves after creating effects/tasks | STUDIO | Connections/tasks/instances cleaned |
| Remote fuzz run | MOCK/STUDIO private build | No server errors, economy changes or profile corruption |
| Receipt replay/save ambiguity | MOCK | Idempotent grant; receipt is not acknowledged prematurely |

Never run a remote fuzzer against a published production server or real player data. Keep all aggressive invalid-input tests inside a private isolated test build.

## 10. Implementation order

1. Refresh Rustudio's current place identity, scripts and tests.
2. Confirm Net/Data/Analytics/ReceiptService ownership and exact callers.
3. Audit current remotes and event-driven entry points before adding new services.
4. Audit profile loading/session release and migration paths.
5. Add focused MOCK tests for the highest-risk state transitions.
6. Add isolated STUDIO tests for join/leave/respawn/concurrency and six-player load.
7. Use performance/network tools to measure real bottlenecks before optimization.
8. Record findings and evidence in the Phase Tracker/Dev Log.
9. Only then select a small implementation change.

## 11. Source references reviewed

LihFolk Vault V2:

- Server Authority and Validation.
- Remote Abuse Patterns and Rate Limiting in Practice.
- DataStore Fundamentals.
- Session Locking and Profile Libraries.
- Purchase Data and Receipts.
- Memory Budgets and Leaks.
- Network Performance.
- Rendering Performance.

Chop A Tree project sources:

- Nugget Concept Master Guide v1.4.
- Script Registry.
- Phase 1 Core Vertical Slice Implementation Plan.
- PR #76 profile serialization and hauling migration follow-up.
- Current test and Dev Log records.

## 12. Evidence limitations

- This document does not claim the current remotes have all been audited against every checklist item.
- No new gameplay service or persistence architecture was implemented.
- No production DataStore key was accessed.
- No remote fuzzer was run.
- No six-player network or memory benchmark was run.
- No source hook or benchmark was executed as part of this crosswalk.
- Current API details and limits must be rechecked in official Roblox documentation before implementation.
