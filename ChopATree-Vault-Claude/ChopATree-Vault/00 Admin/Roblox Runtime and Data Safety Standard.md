---
title: Roblox Runtime and Data Safety Standard
tags: [engineering, architecture, luau, networking, persistence, security]
created: 2026-12-25
updated: 2026-12-25
status: active-guidance
authority: Steal a Stump project rules; Master Guide v1.5; current implementation evidence
---

# Roblox Runtime and Data Safety Standard

This document adapts useful Roblox engineering practices into Steal a Stump's architecture. It is not a replacement for the current scripts, system contracts or Master Guide.

## 1. Runtime ownership model

The server is the source of truth for:

- Currency, passive income and purchases.
- Tree health, chopping rewards, stump states and seed conversion.
- Inventory, pet ownership, equipment and progression.
- Plot ownership, planted trees, upgrades and unlocks.
- Purchase receipts, entitlements and saved profiles.

The client is responsible for input, local interface, camera, sound and visual feedback. A client action is a request, never proof that an action happened.

For each feature, document:

1. What the player does.
2. What the client sends, if a remote is needed.
3. What the server validates.
4. What authoritative state changes.
5. What is durably saved.
6. What the client displays after the server confirms the outcome.
7. What happens if a request is repeated, delayed, rejected or interrupted.

## 2. Remote and interaction validation

Treat every client-reachable interaction as an untrusted API: RemoteEvents, RemoteFunctions, ProximityPrompts, ClickDetectors, Touched events, client-owned physics and replicated values.

Apply checks in a consistent order:

1. Cheap per-player rate limit.
2. Argument count, type and structure.
3. Numeric finiteness and bounds. Reject NaN and infinities; require integers for counts, IDs and prices where appropriate.
4. String length and membership in known identifiers.
5. Instance type, ancestry, ownership and distance.
6. Player state and feature eligibility.
7. Server-side calculation of cost, reward, damage and outcome.
8. Atomic state mutation or an explicit per-player lock.
9. Server-built response or replicated state update.

Never accept a client-supplied price, balance, reward amount, rarity result, inventory count, owner ID or damage result as authoritative. Obtain identity from the server-provided Player argument, not a payload field.

Do not yield between a critical eligibility check and mutation unless the transaction is explicitly designed to survive concurrent requests. Rate limiting protects resources; it does not replace validation or transaction safety.

Use reliable events for important actions that must be delivered. Use unreliable transport only for replaceable presentation or streaming data where a dropped update is harmless. Avoid server-to-client RemoteFunction waits that can hang on an unresponsive client. Verify exact remote APIs and limits against current Roblox documentation before implementation.

## 3. State replication and startup

Separate durable or current state from one-time notifications:

- Current state must be recoverable by late joiners and after re-streaming. Use an authoritative snapshot or intentionally replicated state.
- One-time moments such as a confirmed hit effect, notification or transient animation cue can be delivered as events.
- Include sequence/version information where messages can arrive late or out of order.
- Timers must derive from server-authored timestamps or end times, not independent client clocks.
- Do not replicate secrets, admin-only data, private drop information or unreleased content merely for convenience.

Use one clear entry point per execution side, with feature modules initialized in a deterministic order. Keep module top-level code short and non-yielding. Separate registration/configuration from starting work so dependencies exist before systems start.

When subscribing to PlayerAdded, CharacterAdded or another lifecycle event, connect first and then process objects that already exist. Guard against double initialization. Re-check that a Player/Character reference is still current after any yield. Every connection, task, tween or temporary instance needs a clear owner and cleanup path.

## 4. Concurrency and state transitions

Assume two requests can arrive close together, two players can act on the same world object, a player can leave while a request is yielding, and a server can shut down during a save.

For every important transition, define:

- Valid source states.
- Allowed target states.
- Required ownership/permission.
- Whether it may be repeated safely.
- Whether it may yield.
- What happens if the player disconnects.
- What happens if a retry arrives after a partial failure.

Use explicit state machines for multi-step objects instead of several loosely related booleans. For Steal a Stump, preserve the approved stump states and constraints in the active design and system specifications; do not create a second parallel state vocabulary.

## 5. Player-data integrity

- Maintain one authoritative player-profile writer.
- Keep coupled values in one atomic profile mutation when they must change together.
- Distinguish a successful read of a missing profile from a failed read and from a session-lock conflict.
- Never treat a load failure as a new player and never save defaults over existing data after a failed load.
- Use the approved session ownership system; every write must be fenced by the current session.
- Use bounded retries with backoff and jitter for transient service failures. Do not retry permanent validation or permission errors.
- Stagger autosaves; avoid writing the entire profile on every small change.
- Serialise same-player saves so autosave, leave and receipt paths cannot overwrite each other.
- On shutdown, coordinate in-flight leave saves and finish required saves within the platform deadline.
- Keep DataStore test keys and mock data separate from production player data.
- Verify persistence with a fresh/uncached read where appropriate; a cached read can temporarily show an older value.

These are design rules, not a claim that Steal a Stump's current profile implementation has passed all live persistence scenarios. Check current Phase Tracker and test evidence.

## 6. Schema migration and recovery

Every saved profile requires an explicit schema version. Migrations must be:

- Ordered and deterministic.
- Non-yielding.
- Safe to retry or guarded by the schema step.
- Tested against historical profile fixtures, not only a brand-new profile.
- Additive before destructive where a rollout may contain old and new servers.
- Reversible or supported by a documented recovery procedure.

Never edit the meaning of an already released migration step. Add a new step. Refuse to load a profile whose schema is newer than the current code understands; do not overwrite it with an older shape.

Keep stable unique item identifiers. Do not use array position as permanent ownership identity. Preserve receipt history when progress is reset or migrated.

## 7. Purchases, receipts and rewards

A purchase or reward grant must be idempotent: the same unique receipt/reward key cannot grant twice.

- Centralise receipt routing and verify the current supported Roblox receipt APIs before changing the design.
- A successful receipt response must follow confirmed durable recording of the grant and receipt identity.
- On uncertainty, failed profile load, lock conflict or failed save, do not claim that delivery succeeded.
- Keep the grant and its receipt marker in the same authoritative transaction where possible.
- Do not grant from client prompt-finished signals.
- Unknown product IDs must not silently produce an unrelated reward.
- Keep a traceable purchase ledger with product identity, transaction identity, actual paid amount where available, grant and outcome.
- Design products so valid purchases can always be delivered or have an explicit support resolution path.
- Audit every random reward's direct and indirect Robux path. Any required odds disclosure and restricted-account behaviour must be checked against current Roblox policy before release.

The exact live product IDs, grants, policy checks and MarketplaceService behaviour remain subject to implementation inspection and live testing.

## 8. Safe testing and verification

For security, persistence, purchases and inventory:

- Prefer pure functions and dependency injection so logic can be tested with MOCK dependencies.
- Add malformed input, boundary, duplicate, race, out-of-order, disconnect and shutdown cases.
- Run direct handler tests and real remote-path tests when the environment supports them.
- Gate dangerous test harnesses by location, runtime environment and lack of a remote entry point.
- Use only isolated profiles, stores and test markers.
- Never expose production test grants or admin remotes to clients.
- Every discovered defect becomes a regression test.

Report MOCK, STUDIO or LIVE separately. A mock test cannot prove actual DataStore durability, concurrent server contention, receipt delivery, shutdown behaviour or live analytics.

## 9. Static checking: use as a lead, not a verdict

Automated source scanners can identify likely issues such as deprecated scheduler calls, missing visible remote validation, unsafe player-key SetAsync patterns, weak receipt handling, missing shutdown saves, connection leaks and client-owned currency writes.

Regex-based checks are heuristic. They can miss indirect validation, helper-module behaviour and architecture-level defects; they can also flag safe code. A human/agent reviewer must inspect the actual control flow and relevant dependencies. Do not automatically rewrite code to silence a warning.

## 10. Mandatory review questions

Before accepting a system, ask:

- Can a modified client choose the outcome?
- Can a request be repeated to create value twice?
- Can two requests overlap between check and apply?
- Can the player leave during a yield?
- Can a failed load or save overwrite a good profile?
- Can an old server write a profile created by newer code?
- Can a late joiner reconstruct current state?
- Does every subscription/task/instance clean up?
- Are performance costs bounded by player-controlled input?
- What exact evidence proves the requirement?

## Source note

These principles were synthesized from owner-supplied Roblox engineering references, especially the sections on architecture/networking, Luau, DataStore persistence, anti-exploit, economy transactions, debugging, multiplayer lifecycle and QA. Dated API names, quotas and policy claims must be checked against current Roblox documentation before implementation.


## 11. Player communication, moderation and staff authority

If the experience ever uses player chat, reports, staff tools or user-generated content:

- Use Roblox's supported TextChatService and current filtering/moderation pathways. Do not pass raw player chat through custom RemoteEvents or private server logs.
- Do not make gameplay depend on reading, classifying or trusting free-form player chat. Commands should be explicit, narrow, server-validated and auditable.
- Any custom player text shown to another player must follow Roblox's current text filtering and applicable safety rules. Never assume text safe because it came from a client UI.
- A report interface should use bounded categories and server-attached context where practical. Do not request unnecessary sensitive information or keep report data indefinitely.
- Staff capabilities use least privilege, stable user IDs and server-side authorization. Never authorize staff based on a client-supplied rank, username string or hidden client button.
- Log consequential staff actions with actor, target, action, reason code, timestamp and build context. Protect logs from normal clients and define retention/access.
- Provide an escalation path to Roblox platform reporting for safety issues; an in-game report flow is not a replacement for Roblox moderation.
- Review age-related eligibility and platform requirements from current official documentation before granting any staff permission or enabling communication feature.

These are conditional safety requirements. They do not authorize new chat channels, voice features, external communities, staff tools or moderation roles for Steal a Stump.


## 12. Inventory and item identity

Treat inventory ownership as saved data, not as a folder full of visible Roblox instances.

- Store persistent items as plain, versioned profile records. Do not store Instances, Tools, Models, metatables, connections or runtime object references in the profile.
- Give each owned copy a stable UID when copies can have different state. Use the catalogue ID for shared definition (stats, display data, model key, rarity); use UID for that particular owned copy. Stack only genuinely interchangeable consumables with a validated count.
- Keep saved arrays dense. Do not create holes with index = nil; use table.remove or a deliberate swap-remove.
- The server owns the item catalogue and all item stats. The client may display stats but may not send or determine them.
- A Tool or Model is an equipped/world representation created from the persistent record. Its presence in Backpack, Character or Workspace does not by itself prove ownership.
- Every item operation uses the same server-side validation and mutation service: equip, unequip, store, retrieve, split, merge, consume, sell, trade or any future bulk action.
- Any protected-item rule must be centralised, not separately reimplemented by each button. If future design supports locked/favourite/equipped/special items, every bulk operation must respect the same protection rules.
- Inventory mutations validate ownership, UID, catalogue ID, count, destination capacity and current player/session state; duplicate or retried requests must not consume or create an item twice.
- Client inventory views receive only the data that client needs. Do not publish all players' private inventories in public Player attributes, leaderstats or ReplicatedStorage. Choose an owner-only replication channel and verify its current Roblox behaviour.
- Content removal/renaming is a schema migration decision. Do not drop an unknown item or invent a flat refund; use an explicit old-ID mapping or documented compensation based on the prior authoritative value.

This standard applies to Steal a Stump axes, pets, seeds, stored stumps and any future persistent items, while the exact item schema remains defined by the Master Guide and the current backend.


## 13. Multi-resource transactions must be all-or-nothing

When one action changes more than one kind of player data (for example, selling an item for currency, hatching an egg for currency into a pet, converting a stump into a seed, or granting a product containing coins and items):

1. Validate all inputs, ownership, quantities, capacity, current state and numeric bounds.
2. Calculate the complete result without mutating the profile.
3. Decide the exact fallback before applying anything. For example, if an item grant cannot fit, define an approved deterministic alternative; do not improvise a fallback halfway through the grant.
4. Apply all profile mutations synchronously through the authoritative profile service, with no yielding between the final check and state change.
5. Record an idempotency/transaction key in the same durable profile mutation where the platform flow requires one.
6. Only then publish success to the client or acknowledge an external purchase.

Never remove/sell an item and then ignore a failed currency-credit return. Never grant the first item in a bundle, fail on the second, and return a retry decision unless the first grant is itself idempotently recorded. A retry must not duplicate any earlier part of the transaction.

For a sale, use a transaction result that reports the actual amount credited (including cap/overflow handling); consume the item only when the credit policy has been satisfied. For a multi-item reward, pre-validate every item and either commit the full result or use an explicit, deterministic alternative for every item that cannot fit.

These rules complement the one-writer profile architecture. A synchronous Lua function is not automatically an atomic durable transaction: it prevents other Luau tasks from interleaving before a yield, but the profile save and external acknowledgement still need their own failure/retry protocol.
