---
title: Field Specification - Weather and Events
tags: [game, field, weather, events, bloodmoon, colossal]
updated: 2026-12-27
authority: Master Guide v1.4; Economy Values; Decisions D15, D24-D26, D48-D49, D61-D62
---

# Field 07 — Weather and Events

> [!important] Purpose
> This page separates ordinary weather strikes from limited-time events. The old Master Guide classified Bloodmoon as ordinary weather; the owner changed that on 2026-12-26. The existing weather-to-luck mapping is approved, but Bloodmoon now belongs to a separate hourly event system.

## 1. Core distinction

**Ordinary weather** is a weather roll/strike that can give a mutation and affect the size-luck input for a fresh seed.

**Limited-time event** is a scheduled themed gameplay period with its own event state and content.

Bloodmoon is no longer an ordinary weather occurrence. It is a recurring limited-time event that begins **exactly once every hour**. Do not treat the old 20%-per-hour ordinary-weather chance as its new schedule.

## 2. Ordinary weather mapping

The owner approved the existing mapping of weather to mutation identity and size-luck multiplier. Preserve these mappings:

| Weather | Mutation identity | Size-luck multiplier | Mapping status |
|---|---|---:|---|
| Galewind | Windborne | ×1.5 | APPROVED |
| Midas Rain | Gilded | ×2 | APPROVED |
| Thunderstorm | Stormbark | ×4 | APPROVED |
| Bloodmoon | Crimson | ×7 | APPROVED mapping; now event-owned |

Weather luck changes the size roll of a fresh seed only. It does not increase tree spawn rates, mutation chance, movement or combat. If another approved luck source is active, use the single highest applicable luck value. Do not multiply weather luck by the paid Luck product.

**Bloodmoon mapping interpretation:** Crimson and ×7 remain its approved mapping/effect reference. Its use is part of the dedicated Bloodmoon event specification now, not the old ordinary-weather 20%-per-hour lottery. Its exact event presentation and how the mapping is applied inside the event should be finalized in the late-production event specification.

## 3. Ordinary weather strike mechanics

The supporting Economy Values calculation record contains this ordinary-weather schedule. It is a design/model record, not proof of a running WeatherService:

- Weather roll is evaluated every **5 minutes**.
- Only one weather starts per roll.
- If multiple candidates would tie, the rarer weather wins.
- When weather starts, each online player has a **25% chance** to be struck.
- The affected/struck area lasts **5 minutes** and consumes one fresh seed.
- The sky effect lasts **3 minutes**.
- The model estimates approximately **1.17 player strikes per hour of play** across its schedule.

The old ordinary-weather chance row for Bloodmoon is excluded from ordinary weather now. The hourly Bloodmoon event is separately scheduled. Exact ordinary-weather probability rows remain:
- Galewind: 25% per five-minute roll; approximately 2.4 per hour.
- Midas Rain: 12% per five-minute roll; approximately 1.3 per hour.
- Thunderstorm: 6% per five-minute roll; approximately 0.7 per hour.

The old Bloodmoon 1.84%-per-roll / 20%-per-hour value is **SUPERSEDED** as an ordinary-weather schedule.

## 4. Size luck is not mutation income

Weather luck affects only the one-time size roll when the seed is planted. Mutation identity and mutation income multipliers are separate fields.

Examples:
- A weather effect with ×4 size luck uses the Luck ×4 size table if that table exists in the approved active configuration; the v1.4 numeric table explicitly provides base and Luck ×2 distributions only.
- Paid Luck ×2 and weather ×4 do not combine into ×8. The effective value is the greater applicable source, ×4.
- A weather-created mutation can modify income after it is assigned, using the tree's rarity-specific mutation multiplier in [[03 Trees and Specimens]].

**Open implementation/data dependency:** Master Guide v1.4 explicitly prints the base and Luck ×2 size probability tables. The full probability distribution for ×1.5, ×4 and ×7 must be available in the approved current Config/model before a client displays those odds. Do not invent additional probability rows.

## 5. Bloodmoon — owner-approved direction (2026-12-26)

Bloodmoon is a **limited-time event**, not ordinary weather.

Approved direction:
- It begins **exactly once per hour**.
- It has its own dedicated event content and systems.
- It has its own event-specific Egg Shop list.
- It has a unique event pattern and appearance.
- It has its own pets.
- It includes player-facing event behavior and corresponding remote/server events.
- It is not merely a modifier that changes the planted-seed roll.
- Its full content and detailed specification are intentionally deferred until late production.

Still not specified:
- exact event duration;
- whether the one-hour cadence means an event begins on the hour or runs on a repeating 60-minute timer from server/world start;
- whether all servers synchronize to one global schedule or run independently;
- event-specific egg contents, names/prices/odds/currency;
- event pets and abilities;
- event phases and exact player objective;
- full remote/state contract;
- event reward calculation and claim conditions;
- what happens for players who join midway or leave/rejoin.

Do not invent or implement those missing event rules. The recurring start cadence is approved; a complete Bloodmoon game loop is not yet specified.

## 6. Colossal Tree Event — approved separate event classification

Colossal is an event tree classification, **not** an ordinary rarity on the Common-to-Secret ladder. Under D62 it is nevertheless one selectable outcome in each biome's per-slot weighted spawn pool; its probability is specified separately for each biome in Field 03.

### Approved presentation and content

- Large hero-tree silhouette, clearly distinct from ordinary tree spawns.
- One arrival warning roughly **20 seconds** before spawn.
- Warning uses a ground tremor, visible beam/pillar and approved strong audio cue.
- Five event-tree presentation stages:
  1. Arrival.
  2. Bark damage at 70% remaining HP.
  3. Branch damage at 40% remaining HP.
  4. Root damage at 15% remaining HP.
  5. Collapse.
- Dramatic collapse/fall.
- A valuable Colossal stump with a visible column beam.
- One Tree of Life hero model and one shared Colossal kit; no per-biome hero variants.

### Event HP calculation

**eventHP = targetTime × combinedDamagePerSecondOfEligiblePlayers × engagementFactor**

Approved model defaults:
- target time = **75 seconds**;
- engagement factor = **0.6**;
- former four-player/Obsidian example = **81,000 HP**.

The event is selected by the per-biome slot RNG after that slot's vacancy delay. The approved approximately 20-second warning occurs before the Colossal tree appears. The event calculates HP at spawn from the eligible players' combined damage rate, target time and engagement factor. Event eligibility follows its own approved axe-tier/biome rule, not ordinary rarity HP or income multipliers. Exact per-biome Colossal probabilities, vacancy delays and any active-event concurrency cap remain separate values/status items.

### Colossal reward basis and formula (D48)

**rewardIncomeBasisPerSecond = max(currentTotalPassiveIncomePerSecond, baseIncomeForHighestOwnedAxeTier)**

Every eligible connected contributor receives:
- shared base reward of **10 income-minutes**;
- personal contribution bonus of up to **20 income-minutes**;
- event participation credit.

**bonusMinutes = 20 × participantAppliedDamage / highestEligibleAppliedDamage**

**rewardCoins = floor(rewardIncomeBasisPerSecond × 60 × (10 + bonusMinutes))**

The 10-minute base reward is granted in full to every eligible player. It is **not** divided out of one finite server pool.

Eligibility:
- at least **10% of maximum event HP** in server-applied damage;
- still connected at reward resolution;
- damage is calculated by the server, not the client.

Each unique event may reward a player at most once. A player may receive rewards from later separate events again. Unique event IDs prevent duplicate claims for the same occurrence.

### Colossal physical specimen — later owner override

The v1.4 guide originally awarded the physical Colossal specimen directly to the highest-damage contributor. The owner formally clarified the drop rule in D61:

- highest-damage eligible connected contributor determines the **drop location**, not automatic ownership;
- the single physical specimen spawns approximately **1–2 meters in front of that contributor**;
- the specimen remains a contestable world object and may be picked up through the normal carry/delivery loop;
- it is not automatically inserted into the contributor's inventory;
- it must remain one unique specimen, never cloned to all participants.

Coin eligibility and coin reward formulas above are unchanged.

## 7. Other event and schedule boundaries

Master Guide v1.4 records a 28-day season and a generic minimum 48-hour limited-event window (D29). The owner later questioned whether Seasons and Goals were actually intended launch features. Do not assume a season launches or create season resets/rewards from this one line. See [[12 Goals and Live Operations]] for the approval audit.

## 8. Sources and dependencies

- Master Guide v1.4 S1, S18; §§5.6, 5.13, 8.4, 10.
- Decisions D15, D24-D26, D29, D48, D49, D61 and D62.
- [[03 Development/02 Phase 1 - Core Vertical Slice/07 Economy Engineering/Economy Values|Economy Values]] — source of the ordinary-weather strike model and existing weather-luck mapping.
- [[02 Biomes]], [[03 Trees and Specimens]], [[04 Stump Extraction and Combat]], [[08 Totems]], [[13 Eggs and Pets]], [[14 Data, Remotes, Persistence and Security]].
