---
title: Tree Index, Pet Index and HUD Specification
tags:
  - game
  - ui
  - index
  - collection
  - pets
created: 2026-12-17
updated: 2026-12-29
status: owner-approved design specification; implementation not verified
authority: Master Guide v1.4; Decisions D46-D47, D65-D67 and D75
---

# Tree Index, Pet Index and HUD Specification

> [!important] Current authority
> The Index consists of a Tree Index and a Pet Index. Design approval does not prove UI, data persistence or rewards are implemented. Master Guide v1.4 and Decisions D39-D67 and D77 govern current behavior.

## 1. Terminology and rarity

- **Index:** overall collection interface.
- **Tree Index:** tree species and mutation discovery records.
- **Pet Index:** pet collection/discovery presentation.
- **Equipped-pet HUD:** compact display of currently equipped pets.

Approved rarity order for trees and pets:

**Common → Uncommon → Rare → Legendary → Mythical → Secret**

Secret is a distinct top rarity. Ordinary egg outcome odds and pet passive values are approved in [[../08 Game Field Directory/13 Eggs and Pets]]; the Pet Index should display the approved values for each owned pet.

## 2. Tree Index

The Tree Index is a persistent discovery record for tree species and mutation types. It is not a list of currently held stumps/branches or currently active planted trees. Under D67/D77, species discovery is triggered when the qualifying returner places the converted Branch in their plot as a Pre-planted Branch; each mutation discovery is triggered separately when that distinct mutation is applied to the same specimen while it remains Pre-planted.

**Pre-planted Branch status display (D77):** while a specimen is waiting in Pre-planted Branch, show its tree name, rarity, acquired mutation list and current Branch Luck multiplier. The Branch Luck value is calculated by the server and is the current value at the time the panel refreshes; it is not a mutation, rarity tier or guaranteed size. The value is rounded to two decimals for display. Watering locks the mutation list and effective size-luck source and commits one final size. After the silhouette reel stops, show the corresponding final size label—Small 2× BIG!, Medium 4× BIG!, Large 7× HUGE!, or Gigantic 10× GIGANTIC!—and the final rolled size/specimen display. Labels are presentation only; actual size odds and income factors remain unchanged. Exact screen layout remains a UI/modeler implementation task; the reveal assets are owner/modeler supplied.

### Locked entry
- Show a recognizable silhouette or blank/obscured model.
- Keep the entry visible.
- Do not reveal normal identifying appearance/details until unlocked.

### Unlocked entry
- Show the proper tree image/model.
- Make the entry selectable.
- Selecting it opens the detail panel.

### Tree detail panel
Show:
1. Tree/species name.
2. Description.
3. First-discovered UTC date/time.
4. Rarity.
5. General base passive income per second (catalogue reference only; exclude mutation, totem, player-specific and temporary multipliers).

### Mutation discovery

Species and mutation discovery are separate records. The same qualifying returner must carry the specimen from a biome into the lobby, receive its automatic storage, convert it to a Branch and place it in their own plot as a Pre-planted Branch. That confirmed transition records the species. Each later distinct mutation is recorded when the server confirms its application to that same specimen during the Pre-planted Branch stage. Watering is not required for mutation discovery; it ends the mutation-acquisition window. Lobby delivery and Branch conversion alone do not unlock the species. If a stump is stolen, the player who carries it into the lobby may qualify, but that same player must later convert and place it. A specimen acquired through lobby floor-drop/claim can still be converted, placed and watered for normal gameplay/income, but it does not grant the claimant Tree Index progress. The specimen's qualifying-returner identity is not transferred by a floor-drop. Merely damaging a tree, picking up a stump without securing it, exchanging/claiming a lobby floor-drop, or seeing another player's specimen does not unlock the record.

Each species entry and each distinct mutation type is tracked once. A qualifying specimen can unlock its species on Pre-planted Branch placement, then unlock each previously undiscovered mutation type as each mutation is applied during that stage. It never counts as several species.


### Persistence and milestones

- First-discovery UTC timestamps persist: the species timestamp is written when a qualifying specimen enters Pre-planted Branch, and each mutation timestamp is written when that distinct mutation is applied. Later rediscoveries do not overwrite them.
- Destroying/removing a planted specimen does not erase discovery history.
- Discovery history is separate from current stump/Branch inventory and planted specimens. A lobby floor-drop/claim changes item possession but never transfers the Index-qualified-returner identity.
- The launch Tree Index completion denominator is frozen to the approved launch species and mutation-type catalog. Each distinct species counts once and each distinct mutation type counts once; the denominator is not every possible species × mutation combination.
- The UI may show separate species and mutation sub-progress, but milestone rewards use one combined overall percentage.
- Future additions use a new versioned collection. New content does not lower old completion percentages, revoke already-earned rewards or silently change a player's launch denominator.
- One reward is claimable once per player per milestone per collection version.

| Combined completion | Reward basis minutes |
|---:|---:|
| 25% | 30 |
| 50% | 60 |
| 75% | 120 |
| 100% | 240 |

`rewardIncomeBasisPerSecond = max(currentTotalPassiveIncomePerSecond, baseIncomeForHighestOwnedAxeTier)`.
`rewardCoins = floor(rewardIncomeBasisPerSecond × 60 × rewardBasisMinutes)`.
Free Index rewards are clipped to the available balance space under the 9-quadrillion cap; they do not create a pending paid-remainder entry.




## 2A. Other-player planted-tree status inspection (D65)

Other players' planted trees are intended to be visible on their normal plots as a social-progression/status surface. A visitor should be able to identify the planted specimen's species and rarity and inspect the **actual server-calculated passive income per second** credited by that planted tree. Where relevant, its locked size and mutation identities may also be shown so the income result is understandable.

This public planted-tree inspection is separate from the Tree Index detail panel: the Index continues to show general catalogue base income, while a planted-tree inspection reports the current effective income for that owner's specimen and applicable modifiers. Seeing another player's tree does not grant ownership, inventory access or a discovery unlock. It is not a trade-price estimate or guaranteed exchange value.

D65 approves the information goal, not a specific screen, floating label, prompt, range or layout. Those presentation details remain open for owner approval and mobile-readability review. Do not create physical pedestals; D59 remains rejected.

## 3. Pet Index

The Pet Index appears below the Tree Index in the overall Index interface. A left-side navigation control switches between Tree Index and Pet Index.

Reference images:
- [[Pet Index Reference Image.jpg]]
- [[Pet Index Reference Image 2.jpg]]
- [[README (Pet Index)]]

### Locked pet entry
- Show only the pet silhouette.
- Keep the entry visible.
- Hide normal identifying appearance/details until unlocked.

### Unlocked pet entry
When the owner supplies pet content, show:
1. Pet name.
2. Rarity.
3. Approved passive benefits.
4. First-discovered/unlocked date, where applicable.

Ordinary pet species, assigned rarities, signature passives, check/cooldown values, bonus-trait design and hatch odds are APPROVED by D75. The 30-pet roster is:

- **Wild:** Acorn Mouse (Common), Mossback Toad (Rare), Verdant Stag (Legendary), Elderbloom Owl (Mythical), Worldroot Guardian (Secret).
- **Enchanted:** Dewdrop Fawn (Common), Moonpetal Moth (Rare), Glowcap Fox (Legendary), Willowlight Sprite (Mythical), Enchanted Warden (Secret).
- **Ancient:** Rootback Turtle (Common), Amber Lynx (Rare), Runestone Ram (Legendary), Fossil Crown Stag (Mythical), Elderstone Behemoth (Secret).
- **Primal:** Emberpaw Wolf (Common), Thunderhorn Elk (Rare), Ironbark Bear (Legendary), Sunscale Drake (Mythical), Stormcrest Eagle (Secret).
- **Mystic:** Dreamroot Dryad (Common), Aurora Serpent (Rare), Starveil Kitsune (Legendary), Moonfire Phoenix (Mythical), Celestial Kirin (Secret).
- **Eternal:** Everbound Guardian (Common), Chrono Wyrm (Rare), Astral Behemoth (Legendary), Eclipse Sovereign (Mythical), Voidbloom Dragon (Secret).

All exact passive values are in Field 13. Maximum equipped pets, inventory capacity/overflow, duplicate handling and deterministic equip ranking remain OPEN. Pet models and visual assets remain owner/modeler-supplied.

## 4. Equipped-pet HUD

The right-side panel is reserved for a compact equipped-pet summary. Each card/label is intended to show:
- Pet image/icon.
- Pet name.
- Rarity.
- Approved passive benefit.

This is not the full collection. Pet state and benefits are server-owned. Approved pet content now exists under D75. Display a pet only when server-confirmed ownership/equip state exists. Pet identity, rarity, passive benefits and equip state remain server-owned. Equipment capacity remains OPEN.

## 5. Visual direction and UI reference

Study only:
- Left-side Shop entry point.
- Left-side Index entry point.
- Bottom-left currency/money display.
- Right-side Animals panel, reinterpreted as equipped-pet cards/labels.

Ignore Daily Rewards, level bar, bottom-right boosts and unrelated UI elements. Use bright, readable Roblox-style cards, recognizable locked silhouettes, consistent rarity differentiation and mobile-first touch targets. Do not assume this screenshot is a pixel-perfect layout specification.

The Egg Shop building placement is approved, but shop interfaces are not approved. This does not grant approval to design/build shop UI.

## 6. Data and authority requirements

Logical Tree Index record requirements:
- Stable tree/species identifier.
- Discovery/unlock state.
- First-discovery UTC timestamp.
- Rarity reference.
- Base-income reference.
- Description/content reference.
- Mutation discovery records and their own discovery state/timestamps.

Logical Pet Index record requirements:
- Stable pet identifier.
- Discovery/unlock state.
- First-discovery UTC timestamp where applicable.
- Rarity reference.
- Approved passive-benefit reference.
- Equipped state (only when pet content/equipment is approved).

These are design-level data requirements, not permission to perform a live profile migration. Inspect the actual schema, reuse suitable existing structures and write a migration plan before changing saved data.

Server authority:
- Server validates and records discoveries.
- Server owns equipped-pet state and computes/authorizes passive benefits.
- Client cannot grant discoveries, set rarity, alter income/benefits or equip unowned content.
- UI remotes carry display data only; state-changing requests are validated and rate-limited.

## 7. Scope and approval boundaries

- Tree Index species/mutation discovery tracking and persistent first-discovery timestamps: APPROVED.
- Collection completion and Index milestone rewards at 25%, 50%, 75%, 100%: APPROVED; reward values/denominators OPEN.
- Pet Index presentation: APPROVED.
- Six-tier rarity ladder for trees and pets: APPROVED.
- Ordinary Egg Shop names, coin-price bands, per-player hourly stock chances, 30 pet outcomes, hatch odds and passive design: APPROVED by D75. One exact fixed price within each band remains unselected.
- Maximum equipped pets, inventory capacity/overflow, duplicate handling and exact hatch presentation/duration remain OPEN. D77 defines the mutation-passive target state as Pre-planted Branch and defines mutation Index recording at successful mutation application; target selection, timing and offline event behavior remain open.
- Egg and pet visual designs, models, icons, rigs and animations remain owner/modeler work; Egg Shop UI is NOT APPROVED.
- Bloodmoon Egg/event-pet contents and acquisition details remain OPEN under D74.
- Shop UI and shop interface designs: NOT APPROVED.
- No implementation, data migration, UI build or live behavior is implied by this design specification.

## 8. Related records

- [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]] — sole current design authority.
- [[02 Game/06 Decisions and Governance/Decisions|Decisions]] — owner-approved updates D39–D65.
- [[02 Game/01 World and Content/Content Registry|Content Registry]] — approved names and actual asset status.
- [[02 Game/05 Technical Architecture/Data and Remotes|Data and Remotes]] — persistence and server-authority contracts.
- [[02 Game/04 Collection and Player UI/UX and Feel|UX and Feel]] — mobile and HUD requirements.
