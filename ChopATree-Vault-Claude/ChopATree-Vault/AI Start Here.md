---
title: AI Start Here
tags: [process, ai, handoff]
created: 2026-12-13
---

# AI Start Here — Chop A Tree

Mandatory entry point for every AI account. This is navigation, not a replacement for source documents.

## Current state (evidence dated 2026-12-13)
- One production: Roblox place ChopAtree, place ID `99568640958553`, universe ID `10781856284`.
- Owner operates through Rustudio on Android.
- Phase 0 modules and five repairs are reported in shared Studio source. Claude #2 reported a fresh connected Studio run: **159 passed, 0 failed, 11 LIVE-ONLY skipped**.
- Phase 0 is **Studio-verified; live acceptance outstanding**. The five acceptance criteria are not fully proven. Phase 1 has not started.
- Repaired Luau source is not yet archived in GitHub according to the closeout report. Do not mistake the pre-repair backup for repaired code.
- The original pre-repair backup and manifest are rollback-only. Never overwrite or delete them.
- Live-only tests require an isolated, non-production test setup and explicit owner approval.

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
1. Preserve repaired Phase 0 scripts from actual shared Studio source in a separate verified GitHub archive.
2. Keep original pre-repair archive unchanged.
3. Plan remaining LIVE-ONLY acceptance work; get owner approval before any live test.
4. Resolve approved technical debt only after current-code inspection and required approval.
5. Do not start Phase 1 until Phase 0 exit is explicitly accepted.

Use the Task Packet and Handoff formats in [[AI Team and Handoffs]]. Every handoff must identify paths, branch/commit, environment, tests, sync state, risks, decisions needed and next action.
