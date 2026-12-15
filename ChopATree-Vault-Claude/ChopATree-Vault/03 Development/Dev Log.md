## 2026-12-15 — Phase 0 Batch A preparation (ChatGPT / read-only inspection)

- Read current D17 in Decisions, Phase Tracker, Phase 0 Closeout, Script Registry, and the verified repaired-source manifest.
- Rustudio read-only inspection: Android session on `ChopATree_Phase0_Test`, place `122381743902063`, universe `10787052135`, Edit DataModel version field `28`, 193 instances, `unsaved_changes=true`, no Team Create session. Output included an Auto-Recovery message for 95 instances. No save, discard, source edit, Play, Run, or publish was performed.
- Inspected current live source: `ServerScriptService.Server.Main`, `Loader`, `Net`, `Phase0TierAProbe`, `Phase0TierBProbe`, `Analytics`, `ReplicatedStorage.Shared.Config`, and `StarterPlayer.StarterPlayerScripts.Phase0TierAClient`.
- Main currently starts Net, Analytics, Tier A probe, and Tier B probe. Player Data and ReceiptService are intentionally not started. Do not use Tier B controls during Batch A.
- Tier A client controls already cover T2 (one valid + four invalid payloads), T3a (15 requests at 2-second intervals), and T3b (10-request burst). Expected reports and safety limits are documented in the new Batch A plan.
- Loader failure injection has no dedicated current live probe. The plan proposes temporary test-only require/init failure fixtures, followed by exact restoration and a final normal-boot smoke test.
- T3a can test legitimate cadence under the actual mobile transport but the current probe does not collect numeric round-trip latency. The plan explicitly does not claim an RTT benchmark.
- Created [[Phase0-Batch-A-Boot-Network-Test-Plan-2026-12-15]] and linked it from Phase Tracker on branch `phase0-batch-a-plan-2026-12-15`.
- No code was changed. No live test was executed. No publish occurred. Plan status: DRAFT — OWNER APPROVAL REQUIRED.
- Execution blockers: reconcile Rustudio unsaved changes and confirm the exact published build before publishing or joining live servers. The branch is based on main merge commit `13f91fbfa79ba3e2d5cef89ab40bef468ec7f0fb`; main was not modified.

## 2026-12-15 — Phase 0 Tier B live cross-server session handoff (ChatGPT / owner-operated Roblox client)

- Ran the isolated synthetic ProfileStore session test in `ChopATree_Phase0_Test` (place `122381743902063`, universe `10787052135`, published version `27`).
- Test configuration read from Rustudio before publication: store `P0Accept_20261214`, synthetic key `P0T_LOCK_K4`, run ID `T6-20261215-R2`. These identifiers are source-verified from the pre-publish Studio readback; the in-game inspection panel did not display them.
- Owner-provided live inspection showed 25 records for the run: 18 `A_WRITE`, 1 `A_RELEASE`, 1 `B_ACQUIRED`, 3 `B_WRITE`, 1 `B_RELEASE`, and 1 `READBACK_RELEASE`. A sequence was 1–18; B sequence was 1–3.
- Two distinct server JobIds were observed: `43e45bc3-8109-49dd-8c29-ba58410b2abd` and `bf23d830-8ebf-41d6-8a16-e4602412d24a`. The final read-only inspection reported `activeSession=none` and `No records changed.`
- A separate live panel message confirmed: `A final External save is confirmed by OnAfterSave.`
- Verdict: **PASS for the synthetic cross-server ProfileStore session handoff and saved-record readback.** This does not complete all Phase 0 acceptance or all Batch B requirements. Actual restart/rejoin lifecycle, DataStore failure/throttling, shutdown release, and full player-profile integration remain outstanding.
- No production DataStore namespace, production player profile, purchase, or Robux spend was used.
- Updated the Phase Tracker on this isolated documentation branch and added [[Phase0-Tier-B-Live-Evidence-2026-12-15]].
- Evidence limitation: screenshots were supplied in the conversation and described in the report, not committed as image assets. Rustudio disconnected during this documentation pass, so the exact Tier B probe/client source could not be re-exported or fingerprint-archived. Do not treat the evidence report as a substitute for a source archive.
- Next per D17: prepare Batch A's bounded test plan first; retain the remaining Batch B checks as open work. Each live batch still requires separate explicit owner approval.

---
title: Dev Log
tags:
  - development
  - log
created: 2026-12-12
---

# Dev Log

Newest first. Add one entry per session. Use the Session Log template.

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
