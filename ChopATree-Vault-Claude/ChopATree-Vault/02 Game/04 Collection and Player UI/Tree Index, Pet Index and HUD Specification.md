---
title: Tree Index, Pet Index and HUD Specification
tags:
  - game
  - ui
  - index
  - collection
  - pets
created: 2026-12-17
status: owner-confirmed-design-specification
authority: Owner instruction of 2026-12-17; Master Guide v1.1 incorporates this specification
---

# Tree Index, Pet Index and HUD Specification

> [!important] Owner-confirmed design update — 2026-12-17
> The owner replaces the old Encyclopedia presentation with the **Index**, consisting of a Tree Index and Pet Index. The owner also defines the equipped-pet HUD panel and supplies a screenshot as UI inspiration. This specifies design intent only; it does not prove implementation or approve pet acquisition, hatching, balancing, or launch scope.

## 1. Terminology

- **Index**: the complete collection interface.
- **Tree Index**: all tree species/types currently present in the game.
- **Pet Index**: all pet types currently present in the game.
- **Equipped-pet HUD**: compact right-side display of the player's currently equipped pets.

Replace the former user-facing term **Encyclopedia** with **Index** throughout design and UI documentation. Historical references may retain the old term only when explicitly describing the superseded system or legacy implementation/data that needs migration.

## 2. Tree Index

The Tree Index contains all tree types that currently exist in Chop A Tree. Each entry is represented by a UI image/PNG of the tree model or an equivalent rendered tree-model preview.

### Locked entry

If the player has not unlocked a tree:
- Show the tree's silhouette, or a blank/obscured model that preserves the overall shape.
- Do not reveal the normal tree appearance or identifying information.
- Keep the entry visible so the player can understand that undiscovered entries remain.

### Unlocked entry

When unlocked:
- Replace the silhouette with the proper tree UI image/model.
- Make the entry selectable.
- Selecting it opens its detail panel.

### Tree detail panel

Show:
1. Tree name.
2. Tree description.
3. Date first unlocked.
4. Rarity.
5. Passive income per second — the general base/reference rate only.

The Index's income field is a catalogue reference value. It excludes mutation multipliers, totem bonuses, player-specific bonuses, temporary effects, and all other multiplier inputs. It must not be presented as the player's current effective income.

The first-unlocked timestamp is lifetime discovery history. Re-obtaining a tree does not overwrite it. Discovery history persists if the player later destroys/removes a planted specimen. Collection history is distinct from current stump/seed inventory and planted specimens.

## 3. Pet Index

The Pet Index appears below the Tree Index within the overall Index interface. A navigation control on the left side of the Index UI switches between Tree Index and Pet Index.
referenxe images:
[[Pet Index Reference Image.jpg]]
[[Pet Index Reference Image 2.jpg]]
[[README (Pet Index)]]

The Pet Index contains every pet type that exists in the game and groups/categorizes entries by rarity.

### Locked pet entry

- Show only the pet silhouette.
- Keep its entry visible.
- Hide its normal identifying appearance and details until unlocked.

### Unlocked pet entry

Show:
1. Pet name.
2. Rarity.
3. Passive benefits.
4. Date unlocked, if obtained through hatching.

Do not invent pet species, rarity weights, passive abilities, numerical benefit values, hatch odds, egg systems, acquisition methods, or equipment limits. The Pet Index presentation is approved; the pet economy/acquisition and implementation remain deferred/open unless separately approved. If no pets are currently defined in the content registry, the Pet Index has no fabricated entries.

## 4. Equipped-pet HUD

The screenshot's right-side **Animals** panel is the reference location for equipped-pet labels/cards. Replace that concept with a compact equipped-pet display.

Each equipped pet card/label should show:
- Pet image/icon.
- Pet name.
- Rarity.
- Passive benefit.

This is a summary of currently equipped pets, not the complete collection. The full collection and discovery details remain in the Pet Index. Do not invent an equipment capacity; mark it OPEN until explicitly decided.

The HUD must remain readable and uncluttered on mobile, with responsive behavior for PC and console. Pet benefit authority and equipped state are server-owned; the client displays server-provided state only.

## 5. Screenshot reference and scope

Owner-provided screenshot: Roblox UI screenshot supplied in the project conversation on 2026-12-17.

Study only:
- Left-side **Shop** button.
- Left-side **Index** button.
- Bottom-left currency/money display.
- Right-side **Animals** panel, reinterpreted as equipped-pet cards/labels.

Ignore the Daily Rewards window, level bar, bottom-right boosts, and all unrelated UI.

The screenshot is an inspirational reference for layout and visual hierarchy, not a pixel-perfect specification. Do not copy its unrelated features. Use bright, readable Roblox-style UI, clear rarity differentiation, recognizable locked silhouettes, consistent cards, large touch targets, and mobile-first responsive layout.

The screenshot binary is not embedded in this text record. It remains an owner-supplied conversation attachment; the design meaning and selected regions are recorded here. If the image is later added to the repository, store it under the vault's asset/reference convention and update this note with an Obsidian-relative embed.

## 6. Data and authority requirements

At the design-contract level, tree discovery records need:
- Stable tree identifier.
- Unlock/discovery state.
- First-unlock UTC timestamp.
- Rarity reference.
- Base passive-income reference.
- Description/content reference.

Pet discovery/equipment records need:
- Stable pet identifier.
- Unlock/discovery state.
- First-unlock UTC timestamp where applicable.
- Rarity reference.
- Passive-benefit definition/reference.
- Equipped state.

These are logical requirements, not an instruction to immediately create a save-schema migration. Inspect the current profile schema before implementation, reuse existing structures where sound, and document any required migration/version bump before changing live player data.

Server authority:
- Server validates and records tree/pet unlocks.
- Server owns equipped-pet state and computes/authorizes passive benefits.
- Client cannot grant discoveries, set rarity, alter income, equip unowned pets, or send benefit values.
- UI remotes carry display data; all state-changing requests are validated and rate-limited.

## 7. Scope boundaries

- Index and its tree/pet presentation are approved design direction.
- Pet acquisition, hatching, egg shops, species, passive benefit values, rarity distribution, and equip capacity remain DEFERRED/OPEN.
- This update does not override the rule that eggs and pets are not part of the launch implementation scope unless the owner separately changes that scope.
- No mutation or totem income formula is changed.
- Tree base income shown in the Index is a reference value, not a replacement for actual economy calculation.
- No Roblox UI or gameplay implementation is implied.

## 8. Related records

- [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.1]] — current design authority.
- [[Game Identity and Inspirations]] — map/base/Greedmark inspiration mapping.
- [[Decisions]] — owner-approved design decisions and deferred scope.
- [[UX and Feel]] — HUD and responsive UI requirements.
- [[Content Registry]] — actual tree/pet content and asset status.
- [[Data and Remotes]] — persistence and server-authority implementation contracts.
