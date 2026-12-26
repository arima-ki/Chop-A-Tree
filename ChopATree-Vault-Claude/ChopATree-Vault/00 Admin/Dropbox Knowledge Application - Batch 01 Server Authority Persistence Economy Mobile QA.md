# Dropbox Knowledge Application — Batch 01: Server Authority, Persistence, Economy and Mobile QA

**Status:** Original Chop A Tree engineering synthesis; first application batch.
**Date:** 2026-12-26
**Repository base:** `main` at `1820f6918b098a12ea5549f5aae4a28dc8e8206f` (PR #76 merge).
**Source library:** Owner-provided Dropbox folders: `AI Agent Knowledge`, `AI Agent Skills`, `AI Agent Vault`, and `Complete Agent Optimization`.
**Source attribution:** Concepts reviewed from LihFolk Vault V2 and Complete Agent Optimization. This document is independently written for Chop A Tree; it does not reproduce source notes, skills, code collections, or plugin files.

## 1. Scope and evidence boundary

This batch prioritises engineering topics that can cause player-data loss, economy duplication, remote abuse, or poor mobile performance.

Source files reviewed in this batch include:

- `AI Agent Knowledge/03 Architecture and Networking/Server Authority and Validation.md`
- `AI Agent Knowledge/03 Architecture and Networking/Remote Abuse Patterns and Rate Limiting in Practice.md`
- `AI Agent Knowledge/04 Data and Persistence/DataStore Fundamentals.md`
- `AI Agent Knowledge/04 Data and Persistence/Session Locking and Profile Libraries.md`
- `AI Agent Knowledge/22 Anti-Exploit and Security/Economy Exploits - Dupes Races and Purchase Abuse.md`
- `AI Agent Knowledge/12 Performance Testing and Debugging/Mobile and Low-End Optimization.md`
- `AI Agent Knowledge/10 Game Design and Genres/Core Loops and Session Design.md`
- `AI Agent Knowledge/11 Monetization Publishing and Live Ops/Economy Inflation Sinks and Faucets Math.md`
- `AI Agent Knowledge/09 Gameplay Systems/RNG Drops and Luck Systems.md`
- Vault navigation, trust-label, and agent workflow guidance in `AI Agent Vault`
- Agent operating/reviewer guidance and license terms in `Complete Agent Optimization`

This is not an exhaustive review of the four folders. Source material contains dated engine facts and claims that still require independent reproduction. No source scripts, hooks, benchmarks, or asset pipelines were executed as part of this batch. This document records application rules, not proof that the current game already satisfies them.

## 2. Project-wide security contract

The server is the authority for all valuable or competitive game state. A client may request an action and display predicted feedback, but it must never decide the final result.

Server-owned state includes:

- Coins, passive income, prices, purchases, refunds, and rewards.
- Axe ownership, equipped axe, damage, and swing eligibility.
- Tree health/growth state, stump identity, tier, ownership, carrying, storage, and theft.
- Pet/egg ownership, hatch outcomes, rarity, inventory capacity, and equip state.
- Permanent speed/hauling progression and temporary boosts.
- Cooldowns, claim flags, eligibility, and saved progression.

Client-visible values are display mirrors only. The server must never read a client-modified UI value, attribute, local table, or tool property as proof of ownership, price, damage, reward, or eligibility.

### Required remote-handler order

For every client-to-server remote, use this sequence:

1. Apply a cheap per-player rate limit before profile lookups, raycasts, or expensive work.
2. Validate argument count and exact types.
3. Validate shape and size; reject unexpected tables, oversized strings, and extra arguments.
4. Validate numeric finiteness, integer requirements, and explicit minimum/maximum bounds.
5. Resolve item/tree/plot identifiers from server-owned registries.
6. Check player identity, ownership, permission, distance, line of sight where relevant, character state, and game phase.
7. Acquire a per-player/action lock if the operation can yield or overlap another valuable action.
8. Calculate and apply the result on the server.
9. Notify the client with the authoritative result.
10. Track rejected requests as bounded counters/metrics; do not print one warning per malicious request.

Numeric checks must reject NaN and positive/negative infinity. A comparison-only range check is insufficient because NaN does not behave like ordinary numbers. Counts and tiers must also be integral. Any position/vector received from a client must be checked for finite components and plausible bounds; prefer sending a short server-resolvable identifier instead of a world Instance or client-selected position.

### Chop A Tree request boundaries

| Feature | Client may request | Server must decide |
|---|---|---|
| Axe swing | Swing intent and, if needed, a small input sequence/token | Equipped axe, cadence, target validity, distance/angle/LOS, damage, tree state |
| Tree interaction | Tree identifier | Whether tree exists, is eligible, belongs to the active world, and can be affected |
| Stump pickup/drop | Stump identifier and action intent | Stump state, distance, carrying capacity, current carrier, ownership/theft rules |
| Bat interaction | Swing intent/target hint | Eligible target, lobby exclusion, range/LOS, immunity, drop location |
| Hauling | Request to haul or collect output | Stored stump, station state, fixed interval, progression multiplier, reward |
| Shop purchase | Product/item identifier | Server price, balance, eligibility, ownership, duplicate prevention, grant |
| Egg hatch | Egg identifier and hatch intent | Egg ownership/consumption, server RNG, odds, resulting pet and inventory state |
| Pet equip | Pet identifier | Ownership, equip cap, validity, and resulting server state |
| Totem use | Totem identifier | Tier, ownership/availability, cooldown, eligible area, effect |

Never accept client-supplied price, currency delta, damage, rarity, drop result, pet stats, speed multiplier, cooldown completion, or reward amount as authoritative input.

## 3. Valuable state changes: plan, validate, apply

The most dangerous duplication pattern is a handler that checks state, yields, and only then changes the state. Two requests can both pass the same check before either finishes.

For operations such as purchases, selling, stealing, claiming, hatching, and consuming a stump:

- Gather any required external or slow data before the critical state change.
- Build a small action plan from current server-owned state.
- Validate the complete plan against current state.
- Apply all related in-memory changes in one non-yielding section.
- Mark the profile dirty and persist through the project's single approved profile writer.
- Send the result only after the server has committed the in-memory transition.
- If an operation must yield while holding valuable state, use a lock that is always released, including on errors.
- Use idempotency keys for retryable requests and platform receipts; a repeated request must not grant twice.

Do not use a generic idempotency helper that returns an incomplete result to a duplicate request while the first operation is still running. Yielding flows need a busy/in-flight state and a defined response for duplicate callers.

### Project-specific invariants to preserve

- A player cannot receive the same stump twice from concurrent pickup requests.
- A stump cannot be simultaneously Held, Dropped, Standing, and Stored.
- A stump can have at most one current carrier.
- A theft action cannot reward the thief unless the server successfully transfers the stump state.
- A shop purchase cannot deduct twice or grant twice.
- An egg cannot be consumed twice by concurrent hatch requests.
- A pet cannot be equipped by a player who does not own it.
- A hauling cycle cannot pay twice for the same interval/output.
- A reward/claim must be recorded before any retryable slow operation can cause duplicate payout.

These are acceptance invariants. Their implementation and test status must be checked against the current code; this document does not claim they are already enforced.

## 4. Persistence and player lifecycle

DataStore calls are remote operations: they yield and can fail. A failed load is not equivalent to a new player with an empty profile.

Required lifecycle states should distinguish at least:

- Loading
- Loaded and session-owned
- Load failed / unavailable
- Releasing
- Released

Only a successfully loaded and owned profile may enter normal gameplay. On load failure, do not initialise a blank profile and later save it over existing player data.

### Persistence rules

- Keep one authoritative module responsible for loading, mutating, and saving player profiles.
- Use the project's approved session-locking approach to prevent two servers from writing the same player's active profile.
- Use `UpdateAsync` for read-modify-write operations where concurrent writers are possible; keep its transform pure, non-yielding, and safe to run more than once.
- Do not perform rewards, remote events, or other side effects inside an `UpdateAsync` transform.
- Preserve existing metadata/user IDs when the chosen API contract requires it.
- Wrap storage calls in protected error handling and use bounded retry/backoff for transient failures.
- Treat ambiguous write failures as uncertain outcomes; design operations so retrying cannot duplicate value.
- Save through a single writer and coordinate autosave, player removal, and server shutdown.
- Do not release a session lock until the final save/release path has completed or the failure has been handled safely.
- Validate the complete profile structure before serialization; reject unsupported values rather than silently dropping them.
- Keep migrations versioned, deterministic, idempotent, and output-preserving where possible.
- Never use production player keys for tests.

### Chop A Tree profile safety checklist

- [ ] A load failure never creates a saveable blank profile.
- [ ] A player is blocked from economy/gameplay actions until their profile is loaded and session-owned.
- [ ] One code path owns profile writes.
- [ ] Concurrent joins cannot own the same profile simultaneously.
- [ ] Autosave and shutdown cannot race into conflicting writes.
- [ ] Migration preserves coins, inventory, ownership, and equivalent progression output.
- [ ] Unsupported nested values, cycles, invalid numeric values, and malformed tables are rejected before save.
- [ ] Tests use isolated/mock data and cannot reach production keys.
- [ ] PlayerRemoving and BindToClose cleanup are bounded and observable.
- [ ] A failed save does not falsely mark the profile as safely persisted.

## 5. Economy integrity and auditability

Treat every currency or item movement as an economic transaction. For each action, define:

- Source and destination of value.
- Required preconditions.
- Exact amount/item identity.
- Whether the operation can be retried.
- What is persisted.
- How partial failure is reconciled.
- What telemetry is recorded.

For non-fungible items, use stable unique identities where the data model supports them. A transfer should move the same identity; it should not create a second copy. For fungible currencies, use bounded integer-safe values and explicit maximums. Luau numbers are IEEE-754 doubles, so integer precision is not unlimited; exponential economies need a representation and cap that avoid silently losing precision.

A short, bounded transaction history can make support and debugging safer, but it must not grow without limit or contain unnecessary personal data. Logs should record action type, stable item/receipt identifier, timestamp, and outcome—not secrets or unbounded payloads.

### Economy review questions

- What are the faucets that create coins?
- What are the sinks that remove coins?
- How much can a typical player earn per minute/hour/session?
- How do passive income, hauling, boosts, and offline earnings interact?
- Can two reward sources pay for the same event?
- Can a player retry or replay a purchase, hatch, claim, or sell request?
- Are all prices and multipliers read from server-owned configuration?
- Does the economy remain numerically safe at the highest intended progression?
- Can a balance or reward exceed the cap through multiplication, stacking, or migration?

Do not adjust live prices, multipliers, reward tables, or product configuration without the project's required approval.

## 6. Mobile performance and experience quality

The target device is mobile-first, including lower-end Android hardware. A desktop Studio preview is not a sufficient performance test.

For map and asset work, measure:

- Frame rate and frame-time spikes during normal play and busy scenes.
- Memory use and texture pressure.
- Draw-call/instance overhead and visible object count.
- Physics/collision cost.
- Streaming and join-time behaviour.
- Network replication volume.
- Effects and animation cost when several players are active.

Use representative scenes: lobby, each biome, multiple trees growing/chopping, several carried stumps, pets, shop interaction, and a full six-player session. Test the actual low-end target device where possible. Record device, graphics setting, player count, scene, duration, and observed result.

Prefer reducing unnecessary visible detail, simplifying collision, pooling short-lived effects, avoiding per-frame scans, and limiting remote broadcasts to relevant players. Do not remove visual quality blindly; measure the cost and preserve readability/game feel.

## 7. Debugging and evidence protocol

When a defect appears:

1. Capture the first observable wrong state and the exact test conditions.
2. Reproduce it with the smallest possible scenario.
3. Identify whether it is client-only, server-only, replication, persistence, or cross-server.
4. Inspect the earliest state transition that became incorrect.
5. Change one cause at a time.
6. Add a regression test for the failure.
7. Re-run the narrow test, then the relevant broader suite.
8. Inspect fresh Output/runtime evidence.
9. Record the test type and outcome.

Use evidence labels consistently:

- **MOCK:** isolated logic with fake dependencies.
- **STUDIO:** real Roblox instances/services in a Studio test place.
- **LIVE:** published servers and real platform services.

Use PASS only when the expected behaviour was demonstrated. Use FAIL when a test ran and failed; PARTIAL for incomplete coverage; SKIP when not run; UNVERIFIED when evidence is insufficient. A compile result is not a gameplay pass. A mock persistence test does not prove real DataStore behaviour.

## 8. AI-agent operating contract for this project

Use the Dropbox library as a research reference, not as an unquestioned source of truth.

For every meaningful engineering task:

1. Search for the narrowest relevant topic rather than loading entire libraries.
2. Read the trust label and relevant full section, especially common mistakes/checklists for security, data, purchases, and release work.
3. Separate official Roblox documentation, measured project evidence, rule-of-thumb advice, and unverified claims.
4. Verify current/version-sensitive engine facts against official Roblox documentation before implementation.
5. Inspect Chop A Tree's current scripts, callers, remotes, data schema, tests, and runtime before proposing changes.
6. Apply only the smallest safe change that fits the approved architecture.
7. Run the appropriate tests and report exactly what was and was not demonstrated.
8. Write original project-specific documentation and cite source note titles for traceability.
9. Never claim a source script, hook, benchmark, model, or asset was executed/imported/tested unless that actually happened.
10. Never claim Dropbox-to-GitHub sync or Obsidian sync without direct evidence.

The Complete Agent Optimization plugin is described as a Claude Code plugin. Its commands, hooks, and agent orchestration are not automatically available in regular Claude, ChatGPT, or Android Rustudio. Treat its operating principles as guidance unless a compatible, permitted integration is independently installed and verified.

## 9. Source notes and verification caveats

The following source notes informed this batch:

- LihFolk Vault V2: `Server Authority and Validation`
- LihFolk Vault V2: `Remote Abuse Patterns and Rate Limiting in Practice`
- LihFolk Vault V2: `DataStore Fundamentals`
- LihFolk Vault V2: `Session Locking and Profile Libraries`
- LihFolk Vault V2: `Economy Exploits - Dupes Races and Purchase Abuse`
- LihFolk Vault V2: `Mobile and Low-End Optimization`
- LihFolk Vault V2: `Core Loops and Session Design`
- LihFolk Vault V2: `Economy Inflation Sinks and Faucets Math`
- LihFolk Vault V2: `RNG Drops and Luck Systems`
- AI Agent Vault: `00 Start Here.md`, `ROUTER.md`, `AI Skills Start Here.md`, `LICENSE.md`
- Complete Agent Optimization: `README.md`, `AGENTS.md`, `REVIEWERS.md`, `LICENSE.md`

The source library labels its engine snapshot as October 2026. Limits, API names, monetization rules, and platform policies must be rechecked against current official Roblox sources before use. Source benchmark numbers and quality scores have not been reproduced by Chop A Tree.

## 10. Next research batches

1. **Gameplay implementation:** tree chopping, stump state/ownership/stealing, hauling, inventory, pets/eggs, shops, and RNG.
2. **Asset and world pipeline:** Blender export/import, rig conventions, map budgets, collision, materials, streaming, and mobile scene profiling.
3. **Animation, VFX, and audio:** animation lifecycle/replication, marker-driven effects, pooling, spatial audio, and performance budgets.
4. **UI and player experience:** mobile-safe layout, touch input, onboarding, accessibility, shop/index/inventory patterns.
5. **Production readiness:** analytics, release/rollback, incident response, moderation, and live-ops safety.

Each batch will record what was inspected, what was applied to the game, what remains unverified, and the relevant source titles.
