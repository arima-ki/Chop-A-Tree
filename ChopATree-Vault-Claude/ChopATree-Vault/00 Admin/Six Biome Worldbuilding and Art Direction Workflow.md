---
title: Six Biome Worldbuilding and Art Direction Workflow
tags: [worldbuilding, biomes, level-design, environment-art, mobile, production]
created: 2026-12-25
updated: 2026-12-25
status: workflow-standard
---

# Six Biome Worldbuilding and Art Direction Workflow

## Purpose and design boundary

Steal a Stump has a six-biome world foundation. This document defines how to plan and validate those environments as one coherent progression chain. It does not invent the six biome themes, palettes, landmarks, tree species, props or progression order. Those remain controlled by the Master Guide and owner-approved art direction.

## 1. One brief per biome

Before modelling or set dressing, create one short brief per approved biome:

- Biome name and progression position.
- One-sentence identity.
- Primary silhouette language.
- Main palette and one controlled accent.
- Lighting and atmosphere profile.
- Landmark visible from the approach.
- Tree and environment asset families required by the approved concept.
- What the biome should not look like (to prevent visual overlap).
- Expected camera distance and player movement path.
- Performance budget and expected simultaneous asset count.

If a biome has no approved identity yet, mark it as an open decision. Do not let an artist or AI silently decide the theme.

## 2. The three visual reads

Each biome must read through three independent channels:

1. **Silhouette:** large shapes, skyline and major forms.
2. **Colour:** dominant value range and controlled accent.
3. **Light:** contrast, atmosphere, focal lighting and time-of-day mood.

Test the biome in greyscale and at thumbnail size. If the six biomes only differ by tiny props or surface textures, their identities are not strong enough.

Avoid giving every biome every colour and effect. A progression chain needs contrast and visual hierarchy. The next biome should feel distinct without abandoning the game's overall style.

## 3. Progression-chain review

Review all six briefs together, not one at a time.

Check:
- Accent colours are distinguishable between neighboring biomes.
- Warm/cool and light/dark values vary intentionally.
- Landmark scale and visual complexity progress coherently.
- Tree silhouettes remain readable and species identity is not lost in background clutter.
- Rarity/value cues are consistent with the approved rarity system, not confused with biome palette.
- No biome becomes visually noisy because every prop uses maximum saturation, glow or detail.

Do not equate visual intensity with gameplay rarity unless the approved design says so.

## 4. Build macro to micro

Build each biome in this order:

1. Greybox: ground, paths, plot footprints, spawn/entry, boundaries and required gameplay spaces.
2. Primary forms: terrain masses, cliffs, large trees and major landmarks.
3. Composition: framing from spawn, paths, gates and the main player view.
4. Medium props: rocks, vegetation clusters, structures and biome-specific objects.
5. Small detail: decals, small foliage, particles, surface variation and ambient sound.

Do not detail a biome before the walkable layout and sightlines work. Review each pass before moving to the next. Use a focal hierarchy: one dominant landmark, a small number of secondary forms and restrained tertiary detail.

## 5. Gameplay and collision are separate from visual art

Visual meshes should not automatically become the collision model.

- Use simple colliders for floors, paths, walls and plot boundaries.
- Keep decorative geometry non-colliding unless there is a clear gameplay reason.
- Disable touch/query behavior on decoration that does not need it.
- Keep raycast/query filters from hitting foliage, particles and irrelevant decoration.
- Use collision groups for deliberate interaction rules.
- Test the player path after every major art pass.

Tree interaction range, stump pickup, hauling and plot boundaries must use explicit server-side gameplay geometry, not arbitrary decorative mesh surfaces.

## 6. Materials and texture strategy

Choose materials based on reuse and target-device cost:
- Use built-in materials for simple surfaces where they meet the style.
- Use MaterialVariants for reusable tiling surface families where appropriate.
- Use SurfaceAppearance for UV-mapped mesh detail where justified.
- Avoid creating a unique large texture for every small prop.
- Prefer shared palettes, atlases and trim sheets when they preserve the intended appearance.
- Check material overrides because place-wide settings can affect multiple biomes.
- Do not assume a MeshPart's visible texture is controlled by BasePart.Material; inspect TextureID and SurfaceAppearance interactions.

Maintain a material naming convention and a per-biome material list. Do not change a global material override to solve a single biome's local issue without checking all other areas.

## 7. Streaming and LOD

Treat streaming and visual LOD as part of world design:
- Break the map into meaningful visibility/streaming units.
- Keep interactable buildings or structures grouped where atomic loading is needed.
- Use persistent models only for a small set of essentials.
- Avoid huge streaming radii chosen only to hide client-code bugs.
- Ensure client scripts handle objects that stream out and later return.
- Use mesh RenderFidelity/Model LOD settings only after checking current platform behavior.
- Do not let visual LOD change authoritative tree, stump, plot or reward state.

The six biomes should be tested by walking between them with streaming enabled, not only by viewing each in isolation.

## 8. Six-plot and mobile performance review

Measure the complete world at expected load:
- Six plots populated with the expected tree count.
- Trees, stumps, pets and world effects at the approved simultaneous count.
- All six biome environments visible/streamed as players move through the world.
- Lobby plus biome transitions.
- Multiple players in different plots.
- Worst-case camera view with the densest overlap and transparency.

Track:
- Unique mesh/material combinations.
- Mesh instances and total parts.
- Triangle counts.
- Unique texture memory and texture dimensions.
- Transparent overdraw and particle count.
- Shadow casters and dynamic lights.
- Unanchored assemblies and physics constraints.
- Streaming memory, join time and first-use stutter.
- Mobile frame pacing and errors.

The external reference library includes budgets measured on another game. Those values are not automatically approved Steal a Stump budgets. Establish our thresholds on the actual low-end target phone and revise based on evidence.

## 9. Acceptance checklist

- [ ] Six biome briefs exist and match approved concepts.
- [ ] Each biome has distinct silhouette, colour and lighting reads.
- [ ] The six-biome chain reads as one coherent progression.
- [ ] Greybox paths, plots, boundaries and gameplay spaces work.
- [ ] Landmark/focal hierarchy is clear from the player route.
- [ ] Visual meshes and collision geometry are deliberately separated.
- [ ] Materials and textures are reused where practical.
- [ ] Streaming and LOD behavior are checked across biome transitions.
- [ ] Six plots are included in the worst-case performance test.
- [ ] Low-end mobile evidence is recorded.
- [ ] No unresolved design choice was silently invented.
- [ ] Source assets and rollback versions are preserved.

## Source trail

Original Steal a Stump workflow informed by the owner-supplied references on zone/biome art direction, world composition, art budgets, collision geometry, materials, textures, streaming, LOD and Blender modelling. This is a process standard, not an approved visual design for the six biomes.
