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
| 8 | 2026-12-21 | Reconciled authority to Master Guide v1.4; recorded D39–D55; assigned Codex as primary end-to-end engineering executor and clarified actual-permission limits | Owner instructions; v1.4 consistency audit |
| 9 | 2026-12-27 | Added mandatory decision-propagation workflow; reconciled D60-D62 (Legendary 30s stump, independent per-biome tree-slot respawn, Colossal contest drop); clarified historical files remain evidence but cannot remain active conflicting specs | Owner approvals 2026-12-27; repository specification synchronization |


## 1. Identity and purpose
- Chop A Tree is a Roblox multiplayer game for PC and mobile, designed for up to six concurrent players per server (D35).
- The owner is project director and final authority for vision, scope, priorities, economy, monetization, live services, publishing and approvals.
- **Codex is the primary end-to-end engineering executor** for assigned tasks: architecture/planning, implementation code, repository edits, Rustudio operation when connected, debugging, testing, verification and documentation. This combines the former ChatGPT and Claude execution task scopes.
- **ChatGPT provides independent technical review, QA and oversight.** It must not write the same task concurrently with Codex.
- **Claude accounts may provide an independent architecture/design/review second opinion when assigned.** Assume regular Claude only; do not assume Claude Code, terminal, autonomous repository editing or Rustudio access.
- The role assignment does not itself grant GitHub collaborator permission, connect a Rustudio session or provide tool access. Verify actual account permissions and tool connectivity before claiming access.
- One active writer per task and one active Studio editor. Never edit the same files or live Studio place concurrently.
- This agreement governs collaboration and process. It does not override current design authority or prove implementation.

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
| Current game design | [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]] | Sole active design authority |
| Owner decisions | [[02 Game/06 Decisions and Governance/Decisions|Decisions]] | Dated approvals and supersessions D1–D62 |
| Active conflicts | [[02 Game/06 Decisions and Governance/Conflicts and Superseded|Conflicts and Superseded]] | Current unresolved design/data dependencies |
| Vault | Repo `arima-ki/Chop-A-Tree`, branch `main`, path `ChopATree-Vault-Claude/ChopATree-Vault/` | Specs, decisions, logs; not proof of implementation |
| Engineering references | Project files `ro-engineer-SKILL.md`, `ro-engineer-support-pack.md` | Engineering process and safety |
| Production instructions | Project instructions and `Chop_A_Tree_ChatGPT_Project_Production_Instructions.md` | Collaboration and operational rules |
| Live implementation | Connected Rustudio place/session | What actually exists now |
| Phase/evidence records | Phase Tracker, Phase 0 Overview, Dev Log and session evidence | Implementation and verification history |

The repository default branch `main` is the owner's Obsidian synchronization branch. Fetch its current head before each task. AI-authored work uses a separate review branch; do not merge it without explicit owner approval.

Historical backup records and evidence remain historical. Never restore an original pre-repair backup over repaired current scripts. Preserve exact rollback artifacts.

## 4. Source authority and conflict rules

Order of authority:
1. Latest explicit owner instruction/approval.
2. [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]] for current design rules.
3. [[02 Game/06 Decisions and Governance/Decisions|Decisions]] for dated owner approvals and supersessions.
4. Current Roblox place/scripts/runtime for implementation claims.
5. Phase Tracker, Dev Log and evidence reports for verification state.
6. Process/engineering references, then clearly labelled recommendations and general knowledge.

Rules:
- Master Guide v1.4 is the sole active Master Guide. Do not consult older Master Guide snapshots or the v0.3 PDF as working design specifications.
- Supporting tabs are secondary references and must match v1.4 and current Decisions. If a supporting note conflicts, correct it; do not silently choose it over the Master Guide.
- Live source/runtime proves what exists, not necessarily what is intended.
- Do not guess authorship from Obsidian sync commits or shared Studio state.
- If a current owner instruction or approved source is incomplete/ambiguous, record the exact issue in Conflicts and Superseded and ask before implementing behavior/economy that depends on it.

## 5. Core concept and systems

- Core identity remains the physical tree extraction, stump contest, carry-to-lobby, planting, passive income and collection loop.
- Ordinary tree and pet rarity order is Common, Uncommon, Rare, Legendary, Mythical, Secret. Secret is a distinct top ordinary rarity. Colossal remains a separate event classification, but D62 makes it a selectable outcome in each biome's per-slot weighted spawn pool.
- Each biome's chopped tree slot starts an independent vacancy timer immediately at chop. On expiry, the server rolls that biome's weighted pool and replaces the tree in the same slot, whether its prior stump is uncarried, carried, delivered or expired. Exact biome delays and seven-outcome probability rows remain OPEN; 15 seconds is an example only.
- Stump timers are separate: Common/Uncommon/Rare 60s; Legendary 30s at every biome tier; Mythical/Secret 20s; Colossal/event 20s. The timer pauses while carried and resets full on each new drop.
- The highest-damage eligible connected contributor determines the Colossal specimen's 1–2m drop position. The single specimen remains contestable and is not auto-granted to that contributor.
- Egg Shop is included; six egg names/mappings are approved, but egg contents and pet content/design remain OPEN for owner-led production.
- Bat targeting, contribution rules, totems, Tree Index, leaderboards, Colossal reward values, rarity-specific mutation stacking, six-level hauling and coin-pack formula are defined in current Master Guide v1.4/Decisions D43-D62. DRAFT sound design remains DRAFT.
- Four shop placements are approved. Shop interfaces are not approved. Purchase processing is approved; only final owner-approved catalogs/prices may be used.
- Remaining design/data OPEN items must be read from the current Conflict Register (including per-biome spawn numbers, pets/eggs, weather-luck tables, Bloodmoon scope, Colossal concurrency and map-dependent totem coverage). Do not revive stale OPEN/DRAFT labels from dated historical documents.
- Distinguish design intent, implementation state and verification state in every report.

## 6. Approved engineering principles

- Gameplay state, economy, grants, inventory, stump state, bat outcomes, progression and persistence are server-authoritative. Clients send intent only.
- Validate every remote for sender, type/shape, finite numbers, bounds, ownership, legal state, distance/line of sight where relevant, cooldown and rate limits.
- Purchase processing is server-side, idempotent and durable. Never grant from a client message.
- Shop placement approval does not approve shop UI or every item/price. Use only owner-approved catalogs.
- Totems are hidden-biome discoveries/purchases, not Equipment Shop stock. No totem size luck or mutation chance.
- Use mocks or isolated non-production data only. Keep `UseLiveStoreInStudio=false`. Never test against production player profiles/DataStore keys.
- Preserve working systems. Avoid broad rewrites, new frameworks or dependencies without a measured need.
- Follow Roblox current safety/policy requirements for paid randomness, receipt handling and young audiences. Do not introduce manipulative purchase pressure.
- Prefer `--!strict` for new Luau where compatible; use bounded/cancellable work and clean up player/character/instance lifetimes.

## 7. Current phase and verified status
This agreement does not duplicate the live Phase 0 matrix or current technical-debt statuses. Those change as evidence is added; use the designated records:
- [[03 Development/Phase Tracker|Phase Tracker]] — phase-level implementation and acceptance status.
- [[03 Development/01 Phase 0 - Foundation/00 Phase 0 Overview|Phase 0 Overview]] — Phase 0 acceptance criteria, evidence boundaries and batch relationships.
- [[03 Development/Dev Log|Dev Log]] — chronological engineering events and latest session evidence.
- [[03 Development/Technical Debt Register|Technical Debt Register]] — current findings, severity, status and next actions.
- [[Home]] — concise project dashboard; it is a summary, not the evidence source.

The last verified repository snapshot and historical E1–E3 evidence below remain historical. Do not use the old 159/0/11 run, old Phase 0 status table or old Studio process IDs as current state. The current recorded aggregate is 161 passed, 0 failed and 11 LIVE-ONLY skipped; consult the Phase Tracker and latest Dev Log for the complete current evidence and limitations.


## 8. Open decisions, conflicts and risks
- Current approved, deferred, rejected and open design states are maintained in [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]] and [[02 Game/06 Decisions and Governance/Decisions|Decisions]].
- Historical conflicts and superseded proposals are catalogued in [[02 Game/06 Decisions and Governance/Conflicts and Superseded|Conflicts and Superseded]]. Its historical rows are not pending owner questions unless explicitly re-opened by a dated decision.
- Current design risks are recorded in the Master Guide's risk section. The separate v0.3-derived Risk Register is historical reference material.
- Current engineering findings belong in [[03 Development/Technical Debt Register|Technical Debt Register]], not in this agreement.
- Never treat a stale OPEN, PROPOSED or DRAFT label in a historical note as an active blocker. Check the current authoritative record and its date.
- If two current authoritative sources conflict on an implementation-relevant rule, stop, report the exact conflict and ask the owner rather than silently choosing one.


## 9. Responsibilities and collaboration

- Owner is project director and final authority.
- Codex is the primary end-to-end engineering executor for an approved task. Its assigned scope may include architecture, code construction, repository edits, Rustudio operation when connected, debugging, tests, verification and documentation.
- ChatGPT is the independent reviewer/QA/oversight role; it should inspect Codex's work and identify defects, regressions, unsupported claims and missing tests. It must not concurrently write the same task.
- Claude may be assigned an independent architecture/design/code-review second opinion. Regular Claude access only is assumed.
- No account silently overrides another account's verified work. Do not claim an agent reviewed or verified something until it actually did.
- One active writer per task and one active Rustudio editor. Before any Studio write, confirm correct place, session, Team Create connectivity and approved scope.
- GitHub: `main` is the owner's Obsidian synchronization branch. AI-authored changes use a dedicated branch from current `main`. Present a reviewable PR. Do not merge, rebase onto main, force-push or delete branches without explicit owner approval.
- Codex's project role is not proof of actual GitHub collaborator rights or Rustudio access. Check the external account and connected tool session before relying on them.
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
Update it when any of these change, and record the date and evidence:
- A phase or system status changes with evidence.
- An owner decision moves from OPEN/PROPOSED/DRAFT to APPROVED, REJECTED or DEFERRED.
- A source changes (new repo commit, new guide version, new vault version).
- An authoritative conflict is resolved, narrowed or reopened.

**Mandatory decision-propagation procedure (owner instruction, 2026-12-27):** after every approved gameplay/content decision, update the sources that own the rule in the same documentation task. The normal sequence is:
1. Append a dated decision row to [[02 Game/06 Decisions and Governance/Decisions|Decisions]]. Never rewrite or renumber older decision history.
2. Update the consolidated [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]]. Preserve the version label unless the owner explicitly approves a new version; update the current sections, approved decisions and OPEN list.
3. Update the detailed working specification under [[02 Game/08 Game Field Directory/00 Game Field Directory|Game Field Directory]]. Update any affected System index, Content Registry, Economy, Technical Architecture or other subject-specific document.
4. Reconcile [[02 Game/06 Decisions and Governance/Conflicts and Superseded|Conflicts and Superseded]]. Close the resolved entry, split out remaining numeric/implementation blockers and mark superseded values accurately.
5. Update active work orders, plans, Phase Tracker and Dev Log where the decision affects current work or execution order. Update Script Registry/evidence only when implementation or verification changed.
6. Re-fetch and cross-check each edited document, update backlinks/source references and verify the owner-approved rule is identical across the applicable sources.

Do not delete historical reports, simulations, or dated approvals merely because assumptions changed. Mark them HISTORICAL / SUPERSEDED and explain which decision supersedes them. Remove/archive a file only when it is confirmed to be a duplicate or obsolete working document and its useful evidence/provenance has been preserved. Never leave obsolete OPEN/DRAFT text looking like the active status.

Rule (owner instruction, 2026-12-12): never overwrite historical findings. Add the new fact as a dated note or new row that cites an evidence-log entry, and mark the old statement as superseded or corrected rather than deleting it. Add a row to the revision history for each edit. Do not copy the Master Guide or the vault into this file. Point to them.

## 13. Verification protocol before every significant task
This file is the primary shared process agreement, not the design authority or proof of implementation.
1. Read [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]] for design rules, then [[02 Game/06 Decisions and Governance/Decisions|Decisions]] for approved decisions and the current dated decision tail. Read [[03 Development/Phase Tracker|Phase Tracker]], [[03 Development/01 Phase 0 - Foundation/00 Phase 0 Overview|Phase 0 Overview]] and the latest [[03 Development/Dev Log|Dev Log]] entry for implementation status and evidence. Read [[02 Game/06 Decisions and Governance/Conflicts and Superseded|Conflicts and Superseded]] for historical conflict context. Check the current `main` head before relying on any repo snapshot. Do not rely on the historical `a4399ef` head or assume command-line Git is available. If GitHub access is unavailable, state that the source check is blocked and request current files or a verified snapshot.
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
- [[02 Game/06 Decisions and Governance/Decisions|Decisions]] and [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]] for design items that remain OPEN or DEFERRED.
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
