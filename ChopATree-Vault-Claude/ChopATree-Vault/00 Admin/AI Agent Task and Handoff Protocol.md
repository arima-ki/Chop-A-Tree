---
title: AI Agent Task and Handoff Protocol
tags: [ai, workflow, collaboration, qa]
created: 2026-12-25
updated: 2026-12-27
status: active-guidance
---

# AI Agent Task and Handoff Protocol

## 1. Task brief

Before substantive work, record:

- Objective and acceptance criteria.
- Current phase and authoritative design source.
- Task type: research, design, code, asset, test, documentation or release.
- Assigned agent and independent reviewer.
- Target repository branch and/or exact Rustudio place.
- Files, scripts, assets and systems likely to be affected.
- Required approvals and prohibited actions.
- Test level and evidence required.

Do not assume access to tools, accounts, local files, shell, Blender, desktop Studio or a connected service. Confirm access before promising execution.

## 2. Research and source selection

Use the project's source hierarchy first. Search the external reference library only for the task's relevant subject. For a narrow task, inspect the most relevant hub and source note; for a high-risk task, read the complete sections covering mistakes, validation and edge cases.

Keep source claims labelled. Recheck current Roblox platform facts against official documentation, particularly API names, deprecations, limits, policy, pricing and paid-random-item requirements.

A source example is a pattern to evaluate, not a production-ready drop-in. Check its assumptions against the current Steal a Stump architecture and Master Guide.

## 3. Implementation planning

Write the expected behaviour in this order:

1. Player action or game event.
2. Client request, if any.
3. Server validation and authorization.
4. Authoritative state transition.
5. Persistence and retry/idempotency behaviour.
6. Client presentation and feedback.
7. Failure paths and recovery.
8. Test cases and acceptance evidence.

For an asset task, use this sequence:

1. Gameplay purpose and required visual information.
2. Reference/style and silhouette.
3. Geometry, topology, materials and texture plan.
4. Rig and animation requirements, if any.
5. Scale, pivot, collision and export configuration.
6. Import and in-game validation.
7. Performance and mobile acceptance criteria.

Prefer the smallest change that satisfies acceptance criteria. Identify architecture changes separately and request owner approval before proceeding.

## 4. Code and data safeguards

- Do not trust client-supplied prices, balances, rewards, item ownership, damage or progression.
- Validate input type, finite numeric values, bounds, string length, instance ancestry, ownership, distance, permissions, current state and rate.
- Avoid yielding between a critical eligibility check and its state mutation unless the operation is explicitly designed for concurrency.
- Make retried operations idempotent.
- Use one profile writer and the approved profile/session system.
- Protect against load failure, lock contention, duplicate receipts, player departure, shutdown and partial writes.
- Keep test profiles and development keys isolated from production.
- Never clear data as a debugging shortcut.

## 5. Asset safeguards

- Do not overwrite source assets. Work on a copy or a new version.
- Keep source files and export files traceable to their source and tool version.
- Check licences before using external models, textures, sounds, animations or code.
- Avoid hidden dependencies on asset IDs that the owner does not control.
- Test collision separately from visual geometry.
- Verify pivots and scale with actual player interaction, not only the modelling viewport.
- Consider repeated instances, streaming, draw calls, texture memory and low-end device load.
- Do not let animation/VFX/SFX determine authoritative gameplay results.
- Preserve approved visual direction; ask before introducing a major art-style change.

## 6. Test planning

Declare the test class:

- **MOCK:** fake services/dependencies and isolated pure logic.
- **STUDIO:** real Roblox instances/services in Studio or Rustudio, normally with development-only data.
- **LIVE:** published server/platform service behaviour.

For each test, state setup, action, expected result, observed result and evidence. Mark PASS, FAIL, PARTIAL, SKIP or UNVERIFIED. A MOCK pass does not prove DataStore persistence, cross-server contention, MarketplaceService receipts, analytics delivery or live mobile performance.

For performance work, capture a baseline and post-change measurement on the target device. For asset work, verify the asset in the game at intended camera distance and under mobile quality settings.

## 6A. Owner-decision documentation propagation

When the owner approves or rejects a gameplay/content decision, do not leave it only in chat or a development log. In the same documentation task:
1. Append a dated decision row to the canonical Decisions record.
2. Update the relevant rule/value in Master Guide v1.5.
3. Update the corresponding detailed field specification and affected Systems, Content Registry, Economy, or Technical Architecture documents.
4. Resolve or narrow the relevant row in Conflicts and Superseded.
5. Update active work orders, Phase Tracker and Dev Log when priorities, implementation scope or acceptance criteria change.
6. Re-fetch and cross-check all edited files for consistent wording, numbers, authority and OPEN status.

Preserve historical reports, models and decision rows. Mark superseded assumptions as HISTORICAL / SUPERSEDED rather than deleting useful evidence. The Master Guide remains the consolidated authority; field specs are detailed working sources. Do not claim implementation or verification from a documentation decision.

## 7. Handoff

The completing agent reports:

- Summary of what changed or was inspected.
- Exact repository paths, script paths, asset paths and branch/commit/PR.
- Design assumptions and unresolved decisions.
- Test type, count, results and evidence.
- What was not tested.
- Current save, sync, publish and live state.
- Risks, rollback method and next approval gate.
- External reference titles/paths used.

The receiving agent independently checks changed files and relevant evidence before continuing. It must not infer completion from a handoff statement alone.

## 8. Stop conditions

Stop and ask the owner when:

- A proposed change contradicts the Master Guide or an approved decision.
- Required values are missing or ambiguous.
- A change would alter monetization, economy, player data, production configuration, architecture or project scope.
- A destructive asset/script operation lacks a verified backup.
- The requested action requires an unavailable tool or unsupported desktop workflow.
- A source licence does not permit the requested redistribution.
- Evidence is insufficient to claim success.

## 9. Shared-place coordination

Only one AI should edit the live Rustudio place at a time. Before saving, inspect active local changes and compare them with the latest approved agent/repository work. If ownership of current edits is unclear, do not save, revert or publish. Record the uncertainty and request coordination.

The project director retains final authority. This protocol grants no independent permission to publish, spend Robux, change production data/configuration or make destructive changes.


## 10. Shared-place ownership and stale-edit protection

- Maintain a written ownership map for active work: agent, place/branch, path or asset area, task, start time, status and handoff. One writer owns each module/GUI/map zone/asset family.
- Before each edit, read the current source again. If the current source no longer matches the version used for the planned patch, stop and rebase the change; never replace a newer edit with stale content.
- If batch work is split among agents, each item receives a claim with owner, claimed time, status and expiry. Re-read the claim after writing it to verify that no other agent claimed the same item.
- Play mode is a single-holder lock. The holder announces the test, does not let another agent stop the session, and records the exact test result before releasing it.
- Backups belong in version control or an external dated backup location, not inside the running game hierarchy where old scripts can be mistaken for live code.
- After Studio crash/recovery/restart, verify the exact place, version and local changes before continuing. Do not assume the newest autosave/recovery copy contains every recent edit.
- For Studio automation, use bounded paginated operations, avoid pathological pattern matching, compile-check generated source before writing, and abort if source changes between read and write.
- Use short, searchable change markers or commit/log references during collaborative work; remove temporary markers only during an explicit cleanup pass.

These steps are required for coordination in the shared Rustudio workflow. They do not override the owner approval gates for saving, publishing or destructive operations.

## 11. Player-data reset safety

A data reset is a destructive operation and requires a separate owner-approved recovery plan. Before any reset:
- Inspect every current and legacy store/key path from the current code.
- Confirm the player is offline from all active servers and the session lock is released.
- Capture a backup of the exact current records and their versions.
- Leave processed-purchase/receipt idempotency records intact unless a verified support case and approved recovery procedure says otherwise.
- Treat ordered leaderboard stores and any secondary inventories/entitlements separately.
- Verify the next load path cannot rehydrate old data from a legacy key.
- Log exactly which stores/keys were touched and verify a fresh join.

No production or live test data is to be reset as a debugging shortcut. Use isolated mock/development test data for routine tests.


## 12. Bug reproduction and debugging evidence

Before changing code for a bug, create a compact reproduction record:

- Test environment: MOCK, STUDIO or LIVE; exact place/universe and version where relevant.
- Starting state: profile fixture, character state, plot/biome, device, player count, network latency, streaming and relevant flags.
- Steps: numbered actions that another tester can repeat.
- Expected result and actual result.
- Frequency: attempts versus failures (for example, 3 failures in 10 attempts), not just “sometimes”.
- First incorrect value/state found; distinguish the visible symptom from the earliest known cause.
- Side: SERVER, CLIENT or BOTH. Inspect both views when replication or UI state is involved.
- Evidence: Output/stack trace, screenshots, runtime state, relevant profile fixture and build/commit.

Debugging sequence:

1. Reproduce on an isolated copy or test place; do not bisect or disable systems in the active shared place.
2. Read the first relevant error and trace. Identify the nil/invalid expression and the caller that supplied it.
3. Trace backward from the symptom to the first wrong value or state transition.
4. List every yield, remote, deferred signal, streaming dependency and lifecycle transition between cause and symptom.
5. Increase reproduction frequency safely with controlled latency, additional test clients, seeded RNG, bounded injected delays or mock service failures.
6. Reduce the code/data scope only in a copy, preserving dependencies and recording each change.
7. Implement the smallest fix, then rerun the original repro conditions and a regression test.
8. Inspect fresh Output on both server and client. Report any skipped or unverified conditions.

Do not “fix” load order with arbitrary sleeps. Connect lifecycle signals before enumerating existing objects, add an idempotent initialization guard, and re-check Player/Character identity after any yield. Do not use real player data, production keys or unapproved live diagnostics to make a repro faster.
