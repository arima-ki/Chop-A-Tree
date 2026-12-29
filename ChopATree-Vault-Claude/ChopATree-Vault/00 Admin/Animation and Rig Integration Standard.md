---
title: Animation and Rig Integration Standard
tags: [animation, rigging, blender, asset-pipeline, gameplay, mobile]
created: 2026-12-25
updated: 2026-12-25
status: active-guidance
authority: Nugget Concept Master Guide v1.5; approved gameplay/asset decisions
---

# Animation and Rig Integration Standard

## Purpose

This standard governs animation work for Steal a Stump's player characters, axes/tools, pets, creatures and other animated assets. It adapts external animation and rigging references into project-specific rules. It does not approve new combat mechanics, rigs, art direction or animation scope.

## 1. Separate gameplay state from animation presentation

The server owns gameplay state and outcomes. Animation is presentation.

For chopping:
- The player input starts immediate local feedback (animation anticipation, sound or a small effect) so the control feels responsive.
- The server validates equipped axe, chopping state, target tree identity, range, ownership/biome constraints, rate/cooldown and current tree state.
- The server decides when a chop is accepted, applies the approved damage/value calculation and emits the authoritative result.
- The client may use animation markers for local trails, contact sounds, camera feedback and impact particles.
- A client marker must never award coins, change tree HP, create a stump, determine rarity, or authorize a chop.
- The approved swing cadence and tree/axe formulas remain in the Master Guide; do not derive them from clip length or change them to fit an animation.

This general rule applies to every future action: local animation starts promptly, the server confirms the result, and clients correct presentation if the request is rejected.

## 2. Choose the right rig

Before authoring clips, declare the rig type and why it is appropriate:

- **R15 character:** use the intended Roblox R15 joint/attachment conventions. Preserve required names and hierarchy.
- **Tool/axe:** use a small, intentional rig attached to the character's hand through the chosen grip/joint arrangement. Do not animate an entire character for a small tool effect.
- **Pet/creature:** choose Bone-skinned mesh, Motor6D/parts, or a simple AnimationController rig based on actual deformation needs.
- **Static prop:** do not add a rig or per-frame animation if a simple tween/transform is enough.

Do not add a Humanoid to every small creature merely to play idle motion. Use an appropriate lightweight rig and keep cosmetic followers client-rendered where possible.

## 3. Rig naming and hierarchy

- Define a stable rig family before making many related creatures.
- Members of a family keep the same bone/joint names, hierarchy, bone roll and reference orientation.
- Keep unused family bones only when the shared clip pipeline expects them; do not silently remove or rename a bone.
- Maintain a clear root and documented forward/up axes.
- Keep the rig's reference scale and rest pose fixed after production clips are authored. Rest-pose or roll changes require clip re-export and re-validation.
- Preserve the R15 names and attachments expected by built-in character scripts where the asset uses R15.

A matching name is not enough if bone roll, rest pose or orientation differs.

## 4. Blender authoring and export

For any Blender-made animated asset:

- Keep the authoritative .blend file, linked textures, scripts and export settings.
- Apply scale and intended transforms; use a documented origin/pivot and facing convention.
- Keep the armature/root at the agreed origin and place feet or base contact at the documented ground plane.
- Normalise weights and keep a deliberate influence limit appropriate to the target importer.
- Avoid unnecessary leaf bones in FBX; verify current importer behaviour rather than stacking scale/axis corrections.
- Export a tiny calibration clip first. It must reveal forward axis, up axis, unit scale, root motion and bone roll.
- Export test formats to a scratch project/place. No automatic upload during a test import.
- Record Blender version, exporter version, format, export preset, source hash, unit convention and asset ID.

FBX and GLB may take different paths through importers. Do not assume the same axis/scale/animation behaviour without testing.

## 5. Animation authoring brief

Every clip should have a written spec before production:

- Clip ID and rig family.
- Gameplay/presentation purpose.
- Start state and end state.
- Length and intended playback speed range.
- Priority and blend behaviour.
- Key poses and silhouette requirement from the actual gameplay camera.
- Markers and their meanings.
- Whether the clip loops, can be interrupted or blends into another clip.
- Required fallback if the clip cannot load.

For Steal a Stump, likely relevant clip families include idle/locomotion, axe equip/hold, chopping anticipation/swing/recovery, stump carrying/holding, seed/egg/pet presentation and short UI/effect transitions. These are examples of likely asset categories, not approval of new gameplay.

## 6. Markers and event handling

Markers may coordinate presentation. They are not a security boundary.

- Use stable marker names and a central list of allowed names.
- Use animation markers for local effects such as trail on/off, footstep sound, impact flash, camera impulse and a confirmed-action flourish.
- Connect marker listeners once per track/owner and disconnect them when the track ends or the rig is destroyed.
- Avoid duplicate effects when both a full-body and an upper-body track are active.
- If an effect needs server confirmation, wait for the server result and use that result's target/position/sequence; do not assume the local marker means the server accepted the action.
- Server timing for gameplay uses explicit server-side tables/config and approved cadence. Do not use a client marker's timestamp as the hit time.
- Marker behaviour must be tested at slow/fast playback speeds and on the owning player and remote viewers.

## 7. Animator ownership and replication

- Use the correct Animator under the intended Humanoid or AnimationController.
- For player characters, ensure the Animator is created on the server and use the supported replication path for that character.
- For non-player rigs where other clients need to observe the animation, verify the current server-started replication behaviour.
- Do not create duplicate Animators to work around a missing asset permission or rig mismatch.
- Cache loaded tracks per Animator/clip; avoid repeatedly loading the same clip each time it plays.
- Use explicit track priorities and blend weights. A tool-hold animation should not accidentally override movement or a higher-priority action.
- Verify exact API names and replication behaviour against current Roblox docs before implementation.

## 8. Animation state and interruptions

Every action clip must handle:
- Player death/respawn.
- Tool unequip.
- Stump drop/store/transfer.
- Target disappearing or becoming invalid.
- Player leaving a zone.
- New action cancelling the old one.
- The animation asset failing to load.
- The character rig being replaced or respawned.

Every connection, track, procedural controller and temporary instance needs a clear cleanup owner. Never leave a marker listener or state flag active after the action ends.

## 9. Animation LOD and mobile performance

Animation LOD may reduce pose-writing and cosmetic procedural layers at distance. It must not skip authoritative gameplay time or state transitions.

- Keep the server's gameplay state machine independent of whether a remote character is visually updated.
- Cosmetic trails, footstep particles and tiny secondary motion may be suppressed at distance.
- Do not let a distant character's skipped pose update suppress a gameplay event or change damage timing.
- Limit simultaneous tracks, procedural IK, spring chains, secondary motion, particles and moving decorative parts.
- Measure on a low-end phone with multiple players and pets/creatures in view.
- Avoid replicating per-frame presentation data unless a tested requirement demands it.

## 10. Animation acceptance checklist

- [ ] Rig type and family documented.
- [ ] Hierarchy, names, rest pose and bone roll verified.
- [ ] Forward/up axis and unit scale checked with a calibration clip.
- [ ] Source .blend, textures and export settings retained.
- [ ] Published asset owner/permissions verified in the game-owning experience.
- [ ] Clip loads in a published/private test experience; nonzero length verified.
- [ ] Priority, blend and end pose checked over locomotion/idle.
- [ ] Markers named and fired once; duplicate listeners absent.
- [ ] Server gameplay result does not depend on client marker.
- [ ] Interruptions, death, respawn, unequip and invalid target clean up correctly.
- [ ] Tested at actual gameplay camera distance and on a low-end phone.
- [ ] Track count, effect count and per-frame work remain bounded.

## 11. Asset ownership and release

- Upload animations under the experience-owning group or confirm explicit permissions for that experience.
- Do not depend on a contractor's personal asset IDs without a stable permission and handover plan.
- Keep an animation manifest: clip ID, rig family, source file, version/hash, marker list, owner/uploader, asset ID, permission status, gameplay role and test evidence.
- Verify every clip in a private/published test experience before production use.
- Keep a rollback mapping to the previous clip version.

## 12. Steal a Stump boundaries

- This document does not add new gameplay mechanics or change chopping cadence, axe damage, tree health, growth or stump rules.
- The current owner-approved axe/tree formulas and server-authoritative gameplay architecture remain the authority.
- Do not import the sample nine rig families or external combat-animation systems wholesale.
- New asset work must follow the approved scope and coordinate with whoever owns the current asset/place task.

## Source note

Original Steal a Stump-specific synthesis of owner-supplied animation, rigging, Blender export, marker, replication, animation asset permission, LOD and performance references. Many source API details are dated October 2026 and must be independently checked against current Roblox documentation.


## 13. Supplied rig-source inventory (Dropbox snapshot 2026-12-25)

This table records the source assets visible in the owner's Dropbox share. Sizes are Dropbox metadata. GLB hashes are the provider-reported content hashes; they identify the exact source snapshot but do not prove that the files are valid, compatible or importable.

| Rig family | .blend size | .fbx size | .glb size | GLB content hash |
|---|---:|---:|---:|---|
| R6_Blocky | 71,375 B | 84,396 B | 13,496 B | d78c811b955d8104d32e3bc3da278d7762ce4e419a812eed313b536b660f6a38 |
| R15_Blocky | 84,781 B | 319,116 B | 33,496 B | ddda9deefc8655c55f517a42288d7d446595a28ee72722892bb0346a409a1641 |
| Quadruped_Wolf | 101,915 B | 762,892 B | 62,016 B | f24babcd20829ed5766cbbe449ac49210fdad287085f3bbfb59ca4de90710129 |
| Bird_Winged | 91,592 B | 433,260 B | 45,696 B | e72623000c86c4dfb652287416e4b0b20cec9cbab8d00f69e4cf40e5ceae3317 |
| Spider_8Leg | 107,323 B | 993,180 B | 75,104 B | b41a3328116928f53cef0954222bf27d43ae6841ef85213745211157b5907929 |
| Serpent_Chain | 85,177 B | 317,836 B | 34,316 B | c641a69c71b21c0d1392123d68d7f49625b1695c23937fcff12c16b4d1079d59 |
| Weapon_Sword | 71,905 B | 77,916 B | 13,892 B | 117b164a1ad9c22ff27850a793d41313b7532975335fa4a9d2fcd311e3d1b1ae |
| Weapon_Bow | 76,744 B | 137,212 B | 21,772 B | 5263d44faa4de4717a9e5cdb95aa76a7fa24c52651cf62db784cd93b81b46a2a |
| Weapon_Flail | 74,537 B | 114,636 B | 18,320 B | 55736dba775932919127231b75350a9e147e3afc6c1d04611bc421e21c0fa05b |

### Verification status

- **Inventory:** PASS — all nine families and their supplied formats are visible in Dropbox metadata.
- **File-content inspection:** UNVERIFIED — this pass did not read the binary GLB/FBX/Blend payloads.
- **Blender open/structure check:** SKIP — not executed.
- **Roblox import:** SKIP — not imported.
- **Rig/clip playback:** SKIP — not tested.
- **Scale, pivot, bone roll, skin weights and mobile cost:** UNVERIFIED.

The source Skeleton Library states that the rigs have not been imported into Roblox Studio. Do not mark any of these assets production-ready from their filenames, file sizes, concept sheets or hashes. Before use, confirm the specific asset-use permission in writing, preserve the source, inspect it in Blender, export a calibration clip where relevant, and test in a private scratch place.


## 14. Animation timing and frame ownership

- Define gameplay timing separately from clip duration. The server's approved cadence and action state determine outcomes; clips are authored to communicate those beats.
- Use stable markers for presentation events (trail on/off, impact sound, footstep, camera impulse). A marker on the client is never authority for damage, reward, purchase or inventory mutation.
- If an animation marker represents a gameplay beat, maintain a server-owned timing/config table and validate it against the authored clip during QA.
- Marker listeners connect once per track and disconnect on Ended/stop/rig teardown. Avoid duplicate listeners from repeated equip/respawn.
- Keyframe/Pose names must match the target Motor6D Part1 or Bone name; root pose conventions and zero-weight placeholders must be verified for the actual rig.
- Use Animator under the intended Humanoid/AnimationController. Cache tracks per Animator/clip and avoid loading on every play.
- Validate track length after load; a zero length means the asset has not loaded or is invalid, not that the clip is a zero-duration action.

## 15. Procedural animation and engine frame order

- Procedural joint offsets should use the correct RunService phase; physics-facing Transform updates belong in PreSimulation, not arbitrary render callbacks.
- Establish one owner for each joint/property and compose from a known base transform; do not accumulate offsets frame after frame.
- Avoid writing Motor6D C0/C1 continuously for player-facing aim or procedural layers when Transform is the intended mechanism.
- Treat animation throttling and LOD as presentation-only; server gameplay state and timers continue regardless of visual pose updates.
- Do not add procedural IK, spring chains, ragdolls or AnimationConstraint to a rig until the rig type and actual need are confirmed and measured.

## 16. Rig and export calibration

- Apply object/armature transforms and preserve a documented origin, forward axis, up axis and ground plane.
- Keep root translation on the intended child/root-motion joint rather than assuming the top-level pose is applied.
- Use consistent bone roll and rest-pose conventions across a rig family; changing rest pose after clips exist requires re-authoring/re-baking and regression review.
- Limit and normalize skin weights; inspect deformation at extreme poses, not only the neutral stance.
- FBX and GLB require separate calibration because importer axis/scale/animation behavior can differ. Never stack multiple unverified axis or scale corrections.
- Start with a small calibration clip and scratch import; preserve the pristine source and disable automatic upload during validation.
- Keep imported visual assets staged until hierarchy, names, scale, pivots, collision, textures, permissions and playback are verified.

## 17. Animation quality and responsiveness

- The first visible response to player input should happen immediately; do not wait for a server round trip to begin local feedback.
- Author anticipation, contact, follow-through and recovery around the actual gameplay action timing and camera, not cinematic timing alone.
- Match locomotion clip ground speed to the actual movement speed or use a measured playback-rate plan; verify foot sliding at the game's real character scale.
- Review key poses from the real gameplay camera and silhouette; weapon/prop should remain readable and not disappear inside the body outline.
- Hit-stop, trails and camera effects are presentation layers triggered by confirmed outcomes; do not bake gameplay pauses into the clip.
- Reduced-motion and low-quality settings must not remove essential state information.

## 18. Animation release verification

- Test on the actual target rig and real asset scale, with the intended Animator, priority, blend and simultaneous locomotion/action tracks.
- Test first load, cached replay, interruption, stop, respawn, character replacement, unequip, target invalidation and remote-viewer replication.
- Verify markers fire once and remain aligned after any clip retiming; regenerate dependent timing tables after changes.
- Confirm the experience-owning group/user owns or has permission for every animation asset ID.
- Inspect every moving prop's Motor6D/attachment, mass, collision and query flags.
- Measure track count, procedural work and effect count on a low-end phone with multiple players/pets in view.


## 19. Procedural motion, IK and spring safeguards

- Use inverse kinematics only where a clear contact/target requirement exists; authored animation is often cheaper and more predictable for simple motion.
- Clamp all geometric inputs before inverse trigonometry and guard zero-length vectors; unreachable targets must degrade gracefully rather than produce NaN transforms.
- Maintain a stable pole/bend direction and joint limits; avoid per-frame branch flips and wrist/elbow discontinuities.
- IK chains use rig attachment/joint frames and measured segment lengths, not assumptions about part centres or world axes.
- IK enable/disable transitions should blend weight rather than snap; do not allow a solver to control the whole body when only a limb is intended.
- Springs and smoothing must be frame-rate independent, handle large dt spikes and avoid cumulative drift.
- Procedural joint writes occur in the correct simulation phase and compose with the Animator from a known base. Never repeatedly multiply onto last frame's Transform without restoring/recomputing the base.
- Use one controller per property/joint and a clear priority/arbitration order for locomotion, action, carry and external control.

## 20. Import/build pipeline idempotency

- Separate offline source preparation, import, prepare/validation, ID assignment, runtime install and final release.
- Import into a scratch/staging location; never mutate the only source asset.
- Identify assets by stable manifest/content metadata rather than selection or ambiguous names.
- Prepare/build steps must be safe to run twice and report missing clips, missing joints, invalid markers, bad scale/axis and duplicate IDs.
- Keep source clip archives and a mapping from each runtime clip to its original source and version.
- Large scripted asset batches require an inventory, backup and owner approval; inspect readers/references before removing anything.


## 14. Runtime animation controller architecture

Use one controller to arbitrate animation state for each character/rig. Do not let unrelated scripts independently call Play/Stop on the same tracks.

The controller owns the track cache for one Animator and rig lifetime; defines named priorities and track ownership; selects locomotion, action, carry/hold, stun, emote and transition layers from explicit state; uses hysteresis for gait thresholds; preserves locomotion phase when swapping compatible gaits; and releases tracks, marker listeners, tasks and temporary state on rig destruction or respawn.

Load a clip once per Animator/clip and reuse its track. Do not load a new track on every button press. Verify successful load and nonzero length before relying on timing. Set priority and loop behavior before playback. Treat asset-load failure as a recoverable state.

## 15. Animation frame scheduling and procedural layers

- Read the current animated pose after the Animator has evaluated it.
- Compute procedural offsets from a stable base pose; do not repeatedly multiply last frame's offset into itself.
- Write procedural joint transforms at the correct simulation phase, after verifying current Roblox scheduling guidance for the exact API.
- Avoid competing writes to C0, Transform, camera CFrame or other shared properties.
- Use frame-rate-independent smoothing or a properly integrated spring. A fixed per-frame lerp factor changes behavior across refresh rates.
- Clamp large delta time after stalls and use bounded substeps or a stable damped-spring update.
- Scale cosmetic update frequency for distant rigs, but preserve elapsed time and process gameplay-relevant events correctly.

The reference library contains measurements and API behavior that may be version-sensitive. Verify exact RunService phase and joint API behavior against current official documentation before shipping.

## 16. Rig compatibility and joint resolution

Joint resolution must not assume every animated joint is a Motor6D. Where the selected rig pipeline supports it, handle Motor6D, AnimationConstraint and Bone deliberately.

- Pose/key names must match the target rig's expected joint/Part1/Bone naming convention.
- Keep a stable rig-family manifest: names, hierarchy, rest pose, bone roll, scale, forward/up axes and expected attachments.
- Do not change rest pose, joint frame or bone roll after clips exist without re-exporting/revalidating affected clips.
- For skinned rigs, use the correct transformed bone world frame for animated pose queries.
- Test at actual avatar scale and after any model/body scaling path.
- Validate deformation at extreme poses and on every supported family member, not just the proxy mesh.

## 17. Keyframe, curve and interpolation quality gates

- Maintain a canonical clip manifest with duration, loop flag, priority, rig family, markers and source version.
- Validate root pose/key naming and weight conventions against the chosen rig type.
- Confirm easing is attached to the intended segment/key according to current Roblox semantics; legacy Cubic conversions require explicit review.
- Check large rotations for ambiguous shortest-path interpolation; insert intermediate keys and inspect the full motion.
- Preserve marker keyframes when optimizing/thinning animation data.
- Treat CurveAnimation/curve channels as a separate authoring/runtime path; do not mutate curves during a read-only inspection pass.
- Test a clip at native playback speed and every approved speed multiplier; inspect contacts, foot slide, joint extremes and transition poses.
- Review from the actual gameplay camera with the actual weapon/tool, not only an isolated side view.

## 18. Gameplay timing and animation markers

Markers are presentation events. For Steal a Stump:
- The client may use markers for local trail visibility, swing sound, camera feedback and particles.
- The server independently validates and applies the chop request using approved server-side cadence and damage logic.
- If a hit/contact needs synchronization, use an explicit server-owned timing/configuration table; compare the marker to that data during QA, never use the marker as the authority.
- Stable marker names come from a central registry and are checked during import/build.
- Connect marker listeners once, disconnect on track end/rig teardown, and guard against duplicate full-body/upper-body listeners.
- Test marker behavior at different playback speeds, loop boundaries, interruption and remote-viewer latency.

## 19. Blender rig and export acceptance

For Blender-authored rigs:
- Keep transforms applied and documented; mesh and armature scale should be predictable.
- Use one scripted bone-roll convention per rig family.
- Preserve root at the agreed origin and put intended root travel on the correct joint for the chosen Roblox rig convention.
- Keep weight influences within verified importer/platform constraints; normalize weights and inspect zero-weight vertices.
- Keep a calibration clip that exposes axis, scale, root motion, bone naming and roll.
- Test FBX and GLB separately. A calibration asset must prove the exact exporter/importer chain before batch export.
- Keep source .blend, textures, export settings and clip manifest. Do not replace the only editable source with an imported result.

Specific numeric limits and exporter presets in the Dropbox notes belong to that reference pipeline. Treat them as candidate checks, not Steal a Stump constants, until validated against current Roblox importer behavior and our target rigs.

## 20. Import is a staged, reversible operation

1. Inventory and hash the source.
2. Import into an isolated scratch location with automatic upload disabled where supported.
3. Verify hierarchy, root, names, scale, orientation, pivot, materials, weights and clip list.
4. Run preparation/build steps in dry-run mode first.
5. Require a second run to be idempotent.
6. Keep the pristine import outside the live hierarchy until checks pass.
7. Compare runtime playback in a private test place and a second client.
8. Record asset IDs/permissions only after the owner approves upload.
9. Preserve a rollback source and prior manifest.

Never delete or overwrite original animation/rig data because a tool reports a successful save. Read back and verify the saved result first.

## 21. Animation debugging protocol

When a clip fails, record rig, place/version, execution mode, viewer (owner/remote), clip ID, track state, time, priority, speed, asset owner/permission and exact symptom.

Then isolate in order:
1. Confirm the rig and Animator exist in the expected hierarchy.
2. Confirm the asset can load and track length becomes nonzero.
3. Inspect playing tracks and priority/weight conflicts.
4. Play the clip alone on a known-good matching rig.
5. Compare owner client, server and second client.
6. Check axis, root pose, joint names, rest pose, scale and permissions.
7. Inspect marker connection count and cleanup.
8. Re-test in a published/private test experience when Studio-only IDs or behavior may be involved.

A clip that works in Studio is not automatically verified in a published experience.

## 22. Animation LOD and mobile budget

Animation LOD may reduce cosmetic pose writes, secondary motion, distant footstep effects and nonessential particles. It must not pause server gameplay state, skip authoritative hit/cooldown/expiry processing, change NPC attack/collision timing or cause remote viewers to miss state transitions.

Use staggered LOD tier updates and hysteresis to avoid synchronized spikes and boundary flicker. Accumulate elapsed time across skipped cosmetic frames. Profile simultaneous players, pets and creatures on the low-end Android target.

## 23. Project-specific first animation batch

Before producing a large animation set for Steal a Stump, validate one small representative batch:
- Player idle/locomotion transition.
- One axe equip/hold pose.
- One chopping swing with presentation markers.
- One pet idle/locomotion clip on the chosen pet rig family.

This is a proposed validation sequence, not permission to alter approved mechanics or publish assets. Use it to prove rig, axis, scale, Animator ownership, replication, marker cleanup and mobile cost before scaling up.
