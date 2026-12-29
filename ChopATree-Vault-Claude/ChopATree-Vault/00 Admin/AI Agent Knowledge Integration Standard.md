---
title: AI Agent Knowledge Integration Standard
tags: [ai, engineering, production, external-knowledge]
created: 2026-12-25
updated: 2026-12-25
status: active-guidance
---

# AI Agent Knowledge Integration Standard

## Purpose

This document defines how ChatGPT, Claude and other approved agents use external Roblox-development knowledge while working on Steal a Stump. It captures project-relevant methods as original project guidance. It is not a copy or replacement of any external vault.

## External reference library

The owner supplied a Dropbox root containing four folders: AI Agent Knowledge, AI Agent Skills, AI Agent Vault and Complete Agent Optimization.

[Open the owner-provided Dropbox folder](https://www.dropbox.com/scl/fo/2i2s8wk3r6hdmb371pn2n/APDoeh2SPNR3D-6W8lInv4s?rlkey=248leeo603cobtx72pc8uz9id&st=pwysyp9v&dl=0).

The shared folder is the source location. Agents should consult original material when a task needs deeper detail. This document is a project-specific operating layer, not a claim that every source file has been fully read or permanently memorized.

### Copyright and reuse boundary

The supplied LihFolk Vault V2 licence permits reading and using knowledge and code in the owner's own games, but prohibits redistributing its notes, vault, plugin, skills or substantial parts as another knowledge base or skill pack without written permission. Therefore:

- Do not bulk-copy, mirror, republish or repackage the external vault, skills, benchmark files, plugin, or asset pack into this repository.
- Do not remove or obscure source copyright/licence notices.
- Apply general methods learned from the material by writing original Steal a Stump-specific rules, checklists, tests and implementation.
- Short quotations require attribution to **LihFolk Vault V2** and a source link. Prefer paraphrase and original project-specific wording.
- Assets have a separate licence. Read the exact asset-pack terms before using, modifying, uploading or redistributing any asset. Use inside the finished game is not the same as redistributing the asset pack.
- If the owner obtains written permission for broader redistribution, record its scope and evidence before changing this boundary.

## Source hierarchy

External reference material never overrides project authority. Resolve conflicts in this order:

1. Latest explicit owner instruction and approval.
2. Nugget Concept Master Guide v1.5 and approved decisions.
3. Current project operating rules and engineering standards.
4. Current Roblox place, scripts, Config, runtime and test evidence.
5. Phase Tracker, Dev Log, test reports and recovery records.
6. External learning libraries and their examples.
7. General AI model knowledge.

A reference library can suggest a safer implementation or identify a missing test. It cannot silently change game design, monetization, economy values, scope or production state.

## Trust labels and evidence discipline

Keep these categories separate in every meaningful technical report:

- **Official platform fact:** verified against current Roblox Creator documentation or API reference. Include the verification date where it may change.
- **Project evidence:** observed in the current repository, Rustudio, Studio Output, test run or approved live test. Name the exact environment and evidence.
- **Measured reference:** measured in an external example project; useful evidence, but not automatically a Steal a Stump result.
- **Engineering recommendation:** reasoned advice or a rule of thumb, not a platform guarantee.
- **Unverified / disputed:** incomplete, conflicting, dated or not independently confirmed.

A test status must be PASS, FAIL, PARTIAL, SKIP or UNVERIFIED. Never convert missing evidence or skipped tests into passes.

## Required task workflow

For a substantive task, the agent must:

1. Identify the requested outcome and current project phase.
2. Read the active design authority, relevant decisions, current implementation and latest evidence.
3. Search the external library for the specific topic. Prefer the smallest useful set of source documents; do not indiscriminately load the entire vault into context.
4. Record source titles/paths used and any dated or disputed claims.
5. Separate design requirements from current implementation and verification.
6. Explain the root cause and smallest safe plan before changing code or assets.
7. Obtain approval where project rules require it.
8. Make one coherent, reviewable change set; avoid overlapping writers.
9. Test at the correct level (MOCK, STUDIO or LIVE), then inspect fresh Output/runtime evidence.
10. Report exact changes, test evidence, limitations, risks, save/publish state and next gate.

For read-only requests, stop after inspection and reporting. Do not turn a request to check, review or keep up with another agent into permission to edit.

## Shared-state and agent coordination

- One active writer per task and one AI editing the live Rustudio place at a time.
- Agree on task owner, target branch/place, affected files and handoff state before parallel work.
- Do not overwrite another agent's uncommitted or in-progress changes.
- Before saving a shared place, compare local scripts with the latest approved repository/agent work and confirm what the save will persist.
- Use small, reversible changes and backups for high-risk operations.
- Keep GitHub as the shared project record; do not claim Obsidian sync unless verified.

## Engineering principles to apply

### Server authority and trust boundaries

The server owns currency, inventory, progression, rewards, purchases, ownership, tree state and saved profiles. Clients express intent and render presentation. Validate every client-controlled input for identity, type, range, ownership, distance, current game state, permissions and request rate. Derive prices, rewards, damage and outcomes on the server.

Treat remotes, prompts, ClickDetectors, Touched events, network-owned physics and replicated state as trust boundaries. Never treat a client-side check as security.

### Data integrity

- Maintain one authoritative writer for each player profile.
- Distinguish load success with no record from load failure and session lock.
- Never save defaults over data after a failed load.
- Use bounded retries with backoff, explicit session ownership, schema migrations and recovery evidence.
- Make purchases and reward grants idempotent: the same receipt/reward identifier cannot grant twice.
- Keep receipt processing centralized and acknowledge a purchase only after durable grant recording.
- Test with isolated mock/development stores, never production player keys.

### Concurrency and lifecycle

Assume requests can overlap, players can leave during yielding work, servers can shut down, retries can repeat, and two servers can contend for a profile. Protect state transitions and make operations safe to retry. Do not rely on undocumented callback ordering or a single timing delay as a guarantee.

### Debugging

Reproduce before fixing. Record starting state, steps, expected result, actual result and frequency. Read the first relevant Output error and full stack. Trace the earliest incorrect state/value, inspect both client and server, isolate on a copy, and change only after stating the cause. Do not mask defects with arbitrary waits, broad pcall wrappers or weakened validation. Verify under at least the original reproduction conditions and leave a regression test or diagnostic guard.

### Performance and mobile quality

Measure on a real target mobile device where possible. Identify whether the bottleneck is client rendering, scripts, physics, memory, network, UI or loading. Measure before and after; optimize the largest measured cost first. Track instance count, mesh/material/texture load, draw calls, memory growth, network fan-out, join time and worst-frame duration. Do not treat desktop or Studio performance as proof of low-end mobile performance.

### UI and accessibility

Design for touch first, safe areas, readable text, clear interaction states, responsive layouts and interruptions. Use input APIs appropriate to Roblox UI and test on real devices. Do not make critical information depend on colour alone. Keep UI presentation separate from authoritative game state.

### Art, rigging, animation and asset integration

The owner authorizes AI assistance across modelling, rigging, Blender asset creation, animation, VFX, SFX and integration. For each asset, define its gameplay purpose, style, target camera distance, scale, pivot, collision, material/texture budget, rig type, animation needs and mobile cost before production.

- Build and review silhouette/readability before detail.
- Choose static, segmented, skinned or Motor6D/Bone rigs based on actual deformation needs.
- Preserve stable rig names and hierarchy when required by the animation pipeline.
- Apply and verify transforms, scale, orientation, origin and pivots before export.
- Use simple collision geometry; decorative meshes should not create unnecessary physics work.
- Keep gameplay state server-authoritative. Animation markers, VFX and sounds may signal presentation timing but must not award currency, decide damage or authorize a state transition.
- Separate effect layers when they need independent animation or culling.
- Pool or batch repeated effects; avoid unbounded per-object tweens and per-frame loops.
- Inspect imports in the target place: hierarchy, scale, pivot, materials, collision, anchoring, placement, streaming and mobile performance.
- A successful export/import is not proof that the asset is production-ready.

### Quality and independent review

Use explicit acceptance criteria for each system or asset. Review high-impact work independently; do not let the author be the only quality judge. A numerical quality score is useful only when its rubric, hard gates, reviewer independence and evidence are recorded. A score cannot replace functionality, security, mobile testing or owner approval.

## Project-specific application

For Steal a Stump, external methods must preserve:

- The server-authoritative economy and player profile architecture.
- The six-plot/lobby/six-biome scope and current approved game rules.
- The distinction between design intent, implemented code and verified behaviour.
- Isolated test place and development DataStore namespaces.
- The mobile-only Rustudio workflow.
- Owner approval gates for architecture, destructive changes, saving/publishing, production configuration/data, monetization and spending.
- The current owner-approved task priority. A library workflow does not authorize a task that the current project work order has prohibited.

## Known limitations of the source package

- The source material states that many platform facts are dated October 2026. Verify current API names, engine limits, Creator policies, monetization rules and Studio capabilities before relying on them.
- External example-project measurements are not Steal a Stump benchmarks.
- The external vault itself lists disputed or unverified facts. Read its open-question records before using a contested number.
- Tooling written for Claude Code, shell, Python, local filesystem or desktop Studio is not automatically available in regular Claude, ChatGPT or Android Rustudio.
- An instruction file or skill description does not prove the corresponding plugin or skill is installed or executable.

## Audit status

This integration document is a project-specific synthesis, not a completion certificate for the Dropbox library. The four-folder inventory and reviewed subsets must be tracked separately. Do not claim every file, asset, script or skill has been fully read, executed, imported or tested until that work is evidenced.

## Source attribution

Primary external reference: **LihFolk Vault V2**, supplied by the owner through Dropbox under its included LICENSE.md. The owner-provided Dropbox folder is the source location linked above. This document contains original Steal a Stump process rules and paraphrased engineering lessons; it does not reproduce the external vault or plugin.


## 10. Static-analysis and agent-hook limits

A source scanner or AI post-edit hook is a review aid, not a security gate or correctness proof.

When evaluating a scanner, record:
- Which files and tools trigger it.
- Whether it runs before or after the edit.
- Whether it can prevent the edit, merely report it, or mutate the source.
- Which patterns/rules it checks and which languages/runtime contexts it skips.
- Whether it uses a parser/type checker or approximate lexical/regex rules.
- How it handles intentional deprecated examples, vendored code, comments, generated code and known false positives.
- Whether its Windows and POSIX engines agree on the same fixtures.
- What tests were actually run and on which versions.

For the supplied Complete Agent Optimization hook specifically:
- It is registered as a PostToolUse hook for Write/Edit/MultiEdit.
- Its decision: block response is returned after the file operation succeeded; the hook README explicitly says it does not undo that operation. It sends the reason back to the agent for the next corrective step.
- It checks a small set of heuristic patterns (17 rules in the inspected TSV), such as deprecated scheduler calls, visible remote type checks, DataStore protection, receipt patterns, client-owned currency writes, unbounded loops and connection leaks.
- The POSIX AWK and PowerShell implementations are intended to match, with a separate parity test script. They were not executed during the Dropbox audit.
- It is not a full Luau parser/type checker, security verifier, unit test or runtime test. It can miss validation hidden in helpers and can flag safe code.

For Steal a Stump, a static finding must be investigated in its full call path and dependencies before changing code. A clean scan never replaces typed boundary validation, code review, isolated testing or runtime evidence.


## Current project-specific standards added from the reference audit

The following original Steal a Stump documents are the operational outputs of the audit. Agents should consult the relevant standard before planning or reviewing a related change:

- [[Luau Architecture and Runtime Reliability Standard]] — module layout, strict typing, event/task cleanup, yielding, serialization and performance discipline.
- [[Data Security and Multiplayer Verification Standard]] — remote contracts, server authority, idempotency, profile sessions, receipts, migrations, recovery, leaderboards, privacy and fair enforcement.
- [[Gameplay Systems and Economy Engineering Standard]] — inventory, currency, progression, RNG, zones, interactions, carries, movement and timed systems.
- [[Performance and Verification Standard]] — profiling, mobile budgets, streaming, network, deterministic tests, soak testing and evidence status.
- [[Mobile UI and Player Experience Standard]] — HUD ownership, touch layouts, accessibility, notifications, inventory lists, localization and motion.
- [[3D Asset VFX Audio and Mobile Integration Standard]] — imported asset validation, collision, rigs, materials, VFX/audio and mobile performance.
- [[Mobile Rustudio Change Safety Standard]] — mobile capability checks, shared-place safety, save/publish distinctions and isolated testing.
- [[Animation and Rig Integration Standard]] — rig inventory, animation ownership, import and verification requirements.

These are project-specific syntheses, not a 1:1 mirror of the external Dropbox library. The Dropbox source remains available through the owner's supplied shared folder for deeper task-specific reading. Audit status is recorded separately and must not be described as complete while any source category or binary asset remains unreviewed.

## Audit discipline

For every source group, report separately: inventory/listing, fetched, TL;DR/outline reviewed, full-text sections deeply reviewed, binary inspected, code executed, imported into Roblox, and runtime-tested. A fetch does not mean the entire source was understood; a source review does not mean the feature was implemented; a commit does not mean a PR was merged.
