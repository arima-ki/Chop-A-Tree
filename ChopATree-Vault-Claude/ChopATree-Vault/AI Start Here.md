> [!important] 2026-12-28 — Current repository status after PR #103
> PR #103's repository and Obsidian navigation improvements are merged. The verified current `main` commit is `67b5f35e47939019f7a3277c7b47a48dfa6f23c3`. The canonical Obsidian vault remains `ChopATree-Vault-Claude/ChopATree-Vault/`; existing paths were preserved.
>
> **Current design authority:** Nugget Concept Master Guide v1.4 and latest owner-approved Decisions. D71 rejects both previous map GLBs and requires a completely new map from a clean Blender scene under Modeler Handoff v1.7. Both GLBs are absent from the current repository tree. No new blockout or export has been delivered or approved.
>
> **Current plot/economy status:** D69 sets 8 starting planted trees, eight +4 expansions and a 40-tree maximum with free placement. D70's eight expansion prices are a calculated candidate pending owner review; no purchase process is implemented.
>
> **External AI knowledge:** the four original source libraries remain in Dropbox. PR #101 removed raw source copies from the current Git tree. The retained `05 Reference Library/LihFolk Vault V2` folder contains Chop A Tree-specific standards, compatibility records and knowledge-application crosswalks, not the wholesale source libraries. Historical Git objects remain in earlier commits; no history rewrite was performed.

---
title: AI Start Here
tags: [process, ai, handoff]
created: 2026-12-13
updated: 2026-12-28
---

# AI Start Here — Chop A Tree

> [!important] 2026-12-28 — Current work and implementation boundaries
> **D71 map reset:** use only the clean Blender-scene workflow in Modeler Handoff v1.7. The next map milestone is a neutral blockout, measured area report and required views for owner approval. Detailed modelling waits for that approval. Do not reuse either retired GLB's geometry, coordinates, node names, anchors or measurements.
>
> **D69 plot capacity:** the isolated test-place candidate records 8 starting trees, eight +4 upgrades and 40 maximum, with free placement. PlaceVersion 79 was saved in Edit mode; 12 PlantingService tests passed. No Play or LIVE acceptance is claimed.
>
> **D70 expansion prices:** the candidate schedule is 240K, 240K, 90M, 110M, 23B, 4.1T, 700T and 790T. Config data was saved in test-place PlaceVersion 80. The latest recorded progression and non-combat CI runs (#37 and #28) passed, including the 200-seed model-report step. Prices remain pending owner review; no buying flow is implemented.
>
> **Phase 1 service boundary:** seven gameplay services are recorded as saved in the isolated test place at v75, with 16/16 compile checks and 76 MOCK/Edit-harness PASS. This is not Play/LIVE acceptance. The matching full v75 service-source export is not present as one complete repository snapshot; later D69/D70 source deltas are archived separately.
>
> **Next map handoff:** modelers provide the neutral blockout, measured area report and required views; the owner approves before detailed modelling. See [Modeler Handoff](https://github.com/arima-ki/Chop-A-Tree/blob/main/Design/Modeler%20Handoff/README.md), [[03 Development/Phase Tracker|Phase Tracker]], [[03 Development/02 Phase 1 - Core Vertical Slice/04 Reports/D69 Plot Capacity Implementation Evidence 2026-12-28]] and [[03 Development/02 Phase 1 - Core Vertical Slice/04 Reports/D70 Plot Expansion Pricing Calculation 2026-12-28]].



> [!warning] Historical checkpoint — 2026-12-21 owner design revision (superseded by D60-D62 and the 2026-12-27 synchronization)
> R4 live attempt is **PARTIAL and consumed** in the isolated test place (published PlaceVersion 58): B1 and B4 PASS; B6, B7 and B10 remain UNVERIFIED. Exact R4 cleanup state is UNKNOWN; do not replay the R4 marker/key or manually delete it. Another attempt requires a fresh namespace, marker, plan and explicit approval.
>
> Owner-approved design revisions D39–D55 were recorded in [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]], [[Decisions]] and [[Conflicts and Superseded]]. This is historical design documentation, not Roblox implementation. Later owner approvals D60-D62 and the final specification synchronization are recorded in the current guide, decision log and [[03 Development/02 Phase 1 - Core Vertical Slice/04 Reports/Specification Synchronization Closeout 2026-12-27]]. PR #65 later merged into `main` on 2026-12-21; see the 2026-12-25 checkpoint and Phase Tracker for the verified merge record.


> [!important] 2026-12-24 — Unified backend candidate in the test place
> ChopATree_Phase0_Test saved version 60: one merged backend, v1.4 save format, development store names. Studio 251 PASS / 0 FAIL / 11 SKIP. Live-only checks UNVERIFIED; real game untouched. This supersedes the three-way source split noted in the 2026-12-22 audit. See Dev Log 2026-12-24.

Mandatory entry point for every AI account. This is navigation, not a replacement for source documents.

## Authority and roles

- The owner is project director and final authority over game design, scope, approvals and production changes.
- **Claude:** architecture, planning, code construction and independent technical opinions when assigned. Assume regular Claude only; do not assume Claude Code, terminal or autonomous editing.
- **ChatGPT:** independent review, debugging, QA, verification and technical/repository work directly delegated by the owner. Use connected GitHub or Rustudio tools only when actually available; never claim unconfirmed access or test results.
- The owner may assign another agent. Confirm its actual permissions and avoid parallel edits.
- **One active writer per task.** Do not have multiple agents edit the same files or live Rustudio place concurrently. An agent's role does not grant permission to publish or change production settings.
- The owner operates Roblox development through Rustudio on Android/mobile. Do not assume desktop Studio, a PC, terminal or local IDE.

## Game knowledge navigation

- Start with [[08 Game Knowledge Map|08 Game Knowledge Map]] for the categorized game-design structure.
- The Game Knowledge folders describe the intended game. [[03 Development/Phase Tracker|Phase Tracker]], phase folders, source snapshots and evidence describe production state.
- Do not move test plans, approvals, source archives, test harnesses or evidence into Game Knowledge.
- Phase 0 already has its own nested batch/evidence/source/rollback structure. Preserve it.

## Current implementation and verification status — 2026-12-28

- **Phase 0:** the isolated test-place regression record at v69 reports 279 PASS / 0 FAIL / 12 LIVE-ONLY SKIP. Phase 0 is not fully accepted; skipped live-only cases remain unverified.
- **Phase 1 services:** PlotService, TreeService, ChopService, CarryService, BatService, PlantingService and IncomeService were saved in the isolated test place at v75. Evidence records 16/16 affected modules compiled and 76 MOCK/Edit-harness PASS / 0 FAIL / 0 SKIP. No client/server Play test, six-player contention, real profile save/rejoin/shutdown, mobile performance or LIVE test is claimed.
- **D69 planting capacity:** the isolated test-place update was saved at v79. Capacity states are 8/12/16/20/24/28/32/36/40; PlantingService tests report 12 PASS / 0 FAIL. Real planting remains fail-closed while approved reach and owner/modeler plot/tree assets are absent.
- **D70 pricing candidate:** the data-only price schedule was saved in Config at v80. Rustudio independently matched all eight prices. Python compile, 62 integrity checks, 68 repository unit tests and the later 200-seed progression report passed in the recorded GitHub Actions runs. The price schedule is still a candidate pending owner review. No buying flow or UI was implemented.
- **D71 map:** both old GLBs are rejected and removed from the current tree. A new clean Blender scene is required; no new blockout, export, import or runtime integration is verified.
- **Repository/source boundary:** the v75 seven-service source set plus matching Config/Main has not been exported as one complete snapshot on `main`. D69 and D70 source deltas are separately archived. Repository documentation and isolated test-place evidence do not prove production adoption.
- **Production boundary:** the latest records describe isolated test-place saves, not publication. Do not infer a production update from a test-place save or CI pass.

## Historical Phase 0 / early Phase 1 implementation snapshot — 2026-12-19

- Production place: ChopATree, PlaceId `99568640958553`, UniverseId `10781856284`. Do not open or publish it without a specific approved task.
- Isolated Phase 0 test place: PlaceId `122381743902063`, UniverseId `10787052135`.
- Owner operates through Rustudio on Android.
- Historical Phase 0 Studio regression: **161 passed, 0 failed, 11 LIVE-ONLY skipped**.
- Batch A: **PASS WITH EVIDENCE LIMITATIONS**. T3b procedure PARTIAL; network type/numeric RTT UNVERIFIED; final A1/A5 live smoke was owner-reported without screenshot, with Studio corroboration.
- Tier B: **LIVE PASS for the synthetic cross-server ProfileStore handoff only**. This does not prove actual player-profile persistence.
- Batch B R2: **B1/B2/B3 PASS; B5 UNVERIFIED; B4 and B10 NOT TESTED; exact-key cleanup is not confirmed.** R2 is consumed and must not be reused.
- Batch B R3 candidate: Luau compile checks and Studio fake-store harness **H0–H15: 16/16 PASS**. This remains MOCK/STUDIO evidence, separate from the live run.
- Batch B R3 live run: **B1–B5 and B10 PASS** in isolated published PlaceVersion 55. B2/B3/B5 are owner-reported; B1/B4/B10 were screenshot-inspected. The exact R3 owner key was removed and raw-readback absence verified; the R2 key remains untouched with cleanup unknown.
- Batch B R4 follow-up (2026-12-19): removed the test-only profile-preservation bypass and reworked the candidate to use a one-Heartbeat handoff followed by a `ProfileStore.IsClosing` check. Five scripts compile; Data Studio/Mock tests are **52 PASS / 0 FAIL / 4 LIVE-ONLY SKIP** with live DataStore access disabled. This candidate is still unsaved/unpublished at the v57 baseline; B1/B2/B3/B4/B6/B7/B10 remain UNVERIFIED. Roblox does not guarantee PlayerRemoving/BindToClose callback ordering, so B7 needs real controlled shutdown evidence. The Rustudio client-labelled Data.init error remains unresolved; see [[06 Session Log/Batch B R4 Shutdown-Aware Review and MOCK Verification 2026-12-19|R4 shutdown-aware review and Mock verification]].
- The R3 v54 source snapshots confirm keepalive UserId `1673651023`. The live sequence used different Server A/Server B JobIds and completed the B5 release before B4 rejoin. It did not test simultaneous second-server contention or server-shutdown release.

## Batch B approval and safety boundary

The 2026-12-16 approval covered the single-use R2 run only: B1–B5 + B10 in the isolated test place, using the R2 store/key namespace. The observed R2 result was B1/B2/B3 PASS, B5 UNVERIFIED, and B4/B10 NOT TESTED; exact-key cleanup is not confirmed. Do not reuse R2.

R3 used a separate namespace and single-use run marker under the owner's exact 2026-12-18 authorization. The approved B1–B5 + B10 sequence is complete; the marker is consumed and the exact R3 key has been cleaned. Do not repeat the run or manually touch the key. B6/B7 remain excluded; no observer was configured and `ObserverUserId` remains nil.

See [[Phase0 BatchB Approval Scope]], [[05 R3 Live Evidence and Closeout/Batch B R3 Live Evidence and Closeout 2026-12-18]] and [[Dev Log]] for the source-backed R2/R3 record.

## Mandatory read order

1. [[Working Agreement]]
2. [[Operating Rules]] and [[Engineering Standards]]
3. [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]]
4. [[Decisions]] and [[Conflicts and Superseded]]
5. [[03 Development/01 Phase 0 - Foundation/00 Phase 0 Overview|Phase 0 Overview]], [[Phase Tracker]] and [[Dev Log]]
6. Relevant system notes and [[Script Registry]]
7. [[Technical Debt Register]]

## Mandatory owner-facing explanation standard

Every AI agent must explain substantive development work for an owner who is still learning Roblox development. Use clear, everyday language and explain the behavior step by step; define unfamiliar terms instead of assuming the owner knows them. Explain what the player does, what the game/server does in response, what gets changed or saved, and what the player experiences.

**Keep the full technical work.** Beginner-friendly wording must not remove architecture, logic, exact script paths/types, APIs, code, validations, edge cases, test plans, trade-offs or evidence. Present both the simple explanation and the precise implementation details. For code, always explain where it goes, what it connects to and how it works. Before implementation, explain the intended change and its effect; afterward, report exact files changed, tests and evidence, what remains unverified, risks and next steps.

For substantial work, organize the response as: big picture → step-by-step behavior → exact implementation → verification/evidence → remaining work. This standard applies to ChatGPT, every Claude account and any future AI agent.

## Non-negotiable rules

- Inspect current code and runtime before changing them.
- Documentation is not proof of implementation; compilation is not runtime proof; MOCK/STUDIO is not LIVE.
- Report PASS / FAIL / PARTIAL / SKIP / UNVERIFIED and label MOCK / STUDIO / LIVE.
- Keep gameplay, economy, inventory, receipts and persistence server-authoritative.
- Validate every client request; prioritize mobile performance.
- Never access production DataStores or production player profiles for testing.
- Never treat the historical R2 approval as authorization for R3 or any other live test; live DataStore actions, publishing and purchases require exact scope approval.
- Stop writes immediately if Rustudio/Team Create disconnects or synchronization is ambiguous.
- Preserve historical findings and rollback archives; never fabricate hashes, logs, paths or test results.

## Phase 0 operational gate

1. Read [[03 Development/01 Phase 0 - Foundation/00 Phase 0 Overview|Phase 0 Overview]], [[Phase Tracker]] and the latest dated [[Dev Log]] entry before any Phase 0 action.
2. Reconnect Rustudio and inspect session state before any Studio action.
3. Do not reuse R2 or R3. The approved R3 live sequence has already completed and its single-use marker is consumed; any new live test or publication requires a separate exact owner approval and safeguards.
4. Keep B6/B7/B9 and all excluded activity outside the earlier R2 approval. Production places/data remain out of scope.
5. Preserve the original backup and do not treat compilation or MOCK/STUDIO tests as LIVE acceptance evidence.

## Latest Batch B verification (2026-12-18)

- R2: B1/B2/B3 PASS; B5 UNVERIFIED; B4/B10 NOT TESTED; cleanup unknown. R2 is single-use/consumed and remains untouched.
- R3 MOCK/STUDIO: H0–H15 **16/16 PASS**; this remains a separate candidate-verification result.
- R3 LIVE: B1–B5 and B10 PASS in isolated PlaceVersion 55. B2/B3/B5 are owner-reported; B1/B4/B10 screenshot-inspected. B5 release preceded B4 rejoin on a different JobId; B10 removed only the exact R3 owner key and verified its absence.
- The v54 archived Config snapshot confirms keepalive UserId `1673651023`. R3 marker is consumed; no repeat or manual key operation is authorized.
[[Home]]

## External AI production knowledge integration (2026-12-25)

The owner supplied four Dropbox reference folders: AI Agent Knowledge, AI Agent Skills, AI Agent Vault and Complete Agent Optimization. Use them as external learning references, never as higher authority than this repository's project rules or the Nugget Concept Master Guide v1.4.

- [[00 Admin/AI Agent Knowledge Integration Standard|AI Agent Knowledge Integration Standard]] — source hierarchy, licensing boundary, evidence labels and reusable engineering principles.
- [[00 Admin/AI Agent Task and Handoff Protocol|AI Agent Task and Handoff Protocol]] — task scoping, implementation/research workflow, testing and agent handoffs.
- [[00 Admin/AI Production Quality Gates|AI Production Quality Gates]] — acceptance gates for code, 3D assets, rigs, animation, UI, VFX and SFX.

The external LihFolk licence prohibits redistribution of its vault, notes, skills, plugin and substantial parts without written permission. Do not mirror those materials into this repository. Apply general lessons through original Chop A Tree-specific standards and implementation. The Dropbox audit is partial; consult the original source for relevant tasks and do not claim every file or asset has been fully reviewed.


## Additional external-reference standards (2026-12-25)

Use these project-specific standards when a task touches the corresponding discipline:

- [[00 Admin/Roblox Runtime and Data Safety Standard|Roblox Runtime and Data Safety Standard]] — server authority, remotes, lifecycle, concurrency, profile persistence, migrations and purchase integrity.
- [[00 Admin/Economy Simulation and Progression Analysis Standard|Economy Simulation and Progression Analysis Standard]] — time-to-afford, progression curves, scenario simulations, rarity pacing and economy telemetry. This remains calculation/review guidance; current work-order approvals still govern what may be implemented.
- [[00 Admin/Mobile UI and Release Verification Standard|Mobile UI and Release Verification Standard]] — mobile layout, safe areas, accessibility, UI behaviour, performance measurements and evidence-based release checks.

See [[00 Admin/Dropbox AI Library Audit Status|Dropbox AI Library Audit Status]] for reviewed coverage and outstanding work. The external library is a reference source; this repo and the Master Guide remain authoritative for Chop A Tree.


- [[00 Admin/World and Biome Asset Production Standard|World and Biome Asset Production Standard]] — approved-scope lobby/six-biome construction, modular environment assets, terrain safety, collision, foliage, streaming and mobile asset budgets.


- [[00 Admin/Animation VFX and Audio Production Standard|Animation VFX and Audio Production Standard]] — rig/clip standards, gameplay marker authority, VFX readability and budgets, audio ownership, weather presentation and acceptance checks.


- [[00 Admin/Gameplay Interaction and World-State Standard|Gameplay Interaction and World-State Standard]] — server-resolved zones, spatial queries, prompts, explicit object state machines, carry release, inventory transactions, NPC/pet update budgets and interaction lifecycle tests.


- [[00 Admin/Animation and Rig Integration Standard|Animation and Rig Integration Standard]] — rig selection, R15/creature conventions, Blender export, marker boundaries, Animator replication, interruption cleanup and animation mobile budgets.
- [[00 Admin/VFX and Audio Production Standard|VFX and Audio Production Standard]] — server-confirmed effect timing, client-side presentation, VFX/audio budgets, pooling, sound ownership and asset-permission checks.


- [[00 Admin/Animation and Rig Integration Standard|Animation and Rig Integration Standard]] — rig selection, Blender export, marker boundaries, Animator replication, interruption cleanup and mobile animation budgets.
- [[00 Admin/VFX and Audio Production Standard|VFX and Audio Production Standard]] — server-confirmed effect timing, client-side presentation, effect budgets, sound mix and asset-permission checks.


- [[00 Admin/Gameplay Interaction and World-State Standard|Gameplay Interaction and World-State Standard]] — authoritative zone membership, spatial checks, prompts, stump/object state transitions, carrying, inventory mutations and lifecycle tests.
- [[00 Admin/Animation VFX and Audio Production Standard|Animation VFX and Audio Production Standard]] — cross-discipline overview and shared event-timing rules; use the detailed animation/rig and VFX/audio standards below for production checklists.
- [[00 Admin/Animation and Rig Integration Standard|Animation and Rig Integration Standard]] — rig selection, Blender export, marker boundaries, Animator replication, interruption cleanup and mobile animation budgets.
- [[00 Admin/VFX and Audio Production Standard|VFX and Audio Production Standard]] — server-confirmed effect timing, client-side presentation, effect budgets, sound mix and asset-permission checks.

- [[00 Admin/Data Security and Multiplayer Verification Standard|Data Security and Multiplayer Verification Standard]] — profile lifecycle, session locking, idempotent rewards, migrations, remote validation, abuse tests and multiplayer acceptance evidence.
- [[00 Admin/Mobile UI and Player Experience Standard|Mobile UI and Player Experience Standard]] — touch-first layouts, safe areas, accessibility, HUD feedback, shop/inventory interactions and onboarding verification.

- [[00 Admin/Chop A Tree Roblox Engineering Field Manual|Chop A Tree Roblox Engineering Field Manual]] — cross-cutting Luau/runtime, security, persistence, economy, gameplay state, mobile performance, assets, QA and AI-agent workflow reference distilled into original project guidance. See [[00 Admin/Dropbox AI Library Audit Status|Dropbox AI Library Audit Status]] for source-review coverage and remaining gaps.


## Dropbox-derived engineering references — 2026-12-25

For gameplay, data, security, persistence, performance and test design, use:
- [[00 Admin/Roblox Engineering Field Manual - Gameplay Data Security and Testing|Roblox Engineering Field Manual]] — project-specific engineering rules and implementation checks.
- [[00 Admin/AI Engineering Retrieval Map|AI Engineering Retrieval Map]] — routes tasks and symptoms to the correct standards and source files.
- [[00 Admin/Dropbox AI Library Audit Status|Dropbox AI Library Audit Status]] — records what source material was reviewed, what was integrated and what remains incomplete.
- [[00 Admin/Pet and Egg System Engineering Readiness|Pet and Egg System Engineering Readiness]] — technical readiness requirements for the approved Egg Shop without inventing missing pet design.

These are original Chop A Tree references informed by the owner's external library. They do not replace Master Guide v1.4 or current code evidence. For any implementation, inspect the relevant current system and verify version-sensitive Roblox APIs against current official documentation.

- [[00 Admin/AI Engineering Retrieval Map|AI Engineering Retrieval Map]] — task-to-source routing so agents find the relevant project decisions, current code, engineering standards, tests and handoff requirements before editing.

- [[00 Admin/3D Asset VFX Audio and Mobile Integration Standard|3D Asset, VFX, Audio and Mobile Integration Standard]] — production gates for modelling, export/import, reuse, rigs, effects, sound and mobile performance.

- [[00 Admin/Luau Architecture and Runtime Reliability Standard|Luau Architecture and Runtime Reliability Standard]] — strict typing, module boundaries, scheduling, event cleanup, error handling and performance.

- [[00 Admin/Six Biome Worldbuilding and Art Direction Workflow|Six Biome Worldbuilding and Art Direction Workflow]] — plans the six approved biome environments without inventing themes; covers composition, collision, materials, streaming and mobile validation.

- [[00 Admin/Mobile Rustudio Change Safety Standard|Mobile Rustudio Change Safety Standard]] — safe inspect/edit/save/test handoffs for the mobile-only Studio workflow.
