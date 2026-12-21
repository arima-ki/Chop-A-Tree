---
title: Data and Remotes
tags:
  - game
  - technical
  - security
created: 2026-12-12
updated: 2026-12-21
authority: Nugget Concept Master Guide v1.4
---

# Data and Remotes

> [!important] Current authority
> This note records logical data/remote contracts. It is not evidence that the fields, remotes or systems exist in the current Roblox place. Master Guide v1.4 and Decisions D39–D55 control design intent. Inspect the actual profile schema and Net implementation before making code changes or migrations.

## Server rules

- Server owns economy, tree state, damage, stumps, bat hit results, inventory, purchases, Index discoveries, leaderboard values and persistence.
- Client sends intent and displays server-approved state only.
- Validate sender, type/shape, finite numbers, bounds, ownership, legal state, distance, line of sight where required, cooldown and rate limit.
- Never trust client-supplied damage, currency, purchase price, stump holder, contribution total, discovery or leaderboard score.
- Use existing Loader, Config, Net, Data, Analytics, ReceiptService and Trove conventions. Do not create duplicate services.

## System boundaries / responsibilities

| System | Server responsibility | Client responsibility |
|---|---|---|
| Tree/Chop | Spawn, validate swings, apply damage, track S3 contribution, resolve fall/reward | Send swing intent, show approved feedback |
| Stump/Carry | Own stump lifecycle and timers; validate pickup/drop/store; prevent duplicates | Request pickup where applicable, show carry state |
| Bat | Validate biome zone, line of sight, cooldown, target and immunity; apply hit/ragdoll/knockback; drop stump if carried | Send bat intent; show local hit/response feedback |
| Delivery | Detect player entering lobby and automatically store carried stump | Display inventory/carry transition |
| Economy/Purchase | Derive price/grant from Config and profile; atomically deduct/grant | Request purchase and display server response |
| Hauling/Speed | Own 6-level permanent progression, fixed 1-second haul cycle, speed points/output and WalkSpeed | Request start/stop and display progress/rate |
| Totems | Validate totem location/range, price, cooldown and eligibility | Show discovered totem and request purchase |
| Tree Index | Persist species/mutation discoveries and first-discovery timestamps; compute milestones | Display index state and rewards |
| Pet Index | Only after owner supplies pet content and acquisition contract | Display actual unlocked/approved pet content |
| Global leaderboards | Compute/save global scores; prevent forged values | Read and display ranked results |

## Logical profile contract

The following is a design-level inventory, not a migration-ready schema. Match field names/types to the current profile after inspecting it.

| Data | Required logical purpose | Persistence status |
|---|---|---|
| coins | Current coin balance | Persistent |
| lastCreditedAt | Server UTC timestamp for passive/offline accrual | Persistent |
| Axe ownership/equipped state | Purchased axes and currently equipped axe | Persistent |
| Integrated hauling upgrade level | One 6-level permanent progression | Persistent; exact schema name OPEN |
| Permanent speed points | Total permanent speed progression | Persistent |
| stumps, seeds, specimens | Inventory and provenance | Persistent |
| treeIndex | Species discovery state + first-discovery UTC timestamp | Persistent |
| treeIndex mutations or equivalent | Mutation discovery state + first-discovery timestamp | Persistent; final shape OPEN |
| petIndex | Pet discovery only when owner-defined pets exist | OPEN; do not fabricate entries |
| Totem state | Discovered/purchased biome totems and cooldown timestamps | Persistent; exact ownership/cap rules OPEN |
| Lifetime stump statistics | Carried and stolen counters for global leaderboards | Persistent; exact metric definition OPEN |
| Global leaderboard snapshots | Most speed, most stumps carried, most stumps stolen, highest passive income | Global storage design OPEN |
| purchases / receipt ledger | Idempotent receipt IDs and durable grants | Persistent; use existing receipt architecture |
| stats / onboarding | Approved progress/statistics | Persistent as specified by current schema |

Do not run a live migration from this logical list. Inspect the actual production/local-candidate profile schema, preserve legacy fields, validate all existing values and prepare a migration plan before any schema write.

**Not saved as active session state:** current carried stump reference, temporary struck area, active training session, active local sound playback. Any persisted cooldown uses server UTC timestamps and server-side eligibility checks.

## Remotes / requests

Names are logical examples unless they already exist in the current Net module. Inspect the actual remote list before creating or renaming anything.

| Request / signal | Server validation |
|---|---|
| SwingAxe | Axe ownership/equipped state, valid axe tier, cooldown, range, tree alive, payload and rate |
| SwingBat | Cooldown, attacker and target both inside valid biome area, target is another valid player, line of sight, range/cone and target immunity; target need not carry a stump |
| PickupStump | Stump exists and is Dropped, server distance, empty carry slot, valid character/state, active timer not expired |
| Lobby auto-delivery | Server zone detection; validate current carrier/stump link and commit inventory storage; no client delivery claim |
| Buy | Item exists in approved catalog, server price, purchase eligibility, funds, no yielding between balance check/deduction/grant; axe purchase has no sequential unlock gate; re-equip requires existing ownership and no second charge |
| Totem purchase | Player is at the discovered biome totem location, price/cooldown/ownership checked by server |
| Start/Stop training | Own station, valid lobby location/state, one active session, one-second server-owned reward scheduler |
| Tree/Index display request | Read-only display data; client cannot write discoveries or rewards |
| Pet equip request | Remains blocked until pet ownership/equip contract is approved; server verifies ownership and allowed capacity |
| Leaderboard read | Read-only query of approved global board; client cannot submit score |
| Product prompt | Existing approved product key and policy restrictions; server handles receipt grant separately |

### Bat hit and immunity contract

A successful bat hit:
1. Is validated on the server against cooldown, valid biome area and line of sight.
2. Targets any eligible player in the biome, whether carrying a stump or not.
3. Grants the hit victim 3 seconds of immunity against all incoming bat attacks.
4. If the target carries a stump, transitions that stump to Dropped and starts/restarts its applicable uncarried timer.
5. Grants a different player who later steals/picks up that stump the approved 2-second thief immunity.

The immunity timer remains active even if the player does not carry a stump. The lobby is inherently safe; entering a biome removes lobby immunity. Only the affected victim/thief receives the window.

## Stump timer contract

- Common/Uncommon/Rare uncarried stump timer: 60 seconds.
- Valuable and Mythical/Secret uncarried stump timer: 20 seconds.
- Legendary lifetime: OPEN due to conflicting owner wording.
- Start timer at first Dropped/un-carried state. Stop while Held/carried. A later drop starts a full new timer.
- Expiry destroys the stump; the source tree does not respawn.
- Whether the biome spawn slot can later spawn a different tree remains OPEN.
- All timer transitions and destruction are server-owned.

## Chop echo / audio delivery

The approved chop echo behavior is local-only. The server may notify only the player whose accepted swing triggers the cue (for example, a targeted FireClient event); that client's presentation layer plays the approved local sound. Do not broadcast the cue or create a replicated Workspace sound. Trigger count and final sound design remain DRAFT.

## Purchases and receipts

- One server receipt path, registered once and idempotent.
- Durable grant state must be saved before the receipt is acknowledged as granted.
- No client-side purchase message may grant items/currency.
- Four shop placements are approved; shop interfaces are not. Purchase processing is approved, but only owner-approved items/prices may be placed in Config.
- Axe prices are final and coin-only. Axe unlocks have no extra requirements; purchased axes can be re-equipped through the Axe Shop.
- Integrated 6-level hauling progression is approved; exact final six-level price/output table must be entered before Config updates.
- Egg contents/prices and Equipment Shop stock/prices remain OPEN.
- Totems are hidden biome purchases, not Equipment Shop items; prices and higher-tier cooldowns remain OPEN.
- Coin packs: 50/100/300/500/1000 Robux requested with a 9-hour income basis. Proposed payouts are not final; do not create product IDs or production grants from the proposal.
- Existing Roblox product receipt/ledger safeguards remain mandatory. Actual MarketplaceService delivery/retry is still a separate LIVE test requirement.

## Global leaderboard contract

Four global boards are approved: speed, lifetime stumps carried, lifetime stumps stolen and total passive income (coins/second). The server derives all values. Exact score definition, tie handling, update cadence, OrderedDataStore layout and recovery/reconciliation strategy remain OPEN. No server challenges are included for now.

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
