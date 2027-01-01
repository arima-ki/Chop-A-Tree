---
title: Field Specification - Weather and Events
tags: [game, field, weather, events, bloodmoon, colossal]
updated: 2026-12-31
authority: Master Guide v1.5; Economy Values; Decisions D15, D24-D26, D48-D49, D61-D64, D71, D74, D77, D80 and D84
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

Weather luck affects only the size roll made when a Pre-planted Branch is watered. It does not increase tree spawn rates, mutation chance, movement or combat. Under D90, the size-luck source rule is max(Branch Luck, the weather-luck candidate saved on the Branch at planting, the highest pending one-use pet size-luck candidate, Bloodmoon ×7 when valid). **Paid Luck ×2 is removed.** These sources do not multiply.

When a player plants a fresh Branch on an active struck area, the server records that weather's eligible size-luck candidate and applies its mutation to that specimen during Pre-planted. The weather candidate remains attached to that Branch until watering, even after the temporary strike area or sky effect ends. Watering locks the winning size-luck source/value and the one size result; the pet candidate is consumed only after the Watering result is durably confirmed.

**Bloodmoon is intentionally absent from this ordinary-weather table.** Its event-owned mapping is recorded separately in §5: Crimson identity and ×7 size-luck reference. This is not a normal weather candidate or random five-minute roll.


## 3. Ordinary weather strike mechanics

The supporting Economy Values calculation record contains this ordinary-weather schedule. It is a design/model record, not proof of a running WeatherService:

- Weather roll is evaluated every **5 minutes**.
- Only one weather starts per roll.
- If multiple candidates would tie, the rarer weather wins.
- When weather starts, each online player has a **25% chance** to be struck.
- The affected/struck area lasts **5 minutes**. A fresh Branch planted on that area while it is active receives the mapped mutation and saves the applicable event-luck candidate for the later Watering roll. An already Pre-planted Branch, Watering specimen or Growing tree is not retroactively mutated. A strike is not applied to an offline specimen; missed weather mutation events are not replayed when the player rejoins. Whether a strike is queued or skipped when no eligible fresh Branch is planted during the active area remains OPEN.
- The sky effect lasts **3 minutes**.
- With the three ordinary-weather candidates only, the current calculation model estimates approximately **1.1388 player strikes per hour of play**. This is a model result from the approved candidate probabilities, not a runtime measurement.

Bloodmoon is excluded from the ordinary-weather schedule. Its separate event start is scheduled once per hour under §5. Exact ordinary-weather probability rows remain:
- Galewind: 25% per five-minute roll; approximately 2.4 per hour.
- Midas Rain: 12% per five-minute roll; approximately 1.3 per hour.
- Thunderstorm: 6% per five-minute roll; approximately 0.7 per hour.

The former Bloodmoon 1.84%-per-five-minute-roll / 20%-per-hour value is **HISTORICAL AND SUPERSEDED**; it must not be used as a current weather probability or event schedule.


## 4. Size luck is not mutation income

Weather luck affects only the one-time size roll when a Pre-planted Branch is watered. Mutation identity and mutation income multipliers are separate fields. A weather mutation can be added only when a fresh Branch is planted on an active struck area; watering locks its mutation set and saved size-luck inputs.

Examples:
- Branch Luck ×4.69 (1 h online) with ordinary Thunderstorm ×4 uses ×4.69, because the largest valid source wins.
- A fresh Branch planted during an eligible Bloodmoon ×7 strike saves the ×7 event source; that Branch uses ×7 at watering unless a higher valid Branch/pet source applies.
- Branch Luck ×4.69, weather ×4 and pet size luck ×3.14 resolve to ×4.69. They do not combine.
- Weather ×4 and pet size luck ×3.14 resolve to ×4. The weather candidate is attached to the individual Branch at placement; a pet candidate is a pending one-use source for the player's next valid Watering.
- Every source uses the same normalized size function defined in Master Guide §5.6 and Field 05: weights [80, 15L, 4.5L, 0.5L], denominator 80 + 20L. The same server function powers the size roll and displayed odds. A weather mutation modifies income only after it is successfully applied during Pre-planted, using the approved rarity-specific matrix in [[03 Trees and Specimens]].

The probability function accepts any valid effective luck value; no separate hand-entered ×1.5/×4/×7 tables are needed. All displayed odds must be generated from the same normalized function used by the server roll. There is no paid Luck product or paid probability modifier under D90.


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
- how the event weather applies its Crimson mutation only to an eligible Pre-planted Branch during the live event, and stores/applies its ×7 size-luck candidate for the later watering-time size roll under the highest-source-only rule, plus start/end/cleanup behavior;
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

Colossal income now uses its home-biome Common Small base-income rate, its variant's Colossal base multiplier, the actual rolled size multiplier, Celestial ×2.50 and a Colossal mutation-income product that is **not yet numerically defined**:

ColossalIncomePerSecond = 10^(homeBiomeTier − 1) × ColossalBaseMultiplier × RolledSizeMultiplier × 2.50 × ColossalMutationProduct (D84; total ≤ ×80)

The old fixed-Gigantic size and fixed event final factors ×37.5/×40.625/×43.75/×46.875/×50/×53.125 are superseded. The event base multipliers ×3.00/×3.25/×3.50/×3.75/×4.00/×4.25 and Celestial ×2.50 remain. The ordinary Common-to-Secret mutation matrix does not define Colossal mutation income factors; D84 defines the Colossal mutation mapping (Secret-column product; total capped at ×80). Totem bonuses remain excluded under D64 unless separately changed. Colossal remains outside the ordinary-tree ×40 cap.

Before any extra Colossal mutations, expected size factors are ×1.1752 at Branch Luck ×1.10 and ×1.6055 at Branch Luck ×11.70 (9 hours). Tree of Life's expected factor before extra mutations is therefore ×12.487 at initial Branch Luck and ×17.059 at the 9-hour cap (Colossal base ×4.25 × Celestial ×2.50 × expected size factor). These multiply the Heaven's Garden Common Small base rate of 10^5 = 100,000 coins/second. These are cohort expected values, not fixed guarantees for one tree. This is materially lower than the old locked-Gigantic value; do not raise Colossal base multipliers to compensate without C61 simulation and separate owner approval.

### Colossal event lifecycle (D85, proposed, delegated 2026-12-30)

- **Event window:** 30 minutes from the UTC hour (D86). The event instance ID is the UTC hour key. Every server derives the same variant and ID (D64).
- **Expiry at 30 minutes (D86):** an unfinished battle despawns. It grants no specimen, no coins and no reward. Progress does not carry over and is not replayed.
- **Empty servers:** no instance is kept for a server with no eligible players. When a player joins mid-hour, the server derives the current hour's variant and starts a fresh instance at zero progress. Nothing is saved between servers (D64).
- **Despawn:** the local Colossal model is removed when its instance closes. Tree Index history is not affected.
- **Shutdown:** a server shutdown closes its instances silently. Nothing is persisted.
- **Scheduler:** the recurring scheduler stays off until this rule is implemented and verified in the test place.

### Colossal window, HP and damage eligibility (D86, delegated, owner-directed 2026-12-30)

- **Window:** 30 minutes from the UTC hour. At 30 minutes an unfinished Colossal despawns with no specimen, no coins and no reward. The owner's 20–30 minute range is met at its upper bound.
- **Event HP:** 600 × 50 × 3^(t−1) = **30,000 × 3^(t−1)** for home tier t. Tier 1–6: 30,000 / 90,000 / 270,000 / 810,000 / 2,430,000 / 7,290,000.
- **Derivation:** ordinary HP(t) = 50 × 3^(t−1); axe damage(a) = 10 × 3^(a−1); swing cooldown 0.6 s. For N players with axes of tier t or higher and uptime u, fight time = 1,800 / (N × u) seconds.
- **Group check (axes at the Colossal's tier or higher):** at 50% uptime, 4 players finish in 15 minutes (15-minute margin), 3 in 20, 2 in 30 (edge, fails). At 30% uptime, 4 players finish in 25 minutes; 3 do not finish.
- **Damage (D87):** no axe tier is required. Every axe damages a Colossal with its normal damage, 10 × 3^(a−1). Against a matched hit, an axe one tier lower does one third and two tiers lower one ninth, so weak axes barely move the health bar.
- **Strong-axe cap (D87):** one swing never does more than a tier-t axe (the Colossal's home tier). Without this, a tier 6 axe would fell a tier 1 Colossal in 13 swings, about 8 seconds.
- **Reward reach:** at 50% uptime, reaching 10% takes 6 minutes with a matched or better axe, 18 minutes one tier below and 54 minutes two tiers below (outside the 30-minute window).
- **Reward eligibility:** unchanged, 10% of maximum event HP (Field 07 §6).
- **Supersedes:** the 10–20 minute target in Field 07, and D85's one-UTC-hour expiry.
- **Design parameter:** 600 is a balance constant. Playtest in the test place (LIVE, owner-run) before adoption.

### Colossal health and fight duration — RESOLVED by D86 (history below)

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

An earlier Master Guide version records a 28-day season and a generic minimum 48-hour limited-event window (D29). The owner later questioned whether Seasons and Goals were actually intended launch features. Do not assume a season launches or create season resets/rewards from this one line. See [[12 Goals and Live Operations]] for the approval audit.

## 8. Sources and dependencies

- Master Guide v1.5 S1, S18; §§5.6, 5.13, 8.4, 10; Decisions D80 and D84.
- Decisions D15, D24-D26, D29, D48, D49 and D61-D63.
- [[03 Development/02 Phase 1 - Core Vertical Slice/07 Economy Engineering/Economy Values|Economy Values]] — source of the ordinary-weather strike model and existing weather-luck mapping.
- [[02 Biomes]], [[03 Trees and Specimens]], [[04 Stump Extraction and Combat]], [[08 Totems]], [[13 Eggs and Pets]], [[14 Data, Remotes, Persistence and Security]].
