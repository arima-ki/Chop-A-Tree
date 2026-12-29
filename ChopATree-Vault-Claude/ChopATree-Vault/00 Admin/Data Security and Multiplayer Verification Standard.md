# Data, Security and Multiplayer Verification Standard

**Status:** Project-specific engineering standard  
**Scope:** Steal a Stump development and test environments  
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


## 14. Leaderboards are projections, not player-data authority

For the approved global boards (highest speed, most stumps carried, most stumps stolen, highest passive income):
- The loaded player profile remains the canonical source for the player's value.
- OrderedDataStore is a ranking index/projection, not the only copy of the score.
- Update only after a confirmed profile mutation, only for loaded profiles, and only when the indexed value changed.
- Do not write on every tiny increment if a bounded/staggered update can preserve acceptable freshness.
- Cache top-page reads per server and stagger refreshes; provide a clear unavailable/stale state if reads fail.
- Define score semantics, reset period, tie-breaking, eligibility and large-number representation before implementation.
- Never let a leaderboard read grant currency, items, ownership or authority.
- Build a repair/rebuild path from canonical profile data for corrupted or manipulated entries.

The current design has four leaderboard categories, but their exact score definitions and reset/tie-break rules remain open. This standard does not decide those product rules.

## 15. Global configuration and live state

Separate developer-authored tuning from game-written shared state:
- Developer-controlled flags and tuning should have safe code defaults, validation, explicit refresh behavior and kill switches.
- Game-written global counters/events require atomic updates or a suitable shared-state design; do not use a plain overwrite where concurrent servers can lose updates.
- MessagingService is a notification channel, not the durable record.
- MemoryStore is temporary and expires; use it only where loss/expiry is acceptable.
- Version or epoch global state so old servers can detect incompatible configuration.
- Avoid tight polling loops across all servers.

Do not add live economy knobs or global events to production without explicit owner approval.

## 16. Privacy and data deletion readiness

Any persistent record keyed by a player identifier should be included in a data inventory. This can include:
- Player profiles and settings.
- Ordered leaderboard keys.
- Purchase/reward ledgers.
- Any future gift, trade, report or support records.
- External analytics/services if later introduced.

Maintain a map of stores, key patterns, scopes/prefixes, data purpose and retention/deletion mechanism. Any deletion workflow must be authenticated, auditable, tested with a dummy account and coordinated with active session ownership so the profile is not immediately rewritten.

Do not collect player information that the game does not need. Keep secrets outside place scripts and client-visible assets. This is an engineering readiness rule, not a claim that a specific legal regime or webhook is already configured.

## 17. Trading and cross-profile transactions are not approved features

The external reference contains a detailed two-profile trade design. Its general lessons are useful: server-owned offers, stable item UIDs, versioned offers, shared inventory locks, idempotent operation IDs, explicit transaction states and recovery journals.

However, player trading, gifting, auctions and cross-server transfers are not currently approved Steal a Stump features. Do not implement them or add UI for them without an explicit product decision. If approved later, design the transaction protocol before writing code; a single DataStore cannot atomically commit two different player keys.


## 14. Duplication and rollback invariants

Every inventory mutation must preserve a unique-item invariant:
- Each unique item has a stable server-generated UID.
- A UID may exist in exactly one authoritative inventory/location at a time.
- A client never chooses or reuses the UID for a grant.
- Transfers remove from the source and add to the destination as one server-controlled transaction, or use a recoverable transaction state if multiple durable writes are unavoidable.
- Retries return the prior result rather than re-granting.
- A failed rollback must not mint value. If the player has already spent proceeds, do not restore the sold item while retaining the proceeds.

For Steal a Stump, this applies to axes, pets, seeds, stumps, inventory entries and any future unique collectibles. It does not approve player trading or gifting.

Required negative-path tests include:
- Two requests for the same item at nearly the same time.
- A request retried after a timeout where the first result is unknown.
- Disconnect/rejoin during a transfer or reward.
- A purchase followed by a refund/undo path.
- A failed save after an in-memory mutation.
- A stale client request after the item has changed owner/state.

## 15. Honeypots and detection evidence

A honeypot remote is an endpoint that a legitimate client has no reason to invoke. Its use is optional and should be considered only after the legitimate remote surface is clearly documented.

- Do not treat a honeypot signal as proof of a specific exploit or identity.
- Correlate with server-side evidence and distinguish exploit probing from bugs, stale clients and accidental calls.
- Log enough context to investigate, but do not collect unnecessary personal data.
- Keep enforcement proportional and reversible; do not automatically issue severe punishment from one signal.
- Prefer narrow, purpose-specific remotes with explicit schemas and per-action rate limits.

Do not add fake remotes merely to increase the number of detection signals. The legitimate remote contract and validation are the primary security controls.

## 16. DataStore budget and global counter discipline

- Measure request budgets before/after representative save cycles and during concurrent load tests.
- Stagger background writes with jitter and bounded backoff; do not let every server write on the same fixed second.
- OrderedDataStores are for sorted projections/leaderboards, not canonical player profiles.
- A per-key atomic increment does not automatically enforce a global cap, reserve a unique serial number with metadata, or make a multi-key transaction atomic.
- If a global counter or leaderboard is added, define sharding, aggregation cadence, stale-data behavior, budget use and rebuild/reconciliation before implementation.
- Never infer current quotas or backup retention from a dated external reference; verify official documentation.

## 17. Session recovery and player identity

- A profile reset/recovery operation must account for active sessions that can write the old in-memory profile back.
- Confirm the exact UserId, environment, store and key; never use display names as durable identity.
- For an approved recovery, prevent active writers, verify lock release, preserve a pre-change backup and record the action.
- Runtime cooldown/temporary state should be keyed by Player or UserId and cleaned up when the player leaves.
- Identity-verification flags are not a substitute for gameplay validation or moderation evidence.



## 18. Remote transport and replication contracts

- Create remotes from one server-owned registry/bootstrap path; document direction, payload schema, frequency and owner for each.
- Treat every incoming payload as unknown. Apply rate limit first, then shape/type, finite/range/length, ownership/state/distance checks, then mutate.
- Do not use RemoteFunction:InvokeClient for critical server workflows. A client may never answer; use an event/reply protocol with timeout only when a response is genuinely needed.
- UnreliableRemoteEvent is only for replaceable, loss-tolerant presentation updates. Spawns, despawns, inventory changes, rewards and other state transitions require reliable/canonical state.
- Every state value has one primary replication channel. Avoid sending the same state through attributes, remotes and value objects independently.
- Attributes can make persistent state available to late joiners, but the server writes them; clients never set an attribute expecting the server to accept it.
- Late joiners need a full current snapshot or a reliable state source, not only events that happened before they joined.

## 19. Streaming and per-player relevance

- Keep Workspace streaming enabled unless an approved technical reason demonstrates otherwise.
- Use atomic streaming for models that must arrive as a complete gameplay unit; persistent streaming is reserved for small, essential objects.
- Client code must handle instances that have not streamed in, stream out, or are replaced after a yield.
- Do not put every map/biome asset in ReplicatedStorage merely for convenient lookup; client memory and join cost matter.
- If replicated entity counts grow, measure bandwidth and memory before building custom interest management.
- For custom per-player relevance, use enter/leave hysteresis, reliable lifecycle messages and a fresh snapshot on entry; recompute after teleport/respawn.
- Never rely on an unreliable despawn to remove canonical state.

## 20. Prediction and reconciliation boundary

- The client may predict immediate presentation (swing animation, sound, local hit spark) to hide latency.
- The server remains authoritative for hit confirmation, damage, cooldown, currency, inventory and progression.
- Give predicted requests sequence IDs where reconciliation is needed; acknowledge the last processed request and reconcile displayed values against server state.
- Rejected predictions must roll back cleanly and be measured; do not hide repeated server rejection.
- Never predict a purchase grant or irreversible inventory change as if it were confirmed.
- Avoid importing a combat prediction architecture into unrelated chopping/carrying systems without a demonstrated latency problem.

## 21. Framework and ECS adoption gate

- Prefer the existing project structure and small modules unless a measured problem justifies a framework.
- Do not introduce Knit, Matter, ECS, custom replication or Parallel Luau merely because a reference build uses it.
- Any new dependency needs maintenance, licence, API, security, integration and mobile-cost review.
- ECS is limited to a subsystem whose entity/behavior complexity justifies it; profile and document explicit system order and replication ownership.
- No architecture migration is approved by this standard alone.


## 18. Remote contract and validation pipeline

Every remote must have a written contract: caller, purpose, direction, payload schema, rate budget, authoritative owner, expected response and failure behavior.

Server handler order:
1. Per-player rate limit before expensive parsing/lookups.
2. Shallow payload type/shape check.
3. Bounds: finite numbers, integer rules, string length/UTF-8, table depth/size and allowed IDs.
4. Permission and ownership from server profile/state.
5. Context: alive, correct plot/biome, distance, cooldown and current action state.
6. Re-entrancy/busy guard if any yield or multi-step mutation is possible.
7. Plan and apply the mutation; respond with authoritative result.

The Player supplied by OnServerEvent is the caller identity. Never accept UserId, price, balance, item stats, reward, damage, cooldown completion or ownership from the payload.

Use IDs rather than client-supplied Instances. An Instance argument must be checked for class, ancestry/location, ownership, distance and current state. Type annotations do not replace these runtime checks.

## 19. Transport selection

- RemoteEvent: reliable action requests and important state changes.
- UnreliableRemoteEvent: replaceable high-frequency presentation/state samples only; include sequence numbers and ignore stale samples.
- RemoteFunction InvokeServer: only for bounded request/response flows where yielding UI is acceptable and the server response is safe to expose.
- Never use InvokeClient for critical server decisions; a client can error, disconnect or never return.
- Persistent state should usually be represented by server-written replicated properties/attributes so late joiners receive current state. Use remotes for events, requests and per-player messages.
- A table crossing a remote is a copy; metatables/functions/Instance identity do not survive. Avoid mixed arrays/dictionaries and nil holes.

## 20. Concurrency and idempotency

Remote handlers may overlap. Validation followed by a yield and then mutation is vulnerable to races.

- Compute a complete mutation plan, validate it, then apply it in one non-yielding section whenever possible.
- If a workflow must yield, use a per-player/per-resource lock with timeout, cleanup and recovery.
- Use server-generated stable IDs for unique inventory items.
- Use idempotency tokens for client retries; repeated tokens return the same result and never grant twice.
- Treat purchase receipts and reward claims as durable idempotent operations, not just in-memory flags.
- Make cross-system locks explicit: an item locked for one operation cannot be sold, equipped, fused or consumed by another.

## 21. Physics ownership and interaction trust

Network ownership is physics simulation delegation, not gameplay authority. Client-owned characters and assemblies can report implausible positions/velocities and trigger touch events. Therefore:
- Never grant a reward solely from Touched, ClickDetector, ProximityPrompt or client-reported contact.
- Validate server-observed distance, zone, line of sight where relevant, ownership, current state and rate.
- Use server ownership for gameplay-critical unanchored assemblies only where necessary; avoid repeated ownership flips and restore automatic ownership when appropriate.
- A bounding-box spatial query is broad-phase evidence, not proof of a valid hit.

## 22. Streaming and late-join correctness

- Keep Workspace streaming enabled for large worlds unless measured evidence proves a different configuration is required.
- Use Atomic for models that must arrive as a coherent interactable unit; Persistent only for a small, justified set of essentials.
- Client code must handle Workspace objects streaming in/out; do not cache assumptions that every map object is always present.
- Late joiners need a complete state snapshot or server-replicated state, not only one-off events sent before they arrived.
- Client tags/attributes and local presentation state must tolerate repeated stream cycles.

## 23. Cross-server messages are notifications, not a database

MessagingService messages can be delayed, duplicated, dropped or arrive out of order. Store canonical state in an appropriate persistent service; publish compact notifications with IDs/version/timestamp. Consumers must be idempotent and able to rebuild state after missed messages. Do not make a global economy or leaderboard depend on a single ephemeral message.


## 24. Player profile load/save state machine

A player profile has explicit states such as Loading, Ready, Locked, Failed and Leaving. Gameplay systems that mutate value operate only when the profile is Ready.

- A successful read returning nil means a confirmed new profile. A failed read, malformed record, future schema or lock conflict is not a new profile.
- A failed/locked load must never fall through to a default profile that can be saved over existing data.
- A profile is loaded and written through one authoritative profile service. No side system may independently SetAsync/UpdateAsync the same player key.
- Use session leases plus a per-session fencing token in the same UpdateAsync transform as the data. Every save verifies that the token is still owned by this server.
- If ownership is lost or uncertain, stop all writes and block purchases/rewards until the profile is safely ready again.
- Serialize saves per player; make autosave, PlayerRemoving and BindToClose cooperate rather than race.
- Shutdown saves should be concurrent across different players but serialized per profile, idempotent, and bounded by a deadline.

## 25. Purchase receipt durability

- There is exactly one ProcessReceipt callback for the entire experience; it dispatches every approved Developer Product ID.
- ProcessReceipt is the only grant authority for Developer Products. Prompt-finished events and client remotes are not purchase proof.
- PurchaseId and the resulting grant are recorded together in the same durable profile mutation before returning PurchaseGranted.
- Duplicate receipt delivery returns the recorded outcome and never grants twice.
- If profile ownership or persistence is uncertain, return the platform's retry outcome; do not acknowledge a grant that was not durably recorded.
- Design approved products so valid purchases can always be delivered (for example, overflow handling) and maintain a support path for stuck receipts.
- Game passes, subscriptions and Developer Products are separate ownership/receipt models.

## 26. Schema versioning and migration safety

- Every profile has an integer schema version; migrations run in a fixed order and advance the version only after successful completion.
- Each migration is deterministic, non-yielding, idempotent and total over every historical shape that may exist.
- Missing nested fields, malformed arrays, old abandoned features and partial historical records are expected inputs; migrations must safely handle them.
- A newer-than-supported schema is refused, not silently downgraded.
- Never destroy old data before the new representation is copied and verified. Destructive cleanup occurs in a later release after backup/verification.
- Any removed, merged or converted value leaves a bounded audit record. Paid value must not shrink silently.
- Test fixtures from every known schema era; verify migration idempotence and rollback compatibility.

## 27. Data loss prevention and recovery

- Development tests use a separate experience/store or isolated keys, and every secondary store (leaderboards, receipts, counters) obeys the same isolation boundary.
- Never use real player profiles as test fixtures. Never clear a profile to debug a load/save problem.
- Backups/snapshots are confirmed before bulk migrations or repair. Recovery is rehearsed on copies before any live key is changed.
- A restore must stop active writers first; an online session can overwrite an offline repair on its next save.
- Recovery records the exact environment, store, key, reason, operator and verification result. Never infer identity from a display name.
- DataStore version history, snapshots and OrderedDataStores have different recovery semantics; rebuild sorted projections from canonical profiles rather than treating them as authoritative backups.

## 28. Leaderboards and ephemeral cross-server state

- Player profile values are canonical; OrderedDataStores are rebuildable sorted projections.
- Write only on meaningful changes and a budgeted cadence; stagger reads/writes across servers and keep the last known-good display during outages.
- Define score meaning, tie-breaks, privacy, correction/rebuild procedure and handling for very large values before implementation.
- MemoryStore is temporary and TTL-bound; it is suitable for coordination, queues and short-lived rankings, never permanent player value.
- MessagingService is best-effort notification, not a database. Messages may be lost, duplicated, delayed or reordered; consumers must be idempotent and recover from missed events.

## 29. Privacy and data deletion readiness

Maintain an inventory of every store/key pattern that can contain UserIds or player-linked data, including old schema versions, ordered boards, limited-item records, logs and external systems. Deletion must cover all applicable locations and be testable with a dummy account. Collect the minimum data required and protect any external deletion trigger with authentication and audit logging.

## 30. Global configuration and external service controls

- Separate static defaults, owner-approved live configuration and mutable global state. Validate all loaded config values against a schema and safe bounds.
- Risky systems need a reversible kill switch and an explicit refresh policy. Messaging notifications alone cannot guarantee every server received a change.
- External HTTP/API credentials are server-only secrets with least privilege and rotation; never embed keys/webhook URLs in client-visible code or public assets.
- Batch external requests, handle 429/retry-after and transient failures, and keep external outages from blocking core gameplay.
- Open Cloud actions that affect live data or configuration require explicit owner approval and a verified backup/recovery path.


## 31. Threat model and fair enforcement

Maintain a feature-level threat model that lists assets, trust boundaries, authoritative owner, attacker-controlled inputs, impact, detection evidence and recovery path. Include remotes, prompts, touch events, client-owned physics, profile loading/saving, receipts, admin tools, HTTP integrations and third-party assets.

- Prioritize by impact, reach, exploitability and stealth, not by how visible a bug is.
- Treat every client-visible script and replicated value as inspectable by the client. Secrets, unreleased server-only data and privileged lists stay server-side.
- Use multiple independent evidence categories for enforcement. Lag, streaming, server teleports, physics edge cases and legitimate rapid input can resemble abuse.
- New detection rules begin in observation/shadow mode; measure false positives before enforcement.
- One heuristic or one noisy event is not proof. Prefer rejecting an invalid action and protecting game state over immediate punishment.
- Enforcement is proportionate, reversible, auditable and reviewable; record evidence and case identifiers while minimizing personal data.

## 32. Remote fuzzing and negative-path tests

Fuzzing is restricted to isolated MOCK/STUDIO environments and test profiles. Never expose a fuzz harness to live players or production data.

- Cover wrong types, missing/extra fields, NaN/infinity, out-of-range numbers, oversized/deep tables, unknown IDs, stale state, duplicate tokens and rapid repeated requests.
- Assert invariants after each test: no negative currency, no duplicate UID, no ownership mismatch, no unauthorized reward, no invalid state transition.
- Run multi-client race scenarios and inject persistence delay/failure in mock dependencies.
- Verify saved data read back after the scenario, not only in-memory state.
- Keep a written list of every client-triggerable entry point, including prompts, touch and other engine callbacks.

## 33. Privileged commands and account safety

- Admin permissions are resolved server-side and fail closed when role/group lookup fails.
- Use per-command capabilities, not one broad client-side admin flag.
- Destructive/economy commands require confirmation, target validation and an immutable audit record.
- Do not insert unreviewed toolbox admin systems or scripts with unknown dependencies.
- Secure the owner account and connected developer tools with strong multi-factor authentication and least-privilege access; separate day-to-day testing from ownership/funds privileges where platform structure permits.
