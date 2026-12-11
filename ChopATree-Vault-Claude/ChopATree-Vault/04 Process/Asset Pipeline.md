---
title: Asset Pipeline
tags:
  - process
  - assets
created: 2026-12-12
---

# Asset Pipeline

Lifecycle: BRIEF → REFERENCE → CREATE → IMPORT → OPTIMIZE → INTEGRATE → TEST → APPROVE.

- **Blender:** modeling, UVs, cleanup, rigging, optimization. Keep editable sources separate from imported Roblox copies. Not finished until Roblox imports and uses it correctly.
- **Figma:** UI layouts, HUD, icons, flows. Design source only; translate into Roblox constraints.
- **BandLab / audio:** source → edit → export → import → Sound setup → runtime test. Track source, licensing, intended use, volume, looping, Roblox asset ID.
- **Naming:** `Type_Name_Variant`, e.g. `Tree_Mossroot_Common`, `UI_Card`, `SFX_ChopHit`, `Anim_SwingAxe`. No "final_final" files.

## Asset record fields
ID · Name · Type · Owner · Source · Source file · Roblox location · Dependencies · Variants · Animations · Textures · Audio · Configuration · Status · Notes.
Status values: SOURCE · IN_PROGRESS · IMPORTED · INTEGRATED · VERIFIED · DEPRECATED · REPLACEMENT_PENDING.
Do not create a second asset if the registry says it exists.

## Asset compliance (Studio MCP)
Before generating, inserting, uploading, or saving assets: stage in `ServerStorage/_AssetStaging`, quarantine failures in `_AssetQuarantine`, preview before upload. **Hard stops:** any image upload, store assets containing scripts, third-party content with unknown rights, saving a cloud place after adding assets, replacing user content. Describe wear as rust, mud, oil, chipped paint rather than blood or gore; no brands, logos, or text in textures. Never claim an asset will pass moderation.

See [[Content Registry]].
