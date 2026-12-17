---
title: AI Start Here
tags: [process, ai, handoff]
created: 2026-12-13
updated: 2026-12-17
---

# AI Start Here — Chop A Tree

Mandatory entry point for every AI account. This is navigation, not a replacement for source documents.

## Authority and roles

- Owner is project director and final authority.
- [[Nugget Concept Master Guide]] v1.1 is the current design authority; the v0.3 PDF and older v0.3 tabs are historical references where they conflict.
- ChatGPT is the active implementation/operator and verification lead for Rustudio, GitHub, testing and project records.
- Claude accounts provide separate documentation, architecture and independent QA/code-review work. Do not edit the same files or Studio place concurrently.
- One active writer per task. Only one AI edits the live Rustudio place at a time.

## Game knowledge navigation

- Start with [[02 Game/Game Knowledge Map|Game Knowledge Map]] for the categorized game-design structure.
- The Game Knowledge folders describe the intended game. [[03 Development/Phase Tracker|Phase Tracker]], phase folders, source snapshots and evidence describe production state.
- Do not move test plans, approvals, source archives, test harnesses or evidence into Game Knowledge.
- Phase 0 already has its own nested batch/evidence/source/rollback structure. Preserve it.

## Current implementation status (2026-12-17)

- Production place: ChopATree, PlaceId `99568640958553`, UniverseId `10781856284`. Do not open or publish it without a specific approved task.
- Isolated Phase 0 test place: PlaceId `122381743902063`, UniverseId `10787052135`.
- Owner operates through Rustudio on Android.
- Historical Phase 0 Studio regression: **161 passed, 0 failed, 11 LIVE-ONLY skipped**.
- Batch A: **PASS WITH EVIDENCE LIMITATIONS**. T3b procedure PARTIAL; network type/numeric RTT UNVERIFIED; final A1/A5 live smoke was owner-reported without screenshot, with Studio corroboration.
- Tier B: **LIVE PASS for the synthetic cross-server ProfileStore handoff only**. This does not prove actual player-profile persistence.
- Batch B R2: **B1/B2/B3 PASS; B5 UNVERIFIED; B4 and B10 NOT TESTED; exact-key cleanup is not confirmed.** R2 is consumed and must not be reused.
- Batch B R3 candidate: Luau compile checks and Studio fake-store harness **H0–H15: 16/16 PASS**. This is MOCK/STUDIO evidence only, not live DataStore evidence.
- The R3 source candidate was not left installed in Studio. The R2 Config/Data/probe state was restored and saved as isolated test-place version 48; no Publish was performed.
- No R3 live DataStore request, owner join/rejoin, key cleanup, or publication occurred. R3 requires a renewed, exact owner-approved live scope. The R2 approval does not transfer.

## Batch B approval and safety boundary

The 2026-12-16 approval covered the single-use R2 run only: B1–B5 + B10 in the isolated test place, using the R2 store/key namespace. The observed R2 result was B1/B2/B3 PASS, B5 UNVERIFIED, and B4/B10 NOT TESTED; exact-key cleanup is not confirmed. Do not reuse R2.

R3 uses a different namespace and run marker. **No R3 live-test approval is currently recorded.** Before any R3 publication or live DataStore operation, prepare and obtain renewed approval for the exact R3 scope, safeguards, rollback and stop conditions. B6 remains excluded; no real keepalive/observer UserId is configured; `ObserverUserId` remains nil.

See [[03 Development/01 Phase 0 - Foundation/03 Batch B - Player Data and Sessions/02 R2 - Historical Live Run/Phase0-Batch-B-Live-Approval-Scope-2026-12-16]] and [[Dev Log]] for the source-backed R2/R3 record.

## Mandatory read order

1. [[Working Agreement]]
2. [[Operating Rules]] and [[Engineering Standards]]
3. [[Nugget Concept Master Guide]]
4. [[Decisions]] and [[Conflicts and Superseded]]
5. [[03 Development/01 Phase 0 - Foundation/00 Phase 0 Overview|Phase 0 Overview]], [[Phase Tracker]] and [[Dev Log]]
6. Relevant system notes and [[Script Registry]]
7. [[Technical Debt Register]]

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
3. Do not reuse R2. Do not perform R3 live actions, publish a candidate, or touch a DataStore until a separate exact R3 approval is recorded and all live safeguards are independently checked.
4. Keep B6/B7/B9 and all excluded activity outside the earlier R2 approval. Production places/data remain out of scope.
5. Preserve the original backup and do not treat compilation or MOCK/STUDIO tests as LIVE acceptance evidence.

## Latest Batch B verification (2026-12-17)

- R2: B1/B2/B3 PASS; B5 UNVERIFIED; B4/B10 NOT TESTED; cleanup unknown. R2 is single-use/consumed.
- R3: source candidate compile PASS; Studio fake-store harness H0–H15 **16/16 PASS**; MOCK/STUDIO only.
- Studio final state: R2 Config/Data/probe restored and saved at version 48; no Publish.
- No R3 live DataStore operation, owner join/rejoin, key cleanup, or publication occurred.