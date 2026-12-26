---
title: Field - Monetization
tags: [game, field, monetization, developer-products]
updated: 2026-12-26
---

# Field 10 — Monetization

## Scope
The permitted monetization catalog, Gamepasses policy, Developer Products, purchase receipts, temporary effects, coin grants, restrictions, caps and abuse prevention.

## Gamepasses
**Gamepasses are rejected under the current approved monetization policy.** Do not add or sell gamepasses unless the owner explicitly reverses this decision and the policy is reviewed.

## Developer Products
The current approved catalog has exactly three product categories:
1. Speed.
2. Coin.
3. Luck.

No subscriptions or additional Developer Product categories are approved. Paid combat advantage, paid growth, paid processing skips, paid event beacons, paid mutation chance and other rejected products must not be reintroduced.

## Existing product behavior
- Speed products: 2×, 4×, 6× and 8× tiers; current approved price/duration/storage/effect rules are in Master Guide §6.2. They affect haul Speed Points only.
- Coin products: five price points (50/100/300/500/1,000 Robux); current formula and cap remainder handling are in Master Guide §6.1. The 300 Robux pack is the 9-hour income anchor.
- Luck product: 2× size luck, 50 Robux, 30 active minutes, subject to required odds disclosure and restricted-account protections. It affects only fresh seed size rolls.

## Cap and receipt safety
- Coin balance maximum is 9 quadrillion.
- Coin receipt grants must be server-derived, idempotent by PurchaseId and must not silently lose value when the cap is reached; consult the Master Guide's durable remainder rule.
- Product grants must be processed on the server and follow Roblox receipt retry/idempotency requirements.
- Do not create live product IDs, activate live purchases, test real receipts or spend Robux without explicit separate authorization.

## Owner wording needing clarification
The owner referenced approval of "2x speed, 2x coin, and 2x luck multiplier hour cap." The precise intended hour caps and whether "2x coin" is a new product/effect or a reference to the coin product are unclear. Existing Speed and Luck duration/storage caps remain unchanged until this is clarified and recorded in the Master Guide/Decisions. Do not create a 2× Coin timed product based on this phrase.

## Sources
- [[../00 Overview/Nugget Concept Master Guide|Master Guide v1.4]] §6.
- [[../06 Decisions and Governance/Decisions|Decisions]] D10, D19, D22, D23, D28.
- [[../03 Economy and Progression/Economy|Economy]].
