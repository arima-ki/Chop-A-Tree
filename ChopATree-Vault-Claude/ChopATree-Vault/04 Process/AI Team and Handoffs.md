---
title: AI Team and Handoffs
tags:
  - process
  - handoff
created: 2026-12-12
updated: 2026-12-13
---

# AI Team and Handoffs

## Team roles

| Agent | Primary responsibility | Boundaries |
|---|---|---|
| **Owner** | Final authority over vision, scope, priorities, monetization, live services, publishing, and approvals | Only the owner can approve owner-level decisions or irreversible production actions |
| **Claude #1** | Primary production developer and technical lead | Owns implementation direction and active development; coordinate before touching shared Studio systems |
| **Claude #2** | Integration lead, documentation synchronization, independent QA, Phase 0 closeout | Reconcile handoffs, verify evidence, maintain shared project context; do not silently override #1 |
| **Claude #3** | Additional developer, technical investigation, and QA/review | Work on assigned tasks; hand off findings and changes with evidence |
| **ChatGPT** | Independent reviewer, debugger, QA partner, and Rustudio operator when connected and authorized | Inspect before changing; do not assume another account's tool access or live state |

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
3. Read [[Decisions]] and [[Conflicts and Superseded]] before design or implementation changes.
4. Read [[Phase Tracker]], [[Dev Log]], and the relevant closeout/session evidence before stating implementation status.
5. Inspect the live Studio place if the task depends on current code, properties, runtime, or sync.
6. Confirm the assigned task does not overlap another active agent's work.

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
