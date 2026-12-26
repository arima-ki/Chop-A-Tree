---
title: Game Field Specifications
tags: [game, specifications, systems, mechanics, economy, content]
updated: 2026-12-26
authority: Nugget Concept Master Guide v1.4; Decisions D1-D58; later explicit owner instructions
---

# Chop A Tree — Game Field Specifications

> [!important] What this folder is
> These are the **expanded field specifications** for Chop A Tree. Each page contains the actual mechanics, calculations, values, tables, content identities, rules, dependencies and unresolved questions for its subject. This is not merely an index that sends the reader back to the Master Guide.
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

The uploaded **Main Concept Master Guide.PDF** is an older v1.3 snapshot. The repository's Markdown **Master Guide v1.4**, updated 2026-12-26, is the active source used for this extraction.

## 2. Field specification map

| File | What is actually specified inside |
|---|---|
| [[01 World Foundation]] | Game loop, six-player target, lobby, safe zones, world route, six fixed plots, shop building placement, repaired map source and asset ownership |
| [[02 Biomes]] | Six-biome order, tier HP/base income, ordinary species roster, biome boundaries and totem relationship |
| [[03 Trees and Specimens]] | Six-rarity spawn/HP/income table, size odds, full mutation-by-rarity matrix, formulas, specimen identity and specimen-card fields |
| [[04 Stump Extraction and Combat]] | Chop validation, 10% contributor threshold, stump state machine, all stump timers, bat combat/immunity, theft credit, delivery and Colossal contest drop |
| [[05 Plots and Growth]] | Four-to-24 plot capacity, expansion price formula, free planting, 3-second seed conversion, bottom-up layered growth, shovel, tree income and offline credit |
| [[06 Hauling and Speed]] | Fixed one-second haul, all seven progression rows, 113.136B total upgrade cost, permanent WalkSpeed formula, carry slowdown and paid Speed interaction |
| [[07 Weather and Events]] | Weather-to-mutation/luck mapping, ordinary strike behavior, hourly Bloodmoon event direction, Colossal stages, HP and reward formulas |
| [[08 Totems]] | All six totem names, prices, income bonuses, purchase cooldowns, ownership caps, six-tree coverage and offline extensions |
| [[09 Shops and Coin Economy]] | Approved physical shops, final axe catalog, permanent speed catalog, totem/expansion prices, income formula, coin sources/sinks, cap and purchase validation |
| [[10 Monetization]] | Rejected Gamepasses, approved Speed/Coin/Luck products, prices, durations, coin grant formula, examples, cap remainder and receipt safeguards |
| [[11 Index and Showcase]] | Tree/Pet Index, discovery/denominator rules, milestone reward formula, pedestals and four permanent global leaderboard metrics |
| [[12 Goals and Live Operations]] | Seasons vs limited-time events vs daily/weekly goals, approval audit, event operation requirements and removed challenge leaderboards |
| [[13 Eggs and Pets]] | Approved six egg names/mappings, pet rarity and Index/UI direction, owner-led content gaps and Bloodmoon-only egg/pet scope |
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
| S7–S10 seed machine, plots, growth, income | 05 Plots and Growth |
| S11–S12 permanent speed and paid Speed effect | 06 Hauling and Speed |
| S1, S15, S18 weather/mutation/event rules and Colossal | 07 Weather and Events |
| S14 totems | 08 Totems |
| Economy values, deterministic purchases and coin cap | 09 Shops and Coin Economy |
| Monetization and receipt product behavior | 10 Monetization |
| S9, S16, S17 pedestal/index/leaderboards | 11 Index and Showcase |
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

The field pages include the following later instructions where they supersede v1.4 wording:

1. **Legendary stump lifetime:** 30 seconds after every drop, regardless of biome tier.
2. **Expired tree slot:** the source tree does not respawn, but a different tree may later occupy the vacant biome slot.
3. **Weather mapping:** the existing weather luck mapping is approved and preserved; Bloodmoon is handled as an event rather than ordinary weather.
4. **Coin cap:** 9 quadrillion.
5. **Bloodmoon:** a limited-time event that starts exactly once every hour and has its own event egg list, pets, appearance/pattern and player/remote systems. Full details are deferred to late production.
6. **Colossal specimen:** the highest-damage eligible contributor determines the drop location. The single specimen drops approximately 1–2 meters in front of them and can be contested; it is not automatically granted into their inventory. Coin reward rules remain separate.
7. **Speed/Coin/Luck hour-cap wording:** the later “2× speed, 2× coin, 2× luck multiplier hour cap” message is not clear enough to change existing product rules. No new Coin time product or cap changes are inferred.

## 6. Current known OPEN items

These remain visible in the individual pages:
- Legendary and Mythical ordinary tree species names.
- Ordinary egg contents, pet species, pet abilities/passives, hatch odds, prices, acquisition and equipped capacity.
- Bloodmoon event duration, synchronization, phases, event egg/pet contents, remote details and event reward rules.
- Whether Seasons and daily/weekly goals are desired launch features; objectives, reset timing and final reward catalogue.
- Full probability tables for weather luck multipliers beyond the base/Luck ×2 tree-size tables, before displaying odds for ×1.5/×4/×7.
- Exact map coordinates and actual totem coverage radii.
- Detailed growth-slice count/dimensions and asset-specific implementation.
- Shop interfaces and layouts.
- Runtime implementation and verification for every system; these are tracked in development/evidence records rather than claimed here.

## 7. Recommended field work order

When selecting the next system to implement, use dependencies rather than treating each file as isolated:

1. **Content and world contracts:** biome/plot/map asset hierarchy and tree/specimen identities.
2. **Core extraction loop:** tree spawn, chop/contribution, stump state, bat combat, lobby delivery.
3. **Specimen and planting loop:** inventory/provenance, conversion, planting, growth and passive income.
4. **Progression and economy:** axe ownership, six-level hauling progression, plot expansion, totems and safe balance calculations.
5. **Collection/showcase:** Index discoveries, milestones, pedestals and leaderboards.
6. **Weather and spectacles:** ordinary weather, Colossal and late-production Bloodmoon.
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
