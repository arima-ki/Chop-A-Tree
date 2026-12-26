---
title: Economy Engineering Foundation
tags:
  - development
  - economy
  - formulas
  - simulation
created: 2026-12-25
updated: 2026-12-26
status: non-combat and progression model corrections directly verified; economy acceptance and gameplay implementation remain pending
authority: Nugget Concept Master Guide v1.4; owner work-order override 2026-12-25
---

# Economy Engineering Foundation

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
- Claude owns the technical derivation of formulas, conversion mathematics, numerical consistency checks and simulations within the owner's approved design.
- ChatGPT independently reviews the mathematics, assumptions, source traceability, edge cases and documentation.
- The owner retains authority over game rules, new mechanics, monetization decisions and any change to an approved design.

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
- Do not turn OPEN, PROPOSED, example or historical values into final values by assumption.
- Do not silently resolve a game-design choice. Record it as an owner decision required.

A later implementation requires a separate, explicit work order. A formula being complete is not permission to implement it.

## 3. Economy systems to engineer

Work through these connected areas. Identify each input, formula, output, limits, dependencies and unresolved design questions.

| Workstream | Mathematical work required | Important dependencies |
|---|---|---|
| Tree income | Base income by biome, rarity and size; mutation stacking; totem effects; income cap; per-tree and total-plot income | Six-rarity numerical table, mutation-by-rarity matrix, size odds and income ceiling application |
| Tree growth | Growth progress over time; bottom-to-top layered growth; synchronization across chunks; maturity and income-start rules | Approved growth behavior and any missing duration/threshold values |
| Tree health and chopping | HP by biome, axe damage, swing cadence, expected swings and modeled chop duration | Approved HP/damage formulas; S3 participation rules remain partly OPEN |
| Axe progression | Six axe prices/damage, affordability, purchase/equip/ownership rules and acquisition pacing | Approved axe table; owned/equipped profile contract |
| Stump and seed loop | Stump-to-seed conversion, inventory counts, tier/rarity continuity and any approved reward/value calculation | Seed-machine behavior; do not invent a coin sale or a stump-to-income conversion |
| Integrated speed and hauling | Six upgrade costs, movement curve, haul output per fixed interval, permanent progression gain and carrying slow-down | Final six-level price/output table and D51 interaction rules |
| Plot expansion | Capacity by expansion, cumulative cost, affordability and progression pacing | Approved start capacity, ten expansion steps and price formula |
| Offline income | Total eligible passive income, elapsed away time, cap, totem extension and balance clipping | Master Guide's 8-hour base cap and approved totem extensions; keep separate from coin-pack income-hour proposals |
| Totems | Income modifiers, offline extensions, price/cooldown progression and cost impact | Hidden-biome model is approved; exact prices, higher cooldowns and ownership rules remain OPEN |
| Mutations and weather | Rarity-specific mutation income factors, combined mutation behavior, weather/luck separation and truthful displayed odds | Complete owner-approved rarity-by-mutation matrix and actual probability tables |
| Eggs and pets | Egg cost/acquisition model, hatch probability, rarity, pet benefit and progression impact | Egg contents, currency, prices, odds, acquisition and pet-benefit tables remain OPEN |
| Coin products | Grant formula, server-side income snapshot, pack scaling, cap interaction and receipt idempotency requirements | Nine-hour basis and example payout arithmetic conflict; all grants remain unapproved until resolved |
| Paid Speed and Luck | Duration handling, stacking/replacement rules, interaction with permanent six-level speed, probability scope and policy constraints | Existing approved product terms; paid Speed interaction with D51 remains OPEN |
| Colossal and goal rewards | Shared reward pool, contribution bonus, qualification and expected economy impact | Reward amounts, bonus curve, eligibility and S3 contribution threshold remain OPEN |
| Leaderboards and long-term sinks | Metric definitions, update cadence and effect on progression/inflation | Metric formulas/storage rules and late-game sink policy need further definition |

## 4. Approved mathematical anchors

These are known inputs from Master Guide v1.4. They are starting points for derivation and verification, not permission to implement them.

| Area | Existing approved rule |
|---|---|
| Biome base income | Common Small Tier 1 tree starts at 1 coin/second; each biome tier pays 125 times the previous tier. |
| Base-income function | R(t) = 125^(t - 1), where t is biome tier 1–6. |
| Tree HP | 50 × 3^(t - 1). |
| Axe damage | 10 × 3^(axeTier - 1). |
| Swing cadence | 0.6 seconds, subject to the existing approved server validation rules. |
| Tree income structure | Base biome rate × rarity factor × size factor × each applicable mutation factor × approved totem income modifier. |
| Mutation stacking | Multiplicative, not additive. Apply the approved x40 income ceiling as specified by the active design; do not invent a different cap scope. |
| Size factors | Small x1; Medium x1.5; Large x2.5; Gigantic x5. Existing base size chances are legacy pending re-balance, not final six-rarity odds. |
| Axe catalog | Basic 10 damage/free; Stone 30/2,000; Arcane 90/970,000; Obsidian 270/7.3 billion; Supreme 810/9.7 trillion; Amber 2,430/2.3 quadrillion. |
| Plot expansion | Starts with room for 4 trees; ten expansions add 2 spaces each, up to 24. Expansion n costs 3,000,000 × 1.9^n for n = 0–9. |
| Permanent speed/hauling | One integrated permanent progression, maximum 6 upgrade levels; one completed haul is exactly 1.0 second. |
| Offline credit | Total approved tree income × min(time away, 8 hours + approved totem extension), subject to server-side balance cap and safe arithmetic. |
| Coin balance | Maximum 9 quadrillion; accrual/offline credit is clipped safely at the cap. |
| Colossal event HP | Target time 75 seconds × eligible combined damage per second × engagement factor 0.6, unless changed by a measured, owner-approved value. |

### 4.1 Approved does not mean complete

Some rules have a formula but still lack one or more required input tables. Do not call a workstream complete merely because its high-level equation is written down.

Examples:

- Tree income has a formula, but rarity multipliers and the full rarity-by-mutation matrix are not populated.
- The speed progression has a fixed interval and six-level maximum, but the final six price/output/movement rows are absent from the active repository.
- Size factors are recorded, but the current size probabilities are explicitly legacy and need re-balance against the six-rarity system.
- Colossal event HP has a formula, but reward distribution values and contribution rules remain open.

## 5. Open decisions and conflicts that must stay visible

| Topic | Current repository position | Required handling |
|---|---|---|
| Rarity probabilities and multipliers | Six tiers are approved; exact probabilities, HP and income/pet benefit multipliers are OPEN | Derive only where approved data exists. Ask the owner for missing game-design inputs. |
| Mutation matrix | Multiplicative stacking and rarity-dependent values are approved; complete matrix is missing | Do not reuse a single old multiplier as universal across all rarities. |
| Six-level hauling table | Six levels and fixed 1-second interval are approved; exact six-row prices/output/movement curve absent | Reconcile old station/Run Multiplier data without copying superseded tables. |
| Coin packs | Five price points and a proposed 9-hour income basis are recorded; examples conflict arithmetically | Keep the formula PROPOSED. Quantify the discrepancy and present a clear owner decision. No purchase grant implementation. |
| Offline duration | Master Guide v1.4 uses an 8-hour base cap plus approved totem extensions | Do not silently replace this with the separate 9-hour coin-pack proposal. Record the distinction and flag any later owner override. |
| Paid Speed | Existing product prices/durations remain recorded; interaction with the integrated permanent progression is OPEN | Model candidate interactions, explain trade-offs, but do not choose a new product/game rule without owner approval. |
| Totems | Effects/direction partly approved; exact prices, higher cooldowns and ownership rules OPEN | Calculate consequences after valid inputs exist; do not revive old Equipment Shop prices. |
| Eggs and pets | Shop placement/names approved; contents/acquisition/economy OPEN | Do not assume egg currency, paid-random access, hatch odds or pet benefits. |
| Colossal rewards and S3 | HP model exists; rewards and contributor rules remain OPEN | Do not resurrect superseded reward thresholds or formulas without approval. |
| Leaderboards | Four board categories are approved; exact metric definitions and update rules remain OPEN | Define technical measurement options and list the needed design choices. |

If a missing input is a technical calculation implied by the approved design, Claude should derive it and document the reasoning. If a missing input changes what the game offers, how a player earns/spends, or what a product does, it is an owner design decision.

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

## 12. Source hierarchy

1. Latest explicit owner instructions and approvals.
2. Nugget Concept Master Guide v1.4.
3. Approved Decisions and Conflicts and Superseded.
4. Current Economy and system reference notes, where consistent with the Master Guide.
5. Current code/backend contracts for data compatibility only.
6. Historical models, screenshots, prior tables and examples only where explicitly retained as current authority.

When two sources conflict, record the conflict. Do not silently pick the more convenient number.



| 2026-12-26 | PR #88 MERGED / FINAL WORKFLOW REVALIDATION | Owner confirmed merge. Verified PR #88 merged into `main` at `900f827631aca81148f53edce6f70fdd3729dc5e`. Corrected push-filter workflow run [#51900396261](https://github.com/arima-ki/Chop-A-Tree/actions/runs/51900396261) completed successfully on the exact PR #88 head: Python compile PASS, 52/52 model integrity checks PASS, 50/50 repository unit tests PASS, and 200-seed candidate progression report PASS. These are repository/model checks, not Studio or LIVE gameplay evidence. Economy Engineering remains NOT ACCEPTED pending owner decision/source gaps; see [[Economy Owner Decision Review 2026-12-26]]. |
