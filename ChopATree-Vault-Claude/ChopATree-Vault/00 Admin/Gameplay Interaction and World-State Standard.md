---
title: Gameplay Interaction and World-State Standard
tags: [gameplay, networking, zones, interaction, inventory, physics, state-machine]
created: 2026-12-25
updated: 2026-12-25
status: active-guidance
authority: Nugget Concept Master Guide v1.5; current approved interaction and state decisions
---

# Gameplay Interaction and World-State Standard

## Purpose

This standard describes safe engineering patterns for Steal a Stump's world interactions: biome/plot membership, prompts, chopping requests, stump handling, inventory, pet/world interactions and related state transitions.

It does not create new mechanics or redefine owner-approved behaviour. The Master Guide and approved decisions remain the authority for what the player is allowed to do.

## 1. World membership and zones

Use one clear zone definition for gameplay and a coordinated presentation layer.

For each zone/plot/biome, store authoritative geometry and metadata such as:
- Stable zone ID.
- CFrame and dimensions or documented shape.
- Priority for nested/overlapping zones.
- Hysteresis margin.
- Allowed gameplay state and owner/plot identity.

Resolve gameplay membership on the server. Mirror only the minimum result the client needs for UI, ambience and presentation. Do not allow the client to decide that it is in a safe zone, has entered a biome, owns a plot or is eligible for a reward.

Do not build durable zone membership solely from Touched/TouchEnded:
- Touch events can fire multiple times across body parts.
- TouchEnded may be missed after death, teleport, streaming or character removal.
- Border jitter can repeatedly enter/exit.
- A decorative or streamed zone part is not a reliable source of truth.

Prefer point-in-volume checks or server spatial queries at a bounded update rate, with hysteresis to prevent edge flicker. Re-resolve immediately after character spawn, teleport or other authoritative movement. Use identical volume definitions for corresponding client presentation so the visual zone matches the server decision.

## 2. Spatial queries and interaction range

For important interaction, use a cheap broad phase followed by an exact narrow phase:

1. Resolve the intended target from a stable ID or server-owned instance/tag.
2. Use an overlap/bounds query to find plausible candidates.
3. Deduplicate by model/object ID.
4. Check exact distance, range, direction and line of sight when required.
5. Check the player's state, plot/biome membership, object state and permissions.
6. Apply a per-player/per-target rate limit.
7. Perform one server-authoritative state mutation.

Choose include/exclude filters deliberately. Ground checks should target approved ground/terrain, not arbitrary props. Raycasts beginning inside a target may miss it; pair an initial overlap test with a cast where appropriate. Guard zero-length directions and non-finite values.

For Steal a Stump, use these principles on chopping range, prompt range, stump pickup/drop/steal, seed machine interactions, plot interactions and biome transitions. Exact distances and geometry remain design/config values from approved sources; do not invent them in UI code.

## 3. Prompts, ClickDetectors and Touched

- Use ProximityPrompt for a player-chosen nearby action when it provides a suitable touch/gamepad/keyboard interaction.
- Use Touched only for genuine contact-triggered behaviour, never as the sole proof that currency, inventory or a reward should be granted.
- ClickDetector is not a replacement for accessible interaction UI on mobile/gamepad.
- Treat Triggered, MouseClick and all client-reported interaction signals as requests. Server validates range, line of sight, player state, plot ownership, object state, permissions and cooldown.
- Keep prompt keyboard/gamepad bindings clear of core gameplay controls.
- For multi-step actions, use a pending state or idempotency key so retries cannot perform the action twice.
- If the state changes while a prompt is visible, the server must reject the stale request safely and the client should refresh its view.

## 4. Explicit world-object state machines

A world object with several interaction modes should use one explicit state machine rather than several loosely related booleans.

For each state, define:
- Who owns the object.
- Which player(s) may act on it.
- Legal transitions.
- Preconditions and costs.
- Whether transition is one-time or repeatable.
- What is replicated.
- What is saved.
- What happens on death, disconnect, timeout, server shutdown and failed persistence.

For Steal a Stump, keep the already-approved stump states and behaviour definitions authoritative: Standing, Dropped, Held and Stored. Do not introduce a parallel state vocabulary or reinterpret theft, expiry, lobby entry or seed conversion rules in an interaction controller.

Every transition is performed by one server service. All actions such as pickup, drop, steal, store, convert or cleanup call that same state-transition path rather than each writing fields independently.

## 5. Carrying and physical objects

For a carried gameplay object:

- The server validates eligibility, object state, range, player state and ownership before changing state.
- Attach/detach is one atomic state transition. Do not leave the item both physically free and logically held.
- A single guarded release function is used for every exit path: normal drop, theft, knockback, death, respawn, disconnect, timeout, lobby transition and server cleanup as specified by design.
- Restore collision, query/touch flags, mass, attachment/weld state, visibility and ownership explicitly on release.
- Use a stable server-side holder/object reference; do not trust a client-supplied Player/UserId.
- Make carry objects massless/low-impact when attached to a character, and give them intentional collision settings.
- Set network ownership deliberately. The server remains authoritative over ownership and outcome even where the owning client simulates character movement or cosmetic motion.
- Do not award based on a client physics position or Touched event. Revalidate the world state on the server.

The approved carry slow-down, haul timing and theft limits must come from the Master Guide and current system contract, not from generic examples.

## 6. Inventory and value transactions

The player's inventory lives in the authoritative profile, not in Tools, Backpack contents, Player attributes or UI objects. Tools may represent currently equipped/held presentation, but saved ownership and stats come from the profile/catalogue.

All inventory-changing actions use the same server-side transaction path:
- Equip/unequip.
- Pickup/store/convert.
- Consume/sell/trade where approved.
- Bulk delete or salvage if ever approved.
- Pet equip and capacity changes.
- Any reward grant.

Use stable item UIDs. Protect equipped, favourite, locked, reserved, trade-busy or otherwise protected items in every action path. A UI-hidden button is not a security boundary.

A transaction should plan and validate first, then apply without yielding between the final checks and state mutation. Use idempotency tokens for requests that may be retried. Keep coupled currency and inventory changes in the same profile mutation when they must succeed or fail together.

## 7. NPC, pet and ambient update budgets

Choose the cheapest system that meets the approved behaviour:

- Gameplay-relevant NPC logic runs on the server, at a bounded tick rate, staggered and distance-gated.
- Ambient creatures that do not affect gameplay may be client-rendered or cosmetic.
- Pet ownership, equipped pet identity and gameplay benefits remain server-owned. Following motion may be presentation-only, but its client position cannot grant rewards or decide collisions.
- Do not give every tiny ambient creature a full Humanoid and server AI brain.
- Use data-driven behaviours, shared templates and bounded active counts.
- State machines or simple selectors are generally adequate for a small number of behaviours; avoid a large framework without measured need.
- Every state releases tokens, connections, temporary effects and movement locks on exit, death, despawn and zone change.
- Avoid per-frame AI for every entity; use a bounded cadence and hysteresis for wake/sleep distances.

## 8. Time, cooldowns and effects

Use server-authored absolute timestamps for cooldowns, timed effects, expiry and eligibility. Clients display remaining time from those timestamps. Do not let the client's clock grant rewards or decide whether a cooldown has ended.

Avoid one task.delay/thread for every timed effect. Use a bounded update path where appropriate and compare against the current expiry so a refreshed effect is not removed by an old timer.

For any stacking modifier, document the stacking policy and calculation order. There must be one owner for contested properties such as movement speed. Individual systems register modifiers; they do not independently write WalkSpeed or repeatedly multiply the current value.

## 9. Interaction and lifecycle acceptance tests

Every world interaction needs tests for:

- Valid action at correct range.
- Wrong plot/biome/player state.
- Wrong target or invalid stable ID.
- Too far away and blocked line of sight.
- Duplicate request and high-rate spam.
- Two players racing for one item/object.
- Death/respawn during the action.
- Disconnect before/after mutation.
- Streaming out/in or stale client view.
- Server shutdown or save failure.
- Late joiner observing the correct current state.
- No currency/item duplication and no value creation from malformed arguments.

Run MOCK for pure state/transaction logic, STUDIO for real Instances/remotes/lifecycle, and LIVE only under a separate explicit owner-approved test scope. Never reuse production DataStore keys or real player profiles.

## 10. Steal a Stump integration boundaries

These patterns apply to the approved Steal a Stump mechanics, but do not themselves approve new features, values or implementation:
- Plot and biome ownership/membership.
- Tree chopping and server-side damage progression.
- Stump state transitions and carrying/stealing.
- Seed conversion and planting.
- Pet ownership/equipment/follow presentation.
- Shop and upgrade purchase requests.
- World prompts, zone boundaries and safe lobby/biome transitions.
- Approved weather/totem effects where they influence server-owned gameplay state.

Any generic recommendation in this document must yield to the active design authority. New NPC combat, quest systems, trading, extra currencies, aim assist, vehicles or other unrelated systems are not introduced by this standard.

## Source note

Original Steal a Stump-specific synthesis of the owner-supplied Gameplay Systems, Architecture/Networking, Data/Persistence, Physics, Anti-Exploit and AI-agent references. All version-sensitive API claims require current official Roblox documentation checks before implementation.


## 11. Carrying world objects is not player-to-player carrying

A stump or tool attached to a character is a world-object carry, not a player-grab mechanic.

- Keep the server as the owner of logical state (which player holds which object, object UID, legal state transitions and any theft/drop outcome).
- Do not import player-grab escape systems, victim controls or long-lived player-to-player weld behaviour into the stump system.
- If a physical model is attached to a character, use an intentional grip/attachment and configure mass/collision/touch/query behaviour so it cannot push, snag or damage other players.
- A decorative carried model may be a client-side visual driven by the server-confirmed Held state, provided it cannot change object ownership or position used for rewards.
- If the shared world model is physically attached, network ownership and replication must be tested with two or more clients. Never let the holder's client-owned physics position decide item ownership or value.
- On drop/store/death/disconnect, one server transition releases the item, restores its intended physics flags and sets the authoritative world position/state.

## 12. Destruction and debris

For tree chopping and other approved breakable world objects, decide whether fragments affect gameplay.

- If fragments are cosmetic, the server makes one authoritative state change (for example, the tree reaches a broken/removed state); clients create short-lived pooled debris locally.
- If fragments affect paths, collision, ownership or rewards, the server must own those results and use a tightly bounded object count.
- Do not replicate dozens of free physics fragments for a common tree chop when the same feedback can be represented with a short client-only burst.
- Debris has a hard lifetime, active-count cap, collision/query/touch settings and cleanup owner.
- The actual tree removal/stump creation/coin reward remains one server-owned transaction and must not depend on the debris simulation.

