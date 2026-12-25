# Data, Security and Multiplayer Verification Standard

**Status:** Project-specific engineering standard  
**Scope:** Chop A Tree development and test environments  
**Authority:** Subordinate to the Nugget Concept Master Guide, Approved Decisions and current owner instructions.  
**Source basis:** Reviewed external AI Agent Knowledge references in Data and Persistence, Anti-Exploit and Security, Multiplayer Services, Gameplay Systems, and Performance Testing. API limits and platform-specific facts must be rechecked against current Roblox documentation before implementation.

## 1. Player data lifecycle

A profile is not usable until the server has a confirmed load result. Keep distinct outcomes:
- Ready: loaded and owned by this server.
- New: confirmed no previous profile exists; safe to initialise defaults.
- Locked: another live session owns the profile; do not load defaults or write.
- Failed: load could not be confirmed; do not create or save a replacement profile.

The player must not enter a gameplay state that can overwrite their existing data while the profile is Locked or Failed. Show a clear retry/rejoin state.

## 2. One writer and session ownership

- One server-side profile service owns mutations and persistence for each player.
- Other systems call validated profile/service methods; they do not write the DataStore directly.
- Session locking must prevent two servers from writing the same player's profile concurrently.
- Every release, teleport, disconnect and shutdown path must release ownership safely.
- Do not introduce a second save framework or direct SetAsync path beside the established profile system without an approved architecture change.

## 3. Atomicity and idempotency

An operation is idempotent when repeating the same request cannot grant the same reward twice.

For purchases, rewards and multi-step inventory operations:
- Give every durable operation a stable unique ID.
- Check and record that ID in the same atomic profile update as the grant whenever the design permits.
- Validate all conditions before committing.
- Avoid yielding between final validation and the state mutation when that creates a race window.
- Treat retries as normal; a repeated request must return the prior outcome rather than duplicate the grant.
- Developer product receipts must be handled by one central receipt handler, with the durable grant recorded before returning a granted result.
- Never trust a client purchase callback, claimed amount, item ID, reward, price or ownership state.

## 4. Schema and migration safety

- Use an explicit schema version and deterministic, sequential migration steps.
- Migrations must tolerate missing optional/nested fields and older schema versions.
- Never mutate a shared default table; clone defaults per profile.
- Do not store unsupported Roblox datatypes directly; serialise explicit primitive representations and validate on load.
- Preserve unknown fields unless a migration intentionally handles them.
- Test old-version fixtures, missing fields, malformed values, interrupted migrations and repeat execution.
- Do not delete old data/keys in the same release that first copies data to a new structure.

## 5. Data recovery

- A place rollback does not roll back DataStores, uploaded assets, product configuration or running servers.
- Recovery must identify the affected store/key and the legitimate writes since the incident.
- Do not restore a profile while its player session can immediately overwrite the restoration.
- Do not use production player data for test fixtures.
- Keep a written recovery procedure and record every recovery action.

## 6. Remote and client boundary

Every client request is untrusted, even if sent by the official client UI.

Validate at the server boundary:
- Player identity from the actual remote sender, never a client-supplied UserId.
- Exact argument types and allowed enum/string values.
- Finite numeric values (NaN and infinities rejected), integer/range constraints and payload size/depth.
- Ownership, permissions, distance, line of sight where relevant, cooldown, state and current game phase.
- Rate limits and duplicate request IDs.
- All server state transitions and resulting rewards.

Rebuild any server-to-client broadcast from validated server data. Do not relay raw client payloads to other players. Keep secrets and authoritative templates in server-only containers.

## 7. Economy and inventory invariants

- The server calculates all prices, costs, rewards, multipliers, passive income and item ownership.
- Use one inventory mutation path for add/remove/consume/equip/sell/lock operations.
- Every operation must preserve invariants: no negative balances, no duplicate unique IDs, no item simultaneously held and stored, no reward granted twice.
- Any future trade, gift, limited item or cross-server transfer requires an explicit transaction design and owner approval; these features are not approved merely by this standard.
- OrderedDataStores and MemoryStore are indexes/coordination tools, not the canonical player-profile source of truth.

## 8. Multiplayer state and late join

- Server state is authoritative and is the source for late-join snapshots.
- Every stateful feature needs an explicit join-in-progress path.
- Test both join orders with at least two clients.
- Test player leave/rejoin, teleport, server shutdown and interrupted transitions.
- Use MemoryStore only for short-lived coordination with expiry and recovery behaviour; never treat it as durable profile storage.
- MessagingService is a notification path, not the only mechanism for correctness; receivers need a way to recover missed updates.

## 9. Abuse testing and enforcement

- Fuzz remotes in an isolated Studio test environment with fake/test data only.
- Include wrong types, missing arguments, oversized payloads, NaN, infinities, extreme numbers, duplicate calls, rapid calls, race timing and stale ownership.
- Never expose a test harness to live clients or production DataStores.
- Detection signals can be noisy under lag. Do not punish on one weak signal; shadow/log, measure false positives and require corroboration for enforcement.
- Privileged commands require server-side allowlists/permissions and audit logs. Fail closed if permission checks fail.

## 10. Required acceptance evidence

For each changed system, report:
- MOCK tests: pure logic, boundary values, deterministic time and retry/idempotency.
- STUDIO tests: real Roblox instances/services in an isolated test place; two-client and late-join tests where relevant.
- LIVE tests: only when explicitly approved, and never with destructive or production-data experiments.

Use PASS / FAIL / PARTIAL / SKIP / UNVERIFIED. A passing mock test does not prove DataStore persistence, cross-server messaging, purchases, or live platform behaviour.

## 11. Source and implementation caveat

This standard captures project policy and general engineering principles. It does not copy every external numerical threshold or API claim. Verify current Roblox API documentation before relying on quotas, retention periods, platform limits or policy rules. The current implementation must be inspected before applying any recommendation; do not create duplicate systems simply because a reference describes one.


## 12. Network ownership, physics and streaming

Physics ownership is a security and correctness concern. An unanchored assembly may be simulated by a client. Do not treat a client-owned assembly's Touched event, reported position or velocity as proof that an interaction is legitimate.

For gameplay-critical interactions:
- Validate the server-observed character and target positions.
- Check range, allowed region, current object state and cooldown on the server.
- Use raycasts/spatial queries with explicit filters when line of sight or overlap matters.
- Decide which unanchored assemblies need server ownership; do not change ownership repeatedly without a measured reason.
- Keep decorative or client-owned physics from determining rewards, damage, theft or item ownership.

Instance Streaming is not a security boundary. It changes which Workspace instances are currently present on each client; it does not grant authority to a client or make missing instances safe to trust.

Client code must tolerate streamed-out objects:
- Use tags/attributes or a controlled lookup path rather than assuming every Workspace descendant is present.
- Handle existing, added and removed tagged instances.
- Revalidate object references after yields and deferred callbacks.
- Keep persistent UI state outside streamed map objects.
- Do not disable streaming just to hide client-code nil errors; fix the streaming assumptions and measure memory on target devices.

Replication is not an instantaneous, globally ordered transaction. Do not assume separate property, attribute and remote updates arrive in the exact order a client expects. For each piece of state, choose one primary replication channel and design late-join snapshots. Server state remains canonical.

## 13. Cross-server coordination

MessagingService is best-effort notification, not durable state. Messages may be delayed, duplicated or missed. Use durable profile/DataStore state as the source of truth and a notification only to tell other servers that they should refresh or react.

MemoryStore is temporary coordination with expiration. Every record needs an expiry, bounded retry and recovery path. It must not replace the player profile.

Cross-server features need:
- Message schema/version and payload-size limits.
- Server-side publisher permissions.
- Idempotent consumers.
- Expiry and stale-message handling.
- A way to rebuild correct state after a missed notification.
- Explicit request budgets and backoff.
- Isolated cross-server tests before any LIVE test.

Do not add global events, server browsers, cross-server trading or matchmaking merely because an external reference demonstrates them. These are separate product/architecture decisions.
