---
title: Specification Synchronization Closeout — 2026-12-27
tags: [development, specification, owner-decisions, governance, reconciliation, qa]
created: 2026-12-27
updated: 2026-12-27
status: DOCUMENTATION SYNCHRONIZATION COMPLETED — numeric spawn inputs remain OPEN
authority: Owner approvals D60-D62; Nugget Concept Master Guide v1.4; Decisions D1-D62
---

# Specification Synchronization Closeout — 2026-12-27

## 1. Result

The owner-approved design changes and the affected active specifications have been synchronized on the review branch. This is a **documentation closeout**, not gameplay implementation, Config activation, publishing or live verification.

The consolidated authority remains **Nugget Concept Master Guide v1.4**. The guide version was not changed; the current guide date and decision/source references were updated. Decisions D60-D62 were appended as dated owner approvals.

## 2. Decisions recorded

### D60 — Legendary stump lifetime

Legendary stumps have an uncarried lifetime of **30 seconds at every biome tier**, including Tier 4+ Legendary stumps that the former Valuable classification would otherwise have placed at 20 seconds.

The timer begins while the specimen is Dropped/un-carried, pauses while Held/carried, and resets to a full 30 seconds on every later drop. Common/Uncommon/Rare remain 60 seconds; Mythical/Secret remain 20 seconds; Colossal/event stumps remain 20 seconds.

### D61 — Colossal specimen drop position and ownership

The single physical Celestial Colossal specimen spawns approximately **1–2 meters in front of the highest-damage eligible connected contributor**, using the existing D43 tie-break.

That contributor determines the drop position, **not guaranteed ownership**. The specimen remains one contestable world object and follows the ordinary pickup/carry/delivery loop. It is not automatically inserted into that contributor's inventory and is never cloned. D48 coin eligibility and reward calculations remain unchanged.

### D62 — Independent per-biome tree-slot vacancy and weighted replacement

When a tree is chopped and its slot becomes vacant, that biome spawn slot immediately starts its own vacancy timer. When the configured fixed delay for that biome elapses, the server performs a weighted RNG roll using that biome's fixed pool and places the selected replacement into the same slot.

The seven outcomes are:
1. Common
2. Uncommon
3. Rare
4. Legendary
5. Mythical
6. Secret
7. Colossal Tree Event

Colossal is a separate event classification, not a seventh ordinary rarity.

The tree-slot clock and the stump clock are independent. The replacement spawn is not delayed, stopped or reset by whether the earlier stump remains on the ground, is picked up, reaches the lobby, or expires. The source tree itself is never restored; the replacement is a new tree/event instance. A remaining stump is a separate specimen object.

## 3. Numeric inputs deliberately left OPEN

The owner used **15 seconds only as an example**, not a final value. No delay was invented.

The following six biome delay values remain OPEN:

| Biome | Vacancy delay |
|---|---:|
| Mossroot Glade | OPEN |
| Emberleaf Woods | OPEN |
| Sunscar Dunes | OPEN |
| Glimmervault | OPEN |
| Moonwhisper Grove | OPEN |
| Seraph Haven | OPEN |

Each biome also needs seven fixed spawn probabilities matching the outcomes above. All seven values in each biome row must total **100%**. The complete matrix is in Master Guide §5.6 and Field 03, with OPEN placeholders.

The former uniform D58 spawn shares (Common 61%, Uncommon 25%, Rare 10%, Legendary 3%, Mythical 0.9%, Secret 0.1%) are **superseded for current spawn selection**. D58's tree HP multipliers, base-income multipliers and approved size distributions remain. Do not use the former global rates to calculate current per-biome spawn waits or Colossal frequency.

Other genuine OPEN or UNVERIFIED items remain:
- Any global/per-biome active-Colossal concurrency cap.
- Final safe placement/collision contract when a new tree spawns while an earlier stump remains in that slot.
- Actual totem world coordinates, radii and six-tree spatial coverage pending repaired-map inspection.
- Legendary/Mythical ordinary tree species names and owner-led pet/egg contents/values.
- Weather size-roll probability tables for Luck ×1.5, ×4 and ×7.
- Bloodmoon event details were deferred at the time of this 2026-12-27 report. This status is historical and is superseded by D74 (2026-12-28), which moves the event into first-release scope: event-only weather, dedicated Bloodmoon Egg and multiple hatchable event-pet types. Detailed mechanics and content values remain open.
- Chop echo sound design/trigger and asset.
- Shop interfaces, which remain not approved.

The authoritative active list is Master Guide §12.2 and Conflicts and Superseded C23, C27-C28, C32-C34, C42-C44 (plus the spatial UNVERIFIED notes in C26/C37).

## 4. Repository reconciliation performed

### Canonical game-design sources

- `02 Game/00 Overview/Nugget Concept Master Guide.md` — S1/S2 per-biome spawn lifecycle, S4 stump lifetimes, §5.6 per-biome spawn matrix and D58 supersession, §5.13 Colossal contest-drop position, §12.1 D60-D62, §12.2 current OPEN list, §12.4 pointer to current register. Also corrected S13/S18 so coin-pack approval and Colossal specimen ownership wording match D52/D61.
- `02 Game/06 Decisions and Governance/Decisions.md` — appended D60-D62; older decisions were not renumbered or silently rewritten.
- `02 Game/06 Decisions and Governance/Conflicts and Superseded.md` — C20-C22 closed; C23 remains OPEN for exact per-biome delays/probabilities; settled D43/D45-D58 topics closed or narrowed; C42-C44 preserve real remaining constraints/content inputs. Duplicate headings removed.
- `02 Game/02 Gameplay Systems/Systems.md` — stale DRAFT/OPEN labels replaced where D43/D45-D58 had already finalized rules; S2/S4 synchronized with D60-D62.
- `02 Game/01 World and Content/Content Registry.md` — Colossal's separate event classification and D62 pool eligibility; current status of numeric weights and owner-led content.

### Detailed field specifications

- `02 Game/08 Game Field Directory/00 Game Field Directory.md` — updated field map, latest owner clarifications and OPEN checklist.
- `02 Game/08 Game Field Directory/02 Biomes.md` — per-biome spawn-slot lifecycle and numeric dependencies.
- `02 Game/08 Game Field Directory/03 Trees and Specimens.md` — approved rarity HP/income data separated from superseded D58 spawn shares; six-biome delay/seven-outcome matrix added with OPEN values.
- `02 Game/08 Game Field Directory/04 Stump Extraction and Combat.md` — D60 stump durations, independent D62 spawn clock and D61 contestable Colossal drop.
- `02 Game/08 Game Field Directory/07 Weather and Events.md` — Colossal event selection tied to the per-biome pool; contest-drop rule and remaining concurrency/value gates.

### Economy and technical references

- `02 Game/03 Economy and Progression/Economy.md` — replaced stale OPEN/PROPOSED data with approved D45 totem values, D49 mutation matrix, D51 six-level hauling table/formulas and paid-Speed interaction, and D52 coin-pack formula/minimum/PurchaseId remainder. Kept product activation and spatial/runtime integration gated; listed only genuine open inputs.
- `02 Game/05 Technical Architecture/Data and Remotes.md` — synchronized timer contracts, totem/leaderboard values and current design boundaries.
- `03 Development/02 Phase 1 - Core Vertical Slice/01 Plans and Approvals/Phase1 Core Vertical Slice Implementation Plan.md` — S2 numeric values remain OPEN and the spawner remains fail-closed until approved tables and owner/modeler interfaces exist.
- `03 Development/02 Phase 1 - Core Vertical Slice/07 Economy Engineering/Economy Engineering Foundation.md` — remains NOT ACCEPTED / PAUSED; current priority is specification sync, not economy acceptance or Config implementation.
- `03 Development/02 Phase 1 - Core Vertical Slice/07 Economy Engineering/Economy Implementation Handoff.md` — older candidate marked historical/superseded by D43-D62.
- `03 Development/02 Phase 1 - Core Vertical Slice/07 Economy Engineering/Economy Values.md` — former global D58 spawn shares explicitly historical/superseded; HP/income/size values retained; D60-D62 open/approved boundaries corrected.
- `03 Development/02 Phase 1 - Core Vertical Slice/07 Economy Engineering/Progression Baseline and Sensitivity Correction 2026-12-26.md` and `Economy Simulation Results.md` — retained as historical model records with D60-D62 warning; not current per-biome spawn evidence.
- `03 Development/02 Phase 1 - Core Vertical Slice/07 Economy Engineering/Economy Owner Decision Review 2026-12-26.md` — remains CLOSED historical review; D60-D62 added as later owner authority. Its old recommendation paragraphs remain historical, not active questions.

### Process, continuity and handoff sources

- `04 Process/Working Agreement.md` — added mandatory decision-propagation procedure for every future approved gameplay/content decision.
- `04 Process/Operating Rules.md` — added decision propagation requirements and current owner approvals.
- `00 Admin/AI Agent Task and Handoff Protocol.md` — added the same cross-source approval and supersession workflow.
- `AI Start Here.md` — current priority changed to specification synchronization; Economy Engineering remains paused/not accepted.
- `03 Development/Production Responsibilities and Asset Handoff Agreement.md` — current Master Guide version corrected to v1.4.
- `03 Development/Phase Tracker.md`, `03 Development/Dev Log.md` and `03 Development/Script Registry.md` — recorded D60-D62, document propagation, current v75 evidence limits and disabled spawn scheduler. An older Dev Log OPEN list was explicitly relabeled as a historical pre-sync snapshot.
- `05 Reference Library/LihFolk Vault V2/Dropbox Knowledge Application - Batch 02 Gameplay Inventory RNG Pets and Progression.md` — retained as an external-knowledge application note but clearly marked historical/non-authoritative where earlier DRAFT/OPEN proposals conflict with D43-D62.

### Historical audit and records

- `Specification Synchronization Audit 2026-12-27.md` is now explicitly a **historical pre-reconciliation audit snapshot**. Its original findings are preserved, while this closeout is the final outcome report.
- Existing historical tests, simulation outputs, rollback references and previous decisions were not deleted. They are evidence of what was inspected/tested at that earlier date, not current design authority.

## 5. Obsolete-file and OPEN/DRAFT disposition

No mass deletion was performed. Deleting every file that contains OPEN, DRAFT or old values would destroy historical test evidence, prior owner recommendations, rollback provenance and external knowledge references.

Instead:
- Resolved current design items were closed in the active Conflict Register and their current source documents.
- Dated historical reports and model outputs were preserved and marked HISTORICAL / SUPERSEDED where their assumptions conflict with current decisions.
- Genuine owner-led content, numeric dependencies, deferred event specifications and unverified map dimensions remain OPEN or UNVERIFIED.
- The compatibility redirect `04 Process/working-agreemento.md` was retained so older Obsidian links continue to resolve.
- The retired historical Master Guide snapshot is not reintroduced; the active authority remains v1.4.

## 6. Verification and boundaries

**Repository/documentation:** all writes used the current file blob SHA from the working branch. The main canonical sources (Master Guide, Decisions, Conflicts, Systems, Field Directory, Economy and Technical Architecture) were re-fetched for cross-source inspection. The Master Guide decision table/OPEN register and Conflict Register headings were corrected during follow-up checks. The final GitHub branch comparison confirms the tracked changes and base relationship.

**Rustudio/code:** no fresh Rustudio source read was completed during this documentation pass because the prior Rustudio connection had timed out. The v75 service inventory and test results are taken from the earlier dated evidence report/Script Registry, not a fresh source fingerprint.

**Existing v75 evidence (unchanged):** 16/16 affected Config/Main/service/test modules compiled; 76 MOCK/Edit harness assertions PASS / 0 FAIL / 0 SKIP. This does not prove a full Play session, RemoteEvent transport, six-player contention, DataStore persistence, purchases, cross-server behavior, mobile performance or live operation.

**No code/production actions:** no Luau, Config, Rustudio place, Roblox asset, DataStore/profile, product, purchase, Robux, live configuration or published version was changed in this synchronization pass.

## 7. Current repository state

- Repository: `arima-ki/Chop-A-Tree`.
- Working branch: `chatgpt/phase1-services-2026-12-27`.
- Base: `main` at `33ae3d34e6ee924128597c21aaecfeebf939a9a2`.
- Main remains unchanged; this branch is unmerged and remains subject to owner review.
- Final GitHub compare confirms the review branch is ahead of `main`, **0 commits behind**, with **31 tracked files changed** against `main` at `33ae3d34e6ee924128597c21aaecfeebf939a9a2`.
- `main` was not changed. The review branch remains unmerged; no PR was opened for this synchronization pass.

## 8. Next approved dependency

The next design dependency is the owner-approved numerical spawn table: six biome-specific vacancy delays and seven probability weights per biome. Only after that and the owner/modeler spawn-point/template interfaces are supplied should the spawn scheduler be configured and tested. Do not infer the 15-second example as the final delay.

## 9. Post-merge status — 2026-12-27

The specification-synchronization branch was subsequently merged into `main` through [PR #94](https://github.com/arima-ki/Chop-A-Tree/pull/94). GitHub confirmed successful merge commit `4a4daa2a293050abe5b46837bbeb25d1d9b12bd3`. The earlier §7 statement that `main` was unchanged and the branch remained unmerged is a historical status snapshot from before PR #94, not the current repository state.

PR #94 includes the D68 naming synchronization for the six public-facing biome labels, five selected ordinary Secret names (Autumn Grove remains OPEN) and six Colossal names. It does not rename map/GLB internal source-node identifiers, import assets, change the Roblox place or prove runtime display-name integration.

The later repository audit recorded further contributor/asset gaps: the v75 service source files and current Config/Main are not exported to GitHub; the current anchor inventory covers only the 21 Tier 1 source markers and does not list six Colossal anchors; map import/scale/collision/mobile verification remains unverified; tree-growth slice layout/timing/asset hierarchy remains unspecified; and most visual-reference categories have README files but no actual image attachments. See [[Design/Modeler Handoff/README]] for the current modeler-facing inventory.

The public repository also contains a partial LihFolk source mirror alongside license notices restricting redistribution of its notes/skills without written permission. This requires owner rights/permission review before further redistribution or additional mirroring. No third-party material was removed or changed by this audit.

