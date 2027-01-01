---
title: Field Specification - Totems
tags: [game, field, totems, income, offline]
updated: 2027-01-01
authority: Master Guide v1.5; Decisions D20, D45, D71, D80 and D94; owner approvals through 2027-01-01
---

# Field 08 — Totems

> [!important] Purpose
> Totems are hidden biome purchases that permanently improve the owner's matching-tier planted trees and, for the top two tiers, extend offline income. They are not Equipment Shop stock and do not affect other players' plots.

## 1. Discovery and purchase loop

1. A player enters the corresponding biome.
2. The player finds that biome's hidden totem location.
3. The server verifies that the player has discovered/reached the correct totem location and is in the correct biome.
4. The player requests a purchase.
5. The server checks the price, personal cooldown, ownership cap and available coins.
6. On success, the totem copy is permanently recorded for that player.

Totems are purchased with coins. The location is hidden in the corresponding biome; totems are not sold at the Equipment Shop.

## 2. Final totem values (D45)

| Biome tier | Totem | Price | Matching-tree income bonus | Purchase cooldown | Offline extension |
|---:|---|---:|---:|---:|---:|
| 1 | Mossroot Idol | 8,600 | +20% | 2 hours | — |
| 2 | Emberleaf Pillar | 192,000 | +30% | 3 hours | — |
| 3 | Sunscar Obelisk | 3,904,000 | +45% | 4 hours | — |
| 4 | Glimmervault Spire | 66,560,000 | +60% | 6 hours | — |
| 5 | Moonwhisper Shrine | 1,024,000,000 | +80% | 8 hours | +1 hour |
| 6 | Seraph Crown | 13,107,200,000 | +100% | 12 hours | +2 hours |

These are the D80 re-scaled totem prices in Master Guide §5.12. D80 changes the biome-tier income ratio from 125× to 10× and preserves the intended time-to-afford through re-scaled axe, expansion and totem prices. Older payback figures in the pre-D80 Economy Values record are historical and are not current model results.

## 3. Ownership, cap and cooldown

- Ownership is **per-player** and permanent.
- A player may own up to **two copies of each biome totem type**.
- Cooldowns are personal per player and per totem type.
- The purchase cooldown starts after a successful purchase.
- A purchase by one player does not block another player from buying their own copy.
- The same player's cooldown and ownership count are checked on the server.
- Totem effects do not transfer to other players.

A totem's permanent ownership is separate from whether a tree currently lies inside its radius.

## 4. Coverage and stacking

- Each totem copy can affect up to **six matching-tier planted trees** in its owner's plot, within its configured coverage radius.
- Only matching-biome-tier trees receive that totem's bonus.
- If two same-tier copies overlap the same tree, that tree receives the bonus only once; the same-tier bonus does not stack.
- The six-tree limit is a maximum coverage cap, not a claim that the current map geometry necessarily places six trees inside the radius.
- Exact world locations, radius measurements and actual coverage require spatial validation against the new owner-approved map export in isolated Rustudio.

## 5. Income calculation

A matching-tier totem adds its approved income bonus to the tree's totem modifier:

**TotemModifier = 1 + applicableIncomeBonus**

The full tree income modifier is:

**MutationFactor = 1 + Σ(each distinct mutation multiplier − 1)**

**min(40, rarityMultiplier × sizeMultiplier × MutationFactor × TotemModifier)**

Example structure: a matching Tier 3 tree with a +45% applicable totem bonus uses a TotemModifier of **1.45**. Its full multiplier is still subject to the overall ×40 cap after rarity, size, the additive mutation factor and totem modifier are combined.

A tree must not receive two copies of the same tier's bonus because two same-tier coverage radii overlap.

## 6. Offline credit extension

Only the top two totems extend the offline window:
- Moonwhisper Shrine: +1 hour.
- Seraph Crown: +2 hours.

Extensions **do not add together**. The highest owned extension applies.

**OfflineWindowMaximum = 8 hours + HighestOwnedOfflineExtension**

The maximum is therefore **10 hours**, not 11 hours. The server computes credit from approved planted-tree income and elapsed UTC time, clipped at the 9-quadrillion balance cap.

Offline extensions are not multipliers on coins per second; they extend the allowed away-time interval.

## 7. Removed totem effects

The following are removed and must not be reintroduced as totem benefits:
- size luck;
- mutation chance.

Weather and the paid Luck Developer Product are handled separately in [[07 Weather and Events]] and [[10 Monetization]].

## 8. Implementation requirements and open verification

Server-side purchase checks:
- player identity and totem ownership;
- correct biome and discovered location;
- personal cooldown;
- two-copy ownership cap;
- approved server-side coin price and sufficient balance;
- atomic coin deduction and ownership grant;
- no client-supplied price, bonus, cooldown or ownership count.

Still requires evidence:
- each totem's actual placed location;
- radius dimensions;
- number of eligible matching-tier trees covered by real plot geometry;
- overlap behavior in actual map placement;
- persisted per-player ownership and cooldown timestamps.

## 9. Sources and dependencies

- Master Guide v1.5 §5.12; Decisions D45 and D80.
- Decisions D20 and D45.
- Economy Values §§4 and 6 for model assumptions/payback notes; use current owner-approved mapping/status.
- [[02 Biomes]], [[05 Plots and Growth]], [[09 Shops and Coin Economy]], [[14 Data, Remotes, Persistence and Security]].
