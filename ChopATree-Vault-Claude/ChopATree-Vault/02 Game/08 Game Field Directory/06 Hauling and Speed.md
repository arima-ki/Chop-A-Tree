---
title: Field Specification - Hauling and Speed
tags: [game, field, hauling, speed, progression, training]
updated: 2026-12-31
authority: Master Guide v1.5; Decisions D22, D51, D65 and D80; owner clarifications
---

# Field 06 — Hauling and Speed

> [!important] Purpose
> This page holds the fixed haul timing, full permanent six-level upgrade table, WalkSpeed and carrying-speed formulas, and the separate paid Speed Developer Product interaction. The physical hauling station model is owner/modeler work; this page defines its system behavior.

## 1. Core rules

- One completed haul interval is exactly **1.0 second**.
- The interval never shortens as the player upgrades.
- There is one integrated permanent progression with levels **0 through 6**.
- The old five-station/eight-level Run Multiplier model is superseded.
- Permanent upgrades affect normal movement speed, haul output/progression and carrying movement.
- Carry slowdown still applies while the player holds a stump.
- The system is server-authoritative. The client can request start/stop and display results; it cannot grant Speed Points or choose the rate.

## 2. Permanent progression table (D51)

| Level | Upgrade price | Speed Points per completed 1-second haul | Base WalkSpeed before points |
|---:|---:|---:|---:|
| 0 | Free | 1 | 16 |
| 1 | 36 million | 2 | 17 |
| 2 | 200 million | 5 | 18 |
| 3 | 900 million | 12 | 19 |
| 4 | 4 billion | 30 | 20 |
| 5 | 18 billion | 80 | 21 |
| 6 | 90 billion | 240 | 22 |

**Total cost of all six upgrades: 113,136,000,000 coins (113.136 billion).**

The price is paid for the next level. The table is the finalized design value from D51 and Master Guide §5.9. It is not proof that the current Config or station code uses it.

## 3. Permanent WalkSpeed formula

Let:
- L = permanent upgrade level, 0 through 6;
- P = permanent Speed Points accumulated from completed hauls.

**WalkSpeed = (16 + L) + (32 − L) × P / (P + 40,000)**

The curve approaches but never reaches 48 for finite nonnegative point totals. The implementation must preserve a strict upper bound below 48 for finite inputs. The game must never allow a client-supplied speed or point total to override the server's calculation.

Useful checks:
- At zero points, WalkSpeed equals 16 + level.
- As permanent points increase, WalkSpeed approaches 48.
- Upgrading the level changes the base and curve coefficient according to the formula.
- The leaderboard uses permanent WalkSpeed, not temporary paid multiplier state or carrying slowdown.

## 4. Carrying movement formula

**CarryingSpeed = WalkSpeed × (1 − 0.04 × StumpTier)**

This applies a 4% movement slowdown per stump tier:
- Tier 1 stump: 4% slower than current WalkSpeed.
- Tier 2 stump: 8%.
- Tier 3 stump: 12%.
- Tier 4 stump: 16%.
- Tier 5 stump: 20%.
- Tier 6 stump: 24%.

The slowdown is calculated on the current permanent WalkSpeed. It does not alter the one-second haul interval or the paid Speed Point reward. The server owns the movement state.

## 5. What happens during a haul

1. Player is at their own hauling station and is in the valid lobby area.
2. Player requests a training/haul action.
3. The server checks station ownership, character state, location and session rules.
4. The server completes one interval after exactly 1.0 second.
5. Server calculates the Speed Points using the permanent level and any valid paid Speed product modifier.
6. Points are added to permanent progression and saved through the approved data lifecycle.
7. WalkSpeed is recalculated from the permanent formula and replicated to the player.

The approved remote rate policy is recorded in [[14 Data, Remotes, Persistence and Security]]. One training session per station/player lifecycle must be enforced; client timing must not award extra cycles.

**D36 deferral superseded in part by D65:** the hauling station is now included in the owner/modeler asset schedule because it is the first optional exploration point after the first planted tree. Owner/modelers create and place the corresponding station on the opposite side of the plot's seed-conversion machine. This is an approved relative placement requirement, not a verified coordinate or an imported/placed asset. Engineering inspects the supplied station and confirmed interface before connecting the system. The first-time tutorial only points it out as an optional next exploration target after the first tree is planted. Exact transforms, supplied model hierarchy and asset readiness remain unverified; no AI asset creation or placement is authorized.

## 6. Paid Speed product interaction

Paid Speed is a separate Developer Product, **not another permanent upgrade level**.

Approved paid Speed tiers:
- 2× for 20 Robux.
- 4× for 50 Robux.
- 6× for 100 Robux.
- 8× for 200 Robux.

Each purchase adds **60 minutes of active server time**. The multiplier applies to Speed Points earned per completed one-second haul only. Points earned during the paid period remain permanent.

It does **not** directly multiply:
- current WalkSpeed;
- carrying speed;
- tree income;
- axe damage;
- bat damage or combat result.

Duration and storage behavior:
- Time pauses while the player is away.
- A same-tier purchase extends that tier's stored time.
- A higher tier replaces the lower active tier while retaining its remaining time.
- Stored Speed time is capped at 8 hours.
- Death, server hop and rejoin do not erase stored time.
- A purchase already initiated must still be granted if it completes after the effective tier changes.

Purchase activation and UI remain separately gated; the documentation does not create Product IDs or authorize live grants.

## 7. Known clarification: “2× speed / coin / luck multiplier hour cap”

The owner mentioned a possible “2× speed, 2× coin, and 2× luck multiplier hour cap” update on 2026-12-26. The intended meaning was not sufficiently clear to safely replace any existing duration or storage cap.

Until that wording is clarified:
- retain the existing Speed stored-time cap of **8 hours**;
- retain the existing Luck stored-time cap of **4 hours**;
- do not invent a paid 2× Coin time boost;
- do not change the current Developer Product catalog or durations.

The 2×/4×/6×/8× Speed product's 60 active minutes per purchase remains distinct from its 8-hour stored-time cap.

## 8. Superseded speed model

Do not restore:
- five physical station tiers named Wooden, Iron, Amethyst, Diamond and Celestial;
- eight separate Run Multiplier levels;
- the former separate Run Multiplier purchase track;
- the old SP-to-RunMultiplier formula;
- any formula that shortens the one-second haul interval.

The integrated six-level table and formulas in this page replace those legacy structures.

## 9. Sources and dependencies

- [[02 Game/00 Overview/Nugget Concept Master Guide|Master Guide v1.5]] S11–S12; §§5.3, 5.9, 6.2; Decision D80.
- [[02 Game/06 Decisions and Governance/Decisions|Decisions]] D22, D51 and D65.
- [[05 Plots and Growth]], [[09 Shops and Coin Economy]], [[10 Monetization]], [[14 Data, Remotes, Persistence and Security]].
