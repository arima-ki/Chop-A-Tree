---
title: Batch C Creator Hub Delivery Attempt — 2026-12-17
tags: [development, phase0, batch-c, analytics, evidence]
created: 2026-12-17
status: ATTEMPTED — CREATOR HUB DELIVERY UNVERIFIED
---

# Batch C — Creator Hub analytics delivery attempt

## Scope

- Experience: `ChopATree_Phase0_Test`
- PlaceId: `122381743902063`
- UniverseId: `10787052135`
- Temporary published probe build: PlaceVersion **51**
- Test event: `AnalyticsSelfTest`, value `42`
- One-shot, server-side probe restricted to the designated test account.
- No DataStore calls, player-profile loading, purchases, Developer Product receipt calls, or Robux spend were part of the probe.

## Execution

- Published a temporary `ServerScriptService.TEMP_BatchC_AnalyticsDeliveryProbe` Script. If executed, it would refuse Studio or any other place/universe, call `Analytics.init()`, attempt one allowlisted `AnalyticsSelfTest` submission for the designated account, print the result, then destroy itself. No hosted log confirms that this path executed.
- Disabled `ServerScriptService.Server.Main` during this one-shot probe to avoid starting the separate Batch B profile/DataStore boot path.
- The owner joined the isolated test place and left after the short probe window.
- Creator Dashboard → Analytics → Explore → View events showed no event on the first inspection.
- Rustudio's Output panel did not provide a hosted live-server log proving that the published probe executed or that `Analytics.custom` returned true. The player's join by itself is not evidence that the one-shot probe ran.

## Rollback and restoration

- Reopened the published version 51 in Rustudio.
- Removed `TEMP_BatchC_AnalyticsDeliveryProbe`.
- Restored `ServerScriptService.Server.Main.Disabled = false`, matching the clean version 50 baseline.
- Saved the restored isolated place as published PlaceVersion **52**.
- Final Rustudio verification: Edit mode; PlaceVersion 52; 199 instances; no TEMP objects under ServerScriptService; `Main.Disabled=false`; `unsaved_changes=false`.
- The main `ChopATree` experience was not opened, edited, saved, or published.

## Verdict

| Check | Result |
|---|---|
| Temporary probe published in isolated test place | PASS |
| Owner joined the designated isolated test experience | PASS — owner-reported |
| Hosted server probe execution / submission result | UNVERIFIED — no hosted server log captured |
| Creator Hub event delivery | UNVERIFIED — no event visible on first View events inspection |
| Controlled-concurrency analytics budget | NOT TESTED |
| Rollback and clean-state restoration | PASS — isolated test place version 52 |

**Batch C remains NOT ACCEPTED.** An empty first dashboard inspection does not establish a definitive delivery failure. Allow the documented analytics aggregation window to pass before checking again. Do not repeatedly rejoin or send duplicate test events. If the event remains absent, inspect hosted server logs and the exact live submission path before another probe is considered.

This record does not upgrade the Studio Analytics MOCK result (13/13) or local wrapper acceptance into Creator Hub delivery evidence.
