# Chop A Tree — 3D Asset Budgets, LOD, Rigging and Procedural Asset Pipeline

**Date:** 2026-12-26  
**Type:** Original Chop A Tree engineering standard based on the owner-provided Dropbox reference library.  
**Design authority:** Nugget Concept Master Guide v1.4, latest approved decisions and current map/asset evidence.  
**Implementation state:** This document defines the review pipeline. No 3D model, rig, animation, Blender script or map asset was created or modified during this documentation batch.

## 1. Purpose

Chop A Tree is a six-player, mobile-first game with a lobby, six biomes, six plots, large repeated tree populations, equipment, stations, effects and future character/pet presentation.

The main asset problem is not simply “keep every mesh low-poly”. It is to keep the visible scene, unique mesh/material count, texture memory, draw calls, physics, streaming and animated deformation within a budget that works on the baseline phone.

The external source provides measured budgets from another Roblox project. Those are starting references, not Chop A Tree's approved limits. Our own target is the Infinix Smart 9 and the Phase 1 mobile acceptance target of at least 30 FPS in representative gameplay.

## 2. Geometry budgets and mesh reuse

### 2.1 Per-mesh hard limit versus whole-scene budget

Current Roblox Creator Hub documentation states that an individual mesh cannot exceed 20,000 triangles. That is a per-mesh import requirement, not a published whole-scene triangle budget. Do not treat 20,000 as a safe target for every object or assume a scene with fewer than that many triangles is performant.

Official current references:
- General modelling specifications: https://create.roblox.com/docs/art/modeling/specifications
- MeshPart and rendering properties: https://create.roblox.com/docs/reference/engine/classes/MeshPart
- Meshes overview: https://create.roblox.com/docs/parts/meshes

Use a sensible starting budget for the asset class, then profile the actual scene. The source reference suggests approximate ranges for mobile-oriented projects (for example, repeated small props lower than hero props, trees around a few thousand triangles, and large landmarks paired with LOD). These values are rules of thumb, not universal Roblox limits and not automatically approved Chop A Tree budgets.

### 2.2 Repeated assets are the largest opportunity

Chop A Tree uses repeated tree species and environmental kits. A repeated mesh is multiplied by every visible copy.

Prefer:
- A small, well-designed set of reusable meshes per biome.
- Shared bark/leaf material sets and texture atlases where appropriate.
- Consistent SurfaceAppearance and material instances for copies of the same asset.
- Clone a canonical imported source mesh in Studio instead of re-importing visually identical copies, because independent imports may no longer share the same underlying content identity for instancing.
- Use distinct meshes only when silhouette, gameplay state, readability or approved rarity design requires it.

The source note's practical lesson is that many copies of a small number of shared mesh/material assets can be cheaper than many unique objects with similar visual complexity.

### 2.3 Draw calls and textures

Draw-call cost depends on whether objects can be batched/instanced, not only the total triangle count.

Review:
- Unique MeshContent/MeshId count.
- Whether duplicates share the same SurfaceAppearance/material/texture content.
- Number of separate MeshParts per assembled model.
- Decals, textures, particles and transparent overlays.
- Texture resolution and unique image count.
- Shadow-casting parts and lights.
- Whether the asset is visible at the same time as many other assets.

Large texture sets can dominate memory. Prefer shared materials/atlases and deliberately sized textures. Avoid unique large textures on every repeated tree/prop.

## 3. Map and biome-specific profiling

Use a measured map audit for the repaired six-biome map; do not rely solely on the original GLB triangle report or its estimated launch-six count.

The earlier map feasibility report recorded a launch-six estimate of roughly 5,927 mesh nodes, 535,128 instanced triangles, 893 unique meshes and 153 textures. This is an old estimate from the map audit, not a verified current import or a runtime performance pass. Recompute those values from the exact repaired GLB and the actual integrated place before accepting it.

Required scene samples:

1. Lobby with all six plot areas visible.
2. Each biome viewed from the main track and from its deepest area.
3. A dense view with repeated trees and environmental dressing.
4. A view across multiple biomes where the camera can see distant landmarks.
5. A full six-player gameplay view with tree interactions, carried stumps, and only those additional systems that are actually integrated.
6. The worst visual view with lighting/weather/effects at the intended quality tier.

Record per scene: device, graphics quality, player count, visible instance count, unique mesh/material/texture counts, frame time/FPS, memory and the exact place/map version.

## 4. LOD and instance streaming

### 4.1 Mesh render fidelity

Roblox currently documents MeshPart.RenderFidelity values:

- Automatic: engine-controlled distance-based detail.
- Precise: highest fidelity regardless of distance.
- Performance: pushes for performance and may sacrifice visual detail.

Official documentation for the current distance-based Automatic behaviour describes highest detail under 250 studs, medium from 250 to 500 studs, and lowest detail at 500 studs or farther:
https://create.roblox.com/docs/reference/engine/enums/RenderFidelity

Do not set every mesh to Precise. Use the default automatic behaviour unless the distant silhouette has a demonstrated readability problem. The engine's newer streaming/SLIM path can change which LOD behaviour is used, so inspect the actual Workspace properties and current official documentation before tuning.

### 4.2 Instance streaming

Roblox's current streaming guide says Workspace.StreamingEnabled applies to Workspace descendants and is enabled by default for new places; it cannot be set from a script. Instances in ReplicatedStorage/ReplicatedFirst are not streamed like Workspace content.

Official reference:
https://create.roblox.com/docs/workspace/streaming

For Chop A Tree:
- Keep large world-only assets in the world/server content path rather than replicating every unused model at join.
- Treat each biome/plot/station as an explicit world group.
- Use atomic model streaming where parts must exist together (for example a multi-part station with dependent components).
- Avoid persistent streaming for large numbers of decorative objects; persistent content remains resident.
- Test character spawn, death/respawn, server-side teleports and movement across the lobby/biome boundaries.
- Any client code that accesses streamed Workspace descendants must tolerate the object not being present yet.
- Use RequestStreamAroundAsync only where the movement/teleport flow requires destination content to be available, with bounded handling of failure.

Do not copy streaming radii from another game. Choose them from the actual six-biome map and the baseline phone's memory/stream-in behaviour.

## 5. Rigid, skinned and hybrid rig architecture

### 5.1 Choose the simplest rig that meets the visual requirement

| Rig type | Best for | Trade-off |
|---|---|---|
| Rigid part-based rig | Hard-surface equipment, props and blocky mechanisms | More Parts/MeshParts and joints; simple to inspect and debug |
| Skinned rig | Organic characters/creatures, smooth bending, tails or membranes | Fewer visible parts but deformation/weight issues are harder to debug |
| Hybrid | Skinned main body plus rigid attachments/accessories | Flexible but needs clear attachment/ownership rules |

Do not choose a skinned mesh merely because it looks more advanced. For a rigid object, a stable pivot and small joint structure can be easier and cheaper to debug. For an organic creature whose body must bend smoothly, skinning may reduce part count and improve silhouette continuity.

### 5.2 Keep control rigs separate from export rigs

Blender control rigs can use IK, drivers, constraints and helper bones that Roblox will not evaluate as Blender constraints.

Maintain two layers:
- Control rig: authoring controls, IK targets and helpers.
- Deform rig: stable, Roblox-friendly bone hierarchy exported to the game.

Bake animation constraints/drivers into keyframes before export. Do not expect Roblox to reproduce Blender's control rig behaviour.

### 5.3 Bone names, rest frames and bone roll

For compatible members of one rig family:
- Keep bone names and hierarchy stable.
- Keep rest-pose orientation and bone roll consistent.
- Preserve required socket/attachment bones.
- Do not change rest pose or roll after clips have been authored without revalidating every clip.
- Treat bone axes as part of the animation contract; identical names alone do not guarantee identical motion.

If clips are shared across multiple creatures, test a calibration clip on every rig family member. A clip that works on one member but bends another sideways usually indicates a rest-frame, naming, roll or hierarchy mismatch.

### 5.4 Rigid part-rig family conventions

A part-based rig can reuse clips when the relevant joints have matching names and compatible pivots/frames. Keep the family pivot structure stable across reskins. Change geometry around existing pivots rather than moving the joints after animation is authored.

For scripted joint assembly, define a manifest of part names, parent relationships and joint frames. Do not rely on approximate visual placement or inconsistent imported origins.

## 6. Weight painting and skinning controls

The source references state that Roblox skinned meshes use a limited number of bone influences per vertex and that the root should not carry vertex weights. Current Creator Hub rigging requirements must be checked for the exact asset class before shipping.

A safe source-pipeline checklist:

- Limit influences per vertex to the current supported maximum in Blender.
- Normalise weights after limiting.
- Inspect shoulders, hips, joints, tails and other overlap areas where more than four bones might compete.
- Keep root weights empty where required.
- Apply scale/rotation and keep the rest pose stable before export.
- Inspect deformation using the same style of linear-blend deformation expected by the runtime; Blender-only deformation settings can hide problems that appear in Roblox.
- Keep socket bones even if they have no skin weights when the pipeline needs them; verify the importer's option for preserving zero-influence bones.
- Export a small calibration rig first and inspect the imported Bone hierarchy, rest frames and actual clip playback.

Weights are embedded in the mesh data. A bad weight map is not a small Studio property change; it usually needs a Blender edit and re-import. Do not replace a working asset without preserving the source and validating the candidate.

## 7. Blender automation and procedural asset scripts

The source Procedural Blender Assets folder contains scripts and worked examples for generating different stylised models and scenes. The source notes say these were reviewed/used with a specific Blender version, but that does not prove they run correctly in the current Android/Rustudio workflow or a different Blender version.

Before using any procedural script:

1. Read the entire script and every imported dependency.
2. Identify file writes, output folders, overwrites and any external paths.
3. Check Blender version and API compatibility.
4. Run only in a copied scratch project, never over the original working asset.
5. Inspect the generated object hierarchy, modifiers, materials, transforms, pivots and geometry.
6. Compare mesh/texture/part counts with the expected output.
7. Export one calibration asset and inspect it in a private test place.
8. Keep the original .blend and the resulting export separate.

No procedural Blender script from Dropbox has been executed in this integration batch. The examples are preserved as source references; they are not installed or treated as production-ready generators.

## 8. Chop A Tree asset-family standards

Use the following as implementation guidance once the visual/asset specification is approved:

### Tree species and biome kits
- Reuse shared geometry where the rarity/species specification allows it.
- Preserve each approved species' silhouette/readability.
- Do not invent missing Legendary/Mythical tree content or visual design.
- Keep repeated leaves/branches economical and avoid excessive transparent overdraw.
- Test from the main track because distant silhouette recognition is part of finding rare trees.

### Stumps, equipment and stations
- Ensure origin/pivot conventions make carry, drop, display and interaction code predictable.
- Keep decorative mesh collision off; define simple physical interaction bounds separately.
- Use a stable root/pivot that supports server-controlled movement and state transitions.
- Do not let visual model names or client attributes become proof of stump ownership or equipment stats.

### Future creatures/pets
- Use consistent family rigs if approved species share animations.
- Choose rigid, skinned or hybrid based on silhouette and deformation needs.
- Use the approved six rarity tiers only; do not fill open species/content tables from external sample projects.
- Keep cosmetic follower motion client-side when appropriate; authoritative pet ownership and buffs remain server-side.

## 9. Asset acceptance and regression checklist

### Geometry/render
- [ ] Individual meshes meet current official triangle/geometry specifications.
- [ ] Repeated meshes reuse canonical content and shared materials where appropriate.
- [ ] Texture/material count and memory have been measured.
- [ ] Draw calls and worst-view scene cost have been measured.
- [ ] Decorative collision and shadow settings have been reviewed.
- [ ] MeshPart dimensions and scale have been validated.

### Streaming/LOD
- [ ] RenderFidelity/SLIM behaviour reviewed on the actual place version.
- [ ] Streaming boundaries do not break plots, stations, biome navigation or delivery zones.
- [ ] Atomic models are used only where whole-model presence is required.
- [ ] Client scripts handle streamed-out/missing Instances.
- [ ] Spawn/respawn/teleport paths have been tested.

### Rig/animation
- [ ] Rig type choice is documented.
- [ ] Bone names, hierarchy, pivots, rest pose and roll are stable.
- [ ] Control rig is not accidentally exported as the deform rig.
- [ ] Skin weights are normalised and within supported influence limits.
- [ ] Required socket/zero-weight bones survive import.
- [ ] Calibration clip passes on every member of the rig family.
- [ ] Runtime Animator playback is checked in a scratch/test place.

### Procedural scripts
- [ ] Source script and dependencies reviewed before execution.
- [ ] Scratch .blend copy used.
- [ ] Output paths and overwrite behaviour verified.
- [ ] Blender version/API compatibility checked.
- [ ] Generated hierarchy/geometry inspected.
- [ ] Exported sample imported and checked in test place.

### Mobile performance
- [ ] Six-biome map profiled on baseline Android hardware.
- [ ] Worst-view scenes measured, not only average scenes.
- [ ] Frame time, memory, render stats and streaming effects recorded.
- [ ] No source-project rule-of-thumb budget treated as an official Roblox scene limit.

## 10. Current official platform references checked

- General mesh specifications: https://create.roblox.com/docs/art/modeling/specifications
- MeshPart reference: https://create.roblox.com/docs/reference/engine/classes/MeshPart
- RenderFidelity enum: https://create.roblox.com/docs/reference/engine/enums/RenderFidelity
- Instance streaming: https://create.roblox.com/docs/workspace/streaming
- AssetService:CreateMeshPartAsync: https://create.roblox.com/docs/reference/engine/classes/AssetService/CreateMeshPartAsync

Current Creator Hub confirms the 20,000-triangle per-mesh specification and the distance-based Automatic RenderFidelity thresholds. These are not a whole-scene triangle target. Streaming and LOD behaviour must be verified against the actual place's Workspace properties and model settings.

## 11. Source references reviewed

LihFolk Vault V2:

- Art Budgets - Triangles Draw Calls Memory.
- Level of Detail and Model Streaming.
- Blender Armature and Bone Roll Conventions.
- Creature Rig Conventions.
- Rigging in Blender.
- Weight Painting and Skinning for Roblox.
- Procedural Blender Assets Start Here.
- Mesh Optimization for Mobile.

Chop A Tree authority sources:

- Nugget Concept Master Guide v1.4.
- Current map feasibility/launch-six estimate.
- Content Registry.
- Phase 1 Core Vertical Slice Implementation Plan.
- Current asset acceptance and mobile performance requirements.

## 12. Evidence limitations

- No Blender script was run.
- No .blend, FBX or GLB asset was created, changed, imported or replaced.
- No rig was authored or modified.
- No animation was published.
- No six-biome real-device performance test was run in this batch.
- Source budget numbers beyond official per-mesh requirements are heuristics/measurements from another project, not approved Chop A Tree constants.
- This document establishes a safe pipeline and acceptance criteria; it does not claim existing assets pass.
