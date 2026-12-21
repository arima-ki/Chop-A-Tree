---
title: Chop A Tree Vault — Home
tags:
  - home
  - moc
created: 2026-12-12
updated: 2026-12-21
---

# Chop A Tree — Vault Home

> [!important] Owner's standing rule
> Record project decisions, specifications, handoffs, session logs, assets, and verified progress in this vault. Add a dated session note at the end of every working session.

> [!success] Current evidence-backed status
> **Phase 0 — Accepted for progression; not fully accepted.** Batch A is PASS WITH EVIDENCE LIMITATIONS: Loader failure and real RemoteEvent validation passed; rate-limit procedure remains PARTIAL. Tier B's synthetic cross-server handoff passed its narrow test. R2 remains B1/B2/B3 PASS, B5 UNVERIFIED, B4/B10 NOT TESTED, with cleanup unknown. R3 B1–B5 and B10 passed in isolated PlaceVersion 55; its exact key was cleaned and absence verified. R4 (published PlaceVersion 58) is **PARTIAL**: B1/B4 PASS; B6/B7/B10 UNVERIFIED; B10 cleanup state UNKNOWN. R4 is consumed; next attempt needs a fresh namespace/marker and fresh approval. See [[03 Development/01 Phase 0 - Foundation/00 Phase 0 Overview|Phase 0 Overview]], [[Phase Tracker]] and [[Dev Log]].


> [!warning] 2026-12-19 — R4 live attempt paused PARTIAL
> Published isolated PlaceVersion 58. B1/B4 PASS; B6/B7/B10 UNVERIFIED; B10 cleanup state UNKNOWN. Do not replay the single-use R4 marker/key. Continue with a fresh namespace/marker and fresh owner approval. Full evidence: [[06 Session Log/Batch B R4 Partial Live Attempt and Pause 2026-12-19|R4 partial live attempt and pause]].

## Current production state

> [!important] Design reconciliation — awaiting owner review
> Master Guide v1.4 and owner decisions D39–D55 have been reconciled on a separate branch. [Draft PR #65](https://github.com/arima-ki/Chop-A-Tree/pull/65) is open for review. It has not been merged into `main`; no Roblox code or published place was changed.


- **Design authority:** [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]] is the current design reference. The v0.3 PDF and superseded guide versions are historical; where they differ, the Master Guide wins.
- **Current engineering assignment:** Codex is the primary end-to-end engineering executor (architecture, code writing, GitHub edits, Rustudio operation when connected, tests, verification and documentation). ChatGPT is the independent reviewer/QA lead; Claude may provide a second opinion when assigned. Actual GitHub/Rustudio access must be verified separately. One active writer per task and one active Studio editor.
- **Phase 0:** accepted for progression, not fully accepted. Five acceptance criteria are not all supported by live evidence.
- **Batch A:** PASS WITH EVIDENCE LIMITATIONS. See the Phase Tracker and Batch A evidence note.
- **Batch B R2:** B1/B2/B3 PASS; B5 UNVERIFIED; B4/B10 NOT TESTED; exact-key cleanup not confirmed. R2 is consumed and untouched.
- **Batch B R3:** The H0–H15 fake-store suite remains 16/16 PASS in MOCK/STUDIO. Separately, R3 B1–B5 and B10 passed in the isolated published test place at PlaceVersion 55. The v54 source snapshots confirm the configured keepalive UserId `1673651023`; B1/B4/B10 were screenshot-inspected and B2/B3/B5 were owner-reported. B10 verified exact R3 key absence.
- **R3 live-test boundary:** The R3 marker is consumed and the exact R3 owner key was removed. Do not reuse the marker or manually recreate/delete the key. R2's key was not touched and its cleanup remains unknown.
- **Source archives:** repaired Phase 0 source fingerprints were verified; the original pre-repair backup remains rollback-only and must never overwrite repaired scripts.
- **Vault organization:** Phase 0 already has a structured evidence hierarchy. Game Knowledge is being separated into domain folders on a dedicated review branch; `main` remains unchanged pending owner review.

## Start here

1. [[AI Start Here]]
2. [[Working Agreement]], [[Owner Engineering Preferences]], [[Operating Rules]] and [[Engineering Standards]]
3. [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]] — design authority
4. [[Decisions]] and [[Conflicts and Superseded]]
5. [[03 Development/01 Phase 0 - Foundation/00 Phase 0 Overview|Phase 0 Overview]], [[Phase Tracker]] and [[Dev Log]] — Phase 0 relationships, implementation status and evidence
6. Relevant system notes and [[Script Registry]] before code changes
7. [[Technical Debt Register]] before touching known findings

## Map

**Game Knowledge**
- [[08 Game Knowledge Map|08 Game Knowledge Map]] — central map of game domains and their relationships.
- [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]] — current design authority.
- [[02 Game/06 Decisions and Governance/Decisions|Decisions]] · [[02 Game/06 Decisions and Governance/Conflicts and Superseded|Conflicts and Superseded]] · [[02 Game/06 Decisions and Governance/Risk Register|Risk Register]]

**Design**
- See [[08 Game Knowledge Map|08 Game Knowledge Map]] for categorized design navigation and cross-system relationships.

**Development**
- [[Phase Tracker]] · [[Dev Log]] · [[Environment and Tooling]]
- [[03 Development/01 Phase 0 - Foundation/03 Batch B - Player Data and Sessions/05 R3 Live Evidence and Closeout/Batch B R3 Live Evidence and Closeout 2026-12-18|Batch B R3 live evidence and closeout]]
- [[Script Registry]] · [[Technical Debt Register]]
- [[03 Development/01 Phase 0 - Foundation/10 Historical Closeout/Phase0-Closeout-Dec13|Phase 0 Closeout]]
- [[03 Development/01 Phase 0 - Foundation/06 Source Snapshots/Verified Repaired Source/Repaired Source Archive Overview|Repaired Phase 0 source archive]]
- [[03 Development/01 Phase 0 - Foundation/09 Rollback and Recovery/Pre-repair Backup/MANIFEST (Phase0)|Pre-repair backup manifest]]

**Process**
- [[Working Agreement]] · [[AI Team and Handoffs]]
- [[Operating Rules]] · [[Engineering Standards]] · [[Asset Pipeline]]
- [[AI Start Here]]

**Sources and records**
- [[Source Index]]
- Session notes: `06 Session Log/`
- Templates: `Templates/`

## Change control

AI-authored documentation changes remain on a separate branch for review. Do not merge into `main` without the owner's explicit review. Never alter or delete the original Phase 0 backup. Never describe documentation or compilation as runtime acceptance evidence.