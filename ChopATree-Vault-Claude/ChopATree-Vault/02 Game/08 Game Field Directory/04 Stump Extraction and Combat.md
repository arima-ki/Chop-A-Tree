---
title: Field Specification - Stump Extraction and Combat
tags: [game, field, stump, chopping, combat, theft]
updated: 2026-12-27
authority: Master Guide v1.4; Decisions D41-D43, D57, D60-D65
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

## 4. Tree-slot replacement clock (D62-D64)

The spawn-slot timer is separate from the stump timer:
- When the server confirms that a tree has been chopped/destroyed, its logical slot becomes vacant and starts a fixed **15-second timer** (D63) in every biome.
- The timer runs independently of the stump: pickup, carrying, lobby delivery and stump expiry do not pause, reset or delay it.
- At zero, the server performs exactly one categorical weighted roll from that biome's six ordinary rarity outcomes: Common, Uncommon, Rare, Legendary, Mythical or Secret. The approved per-biome probabilities and normalized calculation are in [[03 Trees and Specimens]] and Master Guide §5.6.
- The server then chooses one random valid modeler-authored candidate marker in the same biome, filtered by the selected tree's actual projected footprint and safety clearance. The new tree may use a different physical marker from the tree that was chopped, while the logical slot identity and timer remain the same.
- Colossal is **not** a seventh ordinary outcome. It uses D64's separate globally synchronized UTC-hour event and fixed biome event anchors.
- The new tree is a new instance; the original tree is never restored.

If no safe candidate fits, the slot remains pending and retries when a candidate becomes available. It must not delete/move an old stump, overlap it, shrink a model, delay the approved vacancy timer or silently substitute another rarity. Actual markers, model bounds, clearances and map fit remain UNVERIFIED until map integration and owner/modeler assets are inspected. Both spawn schedulers remain fail-closed until their dependencies are supplied.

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

A counted steal requires a successful bat-hit transfer of a stump that has not yet been delivered to the lobby (D81). Lobby delivery itself is not a steal.

A pickup by itself is not a completed counted theft. Death/disconnect drops are not thefts.

Anti-farming:
- Each unordered player pair can contribute at most **one counted theft in a rolling 30-minute window**, in either direction.
- Physical theft remains possible during this window.
- Only Notorious mutation progression and stolen-leaderboard progression credit are suppressed during the cooldown.
- The same physical specimen's movement and identity must remain unique.

Notorious is assigned when one stump has **two counted steals before its lobby delivery**, subject to that pair cooldown (D81). The count stays with the stump and is checked at successful delivery. The server tracks the qualifying events and applies the rarity-specific Notorious income multiplier in [[03 Trees and Specimens]].

## 7. Lobby delivery and inventory (S6)

When a carrier enters the lobby:
- the server detects the valid lobby-zone transition;
- it verifies the player is the current holder of the stump;
- it atomically changes the specimen to Stored and updates inventory/provenance;
- the carried stump is removed from the character's carry state;
- the player does not need another delivery button or prompt.

Delivery does **not** directly award coins. It records the specimen's qualifying-returner provenance, but does not itself unlock the Tree Index; D67/D77 require that same returner to convert the specimen and place its branch in their own plot as a Pre-planted Branch. Species discovery is recorded at that transition, while each distinct mutation discovery is recorded when the mutation is applied during the Pre-planted Branch stage. Watering later closes the mutation window. A player who delivers a stolen specimen may qualify as its returner. First-discovery timestamps are recorded at the relevant server-confirmed event and do not erase when the specimen is later consumed or destroyed.

### Lobby Stump Floor-Drop (Reciprocal Exchange) — APPROVED concept (D66); details set by D88

After S6 automatically stores a delivered stump, its owner may voluntarily floor-drop that stored specimen as one public claimable object inside the safe lobby. Another player may claim that exact specimen into their inventory. Players can create a reciprocal item-for-item sequence by repeating separate one-item drops and claims. The game does not pair or match players, reserve the item for a named recipient or guarantee a return stump. This is a public handoff; another eligible lobby player may claim the object before an intended recipient, and the game does not guarantee recovery. Only already-Stored specimens may be dropped, so this cannot bypass the biome-to-lobby carry and S6 auto-storage.

The lobby handoff is not a bat-hit steal and does not count as a new stump delivery. It adds no steal to the stump's count, but Notorious is assigned at that delivery if the stump already has two counted steals. It does not inflate the theft leaderboard. It does not transfer the specimen's qualifying-returner identity or Tree Index eligibility. A claimant may still convert, place and water the specimen for normal gameplay/income, but that claimant receives no Index credit from it unless they were the original qualifying returner.

**Implementation boundary:** one unique specimen ID must move atomically from inventory to one lobby object and from that object to one claimant's inventory. A claim can succeed only once; never clone or duplicate a specimen. This remains a server-owned inventory/world-state transition. The game does not match separate stump drops or guarantee a return stump.

#### Lobby floor-drop rules (D88, delegated 2026-12-30; resolves C52)

**Player rules**
- **Where:** on walkable lobby ground, about 4 studs in front of the owner. Not inside a plot and not within 8 studs of the entrance strip. No new map asset is needed.
- **What:** one Stored stump at a time per player, with 10 seconds between drops.
- **Warning:** every drop asks to confirm: "Anyone can take this. You may get nothing back." For Mythical, Secret and Colossal, the Drop button must be held for 2 seconds.
- **Label:** species, rarity, owner name, and Notorious if it has it.
- **Take back:** the owner can take it back at any time before someone claims it.
- **Claim:** any other player with a loaded profile, standing in the lobby within 8 studs, using a 1-second hold prompt. The first valid request wins; others see "Already claimed". At most one claim attempt per second per player. The stump goes straight into the claimer's Stored list.
- **Lifetime:** 60 seconds, then the object disappears and the stump stays with its owner. The D60 biome lifetimes do not apply.
- **Full inventory:** there is no stored-stump limit today, so this cannot happen. If a limit is approved later, a full claimer is refused and the owner keeps the stump.
- **Disconnect or shutdown:** the object is removed. The stump has not left the owner's save.
- **Credit:** a claim is not a theft, delivery, Notorious step, leaderboard point or Index unlock (D66, D67, D81).

**Safe hand-off (server)**
1. **Lock:** mark the owner's specimen `pendingTransfer` (transfer ID, claimer, time) and save. If the save is not confirmed within 10 seconds, unlock and cancel.
2. **Grant:** add the specimen to the claimer, locked, and record the transfer ID in `receivedTransfers`; save. Unlock it once the save is confirmed. If not confirmed within 5 minutes, remove it from the claimer.
3. **Finish:** delete the owner's copy and save. This happens only after step 2 is confirmed.

- **Recovery:** when the owner's profile loads, and every 60 seconds while a lock is pending, read the claimer's saved profile (read-only). Transfer ID found: delete the owner's copy. Not found and the lock is at least 10 minutes old: unlock. Otherwise, or if the read fails: stay locked.
- A locked specimen cannot be dropped, converted or claimed. ConvertAll skips it.
- `receivedTransfers` keeps the newest 1,000 entries.
- **Known limit:** Roblox cannot save two players in one step. A claimer save delayed more than 10 minutes during a DataStore outage, or a log trimmed before the owner returns, could duplicate one stump. The order of the steps is chosen so a server crash does not lose one.
- **Needed before adoption:** a versioned profile field for `pendingTransfer` and `receivedTransfers`, tested on isolated data, then a two-server LIVE test in the test place.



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
