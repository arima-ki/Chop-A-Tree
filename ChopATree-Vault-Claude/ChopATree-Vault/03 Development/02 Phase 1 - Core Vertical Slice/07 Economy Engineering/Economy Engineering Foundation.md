---
title: Economy Engineering Foundation
tags:
  - development
  - economy
  - formulas
  - simulation
created: 2026-12-25
updated: 2026-12-28
status: NOT ACCEPTED — D70 plot-expansion price candidate calculated; Python model/CI and broader economy acceptance remain pending
authority: Nugget Concept Master Guide v1.4; owner work-order override 2026-12-25
---

# Economy Engineering Foundation

> [!warning] Work-order precedence update — 2026-12-27
> The original 2026-12-25 calculation-first priority and its implementation hold remain the scope of this Economy Engineering work order. On 2026-12-27 the owner issued a separate, later, bounded order authorizing the PlotService → Tree/Chop → Carry/Bat → Planting/Income backend implementation in the isolated test place. That implementation was saved as PlaceVersion 75 and is documented in [[04 Reports/Phase 1 Gameplay Services Implementation Evidence 2026-12-27]]. The owner has now placed **specification synchronization** first before further implementation. Therefore this Economy Engineering work order is **PAUSED / NOT ACCEPTED**, not cancelled or completed. The explicit 2026-12-27 service authorization does not accept the economy model, authorize coin-pack/paid-product implementation, or authorize production changes.

> [!important] Owner-approved current work order — 2026-12-25
> Prioritize the game's complete mathematical and economic foundation **before implementing the remaining gameplay systems**. This is a calculation, documentation and simulation task. It does not authorize Roblox gameplay code, Config changes, UI, asset work, place edits, publishing, monetization activation or production changes.

## 1. Purpose

Build and verify the mathematical rules that will govern Chop A Tree before those rules are connected to live gameplay.

The work should answer, in a traceable and testable way:

- How players earn coins.
- How trees, rarity, size, mutations and totems affect income.
- How chopping, axes, stump handling and hauling progression relate.
- How prices and progression interact over early, middle and late game.
- How offline income and approved rewards are calculated.
- How paid products interact with the non-paid progression without double-counting or contradicting approved rules.
- Which values are approved, which are proposals, and which still need an owner design decision.

The result is a mathematical specification that a later implementation task can translate into server-authoritative Luau. Completing this document does **not** mean the corresponding gameplay systems exist.

## 2. Work-order priority and boundaries

This work order changes the **near-term execution priority**, not the design authority or the definition of the game's phases.

- The active design authority remains [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]].
- [[02 Game/03 Economy and Progression/Economy|Economy]] remains the supporting economy reference and must stay consistent with the Master Guide.
- Phase 1–5 feature scope and exit conditions are not silently rewritten. This work prepares economy rules early so later implementation does not invent prices or formulas while building gameplay.
- The current independent backend review reported by the owner is to be completed and recorded first. Claude should then move directly into the calculation-only Economy Engineering assignment.
- ChatGPT leads the remaining economy decisions, formula derivation, repository documentation, model synchronization and verification under the owner's explicit 2026-12-26 delegation. Each new design choice is recorded in Master Guide v1.4 and Decisions before it is treated as a rule.
- ChatGPT independently reviews all mathematics, assumptions, source traceability, edge cases and documentation, including any external-agent proposal. The owner remains the project director.
- The owner retains ultimate authority over game rules, new mechanics, monetization decisions and any change to an approved design. The 2026-12-26 delegation authorizes the recorded economy decisions; owner approvals D60-D62 on 2026-12-27 supersede the affected Legendary stump, spawn-slot and Colossal drop rules. The current execution priority is specification synchronization. This work order remains paused / not accepted and does not authorize production implementation, publishing or live changes.

### 2.1 Explicitly allowed now

- Read and reconcile the current Master Guide, Economy note, Decisions, Conflicts and Superseded, approved system notes and current backend contracts.
- Derive formulas and calculate tables using approved inputs.
- Build clearly labelled model scenarios and sensitivity analyses.
- Use documentation, spreadsheets, CSV tables or isolated non-runtime calculations to validate arithmetic and balance.
- Record assumptions, dependencies, open questions, limitations and worked examples.
- Recommend technical values where the design already grants enough direction, with a written rationale and owner-visible review.

### 2.2 Explicitly not allowed in this work order

- Do not create, edit or install Roblox Scripts, ModuleScripts, LocalScripts, Config values, remotes or gameplay services.
- Do not change the current Rustudio place or any Roblox place, test or production.
- Do not create or modify models, maps, animations, VFX, sounds, shop interfaces or other visual assets.
- Do not publish, save to a Roblox cloud place, run live DataStore tests, inspect or alter player profiles, make purchases, create product IDs or spend Robux.
- Do not activate coin grants, purchases, rewards or any economy configuration.
- Do not turn OPEN, PROPOSED, example or historical values into final values by assumption. Exception: a clearly scoped owner delegation (including the 2026-12-26 economy delegation) permits a documented delegated decision; it still does not permit gameplay implementation.
- Do not silently resolve a game-design choice. Record it as an owner decision required.

A later implementation requires a separate, explicit work order. A formula being complete is not permission to implement it.

## 3. Economy systems to engineer

Work through these connected areas. Identify each input, formula, output, limits, dependencies and unresolved design questions.

| Workstream | Mathematical work required | Important dependencies |
|---|---|---|
| Tree income | Base income by biome, finalized six-rarity tree spawn/HP/income table, size distribution, mutation stacking, totem effects, total income modifier cap and per-tree/plot income | D49/D58 HP, income, size and mutation values are documented; D62 replaces the global spawn percentages with per-biome pools whose exact delays/weights remain OPEN; D45 totem radius/actual coverage requires repaired-map spatial validation |
| Tree growth | Pre-planted Seed persistence, Watering Pot use, elapsed-time luck, mutation window, watering-time size roll and immediate growth presentation | D77 approves the core lifecycle and rejects bottom-to-top layered slices. The exact luck curve/cap, Watering Pot reuse/refill/capacity/cooldown, size announcement mapping, growth-presentation duration and income-start timing remain OPEN. |
| Tree health and chopping | HP by biome, rarity, axe damage, swing cadence, expected swings, chop duration and participation award | D43 10% server-applied contribution threshold and D56 ordinary-tree axe-tier gate are finalized; event eligibility remains separately governed |
| Axe progression | Six axe prices/damage, affordability, purchase/equip/ownership rules and acquisition pacing | Approved axe table; owned/equipped profile contract |
| Stump and seed loop | Stump-to-seed conversion, inventory counts, tier/rarity continuity and any approved reward/value calculation | Seed-machine behavior; do not invent a coin sale or a stump-to-income conversion |
| Integrated speed and hauling | Six-level costs, movement curve, haul output per fixed interval, permanent progression gain and carrying slowdown | D51 table/formula and paid Speed interaction are finalized; model synchronization and regression tests remain |
| Plot expansion | Capacity by expansion, cumulative cost, affordability and progression pacing | D69 capacity 8/+4×8/40; D70 has a calculated Common Small income-priced candidate schedule and expansion timing simulation. Purchase handling remains deferred; real player pacing needs playtest calibration |
| Offline income | Total eligible passive income, elapsed away time, cap, totem extension and balance clipping | Master Guide's 8-hour base cap and approved totem extensions; keep separate from coin-pack income-hour proposals |
| Totems | Income modifiers, offline extensions, price/cooldown progression and cost impact | Hidden-biome values and logical ownership/cap rules are approved under D45; exact world locations/radii and actual matching-tree coverage remain UNVERIFIED |
| Mutations and weather | Rarity-specific mutation income factors, combined mutation behavior, weather/luck separation and truthful displayed odds | D49 matrix, D58 rarity/size values and D57 Notorious theft condition finalized; verify exact cap application in model |
| Eggs and pets | Egg cost/acquisition model, hatch probability, rarity, pet benefit and progression impact | Egg contents, currency, prices, odds, acquisition and pet-benefit tables remain OPEN |
| Coin products | Grant formula, server-side receipt-time income snapshot, minimum grant, cap interaction and receipt idempotency requirements | D52 formula and pending paid remainder rule finalized; product IDs, purchase setup and live grants remain gated |
| Paid Speed and Luck | Duration handling, stacking/replacement, D51 permanent progression interaction, probability scope and policy constraints | Paid Speed interaction finalized under D51; existing product security and policy checks still require implementation/testing |
| Colossal and goal rewards | Shared income reward, contribution bonus, qualification, physical specimen award and expected economy impact | D43/D48 eligibility and coin reward distribution plus D61 contest-drop location are finalized; D62 per-biome Colossal spawn weights and event concurrency remain open; model integration/runtime verification remain |
| Leaderboards and long-term sinks | Metric definitions, write cadence, global persistence and effect on progression/inflation | D47 metrics/cadence finalized; OrderedDataStore budget and live cross-server behavior require later Studio/LIVE tests |

## 4. Approved mathematical anchors

These are known inputs from Master Guide v1.4. They are starting points for derivation and verification, not permission to implement them.

| Area | Existing approved rule |
|---|---|
| Biome base income | Common Small Tier 1 tree starts at 1 coin/second; each biome tier pays 125 times the previous tier. |
| Base-income function | R(t) = 125^(t - 1), where t is biome tier 1–6. |
| Tree HP | 50 × 3^(t - 1). |
| Axe damage | 10 × 3^(axeTier - 1). |
| Swing cadence | 0.6 seconds, subject to the existing approved server validation rules. |
| Tree income structure | Base biome rate × rarity factor × size factor × product of mutation factors × applicable totem income modifier; cap full combined modifier at ×40. |
| Mutation stacking | Multiplicative, not additive. Apply the approved x40 income ceiling as specified by the active design; do not invent a different cap scope. |
| Size factors | Small x1; Medium x1.5; Large x2.5; Gigantic x5. Base size odds and Luck ×2 size odds are approved under D58. The six ordinary tree HP/income multipliers remain approved; ordinary tree spawn probabilities are now per-biome and are OPEN under D62. |
| Axe catalog | Basic 10 damage/free; Stone 30/2,000; Arcane 90/970,000; Obsidian 270/7.3 billion; Supreme 810/9.7 trillion; Amber 2,430/2.3 quadrillion. |
| Plot expansion | D69: starts with capacity for 8 trees; eight expansions add 4 each, up to 40. D70 candidate prices are 240K, 240K, 90M, 110M, 23B, 4.1T, 700T and 790T; derived from stage-specific Common Small plot income and 4–12 minute affordability targets. Transaction flow is intentionally deferred. |
| Permanent speed/hauling | One integrated permanent progression, maximum 6 upgrade levels; one completed haul is exactly 1.0 second. |
| Offline credit | Total approved tree income × min(time away, 8 hours + approved totem extension), subject to server-side balance cap and safe arithmetic. |
| Coin balance | Maximum 9 quadrillion; accrual/offline credit is clipped safely at the cap. |
| Colossal event HP | Target time 75 seconds × eligible combined damage per second × engagement factor 0.6, unless changed by a measured, owner-approved value. |

### 4.1 Approved does not mean complete

Some rules have a formula but still lack one or more required input tables. Do not call a workstream complete merely because its high-level equation is written down.

Examples:

- Tree HP/income, size odds and rarity-specific mutation factors are approved. Per-biome tree replacement delays/weights, pet probabilities/benefits and real totem radius coverage remain open.
- The six-level speed table, movement curve and carrying slowdown are now documented under D51; model synchronization and tests remain outstanding.
- Size factors and Luck ×2 size odds are finalized under D58 and D19; displayed odds must remain tied to actual server tables.
- Colossal event HP and reward eligibility/distribution are specified under D48; runtime verification remains outstanding.

## 5. Remaining open inputs and verification dependencies

| Topic | Current repository position | Required handling |
|---|---|---|
| Pet rarity/content | Tree rarity probabilities are finalized; pet hatch odds, species, abilities and passive benefit multipliers remain owner-led OPEN production | Do not infer pet values from tree rarity tables. Wait for the owner's approved pet content. |
| Totem placement/coverage | D45 ownership, prices, cooldowns, bonuses, copy cap and non-stacking rules are finalized; exact radii and actual matching-tier tree coverage are not measured | Inspect repaired map and plot geometry in Rustudio before choosing radius dimensions or claiming actual coverage. |
| Egg acquisition and paid-random boundary | Egg Shop/name scope is approved; contents, currency, acquisition method, odds and prices remain OPEN | Do not invent egg content or randomized coin-funded outcomes. Review current Roblox policy before any future randomized acquisition implementation. |
| Legendary Tier 1-3 stump lifetime / expired slot | Still OPEN due the conflicting earlier owner wording; spawn-slot replenishment is not decided | Do not infer a timer or respawn behavior. Keep separate from the finalized 10% D43 chopping award rule. |
| Legendary/Mythical ordinary tree names | OPEN owner-led content | Do not invent names or visual content. |
| Launch Index denominator count | D46 defines how to count distinct launch species and mutation types; the exact count must be captured from the approved launch Content Registry snapshot | Freeze the versioned denominator before Index implementation; inspect profile schema and migration impact first. |
| Model alignment and evidence | D43-D58 are documented, but older model CI runs predate these final decisions | Update the model, add regression and boundary tests, run the complete progression report, then request independent review. |

If a missing input is a technical calculation implied by the finalized design, derive and document it. If the missing input is owner-led content or unverified world geometry, keep it OPEN. The owner delegated the D43/D45-D52 and D56-D58 decision scope on 2026-12-26; this delegation is recorded and does not authorize Roblox implementation.

## 6. Required calculation format

Every completed formula or table must include:

1. **Purpose:** what gameplay question the calculation answers.
2. **Authority:** exact Master Guide section, Decision ID or approved owner instruction.
3. **Inputs:** variable names, units, allowed ranges and source of each value.
4. **Formula:** readable mathematical expression, with each symbol defined.
5. **Worked examples:** at least a low, typical and high case where relevant.
6. **Boundary checks:** zero, minimum, maximum, cap, invalid, missing and extreme values.
7. **Interactions:** how the result combines with other multipliers, upgrades, rewards and limits.
8. **Rounding and precision:** when rounding occurs, display formatting, overflow and the 9 quadrillion balance cap.
9. **Assumptions and limitations:** explicit, never hidden.
10. **Status:** APPROVED INPUT, DERIVED TECHNICAL VALUE, PROPOSED, OPEN or UNVERIFIED.

Do not round intermediate values if doing so changes progression or reward outcomes. Separate internal precision from the number shown to players.

## 7. Simulation and balance review

Use model scenarios to test mathematical behavior before any game implementation.

### 7.1 Player progression scenarios

At minimum, model:

- New player / early game.
- Typical progression.
- Fast progression.
- Slow progression.
- Mid-game with several planted trees.
- Late-game with high-value trees and a near-full plot.
- Offline return at the cap.
- High-income account approaching the coin cap.

Use the approved pacing targets as comparisons, not as permission to alter prices. The Master Guide's current targets include Obsidian near day 3, Supreme near day 10 and Amber near day 24; the guide also notes its current model is simulation output, not playtest evidence.

### 7.2 Sensitivity analysis

Show how the results change when an input changes, such as:

- One additional planted tree.
- A different rarity or size distribution.
- One additional mutation.
- A higher-biome totem.
- One permanent speed level.
- A different playtime/offline pattern.
- A player losing or failing to secure a stump.

Call out which variables dominate income and which upgrades have little practical effect.

### 7.3 Integrity checks

The model must test:

- No negative or non-finite currency, income, probability or multiplier values.
- Probability tables total exactly 100% after defined rounding rules.
- No impossible rarity or upgrade level.
- No double-counted speed, SP, Run Multiplier or paid Speed benefit.
- No multiplication of weather Luck with the paid Luck product where the guide specifies the larger single source.
- No mutation bonus added when the approved rule requires multiplication.
- No income beyond the x40 approved ceiling where that ceiling applies.
- No balance above 9 quadrillion.
- No offline duration beyond the approved cap and extensions.
- No duplicate reward or receipt logic assumed safe merely because the arithmetic works.

### 7.4 What simulation can and cannot prove

A spreadsheet or isolated calculation can verify arithmetic, progression curves and edge cases. It cannot prove player behavior, six-player server performance, actual DataStore persistence, MarketplaceService delivery, map travel times or mobile frame rate.

Use existing measured evidence where available. Clearly label every other result MODEL OUTPUT, not PLAYTEST DATA.

## 8. Physical assets are not prerequisites for this work

Economy mathematics can be prepared without the finished map, tree models, axe models, shop buildings, pets, animations, VFX, hauling station or seed machine.

The work can use abstract inputs such as biome tier, tree rarity, tree size, upgrade level, income rate, haul interval and elapsed time.

Some final values may still depend on later measurements:

- Actual travel distance and player travel time on the repaired map.
- Real movement/carrying behavior and mobile control feel.
- Actual player time spent chopping and securing stumps.
- Observed tree/rarity distribution and player purchase behavior.
- Performance and usability of the six-player experience.

Where an input requires those measurements, define the formula and measurement method now, but leave the coefficient or tuning value provisional until the correct evidence exists.

The owner and appointed modelers remain responsible for visual asset creation and placement under D38. Economy Engineering does not change that responsibility.

## 9. Deliverables

The Economy Engineering Foundation is complete when the repository contains:

- A source-linked formula catalogue for every workstream in §3.
- Final calculations for every value that can be derived from approved inputs.
- Clearly labelled tables for approved, derived, proposed and open values.
- A dependency and conflict register with owner decisions separated from technical work.
- Worked examples and boundary tests for every important formula.
- A progression/economy simulation with named scenarios and disclosed assumptions.
- A sensitivity report identifying pacing risks, inflation, dominant multipliers and weak/overpriced upgrades.
- A proposed future Config data map showing where each approved value would belong, **without editing Roblox Config**.
- An implementation handoff specification for later server-authoritative Luau work.
- An independent ChatGPT review record and resolved/remaining findings.

## 10. Acceptance gate — before implementation

Do not start economy gameplay implementation until all of the following are true:

- Every economy system has a formula or a clearly documented reason it cannot yet be finalized.
- All derived values trace back to an approved design input.
- Open owner decisions are listed without invented answers.
- All important formula boundaries and interactions have been tested in isolated calculations.
- Progression simulations are repeatable and their assumptions are visible.
- The active Master Guide and Economy note remain consistent.
- ChatGPT has completed an independent review of the math and documentation.
- The owner has reviewed the completed work and separately authorized the next implementation task.

**Passing this gate means the economy is specified and reviewed. It does not mean the game has implemented or tested those systems.**

## 11. Status log

| Date | Status | Evidence |
|---|---|---|
| 2026-12-25 | WORK ORDER ESTABLISHED | Owner set Economy Engineering ahead of remaining gameplay implementation. Documentation-only PR; no game code or assets authorized. |
| 2026-12-25 | BACKEND REVIEW CLOSEOUT | Done: Studio 277 / 0 / 12 and an independent Claude review. See Backend Correction Record. |
| 2026-12-25 | OWNER DELEGATION | Owner gave Claude authority to make the economy formulas, calculations and values, including weather strikes. This replaces the rule above that open values wait for the owner. The no-implementation boundary stays. |
| 2026-12-26 | FORMULA INVENTORY, CALCULATIONS AND SIMULATIONS | [[Economy Values]], `economy_model.py`, [[Economy Simulation Results]], [[Economy Implementation Handoff]]. Egg and pet content not invented. |
| 2026-12-26 | INDEPENDENT REVIEW — CLAUDE | A second Claude agent reviewed the maths; findings fixed above. ChatGPT review was subsequently completed separately. |
| 2026-12-26 | INDEPENDENT REVIEW — CHATGPT | Complete; see [[ChatGPT Independent Economy Review 2026-12-26]]. Material model defects, missing boundary/sensitivity coverage and unresolved owner decisions remain; the economy foundation is NOT ACCEPTED and needs correction/re-run. |
| 2026-12-26 | NON-COMBAT CORRECTION PASS — PARTIAL | Candidate helper corrections on `fix/economy-model-review-findings-2026-12-26`; direct CI verification: `py_compile` PASS, `--no-sim` integrity checks 47 PASS / 0 FAIL, repository unit tests 37 PASS / 0 FAIL (GitHub Actions run #51896512354, Python 3.12.16). Full progression report/simulation and E-01/E-02/E-05/E-09 remain OPEN. See [[Noncombat Economy Helper Correction and Verification 2026-12-26]]. |
| 2026-12-26 | PROGRESSION BASELINE / SENSITIVITY CORRECTION — VERIFIED CANDIDATE | Separate ungated income rule from farm strategy; apply candidate rarity HP before chop-time calculation; keep D46 Index rewards excluded; add required scenario/sensitivity coverage. GitHub Actions run #51897548195: `py_compile` PASS, 52 integrity checks PASS, 49 unit tests PASS, full 200-seed candidate report PASS. E-05 reward inputs and D43/D45/D47–D52 design boundaries remain OPEN. See [[Progression Baseline and Sensitivity Correction 2026-12-26]]. Economy foundation remains NOT ACCEPTED. |
| 2026-12-26 | PROGRESSION REPORT FORMATTING FOLLOW-UP | Added a regression test so any milestone not reached within 60 simulated days prints `>60` instead of the internal `999` sentinel. Latest PR-head run #51898537664 completed successfully: compilation PASS, 52 integrity checks PASS, 50 unit tests PASS, and the 200-seed report replay PASS. Unreached milestones now display `>60` rather than the internal `999` sentinel. Earlier full report runs #51897548195 and #51898188060 completed successfully. See [[Progression Baseline and Sensitivity Correction 2026-12-26]]. |
| Pending | OWNER ACCEPTANCE | No economy implementation is authorized yet. |

| 2026-12-26 | OWNER DELEGATED DECISION CLOSEOUT | Owner explicitly approved D43 10% ordinary-tree contribution threshold and delegated the remaining economy review recommendations. Master Guide v1.4 and Decisions now record D43/D45-D52 and D56-D58. No Roblox code, Config, product, player data or live economy changed. |
| Pending | MODEL SYNC AND FINAL ACCEPTANCE | Economy model and tests must be updated to finalized D43-D58, including Index rewards, rarity/size values, totem assumptions, Colossal rewards and D56/D57 rules. Foundation remains NOT ACCEPTED until full checks, simulations and independent review pass. |
| 2026-12-28 | D70 PLOT EXPANSION PRICE CANDIDATE | The owner requested a progression-priced eight-upgrade schedule. Prices were calculated from Common Small plot income at expected axe stages and documented in Master Guide §5.4 / Field 05. The calculation model and tests now include the D70 schedule and expansion timing simulation; Rustudio Config data-only parity passed. Python CI and full model results remain UNVERIFIED. Purchase handling remains explicitly outside this work order. |
## 12. Source hierarchy

1. Latest explicit owner instructions and approvals.
2. Nugget Concept Master Guide v1.4.
3. Approved Decisions and Conflicts and Superseded.
4. Current Economy and system reference notes, where consistent with the Master Guide.
5. Current code/backend contracts for data compatibility only.
6. Historical models, screenshots, prior tables and examples only where explicitly retained as current authority.

When two sources conflict, record the conflict. Do not silently pick the more convenient number.



| 2026-12-26 | PR #88 MERGED / FINAL WORKFLOW REVALIDATION | Owner confirmed merge. Verified PR #88 merged into `main` at `900f827631aca81148f53edce6f70fdd3729dc5e`. Corrected push-filter workflow run [#51900396261](https://github.com/arima-ki/Chop-A-Tree/actions/runs/51900396261) completed successfully on the exact PR #88 head: Python compile PASS, 52/52 model integrity checks PASS, 50/50 repository unit tests PASS, and 200-seed candidate progression report PASS. These are repository/model checks, not Studio or LIVE gameplay evidence. Economy Engineering remains NOT ACCEPTED pending owner decision/source gaps; see [[Economy Owner Decision Review 2026-12-26]]. |


### 2026-12-27 — Work-order priority superseded temporarily

| Date | Status | Evidence |
|---|---|---|
| 2026-12-27 | OWNER-AUTHORIZED GAMEPLAY SERVICE EXCEPTION | The owner separately authorized a bounded implementation sequence in the isolated test place: PlotService; TreeService + ChopService; CarryService + BatService; PlantingService + IncomeService. Saved PlaceVersion 75; 16/16 compile and 76/76 Edit-harness assertions PASS. See [[04 Reports/Phase 1 Gameplay Services Implementation Evidence 2026-12-27]]. This did not satisfy the Economy Engineering acceptance gate and did not authorize monetization or production changes. |
| 2026-12-27 | SPECIFICATION SYNCHRONIZATION NOW FIRST | The owner directed reconciliation of the Master Guide, Decisions, Field Directory, Economy documentation and active work orders before further service implementation. This work order is paused pending that synchronization and a new owner-set priority. The economic model remains NOT ACCEPTED for implementation. |
