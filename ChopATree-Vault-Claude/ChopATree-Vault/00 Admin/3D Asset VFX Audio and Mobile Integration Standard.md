---
title: 3D Asset VFX Audio and Mobile Integration Standard
tags: [3d, assets, blender, mesh, mobile, vfx, audio, performance, pipeline]
created: 2026-12-25
updated: 2026-12-25
status: active-guidance
---

# 3D Asset, VFX, Audio and Mobile Integration Standard

## Purpose

This standard governs production and integration of world models, props, trees, pets, rigs, visual effects and sound for Steal a Stump. It converts the external reference library's transferable production methods into project controls. It does not prescribe an unapproved art style or replace the Master Guide.

## 1. Asset brief before modelling

Every asset request needs a brief before work begins:

- Asset purpose and gameplay importance.
- Reference and approved visual direction.
- Intended camera distance and screen size.
- Expected number visible at once and number of copies in the world.
- Static, skinned, animated or procedural.
- Required collision, touch and query behavior.
- Pivot, root, forward/up axis and placement convention.
- Texture/material plan.
- Triangle, draw-call, texture-memory and instance budgets.
- LOD or distance visibility plan.
- Target devices and acceptance test.

A beautiful model that is unreadable at gameplay distance or too expensive when duplicated is not a successful game asset.

## 2. Model quality: shape before detail

The visual hierarchy should be deliberate:
- Primary shape: silhouette and overall proportions.
- Secondary shape: large structural forms that explain what the object is.
- Tertiary detail: small accents visible only at close range.

Check the silhouette as a solid dark shape at the actual gameplay camera distance. Keep the model's scale beside a character or known in-game reference before adding detail.

Budget triangles, not polygon faces. A quad becomes two triangles; an n-gon is triangulated on export. Also count materials, texture variants, mesh instances, transparency and animated parts. Triangle count alone is not a performance budget.

## 3. Blender-to-Roblox export gate

Before export:
- Apply intended rotation and scale.
- Confirm the unit convention and final Roblox stud size.
- Set the origin/pivot intentionally; do not leave every object at the scene origin by accident.
- Set forward and up axes consistently.
- Check normals, duplicate/internal geometry, non-manifold areas and zero-thickness surfaces where they matter.
- Remove hidden geometry and unused materials.
- Keep UVs and texture maps within the chosen project budget.
- Separate pieces only where independent animation, collision, reuse or visibility culling requires it.
- Retain the editable source project, textures and export settings.

After export/import:
- Verify scale, orientation, pivot, hierarchy and material appearance.
- Confirm textures are present and correctly assigned.
- Check collision/query/touch behavior; visual geometry is not automatically a good collider.
- Inspect RenderFidelity and CollisionFidelity decisions against actual use.
- Test the model at its real placement and camera distance.
- Record source hash/version and Roblox asset ID.

Do not correct a bad source scale by arbitrary Studio scaling. Fix the source and re-export where practical so dimensions and pivots remain predictable.

## 4. Reuse and mobile rendering

Repeated objects should reuse the same uploaded mesh and textures when they are truly identical. Clone existing assets in the place rather than importing duplicate asset IDs for every copy.

Merging everything into one huge mesh is not always optimal:
- Merge small pieces that are always seen together and share a material.
- Keep large world sections separate when camera visibility/streaming should hide them independently.
- Avoid excessive unique meshes/material combinations that increase draw-call cost.
- Avoid many overlapping transparent planes, especially foliage and glows.
- Prefer shared palettes/atlases where they preserve quality.
- Keep texture resolution based on visible screen size and device memory, not source-file dimensions alone.

The project has a six-plot target and six biomes. A model must be assessed at the expected simultaneous count, not just as a single preview.

## 5. Asset validation and evidence

For every significant asset batch, record:
- Source filename and hash.
- Author/source and licence/permission state.
- Blender version and export preset.
- File format and file size.
- Mesh/triangle/material/texture counts where measurable.
- Scale, pivot, orientation and hierarchy checks.
- Import result and Roblox asset IDs.
- Collision and streaming behavior.
- Runtime appearance.
- Low-end mobile performance evidence.
- Known defects and rollback source.

Verification levels:
- **Inventory:** file exists and metadata is known.
- **Binary inspection:** file structure and payload can be parsed.
- **Authoring inspection:** opens in the source application and hierarchy/transforms are checked.
- **Roblox import:** appears in a private scratch place with correct scale and materials.
- **Runtime:** works under actual gameplay conditions.
- **Mobile performance:** measured at realistic simultaneous counts on target hardware.

Never call a file production-ready based only on its name, preview image, size or successful import.

## 6. Rig and animation asset integration

Use the Animation and Rig Integration Standard for rig families, rest poses, bone naming, calibration clips, marker behavior, animation ownership and interruption cleanup.

Before a rig is approved:
- Confirm skeleton hierarchy and root.
- Confirm forward/up axis, rest pose, bone roll and scale.
- Confirm skin weights and deformation at extreme poses.
- Verify the intended Animator/AnimationController path.
- Test a small calibration animation before producing a full set.
- Verify that uploaded animation assets are usable by the experience-owning group.
- Test multiple rigs together and at actual camera distance.

Do not assume an FBX and GLB export behave identically. The importer and animation pipeline must be tested separately.

## 7. VFX design and runtime cost

Design each effect around readability and timing, not maximum particle count.

Before implementation, define:
- What event triggers the effect.
- What the player should understand from it.
- Start, peak and fade phases.
- Primary visual shape and supporting layers.
- Duration, size, brightness and color hierarchy.
- Whether it is local-only or needs replication.
- Maximum simultaneous instances.
- Distance/quality scaling and fallback.

For Steal a Stump, effects may communicate chopping contact, tree growth, stump pickup/drop, rarity, coin collection, pet presentation and shop feedback. These are presentation cues only. The server's accepted gameplay event determines whether an effect should play.

Performance controls:
- Avoid unbounded emitters and continuous per-frame instance creation.
- Cap simultaneous effects per player and per area.
- Suppress low-value effects at distance or low quality.
- Avoid large overlapping transparent cards and full-screen overdraw.
- Pool short-lived effects only when profiling proves repeated allocation is costly.
- Clean up emitters, attachments, tweens and connections.
- Ensure effects do not obscure the target tree, stump, UI or other players.

A high-end effect is one that communicates clearly within its budget, not one that uses the most layers.

## 8. Audio asset pipeline

For each sound:
- Define the event, spatial behavior, expected distance and mix priority.
- Confirm the owner has rights to the audio.
- Upload under the experience-owning account/group or verify sharing permissions.
- Test asset availability in a private/published experience, not only in Studio.
- Preload critical first-use sounds where appropriate.
- Group related sounds into controllable mix buses.
- Provide settings for master/music/effects where the approved UI supports them.
- Level sounds against each other; do not set every file independently by intuition.
- Avoid excessive simultaneous loops and overlapping effects.
- Check spatial rolloff and whether the sound should be local, 3D or global.

Roblox audio APIs and platform limits can change. Verify the current recommended audio architecture before implementing new audio systems; do not assume a dated reference's preferred API remains current.

## 9. UI and world-space presentation

For mobile-first UI:
- Define the screen regions and safe-area behavior explicitly.
- Use responsive layout rather than one fixed desktop design scaled down indefinitely.
- Use touch-sized controls and visible feedback for press/disabled/loading/error states.
- Keep essential information visible at low graphics quality.
- Avoid tiny text and overlapping controls.
- Test at narrow phone, notched phone, tablet and desktop viewport profiles.

For inventory/shop lists:
- Separate the item data model from UI cells.
- Store selection/equipped/locked state by stable item ID, not recycled cell position.
- Connect UI events once per cell; rebind the cell when its data changes.
- Filter and sort a view of the data instead of mutating the underlying inventory.
- Consider pagination or virtualization only when actual list size and profiling justify it.

For world-space UI:
- Test readability at the real viewing distance and angle.
- Limit the number of active BillboardGui/SurfaceGui objects.
- Avoid updating every label every frame.
- Ensure text and indicators do not become the only way to identify an object.

## 10. Mobile acceptance protocol

Use a representative low-end Android device and test realistic sessions, not a brief stationary preview.

At minimum:
1. Load the lobby and all six biome areas.
2. Populate the expected number of plots, trees, stumps, pets and effects.
3. Move through the map and observe streaming and first-use stutter.
4. Test the busiest expected gameplay moment.
5. Test multiple players and repeated interactions.
6. Run a sustained session long enough to reveal heat/throttling and memory growth.
7. Record graphics settings, device model, player count, duration, FPS/frame pacing if available, memory, errors and stutter.
8. Compare with a baseline build.

The reference library includes numerical budgets measured on one other production game. Those numbers are not automatically Steal a Stump budgets. Establish our own measured limits from the actual target device and actual map.

## 11. Production safety

- Preserve source files; do not overwrite the only copy.
- Keep test imports in a scratch place or reversible test branch.
- Inspect asset permissions and licence before use.
- Never publish, replace a production asset or alter live configuration without owner approval.
- Maintain a manifest and rollback mapping.
- Coordinate one active writer for shared live assets/place edits.

## Source trail and uncertainty

This original standard was informed by owner-supplied reference notes on game modelling, export validation, mesh optimization, rigging, VFX design, sound pipelines, responsive UI, safe areas and large inventories. Some reference values are based on another game's measurements or platform documentation checked in October 2026. They are not project-verified budgets and must be rechecked against current Roblox documentation and real Steal a Stump mobile tests.


## 12. World building and six-biome readability

Build and test spaces from macro to micro:
1. Blockout: routes, player scale, sightlines, spawn orientation and gameplay distances.
2. Primary forms: large silhouettes, biome boundaries and landmarks.
3. Composition: focal hierarchy and clear routes.
4. Medium props: repeated structures and gameplay-readable objects.
5. Small detail: only after the earlier layers work.

For each biome, maintain a short art brief with its identity, landmark, silhouette/shape language, accent palette, lighting/atmosphere intent and explicit exclusions. Neighbouring biomes should be distinguishable by more than a colour swap. This is a production method, not an approval of any particular art direction.

Test the six-biome chain from spawn and from travel paths. Make sure landmarks do not visually merge, gameplay targets remain readable, and decorative detail does not obscure trees, stumps, plots or navigation.

## 13. Terrain, collision and materials

Choose terrain or meshes by gameplay and visual purpose; do not force every environment surface into one technology.

- Use simple invisible colliders for common walkable surfaces; keep visual detail separate from collision.
- Turn off CanTouch and CanQuery on decoration that does not need interaction.
- Use complex collision only where detailed physical interaction genuinely requires it.
- Keep material variants and texture sets named and documented; understand whether TextureID or SurfaceAppearance controls the visible result before editing a material.
- Avoid destructive material/terrain upgrades without a backup and replacement plan.
- Keep terrain materials and global overrides consistent across all six biomes.

## 14. Texture and geometry budgets

Track more than triangle count:
- Unique mesh assets and material slots.
- Texture resolution and total texture memory.
- Draw calls and transparent overdraw.
- Collision geometry complexity.
- Number of simultaneous instances and animated parts.
- Shadow-casting parts and lighting cost.

Atlases, trim sheets and shared material variants can reduce unique texture/material use. Repeated props should usually be one uploaded mesh cloned many times. Do not create a unique texture for every copy.

The source library contains a 20,000-triangle per-object recommendation and texture-size rules from another project and platform snapshot. These are not universal guarantees or Steal a Stump acceptance limits. Validate current Roblox import constraints and profile the actual six-biome map on the target Android device.

## 15. Level of detail and instance streaming

- Use LOD/distance visibility for large environments and repeated distant props where it measurably helps.
- Keep models atomic only where partial streaming would break a gameplay object or building.
- Mark only truly essential objects persistent; excessive persistence defeats streaming's memory benefit.
- Test arrival/teleport/plot transitions with destination streaming and ensure clients tolerate missing streamed instances.
- Avoid oversized streaming radii chosen only to hide loading issues.
- Compare memory and visual pop-in on low-end hardware.

## 16. Procedural generation and reproducibility

If procedural generation is approved later:
- Use deterministic seeded randomness per purpose.
- Derive chunk/region seeds from stable coordinates so one region can be regenerated without changing the rest.
- Separate generation rules from placement data.
- Preserve flat, accessible gameplay areas and validate collision.
- Record generator version and seed with any saved generated layout.

Procedural generation is not required or approved by this standard; do not introduce it just because the reference library contains a generator workflow.


## 17. Spatial queries and collision fidelity

- Choose query method by required precision: bounding-box queries are broad and may report false overlaps for rotated/irregular meshes; geometry-aware overlap queries are more precise within the configured collision fidelity.
- Filter queries by collision group, include/exclude lists and gameplay tags so decorative geometry does not become a target.
- Validate query results again on the server before a reward, hit, theft or placement is committed.
- Do not treat Touched as a reliable one-shot event; it can fire repeatedly and physics ownership can affect observations.
- Keep visual meshes and gameplay collision proxies separate where this improves performance and reliability.
- Test collision fidelity on imported GLB/FBX assets; a pretty mesh may have poor gameplay collision.

## 18. Rig and material compatibility

- Confirm whether the rig uses Motor6D, Bone, AnimationConstraint or a non-Humanoid AnimationController before writing animation integration.
- Pose/keyframe names must match the target joint/bone naming and rest pose; retargeting across different rest poses requires calibration.
- Keep animation tracks cached per Animator/clip where appropriate; clean up markers and track connections on teardown.
- SurfaceAppearance requires a MeshPart and its maps/UVs must be inspected in Roblox after import.
- Texture filtering, compression, resampling and tiling must be checked at player scale on a phone.
- Do not assume every API or avatar rig supports every animation method; verify current engine support and the actual asset.
