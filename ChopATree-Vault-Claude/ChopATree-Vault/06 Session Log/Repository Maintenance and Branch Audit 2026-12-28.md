---
title: Repository Maintenance and Branch Audit
tags: [repository, maintenance, branch-audit, qa]
created: 2026-12-28
updated: 2026-12-28
status: REVIEW BRANCH — AUDIT COMPLETE; OWNER REVIEW REQUIRED
---

# Repository Maintenance and Branch Audit — 2026-12-28

## Scope and baseline

- Repository: `arima-ki/Chop-A-Tree`
- Audited base: `main` at `67b5f35e47939019f7a3277c7b47a48dfa6f23c3` (after PR #103).
- Work branch: `chore/reconcile-ai-start-tech-debt-branch-audit-2026-12-28`.
- Scope: current onboarding/status documentation, technical-debt evidence, D69/D70 report freshness, key navigation links, GitHub branches/PRs and Actions.
- No branch was deleted, no history was rewritten, and no Roblox place, script, DataStore, production setting or published build was changed.

## Documentation changes prepared on this branch

1. **AI Start Here**
   - Replaced the stale PR #94 / D60-D68 status with the current PR #103 / D69-D71 state.
   - Clarified the current D71 map handoff, D69 capacity, D70 candidate-price status and isolated test-place verification boundaries.
   - Reconciled agent roles with the current owner-directed workflow: one active writer per task; Claude and ChatGPT work only within assigned roles and confirmed tool access.
   - Corrected the Modeler Handoff reference. The `Design/` folder is outside the canonical nested Obsidian vault, so the note now uses a repository web link instead of a broken in-vault wikilink.
   - Clarified that raw external AI source copies were removed from the current tree by PR #101, while project-specific standards and crosswalks remain. Dropbox originals remain the source location; historical Git objects were not rewritten.

2. **Technical Debt Register**
   - Updated F3 to reflect the development store names recorded in the isolated v60 candidate, without claiming production adoption.
   - Reclassified P1-A2 under D71: the old GLB-first route is superseded, but the new blockout is still pending.
   - Updated P1-A1 and P1-A3 to distinguish the historical v44 observation from later isolated test-place work.
   - Added current D69/D70/D71 implementation blockers and the latest CI evidence.
   - Preserved candidate-only and OPEN findings where current source or runtime evidence is insufficient.

3. **D69/D70 evidence freshness**
   - Updated the Phase Tracker and D69 report: PR #96 merged on 2026-12-27 at `d130a51e0a4ba8f83d6eda3c01952efbe6db0df4`.
   - Updated the recorded 200-seed progression result. GitHub Actions run #37 completed successfully, including its 200-seed report step. Non-combat run #28 also succeeded.
   - The D70 price schedule remains a calculated candidate pending owner review. CI success is not purchase or live-game acceptance.

4. **Navigation link fixes**
   - Replaced AI Start Here's in-vault wikilink to the repository-level Modeler Handoff with a direct GitHub link.
   - Replaced the stale R4 Paused Candidate folder wikilink with an explicit link to the sibling baseline source snapshot.

## Branch and pull-request audit

GitHub returned **115 branches** across two pages and **103 pull requests** across two pages.

| Classification | Count | Meaning |
|---|---:|---|
| Branches associated with at least one merged PR | 94 | Integrated work exists in PR history; branch deletion is still a separate owner decision. |
| Branches associated only with closed, unmerged PRs | 5 | Preserve until their unique content is reviewed. |
| Branches with no PR association | 16 | Includes `main`; 15 other branches need individual classification. |
| Total | **115** | Counts are branch references, not unique code changes. |

PR state: **96 merged**, **6 closed without merge**, and **1 open**. The only open PR is [#14 — Verify Batch B exact rollback baselines](https://github.com/arima-ki/Chop-A-Tree/pull/14). It remains open on `phase0-batch-b-rollback-verified-2026-12-16`; preserve it pending owner decision.

### Branches with only unmerged PR history

| Branch | PR | State | Comparison against main |
|---|---:|---|---|
| `chatgpt/master-guide-batch-b-sync-2026-12-16` | #18 | Closed, not merged | 20 commits ahead; 15 changed files |
| `docs/knowledge-audit-followup-2026-12-25` | #71 | Closed, not merged | 5 commits ahead; 5 changed files |
| `phase0-batch-b-r2-shutdown-race-2026-12-16` | #20 | Closed, not merged | 24 commits ahead; 7 changed files |
| `phase0-batch-b-rollback-verified-2026-12-16` | #14 | Open | 2 commits ahead; 2 changed files |
| `phase1-kickoff-audit-2026-12-17` | #38 | Closed, not merged | 5 commits ahead; 5 changed files |

Two additional branch names were reused across PRs with mixed outcomes:
- `docs/roblox-knowledge-addendum-2026-12-25`: PR #69 merged; PR #70 closed without merge.
- `phase0-batch-b-data-session-plan-2026-12-15`: PR #9 merged; PR #10 closed without merge.

Do not delete either branch based only on the merged PR association.

### Branches without a PR association

The following 12 non-main branches contain unique commits/files relative to `main` and should be preserved pending content review:

- `batch-b-r4-b6-b7-candidate-2026-12-18` — 15 commits ahead; R4 plans, evidence and source snapshots.
- `claude2/nugget-master-guide-2026-12-15` — 4 commits ahead; earlier Master Guide and related design records.
- `claude2/phase0-closeout-2026-12-13` — 2 commits ahead; Phase 0 source backup and closeout record.
- `claude2/phase0-tier-ab-evidence-2026-12-15` — 1 commit ahead; Tier A/B evidence and harness source.
- `docs/phase0-partial-closeout-phase1-prep-2026-12-17` — 2 commits ahead; pause/closeout record.
- `fix/economy-progression-baseline-and-sensitivity-2026-12-26` — 11 commits ahead; economy model and tests.
- `master-guide-authority-link-update-2026-12-17` — 13 commits ahead; historical guide/navigation changes.
- `master-guide-v1.2-reconciliation` — 1 commit ahead; older guide snapshot and reconciliation.
- `phase0-batch-b-release-b10-2026-12-16` — 1 commit ahead; source change.
- `phase0-full-source-2026-12-14` — 2 commits ahead; 18-file Phase 0 source archive.
- `phase0-repaired-source/2026-12-13` — 10 commits ahead; repaired source archive.
- `phase1-kickoff-audit-current-main-2026-12-17` — 1 commit ahead; separate Phase 1 kickoff audit.

Three non-main branches have no unique commits ahead of `main` in the compare result:
- `docs/agent-instruction-alignment-2026-12-17`
- `phase0-batch-b-r3-live-acceptance-2026-12-17`
- `vault-optimization/2026-12-13`

These are **possible cleanup candidates only**. No deletion is authorized or performed. Several old branches show very large behind counts because they diverged from earlier repository history; behind counts alone are not a deletion criterion.

## GitHub Actions review

- `Economy non-combat unit tests`: workflow state **active**; latest D70 run #28 succeeded.
- `Economy progression model validation`: workflow state **active**; D70 run #37 succeeded. Its steps include Python compilation, integrity checks, repository unit tests and the 200-seed progression report.
- The inspected combined-status endpoint returned no status entries for the current `main` commit. The successful runs were on the D70 candidate branch, not on `main`.
- These workflows validate repository-side Python calculations and tests; they do not prove Rustudio runtime, live persistence, purchases or production adoption.

## Navigation and privacy review

- Checked 40 key repository navigation, index, README and source-snapshot entry documents, plus the updated AI Start Here note. One stale R4 snapshot link and one out-of-vault Modeler Handoff wikilink were corrected. Other checked targets resolved against the repository tree; a referenced `.luau` harness file was confirmed present.
- This was a focused navigation audit, **not** a full vault-wide scan of every note.
- The canonical vault remains nested at `ChopATree-Vault-Claude/ChopATree-Vault/`. `05 Reference Library` and `05 Sources` are distinct folders with different purposes; keep their numbering unchanged until a complete link audit supports a migration.
- The public `01 About Me/Owner Profile.md` contains nonessential workflow details (device/tooling context, team size, collaboration details and preferences). No credentials were present in the inspected file. No edits were made; the owner should decide whether to minimize those public details.

## Verification boundary

- GitHub branch/PR inventory, selected branch comparisons, current main SHA, workflow states and the D70 run #37 job steps were inspected.
- The edited documents are on this review branch only. No merge to `main` has occurred.
- No Rustudio inspection, compile, Play test, DataStore test, publish or production operation was performed for this repository-maintenance task.
- Full vault-wide wikilink validation, branch deletion decisions and owner-profile redaction remain pending.

## Next step

Owner review of this branch and its PR. After approval, decide whether to remove the three no-unique-commit branch candidates and whether to minimize public owner-profile details. Do not bulk-delete merged or historical branches.

## Follow-up — merge and superseded PR disposition (2026-12-28)

The initial audit above was captured before the owner approved the follow-up work. Subsequent verified actions:

- PR #104 merged into `main` at `a8be1cfbb6e545827f56e48ed57b96f2bc6b6c6a`.
- PR #14 was found to target two paths removed by the later canonical-vault reorganization. Its branch was dirty against current `main`; direct merge was not safe.
- The substantive source-baseline evidence was ported to the current canonical Batch B records in PR #105 and merged at `c39856bd48728b289fddf52bbd53f1a57a0fdae8`.
- PR #14 is now closed without merge as superseded by PR #105. Its branch is preserved. No branch was deleted.
- Current `main` was read back at `c39856bd48728b289fddf52bbd53f1a57a0fdae8`. PR #104 and #105 are merged; PR #14 is closed unmerged.
