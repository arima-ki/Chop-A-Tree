---
title: Dev Log
tags:
  - development
  - log
created: 2026-12-12
---

# Dev Log

## 2026-12-16 — Master Guide consistency and Batch B status reconciliation (ChatGPT)

- Took over the pending Master Guide synchronization while Claude accounts were unavailable. Created isolated branch `chatgpt/master-guide-batch-b-sync-2026-12-16` from Master Guide branch commit `266bc3ca086c8b5bd5e4329c02cd5cc021873988`; no merge to `main`.
- Re-read the full 680-line Master Guide v1.0 and linked vault notes. Found that the linked Phase Tracker, Dev Log, Home and AI Start Here still described the earlier D18/D17 state and did not include the newly approved Batch B B1–B5 + B10 scope.
- Reconciled Phase 0 status against the latest main-branch tracker and Batch B approval document. Preserved the distinction between Batch A's evidence-limited PASS, Studio MOCK results, owner-reported version-45 publication, and unverified live Batch B behavior.
- Updated the Master Guide's Phase 0 finishing section and synchronized the tracker/start pages and decision records. Older v0.3 tabs are explicitly marked historical/superseded rather than silently rewritten.
- Static inspection of the archived Batch B source found no basis to claim live readiness or live execution. Main/Probe/Data/Config source remains archived; no Rustudio edits were made because Rustudio reported its browser tab disconnected/backgrounded.
- No live DataStore request, profile operation, key deletion, publication, production edit, purchase, receipt, Robux spend, or gameplay implementation occurred in this session.

Newest first. Add one entry per session. Use the Session Log template.

## 2026-12-15 — Master Guide v1.0 and Phase 0 finishing process (Claude #2)
- Owner paused live playtesting and granted full authority to close every undecided design question. Wrote [[Nugget Concept Master Guide]] v1.0 (replaces the v0.3 PDF as design authority; PDF kept as a snapshot). It contains no pending-decision tags. Decisions D18 to D31 are recorded in [[Decisions]]: Luck Developer Product with required odds disclosure (D19), totem luck removed (D20), eggs deferred earn-only (D21), speed rules (D22), coin pack rule (D23), mutation multipliers (D24), Colossal de-emphasised (D25), Bloodmoon, plot size, coin cap, season length, launch-value rule, Phase 0 closure rule.
- Roblox paid-random-items policy was read (create.roblox.com paid random items page): luck boosts count as probability modifiers needing numeric disclosure, live odds and gating by `ArePaidRandomItemsRestricted`. Re-check before Phase 3 (risk R15).
- Phase 0 evidence recorded honestly: Studio Play of the real Net module passed T2 (valid=1, rate=0, strikes=4 via script), T3a (rate=15, strikes=0) and T3b (rate=3, strikes=7). These are STUDIO results, not live. Tier A build TA2-20261214-2 is saved as test-place version 18 and a publish to version 19 was logged at 16:42 (attribution unknown); the live build was not confirmed on a live server. The T2 button on the owner's phone showed no output; not reproduced in Studio, cause unknown. Tier B R1 (60 writes) and R2 (24 writes) each held the key on a single server; the cross-server lock stays UNVERIFIED. Tier B actions are disabled.
- Not done: no code or Roblox place change in this session beyond the test place (no production edits, no DataStore access, no purchases). A Studio Play session started by Claude in the test place could not be stopped remotely because Rustudio disconnected; stop it in the app.

## 2026-12-13 — Phase 0 save-confirmation hardening (ChatGPT)
- Re-inspected the live connected place and the verified Phase 0 source archive. The N1 defect was still present: an exception from `profile:Save()` escaped before `OnAfterSave` / `OnSessionEnd` listeners and the temporary BindableEvent were cleaned up.
- Updated `ServerScriptService.Server.Data` to catch a thrown `Profile:Save()`, warn, call `finish(false)`, and continue through the existing cleanup path.
- Added a MOCK regression test in `ServerScriptService.Server.Tests.DataTests` for a throwing `Profile:Save()`, followed by a recovery save check. Reset fake save mode to avoid a delayed stale-snapshot test callback contaminating the timeout test.
- Full Studio Play run: **161 passed, 0 failed, 11 LIVE-ONLY skipped**. Data module: 38 passed, 0 failed, 4 skipped. The previous 160/1/11 run was an intermediate test-harness setup failure; corrected test setup then passed.
- Test runner restored to `Enabled = false`. Server-only Run with runner disabled booted Net, Data, Analytics, and ReceiptService successfully. Team Create remained connected with no sync failures or unsynced edits.
- Saved the Roblox place. No publish, real DataStore access, purchase, or live server acceptance test was performed. The DataStore remained in Rustudio's in-memory Studio mode.
- Updated source archive fingerprints for Data and DataTests on branch `phase0-hardening-chatgpt-2026-12-13`; original pre-repair backup untouched. `main` was not modified.

## 2026-12-13 — Phase 0 closeout (Claude #2)
- Owner assigned Claude #2 as integration and Phase 0 closeout lead across three Claude accounts. Full evidence: [[Phase0-Closeout-Dec13|Phase 0 Closeout 2026-12-13]].
- The five Phase 0 repairs (Net duplicate names both ways, `Data.saveConfirmed` predicate guard, Analytics progression enum and level name, Analytics economy argument order, Analytics fake-service test harness) are present in the shared place and were verified in source.
- Fresh Studio run with Team Create connected: **159 passed, 0 failed, 11 skipped** (Core 23/0/1, Net 54/0/2, Data 36/0/4, Analytics 28/0/2, Receipt 18/0/2). Earlier history: 141/6/11, then a 159/0/11 run taken while Team Create was disconnected.
- `Phase0Tests` was set back to Enabled = false after the run; a server-only Run then booted cleanly.
- Pre-repair backup is in this repo at `ChopATree Backup (Phase 0)/Backup-2026-12-13/` (commit `a4399ef`); its files match `MANIFEST.md`. The repaired code is not in GitHub yet.
- Phase 0 verdict: Studio-verified, live acceptance outstanding. Open findings (F2 strikes on rate limits, F3 production store name, F5 to F8, N1 to N3) are in the closeout note. No gameplay was built; the map and `OriginStack_Parked` questions are unchanged.

## 2026-12-13 — Vault optimization branch prepared
- Created isolated branch `vault-optimization/2026-12-13` from the then-current `main` head `e19dccad074b5f443a4187c4e1a72b1ece6a93f1`.
- This branch consolidates the Phase 0 tracker and Dev Log updates, repairs navigation and agent handoffs, and adds an AI entry point, script registry, and technical-debt register.
- `main` was not modified. No branch was merged. The original pre-repair backup was not edited.
- The repaired Luau source was not available as verified GitHub content during this documentation pass; no repaired-code files or hashes were fabricated. See [[Phase0-Closeout-Dec13|Phase 0 Closeout]] and [[AI Start Here]]. This was accurate at the time; the archive was completed in the follow-up session below.
- Follow-up branch audit corrected the Phase Tracker closeout link, clarified the shared Working Agreement and GitHub verification procedure, and aligned this log with the Technical Debt Register. See [[Vault Optimization 2026-12-13]].

## 2026-12-12 — Vault created; GitHub access check
- Owner asked for repo access to `arima-ki/ChopATree`. Claude had no GitHub connector or `add_repo` tool; unauthenticated requests failed. See [[Phase0 Session]].
- Owner confirmed `CLAUDE_SYNC_TEST.md` was inserted through GitHub (likely Project knowledge sync). Contents: "Created in Obsidian Android to test two-way synchronization."
- This vault was generated from everything Claude knew.

## Earlier (dates not recorded)
- Owner wanted development to start in Roblox Studio through Rustudio in the `ChopATree` place.
- Owner asked to scale the map to avatar (human) scale and remove the stacked-model bug in front of the entrance.
- Owner then said: "before anything else, implement phase 0" — workplace skeletons from the PDF (Loader, Config, Net, Data/ProfileStore, Analytics, receipt skeleton, anti-exploit basics), production-ready, with Studio kept in the foreground.
- **Outcome of these requests: not recorded. UNVERIFIED.**
- Design history: concept doc → GDD v0.2 → v0.3 commercial redesign (see [[Game Bible]], [[Conflicts and Superseded]]).

## Open technical debt
Tracked in [[Technical Debt Register]]. Keep finding status, severity and next steps in that register rather than duplicating the list here.


## 2026-12-13 — Repaired Phase 0 source archived and verified

- Exported `Net`, `Data`, `Analytics`, `AnalyticsTests`, and `DataTests` directly from the live Rustudio Edit DataModel. No live source was edited, tests were not run, and the place was not published.
- Uploaded all five files plus README and manifest to `03 Development/Phase 0 Repaired Source/` on the isolated source-archive branch, then copied them into the combined vault review branch.
- Fetched each GitHub file back and verified its UTF-8 byte count, newline count, and rolling check hash against values computed from the live Studio source. All five matched.
- `DataTests` is unchanged and matches the pre-repair backup fingerprint. The other four are the repaired versions. The original pre-repair archive remains separate and untouched.
- Team Create was connected at final verification with no sync failures or unsynced edits. No merge to `main` was performed.
- Combined review branch: `vault-optimization-with-phase0-source/2026-12-13`. The source-only archive branch remains available separately.
