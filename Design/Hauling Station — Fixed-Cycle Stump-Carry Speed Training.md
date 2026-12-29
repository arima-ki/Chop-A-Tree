---
title: Hauling Station — Fixed-Cycle Stump-Carry Speed Training
tags:
  - design
  - hauling
  - training
  - speed
created: 2026-12-18
status: owner-approved progression direction; six-level value table not present in repository; implementation unverified
source: owner instructions through 2026-12-21 and Nugget Concept Master Guide v1.4
---

# Hauling Station — Fixed-Cycle Stump-Carry Speed Training

> [!important] Owner override — 2026-12-21
> Master Guide v1.4 and Decision D51 supersede the former five station tiers plus separate eight-level Run Multiplier model described in the historic sections below.
>
> **Current approved contract:**
> - One completed haul cycle is exactly **1.0 second**. This interval is fixed and cannot be upgraded.
> - One integrated permanent speed progression has a maximum of **6 upgrade levels**.
> - Run Multiplier and Speed Points are not a separate progression track from the hauling station's upgrades.
> - Upgrades affect the player's ordinary movement speed, progression/haul output and carrying movement. The real stump's carry slow-down still applies.
> - Owner states the six upgrade prices are final, but the repository does not contain the exact final six-row price/output table. The older five-station and eight-level tables below are **superseded and must not be used for Config, purchases or live implementation**.
> - The existing one-second cycle examples remain useful as presentation/history only. The exact six-level reward amounts, costs, movement-speed curve, carry-speed formula and interaction with paid speed products must be transcribed from the owner's final source before implementation.
>
> The detailed material below preserves the 2026-12-18 reference-video analysis and older design model for provenance. Use it only where it does not conflict with the D51 override. It is not a current price table or a complete implementation specification.



> **Status:** Design reference only. This document records the owner's 2026-12-18 direction for the hauling station. It is not evidence that a hauling station, TrainingService, animation, or upgrade UI exists in the current Roblox place.
>
> **Authority:** The owner's latest explicit directions control this new interaction design. Master Guide v1.3 remains authoritative for the existing station tiers, Run Multiplier values, Speed Points (SP) model, saved fields, and WalkSpeed formula unless a later owner decision explicitly changes them.

## 1. Purpose

The Hauling Station is the player's dedicated way to train and permanently increase movement speed.

It is **not a treadmill**. The player does not run, walk, or take steps on a moving belt. The station holds the character in one fixed training position while the character continuously performs a stationary stump-carry pose.

The training rhythm is fixed:

- **One completed haul cycle = exactly 1.0 second.**
- The cycle never becomes 3, 4, or more seconds at higher levels.
- The cycle never becomes shorter as an upgrade reward.
- Upgrades increase the amount of Speed Points awarded by each one-second haul.
- Training awards speed progression only. It grants no coins, stumps, Branches, specimens, or other items.

The action stays consistent: one haul every second; stronger upgrades make each haul more productive.

## 2. Evidence and source separation

### 2.1 Direct observations from the supplied reference video

The 34-second owner-supplied video shows a treadmill reference with a floating reward label and an upgrade board. These reward amounts are readable:

| Video state | Visible reward text | Hauling Station label |
|---|---:|---:|
| Initial example | +2/step | **+2/haul** |
| Upgraded example | +30/step | **+30/haul** |
| Max-level example | +3,000/step | **+3,000/haul** |

The footage also shows an upgrade board presenting a current level, a next level, and a maximum-level state.

The recording is a rapid upgrade sequence. It does not show every intermediate level, every price, or a complete reward table. Missing levels and costs are not invented here.

### 2.2 Explicit owner direction

The owner has specified:

1. Replace the treadmill action with a hauling station.
2. Lock the player at an idle position.
3. Show the player continuously carrying a stump while training.
4. Keep each completed carry/haul cycle at exactly one second.
5. Never make the cycle take longer as progression increases.
6. Increase the amount of speed earned per second through upgrades.
7. Change the visible unit from /step to /haul.

These are the required player-facing behaviors for the new station design.

### 2.3 Existing approved project rules retained from Master Guide v1.3

The current Master Guide already defines hauling as a speed-training system:

- One station per player; the player starts training at their own station and leaves to stop.
- Station output is SP per second, calculated from station rate and the effective training multiplier.
- SP are permanent and saved in the player profile.
- Training sessions themselves are not saved.
- Training grants speed only, never coins or items.
- WalkSpeed is derived from accumulated SP by the approved formula and is server-capped at 48.
- Carry slow-down still applies on top of the trained WalkSpeed.
- The effective training multiplier is the larger of the earned Run Multiplier and the active paid speed tier. They do not compound.
- Bat attacks cannot hit a player while that player is training.

This design changes the training presentation and defines the one-second haul unit. It does not silently replace the approved economy model.

## 3. Player-facing visual concept

### 3.1 Main visual

The station communicates **carrying weight in place**, not running for distance.

- The player stands at a fixed station interaction point.
- The character holds a stump in a stationary carry pose.
- The character does not walk forward, run in place, or move along a belt.
- There is no treadmill belt and no step counter.
- The carry pose remains active for the entire training session.
- The stump shown in the pose is a training visual, not a real collectible stump in the player's inventory.

The station model, character animation, stump visual, materials, and effects remain owner/modeler visual-asset work under D38. This document defines gameplay behavior and technical presentation only; it does not authorize ChatGPT to create, import, move, or alter visual assets.

### 3.2 Reward label

A world-space reward label is visible above or near the active station/player, matching the role of the floating treadmill reward label in the reference footage.

The unit is always:

**+<amount>/haul**

Examples copied from the visible reference reward amounts:

~~~text
+2/haul
+30/haul
+3,000/haul
~~~

The number represents Speed Points awarded for one completed one-second haul under the displayed effective rate. It is not studs, Roblox WalkSpeed, distance, or a number of physical steps.

The label updates when the station tier or effective multiplier changes. It must not imply that a haul is faster than one second.

### 3.3 Upgrade board

The upgrade board preserves the reference video's easy-to-read structure:

~~~text
          HAULING STATION

       WOODEN  ->  IRON

       CURRENT: +1.00/haul
          NEXT: +2.50/haul

       UPGRADE: 36,000,000 COINS
~~~

This is a layout example, not a claim that every player's first multiplier is x1. The actual current and next values must be calculated from that player's station tier and effective Run Multiplier.

Station tiers use the approved project names: Wooden, Iron, Amethyst, Diamond, and Celestial. Run Multiplier upgrades remain a separate progression track under the approved shop design. The station board must not confuse a station-tier purchase with a Run Multiplier purchase.

At the final station tier, the board displays a clear **MAX** state and disables the station-tier upgrade action. It must not show a purchase prompt for a nonexistent next tier.

### 3.4 Mobile display hierarchy

For mobile readability, prioritize:

1. Current reward per haul.
2. Current station tier and next station tier.
3. Next upgrade cost.
4. MAX state when applicable.

The reward text must remain readable without covering the character, carried stump, or upgrade interaction. Avoid a large popup every second. A small repeatable feedback pulse is sufficient; persistent text is the primary indicator.

## 4. Exact one-second haul cycle

The one-second interval is a fixed design rule, not an upgradeable statistic.

| Elapsed training time | Completed hauls | Reward event |
|---:|---:|---|
| 0.00 s | 0 | Training pose begins; no haul reward yet |
| 1.00 s | 1 | Award one haul |
| 2.00 s | 2 | Award the second haul |
| 3.00 s | 3 | Award the third haul |
| 10.00 s | 10 | Award ten completed hauls |

A player who stops at 0.99 seconds has not completed a haul and receives no reward for that incomplete cycle. A player who completes 1.00 second receives one reward.

If server scheduling is delayed, the server calculates completed one-second intervals from authoritative elapsed time. It must not award duplicate cycles or lose completed intervals because a scheduled callback ran late.

No upgrade changes the 1.0-second interval. Higher levels increase only the SP awarded per completed interval.

## 5. Reward calculation and progression model

### 5.1 Existing project formula

The superseded v1.3 model defined:

**SP per second = station rate × effective training multiplier**

With a fixed one-second haul:

**SP per haul = station rate × effective training multiplier**

The expressions have the same numeric result because one haul is exactly one second long.

The server calculates the result. The client never chooses or sends the SP amount.

### 5.2 Existing approved station tiers

The existing approved station table remains the economy baseline:

| Station tier | Base station rate | Approved price |
|---|---:|---:|
| Wooden | 1 SP/s | Free |
| Iron | 2.5 SP/s | 36 million coins |
| Amethyst | 6 SP/s | 300 million coins |
| Diamond | 15 SP/s | 3 billion coins |
| Celestial | 40 SP/s | 24 billion coins |

Because the haul cycle is one second, these base rates are numerically 1, 2.5, 6, 15, and 40 SP per haul before the effective multiplier.

Station tiers are bought in order. A player cannot purchase a later tier while skipping a required prior tier.

### 5.3 Existing approved earned Run Multiplier

The older, superseded v1.3 model defined eight earned levels:

| Earned level | Total multiplier |
|---:|---:|
| Starting level (level 0) | x1.00 baseline |
| 1 | x1.25 |
| 2 | x1.5 |
| 3 | x2 |
| 4 | x2.5 |
| 5 | x3 |
| 6 | x4 |
| 7 | x5 |
| 8 | x6 |

The approved price table remains in Master Guide v1.3 section 5.9. This design does not retune those prices.

### 5.4 Effective multiplier and paid speed tier

The effective multiplier is the **larger** of the player's earned Run Multiplier total and the active paid speed tier.

It is not the earned multiplier multiplied by the paid multiplier. The approved paid ceiling is x8. The paid product changes training gain only; it does not directly set WalkSpeed or change the one-second haul interval.

### 5.5 Worked examples from the current project rate table

These historical examples demonstrate the superseded v1.3 formula, not the current D51 integrated six-level progression:

| Station | Effective multiplier | SP per completed haul |
|---|---:|---:|
| Wooden | x1.00 | 1 |
| Wooden | x1.25 | 1.25 |
| Iron | x2.00 | 5 |
| Diamond | x6.00 | 90 |
| Celestial | x8.00 active paid tier | 320 |

Fractional output must be preserved by the server's SP accounting. The UI may format a number for readability, but rounding the text must never change the amount awarded.

### 5.6 Important distinction about the video examples

The reference video visibly shows +2, +30, and +3,000. Those values are preserved as the requested reference reward examples and as the source for the new /haul unit.

They are **not** a complete Steal a Stump upgrade table. The currently approved Steal a Stump station rates are 1, 2.5, 6, 15, and 40 SP/s, with a separate Run Multiplier. The video examples must not be hard-coded over the current Config values without a separate owner-approved economy decision.

If the owner later chooses to replace the current rate table with a new +2 → +30 → +3,000 progression, that is a separate numerical economy revision. It needs a complete level/rate table, prices, pacing simulation, and recorded decision before implementation.

## 6. How trained SP becomes movement speed

The station does not directly add a fixed amount to Roblox WalkSpeed. It earns permanent SP, and the existing approved formula converts total SP into WalkSpeed:

~~~text
WalkSpeed = 16 + 32 × SP / (SP + 40,000)
~~~

- Base WalkSpeed is 16 when SP is 0.
- More SP increases WalkSpeed smoothly.
- The formula approaches 48 but never reaches it mathematically.
- The server enforces the hard cap of 48.
- Existing stump carry slow-down applies on top: speed × (1 − 0.04 × stump tier).

The training prop is visual only. It must not be counted as a real carried stump and must not apply the real stump's carry slow-down during training.

This preserves the distinction between earning permanent speed progression and applying movement modifiers. The final D51 integrated six-level formulas are still required.

## 7. Player interaction flow

### 7.1 Start training

1. The player walks to their own hauling station in the lobby.
2. The player uses the station interaction. The existing PC interaction is E; mobile must expose an equivalent touch-friendly interaction.
3. The client sends a start-training request. It does not send an SP amount, multiplier, station tier, or reward claim.
4. The server verifies station ownership, lobby/station distance, character validity, and that the player is not in an incompatible state.
5. The server starts one training session, locks the character at the fixed interaction point, and starts the stationary stump-carry pose.
6. The world-space reward label displays the current server-calculated SP per haul.

### 7.2 Training

1. The character remains in the fixed idle carrying position.
2. The carry pose remains active; no walking or running occurs.
3. Every completed 1.0-second interval awards one haul using the current station rate and effective multiplier.
4. The server adds the awarded SP to the player's permanent profile value.
5. The server recalculates the player's movement speed from total SP.
6. The UI continues to show the current +SP/haul rate.

The reward is granted by the server, not by an animation marker or a client-side timer. An animation can communicate the action, but cannot decide whether a reward was earned.

### 7.3 Stop training

- The player uses the station's Leave action.
- The client requests a stop; the server ends the session.
- The carry pose and temporary training stump are removed.
- The character is released from the station lock.
- Normal movement is restored from the server's current SP-based WalkSpeed and applicable gameplay modifiers.
- All SP from completed hauls remains earned.

Training also ends safely if the character dies, is replaced, the player disconnects, or the station/session becomes invalid. The exact completed-haul boundary is respected; incomplete time is not granted.

## 8. Stump handling during training

The stump shown during training is a **temporary training prop**.

It is not:

- A world stump with an S4 lifecycle state.
- A collectible in the player's inventory.
- A stump picked up from a tree.
- A stored specimen.
- A stump eligible for theft or StumpDropped.
- A stump that can be converted into a Branch.
- An item that can be saved or duplicated.

The player does not need to own a real stump to train. The visual training stump is attached for the stationary carry pose and removed when training ends.

This separation avoids mixing the training loop with the real stump lifecycle (Standing, Dropped, Held, Stored). It also avoids allowing a player to hide, duplicate, or change ownership of a real stump by entering training.

The existing S5 rule already prohibits bat attacks against a player while training. The training interaction must not create a loophole that lets a player carry a real stealable stump into a protected training state.

## 9. Server authority and technical contract

### 9.1 State ownership

| Value/state | Authority | Persistence |
|---|---|---|
| Active training session | Server | Not saved |
| Station tier | Server | Saved as stationTier |
| Earned Run Multiplier level | Server | Saved as runMultiplierLevel |
| Total Speed Points | Server | Saved as sp |
| Effective multiplier | Server calculation | Derived from earned and active paid tier |
| WalkSpeed | Server-controlled result | Recomputed from SP and current movement modifiers |
| Training stump visual | Temporary presentation | Not saved |
| Reward label | Client display of server state | Not saved |

### 9.2 Remote behavior

The existing design already names StartTraining and StopTraining. Keep these interfaces or extend them only after checking the actual Net implementation.

**StartTraining request:** identify the intended station/session only if needed by the established remote contract. The server resolves the player's identity, station ownership, distance, tier, current multiplier, and reward rate itself.

**StopTraining request:** asks the server to end the caller's active training session. It cannot stop another player's session.

**Server-to-client display update:** sends the calculated current reward, station tier, and training state for display only. The client cannot return a modified reward.

Every request passes through Net validation and rate limiting. Repeated start requests must not create parallel sessions or duplicate one-second reward schedulers.

### 9.3 Validation rules

At minimum, the server checks:

- Request sender is the player being trained.
- Station belongs to that player.
- Player is in the lobby and within the station's interaction range.
- Character, Humanoid, and root are present and valid.
- Player is alive and not ragdolled or otherwise unable to train.
- Player has no incompatible active training session.
- Station tier and multiplier values come from server-owned profile/config.
- The session remains active at the time each haul is awarded.
- Only completed one-second intervals are rewarded.
- SP is finite, non-negative, and within valid numeric limits.
- Duplicate or spammed remote calls do not create multiple sessions or extra rewards.

The client never supplies the amount to award, the new total SP, the station price, or the resulting WalkSpeed.

### 9.4 Movement lock and cleanup

The character remains at a fixed station position during training. Implementation must use a reversible, tested movement lock rather than repeated client teleports or a permanent character anchor.

One cleanup path releases the movement lock and destroys the temporary training visual on:

- Normal Leave action.
- Death.
- Character respawn/replacement.
- PlayerRemoving.
- Invalid/destroyed station.
- Server-side cancellation or failed session validation.

Cleanup must be idempotent: running it twice must not duplicate rewards, leave the player frozen, or destroy unrelated character/stump objects.

### 9.5 Timing and performance

- Use a server-owned one-second cycle.
- Do not run per-frame work for training rewards.
- Do not trust client clocks or local countdowns.
- Use authoritative elapsed time to resolve completed cycles if the server scheduler is delayed.
- Do not create multiple reward loops for one player.
- Cancel scheduled work when the session ends.
- Avoid logging or sending analytics every second. Record meaningful session events or aggregated totals instead.

## 10. Mobile and PC behavior

The reward rule is identical on both platforms.

| Behavior | PC | Mobile |
|---|---|---|
| Start | Existing E interaction | Touch-friendly station prompt/button |
| While training | Fixed carry pose; movement locked | Same |
| Reward interval | Exactly 1.0 s | Exactly 1.0 s |
| Reward amount | Server-calculated | Same server-calculated amount |
| Stop | Leave action | Touch-friendly Leave action |
| Upgrade display | Same station tier, price, and reward | Same information, compact layout |

No platform receives a different haul duration, multiplier, attack rule, or reward formula.

## 11. Modeler handoff and integration boundary

The owner/modelers create and place the station model and visual components. Engineering connects gameplay code after the delivered model is inspected.

Before implementation, the delivered model should expose or agree on stable references for:

- The station model root.
- The fixed character interaction/pose anchor.
- The interaction prompt location.
- The reward-label attachment point.
- The upgrade-board display area.
- Any approved animation attachment or alignment reference.

These names are proposed integration needs, not existing instance names. Do not write code against guessed hierarchy names. Inspect the delivered model and agree on its actual hierarchy/attributes first.

The station belongs in front of the player's own base in the lobby, consistent with the approved world concept. It must not be placed on the combat track or inside a biome.

## 12. Acceptance criteria and test plan

No hauling-station runtime tests are claimed by this document. These are required after implementation.

### MOCK tests

- A valid active session grants one haul per completed 1.0-second interval.
- A session stopped before 1.0 seconds grants no incomplete haul.
- A session stopped after N completed intervals grants exactly N hauls.
- Station rate × effective multiplier produces the expected SP reward.
- Fractional SP are preserved.
- The effective multiplier uses max(earned, paid), not multiplication/stacking.
- Duplicate StartTraining requests do not create duplicate sessions.
- Invalid station ownership, distance, state, or arguments are rejected.
- Client-supplied reward amounts are ignored/rejected.
- Stop and cleanup are safe when called repeatedly.
- A training visual never enters the real stump state machine or inventory.

### STUDIO tests

- Player enters their own station and is visibly locked in the fixed carry pose.
- The player does not move along a belt or run in place.
- The displayed label uses /haul, not /step.
- The first reward arrives at exactly one completed one-second interval.
- Every later interval remains one second at all station and Run Multiplier levels.
- Upgrading increases the calculated amount per haul without changing interval length.
- MAX disables further station upgrades.
- Leave restores normal movement and retains earned SP.
- Death, respawn, and disconnect cleanup do not leave a frozen character.
- Two or more players can train at their own stations without state overlap.
- Training is unavailable to players who do not own the target station.
- A training player is protected from bat attacks in accordance with S5.
- The temporary training stump is never treated as a real held stump.
- Mobile touch interaction and low-end phone performance are verified.

### LIVE-ONLY checks

Real profile persistence, server restart behavior, and cross-server session behavior require a separately approved isolated test batch. No production profile or production DataStore may be used for debugging. This design authorizes no live test, purchase, publication, or production configuration change.

## 13. Open reconciliation items

1. **Video amount curve vs approved game rates.** The video shows +2, +30, and +3,000 per step, while Master Guide v1.3 currently approves station base rates of 1, 2.5, 6, 15, and 40 SP/s. The label conversion is clear; replacing actual economy rates is not silently assumed.
2. **Displayed number formatting.** Calculations must preserve fractional SP. Decimal places and abbreviated notation are presentation choices to verify on the baseline phone.
3. **Exact model hierarchy.** Final anchor names depend on the owner/modeler's delivered station model.
4. **Animation asset.** The stationary stump-carry animation and any visual effects must be supplied/approved by the owner/modeler; their creation is not part of this engineering document.

## 14. Implementation sequence

1. Inspect current Config, Net, Data, Loader, player lifecycle, character movement, and any existing TrainingService code.
2. Inspect the delivered hauling-station model and agree on stable hierarchy/anchor names.
3. Confirm the relationship between the video reward samples and approved SP rate table before economy retuning.
4. Implement the smallest server-authoritative TrainingService integration, reusing existing architecture.
5. Add the reversible station movement lock and temporary training-stump presentation hook.
6. Add or adapt the /haul reward label and station upgrade presentation using server snapshots.
7. Run MOCK tests first, then Studio single-player and multi-client tests.
8. Inspect fresh Output, movement restoration, save/load behavior in an isolated test environment, and mobile performance.
9. Update the Master Guide and decision records only after the owner accepts the final numeric reconciliation and implementation evidence is available.

## 15. Current implementation status

| Area | Status |
|---|---|
| Existing S11 speed-training design | Defined in Master Guide v1.3 |
| Five station tiers and base rates | Defined in Master Guide v1.3 |
| Eight-level earned Run Multiplier | Defined in Master Guide v1.3 |
| Permanent SP and WalkSpeed formula | Defined in Master Guide v1.3 |
| Stationary stump-carry training pose | Newly specified here; not implemented |
| Fixed 1.0-second haul cycle | Newly specified here; not implemented or runtime-verified |
| /haul reward label | Newly specified here; not implemented |
| Upgrade-board visual integration | Not implemented; modeler asset not yet delivered |
| TrainingService runtime behavior | Not verified in the current place |
| MOCK/STUDIO/LIVE hauling tests | Not run |

**Bottom line:** The player stands still at their own station, visibly carrying a training stump. Every completed second is one haul. Each haul awards the current server-calculated SP rate, displayed as +N/haul. Upgrades increase the SP earned per haul; they never change the one-second cycle.
