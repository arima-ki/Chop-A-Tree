---
title: Chop A Tree Vault — Home
tags:
  - home
  - moc
created: 2026-12-12
updated: 2026-12-17
---

# Chop A Tree — Vault Home

> [!important] Owner's standing rule
> Record project decisions, specifications, handoffs, session logs, assets, and verified progress in this vault. Add a dated session note at the end of every working session.

> [!success] Current evidence-backed status
> **Phase 0 — Accepted for progression; not fully accepted.** Original acceptance criteria remain incomplete. Batch A is PASS WITH EVIDENCE LIMITATIONS; Tier B passed only its synthetic handoff; Batch B R2 has B1/B2/B3 PASS, B5 UNVERIFIED, B4/B10 NOT TESTED and cleanup unconfirmed; R3 H0–H15 passed 16/16 in MOCK/STUDIO only; Batch C analytics mock passed 13/13; Batch D receipt-ledger mock passed 15/15. Creator Hub delivery, complete player persistence, and real receipt/retry behavior remain unverified. See [[03 Development/Phase Tracker]], [[03 Development/Dev Log]] and the [[03 Development/01 Phase 0 - Foundation/00 Phase 0 Overview|Phase 0 Overview]].

## Current production state

- **Design authority:** [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.1]] v1.1 replaces the v0.3 PDF as the design reference. The PDF remains a historical snapshot. Older v0.3 tabs are explicitly historical; where they differ, the Master Guide wins.
- **Current development operator:** ChatGPT is handling hands-on implementation, Rustudio operation, GitHub integration, testing and evidence verification. Claude accounts are used for separate documentation, architecture and independent review tasks. Only one writer per task and one active Studio editor.
- **Phase 0:** accepted for progression, not fully accepted. Five acceptance criteria are not all supported by live evidence.
- **Batch A:** PASS WITH EVIDENCE LIMITATIONS. See the Phase Tracker and Batch A evidence note.
- **Batch B R2:** B1/B2/B3 PASS; B5 UNVERIFIED; B4/B10 NOT TESTED; exact-key cleanup not confirmed. R2 is consumed.
- **Batch B R3:** H0–H15 fake-store suite 16/16 PASS in MOCK/STUDIO. The R3 candidate was not left installed in Studio and has not been live-tested; renewed exact approval is required before any R3 live action.
- **Studio state (2026-12-17):** `ChopATree_Phase0_Test` is open in Edit mode at PlaceVersion 50 with no unsaved changes. A separate local halt snapshot was saved as `ChopATree_Phase0_Test_v50_HaltSnapshot.rbxl`. No Publish was performed in this session. This supersedes the older version-48 editor snapshot as the latest observed state; it does not prove what is currently published/live.
- **Source archives:** repaired Phase 0 source fingerprints were verified; the original pre-repair backup remains rollback-only and must never overwrite repaired scripts.
- **Production status:** Production work is paused at the owner's request. No Phase 1 gameplay implementation is authorized by this pause; Phase 1 remains NOT STARTED. Preparation is documentation/planning only until production resumes.
- **Vault organization:** Phase 0 has a structured evidence hierarchy. Documentation changes for this halt and partial closeout are isolated on `docs/phase0-partial-closeout-phase1-prep-2026-12-17`; `main` remains unchanged pending owner review.

## Start here

1. [[AI Start Here]]
2. [[Working Agreement]], [[Owner Engineering Preferences]], [[Operating Rules]] and [[Engineering Standards]]
3. [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.1]] — design authority
4. [[Decisions]] and [[Conflicts and Superseded]]
5. [[03 Development/01 Phase 0 - Foundation/00 Phase 0 Overview|Phase 0 Overview]], [[Phase Tracker]] and [[Dev Log]] — Phase 0 relationships, implementation status and evidence
6. Relevant system notes and [[Script Registry]] before code changes
7. [[Technical Debt Register]] before touching known findings

## Map

**Game Knowledge**
- [[08 Game Knowledge Map|08 Game Knowledge Map]] — central map of game domains and their relationships.
- [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.1]] — current design authority.
- [[02 Game/06 Decisions and Governance/Decisions|Decisions]] · [[02 Game/06 Decisions and Governance/Conflicts and Superseded|Conflicts and Superseded]] · [[02 Game/06 Decisions and Governance/Risk Register|Risk Register]]

**Design**
- See [[08 Game Knowledge Map|08 Game Knowledge Map]] for categorized design navigation and cross-system relationships.

**Development**
- [[Phase Tracker]] · [[Dev Log]] · [[Environment and Tooling]]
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