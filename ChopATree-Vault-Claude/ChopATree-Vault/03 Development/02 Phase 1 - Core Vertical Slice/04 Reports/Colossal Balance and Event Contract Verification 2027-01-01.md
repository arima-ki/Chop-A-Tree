---
title: Colossal Balance and Event Contract Verification — 2027-01-01
created: 2027-01-01
status: D84/D85/D86/D87/D93 DESIGN MATH CHECKED; AUTOMATED TESTS ADDED; RUNTIME UNVERIFIED
authority: Master Guide v1.5; Decisions D64, D84-D87, D93-D94; owner confirmation 2027-01-01
---

# Colossal Balance and Event Contract Verification — 2027-01-01

## 1. Scope and result

This review reconciles C43, C47, C48 and C61 against the approved D84-D87 and D93 rules. It independently checks the 30-minute event lifecycle, the D86 600× HP formula, the rejected 800× candidate, the D84 Colossal mutation product and ×80 ceiling, and D93 weather size odds.

**Result:** keep the owner-approved 600× HP value, 30-minute event window, D84 mutation product and ×80 complete-modifier ceiling. No approved formula change was necessary. The review found stale documentation and a wrong Stormbark payout example; both are corrected.

This is deterministic mathematical review. It is not a live-player balance simulation, telemetry study, Roblox runtime test or acceptance of event feel.

## 2. C47 — 30-minute expiry and unfinished-event cleanup

**Owner-approved implementation contract**

- The global UTC-hour event uses a fixed `HH:00` to `HH:30` window. The UTC hour key remains the global event ID and selects the same variant on every server.
- Each server hosts its own local battle. Health, damage and local completion progress are not shared between servers.
- At `HH:30`, each unfinished local battle closes. It grants no specimen, coins or reward. Progress is discarded and is not replayed.
- Damage and reward requests after closure are rejected. A completion/reward result counts only when its server-authoritative completion transition was committed before the cutoff.
- A player joining during the active window may start a fresh local instance at zero progress. It uses the same global event ID and variant, and the same `HH:30` deadline. No instance starts after cutoff.
- Empty servers keep no battle instance. Server shutdown closes its local battle silently; no battle progress is persisted.
- Cleanup is idempotent: close local event state, remove the event model and temporary effects, disconnect event-owned connections, cancel scheduled work and reject late requests.

**Why this fits:** it creates a deterministic maximum duration, prevents an unfinished event from overlapping the next hourly event, and does not create cross-server health synchronization. The trade-off is explicit: a late joiner receives only the remaining time and may not have enough time to finish. A server crash does not preserve local battle progress. These are consistent with D85/D86 rather than hidden recovery promises.

**Implementation gate:** the scheduler remains fail-closed until UTC cutoff enforcement, late-join behavior, cleanup idempotency and global event-ID reward idempotency pass isolated integration tests.

## 3. C48 — 600× HP is the correct approved value; 800× is rejected

Ordinary tree HP for biome tier `t` is:

`OrdinaryHP(t) = 50 × 3^(t−1)`

D86 sets event HP to:

`ColossalHP(t) = 600 × OrdinaryHP(t) = 30,000 × 3^(t−1)`

The tier values are 30,000 / 90,000 / 270,000 / 810,000 / 2,430,000 / 7,290,000. D86 applies one common formula to all six Colossal variants. D64's former per-variant HP factors are removed; no additional variant HP factor is applied.

For an axe at the Colossal's home tier, axe damage equals `10 × 3^(t−1)`. Swing cooldown is 0.6 seconds. At 50% attack uptime, one player produces:

`10 × 3^(t−1) × 0.50 / 0.60`

Therefore, group completion time is:

`FightSeconds = ColossalHP / (Players × AxeDamage × Uptime / 0.6)`

| Players | 600× HP | 800× HP | 600× result |
|---:|---:|---:|---|
| 4 | 15 min | 20 min | Within target, 15-minute margin |
| 3 | 20 min | 26 min 40 sec | At upper end of 10–20-minute target |
| 2 | 30 min | 40 min | Reaches cutoff; no completion |

Because both HP and matched axe damage scale by the same (3^{t−1}) factor, matched-axe completion time is the same across all six biome tiers. D87's per-swing home-tier cap prevents a high-tier axe from deleting a lower-tier Colossal in a few hits.

**Decision:** retain 600×. An 800× alternative makes a three-player group miss the approved 10–20-minute target and makes a two-player group exceed the 30-minute window by 10 minutes. It increases the solo 10% reward-threshold times as well.

### D87 reward-threshold reach

At 50% uptime, a single contributor's time to reach 10% of maximum event HP is:

| Axe relative to home tier | 600× HP | 800× HP |
|---|---:|---:|
| Matched or higher (swing capped at home tier) | 6 min | 8 min |
| One tier lower | 18 min | 24 min |
| Two tiers lower | 54 min | 72 min |

The D87 10% contribution threshold remains unchanged. The 600× choice gives a two-tier-lower axe no reward-threshold path inside the 30-minute window; that is already the approved outcome. Raising HP to 800× would also make a one-tier-lower axe miss the threshold, so it is not a harmless difficulty increase.

## 4. C61 — D84 Colossal mutation product and ×80 ceiling

The Colossal exception remains multiplicative, separate from D94's additive ordinary-tree mutation rule:

`ColossalModifier = min(80, ColossalBaseMultiplier × RolledSizeMultiplier × Celestial ×2.50 × ColossalMutationProduct)`

The product includes each distinct eligible acquired mutation type once. It uses the Secret-column multiplier for the five weather/stump mutation types and the D94 fixed multiplier for each of the nine pet-sourced types.

| Source | Mutation | Colossal multiplier |
|---|---|---:|
| Weather/stump | Windborne | ×1.75 |
| Weather/stump | Gilded | ×2.50 |
| Weather/stump | Stormbark | ×4.00 |
| Weather/stump | Crimson | ×5.50 |
| Weather/stump | Notorious | ×1.50 |
| Pet | Mossbound | ×1.10 |
| Pet | Rootsong | ×1.20 |
| Pet | Aurora Veil | ×1.15 |
| Pet | Stoneheart | ×1.25 |
| Pet | Tempest Crown | ×1.25 |
| Pet | Phoenix Ash | ×1.25 |
| Pet | Starlit Bloom | ×1.30 |
| Pet | Eclipse Mark | ×1.25 |
| Pet | Breathfire | ×1.35 |

The weather/stump mutation product is ×144.375. The nine pet mutation product is ×6.50412597656. The raw all-14-type product is ×939.0331878662. The complete Colossal modifier is still bounded by ×80.

### Correct Tree of Life example

At nine-hour Branch Luck, `L_branch = 11.7021714253`. The expected size factor from the normalized size distribution is ×1.6055223.

Before additional mutations, Tree of Life's expected modifier is:

`4.25 × 2.50 × 1.6055223 = ×17.0587`

At a Common Small base rate of 100,000 Coins/second, this is approximately 1.706 million Coins/second.

**Important calculation order:** the ×80 ceiling applies to each specimen after its actual size has been rolled. Expected income is therefore calculated as:

`E[modifier] = Σ P(size) × min(80, 4.25 × SizeMultiplier × 2.50 × MutationProduct)`

Do not apply the cap to `expected size × mutation product` after averaging. That would overstate expected payouts whenever only some size outcomes hit the ceiling. The examples below assume nine-hour Branch Luck and no active D93 external size-luck source at accepted watering; a permanently attached mutation may remain after its source weather has ended.

- **One Stormbark:** per-size modifiers are **×42.50 / ×63.75 / ×80 / ×80**. The cap is reached on 18.63% of nine-hour Branch Luck size outcomes. The expected *capped* modifier is **×61.3643**, or about **6.14 million Coins/second**.
- **One Crimson:** per-size modifiers are **×58.4375 / ×80 / ×80 / ×80**. The cap is reached on 74.53% of size outcomes. The expected *capped* modifier is **×74.5071**, or about **7.45 million Coins/second**. It does not guarantee ×80 because a Small result remains below the cap.
- **All 14 distinct mutation types:** raw mutation product ×939.0332; even the Small outcome exceeds the complete-modifier ceiling, so all four size outcomes are capped at **×80** (8.00 million Coins/second).

The earlier ×68.235 Stormbark and ×80 Crimson expected-payout examples incorrectly capped after averaging. Those values are superseded here. The D84 formula and ×80 ceiling are unchanged. The ceiling remains mathematically consistent at twice the ordinary-tree ×40 complete-modifier ceiling.

This does not prove average live income is balanced. The frequency and timing of acquiring distinct weather and pet mutations, player plot composition, and the number of concurrently producing Colossals require telemetry or an owner-run playtest. Those are acceptance risks, not reasons to change the approved formula without evidence.

## 5. C43 — D93 dynamic weather size odds

The server calculates:

`L_final = L_branch × [1 + (L_weather − 1) + (L_pet − 1) + (L_paid − 1) + (L_event − 1)]`

It derives the size chances from weights `[80, 15L_final, 4.5L_final, 0.5L_final]`, normalized by `80 + 20L_final`. The same full-precision function drives the one-time server roll and displayed odds. No separate fixed table is needed for each weather source.

The following examples assume one weather source and no active pet, paid or event source. Other active sources are included by the D93 additive-bonus formula.

| Weather | Multiplier | Branch stage | L_final | Small | Medium | Large | Gigantic |
|---|---:|---|---:|---:|---:|---:|---:|
| Galewind | ×1.50 | Fresh | ×1.65 | 70.80% | 21.90% | 6.57% | 0.73% |
| Galewind | ×1.50 | 9h online | ×17.5533 | 18.56% | 61.08% | 18.32% | 2.04% |
| Midas Rain | ×2.00 | Fresh | ×2.20 | 64.52% | 26.61% | 7.98% | 0.89% |
| Midas Rain | ×2.00 | 9h online | ×23.4043 | 14.60% | 64.05% | 19.22% | 2.14% |
| Thunderstorm | ×4.00 | Fresh | ×4.40 | 47.62% | 39.29% | 11.79% | 1.31% |
| Thunderstorm | ×4.00 | 9h online | ×46.8087 | 7.87% | 69.10% | 20.73% | 2.30% |
| Bloodmoon | ×7.00 | Fresh | ×7.70 | 34.19% | 49.36% | 14.81% | 1.65% |
| Bloodmoon | ×7.00 | 9h online | ×81.9152 | 4.66% | 71.51% | 21.45% | 2.38% |

Each row normalizes to 100% before display rounding. The Branch Luck value at nine hours is ×11.702171, displayed as ×11.70. The cap of ×12.00 remains a safety ceiling; it is not reached at the 540-minute active-equivalent time limit.

## 6. Automated verification

The D84 pure-math test file now covers:
- D81 Branch Luck anchors and expected size factors.
- D93 external bonus stacking, four weather source odds, normalization and invalid-value rejection.
- D84 all-14 mutation product, duplicate suppression, unknown mutation rejection, Tree of Life expected income, Stormbark vs Crimson cap behavior.
- D86 six-tier HP values, matched-axe group completion at 600×, the 800× comparison, and D87's 10% reward-threshold reach.

Both economy GitHub Actions workflows were updated to compile and run this test file as well as the existing economy tests. CI results must be checked before merge.

## 7. Verification boundary and remaining risks

**Verified by deterministic calculations:** D84 mutation products, expected size factors, D86 HP scaling and group times, D87 reward-threshold reach, and D93 weather odds.

**Automated evidence:** CI run status and test results are pending read-back in this report's initial revision. PASS will be recorded only after the workflow actually completes.

**Not verified:** current Rustudio source; Colossal scheduler, UTC synchronization, late join and cleanup implementation; actual mutation providers and save/rejoin behavior; cross-server reward idempotency; acquisition-frequency economics; real player count/uptime distributions; map anchors/physical model fit; six-player integration; mobile performance; owner-run LIVE event feel.

No Luau, Config, profile schema, DataStore, player data, assets, Roblox place, Rustudio save/publish, live setting or LIVE test changed.
