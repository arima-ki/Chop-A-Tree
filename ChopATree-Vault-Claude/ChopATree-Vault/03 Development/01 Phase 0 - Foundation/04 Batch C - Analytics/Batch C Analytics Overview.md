---
title: Phase 0 Batch C — Analytics
tags: [development, phase0, batch-c, analytics]
created: 2026-12-17
updated: 2026-12-17
status: ATTEMPTED — CREATOR HUB DELIVERY UNVERIFIED
---

# Batch C — Analytics

## Objective

Verify actual Creator Hub analytics event delivery and analytics budget behavior under controlled concurrency in the isolated test experience.

## Current status

**ATTEMPTED — NOT VERIFIED.** The Studio mock suite passes, but the one-shot published probe attempt did not produce a visible event in the first Creator Hub View events inspection. No hosted live-server log was captured to prove that the probe executed or that `Analytics.custom` returned true. Controlled-concurrency budget behavior has not been tested.

## 2026-12-17 — Analytics mock and Studio verification

- Added a reusable Studio-only AnalyticsMockTests module. It passed **13/13 MOCK checks** covering custom-event allowlisting, recent-event recording, economy argument order, progression enum mapping, service failure handling, event-budget cap/drop accounting, the 50-entry recent-event ring, and window reset.
- A separate Studio Play call to Analytics.custom using the actual local Player returned accepted and recorded AnalyticsSelfTest in the wrapper's recent-event buffer (**STUDIO API-call acceptance**).
- Studio acceptance does not prove Creator Hub delivery or live concurrent-user budget behavior.

## 2026-12-17 — Published probe attempt and rollback

- Published a bounded one-shot server probe to `ChopATree_Phase0_Test` (PlaceId `122381743902063`, UniverseId `10787052135`) as PlaceVersion **51**.
- The probe was restricted to the designated account and submitted only the allowlisted `AnalyticsSelfTest` event with value `42`. It refused Studio and any other place/universe; it made no DataStore or purchase calls.
- `Server.Main` was disabled for this short run to prevent the separate Batch B profile/DataStore startup path. The owner joined the isolated test place and then left.
- Creator Dashboard → Analytics → Explore → View events was empty on the first inspection. Rustudio did not provide a hosted server log confirming probe execution or submission result.
- Restored the isolated place from v51 by removing the temporary probe, restoring `Server.Main.Disabled=false`, and publishing the clean state as version **52**. Final state: 199 instances, no TEMP objects, `unsaved_changes=false`. The Main experience was untouched.
- Full attempt/rollback record: [[Batch C Creator Hub Delivery Attempt 2026-12-17]].

## Verdict and next action

- **Probe publication and rollback:** PASS.
- **Hosted probe execution/submission:** UNVERIFIED.
- **Creator Hub event delivery:** UNVERIFIED.
- **Controlled-concurrency budget:** NOT TESTED.
- **Batch C:** NOT ACCEPTED.

Wait for the documented aggregation window, then inspect View events again. An empty first inspection is not a conclusive failure. Do not repeatedly rejoin or emit duplicate events. If the event is still absent, inspect hosted server logs and verify the submission path before planning another attempt.
