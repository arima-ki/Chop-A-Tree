---
title: D79 Steal a Stump and Branch Identity Migration
created: 2026-12-29
updated: 2026-12-29
status: DOCUMENTATION MIGRATION COMPLETE ON BRANCH; RUNTIME NOT UPDATED
authority: Owner D79; Master Guide v1.5; current Rustudio PlaceVersion 80 read-only inspection
---

# D79 — Steal a Stump and Branch Identity Migration

## 1. Owner-approved identity

- Official player-facing game name: **Steal a Stump**.
- Plantable item: **Branch**, a prepared viable branch cutting representing the exact specimen the player returned as a stump.
- Conversion asset name: **Branch Converter**.
- Pre-growth stage: **Pre-planted Branch**.
- Time-based modifier: **Branch Luck**.
- Internal compatibility identifiers deliberately preserved: `profile.seeds`, the current `PlantSeed` remote, the D77 `WaterSeed` request identifier, specimen status `Seed`, and the approved logical `SeedLuck.*` persistence namespace. These are never displayed to players. No remote name, saved-profile key or logical D77 persistence key is renamed by this item identity update.

This is an identity/model-presentation change, not a new gameplay system.

## 2. Behavior explicitly preserved

The existing one-to-one stump conversion remains a 3-second background process at one converter per plot. The resulting Branch is the same specimen: same unique ID, species, biome, rarity, mutations and qualifying-returner provenance. No second crafting step, clone, RNG, species selection, reroll, bonus, price, probability, multiplier, progression gate or reward is added.

The entire approved D77/C58-C60 lifecycle remains unchanged: free placement in the owned plot; Pre-planted waiting stage; identical Branch Luck function and time accounting; same mutation-eligibility window; one permanent reusable Watering Pot; one server-locked size roll; 2.0-second pour; 2.4-second decelerating silhouette reel; Growing and passive income at reel resolution; 1.2-second final reveal; permanent no-return shovel removal; Watering/shovel first-durable-transition rule; existing offline credit and profile-writer strategy; Tree Index provenance and discovery triggers.

## 3. Files synchronized by this change

The dedicated PR updates the current identity/design surface, including:

- Root repository README, canonical vault README and Home page.
- Master Guide v1.5 and Field 05 (Plots, Branches and Growth).
- Gameplay Systems, Data and Remotes, Field 14, Field Directory index, Weather and Events, Trees and Specimens, Index and Showcase, Eggs and Pets, Monetization and UX/Mobile.
- Tree Index/Pet Index/HUD specification and Content Registry.
- Decisions (D79) and Conflicts (C62).
- Modeler Handoff index, v1.8 map brief title and the new Branch Cutting / Branch Converter brief.
- Branch Converter reference folder and the D77 growth/economy reports with a D79 terminology amendment.
- Project-specific engineering and agent-operation references.

Historical logs and archived source snapshots are retained as historical evidence; they are not rewritten to pretend the Branch identity existed earlier. Technical random-number-generator seed terminology and existing pet ability proper names (such as Dreamseed and Moonlit Seed) are not the plantable item and remain unchanged.

## 4. Runtime and persistence compatibility gate

Rustudio read-only inspection on 2026-12-29 confirmed the isolated test place ChopATree_Phase0_Test, PlaceId 122381743902063, UniverseId 10787052135, PlaceVersion **80**, is in Edit mode with no unsaved changes. Its actual ProfileSchema is version 2 and PlantingService still uses the pre-D79 item contract. The exact full v80 source is not archived as one matching repository snapshot; the checked-in D69/v59/v75 sources are partial or historical and cannot be substituted.

**No Luau source, Config, remote, physical profile field, migration, DataStore key, player profile, test-place content, save, publish or live setting was modified by this identity migration.** D77 watering, Branch Luck, size roll, shovel and persistence implementation remains unverified.

Before any future runtime code change (not required for the D79 visual/item-label change):

1. Export and fingerprint the complete current v80 source and inspect every reader/writer, remote registration, service dependency, Config entry, test and UI/controller caller.
2. Inspect actual existing profile shapes from isolated test fixtures. Do not infer profile data from the design document.
3. Preserve `profile.seeds`, specimen IDs, species, biome, rarity, mutations, provenance, plot ownership, Index history and any D77 lifecycle values. The identity-only rename does not call for changing these physical keys. The separate D77 C60 fields may need an additive versioned migration only if inspection proves they are missing from the actual schema.
4. Update all server and client references as one reviewed interface change; maintain backward handling during rollout where required.
5. Test old-profile migration, save/load, duplicate requests, failure/ambiguous writes, watering recovery and shovel races using isolated data only.
6. Confirm Branch and Branch Converter assets and their model hierarchy before connecting visual interactions.

No schema version or physical field mapping is approved by this report. The D79 identity change should require no saved-profile rename when existing technical keys are preserved. Any separate D77 C60 additive migration must be derived from the complete current source and isolated historical profile fixtures, never guessed.

## 5. Repository and branding limits

The visible project identity is now Steal a Stump. The existing GitHub repository slug arima-ki/Chop-A-Tree and the Obsidian-sync folder path ChopATree-Vault-Claude/ChopATree-Vault remain technical storage identifiers in this PR. The available GitHub connection does not expose a repository-rename operation; Obsidian folder paths are preserved to avoid breaking mobile vault sync and existing note links. No Roblox experience name, icon, thumbnail, public branding asset or Creator Dashboard setting was changed.

## 6. Verification

- Repository changes are performed on dedicated branch docs/d79-steal-a-stump-branch-identity-2026-12-29.
- Post-write verification must fetch every changed authority file and scan current active docs for outdated item/title references.
- Historical logs/source snapshots are intentionally excluded from zero-occurrence claims.
- No compile, MOCK, STUDIO, INTEGRATION or LIVE gameplay test is claimed by this documentation-only identity migration.
