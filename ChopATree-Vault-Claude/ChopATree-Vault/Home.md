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
> **Phase 0 — Accepted for progression; not Fully accepted.** Batch A is PASS WITH EVIDENCE LIMITATIONS. Tier B's synthetic cross-server handoff passed its narrow test. Batch B R2 achieved B1/B2/B3 PASS, while B5 remains UNVERIFIED and B4/B10 were not tested; cleanup is unconfirmed. R3's H0–H15 fake-store harness passed 16/16 in MOCK/STUDIO only; no R3 live test occurred. See [[03 Development/01 Phase 0 - Foundation/00 Phase 0 Overview|Phase 0 Overview]], [[Phase Tracker]] and [[Dev Log]].

## Current production state

- **Design authority:** [[Nugget Concept Master Guide]] v1.1 replaces the v0.3 PDF as the design reference. The PDF remains a historical snapshot. Older v0.3 tabs are explicitly historical; where they differ, the Master Guide wins.
- **Current development operator:** ChatGPT is handling hands-on implementation, Rustudio operation, GitHub integration, testing and evidence verification. Claude accounts are used for separate documentation, architecture and independent review tasks. Only one writer per task and one active Studio editor.
- **Phase 0:** accepted for progression, not fully accepted. Five acceptance criteria are not all supported by live evidence.
- **Batch A:** PASS WITH EVIDENCE LIMITATIONS. See the Phase Tracker and Batch A evidence note.
- **Batch B R2:** B1/B2/B3 PASS; B5 UNVERIFIED; B4/B10 NOT TESTED; exact-key cleanup not confirmed. R2 is consumed.
- **Batch B R3:** H0–H15 fake-store suite 16/16 PASS in MOCK/STUDIO. The R3 candidate was not left installed in Studio and has not been live-tested; renewed exact approval is required before any R3 live action.
- **Studio state (2026-12-17):** R2 Config/Data/probe restored and saved as isolated test-place version 48; no Publish was performed. Published/live version remains a separate verification question.
- **Source archives:** repaired Phase 0 source fingerprints were verified; the original pre-repair backup remains rollback-only and must never overwrite repaired scripts.
- **Vault organization:** Phase 0 reorganization is staged on a dedicated review branch. `main` remains unchanged pending review and merge.

## Start here

1. [[AI Start Here]]
2. [[Working Agreement]], [[Operating Rules]] and [[Engineering Standards]]
3. [[Nugget Concept Master Guide]] — design authority
4. [[Decisions]] and [[Conflicts and Superseded]]
5. [[03 Development/01 Phase 0 - Foundation/00 Phase 0 Overview|Phase 0 Overview]], [[Phase Tracker]] and [[Dev Log]] — Phase 0 relationships, implementation status and evidence
6. Relevant system notes and [[Script Registry]] before code changes
7. [[Technical Debt Register]] before touching known findings

## Map

**Design**
- [[Nugget Concept Master Guide]] — v1.1 design authority
- [[Game Bible]], [[Systems]], [[Economy]], [[Data and Remotes]], [[Content Registry]], [[UX and Feel]], [[Live Ops and Commercial]] — supporting notes; consult the Master Guide where differences exist
- [[Tree Index, Pet Index and HUD Specification]] — owner-approved Index and equipped-pet presentation
- [[Decisions]] — approved decisions and scoped approvals
- [[Conflicts and Superseded]] — historical conflicts and supersession map
- [[Risk Register]]

**Development**
- [[Phase Tracker]] · [[Dev Log]] · [[Environment and Tooling]]
- [[Script Registry]] · [[Technical Debt Register]]
- [[03 Development/01 Phase 0 - Foundation/10 Historical Closeout/Phase0-Closeout-Dec13|Phase 0 Closeout]]
- [[03 Development/01 Phase 0 - Foundation/06 Source Snapshots/Verified Repaired Source/README|Repaired Phase 0 source archive]]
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