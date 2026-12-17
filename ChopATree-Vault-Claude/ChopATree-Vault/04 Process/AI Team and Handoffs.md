---
title: AI Team and Handoffs
tags:
  - process
  - handoff
created: 2026-12-12
updated: 2026-12-17
---

# AI Team and Handoffs

## Canonical design authority

[[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.1]] is the single current readable authority for game identity, design rules, system contracts, launch scope and the distinction between design intent and implementation status. Approved decision history is maintained in [[02 Game/06 Decisions and Governance/Decisions|Decisions]]. This handoff guide governs collaboration only; it cannot override the current design authority.

## Team roles

| Agent | Primary responsibility | Boundaries |
|---|---|---|
| **Owner** | Final authority over vision, scope, priorities, monetization, live services, publishing, and approvals | Only the owner can approve owner-level decisions or irreversible production actions |
| **Claude accounts (task-assigned)** | Separate design/documentation, architecture, technical investigation and independent QA/code-review support | Work from an explicit task handoff; preserve shared state and evidence; do not edit the same files or Studio place concurrently |
| **ChatGPT** | Active implementation/operator and verification lead for Rustudio, GitHub, testing and project records | Operate only within the owner's task authorization; inspect before changing; preserve one-writer and one-Studio-editor rules |

Roles describe current owner-assigned responsibilities. Verify the active account's actual tools and permissions at the start of each session. Never infer authorship from shared Studio state or bulk Git sync commits.

## One active writer
- One agent owns each task at a time.
- Only one AI account may edit the live Roblox place at a time.
- Before any Studio write, verify the correct place, Team Create connection, sync state, and current source.
- If Team Create disconnects, stop writes immediately. Reconnect, re-read affected scripts, compare with intended changes, and inform the owner before resuming.
- GitHub documentation work uses a dedicated branch. Obsidian sync continues on `main`. Do not merge or rebase agent branches into `main` without owner approval.
- Never use batch-cloned ServerStorage instances as backups. Keep verified source exports and manifests in GitHub.

## Mandatory startup sequence
1. Read [[AI Start Here]].
2. Read [[Working Agreement]] and [[Operating Rules]].
3. Read [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.1]] and [[02 Game/06 Decisions and Governance/Decisions|Decisions]] before design or implementation changes.
4. Read [[02 Game/06 Decisions and Governance/Conflicts and Superseded|Conflicts and Superseded]] for historical conflict context.
5. Read [[03 Development/Phase Tracker|Phase Tracker]], [[03 Development/Dev Log|Dev Log]], and the relevant closeout/session evidence before stating implementation status.
6. Inspect the live Studio place if the task depends on current code, properties, runtime, or sync.
7. Confirm the assigned task does not overlap another active agent's work.

## Owner-facing explanation standard

All agents must communicate substantive work in two connected layers:

1. **Beginner explanation for the owner:** describe the goal, player-visible effect, and step-by-step behavior in plain language. Define unfamiliar words. Assume the owner is a beginner Roblox developer.
2. **Full technical handoff:** preserve the exact files/paths, script types, identifiers, APIs, data flow, server/client responsibilities, logic, validation, edge cases, dependencies, test evidence, trade-offs and unresolved risks. Do not simplify away engineering complexity.

Before implementation, explain what is changing, why, and what it will do. After implementation, explain what changed and how it works, then list tests and exact results, what was not tested, and the next step. Keep code identifiers and technical facts exact. This instruction applies equally to ChatGPT, all Claude accounts and future agents.

## Task packet
```text
TASK ID:
OWNER / ASSIGNED AGENT:
ROLE:
GOAL:
INPUT SOURCES (exact paths/refs):
CURRENT STATE (evidence):
CONSTRAINTS:
FILES / SYSTEMS ALLOWED:
EXPECTED OUTPUT:
DESTINATION BRANCH / PATH:
DONE WHEN:
FORBIDDEN SCOPE:
APPROVAL REQUIRED:
```

## Handoff packet
```text
TASK ID:
AGENT:
STATUS: PASS / FAIL / PARTIAL / SKIP / UNVERIFIED
SUMMARY:
CHANGED (exact paths):
CREATED:
DELETED:
STUDIO PLACE / SESSION:
GITHUB REPOSITORY / BRANCH / COMMIT:
TESTS (exact result and evidence type):
SYNC STATE:
KNOWN RISKS / OPEN ITEMS:
OWNER DECISIONS NEEDED:
NEXT ACTION:
```

## Evidence labels
- **PASS:** the stated criterion was directly demonstrated in the named environment.
- **FAIL:** the criterion was directly tested and failed.
- **PARTIAL:** some but not all required behavior was demonstrated.
- **SKIP:** deliberately not run; state why.
- **UNVERIFIED:** no adequate evidence.
- Always identify MOCK, STUDIO, or LIVE evidence. A successful mock test is not a live-service pass.

## Conflict resolution
Do not accept or reject another agent's recommendation based on identity. Compare it against current project files, approved decisions, code, runtime evidence, and Roblox documentation. Preserve disagreements as explicit OPEN items when evidence is insufficient.

## Merge / review checklist
- Compare against the branch base and current `main`.
- Check exact file paths, internal Obsidian links, source authority, and duplicate notes.
- Confirm no approved decision was silently changed.
- Confirm backups were not overwritten or deleted.
- Review all test evidence and uncertainty labels.
- Ask the owner before merging, publishing, live-service testing, or destructive Studio changes.

## External tool contract
`OWNER · INPUT · TASK · OUTPUT · FORMAT · DESTINATION · CONSTRAINTS · STATUS`

| Tool | Job |
|---|---|
| Figma | UI design source; Roblox is the implementation target |
| Blender | 3D assets |
| BandLab / audio tools | Music and audio source/edit/export |
| Roblox Studio / Rustudio | Gameplay, runtime, integration |
| GitHub | Versioned source, documentation, branches, manifests |
| Obsidian | Owner-facing project vault and mobile authoring |
| AI coding agent | Implementation, investigation, review, documentation |

If a tool is unavailable, continue independent work where possible, record the handoff, and mark blocked work accurately. Never claim an unavailable tool succeeded.


## 2026-12-17 — Phase 1 map integration follow-up assignments

The current map handoff and exact scope are recorded in [[03 Development/02 Phase 1 - Core Vertical Slice/Phase 1 Map GLB Integration Handoff 2026-12-17]]. Use that note as the task packet; do not create competing versions of the map or edit Claude #3's package.

| Agent | Follow-up | Allowed work | Forbidden / coordination |
|---|---|---|---|
| Claude #3 | Own the GLB-first integration package. Preserve `ChopATreeTest_Map.glb`, compare the repaired variant, derive geometry-backed anchors, and document the Android/Rustudio import path and permanent asset-ID gaps. | Package preparation and source analysis; no Roblox place write unless separately authorized. | Do not treat the 44-part native builder as the visual map; do not edit/publish main experience. |
| Claude #1 | Independent technical review of Android/Rustudio GLB import feasibility, asset upload constraints, manifest uniqueness/deduplication and traceability. | Read-only technical review; return evidence and PASS / FAIL / PARTIAL / UNVERIFIED findings. | Do not modify Claude #3 files, Studio, or GitHub package. |
| Claude #2 | Independent design/geometry QA of the 9 reported anchors against Master Guide v1.1, approved Decisions and available map references. | Read-only anchor review; identify unsupported assumptions and missing placements with source paths. | Do not redesign the map or modify Claude #3 files or Studio. |

One active writer per task remains mandatory. ChatGPT coordinates integration/verification and repository records. Independent reviewers return findings to the owner; Claude #3 reconciles them against source evidence. No review is considered complete until its report is actually received and checked.
