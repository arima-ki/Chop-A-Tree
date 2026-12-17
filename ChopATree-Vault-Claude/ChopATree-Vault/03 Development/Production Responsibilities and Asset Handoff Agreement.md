---
title: Production Responsibilities and Asset Handoff Agreement
tags:
  - development
  - governance
  - assets
  - handoff
created: 2026-12-18
updated: 2026-12-18
status: OWNER-APPROVED
---

# Production Responsibilities and Asset Handoff Agreement

## 1. Owner decision

The owner and their appointed modelers own all visual asset creation and in-Studio visual asset implementation. This includes:

- 3D models and model revisions.
- Map, lobby, plot, biome and building geometry.
- Shop models.
- Hauling-station models.
- Seed-machine models.
- Visual design, materials, textures and layout.
- Character/object animations.
- Visual effects (VFX) and visual presentation.

ChatGPT is **not** responsible for creating, redesigning, animating, authoring VFX, importing, moving, positioning or modifying these visual assets. It must not invent replacement models or silently make visual changes to compensate for missing assets.

The owner may assign visual work to their own modelers. ChatGPT must align technical work with the owner's planned asset schedule and the models/designs the owner supplies.

This is recorded as owner decision **D38** in [[02 Game/06 Decisions and Governance/Decisions]] and is part of [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.3]].

## 2. Responsibility split

| Work | Owner / appointed modelers | ChatGPT |
|---|---|---|
| Create or revise 3D models | Responsible | Not responsible |
| Create the lobby, plots and biome visuals | Responsible | Not responsible |
| Create shop, hauling-station and seed-machine models | Responsible; future batch | Not responsible |
| Create visual designs, materials and textures | Responsible | Not responsible |
| Create animations and VFX | Responsible | Not responsible |
| Import, move, arrange or place visual assets in the Roblox world | Responsible | Not responsible |
| Decide the intended appearance and layout | Owner | Follow supplied decisions |
| Define code-facing asset requirements | Approve/clarify | Responsible for drafting technical requirements |
| Inspect supplied model hierarchy and compatibility | Supply the finished asset | Read-only technical inspection and report |
| Write server/client gameplay systems | Approve scope and behavior | Responsible |
| Connect code to agreed model names, attributes and interaction points | Supply and place the approved models | Responsible for code-side connection |
| Test ownership, interaction, gameplay security and runtime behavior | Participate/approve | Responsible for technical tests and evidence |
| Change model appearance or placement after a failed check | Modelers | Report the issue; do not change the asset |

## 3. How model handoff works

Before writing code that depends on a model, ChatGPT should agree with the owner on the model's code-facing interface. This may include:

- Stable instance name and hierarchy.
- Required attributes or CollectionService tags.
- Interaction point names.
- Pivot and orientation expectations.
- Collision and query expectations.
- Any server-owned state the model needs to display, such as plot owner name or ID.

These are technical requirements only. They do not authorize ChatGPT to build or alter the visual asset.

After the owner/modelers place an asset:

1. ChatGPT inspects its structure without modifying the model.
2. ChatGPT reports missing names, attributes, interaction points or technical compatibility issues.
3. The owner/modelers make any required model or placement corrections.
4. ChatGPT writes or updates the code-side connection against the approved structure.
5. ChatGPT runs tests and records what passed, failed or remains unverified.

If a model has not been supplied or placed, ChatGPT must not assume it exists or create a substitute. It may use isolated mock objects for code tests, clearly labelled MOCK, but those mocks are not production assets.

## 4. Current and future asset batches

### Current world batch

Owner/modeler visual work:
- Repaired map lobby.
- Exactly six plot visuals (Plot_01 through Plot_06).
- All six biome visuals.

ChatGPT engineering work:
- Six-slot server plot assignment.
- Server-side ownership checks and gameplay interfaces.
- Code integration after the owner/modelers place the models.
- Technical inspection and tests of the supplied model hierarchy.
- Mobile/runtime performance evidence after the world assets exist.

### Deferred modeler-owned batch

The following models are not part of the current batch:

- Shops.
- Hauling stations.
- Seed machines.

The owner will have modelers create and place these when that work is scheduled. ChatGPT will prepare or adapt the required gameplay code to the delivered models; it will not create or place the models.

## 5. Working rule

**Do not build the art. Build the systems that make the owner's art work.**

When upcoming model, animation or VFX work affects engineering, ChatGPT should coordinate through clear technical requirements and wait for the owner's supplied structure before making code assumptions. The owner remains the decision-maker for appearance, model layout and asset delivery order.
