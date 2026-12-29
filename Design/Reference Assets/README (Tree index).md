---
title: Steal a Stump — Reference Asset Library
tags:
  - design
  - reference-assets
  - visual-references
created: 2026-12-18
status: reference-library-scaffold
---

# Steal a Stump — Reference Asset Library

This directory stores **visual references** used to communicate appearance, layout, presentation, and modeling intent for Steal a Stump.

It is a reference library, not a collection of finished Roblox assets. An image here does not prove that a model, UI, animation, or gameplay system has been implemented or approved for release.

## Categories

| Folder | What belongs here |
|---|---|
| [Axe-Shop](Axe-Shop/) | Axe shop panels, axe listing layouts, prices and upgrade presentation references |
| [Tree-Index](Tree-Index/) | Tree collection/index screens, discovery states and species presentation |
| [Pet-Index](Pet-Index/) | Pet Index presentation references only; pet gameplay remains separately deferred |
| [Stump-Carrying](Stump-Carrying/) | Stump/log carry poses, shoulder placement, orthographic blueprints and attachment-position references |
| [Inventory-HUD](Inventory-HUD/) | Backpack/inventory panels, categories, search, sort, item cards and selected-item details |
| [Player-GUI](Player-GUI/) | In-game HUD, currency/income, carry indicators, prompts, buttons, notifications and mobile controls |
| [Tree-and-Biome-Visuals](Tree-and-Biome-Visuals/) | Tree species, rarity appearance, canopy silhouettes, materials and six-biome visual references |
| [Tree-Felling-and-Animations](Tree-Felling-and-Animations/) | Tree fall poses, pivot diagrams, animation references and impact presentation |
| [Stump-and-Branch-Machine](Stump-and-Branch-Machine/) | Stump appearance/state references, branch-machine presentation and stump-to-Branch interaction visuals |
| [Hauling-Station](Hauling-Station/) | Hauling station appearance, training presentation and speed-upgrade UI references |
| [Lobby-and-Plots](Lobby-and-Plots/) | Lobby, delivery area, spawn, plot layout and world-navigation references |
| [Gameplay-Screenshots](Gameplay-Screenshots/) | Selected still screenshots extracted from gameplay recordings or captured in Studio |
| [Recorded-Video-References](Recorded-Video-References/) | Video source manifests, timestamps, access locations and evidence notes; avoid committing large raw videos by default |
| [Other-References](Other-References/) | Relevant visual references that do not yet fit an established category |

## Adding an image from GitHub on Android

1. Open the category folder where the image belongs.
2. Select **Add file**, then **Upload files**.
3. Choose the image from your device.
4. Use a descriptive filename.
5. Commit the upload to the appropriate branch.

If you are adding images while this folder-structure PR is still open, upload them to this PR's branch so the files are included in the same review. After the PR is merged, future uploads can go to the default branch or a new reference-only PR.

## File naming

Use:

`Category_Source_WhatItShows_YYYY-MM-DD.ext`

Examples:

- `AxeShop_ReferenceGame_AxeListing_2026-12-18.png`
- `TreeIndex_OwnerConcept_DiscoveryGrid_2026-12-18.png`
- `StumpCarry_OwnerBlueprint_SixView_2026-12-18.png`
- `PlayerGUI_ReferenceGame_MobileHUD_2026-12-18.jpg`

Avoid names such as `image1.png`, `new.png`, or `final_final.png`.

## Reference record notes

For each important image, record these details in the category README or an adjacent Markdown note:

- **File:** exact image filename.
- **Source:** owner-created, modeler-created, Studio screenshot, or external reference.
- **Date added:** when it entered this repository.
- **What it shows:** directly visible details only.
- **Intended use:** what design or modeling question it helps answer.
- **Limitations:** details the image cannot prove.
- **Status:** inspiration, owner-directed reference, approved design, or superseded.

## File guidance

- Preferred image formats: PNG, JPG/JPEG, and WebP.
- Prefer clear, cropped images over full-screen phone captures with large unused borders.
- Keep original source context and attribution notes for external references.
- Do not upload confidential information, credentials, private player data, or personal information.
- Do not treat third-party screenshots or artwork as permission to copy another game's assets, UI artwork, names, or code into Steal a Stump.
- Do not place raw MP4 recordings, GLB models, RBXL/RBXM files, or production assets here by default. Use the project's established asset workflow and discuss large media storage separately.

## Project authority and status

The Nugget Concept Master Guide and later explicit owner decisions remain authoritative. Reference images help explain intent; they do not silently override approved game rules.

The current reference-game video analysis is documented in [Reference Study — Tree Extraction, Stump Delivery, Index, Inventory and Axe Shop](../Reference%20Study%20—%20Tree%20Extraction,%20Stump%20Delivery,%20Index,%20Inventory%20and%20Axe%20Shop.md).

**Important:** A visual reference is not proof of implementation, technical compatibility, or runtime verification.
