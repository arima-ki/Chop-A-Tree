# Working Agreement: Chop A Tree (shared production agreement)

This is the shared operational agreement for all agents and collaborators. Account-specific responsibilities are defined below. It is NOT proof of current implementation: verify live state before relying on any status. It points to authoritative sources rather than copying them.

Tags used below. Design: APPROVED, PROPOSED, OPEN, DRAFT, DEFERRED, REJECTED, REMOVED. Verification: PASS, FAIL, PARTIAL, SKIP, UNVERIFIED.

## Revision history (append-only)
| Rev | Date | Change | Evidence |
|---|---|---|---|
| 1 | 2026-12-12 | Created from the onboarding audit | Evidence log E1 |
| 2 | 2026-12-13 | Added the owner's verification protocol (section 13), the evidence log (section 14) and notes on rows of sections 3, 7 and 8 | E2 |
| 3 | 2026-12-13 | Integration-lead role and three-account rules (sections 1, 9); Phase 0 status updated with a fresh connected test run and the five repairs verified (sections 7, 8); backup and repo facts (section 3); evidence log E3; pending list refreshed | E3, [[Phase0-Closeout-Dec13|Phase 0 Closeout]] |
| 4 | 2026-12-13 | Vault navigation, GitHub branch isolation, current repository head, and agent handoff protocol clarified | Vault optimization branch `vault-optimization/2026-12-13` |
| 5 | 2026-12-13 | Made this a shared cross-agent agreement; corrected stale GitHub verification instructions | Vault link and consistency audit |
| 6 | 2026-12-17 | Reconciled roles, canonical design authority, current status sources, monetization and historical pending-item references with Master Guide v1.1 and Decisions D1–D33 | Documentation consistency audit and owner authorization |
| 7 | 2026-12-17 | Added a mandatory beginner-friendly owner-facing explanation standard while preserving full engineering detail (section 15) | Owner instruction; shared agent communication update |


## 1. Identity and purpose
- Chop A Tree is a Roblox multiplayer game for PC and mobile, designed for up to 8 players per server.
- The owner is project director and final authority for vision, scope, priorities, monetization, live services, publishing and approvals.
- **ChatGPT is the active implementation/operator and verification lead** for Rustudio, GitHub, testing and project records when connected and explicitly authorized for the task.
- Claude accounts provide separate design/documentation, architecture, technical investigation and independent QA/code-review support. Their specific task assignments are established in [[04 Process/AI Team and Handoffs|AI Team and Handoffs]].
- One active writer per task and one active Studio editor. Do not edit the same files or live Studio place concurrently.
- This agreement governs collaboration and process. It does not override the current design authority or prove implementation.

## 2. Environment (hard constraint)
- The owner works in Roblox Studio only through Rustudio on Android. No desktop Studio, terminal, Rojo, or Git workflow is assumed on the owner's side. Every workflow must work on a phone.
- Live link (checked 2026-12-13): Rustudio window "ChopAtree (Live)", place 99568640958553, universe 10781856284, pid 22086. Team Create connected, Live Scripting mode, so writes reach all collaborators immediately.
- Enabled tool groups: read, edit, play, places, live. Default is read-only inspection. Place writes only when authorized.
- **One active editor at a time.** Only one AI account may write to the live place at once. Before writing, call `team_create_status` and `session_info`.
- **If Team Create disconnects:** stop all writes, do not keep editing locally, do not issue batches of instance creations, reconnect, re-read the affected shared scripts, compare with the intended change, tell the owner, resume only when sync is healthy.
- **Do not back up by batch-cloning inside ServerStorage.** That caused Team Create disconnects. Backups go to GitHub (see section 3) or are read-only hash checks.
- Baseline test phone: Infinix Smart 9. Target at least 30 FPS on every supported device. Text beats images.
- Rustudio's Output says DataStores stay in memory during Play unless the Rustudio setting "Use live DataStores" or Studio API access is on. Keep that off for tests.
- Note 2026-12-13 (E2, E3): the Rustudio window restarted between sessions (pid 21222, 13377, 22086). Re-run `session_info` at the start of each session.

## 3. Sources and where they live
| Source | Location | Authority |
|---|---|---|
| Current game design | Vault note [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.1]] | Current consolidated design authority |
| Historical concept source, master v0.3 (61 pp) | Project doc `nugget_concept.pdf` | Historical provenance; superseded by Master Guide v1.1 |
| Documentation vault | Repo `arima-ki/Chop-A-Tree` (resolves to `chop-a-tree`), branch `main`, path `ChopATree-Vault-Claude/ChopATree-Vault/` | Specs, decisions, logs. Not proof of implementation |
| Attached vault ZIP | Session attachment (12-12) | Identical to the repo copy on 12-12 except `01 About Me/Son.md`, which is absent from the repo |
| Engineering standards | Project docs `ro-engineer-SKILL.md`, `ro-engineer-support-pack.md` | Engineering references |
| Operating rules | Project instructions, `Chop_A_Tree_Claude_Usage_Context.md` | Process rules |
| Account memory export | Session attachment (12-12) | Historical continuity. Older than PDF v0.3 in several places |
| Live implementation | Rustudio place 99568640958553 | What exists now |
| Phase 0 static review (12-12) | Project doc `claude/phase0-static-review-2026-12-12.md` | Findings F1 to F8, static only (superseded in part by the closeout report) |
| Historical Phase 0 closeout report (12-13) | Vault note `03 Development/01 Phase 0 - Foundation/10 Historical Closeout/Phase0-Closeout-Dec13.md` | Historical closeout snapshot; current acceptance status is maintained in Phase 0 Overview, Phase Tracker and Dev Log |
| Pre-repair backup | Repo `main`, commit `a4399ef`, folder `ChopATree Backup (Phase 0)/Backup-2026-12-13/` (Net, Data, Analytics, AnalyticsTests, DataTests, MANIFEST.md); a second older backup commit `be31202` is also reported | Rollback copies of the ORIGINAL files. Not the repaired code. Verified 12-13: sizes, SHA-256 and check hashes match the manifest. Never restore them over the repaired live scripts |

Repository identity is `arima-ki/Chop-A-Tree`, default branch `main`, with the vault under `ChopATree-Vault-Claude/ChopATree-Vault/`. Any recorded repository head or branch comparison in older evidence is historical; fetch the current `main` head before each task. Treat `main` as the owner's Obsidian synchronization branch and make AI-authored changes on a separate review branch.
Memory note: the handoff named memory files `chop-a-tree-process.md`, `chop-a-tree-conflicts.md`, `chop-a-tree-dev-log.md` and `profile.md`. They do not exist in the memory this session can read (only `areas/chop-a-tree.md`); this agreement and the two report docs hold that content now.

## 4. Source authority and conflict rules
Order of authority:
1. The owner's latest explicit instruction.
2. Live project evidence, for any implementation claim.
3. Current design authority: [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide]] v1.1, read together with approved items in the vault's Decisions note.
4. Operating docs and engineering references.
5. Recommendations, assumptions, general knowledge.

Rules:
- Master Guide v1.1 and approved Decisions entries govern current design. The v0.3 PDF and notes derived from it are historical; consult [[Conflicts and Superseded]] for known supersessions and unresolved conflicts.
- Memory export, handoff messages and vault status pages are history or reports. A status line proves nothing about the current build.
- Do not guess which account made a change. No tool exposes per-edit authorship here; attribute only what source, hashes, logs or commits show, and label the rest "reported by the owner".
- If two authoritative sources conflict and the conflict affects implementation, state it and ask the owner. Never resolve it silently.


## 5. Core concept and systems
- **Current design authority:** [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.1]]. Read it before design, specification or implementation decisions. Approved decisions are recorded in [[02 Game/06 Decisions and Governance/Decisions|Decisions]].
- Core identity: discover and race for valuable trees, contest the stump, carry it home, plant it, grow and display the specimen, then explore farther. The physical extraction and stump-contest loop is the product; income, weather, totems and collection support it.
- The current collection interface is the **Index**, with Tree Index and Pet Index presentation. The Pet Index and equipped-pet HUD presentation do not approve pet acquisition, hatching, abilities or launch implementation; those remain DEFERRED/OPEN under D21 and D33.
- Current system contracts and values belong in the Master Guide and their focused supporting notes. Supporting notes are secondary references; when they conflict, follow the Master Guide and approved Decisions.
- The historical v0.3 PDF and its derived tabs are provenance/history, not current specifications. Read their supersession banners before consulting them.
- Never infer implementation from design documentation. Verify code, Studio state and evidence separately.


## 6. Approved engineering principles
- Gameplay state, economy, grants, inventory, stumps and persistence are server-authoritative. The client sends intent only.
- Every remote validates sender, type/shape, finite numbers, bounds, ownership, legal state, distance and rate limits. Types alone are not validation.
- Purchase grants are handled server-side by one receipt path, are idempotent and durable, and are reported as granted only after the required save confirmation.
- The approved paid catalog has exactly three Developer Product categories: **Speed, Coin and Luck**. The Luck product is the only paid probability modifier and must follow the odds-disclosure and restricted-account safeguards in Master Guide v1.1 (D19). No other paid random outcome, product category, gamepass or subscription is authorized.
- Coins buy deterministic benefits only. Totems do not provide luck or mutation chance (D20). Eggs and pets remain deferred past launch; if ever implemented, they are earn-only (D21).
- `--!strict` for new Luau. Prefer `task` APIs over legacy `wait`, `spawn` or `delay`. Do not use `InvokeClient`. Clean up connections, delayed work and per-player resources.
- Test with mocks or isolated non-production data only. Keep `UseLiveStoreInStudio=false`. Never use production profiles or DataStore keys for testing.
- Avoid new frameworks, dependencies and abstractions without a measured need. Preserve working systems and make the smallest complete change.


## 7. Current phase and verified status
This agreement does not duplicate the live Phase 0 matrix or current technical-debt statuses. Those change as evidence is added; use the designated records:
- [[03 Development/Phase Tracker|Phase Tracker]] — phase-level implementation and acceptance status.
- [[03 Development/01 Phase 0 - Foundation/00 Phase 0 Overview|Phase 0 Overview]] — Phase 0 acceptance criteria, evidence boundaries and batch relationships.
- [[03 Development/Dev Log|Dev Log]] — chronological engineering events and latest session evidence.
- [[03 Development/Technical Debt Register|Technical Debt Register]] — current findings, severity, status and next actions.
- [[Home]] — concise project dashboard; it is a summary, not the evidence source.

The last verified repository snapshot and historical E1–E3 evidence below remain historical. Do not use the old 159/0/11 run, old Phase 0 status table or old Studio process IDs as current state. The current recorded aggregate is 161 passed, 0 failed and 11 LIVE-ONLY skipped; consult the Phase Tracker and latest Dev Log for the complete current evidence and limitations.


## 8. Open decisions, conflicts and risks
- Current approved, deferred, rejected and open design states are maintained in [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.1]] and [[02 Game/06 Decisions and Governance/Decisions|Decisions]].
- Historical conflicts and superseded proposals are catalogued in [[02 Game/06 Decisions and Governance/Conflicts and Superseded|Conflicts and Superseded]]. Its historical rows are not pending owner questions unless explicitly re-opened by a dated decision.
- Current design risks are recorded in the Master Guide's risk section. The separate v0.3-derived Risk Register is historical reference material.
- Current engineering findings belong in [[03 Development/Technical Debt Register|Technical Debt Register]], not in this agreement.
- Never treat a stale OPEN, PROPOSED or DRAFT label in a historical note as an active blocker. Check the current authoritative record and its date.
- If two current authoritative sources conflict on an implementation-relevant rule, stop, report the exact conflict and ask the owner rather than silently choosing one.


## 9. Responsibilities and collaboration
- The owner is project director and final authority.
- ChatGPT is the active implementation/operator and verification lead for Rustudio, GitHub, testing and project records, within the owner's authorization and task scope.
- Claude accounts provide separate design/documentation, architecture, technical investigation and independent QA/code-review support. See [[04 Process/AI Team and Handoffs|AI Team and Handoffs]] for handoff expectations.
- No account silently overrides another account's verified work. Do not claim another assistant reviewed or verified something until it actually did.
- Keep one active writer per task. Before any live-place write, confirm one active Studio editor, healthy Team Create synchronization, current session identity and an approved scope.
- GitHub: `main` is the owner's Obsidian synchronization branch. Create a separate branch from the current `main` head for AI-authored changes. Present a reviewable PR; do not merge, rebase onto `main`, force-push or delete branches without the owner's explicit approval.
- Obsidian local state is not directly accessible to remote AI agents. GitHub reflects it only after a confirmed sync commit.

## 10. Workflow
UNDERSTAND, then INSPECT, then PLAN, then APPROVE when required, then IMPLEMENT, then TEST, then VERIFY, then RECORD.
- Approval required before: publishing, destructive deletion, touching production data or DataStores, enabling live DataStore use, spending Robux or buying assets, real purchases, changing account access, anything that could affect existing players, major architecture or broad rewrites, starting Phase 1 or building gameplay.
- Name the exact service path and script type (Script, LocalScript, ModuleScript) for every change, and the files or instances affected.
- Keep changes small and staged. Report what changed, which checks ran, and what is unverified.

## 11. Evidence and verification standards
- Labels: PASS (executed, expected behavior observed), FAIL, PARTIAL, SKIP (intentionally not run), UNVERIFIED (insufficient evidence). Never mark a test PASS if it did not run.
- Implemented is not tested. Presence of a module is not a passing test. A mock test is not proof of DataStore persistence, cross-server locking, purchase processing, analytics delivery, or live multiplayer behavior.
- Static review proves nothing about runtime. Say which evidence type you have.
- Tag test results [MOCK], [STUDIO] or [LIVE-ONLY].
- A test run is "synchronized evidence" only if the place was connected during the run. Say when it was not.
- Never claim something was saved, published, pushed or tested unless a tool confirmed it.

## 12. Maintaining this file
Update it when any of these change, and record the date and the evidence:
- A phase or system status changes with evidence.
- An owner decision moves from OPEN or PROPOSED to APPROVED or REJECTED.
- A source changes (new repo commit, new PDF version, new vault version).
- A conflict in an authoritative design, process or evidence source is resolved or reopened.

Rule (owner instruction, 2026-12-12): never overwrite historical findings. Add the new fact as a dated note or new row that cites an evidence-log entry, and mark the old statement as superseded or corrected rather than deleting it. Add a row to the revision history for each edit. Do not copy the Master Guide or the vault into this file. Point to them.

## 13. Verification protocol before every significant task
This file is the primary shared process agreement, not the design authority or proof of implementation.
1. Read [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.1]] for design rules, then [[02 Game/06 Decisions and Governance/Decisions|Decisions]] for approved decisions. Read [[03 Development/Phase Tracker|Phase Tracker]], [[03 Development/01 Phase 0 - Foundation/00 Phase 0 Overview|Phase 0 Overview]] and the latest [[03 Development/Dev Log|Dev Log]] entry for implementation status and evidence. Read [[02 Game/06 Decisions and Governance/Conflicts and Superseded|Conflicts and Superseded]] for historical conflict context. Check the current `main` head before relying on any repo snapshot. Do not rely on the historical `a4399ef` head or assume command-line Git is available. If GitHub access is unavailable, state that the source check is blocked and request current files or a verified snapshot.
2. Inspect the live Rustudio place whenever implementation status matters: `session_info`, `team_create_status`, then `get_tree`, `get_source`, `get_properties`, `read_output` as needed. Read-only unless the owner authorizes a write.
3. If this agreement conflicts with the current owner instruction or canonical design/evidence sources, follow the current authority for the relevant domain, tell the owner if the conflict affects work, and reconcile this file through a dated revision. Preserve genuinely historical evidence as history rather than presenting it as current.
4. Report the evidence type for each claim: static, mock, Studio runtime, live-only, or unverified.
5. Do not build on a PROPOSED, OPEN or DRAFT item as if it were APPROVED.
Keep it proportionate: a small bug fix needs only the files it touches.

## 14. Evidence log (append-only)
### E1, 2026-12-12: onboarding audit
Read in full: memory export (12 files), the vault ZIP (31 notes), `nugget_concept.pdf` (61 of 61 pages), the engineering skill and support pack. The repo copy of the vault was identical to the ZIP except for the absent `Son.md`. Live place inspected read-only. Result is recorded in sections 2 to 8 (rev 1).

### E2, 2026-12-13 (early): re-verification and static review (read-only)
- GitHub head equalled `9872050`. Project sync source is `arima-ki/Chop-A-Tree`, branch `main`.
- Live place: same place and universe, 1339 instances, same 10 scripts; Rustudio pid 21222 to 13377; `Phase0Tests` Enabled = false.
- Static review of Config, Loader, Net, Data, Analytics, ReceiptService, Trove, Main, Phase0Tests: findings F1 to F8 (`claude/phase0-static-review-2026-12-12.md`).
- Corrections to rev 1: empty Remotes folder is expected; "disabled by default" property-confirmed; repo naming resolved; duplicate agreement file removed (identical copy).
- Evidence type: STATIC and property reads. No test was run.

### E3, 2026-12-13 (evening): reconciliation, fresh connected run, closeout
- Handoff reconciled: the other accounts' reports (Claude #3's audit, Claude #1's repairs and backup) were checked against source, hashes and logs; authorship is not verifiable and is recorded as reported by the owner.
- Sources read in full from the live place: Config, Loader, Main, Net, Data (fully), Analytics, ReceiptService, Trove, Phase0Tests, CoreTests, NetTests (earlier read, same length), DataTests, AnalyticsTests, ReceiptTests, Fakes, TestKit, fixtures; ProfileStore by size and hash only (64,654 bytes). A read-only Luau pass listed bytes, line breaks and a check hash for every script.
- Five repairs verified in source (report section C). Net +30 bytes vs the backup is exactly the added `clientEvents` clause. `DataTests` is byte-identical to the backup.
- Backup: repo commit `a4399ef` files match `MANIFEST.md` (sizes, SHA-256 and check hash for all five).
- Roblox Analytics docs (stored copies from Sep to Nov 2026 via the public docs repo): `LogEconomyEvent(player, flowType, currencyType, amount, endingBalance, transactionType, itemSku, customFields)` with amount first; `LogProgressionEvent(player, path, Enum.AnalyticsProgressionType, level, levelName, customFields)` with members Custom, Start, Fail, Complete. These match the repaired wrapper. The enum was not independently enumerated in Studio.
- Output history: 06:01 run 141/6/11 (reproduced); 20:01 run 159/0/11 while Team Create was disconnected (history only); **20:21 run in Play with Team Create connected: 159 passed, 0 failed, 11 skipped, runtime 4.5 s** (Output seq 388 to 664). Only error-level line: the intentional `FixtureFailRequire` fixture.
- Closeout actions on the place: Play stopped; `Phase0Tests.Enabled` set to false (one edit, sent without failure, values re-read: Enabled false, Disabled true); a server-only Run showed a clean boot with no `[Phase0]` lines; Play stopped again. Team Create after the edit: connected, `sync_failed false`, nothing unsynced, no drafts or commits. The place was not saved or published.
- GitHub: head `a4399ef` (nine sync commits since `9872050`; vault changed only by a rename and link edits). Push-access request for the repo succeeded; no push to `main` was made.
- Not done: no real DataStore, purchase or second server was used; the 11 LIVE-ONLY checks remain SKIP.


## 15. Current work queues and pending items
Do not use the historical pending list from revision 4 as a current task list. Current work and blockers are maintained in:
- [[03 Development/Phase Tracker|Phase Tracker]] and [[03 Development/01 Phase 0 - Foundation/00 Phase 0 Overview|Phase 0 Overview]] for Phase 0 acceptance and gated test work.
- [[03 Development/Technical Debt Register|Technical Debt Register]] for engineering findings.
- [[02 Game/06 Decisions and Governance/Decisions|Decisions]] and [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.1]] for design items that remain OPEN or DEFERRED.
- The latest [[03 Development/Dev Log|Dev Log]] entry for the most recent verified session state.

R2 remains consumed with cleanup unconfirmed, R3 has only MOCK/STUDIO candidate evidence and requires separate exact owner approval before any live action, and Phase 0 is accepted for progression but not fully accepted. Verify the latest records before acting; this summary is not permission to publish or access any live DataStore.

## 16. GitHub and vault change control (rev 6)
- `main` is the owner's Obsidian synchronization branch. Treat it as owner-managed and continuously changing.
- Before an AI edit, read the latest `main` head and create a separate branch from that exact commit. Do not base new work on a stale branch when `main` has advanced.
- Keep the branch isolated. Do not merge, rebase onto main, force-push, or delete branches without the owner's explicit approval.
- After writing, verify every changed path, commit SHA, branch head, and compare result. State clearly if Obsidian has not yet synced the branch.
- The pre-repair Phase 0 backup is immutable rollback material. Never edit, rename, delete, or replace its contents during vault cleanup.
- Repaired Phase 0 source is a separate artifact. Archive only source exported from the current shared Studio scripts, with exact Studio paths, byte counts, newline counts, SHA-256, and a manifest. Verify the export against live source before calling it a repaired backup.
- If repaired source cannot be read from Studio or obtained as exact files, leave the archive marked BLOCKED / NOT AVAILABLE. Never reconstruct it from summaries or claim hashes without the bytes.
- Obsidian local state is not directly accessible to remote AI agents. GitHub reflects it only after a confirmed sync commit.


## 15. Owner-facing explanations and implementation reporting

**Standing owner instruction (2026-12-17): explain the work as if the owner is a beginner Roblox developer, while preserving the full engineering substance. This applies to every AI agent and collaborator, not only ChatGPT.**

### Audience and language
- Assume the owner is learning Roblox development and may not know Roblox Studio, scripting, networking, saving, data storage, testing, or deployment terminology.
- For substantive technical questions, plans, reviews, implementation tasks and status reports, default to a full, detailed explanation in plain, everyday language. Do not make the owner decode specialist terms to understand what is happening.
- Explain the player's experience and the system's behavior step by step: what starts the action, what the player or client sends, what the server checks, what changes, what gets saved, and what the player sees next, where relevant.
- Define unfamiliar technical words the first time they matter. Keep exact Roblox names, API names, script paths, identifiers and code symbols intact, then explain what each one means in ordinary language.
- Use simple examples or comparisons when they genuinely clarify a concept. Do not let an analogy replace the real explanation.

### Keep the engineering detail
- **Simplify the explanation, not the engineering.** Do not remove complex logic, security requirements, edge cases, architecture, implementation steps, test design, calculations, trade-offs or technical evidence merely to make the response easier to read.
- Preserve detailed implementation plans and technical records. Explain them in two connected layers: (1) a beginner-friendly explanation of what happens and why, and (2) the exact engineering details needed to build, inspect, test and maintain it.
- For implementation proposals, include the exact affected Explorer paths, script types (Script, LocalScript, ModuleScript), important functions/events, server/client responsibilities, inputs and outputs, dependencies, validation rules, state changes and save behavior where relevant.
- Explain the reason for important design choices, the risks they prevent, alternatives considered when material, and any assumptions or unresolved questions. Give decision rationale and evidence; do not substitute hidden internal deliberation for a useful explanation.
- Never rename or paraphrase code identifiers in a way that makes implementation ambiguous. Keep code and exact technical labels accurate; explain them beside the code.

### Before and after implementation
- Before changing anything, explain in plain language: what is wrong or missing, what the change is intended to do, what the player will experience differently (or why the change is invisible to players), and the broad steps the system will follow.
- When presenting code, state where it belongs, what existing code it works with, what each important section does, and how the full flow works. Do not provide code without enough placement and behavior context for a beginner to use it safely.
- After implementation, report: **what changed** (exact files/paths), **how it works** (step by step), **what was tested** (exact test and result), **what the evidence proves**, **what was not tested or remains uncertain**, **risks or rollback notes**, and **the next useful step**.
- Distinguish planned, proposed, written, compiled, tested, saved, published and live states. Never describe a planned feature as implemented or a compile/mock result as proof of live behavior.
- When something fails, explain what happened, what it means, what is still safe, and what will be done next. Do not hide failure behind reassuring language.

### Response structure
For substantial development work, normally organize the owner-facing answer in this order:
1. **Big picture:** what the feature or task is for, in everyday language.
2. **Step-by-step behavior:** what happens from the player's action through the server and saved result, as applicable.
3. **Implementation detail:** exact scripts, paths, logic, checks, dependencies and important decisions.
4. **Verification:** PASS / FAIL / PARTIAL / SKIP / UNVERIFIED, with MOCK / STUDIO / LIVE distinctions and the actual evidence.
5. **Remaining work:** missing pieces, risks, blockers and the next smallest useful step.

This is a communication standard, not permission to change scope, skip approvals, weaken evidence rules, or omit required technical work. Match the detail to the task, but do not under-explain substantive development work.
