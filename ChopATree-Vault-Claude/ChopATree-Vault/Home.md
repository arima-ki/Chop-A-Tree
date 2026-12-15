---
title: Chop A Tree Vault — Home
tags:
  - home
  - moc
created: 2026-12-12
updated: 2026-12-13
---

# Chop A Tree — Vault Home

> [!important] Owner's standing rule
> Record project decisions, specifications, handoffs, session logs, assets, and verified progress in this vault. Add a dated session note at the end of every working session.

> [!success] Current evidence-backed status
> **Phase 0 — Foundation: implemented and Studio-verified; live acceptance outstanding.** The connected Studio run recorded 159 passed, 0 failed, and 11 LIVE-ONLY checks skipped. This is not a full Phase 0 acceptance. See [[Phase Tracker]] and [[Phase0-Closeout-Dec13|Phase 0 Closeout — 2026-12-13]].

## Current production state
- Design authority: [[Nugget Concept Master Guide]] v1.0 (2026-12-15) replaces `nugget_concept.pdf` v0.3, which stays as a historical snapshot. Vault tabs such as [[Game Bible]] describe v0.3 until updated; where they differ, the Master Guide wins.
- Current priority: **Phase 0 live-acceptance testing preparation and execution** under D17. Phase 0 remains Studio-verified with live acceptance outstanding; the historical 11 skipped checks remain unpassed.
- Five Phase 0 source files have been exported from live Studio, fingerprint-verified against Studio, and archived in [[03 Development/Phase 0 Repaired Source/README|Phase 0 Repaired Source Archive]].
- The original pre-repair backup is archived in [[03 Development/Backup (Phase 0)/MANIFEST (Phase0)|Backup Manifest]]. It is rollback-only and must never overwrite repaired scripts.
- Owner decision D17 (2026-12-15) reinstates Phase 0 live-test preparation and acceptance as the immediate priority. The 11 LIVE-ONLY checks remain unpassed until actually tested. Each batch still requires its own explicit approval before execution; use only isolated test infrastructure and non-production store/key namespaces.
- Current GitHub vault baseline: `main` at `e19dccad074b5f443a4187c4e1a72b1ece6a93f1` when this update was prepared. This branch is isolated from `main`.

## Start here (AI agents and collaborators)
1. Read [[AI Start Here]].
2. Read [[Working Agreement]] and [[Operating Rules]].
3. For design work, read [[Nugget Concept Master Guide]] first, then [[Decisions]] and [[Conflicts and Superseded]]; treat [[Game Bible]] as v0.3 history.
4. For implementation status, read [[Phase Tracker]], [[Dev Log]], and [[Phase0-Closeout-Dec13|Phase 0 Closeout]].
5. Inspect the live Studio place whenever the task depends on current implementation. Vault notes are not proof of live state.

## Map

**Project and design**
- [[Nugget Concept Master Guide]] — v1.0 design authority: concept, systems, economy, monetization, phases, Phase 0 finishing process
- [[Game Bible]] — v0.3 pitch, pillars, world, scope (history)
- [[Systems]] — S1–S20 contracts
- [[Data and Remotes]] — saves, remotes, receipts, exploits, analytics
- [[Economy]] — formulas and prices
- [[Content Registry]] — species and asset records
- [[UX and Feel]] · [[Live Ops and Commercial]]
- [[Decisions]] — approved, open, rejected
- [[Conflicts and Superseded]] — **read before building**
- [[Risk Register]]

**Development**
- [[Phase Tracker]] · [[Dev Log]] · [[Environment and Tooling]]
- [[Script Registry]] — known Studio paths and evidence status
- [[Technical Debt Register]] — open engineering findings
- [[Phase0-Closeout-Dec13|Phase 0 Closeout — 2026-12-13]]
- [[03 Development/Phase 0 Repaired Source/README|Repaired Phase 0 source archive]]
- [[03 Development/Backup (Phase 0)/MANIFEST (Phase0)|Pre-repair backup manifest]]

**Process**
- [[Working Agreement]] · [[AI Team and Handoffs]]
- [[Operating Rules]] · [[Engineering Standards]] · [[Asset Pipeline]]
- [[AI Start Here]] — short mandatory agent entry point

**Sources and records**
- [[Source Index]]
- Session notes: `06 Session Log/`
- Templates: `07 Templates/`

## Change-control rule
This vault's `main` branch is the Obsidian sync branch. AI-authored changes must be made on a separate branch, reviewed, and merged only with the owner's explicit approval. Never alter or delete the original Phase 0 backup as part of documentation cleanup.
