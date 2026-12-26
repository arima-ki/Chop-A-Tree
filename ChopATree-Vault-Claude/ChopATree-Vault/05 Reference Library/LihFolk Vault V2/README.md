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
| AI Agent Skills | 0 | 6 | 0 | Six empty category folders |
| AI Agent Vault | 40 | 6 | 3,162,214 | 24 MD; 3 JSON; 8 PY; 1 JSONL; 2 TXT; 1 CANVAS; 1 PNG |
| Complete Agent Optimization | 213 | 18 | 5,219,084 | 34 MD; 174 JSON; 1 TSV; 1 AWK; 1 SH; 1 PS1; 1 PY |

**Combined source inventory:** 1,777 files, 121 folders and 60,442,419 bytes.

These are listing counts and reported file sizes. They are not byte-level integrity proof.

## Mirror status in this branch

### AI Agent Knowledge — PARTIAL

**9 of 1,524 source files mirrored.** The first content batch includes the notes for inventory systems, progression, currencies/economy, drop tables/rarity/pity, RNG, pet hatching/following, shop purchase patterns, and status-effect stacking.

**1,515 files remain**, including the other 1,448 Markdown files and 67 non-Markdown files (29 PNG, 11 PY, 9 FBX, 9 BLEND, 9 GLB). All binary/source-asset content still requires a separate transfer route and verification. No model, blend file, FBX, GLB, image or script asset is claimed to be imported or tested.

### AI Agent Skills — EMPTY SOURCE

**0 source files mirrored because the six category folders were empty** in the inspected Dropbox snapshot (UI, Roblox Debugging, Quality Score, VFX, Worldbuilding, Figma). Do not treat these folders as installed executable skills. The readable Roblox specialist skill companion documents are in AI Agent Vault and have been mirrored separately.

### AI Agent Vault — TEXT CONTENT MIRRORED

The 40-file recursive snapshot has been mirrored as extracted text/source content, including the navigation pages and indexes, all ten Roblox specialist skill companion documents, glossary and symptom guide, Python retrieval/index/API tools, JSON fact/API datasets, templates, canvas file, reports, and the source LICENSE.md.

The banner PNG under `_assets/` is not yet mirrored. A shallow folder listing also returned an `Open Questions - Whole Vault.md` entry, but a later recursive listing omitted it and the fetch endpoint reported that the path was not a file. Treat that item as a source-listing discrepancy, not as successfully mirrored.

### Complete Agent Optimization — TEXT/SOURCE FILES MIRRORED

**213 of 213 files mirrored** according to the recursive source snapshot: its Markdown documentation, six commands, six agent-role files, hook configuration and checker scripts, TSV rules, benchmark question sets, benchmark runs and grading/results data. This is a source mirror, not an installed runtime.

The source describes this as a Claude Code plugin. ChatGPT, regular Claude, and Android Rustudio do not automatically execute its commands or hooks. Its hook is a heuristic static scan, not a Luau type checker or security verifier. Benchmark claims remain source-reported; no benchmark was reproduced in this batch.

## Transfer and verification meaning

- The Dropbox fetch endpoint returned extracted text for the mirrored files, and GitHub reported successful file commits.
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

1. Mirror the remaining 1,515 AI Agent Knowledge files in bounded topic batches, preserving relative paths.
2. Find a binary-safe transfer method for the 67 Knowledge assets and Vault banner, record hashes and verify uploaded sizes.
3. Reconcile the `Open Questions - Whole Vault.md` listing discrepancy.
4. Produce a final source-to-GitHub manifest with per-file status: mirrored, failed, skipped, binary-pending or source-missing.
5. Keep source mirror completion separate from project-specific application, Roblox implementation and gameplay verification.
