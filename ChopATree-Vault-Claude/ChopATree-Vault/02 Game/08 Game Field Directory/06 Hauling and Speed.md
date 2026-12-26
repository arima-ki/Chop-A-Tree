---
title: Field - Hauling and Speed
tags: [game, field, hauling, speed]
updated: 2026-12-26
---

# Field 06 — Hauling and Speed

## Scope
The physical hauling station, fixed carry interval, permanent speed progression, movement formula, carry slowdown and paid Speed product interaction.

## Current design baseline
- One integrated permanent progression; maximum six upgrade levels.
- A completed haul interval is exactly 1.0 second. Upgrades do not shorten it.
- Permanent WalkSpeed and haul output follow the approved six-level model in Master Guide v1.4 §5.9.
- Carrying movement applies the approved tier-based slowdown.
- Paid Speed products affect Speed Points earned per completed haul only; they do not directly multiply WalkSpeed, carry speed, income, damage or combat.
- The old five-station/eight-level Run Multiplier structure is superseded.

## Physical asset boundary
The owner/modelers create and place the hauling station. Engineering supplies technical requirements and connects scripts after the station's agreed hierarchy/names/attributes exist. The station was deferred from the current map foundation batch.

## OPEN / verification needs
- Confirm exact current Config values and code paths against Master Guide §5.9.
- Check paid Speed interaction and stored-time handling against §6.2 before changing any product cap.
- Owner's phrase about "2x speed ... hour cap" needs clarification; do not infer a new duration cap from it.
- Verify one-second server-side haul cadence and ensure client cannot grant points.

## Sources
- [[../00 Overview/Nugget Concept Master Guide|Master Guide v1.4]] §§5.9, 6.2, S11-S12.
- [[../03 Economy and Progression/Economy|Economy]].
- [[../../Design/Hauling Station — Fixed-Cycle Stump-Carry Speed Training|Hauling Station Design]].
