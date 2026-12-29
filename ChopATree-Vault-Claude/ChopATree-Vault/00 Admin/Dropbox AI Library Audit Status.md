---
title: Dropbox AI Library Audit Status
tags: [ai, research, audit, external-knowledge]
created: 2026-12-25
updated: 2026-12-28
status: partial
---

# Dropbox AI Library Audit Status

> [!important] D79 — current project identity (2026-12-29)
> The owner has renamed the game to **Steal a Stump** and the plantable item to **Branch**. This audit was originally written under the former project name **Chop A Tree**. References below to Chop A Tree are historical audit provenance and are intentionally preserved; they do not describe a separate/current game. Current design authority is the **Steal a Stump Master Guide v1.5** and owner decision D79. The Branch item preserves the existing D77 gameplay function; internal technical identifiers are documented as compatibility-only and are not player-facing labels.


## Repository mirror removal — 2026-12-28

**Status:** Prepared on review branch `chore/remove-external-ai-library-mirrors-2026-12-28`; pending PR review and merge. This does not change `main` yet.

The four source collections remain available in the owner's Dropbox. Current Dropbox metadata confirmed these four folders are present:

- `/AI Agent Knowledge` — 52,061,121 bytes.
- `/AI Agent Skills` — 3,117,062 bytes.
- `/AI Agent Vault` — 3,162,214 bytes.
- `/Complete Agent Optimization` — 5,215,385 bytes.

The cleanup removes three populated raw-source subfolders from the current Git tree: **348 files / 8,302,142 bytes**. The `AI Agent Skills` path had no tracked files or folder entries in the inspected tree, so there was no Git content to delete from that path. It remains an external Dropbox source.

The cleanup retains the original Chop A Tree-specific standards, compatibility register, knowledge-application crosswalks, AI Start Here, and the source integration standard. The historical 2026-12-25 inventory and transfer records below describe earlier states and are not the current repository tree.

**Not changed:** Dropbox originals; Roblox place or scripts; production DataStores/profiles; live configuration; assets outside these raw knowledge folders; or game-design decisions.

**Git history:** no history rewrite is included. Deleted source blobs remain in earlier commits. The byte reduction applies to the new branch's current tree and the latest archive after merge, not necessarily to a full historical clone.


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

## Additional review pass — 2026-12-25

The recursive inventory was refreshed through Dropbox. Current observed entry counts (files/folders):

- AI Agent Knowledge: 1,524 files, 91 folders (1,457 Markdown; 29 PNG; 11 Python; 9 FBX; 9 Blend; 9 GLB).
- AI Agent Vault: 42 files, 6 folders (26 Markdown, 3 JSON, 8 Python, 1 JSONL, 2 TXT, 1 Canvas, 1 PNG).
- AI Agent Skills: six folders, zero files returned by recursive listing.
- Complete Agent Optimization: 213 files, 18 folders (34 Markdown, 174 JSON, 1 TSV, 1 AWK, 1 SH, 1 PowerShell and 1 Python file).

### AI Agent Knowledge — further material reviewed

Additional content was read at TL;DR plus key mistake/checklist level across:

- **03 Architecture and Networking:** server authority, remotes, abuse patterns, rate limiting, bootstrapping, server shutdown lifecycle and network ownership.
- **02 Luau Scripting:** strict typing, scheduling/yielding and ModuleScript caching/initialization.
- **05 UI and UX:** responsive layouts, safe areas, ScreenGui structure, HUD composition, touch gestures, menu states, accessibility, motion and large inventory lists.
- **12 Performance Testing and Debugging:** release QA, multiplayer/device testing, mobile optimization, clock-controlled tests, migration fixtures, telemetry and leak measurement.
- **23 Debugging Deep Dives:** reproduce/isolate/bisect, race conditions, DataStore diagnosis and client-server desync.
- **48 Economy Design Deep Dive / 10 Game Design and Genres / 11 Monetization Publishing and Live Ops:** upgrade cost/benefit, economy simulation, drop-table math, sinks/faucets, currency architecture, progression pacing, pricing, analytics, game passes, refunds, receipt handling and random-item odds disclosure.
- **04 Data and Persistence / 09 Gameplay Systems / 41 Multiplayer Services / 50 Team Collaboration:** session locking, autosave/shutdown, schema migrations, recovery, server-owned inventory, currency/progression systems, teleport session envelopes, server migration, code review and scope control.

This pass was not a line-by-line review of every document in these folders. It does, however, extend the reviewed technical coverage substantially. The large 57 API and Concept Atlas (310 files) and 62 Engine Reference Cards (148 files) remain too large to claim complete review; targeted cards should be consulted by topic. Some folders and documents remain unreviewed.

### AI Agent Vault / retrieval tooling

The _tools directory was inventoried and its main Python utilities inspected structurally: vault search (BM25F-style retrieval over title/tags/TL;DR/headings/body/symptom index), index/router generation, API snapshot checking, Luau snippet compilation, fact-consistency/staleness checks, retrieval evaluation and link/atlas generation. The utilities were not executed. The committed API snapshot is dated and must not replace a current official API check.

The vault's Open Questions - Whole Vault.md was read at summary level. It explicitly records conflicts between official docs, among its own notes, and uncertainties from the reference project. This reinforces the rule that dates, disputed facts and unverified values must remain labelled. The symptom index is still not fully reviewed line by line.

### Complete Agent Optimization — commands, agents and hooks

The command definitions (new-system, audit, assets, learn, trend-game, council), lookup and council agent definitions, hook configuration, rule table and POSIX checker were inspected. The scanner's rule set covers likely issues such as deprecated scheduler APIs, client-argument validation, InvokeClient, protected DataStore calls, player-key overwrite patterns, shutdown saves, receipt idempotency, paid-random policy checks, connection cleanup, unbounded loops and client-owned currency.

These checks are heuristics, not a type checker or proof of correctness. The Windows checker and the full hook runtime were not executed. The folder does not contain a skills directory or quality-score rubric set despite the README describing those as part of the complete plugin. The benchmark folder contains 189 JSON artefacts; raw runs were not individually reviewed or re-executed. The published benchmark summaries disclose important limitations: question selection overlaps the library, graders are Claude models, sample sizes are small, some lookup token costs omit delegated sub-agent usage, and time-sensitive October 2026 facts need rechecking.

### New original project documents submitted

The following original Chop A Tree standards were added in the separate knowledge-integration follow-up PR branch (pending PR creation/merge at the time of this audit update):

- 00 Admin/Roblox Runtime and Data Safety Standard.md
- 00 Admin/Economy Simulation and Progression Analysis Standard.md
- 00 Admin/Mobile UI and Release Verification Standard.md

They adapt general methods into current project-specific controls and do not establish that gameplay code or assets have been implemented or tested.

## Remaining work

- Review the remaining AI Agent Knowledge documents by high-value topic; prioritise the API/engine cards and any unreviewed gameplay/persistence/UI/performance/production material used in a real task.
- Read the remaining asset catalogues and inspect relevant Blend/FBX/GLB/PNG assets individually before considering use in Chop A Tree.
- Inspect the actual contents and licensing of every separate asset pack/archive before use; the Dropbox root inventory did not include the separately referenced full pack catalogue.
- Review AI Agent Vault index/symptom material at an appropriate retrieval depth and decide which original project-side tools would be valuable to implement independently.
- Confirm whether the empty AI Agent Skills folders are the complete intended share or whether the skill files were omitted from Dropbox.
- Verify time-sensitive Roblox platform/API/policy claims against current official documentation as each implementation/release task requires.

Status remains **PARTIAL**. No claim is made that every file, asset, script, benchmark run or skill has been fully studied or executed.


### Engine/API reference review — 2026-12-25

- All **33 standalone root Engine Reference Cards** were reviewed at summary level, with attention to the TL;DR, relevant common mistakes, limits and defaults. Coverage included DataStoreService, MarketplaceService, RemoteEvent, RunService, Workspace, Players/Player, Instance, BasePart, Humanoid, ProximityPrompt, CollectionService, TweenService, Animator, ParticleEmitter, MemoryStoreService, MessagingService, TeleportService, HttpService, PhysicsService, Terrain, Model, GuiService, ScrollingFrame, UserInputService, ContextActionService, SoundService, BillboardGui, BadgeService, PathfindingService, Camera and TextChatService.
- The six associated topic folders account for the remaining documents in the 148-file section. Those are largely deeper notes already represented elsewhere in AI Agent Knowledge. They have not all been re-read as part of the card review.
- The 57 API and Concept Atlas contains **310 entries**. Selected high-relevance entries were reviewed, including ProcessReceipt, DataStore, BindToClose, PlayerRemoving, Touched, GetAttributeChangedSignal, Triggered, WorldPivot, Motor6D, R15, GLB/glTF, FBX, MeshPart, PBR, PreRender, PreSimulation, RemoteEvent, RemoteFunction, ProximityPrompt and TeleportAsync. The remaining atlas entries were not all reviewed.
- Dropbox began rate-limiting fetches during the last Atlas batch. The final few selected entries were not retrieved; no content was inferred for them.

### API/version caution

The engine cards and atlas are dated reference material, not a live Roblox API service. Their limits and current/deprecated API claims must be verified against official Roblox Creator documentation when a future implementation depends on them. A reference card's existence or a static check passing does not prove the API behaves the same in the current engine build.

Cross-cutting points reinforced by the cards include: use UpdateAsync/session ownership for shared player data, do not yield or perform side effects inside retryable transforms, validate client requests, choose the correct RunService phase, keep lifecycle connections cleaned up, treat network ownership as a trust boundary, use model pivots deliberately, and separate gameplay authority from animation/effect presentation.


### Agent/tooling and production-pipeline review — 2026-12-25

Additional notes reviewed at TL;DR plus core mistakes/checklist level in **16 MCP and Agents**:

- What Is MCP; built-in Studio MCP migration; Roblox Studio MCP Server; scripting/debugging MCP workflows; world-building workflows; Blender MCP; multiple agents in one Studio; MCP client setup; AI-ready repo layout; agent case study; local HTTP bridges and custom MCP server basics.
- Earlier review had already covered Safety Rules for AI Agents in Studio, Agent Review Loops and Guardrails in Practice, and Agent Handoff Notes.
- Transferable rules: inspect a tool's actual permissions and side effects; MCP is a transport/protocol, not a security guarantee; tools should be narrowly scoped; local HTTP bridges need localhost binding, authentication, body limits, timeouts and backoff; no secrets in tool output; use short, paginated calls and numeric verification; define ownership areas for concurrent agents.

Additional notes reviewed in **17 Pipelines**:

- Pipeline Design Principles; Code Pipeline - Rojo Git and CI; Build Test and Release Pipeline; Character and Creature Pipeline; Blender Automation with Python; Art Pipeline - Concept to In-Game Asset; Environment and Level Pipeline; Data and Config Pipeline - Spreadsheets to Game; Asset Upload Automation with Open Cloud; Audio Pipeline; Live Content Pipeline; Batch Processing Tools in Studio; Localization Pipeline; UI Asset Pipeline; Icon and Thumbnail Rendering Pipeline.
- Transferable rules: one source of truth per content type; stable identifiers separate from display names; deterministic builds; idempotent installs; dry-run destructive operations; validate data before it enters the game; use asset manifests and persistent ID maps; write each successful upload ID immediately; stage, diff, review and roll back; pin tool versions; keep source asset and generated output distinct.

Additional notes reviewed in **49 Roblox Platform Features**:

- API Renames and Deprecations; Engine Limits/Quotas; Data and Cloud Changes; Engine/API Changes; Policy and Age Rules; Regional Paid-Random Item Compliance; Server Authority and Input Migration; Roblox Changes 2025-2026; Discovery/Monetization Changes; Commerce/Physical Goods; Console/VR Checklist; Badges/Achievements; Experience Notifications; Subscriptions; Photo Capture; Invites and referrals.
- These are version-sensitive and were treated as dated source claims. No Roblox policy, API, quota or commercial rule has been treated as current verified fact solely because it appears here. Check current official creator documentation and platform settings for any real release decision.

Additional notes reviewed in **58 Player QoL and Game Tweaks**:

- QoL Audit Checklist; colour-blind palettes/text/tooltips; camera settings; comfort toggles; spawn/respawn; HUD scaling/hide/compact; accessibility links; settings persistence; purchase history UI; mobile button layout editor; notification queues; AFK rules; cooldown/input buffering; confirmation/undo; autosave/error feedback; tutorials; graphics/performance toggles; audio mixer; controller QoL; hold/toggle controls; key rebinding; server hop/rejoin; loading and first-session goals; inventory QoL; joining friends/parties/private servers.
- Transferable rules: establish one settings schema before individual settings; persist only changed overrides; server-sanitize settings and rate-limit patches; apply settings before revealing HUD; one notification queue with priority/caps; preserve inventory selection and scroll position; stable item IDs for inventory sort/filter/lock; do not hide gameplay-critical telegraphs in low-graphics mode; use device-aware inputs and safe-area layouts; server owns cooldowns and respawn eligibility; use a truthful server-driven save indicator and clear error results.
- Some UI/QoL entries remain unread because Dropbox fetch was rate-limited during the last batch.

## Asset and configuration pipeline lessons now prioritised

1. The modelling/animation source remains authoritative; imported or generated Roblox instances are outputs, not the only copy.
2. Every asset batch needs a manifest: stable asset key, source path, source version/hash, export format/settings, intended rig/scale/pivot, upload owner, returned asset ID, status and review evidence.
3. Upload IDs are captured as soon as each upload succeeds. A retry checks the manifest/hash and existing ID instead of creating duplicates.
4. Export and installation are deterministic and idempotent. An installer rerun must not duplicate models, UI or sounds.
5. Every destructive replacement has a dry-run inventory, backup and tested rollback path. Never use shared Studio undo as an agent's rollback strategy.
6. Validate geometry, triangles, materials, texture size, rig/bone names, pivots, scale, collision and placement before an asset is accepted.
7. Live configuration uses schema validation, clamps, forward-only revisions and a kill switch; a message bus is a notification hint, not the source of truth.
8. Audio is not production-ready until its rights/source, upload ID, loudness, category, owner and live-phone playback are recorded.

These have been incorporated as recommendations in the existing project quality/pipeline standards; no external scripts or assets have been copied or executed.

## Remaining gaps after this pass

- AI Agent Knowledge still has many documents not individually read. Key remaining groups include other gameplay systems, long-form worked builds, the full animation and Blender sections, remaining world/material/physics notes, and many sections not yet audited.
- 57 API and Concept Atlas (310 entries) has only selected high-relevance entries reviewed.
- 62 Engine Reference Cards (148 total entries counting subfolder documents) has all 33 root cards reviewed, but not the six subfolders' full notes.
- AI Agent Vault index and symptom database are not fully reviewed line by line; its tools have not been executed.
- Complete Agent Optimization PowerShell checker, full benchmark data and any absent plugin skill/rubric files remain unexecuted/unavailable in the Dropbox share.
- The asset library's Blend/FBX/GLB/PNG files have not all been visually inspected, imported or tested.
- The 58 QoL folder's final documents were only partly fetched due to Dropbox rate limiting.


### Worked-build, game-system and settings review — 2026-12-25

Additional AI Agent Knowledge material read at TL;DR plus key common-mistake/checklist level:

- **09 Gameplay Systems:** Zone Detection, Physics Assemblies/Constraints, Hitboxes, Characters/Humanoids, Grabs/Carries/Throws, Quests/Objectives, Status Effects, Progression, Economies/Currencies, RNG Drops/Luck, Clickable/Interactive Parts, Combat Systems Architecture, gameplay weather and Wildlife/Ambient Creature AI.
- **24 Worked Builds:** Saved Inventory, Pet Hatching/Following, Shop with Game Passes/Developer Products, Global Leaderboards, Survival Gather/Craft/Place, Daily Rewards, Rebirth/Prestige, LihFolk Systems Library and its Data/Purchase Guarantees note, plus the Worked Builds index.
- The worked builds explicitly state some code is reviewed/example code and must remain labelled reviewed-not-run until actually tested. Their data, remote, receipt and bootstrap assumptions must be checked against Chop A Tree's unified backend before reuse.

Additional QoL/pipeline findings:
- Settings are best built from one typed schema and server-side sanitizer. Save only non-default overrides through the approved profile autosave path; debounce and batch slider changes; apply saved settings before revealing the HUD.
- UI should use one notification queue with priority/caps and distinct feedback for pending, successful, delayed and failed transactions.
- Inventory sorting needs deterministic tie-breakers; item locking must be enforced in every server-side destructive operation, not just one menu. Keep stable item UIDs and preserve scroll position during client list updates.
- Tutorial skip must not skip server-required setup or cause duplicate starter grants. Any skip-related reward/setup is idempotent and server-applied.
- Loading screens preload only first-screen assets and have a hard timeout; do not pretend progress is complete.
- Low graphics modes may reduce decorative particles but must preserve gameplay telegraphs and critical effects.
- Asset pipelines should use source manifests, stable IDs, deterministic exports, id maps written per successful upload and idempotent installers.
- Generated UI should be baked consistently from shared tokens; controllers bind behaviour rather than independently restyling the same widgets.
- Localization uses stable text keys and placeholders; display names are not identifiers.

### AI Agent Vault utility facts/reports

- The roblox_facts_2026.json file was inspected structurally. It contains sections for dated limits, budgets, dates, deprecated API mappings, server authority settings, policy thresholds, monetization, discovery and unverified claims.
- Its API snapshot metadata says Studio API docs and API dump dated 2026-10-27; 83 deprecation mappings are recorded. This remains a dated local index.
- The consistency report states 39 tracked facts, 0 contradictions and 0 old date stamps as of 2026-10-29. The report itself shows historical competing values in some notes (for example WalkSpeed, JumpHeight and mesh limits), and "0 contradictions" is limited to its configured tracked facts and regex set.
- The API checker report states 0 findings for its snapshot; the snippet report states 1,831 compiling Luau blocks and 11 approved fragments. These reports were inspected but not rerun; they are the source's reported results, not independent verification in this audit.
- Two dated Obsidian day/month templates and the Moon Map canvas were also inspected. These are vault-navigation/journaling aids, not production gameplay requirements.

## Current review boundary

This continued review adds targeted, high-value coverage. It still does not mean all 1,457 Markdown files, 174 JSON files, all scripts, all images, all models, all animation/audio assets, or all benchmark records have been individually read, executed, imported or validated. The six AI Agent Skills folders were still empty in the Dropbox listing. Status remains **PARTIAL**.


### Remaining AI tooling, UI design and Studio-plugin notes — 2026-12-25

Additional AI-tooling notes reviewed at summary/checklist level: AI in Roblox Development Overview, Roblox Studio Assistant, AI Code Assistants for Luau, Evaluating AI Tools, Token Cost Benchmarks, What AI Models Get Wrong in Roblox, Windows Tooling Pitfalls, Obsidian Vaults for AI Agents, Local vs Cloud AI privacy, and Roblox Generative AI (Cube Mesh/Texture Generation).

The general lesson: evaluate tools on real backlog tasks using time-to-accepted-result, not generation time; require acceptance criteria before testing; log attempts/fixes/integration/escapes; inspect data flows and permissions; do not expose secrets or unreleased code to a third-party tool without reviewing its data handling; and distinguish output generation from verification. A tool's benchmarks and quality claims remain vendor/source claims until independently reproduced.

The LihFolk UI Design System and its spec were inspected, as were Studio plugin security/permissions and selection/bulk-edit guidance. The LihFolk visual style is proprietary/reference-specific and has **not** been adopted as Chop A Tree's art direction. Reusable principles are centralized design tokens, one owner per visual property, accessible state cues, touch targets, safe-area separation, idempotent painters and device checks. Plugin advice reinforces that permission prompts are not a sandbox; plugin capabilities/domains must be audited and any bulk edit must respect protected selections and rollback.

### Additional Vault index and conflict audit

- INDEX.md contains 1,505 lines grouped across the 60 named sections (including 01–62 with gaps); INDEX_SLIM.md contains 1,504 lines. These are navigation/search indexes, not source specifications.
- SYMPTOMS.md contains 305 symptom-to-cause/fix entries across 20 categories. It is a useful debugging index but its summaries point to source notes; read those notes before applying a fix.
- Open Questions - Whole Vault contains 18 platform-change rows, 37 docs-vs-docs disagreement rows and 7 docs-vs-reference-project disagreement rows, plus additional dated rounds of unresolved issues and unverified items.
- Example disputes include texture limits, engine defaults, memory/profiler tooling, DataStore budget revisions, Studio/Team Create behaviours, AI platform limits, Blender export unit conventions and publishing APIs. The file's resolutions are the source authors' own research snapshots and are not independently re-verified in this audit.
- roblox_facts_2026.json was inspected structurally. Its embedded API snapshot is dated 2026-10-27; it has 83 deprecated/renamed API mappings, 27 limit facts, 29 date entries, plus budgets, policy thresholds, monetization, discovery and unverified sections.
- The source-generated consistency report states 39 tracked facts / 0 contradictions / 0 stale stamps as of 2026-10-29; the API checker report states 0 findings against its dated snapshot; the snippet report states 1,831 compiling blocks and 11 allowlisted fragments. Reports were inspected but not rerun. Their clean results only apply to the configured checks and that source snapshot.

### Skill-package presence — confirmed limitation

- AI Agent Skills has six root folders (UI, Roblox Debugging, Quality Score, VFX, Worldbuilding, Figma), but recursive listings returned no files.
- AI Agent Vault contains ten readable skill companion documents and their start-page descriptions. These are human-readable guides, not necessarily the actual executable skill folders.
- The index references a section 31 AI Skills for Roblox, but that path did not exist in the supplied Dropbox namespace during lookup.
- Complete Agent Optimization README advertises a full skills/ and quality-score/rubrics package, but the supplied folder inventory has no skills/ directory and no rubric files. Do not claim the complete plugin was installed or available from this share.

### Additional gameplay and worked-build notes reviewed

- Gameplay systems: zone detection, physics assemblies, hitboxes, characters/Humanoids, carrying/throws, quests, stacking effects, progression, currencies, RNG/drop systems, click/prompt/touch interactions, combat architecture, gameplay weather and ambient creature AI.
- Worked builds: saved inventory, pet hatching/following, shop/receipts, global leaderboards, survival gathering/crafting/placement, daily rewards, rebirth/prestige, round loops, quest chains, code redemption, melee combat, and roleplay paychecks.
- Key cross-cutting practices: stable string UIDs for owned items; do not store Instances in profile data; one player-data writer; one receipt handler; server-observed progress and claims; no yield between a critical eligibility check and mutation; all-or-nothing crafting/gathering; deterministic sorted inventory; bounded physics/network ownership; no duplicate grants; client-only pet/ambient presentation where possible; and cleanup on leave/death/respawn.
- These are example architecture patterns, not production-ready modules for Chop A Tree. Their service names, profiles, remotes, folder hierarchies and configuration must be mapped to the current unified backend before reuse.



### Production, accessibility, multiplayer and core-concept completion pass — 2026-12-25

Further material reviewed at TL;DR plus checklist/key-section level:

- **13 Production and Case Studies:** Team Roles and Workflows; Scoping and Roles for Small Teams; Asset Pipelines; fast-join/deferred-loading case study; phone UI overhaul; instance cleanup/place-size case study; planning/scoping; safe shared-place edits; release/rollback; incident response; disaster recovery; documentation/knowledge bases; AI assistant collaboration; enemy roster rebuild; AI-agent production case study; melee game post-mortem; template reskin; solo 30-day schedule.
- **38 Live Ops Deep Dive:** all seven notes, including Feature Flags and Staged Rollouts, Economy Resets and Seasonal Wipes, Patch Notes/Player Communication, Event Calendars, Limited-Time Offers - Design and Ethics, Battle Pass and Season Design, and the section hub.
- **41 Multiplayer Services:** all seven notes, including cross-place session state, shutdowns/soft updates/migration, reserved/private servers, parties/group teleports, server lists and matchmaking queues, plus section hub.
- **42 Accessibility and Inclusive Design:** all eight notes, including colour-blind design, readable text, motion sensitivity, captions/audio, input remapping/one-handed play, onboarding prompts, difficulty/cognitive load and section hub.
- **50 Team Collaboration and Project Management:** all seven notes, including permissions, code review, scope/roadmaps, onboarding, contractors/revenue splits, packages/shared assets and section hub.
- **52 Core Concepts:** all 37 substantive short concept notes, including frame budgets, rate limits, faucets/sinks, expected value, variance, power curves, idempotency, session locks, server authority, replication boundaries, dependency injection, deterministic simulation, schema versioning, feature flags, streaming, object pooling, draw calls, triangles, instance count, telemetry, safe area, accessibility contrast, input buffering, hit-stop and others. The section hub is navigation only.

### Additional technical lessons worth preserving

- **Team and asset sharing:** private asset permissions/packages are effectively permanent across experiences; keep dev and stable package tracks separate, record versions, and do not grant an asset to a temporary sandbox universe unless that grant is intended to be permanent.
- **Asset provenance:** one source/exporter/installer/placer/verifier per asset family; manifest every asset ID and source; do not manually repair each import; install into a library before placing into the world.
- **Join performance:** measure loaded → ready → playable on target devices. Keep ReplicatedFirst small; do not preload every future asset; stream world content deliberately and tolerate missing instances at any distance.
- **Feature flags:** deterministic user bucketing; one flag per named behaviour; clients receive evaluated booleans rather than raw secret config; release flags safe-default off, kill switches safe-default on; version-gate and test both paths; remove stale flags after rollout.
- **Cross-place transitions:** persist rewards and authoritative state before teleport; carry only a nonce/hints, not currency or ownership claims; destination validates source and consumes transfer records atomically; implement a recoverable path for teleport failure.
- **Server migration:** persisted records/payloads need versions; old code must not drop newer fields; use expand-then-contract schema changes and account for old/new servers coexisting.
- **Accessibility:** information must not rely on hue alone; captions need prioritisation and adequate reading time; reduced motion must stop loops even when toggled mid-session; remapped controls and device-specific prompts need stable action IDs and live re-rendering.
- **Team processes:** owner authority and file/area ownership should be written down; changes use small contracts, reviewable PRs and explicit verification evidence; shared-place Play/undo/bulk-edit operations need human coordination.
- **Core systems:** deterministic and seeded random streams support reproducible tests; stable item/schema IDs survive content changes; telemetry should be server-authored and schema-versioned; idempotency and one-writer rules apply to all reward and persistence paths.

### Monetization and player-trust boundary

The monetization/live-ops notes were reviewed for compliance and player protection. They discuss purchase receipt integrity, accurate prices and odds, refunds/support logs, cohort analytics, feature timing and offers. General safeguards are appropriate; manipulative scarcity, failure-triggered offers, aggressive monetization optimisation and paid random reward design are not being adopted as production recommendations. For a teen-led project, prioritise transparent, non-deceptive systems, no pressure-based monetization, and verified current platform policy. The current approved Chop A Tree decisions continue to govern the game; these external examples do not create any new product or purchase approval.

### Status by section after this pass

- 38 Live Ops Deep Dive: all 7/7 notes reviewed at summary/checklist level.
- 41 Multiplayer Services: all 7/7 notes reviewed at summary/checklist level.
- 42 Accessibility and Inclusive Design: all 8/8 notes reviewed at summary/checklist level.
- 50 Team Collaboration and Project Management: all 7/7 notes reviewed at summary/checklist level.
- 52 Core Concepts: 37/37 substantive notes reviewed at short-note level; hub inspected.
- 13 Production and Case Studies: key high-value subset reviewed; not all 19 notes read.
- 11 Monetization Publishing and Live Ops: substantial subset reviewed; not all 19 notes read.
- 12 Performance Testing and Debugging: substantial subset reviewed; not all 30 notes read.
- 57 API and Concept Atlas: selected entries only; not all 310.
- 62 Engine Reference Cards: all 33 root cards at summary level; deeper six topic folders not exhaustively reviewed.

Audit status remains **PARTIAL**. No source code, benchmark execution, Blender asset, Roblox place import, live configuration or production data was modified as part of this Dropbox study.


### Complete Agent Optimization — documentation/benchmark pass — 2026-12-25

The remaining Markdown documentation and summary reports in Complete Agent Optimization were inspected, including CHANGELOG, benchmark README, benchmark DESIGN, grading rules, v1/v2/v2.1/v2.2/v2.3/v2.5 result summaries, held-out C/D/E/F result reports, and Asset Pack README.

The benchmark documentation provides important context for interpreting its headline results:

- Set A: 24 tasks / 64 points, including eight recent-platform tasks that favour an up-to-date reference.
- Set B: 24 held-out tasks / 66 points, written without reference to the vault; its reported difference between arms is much smaller than Set A.
- Three answer arms: plain model, direct vault reading, and delegated lookup. Same Claude model family/effort/date; no web, according to the source protocol.
- Answers are shuffled/anonymised and graded against task checklists by three Claude graders; medians are reported.
- Sets C–F are additional held-out sets, but each set was written after improvements prompted by earlier benchmark sets. Set F is only 12 tasks and has a wide confidence interval.
- Main-agent token totals omit the lookup agent's own token usage, so delegated lookup is not fully costed.
- Task authors and graders are Claude models from the same family as the system under test; the benchmark author wrote the questions and answer keys. The source's own documents disclose this as a limitation.
- The raw benchmark JSON files and aggregation script were not independently executed or regraded in this audit. All percentages remain claims reported by the source's own benchmark documentation.

The CHANGELOG shows the package evolved through 2.0–2.5.0 and advertises 10 specialist skills, later quality-gate and asset-generation additions. The Dropbox share still does not contain the full plugin skills/ and quality-score/rubrics/ directories that the README advertises. The Asset Pack README describes a separately downloaded pack with catalogue files; the actual complete pack/catalogues are not in the four Dropbox folder inventory. No external Blender/FBX/GLB/image/audio asset was imported or executed.

The toolchain is principally designed for Claude Code and local shell/Python environments. Its hooks, commands and agents are useful workflow references, but this audit does not establish that the plugin runs in regular Claude, ChatGPT, or the owner's Android/Rustudio environment.

### Coverage adjustment

- Complete Agent Optimization: the discovered Markdown instructions, commands, agent definitions, hook documentation, benchmark design/grading, benchmark report summaries, changelog and asset-pack README have now been reviewed at a document/summary level. Its raw JSON run artefacts and checker implementations were not all deeply audited or executed.
- The source AI Agent Vault index/symptom assets and dated reference facts have been inventoried and sampled; the full 1,505-line index and 370-line symptom index have not been individually read line by line.
- AI Agent Skills: six directories still have no files. Ten skill companion descriptions in the Vault were read; the actual plugin skill directories are not present in the share.
- AI Agent Knowledge: 37/37 short Core Concepts notes reviewed; sections 38/41/42/50 all reviewed at summary/checklist level as documented above. Other large sections remain partial.

## Continuing audit status

The audit remains **PARTIAL** because AI Agent Knowledge is a very large corpus and the Blender/FBX/GLB/PNG assets have not been individually inspected, opened or tested. The current source library is a reference collection, not installed memory or a runtime dependency. Each future task must retrieve and validate the relevant source material and verify current Roblox APIs/policies when needed.


### Additional Luau, persistence, security, math and level-design review — 2026-12-25

Further notes reviewed at TL;DR plus common-mistake/checklist level:

- **01 Studio and Workflow:** Studio Interface Tour; Version History/Backups; Command Bar/Studio Scripting; Creator Store/Toolbox Safety; Plugins; testing modes; Rojo/Wally/Selene/StyLua; Git/source control. Existing project constraints are reinforced: keep work in the isolated test place, no shared undo, no blind plugin permissions, source control and place-version history serve different purposes, and Studio-only tests do not prove live purchases/DataStores/teleports.
- **04 Data and Persistence:** OrderedDataStores/Leaderboards; Trading Systems; Serial-Numbered Limited Items; Open Cloud APIs; Schema Migration case studies; Data Loss Prevention/Recovery; Global State/Live Config; HttpService/External APIs; Player Privacy/Data Deletion, in addition to earlier DataStore/session/receipt notes. Key practices: profile remains truth and ordered store is a derived index; serial minting uses an atomic DataStore counter plus idempotency; transaction IDs survive retry; schema steps are pure/non-yielding and must not shrink paid value; migration should preserve unknown fields/newer schemas; live config has code defaults and safe kill-switches; analytics and external systems need data-erasure inventories.
- **22 Anti-Exploit and Security:** all 12 section notes reviewed at TL;DR/checklist level. Beyond remote validation: shadow-mode detection, multiple independent categories before punishment, server-initiated move exemptions, gameplay-critical physics server ownership, escrow/idempotent economic transactions, threat modelling across remotes/prompts/Touched/physics/profile loading/admin/third-party assets, auditable admin capabilities and recovery, and non-punitive handling of noisy macro/aim signals. This does not authorize building an automated ban system; fair enforcement and appeals remain essential.
- **29 Luau Cookbook:** all six cookbook notes plus section hub reviewed at summary level. Important gotchas: avoid shallow copies for nested profile data, never use random sorting comparators, annotate empty tables, guard zero vectors/NaN, use dt-correct smoothing, runtime-validate remotes, clean per-player state on leave, use client/server boundaries correctly and avoid testing with real stores.
- **35 Advanced Luau:** all six deep notes plus hub reviewed at summary/checklist level. Useful ideas: dependency injection for testable time/randomness/services; non-yielding module build and explicit start phase; avoid top-level side effects/cycles; connection semantics and cleanup; allocation-conscious hot paths; strict typed validators at network/storage boundaries; serialization uses dense arrays/string-keyed maps, rejects non-finite values and preserves schema/unknown fields; avoid custom schedulers unless they solve a measured need.
- **40 Game Math:** probability/statistics, big-number precision, path curves, rotations/quaternions and interpolation/easing reviewed; a few remaining general math notes are lower priority. Most relevant to Chop A Tree: plan rare outcomes by distribution/percentiles rather than mean only; keep currency as safe numeric representation; guard finite values; document leaderboard order-preserving transforms for values beyond safe integer range; avoid passing precision-sensitive currency/time through float32 vectors/CFrames.
- **33 Level Design:** lobby/hub design, flow/sightlines/landmarks, respawn/safe zones, teaching spaces, kill planes/bounds, instanced interiors, heatmaps, objective map structure, combat arena and obby design reviewed at summary/checklist level. For Chop A Tree the relevant subset is lobby flow, biome identity, visible landmarks, safe-zone and spawn flow, out-of-bounds recovery, and low-end mobile readability. Arena/obby specifics are references only, not current gameplay scope.
- **34 Procedural Generation:** WFC, deterministic seeds, streamed/infinite worlds, procedural loot, noise/terrain and room/dungeon generation reviewed. Important methods: purpose-named independent random streams, hash-combined seeds, stable sorted iteration, store rolled values rather than seeds for owned items, separate pure generation description from instance construction, cap retries, build unparented then parent once, and measure generation cost. Full procedural world generation is not automatically appropriate for the current fixed six-biome plan.
- **55 Modelling Nuance and Readability:** all eight substantive notes reviewed at summary/checklist level. Lessons: model to the actual Roblox camera and play distance, maintain a numeric style bible and golden assets, critique silhouette/proportion/value before detail, size bevel/edge features for visible pixel scale, keep small features readable at range, and spend triangles on silhouette/focal forms rather than hidden surfaces.

### Representative asset preview (not import validation)

The Dropbox file-preview tool successfully returned previews for:
- Skeleton Library overview, R15 blocky rig sheet and quadruped wolf rig sheet.
- Low-poly tree set, chibi chicken, void owl posed view, shop stand and mesh VFX pack.

These are visual previews only. No Blend/FBX/GLB was opened in Blender, no rig was imported into Roblox Studio, no animation was run, and no mesh/material/collision/mobile budget was measured. The nine rig families remain unverified in Roblox, as the source note itself states.

### Updated coverage notes

- 01 Studio and Workflow: all 14 markdown notes have now been reviewed at TL;DR/checklist level.
- 04 Data and Persistence: all 15 markdown notes have now been reviewed across prior and current passes at summary/checklist level.
- 22 Anti-Exploit and Security: all 12/12 markdown notes reviewed at summary/checklist level.
- 29 Luau Cookbook: all 7/7 entries (including the hub) reviewed at summary level.
- 35 Advanced Luau: all 7/7 entries (including the hub) reviewed at summary level.
- 33 Level Design: 10/11 notes reviewed; the start hub is navigation.
- 34 Procedural Generation: 6/7 notes reviewed; the start hub is navigation.
- 55 Modelling Nuance and Readability: all 9/9 entries including the hub reviewed; 8 substantive guides.
- 40 Game Math: high-value numeric/probability/curve subset reviewed; 3 lower-priority general geometry notes remain.

These counts refer to summary-level reading, not full line-by-line comprehension or execution of every code sample.

### Blender asset-generator source inspection — 2026-12-25

All 11 Python files in 45 Procedural Blender Assets/scripts/ were fetched and structurally inspected (imports, function inventory, scene mutations, transform handling, file writes and export calls). They were **not executed**.

- The generators use Blender's bpy, bmesh and mathutils; several depend on NumPy. build_log_cabin.py imports project-local helpers (lihfolk_bpy, lihfolk_curves) from an expected local skills/repository path, so it is not self-contained in the Dropbox scripts folder.
- Several scripts create preview lights/cameras/floors and presentation objects as well as target meshes. Those must be separated from production geometry before exporting into a game.
- Output is generally written to a sibling out/ directory; blend files and renders are saved, and some scripts export GLB/FBX. Output formats and settings vary between scripts.
- build_dash.py opens a separate rig .blend as an input. This dependency must be checked and resolved before a deterministic build can run.
- Some generators call bpy.ops and depend on current selection/active-object context. They need headless/Blender-version compatibility checks; a script that runs interactively may behave differently in headless mode.
- build_cosmic_sword.py, build_mesh_vfx_pack.py, build_void_owl.py and other scripts import NumPy, which may not be present in a clean Blender Python environment unless bundled/installed.
- No script was allowed to run in this audit. There is no evidence of output correctness, repeatability, Blender 5.2 compatibility or successful Roblox import.
- Treat outputs as source-generated candidate assets. Review object hierarchy, mesh count, triangle count, materials, texture sizes, rig/bone structure, transforms, scale, pivot, collision, export settings and mobile cost before any integration.

This inspection is static source review only. It does not count as model creation, Blender execution, export verification or Roblox asset validation.


### World-building, terrain, materials and environment-art review — 2026-12-25

The full 20-note root section for 06 World Building and Art has now been reviewed at summary/checklist level (with 20/20 including its index/start page and previously read root guides). Additional guides inspected include:

- House Construction / Modular Kit Workflow; Parts, Unions and MeshParts; Modeling in Blender for Roblox; Environment Art Styles; Level of Detail and Model Streaming; Terrain Tools and Terrain API; Foliage Props and Scatter; Collision and Physics Geometry; Zone and Biome Art Direction; Textures/Decals/Texture Memory; World Composition and Set Dressing; Terrain Materials/Water/Performance; Water/Sky/Atmosphere; Level Design; MaterialVariants/SurfaceAppearance; Art Budgets; Grid Placement/Player Building.
- Earlier root guides included world-building fundamentals, map/asset budgeting, terrain/placement and generation guidance.

### Transferable decisions for the six-biome map

- Each biome needs a written identity sentence, distinctive silhouette/landmark, accent hue, shape/scale bias, lighting/atmosphere profile and explicit "not this" list. Avoid recolour-only biomes.
- Plan biome transitions so the next biome's landmark may be visible as a goal while its enemy/floor/reward details stay hidden until reveal. Streaming edges should be disguised with terrain, haze, walls or a transition.
- Build the lobby and all biome areas in passes: layout/blockout → primary forms → composition → medium props → detail. Playtest blockout before expensive art.
- Keep spawn, exits, paths, prompts, stations and gates free of decorative clutter. Prompt visibility and line-of-sight must be tested from actual standing positions.
- Repeated trees/rocks/buildings should be shared assets cloned from a library, not repeatedly re-unioned or re-imported. Track unique meshes/materials/draw calls, not just total triangles.
- Visual meshes should normally be non-colliding and non-queryable where possible; use simple primitive colliders for walking, paths and interaction. Do not use complex mesh collision for ordinary floors.
- Canopies should not snag players. Tree pivots should be at trunk base; scatter must use a ground-only raycast, keep-out zones, seeded distribution and reproducible scaling. A Poisson-style spacing or hand-authored rules is preferable to naïve uniform random scattering.
- Texture reuse, trim sheets, atlases and shared MaterialVariants reduce memory and draw calls. Keep most props at small, justified texture sizes; use hero textures only where camera distance supports them.
- Terrain edits require named CopyRegion snapshots, small scoped writes, chunking, read-back/verification and a recovery plan. Do not use shared Undo as terrain rollback.
- Streaming settings should be deliberate. Buildings may be Atomic where partial appearance would harm readability; Persistent should be reserved for essentials, not used indiscriminately. Server moves should request streaming before arrival.
- The whole environment must be checked on a low-end phone at intended camera distances and low graphics settings. Lighting and foliage that look good in Blender/desktop may collapse on phone.

### External reference API-version warning

The Collision and Physics Geometry guide claims collision-group registration moved from PhysicsService to Workspace/WorldRoot in September 2026. This is a dated source claim, not independently verified here; do not use it to change APIs until official current Roblox docs confirm the precise supported members.

### Current status

06 World Building and Art: all 20 root markdown guides reviewed at summary/checklist level. The larger 89-file inventory includes subfolders/assets beyond these root guides; not every item in the section has been studied or visually validated. No terrain, map, model or asset was modified or imported.


### Final world-building / Blender asset-source pass — 2026-12-25

The 20 root guides in 06 World Building and Art were reviewed at summary/checklist level. The larger section still contains nested assets and supporting materials, so this is not a full review of every child item.

The nine rig families and concept sheets were inventoried; representative PNG sheets/renders were visually previewed. The rig source note states those rigs have not yet been imported into Roblox Studio. No imported rig or Blender output is counted as validated.

All 11 Blender Python generators in 45 Procedural Blender Assets/scripts were statically inspected:
- build_shop_stand.py
- build_cosmic_sword.py
- build_dash.py
- build_wolf_v3.py
- build_mesh_vfx_pack.py
- build_chibi_chicken.py
- build_void_owl.py
- build_celestial_gate.py
- pose_void_owl.py
- build_log_cabin.py
- build_low_poly_trees.py

Static review notes:
- Scripts use bpy/bmesh/mathutils; several import NumPy.
- build_log_cabin.py depends on project-local helper modules that are not shipped beside it.
- build_dash.py requires an external rig Blend file.
- Several scripts use context-sensitive bpy.ops selection/active-object commands, so headless build behaviour requires separate verification.
- Generators create both target meshes and render/presentation objects; output needs explicit production-asset filtering.
- Exports/saves vary (Blend, GLB, FBX, renders) and generally write to out/ directories.
- No script was executed. No output was checked, exported, imported or tested. Blender-version, environment and API compatibility remain unverified.

A new original project standard was added:
- 00 Admin/World and Biome Asset Production Standard.md

It is linked from AI Start Here. It covers the approved lobby/six-biome scope, biome identity briefs, macro-to-micro build order, reusable modular kits, mesh/texture/instance budgets, terrain snapshots, deterministic foliage, streaming, collision and mobile acceptance. It does not change the Master Guide or authorize map edits.



### Additional game-math and physics references — 2026-12-25

The remaining high-value notes in 40 Game Math were reviewed: Intersection and Collision Math, Dot and Cross Products in Gameplay, plus the section hub. Key lessons relevant to Chop A Tree are to use shape-appropriate point-in-zone checks rather than relying solely on Touched, use swept/raycast tests for fast objects, explicitly handle parallel/degenerate geometry cases, guard zero-length vector normalisation, and keep facing/angle tests efficient and finite.

The most relevant remaining 25 Physics and Vehicles notes reviewed were:
- Vehicle Ownership and Anti-Exploit
- Vehicle Spawner and Garage
- Rides and Attractions (coasters, ziplines, elevators and cable cars)
- Cars with Constraints
- Centre of Mass, Anti-Flip and Self-Righting
- Vehicle Damage, Repair and Wreck States
- plus Moving Platforms and Ropes/Chains reviewed earlier.

These are largely vehicle-specific and not a reason to add vehicle gameplay to Chop A Tree. Transferable aspects include explicit network-ownership transitions, server-validated spawn/repair/move requests, server-authored time for coordinated motion, limits on detached physics debris, and clean lifecycle handling. The rest of the 20-note vehicle section has not been reviewed because it is outside the present game's core systems.



### Additional QA/performance and monetization references — 2026-12-25

Additional **12 Performance Testing and Debugging** notes read at TL;DR plus core mistakes/checklist level:

- Weather performance budgets/quality tiers; Developer Console/Stats; Dupe Hunting tests; Network Performance; UI automation; Genre QA passes; Rendering Performance; client zone culling; automated Luau checks; bug report button; debugger/logging; Script Performance.
- These augment the earlier-reviewed performance fundamentals, mobile optimization, soak testing, multi-client/live tests, network bandwidth, memory leaks, telemetry, migration tests, and release QA.
- Transferable project lessons: particle budgets use alive count (rate × lifetime), not rate alone; every quality tier keeps gameplay information and visibility equivalent; use a real target phone rather than Studio-only memory/performance; test dupe/loss invariants against saved data after rejoin and shutdown; measure outgoing bandwidth per player under multi-client load; batch and distance-filter cosmetic effects; never send large/full state repeatedly when an initial snapshot plus deltas is appropriate; use static analysis only as a lead; debug overlays and bug reports need server-side authorization, size limits, rate limits and no secrets; avoid hot per-frame work when a system is hidden/off-screen/far away.

Additional **11 Monetization Publishing and Live Ops** notes reviewed:
- Unit Economics (ARPDAU/payer conversion/LTV); Robux Price Points/Offer Design; Onboarding Funnels/A-B Tests; Ads/Rewarded Video; Game Passes; Subscriptions; Community Building; Publishing; Thumbnails/Store Page; Discovery/Algorithm.
- Transferable safe practices: record actual server-side receipt amounts and granted values; use cohort-based analytics rather than daily aggregate averages; version onboarding funnels when steps change; never use client event messages as authoritative purchase or progression evidence; ownership checks are cached server-side with an explicit unknown/error state; receipts and rewards remain durable/idempotent; first-session usability and phone join time deserve direct measurement; store media must honestly represent the actual experience.
- Pricing-ladder optimisation, impulse offers, advertising, subscriptions and purchase prompts are not being recommended as new Chop A Tree features. External offer patterns do not change approved products, prices or teen-appropriate player-trust requirements.
- These notes include dated Roblox policy and platform eligibility details. No such claim is treated as current without official-document verification.

### Coverage update

- 12 Performance Testing and Debugging: approximately 24/30 documents reviewed at TL;DR/checklist level across prior and current passes; six lower-priority notes remain.
- 11 Monetization Publishing and Live Ops: approximately 18/20 documents reviewed across prior/current passes; remaining 1–2 lower-priority documents remain.
- 06 World Building and Art: all 20 root guides reviewed at summary/checklist level, but nested assets/subfolders remain partially reviewed.
- 45 Procedural Blender Assets: all 12 root Markdown notes reviewed at summary level; all 11 Python generators statically inspected; none executed. Image assets previewed selectively.
- 18 Rigs and Skeletons: nine rig variants and concept sheets inventoried; a subset of PNG sheets previewed; no rig imported/tested.
- 40 Game Math: seven high-value probability/precision/curve/collision/vector notes plus hub reviewed; three other geometry notes remain lower priority.
- 25 Physics and Vehicles: selected applicable ownership/platform/rope/vehicle docs reviewed; most vehicle-specific docs are out of current game scope.
- The four-folder audit remains **PARTIAL**, not because the useful high-level practices are absent, but because the largest knowledge corpus and many binaries/assets have not been individually examined or tested.


### Coverage correction — 2026-12-25

A final cross-check against the recursive file inventories confirms:
- **12 Performance Testing and Debugging: 30/30** notes read at summary/checklist level.
- **11 Monetization Publishing and Live Ops: 20/20** notes read at summary/checklist level.

This is document-level review only. It is not execution of all testing protocols, current platform-policy verification, or adoption of the monetization/offer recommendations.


### Architecture and networking completion pass — 2026-12-25

All **18/18** notes in 03 Architecture and Networking have now been reviewed at TL;DR plus relevant common-mistake/checklist level. This includes Frameworks, Replication Rules, Teleporting/Multi-Place Games, Interest Management, Instance Streaming, Client Prediction/Reconciliation, Entity Component Systems, Snapshot Interpolation, Cross-Server Messaging, Exploits/Anti-Cheat and Network Ownership, in addition to earlier-reviewed Server Authority, Remotes, Rate Limiting, Project Structure, Lifecycle and Client-Server Model.

Cross-cutting principles:
- Pick the simplest architecture that fits measured scale; do not adopt an ECS/framework for complexity alone.
- Shared state has one replication channel and one authoritative writer. Persistent state must be reconstructible by late joiners; one-shot moments use events.
- Private per-player state must not be exposed via public attributes, leaderstats or ReplicatedStorage. Hidden information stays server-side until the server decides it can be revealed.
- Interest management uses per-player relevance, enter/leave hysteresis and reliable spawn/despawn; do not broadcast all entities or effects to all clients.
- Streaming must remain enabled where the world benefits from it. Client code must tolerate streamed-out instances; use deliberate atomic/persistent settings and prefetch server move destinations.
- Teleports are server-initiated; transfer data is hints/non-authoritative context only. Durable tickets/rewards live in stores and are validated/consumed by the destination.
- Cross-server MessagingService is an at-most-hint notification path, not durable state. Handle dropped/duplicated/late messages with store-backed state, IDs, timestamps and bounded retry.
- Client prediction can make presentation feel immediate, but currency, kills, loot and ownership are never predicted as truth.
- Network ownership must be deliberate for gameplay-critical unanchored objects. Client-owned Touched/physics is not proof of a legitimate event.
- Avoid custom snapshot replication/ECS unless profiling and requirements justify them; it adds complexity that the current six-biome simulator may not need.

Several docs contain dated API rename/deprecation and quota claims from October 2026. These claims are preserved as source references; verify current official Roblox Creator documentation before changing APIs or architecture.


### Primary UI/UX section completion — 2026-12-25

All **31/31** notes in 05 UI and UX have now been reviewed at TL;DR plus relevant common-mistake/checklist level. This includes notifications/toasts, layout objects, gamepad/console UX, Figma handoff/property mapping, off-screen markers, tutorials/onboarding, race HUD, accessibility, menus, ScreenGui, touch gestures, world-space UI, HUD, fonts/rich text, virtualized inventories, localization, responsive UI, settings, nametags, style directions, declarative UI libraries, safe areas, UI design systems, input contexts, minimaps and drag/drop.

Key reusable lessons:
- One notification presenter with bounded queues, priority/merge/expiry rules; inline errors for failed actions and persistent treatment for important notices.
- Stable, unique LayoutOrder values; do not animate the position of layout-owned slots—animate inner visual content.
- Every menu has a deterministic initial selection, trapped focus, close/back behaviour and restored focus; gamepad is not a late add-on.
- Keep prompts and markers inside safe areas and out of thumb/HUD exclusion zones.
- World-space labels need a deliberate MaxDistance, limited update rate, pooling/caps and server-filtered visibility.
- Fonts, text scale, automatic sizing and RichText must be deliberate; untrusted text is escaped/filtered and numeric formatting tested at extreme values.
- Onboarding teaches by action, waits for server-observed completion, resumes by stable step ID, pays any approved reward once, and offers a non-purchase progression path.
- Localization relies on stable keys/parameters, locale-change updates, no text baked into images, and flexible layouts for longer strings.
- Inventory rows use stable item UIDs, virtualized/poolable visuals, deterministic sorting and preserved selection/scroll. Drag is optional; tap-to-move alternatives remain.
- A declarative UI framework can be used only if its exact version is pinned and cleanup/property ownership are explicit. Current project does not require adopting one.
- Figma exports are a build input; do not hand-edit generated output. Theme variables should map to one code token module, and every input state (disabled/selected/pressed/focus) must be created.
- Every feature still needs real-phone checks; design screenshots or device emulation alone do not prove real touch behaviour or performance.

The original Mobile UI and Release Verification Standard has been expanded with notification, localization and large-inventory requirements. The section is considered reviewed at summary/checklist depth, not proof that each suggested API or UI pattern is already implemented in Chop A Tree.


### UI/UX and API Atlas completion update — 2026-12-25

The full **05 UI and UX section (31/31)** is now reviewed at summary/checklist level, including Localization, Notification and Toast Systems, Layout Objects, Figma mapping/handoff, Tutorials, Gamepad/Console, World-Space UI, Text/Fonts, Onboarding, Nametags, UI Style Directions, Declarative UI, Input Actions, Minimap and Drag/Drop.

The UI standard was updated with:
- bounded notification queues and inline error feedback;
- server-supplied message kinds/typed parameters, with client-side formatting/localization;
- stable localization keys, locale-change updates and flexible text layouts;
- stable inventory UIDs, deterministic ordering, virtualized/poolable rows, preserved scroll/selection state and non-drag alternatives.

### API Atlas sampled entries

Beyond the earlier selected entries, additional high-relevance Atlas notes were read for DataStoreService, UpdateAsync, ProfileStore, PlayerRemoving, BindToClose, ProcessReceipt, RemoteEvent/RemoteFunction, ProximityPrompt, GetPartBoundsInBox, CollectionService, StreamingEnabled, Workspace, Model, MeshPart, Bone, AnimationController, Animator, ParticleEmitter and Terrain.

Other sampled Atlas entries include the key products/policy/teleport, attribute, network ownership, audio and input concepts. The Atlas remains a 310-entry index; these cards summarize links to deeper notes and are not a replacement for full current API references.

A continuing platform ambiguity remains: one monetization section introduces BindReceiptHandler/Enum.ReceiptDecision while several other notes refer to MarketplaceService.ProcessReceipt. Do not select one from this library alone. Verify current official Roblox Creator documentation and the current project code before changing receipt architecture.


### Animation, rigging, VFX and audio review — 2026-12-25

The six documents in **07 Lighting VFX and Audio** were reviewed at TL;DR plus common-mistake/checklist level:
- VFX Design Playbook
- Sound Fundamentals
- Collectible Pickup FX
- VFX Previews in Blender
- Music Licensing and Audio Upload Rules
- Weather System Architecture

Selected high-relevance animation notes were fetched from the eight Animation subfolders:
- Animator Deep Dive; Playback/Priorities/Blending; Markers/Events; Replication/Ownership; Bones/Skinned Meshes.
- Creature Rig Conventions; Exporting FBX vs GLB; Weight Painting/Skinning.
- Enemy Animation State Protocol; VFX Timing with Animation; Animation LOD; Animation Performance/Memory.

These augment the earlier review of the Animation section hub and all eight subfolder inventories at TL;DR/navigation level. The entire approximately 130-note animation section has not been read line-by-line; only high-value documents and all subfolder structures have been inspected.

Key practices:
- Animation is client-visible presentation. Hit eligibility, damage, chopping, rewards, cooldowns, ownership and purchases remain server-authoritative.
- Gameplay-critical animation marker times must have matching server-readable data/validation; client markers only trigger visual/audio presentation.
- Marker names are contract data and need cross-clip validation. Clean listener connections on track end/cancel and prevent queued effects from firing after an interrupted action.
- Cache AnimationTracks per Animator, keep one Animator per rig, use correct priorities/blending, and explicitly handle respawn/equip/death.
- Keep rig/bone/joint names stable. Test root translation, rest pose, forward axis, scale, weight normalisation, influence count and attachments.
- Animation LOD may reduce cosmetic sampling/effects but must not alter hitboxes, damage, telegraphs or gameplay state.
- VFX should have a layer table and tier budget. Keep a contrast/dark edge where needed, directionality readable, hot frames deliberate, and cap particles/lights/transparency/screen coverage.
- Pickup feedback should use pooled client templates and shared loops; the server owns pickup records and validates batched claims by distance/rate. Never use server-side Touched coin instances as the value source.
- Audio must have source/rights/uploader/asset ID/loudness/fallback records and be verified in a published test server. Studio-only playback does not prove live permissions.
- Weather/biome state is server-owned; one client renderer interpolates Lighting/Atmosphere/audio using server-authored timestamps. Gameplay reads server weather state, not client presentation.

A new original project standard was added:
- 00 Admin/Animation VFX and Audio Production Standard.md

It is linked from AI Start Here. This is a workflow/acceptance standard, not a claim that Chop A Tree currently has the corresponding models, rigs, animations, VFX, sounds or asset uploads. No Blender scripts were run; no animation or audio asset was imported or tested.


### 3D modelling section completion — 2026-12-25

All **27/27** root documents in 14 3D Modeling have now been reviewed at summary/checklist level, including the final two:
- Mesh Gates for Generated Models — symmetry, centering/alignment, seating/contact, accent generation and cap triangulation.
- Procedural Model Kits — separate radial detail budgets for small round parts, stylised proportions, bevel/weighted-normal/triangulation rules, colour attribute/export limits and per-class triangle gates.

Reusable takeaways: define objective mesh acceptance checks before generation; review focal-feature close-ups as well as full renders; don't use one geometry resolution for every feature; preserve silhouette/style consistency across variants; and make export settings part of the asset specification. The numeric gates in this reference are examples for its asset family, not universal Chop A Tree thresholds.

This closes the 3D Modeling root-document review at summary/checklist level. It does not validate any Blender output, imported MeshPart, collision setup or mobile performance.


### AI Tools section completion — 2026-12-25

All **30/30** documents in 15 AI Tools have now been reviewed at TL;DR plus relevant common-mistake/checklist level. This includes the AI-generated asset/content policy discussion, AI pitfalls for data/monetization, networking/security, UI/input, physics/animation and stale APIs; AI image/audio/material/3D generation; Studio Assistant and AI coding tools; orchestration and agent workflows; vault/benchmark evaluation; AI NPCs/text generation; Windows toolchain pitfalls; and the built-in AI tools timeline.

Key transferable lessons:
- Tool output needs provenance, review, and a measured acceptance pipeline; generation alone is not completion.
- Set hard measurable gates for measurable properties; reserve visual reviewers for silhouette, readability, motion, audio quality and other judgement.
- Reviewers need the real artifact/evidence and fixed criteria, not the maker's preferred score or persuasive explanation.
- Benchmark both answer quality and full cost, including sub-agent usage, latency and when retrieval was unnecessary.
- Be aware of stale API/tool names; verify the currently connected tool list and official documentation rather than copying dated examples.
- Protect unreleased project code, credentials and asset sources when using cloud or third-party AI tools.
- AI-generated output remains subject to moderation, experience content/maturity disclosure, rights/permissions and authenticity rules; do not assume AI output is unowned or unrestricted.
- Do not add in-game LLM NPCs, user-generated AI content or runtime generation to Chop A Tree without a separate owner-approved feature/design and compliance review.

The AI Production Quality Gates document was expanded with an original project-specific objective-gates-before-subjective-review standard.



### MCP/pipeline and production section completion — 2026-12-25

Additional cross-check confirms:
- **16 MCP and Agents: 15/15** root documents reviewed at summary/checklist level, including MCP, Studio/Blender workflows, multi-agent coordination, shared-place safety, guardrails, repo layouts, custom bridges and case study.
- **17 Pipelines: 15/15** documents reviewed at summary/checklist level, including code CI, asset uploads, art/character, environment, data/config, UI, localization, audio, live content and release.
- **13 Production and Case Studies: 19/19** documents reviewed at summary/index level, including the Lessons Learned Index. Some case studies were summarized rather than deeply re-executed.

Production lessons most relevant to Chop A Tree:
- Never use shared-place Undo as agent rollback; take narrow snapshots and maintain independent version history.
- Schedule playtests and explicitly distinguish Edit-verified/compile-verified from Play-tested/Live-verified.
- Keep backups, imported sources and generated archives out of the shipped place.
- Measure loaded → ready → playable and replicated content/instance count from the first published test.
- Set progression/pacing targets in player minutes before rebuilding the map.
- One owner/path boundary per workstream; written contracts and handoffs before parallel work.
- Asset build pipelines must preserve source, deterministic exports, idempotent installs, manifests, per-success upload IDs and rollback.



### Player QoL section completion — 2026-12-25

All **29/29** documents in 58 Player QoL and Game Tweaks have now been reviewed at summary/checklist level, including platform block/mute interactions, the QoL effort ranking and assist/hitbox design.

Additional lessons:
- Custom interactions must respect platform block/mute settings server-side and reject blocked interactions quietly; do not rely on client-only ignore lists.
- QoL priorities should be ranked by player frequency and pain, adjusted for device mix, not by novelty or developer interest.
- Use the platform's built-in features where suitable rather than recreating them.
- Touch support may require more forgiving input/tolerance, but any gameplay result remains bounded and server-validated; any aim assist, combat system or related UI needs separate game-design approval.


### Gameplay systems section — focused review, not complete — 2026-12-25

The 41-document **09 Gameplay Systems** section has now had an expanded pass focused on Chop A Tree's core mechanics. Reviewed at summary/checklist level (plus deeper relevant mistake/checklist sections) were:
- Characters and Humanoids.
- Zone Detection.
- Raycasts, Shapecasts and Spatial Queries.
- Pathfinding and Pathfinding Edge Cases.
- Physics Assemblies and Constraints.
- Mover Constraints and Physics Controllers.
- Custom Character Controllers.
- NPC AI and Behaviour.
- Behaviour Trees, Utility AI and State Machines.
- Spawn Director.
- Tools and Inventory Systems.
- Progression Levels and Unlocks.
- Economies and Currencies.
- RNG Drops and Luck Systems.
- Clickable/Interactive Parts, ProximityPrompt, ClickDetector and Touched.
- Grabs, Carries and Throws.
- Hitboxes and Hit Detection.
- Quests/Objectives.
- Status Effects/Buffs.
- Weather That Changes Gameplay.
- Wildlife and Ambient Creature AI.
- Spawning Teams and Rounds.
- Camera Systems.
- Character Select/Class Systems.

This is a relevant subset of the gameplay section, not all 41 documents. Several combat, vehicle, round-game and game-mode notes remain unread or were not selected because they do not map to Chop A Tree's approved scope.

Key transferable points:
- Zone membership should use authoritative point-in-volume/spatial resolution with hysteresis, not only Touched/TouchEnded.
- Use server spatial queries and broad/narrow phase checks for important interactions; do not treat physics contact events as proof of a reward.
- Prompts are input affordances, not authority; server validates range, line of sight, state, ownership and cooldown.
- Carrying uses explicit object states and a single guarded attach/release path for death, leave, timeout, lobby transition and other approved exits.
- Inventory lives in the profile with stable UIDs; every consumption/destruction path honours the same locks/protection list and uses atomic transactions.
- NPC logic is server-authoritative only where it affects gameplay, tick-bounded/distance-gated/staggered; ambient wildlife and cosmetic followers should avoid unnecessary server physics/AI.
- Movement/zone membership, cooldowns and effects use server state and absolute timestamps; clients present current state but do not decide outcomes.
- Character connections/state must be cleaned/rebound on spawn, respawn, death, teleport and leave.
- Every important interaction needs duplicate, race, disconnect, stale-client-view and persistence-failure tests.

A new original project document was added:
- 00 Admin/Gameplay Interaction and World-State Standard.md

It is linked from AI Start Here. It preserves the existing approved stump states (Standing, Dropped, Held, Stored) rather than redefining them and does not add new mechanics.



### Community safety and marketing section completion — 2026-12-25

All **7/7** notes in 26 Community and Moderation and **13/13** notes in 27 Marketing and Growth have now been reviewed at summary/checklist level.

Transferable and age-appropriate principles:
- Use Roblox-native report/block/mute/chat controls and respect platform privacy/age restrictions. Do not transport user chat through custom gameplay remotes or store/re-publish player messages.
- Staff permissions should be least-privilege, server-checked and logged. Do not grant high-risk moderation or account permissions to untrusted staff; secure group/creator accounts with 2-step verification and a clear offboarding process.
- Do not post player identifiers, reports or private gameplay data in public external community spaces. Keep player support/report information access-controlled and retention-limited.
- Community links, creator collaborations, promotional claims and marketing disclosures must follow current platform and age-safety rules. The source's October 2026 policy claims remain dated; check official policy before implementing a social link or community feature.
- Store descriptions and media should explain the actual gameplay loop, avoid misleading keywords/competitor names, and be readable at small sizes.
- Test onboarding and retention before drawing conclusions from CCU, ad attribution or creator campaign results. Change one variable at a time and maintain a dated release/change log.
- Do not promise unbuilt features, imply false scarcity, gate essential progress behind external communities, advertise free Robux or use pressure-based monetization.
- Paid advertising, sponsored creator campaigns or external spending are not authorised by this audit and are not proposed here.

These are release and safety references only; they do not approve any new community, voice, Discord, advertising, creator or referral feature for Chop A Tree.


### Top-game case studies and storefront/thumbnail QA completion — 2026-12-25

- **32 Case Studies of Top Roblox Games: 19/19** notes reviewed at summary level, including Grow a Garden, Pet Simulator 99, Adopt Me, Fisch, Steal a Brainrot, Brookhaven, Blox Fruits, Tower Defense Simulator, 99 Nights, Murder Mystery 2, Forsaken, Rivals, Jailbreak, Doors, The Strongest Battlegrounds, Dead Rails, Dress to Impress and cross-game storefront patterns.
- **61 Thumbnails and CTR: 8/8** notes reviewed at summary/checklist level, including scoring rubric, genre patterns, CTR-to-CCU funnel, composition/readability, upload/policy requirements, capture pipeline and A/B experiment method.

Only general lessons were retained:
- First-time players should understand the core verb and achieve a legitimate first success quickly, without a wall of tutorial text.
- Show meaningful progression visibly (growth, collection, unlock status, goals) and maintain a dependable free progression loop.
- Random rewards should sit on a clear base loop; odds and outcome rules use one source of truth.
- Free progression should remain viable; duplicates or collection outcomes should have honest, design-approved value.
- Keep cosmetics and paid effects from undermining fairness or gameplay readability.
- Store media should accurately represent actual gameplay; evaluate at phone size, greyscale and alongside the actual competitive row.
- Click-through alone is not success: assess first-play bounce, qualified play, average playtime and cohort retention together.
- Experiments change one major variable at a time and predefine hypothesis, control, metrics, guardrails, sample/time window and stop rule.

No other game's branding, content, prices, mechanics, character designs or art was copied. The external case-study monetization and scarcity patterns are not approvals or recommendations for Chop A Tree. A new Gate I (Storefront, discovery and launch claims) was added to AI Production Quality Gates. Paid advertising, creator payments and external spending remain outside this audit and need explicit owner approval.


### Roblox Platform Features section completion — 2026-12-25

All **18/18** root notes in 49 Roblox Platform Features have now been reviewed at summary/checklist level:
- Engine limits/quotas/defaults; API renames/deprecations; engine/platform changes; Data/Cloud changes.
- Platform server-authority/input migration notes; maturity/age rules; regional paid-random-item compliance.
- Discovery/monetization changes; commerce/physical goods; badges/achievements; notifications/return prompts; subscriptions; friend/referral invites; photo capture; avatar context menus; console/VR release checklists.

### Platform claims that remain unverified

These notes have many dated references (mostly October 2026) and include conflicting claims between files. Examples that must be reconciled against current official Creator documentation before use:
- ProcessReceipt versus the newer BindReceiptHandler / Enum.ReceiptDecision naming in one monetization note.
- Multiple API rename timelines and migrations for TextChatService, group APIs, subscriptions, social invite/notification, photo capture and InputAction/authority.
- Exact DataStore/MemoryStore/MessagingService/HTTP/remote limits and mesh/texture limits.
- Discovery/ads ranking metrics and recommendation windows.
- Age verification, paid random item restrictions, communication permissions and regional compliance.
- Commerce physical-goods eligibility and revenue splits.

Do not mass-rewrite working APIs just because an external note marks them deprecated. Verify the current supported name and migration status first. Do not use locale as a proxy for country, age or policy eligibility. For policy-sensitive features, fail closed when the authoritative policy lookup is unavailable and use a reviewed non-random/non-paid alternative where required.

This section completion is summary-level reading, not current live platform verification or authorization to implement new social/commerce/monetization features.


### Debugging, plugin engineering, genre-system and game-feel section completion — 2026-12-25

All documents in the following smaller cross-cutting sections have now been reviewed at TL;DR plus relevant common-mistake/checklist level:

- **23 Debugging Deep Dives: 9/9** — error/stack traces, reproduce/isolate/bisect, race/yield order, physics/network ownership, client-server desync, UI/input, DataStore issues, live servers, and hub.
- **39 Studio Plugins and Tooling: 7/7** — DockWidgets, plugin security/permissions, plugin authoring, publishing/updating, selection/bulk tools, ChangeHistoryService/undo, and hub.
- **43 Genre Systems End to End: 7/7** — Tycoon Plots and Droppers, Tower Defense, Obby checkpoints, horror monster chase, racing laps/checkpoints, arena rounds/spectating, and hub. These are design-pattern examples, not permission to add those unrelated game modes.
- **47 Game Feel and Juice: 7/7** — mobile juice budgets, hit-stop/screen shake, squash/stretch/anticipation, input buffering, reward celebrations, audio/visual/haptic sync, and hub.

Cross-cutting lessons retained for Chop A Tree:
- A defect investigation starts with a reproducible test case, first incorrect state and server/client classification. Fixes are verified under more than the original run count, and leave a regression guard.
- Lifecycle subscriptions must connect before iterating existing players/characters; guard double-init, re-check references after yields, and clean old connections on respawn/removal.
- Never use arbitrary task.wait delays to fix load ordering. Express readiness as a state/signal with a timeout.
- Plugin or automated place writes are synchronous, bounded and guarded by a fresh-read/changed-since-read check. Do not yield inside an undo/transaction recording; cancel on every failure.
- Plugin permissions are not a sandbox. Audit domains, script injection, secrets, update provenance and cleanup behaviour.
- For plot-based simulators: stable globally unique action IDs, server-bound plot ownership, request rate limits, server-side collection/placement validation, one-time rewards and explicit rejoin/migration tests.
- Validate all numeric vectors and coordinates for NaN/infinity before range/bounds comparisons.
- One central game-feel governor bounds pools, per-frame spawns and per-second particles. Informational effects/telegraphs remain identical on all quality tiers; decoration can be reduced.
- Client may predict small immediate hit feedback for responsiveness; damage, numbers, rewards and state remain server-owned. Prediction needs per-target echo suppression and a rejection path.
- Hit-stop, screen shake, VFX and audio require reduced-motion options, phone-frame-rate tuning and finite spring/delta-time guards.
- One system owns each contested property/joint; weapon grip corrections must not fight animation tracks, and FOV contributions must be replaced rather than accumulated.

The current Gameplay Interaction and World-State Standard already carries the important server/interaction/state-machine rules. These external examples remain reference material rather than duplicate modules.


### Additional field-note, physics and materials findings — 2026-12-25

The **56 Field Notes section (22/22)** has been reviewed at TL;DR plus key mistake/checklist level. Highest-value notes for this project:
- Keep Studio Edit, server Play and client Play DataModels distinct; runtime client-created UI/instances are not automatically persisted.
- Never edit runtime state for later persistence without a deliberate, authorised export/bake workflow.
- One writer per shared script/place area; every agent edits only after a fresh read and changed-since-read check. Play mode is a single-holder lock.
- Cleanup tables must tolerate optional nil entries; no holes in arrays used with ipairs/#. Connections, sounds and effects need explicit ownership and cleanup.
- Per-frame camera/spring feedback needs stable render phase, dt clamps, NaN/finite guards, tracked FOV contributions and reduced-motion support.
- Hold-input loops reuse the same gates as tap input and clear on focus loss, death, menu open and cancel.
- Client hit prediction is cosmetic only; server owns damage/numbers/status. Suppress duplicate server echoes per target.
- Self-expiring server-time timestamps are safer than delayed callbacks for freeze/stun/cooldown release; a stuck watchdog must respect intentional holds and server-recheck reports.
- A player-data reset is a destructive, owner-approved operation only; enumerate every store/key/migration path, preserve pre-reset data and never erase receipt history.
- Audio role registries must verify actual IDs/content, measured onset and peak; one sound role should not silently map to a different reused asset.

**25 Physics and Vehicles** received a relevance-focused pass, not full section review. Relevant items include moving platforms, physics assemblies, constraints, ropes/chains, character-carried physics objects, network ownership, destruction/fracture and streaming. Car suspension, aircraft, boats, race vehicle damage and similar topics remain out of scope. Transferable guidance: classify physics objects as server-relevant versus cosmetic; server-own gameplay-critical assemblies; avoid unnecessary self-collision; use bounded constraints; keep cosmetic debris client-side/pooled; and use template/state data for structural break/rebuild.

**44 Materials and Surfaces: 8/8** root guides have now been reviewed at summary/checklist level (terrain materials, procedural materials/skies, MaterialService/custom variants, baking, SurfaceAppearance/PBR, stylised-vs-realistic pipelines, tiling/trim/decal techniques and hub). Key practical points:
- Base Material selection affects more than appearance; preserve intended physical/audio behaviour.
- Set a small readable material palette per camera view; keep path/play areas, edges, hazards and landmarks visually distinct.
- Register variants by stable names, set both Material and MaterialVariant, and validate the registry in both execution contexts.
- Reuse imported mesh/appearance templates instead of re-importing each placement; downscale textures to actual camera-distance budgets.
- Evaluate in a look-development scene with the game's real lighting/sky. Default Studio lighting is not acceptance evidence.
- No third-party material or texture pack was imported.

These findings are covered by the existing World and Biome Asset Production Standard and Animation/VFX/Audio Standard; no new production asset has been created or integrated.


### Additional community, narrative, 3D modelling, UGC and game-case-study review — 2026-12-25

Further selected material read at TL;DR plus checklist level:

- **14 3D Modeling:** remaining Procedural Model Kits and Mesh Gates for Generated Models notes. Together with the earlier 25/27 review, all 27/27 root notes have now been reviewed at summary/checklist level. The guides emphasise topology/scale consistency, modelling for camera distance, export filters, centring/seating/symmetry checks, geometry budget and review close-ups.
- **26 Community and Moderation:** all 7/7 documents including the index. Relevant safeguards: platform TextChatService and filtering, no custom raw-chat remotes, no chat-dependent gameplay, narrow server-authorised staff commands, least-privilege access, auditable moderation and use of Roblox's safety/reporting channels. The guides contain dated and age-sensitive platform claims; verify current rules before enabling any communication/staff feature.
- **27 Marketing and Growth:** all 13/13 documents read at summary level. This is research only. Reusable safe lessons: accurate title/description, mobile-readable icon and thumbnails, footage that reflects live gameplay, avoid exposing player names, record consent for footage, do not claim features that are not shipped, and evaluate changes with adequate sample sizes and guardrails. No paid ad spend, paid creator deal or campaign is proposed.
- **32 Case Studies of Top Roblox Games:** all 19/19 documents read at TL;DR level. Transferable design observations include fast access to the core loop, clear progress feedback, collection goals, counterplay, server-authoritative item ownership/purchases and honest store-page representation. Case studies are observations, not proof of causal success and not a reason to copy another game's monetization, scarcity or competitive mechanics.
- **36 Narrative and Worldbuilding:** 9 substantive guides plus the start hub reviewed. Useful methods: stable registered flag IDs, store facts rather than derived conclusions, make quest objective verbs match what is counted, keep critical instructions visible outside dialogue, server-own reward-bearing choices, and design cutscenes from server time so late joiners can reconstruct state. Narrative systems are not automatically part of current Chop A Tree scope.
- **37 Avatars and UGC:** all 7/7 notes read at summary level. For Chop A Tree, relevant principles are to measure character dimensions instead of hard-coding assumptions and keep gameplay hitboxes independent of accessories/cosmetics. Avatar editors, paid UGC, Limiteds, emote packs and avatar-commerce systems are outside current approved scope and are not being proposed.
- **46 Resource Library:** all 18/18 official-document reference maps inspected for coverage and URLs. They point to official Creator Docs/API references for Luau/security, networking, DataStores, performance, assets/animation, world/lighting, UI, monetization, physics, input, studio/MCP, analytics, moderation and audio. These are navigation lists; their links have not all been opened and verified in this audit. For implementation, use the official page itself and confirm its current revision.

### Original project documentation updates on the current PR branch

- Roblox Runtime and Data Safety Standard now includes conditional communication/moderation safeguards: use platform chat/filtering, keep player text out of arbitrary remotes/logs, least-privilege staff capabilities and auditable actions. This does not approve chat, voice or moderator features.
- AI Production Quality Gates already includes source/build/asset-pipeline and live-ops/rollback gates.
- Mobile UI standard includes settings schema, notifications, localization and large inventories.
- World/Biome Asset Production Standard covers the approved lobby/six-biome scope.

### Coverage clarification

- 14 3D Modeling: 27/27 root notes reviewed at summary/checklist level.
- 26 Community and Moderation: 7/7 notes reviewed at summary/checklist level.
- 27 Marketing and Growth: 13/13 notes reviewed at TL;DR level; no campaign spend/actions.
- 32 Case Studies of Top Roblox Games: 19/19 notes reviewed at TL;DR level.
- 36 Narrative and Worldbuilding: 9 substantive notes plus hub reviewed.
- 37 Avatars and UGC: 7/7 notes reviewed at summary level; commerce-specific content excluded from project implementation scope.
- 46 Resource Library: 18/18 reference maps inspected as navigation material; official links not all independently opened.
- 07 Lighting VFX and Audio: 6/6 notes had already been reviewed.
- 18 Rigs and Skeletons: nine rig families inventoried; selected reference sheets previewed, but no rig was imported or tested.

Audit status remains **PARTIAL**. Main reason: the full 1,457-document knowledge library is not fully read at line level, asset binaries have not been exhaustively inspected/validated, and source tools/benchmarks have not all been executed. The user asked to preserve what is useful and necessary, not to copy unrelated systems into the game.


### Remaining agent-tooling, pipeline, plugin and field-note review — 2026-12-25

Additional content reviewed at TL;DR/checklist level:

- **15 AI Tools:** AI Pitfalls for UI/Input, stale APIs/Luau, networking/security, assets/import and data/monetization; AI material/texture generation; built-in AI tools timeline; benchmark methodology; LLM NPCs. These reinforce that AI-generated outputs require source ownership, moderation/security review, exact version checks, and actual in-game validation. LLM NPCs are not part of current approved game scope; no API keys or model-generated reward logic should be introduced.
- **16 MCP and Agents:** all 15/15 root notes reviewed at summary level. Covers MCP basics, built-in/community server migration, tool permissions, agent handoff, project bootstrap, Studio MCP, client setup, review loops, scripting/worldbuilding workflows, Blender bridge, local HTTP, custom server and multiple agents in one Studio.
- **17 Pipelines:** all 15/15 root notes reviewed at summary level. Covers asset upload, Rojo/Git/CI, localization, batch Studio operations, UI assets, build/test/release, character/creature, live content, thumbnail, art, environment, spreadsheet/config, Blender automation, audio and pipeline principles.
- **39 Studio Plugins and Tooling:** all 7/7 notes reviewed at summary level. Covers DockWidget UI, permissions/security, publishing/update, plugin architecture, selection/bulk operations and ChangeHistoryService undo/recording.
- **49 Roblox Platform Features:** all 18/18 root notes reviewed at summary level. This section includes API renames, quotas, data/cloud changes, engine/API changes, policy/age rules, paid-random regional compliance, server-authority/input migration, discovery/monetization, commerce, badges, notifications, subscriptions, capture and invites. All time-sensitive claims remain dated reference claims, not current verified platform facts.
- **43 Genre Systems End to End:** the tycoon plot/dropper guide was read in full (35k characters); unrelated genre guides were not exhaustively read. The example itself states its code is reviewed, not run.
- **47 Game Feel and Juice:** all 7/7 notes reviewed at TL;DR/checklist level, with emphasis on mobile effect budgets, bounded effect pooling, input feedback, reduced motion and synchronised audio/visual feedback.
- **56 Field Notes:** all 21 substantive notes reviewed at TL;DR level; four particularly relevant notes were read in full: Running Many AI Agents on One Roblox Place; Resetting One Player's Data Safely; Studio Automation Without Freezing Studio; Moving Data Out of a Play Session.

### Tycoon worked-build static review

The end-to-end tycoon example is useful for a small number of patterns: server-owned income tick, saving income state directly into the active profile rather than copying it back on leave, server validation of purchase IDs, client-only cosmetic conveyor drops, and rebuilding plots from stable owned IDs.

It is **not** a Chop A Tree implementation. It conflicts with approved design in several important assumptions:
- Example uses eight plots; Chop A Tree's approved scope is six.
- Example uses a two-hour offline cap and 50% offline rate; Chop A Tree follows the Master Guide's eight-hour base cap plus approved totem extensions.
- Example separates Tycoon cash from meta coins; Chop A Tree must follow its own approved currency structure, not import this split.
- Physical dropper/conveyor gameplay is not part of the approved current tree-growth/chopping loop.

Static code observations (not runtime-tested):
- MAX_DROPS_PER_PLOT is checked against each dropper's individual list, although the documented budget is per plot. Multiple droppers can therefore exceed the stated plot-level cap.
- If a player is assigned as a visitor because all plots are occupied, assignPlot returns before updating LastSeen; a later plot assignment can count visitor time as offline time. This needs redesign if this reference pattern is ever adapted.
- The example's migration refunds removed buttons with a flat placeholder value of 100; this is explicitly not a production-ready migration rule.
- The code has no live test evidence and must not be pasted into the current backend without architecture mapping and a separate implementation approval.

### Field-note practices incorporated

- One owner per script/GUI/asset area; a written ownership map; expiring claims for batch jobs.
- Fresh read and changed-since-read check before every write.
- Play mode is a single-holder lock; backups live outside the game hierarchy.
- Studio restart/recovery must verify the exact place and markers before continuing; never assume the newest autosave is complete.
- Studio automation uses bounded pages and yields; avoid pathological unanchored Luau patterns; compile-check generated source; check source-size limits.
- Runtime Client/Server/Edit data models are separate. Play-session edits disappear on Stop unless deliberately exported and reconstructed in Edit.
- Resetting a player profile requires locating every store/key/legacy read, ensuring the player is offline and session lock released, taking backups, preserving receipt/idempotency history and verifying a fresh join. This remains a restricted owner-approved operation, not a debugging shortcut.
- Held attacks, input buffers, stun/freeze and camera effects need explicit interruption/reset paths; frame-step math clamps large dt and guards NaN; UI and sound assets need stable IDs and measurable timing.

The AI Agent Task and Handoff Protocol was updated with shared-place ownership, stale-edit protection, Play-mode locking, external backups and safe player-data reset requirements.


### AI Agent Vault support-tool and benchmark-file audit — 2026-12-25

The remaining support files were inventoried and selectively inspected:

- _tools/README.md describes a Python-standard-library toolchain: vault.py (BM25F search), build_index.py, api_check.py, snippets.py, consistency.py, eval.py, link_builder.py and localise_connected.py.
- _tools/roblox_api.json is a 362 KB committed API snapshot; the tool README describes it as 944 classes, 656 enums and 885 globals. It is a dated snapshot, not a live API endpoint.
- _tools/api_overrides.json contains manual API/deprecation overrides. _tools/api_allow.txt contains explicitly justified exceptions, including examples which intentionally show deprecated API names in migration tables.
- _tools/snippet_allow.txt lists deliberately incomplete code excerpts that are excluded from standalone compilation. This distinction matters: an all-snippets pass is not the same as every code example being complete, typed and tested.
- _tools/eval/tasks.jsonl contains 90 curated search tasks; the README reports 60 development and 30 held-out tasks, with a held-out hit@3 score of 93%. This is the source's recorded result, not an independent benchmark run by ChatGPT.
- _tools/localise_connected.py rewrites Markdown connected-note links, retaining same-section links and one cross-section bridge; it has a dry-run flag. It was inspected but not executed. It is a bulk documentation rewrite and would require backup/diff/review if ever adapted.
- Tool reports and code were inspected selectively. No script, index rebuild, Luau compiler, API checker, retrieval evaluator or consistency pass was executed in this audit.

### Vault tooling applicability

The toolchain assumes Python, a local filesystem, a Luau compiler binary and GitHub CI. It is not installed in ChatGPT, regular Claude or Android Rustudio by virtue of being present in Dropbox. Its concepts (small topic retrieval, dated API metadata, compile checks, allowlisted fragments, drift/conflict checks and held-out retrieval evaluation) are useful design references for a future project-owned knowledge workflow. Direct reuse or porting requires a separate tool/architecture review and review of the actual scripts and dependencies.



### Luau fundamentals and transactional inventory/pet/shop worked-build review — 2026-12-25

- **02 Luau Scripting: 20/20** root notes reviewed at TL;DR/checklist level. The section covers Luau fundamentals, strict typing, tables/strings/time, module lifecycle, events/connections, tasks/coroutines/yielding, attributes/tags, buffers, vectors/CFrames, performance, metatables/OOP, retries/error handling, parallel Luau, CollectionService, closures/upvalues, text filtering and Script RunContext.
- Further practical inventory references reviewed: Tools and Inventory Systems, Saved Inventory End to End, Pet Hatching and Following End to End, and Shop with Game Passes and Developer Products End to End. Their code explicitly labels itself reviewed-not-run. Their PlayerStore/service names and schemas are examples, not a drop-in replacement for Chop A Tree's profile system.
- Inventory principles: profile is ownership truth; stable UIDs identify unique copies; catalogue IDs identify item definitions; Tools/Models are equipped representations only; dense plain-data structures; one server mutation path; owner-only private inventory snapshots; bulk operations share item-protection rules.
- Pet principles: server weighted roll, server distance/cap/coin/cooldown validation, unique monotonic IDs, stable sort/tie-break, client-rendered cosmetic followers only where presentation is not gameplay authority, and one configuration source for both roll and displayed probabilities.
- Shop principles: passes are platform-ownership checks, Developer Products are receipt transactions; one receipt handler; no grant from client purchase-complete signals; record the unique PurchaseId with grant before acknowledging; unknown product does not silently grant another item. API names in examples must be independently version-checked due the Vault's receipt API discrepancy.
- Pet PlayerStore static issue: autosave, PlayerRemoving, BindToClose and rare-hatch SaveNow all call saveAsync, but there is no per-profile save serialization. Each call deep-copies the profile before yielding and then replaces the stored profile with that full snapshot. Overlapping writes from the same JobId can complete out of order; an older snapshot can overwrite a newer one. This is a real concurrency risk in the sample code as written, not a tested runtime failure. Do not reuse its standalone PlayerStore.
- Pet sample validation gaps: top-level template reconciliation does not validate nested Pets, Equipped, NextPetId types; PetConfig has no startup validation for non-empty odds, positive finite weights, or every referenced pet definition. The roll function can fail on an empty odds list or store an unknown pet kind if config is malformed. These are static robustness gaps.
- Pet sample values (StartingCoins, egg price, rarity weights, pet power, MaxEquipped, inventory cap, cooldown and range) are design examples only and conflict with Chop A Tree's unresolved egg/pet decisions. Do not adopt.
- Shop sample static issue: its multi-item applyGrant mutates inventory entry-by-entry, then may return false if final currency credit fails. A receipt retry could repeat earlier item grants because the transaction has already partially mutated the profile. The sample uses an outer pcall but does not use a structured finally/cleanup for its in-progress receipt flag if an unexpected error occurs after setting it.
- Saved Inventory sample static issue: SellUnique removes the unique item before checking the result of AddCoins; a zero-price item or rejected credit can consume the item without paying. SellStack also removes quantity before checking credit success; configured sale values that exceed bounds can be lost. No runtime test was run.
- A key lesson across these examples is that “no yield during mutation” prevents interleaving but does not itself guarantee durable atomicity. Plan the complete transaction, use a reliable return contract, record idempotency state and only announce success/acknowledge after the authoritative save protocol succeeds.

The Runtime and Data Safety Standard was expanded with a new section requiring all-or-nothing multi-resource transactions for item sales, egg hatches, stump conversions, bundles and receipts.


### Debugging Deep Dives review — 2026-12-25

All **9/9** notes in 23 Debugging Deep Dives were reviewed at TL;DR/checklist level. The highest-value methods were read more deeply:

- Reproduction: write exact start state, steps, expected/actual, attempts/failures, test environment, device, client count, latency, place version. Increase failure frequency with controlled conditions, not guesses.
- Isolation: find the first incorrect value/state, identify SERVER/CLIENT/BOTH, inspect both DataModels, and reduce code or data only in a copy.
- Bisection: disable scripts only in a separate copy; preserve dependencies; record each midpoint; use Git/version history to narrow the change window.
- Race debugging: enumerate yields and deferred events between cause and symptom; connect lifecycle events first and enumerate existing players/instances afterwards with idempotent guards; re-check Character identity after yields; do not use arbitrary sleeps as load-order fixes.
- DataStore diagnosis: inspect budgets and key versions; verify via uncached reads; distinguish throttling, failed saves, stale overwrites and session lock contention; do not remove or alter live locks without an approved recovery procedure.
- Client/server desync: classify missing, stale, divergent or out-of-order state; give each shared state one channel; persistent state is server-authored and reconstructible for late joiners, one-time events are separate, private inventory goes to the owner only.
- Physics diagnosis: identify assembly boundaries, root, mass, anchored state and network owner before editing motion code; use two or more clients to investigate ownership handoffs.
- UI diagnosis: inspect ancestor ZIndex/DisplayOrder, safe insets, overlays, clipping, actual input path and device-sized play mode—not only Edit mode.
- Live-server diagnosis: log place version/job tag, bound and sample log telemetry, keep state dumps read-only and gated, and use feature flags/kill switches only under the project's approval rules.

The AI Agent Task and Handoff Protocol now includes a formal reproduction/debugging evidence record and a reproduce → isolate → bisect → fix → regression-test workflow.


### Game-design and simulator progression review — 2026-12-25

All **32/32** notes in 10 Game Design and Genres were reviewed at TL;DR level. High-relevance notes were also read more deeply: Core Loops and Session Design, Progression and Pacing Design, First-Time User Experience and Onboarding, Retention and Return Hooks, Ethical Design and Player Trust, Balancing with Spreadsheets and Data, Simulator/RNG genre teardown, Simulator and Tycoon playbooks, Onboarding by Genre and Rarity Ladders/Drop Pacing.

Transferable findings:
- Express the loop in a short sentence with player verbs; each reward feeds a clear progression choice or useful sink.
- Prototype the core action without rewards before balancing the economy. Client-side feedback can be immediate while server authority confirms the action.
- Model the first session as arrival → control → first action → first reward → second loop → next goal. Use this as an evaluation method, not a mandatory feature/timing specification.
- Progression costs should be evaluated in minutes of income at the point of unlock; inspect the full ladder because a small exponential-base change compounds dramatically.
- Simulations should compare player archetypes/session patterns, include spending policy and stuck points, and use the same random seeds for A/B balance comparisons. Treat absolute DAU/retention predictions as guesses; use simulations for structural and relative comparisons.
- For rarity systems, use one versioned server-owned roll table. Keep weighted picks separate from independent chances, validate all values, calculate exact displayed odds from the actual roll logic, and log table version with important outcomes.
- Pity/guarantee mechanics change the effective distribution and need explicit rules for interactions, counters and multi-roll order. They are not automatically part of Chop A Tree design.
- Evaluate rare rewards with median, p90 and p99 wait times, expected item supply and long-tail player experience—not average odds alone.
- Rebalance the entire price ladder from one source model, not item-by-item. Never reset/rename production DataStores or alter saved currency as an ordinary balancing shortcut.
- Daily rewards and return hooks must be server-timed, idempotent and non-punitive. Grace days are more respectful than a hard streak reset; no paid streak repair or pressure-based purchase prompts.
- Avoid fake scarcity, resetting sales timers, confirm-shaming, loss-aversion pressure, accidental purchase placement, near-miss paid randomness, misleading odds and social status based on spending.
- Do not add paid random rewards or monetization mechanics via an external genre example. Direct, transparent progression is safer than pressure-driven chance mechanics.

The AI Production Quality Gates document now includes a Core-loop Clarity and Player Trust gate. This is a quality criterion only; it does not approve new retention, daily reward, social, purchase or random-reward features.


### Business, licensing, contributor and asset-handoff review — 2026-12-25

All **8/8** root documents in 28 Business and Careers were reviewed at TL;DR level. Four high-relevance documents were inspected in more depth: Legal Basics - IP Licenses and Assets; Open-Source Licenses for Roblox Libraries; Hiring Freelancers and Revenue Shares; Commissions Pricing and Contracts.

Transferable production requirements:
- Maintain an asset/library licence and source log. “Found online”, “free”, “public”, or “uploaded to Creator Store” does not automatically prove a right to use, modify, redistribute or commercially ship the asset.
- Track creator, uploader, source file, licence/permission, version/hash, export settings, Roblox asset ID and dependencies separately. Platform upload permission is not the same as legal ownership.
- A commissioned delivery brief should include deliverables, exclusions, source-file handoff, testing/acceptance bar, revision count, asset upload owner and ownership/licence terms.
- External contributors work in a copy or through file handoff; do not give unnecessary access to the live production place. Apply least privilege and remove access after the task.
- Keep editable sources and build/export manifests, not only the final Roblox asset IDs.
- These business/legal documents explicitly say they are not legal advice. For paid agreements, revenue shares, licences or ownership transfers, involve the owner's parent/guardian and appropriate qualified advice before committing.

The World and Biome Asset Production Standard was expanded with a contributor/third-party asset handoff section. This creates a general acceptance process only; no external contract, asset purchase, contributor access, payment or ownership transfer was initiated.


### Gameplay Systems section completion — 2026-12-25

All **41/41** notes in 09 Gameplay Systems were reviewed at TL;DR level, including the earlier in-depth reads of inventory, carrying/throwing, hitboxes, spatial queries, physics assemblies, currency/progression, prompts/interactions and RNG.

The remaining notes covered NPC behaviours, AI director budgets, squads/attack tokens, round spawning, damage order, enemy archetypes, kill credit, camera systems, pathfinding and fallbacks, downed/revive states, parkour, map voting, vehicle camera effects and ambient wildlife.

The cross-cutting observations:
- Zone membership should be resolved from server-side point-in-volume/spatial query logic with deterministic priorities/hysteresis. Do not depend on Touched/TouchEnded as the sole zone source.
- Player-chosen interactions use prompts; touch events are for physical contact and must be deduplicated; every interaction checks distance, ownership, state, rate/cooldown and server-side outcome.
- Carrying/throwing is a multi-step state transition with one guarded release path for death, disconnect, interruption, zone change and failed setup. The current Chop A Tree stump rules remain the source of truth.
- Hitboxes/damage use server-owned stats and one damage/interaction pipeline. Client markers/animations are feedback, not proof of a hit.
- Server NPCs are only appropriate where their decisions affect gameplay. Cosmetic wildlife, pets and ambience should be client-side where possible, distance-gated and pooled/bounded.
- NPC AI and physics work should use tick budgets, distance/zone gating, cleanup and explicit ownership. Do not add vehicle, combat, shooter, survival or parkour features from unrelated examples.
- Weather gameplay effects are server-owned; clients render/interpolate. Client-rendered fog cannot determine sight or rewards.
- Round/quest/timer state uses server timestamps and server-observed completion, not client clock or client-reported “done”.
- Damage/status-effect math needs a single documented order of operations and one owner per affected stat. Do not allow multiple systems to write WalkSpeed/Health independently.

This 41/41 mark refers to summary-level review, not implementation or verification of all examples.


### Economy Design Deep Dive — complete 7/7 summary and selected deep review — 2026-12-25

All seven notes in 48 Economy Design Deep Dive have now been inventoried and reviewed at summary level. Four core documents were also read in detail: Pricing Curves and Upgrade Costs; Economy Telemetry and Balancing Live; Currency Architecture - Soft Hard and Event Currencies; Player-Driven Trading Economies. Earlier passes read the detailed simulation and drop-table/pity guides.

Key additions from the deep review:
- Every upgrade track needs a cost curve and a benefit curve. Compare income upgrades by payback time and power upgrades by time saved on content. Compute a greedy purchase path across all affordable tracks to identify one track dominating the rest.
- Coarse price rounding can unintentionally steepen an exponential curve. Keep unrounded values in analysis, apply one documented rounding rule, then test monotonicity after rounding.
- Economy telemetry should be logged once from the authoritative transaction/wallet point, after the actual state change succeeds. Keep stable transaction type/SKU identifiers.
- Track hours of income held, median/p90 time-to-afford, sink/faucet ratio, item supply, and conversion funnels by progress cohort rather than whole-population averages. Player mix changes can create Simpson's-paradox-like misleading trends.
- A custom telemetry backend is not automatically necessary. Check whether built-in analytics can answer the question before building extra data collection/storage.
- Each currency should have a distinct purpose. The current Chop A Tree design has one approved gameplay coin economy; do not add event/hard/secondary currencies or conversions without a new owner-approved design.
- Currency conversion can create arbitrage loops when the product of best-case conversion rates around a cycle exceeds 1. Test conversion graphs before approving any multi-currency system.
- Player trading changes the economy: item copies accumulate, price manipulation and scams become operational burdens. The reference itself advises against player markets for power-progression games and small teams without moderation capacity. Trading is not in current Chop A Tree scope; do not implement or plan it without explicit approval.
- The Economy Simulation and Progression Analysis Standard was expanded with upgrade payback/competing tracks, price rounding/monotonicity, cohort telemetry and currency/trading scope safeguards.



### Animation, rigging, VFX/audio and material-production deep review — 2026-12-25

The 08 Animation recursive inventory contains 130 Markdown files across its root and eight subfolders. Earlier passes reviewed each subfolder at summary level. This pass re-read selected implementation-critical notes at greater depth: Markers and Events; Replication and Ownership; Animation Asset Permissions and Groups; Animator/Animation Objects; R15 Rig Anatomy; Creature Rig Conventions; Animation Data from Blender to Roblox; Importing Models and Rigs; Blender Armature and Bone Roll; FBX vs GLB export; Weapon Swing Design; Animation Review Checklist; Animation Quality Standard; Equip/Draw systems; Weapon/Combat Animation; VFX Timing with Animation; Animation LOD; Performance and Memory; Testing Animations in Studio and related timing notes.

Key rules:
- Animation markers are useful for local sound/trail/flash timing, but they are not a server security boundary. Server-approved chop timing, range and damage must remain authoritative.
- Use one Animator under the intended rig; create/own it correctly and cache tracks. Do not create duplicate Animators to work around permission or rig problems.
- A clip that fails permission/loading may silently have zero Length. Every published clip must be checked in the game-owning experience, not only in Studio.
- Maintain a stable R15 or creature rig family. Bone/joint names, hierarchy, rest pose, bone roll and axis must remain consistent. A name match alone does not guarantee a shared clip fits.
- Blender export needs an explicit calibration clip for scale, forward/up axes, root motion and bone roll. Keep source .blend, textures and exporter settings.
- Import into a scratch place, locate by known content rather than selected object/name assumptions, validate hierarchy/pivot/scale/facing/clips/markers, then use an idempotent prepare step.
- Animation LOD may skip cosmetic pose writes, but must not skip gameplay time or authoritative state transitions. Avoid remote marker-based damage.
- Track listeners, animation tracks, procedural controllers and temporary instances need explicit cleanup. Test clip speed extremes, death/respawn, tool unequip and interrupted actions.
- For Chop A Tree chopping, the local animation can provide immediate anticipation and feedback; server cadence and approved axe/tree formulas decide the actual chop. Animation length must not redefine the approved 0.6-second swing cadence.

### Rig and concept asset inventory

- **18 Rigs and Skeletons:** nine rig families with Blend/FBX/GLB exports (where supplied), plus a Skeleton Library note. Representative rig sheets were previously previewed. No rig was opened in Blender, imported to Roblox Studio or tested. The source library itself states these rigs are unverified in Studio.
- **19 Concept Sheets:** one concept/index note and ten PNG rig-sheet images, including R6/R15, wolf, bird, serpent, spider and weapon rigs. Representative sheets were previewed; not every image was individually studied.
- **45 Procedural Blender Assets:** all 12 root Markdown guides reviewed at summary level; 11 Python generators statically inspected. None of the scripts was run and none of their output was imported or tested.
- **44 Materials and Surfaces:** all 8/8 documents reviewed; this pass rechecked Terrain Materials, MaterialService variants, PBR workflow, baking, stylised-vs-realistic pipelines and tiling/trim sheets.
- **07 Lighting VFX and Audio:** all 6/6 documents reviewed; this pass rechecked VFX Design Playbook, Sound Fundamentals, Collectible Pickup FX, Blender VFX previews, audio licensing/upload rules and weather replication.

### Additional original project standards

Two new project standards have been added to this PR branch:
- 00 Admin/Animation and Rig Integration Standard.md — rig selection, Blender export, markers vs server authority, Animator ownership/replication, interruption cleanup, asset permissions and mobile animation budget.
- 00 Admin/VFX and Audio Production Standard.md — server-confirmed effect timing, client-side presentation, effect pooling/budgets, sound groups/mix, audio rights and live permission checks.

AI Start Here.md links both documents.

The existing World and Biome Asset Production Standard.md was expanded with a material pipeline section: shared stylised material library, selective PBR, texture/map budgets, tiling/trim reuse, moderate baking and phone-based sign-off.

All of these are documentation-only additions. No Blender execution, Roblox import, animation upload, audio upload, model replacement, place edit or publishing was performed.


### Final game-math and level-design coverage pass — 2026-12-25

- **40 Game Math: 7/7 substantive notes plus the start hub** reviewed at TL;DR/checklist level. This covers probability/statistics, curves/paths, big-number precision, rotations/quaternions, interpolation/easing, intersection/collision and dot/cross products.
- **33 Level Design: 10/10 substantive guides plus the start hub** reviewed at summary/checklist level. Relevant scope includes lobby/hub, flow/sightlines/landmarks, spawn/safe zones, map bounds, teaching through spaces, heatmaps, instanced interiors and objective/arena/obby references.
- **34 Procedural Generation: 6/6 substantive guides plus the start hub** reviewed at summary/checklist level. This includes WFC, deterministic seeds, streamed/infinite worlds, procedural loot, terrain/noise and room/dungeon generation.

Additional math lessons:
- State the representation and precision limit for every important numeric field. Do not pass large currency, timestamps or IDs through Vector3/CFrame/float32 containers.
- Validate finite numbers before persistence and after multipliers; prevent NaN and infinity from entering a profile.
- Probability design uses chance-to-hit by a given number of attempts and percentile waits, not the mistaken “1 in N means within N tries” intuition.
- Use explicit stacking definitions for relative/additive/independent multipliers and disclose capped effects accurately.
- Zone and hit tests must name their geometric shape and handle degenerate/parallel rays and origins inside shapes. Point-in-volume tests are preferred for zone membership; Touched is not a zone-state database.
- Motion along a curve should use arc-length spacing and stable frames; frame-by-frame accumulation can drift, especially over long sessions.
- These are engineering references; no gameplay formula, map layout or probability table was changed by this review.

The audit status remains PARTIAL. The remaining large review targets are selected parts of 25 Physics and Vehicles, 13 Production and Case Studies, 51 2D Game Development and portions of the large API Atlas/engine-reference subfolders; some are low relevance to the current game and will remain reference-only rather than be copied into Chop A Tree standards.


### Player QoL and production/case-study completion — 2026-12-25

- **58 Player QoL and Game Tweaks: 28/28** documents reviewed at TL;DR level. Topics include settings/persistence, accessible palettes/text, camera/comfort, respawn, safe-area UI, purchase receipt feedback, mobile layout, notifications, AFK, confirmation/undo, save indicators, tutorial skip, low-end graphics, audio buses, controller, hold/toggle inputs, rebinding, server hop/rejoin, first-session loading, inventory UX, aim assistance and friends/parties.
- Reusable points: one typed settings schema with server sanitisation; debounce and batch persistence through the profile path; settings available from the start; a single notification presenter with bounded queue; purchase pending/granted/delayed feedback; no client-authoritative cooldown or movement setting; hold/toggle state resets on death/menu/focus loss; use live PreferredInput/glyph adaptation; preserve inventory scroll and selection with stable UIDs; settings should remain accessible and comfort controls should not remove critical gameplay feedback.
- Platform block/mute guidance is conditional and should be checked against current Roblox APIs/policy before any social feature. It does not approve adding trading, friends, party, voice or server-browser features to Chop A Tree.

All **19/19** notes in 13 Production and Case Studies were inventoried and reviewed at TL;DR level. Five high-value documents were read more deeply:
- **Fast Join and Deferred Loading:** ReplicatedStorage content is part of the join cost; measure connect/load/ready/playable by device; keep ReplicatedFirst small; defer nonessential content; keep Workspace streaming-safe; a loading screen alone is not an optimisation.
- **Asset Pipelines:** source → export/upload → install → place/wire → verify; deterministic names and upload ID maps; dry-run, idempotent, reversible installers; place from a library folder, not raw import; verify geometry/materials/pivots/placement numerically.
- **Release Process and Rollbacks:** Edited, Saved, Published and servers restarted are separate states; old servers may keep running old code; use kill switches and versioned data changes; a place rollback does not restore DataStores or uploaded assets.
- **Live Incident Response:** detect → assess severity → contain → diagnose → fix → recover players → communicate → post-mortem. Data/Robux impact starts as highest severity; contain ongoing loss before investigating; prefer a known rollback over an untested hotfix when cause is unclear.
- **Disaster Recovery:** recovery needs separate plans for places/code/assets/accounts/data. Data restore must be deliberate and account for legitimate progress since the incident; source docs contain dated DataStore version-retention facts that require current verification.

The Mobile UI and Release Verification Standard was expanded with join-time/deferred-loading requirements: measure loaded/ready/playable stages by real device, audit all-client replicated content, keep ReplicatedFirst small, defer nonessential assets and make streamed Workspace references safe. No Roblox project or place was changed.



### Physics and physical-world interaction review — 2026-12-25

The 25 Physics and Vehicles folder contains 20 documents. Selected notes were read in more depth where they overlap with Chop A Tree: Physics Assemblies and Constraints; Mover Constraints and Physics Controllers; Grabs, Carries and Throws; Ropes/Chains; Destruction/Fracture; and Moving Platforms. Earlier passes sampled Network Ownership, physics performance, and vehicle ownership/spawning.

Relevant findings:
- Roblox physics operates on assemblies, not Models/folders. A rigid weld/Motor6D can merge parts into an assembly; an anchored part makes the assembly anchored; root selection and massless settings affect the result.
- Network ownership determines which computer simulates an unanchored assembly. A client-owned physics position or Touched event is never proof of legitimate ownership or a reward.
- Mover constraints need deliberate attachments, finite force/torque limits and cleanup. Infinite/rigid settings can cause jitter, tunnelling or force conflicts.
- For a carry/drop object, use one guarded server transition and explicitly restore collision/touch/query/mass/attachment/ownership flags on release. Test with multiple clients and network latency.
- Player-to-player grabs are a distinct, high-risk mechanic because two client-owned character assemblies can merge. That tutorial's escape/victim control logic is not applicable to a stump. Do not import it into the stump system.
- Cosmetic destruction should normally be a server state change plus client-side pooled debris. Server physics fragments are reserved for cases where the fragments actually affect gameplay.
- RopeConstraint is a maximum-distance tether, not a flexible rope with collisions or wrap-around. This is useful only if a future approved mechanic needs a tether; not a reason to add ropes.
- Most vehicle suspension/steering/gearbox content is outside Chop A Tree's current scope.

The Gameplay Interaction and World-State Standard now explicitly distinguishes world-object carrying from player-to-player carrying and documents server-owned tree/object state with client-only debris for cosmetic destruction.


### 2D Game Development section review — 2026-12-25

All **10/10** notes in 51 2D Game Development were reviewed at TL;DR level. The section covers ScreenGui-based game loops, sprite sheets, 2D collision/platforming, 2.5D camera locking, pixel-art export, GUI replication, EditableImage and tilemaps/parallax.

Most of the full 2D engine architecture is not applicable to Chop A Tree's 3D world. Reusable limited lessons:
- Sprite sheets require explicit frame-pixel coordinates, padding/extrusion and correct ResampleMode; avoid per-frame Image swaps.
- Fixed-step simulation with accumulator, frame-time clamp and interpolation helps deterministic tests and frame-independent logic, but do not build a custom 2D physics engine for Chop A Tree.
- Tile visuals and collision data should remain separate if any grid-based UI/map asset is introduced.
- EditableImage is device/permission/budget sensitive; avoid making essential game UI depend on it without fallback and low-device testing.

No 2D game subsystem or EditableImage feature was added or approved.


### Physics and Vehicles section completion — 2026-12-25

All **20/20** notes in 25 Physics and Vehicles have now been reviewed at TL;DR level. The section covers physical assemblies/constraints, network ownership, moving platforms, ropes, destruction, vehicles, projectiles, aircraft and boats.

Only a small portion is directly relevant to Chop A Tree:
- Know the physics assembly root, mass and network owner before attaching objects; a large welded prop can affect root selection if not massless.
- Gameplay-critical unanchored objects need deliberate network ownership; do not trust client-owned Touched/physics as reward evidence.
- Mover constraints require explicit attachments and bounded force/torque; do not use unlimited force as a shortcut.
- Cosmetic debris can be client-side pooled effects; physical fragments are only justified if they alter gameplay.
- Fast moving interaction/projectile checks use swept casts and server validation rather than Touched alone.
- Streamed world/vehicle templates need deliberate streaming modes and low-end device testing.
- Vehicle steering, suspension, flight, boats, multi-seat roles and racing AI are not part of current Chop A Tree scope and are not promoted into project standards.

All vehicle-specific numbers and API claims are reference examples, not settings for Chop A Tree. Current Roblox physics APIs must be verified against official docs before implementation.


### Game teardown and thumbnail/store-page review — 2026-12-25

- **59 Viral and Trend Game Teardowns:** all 16 substantive teardowns were reviewed at TL;DR level; the start page is a navigation hub.
- **60 High-Craft Game Teardowns:** all 17 substantive teardowns were reviewed at TL;DR level; the start page is a navigation hub.
- **61 Thumbnails and CTR:** all 7 substantive guides were reviewed at TL;DR level.

Transferable observations:
- Copy mechanisms, not another game's characters, names, art, assets or surface theme.
- The first action and first reward should be understandable without a text wall; the onboarding experience needs real player testing.
- Server owns inventory, currency, catches, pickups, round/survival outcomes and progression. Predictive client feedback may be used where appropriate, but the server validates the outcome.
- Keep visual effects and physics debris bounded. Common actions should not produce high-cost presentation.
- Give the player clear telegraphs, feedback and counterplay; do not turn high engagement into pressure, fake scarcity or manipulative offers.
- A successful game's feature mix is not evidence that a particular mechanic caused its success. Treat teardowns as hypotheses and test the actual Chop A Tree loop.
- Thumbnails and icons should remain readable at small phone size and in grayscale, show the true in-game experience and avoid implying features that are not shipped.
- Store-page experiments require a pre-written hypothesis, one interpretable variable, a meaningful sample/time window and retention/quality guardrails. Do not optimise raw click-through at the expense of player expectations or post-click play-through.
- No paid ad campaign, creator deal, competitor asset use, paid random system or unapproved retention mechanic is proposed by this review.

These sections are design/marketing references, not engineering authority and not approval to change Chop A Tree's art direction or monetization.


### GitHub integration status correction — 2026-12-25

The owner confirmed PR #68 was merged. PR #69 was also subsequently merged into `main`:
- PR: https://github.com/arima-ki/Chop-A-Tree/pull/69
- Merge commit: `7110fc326a9bcbb3bd5b98b841c0c334975b4bfe`
- Final PR state at verification: closed, merged, not a draft.
- 12 changed files; 2,834 additions; 0 deletions.

The merged PR includes the project-specific standards and navigation updates listed in its description. Earlier draft wording in the PR description saying it remained a draft is stale; the actual GitHub metadata confirms it was merged.

This records documentation integration only. It does not mean all Dropbox content was mirrored, all source claims independently verified, or any Roblox implementation was performed.


### Final agent-tooling / open-questions source review — 2026-12-25

The remaining high-value AI Agent Vault and Complete Agent Optimization references were inspected:

**AI Agent Vault**
- Read the full `Open Questions - Whole Vault.md` (27,527 characters, 225 lines), including its documented platform changes, doc-vs-doc conflicts, reference-project discrepancies, compliance risks, unresolved items and rounds of additions through modelling.
- The note explicitly warns that many API names, defaults, quotas and policy statements are dated October 2026; some topics conflict between official docs, DevForum posts, measurements and the reference project.
- Important unresolved areas include DataStore/MemoryStore details, chat changes, texture and rendering limits, streaming semantics, physics/network ownership, UI behaviour, Blender import/export, and policy edge cases. Its "not verified anywhere" list is not a set of facts; it is a list of gaps.
- Read the AI Skills Start Here index again. It defines ten skills and says executable `SKILL.md` files live under the plugin's `skills/<name>/` folders. Those executable files were not present in the supplied Dropbox AI Agent Skills root folders; only the ten human-readable companion descriptions in AI Agent Vault were available and reviewed.

**Complete Agent Optimization: code-check hook**
- Read `hooks.json`, `hooks/README.md`, `rules.tsv`, the POSIX shell wrapper, the AWK engine, and the PowerShell engine at source level. The hook is a Claude Code PostToolUse checker for 17 known Luau/Roblox mistake families, with matching rules shared between two platform engines.
- It is a heuristic scanner, not a Luau parser, type checker, compiler, test runner, or security proof. It does not resolve required modules; it infers client/server from paths; multi-line constructs can be missed; edit-scope matching is text-based; and the two engines must remain in parity.
- A PostToolUse `decision: block` does not undo the already-completed write/edit; the README explains that it supplies a strong finding to the agent after the tool result. The hook itself exits successfully even when it finds errors or cannot run.
- Rules such as unvalidated remotes, DataStore wrapping, receipt idempotency, paid-random policy, and connection leaks are useful review prompts, but a finding or absence of a finding is not proof. Human review and actual tests remain required.
- The scripts were **not executed**. No hook was installed in Claude Code, ChatGPT, Rustudio or the repo. The source's parity/test claims were not independently reproduced.

**Complete Agent Optimization: benchmark**
- Read the benchmark README, DESIGN, grading rules and v2.5 held-out summary. The report claims results across held-out sets C-F; C/D/E each used two runs per arm and three graders, while F was smaller (two current-plugin runs, one plain run and two graders).
- The benchmark author discloses that question writers and graders are Claude models, the same model family as the system being tested; main-agent token counts exclude lookup sub-agent tokens; and the sets are small. The benchmark also tests a retrieval/plugin package in its intended Claude Code environment, not ChatGPT's current tool setup or the Chop A Tree workflow.
- Treat every reported score as a **source-reported benchmark result**, not an independently reproduced performance guarantee. It cannot establish that ChatGPT or regular Claude will achieve the same improvement.
- The aggregation script was read statically but not run; raw JSON runs and grades were not exhaustively re-analysed.

**Current integration**
- PR #68 was merged (owner confirmed).
- PR #69 was also merged: merge commit `7110fc326a9bcbb3bd5b98b841c0c334975b4bfe`, 12 files changed, 2,834 additions, 0 deletions. The audit log now records the merged state.
- The current `main` audit record includes later owner/agent additions beyond the initial PR summary; this review did not rewrite or remove those entries.

This completes the high-priority source-reading pass for the agent instructions, unresolved-questions index, hook architecture and benchmark methodology. It does **not** complete a line-by-line read of all 1,457 AI Agent Knowledge notes, every vault/index entry, every raw benchmark record or every binary asset.


### AI Agent Vault retrieval-index review — 2026-12-25

The complete `SYMPTOMS.md` (67,882 characters, 370 lines) was reviewed by section. It contains 250+ symptom → likely cause → fix → linked-note entries across 19 categories: camera, lighting/rendering, UI/mobile, input, animation/rigs, VFX, audio, physics/network ownership, combat, remotes/replication, DataStores/dupes, monetization/receipts, performance, script errors/load order, Studio/tooling/MCP, modelling/import, streaming/loading, security/exploits and publishing/live issues.

For Chop A Tree, the highest-value symptom clusters are:
- repeated pickup/coin awards from multi-part `Touched` events; use a server-side claimed/debounce state before awarding;
- zone exits missed by `TouchEnded`; use server spatial queries/region checks;
- client-owned physics or unowned props used as reward evidence; validate on the server and set deliberate network ownership;
- duplicate or lost purchases, receipt retry, player profile not loaded, and odds/display mismatch;
- default data replacing a failed load, Studio writing to live DataStores, and session/leave-save races;
- remotes hanging through `InvokeClient`, private state replicated to the wrong players, and unbounded effect fanout;
- memory/connection leaks, mobile foliage/rendering costs, and measuring frame spikes on the actual device;
- imported Blender assets at incorrect scale, wrong pivots/grips, blurry inconsistent textures, and scripts that work in Studio but fail live.

The file itself says each line is only a short summary and instructs the reader to open the linked note before changing code. It is a retrieval index, not sufficient implementation evidence by itself.

The complete `INDEX.md` (340,752 characters, 1,505 lines) and `INDEX_SLIM.md` (216,299 characters, 1,504 lines) were fetched and structurally inspected. They provide machine-readable note inventories and approximate token counts for 62 sections; asset folders 20 and 30 are explicitly not indexed. These indexes were not treated as a substitute for reading the underlying notes.



### Economy design and player-QoL source pass — 2026-12-25

All **7/7** notes in 48 Economy Design Deep Dive were reviewed at TL;DR plus relevant mistakes/checklist level:
- Pricing Curves and Upgrade Costs
- Economy Telemetry and Balancing Live
- Drop Tables, Rarity and Pity Systems
- Currency Architecture
- Player-Driven Trading Economies
- Simulating an Economy Before Launch
- section hub

Directly useful to Chop A Tree:
- Write both cost and benefit curves for each progression track; compare benefit per coin on the actual greedy purchase path, calculate payback time and natural caps, and test multiplicative stacking.
- Use one named, versioned data table for drops. Keep weighted picks separate from independent chances; compute expected drops and pity distributions, test roll-by-roll and diff changes.
- Run deterministic simulations with the same seeds for baseline and proposed balance changes. Include casual/regular/high-engagement player archetypes, session-length distributions, stuck-dependent churn and endgame currency accumulation. Use the model for comparisons, not absolute launch forecasts.
- Economy telemetry should originate from the authoritative wallet after a successful mutation, use stable transaction/SKU identifiers, and segment by progression cohort/config version. Reconcile sources and sinks.
- Do not introduce tradeable progression items, premium currency trading or a player market just because the reference contains a trading-economy note; Chop A Tree's current approved design does not authorize those features.

Selected **58 Player QoL and Game Tweaks** notes reviewed (11 of 28):
- Settings Menu Essentials and Persistence; Inventory QoL; Purchase Receipts and Purchase History UI; Notification Queues; AFK Detection; Confirmation/Undo; Autosave/Ping/Error Feedback; Graphics/Performance Toggles; Hold vs Toggle Controls; Loading Screen Skip/First-Session Goals; Top 25 QoL Wins.
- Transferable points: server-owned settings schema with bounded values/rate; persist only overrides; stable inventory IDs and sort tiebreaks; server-enforced locks in every destructive path; receipt UI must reflect server receipt state; no second client-side purchase grant; one bounded notification queue; no fake "saved" timer; do not let premium/trade actions proceed when persistence is known to be failing; keep gameplay telegraphs enabled on Low graphics; clear toggled movement states on death/menu/focus loss; loading screens need real ready signals and hard timeouts.
- These are source design patterns, not approvals to add trading, AFK rewards, new settings, purchases, or additional first-session rewards.

Coverage: 48 Economy Design Deep Dive 7/7 complete at summary/checklist level. 58 Player QoL 11/28 selected; 17 remain unreviewed.


### Player QoL section completion — 2026-12-25

All **29/29** files in 58 Player QoL and Game Tweaks were reviewed at TL;DR/checklist level, including the start page and QoL audit checklist. Topics include accessibility, camera/comfort, respawn, UI scale/HUD, settings, purchase receipts, mobile button layouts, notifications, AFK, confirmation/undo, autosave feedback, low-end graphics, audio, controller, sprint/equip controls, loading, inventory, aim assist, tutorials, social blocks, server hop and friends/parties.

The original Mobile UI and Release Verification Standard now adds project-specific guidance for:
- one validated settings schema and device-specific preference buckets;
- a shared comfort gate and preserving gameplay-critical telegraphs on Low graphics;
- one owner for camera/FOV properties and safe reset paths for hold/toggle controls;
- colour-independent information and platform text-size support;
- safe-area touch layouts, controller focus, and non-hover-only tooltips;
- server-side block-state checks for any future social interactions;
- server-controlled respawn, real loading readiness/timeout, honest save status, typed rejection feedback and server-confirmed purchase UI.

These are production standards, not approvals to introduce the source's optional features (trading, AFK income, custom button editing, friends/server browser, aim assist, or new purchase flows).


### Roblox Platform Features section review — 2026-12-25

All **18/18** files in 49 Roblox Platform Features were reviewed at TL;DR plus relevant common-mistake/checklist level. Topics include invitations/referrals, CaptureService, platform changes, regional paid-random rules, badges, avatar/social surfaces, subscriptions, console/VR, discovery/monetization, engine limits, experience notifications, Server Authority/Input migration, commerce, API renames, DataStore/cloud changes, engine/API changes and age/policy rules.

Project-relevant lessons:
- A prompt being opened or closed is not proof that an invited player arrived or qualified; referral rewards need server-observed qualification and idempotent cross-server delivery.
- Badge awards belong on the server, should confirm badge availability, and need duplicate protection; a saved achievement ledger can remain the game's source of truth.
- Policy checks must be server-side and fail closed on missing/error states; inspect indirect Robux-to-currency-to-random-reward paths, not just the final egg/crate prompt.
- Platform social/block state must be respected by custom player-to-player interactions.
- Do not trust teleport launch data for currency, inventory or loadouts; load authoritative state from the destination's persistent data.
- Platform UI, subscriptions, commerce, CaptureService, console and VR features are optional and are not automatically part of Chop A Tree's scope.
- New code should avoid known deprecated names, but do not mass-rewrite working code without a reviewed change plan.

**Critical source limitation:** the section is explicitly a 2025–2026 platform snapshot and contains dated quotas, policy eligibility, rollout dates, renamed APIs and some unresolved contradictions. It is useful as a change-alert checklist, not as a current API/policy authority. Every version-sensitive statement must be rechecked against the official Roblox Creator docs and current project implementation before use.

Coverage: 49 Roblox Platform Features 18/18 summary/checklist reviewed. No platform settings, monetization, social feature or published place was changed.


### Community and moderation section review — 2026-12-25

All **7/7** files in 26 Community and Moderation were reviewed at TL;DR/checklist level:
- Text Chat Customization with TextChatService
- Groups, Roles and Permissions for Studios
- Player Reports and In-Game Moderation
- Discord Servers for Roblox Games
- Voice Chat and Safety Features
- Working with Content Creators
- section hub

Project-relevant safety principles:
- Player-to-player chat must use Roblox's platform chat system and its age/eligibility controls. Do not pass raw player chat through custom remotes or build an unfiltered parallel chat channel.
- Any future player-created names, signs, descriptions or other public text need server-side filtering before display, with bounded rate and moderation paths.
- Custom trades, invites, parties, or other player interactions must respect platform block state on the server, in both directions.
- Provide access to Roblox's platform report tools and a simple in-game rule-report path; rate-limit reports and keep the data minimal.
- Staff privileges are server-checked, least-privilege, logged and reviewed; never trust a client-side username/role flag.
- External community links, creator campaigns and voice chat are optional and policy-sensitive; they are not required game features. Do not add them without a separate approval and current policy review.
- Any enabled social/voice feature must have a non-social gameplay path and must not gate progression or rewards behind voice participation.

Coverage: 26 Community and Moderation 7/7 summary/checklist reviewed. No chat, voice, external link, moderation, group permission or social feature was enabled or modified.


### Production and case-study section completion — 2026-12-25

All **19/19** root files in 13 Production and Case Studies have now been reviewed at TL;DR/checklist level or, where no TL;DR exists, by heading and relevant section inspection. This includes planning/scoping, team roles, asset pipelines, join/deferred loading, live incidents, phone UI, release/rollback, shared-place safety, lessons learned, enemy roster migration, AI-agent production, documentation, melee-game post-mortem, place cleanup, 30-day launch planning and disaster recovery.

Direct project lessons:
- Keep an ownership map for scripts/assets and an edit lock/hand-off for shared hot files; record the request, changed paths, verification level and revert.
- Every asset family should have source, exporter, installer, placer and verifier stages. Install into a reusable library first; dry-run, idempotency and reversible records are required.
- Preserve a canonical source file and asset ID map; don't rely on one Roblox import or uploaded asset as the only copy.
- Build a new asset pipeline to a small vertical slice before mass generation; run measurable geometry/scale/pivot/collision/material checks.
- Join readiness needs measured client/server timestamps and device cohorts; a polished loading screen is not a join-time fix. Keep ReplicatedFirst and replicated content small.
- Release gates include server remotes, data/rejoin/shutdown/purchase, asset ownership/permissions, low-end phone, analytics and rollback. Old servers may continue running old code.
- Incidents involving data or Robux require containment first, a timestamped timeline, test-place reproduction and an inspected recovery path; never restore a guessed snapshot while a player is online.
- Do not delete source assets or place instances based on name search alone. Prove references and preserve a rollback.
- The source's AI-agent case study advocates independent blind review and recording failed attempts as well as successes; it is a source methodology, not proof its scoring rubric is universally valid.

The current project standards already cover task handoffs, quality gates, asset pipeline integrity, release verification and recovery. This review does not authorise deletion, publish, live configuration changes, data restoration or a new game launch plan.


### Level design and procedural generation completion — 2026-12-25

- **33 Level Design:** 11/11 root files reviewed at TL;DR/checklist level, including Playtest Heatmaps. Heatmaps should use versioned map identifiers, quantised cells, aggregated counts rather than player IDs, batched writes and before/after comparison. No live player tracking or analytics pipeline is approved by this note.
- **34 Procedural Generation:** 7/7 root files reviewed at TL;DR/checklist level, including Wave Function Collapse and its hub. Useful principles: stable seeded generation, bounded retries, global layout constraints before local solving, directed edge/socket rules, deduplicated rotations, filler tiles and measured contradiction rates. Procedural generation is not required for the current fixed six-biome map unless separately approved.
- **40 Game Math:** all 8/8 root files reviewed at TL;DR/checklist level across probability/statistics, curves, collision/intersection, vectors, big-number precision, rotations/quaternions and interpolation/easing. Numeric representations must be selected for the actual value range; avoid lossy float32 transport for large currency/time values and use percentiles/distributions for rare outcomes rather than averages alone.

No procedural map generator, heatmap collection or new analytics feature was implemented.


### Gameplay Systems targeted review — batch 1 of 4 — 2026-12-25

The first 10 of 41 notes in 09 Gameplay Systems were re-read at TL;DR/checklist level:
- Zone Detection; Character Select/Class Systems; Squad AI Attack Tokens; Raycasts/Shapecasts/Spatial Queries; Downed/Revive States; Pathfinding Edge Cases; Gun Feel; Police Chases/Wanted Levels; Spawn Director; Explosions.
- Directly applicable: data-driven zones with explicit priority and hysteresis; spatial queries rather than relying on Touched/TouchEnded; one server-owned damage/state pipeline; validated prompt interactions; bounded NPC/AI attack tokens with release on every exit path; pathfinding goal projection and stuck detection; and deduplicated, cover-aware radius damage.
- Most combat, police, round-spawn and gun-specific mechanics are not part of Chop A Tree's approved scope. Their architecture patterns are reference-only.

Coverage for 09 Gameplay Systems remains in progress; this batch is not a complete review of the 41-note section.


### Gameplay Systems targeted review — batch 2 of 4 — 2026-12-25

The next 10 of 41 notes in 09 Gameplay Systems were reviewed at TL;DR/checklist level:
- Tools and Inventory Systems; Damage Formula Pipeline; Spawning Teams and Rounds; Physics Assemblies and Constraints; Hitboxes and Hit Detection; Enemy Archetype Kit; Kill Credit/Assists; Camera Obstruction; Visual AI Debugging; Characters and Humanoids.

Chop A Tree-relevant lessons:
- Persistent inventory is profile data; Roblox Tool objects are only an equipped/held representation. The server validates ownership, catalogue identity, cooldowns, capacity and every bulk/destructive path.
- Plan economic/state mutations before applying them; avoid yielding between validation and commit. Use one transaction owner and idempotency keys.
- All gameplay damage should pass through one canonical server pipeline, with documented order and per-swing target deduplication. Client animation markers can align presentation, but are not a security boundary.
- Server owns gameplay-critical physics assemblies; character-carried decorative props should not accidentally alter assembly mass/root selection.
- Debug visualisation should be client-side, opt-in, distance/selection-limited and fed by bounded records; do not create permanent neon debug geometry in the live world.
- Spawn/round systems are state machines, but the current Chop A Tree world is not a round-based game.

Coverage for 09 Gameplay Systems is now 20/41 notes in this continued pass; remaining 21 are not yet reviewed in this pass.


### Gameplay Systems targeted review — batch 3 of 4 — 2026-12-25

The next 10 of 41 notes in 09 Gameplay Systems were reviewed at TL;DR/checklist level:
- Ranged Enemy Tactics; Quests and Objectives; Camera Systems; Grabs/Carries/Throws; Custom Character Controllers; Status Effects; Progression Levels/Unlocks; Mover Constraints; Economies/Currencies; Pathfinding.

Directly useful lessons:
- Carrying is a guarded state transition: server validates distance/state/zone/immunity and every exit path funnels through one idempotent release/cleanup routine.
- Timed effects should use server timestamps and explicit stacking rules; contested properties such as WalkSpeed have one owner that recomputes from modifiers.
- Progression costs should derive from one income model and be enforced from saved server state, not client-visible unlock UI.
- Camera effects remain client-only presentation with one owner per FOV/camera property and guaranteed restoration.
- Player movement may use client responsiveness, but the server validates results conservatively and corrects; do not trust client WalkSpeed or cooldown values.
- NPC pathfinding needs per-size agent parameters, floor-projected goals, waypoint timeouts, progress-based stuck detection and bounded recomputes.
- Currency transactions remain server-owned, validated, non-yielding during mutation and logged after commit.

Coverage for 09 Gameplay Systems is now 30/41 notes reviewed in the continued pass; 11 remain.


### Gameplay Systems section completion — 2026-12-25

All **41/41** files in 09 Gameplay Systems have now been reviewed at TL;DR/checklist level. This includes the final NPC AI and difficulty-tuning notes; previous batches covered zones, interaction prompts, inventories, damage/hitboxes, carries, progression/economy, physics, cameras, pathfinding, quests, RNG, parkour, rounds, wildlife and other genre-specific systems.

Project-relevant consolidated findings:
- Use server-side point-in-volume/spatial queries with explicit priority and hysteresis for biome/plot/safe-zone membership; do not rely on TouchEnded for zone exit.
- Use ProximityPrompt for deliberate player actions and Touched only for actual contact events, always with server distance/state/cooldown checks and per-object/player deduplication.
- Persistent inventory and progression live in the profile; Tool instances are equipment representations. All actions validate ownership/catalogue/capacity/locks on the server.
- One server-owned transaction/damage/state pipeline, one owner per contested property, non-yielding commit section, idempotency and cleanup on every exit path.
- Carrying, death, disconnect, zone change, failed setup and interruptions must converge on one guarded release/cleanup routine.
- Timed modifiers use server timestamps and explicit stack/expiry policies; progression costs derive from a common income model and are tested through simulations.
- NPCs should use the cheapest suitable state/behaviour model, distance-gated update cadence, same-zone/leash rules and bounded attack tokens. Ambient wildlife should be client-only unless it affects gameplay.
- Cosmetic camera, hit feedback, audio and VFX are client presentation; the server remains authoritative for chop timing, hit validity, rewards, inventory and economy.
- The many shooter, police, vehicle, round-based, downed/revive, parkour and complex combat examples are reference-only unless the owner separately approves those mechanics.

Coverage: 09 Gameplay Systems 41/41 root documents reviewed at summary/checklist level. This is not a full line-by-line read of every note or a test of any sample implementation.


### AI Agent Vault hub/skills metadata and checker-hook detail — 2026-12-25

The remaining AI Agent Vault navigation documents were reviewed:
- 000 Home.md
- 00 Start Here.md
- AI Skills Start Here.md
- Glossary.md
- _tools/README.md
- LICENSE.md

The hub metadata contains stale or inconsistent counts:
- 000 Home.md advertises 1,300+ original notes, 59 sections and 22 AI skills.
- The current Dropbox recursive inventory of AI Agent Knowledge contains 1,457 Markdown files in 59 top-level sections.
- The Skills hub enumerates 10 named skill folders (the router plus nine specialist skills), while the 000 Home marketing summary says 22 AI skills.
- The AI Agent Skills Dropbox root contains six category directories but zero files. The Complete Agent Optimization Dropbox root has no skills package or quality-score/rubrics folder. Thus the full advertised skill collection is not present in the supplied four-folder share.
- 00 Start Here.md has historical per-section note counts (for example, lower counts than the current 20/41/31 etc. section inventories). Do not use those old counts as the current Dropbox inventory.
- The 59 top-level section count in AI Agent Knowledge is confirmed by a fresh Dropbox root listing.

### Complete Agent Optimization checker hook — static review

The hook's README, JSON registration, shared TSV and both platform wrappers/engines were inspected. It has 17 rules across warnings/errors/info (deprecated scheduler calls, parent-before-property Instance.new, remote argument checks, server InvokeClient, DataStore pcall/SetAsync/BindToClose, receipt decision/idempotency/order, paid-random policy, connections-in-loops, tight infinite loops, client currency writes and unchecked FindFirstChild chains).

Important limitations:
- It runs after Claude Code Write/Edit/MultiEdit (PostToolUse), not before the change.
- Its README explicitly states that a decision: block result does not undo the successful write; it sends the finding to the model as follow-up context.
- It is a heuristic source scanner, not a complete Luau parser/type checker or runtime security test. Its remote check requires a visible validation pattern and may miss validation in helper modules; it may flag safe code.
- The shell/AWK and PowerShell engines are intended to have parity and the README references a separate fixture/parity test runner, but that test runner was not included in the inspected hook directory listing and was not executed.
- Hook timeouts, platform wrappers and Windows/POSIX behaviour were not tested in this environment.

The AI Agent Knowledge Integration Standard now records these limitations so no future agent treats a green/clean hook result as proof of correctness.


### Nested world-building knowledge mirrors — 2026-12-25

The 06 World Building and Art folder includes five nested reference subfolders that mirror major canonical sections:
- 01 Studio and Workflow: 14 files, same filename set as the canonical section.
- 02 Luau Scripting: 20 files, same filename set.
- 03 Architecture and Networking: 18 files, same filename set.
- 04 Data and Persistence: 15 files, same filename set.
- 05 UI and UX: 2 files, both already represented in the canonical UI section.

All four full filename sets (67 files) match their canonical sections. Five representative document pairs (Studio Interface Tour, Luau Language Essentials, Server Authority and Validation, DataStore Fundamentals, Figma to Roblox UI Pipeline) were fetched and compared; all five were exactly identical in text and character count.

These are curated duplicate paths for the World Building collection rather than 67 additional unique technical notes. They should not be counted as additional knowledge coverage or re-studied unless a future source update causes the duplicate copies to diverge. The two Figma notes under nested 05 UI are also present in canonical 05 UI and have already been reviewed there.


### Rig binary source metadata — 2026-12-25

The nine GLB files in 18 Rigs and Skeletons were individually resolved through Dropbox metadata. File sizes and provider content hashes were recorded in the Animation and Rig Integration Standard. The three asset formats (.blend, .fbx, .glb) are present for each of the nine rig families.

The actual binary payloads were not downloaded into the working environment or parsed. Dropbox supplied preview/open links for the binary files, but these did not expose mesh/skeleton/animation contents to the audit. Therefore:
- Source inventory is verified.
- GLB/FBX/Blend structure, mesh counts, skinning, animation tracks, axis, units, bone roll, pivots, materials and internal references remain UNVERIFIED.
- No Blender execution, Roblox import, asset upload or live test occurred.
- The source's own Skeleton Library states the rigs are not yet imported/tested in Studio.



### Additional core engineering review — continuation 2026-12-25

#### 12 Performance Testing and Debugging

The folder inventory is 30 notes. A targeted review covered performance fundamentals, mobile/low-end optimisation, memory, network/bandwidth, rendering, scripts, physics, MicroProfiler, Developer Console, memory-leak diagnosis, multi-client/device protocols, load/soak, streaming QA, live testing, test strategy, release QA, crash/error telemetry, controllable clocks, duplicate hunting, migration fixtures, UI automation, genre QA, TestEZ/Jest-Lua, zone culling, bug reports, gated tester tools and debugging.

Reusable project requirements:
- Measure frame time (milliseconds), worst-frame distribution and server/client separately; averages alone hide spikes.
- Profile on the actual low-end Android target. Studio emulation is not device-performance evidence.
- Track memory and instance trends over player join/leave churn; check connection cleanup and per-player table cleanup.
- Measure remote/network traffic under realistic multi-client load; send effects only to relevant nearby clients and throttle high-frequency requests.
- Keep static geometry anchored and visual-only geometry non-collidable/non-queryable/non-touchable where appropriate.
- Test streaming out/in and make Workspace references tolerant of instances not being present.
- Use controllable clocks and deterministic fixtures for timers, cooldowns, offline earnings and migration boundaries.
- Test duplicate/retry/race/rejoin abuse in isolated environments with mock data, not the live universe.
- A passing test needs a build label and evidence; do not count a skipped device or live test as a pass.

#### 05 UI and UX

The folder inventory contains 31 notes. The review covered accessibility, responsive layouts, safe areas/insets, HUD, ScreenGui, layout constraints, design systems, notifications, settings, onboarding/tutorials, virtualised lists, input, gestures, world-space UI, text, localisation, menu archetypes, motion and nametags. Remaining specialised guides (race HUD, off-screen markers, Figma mapping, gamepad/console, style directions, declarative UI and map/minimap) remain inventoried but need deeper project-relevance review.

Key requirements are captured in the new Mobile UI and Player Experience Standard: true touch-first layouts, dynamic safe areas, readable text, modal input blocking, semantic notifications, pending/error states, server-confirmed tutorial completion, stable inventory selection and device verification.

#### 41 Multiplayer Services

All 7 notes were inventoried. The TL;DR review covered reserved/private servers, server browsers, session state across places, parties/group teleports, MemoryStore matchmaking queues and graceful shutdown/soft updates.

Current applicability:
- Session state and late-join snapshots are relevant to current server-owned gameplay.
- Graceful shutdown and teleport handoff matter for persistence and future multi-place plans.
- MemoryStore queues, server browsers, parties and private-server features are not approved features and should not be implemented merely because reference notes describe them.
- Cross-server messaging is notification, not durable truth; missed messages must be recoverable from authoritative state.

#### 01 Studio and Workflow

The 14-note folder inventory is complete. TL;DR review covered packages/asset reuse, Team Create, places/universes, backups/version history, Creator Store safety, plugins, testing modes and Git/source control. Remaining specialised Studio tour, settings, Assistant, Command Bar, external tooling and Explorer/Properties notes are inventoried but not all deeply reviewed.

Project-specific cautions:
- Work in the approved test place for implementation/experiments.
- Compare shared changes before saving; do not overwrite another agent's in-progress work.
- Preserve backup/version evidence before high-risk edits.
- Inspect Toolbox model scripts and dependencies before insertion.
- Keep source-control branch changes separate from live place publishing.
- The reference's PC-only workflow steps are not directly applicable to the owner's Rustudio/mobile workflow without an available equivalent.

#### 22 Anti-Exploit and Security

All 12 notes were inventoried. TL;DR review covered false-positive/lag enforcement, macro detection, admin permissions, account security, movement/combat detection, economy exploits, threat modelling, ban/appeal logging, remote fuzzing and client-boundary fundamentals.

New Data Security and Multiplayer Verification Standard captures the transferable requirements: strict server validation, authoritative state, idempotent transactions, isolated fuzz tests, fail-closed permissions, no production data in test harnesses and evidence-based enforcement. Automated detection thresholds and punitive enforcement remain unapproved until measured against real false-positive rates and owner-approved policy.

#### 04 Data and Persistence

All 15 notes were inventoried. TL;DR review covered OrderedDataStores, DataStore fundamentals, autosave/shutdown, trading, MemoryStore, receipts, limited-item counters, session locking, migrations, recovery, global state and privacy/deletion.

The new Data Security and Multiplayer Verification Standard captures the core invariants. Source-specific API quotas, retention windows and numerical limits are not adopted without current Roblox documentation verification. Trading, limited serial-numbered items and cross-server transfer systems are not approved by this reference review.

#### 09 Gameplay Systems

All 41 notes were inventoried. TL;DR review covered zones, rig/class selection, spatial queries, pathfinding, spawn directors, physics assemblies, hit detection, damage pipelines, NPC AI, tools/inventory, progression, economies, RNG, interaction prompts, cameras, status effects, quests, rounds, combat architecture and wildlife.

Project-relevant conclusions:
- Use one server-owned interaction/reward path; client feedback is presentation only.
- Spatial checks must use server-controlled origins/filters and bounded query parameters.
- Timed effects/cooldowns need a shared controllable clock in testable logic.
- Keep ambient creatures and cosmetic world effects budgeted by player proximity.
- The game's stump/axe/hauling mechanics are not a combat game; do not import unrelated weapons, damage, round, police or PvP systems.
- The current project mechanics and Master Guide remain the authority for formulas, progression, rarity and rewards.

### New project documentation created on this continuation

- Data Security and Multiplayer Verification Standard.
- Mobile UI and Player Experience Standard.
- AI Start Here updated with links to both standards.

These are original Chop A Tree-specific summaries, not a mirror of the source library. No Roblox scripts, assets, place settings, DataStores or live configuration were modified.


### Complete Agent Optimization benchmark review — 2026-12-25

The benchmark design, README, grading rubric, v1/v2/v2.1/v2.2/v2.3/v2.5 summaries, Set E/F reports, changelog and aggregation script were inspected. The aggregate script was read but not executed. Raw per-task JSON runs were inventoried but not exhaustively regraded or recomputed.

Source-reported results:
- v1: plugin 61.8/64 (96.6%) vs plain 45.4/64 (70.9%), but one run per arm and eight of 24 tasks deliberately tested recent platform changes.
- v2 held-out Set B: plugin 61.0/66 vs plain 60.5/66, a small difference.
- v2.5 held-out sets C/D/E: current plugin reported 91.3%, 93.7%, 91.9%; plain 88.3%, 87.4%, 84.3%. Set F was a smaller quick run: 92.3% vs 79.2%, with only one plain run and 12 tasks.
- v2.5 compares current plugin with v2.4.0 and plain model; reported gains over plain vary by set. It reports current vs v2.4.0 as nearly level on unseen C-E.
- The project README itself discloses important limitations: benchmark authors and graders are Claude models; grader family matches the system under test; only 2-3 runs per arm in later sets; lookup sub-agent tokens are excluded from main-agent token counts; Set F is small; some time-sensitive keys describe 2026 facts and need rechecking.

Interpretation:
- The benchmark is useful evidence that structured, curated retrieval can improve answers on the benchmark's chosen Roblox questions, particularly recent platform facts.
- It does not establish that the plugin makes every model better, that the scores generalise to Chop A Tree production, or that its skills are safe to execute.
- The results are source-reported; this audit did not reproduce them. The aggregation script and raw runs were not executed or independently recalculated.
- Do not use the benchmark percentages as a project quality score or claim an independently verified 91-93% accuracy for our agents.

The benchmark directory contains many per-task JSON files across versions and runs. They were inventoried, not individually regraded. The aggregate script was inspected statically only; no scripts were executed.



### Remaining specialised guide review — 2026-12-25

Additional TL;DR coverage completed:
- **05 UI and UX:** Figma property mapping, off-screen markers, race HUD, gamepad/console navigation, style-brief vocabulary, declarative UI, minimap/world-map projection and Figma-to-Roblox handoff. These add specialised implementation references; no race, map or console feature is approved for Chop A Tree by this review.
- **01 Studio and Workflow:** Studio interface, settings, AI assistant usage, Command Bar safety, Rojo/Wally/Selene/StyLua and Explorer/Properties. PC-oriented tool instructions are not assumed available in Rustudio/mobile.
- **22 Anti-Exploit and Security:** threat modelling, economy exploit/race patterns and remote fuzzing; all 12 folder notes have now received TL;DR review.
- **04 Data and Persistence:** Open Cloud and HttpService/external API security. External API keys must not be embedded in game scripts or client-visible content; outbound calls require error handling, quotas and server-only credentials. No external integration is approved by this reference review.

### Honest remaining coverage gaps

The four Dropbox root folders are inventoried, but the full source library is not yet exhaustively understood or production-validated. In particular:
- AI Agent Knowledge still contains many notes in 09 Gameplay Systems, 57 API and Concept Atlas, 62 Engine Reference Cards, 14 3D Modeling, 19 Concept Sheets, 45 Procedural Blender Assets, 08 Animation, and other specialised sections that were only sampled or summary-reviewed.
- Some sections have only TL;DR coverage; not every full article was read. Some prior fetch batches were truncated by tool output limits.
- AI Agent Skills contains six empty category folders; executable skills are not supplied in that Dropbox root. The Complete Agent Optimization share contains commands/agents/hooks/benchmark material, but not the full plugin skill package described by its documentation.
- Complete Agent Optimization benchmark results were read from summary reports and caveats, but raw run JSON was not independently regraded and the aggregation script was not executed.
- The nine GLB/FBX/Blend rig families are inventoried, but their binary contents were not structurally parsed, opened in Blender, or imported/tested in Roblox.
- The procedural Blender Python scripts were inspected selectively as text; none were executed. Preview images/concept sheets were not all individually inspected.
- No external plugin was installed, no hook was executed, and no AI agent optimization benchmark was reproduced.
- No Roblox place/scripts/assets/DataStores/live configuration were changed as part of this knowledge audit.

The correct status remains **PARTIAL — high-value production principles have been extracted and integrated, but exhaustive source-by-source and asset-by-asset verification is not complete**. Do not mark this audit complete until every remaining source is either reviewed or explicitly excluded with a documented reason, all relevant asset payloads are inspected/tested, and the final standards are reconciled against current Chop A Tree code and approved design.


### Restarted review and first knowledge-base integration — 2026-12-25

The audit was restarted against the live Dropbox source after the owner requested continuation. This entry records only the new work actually performed in this pass.

#### Live source checks

- Reconnected to the Dropbox account and refreshed folder listings for the four supplied root folders.
- Reconfirmed that AI Agent Knowledge contains large topic folders including 09 Gameplay Systems (41 root notes), 04 Data and Persistence (15), 22 Anti-Exploit and Security (12), 41 Multiplayer Services (7), 12 Performance Testing and Debugging (30), 62 Engine Reference Cards (39 root entries including six subfolders), 57 API and Concept Atlas, 19 Concept Sheets, 08 Animation and 45 Procedural Blender Assets.
- The Skills folder still shows six category folders with no files in the recursive listing.
- Read full extracted text for selected high-value references in gameplay economy, inventory, RNG, carrying/physics, DataStore fundamentals, session locking, autosave/shutdown, purchase receipts, client boundary, economy duplication, remote fuzzing and mobile optimization. Tool output was used to extract section structure, core rules and checklists; this is a focused review batch, not proof that every paragraph in every file has been read.
- Confirmed the worked inventory/shop/leaderboard example notes explicitly label their code as reviewed but not run. Their example code must not be treated as tested production code.

#### New original project-side knowledge base

Created:
- `00 Admin/Chop A Tree Roblox Engineering Field Manual.md`

The manual turns transferable findings into original Chop A Tree engineering rules. It covers the server/client boundary, Luau module structure, strict runtime validation, remotes, yielding and atomic transactions, profile persistence/session ownership, migrations, economy/inventory/receipts, server RNG, gameplay state machines, mobile performance, asset integration, UI/animation/VFX/audio separation, debugging, test evidence, AI-agent workflow and a system-by-system application map.

It is an original synthesis and project reference, not an implementation claim. It does not override the Master Guide or approve features. It does not mean any code in the Dropbox examples was imported or tested.

#### Repository state

- Working branch: `docs/dropbox-knowledge-audit-batch-01`
- The field manual was committed to that branch.
- No Roblox place, Rustudio script, asset, DataStore, live setting or production economy was changed.
- No Dropbox source folder was copied or modified.
- The owner already retains their own Dropbox/local copy; the repository receives the project-specific operational knowledge needed by agents, not a duplicate source archive.

#### Next audit batches

1. Continue full-text review of remaining high-value API/Concept Atlas and Engine Reference Cards, verifying current APIs against official Roblox documentation when a concrete implementation depends on them.
2. Review remaining 3D modelling, rigging, animation, concept-sheet and Blender materials; inspect binary assets separately from text notes.
3. Complete the specialised UI, multiplayer, testing, monetization and live-operations source review, prioritising documents not already covered by previous batches.
4. Review AI Agent Vault index/router/symptom/template sections and the remaining Complete Agent Optimization commands, agents, hooks and benchmark artifacts. Do not execute untrusted scripts or claim benchmark reproduction without a controlled run.
5. Continue converting useful findings into original, linked Chop A Tree documentation and reconcile them against current project code and approved design.

Status remains **PARTIAL**. The manual is a meaningful first integration, not completion of the four-folder audit.



## Restarted source review and knowledge integration — 2026-12-25

The owner explicitly requested that the work continue from the source library and that useful knowledge become readily retrievable by both ChatGPT and Claude. The review was restarted against the live Dropbox connection rather than treating prior summaries as proof of completion.

### Fresh source reads in this pass

The following full source documents were fetched and their main sections inspected, beyond their short summaries:

- AI Agent Knowledge / 24 Worked Builds:
  - Saved Inventory End to End (full document fetched; source explicitly labels code as reviewed but not run).
  - Shop with Game Passes and Developer Products End to End (full document fetched; code and receipt workflow inspected).
  - Global Leaderboards End to End (full document fetched; data-budget and monotonic-score patterns inspected).
- AI Agent Knowledge / 09 Gameplay Systems:
  - Economies and Currencies.
  - Tools and Inventory Systems.
  - Progression Levels and Unlocks.
  - RNG Drops and Luck Systems.
- AI Agent Knowledge / 04 Data and Persistence:
  - DataStore Fundamentals.
  - Session Locking and Profile Libraries.
  - Saving Correctly - Autosave and BindToClose.
- AI Agent Knowledge / 22 Anti-Exploit and Security:
  - How Exploits Work - The Client Boundary.
  - Economy Exploits - Dupes Races and Purchase Abuse.
- AI Agent Knowledge / 12 Performance Testing and Debugging:
  - Mobile and Low-End Optimization.
  - Testing Strategies and Frameworks.

The folder-level listings were also refreshed for the 09 Gameplay Systems, 04 Data and Persistence, 22 Anti-Exploit and Security, and 12 Performance Testing and Debugging directories. This confirms the listed note names, but does not mean every note in those directories was read in full.

### New original documentation committed to an audit branch

Branch: `docs/dropbox-knowledge-audit-batch-01`

1. `00 Admin/Roblox Engineering Field Manual - Gameplay Data Security and Testing.md`
   - Consolidates the transferable technical principles into a Chop A Tree-specific manual: server authority, remote validation, transaction safety, inventory, RNG, session ownership, persistence, receipts, state machines, physics, mobile performance, UI, Luau structure, testing and agent workflow.
   - Includes a project application map for plots, trees, stumps, hauling, economy, eggs/pets, shops and data.
2. `00 Admin/AI Engineering Retrieval Map.md`
   - Routes both agents from common tasks/symptoms to the project standards and source areas they must inspect.
   - Defines a mandatory task packet, handoff format, stop conditions and evidence discipline.

These files are original project documentation informed by the source material. They do not copy the Dropbox vault or claim that its code samples were tested. The source's own licence is retained as a constraint on redistribution; the owner can still keep and use their downloaded source folder locally while this repository stores the original project-specific application.

### Verification and limits

- Dropbox reads succeeded for the documents listed above.
- GitHub confirmed the audit branch and both new file commits.
- No source Python, shell, AWK, PowerShell or hook scripts were executed.
- No source Luau example was imported into the live game or treated as tested code.
- No Blend/FBX/GLB binary was imported or runtime-tested in this pass.
- No Rustudio edits, Roblox place changes, DataStore operations, publishing, production configuration changes or spending occurred.

### Next source-review priorities

1. Continue deep review of the remaining high-value 09 Gameplay Systems, 04 Data and Persistence, 22 Anti-Exploit, 12 Performance and 05 UI/UX documents, especially full implementation sections rather than TL;DR alone.
2. Review the remaining end-to-end worked builds relevant to Chop A Tree (pets, inventory, shops, progression, leaderboards, rewards and persistence), while treating all code as unrun until independently tested.
3. Continue targeted review of 57 API and Concept Atlas and 62 Engine Reference Cards; verify current platform facts against official Roblox documentation at implementation time.
4. Review AI Agent Vault indexes, symptom routing, remaining skill companion notes, templates and open questions.
5. Finish Complete Agent Optimization review by inspecting remaining agents, hooks, benchmark corpus and missing package components; do not execute untrusted code.
6. Inspect asset metadata and binary files in a separate controlled asset-review phase; distinguish source inspection, parsing, import, runtime and mobile-performance evidence.
7. Reconcile the resulting standards with the current Chop A Tree implementation and decisions. Documentation integration does not itself fix or verify the game.

**Status remains PARTIAL.** This pass adds concrete original documentation and a retrieval map, but the complete four-folder audit is not yet finished.


### 3D modelling, rigging and animation review — continuation 2026-12-25

A fresh inventory pass listed the 14 3D Modeling root notes, nine rig-family folders, animation fundamentals/rigging/authoring/systems/pipeline/gotcha/snippet sections and the 19 Concept Sheets rig-sheet directory.

Selected full-text notes reviewed at section/checklist level:
- Modeling Fundamentals for Games; Low-Poly and Stylized Modeling; Modular Environment Kits; Exporting and Validating Models for Roblox; Mesh Optimization for Mobile; UV Unwrapping; Blender Workflow for Roblox Creators.
- Skeleton Library.
- Animator Deep Dive; Markers and Events; Rigging in Blender; Exporting FBX vs GLB; Weight Painting and Skinning for Roblox; Animation Quality Standard; VFX Timing with Animation; Performance and Memory.
- Blender 5 Python Gotchas for Headless Builds.

Additional project-relevant findings:
- Budget triangles, unique meshes, material variety, texture memory, transparency overdraw, instance count, collision and culling together. Triangle count alone is not a mobile performance estimate.
- Establish final scale, a character proxy, a documented forward/up axis and a pivot/origin convention before modelling a production asset.
- Repeated assets should reuse one imported mesh and shared materials; split geometry where culling, collision or material behavior needs independent control.
- Use modular grid/pivot rules for environment kits; keep contact edges clean and hide seams with deliberate trim/overlap.
- Treat UVs and textures as an explicit pipeline: one validated UV set where applicable, no accidental UV stretch, shared atlases/trim sheets and texture resolution justified by actual camera distance.
- For rigs, preserve stable hierarchy, joint/bone names, rest pose, orientation and bone roll. Test a small calibration export before producing many clips.
- Keep transforms applied and use one consistent scale/axis correction method. Do not stack export/import corrections to hide a source-scene problem.
- Skin weights need normalization and a deliberate influence limit; rigid props should attach to the rig rather than be unnecessarily skinned.
- Animation markers coordinate local presentation only. Gameplay timing/rewards remain server-owned; marker listeners and tracks need bounded lifecycle cleanup.
- Animation LOD may reduce cosmetic pose/effect work, never authoritative gameplay state.
- Blender headless scripts are version-sensitive and context-sensitive. A static code review does not prove they execute successfully.

### Concept-sheet and binary asset limits

- The Dropbox file-preview service returned preview entries for five rig-sheet PNGs: Skeleton Library overview, R15_Blocky, Quadruped_Wolf, Bird_Winged and Spider_8Leg. This confirms the preview assets are present; it does not establish full visual/technical review of every concept sheet.
- A separate attempt to obtain the actual binary payloads was not completed. The nine rig families' .blend/.fbx/.glb inventory and metadata remain recorded in the Animation and Rig Integration Standard, but the binary files were not parsed/opened.
- No Blender script was run. No model/rig was imported into Roblox. No animation was played in a test place. Scale, pivots, bone weights, mesh integrity, animation tracks and mobile performance remain UNVERIFIED.

### API/engine reference follow-up

Selected Atlas entries reviewed in this pass: DataStore, UpdateAsync, RemoteEvent, RemoteFunction, ProximityPrompt, Animator, GetPartBoundsInBox, Heartbeat and ProcessReceipt. They reinforce the existing project standards:
- Use UpdateAsync/session ownership for shared profile state; transform callbacks must be deterministic, non-yielding and safe to re-run.
- Use RemoteEvents for asynchronous action/state messages; use RemoteFunctions only where a synchronous response is truly needed and a yielding/timeout design is understood.
- ProximityPrompt is useful for deliberate cross-device player actions, but server-side range/state/ownership checks remain mandatory.
- Bounding-box spatial queries can produce broad/false overlap candidates; use exact geometry/line-of-sight checks where the gameplay rule requires precision.
- Animator setup, animation replication and frame-phase behavior are version-sensitive; verify current official docs before changing implementation.
- ProcessReceipt must have one authoritative assignment and a durable idempotent grant path.

The API Atlas and Engine Reference Cards remain large collections. This was a targeted retrieval pass, not a claim that every entry has been read. Static API snapshots are dated and are not a substitute for current Creator documentation.

Coverage remains **PARTIAL**. Text review, metadata inventory, image preview, binary parsing, Blender execution, Roblox import and runtime/mobile testing are separate evidence categories.


### Additional source review — animation, modelling, VFX, audio and UI

The restarted pass also fetched and inspected these full source notes beyond prior summary-level coverage:

- **14 3D Modeling:** Exporting and Validating Models for Roblox; Mesh Optimization for Mobile; Modeling Fundamentals for Games.
- **08 Animation:** Animation Start Here hub, including its reading paths, source labels and warning that code snippets require verification.
- **07 Lighting VFX and Audio:** VFX Design Playbook; Sound Fundamentals.
- **05 UI and UX:** Safe Areas and Insets; Responsive UI for Phone Tablet Console and PC; Virtualized Lists and Large Inventories.
- **18 Rigs and Skeletons:** folder-level inventory refreshed; nine rig family folders remain inventory evidence only, not binary validation.

The source notes emphasize that mesh cost is not only triangle count: unique mesh/texture combinations, draw calls, transparency, texture memory, animation and simultaneous copies all matter. They also distinguish asset authoring, export, import, runtime and mobile performance as separate gates. UI references emphasize safe-area-aware layouts, capability-based input handling and avoiding one fixed desktop layout shrunk indefinitely. These principles are adapted into original project guidance, not imported as external numerical budgets.

### Additional original project document committed on this branch

- `00 Admin/3D Asset VFX Audio and Mobile Integration Standard.md`
  - Defines asset briefs, silhouette/detail hierarchy, Blender export checks, pivot/scale conventions, mesh reuse, mobile rendering, rig checks, VFX readability/cost, audio permissions/mixing, mobile UI, inventory list performance and asset evidence levels.
  - Explicitly states that the reference game's measured budgets are not automatically Chop A Tree budgets; our own target-device measurements are required.

The AI Engineering Retrieval Map and AI Start Here page were updated to route modelling, animation, VFX, audio and mobile asset work to this standard.

### Pet system source review

The complete Pet Hatching and Following End to End worked-build note was fetched (approximately 43.8 KB) and its design, data, server, client-following, UI, testing and edge-case sections were inspected. The complete LihFolk Systems - Data and Purchase Guarantees note was also fetched and inspected. Their transferable principles are captured in the original Pet and Egg System Engineering Readiness note. Neither worked build was copied into the game or treated as tested.

### Vault retrieval and API-card review

- `ROUTER.md` was fetched in full; it describes task-to-topic retrieval and section-scoped reading.
- `SYMPTOMS.md` was fetched in full (approximately 67.9 KB); its index spans camera, lighting, UI/mobile, input, animation/rigs, VFX/audio, physics, remotes, data loss/duplication, monetization, performance, scripts, tooling, modelling, streaming, security and publishing.
- `Open Questions - Whole Vault.md` was fetched in full (approximately 27.5 KB); it documents disputed, dated and unverified platform facts. This supports the rule to preserve uncertainty and verify current APIs.
- Selected skill companion notes for system building, DataStore safety and secure remotes were fetched and inspected.
- Selected API atlas cards for `UpdateAsync`, `RemoteEvent`, `SetNetworkOwner` and `ProcessReceipt` were fetched. Their own content references an October 2026 API snapshot; those entries are retrieval hints, not current API authority.

The complete 57 API and Concept Atlas and 62 Engine Reference Cards remain too large to claim exhaustive full-text review. The new retrieval map directs agents to relevant cards by task, and version-sensitive details must be verified against current Creator Hub documentation.

### Current branch and PR status

The documentation batch is included in the existing draft PR #73, branch `docs/dropbox-knowledge-audit-batch-01`. PR #73 is open and unmerged. The branch includes the original engineering manual, retrieval map, pet/egg readiness note, asset/VFX/audio/mobile standard, audit status update and AI Start Here links. Mergeability was not returned by the latest API snapshot (null); do not describe it as mergeable until GitHub confirms.

No source scripts or hooks were executed. No binary rig assets were opened/imported, no Roblox code was changed, and no live place was modified.


### Targeted Engine Reference Cards — additional pass

The following 24 Engine Reference Cards were fetched and inspected at full-card level across this and the preceding continuation:
- DataStoreService
- Players
- RemoteEvent
- MarketplaceService
- Animator
- ParticleEmitter
- SoundService
- BasePart
- Model
- Workspace
- UserInputService
- RunService
- ProximityPrompt
- TeleportService
- CollectionService
- HttpService
- TweenService
- PhysicsService
- BillboardGui
- ScrollingFrame
- GuiService
- MemoryStoreService
- Terrain
- Humanoid

High-value engineering reminders from these cards:
- DataStore transforms can be retried and must not yield or perform external side effects; save ownership and request budgets matter.
- Player lifecycle setup must handle players already present when initialization finishes, not only future PlayerAdded events.
- Remote handlers must validate all client arguments; InvokeClient is unsafe for critical server flow.
- Purchase handling must have one receipt authority and idempotent durable grants.
- Animation tracks should be reused and cleaned up; load only when the rig is ready.
- Spatial query types have different precision and overlap behavior; reuse query parameter objects where appropriate.
- CollectionService systems must process existing, added and removed instances and clean per-instance connections/state.
- Input capability is not the same as currently preferred input; UI prompts must adapt and respect processed input.
- Per-frame work belongs in the correct RunService phase, uses delta time and has explicit cleanup.
- World-space UI needs finite visibility distances and must not create unbounded overhead.
- MemoryStore is temporary, not durable player-profile storage.
- HttpService credentials must stay server-side; requests need error handling and backoff.

**Staleness warning:** These cards contain API names, deprecation guidance, numerical limits and platform behaviors tied to an October 2026 snapshot. Some cards reference newer or changed members. They are useful retrieval hints but are not treated as current official API truth. Before using any specific member/signature/limit, verify it against current Creator Hub API documentation and the actual Studio environment.

This is a targeted card pass, not the full 148-card set. The remaining cards and nested category folders still need review or documented exclusion.


### Luau architecture and runtime review — additional pass

The following six reference notes in the 62 Engine Reference Cards / 02 Luau Scripting folder were fetched and inspected in full:
- Luau Language Essentials.
- Luau Type System and Strict Mode.
- Module Scripts and Requiring.
- Task Library Coroutines and Yielding.
- Error Handling - pcall xpcall and Promise Patterns.
- Events Signals and Connections.
- Parallel Luau and Actors.
- Luau Performance Patterns with Benchmarks.

The source material adds important distinctions: static type annotations do not validate remote payloads at runtime; ModuleScript caches are per Luau VM; module top-level yields and cyclic requires create initialization hazards; spawned tasks are separate error boundaries; long-lived event connections need explicit ownership/cleanup; deferred events require state revalidation; and Parallel Luau should be used only after profiling and thread-safety analysis.

An original project-specific companion, `00 Admin/Luau Architecture and Runtime Reliability Standard.md`, was added and linked from AI Start Here and the AI Engineering Retrieval Map. It preserves the project's existing architecture and does not introduce a new framework/dependency.

**Count correction:** The prior Engine Reference Cards pass listed 24 cards; the Luau folder pass adds eight more, for 32 targeted full-card fetches/inspections recorded across this continuation. The total 148-card corpus is still not fully reviewed.


### Architecture and networking source review — additional pass

The following ten full notes in 62 Engine Reference Cards / 03 Architecture and Networking were fetched and inspected:
- Client-Server Model.
- Server Authority and Validation.
- RemoteEvents RemoteFunctions and Unreliable Remotes.
- Remote Abuse Patterns and Rate Limiting in Practice.
- Server Lifecycle and Shutdown.
- Network Ownership.
- Instance Streaming.
- Replication Rules.
- Cross-Server Messaging.
- Teleporting and Multi-Place Games.

The source material reinforces several important distinctions now reflected in the project standards:
- The server and each client run separate DataModels; module state is not shared across the boundary.
- Server authority must include runtime validation, not merely type annotations.
- Remote type should match delivery needs; reliable state changes must not be sent through a lossy channel.
- Rate limiting should occur before expensive work; numeric and instance payloads need finite/range/ownership/location checks.
- PlayerRemoving and BindToClose can overlap; saves must be serialized/idempotent and shutdown needs a deadline.
- Client-owned physics can be manipulated; critical interactions must be independently validated on the server.
- Instance Streaming changes client visibility, not security; client code must handle stream-out and late arrival.
- Replication is not an instantaneous transaction; late joiners need a canonical state path.
- MessagingService is best-effort notification; MemoryStore is temporary coordination; neither replaces durable profile state.
- Teleport data from the client is not trusted for currency, rewards or authority; server-side validation and durable state must carry the transaction.

The existing Data Security and Multiplayer Verification Standard was extended with original project rules for network ownership, streaming-safe clients, replication and cross-server coordination. No new cross-server gameplay feature or teleport architecture is approved by this documentation update.

No cross-server, teleport or LIVE service test was run.


### Data and persistence Engine Reference Cards — full folder pass

All 15 notes in 62 Engine Reference Cards / 04 Data and Persistence were fetched and inspected:
- DataStore Fundamentals.
- Session Locking and Profile Libraries.
- Saving Correctly - Autosave and BindToClose.
- Data Schema Design and Migrations.
- Data Loss Prevention and Recovery.
- Schema Migrations - Worked Case Studies.
- Purchase Data and Receipts.
- OrderedDataStores and Leaderboards.
- Global State and Live Config.
- Player Privacy and Data Deletion.
- HttpService and External APIs.
- MemoryStore Service.
- Open Cloud APIs.
- Serial-Numbered Limited Items - Atomic Counters.
- Trading Systems Without Duplication.

High-impact lessons captured:
- A failed load is never a new profile; no save path exists until load success and session ownership are confirmed.
- Session leases need fencing tokens; stale sessions must stop writing.
- Autosave, leave, shutdown and purchase saves must share one serialized ownership path; shutdown saves need a deadline and must wait for outstanding leave saves.
- UpdateAsync transforms can be retried and must be pure, non-yielding and free of external side effects.
- Schema migrations must be deterministic, ordered, non-yielding, safe for all historical shapes, and refuse unknown newer schemas.
- PurchaseId and the durable grant must be committed together; one central ProcessReceipt authority; no success response before durable grant.
- OrderedDataStores are ranking indexes, not canonical player data; update only when changed and rebuild from profiles.
- MemoryStore is temporary; MessagingService is best-effort; neither is durable profile storage.
- Global config needs defaults, validation, refresh rules and kill switches.
- Player-identifier data must be inventoried across profiles, boards and any external services; deletion requests require authenticated and tested handling.
- Open Cloud keys must be least-privilege and kept outside scripts; external requests need bounded rate/retry/error handling.
- Two-profile trading is a distributed transaction problem; its reference pattern is not approval to add trading to Chop A Tree.

The Data Security and Multiplayer Verification Standard now includes original Chop A Tree rules for leaderboard projections, global configuration, privacy/data deletion readiness and an explicit note that trading/gifting/auctions/cross-server transfers remain unapproved.

**Version warning:** These source notes quote October 2026 quotas, request budgets, retention behavior and newer platform APIs. Those numerical/platform details were not copied as authoritative project facts; verify current Creator Hub documentation before implementation.


### UI and UX Engine Reference Cards — full folder pass

All 31 notes in 62 Engine Reference Cards / 05 UI and UX were fetched and inspected. Coverage includes:
- HUD layout and overlap arbitration.
- Shop/settings/reward menu patterns.
- Onboarding/first-time experience and tutorial step design.
- Notification/toast systems.
- Touch gestures and input ownership.
- Layout scale/offset/constraints and UI layout objects.
- UI design systems and style tokens.
- Accessibility, localization and gamepad/console UX.
- UI motion and interruption handling.
- Drag/drop inventories and virtualized lists.
- Nametags, world-space UI and off-screen objective markers.
- Figma design frames, property mapping and handoff pipeline.
- Race HUD, minimap/world map, ScreenGui fundamentals, responsive layouts and declarative UI.

The Mobile UI and Player Experience Standard was extended with original guidance for:
- A single coordinated HUD layout and notification arbitration.
- Cross-device input ownership, touch gesture conflict avoidance and cleanup.
- Semantic/localized notifications with pending/failure/retry states.
- Accessibility, text expansion and localization.
- Tween interruption/cancellation lifecycle.
- Stable-UID drag/drop and efficient list rebinding.

A tutorial-specific source note confirms that steps should have one clear verb/target and complete from a server-known event; the client must not declare tutorial completion. Guidance should be contextual, device-aware and cleaned up/rebuilt after respawn. These principles are recorded in the UI standard; no tutorial flow or UI art direction is approved by this audit.

**Caution:** The source notes contain exact pixel/tap-size recommendations and current API member names. Treat these as design references, not hard-coded project budgets. Verify current engine members and measure on the actual target devices. No UI code was implemented or tested in this pass.


### World Building and Art Engine Reference Cards — full folder pass

All 17 notes in 62 Engine Reference Cards / 06 World Building and Art were fetched and inspected:
- Textures/decals and texture memory.
- Voxel style kits and modular construction workflows.
- Collision/physics geometry and grid placement.
- Art budgets (triangles, draw calls, memory).
- Zone/biome art direction and world composition.
- Terrain, materials, MaterialVariants and SurfaceAppearance.
- Procedural world generation.
- Water, sky and atmosphere.
- LOD and model streaming.
- Roads/rivers/curved paths.
- Blender modelling, Roblox level design, Parts/Unions/MeshParts.

The 3D Asset, VFX, Audio and Mobile Integration Standard was extended with original project guidance for:
- Macro-to-micro world building and six-biome visual readability.
- Separation of visual geometry and simple collision geometry.
- Texture/material reuse and full asset-cost accounting.
- LOD and streaming decisions with low-end mobile validation.
- Reproducible seeded generation, explicitly marked as optional and not approved as a new system.

The source contains numerical recommendations from other projects and platform snapshots (including per-object triangle and texture budgets). Those are not adopted as Chop A Tree limits. The repaired GLB and six-biome map still require their own import, hierarchy, collision, streaming and target-device performance evidence. No binary asset was imported or changed during this text review.


### Studio and Workflow Engine Reference Cards — full folder pass

All 14 notes in 62 Engine Reference Cards / 01 Studio and Workflow were fetched and inspected:
- Version History and Backups.
- Git and Source Control for Roblox.
- Explorer Properties and Selection.
- Creator Store and Toolbox Safety.
- Testing Modes - Play Run and Multi-Client.
- Command Bar and Studio Scripting.
- Places, Universes and Experience Settings.
- External Tooling (Rojo/Wally/Selene/StyLua).
- Studio Assistant and AI Tools.
- Studio Interface Tour.
- Packages and Asset Reuse.
- Team Create and Collaboration.
- Plugins - Using and Writing.
- Studio Settings and Shortcuts.

Transferable safety lessons include named checkpoints before risky edits, scratch-place inspection of unknown assets, reading every inserted script, separate dev/live environments, multi-client testing for multiplayer, careful shared-place concurrency, explicit source-control ownership, and AI-generated code review rather than blind acceptance.

Most of the reference's operational steps assume desktop Studio, local files, keyboard shortcuts, Command Bar, Rojo/Wally or desktop plugin workflows. They are not directly actionable in the owner's mobile Rustudio environment. A new original `00 Admin/Mobile Rustudio Change Safety Standard.md` was added and linked from AI Start Here and the AI Engineering Retrieval Map. It requires capability checks, read-before-write, one active writer, explicit save/publish/live distinctions, isolated test data and fresh runtime evidence.

No desktop-only tools were assumed available or executed. No unknown plugins, Toolbox scripts or source-library hooks were run.


### API and Concept Atlas — second targeted pass

Twenty additional Atlas cards were fetched and inspected, selected for Chop A Tree's purchases, persistence, multiplayer, mobile, rig, animation, VFX and asset pipeline:
- ProcessReceipt; Developer Products; DataStore; RemoteFunction.
- MeshPart; glTF and GLB; Texture Memory; Level of Detail.
- CollectionService; MessagingService; StreamingEnabled.
- PlayerRemoving; BindToClose; Tween; CharacterAdded; UserInputService.
- Raycast; Touched; MaterialVariant; EditableImage.
- Animator; AnimationClipProvider; Motor6D; R15; HumanoidDescription; ApplyDescriptionAsync; CreateHumanoidModelFromDescriptionAsync; CurveAnimation; Dynamic Heads.
- Beam; Emit; Sound; SoundGroup; Spatial Audio; Atmosphere; Post-Processing.
- Hitboxes; Quaternions; Slerp; WorldPivot.

The Atlas acts as a cross-reference/index and often points to deeper source notes; it is not a complete API specification. It also contains claims tied to an October 2026 API snapshot and some measured observations from other projects. Those facts are not accepted as current without Creator Hub/runtime verification.

Notable cross-checks:
- CharacterAdded may precede appearance completion, and setup must account for existing players/characters after initialization yields.
- Touched can fire repeatedly and should not directly grant rewards without server validation and idempotency.
- Client input and camera touches overlap; processed-input and active-context checks matter.
- Model pivots/PrimaryPart ownership must be explicit; a property write that appears to succeed may not control the effective pivot.
- Animator, Motor6D/AnimationConstraint compatibility and rig ownership must be checked against the actual rig.
- Particle bursts and audio should be routed through shared quality/mix controls; source per-emitter particle counts are not adopted as Chop A Tree budgets.

This is still a targeted selection, not a full review of the 57 Atlas corpus.


### API and Concept Atlas — third targeted pass

Twenty additional Atlas entries were fetched and inspected:
- Random Seeds; MicroProfiler.
- InputBegan; GetAttributeChangedSignal; GetInstanceAddedSignal.
- Triggered; MaxActivationDistance; TouchEnded.
- FloorMaterial; ChangeState; SetStateEnabled.
- PreRender; PreSimulation.
- Workspace; Model; Vector3; Part.
- ViewportFrame; ScrollingFrame; UIStroke.

Practical takeaways:
- A deterministic seed only reproduces results when generator code, version and input data are also stable.
- Profile before optimizing; inspect real frame work and memory.
- CollectionService added signals do not cover already-tagged instances; process existing instances and removals too.
- ProximityPrompt activation still needs server distance, ownership and state checks.
- Touched/TouchEnded are not robust zone-state authorities; use a deliberate spatial/zone resolver.
- Humanoid state changes may be ownership-side-specific and some settings do not replicate; verify before using.
- Use RunService phases deliberately; keep render callbacks visual-only and lightweight.
- Do not save Vector3/CFrame directly in player profiles; serialize explicit primitive components and validate.
- A ViewportFrame per inventory cell can multiply scene rendering cost; prefer pre-rendered icons unless live 3D preview has clear value.
- World-space UI needs visibility distance and streaming-safe lookup.

These are index-card reminders, not complete API references. Version-sensitive behavior remains subject to current official documentation and runtime tests.


### API and Concept Atlas — fourth targeted pass

Twenty more Atlas entries were fetched and inspected:
- PathfindingService; Behaviour Trees; Quests; FTUE; Cooldowns; Entity Component System.
- Thumbnails; ViewportDisplaySize; AnchorPoint; AbsoluteSize; DisplayOrder; ZIndex; AlwaysOnTop; FaceCamera.
- PromptPurchaseFinished; GetProductInfoAsync; ProximityPrompt; MaxVelocity; Team; GetUserBadgesAsync.

Transferable lessons:
- Use a small state machine when it is sufficient; do not introduce ECS or behavior trees without a measured/architectural need.
- Quest/tutorial progress should be stored by stable IDs, not mutable list indices, and completion should be based on trusted gameplay events.
- Cooldowns that affect rewards or actions are server-timestamped; client prediction is only responsiveness.
- UI layering is split between ScreenGui DisplayOrder and within-GUI ZIndex; a large ZIndex cannot move a ScreenGui above another.
- AlwaysOnTop is a gameplay information decision, not just decoration; through-wall indicators can reveal information.
- ProximityPrompt provides device-aware interaction, but the server still validates distance, ownership and state.
- Purchase prompt completion events are not the authority for developer-product grants; ProcessReceipt remains the durable grant path.
- Character rig/presentation APIs may yield and need lifecycle checks; never assume the character remains alive through a yielding appearance operation.
- Pathfinding, constraints and other simulation systems need bounded update rates; do not calculate paths every frame per agent.

Some Atlas cards refer to APIs that may be renamed, deprecated or changed after their October 2026 snapshot. These cards are navigational hints only.


### API and Concept Atlas — fifth targeted pass

Twenty further Atlas cards were fetched and inspected:
- Low Poly; Bevels; Topology; PBR; Normal Maps; Vertex Colours; Pixel Art; Voxels.
- Blender; Modular Kits; Retopology; Free Models; Sightlines; Silhouette; Lore.
- Day-N Retention; Funnels; Login Streaks; Creator Rewards; UGC.

Key lessons:
- Judge geometry and bevels at actual gameplay camera distance; silhouette and focal readability matter more than evenly distributed polygons.
- Retopology/decimation output still needs shading, deformation and collision review.
- Material pipelines must be coherent; do not mix flat hand-painted styling and PBR maps without an intentional material brief.
- Vertex colors, normals and texture import settings can change the appearance of an otherwise valid GLB/FBX.
- Modular kits need consistent pivots, grid dimensions and material/texture reuse.
- Free insertion from the Creator Store does not prove code safety, permission to reuse embedded assets or permission to redistribute.
- Sightlines should be reviewed from player viewpoints and should not expose unfinished or inaccessible areas.
- Funnel metrics need versioned definitions; a reordered tutorial changes what the funnel measures.
- Creator Rewards, UGC and platform monetization details are dated platform policy/market facts and are not treated as current project decisions.

These cards are cross-reference notes, not complete art pipeline or monetization policy documentation. No marketing campaign, UGC feature, login streak or monetization change was approved or implemented by this review.


### API and Concept Atlas — sixth targeted pass

Nineteen more Atlas entries were fetched and inspected:
- ColorShift_Bottom; SetSetting; IntValue; RigidConstraint; ScaleTo.
- TestEZ; Continuous Integration; PluginGui; Wally; Rojo; Lune.
- CurrentCamera; PrioritizeLightingQuality; TextChatService; Damage Numbers; Cutscenes.
- Layered Clothing; Coyote Time; Impact Frames.

Lessons relevant to project decisions:
- A place-level value object such as IntValue is not a safe substitute for a canonical server-owned profile; also consider number precision and the project's large currency values.
- Test frameworks and CI can test pure logic but cannot replace engine/runtime and mobile tests.
- Desktop plugin settings and local tool bridges are not part of the mobile Rustudio workflow.
- Camera objects are client-local and may be replaced; client camera controllers must rebind.
- Physics constraints and rig scaling depend on pivots, attachments and ownership; test the actual imported rig.
- Chat must use platform chat systems and safety controls, not custom player-text remotes.
- Damage numbers, hit-stop and impact frames are presentation; server-computed gameplay outcomes remain authoritative.
- Screen-wide flashes and intense motion need comfort/accessibility review.
- Cutscenes need an exit/restore path for camera, HUD and controls, but no cutscene feature is approved by this reference review.
- R15/layered-clothing/face systems are not assumed for Chop A Tree custom pets; choose rig type from the approved asset brief.

API and policy statements in the Atlas are dated. No package manager, desktop CI runner, plugin or external tooling was installed or executed.


### API and Concept Atlas — seventh targeted pass

Twenty additional entries were fetched and inspected:
- GetRolesInGroupAsync; Anti-Cheat; PolicyService; Live Ops; R6.
- Coroutines; InvokeClient; MaterialService; ServerStorage; Haptics.
- Daily Rewards; RunService; Ragdolls; IKControl; AnimationController.
- SurfaceLight; Kill Switches; FBX; Paid Random Items; AnimationTrack.

Key findings:
- Do not use RemoteFunction:InvokeClient for critical server flow; a client that never returns can leave the server yielding.
- Server-side anti-cheat combines authoritative validation, physical plausibility and proportionate/reversible enforcement; one noisy signal is not proof.
- PolicyService and paid-random-item rules are compliance-critical and must be checked against current Roblox policy before any monetized random mechanic. Egg Shop design does not imply paid random purchase approval.
- Daily rewards require server-time logic, idempotent mark-before-grant and durable save; no daily reward feature is approved here.
- Kill switches and live-ops changes require explicit, auditable controls; no live config was changed.
- ServerStorage is not replicated to clients; sensitive templates and server-only state must stay out of replicated containers.
- AnimationController is appropriate for non-Humanoid rigs; one Animator per rig and track cleanup matter.
- Haptics, camera effects and ragdolls add device/simulation cost; only add them when approved and measured.
- FBX/GLB export scale and leaf-bone settings must be tested against the actual source rig; the reference's default format choices are not universal.

The API Atlas is still being reviewed in targeted batches. No policy setting, purchase product, daily reward, live-ops event, group permission or gameplay feature was changed.


### API and Concept Atlas — eighth targeted pass

Twenty further entries were fetched and inspected:
- KeyframeSequenceProvider; BillboardGui; Actor; AvatarEditorService; VehicleSeat.
- AssemblyAngularVelocity; Parallax; Replication; Open Cloud; UnreliableRemoteEvent.
- ChangeHistoryService; Lerp; Strict Type Checking; Instance; TeleportService.
- Destroying; Maturity Labels; RequestAsync; TopbarInset; FaceControls.

Lessons captured:
- UnreliableRemoteEvent is for replaceable/loss-tolerant data only; it may drop or reorder messages and must not carry canonical state.
- Actor messages are within one server/client execution environment, not network remotes; parallelism is not automatic and requires profiling.
- Replication is approximate and late joiners need explicit state reconstruction.
- Instance/Destroying and player/character lifecycle connections need cleanup ownership.
- BillboardGui/SurfaceGui visibility distance and input behavior should be deliberate; world-space UI can become a large mobile cost.
- TopbarInset/safe-area values can change at runtime; do not cache one startup measurement.
- ChangeHistoryService is an edit-time plugin workflow, not a runtime rollback mechanism.
- Open Cloud credentials, HTTP headers and external request retries require server-side secret handling and least privilege.
- TeleportService testing has platform-specific limitations; no live teleport test is implied.
- AvatarEditorService, dynamic head and face controls are optional avatar systems, not required by the current pet/game scope.

Dated age-rating, maturity, platform policy and API rename statements are not adopted as current facts without checking Roblox's current official policy/reference pages.


### API and Concept Atlas — ninth targeted pass

Twenty more entries were fetched and inspected:
- TweenService; WalkSpeed; Bone; Lighting; Cross Product.
- PrimaryPart; GetProductInfo; LightInfluence; TextureID; CFrame.
- RemoteEvent; Noclip; ReplicatedStorage; Audio API; Combos.
- Part0; Spatial Queries; GetNetworkPing; RequiresLineOfSight; ServerRestartScheduled.

Important lessons:
- WalkSpeed is not trusted server truth; validate actual movement against approved modifiers and physical plausibility.
- Bone.Transform is animation offset layered over rest pose; inspect rest pose, hierarchy and bone coordinate systems.
- Explicitly set model PrimaryPart/pivot and test all placement/rotation/scaling operations.
- ReplicatedStorage contributes to join/client memory; keep only content needed by clients and keep secrets/server templates in ServerStorage.
- Spatial queries only see instances loaded on the side that runs them; server validation must use server-observed state and account for streaming.
- Use RemoteEvent for requests/state changes, UnreliableRemoteEvent only for replaceable updates, and never depend on a client return for critical server flow.
- Prompt LOS, range and parent/attachment placement affect usability; the server still validates action range and state.
- Animation/physics operations should use the correct RunService phase and be measured, not moved to per-frame callbacks casually.
- Server restart notifications can support early drain/save coordination, but they are not a replacement for BindToClose or session ownership.

Some API Atlas notes combine official facts, reference-project measurements and recommendations. Each category must be kept distinct; platform values and deprecated names require current verification.


### API and Concept Atlas — tenth targeted pass

Twenty additional cards were fetched and inspected:
- Color3; Drop Rates; Team Create; ViewportSize; Tilemaps.
- GetRequestBudgetForRequestType; Leaderboards; Battle Pass; ResampleMode; ForceField.
- TeleportAsync; Teams; Fixed Timestep; KeyframeSequence; Heartbeat.
- GetMarkerReachedSignal; RemoveAsync; BulkMoveTo; Private Servers; InputAction.

Key lessons:
- Read/write budgets must inform background DataStore jobs; throttle and stagger rather than burst.
- Leaderboards are public projections; profile data remains canonical and privacy/deletion requirements apply.
- Drop rates and economy configuration are product decisions; document and review changes, never silently alter them.
- InputAction and device-aware binding can unify input, but adoption requires checking current API availability and compatibility with the existing mobile controls.
- A fixed-step loop is not automatically needed for every game system; use it only for simulation that needs stable time steps.
- Keyframe markers are presentation timing cues; they must not be the only authority for a reward or damage event.
- BulkMoveTo is an optimization only after profiling confirms many-part movement is a bottleneck.
- TeleportAsync is server-side and requires error handling, but Studio/private test limitations mean separate approved test evidence is required.
- Tilemap and private/reserved-server concepts are not relevant to the current six-biome plot foundation unless product scope changes.
- Color3 conversion between Roblox and DCC tools must account for color-space differences.

No battle pass, paid random item, teleport, private server, team mode or new input architecture was introduced.


### API and Concept Atlas — eleventh targeted pass

Twenty additional entries were fetched and inspected:
- Flipbooks; WeightCurrent; RopeConstraint; KeyframeMarker; UpdateAsync.
- Landmarks; BindableEvent; Camera; Exponential Backoff; Weighted Normals.
- SocialService; Offline Earnings; Sponsored Ads; HipHeight; ApplyImpulse.
- AnalyticsService; Pose; Terrain; ImageRectOffset; ProfileStore.

Lessons captured:
- UpdateAsync transforms must be deterministic, non-yielding and side-effect-free because Roblox may retry them.
- Retry transient failures with bounded exponential backoff and jitter; do not hammer the same service.
- BindableEvents are local to one side of the client/server boundary and do not replace RemoteEvents.
- Animation markers are suitable for syncing VFX/SFX, but the server still owns gameplay outcomes.
- Pose names, Bone/Motor6D hierarchy, rest transforms and pivots must match the actual imported rig.
- Terrain edits are broad and difficult to reverse; take a verified snapshot and obtain approval before bulk terrain changes.
- Offline earnings and social invites are separate product systems; the references do not approve adding either to current scope.
- Analytics should measure approved events and funnels, but no telemetry schema or live analytics configuration was changed.
- Camera effects are client-only presentation and need cleanup/restoration across respawn and interruption.
- Surface/texture atlases require padding and pixel-alignment tests to avoid bleed.

No offline earnings formula, social feature, analytics pipeline, terrain modification or sponsored advertising activity was introduced.


### API and Concept Atlas — twelfth targeted pass

Twenty more entries were fetched and inspected:
- SetCore; Script; WaitForChild; AudioPlayer; UIScale.
- Trim Sheets; ShadowSoftness; ParticleEmitter; StepAnimations; SmoothTime.
- AnimationPriority; Animation; OnIncomingMessage; Clouds; LocalTransparencyModifier.
- Tool; GetImageForKeyCode; Rebirth; GlobalShadows; Greyboxing.

Lessons captured:
- WaitForChild should have a deliberate timeout where an object may never appear; a wait is not proof that a streamed folder is complete.
- Module and script entry points should be explicit; keep server and client responsibilities separate.
- UIScale must be controlled and clamped; multiple competing scale controllers cause layout defects.
- Use shared trim sheets/materials where they preserve art quality; evaluate texture memory and visual readability on phone.
- ParticleEmitter defaults differ between code-created and Studio-created instances; set relevant properties explicitly and use shared quality caps.
- Cache animation tracks per Animator/clip and clean up marker/event connections; do not reload every play.
- Animation priority and marker events coordinate presentation but cannot authorize gameplay.
- Tool instances are equipped representations, not the canonical inventory; inventory ownership remains in server profile data.
- Gamepad glyphs should match the connected controller where supported; mobile touch remains the primary tested input.
- Greybox and playtest the map at real scale before final art.
- Lighting settings are global and platform-dependent; no art-direction or lighting values were changed.

The Audio API and newer UI/animation members are subject to current engine compatibility checks. No code or assets were changed in this source review.


### API and Concept Atlas — thirteenth targeted pass

Twenty more entries were fetched and inspected:
- Honeypots; Item Duplication; FACS; Retargeting; Player.
- TintColor; Model Context Protocol; TimePosition; IncrementAsync; StudsPerTile.
- GetUserSubscriptionStatusAsync; Stamina; AdjustSpeed; Edge Flow; AudioEmitter.
- ComputeAsync; RegisterKeyframeSequence; LocalScript; BindToRenderStep; DataStoreService.

Lessons captured:
- Honeypots are signals for probing, not proof by themselves; combine with validated evidence and proportionate enforcement.
- Duplication defects cluster around retries, yielding, concurrency, disconnects and partial commits; test failure paths, not only success.
- Player lifecycle tables and cooldowns must key by stable player identity and be cleaned on leave.
- Retargeting depends on compatible skeleton/rest poses; test the actual target rig, not just the source clip.
- IncrementAsync is atomic per key but not a substitute for a capped/idempotent transaction where metadata and supply limits must be enforced.
- Pathfinding ComputeAsync yields and can fail; schedule it at bounded intervals and handle failure.
- BindToRenderStep is for carefully ordered camera/render work, not heavy gameplay logic.
- Runtime-generated KeyframeSequence registration may produce temporary IDs; do not ship those as permanent animation assets.
- DataStoreService is durable storage, but all access must remain centralized behind the approved profile/persistence owner.
- New Audio API objects need explicit routing/pooling; compatibility must be checked before replacing existing sound systems.

Subscription, paid random-item and monetization API notes are not approvals to add subscriptions, passes or random-purchase systems.


### API and Concept Atlas — fourteenth targeted pass

Nineteen additional unique entries were fetched and inspected:
- Roblox Assistant; Bezier Curves; SurfaceGui; UDim2; Part1.
- NPCs; Telegraphing; Frame; InputBinding; AudioDeviceInput.
- Text Filtering; Wave Function Collapse; Subscriptions; DevEx; Tower Defense.
- Discord; MouseButton1Click; CharacterAppearanceLoaded; Texture.

The KeyframeSequenceProvider card was also rechecked; it had already been counted in the earlier animation/rig pass and is not counted twice.

Lessons captured:
- SurfaceGui rendering resolution affects memory; per-player content belongs in PlayerGui/local presentation, not a shared world surface.
- UDim2 Scale/Offset semantics differ between screen and world-space UI; validate at actual viewport and camera distance.
- NPC behavior should use the least complex state machine/pathfinding approach that meets the design.
- InputBinding and modern InputAction patterns need compatibility checks before replacing the existing input path.
- AudioDeviceInput is microphone/voice-chat infrastructure; it is unrelated to the current game systems and requires careful platform safety/privacy treatment.
- Player-created text must use Roblox text filtering before display to other players.
- Social/community, Discord, subscriptions, DevEx, battle-pass and monetization entries are informational only; no such feature or spend is approved.
- KeyframeSequence and appearance loading have lifecycle and permission constraints; test actual assets and owner permissions.
- World-generation algorithms such as Wave Function Collapse are optional research, not a reason to add procedural generation to the six-biome map.

No external community link, subscription, advertising, UGC, voice chat, text-sharing or monetization feature was enabled.


### API and Concept Atlas — fifteenth targeted pass

Seven additional entries were fetched and inspected:
- GetPartsInPart; ApplyDescription; AutoLocalize; FieldOfView; Kick.
- Reduced Motion; Metatables.

Key lessons:
- GetPartsInPart is a more precise but more expensive geometry query than bounds-only queries; select it based on required accuracy and profile.
- Deprecated appearance APIs may still appear in old notes; use current supported APIs only after checking Creator Hub and the actual engine version.
- AutoLocalize should not rewrite dynamic values such as player names, timers or numeric counters; format/localize those through controlled client code.
- Camera FOV should have one owner/stack so sprint, camera shake and other effects do not fight or accumulate.
- Kick is a lifecycle/security action; use clear messages and release profile ownership safely before destructive account/data operations.
- Reduced-motion and flash controls are separate accessibility concerns.
- Metatables and Instances are not durable serialized profile data; convert to validated primitive data and reconstruct runtime objects after loading.

This completes another targeted Atlas slice, not the full 310-entry Atlas. Remaining unreviewed entries and Atlas pagination are still to be checked.


### API and Concept Atlas — thirteenth targeted pass

Twenty entries were fetched and inspected:
- Honeypots; Item Duplication; FACS; Retargeting; Player.
- TintColor; Model Context Protocol; TimePosition; IncrementAsync; StudsPerTile.
- GetUserSubscriptionStatusAsync; Stamina; AdjustSpeed; Edge Flow; AudioEmitter.
- ComputeAsync; RegisterKeyframeSequence; LocalScript; BindToRenderStep; DataStoreService.

Deeper source inspection was performed for Honeypots, Item Duplication, Player, Model Context Protocol, IncrementAsync, DataStoreService, LocalScript, AudioEmitter and ComputeAsync.

Important source-derived points:
- Honeypots can reveal probing, but one movement anomaly is weak evidence; false-positive-aware enforcement remains required.
- Item duplication often hides in failure/latency paths. Stable unique item IDs make duplication detectable; test undo, sell/buy, retries, drops, trades and rejoins rather than only successful flows.
- A player profile reset while a player remains online can be overwritten by the active session; recovery requires safe session ownership handling.
- Per-player cooldown tables should key by Player/UserId and be cleaned up on leave; do not key by mutable display names.
- IncrementAsync is atomic per key for integer values, but cannot combine a supply cap and metadata in one operation. It is not a substitute for an atomic limited-item/profile transaction.
- DataStoreService request budgets and write cadence should be observed; source-specific backup/limit statements are dated and must be checked against current official documentation.
- LocalScripts are client-side presentation/input code; they must not award items or currency. Client requests go through validated server remotes.
- Newer audio graph references describe AudioPlayer/AudioEmitter/Wire/listener topology; pool emitters only when profiling shows repeated allocation is costly. Do not introduce a new audio architecture without checking current project usage and API status.
- Path ComputeAsync yields and may fail; schedule it at a bounded cadence, handle errors/status, and never run it every frame.
- Rig retargeting and FACS are optional art pipeline concerns; they are not assumptions about current Chop A Tree pet rigs.

The source's API snapshot is dated 2026-10-27. All version-sensitive members, quotas, service behavior and monetization policy must be checked against current Roblox documentation before implementation.


### API and Concept Atlas — complete inventory pass

The direct-child listing of 62 API and Concept Atlas returned 310 Markdown entries with no further pagination. Every one of the 310 notes was fetched. The earlier 257-note set was completed with the remaining 53 notes. Review depth is primarily TL;DR/key-fact/index-card level, with deeper full-text inspection for selected high-impact notes. This is a complete fetch/coverage pass, not a claim that every linked source document was read in full.

The final 53 entries covered:
- Bezier curves, metatables, GuiService, SurfaceGui, reduced motion, Motor6D Part1 naming, FaceControls, Humanoid, UDim2, Roblox Assistant, NPCs, HttpService, Wave Function Collapse, subscriptions, DevEx, Parallel Luau, Discord and Blockbench.
- Telegraphing, Frame, Tower Defense, Texture, CharacterAppearanceLoaded, MouseButton1Click, knockback, tycoon systems, game feel/juice, playtesting, ConfigService, AnimationConstraint, GetChatGroupsAsync, MagicaVoxel, InputBinding, FindFirstChild and Studio plugins.
- ColorCorrectionEffect, SetNetworkOwner, CanvasGroup, ContextActionService, LoadAnimation, AudioDeviceInput, text filtering, decimation, GetPartBoundsInBox, InputAction, interpolation, SurfaceAppearance, GetPartsInPart, ApplyDescription, AutoLocalize, FieldOfView and Kick.

Additional practical findings:
- Metatables and runtime objects do not survive DataStore/remote serialization as live objects; persist validated plain data and reconstruct runtime behavior.
- Use FindFirstChild for optional objects; WaitForChild only for expected replication/creation, with bounded waits and revalidation after yields.
- GuiService and reduced-motion preferences are client-side presentation inputs; respect changing preferences and keep comfort controls separate for motion and flashes.
- SurfaceGui canvas resolution is a memory/rendering cost; per-player content should not be exposed as a shared world surface unintentionally.
- Humanoid is a movement/state controller; custom movement or ragdoll systems must coordinate with its state machine rather than fight it.
- HttpService is server-side integration; keep secrets server-only, batch requests, respect budgets, and never let external service failure block core gameplay.
- Parallel Luau and Actors are not a default optimization; profile first and respect DataModel parallel-safety constraints.
- CharacterAppearanceLoaded and description APIs have lifecycle/yield implications; re-check character identity after async operations.
- ContextActionService and newer InputAction bindings must not compete for the same physical action.
- Spatial bounds queries are broad-phase; GetPartsInPart is more geometry-aware within collision fidelity. Neither removes the need for server-side gameplay validation.
- SetNetworkOwner changes physics simulation ownership, not the game's trust boundary.
- Text shown to other players must use Roblox text filtering; do not display unfiltered player-generated text.
- Dynamic character/avatar APIs, subscriptions, DevEx, ads, chat groups and social features are not approved project scope by being present in the Atlas.

**Version warning:** the Atlas includes an API snapshot dated 2026-10-27 and external-project measurements. Verify current Roblox API names, behavior, quotas and policy before implementation. No Studio plugins, parallel scripts, HTTP calls, subscriptions, Developer Exchange actions, purchases or live settings were executed.

### Worked Builds — end-to-end examples reviewed

All 16 files in 24 Worked Builds were fetched and inspected at TL;DR, section-outline and selected deep-section level. Priority deep reads included Pet Hatching and Following, Saved Inventory, Shop with Game Passes and Developer Products, Global Leaderboards, and Quest Chain System.

Key transferable patterns:
- Pet hatching: server performs the weighted roll; the server independently checks prompt distance, cooldown and spend; pets are stored by stable unique ID; equip validates ownership and cap; cosmetic followers can be client-rendered when they have no server gameplay collision/authority.
- Inventory: one data writer, one remote creator, one per-player rate limiter, explicit item identity, and no yield between final validation and a state mutation.
- Developer products: one ProcessReceipt owner; PurchaseId and grant are durably recorded together; acknowledge only after save; NotProcessedYet is the safe outcome when profile ownership or persistence is uncertain. Pass ownership and product receipts are different models.
- Leaderboards: canonical scores remain in player profiles; OrderedDataStores are rebuildable projections; write only on change and on a budgeted schedule; monotonic boards should not be lowered by stale servers.
- Quests: the server owns progress; the client can request a claim but cannot report progress; quest IDs remain stable and are not array positions; completion and reward grant must be idempotent.
- Gathering/crafting/placement examples validate range, ownership, recipe and costs on the server, and avoid yielding between checking and consuming ingredients.
- Daily reward examples use a server time/day index and explicit missed-day policy; client time is display-only.
- Rebirth/progression examples use one shared math/config source, reject NaN/infinity/fractions/out-of-range counts and avoid yields between affordability validation and reset.
- Combat examples send intent, not claimed damage/hit outcome; server performs its own validation and hit resolution.
- Codes examples keep active code lists server-side, normalize input and rate-limit attempts.

**Important limitation:** the worked-build source explicitly labels its code as reviewed, not run, and bases API details on an October 2026 snapshot. It is a teaching/reference implementation, not a ready-made production module set. It must not be copied into Chop A Tree without architecture comparison, API verification, tests and owner approval for scope changes.


### Luau Cookbook — all 7 notes fetched and inspected

Reviewed:
- Tables, strings and time.
- Math, CFrame and vectors.
- Remotes and networking.
- Data and saving.
- UI.
- Players and characters.
- Cookbook Start Here.

The recipes are explicitly labelled reviewed, not run. Useful patterns reinforced:
- Use deep copy only when nested values require it; freeze shared config and clone before mutation.
- Weighted random picks and gameplay outcomes run on the server.
- Guard zero-length vectors, clamp inverse-trig inputs and use delta-time-based smoothing.
- Remote arguments are unknown until runtime-validated; rate-limit before expensive work.
- DataStore calls need bounded retries/backoff, explicit load outcomes, versioned migrations and a single ownership-aware writer.
- UI buttons use cross-input activation; menu state and tweens have one owner; safe areas and respawn behavior are explicit.
- PlayerAdded/CharacterAdded handlers cover already-present players/characters and clean up state on removal/respawn.
- Choose clocks by purpose; client wall-clock is presentation, not reward authority.

### Luau Scripting — all 20 notes fetched and inspected

Coverage:
- Events/signals/connections; ModuleScripts/requiring; language essentials; task/coroutines/yielding.
- Instances/attributes/tags; strings/patterns/formatting; buffers/binary data; vectors/CFrames.
- Performance benchmarks; metatables/OOP; error handling/retries; Parallel Luau/Actors.
- CollectionService patterns; strict typing; native code generation; functions/closures/upvalues.
- TextService filtering; tables/metatables/OOP; Script types and RunContext.

The Luau Architecture and Runtime Reliability Standard was extended with original rules for plain-data serialization, lifecycle-safe lookups, yielding API boundaries, server-observed physics, spatial query precision and parallelism adoption. The source repeatedly warns that its snippets are reviewed, not executed; none were imported or run.

### Architecture and Networking — all 18 notes fetched and inspected

Coverage:
- Network ownership; frameworks; replication rules; teleport/multi-place.
- Interest management/per-player replication; RemoteEvents/RemoteFunctions/UnreliableRemoteEvents.
- Remote abuse/rate limiting; Instance Streaming; server authority/validation.
- Client prediction/reconciliation; project structure/bootstrap; server lifecycle/shutdown.
- Client-server model; ECS; snapshot interpolation; cross-server messaging; exploits/anti-cheat.

The Data Security and Multiplayer Verification Standard was extended with remote transport contracts, replication ownership, streaming safety, late-join snapshots, prediction/reconciliation boundaries and framework/ECS adoption gates.

Key source lessons:
- Physics ownership is not gameplay authority; client-owned physics cannot prove a reward or interaction.
- One state has one canonical replication channel; late joiners need current state, not old events.
- Remote validation should rate-limit before expensive parsing/lookups and validate finite numbers, lengths, identity, state, range and ownership.
- Reliable messages carry lifecycle/state transitions; unreliable messages are only for replaceable presentation data.
- MessagingService is best-effort notification; durable state lives elsewhere and must recover missed/duplicate/late messages.
- Teleport data is not a trusted place for currency or rewards; use validated server state and appropriate stores.
- Streaming is not a security boundary; clients must handle absent/streamed-out instances.
- Client prediction may improve feel, but the server confirms all consequential outcomes.
- Frameworks, ECS, parallelism and custom replication are not default upgrades; require a measured need and architecture approval.

**Important source limitation:** The external worked builds and cookbooks explicitly say code was reviewed, not run, and API details are from an October 2026 snapshot. No numerical remote, DataStore or bandwidth limits are adopted without current official verification.


### Luau Scripting and Architecture/Networking — full category fetch and targeted deep review

- All 20 notes in 02 Luau Scripting were fetched. Key sections were deeply inspected for signal lifecycle, module loading/cycles, typed remote validation, error/retry policy, CollectionService streaming binders and server-side text filtering.
- All 18 notes in 03 Architecture and Networking were fetched. Targeted deep sections were inspected for remote transport semantics, argument serialization, remote abuse ordering, server-authority validation, re-entrancy races, purchase grants, replication, network ownership and streaming.

Project-specific engineering rules integrated into the original repository standards:
- Luau strict typing is a static-analysis aid, not runtime input validation. Remote payloads are treated as unknown and narrowed at runtime.
- One explicit server/client entry point, deterministic init/start phases, no yielding module top-level code, no cyclic dependencies.
- Every connection, loop, per-player table and per-character resource has an owner and cleanup path.
- Expected external/service failures are handled narrowly; programmer bugs are not hidden by broad pcall. Retries are capped, jittered, idempotent and revalidated.
- Every remote has a documented contract and validation order; rate-limit first, validate shape/bounds/ownership/context, then guard races and apply state.
- Never rely on InvokeClient for server-critical decisions. Unreliable remotes are only for replaceable data and need sequence handling.
- Client-owned physics is not trusted proof of hits, pickups, proximity or rewards.
- Streaming-safe clients must handle stream-in/out and late joiners; tags/binders are idempotent and cleaned up.
- MessagingService is notification transport, not canonical persistence.
- Player-generated text visible to others is filtered server-side; on failure, raw text is never displayed.

No source script was run, no remote was fuzzed against the live place, and no Roblox configuration was changed. Category fetch coverage does not mean all 38 documents were read word-for-word; the audit distinguishes full fetch, targeted deep review and implementation verification.


### Data and Persistence — complete category fetch and targeted deep review

All 15 notes in 04 Data and Persistence were fetched. Targeted deep sections were inspected for session leases/fencing, failed-load handling, purchase receipts, schema migration, recovery, trading transaction safety and OrderedDataStore leaderboards.

Key engineering lessons integrated into Data Security and Multiplayer Verification Standard:
- Explicit profile load states; only a successful nil read creates a new profile.
- One profile writer; session lease plus fencing token; no save after ownership loss.
- Per-player save serialization and coordinated autosave/leave/shutdown.
- Exactly one ProcessReceipt dispatcher; PurchaseId and grant durable together; duplicate receipt delivery is idempotent.
- Pure, deterministic, non-yielding, total schema migrations; refuse newer schemas; preserve paid value and migration audit trails.
- Never test against production profiles; isolate every secondary store; stop active writers before recovery.
- OrderedDataStores are projections, MemoryStore is ephemeral, MessagingService is best-effort notification.
- Privacy deletion must cover all historical key patterns and linked external stores.
- Live configuration requires schema validation, kill switches, least privilege and owner approval for live changes.

No real profile, DataStore key, receipt, product, live configuration, Open Cloud credential or production economy was accessed or modified. Current Roblox quotas/API details in the source are dated and are not copied as timeless facts.


### Gameplay Systems and Performance — targeted high-impact review

- 09 Gameplay Systems: 21 of 41 notes fetched in this batch, prioritizing zone detection, spatial queries, tools/inventory, physics assemblies, carries, status effects, progression, economy, prompts/interactions, combat architecture, RNG, NPC behavior, character movement and hit detection. This category is PARTIAL; remaining notes still need review.
- 12 Performance Testing and Debugging: 20 of 30 notes fetched in this batch, prioritizing release QA, developer console, memory/leaks, multi-client/device testing, dupe hunting, MicroProfiler, soak tests, streaming QA, network budgets, migration fixtures, telemetry, rendering and mobile optimization. This category is PARTIAL; remaining notes still need review.

Two original project documents were created:
- Gameplay Systems and Economy Engineering Standard.md
- Performance and Verification Standard.md

Transferable rules recorded:
- Profile inventory is canonical; Tool/Backpack instances are equipped representations.
- Unique inventory entries need server-generated stable IDs and one shared mutation layer.
- Currency requires explicit faucets/sinks and one income model; all transactions are server-side and atomic at the gameplay mutation boundary.
- RNG is server-owned; displayed odds must match the actual algorithm; luck needs a documented formula and cap.
- Zones use server-authoritative membership for gameplay; point-in-volume checks and hysteresis avoid touch-event flicker.
- Prompts and touch events are interaction signals, not proof; validate server distance, ownership and state.
- Carry/physics systems require explicit ownership, mass/collision behavior and one idempotent release path.
- Performance work starts with profiling and reproducible baselines on target mobile hardware; test memory slopes, stream-out/in, multi-client load and churn.
- PASS requires evidence; mock, Studio and live-test evidence are not interchangeable.

No new gameplay feature, economy value, drop odds, movement mechanic or production configuration was approved or implemented by this documentation review.


### UI/UX and Multiplayer Services — category fetch completed

- All 31 notes in 05 UI and UX were fetched at TL;DR/outline level. High-impact coverage includes HUD design, screen/modal behavior, touch gestures, responsive layouts, safe areas, accessibility, notifications, inventory lists, localization, input and drag/drop.
- All 7 notes in 41 Multiplayer Services were fetched at TL;DR/outline level: private/reserved servers, server browsers, cross-place session state, parties/group teleports, MemoryStore matchmaking, and soft shutdown/migration.
- Mobile UI and Player Experience Standard was extended with HUD arbitration, touch-first responsive layout, inventory list virtualization criteria, localization/player text and animation ownership.

Key lessons:
- Keep one modal/input owner; queue popups and avoid overlapping critical UI.
- Send notification kinds/parameters from server and format/localize on client.
- Use touch-sized controls and safe-area-aware layout; don't infer phone solely from TouchEnabled.
- Inventory UI state follows stable item IDs, not recycled cell indices; virtualization is driven by measured list size.
- Localization uses keyed format strings; dynamic numbers/names are formatted intentionally.
- Cross-place state must be classified as durable profile state, short-lived transit state or harmless hint; teleport data is not a currency/reward authority.
- Party/queue/reserved-server systems require server-owned records, leases, TTLs, idempotency and recovery from partial arrival/failure.
- Soft updates need versioned profile/payload contracts and expand-then-contract schema changes.

No new UI design, private server product, party system, matchmaking queue, cross-place teleport or multi-place feature was implemented or approved. These are reference patterns only.


### Anti-Exploit and Security — complete category fetch

All 12 notes in 22 Anti-Exploit and Security were fetched at TL;DR/outline level, including false positives/fair enforcement, macro detection, admin permissions, account recovery, movement/combat detection, economy duplication, threat modeling, bans/appeals and remote fuzzing.

Security standards were extended to require:
- Feature-level threat models spanning remotes, prompts, touch, physics, persistence, receipts, admin, HTTP and third-party assets.
- Shadow-mode evaluation and independent evidence before enforcement; no punishment from one noisy signal.
- MOCK/STUDIO-only fuzzing with isolated profiles, invariant assertions and post-save verification.
- Server-side fail-closed admin permissions, least privilege and auditable privileged operations.

No anti-cheat detector, ban system, admin command, fuzz harness or account setting was deployed or run. These are defensive standards only.


### Performance and Debugging — complete category fetch

The remaining 10 files were fetched, completing all 30 notes in 12 Performance Testing and Debugging. The complete category includes performance fundamentals, mobile/low-end optimization, MicroProfiler, script/network/render/physics performance, memory/leak diagnosis, multi-client/live testing, streaming QA, soak testing, TestEZ/Jest, migration fixtures, remote/dupe tests, telemetry, debug tooling and release checklists.

Performance and Verification Standard was extended with deterministic clock/RNG seams, multiplayer and persistence verification, physics/asset performance gates, gated tester tooling and evidence requirements.

Additional rules:
- Inject clocks and seeded RNG into pure logic so expiry, reset, pity and reward boundaries can be tested deterministically.
- Fake services must simulate failure and unknown outcomes, not only success.
- Test multiplayer features with two clients in both join orders, including latency and leave/rejoin.
- Verify persisted data after tests; in-memory state is not proof of durable save.
- Imported visual meshes need collision review; decorative geometry should not remain queryable/touchable by default.
- Debug commands and fuzz tools are test-gated and server-authorized per command.
- A clean static-analysis hook is not proof of runtime behavior or security.

The 41 Gameplay Systems category remains PARTIAL at 21/41 notes fetched in the current review sequence.


### Gameplay Systems — complete category fetch

The two remaining notes (Camera Systems and Custom Character Controllers) were fetched, completing all 41 notes in 09 Gameplay Systems. Coverage spans zones/spatial queries, tools/inventory, carries/physics, economy/progression, RNG, interactions, combat, NPC AI/pathfinding, camera/movement, status effects and spawning.

Gameplay Systems and Economy Engineering Standard was extended with movement/camera ownership, NPC scheduling and shared server-clock rules.

Additional lessons:
- Player movement can be client-responsive while server validates consequences and plausibility; never trust client-reported rewards/hits.
- Camera effects need one property owner and reversible additive offsets; server cannot directly own the camera.
- A movement-modifier stack prevents sprint/carry/debuff systems from overwriting each other.
- Zone state should be deterministic, prioritized and hysteresis-aware; client zone state is presentation only.
- Carry/physics systems must restore every changed property on every exit path.
- AI work is scheduled and distance-gated; pathfinding needs bounded cadence and fallback behavior.
- Timed systems use a shared injectable server clock and absolute expiry; client clocks never decide claims.

All 41 gameplay notes have been fetched at least at TL;DR/outline level. Selected high-impact notes were inspected more deeply. This is not equivalent to line-by-line reading of every note or implementing/testing every example.


### Studio and Workflow — complete category fetch

All 14 notes in 01 Studio and Workflow were fetched at TL;DR/outline level. Coverage includes package reuse, Studio interface/settings, Team Create, places/universes, AI tooling, version history/backups, Command Bar, Creator Store safety, plugins, test modes, external tooling, Explorer and Git source control.

Project-specific takeaways reinforced in the Mobile Rustudio Change Safety Standard and AI Agent Knowledge Integration Standard:
- Verify tool capability before use; desktop workflows such as Command Bar, Rojo, Wally, local filesystem and plugins are not assumed available in mobile Rustudio.
- Read before write; inspect full relevant source, callers and dependencies; keep changes focused.
- One active writer per shared script/place; never overwrite another agent's unsaved work.
- Keep test and production places/data isolated; publishing/saving are distinct and require approval where specified.
- AI-generated changes require review, test evidence and a reversible recovery path; static checks do not prove runtime correctness.
- Third-party assets and Toolbox models require full hierarchy/script/dependency and licence inspection before insertion.

No desktop Studio, Command Bar, Rojo, Wally, plugins or external scripts were executed during this audit. No Rustudio changes were made.


### Animation — first four technical subfolders fetched

In 08 Animation, the following 78 notes were fetched at TL;DR/outline level:
- 01 Fundamentals: 19/19.
- 02 Rigging and Importing: 15/15.
- 03 Authoring: 25/25.
- 05 Systems: 19/19.

High-impact findings were integrated into Animation and Rig Integration Standard:
- Gameplay timing remains server-owned; client markers are for presentation only.
- Marker listeners and tracks require lifecycle cleanup and duplicate-listener protection.
- Animator replication depends on correct Animator location and ownership; tracks should be cached.
- Pose names, Motor6D/Bone names, root pose conventions, rest pose, bone roll and axis mapping must match the actual rig.
- Procedural joint writes must use correct frame timing and one transform owner; visual LOD cannot pause gameplay state.
- Blender exports need calibration clips, applied transforms, normalized weights and separate FBX/GLB validation.
- Clip timing, hit/contact markers, playback speed and locomotion ground speed must be reviewed at actual game scale.
- Animation asset ownership/permissions and published IDs are release gates.

08 Animation remains PARTIAL: 04 Procedural (15), 06 Pipelines and Tooling (19), 07 Gotchas (7), 08 Snippets (9) and the root navigation/open-question notes still require review. No animation was generated, uploaded, imported or played in Roblox during this source-review pass.


### Animation — procedural subfolder complete; pipeline review started

- 04 Procedural: 15/15 notes fetched at TL;DR/outline level, covering IK, procedural motion, spring smoothing, ground fitting, ragdolls and joint limits.
- 06 Pipelines and Tooling: 3/19 notes fetched so far (new animated weapon, ground fitting and million-instance case study); remaining pipeline notes are pending.

Animation and Rig Integration Standard now includes safeguards for IK numerical stability, joint/pole continuity, frame-rate-independent springs, procedural transform composition, import/build idempotency and source-asset preservation.

No IK solver, procedural animation, rig import, asset build script or bulk asset cleanup was executed. Pipeline examples remain reference material pending deeper review and compatibility verification.


### Animation — all 128 notes fetched in this continuation

All eight Animation subfolders were enumerated and their 128 Markdown notes fetched:
- 01 Fundamentals: 19/19
- 02 Rigging and Importing: 15/15
- 03 Authoring: 25/25
- 04 Procedural: 15/15
- 05 Systems: 19/19 (three fetch attempts returned connector errors and need retry)
- 06 Pipelines and Tooling: 19/19
- 07 Gotchas: 7/7
- 08 Snippets: 9/9

Review depth: all fetched notes received TL;DR/outline review. Selected high-impact notes were examined more deeply for Animator behavior, frame scheduling, replication, marker trust boundaries, asset permissions, rig compatibility, import staging, runtime controller ownership, IK, procedural motion, animation LOD, and test/debug procedures. This is not a claim that all 128 notes were read line-by-line or that any supplied code was executed.

Animation and Rig Integration Standard was extended with runtime controller architecture, procedural scheduling, joint compatibility, keyframe/curve quality gates, marker trust boundaries, Blender export acceptance, reversible import steps, debugging protocol, LOD rules and a proposed small first animation batch.

Important transfer rules:
- One animation controller owns each rig's tracks and state arbitration; cache tracks instead of loading on every action.
- Markers coordinate presentation only; server-side gameplay timing and validation remain authoritative.
- Procedural joint writes must use a verified frame phase and stable base pose; avoid cumulative transform drift and multiple writers.
- Support the actual joint types used by the selected rig; do not assume every joint is Motor6D.
- Rig rest pose, bone roll, names, scale and axes are a versioned contract. Changing them requires clip revalidation.
- FBX and GLB are separate pipelines; a calibration clip must prove the exact export/import chain.
- Preserve source files and stage imports reversibly; verify idempotency and runtime behavior before any production insertion.
- Animation LOD can reduce cosmetic work only; it cannot pause gameplay time or suppress authoritative events.

### Current category coverage snapshot

The following categories are now recorded as fetched at least at TL;DR/outline level in the current review sequence: 01 Studio and Workflow (14), 02 Luau Scripting (20), 03 Architecture and Networking (18), 04 Data and Persistence (15), 05 UI and UX (31), 08 Animation (128; three notes need retry), 09 Gameplay Systems (41), 12 Performance Testing and Debugging (30), 22 Anti-Exploit and Security (12), and 41 Multiplayer Services (7). Counts are note totals, not proof of deep reading.

The 57 API and Concept Atlas batch previously recorded at 310/310 Markdown notes fetched remains mostly index/TL;DR level. Other previously reviewed art, asset, worldbuilding, concept and engine-reference groups retain their earlier documented depth. The full Dropbox library remains PARTIAL: binary assets, visual concept references, remaining knowledge groups, the AI Agent Vault corpus and Complete Agent Optimization benchmark artifacts still need deeper inspection.


### AI Agent Vault — second deep audit pass

The full Open Questions - Whole Vault document (27.5 KB) and SYMPTOMS index (67.9 KB) were fetched and structurally reviewed. The Open Questions file contains dated conflicts, platform-change notes, reference-project discrepancies and unresolved items across the vault. The SYMPTOMS index is organized by user-visible symptom across camera, rendering, UI/mobile, input, animation, VFX, audio, physics, combat, networking, persistence, monetization, performance, scripts, tooling, imports, streaming, security and publishing.

The router and glossary were re-read. INDEX.md (340.8 KB) and INDEX_SLIM.md (216.3 KB) were fetched and their section coverage checked. They are generated retrieval indexes, not independent evidence that every indexed note is current or correct. The Start Here index claims 118 animation notes, but the current Dropbox folder listing has 128. The current folder listing is the stronger inventory signal; record this as a stale index/count discrepancy.

All 10 human-readable skill companion documents are represented in the root inventory. AI Skills Start Here explains the executable SKILL.md packages are stored in the LihFolk plugin's skills directory, not as the companion notes. The inspected AI Agent Skills root still returned six empty folders and no executable SKILL.md package files. No skill installation is claimed.

#### _tools code and evidence artifacts

The _tools folder contains 12 top-level files plus eval/ and reports/ folders. All top-level Python tools/configuration files were fetched and structurally inspected: vault.py, build_index.py, link_builder.py, localise_connected.py, eval.py, consistency.py, snippets.py, api_check.py, API overrides/allowlists, and the tool README. No Python, shell or hook code was executed.

The stored reports claim:
- Retrieval evaluation uses 90 hand-written tasks and separates dev/test sets; the task corpus was fetched (19,964 bytes), but scores were not reproduced in this audit.
- Snippet report: 1,842 Luau blocks, 1,831 compile, 11 allowlisted intentional fragments, zero failures. This is a stored report, not a run performed by ChatGPT.
- API report: 944 classes, 656 enums and 885 globals from the October 27, 2026 snapshot; zero unallowlisted findings, 154 deprecated-name examples with nearby caveats, 26 allowlisted findings. This is a dated static snapshot, not current verification.
- Consistency report claims 39 tracked facts, zero contradictions and zero stale stamps. Some tracked fact categories visibly include multiple values (for example WalkSpeed, JumpHeight and several limits), so the zero-contradiction summary should not be interpreted as proving every value is unambiguous. Context and source dates must be checked per fact.

The tool architecture is useful: local BM25F retrieval, symptom matching, one-section reads, generated indexes, API snapshot scanning, Luau snippet compilation, consistency checks and held-out retrieval evaluation. It is a local Python workflow and is not automatically available in ChatGPT or regular Claude on mobile. Its API snapshot and benchmark reports must not be treated as current Roblox authority.

#### Rigs and Concept Sheets — inventory and preview state

- Skeleton Library documentation describes nine rig families: R6_Blocky (7 bones), R15_Blocky (16), Quadruped_Wolf (26), Bird_Winged (19), Spider_8Leg (30), Serpent_Chain (16), Weapon_Sword (6), Weapon_Bow (9), Weapon_Flail (8).
- All nine folders contain one .blend, one .fbx and one .glb file (27 binary files total). File sizes and GLB hashes are recorded in Animation and Rig Integration Standard.
- Ten PNG rig-sheet/overview images were found in 19 Concept Sheets/Rig Sheets and previewed through Dropbox. This confirms preview availability and inventory only; the image content has not been independently interpreted at pixel level in this pass.
- No GLB/FBX/Blend binary was parsed, opened in Blender, imported into Roblox, or runtime-tested. The source's own Skeleton Library note also says the rigs had not been imported in its build. All nine families remain inventory-only / UNVERIFIED for Chop A Tree.

