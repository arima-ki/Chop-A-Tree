# Chop A Tree — World Asset, Animation, VFX, Audio and Mobile Integration Standard

**Date:** 2026-12-26  
**Source:** Original Chop A Tree-specific application of owner-provided LihFolk Vault V2 references.  
**Design authority:** Nugget Concept Master Guide v1.4 and latest owner-approved decisions.  
**Implementation state:** This is an integration standard, not evidence that the models, animations, VFX, audio or world have been integrated or tested.

## 1. Purpose and boundaries

This standard turns modelling/import, collision, animation, VFX, audio and mobile-performance guidance into a repeatable acceptance pipeline for Chop A Tree.

Current high-priority world scope is the lobby, exactly six biome groups and six plots. Gameplay systems must bind to the modelers' agreed names, attributes, folders, pivots and interaction points. A model existing in Dropbox or being imported into Rustudio does not prove it is correctly scaled, collision-safe, performant or ready for gameplay.

Keep three stages separate:

1. **Asset production:** model/rig/animation/VFX/audio is authored and exported.
2. **Integration:** the asset is imported, owned by the correct experience owner, placed and wired to code.
3. **Verification:** the integrated asset works in representative runtime scenes and on the target mobile hardware.

Do not skip from export directly to “done”.

## 2. World and map acceptance

### 2.1 Required world groups

The launch world contract is:

- One lobby/safe zone.
- One clearly defined biome entrance strip.
- Six ordered biome areas: Mossroot Glade, Emberleaf Woods, Sunscar Dunes, Glimmervault, Moonwhisper Grove, Seraph Haven.
- Exactly six fixed plots, Plot_01 through Plot_06, one owner per plot.
- The required delivery boundary and future interaction points defined by the Master Guide and implementation plan.

Gameplay code must not guess positions from a generic baseplate or screenshot. Use an agreed world interface: CollectionService tags, explicit folders, attributes and/or named boundary volumes. The owner/modeler and gameplay engineer must agree the contract before coding against it.

### 2.2 Import preflight

Before accepting a map or major asset batch, inspect:

- Hierarchy and instance count.
- Model/part names and uniqueness.
- World scale against character height and movement.
- Pivot/origin placement and forward direction.
- Anchoring and network ownership expectations.
- Collision fidelity and invisible colliders.
- CanCollide, CanTouch and CanQuery on visuals and colliders.
- Player clearance around paths, doors, stations, gates and plots.
- Lobby safe-zone and biome boundary definitions.
- Tree spawn regions and plot placement bounds.
- Streaming behaviour and visibility/culling.
- Texture/material count and memory.
- Mobile frame time in representative scenes.

For a large GLB/map import, do a reversible small sample before accepting the whole scene. Preserve the original source file. A successful import does not prove the map is ready.

### 2.3 Collision architecture

Default to **visual meshes that do not collide** and simple, anchored invisible colliders for walkable surfaces and interaction boundaries.

- Use simple primitive colliders wherever possible.
- Use Box collision for small props/debris, Hull for convex objects, and more expensive precise decomposition only where walkable detail requires it.
- Do not put precise collision on every decorative mesh.
- Set CanQuery false on decorations unless gameplay raycasts must hit them.
- Set CanTouch false on decorations unless touch events are intentional.
- Audit transparent parts that still collide; invisible geometry can become invisible walls.
- Keep visual meshes and collision geometry aligned as one assembly.
- Prefer fewer larger colliders over hundreds of tiny colliders.

Before and after a significant art pass, compare collision visualisation, ray-grid floor samples, paths, boundaries and all doorways/gates. Walk every important route in Studio. Test character and stump-carry clearance, not just an empty camera fly-through.

## 3. Blender modelling and export contract

### 3.1 Static props and environment kits

The source reference's Blender workflow recommends a consistent unit/pivot/naming convention:

- Apply object scale and rotation before export.
- Use a fixed stud/unit convention; the reference project's convention is 1 Blender unit = 1 stud. Validate the importer scale setting rather than compensating with arbitrary scaling in Studio.
- Put pivots/origins deliberately. For ordinary props, bottom-centre is often useful; special gameplay objects need a pivot matched to their interaction.
- Keep front/facing direction consistent across a kit.
- Check outward normals and non-manifold/internal/duplicate faces.
- Remove hidden/internal geometry and unused material slots.
- Apply/export modifiers intentionally; do not rely on an exporter default.
- Keep unique, stable mesh/object names if scripts or model assembly will look them up.
- Split parts that must move independently; join static objects when that reduces unnecessary instances without breaking material, pivot or collision requirements.
- Keep each mesh within current Roblox mesh limits. Recheck current official documentation rather than relying on a dated source note.

### 3.2 Format choice

Use the following as a starting rule, then confirm requirements for the actual rig and importer:

| Asset class | Preferred starting route | Reason |
|---|---|---|
| Static props, biome kits, shop/station models | GLB | Self-contained static mesh/material package and convenient review |
| Animated rigs / complex animation pipelines | FBX or GLB after calibration | Both can carry rig/animation data, but settings and importer behaviour differ |
| Large map source | GLB when the approved map pipeline requires it | Preserve the owner's selected source and test import options |

Never choose a format from habit alone. Maintain one small calibration asset for each export route and compare imported scale, pivot, materials, rig and animation against the source.

### 3.3 Rigged assets and animation export

Before exporting a rig:

- Apply scale and rotation on the armature and meshes.
- Confirm the rig root and rest pose.
- Check weights are normalised and limited to the platform's supported bone influences.
- Separate control bones from deform bones and export only what the target pipeline expects.
- Avoid accidental leaf bones in FBX.
- Use one armature per file unless a tested pipeline explicitly supports otherwise.
- Make sure clips begin at the expected time and have consistent naming.
- Decide deliberately whether modifiers, vertex colours, materials and textures are included.
- Preserve the source Blender file and exported interchange file.

For FBX, the source note identifies FBX Unit Scale as the documented scale-handling choice, with leaf bones disabled; animation simplification should be set carefully so fast impacts and contact frames are not softened. For GLB, modifier, vertex-colour, action, rest-pose and animation sampling settings must be explicit. Exporter option names change between Blender versions, so verify them in the installed version and official current docs.

Do not “fix” a 100x import-scale error by scaling the imported model in Studio. Correct the export/import unit chain and recalibrate; otherwise animation translations and offsets can remain wrong.

## 4. Chop A Tree animation integration

### 4.1 Core animation list

The current production asset registry calls for:

- Axe swing.
- Bat swing.
- Stump carry idle and walk.
- Hauling pose/loop.
- Ragdoll/fling presentation.
- Planting.
- Colossal event stages and collapse.

These are required asset categories, not proof that clips exist or are approved.

### 4.2 Animation event markers

Use animation markers to coordinate presentation with game events, for example:

- Axe contact / hit frame.
- Bat impact.
- Trail start/end.
- Footsteps.
- Carry pickup/drop cues where appropriate.
- Hauling loop event cues.

Markers are presentation timing signals. The server still validates hit cadence, target, range, ownership, damage and reward. A client marker must never be treated as proof that gameplay action happened.

The server's accepted gameplay event should drive authoritative state transition. The client may align local sound/trails to the animation marker for responsiveness, but a missed animation or late marker must not change game state.

### 4.3 Authoring and review checklist

- Animate against a clone of the actual in-game character/rig proportions.
- Block poses first, then spline/interpolate.
- Confirm all necessary tracks are keyed at key poses.
- Check arcs, silhouette, contacts and frame-by-frame transitions.
- Verify the hit moment is clearly readable and does not hide the stump or target.
- Avoid rotation flips from large joint turns; split large turns into smaller keys.
- For loops, check first/last pose continuity.
- Set priority, loop behaviour and playback speed deliberately.
- Keep the source animation project and exported clip.
- Verify animation ownership/permissions under the experience owner.
- Save and publish animation assets only under the approved asset workflow; asset publish is separate from game-place publishing.

### 4.4 Runtime ownership

Keep game logic and presentation separated:

- Server decides whether an axe/bat action is valid.
- Server applies damage, stump state, cooldown and reward effects.
- Client animates local character feedback and local presentation.
- Replicated character animation is for visible presentation, not a trust boundary.
- Animation cleanup must handle respawn, character removal, tool unequip and player departure.

## 5. VFX system standard

Effects must clarify gameplay events, not obscure them.

### 5.1 Effect design

For each major effect, define a layer/phase table before implementation:

- Start/readability cue.
- Main impact or hot frame.
- Secondary debris/sparks/trails.
- Dissipation.
- Cleanup/pooling.

Use directional effects for directional actions. An axe or bat impact should communicate swing direction and hit point; random radial particles can make an attack hard to read.

Keep one system responsible for each visual beat. If animation, VFX and sound all produce the same impact independently, they can drift or duplicate. Give each event an owner and coordinate it through one presentation event.

### 5.2 Mobile and multiplayer budgets

- Build client-rendered, pooled effect templates where possible.
- Reuse emitters/parts instead of repeatedly creating and destroying large numbers of Instances.
- Keep effect lifetime and active counts bounded.
- Cull distant and off-screen effects.
- Reduce effects for onlookers and on low quality tiers.
- Preload required textures/assets under the correct owner.
- Keep the tree/stump/target and gameplay UI readable through the effect.
- Test daylight and dark biomes, close and far camera distances, one player and a full six-player scene.

Do not merely lower particle rate on a heavy effect and call it mobile-ready. Remove expensive overdraw layers and unnecessary lights/emitters at lower tiers while retaining the key gameplay cue.

The source VFX notes recommend a small number of purposeful layers, a readable bright core/edge with contrast, a short decisive impact phase and explicit screen-space/active-effect budgets. Treat sample budgets as starting points, not approved constants.

## 6. Audio system standard

### 6.1 Approved cue inventory

The current content registry lists:

- Chop hit and tree fall.
- Stump pickup and bat swing/hit.
- Fling.
- Lobby entry / automatic stump storage.
- Seed conversion tick and plant.
- Income tick and purchase.
- Four weather stings.
- Spectacle horn and Colossal stage cues.
- Discovery chime and HUD taps.
- Map background audio.

The approved cue list does not mean audio files, rights evidence, asset IDs, final mix levels or runtime integration are complete.

### 6.2 Who plays the sound

Use the sound's intended audience:

- Local feedback such as the player's own swing, hit confirmation and UI tap should normally play locally for that player.
- Sparse world events that everyone should hear may be triggered by the server and replicated.
- Other players' action sounds may be played locally at lower volume for observers when the gameplay/presentation contract requires it.

Do not broadcast every player's UI or swing feedback to every client. It increases network traffic and makes crowded sessions noisy.

The source reference describes SoundService:PlayLocalSound() for local playback and SoundGroup assignment for mixing; verify current API behaviour before writing the final audio controller.

### 6.3 Mixing and preload

- Create an explicit mixer-bus structure (for example Master > SFX > World/Player/UI/Music).
- Assign sounds through the SoundGroup property; do not assume parenting a Sound under a SoundGroup automatically routes it.
- Preload important one-shot sounds before they are first needed.
- Use pooled one-shot sources where appropriate.
- Level assets consistently and set priority/distance behaviour.
- Confirm asset permissions under the experience owner.
- Test on a real device and with multiple players.

Do not use a sound ID in production just because it plays in a local Studio session. Asset ownership/permissions must be checked in the actual experience context.

## 7. Mobile acceptance standard

The game's baseline target is the Infinix Smart 9, with a minimum target of 30 FPS during representative gameplay, as recorded in the Phase 1 plan.

A Studio Device Simulator is useful for screen fit and touch-input review; it does not measure phone thermals, memory pressure or real-device frame time.

### 7.1 Required test scenes

- Lobby with six players.
- Each biome with its trees and effects.
- Several simultaneous tree chops and falls.
- Multiple carried stumps and bat interactions.
- Plots with planted trees and income activity.
- Shop/index/inventory UI open during active gameplay.
- Pets/effects only after the relevant content is approved and integrated.
- A dense six-player scene with weather/spectacle effects if those are in scope.

### 7.2 Measurement rules

Record:

- Device model and OS.
- Graphics setting.
- Player count.
- Scene and duration.
- Average FPS and frame-time spikes, where measurable.
- Memory use and worst-case peak.
- Join/stream-in experience.
- Any touch/UI defects.
- Whether the phone was thermally warmed (source guide recommends a 15-minute soak for meaningful testing).

A short clean Studio session is not a performance pass. Use real hardware, repeatable scenes and fresh measurements.

### 7.3 Touch/UI quality

For each relevant screen, check safe areas, readable text, touch-target size, spacing, overlap, scrolling and orientation changes. The source note provides example thresholds (such as 44 px targets and 8 px gaps); use them as review references and validate them against the final responsive layout and Roblox platform guidance.

## 8. Integration acceptance checklist

### World/import

- [ ] Original map/source asset archived.
- [ ] Import scale/pivot/facing verified on a calibration sample.
- [ ] Model hierarchy and script-facing names agreed.
- [ ] Exactly six plots and six biome groups verified.
- [ ] Lobby, entrance strip, biome boundaries and delivery zone verified.
- [ ] Collision visualisation reviewed and invisible collider behaviour tested.
- [ ] Streaming and mobile memory checked.

### Animation

- [ ] Each required animation category has an identified source file and asset ID.
- [ ] Correct rig and character proportions used.
- [ ] Marker table documented.
- [ ] Hit marker is presentation-only; server event validates gameplay.
- [ ] Respawn/unequip/player-leave cleanup verified.
- [ ] Animation ownership/permissions verified.

### VFX/audio

- [ ] Each effect/sound has one clear event owner.
- [ ] Effect phases, active counts, lifetime and low-quality variant documented.
- [ ] Local feedback is not needlessly broadcast.
- [ ] Textures/sounds preloaded where needed.
- [ ] Asset permissions verified under the game owner.
- [ ] Readability and mix tested in a full six-player scene.

### Mobile

- [ ] Real-device test completed.
- [ ] Baseline scene and device recorded.
- [ ] 30 FPS target checked in representative scenes.
- [ ] UI safe area and touch usability checked.
- [ ] 15-minute soak included for release-oriented performance evidence.
- [ ] Memory and worst-case effect load recorded.

## 9. Source references used

LihFolk Vault V2:

- Animation Start Here.
- Animation Editor Workflow.
- VFX Design Playbook.
- Sound Fundamentals.
- Mobile and Low-End Optimization.
- Collision and Physics Geometry.
- Exporting and Validating Models for Roblox.
- Exporting FBX vs GLB.

Chop A Tree authority sources:

- Nugget Concept Master Guide v1.4.
- Content Registry.
- Phase 1 Core Vertical Slice Implementation Plan.
- Current map/import inventory and asset acceptance records.

## 10. Evidence limitations

- No model, map, animation, VFX or sound asset was created, moved, imported or replaced in this documentation task.
- No Blender script/export pipeline was executed.
- No animation asset was published.
- No Studio collision or mobile performance test was run.
- API and importer details in source notes are dated; verify current official documentation and installed-version behaviour before implementation.
- This document defines acceptance criteria; it does not claim the current game passes them.
