---
title: UX and Feel
tags:
  - game
  - ux
  - mobile
created: 2026-12-12
updated: 2026-12-21
authority: Nugget Concept Master Guide v1.4
---

# UX and Feel

> [!important] Current authority
> Master Guide v1.4 is the sole active design authority. This note records player-facing design constraints only. Shop building placement is approved; shop interfaces/windows/layouts are **not approved**. No UI implementation is implied.

Design for the phone first, then check on PC. Baseline test phone: Infinix Smart 9. Target at least 30 FPS on supported devices. The Studio emulator is for layout checks, not performance proof.

## HUD and screens

- Existing HUD direction: Shop and Index entry points on the left; currency and passive-income rate at bottom-left; carry indicator, bat action, spectacle objective and context-appropriate action; compact right-side area reserved for equipped-pet cards once pet content exists.
- The **four shop placements** are Axe Shop, Egg Shop, Speed Multiplier Shop and Equipment Shop. Their building placement is approved, but no shop interface, window, screen layout or visual design is approved yet. Do not build shop UI until a separate owner approval.
- The server-side purchase-processing capability is approved. Client UI must only request a purchase; the server resolves the catalog item, price, eligibility, funds and grant.
- Mobile uses one contextual action button; other interactions may use ProximityPrompt or touch interactions in the world.
- One single-line toast at the top, one at a time. Large, non-overlapping touch targets. Text at least 14 px. Respect safe areas.
- Planting is tap-to-plant with a ghost showing valid/invalid ground. Destroying asks for one confirmation tap.
- Entering the lobby automatically stores the stump currently carried by the player. No extra delivery button or prompt is required.

## Index presentation

- Tree Index shows every defined tree type. Locked entries show a silhouette/obscured model; unlocked entries reveal the proper tree image/model.
- Selecting an unlocked tree shows name, description, first-discovery date/time, rarity and general base passive income/s. The income is catalogue reference data, excluding mutation, totem, player-specific and temporary multipliers.
- Tree Index records both species and mutation discoveries. First-discovery UTC timestamps persist and are not overwritten by rediscovery.
- Collection completion and Index rewards at 25%, 50%, 75% and 100% are approved. Exact reward contents/amounts and completion denominator rules remain OPEN.
- Pet Index appears below Tree Index in the overall Index UI and is selected through left-side navigation. Pet rarity uses Common, Uncommon, Rare, Legendary, Mythical and Secret.
- Pet content, species, visual designs, abilities, benefit values, acquisition and equip capacity remain OPEN for owner-led production. Do not fabricate entries or benefits.
- Right-side equipped-pet HUD is a compact summary of owned/equipped pets, not the collection. Server owns unlock/equip/benefit state. No pet cards should appear until approved pet content and real ownership/equip state exist.

## Bat combat and player safety presentation

- Players may attack any valid player they can see while inside a biome. A target does not need to be carrying a stump.
- The lobby and entrance strip are safe. Entering a valid biome removes lobby immunity.
- Line-of-sight validation is required by the server; a purely decorative local range indicator does not establish hit eligibility.
- The player hit receives 3 seconds of immunity; a thief receives 2 seconds after pickup. These immunity windows block all incoming bat attacks even if the player is not carrying a stump.
- Bat hit feedback must clearly communicate the hit and any stump drop. Exact sound/VFX assets remain subject to the approved asset handoff.

## Feedback and audio

The existing audio cue inventory is approved for asset production, including chop, tree fall, pickup, bat, fling, lobby entry, conversion, planting, income, purchase, weather, spectacle, Colossal event stages, discovery, HUD taps and map background audio. Asset IDs, rights/licence evidence, final mix and integration are not yet completed.

| Action | Visual channel | Audio channel |
|---|---|---|
| Axe swing/chop | Swing arc and hit response | Approved chop hit cue |
| Tree fall | Fall animation and dust | Approved fall cue |
| Stump pickup | Carry pose/state change | Pickup cue |
| Bat hit | Hit response, ragdoll and stump drop when applicable | Bat hit/fling cues |
| Lobby entry | Carried stump moves into inventory | Lobby-entry cue |
| Plant/discovery | Plant response or Index highlight | Plant/discovery cue |
| Purchase | Server-confirmed purchase response | Purchase cue |

### Chop echo — DRAFT sound-design proposal

- Playback is **local-only** for the player whose accepted chop triggers the cue; it must not replicate to other players.
- Suggested trigger: every fifth server-accepted swing against a Tier 5–6 biome tree by the same player.
- Suggested sound: a short low woody resonance (approximately 0.4–0.7 seconds) with a subtle airy echo tail, quieter than the ordinary chop impact.
- The exact sound character, duration, trigger rule and asset remain DRAFT. This proposal is not an approved asset specification.

## Effects and performance

Effect tiers: Hero (once per event), Standard (swings/hits), Ambient (leaf drift/glow). Quality High/Medium/Low; Low keeps silhouettes, beams and essential sounds while reducing secondary particles and screen effects. Use StreamingEnabled and bounded particle counts where appropriate. Client-only visual/audio feedback must not be mistaken for authoritative game outcomes.

Run a 10-minute session on the Infinix Smart 9: no FPS decay and flat memory. Exact memory/texture/particle budgets are set after profiling the baseline phone.

## Accessibility

Colour is never the only signal. Every important sound has a visual twin. Screen shake can be turned off. The smooth-rendering option in Settings remains approved.
