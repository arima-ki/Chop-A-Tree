---
title: Pet and Egg System Engineering Readiness
tags: [pets, eggs, inventory, rng, persistence, multiplayer, engineering]
created: 2026-12-25
updated: 2026-12-28
status: approved-design; implementation-readiness-remaining
---

# Pet and Egg System Engineering Readiness

## Purpose

This document defines engineering acceptance requirements for the ordinary Egg Shop and pet system. D75 now approves the six ordinary egg price bands and personal hourly stock chances, all 30 pet species/rarities/passives, hatch odds and bonus-trait calculations. Those are design decisions only: selecting one exact fixed price in each band, shop UI, pet models, and several inventory/equip rules remain open. No implementation or runtime evidence is implied.

## 1. Approved design and remaining inputs

**Approved by D75:**
- Six ordinary Egg Shop categories and rarity mappings.
- Existing Coins wallet only; no separate egg currency.
- Each egg's price band and independent per-player hourly stock probability.
- Personal stock persistence, one pending unit per tier, non-expiring stock and server-UTC checkpoint rules.
- All 30 ordinary pet species and their rarity assignments.
- Egg hatch probabilities, signature passives, passive check/cooldown/effect values.
- Bonus-trait rules and probabilities, maximum two passives per pet and per-egg combined two-passive calculations.
- The four bonus-trait definitions and per-rarity chance of receiving any bonus trait are approved. The selection weights among Quickened, Focused, Resonant and Lasting are not specified in the approved PDF and must be decided before producing complete final-outcome odds.
- Paid-random odds disclosure and PolicyService eligibility boundary.

**Still required before implementation:**
- Choose one exact fixed coin price within each approved price band.
- Define the eligible bonus-trait pool and exact selection weights per compatible trait, then calculate complete final hatch outcomes (pet with no bonus trait or with each compatible trait) so the disclosed outcome table totals 100%.
- Decide maximum equipped pets, pet inventory capacity/overflow and duplicate-pet handling.
- Define exact hatch presentation/duration without creating or implementing visual assets.
- Define the mutation-passive pre-growth target state and how later passive-applied mutations are recorded in the Tree Index.
- Obtain owner/modeler-supplied pet/egg models, rigs, icons and animations, then validate them after delivery.
- Obtain separate owner approval for Egg Shop UI layout, prompts and presentation.
- Inspect the existing Data profile and plan any required schema additions/migration before changing saved data.

The Bloodmoon Egg and its event-pet content/acquisition remain separate and OPEN under D74. Do not copy ordinary egg values into Bloodmoon.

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

The client requests a hatch; it does not choose the stock, price, pet, rarity, passive or outcome.

Server flow:
1. Identify the Player from the remote callback.
2. Check that the profile is loaded and usable.
3. Validate the egg key against the approved server catalogue.
4. Validate the player's own pending stock unit; another player's stock is irrelevant.
5. Validate the saved last-evaluated UTC hour so reconnecting/server-hopping cannot reroll the same checkpoint.
6. Query `PolicyService:GetPolicyInfoForPlayerAsync(player)` on the server inside `pcall`, cache the result for that player/session, and honor `ArePaidRandomItemsRestricted`. If restricted, hide/disable the purchase interaction and reject any server hatch request with a clear unavailable message. If policy retrieval fails, fail closed until a valid result is available.
7. Validate the selected fixed price (inside its approved D75 band), affordability and inventory capacity.
8. Apply per-player rate limits.
9. Use one recoverable transaction for Coins deduction, stock consumption, server-side pet roll, unique pet record and hatch result. It must not debit Coins without granting the result or grant a pet without applying the approved cost.
10. Commit or durably reserve the operation so a retry returns the original result rather than creating a second hatch.
11. Replicate the server-confirmed result to the client.

Before the player spends Coins, disclose the egg's exact stock probability and all possible final pet outcome percentages. Final outcomes must include no-bonus and each compatible bonus-trait variant once selection weights are defined. If duplicate pets or owned-outcome exclusions are used, recalculate remaining outcome odds for that player before each purchase. Provide a clearly labelled **Odds** or **Details** control on each purchase/hatch surface. The display and server roll must use the same source table; each complete final-outcome table must sum to 100%. A stock roll only determines availability, not which pet hatches.

Coin Developer Products can supply the same Coins wallet, so ordinary egg hatching is a Paid Random Item. It must not be treated as exempt because the Egg Shop charges Coins.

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
- D75 tables are imported exactly; each hatch table totals 100%, and stock probabilities/UTC checkpoint rules match Field 13.
- One fixed price is selected within each approved price band.
- Server-side stock, hatch, passive, cooldown and equip logic is reviewed.
- PolicyService restrictions are handled; policy lookup uses `pcall`, results are cached per player/session, and failures fail closed.
- If pet duplicates are blocked or some results become unobtainable after a hatch, the player's remaining odds are recalculated and re-disclosed before the next purchase.
- Bonus-trait type selection weights are defined for all compatible traits, so the complete final outcome table can be calculated and disclosed.
- Every purchase/hatch surface discloses stock and final pet outcome odds before Coins are spent.
- UI odds and server rolls use the same table.
- Every client remote has documented validation and rate limiting.
- Data schema and any migration are reviewed.
- Duplicate/retry and failure-recovery tests pass.
- Owner/modeler assets are supplied and integrated.
- Mobile performance evidence exists.
- Remaining risks and skipped tests are reported.

Design approval never proves code, UI, assets, saves or live behavior are complete.

## Source trail

This original readiness guide was informed by the owner's Roblox reference material on pet hatching, inventory identity, RNG, server authority, persistence and mobile rendering. The reference worked build itself labels its code as reviewed but not run; its sample implementation is not imported or treated as verified Chop A Tree code.

## 10. D76 proposal status — pending owner approval

D76 has not been approved. D75 remains the active design specification until an explicit owner decision.

The pending proposal in Field 13 §10 covers:
- 60 owned pet copies including equipped pets; duplicate hatch copies are allowed.
- Three starting equip slots and proposed permanent Coin upgrades to four, five and six.
- Three plot incubation positions and the proposed six-tier hatch schedule.
- No trait probability/roll proposal. Because Coins can be purchased through Coin Developer Products, adding random traits would extend a paid-random item path. A deterministic trait-acquisition design or a genuinely non-paid reward path is required before new trait acquisition rules are reviewed.

Do not implement proposal values, alter the active D75 rules, or change DataStore schema until the owner has explicitly approved the relevant D76 details. The 36-follower upper bound (six players × six pets) still requires measured mobile-performance testing.

