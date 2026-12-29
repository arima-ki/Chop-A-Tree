---
title: AI Production Quality Gates
tags: [ai, qa, assets, performance, release]
created: 2026-12-25
updated: 2026-12-25
status: active-guidance
---

# AI Production Quality Gates

These gates apply to AI-assisted systems, models, rigs, animations, UI, VFX, SFX and world assets. Passing one gate does not imply that later gates passed.

## Gate A — Design fit

- Does the work satisfy the current Master Guide and explicit owner decisions?
- Is its gameplay purpose clear?
- Are open values and assumptions labelled rather than silently invented?
- Does it fit the six-plot, lobby and six-biome scope?
- Does it preserve the approved visual direction and mobile-first requirements?

Reject work that introduces unapproved mechanics, monetization, scope or visual direction.

## Gate B — Technical construction

For code:
- Modular structure and clear ownership.
- Server-authoritative state and validated client intent.
- Safe yielding, concurrency, lifecycle and error handling.
- Profile writes and purchase/reward grants are controlled and retry-safe.
- Cleanup and connection ownership are explicit.

For 3D assets:
- Appropriate geometry and topology for camera distance and deformation.
- Consistent scale, orientation, origin and pivot.
- Materials and textures within an intentional budget.
- Collision is simple and purposeful.
- Rig hierarchy and naming match the intended animation workflow.
- Source files and export settings are retained.

For animation:
- Correct rig and animation ownership.
- Readable anticipation, action and recovery at gameplay camera distance.
- No gameplay-critical reward or hit decision is delegated to a client animation marker.
- Interruptions, state changes and replication are handled.

For VFX/SFX:
- Effects communicate the event clearly without obscuring gameplay.
- Layering, duration, spatial placement and audio mix are deliberate.
- Repeated effects are pooled/batched where appropriate.
- Licensed/owned source assets and upload ownership are documented.
- Presentation can fail or be disabled without breaking gameplay.

For UI:
- Touch-friendly controls, safe areas, readable hierarchy and clear states.
- Responsive sizing and no critical information conveyed only by colour.
- UI reflects server-owned state and cannot authorize purchases or rewards.

## Gate C — Integration

- Correct hierarchy, paths, dependencies and ownership.
- No duplicate services, writers, remotes or controllers.
- Asset import settings, pivots, scale, collision and materials verified.
- Streaming and placement behave correctly.
- Client/server boundary remains intact.
- Existing systems and lifecycle behaviour are not broken.

## Gate D — Verification

- Reproducible test plan and acceptance criteria.
- MOCK, STUDIO or LIVE explicitly identified.
- Regression tests cover the defect or feature.
- Fresh Output inspected.
- Mobile target tested for performance and usability where relevant.
- Before/after measurements captured for optimization claims.
- Skips and unverified behaviours remain visible.

A compile success is not a gameplay pass. A successful import is not an asset-quality pass. A screenshot of a feature is not proof of persistence or server security.

## Gate E — Independent review

The reviewer should not merely approve the author's summary. Inspect the diff or asset, test evidence, assumptions and known limitations. For high-risk work, review security, data integrity, performance and rollback separately.

Numerical quality scores may be used as an internal aid only if the rubric, hard-fail conditions, reviewer identity and evidence are recorded. No score overrides a failed hard gate or owner decision.

## Gate F — Release authorization

Release requires separate owner approval. Before recommending release, inspect:
- Gameplay and progression.
- Data saving, migration and recovery.
- Remotes and exploit resistance.
- Purchases, receipts and policy compliance.
- Mobile performance and usability.
- UI, assets, animation, VFX and audio integration.
- Error telemetry and operational recovery.
- Rollback and post-release monitoring.

Only the owner authorizes publishing, production configuration/data changes, external spending or live economy activation.


## Gate B2 — Source, build and asset pipeline integrity

For repeatable code, models, rigs, UI, VFX, SFX and environment content:

- Name the authoritative source for each content type. Do not hand-edit generated outputs.
- Use stable IDs separate from display names. A renamed tree, pet, axe or sound must not orphan saved data or ID maps.
- Record source file/version, export settings, tool version, owner, returned asset ID and review status in a manifest.
- Generate deterministic outputs and compare them before replacing existing content.
- Installers must be idempotent: rerunning them cannot create duplicate models, UI, sounds, attachments or connections.
- Record each successful upload immediately, including its content hash and returned ID. Never hand-invent asset IDs.
- Validate schema and cross-table references before configuration enters the game.
- Destructive bulk operations default to dry-run, produce an itemised plan and have a tested rollback path.
- Heavy build computation should run outside the shared live Rustudio session where a compatible tool is available. Studio operations must be short, scoped and ownership-coordinated.
- Pin and record tool versions where repeatability matters.

A passing pipeline gate proves repeatability and provenance only. It does not prove that the installed game behaviour is correct or that an asset looks and performs well on a real phone.


## Gate G — Operational and live-operations readiness

Before a feature that can affect live players is accepted for release:

- Dev, isolated test and production environments are clearly separated. Test builds cannot accidentally use production DataStore keys, product IDs or live configuration.
- Risky new behaviour has a server-evaluated feature flag with an explicit safe default. A kill switch is independently available and has been tested; a flag is not a substitute for validation.
- Live configuration is typed and schema-validated, clamped server-side, revisioned monotonically and backed up before pushing. Stale revisions cannot overwrite newer ones.
- Old and new server builds are assumed to coexist during rollout. Data changes use an expand-then-contract migration where needed; old servers must not erase fields they do not understand.
- Release plans identify rollout stages, metrics to watch, abort thresholds, the responsible operator and the rollback target before release.
- Incident response starts by containing further damage (for example, disable the affected action or freeze affected transactions) before investigating. Preserve the timeline and evidence.
- Rollback distinguishes code/place/assets/configuration from player data. Restoring a place does not restore DataStores, uploaded assets, product settings or external config. Each needs its own verified recovery path.
- Data recovery is never based on guessed timestamps or broad resets. Inspect the exact player/key/version and use a documented, owner-approved recovery procedure.
- Post-release review records errors, save outcomes, purchase outcomes, mobile performance and player impact, then assigns preventive actions.

This gate does not authorize live configuration changes, publication, data recovery or player compensation. Those remain owner-approved operational actions.


## Gate H — Objective checks before subjective review

Separate measurable technical checks from visual/experience judgement.

**Objective gates** must have a method, threshold and recorded result. Examples include:
- Mesh triangle/vertex count, symmetry and alignment tolerances.
- Applied transforms, dimensions, scale, pivot and export axis.
- UV/material/texture count and texture memory.
- Rig/bone names, hierarchy, influence counts, weight normalisation and required attachment presence.
- Animation duration, marker names/counts, root-motion constraints and bounded track/connection count.
- VFX particle count/lifetime, effect cleanup, screen coverage and maximum concurrent instances.
- SFX asset permission, load success, loudness measurement and concurrency cap.
- UI viewport overlap, safe-area fit, minimum tap size and text-size floor.
- Script compile/static analysis, server/client boundary checks, profile invariants and test coverage.

A failed hard gate cannot be offset by an attractive render or a high subjective score. Correct the asset or system and re-run the gate.

**Judgement review** is for qualities that need human/agent observation: silhouette, readability, motion feel, impact, clarity, style fit, sound quality and usability. Reviewers should receive the artifact and evidence, acceptance rubric and calibration examples—not the author's desired score or persuasive rationale. Keep the original evidence with each score.

For important visual deliverables, use an independent second review. When using multiple reviewers, report the median per criterion and record large disagreements rather than averaging away dissent. Recompute any total from the criterion evidence rather than trusting typed arithmetic.

When a generator has proven stable across a representative batch, routine checks may use automated gates plus documented spot checks. Any generator, style or rubric change resets that confidence and requires renewed review. Do not copy an external numerical pass threshold as a universal project rule; set thresholds from the specific asset/system class and owner-approved visual direction.


## Gate I — Storefront, discovery and launch claims

Before accepting an icon, thumbnail, description, trailer or other store-facing material:

- Every visible character, item, biome, mechanic, reward, shop or effect exists in the game or is explicitly labelled as planned/coming soon where the platform allows it.
- Store imagery and text must not imply capabilities, odds, rewards, access or paid benefits that the live game does not provide.
- Use only original or properly licensed characters, footage, audio, marks and visual assets.
- Test the icon and thumbnails at actual small phone display sizes and in greyscale; the core subject, expression and promise must remain readable.
- Leave player-count overlays and UI-safe edges clear. Avoid fine text, dense scenes, misleading UI, external handles and unsupported reward/Robux claims.
- Match the real game's visual style and live lighting. Do not render a promise that the in-game experience cannot meet.
- Keep a dated media archive and record which exact version is live. Do not replace several variables simultaneously if an experiment is intended to measure one.
- Evaluate qualified play and first-session bounce alongside click-through; a more clickable image that attracts the wrong expectation is not a quality win.
- For any experiment, predefine the hypothesis, control, one main variable, metric, guardrail, minimum sample/time window and stop rule. Label inconclusive results honestly; do not peek and stop early.
- Record update/release dates so changes in thumbnail, title, onboarding and product configuration can be attributed.

This gate does not authorise paid advertising, sponsored creator work, external spending or new monetization. Those require explicit owner approval and current platform-policy review.


## Gate J — Shared Studio, runtime DataModel and multi-agent coordination

Before any agent interacts with an open Rustudio/Studio place:

- Verify the exact process/window, place ID, universe ID, mode (Edit/Play/Run), and active DataModel before reading or acting.
- Distinguish Edit DataModel, server runtime DataModel and each client runtime DataModel. Runtime-created client UI or instances do not become persistent Edit-mode content just because they appeared during Play.
- Inspection-only work is read-only. No script edit, source rewrite, Save, Revert, Stop, Play launch or place switch is implied by an inspection request.
- Before a write, state the exact target paths/instances and expected effect. Read the current content immediately before writing and compare it with the version originally inspected; abort on unexpected changes.
- Confirm the task is authorised for that place and risk class. Publishing, production configuration, destructive asset changes and live data actions require explicit owner approval.
- Keep one writer per script/module/folder and one owner of Play mode at a time. Concurrent agents may inspect, but overlapping changes require an explicit handoff.
- Track ownership with a small task/claim record: owner, target paths, start time, expected end/expiry, branch/commit or place version, and status.
- Do not store temporary backups, generated logs or test harnesses inside the live game hierarchy. Keep backups separate and identify a tested recovery point.
- Do not use shared Undo as an agent's rollback. For an open, isolated plugin recording, cancel the recording on failure; for place edits, use the authorised source/version recovery path.
- Treat Save and Publish as different operations. Save persists to the selected place; Publish changes the live experience/version. Confirm the target and impact separately.
- If an agent's changes are not yet understood or compared with the latest branch/place state, do not overwrite them or tell the owner it is safe to save.
- Test harnesses, bypasses, debug commands and temporary seeds must be environment-gated and verified absent/disabled in the release state.

Every Studio operation is reported as one of: inspected, written, compiled, Play-tested, saved locally, synchronized, published or LIVE-verified. Never collapse these into the word "done".


## Gate A2 — Core-loop clarity and player trust

Before approving the design of a player-facing feature, check:

- The core gameplay loop can be written as real player verbs with a clear feedback chain. A list of features is not a loop.
- The repeated action is satisfying and understandable before relying on rewards, pop-ups or progression numbers to make it feel worthwhile.
- Spending changes something the player can notice; hidden statistical changes are not presented as meaningful rewards without clear explanation.
- The next goal is visible, achievable and grounded in the player's actual progression state.
- The first session teaches the core loop with contextual actions, not a long text wall or an unskippable cutscene.
- Automatic pop-ups do not stack and do not interrupt onboarding, combat, death, a reveal, a cutscene or another open panel.
- No fake scarcity, resetting timers, guilt/confirm-shaming, purchase prompts at moments of frustration, accidental purchase placements or misleading comparisons.
- Missed daily claims do not create a punitive trap or require payment to restore progress. Return hooks invite; they do not punish a player for being absent.
- Free progression remains a reasonable way to enjoy the game. A player is not deliberately made miserable to sell a skip or multiplier.
- Random reward outcomes are accurately represented by the actual server-side roll data. Do not add real-money random reward systems through AI initiative; any such proposal would require separate owner review and current Roblox policy/safety verification.

This gate does not add new retention, daily reward, social, purchase or random-reward features to Steal a Stump. It evaluates only features already approved for the current project.
