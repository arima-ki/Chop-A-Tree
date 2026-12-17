---
title: UX and Feel
tags:
  - game
  - ux
  - mobile
created: 2026-12-12
source: nugget_concept.pdf (UX & Feel tab)
---

> [!warning] Historical v0.3 reference — Master Guide v1.0 governs
> This note preserves the earlier v0.3 structure and may contain superseded numbers, OPEN/DRAFT/PROPOSED labels, or design rules. Before making a design or implementation decision, consult [[Nugget Concept Master Guide]] v1.0. Where this note differs, the Master Guide wins. This banner does not certify any feature as implemented or tested.

# UX and Feel

Design for the phone first, then check on PC. **Baseline test phone: Infinix Smart 9.** Target: at least 30 FPS on every supported device. The Studio emulator is for layout only.

## HUD and screens
- Always-on HUD: coins, +rate/s, carry indicator, bat button, objective arrow during a spectacle, small paid-boost indicator, Leave button during training only.
- Mobile uses one contextual action button; everything else is a ProximityPrompt or a tap in the world.
- Windows (four shops, catalog, encyclopedia, goals, boards) open only on tap and close with one tap. They never open themselves.
- One single-line toast at the top, fades in about 4 s, one at a time.
- Large, non-overlapping touch targets. Text at least 14 px. Respect safe areas.
- Planting is tap-to-plant with a ghost showing valid/invalid ground. Destroy asks one confirm tap.

## Purchase clarity
Catalog lists every speed and coin product in plain words and what it does for this player now (e.g. "speed multiplier goes from ×1.5 to ×4"). A speed tier that would not help is disabled with the reason. No countdowns, no popups, no purchase prompt outside the shop stand and shop button. Fixed prices, same for everyone.

## Feedback per action (two channels within ~50 ms)
| Action | Visual | Audio |
|---|---|---|
| Swing axe | Arc, hit spark | Wood thunk, pitch rises with tier |
| Tree falls | Fall animation, dust | Crash |
| Stump pickup | Glow, pose change | Chime |
| Bat swing | Arc | Whoosh |
| Bat hit and fling | Hit flash, trail, ragdoll | Impact |
| Lobby entry | Stump flies into counter | Chime |
| Convert | Machine animation | Tick per seed |
| Plant | Dirt burst, coin pulse | Soft pop, coin tick |
| Income | Counter ticks smoothly | Quiet tick, rate-limited |
| Purchase | Item glow | Fanfare |
| Weather strike | Indicator, sky change | Sting |
| Spectacle announced | Marker + toast | Horn |
| Colossal stage/collapse | Stage visuals | Stage sounds, crash |
| Encyclopedia discovery | Banner on card | Chime |

## Effects and performance
Effect tiers: Hero (once per event), Standard (swings, hits), Ambient (leaf drift, glow). Quality High/Medium/Low; Low keeps silhouettes, beams, and sounds, drops secondary particles and screen effects. StreamingEnabled for the track, tree cap per biome, pooled and limited particles, client-only hit effects, simplified trees/pedestals beyond distance.

Run a 10-minute session on the Infinix Smart 9: no FPS decay, flat memory. Exact memory/texture/particle budgets are set after profiling the baseline phone.

## Accessibility
Colour is never the only signal. Every sound has a visual twin. Screen shake can be turned off. A smooth-rendering option in Settings (approved).

> [!info] Index revision (2026-12-17)
> The Encyclopedia is now the **Index** (Tree Index and Pet Index): [[Nugget Concept Master Guide]] S16, section 7.2a and section 9 (D32 to D34). This v0.3 note keeps the old wording as history; do not build from it.
