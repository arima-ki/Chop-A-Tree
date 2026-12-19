---
title: Economy
tags:
  - game
  - economy
created: 2026-12-12
source: nugget_concept.pdf (Economy tab)
---

> [!warning] Historical v0.3 reference — Master Guide v1.1 governs
> This note preserves the earlier v0.3 structure and may contain superseded numbers, OPEN/DRAFT/PROPOSED labels, or design rules. Before making a design or implementation decision, consult [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.1]] v1.1. Where this note differs, the Master Guide wins. This banner does not certify any feature as implemented or tested.

# Economy

> [!warning] All figures are model units
> DRAFT or PROPOSED unless stated. Nothing is playtested. Server Config copies these values.

## Formulas (tier t = 1–6)
- Tier rate **R(t) = 125^(t−1)** coins/s
- Tree income = R(t) × type × size × (1 + (mutation − 1) + totem bonus); type × size × bucket capped at ×40 (DRAFT)
- Tree HP = 50 × 3^(t−1) · Axe damage = 10 × 3^(axe−1), swing cooldown 0.6 s
- Walk speed = 16 + 32 × SP ÷ (SP + 40,000) · SP/s = station rate × effective multiplier
- Plot expansion = 3,000,000 × 1.9^n; +2 trees each (4 → 24)
- Offline credit = total rate × min(time away, 8 h) · Carry slow-down = speed × (1 − 0.04 × tier) (DRAFT)
- Odds "1 in N" = 1 ÷ (P(species) × P(size) × P(mutation source))
- Coins are a double; above ~9 × 10^15 integers stop being exact. Amber at 2.3 × 10^15 is close, so coin math needs care. Short notation K, M, B, T, Qa.

## Tiers
| Tier | Biome             | HP     | Base rate/s | Concurrent trees | Respawn |
| ---- | ----------------- | ------ | ----------- | ---------------- | ------- |
| 1    | Mossroot Glade    | 50     | 1           | 14               | 15 s    |
| 2    | Emberleaf Woods   | 150    | 125         | 12               | 30 s    |
| 3    | Sunscar Dunes     | 450    | 15,625      | 10               | 45 s    |
| 4    | Glimmervault      | 1,350  | 1.95 M      | 8                | 60 s    |
| 5    | Moonwhisper Grove | 4,050  | 244 M       | 6                | 75 s    |
| 6    | Seraph Haven      | 12,150 | 30.5 B      | 4                | 90 s    |

## Types and sizes
| Type | Spawn | HP | Income |
|---|---|---|---|
| Common | 61% | ×1 | ×1 |
| Uncommon | 28% | ×1.25 | ×1.25 |
| Rare | 11% | ×1.5 | ×1.75 |
| Secret | Director only | ×2 | ×3 |

| Size | Income | Base chance |
|---|---|---|
| Small | ×1 | 80% |
| Medium | ×1.5 | 15% |
| Large | ×2.5 | 4.5% |
| Gigantic | ×5 | 0.5% |

Luck multiplies the weight of every size above Small, then renormalises: ×1.5 → 72.7/20.5/6.1/0.7 · ×2 → 66.7/25/7.5/0.8 · ×4 → 50/37.5/11.3/1.3 · ×7 → 36.4/47.7/14.3/1.6.

## Mutations (income multipliers APPROVED, weather luck approved)
| Mutation                 | Source            | Luck (size roll) | Income |
| ------------------------ | ----------------- | ---------------- | ------ |
| Windborne (Galewind)     | Strike            | ×1.5             | ×1.5   |
| Gilded (Midas Rain)      | Strike            | ×2               | ×2     |
| Stormbark (Thunderstorm) | Strike            | ×4               | ×3     |
| Crimson (Bloodmoon)      | Strike            | ×7               | ×4     |
| Notorious                | Stump stolen ≥ 2× | none             | ×1.25  |
| Celestial                | Colossal stump    | locked Gigantic  | ×2.5   |

Colossal specimen = Secret ×3 × Gigantic ×5 × (1 + 1.5) = ×37.5. Worst case ×75 is trimmed by the ×40 ceiling. At the ceiling: T4 78 M/s, T5 9.8 B/s, T6 1.2 T/s.

## Axes (APPROVED prices)
| #   | Axe      | Damage | Price   |
| --- | -------- | ------ | ------- |
| 1   | Basic    | 10     | Free    |
| 2   | Stone    | 30     | 2,000   |
| 3   | Arcane   | 90     | 970,000 |
| 4   | Obsidian | 270    | 7.3 B   |
| 5   | Supreme  | 810    | 9.7 T   |
| 6   | Amber    | 2,430  | 2.3 Qa  |

## Hauling stations and Run Multiplier (APPROVED)
| Station | SP/s | Price |
|---|---|---|
| Wooden | 1 | Free |
| Iron | 2.5 | 36 M |
| Amethyst | 6 | 300 M |
| Diamond | 15 | 3 B |
| Celestial | 40 | 24 B |

| Level | Bonus | Total | Price |
|---|---|---|---|
| 1 | +0.25 | ×1.25 | 24 M |
| 2 | +0.25 | ×1.5 | 75 M |
| 3 | +0.5 | ×2 | 240 M |
| 4 | +0.5 | ×2.5 | 750 M |
| 5 | +0.5 | ×3 | 2.4 B |
| 6 | +1 | ×4 | 7.5 B |
| 7 | +1 | ×5 | 21 B |
| 8 | +1 | ×6 | 54 B |

Minutes of continuous training to reach walk speed 36 (66,667 SP): Wooden ×1 1,111 · ×8 139; Celestial ×1 28 · ×8 3.5.

## Robux products
- Speed: 2×/4×/6×/8× for **20/50/100/200 Robux** (approved). Model 1 approved; direct-movement Model 2 not recommended. Honest read: earned multiplier reaches ×2 at level 3 and ×6 at level 8, so the speed ladder is a low-ticket early convenience, not the main revenue source.
- Coins: **30,000 for 50 R**, **100,000 for 200 R**, scaling with progression. APPROVED rule: each pack grants the larger of its starting amount and fixed hours of current income (~2 h small, ~7 h large). **Value-ladder problem OPEN:** 7 h for 200 R is worse value than 2 h for 50 R (fix: 8 h, or price 175 R). A scaling pack never buys an axe.

## Totems (DRAFT; luck gate OPEN)
Price = 7,200 × 6 × R(t) × income bonus (not in pace model, likely re-priced).
| Totem | Tier | Radius | Attributes | Price |
|---|---|---|---|---|
| Mossroot Idol | 1 | 15% | Income +20% | 8,640 |
| Emberleaf Pillar | 2 | 20% | +30%, size luck ×1.25 | 1.6 M |
| Sunscar Obelisk | 3 | 25% | +45%, ×1.5 | 304 M |
| Glimmervault Spire | 4 | 32% | +60%, ×1.75 | 50.6 B |
| Moonwhisper Shrine | 5 | 40% | +80%, ×2, offline cap +1 h | 8.4 T |
| Seraph Crown | 6 | 50% | +100%, ×2.5, mutation 2%, offline cap +2 h | 1.3 Qa |

## Spectacle and goals (APPROVED)
Director roll every 3 min; Colossal about one per 44 min. Event HP = target time × combined damage/s of eligible players × engagement (target 75 s, engagement 0.6). Example: 4 players with Obsidian axes (450 dmg/s each) → HP 81,000. Participation pool = 900 s × R(t) × 3, split by share, 10% to qualify. Daily goal = 10 min of income; weekly = 60 min.

## Simulation (model output only)
| Profile | Efficiency | Stumps lost | Sessions |
|---|---|---|---|
| Slow | 50% | 25% | 25 min day 1, then 20 min every other day |
| Average | 70% | 15% | 45 min day 1, then 30 min daily |
| Active | 90% | 10% | 90 min day 1, then 60 min daily |

Axe reached (play-min, day) Slow / Average / Active: Stone 11,d1 / 10,d1 / 10,d1 · Arcane 25,d2 / 45,d1 / 44,d1 · Obsidian 45,d4 / 105,d4 / 90,d2 · Supreme 145,d14 / 315,d11 / 510,d9 · Amber 305,d30 / 705,d24 / 1,290,d22.

Average player: income/s day 1/3/7/14/30 = 500 · 375,000 · 46.9 M · 5.9 B · 732 B.

Findings: progression is calendar-bound (Active plays 1.8× the minutes but reaches Amber only 2 days sooner); offline cap is the main pacing lever; a sink gap follows the last axe/station/multiplier (risk R3); the model uses only Common Small trees so real progression will be faster. Approved pacing targets for the Average player: Obsidian ~day 3, Supreme ~day 10, Amber ~day 24. The old "Amber after 24 h of play" claim is retired.
