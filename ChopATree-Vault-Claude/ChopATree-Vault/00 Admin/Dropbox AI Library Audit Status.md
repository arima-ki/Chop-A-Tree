---
title: Dropbox AI Library Audit Status
tags: [ai, research, audit, external-knowledge]
created: 2026-12-25
updated: 2026-12-25
status: partial
---

# Dropbox AI Library Audit Status

## Scope

The owner asked ChatGPT to study four Dropbox root folders and apply useful knowledge to Chop A Tree:

1. AI Agent Knowledge
2. AI Agent Skills
3. AI Agent Vault
4. Complete Agent Optimization

Source location: [Owner-provided Dropbox folder](https://www.dropbox.com/scl/fo/2i2s8wk3r6hdmb371pn2n/APDoeh2SPNR3D-6W8lInv4s?rlkey=248leeo603cobtx72pc8uz9id&st=pwysyp9v&dl=0).

## Inventory snapshot

Inventory is a dated snapshot from 2026-12-25, not a permanent guarantee.

| Folder | Observed inventory | Review state |
|---|---:|---|
| AI Agent Knowledge | 1,524 files and 91 folders; 1,457 Markdown docs plus 67 other assets in the recorded snapshot | Large partial review; many sections only summarized |
| AI Agent Skills | Six top-level folders: UI, Roblox Debugging, Quality Score, VFX, Worldbuilding, Figma | Folder listings returned no child files during the inspected pass; actual skill packages not present there |
| AI Agent Vault | 42 files and 6 folders in the recursive inventory snapshot | Hub, router, glossary and nine Roblox skill companion notes inspected; large index/symptom corpus not fully read |
| Complete Agent Optimization | 213 files and 18 folders in the earlier inventory snapshot; recursive listing later returned 231 entries including folder entries | Main README, AGENTS.md, REVIEWERS.md, licence and selected commands/hooks/agents inspected; benchmark data and full implementation not executed |

The different entry totals can reflect whether folder entries are counted. Use the file/folder inventory rather than treating these totals as a checksum.

## Review depth

Do not describe the four folders as fully learned or fully audited. The work completed so far includes:

### AI Agent Knowledge

Prior and current review batches covered selected portions of core concepts, field notes, AI tools, physics/vehicles, level design, accessibility, genre systems, game feel, animation, engine reference cards, game teardowns, world building/art, Blender procedural assets, rigs/skeletons, concept sheets, 3D modelling, voxel modelling, untextured stylised modelling, materials/surfaces, lighting/VFX/audio and selected gameplay, persistence, anti-exploit, agent workflow and production topics.

Much of this work was TL;DR or summary-level review. Several folders were inventoried but not read in full. Dropbox fetch rate limiting interrupted earlier batches. The 1,457 Markdown documents have not all been fetched and studied.

### AI Agent Skills

The six folders appeared empty when listed. This is not evidence that a usable skill package was installed. The companion descriptions in AI Agent Vault describe ten Roblox skill areas: system building, vault research, DataStore safety, secure remotes, anti-exploit review, asset import, UI building, debugging, monetization compliance and performance audit.

The companion notes are human-readable descriptions. The corresponding executable SKILL.md files were not found in the six AI Agent Skills folders during this pass.

### AI Agent Vault

The root licence, start pages, router and selected skill companion notes were inspected. The vault includes large index and symptom lookup files, templates, assets and data. Those have not all been read or validated. The skill descriptions are reference procedures, not proof that the corresponding plugin skills are installed or runnable here.

### Complete Agent Optimization

The main README, AGENTS.md, REVIEWERS.md, licence and selected commands, hooks and agent files were inspected. The design uses task-specific retrieval, source trust labels, common-mistake/checklist review, independent scoring, automated code checks and multi-agent review.

The benchmark corpus and code were not executed. Reported search hit rates, quality scores and benchmark improvements are vendor/source claims, not independently verified results by ChatGPT and not Chop A Tree measurements. The plugin is principally designed for Claude Code and local Python/shell tooling; this does not mean it runs in regular Claude or ChatGPT on Android.

## Key lessons adapted into project standards

- Use the project's approved source hierarchy; external references never override owner decisions or the Master Guide.
- Retrieve only the relevant source material for a task, then read deeper sections for high-risk work.
- Label official facts, project evidence, external measurements, recommendations and unverified claims separately.
- One active writer per task and one AI editing the live Rustudio place at a time.
- Keep server authority over economy, inventory, progression, rewards, purchases and saved profiles.
- Protect data loading, session ownership, migrations, retries, shutdown, receipts and duplicate grants.
- Reproduce bugs, locate the earliest incorrect state, isolate the cause, and leave regression evidence.
- Measure performance on target mobile hardware rather than relying on desktop or Studio impressions.
- Treat modelling, rigging, animation, UI, VFX and SFX as production disciplines with explicit integration and mobile budgets.
- Animation/VFX/SFX are presentation; they must not determine authoritative gameplay outcomes.
- An imported asset, compiled script or passing mock test is not proof of production readiness.
- Independent review and evidence are required before acceptance.

These lessons are written as original Chop A Tree-specific guidance in the AI Agent Knowledge Integration Standard, AI Agent Task and Handoff Protocol, and AI Production Quality Gates.

## Licensing restriction

The supplied LihFolk Vault V2 licence allows the owner to read and use knowledge and code in their own games, but prohibits redistribution of the vault, notes, skills, plugin and substantial parts in another knowledge base without written permission. Therefore this repository must not become a 1:1 mirror of the Dropbox library.

Permitted project approach: use what is learned to create original Chop A Tree standards, implementation, tests and documentation; preserve attribution and source links where needed; do not redistribute the external vault or skill pack. Asset pack terms are separate and must be checked before use.

## Outstanding audit work

- Continue recursive inventory and review of remaining AI Agent Knowledge topics, including UI/UX, Studio/workflow, multiplayer, performance/testing, security, persistence, monetization, economy, production, and any folders not yet fetched.
- Read the AI Agent Vault's remaining skill companion notes, index and symptom lookup material selectively, starting with high-value Roblox production tasks.
- Inspect every relevant file under Complete Agent Optimization, including all command/agent/hook instructions and quality rubrics; do not execute hooks or scripts without an isolated, approved environment.
- Determine whether the AI Agent Skills folders are intentionally empty or whether files are missing from the shared Dropbox copy.
- Inspect asset catalogues and licences before considering any external Blender, FBX, GLB, image, audio or animation asset for Chop A Tree.
- Verify version-sensitive Roblox and Blender facts against current official documentation before implementation.
- Convert useful new findings into original project-specific documentation through reviewed PRs.

## Completion rule

The audit is complete only when the relevant files in all four folders have been inventoried and reviewed at a depth appropriate to their purpose, missing/unreadable files are listed, executable code has been distinguished from documentation and has been safely assessed, asset licences are understood, and an owner-facing report states remaining uncertainty.

Until then, status remains **PARTIAL**.
