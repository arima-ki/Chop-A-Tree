# STEAL A STUMP — Backend Foundations Candidate Evidence

**Date:** 2026-12-31  
**Place:** `ChopATree_Phase0_Test`  
**PlaceId / UniverseId:** `122381743902063` / `10787052135`  
**Rustudio place version observed:** `85`  
**Mode:** Android / Edit  
**Code branch:** `gameplay/version-84-backend-foundations-2026-12-31`  
**Baseline branch:** `baseline/rustudio-version-84-2026-12-31`

## Scope and authority

This work is an isolated backend implementation candidate. It does not change the published production place, live economy, product IDs, production profile keys or real player data. No Play/Run, LIVE test, merge or publish was performed. The AI Agent Vault / skills for System Builder, Debugging, Secure Remotes, DataStore Safety and Performance Audit, Complete Agent Optimization, and the current 00 Admin Rustudio/data safety standards were consulted. The current Master Guide v1.5 and Field Directory remain the design authority.

No new gameplay design value or mechanic was approved. Therefore the Master Guide and Field Directory were not edited. This is an implementation/evidence record only.

## Version 84 source protection

The exact Rustudio Version 84 Lua source inventory (40 source containers, including Config) is archived on `baseline/rustudio-version-84-2026-12-31`, in five source-batch Markdown files plus a README. This is a source-only archive, not a native `.rbxl` export: it does not preserve assets, terrain, model geometry or every non-script property.

## Implemented candidate changes

- Profile schema v3 uses an additive v2→v3 migration. Existing planted trees are retained as Growing with their prior size, multiplier, mutations, identity and provenance; they are not rerolled.
- Data remains the only profile writer. A lifecycle-hook API lets BranchLuckService attach on profile-ready, synchronous before-save, and session-end callbacks to the existing ProfileStore session. Studio continues to use ProfileStore.Mock.
- BranchLuckService implements D77/C60 online/offline accrual and the D81 exponential multiplier. Offline credit is capped at eight actual hours; active-equivalent time is capped at nine hours. Checkpointing occurs through ProfileStore.OnSave, not per second.
- New planting records become PrePlanted, receive SeedLuck state and do not roll size or earn income at placement. Internal compatibility identifiers remain unchanged.
- IncomeService counts only Growing records and excludes GrowingCommitPending records.
- WateringService locks one server-side roll and its luck/source, waits for save confirmation before notifying the client, reuses the same roll on retry, and requires a save-confirmed Growing transition before income is recomputed.
- BranchConverterService provides a one-specimen transaction primitive: one Stored stump becomes one Seed after the approved three-second duration, preserving specimen ID and provenance. It does not register a remote, batch queue or machine interaction.
- CarryService records the qualifying returner on the successfully delivered specimen.
- The existing 15-second tree-slot vacancy timer was audited and preserved; it already starts on tree felling independently of stump delivery.
- Phase0Tests remains disabled by default. New and corrected isolated tests are registered without enabling the runner.
- Bat/chop/pickup/spawn/watering gates without approved geometry or supplied assets remain fail-closed.

## Verification

**Luau compiler:** 48 / 48 active source containers compiled in Rustudio at optimization level 0.

**Individual isolated Edit-mode test suites:** 96 / 96 checks passed.

| Suite | Checks | Result |
|---|---:|---|
| ProfileSchema v2→v3 migration | 5 | PASS |
| Branch Converter transaction | 7 | PASS |
| Branch Luck | 8 | PASS |
| Watering transaction / remote registration | 6 | PASS |
| Planting recovery | 3 | PASS |
| Income | 11 | PASS |
| Planting | 12 | PASS |
| Tree lifecycle | 15 | PASS |
| Chopping | 14 | PASS |
| Carry and returner provenance | 13 | PASS |
| Bat geometry fail-closed | 2 | PASS |
| **Total** | **96** | **PASS** |

These are individual MOCK and STUDIO/Edit harness tests using cloned tables, stub providers, fake player objects and temporary fixtures. They do not prove real player profile persistence or full gameplay integration.

## Security and reliability review

- Remote registration remains centralized through Net.
- Existing sender/payload validation, finite number checks, rate limits and invalid-request strike policy were retained.
- No `InvokeClient` or forwarded `FireAllClients` calls were found.
- One `MarketplaceService.ProcessReceipt` handler registration was found.
- Receipt ledger and ProfileStore were not exercised against production DataStores.
- ProfileStore's Studio Mock selection and diagnostic-probe suppression remain configured.
- Tree spawning remains disabled until supplied templates/markers and the missing approved cap/clearance inputs are present.

## Not verified / blocked

- Watering Pot Tool entitlement/equip adapter, approved `WaterReachStuds`, and client presentation listener.
- Branch, planted-tree and Branch Converter assets; physical proximity/interaction wiring.
- Shovel destruction transition and durable first-transition arbitration.
- Tree Index discovery and mutation discovery writes.
- Live Weather/Pet/Event luck providers.
- Approved planting, pickup, axe and bat reach/range/cone values.
- Client HUD/presentation, real client-to-server transport, full Play flow, six-player contention, real ProfileStore persistence, leave/rejoin/shutdown, cross-server behaviour, and Android device performance.
- No LIVE or production test was attempted.

## Save boundary

Rustudio's save action returned a completion message, but the subsequent session inspection still reported `unsaved_changes=true` and the place remained at Version 85. Therefore this evidence does **not** claim the current edits are saved to Roblox. The GitHub branch is a source checkpoint only. Do not treat it as merged, published or production-adopted.

## Result

The server-side foundation is materially more complete and focused tests pass, but the D77 core loop remains **BLOCKED for full integration and acceptance** until missing assets, approved distances, client presentation and real integration/persistence tests are supplied.
