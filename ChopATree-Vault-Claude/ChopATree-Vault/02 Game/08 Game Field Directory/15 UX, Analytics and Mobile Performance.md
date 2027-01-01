---
title: Field Specification - UX, Analytics and Mobile Performance
tags: [game, field, ux, mobile, performance, analytics, accessibility]
updated: 2027-01-01
authority: Master Guide v1.5; Decisions D13, D32-D33, D44, D65-D67, D77, D80 and D92-D94; supporting UX and economy records
---

# Field 15 — UX, Analytics and Mobile Performance

> [!important] Purpose
> This page contains the mobile interaction rules, HUD content, feedback/audio inventory, performance targets, accessibility requirements, and analytics event contract. These are design and engineering requirements; visual assets and actual runtime performance still require owner/modeler work and tests.

## 1. Mobile-first target

- Design for phone first, then check PC.
- Baseline test phone: **Infinix Smart 9**.
- Target at least **30 FPS** on supported devices.
- Use large touch targets and a minimum text size of **14 px**.
- Respect device safe areas.
- Provide one contextual mobile action rather than crowding the screen with several simultaneous buttons.
- Use a single-line toast at the top, one at a time.
- Do not use color as the only way to communicate a status.

The target phone and 30 FPS are design targets, not proof that current map/assets meet the target.

## 2. HUD and screens

Approved HUD direction:
- Shop entry point on the left.
- Index entry point on the left.
- Currency and passive-income rate at bottom-left.
- Carry indicator.
- Watering Pot inventory item (one fixed copy per player).
- Bat action.
- Spectacle objective.
- Contextual mobile action.
- Compact right-side area reserved for equipped-pet cards when real pet content and ownership/equip state exist.

The Pet Index and equipped-pet presentation are approved as UI directions. Pet content, passive values and equip capacity remain OPEN. Do not populate the HUD with invented pets.

**Pre-planted Branch HUD (D77):** while a branch is waiting in the player's plot, show tree name, rarity, acquired mutations and current Branch Luck multiplier. Branch Luck starts ×1.10; connected online profile-loaded time counts at full rate, offline time at 30% for up to 8 cumulative hours per branch; the multiplier reaches about ×11.70 after 9 active-equivalent hours (ceiling ×12.00, D81). It does not decay or reset. The same panel uses server-calculated data rounded to two decimals.

### First-session onboarding and social progression (D65)

For first-time players:
1. Spawn at the lobby side facing the front-gate/biome entrance.
2. Immediately show the starter Basic Axe (the wooden starter axe), free bat and inventory HUD. Highlight the Axe inventory slot until the player selects it and the server confirms the equip.
3. Show one guide pointer to an available tree in the first biome (Mossroot Glade). The player must chop this tree; do not award a free tree or clone a specimen.
4. Guide the player to pick up the stump and carry it into the lobby. The existing automatic lobby-storage rule delivers it to inventory.
5. Guide the player to their own plot and Branch Converter. Convert the delivered stump using the existing 3-second conversion, then place the branch on valid ground in their own plot. This creates a Pre-planted Branch; it does not start growing automatically.
6. Show the single reusable Watering Pot in inventory and guide the player to equip it and tap the Pre-planted Branch. The server locks mutations and size luck, rolls size exactly once when WaterBranch is accepted, then plays the initial 2.0-second water-pour presentation target before entering Growing. Tutorial completion occurs only after the server confirms Growing.
7. After watering, point out the hauling station as the first optional exploration target. Its approved owner-directed location is on the opposite side of the Branch Converter. The four shops, Tree Index and Pet Index are discovered through optional contextual tips, not a forced tour.

Use one objective and one pointer at a time. Target the first meaningful reward within 60 seconds. A full chop-to-water loop under 60 seconds is an aspiration requiring actual route measurements and low-end mobile playtests; the exact target remains unverified. The first tree must be reliably available without cloning or bypassing server authority. Exact tutorial state storage, skip/resume and first-target availability still need a technical specification.

**Social progression:** other players' planted trees should be visible on their normal plots and serve as a status/progression surface. Visitors should be able to read truthful rarity and server-calculated passive income per second. The exact inspection UI, range and display details remain to be specified. This does not authorize physical pedestals (D59 remains rejected).

**Lobby Stump Floor-Drop (Reciprocal Exchange) and Index rules:** D66 allows a player to public-drop one already-Stored stump in the lobby for another eligible player to claim. Players may repeat separate one-stump drops and claims to reciprocate; no paired offer/matching feature or guaranteed return is included. D88 and D89 set the drop zone, the 5-second retrieve prompt, no time limit and the confirmation UX. D92 supersedes D77's earlier discovery trigger: the qualifying returner earns species discovery only when the specimen enters Growing and begins passive income after watering. Mutation applications are not Tree Index discoveries and do not count toward completion. Watering ends mutation acquisition. A floor-drop claimant receives no Index credit from that specimen. A guaranteed or boosted Large/Gigantic first-plant size remains OPEN (C50).

### Shop UI restriction

The four physical shop building placements are approved:
- Axe Shop;
- Egg Shop;
- Speed Multiplier Shop;
- Equipment Shop.

Their shop interfaces/windows/layouts are **NOT APPROVED**. Building placement approval does not authorize implementation of a shop screen or purchase catalog UI. The purchase-processing capability is approved separately.

## 3. Branch placement, watering, destruction and delivery interaction

- Branch placement uses tap-to-place on clear valid ground in the player's own plot.
- A ghost preview shows valid versus invalid ground.
- Successful placement enters Pre-planted Branch; it does not start growth or income.
- To water, equip the permanent reusable Watering Pot and tap/click an eligible Pre-planted Branch in the player's own plot. It has no capacity, refill or gameplay cooldown.
- The approved D77/C58 sequence is 2.0-second water pour → 2.4-second decelerating silhouette reel → stop on the single server-locked size and show the size label → enter Growing/start passive income → 1.2-second full-tree reveal. The silhouette reel is presentation only; it does not roll or change size. Labels: Small 2× BIG!, Medium 4× BIG!, Large 7× HUGE!, Gigantic 10× GIGANTIC! These labels do not change size odds or income factors.
- Shovel removal of either a Pre-planted Branch or Growing tree requires one confirmation. It permanently destroys the specimen with no returns/refund/rollback; capacity is freed and Tree Index history persists. A Watering specimen is locked. The server confirms removal only after the existing profile save succeeds.

The server remains authoritative for plot ownership, Branch placement legality, Watering Pot entitlement, watering state, mutation lock, size roll, tree destruction and stump delivery. A client ghost and client button press are intent/presentation only; neither can authorize placement or watering.

## 4. Index and player display

Tree Index:
- shows every defined tree type;
- locked entries show a silhouette or obscured model;
- unlocked entries reveal the correct species image/model;
- selecting an unlocked entry shows name, description, first-discovery UTC timestamp, rarity and general base passive income per second;
- the displayed rate excludes mutations, totems, player-specific bonuses and temporary multipliers.

Pet Index appears below Tree Index and uses left-side navigation. Pet HUD cards appear only when approved pet content and actual ownership/equip state exist.

Specimen cards and Tree Index detail cards are separate concepts. Physical pedestals are rejected (D59). See [[03 Trees and Specimens]] and [[11 Index and Showcase]].

## 5. Bat combat readability and safety

- Players may target any valid player they can see while inside a biome, even if the target is not carrying a stump.
- Lobby and entrance strip are safe.
- Server line-of-sight validation is mandatory.
- Hit victim receives 3 seconds of immunity; thief receives 2 seconds.
- The interface should clearly communicate a hit, ragdoll/knockback and stump drop when one occurs.
- Client feedback cannot claim a successful bat hit until the server confirms it.

## 6. Audio cue inventory

The owner approved the following inventory for asset production. This approval does not mean files, IDs, licenses, mixes or integrations are complete.

- chop hit;
- tree fall;
- stump pickup;
- bat swing;
- bat hit;
- fling;
- lobby entry / automatic stump storage;
- Branch conversion tick;
- Pre-planted Branch placement;
- watering / growth-start feedback;
- income tick;
- purchase;
- four weather stings;
- spectacle horn;
- Colossal event stage sounds;
- discovery chime;
- HUD taps;
- map background audio.

### Chop echo — local-only draft

- Playback is **local-only** for the player whose accepted chop triggers it; it must not replicate to other players.
- Suggested trigger: every fifth server-accepted swing against a Tier 5–6 biome tree by the same player.
- Suggested sound: short low woody resonance, approximately **0.4–0.7 seconds**, with a subtle airy echo tail, quieter than the ordinary chop impact.
- Exact sound, trigger rule and asset remain DRAFT. The proposal does not authorize asset creation or implementation.

## 7. Visual and animation asset requirements

Owner/modelers create and place the assets under D38. This list describes requirements only.

### Animations

- axe swing;
- bat swing;
- stump carry idle and walk;
- hauling animation;
- ragdoll/fling;
- Pre-planted Branch placement;
- watering-triggered presentation (D77/C58): 2.0-second pour, 2.4-second decelerating four-silhouette reel, size label, Growing/income transition, then 1.2-second final tree reveal;
- Colossal event stages and collapse.

### Visual effects

- hit/fall effects;
- Greedmark beacon;
- fling trail;
- weather/struck area;
- totem indicator;
- Colossal pillar, tremor and stage effects;
- mutation transformations.

### Models and environment kits

- six biome kits;
- ordinary trees by species and rarity;
- stumps and branches;
- axes, bat and shovel;
- hauling station and Branch Converter;
- four shop buildings;
- hidden biome totems;
- Colossal hero tree and shared event kit.

Do not create, redesign, animate, import, move or position these assets on the owner's behalf. Engineering may inspect supplied assets and connect code after they have been placed.

## 8. Effects and performance budgets

Three effect classes:
- **Hero:** once per major event.
- **Standard:** ordinary swings and hits.
- **Ambient:** leaf drift, glow and background effects.

Quality levels:
- High;
- Medium;
- Low.

Low quality must preserve:
- important silhouettes;
- event beams/pillars;
- essential sounds and gameplay information.

Low quality may reduce:
- secondary particles;
- nonessential screen effects;
- ambient visual detail.

Use StreamingEnabled and bounded particle counts where appropriate. Avoid unbounded emitters, too many active effects and expensive per-frame work.

### Baseline phone test

Run a **10-minute session** on the Infinix Smart 9:
- no meaningful FPS decay;
- memory remains flat/stable;
- player can traverse the world, chop, carry and interact without performance collapse.

Exact memory, texture, mesh and particle budgets must be measured against the actual device and current imported map/assets. A model file's triangle count alone does not establish runtime performance.

## 9. Accessibility

- Color is never the only signal.
- Every important sound has a visual counterpart.
- Screen shake can be turned off.
- The smooth-rendering option in Settings remains approved.
- Important actions and warnings must remain readable on smaller screens.

## 10. Server-side analytics event contract

Analytics uses **one server-side wrapper**. The Master Guide records a platform request budget of **120 + 20 × CCU requests per minute**. This is a budget reference; verify the current Roblox API/limits at implementation time.

Log transactions and aggregated state changes, not per-second income ticks or every swing. Do not create excessive event traffic.

### Onboarding funnel

| Step | Event meaning |
|---:|---|
| 1 | Player joined |
| 2 | Starter Axe equipped and server-confirmed |
| 3 | First axe swing |
| 4 | First tree felled |
| 5 | First stump picked up |
| 6 | First lobby delivery |
| 7 | first Branch converted |
| 8 | First Pre-planted Branch placed |
| 9 | First WaterBranch accepted, silhouette reel resolved and specimen confirmed Growing (D65 tutorial complete under D77/C58) |
| 10 | First Stone axe purchased |
| 11 | First training session |
| 12 | First spectacle participation |
| 13 | First stump stolen or lost |

### Economy event categories

Sources:
- TreeIncome (aggregated);
- OfflineEarnings;
- GoalReward;
- CoinProduct.

Sinks:
- AxeShop;
- Station;
- Totem;
- Expansion.

The Master Guide also contains the legacy RunMultiplier analytics sink label. The separate Run Multiplier system itself is superseded by the integrated six-level progression; do not recreate it just because the historic label appears in an analytics category list.

### Progression

- AxeTier.
- Permanent progression levels 1 through 6.

### Custom event allowlist (maximum 100 names)

- FirstAxeEquipped
- TreeFelled
- StumpDropped
- StumpStolen
- StumpDelivered
- BatHit
- Flung
- SpectacleSpawned
- SpectacleFelled
- WeatherStruck
- WeatherPlanted
- SpecimenPlanted (Pre-planted Branch entry)
- SpecimenWatered (silhouette reel resolved; Growing transition confirmed)
- SpecimenRemoved (durable shovel removal of a PrePlanted or Growing specimen)
- IndexTreeDiscovery
- IndexPetDiscovery
- ShopOpened
- ProductPrompted
- ProductGranted
- BoostActivated
- BoostExpired
- GoalClaimed

The list is an approved design allowlist. Pet events must not be emitted for invented pet content. Goal and shop events must correspond to actually approved and implemented systems.

### Health reporting

- Record a sampled server-memory event.
- Check the Roblox Error Report one hour after every publication.
- Record whether the check was performed; do not mark it passed without evidence.

## 11. UX and analytics verification checklist

| Requirement | Evidence needed |
|---|---|
| One contextual mobile action / touch-target readability | On-device or mobile-runtime test |
| Minimum 14 px text and safe-area handling | Screenshot/layout inspection on target aspect ratios |
| At least 30 FPS target | Recorded 10-minute baseline-phone session |
| Stable memory | Before/after memory measurements during the same session |
| Low-quality effect fallback | Runtime check that silhouettes/beams/essential sound remain |
| Accessibility | Verify sound-visual counterpart, screen-shake option and smooth-rendering option |
| Analytics event payloads | Mock tests for event names/shape/limits |
| Analytics delivery | Separate LIVE dashboard evidence; mocks do not prove delivery |
| Post-publish health | Error Report checked one hour after actual publication |

## 12. Sources and dependencies

- Master Guide v1.5 §§7.6, 8.6, 9; Decision D80 for current coin-economy values.
- Decisions D13, D32-D33 and D44.
- [[02 Game/04 Collection and Player UI/UX and Feel|UX and Feel]], [[02 Game/04 Collection and Player UI/Tree Index, Pet Index and HUD Specification|Tree Index, Pet Index and HUD Specification]], [[14 Data, Remotes, Persistence and Security]], and the relevant gameplay fields.
