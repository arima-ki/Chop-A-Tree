---
title: Game Field Specifications
tags: [game, specifications, systems, mechanics, economy, content]
updated: 2026-12-29
authority: Nugget Concept Master Guide v1.4; Decisions D1-D74
---

# Steal a Stump — Game Field Specifications

> [!important] What this folder is
> These are the **expanded field specifications** for Steal a Stump. Each page contains the actual mechanics, calculations, values, tables, content identities, rules, dependencies and unresolved questions for its subject. This is not merely an index that sends the reader back to the Master Guide.
>
> The folder extracts and reorganizes the active design material so each game area can be investigated, balanced, implemented and tested independently.

## 1. How to use these specifications

- Start with the field page for the system you are working on.
- Use its tables, formulas, values and mechanics as the working specification for that subject.
- Follow the linked dependency pages when one system affects another. For example, tree income depends on tree rarity/size/mutations, planted-tree effective tier, and totem bonuses.
- Keep each page updated when a decision changes. Do not leave a change only in a chat or a single system file.
- Record implementation and test evidence separately. A written design rule does not prove code exists or works.

### Authority and conflict handling

1. Latest explicit owner instruction or approval governs where it clearly conflicts.
2. **Nugget Concept Master Guide v1.4** remains the consolidated active design authority.
3. **Decisions.md** preserves the owner decision history and supersessions.
4. These field specifications hold the detailed, reorganized working content and must mirror the sources above.
5. Supporting notes, calculations and code snapshots provide evidence or detail but cannot silently override the design authority.
6. Current code and runtime evidence establish implementation/verification, not design intent.

The uploaded **Main Concept Master Guide.PDF** is an older v1.3 snapshot. The repository's Markdown **Master Guide v1.4**, updated 2026-12-27, is the active source used for this extraction.

## 2. Field specification map

| File | What is actually specified inside |
|---|---|
| [[01 World Foundation]] | Game loop, six-player target, lobby, safe zones, world route, six fixed plots, shop building placement, clean-Blender map source (D71) and asset ownership |
| [[02 Biomes]] | Six-biome order, tier HP/base income, ordinary species roster, biome boundaries and totem relationship |
| [[03 Trees and Specimens]] | Six ordinary rarity HP/income values, six per-biome ordinary spawn probability tables, fixed 15-second logical-slot timer, randomized model-footprint-aware candidate markers, size odds and mutation matrix; six Colossal variants and event income are specified in Fields 03/07 |
| [[04 Stump Extraction and Combat]] | Chop validation, 10% contributor threshold, stump state machine, all stump timers, bat combat/immunity, theft credit, delivery and Colossal contest drop |
| [[05 Plots and Growth]] | Eight-to-40 plot capacity, D70 progression-priced expansion candidate, free-placement Branch placement, 3-second conversion, Pre-planted Branch, Watering Pot, watering-time size roll and growth presentation, shovel, income and offline credit |
| [[06 Hauling and Speed]] | Fixed one-second haul, all seven progression rows, 113.136B total upgrade cost, permanent WalkSpeed formula, carry slowdown and paid Speed interaction |
| [[07 Weather and Events]] | Three ordinary weather effects; first-release Bloodmoon event-only weather, dedicated Bloodmoon Egg and multiple hatchable event pets; globally synchronized UTC Colossal roll and six variants; open Bloodmoon/Colossal implementation details |
| [[08 Totems]] | All six totem names, prices, income bonuses, purchase cooldowns, ownership caps, six-tree coverage and offline extensions |
| [[09 Shops and Coin Economy]] | Approved physical shops, final axe catalog, permanent speed catalog, totem/expansion prices, income formula, coin sources/sinks, cap and purchase validation |
| [[10 Monetization]] | Rejected Gamepasses, approved Speed/Coin/Luck products, prices, durations, coin grant formula, examples, cap remainder and receipt safeguards |
| [[11 Index and Showcase]] | Tree/Pet Index, discovery/denominator rules, milestone reward formula and four permanent global leaderboard metrics |
| [[12 Goals and Live Operations]] | Seasons vs limited-time events vs daily/weekly goals, approval audit, event operation requirements and removed challenge leaderboards |
| [[13 Eggs and Pets]] | Six ordinary egg names/mappings, pet rarity and Index/UI direction, plus first-release Bloodmoon Egg and multiple hatchable event-pet types; detailed contents and odds remain open |
| [[14 Data, Remotes, Persistence and Security]] | Server/client ownership, service build order, ProfileStore v2 logical data, v1→v2 migration contract, every remote/rate limit, receipts and exploit matrix |
| [[15 UX, Analytics and Mobile Performance]] | Mobile HUD/interaction, audio and visual asset requirements, performance/accessibility rules and analytics funnel/event allowlist |

## 3. Source material distributed into the fields

The pages are organized around the active Master Guide sections:

| Master Guide material | Primary field destination |
|---|---|
| Game identity, player loop, world and shop placement | 01 World Foundation |
| Six biome names, tier data, tree species | 02 Biomes |
| Ordinary rarity, size, mutations, specimen card and species data | 03 Trees and Specimens |
| S3–S6 chopping, stump lifecycle, bats and delivery | 04 Stump Extraction and Combat |
| S7–S10 Branch Converter, plots, growth, income | 05 Plots and Growth |
| S11–S12 permanent speed and paid Speed effect | 06 Hauling and Speed |
| S1, S15, S18 weather/mutation/event rules and Colossal | 07 Weather and Events |
| S14 totems | 08 Totems |
| Economy values, deterministic purchases and coin cap | 09 Shops and Coin Economy |
| Monetization and receipt product behavior | 10 Monetization |
| S16, S17 Index/leaderboards | 11 Index and Leaderboards |
| Season, goal and live-ops framework | 12 Goals and Live Operations |
| S19 egg and pet system | 13 Eggs and Pets |
| S3–S20 implementation contracts, §7 data/remotes/security | 14 Data, Remotes, Persistence and Security |
| §9 UX/performance and §7.6 analytics | 15 UX, Analytics and Mobile Performance |

The field documents also use the relevant existing focused specifications, especially the Tree Index/HUD specification, Content Registry, Economy Values, Decisions and Data/Remotes notes. Where a supporting file is older than v1.4 or conflicts with it, the v1.4 source and latest owner instruction win.

## 4. Status vocabulary

Every field should clearly separate:

- **APPROVED** — the owner has approved the design rule/value.
- **OPEN** — required content or a decision has not been supplied.
- **DRAFT** — a proposal, not a final rule.
- **DEFERRED** — intentionally scheduled for later; not cancelled.
- **REJECTED / SUPERSEDED** — must not be reintroduced without a new owner decision.
- **IMPLEMENTED** — exists in the current code/place; must cite the actual code/source.
- **VERIFIED** — tested and demonstrated with recorded evidence.

Do not use APPROVED as a synonym for implemented or tested.

## 5. Important latest owner clarifications already included

**Owner clarifications and calculated spawn rules now formalized in D60-D67:**

1. **Legendary stump lifetime (D60):** 30 seconds after every drop, regardless of biome tier.
2. **Tree-slot replacement clock (D62-D63):** starts immediately on server-confirmed tree destruction and lasts exactly 15 seconds in all six biomes, independent of stump carry/delivery/expiry.
3. **Ordinary spawn probabilities and randomized position (D63-D64):** one weighted roll selects exactly one of Common, Uncommon, Rare, Legendary, Mythical or Secret. All six are non-zero in every biome. After the 15-second logical-slot timer, the replacement uses a random valid candidate marker in the same biome, filtered by the selected model's measured footprint and clearance. Mythical target footprint is approximately 5–20% of usable biome area.
4. **Colossal schedule and variants (D64):** one globally synchronized 5% roll at each UTC hour boundary. Conditional variant shares are 40/25/15/10/7/3%, and all servers derive the same variant and event ID. Each server hosts its own local battle instance at the selected variant's fixed home-biome event anchor.
5. **Six Colossal identities (D64):** Natureroot Symph, Emberheart Sovereign, Cactussile Comb, Prismcore Colossus, Moonveil Elder and Tree of Life. Tree of Life is the rarest/highest-income Seraph Haven Colossal; ordinary Seraph Haven Secret species name is OPEN.
6. **Colossal specimen and rewards (D48/D61/D64):** existing shared rewards and eligibility remain; one contestable specimen per local server event instance drops in front of the highest-damage eligible connected contributor, not directly into inventory.
7. **Colossal HP and event cleanup:** health/fight duration and event timeout/next-hour cleanup remain OPEN. Keep the recurring scheduler disabled until these details and map/model interfaces are resolved.
8. **Economy:** current 9-quadrillion cap and D49/D51/D52 values remain in Master Guide/Economy; D64 adds the six Colossal specimen income factors.
9. **First-session onboarding and social progression (D65):** first-time players follow the axe → first-biome tree → stump pickup/delivery → plot → Branch conversion → first Branch-placement and Watering Pot route. Other players' planted trees are an intended visible status surface, with truthful rarity and passive-income information; exact inspection presentation remains open.
10. **Lobby Stump Floor-Drop (Reciprocal Exchange, D66):** a delivered and auto-stored stump may be public-dropped in the safe lobby for another eligible player to claim. Separate one-stump handoffs may be repeated to reciprocate; the game does not pair or match offers or guarantee a return stump. Drop/claim lifecycle details remain OPEN under C52.
11. **Tree Index qualification (D67):** Index progress occurs only after the same player carries a specimen from biome to lobby, converts it to a branch and server-successfully places it in their own plot as a Pre-planted Branch; mutation discoveries are recorded when each distinct mutation is added during that stage. Floor-drop/claim does not transfer Index eligibility. The first-tree Large/Gigantic size reward remains OPEN under C50; its roll would occur at watering under D77.

## 6. Current known OPEN items

These remain visible in the relevant field pages and Conflict Register:
- Owner/modeler-authored ordinary spawn-candidate regions, marker density, actual tree-model bounds and safe clearances from stumps, structures, players, gate paths and protected areas.
- Six fixed Colossal event anchors, actual model dimensions and 30–40% usable-biome footprint fit, approach/attack clearance and mobile performance after the new clean-Blender map is exported and integrated.
- Colossal event timeout/abandonment and next-UTC-hour cleanup behavior; Colossal event HP and intended fight duration.
- Legendary and Mythical ordinary tree species names; the Seraph Haven ordinary Secret species name is also OPEN because Tree of Life is reserved for Colossal.
- Egg contents/acquisition/currency/prices/odds; pet species, abilities/passives, hatch odds and equip capacity.
- Bloodmoon is first-release scope: its event-only weather, dedicated egg and multiple hatchable pet types are approved; duration, UTC synchronization, phases, detailed egg/pet catalogue and odds, remote details and rewards remain open.
- Whether Seasons and daily/weekly goals are launch features; objectives, reset timing and reward catalogue where not yet defined.
- Weather size-luck probability tables beyond base and Luck ×2, before displaying ×1.5/×4/×7 odds.
- Exact map coordinates and actual totem coverage radii.
- The final Watering Pot reuse/refill/cooldown rules; time-based branch-luck formula/cap; final size-announcement labels; and growth-reveal presentation/timing.
- Shop interfaces and layouts.
- First-target availability under concurrent new joins, exact tutorial state persistence/skip/resume, route length and the full first-loop timing target.
- Lobby floor-drop implementation details under C52: exact drop region, claim/reclaim behavior, inventory-full handling, expiry/cleanup, disconnect/rejoin recovery and mobile warning/confirmation UX.
- First-plant size reward/odds (C50).
- Runtime implementation and verification for every system; these are tracked in development/evidence records rather than claimed here.

## 7. Recommended field work order

When selecting the next system to implement, use dependencies rather than treating each file as isolated:

1. **Content and world contracts:** biome/plot/map asset hierarchy and tree/specimen identities.
2. **Core extraction loop:** tree spawn, chop/contribution, stump state, bat combat, lobby delivery.
3. **Specimen and planting loop:** inventory/provenance, conversion, planting, growth and passive income.
4. **Progression and economy:** axe ownership, six-level hauling progression, plot expansion, totems and safe balance calculations.
5. **Collection:** Index discoveries, milestones and leaderboards.
6. **Weather and spectacles:** ordinary weather, first-release Bloodmoon themed event and Colossal events.
7. **Monetization:** only after the product/data/receipt and current Roblox policy checks are ready.
8. **Live operations and goals:** only after owner approval of the still-open season/goal scope.

This is an engineering dependency order, not a change to the approved phase plan or release priorities.

## 8. Scope boundary

These files are design specifications and technical contracts. They do not authorize:
- Roblox Luau or Config changes;
- production player data or DataStore operations;
- Product IDs, live purchase activation or Robux spending;
- live economy/configuration changes;
- asset creation, import or placement;
- publishing or release.

Those actions follow the project's existing approval, implementation and test workflow.
