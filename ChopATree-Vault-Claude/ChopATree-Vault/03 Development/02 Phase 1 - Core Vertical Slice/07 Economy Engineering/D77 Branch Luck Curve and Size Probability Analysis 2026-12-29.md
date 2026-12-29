> [!important] D79 terminology amendment — 2026-12-29
> The plantable item in this analysis is now Branch, and its time-based modifier is Branch Luck. All equations, checkpoints, odds, expected values and caps below remain numerically unchanged; only the item and modifier names were updated. This is theoretical design output, not playtest data or implemented code.

---
title: D77 Branch Luck Curve and Size Probability Analysis
tags: [development, economy, balancing, rng, branch-luck, D77]
created: 2026-12-29
updated: 2026-12-29
status: owner-approved design calculation; implementation unverified
authority: Owner D77; Master Guide v1.4; Field 05; relevant AI Agent Knowledge and Skills
---

# D77 — Branch Luck Curve and Size Probability Analysis

> **Decision status:** The formula and values in this report are approved under owner Decision D77 (2026-12-29). This is a design/economy calculation report, not implementation or playtest evidence.

## 1. Objective and design constraints

D77 replaces the former planting-time size roll with a Pre-planted Branch waiting stage. The branch's Branch Luck rises while it remains Pre-planted. Connected online time must be more valuable than disconnected time, but offline progress must still be useful. The curve must:

- Begin at ×1.10.
- Reach ×1.40 after 20 connected online minutes.
- Reach ×1.90 after 60 connected online minutes.
- Reach ×4.20 after 540 connected online minutes (9 hours).
- Give approximately ×2.30 after 8 hours offline.
- Never decay, reset or expire while still Pre-planted.
- Accumulate across sessions and stop permanently when the branch is watered.
- Use one server-side formula for the size roll and all displayed size odds.

## 2. Approved time-credit model

Definitions:

- `A` = cumulative connected online minutes while the specimen is Pre-planted and the player's profile is loaded in a live game server. Online idle time counts. No movement/input detector is required.
- `O` = cumulative disconnected/offline minutes during the same Pre-planted stage.
- Offline credit is 30% of online credit and is capped at 480 cumulative disconnected minutes (8 hours) per specimen.
- Active-equivalent minutes `T` are capped at 540 minutes (9 hours).

Formula:

```text
T = min(540, A + 0.30 × min(O, 480))
```

The 8-hour offline allowance is cumulative per branch and cannot refresh on rejoin. For example, leaving for 24 hours still grants only 480 offline minutes for that specimen. Reconnecting resumes full-rate online accumulation. Keeping the game open while online counts even if the player is idle; this avoids rewarding repetitive input spam or relying on client activity reports.

## 3. Approved Branch Luck curve

The curve is piecewise linear with a lower slope at each successive phase. Each segment meets the next exactly, so Branch Luck does not jump at its 20-minute or 60-minute boundaries.

```text
0 ≤ T ≤ 20:
    L_branch = 1.10 + 0.015 × T

20 < T ≤ 60:
    L_branch = 1.40 + 0.0125 × (T − 20)

60 < T ≤ 540:
    L_branch = 1.90 + (2.30 / 480) × (T − 60)

L_branch = min(4.20, L_branch)
```

Segment slopes:

| Segment | Increase per active-equivalent minute |
|---|---:|
| First 20 minutes | +0.0150× |
| 20–60 minutes | +0.0125× |
| 60–540 minutes | +0.0047916667× |

## 4. Checkpoint calculations

| Scenario | Online A | Offline O | Effective T | Branch Luck |
|---|---:|---:|---:|---:|
| Just placed | 0 min | 0 min | 0 min | ×1.10 |
| 20 minutes online | 20 min | 0 min | 20 min | ×1.40 |
| 1 hour online | 60 min | 0 min | 60 min | ×1.90 |
| 2 hours online | 120 min | 0 min | 120 min | ×2.19 (exact ×2.1875) |
| 4 hours online | 240 min | 0 min | 240 min | ×2.76 (exact ×2.7625) |
| 8 hours offline | 0 min | 480 min | 144 min | ×2.30 (exact ×2.3025) |
| 1 hour online + 8 hours offline | 60 min | 480 min | 204 min | ×2.59 |
| 9 hours online | 540 min | 0 min | 540 min | ×4.20 |
| 24 hours offline | 0 min | 1,440 min (480 credited) | 144 min | ×2.30 (exact ×2.3025) |

The client display rounds to two decimal places. Server calculations use full precision. Never save a repeatedly rounded multiplier as the source of truth; save the accounting inputs/timestamps and derive the current multiplier server-side.

## 5. Size roll probability model

Current approved size probabilities and size multipliers:

| Size | Base weight | Size multiplier |
|---|---:|---:|
| Small | 80 | ×1.00 |
| Medium | 15 | ×1.50 |
| Large | 4.5 | ×2.50 |
| Gigantic | 0.5 | ×5.00 |

For effective luck `L`, multiply only the non-Small weights and normalize:

```text
Weights = [80, 15 × L, 4.5 × L, 0.5 × L]
Total = 80 + 20 × L
P(size) = that size's weight / Total
```

Expected size multiplier:

```text
E[size] = (80 × 1.00 + 15L × 1.50 + 4.5L × 2.50 + 0.5L × 5.00) / (80 + 20L)
        = (80 + 36.25L) / (80 + 20L)
```

Chance of Large or Gigantic:

```text
P(Large or Gigantic) = (4.5L + 0.5L) / (80 + 20L)
                     = 5L / (80 + 20L)
```

## 6. Calculated probability checkpoints

Percentages below are rounded to two decimals. The server uses unrounded values; if displayed percentages are required to total exactly 100.00%, set Small to the remainder after rounding the other three categories.

| Effective luck source | Small | Medium | Large | Gigantic | Large or Gigantic | Expected size multiplier |
|---|---:|---:|---:|---:|---:|---:|
| Branch placement ×1.10 | 78.43% | 16.18% | 4.85% | 0.54% | 5.39% | ×1.1752 |
| 20 min online ×1.40 | 74.08% | 19.44% | 5.83% | 0.65% | 6.48% | ×1.2106 |
| 1 h online ×1.90 | 67.79% | 24.15% | 7.25% | 0.81% | 8.05% | ×1.2617 |
| 8 h offline ×2.3025 | 63.47% | 27.40% | 8.22% | 0.91% | 9.13% | ×1.2968 |
| 9 h online cap ×4.20 | 48.79% | 38.41% | 11.52% | 1.28% | 12.80% | ×1.4162 |
| Bloodmoon source ×7.00 (when eligible) | 36.36% | 47.73% | 14.32% | 1.59% | 15.91% | ×1.5170 |

Expected-value interpretation: from Branch Luck ×1.10 to ×4.20, the expected size multiplier rises by approximately **20.5%**. Eight offline hours alone raise expected size by approximately **10.4%** relative to the initial Branch Luck. These are averages across many rolls, not guarantees for an individual specimen.

## 7. Luck-source interaction

At the accepted WaterBranch request, use the highest eligible size-luck source only:

```text
L_final = max(1.00, L_branch, L_weather, L_paid, L_pet)
```

Sources do not multiply. Existing pet examples remain ×1.25, ×1.40, ×1.75, ×2.00 and ×3.14. Paid Luck ×2 applies only if active when the server accepts the WaterBranch request. Bloodmoon ×7 remains the strongest known event source when valid for that branch.

Consequences:

- A pet source of ×3.14 overrides Branch Luck while Branch Luck is below ×3.14; once Branch Luck becomes higher, Branch Luck is used.
- A paid Luck ×2 boost helps only while no other valid source is greater than ×2.
- Weather and paid luck never multiply together.
- Size Luck changes size probabilities, not the selected size multiplier directly. A Gigantic result remains ×5, not ×5 multiplied by the Luck value.

## 8. Watering Pot state transition

```text
PrePlanted
   |  player equips the one reusable Watering Pot and taps/clicks an owned branch
   v
Watering
   |  atomically close mutation window; capture highest source; roll and persist size once
   |  initial 2.0-second water-pour presentation target
   v
Growing
   |  play size-reveal/growth animation; begin passive income
```

Tool rules: exactly one permanent reusable Watering Pot per player, granted/ensured immediately on join. It is not purchasable, upgradeable, consumable, refillable or charge-limited. It has no water capacity and no gameplay cooldown. It can water any number of the player's Pre-planted Branches, one at a time. It cannot be duplicated or traded. The 2.0-second pour is a presentation target, not a gameplay cooldown.

Mutation rules: distinct mutation types may be added only during Pre-planted Branch. Accepting WaterBranch immediately closes the mutation window, before the presentation delay, preventing a weather/pet mutation race. Growing trees cannot receive additional mutations.

Offline event rules: Branch Luck receives reduced offline credit. Missed weather and pet mutation checks are not replayed after a player rejoins. Already acquired mutations remain on the specimen.

## 9. Colossal expected-income recalculation

All six Colossal variants use the same Pre-planted Branch, Branch Luck, mutation window, Watering Pot and size roll. D77 supersedes the former fixed Gigantic ×5 size and fixed final Colossal factors. The six base-income multipliers remain ×3.00/×3.25/×3.50/×3.75/×4.00/×4.25, and Celestial remains the event signature factor ×2.50.

Before any additional Colossal mutation-income multipliers (those require a separate C61 review):

```text
ColossalIncome = 125^(homeBiomeTier − 1)
               × ColossalBaseMultiplier
               × RolledSizeMultiplier
               × 2.50 (Celestial)
```

Expected factor relative to the home-biome Common Small base rate:

| Colossal | Base multiplier | ×Celestial | Expected factor at Branch Luck ×1.10 | Expected factor at Branch Luck ×4.20 |
|---|---:|---:|---:|---:|
| The Mother Tree | ×3.00 | ×2.50 | ×8.814 | ×10.621 |
| The Crimson Harvest | ×3.25 | ×2.50 | ×9.549 | ×11.506 |
| The Living Oasis | ×3.50 | ×2.50 | ×10.283 | ×12.391 |
| The Crystal Heart | ×3.75 | ×2.50 | ×11.018 | ×13.276 |
| The Nightwing Bloom | ×4.00 | ×2.50 | ×11.752 | ×14.162 |
| Tree of Life | ×4.25 | ×2.50 | ×12.487 | ×15.047 |

Compared with the former locked-Gigantic assumption, expected Colossal payout before extra mutations is approximately **76.5% lower at initial Branch Luck ×1.10** and **71.7% lower at the Branch Luck cap ×4.20**. Do not raise Colossal base multipliers or invent Colossal mutation factors to restore the old payout without a separate simulation and approval. Colossal remains outside the ordinary-tree ×40 cap.

## 10. Research basis and limitations

Targeted AI Agent Knowledge and Skills consulted: RNG and Collection Playbook; Rarity Ladders and Drop Pacing Math; Progression and Pacing Design; Core Loops and Session Design; Retention and Return Hooks; Ethical Design and Player Trust; Balancing with Spreadsheets and Data; Roblox System Builder; DataStore Safety; Secure Remotes. Only the relevant materials were consulted; this is not a claim that the full knowledge repository was read.

External comparison: the official [Grow a Garden Roblox listing](https://www.roblox.com/games/126884695634066/Grow-a-Garden) explicitly describes its garden as growing while the player is offline. A recent [Gamezebo guide on Grow a Garden pets and offline behavior](https://www.gamezebo.com/walkthroughs/do-pets-work-offline-in-grow-a-garden/) reports that its pet abilities do not activate while the game is closed but can work while the player remains online, even AFK. These references support separating offline growth/progression from live-server pet effects; they do **not** provide or justify Steal a Stump's numeric curve. D77's curve is custom-built from the owner's checkpoints and offline constraint.

Limitations: this report is arithmetic/design validation only. It is not a Monte Carlo progression simulation, player telemetry, mobile playtest or Colossal balance approval. The exact connected-time persistence and Watering recovery need isolated implementation tests before launch. C61 remains open for Colossal mutation-income mappings and final payout simulation.

## 11. Verification checklist for implementation

- Profile loads and locks before online Branch Luck accrues.
- Online idle time accrues at the stated online rate; clients cannot submit time.
- Offline credit is capped once per branch at 480 minutes and cannot refresh through reconnecting.
- T and Branch Luck are continuous at T=20 and T=60; values cap at 540 and ×4.20.
- WaterBranch is owner/plot/range/state validated server-side.
- Mutation window closes atomically when WaterBranch is accepted.
- Size result is rolled once and persisted before the 2-second presentation.
- Repeated/concurrent WaterBranch calls cannot reroll or reopen mutations.
- A server restart during Watering resumes from the stored result.
- Income begins only on Growing.
- Weather/pet mutation effects cannot modify Growing specimens and missed offline checks are not replayed.
- Displayed odds and the actual server roll use the same probability function.
- All tests use isolated test data; no production profiles or live DataStore keys.

**Current implementation status:** documentation only. No Luau code, Config, physical DataStore schema, player data, assets, animations, VFX, live settings or published place were changed by this report. No MOCK/STUDIO/INTEGRATION/LIVE test was run.
