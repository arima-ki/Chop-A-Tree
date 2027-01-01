---
title: Field Specification - Weather and Events
tags: [game, field, weather, events, bloodmoon, colossal]
updated: 2027-01-01
authority: Master Guide v1.5; Economy Values; Decisions D15, D24-D26, D48-D49, D61-D64, D71, D74, D77, D80, D84 and D92-D97
---

# Field 07 — Weather and Events

> [!important] Purpose
> This page separates the three ordinary weather effects from the first-release Bloodmoon themed event and the Colossal events. Ordinary weather and Bloodmoon may assign mutation effects only to an eligible Pre-planted Branch. Size-luck inputs are resolved when the branch is watered; no weather strike starts growth. The former 20%-per-hour ordinary-weather chance is superseded by D74.

## 1. Core distinction

**Ordinary weather** is a weather roll/strike that can apply a mutation to a Pre-planted Branch and provide a size-luck input that is resolved when that branch is watered.

**Limited-time event** is a scheduled themed gameplay period with its own event state and content.

Bloodmoon is not ordinary or regular weather. It is the first themed event included in the first public release, with a dedicated event-weather state and event-only content. The previously approved cadence remains: the event begins **exactly once every hour**. This is an hourly scheduled start, not a 20%-per-hour chance or a row in the ordinary weather roll. The exact UTC anchor and cross-server synchronization remain open.

## 2. Ordinary weather mapping

The owner approved the existing mapping of weather to mutation identity and size-luck multiplier. Preserve these mappings:

| Weather | Mutation identity | Size-luck multiplier | Mapping status |
|---|---|---:|---|
| Galewind | Windborne | ×1.5 | APPROVED |
| Midas Rain | Gilded | ×2 | APPROVED |
| Thunderstorm | Stormbark | ×4 | APPROVED |

Weather luck affects only the size roll made when a Pre-planted Branch is watered. It does not increase tree spawn rates, mutation chance, movement or combat. Branch Luck starts at ×1.10 and follows the D81 curve/cap; online/offline accrual remains unchanged. Under D93, Branch Luck is the base and external size-luck bonuses add above ×1.00: `L_final = L_branch × [1 + (L_weather − 1) + (L_pet − 1) + (L_paid − 1) + (L_event − 1)]`. Inactive/unavailable sources contribute ×1.00; paid Luck ×2.00 adds +1.00 to the external bonus sum. Weather, pet, purchased and event luck no longer compete by maximum or multiply one another. The server locks the combined value at accepted watering.

**Bloodmoon is intentionally absent from this ordinary-weather table.** Its event-owned weather mapping is recorded separately in §5: Crimson identity and ×7 size-luck reference. This is not a normal weather candidate or random five-minute roll.

## 3. Ordinary weather and mutation strike mechanics

D97 is the active design schedule. It is a calculation and implementation contract, not evidence of a running WeatherService.

### Hourly weather structure
- The hourly cycle begins with the D74 Bloodmoon event-weather window lasting **10 minutes**.
- The remaining **50 minutes** contain five consecutive **10-minute ordinary-weather selection windows**.
- Weather windows do not overlap. Each active weather lasts the full 10-minute window.
- At the start of each ordinary window, the server evaluates the three ordinary-weather candidates. If multiple candidates succeed, the rarer weather wins in this order: Thunderstorm, Midas Rain, Galewind. If none succeeds, that slot is clear.
- Bloodmoon remains a separately scheduled event once per hour. Its exact UTC anchor and cross-server synchronization remain implementation dependencies under D74.

### Ordinary weather selection chances

| Candidate | Mutation | Candidate chance per 10-minute ordinary window | Effective selected probability |
|---|---|---:|---:|
| Galewind | Windborne | 31.3080339% | 24.816% |
| Midas Rain | Gilded | 14.5862069% | 13.536% |
| Thunderstorm | Stormbark | 7.20% | 7.20% |
| Clear | None | — | 54.448% |

The rarer-weather priority is Thunderstorm, then Midas Rain, then Galewind. The five ordinary slots/hour produce model expectations of 1.2408 Galewind, 0.6768 Midas Rain and 0.36 Thunderstorm windows per hour.

### Mutation strike checks
- Every active 10-minute weather window, including Bloodmoon, schedules five player-level mutation checks at elapsed minutes **0, 2, 4, 6 and 8**.
- Each connected player with a Ready profile and at least one eligible Pre-planted Branch has an independent **8.183%** server-side chance per pulse.
- A player may receive at most **one successful mutation strike per weather window**. After success, that player's remaining checks for the same window are skipped.
- A failed chance may retry at the next scheduled pulse while the same weather window remains active.
- Before rolling, the server excludes all Branches already containing the current weather's mutation. If no eligible Branch remains, no chance roll occurs and no queued or offline replay is created.
- If the chance succeeds, the server uniformly selects one remaining eligible Branch and applies the mutation once. The server never accepts a client-selected target.
- The same weather mutation may exist on different Branches, but not more than once on one Branch. Other distinct mutations may accumulate under D94.
- Growing, Watering, removed, unowned and invalid Branches are never eligible. Accepted watering closes mutation acquisition permanently.
- Missed pulses while offline or while a profile is not Ready are not replayed.

### Rate comparison — model calculation, not runtime measurement
- Previous ordinary-weather baseline: 4.5552 selected windows/hour × 25% = **1.1388 expected player strikes/hour**. This is the baseline rate to preserve.
- D97: 2.2776 expected ordinary windows plus one scheduled Bloodmoon window = **3.2776 active weather windows/hour**. The target chance of one strike per window is 1.1388 ÷ 3.2776 = **34.7449%**.
- Five independent pulses must yield that event-level chance, so q = 1 − (1 − 0.3474493532)^(1/5) = **8.183% per pulse**. With one success maximum per player/window, expected total strikes = 3.2776 × 0.3474493532 = **1.1388 per player-hour**, assuming the player has eligible Branches at the pulses.
- Expected ordinary-weather active time remains **22.776 minutes/hour**: 4.5552 × 5 minutes previously, versus 2.2776 × 10 minutes under D97. Bloodmoon adds its separate scheduled 10-minute event-weather window.

The old five-minute roll, five-minute struck area, three-minute sky effect and one-shot 25% player strike are superseded. The former Bloodmoon ordinary-weather probability is already historical under D74.

## 4. Size luck is not mutation income

Weather size luck affects only the one-time size roll when a Pre-planted Branch is watered. A weather mutation is a separate permanent income modifier: once successfully applied, it contributes its bonus above ×1.00 to the additive mutation factor in Master Guide §5.7. Do not confuse the weather's size-luck value with its mutation-income multiplier. A weather mutation can be added only while the specimen remains Pre-planted; accepted watering locks the mutation set.

Examples under D92:
- Branch Luck ×4.69, Thunderstorm ×4 and paid Luck ×2 combine to ×23.45 before any pet/event factor: `4.69 × [1 + 3 + 1]`.
- A fresh Branch ×1.10 during an eligible Bloodmoon ×7 with no other active source uses ×7.70 before any paid/pet factor.
- The final value is captured once at watering; later weather, pet, paid or event changes do not alter the stored roll.
- Every source uses the same normalized size function defined in Master Guide §5.6 and Field 05: weights `[80, 15L, 4.5L, 0.5L]`, denominator `80 + 20L`, with L set to the D93 additive external-bonus result. The same server function powers the size roll and displayed odds. The former max-source examples and odds are historical and must be recalculated before display. A weather mutation modifies income only after it is successfully applied during Pre-planted Branch, using the approved rarity-specific matrix in [[03 Trees and Specimens]].

The probability function accepts any valid effective luck value; no separate hand-entered ×1.5/×4/×7 tables are needed. All displayed odds must be generated from the same normalized function used by the server roll.

## 5. Bloodmoon — first-release themed event (D74)

Bloodmoon is the **first themed event included in the first public release**. It is a dedicated limited-time event with its own unique Bloodmoon event weather. It is not ordinary or regular weather and must never appear in the standard weather rotation.

Approved first-release scope:
- a unique, event-only Bloodmoon weather experience with its own event state and appearance;
- the event-owned Crimson mutation identity and ×7 size-luck reference, kept separate from ordinary weather;
- a dedicated **Bloodmoon Egg**, separate from the six ordinary Egg Shop categories;
- multiple distinct Bloodmoon-exclusive pet types hatchable from the Bloodmoon Egg;
- player-facing event behavior and the required server-owned state/remotes;
- the previously approved start cadence of **exactly once per hour**. This is a scheduled event start, not a 20% chance.

The Bloodmoon event weather occupies its own 10-minute hourly event window and is not an ordinary candidate. Ordinary Galewind, Midas Rain and Thunderstorm remain the only ordinary weather candidates; their five 10-minute selection windows follow the Bloodmoon window each hour.

Still OPEN and required before implementation/release:
- phase sequence and player objective;
- exact UTC start anchor, schedule source and global/cross-server synchronization, including join-mid-event and reconnect behavior;
- detailed phase/objective, reward and UTC/cross-server synchronization implementation. D97 fixes the event-weather window at 10 minutes and Crimson mutation cadence at five two-minute pulses with 8.183% player-level checks; the ×7 size-luck source remains governed by D93 and is locked at watering;
- event reward content, eligibility, calculation, claim and idempotency rules;
- Bloodmoon Egg acquisition method, event currency or other cost, price, hatch odds and catalogue behavior;
- the exact Bloodmoon pet roster/count/names/rarities, abilities, passive values, equip capacity and Pet Index handling;
- server/remote contracts, rate limits, persistence, failure recovery and mobile performance budgets.

Do not invent any of these open values or mechanics. The first-release event scope is approved, but the detailed event loop must be specified and tested before public launch. All models, egg/pet visuals, weather visuals, animations, VFX and audio assets are supplied by the owner/modelers; this document does not create or implement assets.

## 6. Six Colossal Tree Events — D64

Colossal is a rare, event-only tree grade **above all six ordinary rarities**. It is not an ordinary tree-slot outcome. Every hour at the exact UTC boundary (XX:00 UTC), all live servers derive the same global **5% chance result** from the shared UTC hour key and the same server-only deterministic seed. Servers do not make independent rolls. If the global roll succeeds, a second conditional weighted selection chooses one of the six biome-native variants below. Every live server derives the same variant and global event ID, then creates its own local battle instance; health/damage is not one shared cross-server pool.

### Global chance and six variants

| Home biome | Colossal variant | Share after global success | Actual chance per UTC hour | Base-income multiplier | D77 size roll | Target ground footprint |
|---|---|---:|---:|---:|---:|---:|
| Mossroot Glade | Natureroot Symph | 40% | 2.00% | ×3.00 | size roll (D77) | 30% |
| Emberleaf Woods | Emberheart Sovereign | 25% | 1.25% | ×3.25 | size roll (D77) | 32% |
| Sunscar Dunes | Cactussile Comb | 15% | 0.75% | ×3.50 | size roll (D77) | 34% |
| Glimmervault | Prismcore Colossus | 10% | 0.50% | ×3.75 | size roll (D77) | 36% |
| Moonwhisper Grove | Moonveil Elder | 7% | 0.35% | ×4.00 | size roll (D77) | 38% |
| Seraph Haven | **Tree of Life** | 3% | **0.15%** | **×4.25** | **size roll (D77)** | **40%** |
| **Total** | | **100%** | **5.00%** | | | |

The conditional shares total 100%. Actual per-hour variant chance equals 5% multiplied by its conditional share. Tree of Life is the rarest and highest-income Colossal. It is no longer the ordinary Secret species name; the Seraph Haven ordinary Secret name is OPEN.

### UTC synchronization and event identity

The shared hour key is the Unix timestamp at the start of the UTC hour: hourKey = floor(serverUnixTime / 3600) × 3600. Every server uses the same hour key, deterministic selection algorithm and fixed server-only seed/salt. The resulting event ID is stable for that UTC hour (for example, Colossal:<hourKey>). Local device time and local timezone must never decide the roll. The server starts the approximately **20-second warning at XX:00 UTC**; after the warning, the event tree appears at the chosen variant's fixed home-biome anchor.

Each server hosts a local copy of the same globally selected variant, not one shared health bar. The same global event ID is used for per-player reward idempotency, preventing duplicate event rewards when a player changes servers. The event's completion/timeout state across servers is not one shared battle state; local battle results remain local, while the event's identity and reward-claim key are global.

Roblox documents Workspace:GetServerTimeNow() as a synchronized server-time estimate for experiences that need the same real-world timing across clients/timezones. Use server-derived UTC time for authoritative event selection; client time is only for countdown display. <Cite refs={["turn220306search0","turn220306search1"]}/>

### Fixed home-biome event anchor and model footprint

Every biome has one fixed Colossal event anchor at the **far end of that biome, just before that biome's far natural edge** (D72: no gates; the route splits around the clearing). The selected variant appears only at its own biome's anchor; it never uses the randomized ordinary spawn-marker pool. Reserve the full target footprint so ordinary tree candidates cannot occupy it.

Footprint targets are projected horizontal ground area relative to the usable area of each biome: 30%, 32%, 34%, 36%, 38% and 40% from Mossroot through Seraph Haven. These are design targets, not verified model or map measurements. Keep the approach, attack perimeter, escape route and gate access navigable around the model. Model dimensions, collision, terrain fit and mobile performance remain UNVERIFIED until owner/modeler assets and the new owner-approved Blender map/export are supplied. AI does not create or position the models.

### Colossal specimen income

Under D77, a delivered Colossal specimen is converted and placed as a Pre-planted Branch just like any other specimen. It can receive eligible event/weather/pet mutations during that stage, accumulates Branch Luck under the D77 curve, and can be watered with the player's reusable Watering Pot. The watering request closes its mutation window and rolls size once from the same Small/Medium/Large/Gigantic probability function. All six Colossal variants use this lifecycle.

Colossal income uses its home-biome Common Small base-income rate, its variant's Colossal base multiplier, the actual rolled size multiplier, Celestial ×2.50 and the D84 Colossal mutation product:

`ColossalIncomePerSecond = 10^(homeBiomeTier − 1) × min(80, ColossalBaseMultiplier × RolledSizeMultiplier × 2.50 × ColossalMutationProduct)`

D84 defines the product across distinct acquired Colossal-eligible mutations. The five weather/stump types use their Secret-column values (Windborne ×1.75, Gilded ×2.50, Stormbark ×4.00, Crimson ×5.50, Notorious ×1.50). The nine pet-sourced types use their D94 rarity-independent values (Mossbound ×1.10, Rootsong ×1.20, Aurora Veil ×1.15, Stoneheart ×1.25, Tempest Crown ×1.25, Phoenix Ash ×1.25, Starlit Bloom ×1.30, Eclipse Mark ×1.25, Breathfire ×1.35). Repeated types count once. D94's additive formula remains for ordinary Common-to-Secret trees only; it does not replace D84. Totem bonuses remain excluded under D64. Colossal remains outside the ordinary-tree ×40 cap.

Before additional mutations, Tree of Life's expected modifier is ×12.487 at fresh Branch Luck ×1.10 and ×17.0587 at the nine-hour Branch Luck point ×11.7022. These multiply Heaven's Garden's Common Small base rate of 100,000 Coins/second. Apply the ×80 ceiling per size result before averaging. The following Stormbark/Crimson examples assume Branch Luck only at the accepted watering instant; an attached mutation remains even if the source weather has ended, and D93 external size-luck sources are included only when active at watering. At nine-hour Branch Luck, one Stormbark yields per-size modifiers ×42.50/×63.75/×80/×80 and an expected capped modifier of ×61.3643 (about 6.14 million Coins/second; 18.63% of outcomes hit the cap). One Crimson yields ×58.4375/×80/×80/×80 and an expected capped modifier of ×74.5071 (about 7.45 million Coins/second; 74.53% hit the cap). The all-14-type raw mutation product is ×939.0332 and is capped at every size. These are mathematical probability-weighted expected values and upper bounds, not frequency-weighted live-economy results.

### Colossal event lifecycle (D85/D86 — OWNER-APPROVED FOR IMPLEMENTATION)

- **Global window:** fixed to `HH:00`–`HH:30` UTC; the UTC hour key is the global event ID and every server derives the same selected variant.
- **Expiry:** at `HH:30`, every unfinished local battle closes with no specimen, coins or reward. Progress is not carried over or replayed; damage/reward requests after closure are rejected. A win/reward counts only when the server-authoritative completion transition is durably committed before the cutoff; the cutoff wins a same-time race.
- **Late join:** while the window is active, a joining player may start a fresh local instance at zero progress, using the same global ID/variant and the same `HH:30` cutoff. No instance starts after the cutoff.
- **Empty servers:** no instance is kept when there are no eligible players. Local instances do not share health or progress across servers.
- **Cleanup:** close local event state, remove its event model and temporary effects, disconnect event-owned connections, cancel scheduled work and make closure idempotent. Tree Index history is unaffected.
- **Shutdown:** a server shutdown closes its local instance silently; no battle progress is saved.
- **Implementation gate:** C47 is approved. Keep the recurring scheduler fail-closed until isolated integration tests prove cutoff enforcement, duplicate cleanup safety and event-ID reward idempotency.

### Colossal window, HP and damage eligibility (D86/D87 — OWNER-APPROVED FOR IMPLEMENTATION)

- **Window:** 30 minutes from the UTC hour. At 30 minutes an unfinished Colossal despawns with no specimen, no coins and no reward. The owner's 20–30 minute range is met at its upper bound.
- **Event HP:** 600 × 50 × 3^(t−1) = **30,000 × 3^(t−1)** for home tier t. Tier 1–6: 30,000 / 90,000 / 270,000 / 810,000 / 2,430,000 / 7,290,000.
- **Derivation:** ordinary HP(t) = 50 × 3^(t−1); axe damage(a) = 10 × 3^(a−1); swing cooldown 0.6 s. For N players with axes of tier t or higher and uptime u, fight time = 1,800 / (N × u) seconds.
- **Group check (matched-or-better axes):** at 50% uptime, 4 players finish in 15 minutes, 3 in 20 minutes, and 2 reach the 30-minute cutoff without finishing. At 30% uptime, 4 players require 25 minutes and 3 do not finish within the event window.
- **Damage (D87):** no axe tier is required. Every axe damages a Colossal with its normal damage, 10 × 3^(a−1). Against a matched hit, an axe one tier lower does one third and two tiers lower one ninth, so weak axes barely move the health bar.
- **Strong-axe cap (D87):** one swing never does more than a tier-t axe (the Colossal's home tier). Without this, a tier 6 axe would fell a tier 1 Colossal in 13 swings, about 8 seconds.
- **Reward reach:** at 50% uptime, reaching 10% takes 6 minutes with a matched or better axe, 18 minutes one tier below and 54 minutes two tiers below (outside the 30-minute window).
- **Reward eligibility:** unchanged, 10% of maximum event HP (Field 07 §6).
- **Supersedes:** the 10–20 minute target in Field 07, and D85's one-UTC-hour expiry.
- **Balance status:** 600× is owner-approved. LIVE owner-run playtesting remains required to validate encounter feel and observed completion rates; it is acceptance validation, not pending design approval.

### Historical C48 wording — SUPERSEDED BY D86/D87

The earlier OPEN statement that event health and completion-time values were not finalized predates D86/D87. The active specification is `ColossalHP(t) = 600 × ordinaryTreeHP(t)`, the fixed 30-minute UTC-hour window, D87's home-tier per-swing cap, and the existing 10% contribution threshold. Keep only the supplied map/model interfaces, global UTC synchronization, runtime cleanup and verified integration as implementation gates.

### Arrival, rewards and physical specimen

The existing approximately 20-second arrival warning, five presentation stages (arrival, bark at 70% remaining HP, branches at 40%, roots at 15%, collapse), dramatic fall and stump beam remain.

The existing D48 rewards remain unchanged:
- Eligibility requires at least 10% of maximum event HP in server-applied contribution and connection at reward resolution.
- Each eligible connected contributor receives the shared base reward of 10 reward-income minutes, plus an individual contribution bonus of up to 20 minutes.
- Reward coins use the existing D48 formula; event reward values and contribution rules are not changed by D64.
- The unique global UTC-hour event ID is the per-player idempotency key across server hops.

The single physical specimen for each local server event instance drops approximately **1–2 meters in front of the highest-damage eligible connected contributor**, using the D43 tie-break. The contributor determines the drop position, not guaranteed ownership. It remains contestable and follows normal carry/delivery; it is not automatically inserted into inventory and is not cloned within that local event instance. Its uncarried stump lifetime remains 20 seconds under D60.

The D85/D86 event-expiry and next-hour cleanup contract is approved under C47. Each local battle closes at `HH:30` UTC; unfinished progress is discarded, and no battle overlaps or carries into the next hour.


## 7. Other event and schedule boundaries

An earlier Master Guide version records a 28-day season and a generic minimum 48-hour limited-event window (D29). The owner later questioned whether Seasons and Goals were actually intended launch features. Do not assume a season launches or create season resets/rewards from this one line. See [[12 Goals and Live Operations]] for the approval audit.

## 8. Sources and dependencies

- Master Guide v1.5 S1, S18; §§5.6, 5.13, 8.4, 10; Decisions D80 and D84.
- Decisions D15, D24-D26, D29, D48, D49 and D61-D63.
- [[03 Development/02 Phase 1 - Core Vertical Slice/07 Economy Engineering/Economy Values|Economy Values]] — source of the ordinary-weather strike model and existing weather-luck mapping.
- [[02 Biomes]], [[03 Trees and Specimens]], [[04 Stump Extraction and Combat]], [[08 Totems]], [[13 Eggs and Pets]], [[14 Data, Remotes, Persistence and Security]].


## D97 status
The 10-minute weather window, hourly block structure, ordinary candidate chances, five player-level pulses and 8.183% pulse chance are approved design values. They are not proof of runtime implementation. WeatherService selection, global synchronization, provider timing, mutation persistence, watering races, HUD updates and mobile/multiplayer behavior remain UNVERIFIED.

See also [[03 Development/02 Phase 1 - Core Vertical Slice/04 Reports/D97 Weather Duration and Mutation Strike Probability 2027-01-01]] for the full calculation and comparison of the rejected 25% pulse proposal.
