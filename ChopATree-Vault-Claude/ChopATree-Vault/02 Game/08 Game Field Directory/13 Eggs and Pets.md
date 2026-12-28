---
title: Field Specification - Eggs and Pets
tags: [game, field, eggs, pets, egg-shop, bloodmoon]
updated: 2026-12-26
authority: Master Guide v1.4; Decisions D33, D39-D40 and D74; owner Bloodmoon directions 2026-12-26 and 2026-12-28
---

# Field 13 — Eggs and Pets

> [!important] Purpose
> This page contains the six ordinary egg category names/mappings, Pet Index/equipped-pet presentation rules, and the first-release Bloodmoon Egg and event-pet scope. Ordinary and event pet details not explicitly approved remain owner-led production; do not invent them.

## 1. Ordinary Egg Shop inclusion and names

Egg Shop is officially included. Its physical placement is approved. The following names and rarity mappings are approved:

| Egg name | Rarity | Name/mapping status | Contents | Visual design |
|---|---|---|---|---|
| Wild | Common | APPROVED | OPEN owner-led production | Not designed |
| Enchanted | Uncommon | APPROVED | OPEN owner-led production | Not designed |
| Ancient | Rare | APPROVED | OPEN owner-led production | Not designed |
| Primal | Legendary | APPROVED | OPEN owner-led production | Not designed |
| Mystic | Mythical | APPROVED | OPEN owner-led production | Not designed |
| Eternal | Secret | APPROVED | OPEN owner-led production | Not designed |

Egg names and category mapping are approved. The Egg Shop building placement is approved; its interface/window/layout is not approved.

## 2. Ordinary egg and pet content — OPEN

The owner has not supplied:
- which pets are inside each egg;
- pet species names or species-to-egg mapping;
- pet visual designs or animations;
- pet abilities and passive benefits;
- numerical pet benefit values;
- hatch odds and rarity weights;
- egg price, currency and acquisition/hatching rules;
- maximum equipped pets;
- pet inventory/equip behavior;
- how pet benefits interact with tree income, mutations, totems or progression.

Do not create proposed pet names, eggs' contents, odds, abilities or benefits in this specification. The owner will supply those decisions.

## 3. Pet rarity

The approved pet rarity order is:

**Common → Uncommon → Rare → Legendary → Mythical → Secret**

This is a category order only. Tree spawn probabilities and tree income multipliers do **not** transfer to pets. Pet probabilities and benefits remain OPEN.

## 4. Pet Index and equipped-pet presentation

The Pet Index presentation is approved:
- appears below Tree Index in the overall Index interface;
- uses a left-side navigation control to switch between Tree Index and Pet Index;
- groups pet entries by rarity;
- shows a silhouette while locked;
- reveals approved content only when unlocked.

An unlocked pet entry may show:
1. pet name;
2. rarity;
3. approved passive benefits;
4. first-discovered/unlocked date where applicable.

The right-side equipped-pet HUD is a compact display, not the full collection. It is intended to show pet image/icon, name, rarity and approved passive benefit. Do not show a fabricated pet or assume an equip count.

Actual Pet Index entries, ownership state, abilities and passive calculations cannot be populated until the owner supplies the pet design and acquisition rules.

## 5. Bloodmoon Egg and event pets — first-release scope (D74)

The **Bloodmoon Egg** is a dedicated event-only egg approved for the first public release. It is separate from the six ordinary Egg Shop categories above and must not be folded into or presented as an ordinary egg.

Approved direction:
- one dedicated Bloodmoon Egg category/item for the event;
- multiple distinct Bloodmoon-exclusive pet types are hatchable from the Bloodmoon Egg;
- the egg and pets belong to the first-release Bloodmoon themed event, with its separate event-only weather;
- the previously approved Bloodmoon event start cadence remains exactly once per hour;
- event-specific server-owned hatch/ownership state and client/remote behavior are required.

Still OPEN for owner-led definition and balance:
- exact number and names of Bloodmoon pets/species;
- pet rarity assignments, abilities, passive benefits and numerical values;
- pet inventory/equip rules and maximum equip capacity;
- Bloodmoon Egg acquisition method, event currency/cost, price, hatching rules and hatch odds;
- whether any special event reward or milestone grants eggs/pets;
- visual designs, models, icons, animations and other supplied assets.

Do not transfer the ordinary pet/tree rarity weights or ordinary egg contents into Bloodmoon. Do not invent placeholders that look approved. The first-release inclusion is approved; detailed content and implementation are not complete until specified, integrated and tested. Owner/modelers supply the visual assets.

## 6. Monetization/policy dependency

The Egg Shop's existence and the Bloodmoon Egg approval do not authorize direct Robux egg sales or random egg outcomes bought using Robux-funded coins. The Bloodmoon Egg's currency and acquisition model remain OPEN. If the egg is randomized and can be purchased using currency supplied by Coin Developer Products or another Robux-funded path, its design must be reviewed against current Roblox paid-random-item requirements and any account restrictions before implementation. Do not assume the egg is paid or Robux-funded.

The current approved paid probability modifier is the Luck ×2 Developer Product, which affects only fresh seed size rolls. It does not authorize paid egg randomness.

## 7. Sources and dependencies

- Master Guide v1.4 S19; §§6.3, 8.7.
- Decisions D33, D39 and D40.
- Owner Bloodmoon directions 2026-12-26 and D74 (2026-12-28).
- [[02 Biomes]], [[07 Weather and Events]], [[10 Monetization]], [[11 Index and Showcase]], [[15 UX, Analytics and Mobile Performance]].
