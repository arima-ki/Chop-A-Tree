---
title: AI Engineering Retrieval Map
tags: [ai, retrieval, workflow, roblox, engineering]
created: 2026-12-25
updated: 2026-12-25
status: active
---

# AI Engineering Retrieval Map

## First rule

Do not start coding from memory alone. Identify the system and retrieve the matching project decisions, current implementation, tests and engineering standard. This map is a routing aid, not a substitute for inspecting source code.

## Task routing

| Task / symptom | Read first | Then inspect |
|---|---|---|
| New gameplay system | AI Agent Task and Handoff Protocol; Roblox Engineering Field Manual; Luau Architecture and Runtime Reliability Standard | Master Guide, Approved Decisions, similar existing service, remote inventory |
| RemoteEvent / exploit concern | Data Security and Multiplayer Verification Standard; Roblox Engineering Field Manual | Remote caller, payload, server validator, rate limits, affected state |
| Coins / prices / upgrades | Economy Simulation and Progression Analysis Standard; Roblox Engineering Field Manual | Approved economy values, income/faucet/sink model, transaction service, analytics |
| Inventory / item duplication | Roblox Engineering Field Manual | Profile schema, inventory service, all mutation paths, idempotency, lifecycle |
| DataStore / lost progress | Roblox Runtime and Data Safety Standard; Roblox Engineering Field Manual | Profile writer, lock token, load states, migrations, autosave, shutdown, recovery |
| Developer product / receipt | Roblox Engineering Field Manual | Single ProcessReceipt owner, PurchaseId handling, durable grant, isolated test path |
| RNG / eggs / drops | Roblox Engineering Field Manual | Approved reward table, server RNG, odds display, luck caps, test seed |
| Tree / stump / hauling | Master Guide; Approved Decisions; Roblox Engineering Field Manual | State machine, ownership transitions, range, death/disconnect, expiry, replication |
| Physics / hit detection | Roblox Engineering Field Manual | Server-observed positions, raycast/query filters, network ownership, collision groups |
| Mobile performance | Mobile UI and Release Verification Standard; Roblox Engineering Field Manual | Target-device evidence, rendering, physics, memory, network, join spikes |
| UI / touch controls | Mobile UI and Player Experience Standard | Safe areas, touch targets, responsive layout, state feedback, accessibility |
| World/map/biome work | Six Biome Worldbuilding and Art Direction Workflow; 3D Asset VFX Audio and Mobile Integration Standard | Hierarchy, scale, pivot, rig type, animation ownership, import/runtime evidence |
| VFX / SFX | 3D Asset VFX Audio and Mobile Integration Standard; Animation and Rig Integration Standard | Pooling need, overdraw, replication, accessibility, audio mix, mobile budget |
| Bug / regression | AI Production Quality Gates; Roblox Engineering Field Manual; Luau Architecture and Runtime Reliability Standard | Reproduction, earliest wrong state, recent diff, regression test, fresh Output |
| Release / production change | Phase Tracker, QA evidence, release checklist | All required test categories, rollback, owner approval |

## Mandatory task packet

Before an agent edits a meaningful system, it should state:

1. Goal and acceptance criteria.
2. Relevant approved design sources.
3. Current implementation and exact file paths.
4. Ownership boundaries and remote/data dependencies.
5. Assumptions and unresolved decisions.
6. Smallest safe implementation plan.
7. Risks and rollback/recovery path.
8. MOCK/STUDIO/LIVE tests required.

For low-risk, tightly scoped work, this can be concise. Architecture, persistence, economy, security and production work needs a full plan.

## Agent handoff format

- **Task:** one-sentence objective.
- **Source authority:** exact guide/decision and implementation paths.
- **Current state:** what exists and what is verified.
- **Changes:** exact files and behavior changed.
- **Tests:** test type, steps, evidence and PASS/FAIL/PARTIAL/SKIP/UNVERIFIED.
- **Risks:** remaining unknowns and rollback.
- **Git state:** branch, commit, PR, merge status.
- **Place state:** unsaved/local/synced/published/live, stated separately.

## Stop conditions

Stop and ask the owner before:
- Changing an approved game rule or economy value.
- Replacing a major architecture or data library.
- Deleting or overwriting assets/data.
- Touching production DataStores or live configuration.
- Publishing or changing the live experience.
- Spending Robux or external money.
- Proceeding when two agents may be editing the same system and ownership is unclear.

## Evidence discipline

A document reviewed is not an implementation. A script written is not a test. A passing mock is not a live platform test. A PR opened is not merged. A merge is not a published place update.

Use explicit evidence labels and never upgrade a status without new evidence.
