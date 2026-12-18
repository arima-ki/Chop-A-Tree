---
title: Conflicts and Superseded
tags:
  - game
  - decisions
  - warning
created: 2026-12-12
---

# Conflicts and Superseded

> [!warning] Read before building
> The v0.3 PDF and the older tabs below are historical. [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.2]] is now the design authority. Where an older note conflicts with v1.2, the Master Guide wins. The historical rows below are retained for auditability and are not pending owner questions.

## Historical feedback and v0.3 conflicts (superseded by Master Guide v1.2)
| Topic                              | Earlier note (owner feedback on a draft)                | PDF v0.3 says                                 |
| ---------------------------------- | ------------------------------------------------------- | --------------------------------------------- |
| Bats                               | Can hit any player in any biome                         | Only carriers of a stump, any tier (APPROVED) |
| Purple stand                       | Becomes the Egg shop; Robux shop as a HUD/GUI           | Purple stand = Robux Shop; no Egg shop        |
| Encyclopedia                       | Renamed "Index"; hidden until owned                     | Called Tree Encyclopedia (S16, PROPOSED)      |
| Terminology                        | "species" and "specimen" renamed to "tree"              | Still uses species/specimen                   |
| Sizes                              | Small, Big, Huge, Titanic, Colossal; income only        | Small, Medium, Large, Gigantic                |
| Celestial                          | Renamed Colossal                                        | Celestial                                     |
| Rankings/goals (S17)               | Rejected                                                | PROPOSED, in scope as "basic rankings"        |
| Scripted first Greedmark encounter | Rejected                                                | PROPOSED in first-session flow                |
| Cut-order proposal                 | Rejected                                                | Still listed as PROPOSED                      |
| Walk speed cap                     | Should scale (like Steal a Brainrot), not stay at 46–48 | Cap 48                                        |
| Pedestal showcase                  | Kept, own trees, on the map only                        | S9 PROPOSED                                   |

## Superseded by v0.3 (do not build)
Fruit and fruit selling · Sell Stand · Robux-paid eggs and the Bloodveil Egg · coin-egg economy · sprinklers · treadmills · old weather table (Thunderstorm 10%/25 min "Shocked", Bloodmoon 15%/25 min x2.5, Midas Rain 20%/20 min, Galewind 35%/10 min) · "Amber after 24 h of perfect play" · v0.2 axe prices · v0.2 rule that any player can be hit with a bat · signature trees only in Tiers 4–6.

## Other discrepancies
- The earlier note says "coins cannot be bought with Robux". v0.3 adds Coin Developer Products (approved).
- The earlier note says eggs are bought with coins and Robux. D21 now definitively defers egg/pet gameplay past launch; if ever implemented, it must be earn-only. The split-balance gate was dropped. Do not treat this as an unresolved owner question.
- The "Passive Tree Income rebuild with currency in millions and billions" was returned as a proposal and not applied to the doc.
- Dev-log notes mention "Phase 0 first" and Studio work, but no evidence exists that anything was built. See [[Phase Tracker]].

## How to use this register
Do not reopen the historical questions above. D18–D31 are consolidated in [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.2]] and [[Decisions]]. D32–D33 record the owner-confirmed Index and equipped-pet HUD presentation updates. D34–D37 record the 2026-12-18 plot-count, server-capacity target, map-scope and repaired-GLB source overrides. If new evidence reveals a real contradiction, record it as a new dated issue; do not silently revive a superseded proposal.


## Owner-approved overrides — 2026-12-18

| Topic | Earlier or superseded state | Current authority |
|---|---|---|
| Plot count | D1 specified eight fixed plots. | D34 replaces this with exactly six repaired-map plot groups, `Plot_01`–`Plot_06`, one owner per plot. |
| Server capacity | Earlier planning and tests referred to eight-player servers. | D35 sets the target to six concurrent players, one per plot. The actual Roblox cap is a place setting; local scripts cannot set `Players.MaxPlayers`. |
| Current map batch | Older plans included seed machines, hauling stations and shops alongside the lobby. | D36 limits this batch to the lobby, six biome groups and six plots. Machines, stations and shops are deferred, not cancelled. |
| Map source | Older notes mentioned both original and repaired GLBs. | D37 makes the repaired six-biome GLB the sole source for this implementation. Keep the original unchanged as an archive. |

These current decisions supersede conflicting older instructions. Do not revive the eight-plot layout or silently add deferred lobby content.

D38 also governs production roles: the owner and appointed modelers create and place all visual assets, including models, map geometry, designs, animations and VFX. ChatGPT handles programming and technical QA against supplied assets, but does not create, import, move, position or modify visual assets. See [[Production Responsibilities and Asset Handoff Agreement]].
