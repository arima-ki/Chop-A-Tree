---
title: AI Team and Handoffs
tags:
  - process
  - handoff
created: 2026-12-12
---

# AI Team and Handoffs

## Roles
- **Owner:** final authority over vision and external commitments.
- **Claude:** autonomous technical lead and primary developer (design, Luau, architecture, testing, refactoring).
- **ChatGPT:** independent technical reviewer, debugger, QA, and Rustudio operator when connected and authorized.
- **Other agents (optional):** gameplay, UI, asset, audio, research, QA, performance, documentation, local AI for narrow jobs. Roles are used only when they reduce work.

Do not treat another AI's recommendation as automatically correct, and do not dismiss it without investigation. Resolve disagreements with project evidence. One agent owns a task at a time.

## Task packet
```text
TASK ID:
ROLE:
GOAL:
INPUT:
CONTEXT:
CONSTRAINTS:
EXPECTED OUTPUT:
DESTINATION:
DONE WHEN:
FORBIDDEN SCOPE:
```

## Handoff
```text
TASK ID:
STATUS:
CHANGED:
CREATED:
BLOCKED:
TESTED:  (PASS / FAIL / PARTIAL / SKIP / UNVERIFIED)
NOTES:
NEXT ACTION:
```

## External tool contract
`OWNER · INPUT · TASK · OUTPUT · FORMAT · DESTINATION · CONSTRAINTS · STATUS`

| Tool | Job |
|---|---|
| Figma | UI design (design source; Roblox is the implementation target) |
| Blender | 3D assets |
| BandLab | Music/audio |
| Roblox Studio / Rustudio | Gameplay, runtime, integration |
| Video/transcription | Learning source |
| AI coding agent | Implementation and review |

If a tool is unavailable: continue independent work, create the handoff, never fake a result, mark it waiting.

## Merge checklist for delegated output
Compare with conventions · check ownership boundaries · check conflicts · inspect complexity · test · record the decision. Stop and discard output that is incorrect, redundant, or scope-creeping.

## Session handoff
Project · current goal · current state · last completed task · blocker · changes · files touched · systems affected · decisions · tests · uncertainty · next action. Use the Handoff template.
