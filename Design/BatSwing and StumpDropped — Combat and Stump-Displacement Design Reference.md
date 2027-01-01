# BatSwing and StumpDropped — Combat and Stump-Displacement Design Reference

**Status:** APPROVED DESIGN with 2026-12-21 owner override; implementation not verified  
**Owner reference:** Uploaded gameplay recording, 61.8 seconds, supplied 2026-12-18  
**Scope:** BatSwing request/validation, ragdoll response, stump drop, and StumpDropped client notification  
**Implementation status:** NOT IMPLEMENTED / NOT VERIFIED by this document

---

> [!important] Current owner override — 2026-12-21
> **Master Guide v1.4 / Decision D42 supersedes any carrier-only target restriction below.**
> - A valid BatSwing may target any other eligible player the attacker can see while both are inside a valid biome area. The target does not need to carry a stump.
> - The lobby and entrance strip are safe. Entering a biome removes lobby immunity.
> - Server line-of-sight validation is required.
> - The hit victim receives 3 seconds of immunity against all incoming bat attacks, even when not carrying a stump.
> - A thief receives 2 seconds of immunity after pickup. Immunity is per affected player, not global.
> - A successful hit drops a stump only if the target is carrying one. A non-carrier can be hit but has no stump to drop.
> - Knockback/ragdoll and attack cooldown remain governed by the approved current Master Guide values. Exact attack radius/cone must be read from approved Config or resolved by owner; knockback distance is not attack range.
>
> This reference's older carrier-only text, carrier-only test cases, and any OPEN line-of-sight question are historical and superseded. The rest of its engineering lifecycle/security guidance remains usable only where consistent with v1.4.

## 1. Purpose

This document translates the owner's gameplay reference and the existing approved Steal a Stump rules into a durable engineering specification for the bat-hit interaction.

The defining player-facing result is:

> When a player carrying a stump is successfully hit by another player's bat, the carrier is knocked into a ragdoll state and the stump is dropped at the place where that carrier was hit. The stump remains in the world and can be picked up; it does not respawn at the carrier's base.

BatSwing and StumpDropped describe the intended interaction boundaries. They are design/interface names for future implementation, not a claim that RemoteEvents with these exact names already exist in the current place.

This document supplements, and does not replace, the Master Guide's S4 Stump Lifecycle and S5 Bats and Greedmark rules.

## 2. Source hierarchy and confidence

When values or rules differ, use this authority order:

1. Latest explicit owner decision.
2. Nugget Concept Master Guide v1.4, especially S4 and S5.
3. This detailed interaction reference.
4. Visual observations from the uploaded recording.
5. Engineering recommendations clearly labelled as recommendations.

### 2.1 What the recording shows

The supplied 61.8-second recording shows:
- players carrying large creature-like objects in a base-and-collect game;
- a bat being used during player-versus-player encounters;
- a large red circular boundary visible around a combat encounter;
- characters shown in knocked-down/ragdoll-like poses after encounters;
- continued movement and encounters around the bases and collection area.

The video is a visual reference for the feel and readability of the bat encounter. It does not expose source code, server settings, exact world coordinates, or the reference game's actual cooldown/range values.

The visible central countdown changes during the footage and appears to be a round/encounter timer. It is **not treated as proof of BatSwing cooldown**. The red circle is evidence of a visible combat boundary/range presentation, but its exact radius in studs cannot be measured reliably from the recording.

### 2.2 What is already approved in the Master Guide

The following are existing approved project rules, not guesses extracted from the video:

| Rule | Approved value/behavior | Master Guide |
|---|---|---|
| Bat cooldown | 3 seconds | S5 |
| Knockback | 10 metres, approximately 35 studs | S5 |
| Ragdoll | At least 1 second | S5 |
| Victim immunity | 3 seconds after a hit | S5 |
| New thief immunity | 2 seconds after pickup | S5 |
| Valid target | Any other eligible player visible to the attacker inside a valid biome area; stump carrying is not required | S5 / D42 |
| Valid area | Both players are inside valid biome areas; lobby and entrance strip are safe; entering a biome removes lobby immunity | S5 / D42 |
| Controls | One bat button on mobile; one key on PC | S5 |
| Attack geometry | Same range and cone on mobile and PC | S5 |
| Stump drop | Hit, death, leaving, or leaving map drops the stump where the carrier is; move to valid ground if needed | S4 |
| Stump state machine | Standing, Dropped, Held, Stored only | S4 |
| Theft count | Bat-hit drop becomes a theft when a different player picks it up; cap 3 | S4 |
| Death/disconnect | These drops are not thefts | S4 |

Do not change these values because a video looks faster or slower. Any tuning requires measured playtest evidence and an owner-approved decision under the Master Guide's tuning/change-control rule.

## 3. Player-facing behavior

### 3.1 Attacker

1. The attacker equips/uses their bat.
2. The attacker presses the bat action (mobile button or PC key).
3. The client immediately plays responsive local swing presentation if the project chooses to use prediction.
4. The client sends a BatSwing request to the server.
5. The server decides whether the swing is valid and whether it hits an eligible target.
6. The attacker sees the confirmed result through replicated character/stump state and optional impact feedback.

A client-side swing animation is presentation only. It does not prove a hit and must never decide that a stump has dropped.

### 3.2 Victim / optional stump carrier

1. The victim is another eligible player visible to the attacker within the valid biome area. The victim may or may not be carrying a stump.
2. A valid attacker hits them.
3. The server confirms the hit, applies the approved knockback/ragdoll response and starts the victim's 3-second immunity against all incoming bat attacks.
4. If the victim is carrying a stump (Held), the server drops that stump at the victim's hit-resolution position, corrected to valid ground if necessary.
5. If the victim is not carrying a stump, no stump transition occurs.
6. A later pickup by a different player after a bat-hit drop is processed by the normal S4 theft rules; a thief receives the 2-second immunity.

The victim does not lose a carried stump by having it silently returned to their base. If there was no carried stump, the hit still resolves but there is no stump drop.

### 3.3 Other players

Other players should see the same authoritative result:
- the victim is knocked down;
- the stump is no longer attached to the victim;
- the stump is present at the drop location;
- the stump can be picked up only through the server's normal pickup validation.

A client must not be able to create, move, claim, or award a stump by sending a fabricated notification.

## 4. BatSwing — intended request and server behavior

### 4.1 Meaning

**BatSwing** is the player's request to attempt one bat attack. It is not a client-declared hit.

The client sends an input request. The server checks the actual game state and determines whether a target was hit.

### 4.2 Client responsibilities

The client may:
- detect the player's bat input;
- play the local swing animation/sound for responsiveness;
- send a minimal swing request;
- display a server-confirmed hit or rejection response if the UI needs it.

The client must not:
- choose the authoritative victim;
- declare that a target was hit;
- apply authoritative ragdoll or knockback;
- detach or drop a stump;
- increment a stolen counter;
- set cooldown or immunity timestamps for the server.

The eventual request payload should be minimal. Do not send client-computed damage, stump identity, target ownership, drop position, or a claimed hit result. Whether an aim direction is needed must be decided from the existing input/camera and remote conventions during implementation.

### 4.3 Server validation

On every BatSwing request, the server should validate all relevant conditions using current server-side state:

1. **Sender identity:** use the Player supplied by Roblox's remote callback; never accept a client-supplied attacker identity.
2. **Character lifecycle:** attacker has a current, living character and required body/root components.
3. **Bat eligibility:** attacker is allowed to use the bat and is not in a state that blocks the action.
4. **Cooldown:** at least 3 seconds have elapsed since the attacker's last accepted swing, following the approved S5 rule.
5. **Location:** attacker is on the valid track beyond the entrance strip, not in the lobby or training area.
6. **Target eligibility:** target is another valid player within a biome area. Target does not need to carry a stump.
7. **Line of sight:** server verifies that the attacker has a clear line of sight to the target using a server-side obstruction check.
8. **Target lifecycle/state:** target has a valid current character and is not protected by the approved post-hit immunity window or another invalid state.
9. **Distance:** server-computed attacker-to-target distance is inside the configured approved bat range.
10. **Attack cone:** target is inside the approved forward attack cone, evaluated using server-observed character orientation/position and the project's chosen hit-query method.
11. **Rate/duplicate protection:** repeated or malformed requests cannot bypass cooldown or cause multiple hits from one accepted swing.

The Master Guide approves the range/cone concept, line-of-sight rule and knockback distance but does not provide a separate numeric attack-radius or cone-angle value in S5. Do not confuse the 35-stud knockback distance with attack range. The actual range and cone tuning values must be located in existing Config or explicitly decided before implementation.

### 4.4 Hit resolution

A successful hit is one server-authoritative transaction. The server should:
- identify the one eligible victim selected by the approved hit-query/target-selection rule;
- reserve/consume the attacker's cooldown so duplicate requests cannot resolve again;
- confirm the victim is still eligible at resolution time;
- start the victim's 3-second immunity against all incoming bat attacks;
- apply the approved knockback and ragdoll response;
- if the victim carries a stump, invoke the stump lifecycle transition to drop it; otherwise do not change stump state;
- publish the confirmed state change to clients.

If no eligible target is found, the server must not hit/ragdoll a player or change stump state. If a valid target is hit while not carrying a stump, the hit and victim immunity still apply, but no stump is dropped. Whether a miss consumes the full cooldown should follow the existing project contract or be decided explicitly; do not silently choose a new rule.

### 4.5 Multiple targets and simultaneous swings

S5 does not specify multi-target hits, target priority, or simultaneous-hit arbitration. These remain OPEN. Implementation must not accidentally hit every carrier in a large query volume. Define a deterministic target-selection rule before implementation (for example, nearest eligible target within the cone), then have the owner approve it if it changes gameplay behavior.

If two attackers attempt to hit the same carrier nearly simultaneously, the server must serialize/guard the victim's state transition so only one hit can successfully consume the carrier's current held stump. The second request must re-check state and be rejected if the target is already ragdolled or inside the 3-second victim immunity window. The target's stump-carry state is not a target-eligibility requirement under D42; if the target is no longer carrying a stump, a hit must not perform another stump transition.

## 5. Ragdoll and knockback response

### 5.1 Approved behavior

- The victim visibly enters a ragdoll/knocked-down state.
- Knockback distance target: 10 metres, approximately 35 studs, as stated in S5.
- Ragdoll duration: at least 1 second.
- The victim receives 3 seconds of bat immunity after being hit.

The 35 studs is the approved fling/knockback distance description. It is not the BatSwing detection radius.

### 5.2 Engineering requirements

The implementation must define:
- how the character enters ragdoll using the project's supported character/constraint/physics conventions;
- how the server controls or validates the gameplay-critical knockback;
- how the character returns to normal movement after the ragdoll window;
- how death, respawn, character replacement, and player departure interrupt cleanup;
- how a second hit is blocked during immunity/ragdoll;
- how client visuals remain responsive without trusting client physics as proof of a hit.

Character physics can be influenced by client network ownership. For gameplay-critical knockback, the server must apply/own the authoritative result using a safe network-ownership strategy and restore normal ownership/character behavior correctly. Inspect current project conventions before choosing implementation details.

Do not leave the character permanently ragdolled if a delayed callback runs after the character has respawned. Tie all temporary constraints, connections, and delayed work to the character's lifetime and clean them up on replacement/removal.

### 5.3 Feel and readability

The reference suggests a clear, readable knockdown rather than a subtle health/damage response. For Steal a Stump, the player should immediately understand:
- they were hit;
- their movement was interrupted;
- the carried stump is no longer attached to them;
- the stump is now on the ground and can be contested.

Animation, sound, particles, camera shake, hit markers, and UI details remain visual-design decisions owned by the owner/modeler. Engineering may connect approved assets/effects but must not create or redesign them under the current asset-ownership decision D38.

## 6. StumpDropped — intended event and lifecycle behavior

### 6.1 Meaning

**StumpDropped** is the confirmed notification that a stump has transitioned from Held to Dropped.

It should be treated as a server-originated state notification, not as a client command that can make the transition happen.

This name describes the intended event/interface boundary. It does not claim a RemoteEvent already exists with this exact name.

### 6.2 The critical drop-position rule

For a bat hit, the stump drops at the **victim carrier's position when the server resolves the hit**.

It must not:
- teleport to the victim's base;
- teleport to the attacker's position;
- return to the tree's original spawn point;
- remain attached to the ragdolled character;
- be destroyed and replaced with a different stump record.

The server should calculate a safe ground placement near the hit-resolution position. If the position is over a void, inside blocked geometry, or otherwise invalid, use the existing S4 valid-ground fallback/placement rules. Do not accept a client-provided CFrame as authoritative.

### 6.3 State transition

The expected bat-hit transition is:

**Held → Dropped**

The server must use the existing S4 stump state machine:
- Standing
- Dropped
- Held
- Stored

Do not introduce a parallel state such as KnockedOut, Stolen, or Respawning for the stump. A bat-hit drop is still the normal Dropped state; provenance/reason metadata can record why it dropped if the existing data contract supports it.

The transition should be atomic from the perspective of gameplay:
1. Verify the victim is the current holder of the stump.
2. Verify the stump is in Held state and linked to that carrier.
3. Detach it from the carry presentation/character.
4. Set its authoritative state to Dropped.
5. Set its world position to the validated drop position.
6. Clear the holder reference and update pickup availability.
7. Replicate the updated state and publish StumpDropped.
8. Ensure a second request cannot drop the same stump again.

Do not yield between the final eligibility check and the critical state mutation unless the existing architecture provides transaction/locking protection.

### 6.4 Bat-hit drop versus other drop reasons

S4 also drops a stump when the carrier dies, leaves the game, or leaves the map. Those are not all thefts.

The system must distinguish the drop reason for bookkeeping:

| Drop reason | Drop location | Counts as a theft immediately? |
|---|---|---|
| Bat hit | Carrier's hit-resolution location, corrected to valid ground | No. Theft increments only when a different player picks it up. |
| Death | Carrier's location, corrected to valid ground | No |
| Player disconnect | Drop the undelivered Held stump into the world at the last valid carrier position / approved fallback | No |
| Leaves map / out of bounds | Existing S4 out-of-bounds recovery rule | No |

For a bat-hit drop, if a **different player later picks up** that stump, the stolen counter increases, capped at 3, according to S4. The hit itself does not increment the counter. A pickup by the same former carrier is not a theft. The existing S4 rule also grants a new thief 2 seconds of bat immunity after pickup.

### 6.5 Pickup after drop

A dropped stump is not automatically assigned to the attacker. It becomes available for a later valid pickup through the normal stump pickup path.

The pickup handler must continue to validate:
- stump exists and is in Dropped state;
- player is eligible and has an empty carry slot;
- player is close enough according to the server-side pickup distance check;
- player is not ragdolled;
- stump has not already been picked up by another player;
- any approved immunity/state rules are satisfied.

The attacker may pick it up, the former carrier may recover it if allowed by the existing rules, or another player may contest it. The video does not establish a special attacker-only claim, so none is added here.

## 7. StumpDropped notification contract

The server should publish the state change only after the authoritative stump transition has succeeded.

The eventual payload should contain only the information clients need to render the result, such as:
- stable stump identifier;
- new state (Dropped);
- server-approved world position;
- drop reason (for presentation/debugging, if the shared contract permits it);
- optional revision/version to ignore stale updates.

This is a proposed contract, not an approved final remote schema. Reuse the project's existing networking wrapper, naming conventions, and replicated-state approach after inspecting them. Do not create duplicate remotes if an equivalent channel already exists.

Clients may use the notification to:
- stop showing the stump attached to the carrier;
- display/update the stump at the replicated drop position;
- play approved local presentation;
- refresh pickup prompts when the stump is in range.

Clients must not treat the notification as authority to award ownership, increase theft count, or change persisted inventory. The server performs those operations through the existing stump lifecycle and pickup logic.

A client must never be allowed to fire a StumpDropped notification to the server to force a drop. If a bidirectional RemoteEvent is used for other purposes, the server must reject client-originated drop claims and still run its own validation.

## 8. Red circular range indicator and attack geometry

The video visibly shows a large red circular boundary around an encounter. This is a useful presentation reference for making the combat area/range understandable.

What is supported:
- a visible circular boundary/range cue appears in the footage;
- the approved Steal a Stump design already specifies a bat range and forward cone;
- mobile and PC must use the same gameplay range and cone.

What is not established by the footage:
- exact radius in studs;
- whether the ring represents attack radius, safe-zone boundary, duel arena, or another game-specific boundary;
- exact cone angle;
- whether the ring is always visible or only during an attack/encounter.

Therefore:
- Do not copy an assumed radius from the screen image.
- Do not use the ring's visual diameter as the server hitbox.
- Do not make a client-only ring authoritative.
- During implementation, confirm whether the owner intends this ring to visualize the BatSwing attack range, the valid combat area, or both.
- If approved, make the visual indicator communicate the server-configured range and ensure it does not imply hits are possible through walls/obstacles if the final hit-query rules disallow them.

The numeric attack range and cone angle remain OPEN until found in approved Config or decided by the owner. The 35-stud knockback is not a substitute for those values.

## 9. Security, authority, and abuse resistance

The server owns:
- accepted swing timestamps/cooldowns;
- attacker and victim eligibility;
- target selection and hit result;
- ragdoll and knockback initiation;
- stump holder/state/position;
- drop reason and provenance;
- stolen counter and its cap;
- immunity windows;
- pickup eligibility and resulting new holder.

The client is an input device and presentation layer only.

Every BatSwing request must be validated for type/shape, player state, valid area, finite positions, cooldown, target eligibility, distance, cone, and rate. Do not trust client-reported target, hit, distance, CFrame, or physics result.

Gameplay-critical dropped stump physics should not be client-owned in a way that permits a carrier/attacker to spoof its position or pickup. Use the project's established server ownership/validation approach for the stump object.

## 10. Lifecycle and edge cases

The implementation and tests must consider:

- attacker leaves during or immediately after a swing;
- victim leaves during ragdoll;
- victim dies or respawns during the ragdoll window;
- stump is destroyed/invalidated before hit resolution;
- carrier is hit at nearly the same time as death/out-of-bounds cleanup;
- two attackers swing at the same carrier in the same short window;
- a victim is hit again while immune;
- a player attempts to pick up the stump before the drop is fully replicated;
- dropped stump is near a wall, base boundary, slope, or invalid ground;
- player has no valid character/root part;
- target is carrying no stump or a stump that is not stealable;
- attacker is in lobby/training/entrance strip;
- target is outside the valid combat area;
- a stale StumpDropped update arrives after a newer pickup/state transition;
- a delayed ragdoll cleanup callback runs after character replacement.

All temporary connections, constraints, delayed tasks, and per-player state must be cleaned up at the correct player/character/stump lifetime. Duplicate drop calls must be idempotent and must not duplicate a stump.

## 11. Required future test matrix

Tests must be labelled MOCK, STUDIO, or LIVE. A mock pass does not prove real network ownership, replication, or mobile latency.

| Test | Expected result |
|---|---|
| Eligible visible player hit inside valid range/cone and biome | One confirmed hit; victim receives 3-second immunity; if carrying a stump it drops at victim's hit position |
| Carrier hit outside range | No hit, no ragdoll, no stump drop |
| Carrier outside attack cone | No hit, no ragdoll, no stump drop |
| Eligible non-carrier targeted inside biome/LOS | Hit resolves; victim receives immunity; no stump transition |
| Target or attacker in lobby/entrance strip/outside biome | Bat hit rejected; lobby immunity is lost immediately on biome entry |
| Attacker swings again before 3 s | Rejected by server cooldown |
| Hit victim targeted during 3-second immunity, including while not carrying a stump | Rejected |
| Knockback/ragdoll | Approximately 35-stud approved fling behavior; ragdoll lasts at least 1 s |
| Ground placement blocked/invalid | Stump is moved to a valid nearby ground position using S4 fallback |
| Bat-hit drop then another player picks up | Stolen counter increments once, capped at 3; new thief receives 2 s immunity |
| Bat-hit drop then same former carrier picks up | Not counted as theft |
| Death drop | Stump drops under S4 lifecycle; not counted as theft |
| Disconnect drop | Undelivered Held stump drops into the world under D96; not counted as theft |
| Two attackers target one carrier simultaneously | At most one successful Held → Dropped transition |
| Repeated/fabricated client drop request | Cannot force a stump state change |
| Character respawns during ragdoll | Old cleanup does not affect new character |
| Late client/stream-in | Current stump state and position are shown correctly |
| Mobile input | One bat button; same server rules as PC |
| PC input | One key; same server rules as mobile |
| Representative mobile performance | No unacceptable frame/replication spikes from ring, ragdoll, or stump state updates |

## 12. Open decisions — do not guess

These details are not numerically or behaviorally defined by the video or current S4/S5 text, or remain open after D42:

1. Exact BatSwing detection radius (studs), separate from knockback distance.
2. Exact forward cone angle.
3. Whether a missed swing consumes the full 3-second cooldown.
4. Which target wins when multiple eligible players are inside the cone.
6. Exact red-ring meaning, visibility rules, and appearance.
7. Exact ragdoll implementation and recovery animation.
8. Whether knockback is a fixed displacement, impulse/velocity target, or bounded physical fling, while preserving the approved 10 m target.
9. Exact StumpDropped payload and whether it is a RemoteEvent, state replication, or existing networking wrapper signal.
10. Whether the drop position uses the carrier's root position, ground-projected root position, or a nearby clear point; the invariant is that it is near the carrier's hit location, not a base/attacker/old-tree teleport.
11. Whether a stump can be picked up immediately during the victim's ragdoll window by another player (the carrier is ragdolled and cannot pick it up while ragdolled; global pickup timing needs confirmation if it matters).

Resolve these through existing code/config inspection and explicit owner decisions where they change gameplay.

## 13. Implementation boundaries and sequence

Before writing code:

1. Read Master Guide v1.4 S3, S4, S5, S6 and the current remote/data sections.
2. Inspect current scripts, remotes, stump state machine, carry attachment, pickup path, character lifecycle/ragdoll support, and Config.
3. Confirm whether BatSwing or StumpDropped interfaces already exist under different names.
4. Locate approved range/cone values. If absent, ask the owner rather than inventing them.
5. Map the smallest implementation plan and affected files.
6. Keep server hit validation and stump state transition authoritative.
7. Reuse the existing stump drop function for bat hits where possible; do not create a competing drop implementation.
8. Test first with isolated/mock data, then Studio instances and multiple clients where supported.
9. Inspect fresh Output and verify the actual stump position/state after each hit.
10. Record unrun live/network/mobile checks as SKIP or UNVERIFIED.

Do not publish, modify production configuration, or use real player data as part of this design work.

## 14. Acceptance criteria

The feature may be considered design-complete only when open decisions are resolved. It may be considered implemented only when code and interfaces exist. It may be considered verified only when evidence demonstrates:

- valid BatSwing requests are accepted and invalid requests rejected;
- cooldown, range, cone, biome area, line of sight, general player-target eligibility and immunity are enforced server-side;
- victim receives the approved ragdoll and knockback response;
- carried stump transitions exactly once from Held to Dropped;
- drop location is the victim's hit-resolution location, safely grounded;
- stump does not return to base or original tree on a bat hit;
- a different player's later pickup increments theft provenance once under S4;
- same former carrier pickup and death/disconnect drops do not count as theft;
- all clients converge on the same stump state and position;
- mobile and PC use the same server combat rules;
- character/player/stump cleanup is safe under respawn, disconnect, and simultaneous events.

---

## Change-control note

This is a design and engineering reference, not proof of implementation. The Master Guide v1.5 remains authoritative for the approved 3-second attacker cooldown, 10 m (~35 stud) knockback, minimum 1-second ragdoll, 3-second victim immunity, 2-second thief immunity, any-visible-player targeting inside biomes, line-of-sight validation and the lobby safe zone. Exact attack radius/cone values and the red ring's precise meaning remain open unless confirmed in current Config or by the owner.

No Roblox scripts, visual assets, live settings, production data, or published place are changed by adding this document.
