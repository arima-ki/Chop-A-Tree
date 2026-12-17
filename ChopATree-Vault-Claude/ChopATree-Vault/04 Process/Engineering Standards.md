---
title: Engineering Standards
tags:
  - process
  - engineering
  - roblox
created: 2026-12-12
source: ro-engineer skill and support pack
---

# Engineering Standards

> **Design authority:** Engineering standards govern how changes are implemented. The current game rules, system contracts, numbers, launch scope and approved design are defined by [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.1]] and [[02 Game/06 Decisions and Governance/Decisions|Decisions]]. Do not derive current requirements from historical v0.3 tabs.


## Roblox safeguards
- Gameplay outcomes, economy, inventory, and grants stay **server-authoritative**.
- Validate every untrusted request: type/shape, finite numbers (reject NaN/inf), bounds, ownership, legal state, distance, rate limit. Types are not validation.
- Purchase grants are idempotent and durable through the supported receipt handler. Handle save failures, retries, concurrent requests, session ownership, migrations.
- Assign resource ownership and lifetimes: disconnect connections, cancel delayed work, destroy instances, clear per-player tables on leave, handle respawn and streaming.
- `--!strict` for new Luau. A ModuleScript returns exactly one non-nil value.
- Use `task` library, not legacy wait/spawn/delay. `Animator:LoadAnimation`, not Humanoid. Never `InvokeClient` from the server. Set `SetNetworkOwner(nil)` on gameplay-critical unanchored parts.
- Check current Roblox policy for paid randomness, odds disclosure, trading. Avoid manipulative pressure, especially for young players.

## Evidence rules
| Evidence | Establishes | Does not establish |
|---|---|---|
| Generated code / static review | Proposed logic | Execution success |
| Type checking | Checker compatibility | Runtime payload safety |
| Unit tests | Tested logic | Replication, physics, persistence |
| Studio multiplayer playtest | Observed engine behavior | All devices |
| Profiling | Measured cost in one workload | Universal speedup |

Report what was changed, which checks ran, and what is unverified. Never invent inspection, execution, or test results.

## Performance
Measure first, fix the biggest cost, measure again. Target low-end mobile. Watch per-frame work, remote traffic, repeated scans, connection leaks, instance churn, physics, effects, asset size, replication. For zombie-wave-style loads also enemy count, pathfinding frequency, cleanup. Pooling and ECS only with measured need.

## Senior final review
**Architecture:** simplest correct design? Responsibility in the right place? Server authority kept? Duplicated an existing system? Unnecessary abstraction?
**Code:** readable, consistent names, connections and loops controlled, failure cases handled, no dead code.
**Gameplay:** matches the Bible; rewards, enemies, progression consistent.
**Assets:** registered, in the right place, dependencies known, runtime appearance verified.
**Testing:** run in Roblox; client/server path tested; original failures retested; regressions checked.
**Maintainability:** owner can understand and modify it; no avoidable debt; documentation sufficient but not bloated.
**Gate:** CORRECT → SIMPLE → TESTED → CONSISTENT → MAINTAINABLE.

## Definition of done
Intended functionality exists · integrates with the project · relevant tests run · known defects fixed or documented · regressions considered · limitations disclosed · understandable and maintainable. Implementation and verification are reported separately.
