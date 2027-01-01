---
title: Field Specification - Trees and Specimens
tags: [game, field, trees, specimens, rarity, mutations]
updated: 2027-01-01
authority: Master Guide v1.5; Decisions D39, D49, D56-D64, D68, D71, D78, D80, D92-D94
---

# Field 03 — Trees and Specimens

> [!important] Purpose
> This page holds the ordinary tree data tables, rarity and size probabilities, income multipliers, mutation matrix, species roster, event-specimen distinction and specimen-card fields. A tree's design values do not prove that its spawn, damage, income or UI is implemented.

## 1. Ordinary rarity ladder, tree stats and per-biome spawn pool

Both trees and pets use the ordinary rarity order **Common → Uncommon → Rare → Legendary → Mythical → Secret**. Secret is the distinct highest ordinary rarity. Colossal is an event outcome, not an ordinary rarity.

| Ordinary rarity | Tree HP multiplier | Base-income multiplier | Status |
|---|---:|---:|---|
| Common | ×1.00 | ×1.00 | APPROVED |
| Uncommon | ×1.25 | ×1.25 | APPROVED |
| Rare | ×1.50 | ×1.75 | APPROVED |
| Legendary | ×2.00 | ×2.50 | APPROVED |
| Mythical | ×3.00 | ×3.50 | APPROVED |
| Secret | ×4.00 | ×5.00 | APPROVED |

### Per-biome ordinary tree-slot replacement (D63)

When the server confirms that a tree has been chopped and destroyed, its slot vacancy timer starts immediately and lasts **15 seconds in every biome**. The clock belongs to the spawn slot, not the stump. It continues whether the old stump is left on the ground, picked up, carried, delivered to the lobby or expired. Each slot has its own timer. At zero, the server makes exactly one weighted selection from the six ordinary rarity outcomes and spawns a new tree in the same slot. The original tree is never restored.

| Biome tier | Biome | Delay | Common | Uncommon | Rare | Legendary | Mythical | Secret | Total |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | Woodland | 15 s | 61.000% | 25.000% | 10.000% | 3.000% | 0.900% | 0.100% | 100.000% |
| 2 | Autumn Grove | 15 s | 59.942% | 25.303% | 10.425% | 3.221% | 0.995% | 0.114% | 100.000% |
| 3 | Sandstone Valley | 15 s | 58.892% | 25.584% | 10.848% | 3.450% | 1.097% | 0.129% | 100.000% |
| 4 | Crystal Peaks | 15 s | 57.852% | 25.844% | 11.268% | 3.685% | 1.205% | 0.146% | 100.000% |
| 5 | Twilight Forest | 15 s | 56.823% | 26.083% | 11.685% | 3.926% | 1.319% | 0.164% | 100.000% |
| 6 | Heaven's Garden | 15 s | 55.803% | 26.301% | 12.098% | 4.174% | 1.440% | 0.184% | 100.000% |

**Formula.** The former D58 values B = [61, 25, 10, 3, 0.9, 0.1] are reused only as the Tier 1 calibration weights. For biome tier b = 1..6, F(b) = 1 + 0.03 × (b − 1). For rarity index r = 0..5 (Common = 0 through Secret = 5), rawWeight(b,r) = B(r) × F(b)^r. Normalize each six-tier row with P(b,r) = 100 × rawWeight(b,r) / sum(all six raw weights). Round the five non-Common percentages to 0.001 percentage point and set Common to the remainder; each row therefore totals 100.000%.

**Implementation precision.** The server stores integer ticket counts out of **100,000**, calculated as percentage × 1,000. Every row must sum to exactly 100,000. A server-owned Random draw from 1 to 100,000 selects exactly one outcome through cumulative ranges. This one table is the source for both the server roll and any odds display. Do not use six independent checks, client-side rolls, or silent fallback to a different rarity when a template is missing.

Every ordinary category has a non-zero probability in all six biomes. Legendary and Mythical species names remain OPEN owner-led content in every biome. Autumn Grove's Secret species name remains OPEN. D68 approves the other five Secret names: The Worldroot, The Sunken Sun, The Shattered Crown, Evernight and Icarus' Promise. Do not invent unapproved names or assets. If an approved species/template or safe spawn position is missing, keep that affected spawn path fail-closed until supplied. The old stump must not be deleted, moved or absorbed when the slot is reused; the map must provide safe physical separation between tree spawn positions and stump drop positions.

A per-roll chance is not a guaranteed wait time. For chance p, P(at least one after n replacement rolls) = 1 − (1 − p)^n; p90 rolls are ceil(log(0.10) / log(1 − p)), and p99 uses 0.01. Secret is 1 in 1,000 in Woodland (p90 2,302 rolls; p99 4,603) and about 1 in 543 in Heaven's Garden (p90 1,251; p99 2,501). These are replacement-roll counts, not hours; actual time depends on chop speed and number of active slots.

**Colossal event is separate.** It is excluded from the six ordinary probability rows. One globally synchronized 5% roll is evaluated at each UTC hour boundary; if successful, a conditional six-variant table chooses one home-biome Colossal. See [[07 Weather and Events]].

### Randomized ordinary spawn position and model clearance (D64)

The 15-second vacancy timer belongs to a logical spawn slot, not a fixed world coordinate. When the timer expires, the server first selects one ordinary rarity using the probability row above, then randomly selects one valid candidate marker from the permitted region of that biome. A replacement may therefore occupy a different physical candidate position from its predecessor while keeping the logical slot's one-tree/one-timer lifecycle.

Candidate markers are map/modeler-authored samples distributed across the allowed ordinary spawn area. They are not created or moved by the AI. For each selected species/model, the server filters candidates by the actual model's projected ground footprint plus a safety buffer. It excludes existing trees, dropped stumps, players, structures, safe areas, gate routes and reserved Colossal event arenas. Larger trees require larger clearance, so the valid candidate list becomes smaller for larger species. The approximate owner target for a Mythical model is **5–20% of usable biome ground area**; use the model's measured horizontal bounds to validate it. Height alone does not determine footprint.

If no candidate safely fits at the 15-second point, the slot stays pending and retries when a candidate becomes free. The server must not delete/move an old stump, overlap it, shrink the tree or choose a different rarity to force a spawn. The new owner-approved Blender map must provide enough valid candidate space for the intended maximum tree population; do not infer candidate regions from either retired GLB. Marker density, exact bounds, clearances and physical fit remain UNVERIFIED until map integration and actual modeler assets exist.

### Six Colossal variants and fixed event anchors (D64)

Colossal is not part of the ordinary slot table above. At each UTC hour boundary the globally synchronized 5% roll selects a Colossal variant for that hour. Every server derives the same variant and event ID, then creates its own local battle instance. The selected variant uses a fixed event anchor at the far end of its home biome, in front of that biome's gate; it does not use ordinary randomized markers.

| Tier | Home biome | Colossal variant | Conditional share | Actual chance per UTC hour | Base-income multiplier | D77 size roll | Target footprint |
|---:|---|---|---:|---:|---:|---:|---:|
| 1 | Woodland | The Mother Tree | 40% | 2.00% | ×3.00 | size roll (D77) | 30% |
| 2 | Autumn Grove | The Crimson Harvest | 25% | 1.25% | ×3.25 | size roll (D77) | 32% |
| 3 | Sandstone Valley | The Living Oasis | 15% | 0.75% | ×3.50 | size roll (D77) | 34% |
| 4 | Crystal Peaks | The Crystal Heart | 10% | 0.50% | ×3.75 | size roll (D77) | 36% |
| 5 | Twilight Forest | The Nightwing Bloom | 7% | 0.35% | ×4.00 | size roll (D77) | 38% |
| 6 | Heaven's Garden | **Tree of Life** | 3% | **0.15%** | **×4.25** | **size roll (D77)** | **40%** |

Footprint percentages are target projected ground area relative to the usable biome ground area, not verified map measurements. Reserve enough clear space for the full model and a player approach/attack perimeter without blocking the gate path. Actual models, spawn anchors, bounds and clearance must be supplied and checked after map integration.

Colossal event health and expiry are RESOLVED and owner-approved for implementation under D85/D86/D87. All six variants use `ColossalHP(t) = 600 × ordinaryTreeHP(t) = 30,000 × 3^(t−1)` with no per-variant HP factor, a fixed `HH:00`–`HH:30` UTC window, unfinished-event cleanup, D87's home-tier per-swing damage cap and the existing 10% contribution threshold. Matched-or-better axes at 50% uptime produce 15/20/30-minute full-fight times for groups of 4/3/2; the 2-player case reaches expiry without completion. LIVE playtesting remains required for encounter feel and observed completion rates. Map/model interfaces, global sync, implementation and cleanup tests remain engineering gates.

## 2. Base tree formulas

For biome tier t from 1 to 6:

- Common Small base income rate under D80: **R(t) = 10^(t − 1)** coins per second (Tier 1–6: 1, 10, 100, 1,000, 10,000 and 100,000).
- D80's cross-biome comparison is a top-of-range rule: a best Secret or Colossal from biome N exceeds a typical Mythical in biome N+1; it does not claim that every Secret does.
- Base tree HP: **HP(t) = 50 × 3^(t − 1)**.
- Axe damage by axe tier a: **Damage(a) = 10 × 3^(a − 1)**.
- Standard swing cooldown: **0.6 seconds**, unless a separately approved server latency-tolerance rule changes validation behavior.

Axe eligibility for an ordinary tree is **axeTier ≥ treeTier − 1** (D56). The server supplies damage from Config, clamps applied damage to the tree's remaining HP and never trusts client-reported damage or overkill.

## 3. Size rolls

Size is rolled **exactly once when a Pre-planted Branch is watered** and is then locked for that specimen. Branch placement does not roll size. Branch Luck begins at ×1.10 and follows D77: connected online profile-loaded time counts at 100% rate (online idle time counts); disconnected time counts at 30% rate up to 8 cumulative offline hours per specimen; active-equivalent time is capped at 9 hours; Branch Luck is capped at ×12.00 (the curve reaches about ×11.70 at 9 hours). The full curve and checkpoint values are in Field 05 and Master Guide §5.6. The multiplier never decays or resets. A player cannot reroll a watered specimen by replanting it, changing the display or manipulating a client request. The server uses full precision and trusted server timestamps.

| Size | Income multiplier | Base probability (Luck ×1) | Luck ×2 probability |
|---|---:|---:|---:|
| Small | ×1.00 | 80.0% | 66.7% |
| Medium | ×1.50 | 15.0% | 25.0% |
| Large | ×2.50 | 4.5% | 7.5% |
| Gigantic | ×5.00 | 0.5% | 0.8% |
| **Total** | — | **100%** | **100%** |

- The paid Luck product affects only size rolls made when a Pre-planted Branch is watered while the boost is active.
- Weather and paid Luck are alternative size-luck sources. The **single largest applicable value** is used; the sources do not multiply together.
- Size luck does not change ordinary tree spawn rates, mutation chance, movement or combat.
- The average size multiplier is about **×1.18** at Branch Luck ×1.10, **×1.31** at ×2.46 (20 minutes), **×1.44** at ×4.69 (1 hour), **×1.54** at ×7.83 (8 hours offline) and **×1.61** at ×11.70 (9 hours online). Paid Luck ×2 on a fresh Branch (×2.20) gives ×1.29 (D81). These values are probability-weighted expectations across many rolls, not guaranteed sizes.
- Displayed odds must match the actual server probability tables. A visible 1-in-N value must be derived from the real table, not hand-entered marketing text.

## 4. Mutation income matrix

Distinct mutation types can coexist on one ordinary tree. Their bonuses add above ×1.00; duplicate copies of the same type count only once and a repeat hit is ignored. Successful distinct applications remain permanently attached. Weather/pet mutations can be newly applied only while the specimen is Pre-planted; watering closes the mutation window.

| Mutation | Common | Uncommon | Rare | Legendary | Mythical | Secret |
|---|---:|---:|---:|---:|---:|---:|
| Windborne | ×1.50 | ×1.55 | ×1.60 | ×1.65 | ×1.70 | ×1.75 |
| Gilded | ×2.00 | ×2.10 | ×2.20 | ×2.30 | ×2.40 | ×2.50 |
| Stormbark | ×3.00 | ×3.20 | ×3.40 | ×3.60 | ×3.80 | ×4.00 |
| Crimson | ×4.00 | ×4.30 | ×4.60 | ×4.90 | ×5.20 | ×5.50 |
| Notorious | ×1.25 | ×1.30 | ×1.35 | ×1.40 | ×1.45 | ×1.50 |

The Common column preserves D24; the rarity-specific values were finalized under D49. D94 changes only stacking, not the individual values. Pet-sourced ordinary mutations use the following approved factor at every ordinary rarity:

| Mutation | Multiplier |
|---|---:|
| Mossbound | ×1.10 |
| Rootsong | ×1.20 |
| Aurora Veil | ×1.15 |
| Stoneheart | ×1.25 |
| Tempest Crown | ×1.25 |
| Phoenix Ash | ×1.25 |
| Starlit Bloom | ×1.30 |
| Eclipse Mark | ×1.25 |
| Breathfire | ×1.35 |

For distinct mutations with multipliers `m_i`, calculate `MutationFactor = 1 + Σ(m_i − 1)`. The full ordinary-tree modifier is:

**EffectiveModifier = min(40, rarityMultiplier × sizeMultiplier × MutationFactor × (1 + applicableTotemBonus))**

The ×40 limit applies to the **whole modifier**, after rarity, size, mutation and totem factors are combined. Celestial is excluded from this ordinary-tree formula.

### Notorious

Notorious is awarded after **two qualifying steals of one stump before its lobby delivery**, subject to D57 (D81):
- a qualifying steal is a successful bat-hit transfer of that stump while it has not yet been delivered to the lobby; the stump may be dropped and carried again inside the biome between steals;
- each unordered player pair contributes at most one counted theft in a rolling 30-minute window, in either direction;
- physical theft remains possible during that window, but Notorious and stolen-board progression credit are suppressed for that pair during the window;
- the qualifying Notorious state remains attached to the specimen, but under D94 the Notorious mutation itself is attached when the converted Branch first enters Pre-planted state, not at lobby delivery.

### Celestial — Colossal-only

Celestial is not an ordinary mutation-matrix row. It remains the event-exclusive Colossal signature mutation with factor ×2.50. Under D77, all Colossal variants use the same Pre-planted Branch → Watering → Growing lifecycle and receive the same watering-time size roll using Branch Luck and the D93 additive external size-luck formula. The former locked-Gigantic size and fixed final factors ×37.5/size roll (D77)/×43.75/size roll (D77)/×50/size roll (D77) are superseded. Colossal event base multipliers remain ×3.00/×3.25/×3.50/×3.75/×4.00/×4.25. D84 resolves the separate Colossal mutation formula: `ColossalModifier = min(80, ColossalBaseMultiplier × RolledSizeMultiplier × Celestial ×2.50 × ColossalMutationProduct)`. The product counts distinct acquired types once: five weather/stump types use their Secret-column values (Windborne ×1.75, Gilded ×2.50, Stormbark ×4.00, Crimson ×5.50, Notorious ×1.50); nine pet-sourced types use their D94 fixed values (Mossbound ×1.10, Rootsong ×1.20, Aurora Veil ×1.15, Stoneheart ×1.25, Tempest Crown ×1.25, Phoenix Ash ×1.25, Starlit Bloom ×1.30, Eclipse Mark ×1.25, Breathfire ×1.35). D94's additive formula applies to ordinary trees only. Totems remain excluded and Colossal remains outside the ordinary-tree ×40 cap. The D84 formula and ×80 ceiling are approved; runtime and acquisition-frequency validation remain unverified. For economy reporting, apply the ×80 cap to each specimen's actual rolled-size modifier before calculating expected cohort income; do not cap after averaging the size multiplier. The documented Stormbark/Crimson expected-payout examples assume no active external D93 size-luck source at the accepted watering instant. Weather/pet mutation identities may be applied only during the Pre-planted Branch stage; no new mutations apply after watering.

## 5. Species roster

| Tier | Biome | Common | Uncommon | Rare | Legendary | Mythical | Secret |
|---:|---|---|---|---|---|---|---|
| 1 | Woodland | Moss Oak | Fernbark | Dewbirch | OPEN | OPEN | The Worldroot |
| 2 | Autumn Grove | Cinder Maple | Russet Elm | Flameash | OPEN | OPEN | OPEN |
| 3 | Sandstone Valley | Dune Palm | Sandcedar | Oasis Date | OPEN | OPEN | The Sunken Sun |
| 4 | Crystal Peaks | Quartz Pine | Geode Spruce | Prism Fir | OPEN | OPEN | The Shattered Crown |
| 5 | Twilight Forest | Dusk Willow | Moonpetal | Whisperbark | OPEN | OPEN | Evernight |
| 6 | Heaven's Garden | Halo Poplar | Dawn Aspen | Cloudbloom | OPEN | OPEN | Icarus' Promise |

Legendary and Mythical ordinary species names remain OPEN owner-led content. Do not invent names.

## 6. Mutation appearance references

The current identity/visual references are:
- **Windborne / Galewind:** swirling wind and drifting leaves.
- **Gilded / Midas Rain:** golden rain and metallic leaves.
- **Stormbark / Thunderstorm:** blue storm, lightning and electric veins.
- **Crimson / Bloodmoon:** Crimson remains an approved mutation identity in the mutation matrix. Its red sky, red moon and red foliage presentation belongs to the dedicated, event-only Bloodmoon weather experience in the first release. Bloodmoon is not part of the ordinary weather rotation; the mutation's approved income multiplier is not itself a weather probability.
- **Notorious:** chain wraps and scarred bark.
- **Celestial:** stars and a luminous canopy on the Colossal specimen.

The owner/modelers create visuals, animations and VFX under D38. These descriptions do not authorize AI creation of visual assets.

## 7. Rarity presentation standard

| Rarity | Approved direction |
|---|---|
| Common | Shared low-cost tree kit per biome; low-cost ambient effects |
| Uncommon | Shared base mesh with distinct canopy material and one small particle |
| Rare | Unique silhouette and restrained glow/fall effects |
| Legendary | Species and visual/effect standard OPEN until owner content is supplied |
| Mythical | Species and visual/effect standard OPEN until owner content is supplied |
| Secret | Highest ordinary rarity; strongest distinct visual design, attributes/passive treatment and VFX package; species-specific details remain open |
| Colossal event | Six biome-native Colossal variants above Secret; fixed far-end home-biome event anchors, globally synchronized UTC-hour selection and 30–40% footprint targets. Tree of Life remains the Heaven's Garden Colossal variant, not an ordinary Secret; Icarus' Promise is the ordinary Secret species there. |

## 8. What is a specimen?

A **specimen** is the particular tree/stump/Branch identity that is carried through the game loop. It is not just a display card. The specimen carries its tree identity and provenance, including species, ordinary rarity or event classification, current Pre-planted Branch mutations, its elapsed-time luck state, eventual locked size, unique identity and qualifying biome-to-lobby returner. Under D67/D77, the returner identity stays attached through inventory movement, lobby floor-drop/claim, conversion, Pre-planted Branch, watering and growth; it is not transferred to a floor-drop claimant. The same specimen moves through stump → inventory → Branch conversion → Pre-planted Branch → Growing tree. The game must not duplicate it during transfer. Tree Index species credit is awarded only when the qualifying returner's specimen enters Growing and begins passive income after watering. Mutation applications are not Tree Index discoveries and do not count toward the Index denominator. The specimen permanently retains every successfully applied distinct mutation until that specimen is removed.

The exact profile serialization field layout must match the real Data schema. This page defines logical content, not permission to migrate live player data.

## 9. Specimen card — exact displayed information

A **specimen card** is a compact UI information card that represents one specimen. It is not a physical pedestal and it does not itself store, plant or generate the tree.

Display order from the Master Guide:
1. Rarity label.
2. Name, composed from mutation, size and species.
3. Income per second.
4. The 1-in-N line, calculated from the actual approved probability tables.

Additional behavior:
- Notorious specimens add a **Stolen ×N** badge.
- At most **12 cards** draw at once.

The Tree Index detail panel is a different UI surface: it shows species name, description, first-discovery UTC date/time, rarity and general base passive income per second, excluding mutations, totems, player-specific bonuses and temporary multipliers. See [[11 Index and Showcase]].

## 10. Sources and dependencies

- [[02 Game/00 Overview/Nugget Concept Master Guide|Master Guide v1.5]] §§4 (S2, S10, S15, S18), 5.3, 5.5–5.7, 8.1–8.5.
- [[02 Game/06 Decisions and Governance/Decisions|Decisions]] D39, D49 and D56-D64.
- [[03 Development/02 Phase 1 - Core Vertical Slice/07 Economy Engineering/Economy Values|Economy Values]] — supporting calculation record; do not use its superseded Bloodmoon ordinary-weather status.
- [[02 Biomes]], [[04 Stump Extraction and Combat]], [[05 Plots and Growth]], [[07 Weather and Events]], [[11 Index and Showcase]].


## 11. D95 — Mutation duplicate guard and incubation HUD implementation requirements

- Before any provider evaluates a mutation chance, the server checks whether that exact mutation type is already attached to the unique specimen. Existing type: reject before RNG; no reroll, duplicate, income change or HUD change.
- Distinct mutation types may accumulate. A failed chance is not stored and may be tried again at a later valid opportunity while the Branch remains Pre-planted.
- Same-specimen/same-type provider calls must be serialized or protected by an in-flight reservation. No yield may separate eligibility checks and state commit.
- Mutation applications are valid only during Pre-planted incubation. Watering and mutation commits share one atomic server-side state boundary. Mutation first means watering captures it; watering first means all later mutation attempts are rejected.
- Successful mutation sets persist on the unique specimen through the existing session-locked profile writer and dirty-save path, then restore exactly on rejoin. No second writer or per-second write.
- The right-side incubation HUD/label shows the current server-approved mutation list for the relevant Pre-planted Branch. It updates on successful commit, target/selection change, restore and lifecycle change. It must remain readable on mobile, respect safe areas, avoid touch controls, and handle long lists without clipping.
- D94 additive mutation income counts each committed distinct mutation once. D93 size luck and D92 species-only Tree Index remain separate.
- Acceptance tests cover duplicate pre-roll rejection, simultaneous same-type providers, distinct types, failed chance retry, watering race, persistence/rejoin, income, ownership/state/range validation, long-list HUD, six-player isolation and save failure.
- Detailed contract and evidence labels: [[03 Development/02 Phase 1 - Core Vertical Slice/04 Reports/D95 Mutation Guard and Incubation HUD Implementation Contract 2027-01-01]].
- Status: owner-approved requirements; runtime implementation and verification remain UNVERIFIED. Do not infer completion from this specification.
