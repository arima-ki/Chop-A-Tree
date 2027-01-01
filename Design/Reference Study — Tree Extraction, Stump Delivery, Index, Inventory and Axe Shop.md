---
title: Reference Study — Tree Extraction, Stump Delivery, Index, Inventory and Axe Shop
tags:
  - design
  - reference-study
  - tree-extraction
  - stump
  - tree-index
  - inventory
  - axe-shop
created: 2026-12-18
updated: 2026-12-29
status: supporting reference study; implementation not started; D77 lifecycle override recorded
sources:
  - owner-supplied gameplay video 1000031812.mp4
  - owner-supplied UI video 1000031814.mp4
  - owner-supplied tree-growth reference video 1000092702.mp4 (inspected 2026-12-29; reveal/flash reference only)
  - Nugget Concept Master Guide v1.4
  - Tree Index, Pet Index and HUD Specification
---

# Reference Study — Tree Extraction, Stump Delivery, Index, Inventory and Axe Shop

> **Status:** Detailed reference study and adaptation blueprint. This document records what is visibly demonstrated in the two owner-supplied gameplay videos, maps it to Steal a Stump, and specifies the intended design direction. It does not claim that any reference-game feature or any new Steal a Stump gameplay/UI system is implemented.
>
> [!important] Owner-approved overrides — 2026-12-21
> [[ChopATree-Vault-Claude/ChopATree-Vault/02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]] is the sole active design authority. This study is secondary evidence/adaptation material. Decisions D39–D55 supersede conflicting older statements below. In particular: six rarity tiers; Egg Shop and egg names approved but contents/pets OPEN; four shop building placements approved but shop UI NOT approved; old Run Multiplier model superseded by an integrated six-level permanent speed progression; and general visible-player BatSwing targeting with line of sight replaces carrier-only targeting. Treat older examples, wireframes, checklists and implementation plans below as historical unless reconciled with v1.4.
>
> **D77/C58-C60 owner-approved lifecycle — 2026-12-29:** The active pipeline is stump → 3-second Branch conversion → Pre-planted Branch → permanent reusable Watering Pot → Growing. Pre-planted Branches do not grow or earn income automatically. Their HUD shows tree name, rarity, acquired mutations and Branch Luck. Branch Luck starts ×1.10, counts connected online profile-Ready time at 100% (idle counts), credits offline time at 30% up to 8 cumulative hours per branch and caps at ×4.20 after 9 active-equivalent hours. Mutations may be applied only while Pre-planted. On accepted WaterBranch, the server closes mutation eligibility, captures the highest valid luck source and stores exactly one size result. C58's presentation is 2.0-second water pour → 2.4-second decelerating silhouette reel cycling Small/Medium/Large/Gigantic and stopping on the stored result → approved label (Small 2× BIG!, Medium 4× BIG!, Large 7× HUGE!, Gigantic 10× GIGANTIC!) → Growing/income begins → 1.2-second full-tree reveal. Labels and timings are presentation only; probabilities and income factors remain unchanged. The reel is not another RNG roll. C59 allows shovel removal of Pre-planted or Growing specimens; it permanently destroys them with no item/coin/refund/rollback, frees capacity, preserves Tree Index history and locks Watering against removal; first durable transition wins. C60 approves per-specimen online/offline seconds and timestamps, conservative crash-gap offline accounting, the existing session-locked writer, staggered autosave/save-soon/leave/BindToClose, and durable/idempotent Watering/shovel saves. Logical schema is approved; physical profile mapping must be inspected before code. All six Colossal variants use this lifecycle. The former planting-time size roll and bottom-to-top layered-slice system are rejected; no top-to-bottom slice system is approved. C61 (additional Colossal mutation-income mapping and payout simulation) remains OPEN. This study is secondary reference material; the active Master Guide v1.4, Field 05 and Decision D77 control.
>
> **Visual-asset boundary:** The owner and appointed modelers create and place all tree models, stump models, shop models, UI artwork, animations and VFX. Engineering connects code to the delivered, agreed assets. This study does not authorize ChatGPT to create, import, move, position, or modify visual assets.

## Video reference — silhouette-roll growth (2026-12-29)

The owner-supplied 43-second reference clip was inspected at 30 fps, 576×1024. Around the relevant reveal, the visible sequence is a central light/ring contraction, a narrow bright flash and then a tree reveal. At the captured resolution, individual intermediate silhouette frames cannot be reliably distinguished. Therefore the visual observations are limited to the reveal contraction/flash and final reveal. The owner's written description is the authority for the missing intermediate behavior: a four-silhouette size reel cycles and progressively slows until the randomly generated size is reached.

**Steal a Stump's approved adaptation (C58):** the server rolls and durably saves size once when WaterBranch is accepted. The client then presents 2.0 seconds of water pouring, 2.4 seconds of a decelerating silhouette reel, the approved size announcement, transition to Growing/income, and a 1.2-second full-tree reveal. The reel always stops on the already saved server result; it never rerolls or changes gameplay state. The announcement labels are Small 2× BIG!, Medium 4× BIG!, Large 7× HUGE!, and Gigantic 10× GIGANTIC!. These are labels only, not size multipliers or odds.

Do not copy the reference game's rarity, 1/n odds, luck multipliers, currency, XP, price, reward or progression systems. The video is a motion/presentation reference only. Owner/modelers supply the actual four silhouette assets, tree meshes, water VFX and reveal animation; engineering only connects supplied assets to the authoritative result.

## 1. Executive direction

The owner identifies a strong gameplay relationship between the reference game and Steal a Stump:

- The reference player chops a tree.
- The tree produces a distinct collectible reward.
- The player physically picks up and carries that reward.
- Returning to the safe home/base area produces a secured/delivery feedback moment.
- The second recording shows how the game presents progression through an axe shop, a collection index, and a backpack-style inventory.

**Steal a Stump's equivalent reward is the tree's fallen trunk/stump, not a fruit.**

This is a particularly good fit because Steal a Stump already has the extraction fantasy: find a valuable tree, compete for it, fell it, secure the stump, bring it home, convert it to a Branch, plant it, and grow a valuable tree on the player's plot.

The reference therefore informs the *presentation and clarity* of the loop, while our game keeps its own identity:

| Reference-game concept | Steal a Stump equivalent |
|---|---|
| Tree that can be chopped | One of our biome-specific trees |
| White/shiny tree presentation | Our six ordinary rarity tiers: Common, Uncommon, Rare, Legendary, Mythical, Secret; event trees are separate |
| Fruit reward dropped by the tree | The actual collectible fallen trunk/stump |
| Fruit pickup | Server-validated stump pickup |
| Fruit carried by avatar | Physical stump carry, with the approved tier-specific carry slowdown |
| Return to base/home | Enter the Steal a Stump lobby delivery zone |
| Fruit secured feedback | Stump secured/delivered feedback |
| Fruit enters a backpack category | Stump is transferred to the server-owned Stumps inventory |
| Incubator/fruit processing loop | Our branch-machine conversion, Pre-planted Branch stage, Watering Pot and watering-triggered growth loop |
| Pet Index | Our Tree Index and separately approved Pet Index presentation; pet content and gameplay remain OPEN for owner-led production |
| Axe Shop | Our six-tier axe progression: Basic, Stone, Arcane, Obsidian, Supreme, Amber |
| Backpack inventory | Our Stumps, Branches, and equipment presentation, without copying pet/egg/fruit categories or capacities |

### What must not be copied

The reference videos are not a request to import another game's assets, names, fruit economy, pet economy, shop prices, stat multipliers, map style, UI artwork, or code. The useful reference is the interaction pattern and information hierarchy. Steal a Stump uses its own original tree species, six biomes, stump-theft loop, Index rules, axe progression, Branch Converter, Pre-planted Branch stage, Watering Pot, watering-triggered growth and income design.

## 2. Source inspection and evidence limits

### 2.1 Supplied recordings

| Recording | Duration | Resolution | Main subject |
|---|---:|---:|---|
| 1000031812.mp4 | About 55.18 s | 1560 × 720 | Chopping a distinctive white-canopy tree, collecting its Apple Shiny reward, carrying it, and moving toward the home/base area; later biome/zone travel |
| 1000031814.mp4 | About 36.79 s | 1560 × 720 | Axe Shop panel, Pet Index panel, and backpack/inventory panel |

Both recordings were inspected at regular intervals and with closer frame sampling around the tree reward/felling moment and the opened UI panels.

The footage is a screen recording. It can show player-facing feedback and visible interactions, but it cannot prove the reference game's internal server checks, save transactions, DataStore behavior, anti-exploit rules, or exact inventory implementation.

### 2.2 Observation labels

This document uses three labels:

- **OBSERVED:** directly visible/readable in one or both recordings.
- **OWNER-DIRECTED ADAPTATION:** the behavior the owner explicitly wants Steal a Stump to use.
- **ENGINEERING RECOMMENDATION:** a proposed implementation or quality improvement that must respect approved project rules and modeler asset boundaries.

The distinction matters. For example, the first video shows a “Shiny Apple secured!” toast, but it does not provide a clean before/after inventory counter close-up that proves the exact internal transfer operation. The owner's desired Steal a Stump rule is unambiguous: server-detect lobby entry and transfer the carried stump to inventory automatically.

## 3. Video 1 — gameplay and rare-tree extraction

### 3.1 Timeline of visible events

Approximate timestamps are from the supplied recording and are used only to locate the observed moments.

| Approx. time | What is visible | Design lesson |
|---:|---|---|
| 0–4.8 s | The player is in a grassy tree area with several trees. A large pale/white-canopy tree stands out from the green-canopy trees. The HUD includes Shop and Index buttons, currencies, a bottom tool/action bar, and a visible Auto Swing control. | A valuable target should be recognizable in the world before the player reaches it. Main gameplay controls and collection/shop navigation remain visible while moving and chopping. |
| 4.9–5.3 s | The target tree transitions from standing to its felled/cleared state after the chopping sequence. The recording is distant and partly obstructed, so it does not establish a precise fall angle, duration, joint motion, or physics method. | Tree felling needs a clearly readable state change and a satisfying impact. We must build our own authored fall rather than copy an uncertain motion from a compressed screen recording. |
| About 5.3–6.8 s | Ground-level brown tree/stump-like geometry is visible near the player's target area. The valuable reward appears separately from the standing tree. | The tree's world presentation and collectible reward should be visually distinguishable. In our game, the collectible is the stump/fallen trunk, not a fruit. |
| About 6.8–7.4 s | A contextual **Pick up** prompt appears near the dropped reward. | The player should understand exactly what can be collected and how to collect it. Our interaction remains a server-validated pickup. |
| About 7.2–9.5 s | The reward label is readable as **Apple Shiny** with **+10.9K XP**. A large red, blocky fruit-like object with a green top is visible near the player/reward position. | Reward identity, rarity, and value should be readable immediately. Our stump should visually retain the identity and provenance of the tree it came from. |
| About 10.8–12.4 s | The avatar visibly carries the large red fruit-like object while moving away from the tree area. A top-center message reads **“Run out of the trees to keep it!”** | The reward remains a physical carried object during the return trip. The carry state should be obvious to the player and other players. |
| About 14.0 s | A green top message reads **“Shiny Apple secured!”** A lower instruction reads **“Bring it to your incubator”** while the player is near the base/home-side area. | A return/delivery moment deserves clear confirmation. For Steal a Stump, crossing into the lobby delivery zone will automatically secure the stump in inventory. |
| About 15–18 s | The player continues moving around the home/zone area; the visible UI returns to the general gameplay HUD. | Successful delivery should transition the player cleanly back to normal movement and the next gameplay decision. |
| About 18–55 s | The player moves through multiple themed zones/areas, with different environmental palettes and signage. | Biome/zone progression should be visually clear. Steal a Stump keeps its six approved biomes and their original visual identities rather than adopting the reference game's fruit-themed zones. |

### 3.2 The white “shiny” tree and its reward

**OBSERVED**

- A pale/white-canopy tree is visually conspicuous among nearby green-canopy trees.
- The reward label visible near the dropped object reads **Apple Shiny**.
- The reward object appears as a separate, large red fruit-like object with a green top.
- A pickup interaction is shown.
- The reward is physically carried by the avatar.
- A “Shiny Apple secured!” message appears later near the home/base-side area.

**Evidence limitation**

The text “Apple Shiny” is clearly associated with the reward label in the footage. The recording does not clearly establish that the tree itself is formally named “Shiny Tree,” nor does it expose the reference game's internal rarity enum or reward table. This document therefore calls it the **white-canopy target / Apple Shiny reward sequence**, not a verified internal tree class.

### 3.3 The Steal a Stump adaptation

The owner-directed adaptation is:

**The tree's collectible output is the trunk/stump. We do not create a fruit reward.**

Our existing approved rules already support this:

1. Trees are world targets, spawned by the server.
2. The player chops the tree.
3. The server calculates damage and resolves who owns the stump.
4. The tree falls.
5. The server creates one collectible stump beside the winning player, or at the tree when nobody eligible is present.
6. A player picks up that stump.
7. The player carries it through the track and may be contested by other players under the approved BatSwing rules.
8. Entering the lobby delivery zone moves the stump into inventory.
9. Delivery triggers the Tree Index discovery check and analytics event.
10. The player later converts the stump into a Branch at the Branch Converter, plants it, and grows a tree.

There is no fruit inventory, incubator, fruit collection, or fruit income system in this adaptation.

### 3.4 Preserve the identity of the tree in its stump

A stump should not feel like a generic crate that could have come from any tree.

The stump's visible material, species identity, tier, and special appearance should be consistent with the tree that was felled. The stump's server-owned data should preserve the approved provenance fields.

For ordinary stump inventory, the current design stores counts per species. Special stumps are individual records when they meet the current Master Guide criteria:

- Tier 4 or higher.
- Event-origin stump.
- Stump stolen at least once.

The current saved special-record fields include identity/provenance information such as species, tier, size, mutation, stolen count, origin, and creation time. Do not silently change which stump types require individual records.

The stump visual is a modeler-owned asset. Code should connect to the delivered stump model and its agreed attachment points; it must not construct or reposition the model on the owner's behalf.

## 4. Tree-felling motion — what we observed and what ours should do

### 4.1 What the video actually proves

The target white-canopy tree changes from standing to a felled/cleared state in a short interval. The close frame samples do not provide a reliable, unobstructed view of a full continuous trunk rotation. The footage is too distant/occluded to derive a trustworthy exact fall angle, duration, pivot, or physics implementation.

Therefore, no exact fall timing or movement values are copied from the reference.

### 4.2 Steal a Stump's intended fall experience

**OWNER-DIRECTED ADAPTATION:** The tree fall should be a major readable moment. The player must see that the tree they worked to chop has actually fallen and produced the stump they are about to carry.

**ENGINEERING RECOMMENDATION:** The fall should be a controlled, grounded animation authored for the actual tree model. A possible presentation sequence is:

1. **Final-hit confirmation.** The server accepts the final valid chop and marks the tree as no longer damageable. No second player can finish or reward the same tree again.
2. **Fall start.** A short, clear transition begins at the tree's root/base pivot. The trunk starts to rotate as one coherent structure, not as unrelated loose blocks.
3. **Controlled descent.** The trunk and canopy follow the supplied animation/rig or approved model pivot. The motion accelerates naturally and settles into the ground without floating, snapping, or passing through nearby geometry.
4. **Impact.** A single strong wood-impact sound and a restrained dust/leaf effect sell the mass of the tree. The camera effect, if any, is subtle and has a mobile-quality fallback.
5. **Reward resolution.** The server has already resolved the winner and creates exactly one stump reward according to S3/S4. The visual tree fall must not create multiple reward objects.
6. **Cleanup.** The felled tree visual is removed or replaced according to its asset lifecycle. The stump collectible remains the only pickup target.

The exact animation asset, fall duration, final orientation, and safe fall direction must be agreed with the modeler after inspecting the delivered tree model and its pivot/rig. Do not hard-code guessed coordinates or assume that every species uses the same model structure.

### 4.3 Avoid unstable physics

The fall should not depend on a large unanchored tree assembly randomly tumbling under physics. That can create inconsistent outcomes, network ownership problems, collision spikes, and mobile performance issues.

Preferred approaches depend on the supplied model:

- A rigged model can use its approved animation setup.
- A static model can use a controlled pivot/tween approach around a correctly authored root pivot.
- The server owns the tree's alive/felled state, winner, stump creation, and all rewards.
- All clients should see the same fall outcome. Client-only particles/audio may improve responsiveness but cannot decide whether the tree fell or who receives the stump.
- The tree fall must be bounded so it does not create a giant physics blocker across the track, lobby, or another player's plot.

Do not detach random model parts or let clients decide the final fall position.

### 4.4 Rarity and visual readability

The current Content Registry already defines the Steal a Stump visual language:

| Class | Current design direction |
|---|---|
| Common | Shared biome kit mesh; ambient leaf drift and standard fall sound |
| Uncommon | Shared mesh with unique canopy material; one small ambient particle |
| Rare | Unique silhouette, soft glow, falling leaves, fall dust, distinct audio sting |
| Legendary | Visual/attribute/effect standard OPEN pending owner content |
| Mythical | Visual/attribute/effect standard OPEN pending owner content |
| Secret | Highest distinct ordinary rarity; unique strong model, attributes/passive treatment and overall VFX package |
| Colossal Event | Separate event classification: large hero silhouette, ~20-second tremor/beam warning, five damage stages, dramatic collapse, valuable stump/column beam, Tree of Life hero model + shared kit |

Use the reference video's white-canopy contrast as a lesson in target readability, not as a request to make every rare tree white. Our Rare trees already require unique silhouettes. Our Secret and Colossal trees have stronger spectacle treatment.

Rare must be readable without turning every tree into an overexposed glow object. Rarity should be communicated by shape, canopy/material treatment, and carefully budgeted effects—not just a large glowing outline.

### 4.5 Tree and stump state integrity

Keep the existing stump lifecycle and server-authority rules. The visual tree's temporary fall animation is not a new collectible state.

The approved stump states remain:

- Standing
- Dropped
- Held
- Stored

A single final-hit resolution must produce one winner and one stump. Tree animation callbacks must never independently award a stump. A duplicate animation event, delayed client, or repeated remote cannot create a second reward.

## 5. Carrying and automatic lobby delivery

### 5.1 The reference pattern

The first recording communicates three distinct player moments:

- A reward becomes interactable in the world.
- The player visibly carries it during the return trip.
- A secured/delivery message appears near the home/base area.

This works because the player can visually understand both the risk and the result of the return journey.

### 5.2 Steal a Stump's approved delivery rule

The owner specifically wants the delivery behavior to be:

**When a player carrying a stump enters the lobby, the server detects the lobby entry and transfers the stump into the player's inventory automatically.**

There is no extra deposit button, fruit-style incubator, or manual inventory tap required at the lobby boundary.

This is already aligned with Master Guide S6: entering the lobby zone anywhere moves the stump into inventory. Lobby delivery gives no coins.

### 5.3 Player-facing sequence

~~~text
TREE FELLED
    |
    v
STUMP SPAWNS
    |
    v
PLAYER PICKS UP STUMP
    |
    v
STUMP IS VISIBLY CARRIED
    |
    v
PLAYER REACHES THE LOBBY
    |
    v
SERVER CONFIRMS LOBBY ENTRY
    |
    v
STUMP IS STORED IN INVENTORY
    |
    +--> Carry visual is removed
    |
    +--> Inventory count/record updates
    |
    +--> Tree Index discovery check runs
    |
    +--> "STUMP SECURED" feedback appears
~~~

### 5.4 Server-side transaction requirements

The client must not tell the server “I reached the lobby” or “store this stump” as proof of delivery.

The server should:

1. Observe the character's authoritative current position and the agreed lobby-delivery region.
2. Confirm the player has a valid active held stump.
3. Confirm the stump state is Held by that exact player.
4. Transition that stump exactly once from Held to Stored.
5. Remove the world carry visual and clear the active carry slot.
6. Update the correct inventory representation:
   - ordinary stump: increment the appropriate species count;
   - special stump: create/update the individual provenance record.
7. Trigger the Tree Index discovery check after a successful delivery.
8. Save the resulting player profile state through the existing data lifecycle.
9. Send a display-only delivery snapshot/toast to the client.

The operation must be idempotent. If two boundary checks occur in quick succession, or a delayed event repeats, the same stump must never be stored twice.

### 5.5 Required feedback

A clear, compact notification should identify what was delivered, for example:

~~~text
STUMP SECURED!
Moss Oak — Rare
Added to Stumps
~~~

The exact text and rarity label must come from the stump's actual server data. This is a visual example, not a new reward or item name.

The carry visual should disappear at the same logical moment the server confirms storage. The inventory count/record and notification must agree; do not display success before the server transaction succeeds.

### 5.6 Failure and edge-case behavior

- **Player enters the lobby without a stump:** no delivery event.
- **Stump already Stored:** ignore repeated delivery attempts.
- **Player is hit before lobby entry:** follow S4/S5; the stump drops at the validated hit location.
- **Player dies before delivery:** drop the stump according to S4. Death is not theft.
- **Player disconnects before delivery:** drop the undelivered Held stump into the world at the validated last carrier position or approved fallback. Do not grant it to inventory. A previously durable lobby delivery remains Stored; disconnect is not theft.
- **Player enters lobby while ragdolled:** the safe lobby prevents further bat hits, but delivery must still check that the actual held stump is in a valid Held state.
- **Player attempts to spoof a lobby remote:** reject it; delivery is based on server-observed world position and state.
- **Duplicate callbacks or rapid boundary re-entry:** one stump ID can be stored only once.

## 6. Video 2 — Axe Shop study

### 6.1 Visible shop structure

**OBSERVED**

The second recording shows an **Axe Shop** window opened from a persistent Shop button. The shop panel includes:

- A clear title bar and close button.
- The player's current currency balance.
- A current-bonus summary near the top.
- A note reading **“Your best axe counts, even when you hold another one.”**
- A vertically scrollable list of axe entries.
- An icon/thumbnail for each axe.
- A name, a stat line, and a price.
- A lock icon for unavailable axes.
- A requirement message such as **“Buy the previous axe first.”**
- A visually emphasized row/action for the currently purchasable axe.

The video exposes multiple axe names and stat examples, including Lumberjack, Bronze, Jungle, Frost, Magma, Crystal, Shadow, Storm, Celestial, and Spirit. Visible stat lines are framed as Strength and Cash multipliers. The exact first row is partly clipped in the recording.

These are reference-game details only. They are not Steal a Stump axe names or approved stats.

### 6.2 What the interaction teaches

The best part of this shop is not the exact colors or panel artwork. It is the information architecture:

1. The player can see their current progression currency.
2. The player can compare their current axe with future axes.
3. The next purchase is visually easy to find.
4. Locked future tiers remain visible, so the upgrade ladder is understandable.
5. The reason an item is locked is stated beside it.
6. The price is shown before the player commits.

This reduces guesswork. The player does not need to close the shop, remember a price, and walk back to inspect a separate display board.

### 6.3 Steal a Stump's Axe Shop

Our Axe Shop uses the already approved six-axe ladder. Do not copy the reference game's axe names, currency, cash bonus, or strength multipliers.

| Order | Steal a Stump axe | Approved damage | Approved price |
|---:|---|---:|---:|
| 1 | Basic | 10 | Free |
| 2 | Stone | 30 | 2,000 coins |
| 3 | Arcane | 90 | 970,000 coins |
| 4 | Obsidian | 270 | 7.3 billion coins |
| 5 | Supreme | 810 | 9.7 trillion coins |
| 6 | Amber | 2,430 | 2.3 quadrillion coins |

The damage values follow the approved project model: axe damage = 10 × 3^(axe tier − 1).

Axes increase chopping power. They do not grant the reference game's separate Cash multiplier. Tree coins come from planted-tree income under S10, not from an unapproved axe cash bonus.

### 6.4 Steal a Stump shop interface status — NOT APPROVED

The reference recording's Axe Shop panel is an OBSERVED reference-game interface only. It is not an approved Steal a Stump UI design.

Under owner decision D53, the four shop building placements are approved:
- Axe Shop
- Egg Shop
- Speed Multiplier Shop
- Equipment Shop

The owner has explicitly **not approved any shop interface, window, panel, layout, button flow or visual design**. The server-side purchase-processing capability is approved, but the content/prices of specific stock remain subject to owner approval unless already marked final. Do not implement the reference wireframe or build shop UI from this study until a separate owner approval is recorded.

### 6.5 “Best axe counts” — adaptation decision

The reference game's note about the best axe counting while another axe is held appears to describe a separation between the owned upgrade and the currently held visual tool.

D50 changes the earlier single-current-tier model: the server must retain which axe tiers the player has purchased and which purchased axe is currently equipped. The exact persisted field names must be derived from the actual profile implementation and a migration plan; this reference does not claim those fields already exist.

Current owner-approved behavior:
- A newly purchased axe is equipped and replaces the currently equipped axe.
- An axe purchase has no extra unlock requirement beyond the approved coin price.
- Any previously purchased axe may be re-equipped through the Axe Shop without buying it again.
- The server derives the selected axe, ownership state, price and damage. The client cannot submit or set damage.
- Do not create cosmetic axe bonuses or cash multipliers.

### 6.6 Purchase security

The shop is a presentation layer. The server owns the purchase.

A future separately approved shop interface may let the client request purchase of a specific axe identifier, but it cannot choose the price or damage to grant. Sequential “buy the next axe” gating is not part of D50. The server validates:

- Player identity and profile readiness.
- The requested axe identifier is a valid approved axe entry.
- If the axe is already owned, re-equipping it is permitted under the owner-approved rule.
- If the axe is not owned, the exact approved coin price is affordable; there is no additional unlock requirement.
- The purchase/re-equip request is not duplicated or raced by another request.
- The cost and grant come from server Config; the client never supplies price or damage.
- Balance deduction and ownership/equipped-state update are committed without an exploitable yield between the check and grant.

After success, the server sends the new axe tier/damage snapshot to the client. The client does not grant its own upgrade.

## 7. Video 2 — Index study

### 7.1 Visible Pet Index structure

**OBSERVED**

The second recording opens a panel titled **Pet Index**. The panel includes:

- A title bar.
- A second top-level tab labeled **Base Skins**.
- A collection progress count, visible as **2/78**.
- Rarity-group sections.
- A rarity icon and title for each group.
- A group discovery count, such as **0/6** or **1/6**.
- Locked silhouette cards with unknown/hidden names.
- Unlocked entries that show a recognizable model, name, and a passive income line.
- Different rarity-colored card borders/backgrounds as the player scrolls through the sections.

The footage visibly shows Common, Uncommon, Rare, Epic, and Legendary sections. Some category rows also show a bonus such as hatch-speed progress. Those bonus systems belong to the reference game and are not imported into our Tree Index.

### 7.2 Why this works

The index panel explains collection progress in three layers:

1. **Global progress:** how much of the full collection has been discovered.
2. **Category progress:** how many items of a rarity/category have been discovered.
3. **Individual entries:** which entries are still hidden and which have been discovered.

This makes the collection goal visible without needing the player to own every item at that moment.

### 7.3 Steal a Stump Tree Index adaptation

Our existing owner-approved Tree Index design already requires:

- Every tree type currently in Steal a Stump to have an entry.
- Locked entries to show a silhouette or obscured shape.
- The normal appearance and identifying information to remain hidden until unlocked.
- Unlocked entries to show the proper tree image/model preview.
- Selecting an unlocked entry to open its detail panel.
- Detail fields: tree name, description, first-unlocked date, rarity, and passive income per second as a general base/reference rate.
- First-unlocked history to persist permanently; destroying a planted specimen must not erase the discovery.
- Index history to remain separate from current stump/Branch inventory and current planted trees.

The reference video's category/progress layout can strengthen the presentation without replacing those rules.

### 7.4 Recommended Tree Index presentation

~~~text
                       TREE INDEX
                  DISCOVERED: X / TOTAL

     [MOSSROOT] [EMBERLEAF] [SUNSCAR] [GLIMMER...]

     COMMON                         X / X
     [TREE CARD] [TREE CARD] [LOCKED] [TREE CARD]

     UNCOMMON                       X / X
     [TREE CARD] [LOCKED] [LOCKED] [TREE CARD]

     RARE                           X / X
     [LOCKED]    [TREE CARD] [LOCKED]

     SECRET                         X / X
     [LOCKED]    [LOCKED]    [LOCKED]
~~~

This is a presentation proposal. The final grouping can be organized around the six biomes and the six approved ordinary rarity tiers, or a combination. Do not invent tree species or rarity classes. Event trees remain separate from ordinary rarity.

### 7.5 Locked and unlocked card behavior

**Locked:**

- Use the approved silhouette/obscured-tree treatment.
- Do not reveal the normal tree appearance.
- Do not reveal the normal identifying name or details.
- Keep the entry visible as a discovery goal.
- Use a neutral locked state rather than fake details.

**Unlocked:**

- Reveal the approved tree image/model preview.
- Show its actual content-registry name.
- Show the actual rarity class.
- Open the detail panel on selection.
- Preserve the first-unlocked timestamp even if the player later loses, converts, plants, or destroys the corresponding physical stump/specimen.

Do not let a player unlock a Tree Index entry by merely seeing a world spawn or swinging at a tree. The current Master Guide ties the discovery check to successful lobby delivery.

### 7.6 Tree detail panel

The selected entry should show:

| Field | Source/meaning |
|---|---|
| Tree image/model preview | Approved tree UI artwork/render |
| Name | Content Registry |
| Description | Approved content description |
| First discovered | Saved first-unlocked UTC timestamp, displayed in player-readable date/time |
| Rarity | Actual tree class |
| Base income/s | General base/reference rate only |

The income shown in the Index must not masquerade as the player's current plot rate. It excludes mutation multipliers, totem bonuses, and player-specific/temporary effects.

### 7.7 Pet Index boundary

The reference panel is a **Pet Index**, not a Tree Index. We borrow the collection presentation pattern only.

Steal a Stump's Pet Index presentation is approved. Pet species, content, visual designs, abilities, passive values, rarity weights, acquisition/hatching rules and equipment capacity remain OPEN for owner-led production. The approved rarity order is Common, Uncommon, Rare, Legendary, Mythical, Secret. Do not create invented pets, hatch rewards or Pet Index bonuses. The Egg Shop and six egg names/mappings are approved, but egg contents and visuals remain OPEN; no content has been supplied yet.

## 8. Video 2 — inventory/backpack study

### 8.1 Visible inventory structure

**OBSERVED**

At approximately 26–36 seconds, the video opens a large, semi-transparent inventory panel over the world.

The panel shows:

- A vertical category selector on the left.
- Categories labeled Pets, Eggs, Fruits, and Equipment.
- Per-category counts/capacity text, such as 0/100 and 3/200.
- A selected category title and count at the top of the main panel.
- A sorting control displaying **Sort: Best**.
- A filter/search field with **Name, rarity, mutation** as its visible hint.
- A main item-grid/list region.
- An empty-state message, **Nothing here**, when the selected category has no items.
- A lower selected-item information area.
- The hotbar remains visible below the panel.

The recording shows the Equipment section containing tools/items. Selecting the Bat displays a lower description: **“Tap to swing - steal fruit outside the plots.”** This is a reference-game control description, not a Steal a Stump rule.

### 8.2 What is useful

The strongest elements for our inventory are:

1. Clear category selection.
2. Category counts, so the player knows what they own.
3. Search and sorting controls when the collection becomes large.
4. Item cards in a consistent grid.
5. A selected-item detail area.
6. An explicit empty state.
7. A persistent hotbar for frequently used actions/tools.

The inventory window should remain an optional interface opened by the player. It should not block the world continuously or open itself after delivery.

### 8.3 Steal a Stump inventory categories

The current Steal a Stump save design has three relevant data areas:

- **stumps:** ordinary stump counts per species.
- **branches:** Branch counts per species.
- **specimens:** individual records for special stumps/specimens.

The display should reflect that real data structure instead of importing Pets/Eggs/Fruits.

**Recommended primary categories:**

1. **Stumps** — ordinary counts grouped by species, with the special/unique stump records visible as individual entries in the same category or a clearly labeled special subsection.
2. **Branches** — counts grouped by species, retaining the provenance needed for later planting/mutation rules.

The current axe and bat remain part of the gameplay tool/hotbar presentation. Do not invent a separate general equipment inventory, equipment slot cap, or collectible tool catalog unless the owner separately approves it.

### 8.4 Inventory layout proposal

~~~text
                    INVENTORY

     STUMPS       Branches

     Search species/name...
     Sort: Rarity / Tier / Newest

     STUMPS

     [MOSS OAK]       [FERNBARK]       [DEWBIRCH]
     COUNT: 3         COUNT: 1         COUNT: 0

     [SPECIAL STUMP — EVENT]
     SPECIES: ...
     TIER: ...
     ORIGIN: ...
     STOLEN: ...

     SELECTED ITEM DETAILS
     Name · Species · Tier · Rarity
     Mutation · Size · Provenance
~~~

The exact category counts and record fields must come from the player's profile. The wireframe does not set capacity or new rewards.

### 8.5 Stump inventory presentation

For ordinary stumps:

- Show the species' approved image/icon.
- Show its count.
- Do not show a fake per-item ID or fake specimen stats if the save stores only an aggregate count.
- Selecting it can show species-level information that is actually available.

For special stumps/specimens:

- Show the individual record.
- Show actual species, tier, size, mutation, event origin, and theft count where those fields exist.
- Do not merge distinct special records into one anonymous count if that would erase provenance.
- Keep the Index discovery record separate from this inventory record.

### 8.6 Branch inventory presentation

- Group branches by species as defined by the current profile schema.
- Preserve their origin/provenance as required by S7/S8.
- Show mutation/origin information only when the branch record actually contains it.
- Do not add a second Branch Converter processing queue to the UI; the Branch Converter owns its queue.
- No paid processing-skip action is introduced.

### 8.7 Sorting and search

The reference uses a “Best” sort and a combined Name/Rarity/Mutation filter hint. We can provide clearer choices:

- Species/name.
- Tier.
- Rarity.
- Newest received.
- Mutation, where applicable.

A “Best” sort should not be used unless the project defines exactly what “best” means. A stump may be best by tier, size, mutation, event origin, or stolen provenance; those rankings are not interchangeable.

The search/filter bar must not reveal hidden Tree Index entries in the inventory. Inventory search is for items the player actually owns.

### 8.8 Capacity policy

Do **not** copy the reference game's Pets 0/100, Eggs 0/100, Fruits 3/200, or Equipment 5/100 capacities.

The current Steal a Stump Master Guide does not define those reference capacity limits. Stump and Branch inventory is designed as counts per species, with special item records stored individually. Any future limit requires its own explicit owner decision and save/economy design.

## 9. HUD and interaction hierarchy

### 9.1 Visible reference HUD

The two recordings show a persistent gameplay HUD with:

- Shop and Index controls on the left.
- Currency/progression indicators on the lower-left.
- A bottom hotbar for the tools/items used most often.
- Touch movement/jump controls.
- A persistent vertical group of other interface buttons on the right.
- Contextual pickup prompt near a dropped reward.
- A toast/banner for a secured reward.

The open inventory does not erase the underlying world or hotbar.

### 9.2 Steal a Stump's current approved HUD rules

The existing UX/Feel specification already says:

- Left-side Shop and Index buttons.
- Bottom-left coin balance and income/s.
- Carry indicator.
- Bat button.
- Objective arrow during a spectacle.
- Small paid-boost indicator.
- Leave button during hauling training only.
- Right-side area reserved for equipped-pet cards under the separate Pet Index/HUD design.
- Windows open only on tap and close with one tap.
- One short toast at a time.
- Large, non-overlapping touch targets, at least 14 px text, and safe-area respect.
- One contextual mobile action button; other interactions use ProximityPrompt or a world tap.

This reference study does not authorize a shop interface or invented pet data. The right-side pet area remains a presentation reference only; pet content/equipment is OPEN for owner-led production. No shop interface/window has been approved.

### 9.3 Recommended Steal a Stump HUD mapping

| Reference role | Steal a Stump role |
|---|---|
| Shop button | Four shop building placements are approved (Axe, Egg, Speed Multiplier, Equipment), but shop interfaces/windows and their interaction presentation are NOT APPROVED |
| Index button | Opens Tree Index/Pet Index navigation; Tree Index is the active tree collection surface |
| Bottom-left currency | Coins and actual plot income/s, as approved |
| Reward carry visual | Physical carried stump plus a compact carry indicator |
| Contextual pickup | Valid stump pickup prompt |
| Backpack button | Opens Stumps/Branches inventory |
| Bottom hotbar | Current axe and bat controls, plus only approved quick-use items |
| Secured toast | Server-confirmed “Stump secured” delivery toast |
| Reference Auto Swing | Not adopted automatically; preserve approved SwingAxe input/cooldown and later S20 tap-chop timing decision |

The reference's Auto Swing button is visible, but it is not an instruction to introduce automated chopping. That would change the input/anti-autoclick design and requires a separate owner decision.

### 9.4 Example secured toast

~~~text
STUMP SECURED!
[Actual species] · [Actual rarity/tier]
Added to Stumps
~~~

The actual text must be generated from the server's committed inventory result. It must never announce a delivery if the stump was not stored.

## 10. Steal a Stump's complete adapted loop

The reference gameplay is strongest when described as a complete chain. Our loop should be equally understandable but retain the stump-to-tree fantasy.

~~~text
SEE A TREE
  |
  v
RECOGNIZE ITS SPECIES / RARITY
  |
  v
MOVE INTO CHOP RANGE
  |
  v
SEND AXE SWING REQUEST
  |
  v
SERVER VALIDATES AND APPLIES DAMAGE
  |
  v
TREE FALLS
  |
  v
SERVER RESOLVES STUMP OWNER
  |
  v
STUMP SPAWNS
  |
  v
PICK UP THE STUMP
  |
  v
CARRY IT THROUGH THE TRACK
  |
  +--> OTHER PLAYERS MAY CONTEST IT UNDER BAT RULES
  |
  v
ENTER THE LOBBY
  |
  v
SERVER STORES THE STUMP IN INVENTORY
  |
  v
CONVERT STUMP INTO SAME-SPECIES Branch
  |
  v
PLACE Branch ON THE PLAYER'S OWN PLOT
  |
  v
Pre-planted Branch STAGE (NO AUTOMATIC GROWTH)
  |
  +--> SPECIES TREE INDEX DISCOVERY ON QUALIFYING PLACEMENT
  |
  +--> MUTATIONS MAY BE APPLIED; EACH DISTINCT MUTATION GETS ITS OWN INDEX CHECK
  |
  +--> Branch-age LUCK CONTINUES UNTIL WATERING, INCLUDING OFFLINE TIME
  |
  v
USE THE FIXED WATERING POT
  |
  v
LOCK MUTATIONS + CURRENT LUCK; ROLL SIZE ONCE
  |
  v
GROWTH STARTS IMMEDIATELY
  |
  v
TREE INCOME (EXACT START TIMING REMAINS OPEN)
  |
  v
BUY AXE / STATION / RUN MULTIPLIER / PLOT UPGRADES
  |
  v
RETURN TO THE BIOME WITH BETTER PROGRESSION
~~~

This loop reflects the current D77 design. It does not add fruit, incubators, or pets. The former bottom-to-top layered-slice growth is superseded and must not be implemented.

## 11. Server/client and data contracts

### 11.1 Chopping and tree fall

| Step | Client | Server |
|---|---|---|
| Axe input | Sends swing intent | Receives request and validates sender |
| Eligibility | Shows responsive swing animation | Checks axe tier, cooldown, distance, tree alive state, and valid target |
| Damage | May show predicted hit feedback | Computes damage from server-owned axe tier/config |
| Final hit | Plays/presents fall feedback | Resolves winner from approved damage/presence/tie rules and closes the tree's damage state |
| Reward | Displays stump after replication | Creates exactly one stump and assigns the correct ownership/provenance |

The client must never send final damage, a selected winner, a stump owner, stump tier, reward amount, or a claim that the tree is dead.

### 11.2 Carry and delivery

| Step | Client | Server |
|---|---|---|
| Pickup | Requests pickup through the approved interaction | Re-checks distance, free stump, empty carry slot, character state, and stump state |
| Carry | Presents carry pose/visual | Owns the Held state and carrier identity |
| Movement | Sends normal movement | Applies/checks approved carry movement rules and out-of-bounds handling |
| Lobby entry | Shows local feedback only after server update | Checks authoritative lobby zone and held stump |
| Inventory | Shows new count/record | Performs one Held → Stored transition and saves the correct inventory data |

### 11.3 Tree Index

- Server decides whether a delivery unlocks a new tree discovery.
- Server writes the lifetime first-unlocked timestamp once.
- Duplicate delivery or repeated discovery checks do not reset the first-unlocked timestamp.
- Client renders only the server-provided Index snapshot.
- Client cannot unlock silhouettes, choose rarity, set a first-discovered date, or edit base income.

### 11.4 Inventory

- Server owns all stump/Branch counts and special records.
- Client requests inventory display data and submits only legitimate actions that are validated on the server.
- Client cannot increment counts, create specimens, edit provenance, change a mutation, or duplicate a stored stump.
- Delivery must update inventory before showing success.
- The Index is collection history; the inventory is current possession. They are not the same database concept.

### 11.5 Axe Shop

- Server reads axe tier, coin balance, next tier, damage and price from profile/config.
- Client renders rows and sends a buy request for a known next tier.
- Server verifies sequence and funds and commits the purchase.
- Client refreshes from the server result.
- No local button state is trusted as proof that an upgrade was purchased.

## 12. Data model alignment

The older v1.3 schema contained fields that are superseded by D51. This study records logical needs only; inspect the current profile code and use the integrated six-level progression contract in v1.4.

| Project data | Intended use in this reference-inspired experience |
|---|---|
| axeTier | Current Steal a Stump axe progression, 1–6 |
| stumps | Ordinary stump counts grouped by species |
| branches | Branch counts grouped by species |
| specimens | Individual records for special stumps/specimens and their provenance |
| treeIndex | Lifetime tree discovery state and first-unlocked UTC timestamp |
| coins | Server-owned balance used for deterministic upgrades |
| plot | Player's planted specimens and plot state |
| integrated speed progression | One permanent six-level speed/hauling upgrade path; exact persisted field identifiers require inspection of current code |

A delivered stump does not give coins. It becomes inventory. A branch is produced later by the Branch Converter. A planted tree is the source of per-second plot income. Keep these economic steps separate.

### 12.1 Ordinary and special stump representation

- Ordinary stumps and branches use aggregate species counts.
- Special stumps remain individual records when required by the Master Guide.
- Special record provenance must survive delivery, conversion, planting, and relevant Index/history operations according to the existing approved lifecycle.
- A Tree Index entry is a discovery record, not ownership of a stump.
- A planted specimen is not an inventory stump or branch.
- A base pedestal is a non-producing display replica; it does not consume or duplicate the original specimen.

Do not introduce a new saved field or data migration solely for the reference UI without first checking the current schema and producing a migration/rollback plan.

## 13. Originality and quality direction

The owner wants Steal a Stump to feel more deliberate and visually authored than the reference. The project should use the reference for interaction clarity, not reproduce its visual identity.

### 13.1 Tree art and world quality

- Keep the six approved biome palettes and species identities.
- Give each Rare tree a real silhouette difference, not only a recolored Common model.
- Give Secret trees a strong but controlled hero identity.
- Avoid identical leaf clusters, repeated trunk proportions, random-looking geometry, or tree models that appear assembled from unrelated blocks.
- Bark, roots, trunk taper, canopy structure, and branch placement should look like parts of one species.
- A tree's stump should visibly belong to that tree. Do not make every stump a generic crate or floating fruit substitute.
- Preserve each model's authored scale, root pivot, collision expectations, and mobile LOD needs.

### 13.2 Animation and feedback

- The axe swing should connect to the actual tree rather than create a detached, generic impact flash.
- Damage feedback should be readable at the tree's contact point.
- The final tree fall should feel weighty and grounded.
- The impact effect should be species/biome-compatible but budgeted.
- Rare and Secret effects should be distinctive without filling the phone screen with bloom or particles.
- The stump should appear in a deliberate, readable position, with no teleport jitter or duplicate objects.
- Pickup and lobby delivery should have two-channel feedback where approved: visual plus sound.
- The same critical information must remain visible if sound or particles are disabled.

### 13.3 UI quality

- Use one coherent visual language across Shop, Index, Inventory, and HUD.
- Distinguish panel title, category, item name, rarity, price, and action with consistent hierarchy.
- Use actual authored tree/axe/stump icons or thumbnails.
- Locked Index entries should use intentional silhouettes, not generic placeholder question marks when a recognizable silhouette is possible.
- Use rarity colors consistently but restrained; text and icons must carry meaning even without color.
- Avoid oversized text covering the world, dense card clutter, tiny tap targets, and popups every time the player moves.
- Do not use filler thumbnails or unrelated decorative UI to imitate the reference.

## 14. Mobile-first performance and usability

The reference is a phone gameplay recording, so its layout is useful for understanding screen pressure. Steal a Stump must still follow its own Infinix Smart 9 baseline.

### 14.1 World and tree performance

- Keep the existing per-biome concurrent tree caps from Config.
- Do not run unbounded per-frame loops for chopping, carry, delivery, or Index state.
- Use server-side tree state and bounded effects.
- Avoid unanchored physics assemblies for large tree falls.
- Pool or limit reusable particles only where profiling justifies it.
- Use distance-based simplification for distant trees and stump visuals.
- Preserve StreamingEnabled/world streaming rules and stable model references.

### 14.2 Index and inventory performance

- Prefer prepared tree thumbnails for the grid rather than rendering many full 3D ViewportFrames at once.
- Render/load the selected detail view when needed.
- Build scrollable grids from the player's actual collection/content registry; do not instantiate unnecessary hidden cards off-screen.
- Do not fetch a new server snapshot every frame.
- Open windows only on explicit tap.
- Keep the underlying game responsive while an Index or Inventory window is open.
- Use one compact toast at a time; delivery feedback should not spam.

### 14.3 Input and accessibility

- Mobile uses large contextual interactions and safe-area-aware panels.
- PC uses matching interaction/keybinds without changing damage, range, or economy rules.
- No required action depends solely on color or sound.
- Respect the current minimum text/touch-target guidance in UX and Feel.
- Do not copy the reference Auto Swing action without a separate decision; preserve the approved SwingAxe request/cooldown rules and the later tap-chop timing plan.

## 15. Conflicts and decisions intentionally not changed

This document does not silently alter the following:

| Existing project rule | How this study handles it |
|---|---|
| Six approved biomes and species roster | Kept; no reference-game fruit zones or copied species |
| Six ordinary tree rarity tiers: Common, Uncommon, Rare, Legendary, Mythical, Secret | Current approved rarity order; Colossal event trees are separate |
| Secret trees come from the Spectacle Director | Kept |
| Rare trees have unique silhouettes and controlled effects | Kept and emphasized |
| Stump owner is resolved by server damage/presence rules | Kept |
| One stump per player | Kept |
| Every stump tier is stealable under S5 rules | Kept |
| Bat rules | Any valid visible player inside a biome may be hit; line of sight required; lobby and entrance strip are safe; per-player immunity applies |
| Lobby entry delivers stump into inventory | Kept and made central to the UI flow |
| Delivery gives no coins | Kept |
| Ordinary stumps/branches are counts per species; special stumps are records | Kept |
| Tree Index is lifetime discovery history | Kept |
| Branch Converter converts stump to same-species branch in 3 seconds | Kept |
| Tree income | Associated with the watered/growing specimen; whether income begins immediately at watering or after a later growth-presentation point remains OPEN under D77 |
| Six Steal a Stump axes and their approved damage/prices | Kept |
| Tree Index and Pet Index | Tree species/mutation discovery, permanent first timestamps, and 25/50/75/100% rewards approved; pet presentation approved but pet contents remain OPEN |
| Visual asset ownership under D38 | Kept |
| Auto Swing in the reference game | Not adopted |
| Reference fruit, reference-game pet/egg content, incubator, hatch speed, cash axe multipliers, and item capacities | Not adopted; Steal a Stump's own Egg Shop and egg names are approved, but content/acquisition remains OPEN |

### 15.1 Main open questions for later implementation

These are genuine implementation/model integration details, not permission to guess:

1. **Tree asset fall setup:** the supplied tree model's exact pivot/rig/animation contract must be inspected before selecting the implementation method.
2. **Safe fall direction:** the final fall vector and collision envelope must be agreed with the modeler for each relevant tree asset.
3. **Stump attachment and carry pose:** exact attachment names and offsets depend on the delivered character/stump assets.
4. **Lobby delivery volume:** the actual lobby geometry/zone anchor must be identified from the repaired map and agreed world contract. Do not invent coordinates.
5. **Index grid grouping:** the final balance between biome navigation and rarity-group headings should be checked on the baseline phone. The entry/detail fields remain as already approved.
6. **Inventory sorting:** define the exact sort semantics before a “Best” button is added; do not make “Best” a vague ranking.
7. **Inventory detail visibility:** determine which special-record fields are shown to players versus retained only as server provenance; do not reveal private or irrelevant internal IDs.

## 16. Implementation order and phase alignment

The reference should guide the order of presentation work, but it does not override project phase gates.

### Phase 1 — core extraction loop

1. Verify map tree spawn areas, lobby delivery zone, track boundaries, and physical tree/stump assets.
2. Implement server-owned tree spawning and chopping.
3. Implement a reliable fall transition with a single stump reward.
4. Implement stump pickup, carry, drop, theft, and lobby storage.
5. Implement ordinary/special stump inventory updates and Tree Index discovery hooks.
6. Implement the minimum HUD needed to understand chop, carry, pickup, delivery, and Index discovery.
7. Complete the chop-to-water loop: convert the stump, place the Pre-planted Branch, then water it to begin growth.
8. Verify the core loop with multiple clients and mobile input.

### Phase 3 — progression and economy

1. Implement server-side axe purchase/re-equip functionality using the final six axe prices; no additional unlock requirements beyond coin cost.
2. Do not build an Axe Shop panel/interface until separately approved. Only the shop building placement is approved.
3. Implement the integrated permanent six-level hauling/speed progression with the fixed one-second interval after the final six-level costs/output/movement table is supplied.
4. Connect the inventory/Index display to the approved progression data, keeping pet content OPEN until supplied.
5. Re-run the economy model against measured playtest data as required by the phase plan.

### UI refinement and validation

- Verify panel layout at mobile dimensions first.
- Test Shop, Index, and Inventory opened/closed states without obscuring essential movement/combat controls.
- Verify the inventory after delivery, leave/rejoin, and special-stump cases using isolated test data.
- Test duplicate pickup/delivery and concurrent tree damage with multiple clients.
- Test tree fall, stump visibility, carry, and delivery under StreamingEnabled.
- Run the low-end-phone performance session and inspect fresh Output.

## 17. Acceptance checklist

### Gameplay and stump delivery

- [ ] A player can identify the target tree before chopping it.
- [ ] A valid axe hit is accepted only by the server.
- [ ] Final damage is applied once.
- [ ] The fall is visible, grounded, and does not produce unstable physics.
- [ ] The server resolves exactly one stump owner.
- [ ] Exactly one stump appears.
- [ ] A valid player can pick it up through server validation.
- [ ] The player visibly carries the correct stump.
- [ ] A bat hit, death, leave, and out-of-bounds event obey existing drop rules.
- [ ] Entering the lobby automatically stores the stump.
- [ ] The same stump cannot be delivered twice.
- [ ] The player receives a server-confirmed secured notification.
- [ ] Ordinary and special inventory representations are correct.
- [ ] Tree Index discovery triggers only on the approved successful-delivery event.

### Axe purchase capability (shop interface NOT APPROVED)

- [ ] Server purchase processing uses the six final coin-only axe prices.
- [ ] No additional unlock requirement is imposed beyond having enough coins.
- [ ] Buying an axe equips/replaces the current axe.
- [ ] Any previously purchased axe can be re-equipped through the Axe Shop without a second purchase.
- [ ] An unaffordable purchase does not deduct coins or grant damage.
- [ ] Duplicate or concurrent buy requests cannot double-grant or double-deduct.
- [ ] Server derives price and ownership; client-supplied price/tier is never trusted.
- [ ] Do not build shop UI/panel/window until the owner separately approves its interface.

### Tree Index

- [ ] All current tree types are represented.
- [ ] Locked entries conceal their normal identifying appearance/details.
- [ ] Unlocked entries show the correct tree art/model preview.
- [ ] Selecting an unlocked tree shows the approved detail fields.
- [ ] First-unlocked time remains stable after repeated deliveries.
- [ ] Index history remains after physical specimens are later removed.
- [ ] Base income/s is not misrepresented as current effective plot income.
- [ ] No pets/species/abilities/bonuses are invented.

### Inventory and HUD

- [ ] Stumps and Branches categories map to actual saved data.
- [ ] Ordinary stump/Branch counts are grouped by species.
- [ ] Special individual records retain provenance.
- [ ] No unapproved capacity cap is shown.
- [ ] Search/sort results match actual data.
- [ ] Empty states are clear.
- [ ] Hotbar and core gameplay input remain accessible.
- [ ] Windows open only on tap and close cleanly.
- [ ] Mobile targets, fonts, safe areas, and performance are acceptable.

## 18. Current implementation and verification state

The repository and production records show that these are still planned gameplay/UI systems, not completed gameplay.

| Area | Design status | Implementation/verification status |
|---|---|---|
| Tree spawning | Defined in S2 | Not present in inspected main v44 gameplay baseline |
| ChopService and final tree fall | Defined in S3 | Not present in inspected main v44 gameplay baseline |
| Stump lifecycle/carry | Defined in S4 | Not present in inspected main v44 gameplay baseline |
| Bat rules | Defined in S5 and separate BatSwing design reference | Not present in inspected main v44 gameplay baseline |
| Lobby delivery/inventory | Defined in S6 | Not present in inspected main v44 gameplay baseline |
| Branch Converter / Pre-planted Branch / Watering Pot | Branch conversion remains 3 seconds; D77 defines the waiting stage and watering-triggered size/growth transition | Gameplay implementation and Watering Pot inventory behavior not verified |
| Tree Index | Owner-approved presentation design | Not implemented in inspected main v44 HUD/UI baseline |
| Inventory HUD/window | This document's supporting design proposal | Not implemented in inspected main v44 HUD/UI baseline |
| Axe Shop | Six final coin-only axe prices approved; no sequential unlock requirement; previously purchased axes can be re-equipped without another charge | Building placement approved; shop interface not approved; server purchase functionality is approved as a capability but code implementation remains unverified |
| Physical shop/station/tree assets | Owner/modeler responsibility | Must inspect delivered assets before integration |

The inspected main experience v44 had no TreeService, ChopService, CarryService, BatService, SpecimenService, or EconomyService in the reviewed Server folder; StarterGui, StarterPlayerScripts, and StarterCharacterScripts were empty in that baseline. The latest isolated Phase 1 foundation candidate has a six-plot allocator, but that does not prove the extraction systems or HUD exist.

No runtime gameplay test, inventory save/load test, multi-client tree-fall test, lobby-delivery test, axe-purchase test, or mobile-performance test is claimed by this document.

## 19. Related Steal a Stump references

- Nugget Concept Master Guide v1.4 — primary game design authority.
- Systems S2–S8 and S10 — tree spawn, chop, stump lifecycle, bats, lobby delivery, Branch conversion, planting, and income.
- Tree Index, Pet Index and HUD Specification — approved Index fields and presentation.
- UX and Feel — mobile-first HUD, action feedback, delivery effect, and performance guidance.
- Economy — six axes, damage model, station progression, and tree economy.
- Content Registry — six biomes, species roster, rarity appearance rules, stump models, and animation/VFX checklists.
- Data and Remotes — server-authoritative state, remotes, profile schema, and exploit rules.
- Tree Growth Vision — Bottom-to-Top Layered Growth — **historical/superseded by D77**. Do not use its former slice-growth requirements; current behavior is in Field 05 and the Master Guide.
- BatSwing and StumpDropped — Combat and Stump-Displacement Design Reference — the approved bat-hit/drop adaptation.

---

**Core design statement:** A valuable Steal a Stump tree is not a dispenser for a secondary fruit. The tree itself is the prize. The player fells it, claims its stump, physically carries that stump through the competitive route, and secures it automatically by reaching the lobby. The stump then becomes the inventory item that feeds our own Branch conversion, Pre-planted Branch, mutation, watering, growth, collection and economy systems.


## 20. Verification plan and evidence boundary

No Steal a Stump code was changed by this reference-study task. No MOCK, STUDIO, or LIVE gameplay tests were performed for tree spawning, felling, stump pickup, lobby storage, Axe Shop purchases, Tree Index rendering, or inventory persistence.

The following checks are required when implementation is authorized:

### MOCK

- One final chop can resolve only one stump reward.
- Repeated final-hit, pickup, or delivery events cannot duplicate a stump.
- Held → Stored occurs once for a valid lobby delivery.
- A player with no Held stump cannot receive inventory.
- Ordinary stumps increment the correct species count.
- Special stumps create/update exactly one individual provenance record.
- Tree Index discovery is recorded only after the approved delivery event.
- First-unlocked timestamps never reset after repeat deliveries.
- Axe purchases allow any approved unowned axe when the player has sufficient coins; no additional unlock requirement is applied.
- Re-equipping a previously purchased axe is allowed without charging again.
- Invalid or client-supplied price/damage/ownership values are rejected.
- UI sort/filter functions operate only on the inventory/Index snapshot provided by the server.

### STUDIO

- Tree fall is visible and consistent for multiple clients.
- Only one stump appears after a tree is felled.
- Pickup attaches the correct stump visual and enforces one carried stump per player.
- Carry slowdown and drop/recovery rules remain correct.
- Lobby entry automatically stores the Held stump without a manual deposit action.
- The carry visual disappears only after server-confirmed storage.
- The inventory count/record and secured toast match.
- Tree Index unlocks the correct species and detail fields.
- The server accepts purchase of any approved unowned axe when its final coin price is affordable; there is no sequential unlock gate.
- Buying an axe equips it; previously purchased axes can be re-equipped without a second charge.
- Insufficient funds, malformed identifiers, duplicate/concurrent requests and ownership races are rejected safely.
- No Axe Shop UI/window test is applicable until the owner separately approves a shop interface.
- Inventory and Index windows are usable on mobile without covering movement/combat controls.
- Multi-client stump contests, bat hits, and concurrent tree chopping do not duplicate or lose items.
- Low-end phone performance meets the existing baseline target.

### LIVE-ONLY

Real profile persistence across server restarts, cross-server session behavior, and any live analytics delivery remain separate live-only checks. They require a separately scoped and explicitly approved isolated test plan. Do not use production player profiles or production DataStore keys. No live publication, production configuration change, purchase, or Robux spend is authorized by this design document.

**Evidence rule:** A written design, successful file commit, code compile, or MOCK test does not prove the player-facing gameplay works in Studio or in live servers. Each test result must be labelled PASS, FAIL, PARTIAL, SKIP, or UNVERIFIED and identify MOCK, STUDIO, or LIVE-ONLY evidence.
