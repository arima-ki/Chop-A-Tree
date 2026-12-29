# Dropbox Knowledge Application — Batch 04: Architecture and Networking

**Status:** Original Chop A Tree engineering crosswalk. Source notes remain in the owner's Dropbox; raw copies are removed from this repository by the 2026-12-28 cleanup branch.
**Date:** 2026-12-26.
**Source authority:** LihFolk Vault V2, section 03 Architecture and Networking.
**Game design authority:** Nugget Concept Master Guide v1.4.
**Implementation authority:** Current Roblox place, current Script Registry and fresh Rustudio evidence.
**Scope:** Client/server boundaries, remote transport, replication, network ownership, streaming, lifecycle, frameworks and cross-server systems.

> [!important] Evidence boundary
> This document translates reference knowledge into Chop A Tree requirements. It does not claim that Phase 1 gameplay systems are implemented or tested. The latest repository Script Registry records Phase 0 foundation candidates and historical place audits; the 2026-12-17 production-place inventory found no Phase 1 gameplay scripts or client controllers. Reinspect the actual target place before implementation.

## 1. Dropbox source coverage

The external Dropbox source section is `/AI Agent Knowledge/03 Architecture and Networking/` (18 source notes in the 2026-12-26 inventory). These source files are not stored in this repository after the 2026-12-28 cleanup. Use the [owner's Dropbox source folders](https://www.dropbox.com/scl/fo/2i2s8wk3r6hdmb371pn2n/APDoeh2SPNR3D-6W8lInv4s?rlkey=248leeo603cobtx72pc8uz9id&st=pwysyp9v&dl=0) to retrieve the original notes. This document preserves the Chop A Tree-specific engineering crosswalk, not a copy of those source notes.

The section covers:

- Client/server model, server authority and validation.
- RemoteEvents, RemoteFunctions, UnreliableRemoteEvents, rate limiting and abuse patterns.
- Network ownership, replication, interest management, streaming and client prediction.
- Server lifecycle, project bootstrapping and cross-server messaging.
- Framework selection, Entity Component Systems, and anti-cheat.

Historical transfer verification from the 2026-12-26 batch is superseded by the repository cleanup: the raw source-note copies have been removed from the current review-branch tree. The Dropbox originals were not modified.

## 2. Chop A Tree trust boundaries

The Master Guide's rule is definitive: the server owns game outcomes, economy, inventory, progression and persistence. Clients send intent and display server-authoritative state.

| System/action | Client may send | Server must decide |
|---|---|---|
| Ordinary tree spawning | No spawn request | Spawn schedule, selected tree/species/rarity, identity and valid biome slot. Ordinary trees spawn on server timers. |
| Chopping (S3) | Swing intent and a target reference/identifier permitted by the final request schema | Whether S3 is approved for implementation; axe ownership/equipped state, cooldown, target identity/state, range, line of sight where applicable, accepted damage and contribution. S3's contribution threshold and reward/owner tie-break rules remain DRAFT/OPEN in Master Guide v1.4. |
| Bat attack (S5) | Attack intent and a candidate target reference/identifier | Attacker/target validity, biome boundaries, lobby and entrance safety, cooldown, range/cone, line of sight, immunity, knockback/ragdoll outcome and whether a carried stump drops. A target need not be carrying a stump. |
| Stump pickup/carry/drop (S4/S5) | Pickup/drop intent | Stump identity and state transition, one-stump-per-player rule, ownership/theft attribution, carry attachment and expiry timer. A death or disconnect drop is not theft; theft occurs when another player picks up the dropped stump. |
| Lobby delivery (S6) | Client movement is observed; no client-supplied delivery result | Server-side zone transition and atomic move of the carried stump into inventory. Delivery itself does not grant coins. |
| Seed placement, watering and tree income (S8/S10; D77) | Seed-placement intent and plot location; Watering Pot use intent on a selected Pre-planted Seed | Plot ownership, clear placement, specimen/seed identity, Pre-planted vs Growing state, Watering Pot ownership, mutation lock, age-based luck capture, one-time size roll at watering, income calculation and persistence. Clients never set size, income or currency. |
| Shops and eggs | Item/egg identifier and purchase or hatch intent | Current approved catalogue, price, balance, ownership, purchase outcome, server RNG, pet grant, and durable receipt handling where Robux is involved. No client-supplied price, odds, grant or reward. |

The server should receive a compact request that expresses what the player is trying to do—not the result the player wants. Prefer stable IDs resolved through server-owned registries over trusting client-supplied Instance properties or Tool attributes.

## 3. Remote handler order

Apply the source's common guard sequence to every client-originated gameplay remote:

1. Resolve the real sender from the engine-supplied `Player`; never accept a payload UserId as identity.
2. Apply the per-player rate limit before costly lookups or work.
3. Validate payload type and shape. Reject unexpected fields, malformed tables and oversized strings.
4. Validate every number for finiteness, integrality where required, and domain bounds. Reject NaN and infinity explicitly.
5. Validate Instance class, ancestry/location, expected ownership and server-observed distance where an Instance is accepted.
6. Validate player and target context: alive, correct biome, legal stump/tree state, equipped item, plot ownership, cooldown and other system rules.
7. Acquire the relevant per-player/per-object transaction guard before any yielding work; make the state change all-or-nothing.
8. Compute damage, costs, rewards, drops and grants from server-owned configuration and state.
9. Build outbound replication payloads from validated server values. Do not forward the client's raw arguments.
10. Record bounded, useful rejection/abuse telemetry without allowing log spam to become a denial-of-service vector.

For stump, purchase, inventory and reward transitions, the important safety property is that two overlapping requests cannot both pass the same precondition and grant the same result. Avoid yielding between balance/state validation and the corresponding mutation unless an explicit lock/transaction protocol protects the operation.

### Transport selection

- Use reliable `RemoteEvent` messages for actions or state changes that must be received.
- Use `UnreliableRemoteEvent` only for small, replaceable, ephemeral streams/cosmetics where dropped or reordered packets are harmless. It must never carry a purchase, permanent state transition, stump ownership change or reward.
- A `RemoteFunction` can be appropriate for client-to-server request/response when the yielding UI behavior is controlled. Never use server-to-client `InvokeClient` for a required response; a client may fail, disconnect or never return.
- Do not fire reliable remotes every frame. Send state changes when they occur, or batch replaceable presentation data at a deliberate rate.
- Sequence unordered ephemeral messages and reject stale sequence numbers.

## 4. Replication: state versus events

Choose the replication method based on what the information represents:

- **Current state:** values that late joiners and newly streamed clients still need should be reconstructible from authoritative replicated state (for example, server-owned attributes or replicated Instances where appropriate).
- **One-time event:** a moment that happened once—such as a confirmed stump pickup, bat hit presentation or chop feedback—can be sent as an event.
- **High-rate replaceable presentation:** keep it compact, rate-bounded and loss-tolerant. Never make it authoritative.

A remote is not a storage system. If a client misses a one-time visual event, it may miss the effect; if it needs the current stump/tree/player state, it must be able to obtain the current state separately.

For a Chop A Tree late join or re-stream case, the client must not infer that a stump is still held merely because it once received a pickup event. It must rebuild the presentation from the current server-owned stump state.

## 5. Network ownership and physical interactions

Roblox distributes physics simulation. A client-owned unanchored assembly can be simulated by that client, so server gameplay must not trust a client-owned touch or a client-reported position/hit by itself.

For Chop A Tree:

- Validate bat range/cone and line of sight using server-observed character/target state and approved biome boundaries.
- Validate tree chopping against server-side target identity, range, cooldown, axe state and tree-alive state; do not trust a client-reported hit or damage total.
- Treat `Touched`, ProximityPrompt and ClickDetector activation as an interaction signal, not proof of authorization. Verify the actual character/player, valid target, range and current game state on the server.
- Decide ownership deliberately for unanchored gameplay-critical assemblies. Server ownership (`SetNetworkOwner(nil)`) may be appropriate for critical loose objects, but it has simulation-cost and responsiveness trade-offs; measure before applying it broadly.
- Do not repeatedly switch ownership during normal interaction without a clear lifecycle rule; ownership churn can create jitter.

## 6. Streaming and six-biome world

The world has six fixed plot groups (`Plot_01`–`Plot_06`) and six ordered biomes. Streaming is a client content-availability feature, not an authority boundary.

- A streamed-out client object is not proof that the server object does not exist.
- Client code must handle descendants that have not streamed in yet; use bounded waits or a clear missing-content path rather than infinite waits.
- Server validation must use server-side world state and known zone/plot ownership, not the set of Instances currently visible to one client.
- If tags or CollectionService are used to attach local presentation components, handle both initial `GetTagged()` results and future add/remove signals. Make attachment idempotent; clean up connections when the instance is removed or streamed out.
- Do not make important game state depend on a client-only tag, local visual or loaded model.
- Test the six-biome world with realistic streaming enabled and mobile memory pressure after the owner/modelers have placed the approved assets.

## 7. Lifecycle and cleanup

Every connection, delayed task, effect, object reference and per-player record needs a clear owner and end condition.

| Lifetime | Start | Required cleanup/transition |
|---|---|---|
| Player | `PlayerAdded` (also process players already present when a service starts) | Save/release through the existing data owner; disconnect player-scoped connections; cancel bounded work; clear per-player maps on `PlayerRemoving`. |
| Character | `CharacterAdded` | Tear down old character connections/effects on respawn or `CharacterRemoving`; reacquire Humanoid/root safely. |
| Tree/stump | Server spawn or state creation | Stop timers on pickup; restart the full expiry timer on each drop; destroy stale connections/tasks when expired or removed. |
| Plot/session | Successful ownership allocation | Release in-memory allocation on leave; never let an old callback mutate a reassigned plot. |
| Server | Service startup | Use the existing loader/boot order; serialize saves per player and use the established save owner during `BindToClose`. |

Use the project's existing cleanup helper/conventions where they are present. Do not introduce a second lifecycle framework simply to adopt a source example. Cancellation alone is not enough for callbacks already running; callbacks must also check that their owner/state is still valid.

## 8. Framework and architecture selection

The source's guidance is not to add Knit, Matter, Jecs or an ECS solely because a project has many objects. Counts alone do not prove a need.

For Chop A Tree:

- Preserve the existing Loader, Config, Net, Data, Analytics, ReceiptService and module boundaries found in the project records. Inspect their current live code and callers before changing them.
- Keep one authoritative writer for each state field and one agreed owner for persistence.
- Prefer a small system module with explicit dependencies and a defined lifecycle over a new framework where the current architecture already handles the need.
- Consider ECS or parallel simulation only after profiling demonstrates that the workload and query/update pattern benefit enough to justify migration, debugging and team-learning costs.
- Keep rendering Instances separate from authoritative simulation state where that makes ownership clearer; replication of an ECS table is not automatic.

## 9. Cross-server systems

Cross-server messaging is coordination, not durable player storage. Any future global event, global restock, server announcement or cross-server coordination feature must define:

- Which service is the durable source of truth.
- Whether the message may be duplicated, delayed or missed.
- A versioned, bounded message schema and validation.
- Idempotent handling and a fallback reconciliation path.
- Rate/budget limits, expiry and failure behavior.
- What happens when MessagingService or MemoryStore is unavailable.

Do not add a cross-server dependency to the current extraction slice without an approved feature need. Player profiles and purchase receipts remain with the established persistence/receipt owners.

## 10. Required test matrix before claiming implementation

| Test | Expected evidence |
|---|---|
| Invalid payloads | Wrong types, NaN/infinity, invalid IDs, oversized strings, fake Instances and out-of-range numbers are rejected safely. |
| Rate and spam | Repeated requests are bounded; ordinary legitimate input is not falsely blocked. |
| Simultaneous requests | Two pickups, deliveries, purchases or bat hits cannot duplicate or overwrite one object/state transition. |
| Boundary checks | Lobby, track entrance and biome areas enforce the approved combat/delivery rules. |
| Lifecycle | Join, leave, death, respawn, reconnect, expiry and shutdown do not leave stale references or duplicate state. |
| Network ownership | Critical interactions remain correct with client-owned character physics and relevant server-owned objects. |
| Streaming | Clients that stream out/in or join late rebuild the correct current tree/stump/plot state. |
| Multiplayer | Contention and fairness work at the six-player server target. |
| Persistence | Isolated mock/studio tests for transitions; live DataStore behavior remains a separate gated test. |
| Performance | Profile server/client frame time, memory, replication and mobile behavior under representative load. |

Label evidence `MOCK`, `STUDIO` or `LIVE`; use PASS, FAIL, PARTIAL, SKIP or UNVERIFIED accurately. A compile pass or remote unit test does not prove multiplayer correctness, streaming behavior, real persistence or live receipt handling.

## 11. Project-specific open gates

- S3 chopping participation/reward threshold and owner-selection tie-break remain DRAFT/OPEN in Master Guide v1.4. Do not silently finalize them from a reference game's examples.
- The actual current place, remote registry, callers and live scripts must be inspected before any network code change.
- The old production-place inventory in the Script Registry is dated 2026-12-17. Treat it as historical evidence and re-inspect before implementation.
- Shop interfaces and presentation remain unapproved in Master Guide v1.4; this crosswalk authorizes no UI design.
- Current owner/modeler asset responsibilities remain governed by D38; this document contains no asset creation or placement task.

## 12. Source notes

All paths below are relative to `Dropbox /AI Agent Knowledge/`:

- `03 Architecture and Networking/Client-Server Model.md`
- `03 Architecture and Networking/Server Authority and Validation.md`
- `03 Architecture and Networking/RemoteEvents RemoteFunctions and Unreliable Remotes.md`
- `03 Architecture and Networking/Remote Abuse Patterns and Rate Limiting in Practice.md`
- `03 Architecture and Networking/Rate Limiting and Abuse Prevention.md`
- `03 Architecture and Networking/Network Ownership.md`
- `03 Architecture and Networking/Replication Rules.md`
- `03 Architecture and Networking/Interest Management and Per-Player Replication.md`
- `03 Architecture and Networking/Instance Streaming.md`
- `03 Architecture and Networking/Server Lifecycle and Shutdown.md`
- `03 Architecture and Networking/Project Structure and Bootstrapping.md`
- `03 Architecture and Networking/Frameworks - Knit Matter and Others.md`
- `03 Architecture and Networking/Entity Component Systems.md`
- `03 Architecture and Networking/Client Prediction and Reconciliation for Combat.md`
- `03 Architecture and Networking/Snapshot Interpolation for Custom Replication.md`
- `03 Architecture and Networking/Teleporting and Multi-Place Games.md`
- `03 Architecture and Networking/Cross-Server Messaging.md`
- `03 Architecture and Networking/Exploits and Anti-Cheat.md`

Project sources:
- `02 Game/00 Overview/Nugget Concept Master Guide.md` (v1.4, current design authority)
- `03 Development/Script Registry.md`
- `03 Development/02 Phase 1 - Core Vertical Slice/01 Plans and Approvals/Phase1 Core Vertical Slice Implementation Plan.md`

## 13. Verification limits

This batch is documentation and text-reference transfer only. No Roblox place, production DataStore, player profile, purchase, live configuration, map asset, binary file or published experience was changed. No Studio gameplay test, six-player test, live DataStore test, MicroProfiler capture or cross-server test was performed.
