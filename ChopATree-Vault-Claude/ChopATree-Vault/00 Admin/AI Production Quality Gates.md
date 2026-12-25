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
