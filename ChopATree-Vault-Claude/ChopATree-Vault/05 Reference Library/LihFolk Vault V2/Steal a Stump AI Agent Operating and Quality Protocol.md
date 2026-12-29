# Steal a Stump — AI Agent Operating and Quality Protocol

**Updated:** 2026-12-26  
**Applies to:** ChatGPT, regular Claude, GitHub, Dropbox reference integration, and Android Rustudio.  
**Authority:** Subordinate to the latest owner instructions, Nugget Concept Master Guide v1.5, Approved Decisions, current place/code/runtime evidence, and project engineering records.

## 1. Purpose

This protocol adapts the Dropbox library's knowledge-routing, code-review, testing and quality ideas to Steal a Stump's actual development environment.

The goal is not fast code generation. The goal is an **accepted result**: a change that matches approved design, fits existing architecture, passes appropriate checks, is integrated safely, and has recorded evidence.

The source Complete Agent Optimization package describes a Claude Code plugin with commands, agents and PostToolUse hooks. Those components are not automatically available in ChatGPT, regular Claude or Android Rustudio. The Dropbox AI Agent Skills root contains six empty category folders in the inspected snapshot. Readable skill companion documents in AI Agent Vault are guidance documents, not proof that executable skills are installed.

This protocol uses the principles without claiming unavailable runtime integration.

## 2. Authority and evidence

When sources disagree, use this order:

1. Latest explicit owner instruction or approval.
2. Nugget Concept Master Guide v1.5.
3. Latest Approved Decisions and decision records.
4. Current Roblox place, scripts, Config, remotes and fresh Rustudio runtime/output.
5. Current Phase Tracker, Dev Log, Script Registry and test evidence.
6. Engineering standards and this protocol.
7. Dropbox LihFolk Vault V2 / Complete Agent Optimization references.
8. General model knowledge and assumptions.

An external example cannot silently become a Steal a Stump design decision.

Keep these separate:

- **Design intent:** approved behaviour the game should have.
- **Implementation:** code/assets currently present.
- **Verification:** tests/runtime evidence that demonstrated behaviour.
- **Source reference:** information taken from Dropbox or another reference.
- **Inference:** reasoned conclusion not directly demonstrated.

### Test labels

- **MOCK:** isolated logic with fake dependencies.
- **STUDIO:** actual Roblox Instances/services in an isolated Studio test place.
- **LIVE:** published servers and real platform services.

### Result labels

- **PASS:** expected result demonstrated.
- **FAIL:** test ran and failed.
- **PARTIAL:** only some requirements demonstrated.
- **SKIP:** not run.
- **UNVERIFIED:** evidence insufficient.

A compile result is not a gameplay test. A MOCK persistence test does not prove actual DataStore, cross-server or purchase behaviour.

## 3. Retrieval-first research

Before meaningful work, search the reference library for the exact system, Roblox API, failure symptom or design problem.

1. Search by exact concept or note title.
2. Open the most relevant note, not an entire unrelated folder.
3. Read the trust/source label and TL;DR.
4. For high-risk work, read the full relevant section, especially **Common mistakes**, **Checklist**, and API contracts.
5. Follow linked notes where the first note points to deeper implementation detail.
6. Record the source note title and whether it was fully read, partially read or only indexed.
7. Verify dated API limits, platform policy and monetization facts against current official Roblox sources before implementation.

### Source routing

| Task | Start with |
|---|---|
| Remote security/client trust | Server Authority and Validation; Remote Abuse Patterns and Rate Limiting in Practice |
| Player data/migrations | DataStore Fundamentals; Session Locking and Profile Libraries; Saving Correctly - Autosave and BindToClose; Data Schema Design and Migrations |
| Purchases/receipts | Developer Products and ProcessReceipt; Purchase Data and Receipts; Economy Exploits - Dupes Races and Purchase Abuse |
| Inventory/pets/eggs | Tools and Inventory Systems; Saved Inventory End to End; Pet Hatching and Following End to End; Drop Tables Rarity and Pity Systems |
| Economy/balance | Economies and Currencies; Economy Inflation Sinks and Faucets Math; Progression Levels and Unlocks |
| Performance/mobile | Mobile and Low-End Optimization; Performance Fundamentals; MicroProfiler Guide; Network Performance |
| Animation/rigging | Animation Start Here; Animator Deep Dive; Animation Data from Blender to Roblox; Debugging Animation Problems |
| VFX/audio | VFX Design Playbook; VFX Performance Budgets and Culling; Sound Design for Games; The Audio API |
| Asset/map import | Exporting and Validating Models for Roblox; Modeling in Blender for Roblox; Collision and Physics Geometry; Art Budgets - Triangles Draw Calls Memory |
| Debugging | SYMPTOMS.md; The Debugging Method - Reproduce Isolate Bisect; Debugging Race Conditions and Yield Order |

Source labels mean different things:

- **Roblox docs:** official platform reference as of the note's stated date; still recheck current docs.
- **Measured:** measured in the source author's reference project, not in Steal a Stump.
- **Rule of thumb:** useful engineering judgement, not a platform guarantee.
- **Unverified:** requires further evidence.

## 4. Project preflight before editing

Do not start by copying a reference implementation into the game.

1. Confirm the exact place, universe, version and whether Rustudio has unsaved changes.
2. Read Master Guide v1.5 and relevant Approved Decisions.
3. Inspect current Config and profile schema.
4. Inspect Main/Loader start order and service initialization.
5. Find existing services, ModuleScripts, remotes and all callers of the proposed interface.
6. Trace profile ownership, autosave, session locking, PlayerRemoving, BindToClose and purchase receipts.
7. Read current tests and fresh Output. Identify disabled tests and their dependencies.
8. Compare design intent with code. Missing services remain absent; a plan is not implementation.
9. Identify production data, live configuration, monetization, publishing or destructive-asset risks.

Historical Script Registry entries and old audits must be refreshed before editing.

### Duplicate-system checks

Before adding a system, check whether the project already has:

- A player profile/DataStore writer.
- One purchase receipt entry point.
- A remote validation/rate-limit layer.
- Analytics wrapper.
- Trove/lifecycle cleanup utility.
- Shared Config owner.
- A service already performing the same work.

Do not create a second profile writer, receipt handler, remote framework or parallel service architecture.

## 5. Plan before implementation

For meaningful work, write a short plan containing:

- Objective and player-visible behaviour.
- Existing files/services to inspect or change.
- Client request and server decision contract.
- Profile/configuration fields affected.
- Dependencies and callers.
- Security and race conditions.
- Player lifecycle and failure paths.
- MOCK/STUDIO/LIVE test plan.
- Save/recovery plan.
- Any required owner approval.

Choose the smallest safe change that solves the verified problem. Preserve working systems and avoid unrelated refactors.

### Approval gates

Obtain explicit approval before:

- Publishing or releasing a Roblox place.
- Touching production player profiles or production DataStore keys.
- Changing live economy values, prices, products, monetization or live configuration.
- Spending Robux or other external money.
- Destructive or hard-to-reverse file/asset operations.
- Changing core design decisions not already delegated.

A local backup is not a publish. A GitHub PR is not a deployment. Code sync is not proof of runtime behaviour.

## 6. Implementation baseline

### Server authority

The client sends intent and displays results. The server validates and decides valuable or competitive outcomes.

Steal a Stump server-owned examples:

- Coins, income, prices, purchases and rewards.
- Axe ownership/equip, swing cadence and damage.
- Tree spawn identity, health, rarity and extraction result.
- Stump identity, lifecycle, carrier, stored ownership and theft.
- Egg ownership, hatch result, pet ownership and equip state.
- Permanent progression, temporary boost validity and cooldowns.

Never treat a client-supplied currency delta, price, damage, rarity, reward, ownership claim or cooldown completion as authority.

### Remote handler baseline

1. Cheap per-player rate limit.
2. Exact argument count and types.
3. Payload shape and size bounds.
4. Finite numeric values, integer requirements and allowed ranges.
5. Server-side item/target lookup.
6. Ownership, permission, distance, zone, line-of-sight and current-state checks.
7. Lock/idempotency for yielding or retryable flows.
8. Server-side state change.
9. Authoritative response to requesting client.
10. Bounded metrics for rejected/abusive requests.

Do not rely on client UI checks for security. Avoid expensive profile lookups or raycasts before the cheap rate limit.

### Economy transactions

For valuable operations, validate and apply the complete change in a non-yielding section:

- Resolve cost/reward from server Config.
- Check profile readiness, balance and ownership.
- Calculate the entire operation before changing state.
- Apply linked currency/item/progression changes together.
- Mark profile dirty through the existing persistence owner.
- Respond only with authoritative state.

If a flow must yield, use an explicit lock/in-flight state and idempotency. Duplicate requests must not spend or grant twice.

### Persistence

A failed profile load is not a new player. Do not create a blank save after a load failure. Keep loading, ready, locked, failed, releasing and released states distinct. Use the approved session-locking implementation and one writer. Never test against production player data.

An UpdateAsync transform must be non-yielding, deterministic from its inputs, and safe to run more than once. Do not grant rewards, fire remotes or perform external side effects inside it. Preserve required metadata/user IDs when the API contract requires it.

## 7. Static checks and tool compatibility

The source Luau checker is heuristic. It can flag patterns such as unprotected DataStore calls, weak remote validation, bad receipt returns, client currency writes and risky loops. It is not a full Luau parser, type checker, control-flow proof or security certification.

The source PostToolUse hook runs after a file write/edit and cannot undo the completed write. A clean hook result is not proof of safety.

Current environment facts:

- Dropbox and GitHub references are accessible through connectors.
- The six AI Agent Skills folders in Dropbox are empty.
- Complete Agent Optimization is described as a Claude Code plugin; regular Claude and ChatGPT cannot be assumed to execute its commands/hooks.
- No compatible mobile Rustudio integration of that hook has been installed or verified.
- Numerical quality-score rubrics referenced by the plugin have not been verified as installed in this environment. Do not claim a plugin score is active or award a quality number without the actual rubric and evidence.

Until a compatible checker is installed and tested, perform a documented manual static review. Use Rustudio's available compiler/test tools for actual compile/runtime evidence.

## 8. Verification ladder

### A. Static review

Inspect control flow, types, remotes, yields, cleanup, data ownership, error handling and dependencies. Static review does not prove execution.

### B. Compile

Compile every changed Luau module and direct dependency. Record exact files and results. Compilation does not prove required Instances exist or gameplay works.

### C. MOCK

Use fake dependencies for deterministic logic, malformed payloads, race conditions, state transitions, math, migrations and failures. MOCK does not prove actual Roblox persistence.

### D. STUDIO

Use the isolated test place and safe mock/test DataStore keys. Test actual Instances/remotes, Play lifecycle, respawn, join/leave, fresh Output and multiple clients. Confirm place identity before testing.

### E. LIVE

Only under a separately approved, narrowly scoped test plan. Never infer LIVE success from MOCK/STUDIO evidence.

Required Steal a Stump test themes include remote fuzzing, duplicate rewards, concurrent chop/pickup/delivery/purchase/hatch, stump carrier exclusivity, bat LOS and lobby safety, immunity, death/disconnect cleanup, load/save failures, migration, receipt idempotency, six-player contention and baseline Android performance.

## 9. Agent roles

| Role | Responsibility |
|---|---|
| Project director | Scope, priorities, design decisions and approvals |
| Claude (regular) | Architecture proposals, implementation drafts and independent reasoning; no assumed terminal/Claude Code runtime |
| ChatGPT | Current-source inspection, technical review, debugging, Rustudio operation when connected, focused fixes, tests and evidence |
| Dropbox mirror | Reference material, not project authority |
| GitHub vault | Shared project record and review history |
| Rustudio | Current Roblox place, code, compiler, Play/runtime and Output evidence |

Reviewers must challenge assumptions and verify current architecture. Do not blindly accept generated code or rewrite working systems without a demonstrated reason.

## 10. Evaluating tools and workflows

Measure **time to accepted result**, not time to first output.

For a future tool trial, select 8–12 real backlog tasks across difficulty. Write acceptance criteria before testing and compare against the current workflow.

Record setup/prompting, generation attempts, verification, fixes, integration, accepted-result rate, Roblox correctness, verification cost, action safety/recovery, privacy, licence/policy fit, cost predictability and exportability.

A fast draft that needs hours of cleanup may be slower overall. Reject tools that cannot produce usable results, lack clear rights for shipped output, or can make destructive changes without safeguards. No paid trial or spending without approval.

## 11. Work records and checkpoints

For each meaningful task, update the GitHub record with:

- Objective and approved scope.
- Source notes consulted and trust labels.
- Files changed and why.
- Decisions and unresolved questions.
- Compile and MOCK/STUDIO/LIVE results.
- Fresh Output/runtime evidence.
- Local save, GitHub commit, PR, sync and publication state.
- Risks and next step.

For long tool-heavy work, checkpoint after a bounded batch. A checkpoint should say what is confirmed, what remains, and the next bounded batch. Do not leave many tool operations running without user-visible progress.

Do not claim Obsidian sync, Dropbox-to-GitHub sync or runtime deployment without confirming evidence.

## 12. Completion report

For meaningful tasks, report:

1. Objective.
2. Sources and files actually inspected.
3. Exact changed paths and behaviour.
4. Separate compile, MOCK, STUDIO and LIVE evidence.
5. PASS/FAIL/PARTIAL/SKIP/UNVERIFIED state.
6. Risks and unresolved decisions.
7. Backup/recovery position.
8. One concrete next action.

Never make skipped tests appear passed or imply code is live because a PR exists.
