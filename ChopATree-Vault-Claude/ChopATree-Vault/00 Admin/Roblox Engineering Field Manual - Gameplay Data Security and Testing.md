---
title: Roblox Engineering Field Manual - Gameplay Data Security and Testing
tags: [engineering, roblox, luau, server-authority, security, persistence, gameplay, qa]
created: 2026-12-25
updated: 2026-12-25
status: working-standard
---

# Roblox Engineering Field Manual — Gameplay, Data, Security and Testing

## Purpose and authority

This is an original Steal a Stump engineering reference for ChatGPT, Claude and human contributors. It converts general Roblox engineering methods into project-ready rules. It is not a copy of an external vault and does not override the Nugget Concept Master Guide, Approved Decisions, or the live place.

**Decision hierarchy:** owner approval and latest explicit instruction → Master Guide v1.5 → Approved Decisions → current place/code/runtime evidence → phase and QA records → this standard → external references.

When a source disagrees with live evidence, report the disagreement. Never quietly turn a recommendation into an approved game rule.

## 1. The server owns outcomes

The client is an input and presentation layer. It can ask to swing an axe, purchase an upgrade, pick up a stump, open a shop or equip a pet. It cannot decide the damage, price, reward, ownership, inventory result, save result or whether the action is allowed.

For every client-to-server request:

1. Identify the actual Player from the RemoteEvent/RemoteFunction callback. Never accept a client-supplied player identity as authority.
2. Validate the payload's type, shape, string length, numeric finiteness, integer requirements and allowed values.
3. Validate current server state: character alive, profile loaded, correct plot/biome, distance, line of sight, item ownership, free capacity, cooldown and action state.
4. Apply a per-player and per-action rate limit.
5. Re-check any state that could have changed while the request was waiting.
6. Perform the authoritative state transition on the server.
7. Replicate a minimal result or state snapshot to the client.
8. Record evidence for security-sensitive or economic actions without logging secrets.

Reject malformed or impossible requests safely. Do not punish a player solely because one request failed; lag and legitimate retries can look unusual. Use rate limits, server evidence and graduated enforcement.

### Client trust checklist

Treat all of the following as untrusted:
- Remote arguments, including values that appear to come from the UI.
- LocalScript state, local attributes, local animations and local cooldowns.
- Client-reported position, velocity, target, hit result or line of sight.
- Tool names, UI text, item IDs and client-side prices.
- Replicated content as a place to store secrets.

Keep private configuration, unreleased drops, privileged lists and server-only templates outside replicated containers. Anything sent to a client should be assumed readable and modifiable by that client.

## 2. Remote design and validation

Create remotes through one established networking module or one controlled bootstrap path. Keep a central inventory of each remote's purpose, direction, payload, validator, rate limit and state it may mutate.

Prefer small, explicit payloads such as an item key or target instance over large client-authored tables. The server should rebuild the authoritative action from trusted catalogues and current world state.

For each remote, document:
- Who may call it.
- Exact argument schema and maximum sizes.
- Whether the request is idempotent (safe to repeat).
- Required profile/game state.
- Range, ownership and permission checks.
- Rate limit and expected legitimate frequency.
- Success, rejection and retry behavior.
- What server state changes and what is replicated.

Do not use RemoteFunction calls from server to client for critical control flow. A client that does not answer can leave a server thread waiting. Use server-to-client events for notifications and client requests for server decisions.

## 3. Economy and inventory transactions

Coins, upgrades, pets, eggs, axes, seeds, stumps and equipment are server-owned data. UI and client values are display-only.

A safe economic action follows a transaction pattern:

**Read → validate → plan → commit → publish.**

- Read the player's loaded profile and current game state.
- Validate ownership, affordability, capacity, cooldown, target and limits.
- Calculate the complete intended change without yielding.
- Apply the change in one controlled service.
- Update related counters and idempotency markers consistently.
- Save according to the profile's persistence policy.
- Notify the client after the authoritative result is known.

Do not yield between a final affordability/ownership check and the state mutation. A yield can allow another request to change the same state first. If a workflow must yield, use a reservation/transaction state with explicit recovery rather than assuming the original state is still valid.

### Currency model

Every currency needs:
- Defined faucets (where it enters the economy).
- Defined sinks (where it leaves).
- Progression stage and intended purchasing power.
- Expected earning rate and spending rate.
- Rules for boosts, multipliers and stacking.
- Analytics to compare actual player behavior with the model.

Use time-to-afford and income multiples to compare prices across progression. Avoid setting each price independently without a shared model. Distinguish permanent upgrades, consumables, recurring costs and one-time unlocks.

For Steal a Stump, do not invent or adjust approved prices, multipliers or rewards during implementation. Flag missing economy values for owner decision. Model the effect of an approved value before it reaches production.

### Inventory model

The saved inventory is the source of truth. Roblox Tool instances are an equipped/held representation, not the persistent inventory database.

- Use stable item identifiers and a central item catalogue.
- Unique items need stable unique IDs; stackable items need validated integer counts and maximum stack sizes.
- Validate every add, remove, equip, sell, drop, store and transfer operation.
- Apply shared restrictions to every path, including admin tools and rewards.
- Keep server-only Tools/templates in ServerStorage and clone them only after server validation.
- Rebuild the player's equipped representation from saved state after respawn/rejoin.
- Ensure a repeated request cannot grant or remove an item twice.

For Steal a Stump, stump ownership and state must be managed centrally. A stump should have one authoritative state and one owner/holder at a time. World appearance, carry animation and UI must reflect the server state, never create it.

## 4. Random rewards and rarity

The server performs every reward roll. The displayed odds, actual roll table, rarity mapping and any luck modifier must come from one shared server-approved configuration.

- Use a dedicated Random instance or an injected deterministic random source for tests.
- Define whether luck is additive, multiplicative or tier-based; cap it explicitly.
- Calculate and display the effective odds from the same table used by the server.
- Avoid unbounded multiplier stacking.
- Consider pity/guarantee rules only when approved and fully specified.
- Log enough roll metadata to debug distribution without exposing secrets or personal data.

For Steal a Stump, preserve the approved rarity order: Common, Uncommon, Rare, Legendary, Mythical, Secret. Do not infer egg contents, pet abilities, drop odds, mutation probabilities or pity rules where the Master Guide/Approved Decisions leave them open.

## 5. Persistence and player lifecycle

Player data is critical state. A failed load is not a new player.

### Load states

Represent profile state explicitly, for example:
- Loading
- Loaded
- Failed
- Releasing
- Released

Gameplay services must not grant rewards or accept purchases while the profile is not loaded. A failed load must not silently substitute default data and later overwrite the real saved profile.

### Session ownership

Only one server should be allowed to write a player's active profile at a time. Use a tested profile/session-locking implementation with a lease or session token. The lock must be acquired and checked atomically with the profile update. Every save must prove that the current server still owns the session; if ownership is lost, stop writes and handle the player safely.

Do not build a second independent profile writer. All player-data reads and writes should pass through the approved data layer.

### Saving

A production-grade lifecycle normally includes:
- Load with protected calls and bounded retry/backoff for transient failures.
- Schema reconciliation for additive fields.
- Explicit migrations for renamed, removed or type-changed fields.
- Staggered autosaves.
- Save/release on player departure.
- Parallel, deadline-aware shutdown saves.
- Save-critical transactions such as purchase grants.
- Monitoring for load/save failure and session-lock conflicts.

Do not save after every ordinary click. Respect DataStore budgets. Do not use SetAsync as a casual replacement for a safe UpdateAsync transaction. UpdateAsync transform callbacks must be deterministic, non-yielding and safe to run more than once.

### Schema safety

- Include a schema version.
- Preserve unknown/newer fields rather than overwriting data written by a newer game version.
- Test migrations against copies/fixtures of old schema versions.
- Validate data types and ranges after load.
- Keep backups/recovery procedures documented.
- Never clear live data as a debugging shortcut.

For Steal a Stump, all tests must use isolated test keys or mock data, never production player profiles.

## 6. Purchases and receipt processing

Treat a developer-product receipt as a durable transaction, not a UI event.

- There must be one authoritative ProcessReceipt assignment for the entire experience.
- Do not grant products from a purchase-prompt-finished event.
- Resolve the receipt's product ID against a server-side catalogue.
- Use PurchaseId as the idempotency key.
- Ensure the grant and receipt record are committed together in the player's durable profile.
- Acknowledge only after the grant is safely recorded.
- On uncertainty or save failure, return the retry decision rather than acknowledging a grant that may be lost.
- Handle player-not-in-server and profile-not-loaded cases.
- Keep game-pass ownership checks separate from repeatable developer-product grants.

Never use live purchases or Robux during development tests without explicit owner approval. Never change live product IDs, prices or grants without approval.

## 7. Multiplayer state machines and race conditions

Represent important gameplay objects with explicit states and allowed transitions. Reject transitions that do not exist.

For a carried stump, a conceptual state model is:
- Standing
- Dropped
- Held
- Stored

Each transition should specify its trigger, server validation, owner before/after, world representation, inventory effect, persistence effect and cleanup behavior.

Use a single authoritative service to transition the object. Avoid separate scripts independently setting ownership, visibility and carry welds. A single state change should drive all representations.

Race-condition review questions:
- Can two players claim the same object in the same frame?
- Can a player trigger the same reward twice?
- Can death, teleport, disconnect and server shutdown overlap?
- Can a delayed callback act on an object that has already changed state?
- Can two servers write the same profile?
- Can a purchase callback be delivered more than once?
- Does every temporary connection, task, instance and reservation get cleaned up?

Use stable IDs, state/version checks and idempotency markers where appropriate. Avoid relying on timing alone.

## 8. Physics, hit detection and interaction

The server must validate gameplay interactions using authoritative world state.

- Check distance from the server-observed character position.
- Use raycasts or spatial queries for line of sight and target selection where needed.
- Filter query results deliberately; do not assume the first hit is the intended target.
- Validate character existence, health, state and allowed region.
- Treat client hit claims as suggestions, not proof.
- Understand network ownership: physics simulation may be influenced by the client that owns an assembly. Critical outcomes still require server validation.
- Avoid unanchored assemblies and constraints that create unnecessary replication or physics load.
- Use collision groups and query/collision properties intentionally.

For axe swings, the client may play immediate animation feedback, but the server decides whether the swing is on cooldown, which tree is in range, what damage applies and whether a reward is earned.

## 9. Performance and mobile quality

Performance is part of system design, not a final polish pass.

Measure separately:
- Script time and expensive callbacks.
- Physics and constraint cost.
- Rendering, transparency overdraw, particles and lighting.
- Memory growth and instance count.
- Network traffic and remote frequency.
- Join/load spikes and first-use asset stutter.
- Frame pacing on real target hardware.

Prefer event-driven updates over polling every frame. Bound loops and queues. Disconnect events and destroy temporary objects. Pool short-lived effects only when profiling shows allocation churn is a problem. Do not introduce pooling complexity without evidence.

For map and asset work, inspect hierarchy, mesh/triangle count, material/texture count, scale, pivot, collision, anchoring, streaming behavior and visibility. A successful import is not a performance pass.

Mobile verification must include a real lower-end device. A Studio simulator is useful but cannot reproduce all thermal, memory, GPU and network limits. Record device, graphics settings, player count, test duration, FPS/frame time where available, memory, errors and observed stutter.

For Steal a Stump, keep the six-plot target and mobile-first limits in view. Do not add plot count, heavy effects or persistent world objects without measuring the cost.

## 10. UI, input and accessibility

The UI should communicate authoritative state clearly and remain usable on touch devices.

- Use safe areas and responsive sizing; do not assume a desktop aspect ratio.
- Make touch targets large enough and avoid controls that require hover.
- Provide clear loading, disabled, success, failure and retry states.
- Do not rely on color alone to communicate rarity or status.
- Keep important gameplay information readable at low graphics quality.
- Avoid rebuilding large UI trees on every small state update.
- Virtualize or paginate large lists rather than rendering unbounded item grids.
- Test screen rotation, different aspect ratios, small screens and text scaling where supported.

Client UI may optimistically show an animation, but must reconcile to the server result if the request is rejected.

## 11. Luau structure and maintainability

- Use `--!strict` for new or meaningfully modified modules where practical.
- Give services clear ownership boundaries; avoid two services mutating the same domain.
- Keep configuration separate from logic.
- Use typed data shapes and narrow validation functions.
- Avoid circular ModuleScript dependencies and hidden initialization side effects.
- Require modules in a predictable bootstrap order.
- Avoid global mutable state unless its lifecycle is explicit.
- Use task scheduling APIs deliberately; avoid unbounded spawned tasks and accidental yield points.
- Keep functions small enough to test, but do not split code into meaningless micro-modules.

Do not rewrite working systems solely to match a preferred style. Change code when there is a demonstrated defect, security issue, missing requirement or maintainability problem with a clear benefit.

## 12. Testing and evidence

Every change needs a test plan proportional to risk.

### Test categories

- **MOCK:** isolated logic with fake dependencies. Good for formulas, validators, state transitions and migrations.
- **STUDIO:** real Roblox instances/services in an isolated Studio/test place. Good for remotes, physics, UI, lifecycle and integration.
- **LIVE:** published servers/platform services. Required for real cross-server behavior, platform purchases, production DataStores and actual device/network behavior. Use only with explicit authorization and safe test accounts/data.

A mock pass does not prove real DataStore persistence, cross-server correctness, analytics delivery or actual purchases.

### Minimum test loop

1. State the requirement and expected behavior.
2. Reproduce the current behavior before changing code.
3. Identify the earliest incorrect state, not merely the visible symptom.
4. Isolate the smallest responsible component.
5. Add a regression test for the failure.
6. Implement the smallest safe fix.
7. Run compile/type/static checks available in the environment.
8. Run the relevant MOCK/STUDIO/LIVE test.
9. Inspect fresh Output and runtime behavior.
10. Record evidence, limitations and remaining risks.

Use deterministic clocks and seeded randomness for time-based and RNG tests. Test boundary values, malformed payloads, repeated requests, disconnects, respawns, load failures and simultaneous actions.

### Evidence labels

- PASS: expected result demonstrated with recorded evidence.
- FAIL: test ran and did not meet expected result.
- PARTIAL: only some acceptance criteria demonstrated.
- SKIP: test not performed.
- UNVERIFIED: evidence is insufficient.

Never count SKIP as PASS. Never claim a feature works because code exists or compiles.

## 13. AI agent operating protocol

Before editing:
- Read the relevant Master Guide/decision records.
- Inspect current implementation and recent changes.
- Identify ownership boundaries, dependencies and affected files.
- State assumptions and unresolved decisions.
- Check whether another agent is editing the same system.
- Obtain approval for architecture, destructive, production, spending or publishing actions.

During work:
- Make focused, reversible changes.
- Preserve existing behavior outside the task.
- Do not silently change approved design values.
- Do not fabricate test evidence.
- Do not run untrusted scripts/hooks in a production environment.
- Keep one active writer on the same live place/system at a time.

After work:
- Inspect the diff.
- Run appropriate tests and inspect fresh Output.
- Report exact files changed and commit/PR status.
- Separate implemented, compiled, tested, saved, synced, published and live states.
- Update project documentation from actual evidence only.

## 14. Steal a Stump application map

| Domain | Project-specific engineering focus | Approval / open-decision boundary |
|---|---|---|
| Plots and biomes | Server-owned plot assignment, six-plot cap, player lifecycle, streaming and cleanup | Do not expand plot count without approval and performance evidence |
| Trees and chopping | Server validates axe tier, cadence, distance, target and tree state; growth visual is a replicated representation | Preserve approved damage/growth rules; unresolved values go to owner |
| Stumps | Central state machine, single ownership, theft cap, drop/store/expiry transitions, death/disconnect cleanup | Do not invent transition exceptions |
| Hauling | Server calculates output and validates station/upgrade state; client shows progress | Fixed 1-second carry interval; speed upgrades affect output as approved |
| Economy | One authoritative currency service, transaction-safe purchases, explicit faucets/sinks | No live price, reward or multiplier changes without approval |
| Eggs/pets | Server-side reward rolls, one odds/config source, ownership/equip validation, persistent pet IDs | Egg shop is approved; contents, odds, abilities and other unspecified rules remain open |
| Shops | Server-owned catalogue and affordability checks; UI is presentation | Shop visuals/UI details require approved design |
| Data | One profile writer, schema versioning, session ownership, autosave and shutdown recovery | Isolated test data only |
| Global systems | Leaderboards and cross-server features require budget and privacy review | Definitions and storage decisions remain open where not approved |
| Art/animation/VFX/SFX | Assets integrated with performance budgets; effects never determine game truth | AI may create assets under expanded authority; publishing/destructive replacement still gated |

## 15. External reference verification

External library material may be dated, internally inconsistent or untested. Treat it as a lead, not automatic truth. Verify version-sensitive APIs, limits, platform policy and monetization rules against current official Roblox documentation at the time of implementation. Record the date and source in the task evidence.

A code sample labelled reviewed-but-not-run is not production-ready. Inspect it, type-check it, test it in isolation and adapt it to the current project architecture before use.

## Source trail

This standard was informed by the owner's Dropbox reference library, especially its Roblox gameplay systems, economy/inventory, data persistence, security, performance/testing and mobile optimization topics, plus selected end-to-end worked builds. It is an original project-specific synthesis. Consult the owner-provided source library for deeper background; do not treat this file as a verbatim replacement for that library.
