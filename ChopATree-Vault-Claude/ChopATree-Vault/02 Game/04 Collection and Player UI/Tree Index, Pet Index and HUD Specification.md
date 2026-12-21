---
title: Tree Index, Pet Index and HUD Specification
tags:
  - game
  - ui
  - index
  - collection
  - pets
created: 2026-12-17
updated: 2026-12-21
status: owner-approved design specification; implementation not verified
authority: Owner decisions D32-D33 and D46; Master Guide v1.4
---

# Tree Index, Pet Index and HUD Specification

> [!important] Current authority
> The Index consists of a Tree Index and a Pet Index. Design approval does not prove UI, data persistence or rewards are implemented. [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]] and Decisions D39-D55 govern current behavior.

## 1. Terminology and rarity

- **Index:** overall collection interface.
- **Tree Index:** tree species and mutation discovery records.
- **Pet Index:** pet collection/discovery presentation.
- **Equipped-pet HUD:** compact display of currently equipped pets.

Approved rarity order for trees and pets:

**Common → Uncommon → Rare → Legendary → Mythical → Secret**

Secret is a distinct top rarity. Exact odds and rarity-specific numbers are not defined in this UI specification.

## 2. Tree Index

The Tree Index records tree species and mutation discoveries, independent of current inventory or planted specimens.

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
The Tree Index also records mutation discovery. A tree's species and mutation discovery records must be separate enough to track both species completion and mutation completion without treating the same specimen as multiple species. The final exact schema is an engineering decision after current profile inspection.

### Persistence and milestones
- First-discovery timestamp is persistent and never overwritten by a later rediscovery.
- Destroying/removing a planted specimen does not erase discovery history.
- Discovery history is separate from current stump/seed inventory and planted specimens.
- Collection completion rewards and Index rewards at **25%, 50%, 75% and 100%** are APPROVED.
- Exact reward contents/amounts, denominator rules, whether species and mutation categories have separate completion percentages, and how new future content affects the denominator remain OPEN until specified by the owner.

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

Pet rarity uses the approved six-tier ladder. Pet species, visual designs, abilities, passive values, acquisition rules, hatch contents, rarity weights, odds and equipment capacity remain OPEN for owner-led production. Do not invent pet entries or draft suggestions. The owner will provide the content.

## 4. Equipped-pet HUD

The right-side panel is reserved for a compact equipped-pet summary. Each card/label is intended to show:
- Pet image/icon.
- Pet name.
- Rarity.
- Approved passive benefit.

This is not the full collection. Pet state and benefits are server-owned. No pet should be displayed until actual approved content and player ownership/equip state exist. Equipment capacity remains OPEN.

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
- Egg Shop inclusion and egg names/mapping: APPROVED in the Content Registry; the egg contents/visuals/acquisition details remain OPEN.
- Pet content/designs/abilities/passives/odds/equip capacity: OPEN owner-led production.
- Shop UI and shop interface designs: NOT APPROVED.
- No implementation, data migration, UI build or live behavior is implied by this design specification.

## 8. Related records

- [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]] — sole current design authority.
- [[02 Game/06 Decisions and Governance/Decisions|Decisions]] — owner-approved updates D39–D55.
- [[02 Game/01 World and Content/Content Registry|Content Registry]] — approved names and actual asset status.
- [[02 Game/05 Technical Architecture/Data and Remotes|Data and Remotes]] — persistence and server-authority contracts.
- [[02 Game/04 Collection and Player UI/UX and Feel|UX and Feel]] — mobile and HUD requirements.
