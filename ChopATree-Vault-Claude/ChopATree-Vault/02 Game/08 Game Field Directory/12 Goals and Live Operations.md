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
| **Limited-time event** | A temporary themed gameplay window with event-specific content and schedule | Bloodmoon direction is approved as a recurring hourly event; other event windows need their own source |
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

Do not assume generic D29's 48-hour minimum applies to Bloodmoon's new hourly recurrence. The owner specified Bloodmoon starts exactly once every hour and is a limited-time event; its duration and schedule synchronization are still open.

## 5. Bloodmoon special cadence

Bloodmoon is a dedicated limited-time event that begins **exactly once every hour**. It is not the old ordinary weather chance of 20% per hour.

Its event-specific content includes:
- independent event Egg Shop list;
- unique event pattern and appearance;
- event pets;
- player-facing event behavior;
- event-specific server state and remotes.

Full specification and content are intentionally deferred to late production. Do not fill in the egg catalogue, pets, phases, reward rules, exact duration or client/remote behavior without the owner-provided late-production design.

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
- Owner clarification 2026-12-26: Bloodmoon is a limited-time event recurring once each hour; event duration and late-production content remain open.
- [[07 Weather and Events]], [[10 Monetization]], [[11 Index and Showcase]], [[13 Eggs and Pets]], [[14 Data, Remotes, Persistence and Security]].
