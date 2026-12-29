---
title: Field Specification - Data, Remotes, Persistence and Security
tags: [game, field, technical, data, remotes, security, server-authority]
updated: 2026-12-26
authority: Master Guide v1.5; Decisions D32-D58, D77, D79
---

# Field 14 — Data, Remotes, Persistence and Security

> [!important] Purpose
> This page extracts the technical contracts that support the gameplay fields: server/client ownership, service build order, ProfileStore v2 logical data, remotes and rate limits, receipt processing, exploit defenses and lifecycle rules. It is a design contract, not proof that the current Roblox place implements every listed system.

## 1. Server-authoritative architecture

The server owns:
- tree spawns, HP, damage and chopping contribution;
- stump state, holder, drops, pickup, delivery and expiry;
- bat validation, immunity, knockback and theft credit;
- inventory, Branches (legacy profile key `seeds`), specimens and plot state;
- coins, income, purchases and progression;
- totem ownership, cooldowns and effects;
- Index discoveries, milestones and leaderboards;
- purchase receipts and persistence.

The client:
- sends **intent**, such as swing, pickup, plant or purchase request;
- displays state replicated/approved by the server;
- may show local predicted effects for responsiveness, but server results win.

Never trust a client to provide authoritative:
- currency balance, income, price, reward or grant;
- damage, remaining HP or contribution total;
- stump owner/holder or inventory transfer;
- tree size, rarity, mutation or specimen identity;
- discovery unlock, milestone claim or leaderboard score;
- cooldown/clock, boost duration or paid-product effect.

## 2. Server service build order (Master Guide §7.1)

The approved foundation/build order is:

1. **Loader** — fixed startup order.
2. **Config** — all designer-adjustable values and tunable numbers.
3. **Net** — remote validation and rate limits.
4. **Data** — ProfileStore, versioned schema and session locking.
5. **Analytics** — one server-side analytics wrapper.
6. **ReceiptService** — one purchase receipt handler.
7. **EconomyService**.
8. **TreeService**.
9. **ChopService**.
10. **CarryService**.
11. **BatService**.
12. **PlotService**.
13. **SpecimenService**.
14. **SpectacleDirector**.
15. **WeatherService**.
16. **TrainingService**.

Engineering standards:
- Use **--!strict** in Luau modules.
- Use one Trove per player/lifecycle owner for connections and delayed work.
- Avoid polling loops.
- EconomyService recomputes plot income when the plot changes and credits by elapsed time.
- Do not duplicate existing services, remotes, Config modules, loaders or persistence owners.
- Keep dependency direction one-way. High-level systems depend on lower-level services; lower-level services publish signals rather than requiring high-level systems.

## 3. Profile data — logical version 2 contract

All time values are server UTC. This is the **logical data inventory**, not a migration-ready schema; actual field names and types must be inspected in the current Data module before implementation.

| Logical field | Stored information |
|---|---|
| version | Schema version and migration state |
| coins, lastCreditedAt | Coin balance and last passive-income credit timestamp |
| axe ownership / equipped axe | Purchased axe ownership and currently equipped axe |
| integrated speed progression | Permanent six-level upgrade state and permanent Speed Points |
| speedBoost, luckBoost | Active paid tier/luck and remaining stored time |
| purchases | Recent Roblox PurchaseIds and corresponding grant/receipt state |
| stumps, seeds (legacy internal key; player-facing inventory item is Branch), specimens | Counts per species |
| specimens | Records for special specimens/provenance |
| plot | Expansion level, planted specimens and totems |
| treeIndex | Tree species discovery and first-unlocked UTC timestamp |
| petIndex | Placeholder for future owner-defined pet discovery/equipment data |
| goals, season | Goal progress, season identifier and points, if these systems are approved |
| queue | Branch-machine processing queue |
| onboarding, stats | Onboarding step and player counters |

Not saved as active session state:
- current carried stump reference;
- a temporary struck area;
- an active training session.

### Version 2 migration compatibility

The documented v1 → v2 compatibility rule:
- create missing treeIndex and petIndex tables without replacing existing Index records;
- if a v1 profile contains the legacy encyclopedia field, preserve it unchanged;
- new v2 profiles do not create the old encyclopedia field;
- new systems write to treeIndex;
- the exact old encyclopedia record shape is not verified, so do not attempt a conversion without a representative non-production fixture;
- petIndex is a placeholder only; do not invent pet ownership/equip entries or migration fields;
- run migration **before** ProfileStore Reconcile so a missing version cannot silently become the latest template version.

No live profile migration or production DataStore operation is authorized by this documentation.

## 4. Remote request catalog and server validation

Every remote goes through Net. The server checks sender identity, payload types/shape, numeric bounds, ownership/state and rate limit, then the system handler revalidates gameplay conditions.

| Remote | Server-side validation | Rate limit |
|---|---|---:|
| SwingAxe | Equipped axe, ownership/tier, cooldown, range, tree alive and request validity | 2 per second |
| SwingBat | Attacker and target are valid players inside biome areas, line of sight, cooldown, range/cone and immunity; target need not carry a stump | 1 per 3 seconds |
| PickupStump | Distance, stump is free/dropped, empty carry slot and player not ragdolled | 4 per second |
| ConvertAll | Player has stumps and is at their own Branch Converter | 1 per second |
| PlantSeed (legacy internal remote; UI says Branch) | Owns branch, inside own plot, clear ground and within reach | 4 per second |
| DestroyTree | Owns tree, valid shovel, confirmation flag | 2 per second |
| PlacePedestal / RemovePedestal | Owns the plot/tree/pedestal as required and pedestal is unlocked | 4 per second |
| StartTraining / StopTraining | Owns station, inside lobby and valid session state | 1 per second |
| Buy | Known owner-approved item, server Config price, eligibility and funds; no sequential axe unlock gate; re-equip owned axe free | 2 per second |
| BuyTotem | Discovered location, correct biome, server price, cooldown, ownership and cap | 1 per configured cooldown |
| PromptProduct | Known product key, tier still helps and Luck policy check | 1 per 2 seconds |
| ClaimGoal | Goal is complete and not already claimed | 1 per second |

Server-to-client remotes carry display data only. The client cannot write game state by replying to a display event.

### Rate-limit strike policy

- A request above the allowed rate is dropped and logged.
- It adds a strike only when the player exceeds **three times** the allowed rate inside the timing window.
- Normal mobile latency bursts do not cause a kick.
- Invalid payloads add a strike.
- A player is kicked at the configured strike threshold.
- Never weaken the policy by treating lag as a valid request or by accepting client-authoritative data.

The rate-limit policy was recorded as implemented/Studio-verified in an isolated Phase 0 test-place candidate; that historical test result is not proof of current live production behavior.

## 5. Bat and immunity contract

A successful bat hit:
1. Is validated server-side for cooldown, biome bounds, target eligibility, line of sight, range/cone and immunity.
2. Can target any valid visible player in a biome, whether carrying a stump or not.
3. Gives the hit victim 3 seconds of immunity from incoming bat attacks.
4. Drops the target's stump only if the target is carrying one.
5. A later player who picks up the dropped stump as a thief receives 2 seconds of immunity.
6. Uses the same server-owned stump drop/timer state machine as other drops.

Immunity remains active even if the player is not carrying a stump. Lobby and entrance strip are safe; entering a biome ends lobby immunity. Exact overlap handling between the victim and thief immunity windows remains open.

## 6. Purchase and receipt handling

- Register **one receipt handler exactly once** using the currently supported Roblox API; verify current API details at implementation time.
- The server maps a product key to its approved grant.
- The PurchaseId is stored with the grant in the same durable profile update.
- Return a granted result only after the profile save is confirmed.
- If the player is absent, profile is not loaded or save fails, return not processed so Roblox can retry.
- Never grant from a client purchase-finished signal.
- Receipt handling must be idempotent: the same PurchaseId cannot grant twice.
- If a paid coin grant exceeds the 9-quadrillion cap, the overflow must be durably recorded as a pending entitlement keyed by PurchaseId. See [[10 Monetization]].

The purchase UI, Product IDs and live grants are separate approval gates.

## 7. Exploit matrix

| Attack or failure | Required defense |
|---|---|
| Speed hack / teleport | Server sets WalkSpeed; never above 48. Sample position every 0.5–1 second. First flag corrects position; repeated flags may kick. Allow legitimate fling, ragdoll and lag conditions. |
| Instant stump carry / duplication | One holder per stump in a server state machine; lobby delivery is a server zone check; specimen moves atomically. |
| Remote spam / bad arguments | Net validates sender, types, ranges and rate; invalid calls are ignored/logged and may add strikes. |
| Fake prompt trigger | Re-check distance and state on server. |
| Cooldown bypass | Use server timestamps. |
| Editing coins or income | Client never sends authoritative amounts. |
| Clock tampering | Server UTC only; offline credit is capped. |
| Duplicate/forged purchase | PurchaseId cache and single receipt handler; grant once. |
| Boost time tampering | Server owns boost state and active-time countdown. |
| Specimen duplication | Unique specimen IDs and atomic movement; size and mutation locked after the first roll. |
| Rerolling size/mutation | Only fresh branches roll size/mutation; an existing specimen cannot be rerolled. |
| Struck-area abuse | One area per strike, fresh branches only, expiry and own-plot validation. |
| Event credit farming / AFK | Only validated hits in range contribute. |
| Spoofed Index or board entries | Server is the only writer. |
| Bat reach / auto-hit / ignoring ragdoll | Server range and zone checks, valid state and stump transition rules. |
| Planting in another plot | Server plot ownership check. |
| Paid-random restriction bypass | Policy check at purchase and at grant for affected paid probability items. |

No system can guarantee that every exploiter is prevented. The goal is to make cheating difficult, detect abuse, correct state and avoid rewarding invalid requests.

## 8. Analytics ownership

Analytics is server-side, through one wrapper. The event inventory and request budget are in [[15 UX, Analytics and Mobile Performance]]. Do not emit per-second income or per-swing spam events; use aggregated meaningful events.

## 9. Lifecycle and safe implementation checklist

- Every remote input is validated and server state is rechecked.
- Every state-changing transaction is idempotent where retries are possible.
- Every stump has one holder and one specimen identity.
- Player/character connections and delayed work are cleaned up on lifecycle end.
- Server UTC, not client clocks, governs expiry, cooldown, passive income and discovery time.
- Save only through the designated persistence owner.
- Respect DataStore request budgets; do not save every coin tick or every state change.
- Use isolated/mock test data; never test using production player profiles or production DataStore keys.
- Label evidence MOCK, STUDIO or LIVE.
- Compiled code, static review and mocks do not prove live persistence, cross-server behavior or receipts.

## 10. Sources and dependencies

- Master Guide v1.5 §§7.1–7.5 and S3–S19.
- Decisions D32–D58.
- [[04 Stump Extraction and Combat]], [[05 Plots and Growth]], [[06 Hauling and Speed]], [[09 Shops and Coin Economy]], [[10 Monetization]], [[11 Index and Showcase]], [[15 UX, Analytics and Mobile Performance]].
