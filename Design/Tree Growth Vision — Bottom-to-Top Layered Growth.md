# Superseded Tree Growth Vision — Historical Record Only

**Status:** REJECTED / SUPERSEDED by owner-approved Decision D77 (2026-12-29)  
**Former approval:** 2026-12-18  
**Former direction:** Bottom-to-top literal layered-slice growth through tree chunks

> [!danger] Do not implement this former design
> The bottom-to-top layered-slice growth system in the original version of this document is rejected. It is not the active tree-growth design and must not be used as an implementation, modelling, animation or QA requirement.

## Current design authority

Use the active [[Chop A Tree: Master Guide v1.4]] and [[Field 05 — Plots, Pre-planted Seeds and Growth]] specifications, together with Decision D77.

The current owner-approved lifecycle is:

1. A converted seed is placed in the player's own plot and enters **Pre-planted Seed**. It does not grow automatically.
2. The HUD displays the tree name, rarity, acquired mutations and current luck multiplier.
3. Mutations can be added only while the specimen remains Pre-planted. Multiple distinct mutation types may accumulate; the same mutation type is not duplicated.
4. The seed's luck multiplier increases as elapsed time passes in this stage, including time while the player is offline. The value remains until watering. The exact initial value, curve, increments, cap and interactions with weather/pet/paid luck are still OPEN.
5. Every player has exactly one fixed Watering Pot in their inventory after joining. It is not purchasable or upgradeable. Reuse, refill, capacity, cooldown and equip details remain OPEN.
6. A successful watering locks the current mutation set and size-luck value, rolls the tree's size once, transitions the specimen to Growing and starts growth immediately.
7. The growth presentation communicates the resulting size. Exact labels, animation sequence and duration remain OPEN and must be supplied/approved through the owner/modeler process.

The old bottom-to-top slice order, coordinated chunk-layer progression and growth-amount-to-slice mapping are rejected. A top-to-bottom layered-slice system is not approved either. Do not create or specify either directional slice system.

## Historical note

The original video reference and the former design decisions are retained only as historical provenance in Git history. Their approval on 2026-12-18 was superseded by D77 on 2026-12-29. This historical record does not claim that the new system has been implemented, saved in Roblox Studio, tested or published.

