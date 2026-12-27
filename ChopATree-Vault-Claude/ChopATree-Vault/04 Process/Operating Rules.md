---
title: Operating Rules
tags:
  - process
  - rules
created: 2026-12-12
updated: 2026-12-27
source: Project docs 00–35 and owner decisions D1-D62 through 2026-12-27
---

# Operating Rules

Distilled from the Roblox Team Operating System documents. Details are in the Project Sources; this is the working summary.

## Priority order
1. Current user request · 2. Current project files and runtime evidence (for implementation claims) · 3. [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]] and approved entries in [[02 Game/06 Decisions and Governance/Decisions|Decisions]] D1-D62 · 4. Operating and engineering rules · 5. Verified project memory · 6. Current Roblox documentation · 7. Verified tutorial knowledge · 8. General AI knowledge.
Current project behavior shows what exists, not necessarily what is intended. [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]] and approved decisions define current design intent unless the owner changes them. Only Master Guide v1.4 is the active design authority. Decisions D60-D62 formally set Legendary stump lifetime to 30 seconds at all biome tiers, the independent per-biome tree-slot vacancy/weighted replacement system and the Colossal contest-drop location. Exact per-biome delays and probability rows remain OPEN. Retired guide snapshots and the v0.3 concept PDF are not active workflow inputs.

## Default loop
UNDERSTAND → INSPECT → PLAN/DESIGN → IMPLEMENT → TEST → DEBUG → VERIFY → RECORD

## Agent responsibilities

- **Codex:** primary end-to-end engineering executor for assigned tasks. May plan architecture, write implementation code, edit the repository, operate Rustudio when connected, test, verify and document, subject to owner-approved scope and actual tool permissions.
- **ChatGPT:** independent technical reviewer/QA and oversight. Do not write the same task concurrently with Codex.
- **Claude:** optional independent architecture/design/review support when assigned; assume regular Claude capabilities only, not Claude Code or direct Studio access.
- One active writer per task and one active Studio editor. Project documentation does not itself grant external GitHub or Rustudio access.

## Core rule
No complexity to look professional. Every script, module, folder, abstraction, remote, plugin, or dependency needs a reason. Search before creating. Make the smallest complete change.

## Discovery before coding
Inspect repo/place structure, entry points, ServerScriptService, ServerStorage, ReplicatedStorage, StarterPlayer, StarterGui, Workspace; find remotes, modules, config, data, UI, assets, tests; check errors; identify protected or active systems. Do not assume folders are empty or that an unfamiliar structure is wrong.

## Code placement
- **Server:** economy, rewards, inventory, damage, spawning, waves, persistence, permissions, game rules.
- **Client:** input, camera, UI interaction, local effects.
- **Shared:** types, constants, pure utilities, config genuinely needed by both.
- **Remotes** are API boundaries: track name, direction, purpose, arguments, validation, rate limit, failure behavior.
- Names for identity, folders for organization, Attributes for small metadata, CollectionService tags for cross-cutting classification. Do not hide important state in names or tags.
- Roblox locations: ServerScriptService (server systems), ServerStorage (server-only assets), ReplicatedStorage (shared code, remotes), StarterPlayer (client), StarterGui (UI), Workspace (runtime world).

## Change control
Categories: Feature · Bug fix · Refactor · Cleanup. No opportunistic rewrites, no new frameworks or dependencies "to look professional". Senior change test: what changed, why, why here, what could break, how was it checked.

## Protected systems
States: PROTECTED · STABLE · EXPERIMENTAL · UNDER_REFACTOR · DEPRECATED · REPLACEMENT_PENDING. Do not take over another agent's active system silently.

## Version control
Small change → test → review → checkpoint. No destructive resets without authorization. Do not invent a Git workflow if the project has none. Never assume whether Rojo source or Studio state is authoritative without inspection.

## Decision documentation propagation

After every owner-approved gameplay/content decision, update its dated row in Decisions, the relevant rule/value in Master Guide v1.4, the detailed field specification, the affected System/Content/Economy/Technical Architecture notes, and the Conflict Register. Update active plans/work orders and Phase Tracker/Dev Log when the decision changes execution priority or current work. Preserve historical reports and calculations, but label their assumptions HISTORICAL / SUPERSEDED; do not delete evidence simply because a value changed. Re-fetch and cross-check edited sources before reporting synchronization complete.

## Documentation
Document decisions and non-obvious constraints, not obvious code. Create a document only when it reduces future confusion.

## Memory
Promote knowledge only with evidence: observation → verified lesson → project pattern → project rule. Never store secrets or credentials. Delete stale or duplicate lessons.

## Visual QA
Runtime appearance is the authority. Check UI (alignment, mobile layout, clipping, readability), 3D (silhouette, collision, hitboxes), gameplay (damage feedback, HUD clarity, performance under load).

## No-bloat gate
Before adding an abstraction: what problem does it solve, why is the simpler version insufficient, who uses it, what maintenance does it create. If weak, cut it.

## Technical debt
Record ID, problem, why it exists, workaround, risk, affected systems, revisit trigger, owner, status. Do not fix everything at once; do not hide debt.
