---
title: Animation VFX and Audio Production Standard
tags: [animation, rigging, vfx, audio, assets, production]
created: 2026-12-25
updated: 2026-12-25
status: active-guidance
authority: Nugget Concept Master Guide v1.5; current rig/asset decisions and owner approvals
---

# Animation VFX and Audio Production Standard

## Purpose

This standard governs AI-assisted animation, rigging, VFX, SFX and audio integration for Steal a Stump. The owner authorizes active AI assistance in these disciplines. The standard does not change the approved game design, art direction, rig choice or gameplay timing.

## 1. Design before authoring

For each animation or effect, write a compact specification before building:

- Gameplay purpose and state that triggers it.
- Character, tool, tree, stump, pet, UI or world object it belongs to.
- Target camera distance and mobile viewport.
- Required anticipation, action, impact and recovery phases.
- Duration range and interruption/cancellation behaviour.
- What information the player must understand.
- What may vary by rarity/biome/effect tier.
- Performance budget and distance/visibility rules.
- Dependencies: rig, attachment names, marker names, sounds, VFX templates, server state.

Keep one approved source for timing values used by both gameplay and presentation. Do not invent damage windows, chopping cadence, reward timing or new abilities from an animation alone.

## 2. Rig and skeleton integrity

Before authoring clips:

- Identify rig family and version (R6/R15/custom, skinned Bone rig, Motor6D rig or prop rig).
- Keep required joint/bone names and hierarchy stable across assets that share clips.
- Write down root, forward axis, rest pose, scale, reference height and attachment/socket names.
- Apply transforms and verify the actual Roblox stud scale and pivot.
- Keep control bones and deform bones clearly classified.
- Use a shared proxy rig for clips within a rig family where possible.
- Do not remove unused family bones if clips or sockets depend on them.
- For skinned meshes, verify weight names match bone names and limit/normalise weights according to the chosen import pipeline.
- Choose Motor6D/parts for articulated assemblies where they are simpler; choose skinned Bone meshes only when deformation requires them.
- Animated limbs should not rely on complex MeshPart collision. Use separate hitbox parts or server-derived hit tests.

A rig export is not validated until it imports into a scratch Roblox place, plays a calibration clip, preserves expected joint/bone names and passes the required pose range tests.

## 3. Clip authoring and runtime playback

- Make the action readable at the actual gameplay camera, not only in a close Blender viewport.
- Prioritise clear silhouettes, contact, weight, timing and recovery over unnecessary key density.
- Key the intended body parts only; partial-body clips should not unintentionally override the whole rig.
- Set animation priorities and blending rules intentionally.
- Cache AnimationTracks per Animator; do not create/load a new track for each swing or hit.
- Create/own the Animator through the correct server/client rig lifecycle.
- Handle respawn, equip/unequip, death, cancellation and character removal.
- Clean marker connections, tasks, tweens and temporary effects when a track ends or is interrupted.
- Validate every referenced animation asset ID and permission under the experience owner.

No claim of runtime playback success is allowed until the exact clip has been tested in Roblox.

## 4. Markers are presentation, not authority

Animation markers may drive:

- Local weapon trail visibility.
- Swing whooshes, footsteps and other audio.
- Camera shake, dust, sparks and impact flashes.
- Cosmetic hand/prop attachment timing.

They must not be the authoritative source for:

- Damage or target selection.
- Chopping completion or tree HP reduction.
- Currency, item or stump rewards.
- Cooldown completion or server-side hit eligibility.
- Purchases, pet ownership or progression.

For a gameplay-critical timing window, keep a matching server-readable data definition and validate the event on the server. A client marker may tell the player when an impact should look/sound like it happened; the server decides whether a hit is valid. Marker names should be versioned and validated across every clip that uses them.

## 5. Gameplay and presentation timing

Use one authoritative event/state transition as the source for presentation. Avoid having the server, animation controller and VFX controller each independently guess the same event time.

For networked events:

- Send a concise server-confirmed event or state version.
- Include a server timestamp/sequence when late observers must align.
- Late joiners should reconstruct current state rather than replaying stale one-shot effects.
- Cancelled actions must invalidate queued effects (for example with a per-action token).
- When hit-stop or pause occurs, either pause related presentation clocks or use a defined catch-up rule so effects do not appear before the action resumes.

## 6. VFX design and readability

Before building a VFX preset, define its layer table and role:

- Core/impact point.
- Main colour/energy layer.
- Contrast/dark edge or silhouette layer where necessary.
- Directional motion/sparks.
- Ground/contact or trail layer.
- Secondary glow/atmosphere, only if it improves readability.

Design effects by tier and event importance. Do not give every common action the same visual intensity as a rare reward or major event.

Acceptance rules:

- The effect reads at intended camera distance and on a small phone.
- It does not hide the player, tree, stump, hit location, prompt, hazard or objective.
- A directional swing uses directional motion; not every hit needs a radial explosion.
- Keep short bright/hot moments deliberate and avoid excessive flashing.
- Use stable named templates and shared colour/size tokens.
- Pool repeated emitters/parts where practical; cull by distance and visibility.
- Bound particle rate, lifetime, simultaneously alive particles, transparency layers, lights and screen area.
- Never create one constantly running per-object loop for hundreds of identical pickups.
- Low-quality mode may reduce decoration but must preserve gameplay-critical effects and telegraphs.

VFX are client presentation. A missing particle, failed texture or disabled effect must not break gameplay.

## 7. SFX and music

- Record source, licence/permission, uploader/owner, asset ID, category, loudness measurement and fallback for every shipped sound.
- Use assets owned by or explicitly permitted to the experience owner.
- Do not reuse removed/unknown third-party IDs or commercial recordings without rights.
- Test every sound in a published test server; Studio playback alone does not prove live permission.
- Preload high-priority one-shots before they are needed.
- Route sounds through a consistent SoundGroup/bus structure with player settings where approved.
- Use client-side sound for local feedback; use server-positioned audio only for genuinely shared world events.
- Pool short one-shots and avoid unbounded concurrent sounds.
- Check loudness, onset, pitch, duration and mix balance. Do not tune by filename or ear alone.
- Provide fallbacks if an asset is removed, denied or fails to load.
- Music and licensed audio should have a source/rights record in the asset manifest.

Do not use copyrighted songs or external audio without the required rights. No song/track is approved merely because a source library includes it.

## 8. Weather and environmental presentation

The server owns the chosen weather/biome state and gameplay consequences. Clients render the visual/audio transition.

- Use one client renderer to own sky, atmosphere, colour correction, wind, rain and ambience properties.
- The server publishes a compact state and server-authored transition times.
- Late joiners interpolate from the same authoritative time rather than restarting a full transition.
- Do not allow multiple scripts to compete over Lighting/Atmosphere properties.
- Gameplay systems read server weather state, never a client-side visual setting.
- Restore all preview-only Lighting/Atmosphere changes after inspection.

## 9. Asset and effect acceptance

Before accepting an animation/VFX/SFX asset:

- [ ] Source file, source version, tool version and owner recorded.
- [ ] Rig family, hierarchy, joints/bones and attachments verified.
- [ ] Scale, pivot, forward axis and Roblox import settings checked.
- [ ] Clip names, priority, duration, markers and partial-body channels documented.
- [ ] Required marker table generated and validated across all referenced clips.
- [ ] Animation interruption, respawn and cancellation tested.
- [ ] Gameplay outcomes remain server-authoritative.
- [ ] VFX reads at game distance and at low phone resolution.
- [ ] Particle/light/transparency/audio concurrency budgets measured.
- [ ] Effects are pooled/cullable and fail gracefully.
- [ ] Audio source rights and asset permissions recorded.
- [ ] Published test server confirms the assets load and play.
- [ ] Mobile performance and readability verified.

## 10. Steal a Stump integration priorities

Use these standards where relevant to:
- Axe equip, swing, impact and recovery.
- Tree chopping and growth presentation.
- Stump dropping, stealing, carrying and storage.
- Seed conversion and planting.
- Pet idle/follow and interaction animations.
- Biome gate/landmark/environment ambience.
- Rare mutation, pickup and event presentation.
- UI feedback and non-gameplay sound.

The approved 0.6-second chopping swing cadence and server-side damage formulas remain game rules; a clip must be authored to fit those rules, not used to change them. Tree-growth presentation follows D77/C58: after the 2.0-second water pour, a 2.4-second decelerating reel cycles the four size silhouettes and stops on the single server-locked size; labels are Small 2× BIG!, Medium 4× BIG!, Large 7× HUGE!, Gigantic 10× GIGANTIC!; the specimen then enters Growing and passive income begins; a 1.2-second full-tree reveal follows. Labels/timings are presentation only; size odds and income multipliers do not change. The reel is not another RNG roll. Provide a reduced-motion fade fallback and a static final-tree fallback if the animation fails; neither may change the saved size or delay income. The former bottom-to-top layered-slice behavior is rejected; no top-to-bottom layered-slice system is approved. Owner/modelers supply all four silhouette states, tree reveal animation, Pot model, water VFX and final tree assets. Engineering connects code to delivered assets but must not create or redesign them. Do not invent new combat, pet abilities, VFX rarity tiers or audio feedback mechanics without owner approval.

## Source note

Original Steal a Stump-specific synthesis of the owner-supplied Animation, Rigs/Skeletons, VFX Design, Sound Fundamentals, Pickup FX and Weather Architecture references. API names, import behaviours and platform asset rules must be verified against current official Roblox/Blender documentation during implementation.
