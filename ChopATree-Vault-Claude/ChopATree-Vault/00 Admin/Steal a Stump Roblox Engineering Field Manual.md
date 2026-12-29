---
title: Steal a Stump Roblox Engineering Field Manual
tags: [roblox, luau, engineering, architecture, security, persistence, economy, performance, qa, production]
created: 2026-12-25
updated: 2026-12-25
status: active-reference
---

# Steal a Stump Roblox Engineering Field Manual

## Purpose and authority

This is an original, project-specific engineering reference for ChatGPT, Claude and human contributors. It distils transferable engineering principles from the owner's external reference library and adapts them to Steal a Stump. It is not a replacement for the Nugget Concept Master Guide, approved decisions, current place evidence or current Roblox documentation.

Apply this authority order:

1. Latest explicit owner instruction and approval.
2. Nugget Concept Master Guide v1.5.
3. Approved Decisions.
4. Current Roblox place, scripts and runtime evidence.
5. Phase Tracker, Dev Log and test evidence.
6. This manual and other engineering standards.
7. External reference material.

A design statement is not proof of implementation. A script existing is not proof it compiles. Compilation is not proof of runtime correctness. A mock test is not proof of live service behavior.

## 1. The Roblox execution model

### Server and client responsibilities

The server is the authority for:
- Player profile data and saved progression.
- Currency, prices, purchases and rewards.
- Axe ownership, chop validity, tree health and growth state.
- Stump creation, ownership, carrying, dropping, stealing and storage.
- Hauling output, passive income and mutation/rarity results.
- Plot assignment and any shared-world state.

The client is responsible for:
- Input collection and sending requests.
- Camera, UI, animation, sound, particles and immediate visual feedback.
- Rendering server-confirmed state.
- Local-only cosmetic effects that cannot create rewards or alter authoritative state.

A client request is an untrusted proposal. The server must independently decide whether it is valid. Never accept a client-supplied coin amount, item count, rarity, mutation, damage total, ownership claim, cooldown completion, target identity or reward.

### Replication boundary

Anything replicated to a client should be treated as visible and inspectable by that player. Keep secrets, server-only catalogues, privileged permissions, unreleased reward tables and authoritative modules in server-only containers. ReplicatedStorage is shared code/data, not a vault.

Client-side checks improve responsiveness and user experience, but they are not security controls. A modified client can change local code, send malformed requests, automate input and manipulate locally controlled physics. Validate every client-to-server path, including prompts, touch events and remote calls.

### Ownership and physics

Network ownership affects who simulates an unanchored assembly. It is therefore a trust and correctness decision, not just a performance toggle. Gameplay-critical physics must not rely on an untrusted client report. For carried stumps, dropped stumps and moving assemblies, define:
- Which machine owns the authoritative state.
- Which assembly is physically simulated by which peer.
- Whether the object can collide, touch or be queried.
- How state is restored on drop, death, disconnect, teleport or failed setup.
- How server validation corrects impossible movement or ownership changes.

## 2. Luau structure and runtime safety

### Module boundaries

Use clear separation:
- Configuration and catalogues: definitions, constants and tuning data.
- Domain services: authoritative rules and state transitions.
- Persistence layer: the only owner of player profile reads/writes.
- Remote layer: remote creation, routing, validation and rate limits.
- Client controllers: input, UI and presentation.
- Shared types: data contracts that are safe to replicate.

Avoid multiple scripts owning the same system or writing the same profile fields. A single, documented owner makes bugs easier to trace.

### Types and defensive programming

Use `--!strict` where practical. Define explicit types for profile data, remote payloads, state machines and service interfaces. Validate at boundaries even when types exist: remote payloads are runtime values and may not match the expected type.

Check:
- Exact Lua type and allowed Instance class.
- String length and allowed identifier/catalogue membership.
- Numeric values are finite (reject NaN and positive/negative infinity).
- Integer/range constraints and upper bounds.
- Player identity, ownership and plot/biome relationship.
- Distance, line of sight and current gameplay state.
- Cooldown, action frequency and duplicate request identity.

Do not use unbounded loops, uncontrolled task spawning or expensive work every frame. Disconnect events and clear player-keyed tables when players leave.

### Yielding and transaction boundaries

A yield can allow another event to run before the current operation finishes. Do not yield between checking an economic invariant and committing the corresponding mutation. Avoid `task.wait`, data-store calls, marketplace calls, or other yielding work inside a critical inventory/economy mutation.

Use a transaction shape:
1. Read the current server-owned state.
2. Validate every precondition.
3. Build a complete change plan.
4. Apply all related in-memory changes without yielding.
5. Record an idempotency key when the action can be retried.
6. Persist at the appropriate durable boundary.
7. Send the client a result based on the committed state.

If the action cannot be committed safely, do not partially apply it. For multi-profile transfers, use a durable escrow/ledger design rather than arbitrary sequential edits.

## 3. Remote and interaction security

Every remote must have a documented contract:
- Caller: which client is allowed to request it.
- Payload: exact fields and types.
- Limits: string/table size, numeric range and valid identifiers.
- State requirements: loaded profile, alive character, correct plot/biome, available item, etc.
- Distance/visibility checks where relevant.
- Rate limit and duplicate-request policy.
- Server response and failure behavior.

Use per-player rate limits appropriate to the action. A token bucket can allow a short burst while limiting sustained spam. Clean up limiter state on PlayerRemoving.

Do not trust a ProximityPrompt's or Touched event's client-facing appearance as proof of validity. The server checks distance, current object, plot/biome, ownership, cooldown and state. Deduplicate repeated triggers.

For high-value actions, use server-generated action identifiers or one-time tokens so replayed requests cannot apply the same mutation twice.

### Steal a Stump examples

- Axe swing: client requests a swing; server checks equipped axe, cooldown, range, target tree, tree state and plot/biome rules; server computes damage and updates authoritative tree state; client receives the result and plays feedback.
- Stump pickup: server verifies the stump exists, is available, is within range, is not already held/stored and that the player can carry it; then transitions it to Held and replicates the new state.
- Steal: server verifies theft eligibility, current holder, biome rules, theft cap and cooldown; then performs one atomic holder transfer.
- Haul: client may request an interaction; server checks the held stump, station, plot and upgrade state; server calculates output using approved progression rules.
- Shop purchase: client sends a catalogue key; server resolves the price and item from trusted configuration, checks balance and ownership, then commits the purchase.

## 4. Player data and persistence

### One profile writer

Only one persistence module should access player profile keys. Gameplay services use a narrow API such as Get, WaitForProfile, Mutate/Transaction and SaveNow. Do not allow unrelated scripts to call DataStoreService directly for player profiles.

### Load outcomes must be distinct

Never treat every failed load as a new player. The loader must distinguish:
- Ready: profile loaded and session ownership acquired.
- Locked: another server currently owns the session.
- Failed: service call or validation failed.
- Corrupt: stored data failed schema validation.
- Newer schema: data was written by a newer build and must not be overwritten by an older build.

Only a confirmed new key receives a new default profile. If load fails or data is corrupt, fail safely and do not save defaults over existing progress.

### Session ownership

A session lease prevents two servers from simultaneously mutating one player's profile. Acquire/renew/release ownership atomically with the profile update. Use a per-session fencing token so an old server cannot continue writing after losing ownership. Once a session is marked lost, stop all writes and reward mutations.

### Saving policy

Use staggered autosaves, save on leave, save during shutdown with a deadline, and durable saves for important purchases/receipts. Do not save every click or every currency tick. Retry transient failures with bounded exponential backoff and jitter; stop on permanent failures. Do not let optional telemetry or non-critical stores block shutdown.

The autosave interval must be shorter than the session lease. Shutdown must wait for in-flight leave saves and avoid serially waiting on every player when the server is closing.

### Schema changes and recovery

- Version the profile schema.
- Reconcile newly added fields without overwriting player-owned maps.
- Use explicit migrations for renames, type changes and semantic changes.
- Test migrations against copied fixtures representing old versions.
- Reject newer schemas rather than loading and saving them with an older build.
- Measure serialized profile size and keep bounded histories.
- Snapshot/backup before high-risk release changes.
- Never use live player profiles as test fixtures.

## 5. Economy, inventory and progression

### The profile is the source of truth

Coins, owned axes, inventory, pets, branches, stumps stored in inventory, upgrades, unlocks, pity counters and receipt history belong in the server-owned profile. Tool instances are representations of equipped items, not the inventory database.

Every item should have a stable catalogue key. Unique items need stable unique IDs; stackable items need validated integer counts. Define maximum capacity and explicit behavior when full.

### Economy model

List every currency source (faucet) and spending path (sink). Model the relationship between:
- Player income by progression stage.
- Upgrade price and expected benefit.
- Time required to afford the next upgrade.
- Passive versus active income.
- Multipliers and their stacking order.
- Inflation and late-game currency accumulation.

Use one authoritative formula for each multiplier and progression curve. Avoid balancing prices one at a time without considering the whole income model. Simulate progression over time before applying major economy changes.

For Steal a Stump, preserve the approved Master Guide values and formulas. Any economy rebalance is a separate owner-approved change, not an automatic consequence of reading an external reference.

### Atomic inventory and currency actions

For a purchase:
1. Resolve the item and price from server configuration.
2. Confirm the profile is loaded and session-owned.
3. Validate the item is purchasable and not already owned where relevant.
4. Confirm sufficient balance and capacity.
5. Build the complete transaction.
6. Debit and grant in one non-yielding mutation.
7. Return a server-confirmed result.

Do not trust UI price text, client-calculated totals or client-owned inventory. Bulk actions must respect the same protection rules as single-item actions (equipped, locked, favourite, trade-busy, reserved).

### Receipts and paid products

Exactly one server-owned `MarketplaceService.ProcessReceipt` handler should cover all developer products. Do not grant products from a purchase-finished UI event. Use Roblox's receipt callback as the authority.

A receipt is idempotent: the same PurchaseId must never grant twice. Record the PurchaseId and the associated grant durably together. Return PurchaseGranted only after a confirmed durable save. If the profile cannot be loaded, the grant cannot be safely committed, or the save result is uncertain, return NotProcessedYet. Do not silently acknowledge an uncertain transaction.

Game-pass ownership is a different model: query ownership and derive benefits from server-known ownership. Do not confuse permanent pass entitlements with repeatable product receipts.

## 6. Randomness, rarity and rewards

All reward rolls happen on the server using a controlled random source. The client may animate a reveal but never determines the result.

Keep one authoritative drop table for both actual rolls and displayed odds. Define:
- Base weights and normalization.
- How each luck source modifies weights.
- Whether luck is additive or multiplicative.
- A hard cap or explicit stacking rule.
- Pity/guarantee counters and when they reset.
- Duplicate handling and fallback rewards.
- The exact event that commits a reward to inventory.

Run deterministic boundary tests and large offline simulations for probability distributions. A simulation checks statistical behavior; it does not replace server validation or persistence tests.

For Steal a Stump, use the approved rarity order and approved species/mutation rules. Any paid random reward must be reviewed against current Roblox policy and disclosure requirements before release.

## 7. Gameplay state machines and cleanup

Represent complex objects with explicit states and allowed transitions. For example, a stump's state machine may include Standing, Dropped, Held and Stored. Reject transitions that do not exist.

For every state transition, define:
- Preconditions.
- Authoritative owner.
- Data changed.
- Replication/visual changes.
- Persistence impact.
- Timeout and recovery behavior.
- Cleanup on death, disconnect, plot reset, server shutdown or failed setup.

Use one guarded cleanup/release path for all exits. This prevents the common defect where normal drop works but death or disconnect leaves a stale holder reference.

Timers should use server time and be testable through an injected clock. Do not rely on client clocks for cooldowns, growth, expiry or offline income.

## 8. Performance and mobile quality

### Measure the real bottleneck

Measure client frame time, server frame time, memory, instance count, network traffic, physics cost and join latency separately. Average FPS alone hides spikes. Use profiling tools to identify the expensive script or frame phase before optimizing.

### Mobile-first requirements

- Test on the actual low-end Android target; Studio device emulation checks layout, not real performance.
- Test a realistic full server, not only an empty place.
- Run a sustained session long enough to reveal memory growth and thermal throttling.
- Track memory and instance counts through repeated joins/leaves.
- Keep touch targets large enough and separate; respect safe areas and system insets.
- Ensure text remains readable at small resolutions.
- Provide pending, success, failure and disabled states for actions.
- Reduce particle count, transparency layers, lights, shadows and update frequency on low quality tiers.
- Avoid expensive per-frame loops and excessive remote traffic.
- Keep decorative geometry non-collidable/non-queryable/non-touchable where safe.
- Use streaming-aware references; Workspace descendants may not exist on a client at a given moment.

### Asset performance

Every imported model should be checked for:
- Hierarchy and instance count.
- Scale, pivot and orientation.
- Triangle/mesh count and texture memory.
- Collision, touch and query settings.
- Anchoring and assembly behavior.
- Materials, transparency and draw-call impact.
- Streaming behavior.
- Mobile rendering and interaction.

A successful upload/import is not a performance pass. Record the asset version, test place, device and evidence.

## 9. Animation, VFX, audio and UI

These systems communicate feedback; they must not decide gameplay truth.

- Server confirms the action and state transition.
- Client plays the matching animation, sound, camera feedback and particles.
- Missing or interrupted animation must not block a reward or leave gameplay state stuck.
- Use animation markers for presentation timing, not as the only authority for damage or rewards.
- Pool or limit repeated effects where appropriate.
- Cull distant effects and reduce quality on low-end devices.
- Keep UI state driven by server-confirmed data.
- Make modal windows block the underlying input.
- Use safe-area-aware responsive layouts and touch-first navigation.
- Provide accessible text contrast, clear selection state and error feedback.
- Avoid relying only on color, animation or sound to communicate critical information.

## 10. Debugging and verification

### Find the earliest wrong state

1. Reproduce the bug with exact steps.
2. Record expected versus actual behavior.
3. Find the earliest point where state diverges.
4. Trace the responsible event, remote, service and data owner.
5. Form one testable hypothesis.
6. Change the smallest responsible area.
7. Add a regression test.
8. Re-run adjacent lifecycle and abuse cases.

Do not patch the final visual symptom if the server state became wrong earlier.

### Test classes

- MOCK: isolated logic and fake dependencies. Does not prove Roblox services work.
- STUDIO: real Roblox Instances/services in an isolated test place. Does not prove production-scale behavior.
- LIVE: published experience, actual platform services and multi-server behavior. Requires explicit owner approval and safe test data.

Every test is PASS, FAIL, PARTIAL, SKIP or UNVERIFIED. A skipped test is not a pass. Record the exact build/commit, test place, setup, steps, expected result, observed result and evidence.

### Security test cases

For every remote/action test:
- Missing, extra and wrong-type fields.
- Nil, booleans, huge numbers, negative values, NaN and infinity.
- Oversized strings and deeply nested/large tables.
- Fake, destroyed, wrong-class and wrong-owner Instances.
- Out-of-range targets and wrong biome/plot.
- Cooldown bypass and spam.
- Duplicate/replayed requests.
- Concurrent requests and interleaved yields.
- Player leaving during an action.
- Profile not loaded, locked, failed or lost.
- Death, reset, teleport and shutdown during a transition.

Fuzzing must be isolated, Studio-gated and unable to reach production data. Convert every confirmed finding into a regression test.

## 11. AI-agent change protocol

Before editing:
- Read the relevant project documentation and existing code.
- Identify the authoritative data owner and affected scripts.
- State assumptions and unknowns.
- Identify test type and rollback path.
- Ask for approval if the change crosses an owner approval gate.

During editing:
- Make the smallest coherent change.
- Do not rewrite unrelated working systems.
- Do not edit the same live place concurrently with another agent.
- Do not save over another agent's unreviewed work.
- Do not run external hooks/scripts without inspection and approval.

After editing:
- Inspect the complete diff.
- Run the narrowest relevant tests, then regression tests.
- Inspect fresh Output/runtime evidence.
- Record what was written, compiled, tested, saved, synchronized or published separately.
- Update the phase tracker and bug/evidence record.
- Report failures and unverified areas plainly.

Automated source scanners are advisory. A clean scan is not a Luau type check, security proof or runtime test. A warning is a lead to investigate, not automatic proof of a defect.

## 12. Steal a Stump application map

| System | Primary engineering concerns |
|---|---|
| Six plots and lobby/biomes | deterministic assignment, server-side zone membership, safe plot cleanup, streaming |
| Axe/chopping | server cooldown, range, equipped ownership, authoritative damage and tree state |
| Layered tree growth | server growth clock/state, bounded visual updates, synchronized chunk progression |
| Stump lifecycle | explicit state machine, single holder, safe release, theft and expiry invariants |
| Carrying and hauling | server ownership, movement/physics validation, station distance, fixed timing |
| Inventory and shops | profile-backed ownership, atomic coin debit/grant, UI server confirmation |
| Eggs/pets | server RNG, odds source consistency, inventory capacity, pity/duplicate rules when approved |
| Passive income/offline earnings | server timestamps, capped elapsed time, one calculation path, durable claim |
| Mutations and rarity | server selection, approved stacking rules, data-driven tables |
| Global leaderboards | derived profile stats, budgeted writes, no leaderboard as source of truth |
| VFX/SFX/animation | cosmetic response to confirmed state, mobile budgets, graceful missing-asset behavior |

Do not implement a system simply because this manual describes it. The Master Guide and approved decisions determine feature scope and exact gameplay rules.

## 13. External reference handling

External libraries are research inputs, not project authority. Keep original source links and attribution where useful. Translate transferable ideas into original Steal a Stump procedures, acceptance criteria, test plans and code reviews. Mark dated API facts for current official-documentation verification. Do not treat source-reported benchmarks, sample code or unexecuted scripts as independently verified.

## Acceptance checklist

- [ ] Server owns all valuable game state.
- [ ] Every client action is validated and rate-limited.
- [ ] Critical mutations are atomic and idempotent.
- [ ] One profile writer and safe session ownership exist.
- [ ] Load failure cannot overwrite saved data with defaults.
- [ ] Migrations and recovery are tested on isolated fixtures.
- [ ] Receipts are granted once and only acknowledged after durable save.
- [ ] Gameplay objects have explicit states and complete cleanup paths.
- [ ] Performance is measured on target mobile hardware.
- [ ] UI is touch-first, safe-area-aware and accessible.
- [ ] Assets are structurally and visually validated after import.
- [ ] Tests have explicit MOCK/STUDIO/LIVE labels and evidence.
- [ ] No planned feature is represented as implemented without proof.
- [ ] Current official Roblox documentation is checked for version-sensitive APIs.
