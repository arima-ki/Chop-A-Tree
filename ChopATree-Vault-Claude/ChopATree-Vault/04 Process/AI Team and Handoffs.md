---
title: AI Team and Handoffs
tags:
  - process
  - handoff
created: 2026-12-12
updated: 2026-12-21
---

# AI Team and Handoffs

## Canonical design authority

[[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]] is the sole current readable authority for game identity, design rules, system contracts, numbers and launch scope. Approved decision history is maintained in [[02 Game/06 Decisions and Governance/Decisions|Decisions]]. This handoff guide governs collaboration only; it cannot override the design authority.

## Team roles

| Agent | Primary responsibility | Boundaries |
|---|---|---|
| **Owner** | Project director and final authority over vision, scope, priorities, economy, monetization, live services, publishing and approvals | Only the owner approves owner-level decisions and irreversible/production-impacting actions |
| **Codex** | **Primary end-to-end engineering executor.** Combines the former ChatGPT and Claude task scope: architecture/planning, code construction, repository edits, Rustudio operation when connected, debugging, testing, verification, technical documentation and production coordination | Work only within an explicit owner-approved task. Inspect before editing. Use one active writer per task and one Studio editor. External account permissions and actual tool connectivity must be verified; this document does not grant them |
| **ChatGPT** | Independent reviewer, QA/checker and technical oversight for Codex deliverables; may inspect GitHub/Rustudio and perform bounded operations when separately assigned and connected | Do not become a parallel writer on the same task. Verify claims against source/runtime evidence |
| **Claude accounts (task-assigned)** | Optional independent architecture, design or code-review second opinion when explicitly assigned | Regular Claude access only is assumed; do not assume Claude Code, terminal, autonomous repository editing or Rustudio access. No concurrent file/Studio edits |

The owner authorizes project scope; this role table does not change GitHub collaborator settings, grant a Codex account permissions, connect a Rustudio session, or prove that any tool is currently available. Check actual tools and permissions before claiming access. Never infer authorship from shared Studio state or bulk Git sync commits.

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
3. Read [[02 Game/00 Overview/Nugget Concept Master Guide|Nugget Concept Master Guide v1.4]] and [[02 Game/06 Decisions and Governance/Decisions|Decisions]] before design or implementation changes.
4. Read [[02 Game/06 Decisions and Governance/Conflicts and Superseded|Conflicts and Superseded]] for historical conflict context.
5. Read [[03 Development/Phase Tracker|Phase Tracker]], [[03 Development/Dev Log|Dev Log]], and the relevant closeout/session evidence before stating implementation status.
6. Inspect the live Studio place if the task depends on current code, properties, runtime, or sync.
7. Confirm the assigned task does not overlap another active agent's work.

## Owner-facing explanation standard

All agents must communicate substantive work in two connected layers:

1. **Beginner explanation for the owner:** describe the goal, player-visible effect, and step-by-step behavior in plain language. Define unfamiliar words. Assume the owner is a beginner Roblox developer.
2. **Full technical handoff:** preserve the exact files/paths, script types, identifiers, APIs, data flow, server/client responsibilities, logic, validation, edge cases, dependencies, test evidence, trade-offs and unresolved risks. Do not simplify away engineering complexity.

Before implementation, explain what is changing, why, and what it will do. After implementation, explain what changed and how it works, then list tests and exact results, what was not tested, and the next step. Keep code identifiers and technical facts exact. This instruction applies to Codex as primary executor, ChatGPT as independent reviewer, Claude when assigned, and future project agents.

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


## HISTORICAL — 2026-12-17 Phase 1 GLB-first assignments (superseded by D71 on 2026-12-28)

The instructions below are retained only as a record of the former GLB-first task. D71 rejected and removed both old map GLBs and supersedes this entire assignment. Do not preserve, compare, inspect, derive anchors from or integrate either retired GLB. Current map authority is the canonical Master Guide, Field 01 and owner-approved Modeler Handoff v1.7: start from a clean Blender scene, submit the neutral blockout/measurements/views for owner approval, then proceed only after approval.

| Agent | Follow-up | Allowed work | Forbidden / coordination |
|---|---|---|---|
| Claude #3 | Historical assignment: prepare the GLB-first package. | RETIRED BY D71. No current map-source work is authorized against either old GLB. | Follow the clean-Blender v1.7 handoff instead; do not reuse old geometry, coordinates, anchors or hierarchy. |
| Claude #1 | Independent technical review of Android/Rustudio GLB import feasibility, asset upload constraints, manifest uniqueness/deduplication and traceability. | Read-only technical review; return evidence and PASS / FAIL / PARTIAL / UNVERIFIED findings. | Do not modify Claude #3 files, Studio, or GitHub package. |
| Claude #2 | Independent design/geometry QA of the 9 reported anchors against Master Guide v1.1, approved Decisions and available map references. | Read-only anchor review; identify unsupported assumptions and missing placements with source paths. | Do not redesign the map or modify Claude #3 files or Studio. |

One active writer per task remains mandatory. ChatGPT coordinates integration/verification and repository records. Independent reviewers return findings to the owner; Claude #3 reconciles them against source evidence. No review is considered complete until its report is actually received and checked.
