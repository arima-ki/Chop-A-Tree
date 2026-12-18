---
title: Phase 1 Foundation Audit and Corrections — 2026-12-18
tags:
  - development
  - phase1
  - audit
  - studio
created: 2026-12-18
updated: 2026-12-18
status: PARTIAL — local foundation corrections verified; map, gameplay, and live-only gates remain open
---

# Phase 1 Foundation Audit and Corrections — 2026-12-18

## 1. Scope and authority

Owner-approved work: inspect the isolated Phase 1 local candidate, audit its existing foundation against the current Nugget Concept Master Guide **v1.3**, make small reversible corrections, run the existing safe test suites, and record evidence.

This was not approval to publish, edit the main place, use production DataStores, process real purchases, or alter live economy/settings. All changes in this report are in a local Rustudio candidate only.

The Ro-Engineer workflow was followed: inspect current code and its callers/configuration first; make narrow changes; compile; run relevant Studio/mock tests; inspect current Output; distinguish MOCK, STUDIO, LIVE-ONLY SKIP and UNVERIFIED evidence. The Studio bridge was confirmed to target the Android local candidate in Edit mode, not a connected cloud place.

## 2. Candidate and recovery

- Working Rustudio source: `/data/user/0/io.github.rippelz.rustudio/files/imports/ChopATree_Phase1_SixPlots_Phase0Integrated_Candidate_20261218.rbxl`
- Final saved copy: `/data/user/0/io.github.rippelz.rustudio/files/imports/ChopATree_Phase1_FoundationAudit_SixPlayerVerified_Candidate_20261218.rbxl`
- Save confirmation: **236,950 bytes; 1,333 instances**.
- Pre-correction backup: `/data/user/0/io.github.rippelz.rustudio/files/imports/ChopATree_Phase1_FoundationAudit_PreAnalyticsCorrection_20261218.rbxl` (235,516 bytes; 1,333 instances).
- Rustudio final state after reopening and saving the final file in place: Edit mode; `unsaved_changes=false`; 1,333 instances; `roblox_place=null`; `team_create=null`; no cloud place attached. `Phase0Tests.Disabled=true`, `Players.MaxPlayers=6`, and `SkipStudioDataStoreProbe=true` were read back.
- `ServerScriptService.Server.Phase0Tests.Disabled=true` was read back after the final test run.
- `ServerScriptService.Server.Packages.ProfileStore` retains `SkipStudioDataStoreProbe=true`.

The save was a local file copy. It was not saved to a Roblox cloud place, published, or merged into the main experience.

## 3. Corrective changes

Seven local-candidate script/config/test files changed; the candidate Players service property was also updated:

| Path | Change |
|---|---|
| `ReplicatedStorage.Shared.Config` | Replaced stale Analytics custom-event names with the exact 19 production names in Master Guide v1.3 §7.6. Removed `EncyclopediaDiscovery`, `SpecimenUprooted` and test-only `AnalyticsSelfTest`; added `IndexTreeDiscovery` and `IndexPetDiscovery`. Updated obsolete header comments. |
| `ServerScriptService.Server.Tests.CoreTests` | Asserts that the complete custom-event allowlist matches the v1.3 names exactly, with no duplicates. |
| `ServerScriptService.Server.Analytics` | Explicitly passes custom-event default value `1` when omitted; rejects NaN and positive/negative infinity before calling AnalyticsService. |
| `ServerScriptService.Server.Tests.AnalyticsTests` | Uses an approved event for budget tests; verifies old names are refused, default value is 1, and non-finite values are rejected without sending. |
| `ServerScriptService.Server.ReceiptService` | Validates receipt table shape, positive finite integer PlayerId, valid ProductId, non-empty string PurchaseId, and profile purchase-history table before processing. Invalid input fails closed with `NotProcessedYet`. |
| `ServerScriptService.Server.Tests.ReceiptTests` | Adds four malformed-input regressions: non-table receipt, string PlayerId, missing PurchaseId, and zero placeholder ProductId. |
| `ServerScriptService.Server.Tests.PlotServiceTests` | Checks that the actual `Players.MaxPlayers` property equals the configured six-player target. |

The Analytics default follows the Roblox `AnalyticsService:LogCustomEvent` API reference. The receipt boundary checks are local candidate hardening, not proof of live MarketplaceService behavior.

No changes were made to Loader, Net, Data, PlotService, ProfileStore, Main, the parked asset collection, or visual assets during this audit.

## 4. Verification

### Luau compilation

**24/24** Script/ModuleScript objects under `ServerScriptService.Server` compiled successfully through Rustudio's Luau compiler. `ReplicatedStorage.Shared.Config` also compiled successfully.

Compilation proves that the source parses/compiles; it does not prove every runtime or live service behavior.

### Studio Phase 0 regression run

Latest one-player Studio Play run, after the receipt-validation changes:

| Suite | PASS | FAIL | SKIP |
|---|---:|---:|---:|
| Safety | 2 | 0 | 0 |
| Core | 23 | 0 | 1 |
| Net | 54 | 0 | 2 |
| Data | 47 | 0 | 4 |
| Analytics | 32 | 0 | 2 |
| Receipt | 22 | 0 | 2 |
| P1-A4 Net rate-strike policy | 18 | 0 | 0 |
| **Total** | **198** | **0** | **11** |

Both safety assertions passed before profile tests: the Data module selected the in-memory ProfileStore mock, and ProfileStore reported `NoAccess` for the live DataStore path in Studio.

The eleven skips are LIVE-ONLY checks, not passes. They include real cross-server profile locking, persistence across real server restarts, live DataStore failures/throttling/shutdown, real client `FireServer` transport and mobile network latency, Creator Hub analytics delivery, and real Roblox receipt callback/retry behavior.

### Six-plot allocator

A separate Studio run of `PlotServiceTests` returned **8 PASS / 0 FAIL / 0 SKIP**, including a check of the actual `Players.MaxPlayers` property. It checked six unique plot assignments, the six-player target/config IDs, exact biome names, duplicate assignment, refusal of a seventh player, plot release/reuse, and ownership checks. It was run separately and is not included in the 198-test Phase 0 total.

### Output review

The latest suite completed with `198 passed, 0 failed, 11 skipped`. The error filter contained the deliberate `FixtureFailRequire` error used by CoreTests to verify that Loader stops on a module require failure. Other visible warnings were deliberate malformed-input, rate-limit, fake save-failure and throwing-grant test cases. No unexpected failing assertion was observed.

## 5. Open findings and blockers

| Finding | Status | Evidence / next requirement |
|---|---|---|
| v2 profile schema omits `luckBoost` | **OPEN / PARTIAL** | Master Guide v1.3 §7.2 lists `speedBoost, luckBoost` as saved fields, while the candidate template only defines `speedBoost`. The guide says “active tier or luck and remaining time” but does not fully define the exact `luckBoost` data shape. Do not invent it; settle the contract before Luck product implementation or live adoption. |
| Actual candidate server maximum | **PASS — local candidate only** | Set `Players.MaxPlayers=6` in the isolated local candidate and read it back from the Players service. Added a Studio test that checks it equals `Config.World.TargetMaxPlayersPerServer`; the separate PlotService suite now passes 8/8. The published main place remains unchanged, and no cloud/published place setting was altered. |
| Map and physical plot integration | **BLOCKED / UNVERIFIED** | Candidate Workspace still has no lobby, biome groups or physical plot models. PlotService's model binding and owner attributes cannot be verified until modelers deliver and place the approved models. The parked 1,119-component asset collection remains untouched. |
| Gameplay / Phase 1 vertical slice | **NOT STARTED** | No chopping, stump lifecycle, planting, growth, economy loop, HUD or mobile gameplay implementation is claimed by this audit. These remain later Phase 1 work after the approved visual handoff and technical anchors. |
| Live acceptance | **UNVERIFIED** | Eleven LIVE-ONLY checks remain skipped. The candidate was not published or attached to a cloud place. |
| Legacy Encyclopedia conversion | **PARTIAL** | v1→v2 migration preserves an existing legacy `encyclopedia` value unchanged. Its actual persisted shape remains unknown; no semantic conversion is claimed. |
| Receipt durability across servers | **OPEN — Phase 3 gate** | Tests cover same-process duplicate/concurrent deliveries and save retry behavior with mocks. They do not prove concurrent delivery across two live servers. The current profile stores a bounded 200-ID recent purchase history; confirm the idempotency strategy against Roblox's documented receipt-redelivery behavior before real products are enabled. |
| Real Analytics delivery | **UNVERIFIED** | Studio acceptance of wrapper calls does not prove events arrive in Creator Hub. Verify only through an approved isolated published test when that gate is authorized. |

Roblox's MarketplaceService documentation states that the same receipt can be processed concurrently on different servers in some join/switch scenarios. That is why the current MOCK concurrency test must not be treated as cross-server proof. See [MarketplaceService](https://create.roblox.com/docs/reference/engine/classes/MarketplaceService) and [AnalyticsService](https://create.roblox.com/docs/reference/engine/classes/AnalyticsService).

## 6. Scope boundaries and next gate

- Main published experience PlaceVersion 44 was not edited.
- No real player profile, production DataStore key, live purchase, Developer Product callback, Robux spend, cloud place save, publish, permanent asset upload, or visual asset operation was performed.
- This audit does **not** complete Phase 0's remaining LIVE-ONLY criteria and does **not** complete Phase 1.
- No autonomous agent/subagent execution facility was available in this session. Inspections and compiler checks were run concurrently where supported; no agents are claimed to be running.

**Next engineering gate:** resolve the `luckBoost` profile contract, then wait for the owner/modeler visual handoff before physical plot binding. The candidate's six-player property is now set and verified locally; a published place setting is a separate deployment action and remains untouched. Continue foundation work only where it does not guess at those contracts. Keep Phase 1 acceptance open until the playable extraction-to-plant loop, multiplayer checks, mobile checks and acceptance evidence are complete.
