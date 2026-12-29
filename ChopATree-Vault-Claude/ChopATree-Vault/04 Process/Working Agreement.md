---
title: Working Agreement
tags: [process, ai, handoff]
updated: 2026-12-28
---

# Working Agreement

The one rule page for everyone working on Steal a Stump. It holds rules only. For what works today, see [[Current Status]]. Older revisions of this page are in Git history.

## Who does what (D73)
| Who | Job |
|---|---|
| Owner (LihFolk) | Final say on design, scope, money, publishing |
| Claude | Architect and code builder |
| ChatGPT | Independent reviewer and tester; builds only when the owner assigns it |
| Modelers | Models, map, effects, animation and placement (D38) |

- One writer per task. One assistant in the live Rustudio place at a time.
- A reviewer reads the actual changes, not the writer's summary.
- A ChatGPT-written request is checked for conflicts before it is followed.

## Which source wins
1. The owner's latest instruction.
2. The live place and test output, for what is actually built.
3. [[02 Game/00 Overview/Nugget Concept Master Guide|Master Guide v1.4]] and [[Decisions]].
4. This page and the engineering standards.

Older concept files (v0.3 PDF, Guide v1.0) are history, never instructions.

## How work is done
Understand, inspect, design, build, test, verify, record.
- Small, focused changes on a separate branch with a pull request. Do not push to `main`.
- Server decides money, items, stumps and speed. Every client request is checked.
- No new system, folder or dependency without a reason.

## Evidence
PASS, FAIL, PARTIAL, SKIP or UNVERIFIED, labelled MOCK, STUDIO or LIVE. Code existing is not proof. MOCK is not LIVE.

## Safety
- The owner works only through Rustudio on Android.
- Never touch production player data. Production place `99568640958553`: do not open or publish without a specific approved task.
- Test place `122381743902063` (universe `10787052135`).
- Ask before publishing, live tests, purchases, destructive actions or design changes.
- Used test markers and keys (R2, R3, R4) are never reused.

## Talking to the owner
Simple words, short and organised. Say what changes for players, what was tested and what was not.

## When a decision is made
Update, in one change: [[Decisions]], the Master Guide, the matching field page, [[Current Status]]. Remove or mark the old statement.
