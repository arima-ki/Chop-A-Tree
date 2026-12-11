---
title: Environment and Tooling
tags:
  - development
  - tooling
created: 2026-12-12
---

# Environment and Tooling

## Owner's setup
- Roblox Studio through **Rustudio on Android**. No desktop Studio, PC, terminal, or Git assumed.
- Obsidian on Android; GitHub repo `arima-ki/ChopATree` used for a sync test.
- Collaborators: Claude (primary developer), ChatGPT (reviewer, QA, Rustudio operator when connected), four-person team.
- Baseline test phone: Infinix Smart 9.

## What Claude can and cannot do (as of 2026-12-12)
| Capability | Status |
|---|---|
| Read Project knowledge files | Yes (snapshots) |
| Read/write `arima-ki/ChopATree` | **No** — no GitHub tool in the session |
| Control Rustudio / Roblox Studio | **No** — no Studio tool in the session |
| Create files in a chat sandbox | Yes — owner downloads them |
| Connectors available | Google Drive, Claude Docs, TubeAlfred (YouTube data) |

Never claim something was saved, tested, or published unless a tool confirms it.

## Supported routes to live work
1. **Project GitHub sync:** selected repo files are copied into Project knowledge as snapshots; re-sync after changes.
2. **Claude Code:** live repo access (branches, commits, edits, push). Needs a desktop or terminal.
3. **Paste/upload** files or exports into chat.

## Vault sync
This vault is a folder of Markdown files. To use it, copy the folder into the Obsidian vault on the phone (or into the repo). Claude cannot write to the phone's vault directly; each session's new notes arrive as a download.

## Libraries named in the docs (verify current versions)
ProfileStore (saves) · Trove (cleanup) · Zap/Blink/ByteNet/Packet (typed networking, optional) · Charm/Reflex (state, optional) · Jest Lua / TestEZ / Lune / luau-lsp / StyLua / Selene / Rojo (tooling; Rojo not assumed).
