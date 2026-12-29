---
title: Mobile Rustudio Change Safety Standard
tags: [rustudio, mobile, workflow, safety, testing, collaboration]
created: 2026-12-25
updated: 2026-12-25
status: active-guidance
---

# Mobile Rustudio Change Safety Standard

## Purpose

The external Studio workflow references assume desktop Roblox Studio, keyboard shortcuts, Command Bar, plugins, Rojo or local project files. Steal a Stump is operated through Rustudio on the owner's mobile device. This standard adapts the transferable safety principles without pretending desktop-only workflows are available.

## 1. Capability check before every operation

Before suggesting or using a Rustudio operation, confirm the exact capability exists in the currently connected Rustudio toolset or visible interface.

Do not assume:
- Desktop Studio panels, keyboard shortcuts or Command Bar.
- Local filesystem access, terminal, Rojo, Wally, Selene or StyLua.
- Desktop plugin installation or arbitrary Studio plugin execution.
- A file picker or import workflow identical to desktop Studio.
- That a change in a live Rustudio window is automatically saved or published.

If a capability is missing, explain the limitation and choose a supported route. Never invent a control or claim an operation occurred.

## 2. Read before write

For every meaningful change:
1. Confirm the current place and environment.
2. Inspect the target hierarchy and exact script/asset.
3. Read the full relevant source, not only a partial excerpt.
4. Identify callers, dependencies, remotes and configuration.
5. Check current Output and relevant runtime state.
6. State the smallest intended change and expected result.
7. Obtain approval where the project rules require it.
8. Make one focused change at a time.
9. Re-read the edited source and inspect fresh Output.
10. Run the smallest relevant test, then regression tests.

Inspection-only instructions authorize reads, not writes. Do not modify code while claiming to inspect it.

## 3. Shared-place and concurrent-agent safety

- Treat the live Rustudio session as a shared mutable workspace.
- Check whether another agent or the owner is actively editing the same script/place before writing.
- Avoid broad rewrites and multi-file changes when a focused patch is sufficient.
- Never use undo as a recovery strategy in a shared session; identify the exact changed object and restore from a verified source/backup.
- Do not save over another agent's unsynchronized work.
- If unsaved changes exist and ownership is unclear, stop and report them rather than saving or discarding.
- Keep GitHub branch/PR changes separate from live place edits unless the task explicitly connects them.

## 4. Save, publish and live boundaries

These are separate operations:
- **Edited:** source in the current session changed.
- **Saved:** changes persisted to the place's saved state.
- **Published:** a new place version was sent to Roblox.
- **Live:** active servers or production configuration now use the change.

Never imply one state proves another. Before saving, verify the diff and confirm no conflicting unsaved work. Publishing and production changes require explicit owner approval.

## 5. Test isolation and data protection

- Use the designated test place and isolated/mock data.
- Never enable Studio API access to production player data as a shortcut.
- Never clear or overwrite a real player profile for testing.
- Confirm the active place/universe before any data-related test.
- A mock result does not prove real DataStore, receipt, cross-server or live behavior.
- Do not run unknown asset scripts, plugins or code copied from a Toolbox model.

## 6. Runtime evidence

After a code change:
- Inspect fresh Output, not only old errors.
- Record the test type: MOCK, STUDIO or LIVE.
- Record the exact scenario, player count, expected result and observed result.
- Use PASS only when the expected behavior was demonstrated.
- Use PARTIAL, SKIP or UNVERIFIED when evidence is incomplete.
- Check player lifecycle, respawn, disconnect and repeated input when relevant.
- For mobile features, test on the actual target device; an emulator or static preview is not enough.

## 7. AI agent handoff

Every handoff involving the live place should state:
- Exact place and environment.
- Files/instances inspected.
- Files/instances changed.
- Whether changes are saved or unsaved.
- Current Output/errors.
- Tests run and evidence.
- Known risks and next safe action.

Only one agent should actively write a given shared script at a time. If Claude is implementing a script, ChatGPT should review or inspect it without concurrent edits unless the owner explicitly coordinates a handoff.

## 8. Reversible change discipline

- Prefer a small patch over replacing a complete script.
- Preserve original assets and source files.
- Record the previous value/source before changing properties.
- Use a verified backup or Git commit before a risky change where available.
- Do not delete assets merely because they appear unused; inspect references and runtime use first.
- Do not assume a successful import proves correct scale, pivot, collision, hierarchy or performance.

## 9. Scope

This standard governs the mobile Rustudio workflow. It does not approve architecture changes, production data access, asset replacement, publishing, monetization changes or spending. The owner retains those approval decisions.
