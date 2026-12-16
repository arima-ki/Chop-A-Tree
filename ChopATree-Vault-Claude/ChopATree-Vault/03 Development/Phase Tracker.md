---
title: Phase Tracker
tags:
  - development
  - phases
  - status
created: 2026-12-12
updated: 2026-12-16
---

# Phase Tracker

> [!important] Current authority
> [[Nugget Concept Master Guide]] v1.0 is the design authority. This tracker records implementation and verification only. Phase 0 is **Accepted for progression**, not **Fully accepted**. The five original acceptance criteria are not all proven by live evidence.

## Current verified status

- Historical full Studio regression: **161 passed, 0 failed, 11 LIVE-ONLY skipped**.
- Batch A (2026-12-15): **PASS WITH EVIDENCE LIMITATIONS**. T2, T3a, T3b outcome, require/init failure handling, restoration and final boot were observed in the isolated test place. T3b procedure is PARTIAL; network type and numeric RTT are UNVERIFIED; final A1/A5 live smoke was owner-reported without a screenshot, with Studio corroboration.
- Batch B Studio preflight: **PASS**. H0–H14 fake-store suite 15/15 PASS, 0 FAIL; actual Player Studio Mock load/save callback/PlayerRemoving lifecycle PASS; guarded Main Studio refusal PASS; Main, Probe, Data and Config compile PASS.
- Batch B live execution: **NOT RUN / UNVERIFIED**. No live profile load, marker write, fresh-server rejoin, PlayerRemoving release observation, or key deletion has occurred.
- Owner reports isolated test-place version 45 was both saved and published. This is **OWNER-REPORTED**; current Published version and live server PlaceVersion/PlaceId/UniverseId/JobId are not independently verified.
- Rustudio was disconnected/backgrounded at the latest inspection attempt. Current Studio session mode, unsaved state, and whether an old Play session remains active are **UNVERIFIED**.

## Phase 0 acceptance criteria

| Criterion | Evidence | Status |
|---|---|---|
| Bad remotes rejected | Batch A evidence with T3b procedure, network type/RTT and A1/A5 limitations | PARTIAL |
| Profile saves and loads | MOCK/STUDIO only; Batch B live B2/B3 not run | PARTIAL |
| Second server cannot load held profile | Earlier runs did not establish a competing second-server attempt; B6 excluded | UNVERIFIED |
| Analytics test event logs | Studio wrapper evidence; Creator Hub delivery not verified | PARTIAL |
| Receipt idempotency | Fake-environment evidence; no real receipt delivery/retry | PARTIAL |

The original Phase 0 exit condition remains unmet. Studio or MOCK evidence does not prove LIVE behavior.

## Batch B — approved isolated live scope

**Approval recorded 2026-12-16:** B1–B5 + B10 only, in the isolated test place, with two publications to that place only.

| Item | Exact value |
|---|---|
| Place | ChopATree_Phase0_Test |
| PlaceId | 122381743902063 |
| UniverseId | 10787052135 |
| Owner UserId | 1692466097 |
| DataStore | P0_PlayerProfiles_BatchB_20261215 |
| Key prefix | P0B_Player_ |
| Exact owner key | P0B_Player_1692466097 |
| Profile version | 1 |
| Run marker | P0B-20261216-R1 (single-use) |
| Studio live-store flag | false; Studio uses ProfileStore.Mock |

**Sequence**
1. B1 validate exact place, universe, namespace and live configuration.
2. B2 load only the owner's profile.
3. B3 write one marker and require exact Data.saveConfirmed evidence tied to runId/place/universe/first JobId.
4. B5 owner leaves; wait for first server's PASS confirming PlayerRemoving cleanup and raw MetaData.ActiveSession == nil.
5. B4 owner rejoins on a fresh server; verify the same marker on a different JobId.
6. B10 after rejoin: release the second session, remove only the exact owner key, and verify absence with uncached readback.

The run marker must never be reused after any deployment/join attempt. Any retry needs a new run marker and newly reviewed guarded build. No automatic retries.

**Stop conditions:** wrong environment/namespace, unexpected marker, non-owner profile load, ambiguous profile/session, unconfirmed save, unexpected DataStore response, shutdown during release verification, or unconfirmed deletion. If deletion is not confirmed, retain and document the exact key; never claim cleanup PASS.

**Explicit exclusions:** B6 observer/second account, B7 controlled shutdown, B9 deliberate live request flooding, production place/data, other player profiles, purchases, receipts, Robux, analytics delivery and gameplay changes. Batches C and D remain separately gated.

## Batch B source and rollback evidence

- PR #15 merged: 7079beda9c15137d7d4068190ea44ecef7dc2e24.
- PR #16 merged: 2a5e80d50b738312fcdc61f0477321b8fa3e3e27.
- PR #17 merged: b882eb216069213409f4e32a9358640bfc91c797.
- Guarded temporary Main and server-only probe are archived in this vault. Main starts only Data and the probe, and refuses Studio, wrong place/universe, wrong namespace/config, or configured observer mode.
- Data/Config rollback sources were compared against historical isolated test-place version 33 and match; original Main is the 11-line Tier A + Tier B boot.
- Version 45 backup and user-reported publication are not a substitute for live server metadata verification.

## Remaining scheduled work

| Work | Status / gate |
|---|---|
| F2 rate-limit strike-policy code change | SCHEDULED, not implemented |
| Batch B B1–B5 + B10 | Approved; live execution UNVERIFIED |
| Batch C analytics delivery/budget | Separate batch; before Phase 2 exit |
| Batch D receipt delivery/retry | Separate approval and isolated test product; before Phase 3 exit |
| Final Phase 0 report | After live evidence is collected |

## Phase 1 acceptance (later)

- [ ] 8-tester playtest passes the kill criteria in the Master Guide.
- [ ] 30 FPS on Infinix Smart 9.
- [ ] No duplicated stumps.
- [ ] Server authority, multi-client behavior, save/load round trip and mobile controls verified.

## Definition of done

Works on PC and phone; 2+ clients where replication is involved; server authority and validated/rate-limited remotes; save/load round trip; clear feedback; ten minutes on Infinix Smart 9 without FPS decay or memory growth; analytics added; all tunable numbers in Config; no duplicate system.

## Release checklist

Smoke test · regression list · multi-client test · low-end phone test · save/load round trip · purchase test (only when separately approved) · Error Report check one hour after publish.

## Next action

Reconnect Rustudio and inspect the active session before any Studio operation. Independently verify the currently published isolated test-place version and actual live server metadata. Only then execute the already-approved B1–B5 + B10 sequence. Never open or publish the production place.
