---
title: Economy Simulation and Progression Analysis Standard
tags: [economy, simulation, balance, analytics, progression]
created: 2026-12-25
updated: 2026-12-25
status: active-guidance
authority: Nugget Concept Master Guide v1.5; owner-approved economy decisions
---

# Economy Simulation and Progression Analysis Standard

## Purpose

This document defines how to model and review Steal a Stump's economy before gameplay implementation. It reinforces the owner's current priority: derive and test economy mathematics first, then obtain owner review before implementation.

It does not approve new mechanics, prices, probabilities, Robux products or balance values. The active design authority remains Nugget Concept Master Guide v1.5 and approved owner decisions.

## 1. One source of truth for model inputs

Every model must identify:

- Approved inputs from the Master Guide or an explicit owner decision.
- Derived values calculated from approved inputs.
- Assumptions used only for scenario analysis.
- Open decisions requiring the owner.
- Historical values that must not be reused.

Do not type derived numbers into several independent places. Store inputs once and calculate dependent tables from them. The eventual simulation should read the same approved configuration/source table used by implementation, or include a controlled export of that source with a version/hash.

## 2. Evaluate progression in player time

Raw prices and raw income numbers are not enough. For each upgrade, egg, plot expansion, equipment purchase or progression milestone, calculate the time required to afford it at the appropriate player's current income.

Useful measures include:

- Time-to-afford for each purchase.
- Upgrade payback time: time until its benefit offsets its cost under stated assumptions.
- Benefit gained per coin spent.
- Cumulative time and cumulative spend through a complete progression path.
- The best affordable purchase path, including the possibility of players skipping a lower-priced option.
- The difference between the fastest progression path and slower/casual play patterns.

Measure the entire ladder, not just its first few steps. A balanced opening does not guarantee a balanced late game.

For an income-generating upgrade, include the full effect chain: base income, rarity, size, valid mutations, totem modifier, plot capacity and any explicitly approved active modifiers. Apply approved caps exactly at their specified stage. Do not invent a different cap scope.

## 3. Model cost and benefit together

Every progression track needs both:

- A **cost curve**: what each level or item costs.
- A **benefit curve**: what that purchase changes.

Compare alternative purchases using the same value unit, such as minutes of income at the player's current stage. Check if a player can rationally skip one upgrade because another gives better benefit per coin.

For a multiplier track, calculate its compounded effect alongside every other multiplier. Analyse the maximum permitted stack and the free-versus-paid progression difference. Never add an uncapped multiplicative source merely because it looks small in isolation.

Rounding comes after the mathematical curve is checked. Run a second pass to ensure displayed/configured rounded costs remain monotonic and do not create duplicate or inverted level prices.

For buy-max or multi-purchase features, the server calculates the affordable count and exact total from authoritative state. The client only requests the desired operation and displays the server result.

## 4. Economy sources, sinks and purchasing power

Track currency entering and leaving the economy by progression stage.

Examples of sources include passive tree income, approved rewards and approved event grants. Examples of sinks include axes, plot expansions, approved upgrades and other owner-approved purchases.

For every faucet and sink, record:

- Which players can access it.
- When it becomes available.
- How often it can be used.
- Its value relative to current passive income.
- Its effect on later progression.
- Whether it creates, destroys or transfers value.
- Whether it changes item supply or only coin balance.

Do not judge inflation from raw balances alone. In an exponential game, a large balance can be normal. Measure balances as hours of income, time-to-afford bands, currency velocity where available, and the amount of value held relative to meaningful purchase prices.

Steal a Stump's current approved design uses the existing currency model. The general practice of introducing multiple currencies is not permission to add another currency.

## 5. Random rewards and rarity pacing

For each random table:

- Keep the authoritative roll table in one versioned data source.
- Validate that weights/probabilities are positive and valid and that total probability is correct for the chosen model.
- Keep weighted-choice logic separate from independent chance checks.
- Apply luck, caps, pity and owned-item rules consistently to the roll and the displayed disclosure.
- Persist pity or progress counters when the game design promises that progress survives a rejoin.
- Evaluate sequential rolls sequentially when a pity or guarantee counter changes between rolls.

Do not pace a rare reward using only its average expected wait. Calculate at least median, 90th percentile and, where useful, 99th percentile wait. A low probability can have a very long unlucky tail even when the average appears reasonable.

Run simulations using the exact planned server-side roll function or an equivalent deterministic model. Compare analytical calculations against Monte Carlo results. For a before/after comparison, use the same random seeds so random variation does not hide the effect of the change.

Do not introduce pity, duplicate protection, luck stacking or new reward guarantees unless that rule is owner-approved. These change actual item supply and progression.

## 6. Player archetypes and scenarios

Do not build the model around one theoretical average player. Define transparent scenario profiles, such as:

- Short-session / casual player.
- Regular player.
- High-engagement player.
- Player with approved permanent progression upgrades.
- Player with approved temporary paid effects, only where their interaction has been resolved.

Each scenario states session frequency, session length, time away, unlocked content, purchases and other assumptions. These are model inputs, not claims about actual player behaviour.

Use multiple random seeds and report the range or distribution of outcomes. When comparing alternatives, keep all non-changed inputs identical.

Model stuck points and time-to-next-goal. A curve that looks mathematically smooth can still create a wall where a player cannot afford anything meaningful.

## 7. Offline income and time-based rewards

Use server-authoritative time. Test exact boundaries, negative elapsed time, missing timestamps, future timestamps and maximum caps with an injectable clock.

Keep distinct rules distinct. Steal a Stump's approved base offline-income cap and its totem extensions must not be conflated with any separate coin-product income-hour proposal. The 8-hour base cap and any proposed 9-hour paid-product basis are different concepts and must be calculated independently.

Never use the client clock to decide rewards or claim eligibility.

## 8. Analytics required to calibrate the model

Where the live game supports it, route economy changes through a small number of server-owned transaction functions so every change can be recorded consistently.

Track low-cardinality event names and controlled fields for:

- Currency source/sink and transaction category.
- Balance and income bands or other privacy-safe derived measures.
- Purchase eligibility, success, failure and grant outcome.
- Progression milestone reached.
- Time-to-afford or time-to-purchase.
- Roll outcome and table version, without exposing private secrets to clients.
- Save/load outcomes and relevant build/PlaceVersion.

Do not depend on client-reported currency or client event messages as the source of economic truth. Avoid free-text fields and per-item event names that make analysis unmanageable. Verify actual analytics delivery in LIVE tests; Studio output is not proof of analytics ingestion.

## 9. Review outputs for the Economy Engineering phase

Each workstream should deliver:

1. Source/authority table for inputs.
2. Formula and variable definitions.
3. Worked examples at early, middle and late progression.
4. Full progression table with unrounded and final rounded values.
5. Time-to-afford, benefit efficiency and payback analysis.
6. Scenario model and random-seed method where applicable.
7. Sensitivity analysis showing which assumptions matter most.
8. Edge cases and invariant checks.
9. Open owner decisions, without guessed answers.
10. Independent ChatGPT review and owner acceptance record.

A good simulation helps compare design options; it does not predict exact live DAU, retention or revenue. Calibrate against actual telemetry after a properly authorized release.

## 10. Steal a Stump-specific safeguards

- Preserve every approved Master Guide v1.5 formula and value.
- Do not revive legacy prices or progression tables that were superseded.
- Do not turn missing rarity odds, mutation matrices, pet benefits, hauling values, totem prices, coin-product grants or reward values into final numbers by assumption.
- Preserve the documented distinction between the 8-hour base offline cap plus totem extensions and the proposed 9-hour product basis.
- Keep paid Speed interaction with the permanent six-level progression unresolved until the approved design is explicit.
- No Developer Product IDs, Config edits, purchase grants, live economy activation or production changes occur as part of calculation-only work.
- The later implementation task requires its own owner approval.

## Source note

This standard is an original Steal a Stump synthesis of the owner-supplied references on economy design, pricing curves, inflation/faucets/sinks, simulation, rarity and pity, progression, telemetry and Roblox server authority. All numerical assumptions still require a traceable project source.


## 11. Numeric precision and the upper currency boundary

Steal a Stump's documented currency ceiling is close to Luau's exact-integer boundary for IEEE-754 double-precision numbers (2^53). This makes boundary testing mandatory.

- Validate that every currency input is a finite, non-negative integer in the supported range. Reject NaN, positive/negative infinity, fractions, negative values and values above the approved cap.
- Clamp safely before adding or multiplying. Do not compute an enormous intermediate value and only clamp after precision has already been lost.
- For multipliers, compute in a documented order and cap each approved stage exactly where the design says it applies. Test combinations that approach the income and balance ceilings.
- Round only at the approved transaction/display boundary. Keep the authoritative balance in one numeric representation; do not convert it through strings, float32 vectors/CFrames or approximate UI values and then write it back.
- Test add, spend, reward, offline-income and product-grant calculations at: zero; one; one below a threshold; exact threshold; one above; maximum cap; and a value that would overflow the cap.
- Test formatting at large suffix boundaries and nearby values so two different balances do not display as the same misleading number. The display is rounded presentation, never the saved balance.
- If a future design genuinely requires values above the exact integer range, it needs a reviewed representation (for example, split integer components or a decimal/string encoding) and a migration plan. Do not silently switch numeric types mid-production.

The current maximum is not permission to raise the cap. Any change to it is a design/economy decision requiring explicit owner approval and a full migration/leaderboard/analytics review.


## 12. Upgrade payback and competing progression tracks

For every upgrade track, record both the cost curve and benefit curve. A cost table by itself cannot show whether an upgrade is worth buying.

Classify the benefit:
- **Income:** coins/sec, coins/minute or another resource source. Evaluate payback time.
- **Power:** damage, chopping speed, harvest time or another effect that reduces time to complete current content. Convert the time saved into an equivalent progression benefit.
- **Capacity/convenience:** inventory capacity, extra slots or another benefit that may not map cleanly to income. State the intended player value and test whether it is actually used.

For income upgrades, calculate:
`payback time = upgrade cost / incremental income per second`
Use the incremental income after all applicable approved modifiers, not the full post-upgrade income.

For power upgrades, estimate the real content-time change at the intended stage. For example, a damage increase that reduces tree-chop time by 4% is not automatically worth 4% of all passive income; it is worth the time/income that the saved active play creates under the model's assumptions.

At each simulated purchase step, compare all currently affordable upgrades using a common measure such as benefit per coin or payback time. This produces a greedy purchase path. Inspect whether one track dominates and leaves other approved progression tracks almost unused. Do not fix an imbalance by inventing extra prerequisite gates unless that is an owner-approved design change.

For Steal a Stump, model only approved tracks and approved formulas. The six-level permanent Speed/hauling progression, axes, plot expansions and passive-income systems must be evaluated with the current approved rules; unresolved egg/pet/totem/paid-Speed values remain explicit unknowns.

## 13. Rounding and monotonicity

Rounding is part of the economy, not just text formatting.

- Keep unrounded formula outputs in the analysis table.
- Produce final configured prices using one documented rounding policy.
- Verify each ladder remains monotonic after rounding and that adjacent levels do not accidentally become equal or decrease.
- Use enough significant figures for the growth rate; coarse “nice-number” rounding can silently steepen an exponential curve.
- Test the first, middle, final and boundary levels, especially where suffix units change.
- Do not round the authoritative balance to the display value; display formatting must never be written back to the profile.

## 14. Economy telemetry and cohort analysis

If/when economy telemetry is approved and implemented, log each real transaction from the authoritative wallet/profile mutation point, after the mutation is accepted. Do not log a failed purchase as a sink or a client-only UI event as a real source.

Keep event identifiers stable. Suggested dimensions, where supported and privacy-appropriate:
- transaction type and stable SKU/source ID;
- progress band or biome/tier;
- economy configuration version;
- test/experiment variant;
- server build/version.

Measure distributions by progress cohort:
- income per minute/second by stage;
- hours of income held (p10, p50, p90);
- median and p90 time-to-afford;
- spend/faucet ratio and spend by category;
- progression funnel conversion;
- rare item supply by versioned reward table.

Do not interpret a whole-population balance average without accounting for player mix. An influx of new players can lower the average balance even if every cohort is inflating; churn can make the average rise when low-progress players leave. Compare like progress bands and join cohorts.

Do not build a custom external telemetry backend or change production analytics merely because a reference note describes one. First establish whether the built-in platform analytics answers the question, then seek separate approval for any extra data collection/storage. Follow the project's privacy and release rules.

## 15. Currency architecture and trading scope

The current project design has one approved gameplay coin economy. Do not add hard currency, event currency, shard currencies, trade-value tokens or conversion shops because external examples use them.

Before any future currency proposal, require a written table showing that the new currency has:
- a distinct purpose that the existing currency cannot fulfil;
- its own justified sources and sinks;
- explicit earn/spend/expiry/conversion rules;
- protection against circular conversion/arbitrage;
- a profile migration and UI/analytics impact analysis.

Player-to-player trading and a player market are not part of the current approved Steal a Stump scope. Keep them out of implementation plans unless the owner explicitly approves a separate design task. If trading is ever proposed, it requires a new threat model, escrow/transaction protocol, item-binding rules, scam/RMT moderation capacity, supply model and recovery plan. Progression-critical items should not casually become tradeable.
