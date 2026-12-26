---
title: Field - Trees and Specimens
tags: [game, field, trees, specimens]
updated: 2026-12-26
---

# Field 03 — Trees and Specimens

## Scope
Ordinary tree rarity, species identity, spawn weights, HP and income scaling, size rolls, mutations, tree growth, and the meaning/data carried by a specimen.

## Current design baseline
- Ordinary rarity order: Common, Uncommon, Rare, Legendary, Mythical, Secret.
- D58 ordinary spawn weights: 61%, 25%, 10%, 3%, 0.9%, 0.1%.
- D58 HP multipliers: 1.00, 1.25, 1.50, 2.00, 3.00, 4.00.
- D58 base-income multipliers: 1.00, 1.25, 1.75, 2.50, 3.50, 5.00.
- Size is rolled on planting and then locked. Approved size tiers and odds are in Master Guide v1.4 / D58.
- Distinct mutation types can coexist and multiply; duplicate copies of the same type count once. Combined income multiplier has a ×40 cap. Celestial is the separate Colossal specimen factor.
- Tree Index discovery is tied to successful lobby delivery, not merely seeing a tree.

## Specimen meaning
A **specimen** is the collectible identity/record of a particular tree stump after it is secured and converted into a planted/displayable tree. It is not simply a generic tree model. Its record can include species, rarity/tier, size, mutation set, origin/provenance, and other fields required by the approved Index and event rules. The exact serialized profile schema must be read from code before implementation.

## Growth
The approved visual concept is bottom-to-top growth in literal layered slices per tree chunk, driven by growth amount. This is a design reference; do not assume it is implemented. Model/animation creation and placement remain owner/modeler responsibilities.

## OPEN / pending
- Bloodmoon event tree/specimen content and appearance are reserved for late-production design.
- Legendary and Mythical ordinary species names must be approved and registered in Content Registry/Master Guide before implementation.
- Any Colossal physical specimen distribution update must be reconciled with the current winner-only wording in the Master Guide. Latest owner instruction controls; no implementation is authorized by this tracker alone.

## Dependencies
[[04 Stump Extraction and Combat]] → specimen secured; [[05 Plots and Growth]] → specimen planted; [[11 Index and Showcase]] → specimen discovery and display; [[07 Weather and Events]] → temporary size-roll modifiers.

## Sources
- [[../00 Overview/Nugget Concept Master Guide|Master Guide v1.4]] §§4-5, 8, 10.
- [[../06 Decisions and Governance/Decisions|Decisions]] D39, D43, D49, D56, D58.
- [[../01 World and Content/Content Registry|Content Registry]].
- [[../../Design/Tree Growth Vision — Bottom-to-Top Layered Growth|Tree Growth Vision]].
