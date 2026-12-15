---
title: AI Start Here
tags: [process, ai, handoff]
created: 2026-12-13
updated: 2026-12-14
---

# AI Start Here — Chop A Tree

Mandatory entry point for every AI account. This is navigation, not a replacement for source documents.

> [!important] Design authority since 2026-12-15
> Read [[Nugget Concept Master Guide]] v1.0 first. It replaces the v0.3 PDF as the design reference, decides every former owner question (D18 to D31), and holds the Phase 0 finishing process. Live playtesting is paused by the owner (D18).

## Current state (evidence dated 2026-12-13; owner decision recorded 2026-12-14)
- One production: Roblox place ChopAtree, place ID `99568640958553`, universe ID `10781856284`.
- Owner operates through Rustudio on Android.
- Phase 0 modules and five repairs are in shared Studio source. Latest connected Studio run: **161 passed, 0 failed, 11 LIVE-ONLY skipped**. MOCK and STUDIO passes do not prove live-only behavior.
- Phase 0 is **implemented and Studio-verified; live acceptance remains outstanding**. Its original "all acceptance tests pass" exit condition remains unmet. Preserve the historical 161 passed / 0 failed / 11 LIVE-ONLY skipped result; skipped checks are not passes.
- Owner decision D17 (2026-12-15) supersedes D16's scheduling deferral and makes Phase 0 live-test preparation and acceptance the immediate priority. Begin with source inspection, bounded test plans, safeguards, and test-place readiness.
- D17 does **not** itself authorize publishing, live DataStore access, multi-server execution, purchases, or Robux spending. Obtain explicit owner approval for each defined live-test batch before executing it. Read [[Decisions#Approved development-process decision|D17]] and [[03 Development/Phase Tracker]].
- The five repaired Luau source files are archived and fingerprint-verified in [[03 Development/Phase 0 Repaired Source/README|Phase 0 Repaired Source Archive]]. The separate pre-repair backup remains rollback-only; never mistake it for repaired code.
- The original pre-repair backup and manifest are rollback-only. Never overwrite or delete them.

## Read order
1. [[Working Agreement]] — roles, authority, environment, evidence and change control.
2. [[Operating Rules]] and [[Engineering Standards]] — engineering constraints.
3. [[Game Bible]] — design intent.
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
1. Preserve the verified repaired-source archive and keep the original pre-repair archive unchanged.
2. Resume Phase 0 live-acceptance work as the immediate priority: inspect the current test harness and prepare Batch A's exact plan first.
3. Do not execute a live batch until its bounded plan is presented and explicitly approved by the owner; D17 is not blanket execution authorization.
4. Keep all live tests isolated from production data/products; resolve approved technical debt only after current-code inspection and required approval.
