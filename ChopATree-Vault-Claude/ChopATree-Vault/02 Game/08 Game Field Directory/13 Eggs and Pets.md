---
title: Field Specification - Eggs and Pets
tags: [game, field, eggs, pets, egg-shop, bloodmoon]
updated: 2026-12-26
authority: Master Guide v1.4; Decisions D33, D39-D40; owner Bloodmoon direction 2026-12-26
---

# Field 13 — Eggs and Pets

> [!important] Purpose
> This page contains the approved egg category names and rarity mapping, the Pet Index and equipped-pet presentation boundaries, and the separate future Bloodmoon event egg/pet system. Egg contents and pet content remain owner-led production; do not invent them.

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

## 5. Bloodmoon event egg list and pets

Bloodmoon has its own **separate event Egg Shop list** and event-specific pets. It is not an ordinary egg category and must not be folded into the six ordinary egg names above.

Approved direction:
- event-only egg list;
- event pets;
- unique event pattern and appearance;
- recurring Bloodmoon event start exactly once every hour;
- dedicated player-facing and remote/server behavior.

The event-specific egg names, contents, rarity, currency, prices, odds, event pets, abilities, passive benefits and acquisition method are all deferred to late production. Do not create placeholders that look like approved content or re-use ordinary Egg Shop entries without owner approval.

## 6. Monetization/policy dependency

The Egg Shop's existence does not authorize direct Robux egg sales or random egg outcomes bought using Robux-funded coins. The exact egg currency and acquisition model remain OPEN. If a future egg is randomized and can be purchased using currency supplied by Coin Developer Products, its design must be reviewed against current Roblox paid-random-item requirements and any account restrictions before implementation.

The current approved paid probability modifier is the Luck ×2 Developer Product, which affects only fresh seed size rolls. It does not authorize paid egg randomness.

## 7. Sources and dependencies

- Master Guide v1.4 S19; §§6.3, 8.7.
- Decisions D33, D39 and D40.
- Owner Bloodmoon direction 2026-12-26.
- [[02 Biomes]], [[07 Weather and Events]], [[10 Monetization]], [[11 Index and Showcase]], [[15 UX, Analytics and Mobile Performance]].
