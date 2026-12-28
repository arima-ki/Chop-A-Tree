---
title: Field Specification - Goals and Live Operations
tags: [game, field, goals, seasons, live-ops, events]
updated: 2026-12-26
authority: Master Guide v1.4; Decisions D29 and D47; owner approval audit requested 2026-12-26
---

# Field 12 — Goals and Live Operations

> [!warning] Approval audit required
> The owner questioned on 2026-12-26 whether Seasons, Daily/Weekly Goals and some live-operations concepts were intentionally approved. Keep them documented so their source can be audited, but **do not build, schedule or launch these systems until the owner reconfirms the intended scope**. A mention in the old guide is not proof that the owner wants the feature at launch.

## 1. Three different concepts

These terms describe separate systems:

| Concept | Meaning | Current treatment |
|---|---|---|
| **Season** | A longer content/progression period that may have a theme, schedule, goals or reset/reward structure | Master Guide says 28 days; launch approval needs owner reconfirmation |
| **Limited-time event** | A temporary themed gameplay window with event-specific content and schedule | Bloodmoon is the first themed event in the first public release: its own event weather, dedicated Bloodmoon Egg and multiple hatchable event pets. Other event windows need their own source. |
| **Daily/Weekly Goal** | A short player objective with a daily or weekly reset and claimable reward | Mentioned in Master Guide and remote list; objective/reward/reset details need owner reconfirmation |

A season is not the same as a one-off event. A timed event is not the same as an individual goal. A goal is not a leaderboard challenge.

## 2. Season framework — source and open questions

The old Master Guide D29 says:
- season length: **28 days**;
- limited events run at least **48 hours**.

The guide does not provide a complete season specification. Before treating Seasons as an active launch feature, owner review is required for:
- whether Seasons exist at launch at all;
- what season progress represents;
- whether anything resets at season boundaries;
- season rewards and reward values;
- whether the player keeps permanent progression;
- season UI and schedule;
- how a missed season or late join is handled.

No seasonal leaderboard package is approved. D47 explicitly removes the former weekly/seasonal/server challenge ranking package; the four global leaderboards are permanent.

## 3. Daily and weekly goals — source and open questions

The Master Guide mentions approved goal rewards as a coin source and includes a ClaimGoal remote contract. It does not enumerate the final goal catalogue or fully define the reset and UI behavior.

Still requires owner reconfirmation/specification:
- number of daily goals;
- number of weekly goals;
- exact objective names and completion conditions;
- whether progress carries between sessions;
- UTC reset timing and missed-day behavior;
- reward values and claim expiry;
- whether goals are launch scope;
- how goals relate to Index and event rewards.

The Economy Values calculation model uses a **candidate** reward schedule of three daily goals at 10 income-minutes each and one weekly goal at 60 income-minutes. This is a model assumption in a supporting calculation file, not a confirmed final owner rule. Do not turn it into a live specification without reconfirmation.

The reward framework, where approved, uses:

**rewardIncomeBasisPerSecond = max(currentTotalPassiveIncomePerSecond, baseIncomeForHighestOwnedAxeTier)**

**rewardCoins = floor(rewardIncomeBasisPerSecond × 60 × rewardMinutes)**

Free goal rewards are clipped to available room under the 9-quadrillion balance cap; they do not use the paid coin-product remainder queue.

## 4. Limited-time events

Every limited-time event needs its own separate design record with:
- start/end schedule and duration;
- event state, phases and player objective;
- event-only content and acquisition rules;
- reward eligibility, calculations and claim idempotency;
- client display and server/remote contract;
- join-mid-event and reconnect behavior;
- performance budgets and mobile presentation;
- event cleanup and recovery behavior.

Do not assume generic D29's 48-hour minimum applies to Bloodmoon's hourly recurrence. The approved start cadence is exactly once per hour; the event duration and UTC/cross-server synchronization remain open.

## 5. Bloodmoon — first-release event

Bloodmoon is the first themed event included in the first public release. It is separate from ordinary weather and must not be treated as a normal weather event or included in the regular weather roll.

The approved first-release package includes:
- its own unique, event-only Bloodmoon weather experience;
- a dedicated Bloodmoon Egg, separate from ordinary eggs;
- multiple distinct Bloodmoon-exclusive pet types hatchable from that egg;
- event-specific player behavior and server-owned event state/remotes;
- the previously approved event start cadence of **exactly once every hour**. This is a scheduled start, not a 20%-per-hour weather chance.

The event is a release-critical dependency. It must be specified, integrated, and tested before the public release rather than moved to a post-launch update.

Still OPEN: event duration and exact UTC/global schedule; phases and player objective; weather effects and cleanup; event rewards/eligibility/idempotent claims; egg acquisition, currency, price and hatch odds; exact pet roster/count/names/rarities/abilities/passives/equip capacity; join-mid-event/reconnect behavior; server/remote contracts and mobile/performance requirements.

Do not invent these details. Use the detailed event design in [[07 Weather and Events]] and the separate egg/pet content record in [[13 Eggs and Pets]].

## 6. Colossal events are not ordinary goals or seasons

The Colossal Tree Event is a separately approved event classification with fixed hero content and reward formulas. See [[07 Weather and Events]] for:
- its warning and five damage stages;
- event HP formula;
- 10% contribution eligibility;
- 10 income-minute shared base reward and up to 20 contribution minutes;
- single physical specimen contest drop.

Colossal coin rewards, Index milestones and ordinary goal rewards are separate systems. Do not merge their claim counters or reward formulas.

## 7. Removed ranking/challenge package

Do not reintroduce:
- server challenges;
- weekly or seasonal challenge leaderboards;
- resettable challenge ranks in place of the four permanent global boards.

Daily/weekly personal goals are a different concept from leaderboard challenges and still need owner reconfirmation.

## 8. Design and operational safeguards

- Avoid fake urgency, misleading scarcity, guilt-based streak loss or purchase pressure aimed at young players.
- Do not advertise event content, egg contents, pet abilities or rewards until those are specified and actually shipped.
- Keep scheduled events observable, idempotent and recoverable.
- Do not start a new event if the prior event's state or cleanup is uncertain.
- No production scheduling or live event configuration is authorized by this design page.

## 9. Sources and dependencies

- Master Guide v1.4 §§6.5, 7.3, 8.7, 10 and 12.2; D29 and D47.
- Owner directions 2026-12-26 and D74 (2026-12-28): Bloodmoon is event-only, starts exactly once per hour, and is the first themed event in the first public release with its own weather, Bloodmoon Egg and multiple hatchable event pets. Detailed event rules and content values remain open.
- [[07 Weather and Events]], [[10 Monetization]], [[11 Index and Showcase]], [[13 Eggs and Pets]], [[14 Data, Remotes, Persistence and Security]].
