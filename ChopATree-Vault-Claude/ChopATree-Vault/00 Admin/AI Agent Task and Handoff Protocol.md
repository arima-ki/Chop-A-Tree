---
title: AI Agent Task and Handoff Protocol
tags: [ai, workflow, collaboration, qa]
created: 2026-12-25
updated: 2026-12-25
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

A source example is a pattern to evaluate, not a production-ready drop-in. Check its assumptions against the current Chop A Tree architecture and Master Guide.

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
