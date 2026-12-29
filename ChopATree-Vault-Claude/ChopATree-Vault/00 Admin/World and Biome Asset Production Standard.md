---
title: World and Biome Asset Production Standard
tags: [worldbuilding, environment-art, modelling, terrain, performance, mobile]
created: 2026-12-25
updated: 2026-12-28
status: active-guidance
authority: Nugget Concept Master Guide v1.5; D71 clean-Blender map-source reset; owner-approved Modeler Handoff v1.7
---

# World and Biome Asset Production Standard

## Purpose

This standard applies to the lobby, six biome areas, vegetation, landmarks, structures, terrain, gates and environmental props in Steal a Stump. It adapts useful external world-building and modelling lessons into project-specific acceptance rules.

It does not approve a new map layout, biome theme, building, visual style or gameplay feature. The Master Guide and owner decisions remain authoritative.

## 1. Biome identity brief

Every biome must have a concise, versioned brief before major asset production:

- One sentence describing its identity.
- One dominant silhouette family and one accent shape family.
- One primary accent hue, supported by a controlled palette.
- One hero landmark visible from its main approach/gate.
- Material and surface rules.
- Lighting, atmosphere, sky and ambient audio profile.
- Foliage/prop scale and shape bias.
- A "not this" list to prevent adjacent biomes from becoming visually interchangeable.
- Intended player camera distance and mobile readability requirements.

A biome must remain distinguishable in a screenshot reduced to gameplay size, in grayscale and at low graphics quality. Do not rely on hue alone.

## 2. World construction order

Build in reversible passes:

1. **Layout/blockout:** playable paths, spawn points, gates, stations, boundaries, sightlines and player movement.
2. **Primary forms:** large terrain shapes, cliff masses, biome silhouettes and landmarks.
3. **Composition:** spawn/gate framing, negative space, focal hierarchy and sightline control.
4. **Medium props:** trees, rocks, structures and set dressing.
5. **Small details:** trims, decals, particles, decorative lights and ambient elements.

Playtest the blockout on a real phone before spending time on high-detail assets. Do not use decoration to hide a path, scale or flow problem.

## 3. Lobby and player flow
## 4. Six-plot footprint and expansion envelope (D34-D38, D69-D70)

The world blockout must reserve the **fully expanded footprint** for all six player plots before terrain, decoration or detailed biome dressing is finalized. Each plot is a permanent player-owned area; the six plot identities remain `Plot_01` through `Plot_06`, with one player per plot and no seventh/eighth plot.

### Expansion cost reference (D70 calculated candidate)

The eight capacity upgrades currently have these proposed coin prices. They are a map/modeler planning reference so the intended progression can be represented in the handoff; they do not authorize a purchase UI, purchase transaction or live economy change.

| Upgrade | Capacity | Candidate price (coins) |
|---:|---:|---:|
| 1 | 8 → 12 | 240,000 |
| 2 | 12 → 16 | 240,000 |
| 3 | 16 → 20 | 90,000,000 |
| 4 | 20 → 24 | 110,000,000 |
| 5 | 24 → 28 | 23,000,000,000 |
| 6 | 28 → 32 | 4,100,000,000,000 |
| 7 | 32 → 36 | 700,000,000,000,000 |
| 8 | 36 → 40 | 790,000,000,000,000 |

Total for all eight: **1,494,123,200,480,000 coins**. These prices are calculated candidates pending owner confirmation; purchase handling remains deferred. The physical expansion sequence is independent of price and does not require a fixed waiting period, Robux skip or rebirth.

### Capacity states the physical layout must support

Each plot starts with 8 planted-tree positions and receives eight sequential expansions of +4 positions. The final plot must support 40 planted trees without moving into another player's plot, a public path, a station approach, a biome gate or any shared circulation space.

| State | Capacity | Spatial requirement |
|---|---:|---|
| Initial | 8 | Complete starting planting area |
| Expansion 1 | 12 | Reserve room for 4 additional trees |
| Expansion 2 | 16 | Reserve room for 4 additional trees |
| Expansion 3 | 20 | Reserve room for 4 additional trees |
| Expansion 4 | 24 | Reserve room for 4 additional trees |
| Expansion 5 | 28 | Reserve room for 4 additional trees |
| Expansion 6 | 32 | Reserve room for 4 additional trees |
| Expansion 7 | 36 | Reserve room for 4 additional trees |
| Expansion 8 | 40 | Final maximum footprint; no later expansion assumed |

The eight expansions are logical capacity steps, **not a prescribed shape or a claim that the plot must grow in a particular direction**. The map/modeler must propose a coherent physical arrangement for the four newly available planting positions at each step. Prefer a planned, readable sequence of adjoining expansion modules rather than scattered isolated pockets. The exact direction, shape, dimensions, tree spacing and expansion presentation remain OPEN until checked against the new clean Blender blockout, supplied gameplay-tree bounds and owner-approved modeler layout. Neither retired GLB may be used as a measurement source.

### Separation between neighboring plots

- Reserve each plot's complete 40-tree envelope inside its own allocated land parcel from the beginning of the world blockout.
- Keep a deliberate, continuous separation zone between neighboring plot envelopes. Do not count that separation zone as planting capacity and do not consume it as a shortcut for later upgrades.
- Do not allow any expansion state to cross the plot ownership boundary or overlap a neighboring plot's maximum envelope.
- Keep player circulation, service access and any required station approach outside the maximum planted-tree footprint. Do not place shared paths or required interactables in land that a later expansion needs.
- Check the gap between **every adjacent pair** of plots at the narrowest point, including corners and rotated boundaries. The minimum usable gap is a measured map decision, not an invented stud value.
- If the supplied map cannot fit six independent maximum envelopes plus safe separation and circulation, report the conflict for owner/modeler review. Do not silently shrink the 40-tree target, overlap plots or move the six fixed plot identities.

### Geometry and measurement handoff

Before accepting the plot blockout, record for each `Plot_01`–`Plot_06`: plot origin/pivot, orientation, starting planting region, each of the eight expansion modules, final 40-tree envelope, boundary polygon/volume, nearest-neighbor gap, path/station clearances and usable ground surface. Use measured model bounds and actual candidate tree footprints, including rotated footprints; a decorative model bounding box is not automatically a valid planting surface. The server's planting bounds must match the intended plantable ground, with a dedicated invisible bounds volume supplied by the owner/modeler if needed.

Show the six plots in both starting and fully expanded states in the modeler handoff. The final-state check must include 6 × 40 = **240 potential planted-tree positions** across the server, plus player movement and required interactions. This is a worst-case design capacity, not a claim that all 240 trees are currently implemented or measured in performance tests.

**No exact stud spacing is approved by this section.** Derive it from the new owner-approved Blender blockout, supplied tree model bounds, player/avatar clearance, path widths and measured collision. Do not reuse dimensions or coordinates from the retired GLBs. Record the proposed dimensions and get owner approval before treating them as final visual-layout decisions.


- Spawn should face a clear centrepiece or immediately understandable next action.
- Keep the main route to exits and approved stations obvious.
- Do not place decorative clutter in front of prompts, gates, signs, stations or spawn points.
- Test every ProximityPrompt from realistic standing positions and with actual touch controls.
- Separate first-time flow from veteran return flow where the approved layout permits.
- Avoid long empty walks. Measure actual route time on a phone.
- Safe zones, respawn flow and out-of-bounds recovery must be enforced by the server, not inferred from client-only visual effects.

## 4. Modular asset construction

Group assets by how they will be reused, swapped, collided with and budgeted.

- Establish shared scale references and consistent bottom-centre or explicitly documented pivots.
- Repeated trees, rocks and props should be built once, imported once and cloned.
- Do not re-import the same asset for every instance.
- Keep decorative mesh and collision geometry separate where useful.
- Split assets when materials, movement, glow, collision or streaming behaviour must differ.
- Keep preview cameras, lights, floors and render-only objects out of production exports.
- Retain source .blend files and scripts; exported Roblox meshes are generated outputs.
- Record asset name/key, source file/version, export settings, scale, pivot, rig, material list, upload ID and review status.

A successful export or import does not prove that the model is production-ready.

## 5. Geometry, materials and texture budgets

For each asset class, record its expected camera distance, triangle budget, unique mesh contribution, material count, texture sizes, shadow usage and collision needs.

- Spend geometry on silhouette and focal features, not hidden/internal faces or tiny details that are invisible at play distance.
- Avoid creating a unique mesh/material/texture for every repeated prop.
- Prefer shared trim sheets, atlases, tints and reusable MaterialVariants where they match the style.
- Keep visual meshes non-colliding unless players or gameplay explicitly need to interact with them.
- Use simple Parts/primitive collision for ordinary floors, paths and large blockers.
- Use complex collision only where its measured gameplay benefit justifies the physics cost.
- Set RenderFidelity intentionally; default to the cheaper appropriate mode unless a specific visual requirement is documented.
- Avoid unnecessary casts-shadows, local light shadows, Neon surfaces and stacked transparent decals.
- Check texture memory and worst-case camera views on target mobile hardware.

Triangle count alone is not a performance budget. Track unique meshes, draw calls/material variety, transparency overdraw, texture memory, physics and instance count.

## 6. Terrain safety

Before any significant terrain pass:

1. Identify the exact region and intended edits.
2. Take and name a TerrainRegion snapshot.
3. Keep the edit scoped to the smallest suitable region.
4. Chunk large reads/writes where required.
5. Verify changed materials, surfaces and props afterwards.
6. Keep a restoration plan.

Never use shared Studio Undo as the primary terrain recovery method. Do not recolour a shared base terrain material to make one biome different; that can change every area using the same material.

Ground props using terrain-only raycasts and appropriate multi-point footprint checks. Do not allow foliage, decorative props or other assets to become accidental ground targets.

## 7. Foliage and scatter

- Use reproducible seeds for procedural or semi-procedural placement.
- Avoid uniform random placement that produces obvious clumps and holes.
- Use spacing/keep-out rules around gates, paths, prompts, stations, landmarks and spawn areas.
- Tree pivots should be at the trunk base.
- Canopies and decorative leaves should not collide with players.
- Grounding raycasts should ignore props and target terrain/approved ground.
- Vary scale, yaw and tilt within a documented biome rule rather than making every copy identical.
- Avoid expensive stacked transparent cards on mobile; use suitable meshes or fewer layered effects.
- Cosmetic wind/sway belongs on the client and must be distance-limited.

## 8. Streaming and biome transitions

- Choose StreamingEnabled and model streaming behaviour deliberately for the target world size and device memory.
- Use Atomic streaming for structures that must appear together; reserve Persistent for genuinely essential objects.
- Do not make all map content persistent.
- Keep gameplay scripts safe when distant instances stream out; use server-owned state and tags/attributes rather than assuming a client always has every object.
- Avoid revealing enemies, rewards or large portions of the next biome before the intended transition.
- Conceal streaming edges with terrain, haze, walls, vegetation or designed transition spaces.
- Before server-moving a player to a location, request destination streaming where required and handle timeout/failure.
- Test stream-out and stream-in while the player moves, respawns and interacts with nearby objects.

## 9. Collision and interaction audit

Every environment asset must state whether it is:

- Visual only.
- Walkable/standable.
- A blocker.
- An interaction target.
- A gameplay hazard.
- A server-owned physics object.

For decorative assets, disable unnecessary collision/touch/query and shadows. Check transparent parts for accidental collision. Keep collision groups documented and assigned consistently. The relevant Roblox API names must be checked against current official documentation before changing collision-group setup.

Walk the whole route on a phone and verify no snagging, invisible walls, blocked prompts, false floor, or camera clipping.

## 10. Lighting, atmosphere and audio

- Lock a common lighting baseline before tuning individual biomes.
- Use controlled per-biome profiles, not a collection of scripts competing to write the same Lighting properties.
- Apply client-side presentation profiles while server-owned biome membership determines which profile is appropriate.
- Transition strong changes out of view where possible.
- Keep hero/objective visibility ahead of decorative glow.
- Use atmosphere intentionally to disguise distance/streaming boundaries without making gameplay information unreadable.
- Spatial audio and ambience are presentation; they must not decide gameplay state.
- Preview scripts must restore original Lighting/Atmosphere values exactly.

## 11. Required asset acceptance checklist

Before accepting a world or biome asset:

- [ ] Matches the approved biome brief and current style references.
- [ ] Silhouette and focal feature read at actual Roblox camera distance.
- [ ] Scale checked against player/avatar references.
- [ ] Pivot/origin and forward direction verified.
- [ ] Meshes/materials/textures within assigned budgets.
- [ ] Hidden geometry removed where safe.
- [ ] Collision is simple and intentional.
- [ ] CanTouch/CanQuery/shadow settings are intentional.
- [ ] No unreviewed scripts or external asset dependencies.
- [ ] Streaming and placement checked.
- [ ] Tested in-game at low mobile quality on a real phone.
- [ ] No prompt, gate, path, spawn or landmark obstruction.
- [ ] Source file, export settings and returned asset ID recorded.
- [ ] Rollback/replacement path documented.

## 12. Steal a Stump boundaries

- Current world scope remains the approved lobby and six biome areas.
- No additional plot/biome count or new gameplay feature is introduced by this standard.
- Do not change the Master Guide's visual decisions without owner approval.
- Do not import, replace or delete external assets without source/licence review and a reversible integration plan.
- Do not modify the live production place, publish, or change production settings without explicit approval.
- Asset work must be coordinated with current Claude/ChatGPT ownership to avoid overwriting another agent's source or place changes.

## Source note

Original Steal a Stump-specific synthesis of the owner-supplied references on world building, terrain, materials, modular kits, foliage, collision, streaming, mobile art budgets and environment composition. Any version-sensitive Roblox API claim must be checked against current official documentation.


## 13. Contributor and third-party asset handoff

For any model, rig, animation, VFX, SFX, texture, code library or environment asset supplied by an outside contributor:

- Write a bounded brief before work begins: intended use, style references, required files, excluded work, scale/pivot/rig requirements, performance budget, review criteria, delivery dates and revision count.
- Record who created the work, who uploaded it, its source project/file, version/hash, export settings, Roblox asset IDs and all dependencies.
- Require editable source files where the agreed deliverable includes them (for example, .blend plus exported FBX/GLB, texture sources, animation source and sound masters).
- Record the ownership or licence permission that allows the experience to use, modify, upload, maintain and publish the work. Do not assume payment or upload access alone transfers every right.
- Review third-party models and plugins for scripts, hidden dependencies, copied content and unapproved asset IDs before integration.
- Contributors work in a separate copy or exchange source files. Do not give a contractor access to the live production place merely to deliver a model.
- Grant the minimum group/Team Create permissions needed for the task, then remove them when the task ends.
- Test the delivered source and exported asset against the project's scale, pivot, collision, rig, material, mobile and acceptance requirements before payment/acceptance is marked complete.
- Preserve the source and delivery manifest so the asset can be rebuilt or replaced later.

For any paid work, revenue share, licence agreement, ownership transfer or external purchase, use a written agreement and involve the owner's parent/guardian and a qualified professional as appropriate to local law. This is a production safeguard, not legal advice.


## 14. Material pipeline and surface budget

Choose the project's material approach before importing large asset batches. The intended style should remain consistent across lobby, six biomes, trees, pets, axes and props.

- Prefer a coherent stylised/flat or selectively stylised-PBR approach that matches the approved art direction. Do not switch to realistic PBR solely because an external asset pack uses it.
- Create one shared material/variant library. New variants require an identifiable visual need; do not create one unique material for every prop.
- A useful initial target is a small library (roughly 15–30 shared variants), then measure unique material count and actual rendering cost in-game. This is an initial planning target, not an engine limit.
- Choose the base Roblox material for its gameplay physics and sound behaviour before applying a visual MaterialVariant. Changing the visual material must not silently change footstep or collision behaviour.
- Use only the maps an asset needs. A small stylised prop may need flat colour/vertex colour only; do not add normal/metal/roughness maps without a visible benefit at game camera distance.
- Reuse trim sheets, atlases and tileable material sets for repeated surfaces. Every map in a tiling set must tile, and tiling needs to be checked over a larger repeated area.
- As an initial mobile budget, evaluate terrain/material maps around 512px and object maps around 1024px or lower, then reduce when the camera cannot reveal the extra detail. These are workflow starting points, not universal platform limits.
- Keep patterns and surface detail large enough to read on a phone. Remove details that collapse into visual noise at normal gameplay distance.
- Baked AO and lighting can improve stylised assets, but strong baked shadows will fight dynamic lighting. Use moderate AO only after testing in the real game lighting; bake directional light only in fully controlled/static conditions.
- Use a neutral look-dev scene that matches Roblox's colour and lighting pipeline, but the final sign-off must happen in the actual experience. Blender/viewport beauty renders do not prove correct Roblox appearance.
- Maintain a material manifest with name, base Roblox material, map list, tile scale, colour profile, usage class, source/licence and asset references.

Acceptance checks:
- [ ] Material approach matches the approved visual style.
- [ ] Shared material library is used; unnecessary unique variants removed.
- [ ] Terrain and props use only necessary maps and measured texture sizes.
- [ ] Material base physics/sound behaviour is intentional.
- [ ] Trim/tiling seams and colour transitions checked over repeated surfaces.
- [ ] Baked AO/light does not fight the game's actual Lighting.
- [ ] All six biome palettes are distinguishable but still belong to one coherent game.
- [ ] Mobile camera check completed at low graphics quality.

