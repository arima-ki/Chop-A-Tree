---
title: AI Start Here
tags: [process, ai, handoff]
created: 2026-12-13
updated: 2026-12-16
---

# AI Start Here — Chop A Tree

Mandatory entry point for every AI account. This is navigation, not a replacement for source documents.

## Current state (evidence and owner decisions updated 2026-12-16)
- Design authority: [[Nugget Concept Master Guide]] v1.0. It decides the former owner questions (D18 to D31; see the approval-basis table in [[Decisions]]). Test status and implementation state still come from the Phase Tracker and evidence notes, not from the guide.
- One production: Roblox place ChopAtree, place ID `99568640958553`, universe ID `10781856284`.
- Owner operates through Rustudio on Android.
- Phase 0 modules and five repairs are in shared Studio source. Latest connected Studio run: **161 passed, 0 failed, 11 LIVE-ONLY skipped**. MOCK and STUDIO passes do not prove live-only behavior.
- Phase 0 is **implemented and Studio-verified; live acceptance remains outstanding**. Tier B synthetic cross-server ProfileStore handoff passed LIVE on 2026-12-15 (18 A writes, A release, distinct-server B acquisition, 3 B writes, B release, readback release; 2 JobIds; no active session). Remaining Batch B restart/rejoin, failure/throttling, shutdown and player-profile integration checks are still open. The original "all acceptance tests pass" exit condition remains unmet. Preserve the historical 161 passed / 0 failed / 11 LIVE-ONLY skipped result; skipped checks are not passes. See [[03 Development/Phase0-Tier-B-Live-Evidence-2026-12-15]].
- Owner decision D17 (2026-12-15) makes Phase 0 live-acceptance work the immediate priority. The exact Batch B scope B1–B5 + B10 was explicitly approved by the owner on 2026-12-16; B6, B7, B9 live request flooding, production data, purchases/receipts, Robux, analytics delivery, and gameplay remain excluded. Other live-test batches still require their own explicit approval. Read [[Decisions#Approved development-process decision|D17]], [[03 Development/Phase Tracker]], and [[03 Development/Phase0-Batch-B-Live-Approval-Scope-2026-12-16]].
- Isolated test place `122381743902063` / universe `10787052135`: guarded Batch B Main and probe are staged and saved as version 45, not published. Studio compilation and the Studio Run guard test passed. No live Batch B DataStore request or profile-key operation has occurred. The latest published version remains UNVERIFIED and must be checked before the approved temporary publication.
- The five repaired Luau source files are archived and fingerprint-verified in [[03 Development/Phase 0 Repaired Source/README|Phase 0 Repaired Source Archive]]. The separate pre-repair backup remains rollback-only; never mistake it for repaired code.
- The original pre-repair backup and manifest are rollback-only. Never overwrite or delete them.

## Read order
1. [[Working Agreement]] — roles, authority, environment, evidence and change control.
2. [[Operating Rules]] and [[Engineering Standards]] — engineering constraints.
3. [[Nugget Concept Master Guide]] — v1.0 design authority since 2026-12-15 (replaces the v0.3 PDF). [[Game Bible]] and the other game tabs describe v0.3 and are history where they differ.
4. [[Decisions]] and [[Conflicts and Superseded]] — approved decisions and rejected/superseded ideas.
5. [[Phase Tracker]], [[Dev Log]], and [[Phase0-Closeout-Dec13|Phase 0 Closeout]] — current progress and evidence.
6. Relevant system notes and [[Script Registry]] before code changes.
7. [[Technical Debt Register]] before touching known findings.

## Non-negotiable rules
- Owner has final authority.
- Inspect current source/runtime before implementation; documentation alone does not prove live state.
- One active writer per task; one active AI editor in shared Studio.
- Stop writes immediately if Team Create disconnects.
- Keep gameplay, economy, inventory, receipts and persistence server-authoritative.
- No production DataStore, real purchase, publish, destructive change, or merge without explicit owner approval.
- `main` is the Obsidian sync branch. AI documentation changes go to separate branches; never merge without owner approval.
- Never fabricate code, hashes, test results, file paths, or authorship.
- Distinguish MOCK, STUDIO and LIVE evidence. Report PASS / FAIL / PARTIAL / SKIP / UNVERIFIED.
- Preserve historical findings; add dated corrections instead of silently erasing history.

## Immediate priorities
1. Preserve the verified repaired-source archive and the saved version-45 isolated Batch B preflight backup; keep the original pre-repair archive unchanged.
2. Verify the latest published version of the isolated Batch B test place in Version History; reconcile it against saved version 45 before publishing.
3. Execute only the already-approved B1–B5 + B10 live sequence after baseline verification, then restore and publish the exact version-33 rollback sources.
4. Keep B6/B7/B9, production data, purchases/receipts, Robux, analytics delivery, and gameplay outside this batch.
