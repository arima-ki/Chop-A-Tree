# Dropbox Reference Library — LihFolk Vault V2

**Purpose:** A path-preserving reference mirror and retrieval library for Chop A Tree development.
**Snapshot date:** 2026-12-26.
**Source:** The four Dropbox root folders supplied by the project director.

## Ownership and authorization record

On 2026-12-26, the project director stated that they created the vault and explicitly instructed ChatGPT to include the source knowledge in the Chop A Tree repository as a 1:1 knowledge input. This records the project director's authorship representation and authorization. It is not an independent legal determination of ownership over separately identified third-party material. Preserve original license notices and any third-party notices attached to source material.

The source Dropbox library contains LICENSE.md files. Their original contents are preserved in this mirror. The director's instruction is the stated basis for mirroring their own source material; it does not change licenses belonging to Roblox or other third parties.

## Source inventory snapshot

Dropbox recursive listings completed for all four roots on 2026-12-26. Counts describe the Dropbox snapshot, not the contents of this GitHub PR.

| Dropbox root | Files | Folders | File bytes | Types |
|---|---:|---:|---:|---|
| AI Agent Knowledge | 1,524 | 91 | 52,061,121 | 1,457 MD; 29 PNG; 11 PY; 9 FBX; 9 BLEND; 9 GLB |
| AI Agent Skills | 306 | 104 | 3,117,062 | 90 MD; 184 LUAU; 10 CSV; 12 PY; 8 JSON; 2 JSONL |
| AI Agent Vault | 40 | 6 | 3,162,214 | 24 MD; 3 JSON; 8 PY; 1 JSONL; 2 TXT; 1 CANVAS; 1 PNG |
| Complete Agent Optimization | 212 | 18 | 5,215,385 | 33 MD; 174 JSON; 1 TSV; 1 AWK; 1 SH; 1 PS1; 1 PY |

**Combined source inventory:** 2,082 files, 219 folders and 63,555,782 bytes.

These are listing counts and reported file sizes. They are not byte-level integrity proof.

## Mirror status in this branch

### AI Agent Knowledge — PARTIAL

**56 of 1,524 source files mirrored (path match verified against the recursive Dropbox listing).** The transferred set covers gameplay/inventory/progression/economy/RNG/pet/shop/buff notes; data recovery, schema design, autosave, receipts, session locking, migrations, leaderboards and persistence; remotes and remote fuzzing; testing and MicroProfiler; Blender modelling/export; animation authoring; VFX; sound; collision geometry; mobile optimization; AI-tool evaluation; and automated Luau audit guidance. The full 18-note **03 Architecture and Networking** section and full 15-note **04 Data and Persistence** section are mirrored.

**1,468 files remain:** 1,401 Markdown notes and 67 non-Markdown assets (29 PNG, 11 PY, 9 FBX, 9 BLEND, 9 GLB). Binary/source-asset transfer still needs a separate binary-safe route and integrity verification. No model, blend file, FBX, GLB, image or script asset is claimed to be imported or tested.

### AI Agent Skills — CURATED COMPATIBILITY REVIEW

The complete recursive Dropbox listing on 2026-12-26 returned **306 files across 104 folders, totalling 3,117,062 bytes**: 90 Markdown, 184 Luau, 10 CSV, 12 Python, 8 JSON and 2 JSONL files. The tree contains **44 SKILL.md documents**.

The transfer strategy has changed from wholesale mirroring to **curated, compatibility-first use**. **Zero raw Skills files have been copied into GitHub.** Eight high-impact SKILL.md documents were reviewed and an original project-specific compatibility register was added at `Chop A Tree Skills Compatibility Register.md`. It classifies active engineering practices, conditional references, mobile/architecture incompatibilities, policy-sensitive details and remaining review limits.

Six case-variant pairs of core SKILL.md documents were fetched and text-compared; each pair was identical. They are not duplicated in the project library. Other similarly named folders or example files have not been assumed identical.

The 184 Luau examples/modules, Python utilities, UI/Figma/asset tools, rubrics and remaining 36 skill documents are not installed or approved for direct use. Preserve the complete Dropbox source as the archive; bring individual material into the repository only when a specific project need and compatibility review justify it. A source skill is not automatically executable in ChatGPT or Android Rustudio.

### AI Agent Vault — 39 OF 40 SOURCE FILES MIRRORED

The 40-file recursive snapshot was compared against the GitHub tree by relative path. **39 source paths are present; one source file is missing:** `_assets/lihfolk_banner.png`. The mirror includes navigation pages and indexes, all ten Roblox specialist skill companion documents, glossary and symptom guide, Python retrieval/index/API tools, JSON fact/API datasets, templates, canvas file, and tool reports. The GitHub folder also contains the preserved `LICENSE.md` notice, which is an additional file not present in the current recursive Dropbox listing.

The banner PNG remains pending because the current GitHub text-file write path does not safely transfer binary bytes. No corrupt text/base64 substitution has been made.

### Complete Agent Optimization — ALL 212 SOURCE FILE PATHS MIRRORED

The recursive Dropbox listing contains **212 files**. A path comparison verified that all 212 source file paths are present in GitHub. The GitHub folder has 213 files because it also contains the preserved `LICENSE.md` notice, an additional record not listed in the current recursive Dropbox snapshot. The mirror includes Markdown documentation, six commands, six agent-role files, hook configuration/checker scripts, TSV rules, benchmark question sets, benchmark runs and grading/results data. This is a source mirror, not an installed runtime.

The source describes this as a Claude Code plugin. ChatGPT, regular Claude, and Android Rustudio do not automatically execute its commands or hooks. Its hook is a heuristic static scan, not a Luau type checker or security verifier. Benchmark claims remain source-reported; no benchmark was reproduced in this batch.

## Transfer and verification meaning

- The Dropbox fetch endpoint returned extracted text for the mirrored files, and GitHub reported successful file commits.
- In the Data and Persistence batch, five representative source files were fetched back from GitHub and compared with Dropbox text; all five were identical.
- Text content was copied into matching relative folder paths. Exact byte-for-byte equivalence, original line-ending preservation, binary hashes and all Dropbox metadata have not been independently verified.
- A successful GitHub text commit does not prove that an executable tool is compatible with this Android/ChatGPT workflow.
- Source scripts, hooks, and benchmarks must not be described as executed unless a separate test demonstrates it.

## How agents should use the mirror

1. Search by exact Roblox concept, API, symptom or feature before opening large documents.
2. Read the source note's relevant full section and its common-mistakes/checklist sections for high-risk work.
3. Preserve source trust labels: official Roblox documentation, measured reference-project evidence, rule of thumb, and unverified.
4. Recheck dated API limits, monetization rules and platform behaviour against current official Roblox documentation before implementation.
5. Apply the knowledge under the current Chop A Tree design authority, code architecture and test evidence. External examples do not become game requirements.
6. Write original Chop A Tree-specific decisions, code, tests and implementation notes alongside the reference mirror.
7. Never claim a source script, hook, benchmark, model or asset was run/imported/tested without direct evidence.

## Remaining work

1. Review the remaining AI Agent Skills only when a relevant development task needs them; do not pursue a full raw Skills mirror by default.
2. Continue the remaining 1,468 AI Agent Knowledge files only in priority-driven topic batches, preserving paths and source notices.
3. Find a binary-safe transfer method for the 67 Knowledge assets and Vault banner, record hashes and verify uploaded sizes.
4. Reconcile the `Open Questions - Whole Vault.md` listing discrepancy.
5. Produce a final source-to-GitHub manifest with per-file status: mirrored, curated, failed, skipped, binary-pending or source-missing.
6. Keep source preservation, project-specific application, Roblox implementation and gameplay verification as separate statuses.
