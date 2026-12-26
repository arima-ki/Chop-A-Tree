---
title: Field - Index and Showcase
tags: [game, field, index, showcase, UI]
updated: 2026-12-26
---

# Field 11 — Index and Showcase

## Scope
Tree Index, Pet Index presentation, discovery history, collection milestones, specimen cards, pedestal displays and global leaderboards.

## Index
- User-facing collection system is called the **Index**, with Tree Index and Pet Index.
- Tree Index separately records species and mutation discoveries on successful lobby delivery.
- First-discovery timestamps persist and are not overwritten.
- Combined completion counts each distinct launch species and each distinct launch mutation type once, not every species/mutation combination.
- Launch denominator is frozen; future content uses a versioned collection denominator.
- Pet Index presentation is approved, but actual pet roster/content/abilities/passives and acquisition are owner-led/open.

## What is a specimen card?
A **specimen card** is a compact UI information card representing one particular tree specimen in a collection, inventory, or selection interface. It is a presentation of that specimen's recorded attributes, not a separate gameplay object or a pedestal. Exact fields and behavior must follow the approved UI specification and current implementation. Do not invent fields or assume a card grants ownership.

The existing UI reference limits simultaneous specimen cards to 12 on screen. Confirm exact context and field list in the Tree Index/Pet Index/HUD specification before UI work.

## What is a pedestal?
A **pedestal** is a physical display stand in the player's plot that presents a non-producing trophy replica of one of the player's best Index-recorded specimens. It is for showcasing, not income generation, storage, or a second copy of the functional planted tree. Pedestals unlock through Index milestones and are not sold.

## Leaderboards
Four permanent global boards are defined: permanent WalkSpeed, unique secured stump deliveries, qualifying completed theft deliveries, and current planted-tree coins per second. Equal scores share rank. Persistence is intended to use server-owned OrderedDataStores; current-income writes are throttled.

## OPEN / verification needs
- Verify the exact specimen-card fields, selection behavior and 12-card context from the UI spec.
- Verify pedestal unlock milestones, replica generation and no-income behavior.
- Pet Index contents and pet gameplay remain open.
- Leaderboard persistence/delivery must be tested with isolated data and platform evidence; mock tests are not live proof.

## Sources
- [[../00 Overview/Nugget Concept Master Guide|Master Guide v1.4]] §§5.14, 5.15, S16-S17.
- [[../04 Collection and Player UI/Tree Index, Pet Index and HUD Specification|Tree Index, Pet Index and HUD Specification]].
- [[../06 Decisions and Governance/Decisions|Decisions]] D32, D33, D46, D47.
