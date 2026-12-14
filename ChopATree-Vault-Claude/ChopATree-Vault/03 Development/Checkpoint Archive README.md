# Claude 3 Checkpoint Archive — 2026-12-14

This branch is a reviewable organization of the Claude 3 handoff artifacts uploaded on 2026-12-14.

## Canonical archive files

- `ChopATree-PreClaude3-Checkpoint-20261214.zip` — pre-edit checkpoint package. Its manifest describes the captured scripts and the Tier B server probe limitation: that probe was fingerprinted and given a manual undo recipe, but was not fully exported.
- `ChopATree-Vault-Updates-20261214.zip` — append-only vault update package supplied by Claude 3.

Both ZIP files are retained byte-for-byte at their original paths in `03 Development/`.

## Organization

The three duplicated extracted checkpoint directories were removed from this branch because they contained identical extracted trees. The ZIP is retained as the canonical package, avoiding multiple editable copies that can drift.

The original `main` branch is not changed by this cleanup. This branch is intended for review through a pull request before anything is merged.

## Important limits

- The checkpoint package is not a complete source export of every test-place script.
- The Tier B server probe was not included as a full source file in the checkpoint ZIP.
- The vault update ZIP is retained as an archive; this branch does not claim that its contents were individually merged into the Obsidian vault.
- This archive organization does not validate current Roblox Studio state, save/publish status, or Phase 0 live acceptance.
