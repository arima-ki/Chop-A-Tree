---
title: UX and Feel
tags:
  - game
  - ux
  - mobile
created: 2026-12-12
source: nugget_concept.pdf (UX & Feel tab)
---

> [!warning] Historical v0.3 reference — Master Guide v1.1 governs
> This note preserves the earlier v0.3 structure and may contain superseded numbers, OPEN/DRAFT/PROPOSED labels, or design rules. Before making a design or implementation decision, consult [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.1]] v1.1. Where this note differs, the Master Guide wins. This banner does not certify any feature as implemented or tested.

# UX and Feel

Design for the phone first, then check on PC. **Baseline test phone: Infinix Smart 9.** Target: at least 30 FPS on every supported device. The Studio emulator is for layout only.

## HUD and screens
- Always-on HUD: left-side Shop and Index buttons; bottom-left coin balance and +rate/s; carry indicator, bat button, objective arrow during a spectacle, small paid-boost indicator, Leave button during training only. The right-side panel is reserved for equipped-pet cards showing icon, name, rarity and passive benefit. Do not invent equipment capacity; keep it OPEN until decided.
- Mobile uses one contextual action button; everything else is a ProximityPrompt or a tap in the world.
- Windows (four shops, catalog, Index with Tree Index and Pet Index navigation, goals, boards) open only on tap and close with one tap. They never open themselves.
- One single-line toast at the top, fades in about 4 s, one at a time.
- Large, non-overlapping touch targets. Text at least 14 px. Respect safe areas.
- Planting is tap-to-plant with a ghost showing valid/invalid ground. Destroy asks one confirm tap.

## Index presentation
- Tree Index contains every tree type currently in the game. Locked entries show a recognizable silhouette/obscured model; unlocked entries reveal the proper tree image/model. Selecting an unlocked entry shows name, description, first-unlocked date, rarity and base passive income/s. The income is a general reference rate, excluding mutation, totem, player-specific and temporary multipliers.
- Pet Index appears below Tree Index in the overall Index UI and is selected through left-side navigation. It is grouped by rarity. Locked pets show silhouettes; unlocked entries show name, rarity, passive benefits and hatch unlock date when applicable. Pet acquisition, species, abilities, benefit values, rarity weights and equip capacity remain OPEN/DEFERRED.
- Right-side equipped-pet HUD shows each equipped pet's icon, name, rarity and passive benefit. It is a compact equipped summary, not the collection. Server owns unlock/equip/benefit state.
- UI screenshot inspiration is limited to left Shop, left Index, bottom-left currency, and right-side Animals panel reinterpreted as equipped-pet display. Ignore Daily Rewards, level bar, bottom-right boosts and other elements. Bright, readable Roblox-style layout; mobile-first and responsive.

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
| Index discovery | Banner on card | Chime |

## Effects and performance
Effect tiers: Hero (once per event), Standard (swings, hits), Ambient (leaf drift, glow). Quality High/Medium/Low; Low keeps silhouettes, beams, and sounds, drops secondary particles and screen effects. StreamingEnabled for the track, tree cap per biome, pooled and limited particles, client-only hit effects, simplified trees/pedestals beyond distance.

Run a 10-minute session on the Infinix Smart 9: no FPS decay, flat memory. Exact memory/texture/particle budgets are set after profiling the baseline phone.

## Accessibility
Colour is never the only signal. Every sound has a visual twin. Screen shake can be turned off. A smooth-rendering option in Settings (approved).
