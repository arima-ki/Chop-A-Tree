# Economy Integrity and Platform Operations Crosswalk

**Status:** Original Steal a Stump application notes from a selected deep-review batch of the owner-provided API and Concept Atlas.

## Source notes reviewed

- `GetRequestBudgetForRequestType`
- `IncrementAsync`
- `RemoveAsync`
- `Leaderboards`
- `Random Seeds`
- `Drop Rates`
- `Item Duplication`
- `Honeypots`
- `Kill Switches`
- `TeleportAsync`
- `Player`

The source atlas includes dated platform snapshots. Verify current Roblox API, policy and quota behavior before implementation.

## 1. Data request budgets and background work

- DataStore and HTTP budgets are finite shared resources. Inspect request budgets when diagnosing bulk reads/writes and throttle background jobs.
- Wrap external/data operations in error handling; use bounded retries with backoff rather than tight retry loops.
- Stagger autosaves and batch leaderboard/counter work so every player or server does not create a synchronized burst.
- Do not hard-code quota values copied from a dated atlas note.

**Steal a Stump application:** passive-income tracking, global leaderboard updates, and periodic analytics must not cause a write on every frame or every coin tick. Aggregate changes in memory and persist on a deliberate cadence, while preserving recovery and data-loss requirements.

## 2. Atomic counters and ordered leaderboards

- `IncrementAsync` is atomic per key for integer counters, but it cannot by itself enforce a supply cap or atomically attach arbitrary metadata.
- Use an OrderedDataStore for ranking/display, not as the authoritative player profile.
- The player's profile remains the source of truth; leaderboard rows are derived public projections.
- Batch and stagger writes. Plan deletion/privacy handling for ranking data as well as the main profile.
- If a counter is sharded, define the aggregation/reconciliation process and document its consistency delay.

**Steal a Stump application:** the planned highest-speed, most-stumps-carried, most-stumps-stolen and highest-passive-income boards need precise metric definitions, server-owned source data, anti-abuse rules, and a separate ranking projection. The exact storage architecture is not approved by this note.

## 3. RNG and drop-rate integrity

- A random seed is meaningful only together with the code and data that interpret it.
- Use isolated `Random.new(seed)` streams for deterministic generation or reproducible tests; avoid shared global random state for unrelated generators.
- Do not use deterministic seeds as a substitute for saving unique acquired items or authoritative ownership.
- Treat drop-rate and price configuration as reviewed data, not casual code constants.
- Never silently alter player-facing odds; keep odds truthful and consistent with applicable Roblox policy.

**Steal a Stump application:** tree species, stump rarity, pet/egg outcomes, mutations and any future random reward must be rolled on the server. Keep the approved rarity order and approved configuration in one server-owned source. Paid-random-item mechanics require separate policy and owner review.

## 4. Duplication and transaction failure testing

Duplication defects often appear during retries, latency, reconnects, concurrent requests, and partial failure—not in the happy path.

Test at least:
- Two pickup requests arriving close together.
- A stump being dropped while another action tries to store or steal it.
- Player departure during a carry/store/convert transaction.
- Two servers racing to load the same profile.
- A purchase receipt retrying after a save failure.
- A player spending proceeds before attempting a rollback/undo.
- Rejoin and teleport around inventory changes.

Use stable unique IDs for individual inventory objects where identity matters. Check that the same UID cannot exist in two authoritative inventories. Log suspicious state transitions with enough context to diagnose them without exposing secrets.

## 5. Honeypots and abuse detection

A honeypot remote is one that a legitimate client should never call; unexpected calls can indicate probing. It is a detection signal, not a complete anti-cheat system.

- Keep real security in validation, permissions, state checks and rate limits.
- Do not punish a player based on one weak movement anomaly or ordinary latency.
- Use per-purpose remotes where they make validation and rate limiting clearer.
- Log honeypot calls and correlate with other evidence before taking action.
- Never put real admin or privileged behavior behind a client-accessible decoy.

## 6. Kill switches and rollback

Risky systems should have a tested way to disable new behavior without deleting player data or requiring an emergency code rewrite.

For any approved new feature:
- Define the safe default state.
- Define what disabling the feature does to in-progress transactions.
- Preserve existing player progress.
- Test the kill switch in an isolated environment.
- Record who can activate it and how the change is audited.
- Keep rollback separate from destructive data reset.

Do not add a live configuration system or change production flags without owner approval.

## 7. Teleporting and player identity

- `TeleportAsync` is a server-side operation; clients request a transition through a validated server path.
- Wrap teleport initiation in error handling and account for failure callbacks/retries.
- If moving a party, gather and validate the intended players as a group; do not assume one server call moves players who are not in that server.
- Key temporary player state by Player/UserId, not display name, and clear it when the player leaves.
- Never treat a client-provided UserId as proof of identity.

No new multi-place flow or teleport architecture is authorized by this guide.

## 8. Review checklist

- [ ] Background data jobs are throttled and staggered.
- [ ] Data writes are bounded, error-handled and retried safely.
- [ ] OrderedDataStores are derived ranking views, not profile truth.
- [ ] Every leaderboard metric has a server-owned definition and anti-abuse rule.
- [ ] RNG runs on the server and uses the intended reproducibility model.
- [ ] Drop-rate and price configuration receives design review.
- [ ] Inventory objects use stable identity where needed.
- [ ] Duplicate, retry, race, leave and reconnect paths are tested.
- [ ] Honeypot signals are logged and corroborated, not treated as automatic proof.
- [ ] Risky new systems have a tested, reversible kill switch.
- [ ] Teleports are initiated and validated server-side.
- [ ] Tests are labeled MOCK, STUDIO, or LIVE and match the evidence.

## Limits

This document is a review standard, not proof that these systems exist in the current game. No live leaderboard, DataStore, teleport, economy, player profile or production flag was changed.
