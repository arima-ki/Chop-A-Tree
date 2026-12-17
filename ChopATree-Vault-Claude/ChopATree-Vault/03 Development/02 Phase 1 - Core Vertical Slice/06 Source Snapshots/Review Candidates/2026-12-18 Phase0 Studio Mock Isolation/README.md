---
title: Phase 0 Studio Mock Isolation Candidate Source
tags:
  - development
  - source-snapshot
  - persistence
  - test-safety
created: 2026-12-18
status: LOCAL CANDIDATE — STUDIO VERIFIED
---

# Phase 0 Studio Mock Isolation Candidate

## Candidate

`ChopATree_Phase1_SixPlots_Phase0Integrated_Candidate_20261218.rbxl`

Rustudio Android local candidate, reopened in Edit mode with 1,333 instances and `unsaved_changes=false`. This snapshot records the two focused source changes from the Studio mock-isolation task. It is not a Roblox-published place and is not adopted into main.

## Included files

- `Phase0Tests.luau`: exact final source of `ServerScriptService.Server.Phase0Tests`.
- `ProfileStore Studio Diagnostic Probe Guard.md`: exact replacement block and required ModuleScript attribute for the candidate-only ProfileStore patch.

The remaining candidate systems (Config, Data v2 migration, Net P1-A4, PlotService and their regression tests) are preserved in their earlier reviewed source packages:
- [[2026-12-17 P1-A5 Profile Schema v2 Migration/README]]
- [[2026-12-18 Six-Plot World Foundation/README]]
- [[2026-12-17 P1-A4 Net Rate Strike Policy Implementation/README]]

## Verification

- Studio safety assertions: ProfileStore.Mock selected and ProfileStore `NoAccess`.
- Phase 0 suite plus safety and P1-A4 policy suite: **190 PASS / 0 FAIL / 11 LIVE-ONLY SKIP**.
- Separate PlotService suite: **7/7 MOCK PASS**.
- `ServerScriptService.Server` source compile sweep: **24/24 PASS**.
- Final candidate reopened with `Phase0Tests.Disabled=true` and no unsaved changes.

## Scope

No main-place source, published configuration, visual asset, production player profile, live purchase, receipt, Robux or map geometry was modified. The earlier diagnostic `____PS` key from a prior main-v44 local-copy Studio probe was not deleted.
