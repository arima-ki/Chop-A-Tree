# Data, Security and Multiplayer Verification Standard

**Status:** Project-specific engineering standard.  
**Authority:** Subordinate to the Nugget Concept Master Guide, Approved Decisions and current owner instructions.

## Player data lifecycle
A profile is usable only after a confirmed load result:
- Ready: loaded and owned by this server.
- New: confirmed no previous profile exists; safe to initialise defaults.
- Locked: another live session owns the profile; do not load defaults or write.
- Failed: load could not be confirmed; do not create or save a replacement profile.

Do not let a player enter a state that can overwrite existing data while Locked or Failed. Show a clear retry/rejoin state.

## One writer and session ownership
- One server-side profile service owns mutations and persistence for each player.
- Other systems call validated service methods; they do not write the DataStore directly.
- Session locking prevents two servers writing the same player profile concurrently.
- Release ownership safely on shutdown, disconnect, teleport and session handoff.
- Do not add a second save framework or direct SetAsync path beside the established profile system without approval.

## Atomicity and idempotency
An idempotent operation cannot grant the same reward twice when retried.
- Give each durable operation a stable unique ID.
- Record the ID with the grant in the same atomic update where possible.
- Validate before commit; avoid yielding between final validation and mutation when that creates a race.
- Repeated requests return the prior outcome rather than duplicating a grant.
- Use one central developer-product receipt handler; durably record the grant before returning a granted result.
- Never trust client callbacks, claimed amounts, item IDs, prices or ownership.

## Schema and migration safety
- Use an explicit schema version and deterministic sequential migrations.
- Tolerate missing nested fields and older versions.
- Clone defaults per profile; never share a mutable default table.
- Serialise supported primitive representations; validate on load.
- Preserve unknown fields unless a migration intentionally handles them.
- Test old fixtures, malformed values, interrupted migrations and repeat execution.
- Copy old data before deleting old keys, in a later release.

## Data recovery
- A place rollback does not roll back DataStores, uploaded assets, product configuration or running servers.
- Identify affected stores/keys and legitimate writes since the incident.
- Never restore while an active player session can overwrite the restoration.
- Never use production player data as test fixtures.
- Record recovery actions and maintain a written recovery procedure.

## Remote and client boundary
Treat every client request as untrusted. Validate on the server:
- Actual sender identity, not a client-supplied UserId.
- Exact types, allowed values, payload size/depth.
- Finite numeric values; reject NaN, infinities, invalid integer/range values.
- Ownership, permission, distance/line of sight, cooldown, game state and phase.
- Rate limits and duplicate request IDs.
- Every resulting state transition and reward.

Rebuild broadcasts from validated server data; never relay raw client payloads. Keep secrets and authoritative templates server-side.

## Economy and inventory invariants
- Server calculates prices, costs, rewards, multipliers, passive income and ownership.
- Use one inventory mutation path for add/remove/consume/equip/sell/lock.
- Preserve invariants: no negative balance, duplicate unique ID, simultaneous held-and-stored item, or duplicate reward.
- Future trading, gifting, limited items and cross-server transfers require separate transaction design and owner approval.
- OrderedDataStores and MemoryStore are indexes/coordination tools, not the canonical player-profile source.

## Multiplayer and late join
- Server state is authoritative and supplies late-join snapshots.
- Every stateful feature needs an explicit join-in-progress path.
- Test both join orders with at least two clients.
- Test leave/rejoin, teleport, shutdown and interrupted transitions.
- MemoryStore is short-lived coordination with expiry/recovery, not durable profile storage.
- MessagingService is notification, not the sole correctness mechanism; missed updates must be recoverable.

## Abuse testing and enforcement
- Fuzz remotes only in isolated Studio with fake/test data.
- Include wrong/missing types, oversized payloads, NaN/infinity, extreme values, duplicate/rapid calls, races and stale ownership.
- Never expose a test harness to live clients or production DataStores.
- Lag can create false positives; do not punish on one weak signal. Shadow/log, measure and corroborate.
- Privileged commands require server-side permissions and audit logs. Fail closed if permission checks fail.

## Acceptance evidence
Report MOCK, STUDIO and LIVE tests separately. Use PASS / FAIL / PARTIAL / SKIP / UNVERIFIED. A mock pass does not prove DataStore persistence, cross-server messaging, purchases or live platform behaviour.

This standard records project policy and general engineering principles. Verify current Roblox docs for quotas, retention, platform limits and APIs. Inspect the current implementation before applying advice; do not create duplicate systems.
