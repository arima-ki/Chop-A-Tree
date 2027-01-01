---
title: D97 Weather Duration and Mutation Strike Probability
created: 2027-01-01
authority: Master Guide v1.5; Decisions D74, D96 and D97; owner delegation of weather balance
status: DELEGATED BALANCE DECISION ACCEPTED / CALCULATION COMPLETE / RUNTIME UNVERIFIED
---

# D97 — Weather duration and mutation strike probability

## Decision

Use **10-minute weather windows**. Keep the hourly D74 Bloodmoon event as the first 10-minute window. Follow it with five consecutive 10-minute ordinary-weather selection windows.

For each active weather window, run five player-level mutation checks at elapsed minutes **0, 2, 4, 6 and 8**. Each check has an **8.183%** chance. A player can receive at most one successful mutation strike during one weather window. A failed attempt may retry at the next pulse.

This rate includes both ordinary weather and Bloodmoon. It is calibrated to preserve the previous expected hourly mutation-strike rate rather than adding an unbudgeted Bloodmoon mutation bonus.

## 1. Previous ordinary-weather baseline

The previous ordinary weather schedule evaluated one candidate roll every five minutes: 12 selection rolls per hour. Candidate chances were Galewind 25%, Midas Rain 12% and Thunderstorm 6%. When more than one candidate succeeded, the rarer weather took priority: Thunderstorm, then Midas Rain, then Galewind.

Effective selected probabilities per five-minute roll were:

- Thunderstorm: 6.00%.
- Midas Rain: 12% × (1 − 6%) = 11.28%.
- Galewind: 25% × (1 − 12%) × (1 − 6%) = 20.68%.
- Clear: 100% − 6.00% − 11.28% − 20.68% = 62.04%.

Expected selected weather windows per hour:

| Weather | Effective probability per roll | Rolls/hour | Expected windows/hour |
|---|---:|---:|---:|
| Galewind | 20.68% | 12 | 2.4816 |
| Midas Rain | 11.28% | 12 | 1.3536 |
| Thunderstorm | 6.00% | 12 | 0.7200 |
| **Total active ordinary weather** | **37.96%** | **12** | **4.5552** |

The previous player strike rule gave each online player one 25% chance when a weather started:

`4.5552 × 0.25 = 1.1388`

The baseline was therefore **1.1388 expected ordinary-weather mutation strikes per player-hour**, assuming an eligible Branch was available at every check.

Previous ordinary-weather active time was:

`4.5552 windows/hour × 5 minutes = 22.776 minutes/hour`

Bloodmoon was a separate event scheduled once per hour under D74. Its mutation chance was not included in this ordinary-weather baseline.

## 2. New 60-minute weather structure

Each hourly cycle is divided into six 10-minute windows:

| Cycle position | Window | Duration |
|---|---|---:|
| First | Bloodmoon event weather | 10 minutes |
| Second | Ordinary selection slot 1 | 10 minutes |
| Third | Ordinary selection slot 2 | 10 minutes |
| Fourth | Ordinary selection slot 3 | 10 minutes |
| Fifth | Ordinary selection slot 4 | 10 minutes |
| Sixth | Ordinary selection slot 5 | 10 minutes |

Only one weather state can be active at a time. The hourly UTC anchor and global/cross-server synchronization remain D74 implementation dependencies; this decision does not invent a new anchor.

Each ordinary slot makes one server-side candidate-selection pass. If several candidates succeed, the rarer weather wins in this order: Thunderstorm, Midas Rain, Galewind. If none succeeds, the slot is clear.

## 3. Recalibrated ordinary-weather candidate chances

The new schedule has five ordinary selection slots per hour instead of twelve. Each ordinary slot must therefore have a higher selected probability to retain half the previous number of weather starts per hour. The new weather states last twice as long, preserving the average ordinary-weather active minutes.

Target selected probability per new 10-minute slot:

- Galewind: 2.4816 ÷ 2 ÷ 5 = 24.816%.
- Midas Rain: 1.3536 ÷ 2 ÷ 5 = 13.536%.
- Thunderstorm: 0.72 ÷ 2 ÷ 5 = 7.20%.

With rare-weather priority, candidate probabilities must be:

- Thunderstorm candidate: 7.20%.
- Midas Rain candidate: 13.536% ÷ (1 − 7.20%) = 14.5862069%.
- Galewind candidate: 24.816% ÷ [(1 − 7.20%) × (1 − 14.5862069%)] = 31.3080339%.

This gives:

| Candidate | Mutation | Candidate chance per 10-minute slot | Effective selected chance | Expected windows/hour |
|---|---|---:|---:|---:|
| Galewind | Windborne | 31.3080339% | 24.816% | 1.2408 |
| Midas Rain | Gilded | 14.5862069% | 13.536% | 0.6768 |
| Thunderstorm | Stormbark | 7.20% | 7.20% | 0.3600 |
| Clear | None | — | 54.448% | 2.7224 |

Expected ordinary weather windows per hour:

`1.2408 + 0.6768 + 0.36 = 2.2776`

Expected ordinary-weather active minutes remain:

`2.2776 windows/hour × 10 minutes = 22.776 minutes/hour`

Therefore, the new ordinary-weather schedule preserves both the old expected weather-type mix and the old average ordinary-weather active time.

## 4. One unified mutation strike budget, including Bloodmoon

The new hourly schedule has:

- 2.2776 expected ordinary weather windows per hour.
- 1 scheduled Bloodmoon event-weather window per hour.
- **3.2776 expected active weather windows per hour** in total.

The target remains the previous expected rate of 1.1388 successful strikes per player-hour. This includes Bloodmoon, so it does not create an unbudgeted extra mutation source.

Required chance of at least one successful strike per active weather window:

`1.1388 ÷ 3.2776 = 0.3474493532`

That is **34.7449% per weather window**.

There are five independent two-minute checks. Let q be the chance per check:

`1 - (1 - q)^5 = 0.3474493532`

Therefore:

`q = 1 - (1 - 0.3474493532)^(1/5)`

`q = 0.0818305365 = 8.18305365%`

Use **8.183% per pulse**.

With a maximum of one successful strike per player per weather window:

`3.2776 windows/hour × 0.3474493532 = 1.1388 strikes/hour`

This preserves the previous hourly baseline across the complete new schedule, including Bloodmoon.

## 5. Why 25% per two-minute pulse is not recommended

Five independent 25% checks would give:

`1 - (1 - 0.25)^5 = 76.2695%`

That is a **76.27% chance of at least one strike in every active weather window**.

With a one-success-per-player-per-window cap:

`3.2776 windows/hour × 0.7626953125 = 2.4998 strikes/hour`

That is approximately **119.5% above** the baseline.

Without the one-success cap, assuming another eligible Branch remains for every pulse, the upper-bound expectation would be:

`3.2776 × (5 × 0.25) = 4.097 strikes/hour`

That is about 3.6 times the baseline. The 25% proposal is therefore rejected.

## 6. Server-side application rules

At each pulse:

1. Confirm that the player is connected, their profile is Ready, and the weather window is still active.
2. Skip the player if they already received one successful strike during this weather window.
3. Build the eligible list from that player's Pre-planted Branches only.
4. Exclude every Branch that already has the current weather's mutation. This check happens **before RNG**.
5. If no eligible Branch remains, skip the pulse without rolling, queueing or replaying it later.
6. Roll the 8.183% player-level chance on the server.
7. On success, select exactly one remaining eligible Branch uniformly and apply the mutation once.
8. Persist the successful mutation through the existing session-locked profile writer and update the HUD from server-approved state.
9. If the chance fails, the next scheduled pulse may try again while the weather window remains active.

The same weather mutation may exist on different Branches belonging to one player, but it can exist only once on any individual Branch. Distinct mutation types may still accumulate under D94. Accepted watering permanently closes the mutation window under D94/D95. Offline missed pulses are not replayed.

## 7. What this does and does not establish

**Approved design values:** 10-minute weather windows; five two-minute pulses; 8.183% chance per pulse; one successful strike maximum per player per active weather window; recalibrated ordinary candidate chances; Bloodmoon included in the same hourly mutation budget.

**Calculation status:** deterministic probability and expected-rate calculation complete. These figures are not playtest evidence or live telemetry.

**Not verified:** WeatherService implementation, exact global UTC anchor/cross-server synchronization, provider ordering, server race protection, persistence, rejoin recovery, six-player isolation, HUD integration and mobile performance.

Colossal's separate 30-minute battle window is not a weather window and remains unchanged under D86.
