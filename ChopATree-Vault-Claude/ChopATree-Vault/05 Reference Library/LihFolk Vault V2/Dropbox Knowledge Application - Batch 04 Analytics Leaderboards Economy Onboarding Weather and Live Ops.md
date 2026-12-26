# Chop A Tree — Analytics, Leaderboards, Economy Pacing, Onboarding and Live Operations

**Date:** 2026-12-26  
**Purpose:** Original Chop A Tree-specific application of owner-provided Dropbox references.  
**Design authority:** Nugget Concept Master Guide v1.4 and latest Approved Decisions.  
**Current implementation boundary:** Reference and planning only. Does not claim these systems are implemented or runtime-verified.

## 1. Core rule

Use analytics and measurement to improve the approved gameplay loop, not to add distractions. The core product loop remains:

**Find tree → compete → chop → secure stump → deliver → convert/plant → grow income → display → upgrade → discover more.**

Every metric, leaderboard, event and progression feature should reinforce that loop. Do not add a feature merely because an external worked build contains it.

## 2. Global leaderboards

### 2.1 Approved categories

The active project design lists four global leaderboard categories:

1. Highest speed.
2. Most stumps carried.
3. Most stumps stolen.
4. Highest passive income.

The category names are approved; exact metric definitions, storage encoding, tie-breaking, refresh frequency, display, and reset/season rules remain to be finalized. Do not silently decide whether “highest speed” includes temporary boosts, or whether stump totals are lifetime totals, seasonal totals or best-session records.

### 2.2 Data ownership and write strategy

The profile remains the source of truth for a player's own stats. An OrderedDataStore/global board is a ranking projection, not the authoritative profile.

Engineering rules from the source leaderboard build:

- Never write on every coin tick, chop hit, or stat change.
- Update a board only when a relevant score changes and after the profile mutation is valid.
- Stagger updates and compute worst-case write/list budgets before enabling a full-server workload.
- For monotonic records, avoid stale writes that can reduce a player's best score.
- Store only the score needed for sorting; fetch display names in batches and cache them.
- Handle missing/deleted user records safely.
- Do not let Studio tests write to production/global board keys.
- Ordered values are integers; define a documented precision/encoding strategy before storing very large values.
- Share one time-window/week formula across all services if seasonal or weekly boards are later approved.

### 2.3 Chop A Tree metric questions

Before implementation, write one specification row for each board:

| Board | Must be decided before implementation |
|---|---|
| Highest speed | Permanent-only or effective speed; temporary boost treatment; exact unit and cap |
| Most stumps carried | Count definition; whether self-delivery is required; duplicate/replay protection; lifetime vs season |
| Most stumps stolen | Count only after another player successfully picks up the stump; define event identity and lifetime vs season |
| Highest passive income | Current rate vs best recorded rate; when sampled; what happens when a tree is removed |

The server must update leaderboard statistics only after the underlying event succeeds. A bat hit alone is not a theft; the victim's stump must actually be picked up by another player. A client must never submit a leaderboard score.

## 3. Analytics and funnels

### 3.1 One analytics owner

Use the existing server-side Analytics wrapper. Do not create a second analytics module or call AnalyticsService from random gameplay scripts.

- Analytics calls must be protected; telemetry failure must not break gameplay.
- Currency changes should pass through the approved economy mutation path so the source/destination can be measured consistently.
- Use fixed event names with a small, bounded set of fields.
- Avoid user IDs, timestamps as arbitrary string fields, free text, or one event name per tree/item; high-cardinality fields make analysis noisy and expensive.
- Batch/aggregate high-frequency activity. Do not emit an analytics event for every passive-income second, frame, or ordinary chop tick.
- Do not log from the client as proof of an economy event.

### 3.2 Chop A Tree first-session funnel

The active design describes a guided first-session flow. Instrument the stages without changing the approved sequence:

- Join experience / profile ready.
- First clear instruction or objective shown.
- First tree found.
- First accepted chop.
- First successful extraction.
- First stump pickup.
- First lobby delivery.
- First conversion/planting.
- First passive-income observation.
- First approved upgrade.

The Master Guide's timing plan includes an initial extraction goal, a scripted Secret Mossroot discovery, a rival/bat lesson, and an axe/training introduction. The exact events and wording must follow the current first-session specification; analytics should measure completion/drop-off without forcing unapproved rewards.

### 3.3 Event fields

Use fields from small fixed sets, such as:

- feature/system key.
- biome tier (1–6).
- rarity tier (one of the six approved ordinary rarities).
- action result (success/failure reason).
- progression band.
- session funnel step.

Do not use raw player-supplied strings or arbitrary instance names as telemetry dimensions.

### 3.4 Review cadence

A useful review can compare:

- Join-to-first-chop completion.
- Chop-to-stump-pickup completion.
- Pickup-to-lobby-delivery completion.
- Delivery-to-plant completion.
- Time to first meaningful upgrade.
- Economy sources/sinks by progression stage.
- Failure reasons and repeat requests.
- Performance by device/platform and player count.

Do not rebalance from a single short session. Use representative sample sizes, annotate the release/build date, and distinguish modelled values from measured player behaviour.

## 4. Economy pacing and upgrade costs

The source economy notes recommend pricing progression in relation to the player's income/time rather than choosing unrelated absolute numbers. Apply that method only to **unresolved future values**.

For each new coin sink or progression step, record:

- Intended player progression stage.
- Typical income rate at that stage.
- Target time to afford the purchase.
- Previous and next meaningful goals.
- Coin faucets and sinks affected.
- Whether the price is one-time or repeatable.
- Whether the purchase changes income, movement, capacity or convenience.
- How the value is measured after playtesting.

The Chop A Tree Master Guide's approved prices and Config tuning rules remain authoritative. Do not change the approved axe prices, coin cap, upgrade values or live economy because an external curve suggests a different number. Any rebalance requires measured playtest evidence and a recorded approval.

### Economy integrity checks

- Every currency creation/removal must have a named source/reason.
- The same action cannot pay through two different reward pipelines.
- Passive income, boosts, offline earnings and totems must use documented stacking/cap rules.
- Use integer-safe bounds for large balances; never assume floating-point numbers represent every large integer exactly.
- Review faucets and sinks by progression stage, not just lifetime total.
- Reconcile any migration/rebalance against stored player value and approved rollback plan.

## 5. Paid random items — compliance stop gate

The source notes and current Roblox policy treat more than ordinary egg hatching as paid random items. Roblox's current Creator Hub guidance explicitly includes luck boosts, pity modifiers, rate-up effects and random eggs where Robux or Robux-purchased currency is involved.

**Current safe project rule:** do not enable or implement paid random-item purchases as part of this integration batch. Keep random rewards on an earnable, non-Robux path unless the project has separately completed a responsible compliance review and the required owner approval. This document does not provide a paid-random purchase implementation.

Before any future monetized random feature is considered, the project must be reviewed against current official Roblox rules and regional/user eligibility requirements. The current official documentation identifies both paid-random-item restrictions and separate restrictions on trading paid outcomes. Odds disclosure and compliant alternatives are not optional. Re-check the current platform requirements at the time of any future review.

Official current references:
- Roblox Creator Hub, Paid random items policy guidelines: https://create.roblox.com/docs/production/monetization/paid-random-items
- Roblox Community Standards: https://about.roblox.com/community-standards
- Roblox Creator Hub, PolicyService: https://create.roblox.com/docs/reference/engine/classes/PolicyService

No product IDs, prompts, purchase handlers, odds tables or live monetization configuration were changed here.

## 6. Onboarding and first-session quality

The tutorial should teach the actual product loop through the player's first successful extraction. It should not overwhelm the first minutes with every shop, Index page, currency or side system.

Use the approved sequence in the Master Guide and phase plan. For each step, define:

- The player action.
- What the game visibly teaches.
- What server event confirms completion.
- What happens if the player leaves or dies mid-step.
- Whether the step is replayable.
- How the player can recover if they miss the cue.
- The analytics event that records completion.

Touch-first design is required. Keep tutorial text short, use clear world cues, avoid overlapping notifications, and ensure the player can continue using mobile controls. Do not make critical information available only through hover or desktop-only input.

## 7. Weather state and replication

The source weather architecture is a useful server/client separation pattern:

- Server chooses the weather state and allowed transition.
- Server publishes a compact authoritative state and transition time.
- Clients render lighting, cloud, rain, wind and audio presentation from the shared state.
- Late joiners calculate the correct transition progress using a synchronized server clock.
- Gameplay effects (if any) read server-owned weather state, never a client-modified visual property.
- One client renderer owns contested look properties; separate visual scripts must not fight over Lighting/Atmosphere/Workspace properties.

Use explicit named states and allowed transitions rather than free-form client numbers. Keep dangerous/severe states telegraphed through gradual transitions. A weather transition should not create per-frame network traffic.

Chop A Tree already has an approved weather/content design and a WeatherService in the planned server module order. This reference does not add new weather types, rates, buffs or timings. Existing approved weather values remain authoritative.

## 8. Live operations and seasonal planning

The Master Guide records a 28-day season and a minimum 48-hour duration for limited events. Future operations must follow these approved constraints.

Before scheduling an event/update, write:

- Event objective and player-facing loop.
- Start/end timestamps and time zone.
- Exact content/reward list and eligibility.
- How it affects the normal tree/stump/economy loop.
- Any interaction with existing cooldowns, offline income, leaderboards or Index discovery.
- Rollback/disable path if an event causes a bug or economy issue.
- Analytics events that measure entry, completion and drop-off.
- Mobile performance review for event visuals and crowded scenes.

Do not use an event calendar as permission to introduce unapproved products, paid random outcomes, prices, limited content, or reset rules. No live event schedule or live configuration was changed here.

## 9. Required tests

| Test | Type | Expected result |
|---|---|---|
| Leaderboard score forged by client | MOCK/STUDIO | Server ignores/rejects client-authored score |
| Duplicate theft event | MOCK/STUDIO | Count increments only once after successful rival pickup |
| Board writes on rapid score changes | MOCK | Writes are coalesced/staggered and never reduce a monotonic best score |
| Studio test profile writes | STUDIO isolated | Production/global board key is untouched |
| Analytics backend unavailable | MOCK/STUDIO | Gameplay continues; telemetry failure is bounded |
| High-frequency income | MOCK | No event emitted every second/frame |
| Funnel rejoin/resume | STUDIO isolated | Completion state reflects approved persistence design |
| Economy faucet/sink audit | MOCK | Each value movement has one source and one reason |
| Weather late join | STUDIO two clients | Both clients render the same state and transition progress |
| Weather client tampering | MOCK/STUDIO | Visual client changes do not alter gameplay decisions |
| Event rollback | STUDIO isolated | Event feature can be disabled without corrupting core profile data |

Paid-random-item tests are intentionally not specified here because this batch does not implement or enable paid random purchases.

## 10. Source references reviewed

LihFolk Vault V2:

- Global Leaderboards End to End.
- Analytics and Funnels.
- Pricing Curves and Upgrade Costs.
- Paid Random Items and Odds Disclosure in Practice.
- Roblox Policies Ratings and Compliance.
- Onboarding and FTUE - Tutorials That Keep Players.
- Weather System Architecture - State Machine, Transitions and Replication.
- Live Ops Events and Updates.

Chop A Tree authority sources:

- Nugget Concept Master Guide v1.4.
- Current Economy and Content Registry records.
- Phase 1 Core Vertical Slice Implementation Plan.
- Existing Analytics wrapper and receipt architecture.

## 11. Evidence limitations

- No leaderboard, analytics, economy, weather or live-ops service was implemented or changed in this documentation batch.
- No player data or live DataStore key was accessed.
- No product, price, odds table or purchase prompt was created or changed.
- No Studio or LIVE test was run.
- Current Roblox policy claims were checked against official Roblox policy pages on 2026-12-26; recheck before any future monetization design or implementation.
- This document defines engineering controls and test requirements. It does not prove the corresponding systems currently pass.
