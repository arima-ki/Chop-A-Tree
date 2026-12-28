# Chop A Tree — Animation Runtime, Timing, Markers and Asset Permissions Standard

**Date:** 2026-12-26  
**Type:** Original Chop A Tree-specific application of owner-provided animation references.  
**Design authority:** Nugget Concept Master Guide v1.4 and current approved asset/content specifications.  
**Implementation state:** Engineering guide only. No animation asset was created, uploaded, published or tested in this batch.

## 1. Purpose

This guide maps Roblox's animation runtime to Chop A Tree's presentation systems. It focuses on reliable playback, timing, track ownership, marker use, cleanup, asset permissions and performance.

Treat animation as **presentation of an approved game state**. The animation must not decide whether the server accepts a gameplay action, grants an item, stores a stump or changes progression.

## 2. Animator ownership and rig structure

### 2.1 One Animator per rig

An Animator drives the joints of the rig it belongs to. Use one authoritative Animator for each animated rig. Multiple Animators trying to write the same rig create competing transforms and unpredictable results.

For player characters, Roblox creates an Animator beneath the Humanoid. Do not create a second client-only Animator for that character.

For non-player models and other animated objects:
- Use an AnimationController where a Humanoid is not needed.
- Use an Animator beneath the AnimationController.
- If the animation must replicate to other clients, ensure the Animator is created and replicated by the server, and start the track from the server for non-player rigs.
- Do not rely on a client-created Animator for replicated playback.

Current Roblox documentation:
- Animator: https://create.roblox.com/docs/reference/engine/classes/Animator
- AnimationController: https://create.roblox.com/docs/reference/engine/classes/AnimationController
- Animation: https://create.roblox.com/docs/reference/engine/classes/Animation

### 2.2 Nested rigs

Some models may contain multiple independently animated rigs. Treat each Animator as the owner of its own rig. A traversal or controller that searches for joints must not accidentally process the joints of a nested model that has its own Animator.

### 2.3 Keep the rig contract stable

For a rig family, keep:
- Stable joint/bone names.
- Stable hierarchy.
- Consistent rest pose and bone orientation.
- Consistent pivots and attachment points.
- An agreed root and forward direction.

A clip can load successfully and still fail visually if the clip's joint names or rest frames no longer match the imported rig.

## 3. Loading and reusing animation tracks

### 3.1 Load once, reuse the track

Animator:LoadAnimation returns an AnimationTrack. Do not call it every time the player uses the same animation. Repeated loads create more track instances and can cause excess memory/track counts.

Use a track cache scoped to the Animator/character:
- Load required tracks when the character or rig becomes ready.
- Reuse the cached track for later playback.
- Clear the cache when that character/rig is destroyed or replaced.
- Do not share one track object between unrelated Animators.

### 3.2 Handle animation loading delay

LoadAnimation returns before the asset is necessarily downloaded. Until it finishes loading, AnimationTrack.Length can be zero.

Therefore:
- Do not divide by Length immediately after loading.
- Do not use Length == 0 to mean “this is a zero-length clip”.
- Preload important clips during an appropriate setup stage, not at the exact moment the player first needs them.
- If a system waits for clip readiness, use a bounded timeout and a fallback path.
- Keep critical gameplay timing in server-owned data rather than relying on a marker that cannot fire before the asset loads.

Current API reference:
https://create.roblox.com/docs/reference/engine/classes/AnimationTrack

### 3.3 Stop versus Ended

Stopped fires when the track stops playing, including when Stop is called. The track may still be affecting the rig while its fade-out completes.

Ended fires after the track no longer affects the rig and its fade-out has completed.

Use:
- Stopped for “playback has stopped” logic.
- Ended for cleanup that must wait until the animation has finished affecting the rig.

Always disconnect marker/event listeners and destroy temporary presentation objects when their owning track/character is finished.

## 4. Priority, blending and layering

Animation priority and weights determine how overlapping tracks combine.

For each rig family, document:
- Which track controls the base locomotion state.
- Which track is allowed to override upper-body or secondary motion.
- Which effects are additive/procedural, if any.
- Which joints a partial track is allowed to affect.
- The expected fade-in/fade-out behaviour.

Avoid two tracks of similar priority and weight driving the same joint unless that blend is intentional. A partial animation that keys too many joints can override locomotion and make the character appear to slide or freeze.

Use priorities consistently across the project. Do not let each UI or character script invent its own priority conventions.

## 5. Animation markers: presentation, not authority

Markers are useful for timing local presentation such as:
- Footstep sounds and dust.
- Carry pickup/drop sound cues.
- Planting visuals.
- Tree growth slice or canopy presentation cues.
- UI reveal moments.
- Weather and event-stage sounds/effects.

A marker can arrive after its nominal time because the Animator advances in discrete steps or may be throttled. A track can also be unloaded or stopped before a marker would fire.

Therefore:
- Never use a client animation marker as proof that a gameplay action happened.
- Never let a client marker award coins, create inventory, change stump ownership or decide eligibility.
- Let the server accept the gameplay event and update game state.
- Let the client use markers to align cosmetic sound/VFX with the animation.
- Provide a fallback for first-play asset loading where important visual feedback is needed.
- Keep marker names stable and documented because renaming a marker can silently break listeners.
- Attach marker listeners once per track object, not on every Play call.

If a gameplay system requires timing that cannot wait for the downloaded clip, keep that timing in a server-owned data definition and use the clip only for presentation. This prevents delayed loading from changing gameplay outcomes.

## 6. Frame order and procedural animation

The current RunService API exposes PreRender, PreAnimation, PreSimulation, PostSimulation and Heartbeat.

A simplified client frame sequence is:

1. PreRender: last visual updates before the frame is drawn.
2. PreAnimation: final opportunity to adjust tracks before Animator evaluation.
3. Animator evaluation: updates animation time, samples clips and writes joint transforms.
4. PreSimulation: runs after animation evaluation and before physics.
5. Physics simulation.
6. PostSimulation and Heartbeat.

Use the correct phase:
- Use PreAnimation when you need to adjust track state before the Animator updates.
- Use PreSimulation for a procedural transform layer that must be composed after the Animator's pose is written.
- Use PreRender sparingly for local visual work that must be ready before drawing.
- Do not perform expensive scene scans or allocations every frame.

If you compose procedural motion onto a joint, always compose from a known base pose. Blindly multiplying onto the joint's previous Transform can cause offsets to accumulate when animation evaluation is throttled or skipped.

Use Animator.EvaluationThrottled to avoid assuming every rig receives a fresh animation evaluation every frame. Do not disable animation LOD/throttling globally just to make one distant rig look perfect.

Current API reference:
https://create.roblox.com/docs/reference/engine/classes/RunService

## 7. Chop A Tree animation integration

Use a shared animation contract for these non-combat presentation categories:

| Presentation | Owner | Important constraints |
|---|---|---|
| Stump carry idle/walk | Character animation controller | Must not decide whether the player owns the stump |
| Hauling pose/loop | Character/station presentation | Must not change the fixed one-second haul interval |
| Planting | Character/local presentation | Server validates plot ownership and specimen before the plant transition |
| Tree growth | Tree presentation controller | Server owns growth amount/state; client renders the correct layers |
| Creature/pet idle/follow, when approved | Client cosmetic renderer | Server owns pet identity/equip state; do not create physics-heavy follower rigs |
| Colossal event stages/collapse | Event presentation controller | Server owns event state and timing |
| UI card/panel animation | Client UI controller | Must respect reduced-motion and interruption rules |

The asset categories above reflect the game specification. They do not prove those clips or controllers are currently implemented.

### 7.1 Tree growth presentation — D77 supersedes previous notes

**SUPERSEDED BY OWNER DECISION D77 (2026-12-29):** This earlier knowledge-application note was written for the former bottom-to-top layered-slice design and is not an active Chop A Tree requirement. The current design uses a Pre-planted Seed stage; successful Watering Pot use locks mutations/current size luck, rolls size once and immediately starts growth. The server owns the stage, mutation set, time-based luck and size result; the client presents the server-confirmed result. Do not implement slice counts, bottom-up chunk progression or a top-to-bottom substitute. See the active Master Guide and Field 05.

Animation timing should not control the saved growth amount. A missed frame or late join must still render the correct final tree appearance from current server state.

### 7.2 Carry and hauling

The server owns the stump state and hauling interval. The animation is a visual representation of the current state.

- A Carry animation should start only when server-authoritative state says the player is carrying.
- A Drop/Store transition should stop or change the visual track based on the server result.
- The hauling loop must not shorten or lengthen the approved fixed cycle.
- On respawn/disconnect, cleanup the tracks and return the character to the correct default state.

## 8. Asset permissions and experience ownership

An animation asset must be usable by the experience that loads it.

Before using an animation in the game:
- Confirm the asset creator/owner.
- Confirm the experience or group has permission.
- Check the exact universe/experience where the animation will run.
- Test from a fresh Studio session with the correct account/group permissions.
- Check Output if a track remains unloaded or Length stays zero.
- Do not assume a locally playable animation is automatically permitted in a published experience.
- Keep animation source files and published asset IDs documented in the asset registry.

Animation asset permission changes are separate from publishing the game place. Do not grant broad experience access or publish new animation assets without following the approved asset workflow.

Official reference:
https://create.roblox.com/docs/animation

## 9. Performance and cleanup

- Cache tracks rather than loading the same Animation repeatedly.
- Keep one Animator per rig.
- Limit the number of simultaneously active tracks.
- Avoid forced full-fidelity evaluation for distant cosmetic rigs.
- Avoid per-frame allocations and full descendant scans.
- Use stable, bounded event connections.
- Clean up on CharacterRemoving, PlayerRemoving, rig replacement and feature disable.
- Test with all expected players and visible rigs, not only one local character.

## 10. Verification checklist

- [ ] Player character uses the server-created Animator.
- [ ] Non-player rigs use a server-created Animator when playback must replicate.
- [ ] One Animator owns each rig.
- [ ] Tracks are cached and reused.
- [ ] First-play loading delay has a bounded fallback.
- [ ] Stopped and Ended are used for their distinct purposes.
- [ ] Animation priorities and partial-joint coverage are documented.
- [ ] Marker handlers are connected once per track object.
- [ ] Markers only drive presentation; the server decides gameplay state.
- [ ] Procedural joint writes use the correct frame phase and stable base pose.
- [ ] Animation throttling/LOD is not disabled globally without measured evidence.
- [ ] Asset permissions are verified for the target experience.
- [ ] Respawn/leave cleanup removes tracks, connections and temporary effects.
- [ ] Carry, plant, growth and event visuals recover correctly after a late join.

## 11. Source references reviewed

LihFolk Vault V2:

- Animator Deep Dive.
- Playback, Priorities and Blending.
- Markers and Events.
- Bones and Skinned Meshes.
- Animation Objects.
- AnimationTrack Reference.
- Frame Order and RunService Timing.
- Animation Asset Permissions and Groups.

Current Roblox Creator Hub references checked on 2026-12-26:

- Animator: https://create.roblox.com/docs/reference/engine/classes/Animator
- Animation: https://create.roblox.com/docs/reference/engine/classes/Animation
- AnimationController: https://create.roblox.com/docs/reference/engine/classes/AnimationController
- AnimationTrack: https://create.roblox.com/docs/reference/engine/classes/AnimationTrack
- RunService: https://create.roblox.com/docs/reference/engine/classes/RunService

## 12. Evidence limitations

- No animation asset was created, uploaded or published.
- No animation controller or runtime script was changed.
- No Studio animation playback test was run.
- No full six-player character/creature animation profile was recorded.
- The guide defines a safe runtime contract; it does not claim existing Chop A Tree animation systems pass.
