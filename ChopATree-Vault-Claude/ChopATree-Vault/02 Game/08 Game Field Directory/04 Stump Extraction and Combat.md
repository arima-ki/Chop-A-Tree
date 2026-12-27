---
title: Field Specification - Stump Extraction and Combat
tags: [game, field, stump, chopping, combat, theft]
updated: 2026-12-27
authority: Master Guide v1.4; Decisions D41-D43, D57, D60-D62
---

# Field 04 — Stump Extraction and Combat

> [!important] Purpose
> This is the player-versus-player extraction contract: chop validation, contribution ownership, stump states/timers, bat combat, theft credit, automatic delivery and the special Colossal specimen drop. Server outcomes are authoritative.

## 1. Chopping request and server validation (S3)

The client sends **swing intent only**. It never decides how much damage the tree receives.

For an ordinary tree the server validates:
- sender and request payload;
- equipped axe ownership and axe tier;
- ordinary-tree axe gate: **axeTier ≥ treeTier − 1** (D56);
- server cooldown (standard chop interval **0.6 seconds**);
- range and line of sight where applicable;
- tree still alive and eligible;
- biome/event eligibility;
- request rate and character state.

The server reads damage from Config, applies no more than the tree's remaining HP and tracks only damage it actually applied. Client-reported damage and overkill do not count. Event trees follow their separate event-specific axe/biome eligibility rule.

## 2. Ordinary tree contribution and initial stump award (D43)

A contributor qualifies only after server-applied damage reaches:

**requiredDamage = ceil(maximumTreeHP × 0.10)**

Rules:
- The threshold is **10% of maximum tree HP**, not 10% of remaining HP.
- Damage is server-applied and clamped to remaining HP.
- Only contributors still connected at reward resolution are eligible.
- One initial ordinary stump award goes to the eligible connected contributor with the most server-applied damage.
- Exact tie: the contributor who first crossed the 10% threshold wins.
- If two contributors cross in the same server tick, a per-tree server action sequence resolves the tie deterministically.
- A contributor who disconnects before reward resolution receives no stump, reward or participation credit.
- If no eligible connected contributor remains, the stump drops unassigned and follows the normal carry, theft and expiry rules.

This rule does not use last-hit damage or client-submitted contribution totals.

## 3. Stump state machine and carrying

The stump has four server-owned states:

**Standing → Dropped → Held → Stored**

- One stump may be carried per player.
- All stump rarities remain stealable.
- A stump can have only one valid holder at a time.
- The server owns holder identity, state transitions, valid drop placement, pickup distance, inventory transfer and expiry.
- A specimen must move atomically; do not clone it into two inventories.

### Uncarried lifetime

D60 formally records the owner's 2026-12-27 approval. Current rule:

| Stump category | Uncarried lifetime after each drop | Status |
|---|---:|---|
| Common | 60 seconds | APPROVED |
| Uncommon | 60 seconds | APPROVED |
| Rare | 60 seconds | APPROVED |
| Legendary — any biome tier | **30 seconds** | OWNER-APPROVED D60 |
| Mythical | 20 seconds | APPROVED |
| Secret | 20 seconds | APPROVED |
| Colossal/event stump and other event-only Valuable stump | 20 seconds | APPROVED event-category rule |

Timer behavior:
- Start immediately when the stump becomes Dropped/un-carried.
- Picking it up stops the timer.
- Carried time does not count.
- Every later drop starts a fresh full timer for that category.
- Bat-hit drops, death, disconnect and out-of-bounds drops use the same timer-start behavior.
- On expiry, the stump specimen is destroyed. Its source tree does **not** return.
- The independent tree-slot vacancy clock is not controlled by the stump and may already have produced a different tree in that same slot under D62.

The 30-second Legendary timer applies regardless of biome tier, including Tier 4+ Legendary stumps that were previously classified as Valuable. It supersedes the prior 20-second classification for Legendary.

## 4. Tree-slot replacement clock (D62)

The spawn-slot timer is separate from the stump timer:
- At the moment the server confirms that the tree has been chopped/destroyed, the slot becomes vacant and starts its biome-configured delay.
- When the delay expires, the server performs a new weighted roll using that biome's fixed probability table.
- The selected replacement appears in the same spawn slot. Outcomes include the six ordinary rarities and the Colossal Tree Event.
- The replacement happens whether the prior stump is still on the ground, has been picked up, delivered to the lobby, or expired. Stump actions do not stop or reset the slot clock.
- The new tree is a new instance. It is not the original tree respawning.

The per-biome delay and probability values are OPEN and are recorded in Field 03. The owner's 15-second example is not a final value. If a stump remains when the next tree appears, it remains a separate specimen; the final asset placement/collision interface must prevent an accidental destructive overlap without deleting the stump or delaying the approved spawn.

## 5. Bat combat and safe zones (S5; D42)

A player may bat-hit any other valid player they can see while both are inside a valid biome area. The target does **not** need to be carrying a stump.

Combat conditions:
- Lobby: safe; bat targets are invalid.
- Entrance strip: safe; bat targets are invalid.
- Valid biome: combat allowed subject to server checks.
- Entering a valid biome ends lobby immunity.
- Server validates sender, target identity, both biome boundaries, cooldown, range/cone, line of sight, target state and immunity.
- Knockback/ragdoll behavior is applied by the server-authorized hit result.
- A successful hit drops a stump only when the target is carrying one.
- A hit on a player carrying nothing causes no stump transition.

Immunity:
- Hit victim: **3 seconds** immunity against all incoming bat attacks.
- Thief who picks up the dropped stump: **2 seconds** immunity against all incoming bat attacks.
- Immunity remains active even when that player is not carrying a stump.
- Only the affected victim or thief receives their corresponding window; it is not a server-wide shield.
- Exact overlap handling when immunity windows meet remains OPEN.

Historical approved baseline D5 lists a **3-second bat cooldown** and **10 m fling**. Current Config range/cone and knockback values must be inspected before implementation; do not reinterpret the fling distance as attack range.

## 6. Theft credit and Notorious (D57)

A counted theft requires both:
1. a successful bat-hit transfer of the stump; and
2. the thief successfully delivering that same stump into the lobby.

A pickup by itself is not a completed counted theft. Death/disconnect drops are not thefts.

Anti-farming:
- Each unordered player pair can contribute at most **one counted theft in a rolling 30-minute window**, in either direction.
- Physical theft remains possible during this window.
- Only Notorious mutation progression and stolen-leaderboard progression credit are suppressed during the cooldown.
- The same physical specimen's movement and identity must remain unique.

Notorious is assigned after **two qualifying completed thefts of the same specimen**, subject to that pair cooldown. The server tracks the qualifying events and applies the rarity-specific Notorious income multiplier in [[03 Trees and Specimens]].

## 7. Lobby delivery and inventory (S6)

When a carrier enters the lobby:
- the server detects the valid lobby-zone transition;
- it verifies the player is the current holder of the stump;
- it atomically changes the specimen to Stored and updates inventory/provenance;
- the carried stump is removed from the character's carry state;
- the player does not need another delivery button or prompt.

Delivery does **not** directly award coins. A successful delivery may trigger Tree Index species/mutation discovery. The player who delivers a stolen specimen receives the relevant discovery. The Index records the first-discovery timestamp and does not erase it when the specimen is later consumed or destroyed.

## 8. Colossal physical specimen — contest drop, not auto-award

The v1.4 Colossal specification awarded the single physical specimen directly to the highest-damage eligible contributor. D61 formally clarifies that the contributor must **not automatically receive possession**.

Current owner instruction:
- The highest-damage eligible connected contributor determines the **drop location**, not guaranteed ownership.
- The single Colossal specimen spawns approximately **1–2 meters in front of that player**.
- The specimen remains a contestable world object and may be picked up through the normal carry/delivery loop by other players; it is not reserved to the contributor or inserted directly into inventory.
- Do not clone the physical specimen.
- Colossal coin eligibility and reward calculations remain separate and unchanged; see [[07 Weather and Events]].
- This preserves the physical stump contest. The final Colossal pickup race must still use the regular server-authoritative stump state machine.

The coin reward is still paid to every eligible connected contributor who meets the event damage threshold. A physical specimen is a single world object.

## 9. Later-phase tap chopping (S20)

Tap-chop timing is approved for a later phase after the core is stable. Any implementation must include server-side lag tolerance and anti-autoclick checks. It is not permission to weaken remote rate limits or accept client-calculated damage.

## 10. Sources and dependencies

- [[02 Game/00 Overview/Nugget Concept Master Guide|Master Guide v1.4]] S3–S6 and S18; §§5.6, 5.7, 5.13.
- [[02 Game/06 Decisions and Governance/Decisions|Decisions]] D41–D43, D57 and D60-D62.
- Owner approvals 2026-12-27: Legendary stump = 30 seconds at all biome tiers (D60); tree-slot vacancy clock starts immediately at chop and is independent of stump handling (D62); Colossal specimen drops 1–2 meters in front of the highest-damage eligible connected contributor and remains contestable (D61).
- [[03 Trees and Specimens]], [[07 Weather and Events]], [[11 Index and Showcase]], [[14 Data, Remotes, Persistence and Security]].
