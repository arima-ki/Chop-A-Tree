---
title: Game Identity and Inspirations
tags:
  - game
  - design
  - identity
  - inspirations
created: 2026-12-17
status: owner-confirmed-design-context
authority: owner-confirmed inspiration mapping; Master Guide v1.4 is the sole gameplay-design authority
---

# Game Identity and Inspirations

> [!important] Owner-confirmed direction — 2026-12-17
> The owner explicitly confirmed the inspiration mapping below. Preserve these distinctions in future design discussions. This note records design lineage and identity; it does not by itself approve new mechanics, change existing system contracts, or certify implementation.

## 1. The three inspirations and their roles

| Reference game | What Steal a Stump takes inspiration from | Boundary |
|---|---|---|
| **Steal an Egg** | The **map / expedition structure**. The owner states that Steal a Stump's map layout is inspired by this game. | This does not mean every Steal an Egg mechanic belongs in Steal a Stump. The Egg Shop is now officially included, but egg contents and pet content remain open for owner-led production under D40. |
| **Grow a Garden** | The **player bases and growing-plot concept**. The owner states that Steal a Stump's bases are based on this game. | The base is the home, cultivation, progression, and showcase layer. Steal a Stump's main product remains its own stump-extraction loop. |
| **Steal a Brainrot** | **Greedmark's bat-hitting concept**. The owner explicitly identifies the bat-hitting mechanic as inspired by this game. | This is an inspiration reference, not permission to copy unrelated systems. Steal a Stump's own Greedmark rules in the Master Guide remain authoritative. |

Keep this three-part mapping exact:

- Map → **Steal an Egg**
- Bases → **Grow a Garden**
- Greedmark bat-hitting → **Steal a Brainrot**

Do not collapse these into a vague statement that Steal a Stump is based on just one of the games. Each inspiration contributes a different layer.

## 2. What Steal a Stump actually is

Steal a Stump is a **multiplayer tree-expedition, competitive extraction, and specimen-collection game**.

Players leave a shared lobby to discover and chop valuable trees. When a tree falls, its stump becomes the contested prize. Players compete for ownership, carry the stump back through the lobby entrance, convert it into a Branch, plant it on their own base, and grow a specimen that generates income and can be collected and displayed.

The base-growth loop gives the extraction loop a lasting reward. It is not intended to replace the expedition, stump contest, or physical return journey.

**Core loop:**

SEE → WANT → RACE → COMPETE → EXTRACT → SECURE → GROW → DISPLAY → UPGRADE → DISCOVER MORE

**Identity rule:** The physical extraction and stump-theft loop is the product. Tree income, totems, weather, and other supporting systems exist to make the stump matter. A supporting system that competes with extraction for attention should be cut or deferred, in accordance with the Master Guide.

## 3. Owner-provided map reference

> [!warning] Historical description (superseded by D71, 2026-12-28)
> The screenshot description below records the retired map. Its checkered lobby, central planter, Steal a Stump sign, TO THE WOODS gateway, raised route and repaired-map layout are **not** current. Use Master Guide v1.4 §3 and Field 01.

The owner supplied a 3D overview screenshot of the current intended map layout in the project conversation on 2026-12-17. The visible arrangement can be described as follows:

- A broad, fenced, checkered-grass lobby island forms the central shared space.
- Six fixed player plot groups are arranged according to the repaired-map design; the exact live placement must be verified from the current approved map asset.
- Base stations and shop stalls are placed around the plots and lobby edges.
- A central circular stump / planter landmark sits in the open courtyard.
- The front-facing **Steal a Stump** sign marks the lobby's entry / spawn presentation.
- At the far end, a **TO THE WOODS** gateway leads toward a separate, raised woodland route.
- The woodland route is visually distinct from the base courtyard and communicates the transition from safe home space to expedition space.

This is a visual description of the supplied reference, not a new specification for exact dimensions, collision, player scale, or final implementation. The Master Guide v1.4 is the authority for the detailed world layout and current map-integration requirements.

**Asset note:** This branch records the supplied screenshot's design meaning in text. The original PNG itself is not included as a repository asset in this change.

## 4. How the three layers combine

### Expedition layer — map inspiration: Steal an Egg

The map gives players a clear journey away from the shared hub and toward the woods. The expedition should create anticipation: players leave the safety and familiarity of the lobby, travel toward increasingly valuable tree targets, and must bring their prize home.

### Home layer — base inspiration: Grow a Garden

The bases provide personal ownership and long-term progress. Players use their plots to plant the trees they secured, build income, expand their growing space, and display notable specimens. The base is the payoff for successful extraction.

### Contest layer — Greedmark inspiration: Steal a Brainrot

Greedmark creates direct player conflict around the valuable object being carried. The contest is tied to the stump and its journey home—not unrestricted harassment in the safe lobby. The exact target rules, hit/drop/recovery behavior, immunity, cooldowns, and server validation remain governed by the Greedmark and stump-lifecycle contracts in the Master Guide.

## 5. Steal a Stump's own identity

The combined experience is:

**Go out for a tree. Compete to claim its stump. Survive the trip home. Turn the stump into a living specimen. Build a base that proves what you have discovered and secured. Then go farther for something rarer.**

The game's identity comes from connecting these layers into one loop:

1. **Expedition:** the player travels into the woods to find a tree worth pursuing.
2. **Competition:** multiple players can contribute to the chop and contest the resulting stump.
3. **Extraction:** the stump must be carried back to the lobby and secured.
4. **Cultivation:** the secured stump becomes a branch and then a planted specimen.
5. **Progression and status:** specimens produce income, fill the Tree Index, and can be showcased.
6. **Renewed discovery:** upgrades and progression give the player reasons to pursue rarer trees and farther biomes.

The stump-to-specimen journey is the bridge between the inspirations. It ties expedition, PvP contest, personal base growth, collection, and status together. The collection interface is now named the Index: Tree Index for discovered tree types and Pet Index for future pet collection. The right-side HUD reference is reserved for equipped-pet summaries; see [[Tree Index, Pet Index and HUD Specification]].

## 6. Design guardrails

- Do not describe Steal a Stump as a Grow a Garden clone. Grow a Garden is the stated inspiration for the bases, not the whole game.
- Do not describe the map as inspired by Grow a Garden. The owner's explicit mapping is map → Steal an Egg.
- Do not attribute Greedmark's bat-hitting inspiration to Steal an Egg or Grow a Garden. The stated source is Steal a Brainrot.
- Do not import unrelated features from the reference games merely because they exist there.
- Do not change Greedmark or stump rules from inspiration comparisons alone. Follow the current Master Guide and approved Decisions.
- Preserve the extraction loop as the central product. Base income, collection, and upgrades support it.
- Treat the supplied map image as a design reference, not proof that the map or its systems are implemented, scaled, tested, or published.
- Keep implementation status and test evidence separate from design intent.

## 7. Authority and related records

This note records the owner's explicit inspiration mapping and the meaning of the supplied map screenshot. It is subordinate to the detailed rules and current decisions in:

- [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]] — sole current design authority for the world, core loop, systems, numbers and scope.
- [[Nugget Concept Master Guide]] — historical v0.3 reference; consult only with its supersession warning.
- [[Decisions]] — approved decisions and development gates.
- [[Systems]] — system contracts, including stump lifecycle and Greedmark.
- [[Conflicts and Superseded]] — historical conflicts and superseded concepts.

**Source of the three-part mapping:** Owner's direct instruction in the Steal a Stump project conversation, 2026-12-17, accompanied by the map screenshot. The mapping is owner-confirmed; no external feature comparison is needed to establish it.
