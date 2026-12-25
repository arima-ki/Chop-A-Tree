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

