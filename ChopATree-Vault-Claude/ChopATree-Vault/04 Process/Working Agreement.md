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

## 1. Identity and purpose
- Chop A Tree is a Roblox game (placeholder title). PC and mobile, 8 players per server.
- Three Claude accounts work on this one production. Rev 1 and 2 of this file were written when this account was onboarding as "account #3"; the owner has since assigned it as **Claude #2: integration lead and Phase 0 closeout**. History is kept as written. Roles now:
  - Claude #1: primary production developer and technical lead (as reported by the owner).
  - Claude #2 (this account): keeps documentation and context synchronized across the accounts, independent QA, Phase 0 closeout.
  - Claude #3: additional developer and QA/review account; it ran the first expanded Phase 0 audit.
  - ChatGPT: technical reviewer, debugger, QA partner and Rustudio operator when connected and authorized.
- It does not start a new production and must not build a competing version.
- The owner has final authority over design, scope, priorities, monetization, DataStore, publishing.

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
| Current game design | Vault note [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide]] v1.1 | Current consolidated design authority |
| Historical concept source, master v0.3 (61 pp) | Project doc `nugget_concept.pdf` | Historical provenance; superseded by Master Guide v1.1 |
| Documentation vault | Repo `arima-ki/Chop-A-Tree` (resolves to `chop-a-tree`), branch `main`, path `ChopATree-Vault-Claude/ChopATree-Vault/` | Specs, decisions, logs. Not proof of implementation |
| Attached vault ZIP | Session attachment (12-12) | Identical to the repo copy on 12-12 except `01 About Me/Son.md`, which is absent from the repo |
| Engineering standards | Project docs `ro-engineer-SKILL.md`, `ro-engineer-support-pack.md` | Engineering references |
| Operating rules | Project instructions, `Chop_A_Tree_Claude_Usage_Context.md` | Process rules |
| Account memory export | Session attachment (12-12) | Historical continuity. Older than PDF v0.3 in several places |
| Live implementation | Rustudio place 99568640958553 | What exists now |
| Phase 0 static review (12-12) | Project doc `claude/phase0-static-review-2026-12-12.md` | Findings F1 to F8, static only (superseded in part by the closeout report) |
| Phase 0 closeout report (12-13) | Vault note `03 Development/01 Phase 0 - Foundation/10 Historical Closeout/Phase0-Closeout-Dec13.md` | Current Phase 0 evidence and acceptance matrix |
| Pre-repair backup | Repo `main`, commit `a4399ef`, folder `ChopATree Backup (Phase 0)/Backup-2026-12-13/` (Net, Data, Analytics, AnalyticsTests, DataTests, MANIFEST.md); a second older backup commit `be31202` is also reported | Rollback copies of the ORIGINAL files. Not the repaired code. Verified 12-13: sizes, SHA-256 and check hashes match the manifest. Never restore them over the repaired live scripts |

Naming: the vault's own notes say `arima-ki/ChopATree`, which is stale. The Project's GitHub sync source is `arima-ki/Chop-A-Tree`, branch `main`, filter `/ChopATree-Vault-Claude/`. Repo head seen during vault optimization: `e19dccad074b5f443a4187c4e1a72b1ece6a93f1` on `main`. Three Obsidian sync commits followed `a4399ef`; the prior Claude #2 branch was 1 commit ahead and 3 behind this main head, so it was not merged. A fresh optimization branch was created from this main head.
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
- Hook: race the server to rare and colossal trees, fight for the stump with bats, carry it through the lobby gate, plant it, and earn coins per second. Show off in the encyclopedia and on pedestals.
- Identity rule: the extraction and stump-theft loop is the product. A system that competes with it is cut or deferred.
- Loop: SEE, WANT, RACE, COMPETE, EXTRACT, SECURE, GROW, DISPLAY, UPGRADE, DISCOVER MORE.
- The historical v0.3 PDF's Systems tab is source provenance for the original S1–S20 breakdown. Current system intent is governed by [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide]] v1.1 and approved Decisions; use focused system notes for detail. The main system references are:
  - S1 Spectacle Director (one scheduler, one spectacle at a time)
  - S3 Chopping (stump owner = most damage among present players)
  - S4 Stump state machine (Standing, Dropped, Held, Stored)
  - S5 Bats (carrier-only hits, 3 s cooldown, 10 m fling)
  - S7 Seed machine (3 s per stump)
  - S8 Plots (8 fixed, free placement, no storage)
  - S10 Per-second tree income (lazy accrual, 8 h offline cap)
  - S11 Training and walk speed (cap 48)
  - S12 Speed products, S13 four shops, S14 totems, S15 weather, S16 encyclopedia
- Server start order is fixed (Data and Remotes tab): Loader, Config, Net, Data (ProfileStore), Analytics, ReceiptService, then EconomyService and the gameplay services. Tunables live only in Config.

## 6. Approved engineering principles
- Server-authoritative economy, grants, inventory, stumps and bats. The client sends intent only.
- Every remote goes through Net: sender, types, finite numbers (reject NaN and inf), bounds, ownership, legal state, distance, rate limit. Typed payloads do not replace runtime checks.
- Purchases: fixed prices, one receipt handler, grant idempotently with the PurchaseId saved first. Report granted only after the save is confirmed. Never grant from the client.
- Only two paid categories: Speed Developer Products and Coin Developer Products. No paid random outcomes. Purchased coins must not fund eggs or luck until the OPEN gate is decided.
- `--!strict` for new Luau. The `task` library, not legacy wait, spawn or delay. No `InvokeClient`. One Trove per player, cleaned on leave. No polling loops.
- Test with mock or isolated data only. `UseLiveStoreInStudio` stays `false`. Never use production profiles or DataStore keys.
- No new frameworks, ECS, pooling or abstractions without a measured need. Preserve working systems.

## 7. Current phase and verified status
Phase 0 (Foundation) is the only phase with implementation evidence. Column "Rev 1" is the 2026-12-12 audit result and is kept as history. Column "Update" adds later evidence.

| Item | Rev 1 status (2026-12-12) | Update (evidence ref) |
|---|---|---|
| Phase 0 modules present (Loader, Net, Data, Analytics, ReceiptService, Trove, ProfileStore package, Main entry) | IMPLEMENTED (presence only). Source not reviewed beyond Main | E2: all modules read except most of ProfileStore. E3: five repairs verified in the shared source; module startup confirmed in Output (init Net, Data, Analytics, ReceiptService; start ReceiptService) |
| Config module | IMPLEMENTED; `UseLiveStoreInStudio = false` (static check) | E2, E3: unchanged and still false; values match PDF v0.3 (static) and CoreTests |
| Phase 0 acceptance tests | UNVERIFIED. Header says disabled by default. Output log has no `[Phase0]` lines | E2: `Enabled = false` was confirmed then. By 12-13 the runner had been enabled for the repair work. **E3: fresh full run with Team Create connected, 159 passed, 0 failed, 11 skipped (Core 23/0/1, Net 54/0/2, Data 36/0/4, Analytics 28/0/2, Receipt 18/0/2). Runner set back to Enabled = false and synced.** MOCK and STUDIO PASS only; the 11 LIVE-ONLY are SKIP |
| Bad-remote rejection | UNVERIFIED | E3: PARTIAL (simulated through `Net.simulate`; real client `FireServer` path skipped) |
| Profile round-trip | UNVERIFIED | E3: PARTIAL (mock and in-memory only) |
| Second-server lock | UNVERIFIED | E3: UNVERIFIED (same-server "already loaded" on the mock only) |
| Analytics event | UNVERIFIED | E3: PARTIAL (wrapper and real service accept calls; dashboard delivery unproven) |
| Receipt idempotency | UNVERIFIED | E3: PARTIAL (fake environments; no real purchase) |
| `ReplicatedStorage.Remotes` | "Empty. No registered remotes observed" | CORRECTED in E2: empty is expected (Net creates remotes at runtime; nothing registers one yet). E3: 0 children in a server-only Run |
| Workspace game world (lobby, 8 plots, track, biomes, trees) | NOT IMPLEMENTED in live place | E3: unchanged (Terrain, Part, SpawnLocation, Camera only) |
| Client scripts (StarterPlayerScripts) | NOT IMPLEMENTED | E2: unchanged (empty); not rechecked in E3 |
| Phases 1 to 6 | NOT STARTED | E3: unchanged. Phase 0 exit ("all acceptance tests pass") is NOT MET |

Phase 0 overall (E3): **Studio-verified, live acceptance outstanding.**

Asset note: ServerStorage holds 1,119 parked MeshParts in `OriginStack_Parked`, including tiers 7 to 10. Launch scope is six tiers, and biomes 7 and up are Won't. Asset compliance also expects `_AssetStaging` and `_AssetQuarantine`, which are not present. The owner needs to confirm what this stash is for (still open at E3). ServerStorage also holds `Phase0Backup_20261213_ResumeAudit` with two empty folders (Server, Shared): not a backup (E3).

## 8. Open decisions, conflicts and risks
Blocking decisions (owner, from PDF Decisions and Risks section 5). All still OPEN; Phase 0 closeout does not resolve them:
1. Speed products: duration, expiry, stacking, upgrades, death, rejoin, server hop, permanence. PROPOSED defaults are in the PDF.
2. Coin packs: scaling rule and value-ladder fix (7 h for 200 R is worse value than 2 h for 50 R).
3. Mutation income multipliers: exact values (principle APPROVED, values PROPOSED).
4. Gate for eggs, pets and totem luck: split balance or earn-only (OPEN). Verify against Roblox paid-random-item policy.

Non-blocking OPEN items: Bloodmoon limit rule, season length, plot starting size and expansion, plaza purpose, flag signs, Colossal share, storage cap, scripted rival, hero tree, map changes, team roles and timeline, and whether the earned Run Multiplier ceiling (x6) should drop below the paid ceiling (x8).

Conflicts that need owner confirmation (older notes vs PDF v0.3):
- Bats: older notes allow hits on any player. PDF: carriers only, any tier (APPROVED).
- Purple stand: older notes say Egg shop. PDF: Robux Shop (confirmed). No Egg shop.
- Walk speed cap: older notes say it should scale. PDF: 48.
- Encyclopedia name and terms ("Index", "tree" vs "species"), size names, and Celestial vs Colossal mutation naming.
- Rankings (S17), scripted first Greedmark encounter, and cut-order list: rejected in older notes, PROPOSED in PDF.
- Weather values: superseded table in older notes. PDF D15 is APPROVED (x4, x7, x2, x1.5; Bloodmoon 20% per hour).
- Owner map in the live place: the PDF's approved owner map is not in Workspace. Its location is unknown (still open at E3).
- Historical E3 observation: at the time of the closeout, the old Home and Phase Tracker were stale. The vault optimization branch now updates Home, Phase Tracker and Dev Log with the closeout evidence. Do not repeat the old stale-status warning as current.

Phase 0 engineering findings. Original static review IDs F1 to F8 (12-12), with status at E3. All changes need owner approval except the five repairs already approved:
| ID | Status at E3 |
|---|---|
| F1 `Phase0Tests` had no Studio guard and zeroed a player's coins | RESOLVED in the shared source: the runner asserts Studio only and refuses if `UseLiveStoreInStudio` is true. DataTests still sets the test player's coins to 7 then 0, but only on the in-memory mock store. Runner is now disabled |
| F2 Rate-limited calls count as strikes (about 13 lag stalls in 60 s would kick a SwingAxe user) | OPEN, unchanged (Medium) |
| F3 Production store name `PlayerData` used even when the flag flips | OPEN (Medium) |
| F4 Tests mock-only and untagged | RESOLVED for tagging and structure: every test is tagged MOCK, STUDIO or LIVE-ONLY and split by module; 11 LIVE-ONLY skips listed |
| F5 Receipt grant atomicity not enforced | OPEN (Low now) |
| F6 Analytics enum and ordering | PARTLY RESOLVED: progression enum and economy order fixed. Still open: Hub transaction names not mapped, no validation of amount, ending balance or progression path characters |
| F7 Rate limits and thresholds visible to clients | OPEN (Low) |
| F8 `Reconcile()` before `migrate()` | OPEN (Low) |
| N1 `saveConfirmed` leaks connections if `profile:Save()` throws | NEW, OPEN (Low) |
| N2 Test modules ship in the place under `ServerScriptService.Server.Tests` | NEW, OPEN (Low, owner decision) |
| N3 Empty `Phase0Backup_20261213_ResumeAudit` folder in ServerStorage | NEW, left in place (needs owner OK to delete) |

Top risks (PDF Risk Register): R2 passive income makes play optional; R3 late-game sink gap; R7 Greedmark harassment or low population; R8 spectacle too heavy for phones; R9 scope too big for four developers; R11 exploit surface; R12 receipt or data loss.

Rejected or deferred (do not build): tree heart, newcomer shield, prestige, Robux plot-steal, sprinklers, treadmills, Upgrade shop, Sell Stand, fruit economy, aging trees, gamepasses, subscriptions, paid RNG and luck, paid growth or processing skips. Deferred: eggs and pets, World Tree Siege, Golden Tree Rush, seasons beyond the framework, species behaviors, Corrupted mutation.

## 9. Responsibilities and collaboration
- Claude #2: integration and QA continuity, test design and verification, documentation, and ordinary reversible engineering changes inside approved scope. Claude #2 asks first for architectural changes, replacing a working system, and anything in section 10's approval list.
- Claude #1 is the primary development lead; Claude #3 is an additional developer and reviewer; ChatGPT reviews and operates Rustudio when authorized. No account silently overrides another account's verified work. Do not claim another assistant reviewed or verified something until it actually did.
- Accounts cannot see each other's chats or memory. This file, the report docs and the vault are the continuity mechanism; each account adds dated entries, not rewrites.
- Before any write to the live place: single active editor, `team_create_status` clean, `session_info` checked, change recorded.
- GitHub: a push-access request succeeded for this session on 2026-12-13, but the owner's Obsidian sync commits to `main` continuously. Put vault edits on a separate branch for the owner to merge. Never push to `main` over the owner's sync without the owner's go-ahead.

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
- A conflict in section 8 is resolved.

Rule (owner instruction, 2026-12-12): never overwrite historical findings. Add the new fact as a dated note or new row that cites an evidence-log entry, and mark the old statement as superseded or corrected rather than deleting it. Add a row to the revision history for each edit. Do not copy the Master Guide or the vault into this file. Point to them.

## 13. Verification protocol before every significant task
Owner instruction: treat this file as the primary reference but not as proof of current implementation.
1. Check the current `main` head in the connected GitHub integration or the GitHub interface available in that session. Fetch and read Decisions, Conflicts and Superseded, Phase Tracker and Dev Log when `main` has advanced. Do not rely on the historical `a4399ef` head or assume command-line Git is available. If GitHub access is unavailable, state that the source check is blocked and request current files or a verified snapshot.
2. Inspect the live Rustudio place whenever implementation status matters: `session_info`, `team_create_status`, then `get_tree`, `get_source`, `get_properties`, `read_output` as needed. Read-only unless the owner authorizes a write.
3. If anything differs from this file, tell the owner, then record it here as a new evidence-log entry with the old statement left in place and marked.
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

## 15. Pending items (as of rev 4)
- Preserve the five repaired Phase 0 scripts from actual shared Studio source in a separate GitHub archive. This remains blocked until exact source bytes can be exported and fingerprinted; do not reconstruct them from this report.
- Owner approval and a safe isolated test design for live-only acceptance (non-production store name, second server, real test product, real client remote path). No publish, production DataStore use, or real purchase without approval.
- Owner decisions: location of the approved map; purpose of `OriginStack_Parked` (1,119 parts, T1 to T10); whether test modules should be excluded from release builds; whether to remove the empty `Phase0Backup_20261213_ResumeAudit` folders after re-inspection.
- Owner approval before modifying F2, F3, F5–F8, or N1–N3.
- The four blocking design decisions in section 8 remain OPEN.


## 16. GitHub and vault change control (rev 4)
- `main` is the owner's Obsidian synchronization branch. Treat it as owner-managed and continuously changing.
- Before an AI edit, read the latest `main` head and create a separate branch from that exact commit. Do not base new work on a stale branch when `main` has advanced.
- Keep the branch isolated. Do not merge, rebase onto main, force-push, or delete branches without the owner's explicit approval.
- After writing, verify every changed path, commit SHA, branch head, and compare result. State clearly if Obsidian has not yet synced the branch.
- The pre-repair Phase 0 backup is immutable rollback material. Never edit, rename, delete, or replace its contents during vault cleanup.
- Repaired Phase 0 source is a separate artifact. Archive only source exported from the current shared Studio scripts, with exact Studio paths, byte counts, newline counts, SHA-256, and a manifest. Verify the export against live source before calling it a repaired backup.
- If repaired source cannot be read from Studio or obtained as exact files, leave the archive marked BLOCKED / NOT AVAILABLE. Never reconstruct it from summaries or claim hashes without the bytes.
- Obsidian local state is not directly accessible to remote AI agents. GitHub reflects it only after a confirmed sync commit.
