---
title: Field - Shops and Coin Economy
tags: [game, field, shops, economy]
updated: 2026-12-26
---

# Field 09 — Shops and Coin Economy

## Scope
Coin balance, passive income, in-world shop categories, item catalog ownership, coin prices, purchase validation, and economy caps.

## Approved physical shops
1. Axe Shop.
2. Egg Shop.
3. Speed Multiplier Shop.
4. Equipment Shop.

Only physical placement is approved; interfaces/windows/layouts are not approved. Totems are found in biomes and are not Equipment Shop stock.

## Shop responsibilities
- **Axe Shop:** six approved axes; coin-only. Prices and damage values live in Master Guide §5.8 and Economy.
- **Egg Shop:** six approved egg names/mappings; contents, odds, currency and prices remain open.
- **Speed Multiplier Shop:** permanent six-level hauling/speed progression. Do not confuse this with paid Speed Developer Products.
- **Equipment Shop:** physical placement approved; inventory/content/price list requires owner approval. Do not invent items.

## Coin economy
- Coins and income are server-authoritative.
- Passive income is the sum of planted tree income per second.
- Purchases must resolve item and price on the server, validate funds/eligibility, and apply deduction/grant safely.
- **Maximum coin balance: 9 quadrillion (9 Qa)**, owner-confirmed and already recorded in D28.
- Large number display uses approved short notation from the Master Guide.
- Coin pack payout/receipt logic belongs in [[10 Monetization]], not in ordinary coin-shop rules.

## OPEN / verification needs
- Confirm each live catalog and Config value against approved sources before enabling purchases.
- Shop UI and interaction presentation require separate approval.
- Verify atomic purchases, balance cap behavior and save integrity in isolated test data.

## Sources
- [[../00 Overview/Nugget Concept Master Guide|Master Guide v1.4]] §§3, 5, 6.
- [[../03 Economy and Progression/Economy|Economy]].
- [[../06 Decisions and Governance/Decisions|Decisions]] D28, D50, D53.
