---
title: Field Specification - Index and Showcase
tags: [game, field, index, collection, showcase, leaderboards, pedestals]
updated: 2026-12-26
authority: Master Guide v1.4; Decisions D32-D33, D46-D47; later owner clarifications
---

# Field 11 — Index and Showcase

> [!important] Purpose
> This page separates three different things: the specimen card, the Index collection interface and a physical pedestal. They are not interchangeable.
>
> This is the full design specification. UI, rewards, persistent records and leaderboard behavior must still be verified in implementation.

## 1. Terminology

| Term | What it is | What it is not |
|---|---|---|
| **Specimen card** | Compact UI card summarizing one current specimen | Not a physical stand, inventory slot or planted tree |
| **Tree Index** | Persistent collection record of species and mutation discoveries | Not the current stump/seed inventory |
| **Pet Index** | Collection presentation for owner-supplied pet content | Not permission to invent pets |
| **Pedestal** | Physical plot display stand showing a non-producing trophy replica of a best Index-recorded specimen | Not a functional tree, income source or inventory item |
| **Leaderboard** | Global ranked display of approved player metrics | Not a seasonal/server challenge board |

## 2. Tree Index — discovery rules

Tree Index records:
- each distinct tree species;
- each distinct mutation type;
- first-discovery UTC timestamp;
- rarity and catalogue reference data.

A discovery is earned when the player **successfully secures the stump by delivering it into the lobby**.

Rules:
- Merely seeing a tree does not unlock it.
- Chopping or damaging a tree does not unlock it.
- Picking up a stump but not securing it in the lobby does not unlock it.
- If the stump is stolen, the player who successfully delivers that specimen receives the discovery.
- A delivered specimen with multiple distinct mutation types can unlock its species plus each previously undiscovered mutation type.
- Each species and each mutation type is counted once.
- First-discovery timestamps are UTC and are never overwritten by later rediscovery.
- Destroying a planted tree does not erase Index history.
- Discovery history persists independently of stump/seed inventory and planted specimens.

## 3. Locked and unlocked Tree Index entries

### Locked entry
- Show a recognizable silhouette or blank/obscured model.
- Keep the entry visible in the catalogue.
- Do not reveal normal identifying appearance/details until unlocked.

### Unlocked entry
- Reveal the proper tree image/model.
- Make the entry selectable.
- Selecting it opens its detail panel.

### Tree detail panel

Show:
1. Tree/species name.
2. Description.
3. First-discovered UTC date/time.
4. Rarity.
5. General base passive income per second.

The displayed income is catalogue reference data only. It excludes mutations, totems, player-specific bonuses and temporary multipliers.

## 4. Completion denominator and milestone rewards (D46)

The launch Tree Index denominator is frozen to the approved launch species and mutation-type catalogue:
- each distinct species counts once;
- each distinct mutation type counts once;
- it does **not** count every possible species × mutation combination.

The UI may display separate species and mutation sub-progress. Milestone rewards use one combined overall completion percentage.

Future content uses a new versioned collection. New content must not:
- reduce previously earned completion;
- revoke an already-earned milestone reward;
- silently change the player's launch denominator.

One reward is claimable once per player per milestone per collection version.

| Combined completion | Reward-income minutes |
|---:|---:|
| 25% | 30 |
| 50% | 60 |
| 75% | 120 |
| 100% | 240 |

**rewardIncomeBasisPerSecond = max(currentTotalPassiveIncomePerSecond, baseIncomeForHighestOwnedAxeTier)**

**rewardCoins = floor(rewardIncomeBasisPerSecond × 60 × rewardIncomeMinutes)**

Free Index rewards are clipped to available room below the 9-quadrillion balance cap. They do not create a pending paid remainder queue.

The exact final launch species/mutation denominator must be snapshotted from the approved Content Registry before implementation.

## 5. Pet Index presentation

The Pet Index:
- appears below the Tree Index within the overall Index interface;
- is selected through a left-side navigation control;
- groups pets by rarity;
- keeps locked entries visible as silhouettes;
- reveals proper details only after unlock.

When the owner supplies pet content, an unlocked pet entry shows:
1. Pet name.
2. Rarity.
3. Approved passive benefits.
4. First-discovered/unlocked date, where applicable.

Pet rarity uses **Common → Uncommon → Rare → Legendary → Mythical → Secret**. Species, visual designs, abilities, passive values, hatch contents, acquisition rules, rarity weights, odds and equipment capacity remain OPEN owner-led production. Do not invent pet entries or draft suggestions.

## 6. Equipped-pet HUD

A compact right-side panel is reserved for equipped pets, not the full collection. Each card/label is intended to show:
- pet image/icon;
- pet name;
- rarity;
- approved passive benefit.

Pet state and benefits are server-owned. No pet should be shown until the owner has supplied actual content and the player has a real approved ownership/equip state. Maximum equipped-pet capacity remains OPEN.

## 7. Pedestals — physical trophy showcase

Pedestals are physical display stands placed on the player's plot.

They:
- show a **non-producing trophy replica** of the player's best Index-recorded specimen;
- unlock through approved Index milestones;
- are never sold;
- do not produce coins;
- are not functional planted trees;
- are not inventory items;
- do not create a duplicate usable specimen.

The actual specimen remains governed by inventory/plot state. The pedestal shows a trophy representation for visitors and the owner. Exact pedestal count, model dimensions, display slot layout and the detailed “best specimen” ranking/tie rules must be taken from the current approved UI/asset specification if supplied; do not infer them from the display concept.

## 8. Four permanent global leaderboards (D47)

The boards are permanent global boards, across servers. There are no weekly, seasonal or server-specific challenge resets.

| Board | Metric |
|---|---|
| Most Speed | Permanent WalkSpeed from the D51 curve; excludes temporary paid-time multiplier and carrying slowdown. Points permanently earned during paid Speed time remain counted. |
| Most Stumps Carried | Count of unique stump IDs successfully delivered into the player's lobby/inventory, not pickup attempts. |
| Most Stumps Stolen | Count of qualifying bat-hit transfers that the thief successfully delivers, subject to D57. |
| Highest Passive Income | Current server-calculated total planted-tree income per second, including rarity, size, mutations and applicable totem bonuses; excludes offline extension. |

Rules:
- Equal scores share rank.
- Server-owned global OrderedDataStores hold ranked state.
- Permanent counters update only when increased.
- Current income refreshes after relevant plot changes.
- Current-income writes are throttled to at most **one per player per 60 seconds**, plus join/leave reconciliation.
- The server computes the metric; clients cannot submit or alter board scores.
- Cross-server persistence/recovery and OrderedDataStore budgets require real technical testing.

## 9. Presentation references and UX constraints

Approved Index direction:
- locked silhouette and unlocked proper tree image/model;
- Tree Index first and Pet Index below it;
- left-side navigation;
- the Index is a collection display, not a generic inventory list.

Approved HUD direction:
- Shop and Index entry points on the left;
- currency and passive-income display at bottom-left;
- carry indicator, bat action, spectacle objective and contextual action;
- reserved right-side area for equipped pet cards once approved pet content exists.

Do not build shop interfaces from this Index approval. Shop UI remains separately NOT APPROVED.

## 10. Sources and dependencies

- Master Guide v1.4 S9, S16, S17; §§5.6, 5.13 and 8.5–8.7.
- Decisions D32, D33, D46 and D47.
- [[03 Trees and Specimens]], [[04 Stump Extraction and Combat]], [[09 Shops and Coin Economy]], [[13 Eggs and Pets]], [[14 Data, Remotes, Persistence and Security]], [[15 UX, Analytics and Mobile Performance]].
