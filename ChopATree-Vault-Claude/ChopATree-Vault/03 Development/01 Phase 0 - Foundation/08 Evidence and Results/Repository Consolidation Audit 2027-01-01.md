# Repository Consolidation Audit — 2027-01-01

**Repository:** `arima-ki/Chop-A-Tree`  
**Default branch:** `main`  
**Audit type:** Git branch / archival consolidation  
**Owner authorization:** Explicitly granted in chat on 2027-01-01 for the agent to merge work judged fit and ready.  
**Scope boundary:** GitHub repository only. No Rustudio, Roblox place, DataStore, purchase, live configuration, or publishing operations.

## 1. Main-branch result

Three immutable Rustudio source baselines were imported into `main` through separate pull requests:

| PR | Archive | Result |
|---|---|---|
| #123 | Version 80 | MERGED — `b3b3b7961110c7e2b59194076e6df3fc7713a8c7` |
| #124 | Version 81 | MERGED — `33b7d7c649966a6f1818de993855bb16e3d5723f` |
| #125 | Version 84 | MERGED — `f30bd2b46ee9138169f248d32f2f0c21866b935c` |

The imports add only dated archival paths:
- `audit-baselines/version-80-2026-12-31/`
- `audit-baselines/version-81-2026-12-31/`
- `audit-baselines/version-84-2026-12-31/`

These snapshots are evidence and recovery references. They are not active runtime source and must not be copied into the live place without a separate implementation review.

## 2. Existing integrated work

- PR #112 (D79 identity and Branch terminology) was already merged on 2026-12-29.
- PR #122 (D80 economy and field authority synchronization) was already merged on 2026-12-31.
- PRs #118–#121 and earlier D83–D89 work were returned by the repository PR search as merged. Do not re-merge their side branches.
- The D91 economy candidate remains on `economy/coherence-balance-2027-01-01`; it is not merged.

## 3. Candidate dispositions

| Branch | Disposition | Reason |
|---|---|---|
| `baseline/rustudio-version-80-2026-12-31` | MERGED archive | Immutable snapshot only. |
| `baseline/rustudio-version-81-2026-12-31` | MERGED archive | Immutable snapshot only. |
| `baseline/rustudio-version-84-2026-12-31` | MERGED archive | Immutable snapshot only. |
| `economy/coherence-balance-2027-01-01` | KEEP — review required | 21 commits; updates economy docs, simulation code/tests and workflows. D91 values and policy text require full simulation, independent review and latest CI evidence before merge. |
| `gameplay/version-84-backend-foundations-2026-12-31` | KEEP — runtime review required | 26 commits; includes Luau runtime candidates, profile schema, planting/watering/conversion services and tests. Compilation/mock evidence does not establish integration, persistence, or live behavior. |
| `gameplay/d77-core-lifecycle-2026-12-31` | KEEP — runtime review required | 35 commits; contains multiple runtime candidate snapshots and baseline material. Must not be merged as one undifferentiated feature bundle. |
| `gameplay/core-loop-recovery-2026-12-31` | KEEP — inspect separately | 14 commits; contains Version 81 archive material plus runtime candidate content and status changes. |
| `docs/d77-c58-c60-tree-roll-and-persistence-2026-12-29` | SUPERSEDED / DO NOT MERGE AS-IS | Diverged from current main and contains older documentation revisions. Current approved design must be reconciled from main, not restored wholesale. |
| `docs/d78-ordinary-tree-species-roster-2026-12-29` | SUPERSEDED / DO NOT MERGE AS-IS | Diverged from current main and contains older Master Guide, registry and biome specifications. |
| `claude/d81-d82-economy-rebalance` | SUPERSEDED / DO NOT MERGE AS-IS | Diverged; later economy decisions are already integrated and D91 is the current candidate. |
| `claude/d83-d84-branch-luck-colossal` | SUPERSEDED / DO NOT MERGE AS-IS | D83/D84 work is already integrated through the merged PR sequence. |
| `claude/bring-d83-d86-to-main` | ALREADY INTEGRATED | No unique commits ahead of main. |
| `docs/d80-economy-and-field-authority-sync-2026-12-31` | ALREADY INTEGRATED | No unique commits ahead of main; PR #122 is merged. |

Historical baseline branches and older feature branches remain preserved. No branch was deleted or force-updated during this audit.

## 4. Verification

- GitHub repository metadata confirmed `main` as the default branch and admin/push permission for the connected account.
- PR #123, #124 and #125 each returned `merged: true`.
- Read-back from `main` confirmed the Version 80 and Version 81 manifests and Version 84 README are present.
- The three merge commits were checked for GitHub combined status and push-triggered workflow runs. The connector returned no status entries and no workflow runs for these commits. This is **no CI evidence**, not a passing CI result.
- The merge PRs were archive-only. No runtime code, live place, DataStore, purchase configuration, or production settings were changed.

## 5. Remaining work and risks

1. The repository has approximately 142 branches in the two branch-list pages observed during this audit. This report records the important branches reviewed, not a claim that every branch received a full patch-by-patch audit.
2. The D91 economy candidate needs a full progression / affordability / inflation / stock-wait simulation, a review of paid-random-item odds and PolicyService gating, and a fresh CI run.
3. Runtime candidates need independent code review, exact dependency/interface checks, isolated-data tests, and owner-operated integration testing. No candidate should be promoted to active source based on compilation alone.
4. Old branch names may remain visible after their content is merged or superseded. Do not delete branches as part of cleanup without a separate retention review.

## 6. Next controlled action

Complete the D91 economy review and simulation on its isolated branch. Separately review the Version 84 backend candidate against current main and current Rustudio evidence. Open and merge only the smallest coherent, verified units.
