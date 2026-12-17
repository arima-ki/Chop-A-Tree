---
title: Data and Remotes
tags:
  - game
  - technical
  - security
created: 2026-12-12
source: nugget_concept.pdf (Data & Remotes tab)
---

> [!warning] Historical v0.3 reference — Master Guide v1.1 governs
> This note preserves the earlier v0.3 structure and may contain superseded numbers, OPEN/DRAFT/PROPOSED labels, or design rules. Before making a design or implementation decision, consult [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.1]] v1.1. Where this note differs, the Master Guide wins. This banner does not certify any feature as implemented or tested.

# Data and Remotes

## Server rules
`--!strict` everywhere · one Trove per player · no polling loops · tunables only in Config · client presents only · EconomyService never loops every tree each second (recompute plot rate on change, credit by elapsed time).

## Build order (Phase 0 modules)
| Module | Job | Depends on |
|---|---|---|
| Loader | Starts services in fixed order | none |
| Config | Every tunable number (copied from [[Economy]]) | none |
| Net | Remote validation wrapper with rate limits | Config |
| Data | ProfileStore, versioned, session locked | none |
| Analytics | One server-side wrapper | Data |
| ReceiptService | The single Developer Product receipt handler | Data, Config |
| EconomyService | Income rate, lazy accrual, offline credit, shops, boosts | Data, Config, Analytics |
| Tree/Chop/Carry/BatService | Trees, damage, stumps, bats | Net, Config |
| Plot/SpecimenService | Planting, shovel, species, Tree Index, pedestals | Net, Data, Config |
| SpectacleDirector, WeatherService | Event and weather rolls | Config, Analytics |
| TrainingService | Stations, SP, walk speed | Data, Config |

## Save data (ProfileStore profile v2)
`version` · `coins` (double) + `lastCreditedAt` (server UTC) · `axeTier` 1–6 · `stationTier` 1–5 · `runMultiplierLevel` 0–8 · `sp` · `speedBoost` (rules OPEN) · `purchases` (recent PurchaseIds, saved with each grant) · `stumps`/`seeds` (counts per species) · `specimens` (id, species, tier, size, mutation, stolen count cap 3, origin, created) · `plot` (expansion, planted specimens with x, z, plantedAt, totems, pedestals) · `treeIndex` (discovery and first-unlocked UTC timestamp) · `petIndex` (discovery only where applicable; no pet acquisition) · `goals`/`season` · `queue` (species, startedAt) · `onboarding`/`stats`. `storage` REMOVED.

**Not saved:** carried stump, struck area, training session. All times server UTC. Compact records (ids/enums). Watch profile size vs DataStore limits (verify).

## Remotes (all through Net: sender, types, ranges, then rate limit)
| Remote | Server checks | Rate |
|---|---|---|
| SwingAxe | axe equipped, cooldown 0.6 s with latency tolerance, range, tree alive | 2/s |
| SwingBat | cooldown 3 s, biome zone, range, target holds stealable stump | 1 per 3 s |
| PickupStump | distance, free stump, empty slot, not ragdolled | 4/s |
| ConvertAll | has stumps, at own machine | 1/s |
| PlantSeed | owns it, inside own plot, clear ground, in reach | 4/s |
| DestroyTree | own tree, shovel, confirm flag | 2/s |
| PlacePedestal / RemovePedestal | owns both, unlocked | 4/s |
| StartTraining / StopTraining | own station, inside lobby | 1/s |
| Buy | price from Config, order rule, funds, deduct+grant without yielding | 2/s |
| PlaceTotem | own plot, one per tier | 4/s |
| PromptProduct | key exists, tier still helps | 1 per 2 s |
| ClaimGoal | goal complete, not claimed | 1/s |

Server → client (display only): toast, stump state, struck area, spectacle announce, echo ring, HUD snapshot, offline earnings.

## Purchases and receipts
- One receipt handler, registered once, with the currently supported API (BindReceiptHandler or legacy ProcessReceipt — **verify**).
- Idempotent and saved first: PurchaseId stored in the same update as the grant. Report granted only after the save is confirmed; otherwise "not processed yet" so Roblox retries. Never grant from the client.
- Products: SPEED_2X/4X/6X/8X = 20/50/100/200 Robux · COINS_30K = 50 R · COINS_100K = 200 R · COINS_1M removed. Roblox product IDs: to be created.
- Stale speed tier purchase still granted as stored time (PROPOSED). Fixed prices identical for everyone; no countdowns, fake scarcity, or random outcomes. One coin balance (split ledger only if the owner picks that gate).

## Exploit matrix
| Attack | Defence |
|---|---|
| Speed hack / teleport | Server sets walk speed from SP, ≤ 48; samples position every 0.5–1 s; first flag moves back, repeats kick; allow for fling/ragdoll/lag |
| Duplicate stumps | One holder per stump state machine; lobby entry is a server zone check |
| Remote spam / bad args | Net checks sender, types, ranges, rate |
| Fake prompt trigger | Server rechecks distance and state |
| Cooldown bypass | Server timestamps |
| Editing coins/income | Client never sends amounts |
| Clock tampering | Server UTC, capped offline credit |
| Forged/duplicate purchase | PurchaseId cache; grant only from the receipt handler |
| Boost tampering | Boost state on server |
| Specimen duplication | Ids; single transaction; size/mutation locked after first roll |
| Reroll size/mutation | Only fresh seeds roll |
| Struck-area abuse | One per strike, fresh seeds, expires, own plot |
| AFK event credit | Only validated hits in range |
| Spoofed encyclopedia/boards | Only the server writes |
| Bat abuse | Range, zone, stealable-stump rule, check carrier lost stump |
| Planting in another plot | Ownership check |

## Analytics
One wrapper. Limit 120 + 20 × CCU requests/min, so log transactions and aggregates, never per-second ticks.
- **Funnel:** 1 joined · 2 first swing · 3 first tree felled · 4 stump picked up · 5 reached lobby · 6 first seed converted · 7 first tree planted · 8 bought Stone axe · 9 first training · 10 took part in a spectacle · 11 first stump stolen or lost
- **Economy sources:** TreeIncome, OfflineEarnings, GoalReward, CoinProduct. **Sinks:** AxeShop, Station, RunMultiplier, Totem, Expansion, StoragePedestal
- **Custom events** (max 100 names): TreeFelled, StumpDropped, StumpStolen, StumpDelivered, BatHit, Flung, SpectacleSpawned, SpectacleFelled, WeatherStruck, WeatherPlanted, SpecimenPlanted, EncyclopediaDiscovery (legacy analytics event name retained for event continuity), ProductPrompted, ProductGranted, BoostActivated, GoalClaimed
- Sampled server memory event; check Error Report one hour after every publish.

## Verify before implementing
Receipt API · DataStore size/rate limits · ordered storage for boards · analytics API names/limits · ProximityPrompt on touch · StreamingEnabled behaviour · number precision for large coins · Roblox policy text for any random reward.


> [!note] Owner-approved design update — 2026-12-17
> The old `encyclopedia` profile concept is superseded at the design level by `treeIndex` and `petIndex` discovery records as described in [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.1]] and [[Tree Index, Pet Index and HUD Specification]]. A v1→v2 migration is now implemented and Studio-tested in the isolated Phase 1 local development candidate only. It creates missing Index tables and preserves an existing `encyclopedia` field unchanged; it does not convert legacy records because their exact saved shape is unverified. Main published PlaceVersion 44 remains on profile version 1 and has not been modified. Pet acquisition and gameplay remain deferred.
