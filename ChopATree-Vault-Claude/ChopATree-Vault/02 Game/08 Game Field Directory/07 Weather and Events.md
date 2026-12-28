---
title: Field Specification - Weather and Events
tags: [game, field, weather, events, bloodmoon, colossal]
updated: 2026-12-29
authority: Master Guide v1.4; Economy Values; Decisions D15, D24-D26, D48-D49, D61-D64, D71, D74 and D77
---

# Field 07 — Weather and Events

> [!important] Purpose
> This page separates the three ordinary weather effects from the first-release Bloodmoon themed event and the Colossal events. Ordinary weather and Bloodmoon may assign mutation effects only to an eligible Pre-planted Seed. Size-luck inputs are resolved when the seed is watered; no weather strike starts growth. The former 20%-per-hour ordinary-weather chance is superseded by D74.

## 1. Core distinction

**Ordinary weather** is a weather roll/strike that can apply a mutation to a Pre-planted Seed and provide a size-luck input that is resolved when that seed is watered.

**Limited-time event** is a scheduled themed gameplay period with its own event state and content.

Bloodmoon is not ordinary or regular weather. It is the first themed event included in the first public release, with a dedicated event-weather state and event-only content. The previously approved cadence remains: the event begins **exactly once every hour**. This is an hourly scheduled start, not a 20%-per-hour chance or a row in the ordinary weather roll. The exact UTC anchor and cross-server synchronization remain open.

## 2. Ordinary weather mapping

The owner approved the existing mapping of weather to mutation identity and size-luck multiplier. Preserve these mappings:

| Weather | Mutation identity | Size-luck multiplier | Mapping status |
|---|---|---:|---|
| Galewind | Windborne | ×1.5 | APPROVED |
| Midas Rain | Gilded | ×2 | APPROVED |
| Thunderstorm | Stormbark | ×4 | APPROVED |

Weather luck affects only the size roll made when a Pre-planted Seed is watered. It does not increase tree spawn rates, mutation chance, movement or combat. If another approved luck source is active, use the single highest applicable luck value; do not multiply weather luck by the paid Luck product. The new per-seed elapsed-time luck value is included as a candidate source under D77, but its exact curve and display remain OPEN.

**Bloodmoon is intentionally absent from this ordinary-weather table.** Its event-owned weather mapping is recorded separately in §5: Crimson identity and ×7 size-luck reference. This is not a normal weather candidate or random five-minute roll.

## 3. Ordinary weather strike mechanics

The supporting Economy Values calculation record contains this ordinary-weather schedule. It is a design/model record, not proof of a running WeatherService:

- Weather roll is evaluated every **5 minutes**.
- Only one weather starts per roll.
- If multiple candidates would tie, the rarer weather wins.
- When weather starts, each online player has a **25% chance** to be struck.
- The affected/struck area lasts **5 minutes** and may apply its mutation to an eligible Pre-planted Seed. Whether a strike is queued or skipped when no eligible seed exists, and whether offline players can receive a strike, remain OPEN.
- The sky effect lasts **3 minutes**.
- With the three ordinary-weather candidates only, the current calculation model estimates approximately **1.1388 player strikes per hour of play**. This is a model result from the approved candidate probabilities, not a runtime measurement.

Bloodmoon is excluded from the ordinary-weather schedule. Its separate event start is scheduled once per hour under §5. Exact ordinary-weather probability rows remain:
- Galewind: 25% per five-minute roll; approximately 2.4 per hour.
- Midas Rain: 12% per five-minute roll; approximately 1.3 per hour.
- Thunderstorm: 6% per five-minute roll; approximately 0.7 per hour.

The former Bloodmoon 1.84%-per-five-minute-roll / 20%-per-hour value is **HISTORICAL AND SUPERSEDED**; it must not be used as a current weather probability or event schedule.

## 4. Size luck is not mutation income

Weather luck affects only the one-time size roll when a Pre-planted Seed is watered. Mutation identity and mutation income multipliers are separate fields. A weather mutation can be added only while the specimen remains Pre-planted; watering locks its mutation set.

Examples:
- A weather effect with ×4 size luck uses the Luck ×4 size table if that table exists in the approved active configuration; the v1.4 numeric table explicitly provides base and Luck ×2 distributions only.
- Paid Luck ×2 and weather ×4 do not combine into ×8. The effective value is the greater applicable source, ×4.
- A weather-created mutation can modify income after it is assigned, using the tree's rarity-specific mutation multiplier in [[03 Trees and Specimens]].

**Open implementation/data dependency:** Master Guide v1.4 explicitly prints the base and Luck ×2 size probability tables. The full probability distribution for ×1.5, ×4 and ×7 must be available in the approved current Config/model before a client displays those odds. Do not invent additional probability rows.

## 5. Bloodmoon — first-release themed event (D74)

Bloodmoon is the **first themed event included in the first public release**. It is a dedicated limited-time event with its own unique Bloodmoon event weather. It is not ordinary or regular weather and must never appear in the standard weather rotation.

Approved first-release scope:
- a unique, event-only Bloodmoon weather experience with its own event state and appearance;
- the event-owned Crimson mutation identity and ×7 size-luck reference, kept separate from ordinary weather;
- a dedicated **Bloodmoon Egg**, separate from the six ordinary Egg Shop categories;
- multiple distinct Bloodmoon-exclusive pet types hatchable from the Bloodmoon Egg;
- player-facing event behavior and the required server-owned state/remotes;
- the previously approved start cadence of **exactly once per hour**. This is a scheduled event start, not a 20% chance.

The Bloodmoon event weather is not a random candidate in the five-minute ordinary-weather roll. Ordinary Galewind, Midas Rain and Thunderstorm remain the only current ordinary weather candidates.

Still OPEN and required before implementation/release:
- exact event duration, phase sequence and player objective;
- exact UTC start anchor, schedule source and global/cross-server synchronization, including join-mid-event and reconnect behavior;
- how the event weather applies its Crimson mutation to a Pre-planted Seed and stores/applies its ×7 size-luck reference for the later watering-time size roll, plus its start/end/cleanup behavior;
- event reward content, eligibility, calculation, claim and idempotency rules;
- Bloodmoon Egg acquisition method, event currency or other cost, price, hatch odds and catalogue behavior;
- the exact Bloodmoon pet roster/count/names/rarities, abilities, passive values, equip capacity and Pet Index handling;
- server/remote contracts, rate limits, persistence, failure recovery and mobile performance budgets.

Do not invent any of these open values or mechanics. The first-release event scope is approved, but the detailed event loop must be specified and tested before public launch. All models, egg/pet visuals, weather visuals, animations, VFX and audio assets are supplied by the owner/modelers; this document does not create or implement assets.

## 6. Six Colossal Tree Events — D64

Colossal is a rare, event-only tree grade **above all six ordinary rarities**. It is not an ordinary tree-slot outcome. Every hour at the exact UTC boundary (XX:00 UTC), all live servers derive the same global **5% chance result** from the shared UTC hour key and the same server-only deterministic seed. Servers do not make independent rolls. If the global roll succeeds, a second conditional weighted selection chooses one of the six biome-native variants below. Every live server derives the same variant and global event ID, then creates its own local battle instance; health/damage is not one shared cross-server pool.

### Global chance and six variants

| Home biome | Colossal variant | Share after global success | Actual chance per UTC hour | Base-income multiplier | Final locked specimen factor | Target ground footprint |
|---|---|---:|---:|---:|---:|---:|
| Mossroot Glade | Natureroot Symph | 40% | 2.00% | ×3.00 | ×37.500 | 30% |
| Emberleaf Woods | Emberheart Sovereign | 25% | 1.25% | ×3.25 | ×40.625 | 32% |
| Sunscar Dunes | Cactussile Comb | 15% | 0.75% | ×3.50 | ×43.750 | 34% |
| Glimmervault | Prismcore Colossus | 10% | 0.50% | ×3.75 | ×46.875 | 36% |
| Moonwhisper Grove | Moonveil Elder | 7% | 0.35% | ×4.00 | ×50.000 | 38% |
| Seraph Haven | **Tree of Life** | 3% | **0.15%** | **×4.25** | **×53.125** | **40%** |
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

A delivered/planted Colossal specimen uses its home-biome Common Small base-income rate and the variant's Colossal base-income multiplier, then the fixed Gigantic size ×5 and Celestial factor ×2.5:

ColossalIncomePerSecond = 125^(homeBiomeTier − 1) × ColossalBaseMultiplier × 5 × 2.5

Final locked factors are ×37.5, ×40.625, ×43.75, ×46.875, ×50.0 and ×53.125. Celestial remains exclusive to Colossal. Ordinary weather mutations, ordinary size rolls, mutation stacking and totem bonuses do not additionally apply to this locked event specimen. D77's Pre-planted Seed watering system does not automatically supersede this event-only locked Colossal formula; whether any Colossal event specimen can use the new mutation/age-luck stage remains OPEN under C57. The ordinary-tree ×40 complete-modifier cap is unchanged for ordinary trees; Colossal uses its separate event-only formula and is not clipped by that ordinary cap.

Tree of Life uses the Seraph Haven Common Small base rate (125^5 = 30,517,578,125 coins/second) and ×53.125, approximately **1.621 trillion coins/second**. This is a deliberately exceptional endgame income value and a significant economy-inflation risk. Validate its effect on the coin cap, progression and long-term sinks before release.

### Colossal health and fight duration — OPEN

The owner wants the Colossal battle to be a substantial 10–20-minute group encounter. Exact event health, combat contribution limits and completion-time calculations remain OPEN for a separate safe gameplay review. Do not derive the event's final health from ordinary tree HP or assume that the income multiplier is also an HP multiplier. Keep the event implementation gated until the event combat specification and owner/modeler assets are reviewed.

### Arrival, rewards and physical specimen

The existing approximately 20-second arrival warning, five presentation stages (arrival, bark at 70% remaining HP, branches at 40%, roots at 15%, collapse), dramatic fall and stump beam remain.

The existing D48 rewards remain unchanged:
- Eligibility requires at least 10% of maximum event HP in server-applied contribution and connection at reward resolution.
- Each eligible connected contributor receives the shared base reward of 10 reward-income minutes, plus an individual contribution bonus of up to 20 minutes.
- Reward coins use the existing D48 formula; event reward values and contribution rules are not changed by D64.
- The unique global UTC-hour event ID is the per-player idempotency key across server hops.

The single physical specimen for each local server event instance drops approximately **1–2 meters in front of the highest-damage eligible connected contributor**, using the D43 tie-break. The contributor determines the drop position, not guaranteed ownership. It remains contestable and follows normal carry/delivery; it is not automatically inserted into inventory and is not cloned within that local event instance. Its uncarried stump lifetime remains 20 seconds under D60.

The event expiration/abandonment timeout and behavior if an unfinished local instance reaches the next UTC hour remain OPEN (C47). Do not enable the recurring scheduler until cleanup and overlap behavior are resolved.


## 7. Other event and schedule boundaries

Master Guide v1.4 records a 28-day season and a generic minimum 48-hour limited-event window (D29). The owner later questioned whether Seasons and Goals were actually intended launch features. Do not assume a season launches or create season resets/rewards from this one line. See [[12 Goals and Live Operations]] for the approval audit.

## 8. Sources and dependencies

- Master Guide v1.4 S1, S18; §§5.6, 5.13, 8.4, 10.
- Decisions D15, D24-D26, D29, D48, D49 and D61-D63.
- [[03 Development/02 Phase 1 - Core Vertical Slice/07 Economy Engineering/Economy Values|Economy Values]] — source of the ordinary-weather strike model and existing weather-luck mapping.
- [[02 Biomes]], [[03 Trees and Specimens]], [[04 Stump Extraction and Combat]], [[08 Totems]], [[13 Eggs and Pets]], [[14 Data, Remotes, Persistence and Security]].
