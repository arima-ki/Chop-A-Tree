---
title: Field Specification - Index and Leaderboards
tags: [game, field, index, collection, leaderboards]
updated: 2026-12-31
authority: Master Guide v1.5; Decisions D32-D33, D46-D47, D65-D67, D80; later owner clarifications
---

# Field 11 — Index and Leaderboards

> [!important] Purpose
> This page specifies the specimen information card, Index collection interfaces, discovery/milestone rules and global leaderboards. These are design requirements; implementation and verification remain separate.

## 1. Terminology

| Term | What it is | What it is not |
|---|---|---|
| **Specimen card** | Compact UI card summarizing one current specimen | Not a physical stand, inventory slot or planted tree |
| **Tree Index** | Persistent collection record of successfully grown tree species | Not the current stump/Branch inventory or mutation collection |
| **Pet Index** | Collection presentation for owner-supplied pet content | Not permission to invent pets |
| **Leaderboard** | Global ranked display of approved player metrics | Not a seasonal/server challenge board |

## 2. Tree Index — discovery rules

Tree Index records:
- each distinct tree species that the qualifying specimen successfully grows and begins paying passive income;
- first-discovery UTC timestamp;
- rarity and the tree's base income multiplier only.

Mutation discoveries are not Tree Index entries and do not count toward Index completion.

A species discovery is earned only when the same qualifying returner who carries a specimen from a biome into the lobby, receives S6 automatic storage, converts it into a Branch, places it in their own plot, and successfully waters it until it enters Growing and begins passive income (D92). Placement alone does not unlock the species. Mutations may still apply to a Pre-planted Branch for gameplay, but mutation discoveries are not recorded or counted in the Tree Index.

Rules:
- Merely seeing a tree does not unlock it.
- Chopping or damaging a tree does not unlock it.
- Picking up or delivering a stump without later converting and planting it does not unlock it.
- If the stump is stolen in a biome, the player who carries it into the lobby may qualify, provided that same player later converts and plants it.
- A specimen acquired through lobby floor-drop/claim does not qualify its claimant for Index progress. The original qualifying-returner identity remains attached to the specimen and is not transferred by a lobby handoff.
- A delivered and exchanged specimen can still be converted and planted by its recipient for normal gameplay/income; the recipient receives no Tree Index credit from it.
- A Pre-planted Branch does not unlock its species until it enters Growing and begins passive income.
- Each species is counted once; mutation types are excluded.
- First-discovery timestamps are UTC and are written at the server-confirmed Growing/income transition. Later rediscovery never overwrites an earlier timestamp.
- Destroying a planted tree does not erase Index history.
- Discovery history persists independently of stump/Branch inventory and planted specimens.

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
5. The tree's base income multiplier from its approved species/rarity catalogue entry.

The recorded/displayed multiplier excludes size, mutations, totems, player-specific bonuses and temporary multipliers. It is not the player's current effective income rate.

## 4. Completion denominator and milestone rewards (D46)

The launch Tree Index denominator is frozen to the approved launch species catalogue. Each distinct species counts once. Mutation types are excluded from the Tree Index denominator and completion percentage.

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



### Other-player planted-tree status inspection (D65)

Other players' Pre-planted Branches and growing trees are intended visible social-progression surfaces. Visitors should be able to inspect the planted specimen's identity/rarity and its **actual server-calculated income per second**. This value is the planted tree's current effective rate, not the Tree Index's general base-income catalogue reference and not an invented market price. Seeing the planted tree does not grant ownership, inventory access, permission to interact with the other player's plot, or Tree Index discovery. Visitor inspection is read-only.

D65 approves the information goal only. Exact inspection interaction, display treatment and range remain open for owner review and mobile testing. Do not reintroduce the rejected D59 physical pedestal/showcase system.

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

## 7. Four permanent global leaderboards (D47)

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

## 8. Presentation references and UX constraints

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

## 9. Sources and dependencies

- Master Guide v1.5 S16–S17; §§5.6 and 8.5–8.7; Decision D80 for the active tier-income base.
- Decisions D32, D33, D46, D47 and D65.
- [[03 Trees and Specimens]], [[04 Stump Extraction and Combat]], [[09 Shops and Coin Economy]], [[13 Eggs and Pets]], [[14 Data, Remotes, Persistence and Security]], [[15 UX, Analytics and Mobile Performance]].
