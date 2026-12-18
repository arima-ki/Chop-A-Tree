---
title: Batch B R4 Live Evidence and Closeout
tags: [development, phase0, batch-b, live-evidence, r4]
created: 2026-12-18
status: TEMPLATE — R4 LIVE EXECUTION NOT STARTED
---

# Batch B R4 live evidence and closeout

## Run identity

| Field | Required value / observation |
|---|---|
| Place | ChopATree_Phase0_Test |
| PlaceId / UniverseId | 122381743902063 / 10787052135 |
| Minimum PlaceVersion | 56 |
| R4 StoreName | P0_PlayerProfiles_BatchB_20261218_R4 |
| KeyPrefix | P0B_R4_Player_ |
| Exact owner key | P0B_R4_Player_1692466097 |
| Run marker | P0B-20261218-R4 |
| Owner UserId | 1692466097 |
| Observer UserId | 1673651023 |
| Server A JobId | UNVERIFIED |
| Server B JobId | UNVERIFIED |
| Published PlaceVersion | UNVERIFIED |

## Evidence matrix

| ID | Expected evidence | Status | Evidence source / notes |
|---|---|---|---|
| B1 | Exact live place, universe, version, owner and R4 namespace guard | UNVERIFIED | |
| B2 | Owner profile loads in Server A | UNVERIFIED | |
| B3 | Exact R4 marker save is confirmed | UNVERIFIED | |
| B4 | Exact marker loads on a fresh JobId | UNVERIFIED | |
| B5 | PlayerRemoving release | R3 PASS; not rerun in R4 | R3 closeout remains the evidence source |
| B6 | Server B read-only GetAsync sees Server A's active-session PlaceId/JobId and exact R4 marker | UNVERIFIED | Must not use StartSessionAsync |
| B7 | Shutdown OnLastSave + OnAfterSave confirmation + fresh-server marker readback | UNVERIFIED | Ordinary PlayerRemoving is not a substitute |
| B10 | Exact R4 owner key removed and uncached absence readback | UNVERIFIED | No manual key deletion |

## Required live records

- Server A JobId:
- Server B JobId:
- Published PlaceVersion:
- B6 read-only observer log:
- B7 Shutdown OnLastSave log:
- B7 OnAfterSave confirmation:
- Fresh-server B4/B7 readback:
- B10 exact-key removal and uncached absence readback:
- Any errors, timeouts, retries, or unexpected accounts:

## Cleanup boundary

Only P0B_R4_Player_1692466097 in P0_PlayerProfiles_BatchB_20261218_R4 may be removed by this run. Do not touch R2, R3, production stores, or any other key. The probe performs B10 after the owner leaves following a verified rejoin. Do not manually delete the key.

## Current verdict

R4 live execution has not started. All R4 live checks remain UNVERIFIED. Candidate compile and Studio/MOCK evidence are recorded separately in [[Batch B R4 Candidate Verification 2026-12-18]].
