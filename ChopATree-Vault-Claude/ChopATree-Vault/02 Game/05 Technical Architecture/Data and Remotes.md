---
title: Data and Remotes
tags:
  - game
  - technical
  - security
created: 2026-12-12
updated: 2026-12-29
authority: Steal a Stump Master Guide v1.5; Decisions D60-D67, D77, D79
---

# Data and Remotes

> [!important] Current authority
> This note records logical data/remote contracts. It is not evidence that the fields, remotes or systems exist in the current Roblox place. Master Guide v1.5 and Decisions D39–D79 control design intent. Inspect the actual profile schema and Net implementation before making code changes or migrations.

## Server rules

- Server owns economy, tree state, stump lifecycle, event schedule/outcomes, inventory, purchases, Index discoveries, leaderboard values and persistence. The global Colossal result must be derived from the shared UTC hour key, never a client timezone or client-supplied result.
- Client sends intent and displays server-approved state only.
- Validate sender, type/shape, finite numbers, bounds, ownership, legal state, distance, line of sight where required, cooldown and rate limit.
- Never trust client-supplied damage, currency, purchase price, stump holder, contribution total, discovery or leaderboard score.
- Use existing Loader, Config, Net, Data, Analytics, ReceiptService and Trove conventions. Do not create duplicate services.

## Synchronized event time — Colossal D64

The server derives the UTC hour key from `Workspace:GetServerTimeNow()` (server Unix time in seconds). The same trusted server-time source is used for Pre-planted Branch online/offline accounting; clients never submit a Branch Luck value or elapsed duration:

`hourKey = floor(serverUnixTime / 3600) × 3600`

All servers use the same fixed server-only seed/salt and deterministic selection algorithm with that hour key. Do not use `DateTime.now()` on the client, `os.clock()`, a local timezone, or a client-supplied timestamp to decide the event. The server publishes the authoritative global event ID and selected variant for UI/countdown display. Roblox documents `Workspace:GetServerTimeNow()` as an estimate of server Unix time useful for synchronized real-world events; `DateTime` represents Unix timestamps and supports UTC conversion. <https://create.roblox.com/docs/reference/engine/classes/Workspace> <https://create.roblox.com/docs/reference/engine/datatypes/DateTime>

## System boundaries / responsibilities

| System | Server responsibility | Client responsibility |
|---|---|---|
| Tree/Chop | Spawn, validate swings, apply damage, track S3 contribution, resolve fall/reward | Send swing intent, show approved feedback |
| Stump/Carry | Own stump lifecycle and timers; validate pickup/drop/store; preserve immutable specimen provenance and qualifying-returner identity; prevent duplicates | Request approved actions and show server-owned carry/inventory state |
| Lobby reciprocal exchange (D66; details C52 OPEN) | After S6 storage, remove one eligible stored specimen from its owner and expose one unique public lobby object; allow at most one valid claim into another inventory; prevent duplicate claims/transfers. Exact permissions, reclaim, expiry and recovery remain unspecified until C52 is completed. | Display server-approved floor-drop/claim state and send action intent only; no client-supplied specimen ownership or inventory edits |
| Bat | Validate biome zone, line of sight, cooldown, target and immunity; apply hit/ragdoll/knockback; drop stump if carried | Send bat intent; show local hit/response feedback |
| Delivery | Detect player entering lobby and automatically store carried stump under S6; record the qualifying biome-to-lobby returner on the unique specimen | Display inventory/carry transition |

| Economy/Purchase | Derive price/grant from Config and profile; atomically deduct/grant | Request purchase and display server response |
| Hauling/Speed | Own 6-level permanent progression, fixed 1-second haul cycle, speed points/output and WalkSpeed | Request start/stop and display progress/rate |
| Totems | Validate totem location/range, price, cooldown and eligibility | Show discovered totem and request purchase |
| Tree Index (D67/D77) | Award species discovery on server-confirmed entry into Pre-planted Branch by the qualifying returner; award each mutation discovery on its server-confirmed application to that specimen during the Pre-planted Branch stage. Delivery and conversion alone do not count. | Display index state and rewards |

| Pet Index | Only after owner supplies pet content and acquisition contract | Display actual unlocked/approved pet content |
| Global leaderboards | Compute/save global scores; prevent forged values | Read and display ranked results |
| Colossal event scheduler | Derive the shared UTC-hour roll and selected variant using the server-time contract above; assign global event ID; create a local battle instance at the fixed home-biome anchor; prevent duplicate per-player reward claims by global event ID | Display authoritative event/countdown state; never roll, choose or claim completion client-side |
| Colossal event scheduler | Derive one globally synchronized 5% UTC-hour result and selected variant; assign stable global event ID; create the selected local event instance at its fixed home-biome anchor; enforce idempotent reward claims by event ID across server hops | Display synchronized schedule/event state; clients do not roll, select variants or claim event completion |

## Logical profile contract

The following is a design-level inventory, not a migration-ready schema. Match field names/types to the current profile after inspecting it. **D79 compatibility rule:** the player-facing item is Branch, but preserve the existing internal profile key `profile.seeds`, the current `PlantSeed` remote, the D77 `WaterSeed` request identifier, and the approved logical `SeedLuck.*` persistence namespace. These are internal implementation contracts only; UI must say Branch / Pre-planted Branch / Branch Luck. D79 does not rename them.

| Data | Required logical purpose | Persistence status |
|---|---|---|
| coins | Current coin balance | Persistent |
| lastCreditedAt | Server UTC timestamp for passive/offline accrual | Persistent |
| Axe ownership/equipped state | Purchased axes and currently equipped axe | Persistent |
| Integrated hauling upgrade level | One 6-level permanent progression | Persistent; exact schema name OPEN |
| Permanent speed points | Total permanent speed progression | Persistent |
| stumps, seeds, specimens | Stable unique specimen identity and qualifying-returner provenance; Stage = PrePlanted/Watering/Growing. Each PrePlanted specimen stores SeedLuck.OnlineSeconds (cumulative connected time), SeedLuck.OfflineSecondsCredited (actual offline seconds, 0–28,800), and SeedLuck.LastCheckpointAtUnix (last successful server-time checkpoint). During Watering store Watering.AcceptedAtUnix, LockedLuckValue, LockedLuckSource and exactly one RolledSize; on Growing store GrowingStartedAtUnix. Preserve provenance and distinct mutations through conversion, placement and watering. Durably remove the active specimen only after a confirmed shovel-removal save; never reuse its ID. These are approved logical fields; physical field names must match the inspected profile schema. | Persistent logical contract; implementation and schema parity UNVERIFIED |
| Watering Pot | Exactly one permanent inventory entitlement and one usable tool instance per player; ensure idempotently immediately on successful profile load and after respawn. Server reconciliation prevents duplicates across player inventory/character containers; the tool cannot be dropped, traded or destroyed. No purchase, upgrade, consumption, refill, capacity, charge or gameplay cooldown. Exact representation must match the inspected inventory service. | Persistent logical contract; implementation unverified |
| treeIndex | Species discovery state + first-discovery UTC timestamp, written on confirmed entry into Pre-planted Branch by the qualifying returner | Persistent |
| treeIndex mutations or equivalent | Mutation discovery state + its own first-discovery UTC timestamp, awarded when a distinct mutation is successfully applied to the qualifying specimen during Pre-planted Branch | Persistent; physical shape requires inspection |
| petIndex | Pet discovery only when owner-defined pets exist | OPEN; do not fabricate entries |
| Totem state | Discovered/purchased biome totems and cooldown timestamps | Persistent; D45 logical ownership/cap/cooldown rules APPROVED; map coordinates/radii UNVERIFIED |
| Lifetime stump statistics | Carried and stolen counters for global leaderboards | Persistent; D47 metric definitions APPROVED; actual profile/schema implementation requires inspection |
| Global leaderboard snapshots | Permanent WalkSpeed, unique stump deliveries, qualifying completed theft deliveries, current passive income/second | Server-owned OrderedDataStores approved under D47; live behavior unverified |
| purchases / receipt ledger | Idempotent receipt IDs and durable grants | Persistent; use existing receipt architecture |
| Colossal event reward claims | Record/validate the global UTC-hour event ID so a player cannot claim that same event's reward twice by changing servers. Match this to the real profile/session-lock schema before coding; no migration is implied. | Persistent idempotency contract APPROVED; current field/schema implementation UNVERIFIED |
| stats / onboarding | Approved progress/statistics | Persistent as specified by current schema |

Do not run a live migration from this logical list. Inspect the actual production/local-candidate profile schema, preserve legacy fields, validate all existing values and prepare a migration plan before any schema write.

**Not saved as active session state:** current carried stump reference, temporary struck area, active training session, active local sound playback. Any persisted cooldown uses server UTC timestamps and server-side eligibility checks.

### C60 — approved Branch Luck accounting, saving and crash recovery (logical persistence namespace remains `SeedLuck.*`)

- Per specimen, store cumulative connected OnlineSeconds, actual disconnected OfflineSecondsCredited (maximum 28,800), and LastCheckpointAtUnix from trusted server time. Store time in seconds; apply the approved 0.30 offline factor only when evaluating the existing Branch Luck formula. Never store a repeatedly rounded luck multiplier as the source of truth.
- When the player profile is Ready under the existing session lock, each PrePlanted specimen accrues connected time independently and simultaneously. Online idle time counts. Keep the current session segment in server memory; flush it at the profile's normal checkpoint/autosave and important lifecycle saves. Do not write every second.
- On clean leave, flush the online segment and save the final server checkpoint. On rejoin after a successful profile load, compute elapsed disconnected time from the last successful checkpoint, add only the remaining part of the 28,800-second allowance, and reset the checkpoint to the current trusted server time.
- If a server crashes and the exact disconnect boundary is unknown, treat the uncheckpointed gap since the last successful checkpoint conservatively as offline. This can under-credit an interrupted online interval, but it cannot over-credit online time or double-credit an interval. Do not trust a client clock, duration or luck payload.
- No accrual occurs while the profile is loading, locked, failed, lost or released, or after the specimen enters Watering. Every specimen has its own offline cap.
- Use the existing single session-locked player-profile writer. Autosave remains staggered and dirty-gated. Use the existing save-soon path after the Watering lock/size result, Growing transition and shovel removal; leave saves release the session; BindToClose saves profiles in parallel within the existing deadline. Do not introduce a new DataStore or a per-branch write loop.
- Watering acceptance is acknowledged and its visuals begin only after the mutation lock + luck source/value + one size result are durably confirmed. If save status is ambiguous, retry the same stored transition/result; never roll again. On recovery from a committed Watering state, enter Growing from the saved result without replaying the full reel.
- Shovel removal is acknowledged only after the active specimen removal is durably saved. If the save fails or is ambiguous, do not show success; retry the same removal idempotently. A durably confirmed removal cannot be rolled back by reconnecting.
- These are approved logical contracts. Before source changes, inspect the actual Phase 1 ProfileSchema/ProfileStore and all profile writers, then prepare an additive versioned migration only if needed. Never assume the proposed logical names are the current physical field names; never test against production profiles or keys.
## Remotes / requests

Names are logical examples unless they already exist in the current Net module. Inspect the actual remote list before creating or renaming anything.

| Request / signal | Server validation |
|---|---|
| SwingAxe | Axe ownership/equipped state, valid axe tier, cooldown, range, tree alive, payload and rate |
| SwingBat | Cooldown, attacker and target both inside valid biome area, target is another valid player, line of sight, range/cone and target immunity; target need not carry a stump |
| PickupStump | Stump exists and is Dropped, server distance, empty carry slot, valid character/state, active timer not expired |
| Lobby auto-delivery | Server zone detection; validate current carrier/stump link and commit inventory storage; no client delivery claim |
| ConvertAll | Validate owned stump quantity and machine/plot access; convert each stump to the same-species branch in 3 seconds, preserve the unique specimen ID and qualifying-returner provenance; idempotent per specimen | Rate limit and batch size require implementation review |
| PlantSeed (legacy internal remote; player-facing action is Branch placement) | Validate branch ownership, own plot bounds, valid ground, reach and capacity; create PrePlanted state only, with no size roll or automatic growth. Persist trusted server stage timestamp and initial Branch Luck accounting state. | Bounded server rate; anti-spam is technical only |
| WaterSeed (D77 internal request name; player-facing action is Branch watering) | Validate exactly one owned permanent Pot and target specimen; target must be PrePlanted, in own plot and in valid range with a Ready/session-locked profile. Atomically enter Watering, close mutation eligibility, capture full-precision Branch Luck and highest valid external source, roll once, and persist LockedLuckValue, LockedLuckSource and RolledSize. Only after the save is confirmed play the 2.0-second pour and 2.4-second silhouette reel. When the reel stops enter Growing, begin income and play the 1.2-second reveal. The client only animates the saved result. Recovery from saved Watering goes directly to Growing using the stored result; no reroll or full-reel replay. | Bounded technical anti-spam; no gameplay cooldown |
| ShovelRemoveSpecimen (logical request; inspect current remote list before adding/renaming) | Validate shovel ownership/equip, Ready/session-locked profile, specimen ownership, own plot, range and confirmation. Only PrePlanted or Growing can be removed; Watering is locked. Persist removal before success acknowledgement. No branch/stump/coins/refund/recovery; retire the unique ID. If shovel and WaterBranch race, the first durable transition wins. | Bounded technical anti-spam; server action idempotent |
| Buy | Item exists in approved catalog, server price, purchase eligibility, funds, no yielding between balance check/deduction/grant; axe purchase has no sequential unlock gate; re-equip requires existing ownership and no second charge |
| Totem purchase | Player is at the discovered biome totem location, price/cooldown/ownership checked by server |
| Start/Stop training | Own station, valid lobby location/state, one active session, one-second server-owned reward scheduler |
| Tree/Index display request | Read-only display data; client cannot write discoveries or rewards |
| Pet equip request | Remains blocked until pet ownership/equip contract is approved; server verifies ownership and allowed capacity |
| Leaderboard read | Read-only query of approved global board; client cannot submit score |
| Product prompt | Existing approved product key and policy restrictions; server handles receipt grant separately |

#### D66/D67 lobby exchange and Index invariants

- A stump must first complete S6 biome-to-lobby delivery and auto-storage before D66 lobby floor-drop is available.
- Floor-drop and claim move the same unique specimen; they never create a new delivery, theft, Notorious event or leaderboard credit.
- A floor-drop claimant does not inherit the original qualifying-returner identity and therefore cannot gain Tree Index progress by placing or watering that specimen.
- D67/D77 Tree Index species discovery occurs when the qualifying returner places that exact specimen into Pre-planted Branch; each distinct mutation is recorded when applied during that stage. Lobby delivery and Branch conversion by themselves never unlock the species.
- The exact floor-drop/claim remote names and detailed validation contract are not approved yet. C52 must define region, claim/reclaim, inventory-full, expiration, disconnect/rejoin recovery and mobile confirmation before implementation.
- The physical saved-field name for qualifying-returner identity must be decided only after inspecting the actual profile schema. This document defines logical behavior, not a migration or profile write.

## Bat hit and immunity contract

A successful bat hit:
1. Is validated on the server against cooldown, valid biome area and line of sight.
2. Targets any eligible player in the biome, whether carrying a stump or not.
3. Grants the hit victim 3 seconds of immunity against all incoming bat attacks.
4. If the target carries a stump, transitions that stump to Dropped and starts/restarts its applicable uncarried timer.
5. Grants a different player who later steals/picks up that stump the approved 2-second thief immunity.

The immunity timer remains active even if the player does not carry a stump. The lobby is inherently safe; entering a biome removes lobby immunity. Only the affected victim/thief receives the window.

## Tree-slot and stump timer contracts (D60-D62)

**Tree-slot vacancy timer (D62):**
- When the server confirms the tree has been chopped/destroyed, its biome spawn slot becomes vacant and starts its configured delay immediately.
- When the delay expires, the server rolls the fixed weighted pool for that biome: Common, Uncommon, Rare, Legendary, Mythical, Secret or Colossal Tree Event.
- The selected replacement occupies the same slot as a new tree/event instance. The original tree is not restored.
- Replacement occurs whether the previous stump is still uncarried, has been picked up, delivered to the lobby or expired.
- The slot timer is independent of the stump timer. Carrying, delivery, expiry or deletion of the stump must not control the new spawn.
- Exact six per-biome delays and seven-outcome probability rows remain OPEN; the 15-second example is not final. Each probability row totals 100%.

**Stump uncarried timer:**
- Common/Uncommon/Rare: 60 seconds.
- Legendary, every biome tier: 30 seconds (D60).
- Mythical/Secret: 20 seconds.
- Colossal/event stump: 20 seconds.
- Start when Dropped/un-carried; pause while Held/carried; restart with the full category duration on every drop.
- Expiry destroys that stump specimen. It does not restore the source tree and does not postpone/reset the independent slot vacancy clock.

All tree-slot rolls and stump timer/state changes are server-owned. The client does not select the replacement outcome, own the clocks or claim a stump transition.

## Chop echo / audio delivery

The approved chop echo behavior is local-only. The server may notify only the player whose accepted swing triggers the cue (for example, a targeted FireClient event); that client's presentation layer plays the approved local sound. Do not broadcast the cue or create a replicated Workspace sound. Trigger count and final sound design remain DRAFT.

## Purchases and receipts

- One server receipt path, registered once and idempotent.
- Durable grant state must be saved before the receipt is acknowledged as granted.
- No client-side purchase message may grant items/currency.
- Four shop placements are approved; shop interfaces are not. Purchase processing is approved, but only owner-approved items/prices may be placed in Config.
- Axe prices are final and coin-only. Axe unlocks have no extra requirements; purchased axes can be re-equipped through the Axe Shop.
- Integrated 6-level hauling progression and its exact price/output/WalkSpeed/carry formulas are approved under D51; Config integration, profile review and runtime verification remain separate.
- Egg contents/prices and Equipment Shop stock/prices remain OPEN.
- Totems are hidden biome purchases, not Equipment Shop items. D45 prices, bonuses, cooldowns, offline extensions and logical ownership caps are APPROVED; physical coordinates/radii remain UNVERIFIED.
- Coin packs: D52 formula, minimum, receipt-time income snapshot and PurchaseId-keyed pending remainder are APPROVED design; Product IDs, purchase configuration and live grants remain unauthorized.
- Existing Roblox product receipt/ledger safeguards remain mandatory. Actual MarketplaceService delivery/retry is still a separate LIVE test requirement.

## Global leaderboard contract

Four global boards are approved under D47: permanent WalkSpeed, unique stump IDs delivered, qualifying completed bat-hit theft deliveries subject to D57, and current planted-tree passive income/second. Equal scores share rank; server-owned OrderedDataStores and update cadence are defined in the Master Guide. API budget, cross-server behavior and runtime verification remain unverified. No server challenges are included.

## Analytics

Use the existing server-side analytics wrapper and approved event allowlist in Config/Master Guide. Do not emit per-second or per-swing spam events. Record meaningful aggregate events only. Analytics delivery and budget require their own LIVE evidence.

## Security and lifecycle checklist

- Validate all remote input and server state.
- Use idempotent state transitions and unique IDs where needed.
- Prevent duplicate stump ownership/reward/purchase grants.
- Clear player/character connections and delayed work at lifecycle end.
- Do not rely on client position or client clocks for authoritative outcomes.
- Use server timestamps for stump timers, cooldowns, passive income and discovery.
- Keep tests on mock/isolated data; no production profile/DataStore tests.
- Label checks MOCK, STUDIO or LIVE; do not upgrade unverified behavior to PASS.
