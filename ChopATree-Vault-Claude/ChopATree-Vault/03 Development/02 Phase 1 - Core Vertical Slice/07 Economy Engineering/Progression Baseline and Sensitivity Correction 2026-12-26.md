---
title: Progression Baseline and Sensitivity Correction 2026-12-26
tags: [economy, progression, simulation, verification, qa]
created: 2026-12-26
status: direct model and test verification passed; economy acceptance and gameplay implementation remain on hold
authority: Nugget Concept Master Guide v1.4; Economy Engineering Foundation work order
---

# Progression Baseline and Sensitivity Correction — 2026-12-26

> [!warning] 2026-12-27 design supersession — D60-D62
> This dated report is a historical model record, not a current per-biome spawn probability specification. D60 now fixes Legendary stump lifetime at 30 seconds at every biome tier. D61 places the single contestable Colossal specimen 1–2 meters in front of the highest-damage eligible connected contributor; it is not automatically awarded to their inventory. D62 starts an independent biome spawn-slot vacancy timer immediately when a tree is chopped and then rolls that biome's own seven-outcome pool (six ordinary rarities plus Colossal Event), regardless of the previous stump's carry/delivery/expiry state. The six delays and seven probabilities per biome remain OPEN; 15 seconds was an example only. Any prior global D58 probabilities or spawn-wait results below are historical and must not be used as current biome spawn balance evidence.

## Verdict

**PARTIAL — E-01 and E-02 have been corrected at the model-structure level; E-05 is explicitly excluded until its missing design inputs are supplied; E-09's required mathematical scenarios and sensitivity examples have been added. The corrected model branch passed Python compilation, 52 model integrity checks, and a deterministic 200-seed candidate progression report. The latest formatting follow-up completed successfully: compilation PASS, 52 integrity checks, 50 repository unit tests, and the unchanged 200-seed model report PASS. The Economy Engineering Foundation remains NOT ACCEPTED.**

This is a calculation/model correction only. It does not authorize changes to Roblox Config, Luau gameplay, purchases, products, live economy, DataStores, or production.

## Authority and design boundaries

This pass uses the active Master Guide v1.4 and its approved decisions:

- **§5.3:** base income, tree HP, axe damage, swing timing, income stacking, offline-credit formula and numeric safety.
- **§5.6 / D39:** six ordinary rarities are approved in order, but exact rarity probabilities, HP multipliers and income multipliers remain OPEN.
- **§5.8 / D50:** all six axes are coin-purchased; there is no mandatory previous-axe purchase or sequential unlock gate.
- **§5.10–5.11:** Average pacing references are Obsidian near day 3, Supreme near day 10 and Amber near day 24. The historical guide simulation is model output, not playtest data.
- **D43:** final chopping/contributor rules remain OPEN; no universal chop gate is invented here.
- **D46 / §4 S16:** Index milestones at 25%, 50%, 75% and 100% are approved, but reward contents, amounts and denominator are OPEN.
- **D45, D48, D49, D51 and D52:** totem ownership/coverage, Colossal numeric rewards, complete rarity-specific mutation data, integrated speed/carry details, and coin-pack grants remain partly OPEN.

Numerical rarity, mutation, size and speed values in the model are candidates where the guide does not provide a complete final table. They are not promoted to approved production values by this report.

## E-01 — Baseline separated from income-gate proposals

The previous simulator used the same `rule` switch to decide both which biome the modeled player farms and whether income is capped by axe tier. That made the purported reference row silently include the proposed axe-tier income gate.

The corrected model separates two independent inputs:

- `rule` controls whether tree income is ungated or uses the proposed axe-tier income cap.
- `farm_policy` controls the modeled player's biome choice.

The default reference uses `rule="ungated"` and `farm_policy="axe_tier"`. Farming at the biome matching the current axe is an explicit **player-strategy assumption [ASM]**, not a chopping restriction, unlock condition or income gate. The model also has separate candidate strategies for farming one biome ahead and farming the highest biome whose Common Small chop estimate is at most 90 seconds.

The proposed income-gate comparator is explicitly named `axe_income_gate`. It is NOT APPROVED and is not used by the ungated reference.

The model's automatic purchase loop buys the next stronger axe when affordable. This represents one spending strategy [ASM]; it does not remove the approved ability to skip axes and buy any affordable axe.

## E-02 — Candidate rarity HP is applied before chop-time calculation

The simulator now samples the ordinary tree's rarity before calculating that specimen's chop duration. It then applies the matching `RARITY[rarity_index][3]` candidate HP multiplier through `rarity_chop_extra_seconds()`.

The helper calculates additional chop time relative to the Common tree HP for the player's current axe tier. The selected rarity is reused for the delivered specimen; the simulator no longer adds the specimen's income benefit after having calculated its chop time as Common.

**Important limit:** the six rarity HP multipliers remain OPEN in Master Guide v1.4 §5.6. The current values (1.00, 1.25, 1.50, 2.00, 3.00, 4.00) are numerical candidates only. The code correction fixes the missing interaction, not the final balance values.

Candidate chop-time example for a Tier 3 tree and Tier 3 axe:

| Rarity | Candidate HP multiplier | Additional chop time vs Common |
|---|---:|---:|
| Common | x1.00 | 0.00 s |
| Uncommon | x1.25 | 0.75 s |
| Rare | x1.50 | 1.50 s |
| Legendary | x2.00 | 3.00 s |
| Mythical | x3.00 | 6.00 s |
| Secret | x4.00 | 9.00 s |

## E-05 — Index rewards remain excluded, not guessed

The model no longer contains the old `INDEX_REWARD_MIN` coin values. It retains only the approved milestone markers:

`INDEX_MILESTONES = (25, 50, 75, 100)`

No reward is granted in the progression simulation because D46 leaves reward values and the completion denominator OPEN. Once those inputs are approved, the model can add explicit milestone events and once-only behavior. Until then, omission is more accurate than inventing payouts.

## E-09 — Scenario and sensitivity coverage

The model now emits deterministic sensitivity examples for:

- New-player starting income using four Tier 1 Common Small trees.
- Six versus seven Tier 3 trees.
- Twenty-two versus twenty-four Tier 6 trees (near-full plot).
- One additional Windborne mutation on one Tier 6 specimen.
- One top-tier totem applied to one Tier 6 specimen.
- The approved 8-hour offline base versus a 10-hour extended-cap example.
- A high-income balance approaching the 9 quadrillion cap.
- The current candidate six-level hauling output table.
- Candidate rarity HP effects on chop time.
- Separate no-rarity, no-size, no-weather/mutation, no-totem, no-goal and stump-loss progression rows.

The full candidate report discloses that it assumes all available daily/weekly goals are claimed [ASM]. A separate Average-player row disables those rewards. Profile-specific playtime and stump-loss assumptions remain those recorded in the Master Guide; they are model profiles, not measured player behavior.

### Deterministic income sensitivity examples

All specimen multipliers below use the current numerical candidates and the legacy size distribution awaiting six-rarity re-balance.

| Scenario | Model output |
|---|---:|
| New player: 4 Tier 1 Common Small trees | 4 coins/s |
| Candidate expected rarity multiplier | x1.209 |
| Legacy size-distribution multiplier | x1.1625 |
| Combined candidate rarity × size multiplier | x1.4055 |
| Mid-game: 6 expected Tier 3 trees | 132K coins/s |
| Add one Tier 3 tree (6 → 7) | 154K coins/s (+16.7%) |
| Late-game: 22 expected Tier 6 trees | 944B coins/s |
| Near-full plot: 24 expected Tier 6 trees | 1.03T coins/s (+9.1% vs 22) |
| One Windborne mutation on one Tier 6 specimen | 967B coins/s |
| One top-tier totem on one Tier 6 specimen | 987B coins/s |
| Offline return, 8 hours per 1 coin/s | 28.8K coins |
| Offline return, 10 hours per 1 coin/s | 36K coins |
| Starting balance, 1T below cap | 9Qa coins |
| Requested accrual: 1B coins/s for one hour | 3.6T coins |
| Balance after number safety | 9Qa coins (cap) |

The totem example assumes one totem modifies one specimen. Actual totem ownership, physical radius, coverage and copy limits remain OPEN under D45. The 10-hour value is an upper-bound arithmetic illustration using the approved maximum extension, not a universal entitlement for every player.

### Progression results — 200 seeded runs per row

Command: `python economy_model.py --runs 200`

Each result is median day (10th–90th percentile) across 200 deterministic seeds. These are MODEL OUTPUT, not playtest data.

#### Ungated Common Small reference — axe-tier farm strategy [ASM]

| Profile | Stone | Arcane | Obsidian | Supreme | Amber |
|---|---:|---:|---:|---:|---:|
| Slow | 1 (1–1) | 3 (3–3) | 7 (7–7) | 23 (23–25) | 55 (53–55) |
| Average | 1 (1–1) | 1 (1–2) | 3 (3–4) | 11 (10–11) | 25 (24–25) |
| Active | 1 (1–1) | 1 (1–1) | 2 (2–2) | 9 (9–9) | 22 (22–22) |

The Average reference (Obsidian day 3, Supreme day 11, Amber day 25) is close to the guide's approximate targets (day 3, day 10, day 24). This is a better comparison baseline than the previous report, but its axe-tier farm choice is still a disclosed player-strategy assumption because the guide does not prescribe a universal farming decision.

#### Ungated full specimen candidate — rarity, size, weather and all goals claimed [ASM]

| Profile | Stone | Arcane | Obsidian | Supreme | Amber |
|---|---:|---:|---:|---:|---:|
| Slow | 1 (1–1) | 3 (3–3) | 7 (5–7) | 17 (15–19) | 35 (33–37) |
| Average | 1 (1–1) | 1 (1–1) | 2 (2–3) | 6 (6–7) | 13 (12–14) |
| Active | 1 (1–1) | 1 (1–1) | 2 (2–2) | 5 (5–5) | 10 (9–10) |

The full specimen candidate reaches milestones substantially faster than the guide's Average pacing reference. The Average no-goal comparison is Obsidian day 2–3, Supreme day 6–7 and Amber day 13–15, so removing daily/weekly goal rewards changes Amber by about one day in this run. The candidate rarity/size effects are a larger pacing influence than the modeled goal rewards in this comparison.

#### Farm-strategy and income-gate comparisons

| Scenario | Profile | Obsidian | Supreme | Amber |
|---|---|---:|---:|---:|
| Ungated, highest biome under 90 s Common chop [ASM] | Average | 1 (1–1) | 1 (1–1) | 2 (2–2) |
| Ungated, highest biome under 90 s Common chop [ASM] | Slow | 1 (1–1) | 1 (1–1) | 3 (3–3) |
| Ungated, highest biome under 90 s Common chop [ASM] | Active | 1 (1–1) | 1 (1–1) | 1 (1–1) |
| Proposed axe-tier income gate, same higher-biome farm strategy (NOT APPROVED) | Average | 3 (2–3) | 7 (6–7) | 12 (11–13) |
| Proposed axe-tier income gate, same higher-biome farm strategy (NOT APPROVED) | Slow | 7 (5–7) | 17 (15–19) | 29 (25–31) |
| Proposed axe-tier income gate, same higher-biome farm strategy (NOT APPROVED) | Active | 2 (2–2) | 5 (5–5) | 9 (8–9) |

The 90-second farm heuristic is intentionally not the reference: it causes very fast progression even when income is ungated. These rows demonstrate how strongly farm choice and income eligibility interact. The proposed axe-tier income gate remains unapproved and must not be implemented from this model.

Other comparisons from the same run:
- Average with the proposed two-copy/six-tree totem assumptions: Obsidian day 2–3, Supreme day 5–7, Amber day 10–12. D45 leaves real ownership and coverage OPEN, so this is assumption-only.
- Average without rarity multipliers: Obsidian day 3, Supreme day 7–8, Amber day 15–17.
- Average without size rolls: Obsidian day 2–3, Supreme day 7–8, Amber day 15–17.
- Average without weather or mutations: Obsidian day 2–3, Supreme day 6–7, Amber day 13–15.
- Average losing 40% of stumps: Obsidian day 2–3, Supreme day 7–8, Amber day 14–16.
- Average losing no stumps: Obsidian day 2, Supreme day 6, Amber day 12–13.
- Option B axe-price rows remain a historical comparison only and are NOT ACTIVE. No price change is proposed by this report.

## Direct verification evidence

### Original corrected-model run

GitHub Actions run [#51897548195](https://github.com/arima-ki/Chop-A-Tree/actions/runs/51897548195), commit `ca3c8f387357238029a639de06180f7d8234f1da`:
- Python 3.12 compilation: PASS.
- `python economy_model.py --no-sim`: **52 PASS / 0 FAIL**.
- `python -m unittest -v test_economy_noncombat.py`: **49 tests passed / 0 failed**.
- `python economy_model.py --runs 200`: completed successfully and generated the progression report above.

### Stacked PR-head runs

- Run [#51898188060](https://github.com/arima-ki/Chop-A-Tree/actions/runs/51898188060) repeated compilation, 52 integrity checks, 49 tests, and the full 200-seed progression report successfully on the first stacked PR head.
- The reporting-only correction changed the display of unreached milestones from the internal `999` sentinel to `>60` and added the 50th regression test.
- Final exact PR-head run [#51898537664](https://github.com/arima-ki/Chop-A-Tree/actions/runs/51898537664), commit `911fb1a213f9adb7884b88df8f561a66b8da54a8`:
  - Python 3.12 compilation: PASS.
  - `python economy_model.py --no-sim`: **52 PASS / 0 FAIL**.
  - `python -m unittest -v test_economy_noncombat.py`: **50 tests passed / 0 failed**.
  - `python economy_model.py --runs 200`: completed successfully.
  - Confirmed Option B Slow-profile Amber output: `57 (53–>60)`, meaning the 90th percentile did not reach Amber within the 60-day horizon.

The 200-seed output is still MODEL OUTPUT, not playtest evidence. It validates the calculation candidate's deterministic execution, not real player behavior, Studio integration, persistence, or multiplayer gameplay.

## Remaining findings and limits

| Finding / boundary | Status after this pass |
|---|---|
| E-01 — reference vs proposed income gate | Corrected at model level; ungated reference and farm policy are separate. Farm choice remains an assumption. |
| E-02 — rarity HP in chop timing | Corrected at model level using candidate HP multipliers. Actual approved rarity HP values remain OPEN. |
| E-05 — Index reward progression | Explicitly excluded pending D46 reward amounts and denominator; no invented values remain. |
| E-09 — work-order scenario coverage | Required arithmetic and progression sensitivities added. Player behavior, real specimen distributions and measured playtime remain unverified. |
| D43 — chopping/contributor rules | OPEN; no universal chop gate added. |
| D45 — totem ownership, copy limit, radius and coverage | OPEN; totem report rows remain assumptions. |
| D47 — leaderboard metrics | OPEN. |
| D48 — Colossal numeric eligibility/rewards | OPEN and excluded from progression income. |
| D49 — complete duplicate mutation semantics and rarity matrix | OPEN where the guide has not supplied the complete final table. |
| D51 — exact six-level movement/carry integration and paid Speed behavior | OPEN; candidate haul-output arithmetic does not approve movement or product behavior. |
| D52 — coin-pack schedule, floor, overflow/remainder and eligibility | OPEN; packs remain excluded from progression. |

The full progression report is still candidate-only. No production prices, reward rules or purchase grants are changed. Do not use these rows alone to alter the approved axe prices. Further changes require resolved inputs and owner acceptance.

## Implementation and production boundary

This pass changed only the economy calculation candidate, repository tests, CI workflow and documentation on a draft branch. It did not modify:
- Roblox Luau scripts or Config.
- Rustudio place, saved place version or published version.
- DataStores, player profiles or production data.
- Product IDs, shop UI, purchase grants or Robux settings.
- Assets, models, animations, VFX or maps.

**Current status: PROGRESSION MODEL CORRECTIONS VERIFIED / ECONOMY FOUNDATION NOT ACCEPTED / GAMEPLAY IMPLEMENTATION HOLD REMAINS.**
