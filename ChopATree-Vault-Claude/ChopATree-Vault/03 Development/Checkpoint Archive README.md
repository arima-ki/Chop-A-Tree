# Claude 3 Checkpoint Archive — 2026-12-14

This note documents the organization of the Claude 3 handoff artifacts uploaded on 2026-12-14. The archive organization was merged into `main` through [PR #3](https://github.com/arima-ki/Chop-A-Tree/pull/3).

## Canonical archive files

- `ChopATree-PreClaude3-Checkpoint-20261214.zip` — pre-edit checkpoint package. Its manifest describes the captured scripts and the Tier B server probe limitation: that probe was fingerprinted and given a manual undo recipe, but was not fully exported.
- `ChopATree-Vault-Updates-20261214.zip` — append-only vault update package supplied by Claude 3.

Both ZIP files are retained byte-for-byte at their paths in `03 Development/`.

## Organization and merge record

- The three duplicated extracted checkpoint directories were removed as part of PR #3. The ZIP remains the canonical checkpoint package, avoiding multiple editable copies that can drift.
- PR #3, **Organize Claude 3 checkpoint archive**, was merged into `main` on 2026-12-14.
- Merge commit: `a1bca571ec65e93425a03b976b4ec8d7af54ac2c`.
- The changes are now part of `main`; they are no longer awaiting review.

## Important limits

- The checkpoint package is not a complete source export of every test-place script.
- The Tier B server probe was not included as a full source file in the checkpoint ZIP; only its fingerprint and a manual undo recipe were captured.
- The vault update ZIP is retained as an archive. Its contents have not been individually merged into the Obsidian vault by this repository change.
- This archive organization does not validate current Roblox Studio state, save/publish status, or Phase 0 live acceptance.
- No Roblox Studio place, game scripts, DataStores, or publishing were changed by PR #3.
