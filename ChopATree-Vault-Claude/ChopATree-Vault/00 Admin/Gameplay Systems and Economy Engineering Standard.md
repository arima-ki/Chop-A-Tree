# Gameplay Systems and Economy Engineering Standard

Status: Engineering standard for Steal a Stump. This document describes implementation rules, not approval to add features or change game design.

## 1. System ownership

Every gameplay system documents:
- Player action and client presentation.
- Request/remotes and payload schema.
- Server validation and authoritative state transition.
- Persistence impact and failure behavior.
- Client feedback and late-join/respawn behavior.
- Cleanup owner and test evidence.

The server owns currency, inventory, item ownership, tree/stump state, pet ownership, progression, drops, cooldowns and purchase grants. Clients send intent and render feedback.

## 2. Economy and progression

- Maintain a currency ledger of faucets (sources) and sinks (spending) by progression stage.
- Derive prices/rewards from one documented income model, not isolated guesses.
- Track time-to-next-purchase and stage-specific income; re-evaluate after any balance change.
- Every transaction is server-side, validated, rate-limited, idempotent, logged and applied without yielding between final validation and mutation.
- Keep one authoritative catalogue for item IDs, prices, stats and requirements.
- Large currency values require explicit precision/formatting rules and tests; do not assume every number representation remains exact indefinitely.
- Balance changes are design decisions and require owner approval.

## 3. Inventory and item identity

- The saved profile is the inventory source of truth. Backpack/Tool instances are only equipped representations.
- Every unique item copy has a server-generated stable UID. Stackable consumables may use validated counts.
- Stats come from server catalogues, never client payloads or editable local attributes.
- Equip, unequip, sell, consume, upgrade, carry, store and transfer operations use one shared mutation layer.
- Locked/busy items cannot be consumed by another system.
- Mutations are plan-then-apply without yields; multi-step yielding operations use locks and idempotency.
- Respawn rebuilds equipped representations from saved inventory; it does not mint new inventory.

## 4. RNG, drops and eggs

- All reward rolls occur on the server using an isolated Random generator.
- One versioned source defines item pool, rarity, weight/odds, modifiers and displayed odds.
- Displayed odds must match the actual roll algorithm, including normalization, rarity order and luck behavior.
- Luck stacking must have a documented formula and cap; avoid uncontrolled multiplicative growth.
- Any pity/guarantee mechanic must be server-owned, persisted and tested at boundaries.
- Reward outcome, inventory insertion and spend/receipt record form one idempotent transaction.
- Paid random items require a separate current-policy and compliance review before approval; a free/coin egg feature does not imply paid random purchase permission.

## 5. Zones, plots and interactions

- Use server-side point-in-volume or filtered spatial queries for gameplay zone membership; client zone resolution is presentation only.
- Define nested-zone priority and hysteresis so boundary movement does not flicker.
- Do not use Touched/TouchEnded as the sole authority for area membership, rewards or ownership.
- ProximityPrompt/ClickDetector events are requests, not proof; validate server distance, line of sight where needed, ownership, zone and action state.
- Keep zone definitions independent of streamed visual instances where possible.
- Plot assignment and access are server-owned, with explicit ownership and cleanup on player departure.

## 6. Physics, carry and moving objects

- Every gameplay-critical assembly has a documented network ownership policy.
- Client-owned physics is not trusted proof of hit, proximity, pickup or reward.
- For carried props, define attachment/pivot, collision group, mass behavior, ownership, drop/restore path and teardown.
- All exits (death, leave, reset, timeout, stun, zone transition) call one guarded cleanup/release path.
- Visual model and gameplay collision proxy may be separate.
- Spatial queries use explicit filters; broad-phase bounds are followed by exact checks where outcomes depend on precision.
- Do not repeatedly flip network ownership or add physics constraints without profiling and tests.

## 7. Timed effects and cooldowns

- Timed state uses server timestamps/absolute expiry, not client clocks.
- Each modifier declares its stacking rule (replace, strongest-only, additive, multiplicative, independent).
- A single service owns each contested property (for example movement speed) and recomputes it from active modifiers.
- Avoid one delayed thread per effect where a shared scheduler can handle expiry.
- Client countdowns are display only; server checks expiry before accepting actions.

## 8. Testing gameplay systems

Required test classes are selected by risk:
- MOCK: pure formulas, catalogue validation, RNG determinism, state transitions and migration fixtures.
- STUDIO: real Instances, remotes, player lifecycle, collision, prompts, streaming and UI.
- LIVE TEST PLACE: multi-server session locks, teleports, platform purchases, cross-server messaging, real device/network conditions.
- Never use production profiles or live economy for testing.

High-risk tests include duplicate requests, stale requests, concurrent claims, save failure, disconnect during mutation, respawn, rejoin, late join, stream-out/in, invalid payloads, full inventory and boundary distances.

Every result is PASS, FAIL, PARTIAL, SKIP or UNVERIFIED with evidence. Compilation is not runtime verification; mock tests do not prove DataStore or platform behavior.

## 9. Scope guard

Reference examples are engineering patterns, not automatic feature approvals. This standard does not authorize trading, paid randomness, battle passes, daily rewards, new currencies, new progression layers or any other unapproved feature.


## 10. Server/client movement and camera responsibilities

- Client movement and camera presentation should remain responsive; server validates consequences such as rewards, interaction eligibility and cooldowns.
- Do not fork the default PlayerModule without a demonstrated requirement; preserve Roblox touch/gamepad improvements where possible.
- Movement states use explicit transitions and a single Locked/disabled ownership state for cutscenes, stun, carry or other external control.
- A single movement-modifier service owns contested properties such as WalkSpeed and recomputes them from named modifiers.
- Camera is client-only. Camera effects use one owner per property, are additive/reversible and restore base FOV/CFrame exactly.
- Server-initiated teleports/moves are routed through one helper that records a temporary validation exemption; ordinary client movement is still checked for plausibility.

## 11. AI and scheduled gameplay work

- NPC brains use explicit state machines/behavior models and bounded update cadence; stagger work and reduce update rate with distance.
- Every NPC state/action releases acquired resources on exit, death, despawn or zone change.
- Pathfinding is rate-limited, status-checked and has waypoint timeouts/stuck fallback; never recompute every frame.
- Gameplay-relevant NPCs are server-owned; decorative ambient creatures can be client-only if they have no gameplay effect.
- Spawn systems use explicit alive caps and active-player counts; avoid one timer/loop per spawn pad.

## 12. Gameplay clock and temporary effects

- One server clock abstraction is used for timed claims, cooldowns, expiry and offline calculations; clients only display time.
- Store absolute server expiry timestamps and clamp extreme/negative durations.
- Timed effects declare stacking and pause/replace behavior; expiry is processed by a shared scheduler or bounded service loop.
- Every state transition that changes movement, carry, immunity or access is checked on the server at action time, not only when the UI is displayed.
