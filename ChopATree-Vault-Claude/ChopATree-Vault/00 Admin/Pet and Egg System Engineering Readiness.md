---
title: Pet and Egg System Engineering Readiness
tags: [pets, eggs, inventory, rng, persistence, multiplayer, engineering]
created: 2026-12-25
updated: 2026-12-25
status: design-readiness
---

# Pet and Egg System Engineering Readiness

## Purpose

This document defines engineering requirements for implementing the approved Egg Shop and future pet systems without inventing missing game design. It is a readiness checklist, not approval of pet abilities, egg contents, odds, models, prices or monetization.

## 1. Design decisions required before implementation

The owner-approved status of the Egg Shop does not automatically define its complete gameplay behavior. Before implementation, obtain approved values for:

- Egg catalogue and which biome/shop sells each egg.
- Pet species and rarity assignment.
- Server-side hatch odds for every egg.
- Whether luck modifiers exist and their exact stacking/cap rules.
- Duplicate handling, conversion or compensation.
- Pet abilities, passive bonuses and stacking rules.
- Maximum equipped pets and equip-best ranking formula.
- Inventory capacity and overflow behavior.
- Hatch duration, skip behavior and any paid interaction.
- Whether eggs are coin-only, Robux, or mixed; all monetization requires explicit approval.
- Pet model/rig requirements and animation set.
- Whether pets follow, hover, orbit or use another approved presentation.
- What happens on death, respawn, teleport, disconnect and plot/biome changes.

Never infer these decisions from a generic simulator template.

## 2. Data model requirements

Persist pet ownership as structured profile data, not as a collection of Tool instances or live Workspace models.

A unique pet instance should have:
- A stable unique identifier.
- A server-defined species key.
- Approved rarity/species metadata reference.
- Creation/acquisition metadata if needed for support or analytics.
- Any approved upgrade/level fields.
- Equip state represented in a way that can be validated.

Avoid relying on array positions as permanent identity. Deleting or sorting a list must not accidentally refer to a different pet. Use stable IDs and server-side catalogues.

Validate profile data after loading:
- Species key exists in the approved catalogue.
- Unique IDs are valid and not duplicated.
- Equipped IDs refer to owned pets.
- Counts and levels are within approved limits.
- Unknown/newer schema data is not destructively rewritten.

## 3. Hatch transaction

The client requests a hatch; it does not choose the pet.

Server flow:
1. Identify the Player from the remote callback.
2. Check the profile is loaded and usable.
3. Validate egg key against the server catalogue.
4. Validate player access/location and any cooldown.
5. Validate affordability and inventory capacity/overflow policy.
6. Apply a per-player rate limit.
7. Reserve or debit the cost in the same controlled transaction path.
8. Roll using server-side randomness and the approved odds table.
9. Create one unique pet record and record the hatch result.
10. Commit the transaction and publish the result to the client.

The implementation must define what happens if the grant cannot be committed after the cost is reserved. Do not leave a path where a player pays but receives nothing, or receives a pet without the cost being applied. Keep the mutation non-yielding where possible; if persistence requires asynchronous work, use a transaction/reservation design with recovery.

The odds shown to the player must be generated from the exact same configuration used by the server roll. Never maintain a separate UI-only odds table.

## 4. Duplicate and retry safety

A player may tap repeatedly, lag, reconnect or resend a request. The server must not create duplicate hatch grants from one intended transaction.

- Use a server-generated transaction identifier.
- Track in-progress hatches per player.
- Reject overlapping requests where the design does not permit them.
- Make retries return the existing result when safe, not perform a second roll.
- Record cost and reward in one recoverable operation.
- Ensure disconnect and shutdown paths do not leave permanent reservations.
- Test repeated requests, simultaneous requests, profile loss and save failure.

## 5. Equip and inventory rules

The server validates that:
- The requested pet ID belongs to the player.
- The pet still exists and is not already in an invalid state.
- Equip capacity is not exceeded.
- Any mutually exclusive or duplicate-species rules are applied consistently.
- The player profile is loaded and active.

Equip-best must use one deterministic server-side ranking function. If two pets tie, define a stable tie-breaker. Do not let the client send a claimed multiplier or final ranking.

If pets grant passive income or other benefits, calculate those benefits on the server from the currently equipped owned pets. Recompute from authoritative equipped state rather than incrementally adding and subtracting multipliers in several unrelated scripts.

## 6. Following-pet presentation

Following pets are presentation objects. The server owns pet identity and gameplay effects; each client may render nearby pets locally to reduce server physics and replication cost, provided that no gameplay outcome trusts the local model.

A follower implementation should:
- Use approved pet model assets and a documented rig/pivot convention.
- Avoid one server-simulated physics assembly per pet unless there is a measured need.
- Smooth movement locally with bounded interpolation and frame delta.
- Avoid unbounded per-frame work for pets that are far away or not visible.
- Handle character respawn, pet equip changes and player removal cleanly.
- Reuse or pool presentation instances only if profiling supports it.
- Never allow the client follower position to determine collision, damage, rewards or ownership.

Mobile performance needs measurement with several players each displaying multiple pets. Count instances, render cost, animation tracks, particles, transparency layers and memory.

## 7. Asset integration requirements

Before a pet model is accepted:
- Verify hierarchy, pivot, scale, orientation and intended facing direction.
- Confirm primary/root part and attachment conventions.
- Inspect mesh count, triangles, materials, textures and transparency.
- Check collision/query/touch settings; cosmetic pets usually should not interfere with gameplay.
- Confirm rig type and animation compatibility.
- Verify animation ownership and asset permissions.
- Test appearance at the actual in-game camera distance and mobile screen size.
- Test several pets together, not only one isolated model.

A model imported successfully is not a completed integration test.

## 8. Required tests

### MOCK
- Odds table sums to the expected total.
- Invalid egg/species keys rejected.
- Deterministic seeded roll tests cover every rarity branch.
- Unique IDs never collide in test fixtures.
- Cost/reward transaction is all-or-nothing.
- Duplicate request returns one result.
- Equip limits and ownership validation work.
- Passive bonus calculation is deterministic.

### STUDIO
- Hatch from valid and invalid locations.
- Insufficient funds and full inventory.
- Repeated rapid taps and simultaneous requests.
- Player leaves during hatch.
- Profile load failure and save failure.
- Death/respawn while pets are equipped.
- Several players and several pets in the same server.
- UI odds match the server configuration.
- Output contains no unhandled errors.

### LIVE
Only after explicit owner approval and using isolated test accounts/configuration:
- Actual persistence across servers/rejoins.
- Cross-server profile ownership.
- Real platform purchase/receipt behavior if monetization is approved.
- Real mobile device performance and network behavior.

## 9. Acceptance evidence

Do not mark the system complete until:
- All design decisions above are approved or explicitly marked not applicable.
- Server-side hatch/equip/income logic is reviewed.
- Every client remote has documented validation and rate limiting.
- Data schema and migrations are reviewed.
- Duplicate/retry and failure recovery tests pass.
- Models/rigs/animations are imported and tested.
- Mobile performance evidence exists.
- UI and odds presentation are verified against server config.
- All remaining risks and skipped tests are reported.

## Source trail

This original readiness guide was informed by the owner's Roblox reference material on pet hatching, inventory identity, RNG, server authority, persistence and mobile rendering. The reference worked build itself labels its code as reviewed but not run; its sample implementation is not imported or treated as verified Chop A Tree code.
