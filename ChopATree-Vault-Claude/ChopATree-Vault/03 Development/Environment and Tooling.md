---
title: Environment and Tooling
tags:
  - development
  - tooling
created: 2026-12-12
updated: 2026-12-13
---

# Environment and Tooling

## Owner's operating environment
- Owner operates from **Android/mobile**.
- Roblox Studio is accessed through **Rustudio**; workflows must be practical on a phone.
- Obsidian is the owner's vault editor and GitHub sync client.
- GitHub repository: `arima-ki/Chop-A-Tree`; vault root: `ChopATree-Vault-Claude/ChopATree-Vault/`.
- Obsidian GitHub synchronization uses `main`. AI documentation work must use separate branches and must not merge without explicit owner approval.
- Baseline test phone: Infinix Smart 9. Target at least 30 FPS on supported devices.

## Access is session-specific
| Resource | Current rule |
|---|---|
| Obsidian on Android | Owner-operated; AI does not have direct live access to the phone's local vault |
| GitHub | Use the connected GitHub integration only when it is present and authorized in that AI session. Verify repository, branch, and commit before writing |
| Rustudio / Roblox Studio | Use only when the specific account has an active Rustudio MCP connection and the owner has authorized the operation |
| Claude account tools | Different accounts may have different tools, limits, permissions, and context. Never assume one account's access applies to another |
| Project attachments | Read the actual attachment or current Project file; do not infer contents from filenames |
| Desktop / terminal / Rojo | Not assumed available to the owner |

## Live Studio safety
- Before a Studio write, verify place ID, universe ID, active window, Team Create status, sync health, and current source.
- One active editor at a time.
- If Team Create disconnects, stop writes; reconnect and re-read every affected shared script before resuming.
- Keep `UseLiveStoreInStudio = false` for ordinary Studio tests. Never use production DataStore keys for testing.
- Do not publish, use live DataStores, process a real purchase, or alter production economy without explicit owner approval.
- Do not batch-clone backup objects into ServerStorage. Use verified source exports and manifests.

## GitHub / Obsidian workflow
1. `main` is the Obsidian sync branch.
2. AI changes go to a descriptive branch based on a verified current `main` commit.
3. Re-fetch the target files immediately before edits; avoid writing against stale branch snapshots.
4. Keep commits focused and record paths, branch, and commit SHA.
5. Review branch divergence and file diffs before proposing a merge.
6. Merge only with the owner's explicit approval.
7. Never overwrite the pre-repair Phase 0 backup with repaired code.

## Evidence and capability reporting
- Report whether an operation was read-only, a Studio write, a GitHub write, or a published/live action.
- Distinguish file creation from Obsidian sync, GitHub push, Studio sync, place save, and publish.
- Use PASS / FAIL / PARTIAL / SKIP / UNVERIFIED, with MOCK / STUDIO / LIVE labels where relevant.
- Never claim saved, synced, tested, published, or pushed unless the corresponding tool confirms it.

## Libraries and tools
ProfileStore (persistence) · Trove (cleanup). Optional libraries/tools named in historical references are not approved dependencies. Check the current source and engineering standards before adding anything.
