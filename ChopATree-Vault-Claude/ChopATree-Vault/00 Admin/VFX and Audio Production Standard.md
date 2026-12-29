---
title: VFX and Audio Production Standard
tags: [vfx, audio, sound, animation, mobile, performance, assets]
created: 2026-12-25
updated: 2026-12-25
status: active-guidance
authority: Nugget Concept Master Guide v1.5; approved gameplay and visual direction
---

# VFX and Audio Production Standard

## Purpose

This standard governs visual effects, sounds, music and their timing in Steal a Stump. It adapts external VFX/audio methods into project-specific requirements. It does not approve new monetization, weather, combat, social or gameplay features.

## 1. Gameplay authority versus presentation

- The server validates and commits the action first.
- The server sends a compact, bounded result/effect description where other clients need to see it.
- Clients build local particles, trails, flashes, camera feedback and one-shot sounds.
- Effects never decide damage, currency, ownership, item drops, rarity, progression or purchase success.
- An effect may fail or be disabled on a low-end device without changing game state.

For chopping, the client can play immediate local anticipation/swing feedback. The server decides whether the chop is accepted and owns tree HP, coins and stump state. On confirmation, local and remote clients may display the matching impact effect.

## 2. VFX readability

Before building an effect, define its layer table:
- Core/bright focal element.
- Main colour layer.
- Dark contrast/rim layer where needed.
- Directional debris or arc.
- Ground/contact layer.
- Secondary sparkle or after-image.

Do not stack only additive white elements. Bright effects need contrast and must remain readable against both light and dark biomes. Directional hits should use directional sparks/arcs; only genuinely radial events should use radial effects.

Effects should have clear phases (anticipation, hot/contact frame, burst, decay), but the critical visual moment should be brief. The animation and event timeline must align with the actual server-confirmed gameplay event, not a client prediction alone.

## 3. Effect tiering and budgets

Define a tier for each effect:
- Low: one simple burst/short trail; no extra light.
- Medium: limited burst plus one secondary layer.
- High: additional layered geometry/light only for rare/high-importance events.

The project must set numeric budgets during implementation based on target phone measurements. Track:
- Simultaneous live emitters and particles.
- Trail/beam count and length.
- Transparent overdraw and screen coverage.
- Active lights/shadows.
- Effect lifetime and pool capacity.
- Number of effects spawned per server event and per client.
- Worst-case effects when several players chop or collect together.

Do not use a high tier by default for every ordinary chop. The most common action must be the cheapest and clearest.

## 4. Client-side effect architecture

- Cosmetic effects run on clients wherever possible.
- Use pooled templates and bounded active counts rather than frequent create/destroy churn.
- Avoid one tween or one loop per collectible/object. Prefer shared update loops and event-driven activation.
- Batch repeated pickups/coins into an aggregate visual and number where appropriate.
- Distance-cull and quality-tier low-importance effects.
- Preload textures/sounds when the experience owner and permissions are verified.
- Do not send full effect instance trees across a RemoteEvent. Send a small effect key, origin, direction, strength/tier and sequence number; client maps the key to a local template.
- Validate server-originated effect messages and cap per-player/per-server event rates.

## 5. Audio architecture and mix

- Keep feedback sounds client-side for the player performing the action.
- Use sparse, server-originated audio events only when other players need to hear a world event.
- Group sound categories (UI, gameplay feedback, environment, music) into a deliberate bus structure if/when settings are implemented.
- Normalize perceived loudness; do not set every sound volume by ear independently.
- Preload first-use critical sounds where practical and provide fallbacks if an asset cannot load.
- Pool repeated one-shots where useful; avoid hundreds of simultaneous identical sounds.
- Check spatial rolloff and distance so global audio does not become noisy.
- The audio settings UI must not create a second independent settings persistence system.

## 6. Music and asset rights

Every audio asset needs a manifest entry:
- Source/creator.
- Licence/permission and any attribution.
- Uploading account/group.
- Roblox asset ID.
- Experience permission status.
- Usage context and fallback asset.
- Date and evidence of live playback verification.

Only use audio that the project owns, commissioned under a written usage grant, or has a licence permitting the intended use and distribution. “Royalty-free” does not automatically mean unrestricted. Verify current Roblox audio upload/permission rules before release.

## 7. VFX/animation/sound synchronisation

- Use one authored timeline/spec for the visual event, animation and sound.
- Animation markers can start local trails/sounds; they cannot authorise a gameplay action.
- The server-confirmed event is the source of truth when the effect represents damage, collection, chopping or a reward.
- Account for hit-stop, playback speed and interrupted animations; do not let delayed trails or sounds continue after the action is cancelled.
- For a repeated action, apply small variation to avoid mechanical repetition, but keep timing and recognition consistent.

## 8. Blender preview versus in-game result

Blender preview renders are only a design aid. They must match Roblox's colour space, gameplay camera distance, ground height and lighting as closely as practical. Do not add preview-only lights/material passes that hide an effect flaw. Final acceptance is in Roblox on a phone, at actual camera distance and in the target biome lighting.

## 9. Audio/VFX acceptance checklist

- [ ] Effect purpose and gameplay event defined.
- [ ] Server owns result; effect is presentation only.
- [ ] Layer table and tier selected.
- [ ] Direction, ground alignment and camera readability checked.
- [ ] Pool/cap/distance-culling plan present.
- [ ] No unbounded per-object loops/tweens/emitters.
- [ ] Low graphics path preserves gameplay-relevant feedback.
- [ ] Sound source/licence/uploader/permissions recorded.
- [ ] First-use sound/texture preloading and fallback checked.
- [ ] Mix, spatial rolloff, and volume sliders tested.
- [ ] Interrupted actions clean up trails/sounds/particles.
- [ ] Tested with multiple players/effects on a low-end phone.
- [ ] Live/private experience playback verified before production acceptance.

## 10. Steal a Stump boundaries

This standard does not authorise new weather, global announcements, combat, paid effects, music packs or any new gameplay feature. Use VFX/SFX only to improve feedback for owner-approved actions and the approved visual style.

## Source note

Original Steal a Stump-specific synthesis of the owner-supplied VFX, sound, collectible pickup effects, audio licensing, animation timing, weather presentation and mobile rendering references. Verify current platform audio/API/policy details against official Roblox documentation before implementation.
