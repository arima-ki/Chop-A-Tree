---
title: AI Start Here
tags: [process, ai, handoff]
created: 2026-12-13
updated: 2026-12-16
---

# AI Start Here — Chop A Tree

Mandatory entry point for every AI account. This is navigation, not a replacement for source documents.

## Authority and roles

- Owner is project director and final authority.
- [[Nugget Concept Master Guide]] v1.0 is the current design authority; the v0.3 PDF and older v0.3 tabs are historical references where they conflict.
- The old Encyclopedia is now the **Index** (Tree Index and Pet Index, D32 to D34, 2026-12-17). Pets stay DEFERRED; undecided pet items are OPEN in the Master Guide, section 12.5.
- ChatGPT is the active implementation/operator and verification lead for Rustudio, GitHub, testing and project records.
- Claude accounts provide separate documentation, architecture and independent QA/code-review work. Do not edit the same files or Studio place concurrently.
- One active writer per task. Only one AI edits the live Rustudio place at a time.

## Current implementation status (2026-12-16)

- Production place: ChopATree, PlaceId `99568640958553`, UniverseId `10781856284`. Do not open or publish it without a specific approved task.
- Isolated Phase 0 test place: PlaceId `122381743902063`, UniverseId `10787052135`.
- Owner operates through Rustudio on Android.
- Historical Phase 0 Studio regression: **161 passed, 0 failed, 11 LIVE-ONLY skipped**.
- Batch A: **PASS WITH EVIDENCE LIMITATIONS**. T3b procedure PARTIAL; network type/numeric RTT UNVERIFIED; final A1/A5 live smoke owner-reported without screenshot, with Studio corroboration.
- Batch B Studio preflight: **PASS** (fake-store 15/15; actual Player Studio Mock lifecycle; guarded Main Studio refusal; relevant scripts compile).
- Batch B live: **NOT RUN / UNVERIFIED**. No live profile load, marker write, fresh-server rejoin, release check or key deletion.
- Rustudio Output seq56 records a Publish event for version 45. The corrected R2 guarded build with a minimum version guard is saved as version 47 (Output seq112) but not yet published. Verify the current Published version and actual live server metadata before any profile operation.
- Latest Rustudio inspection returned disconnected/backgrounded; mode, dirty state and any remaining Play session are UNVERIFIED.

## Approved Batch B boundary

Owner approval dated 2026-12-16 covers only B1–B5 + B10 in the isolated test place, with two publications to that place only and cleanup of only `P0B_Player_1692466097` in `P0_PlayerProfiles_BatchB_20261215`.

- Owner UserId: `1692466097`
- Prefix: `P0B_Player_`
- Run marker: `P0B-20261216-R2`, single-use (R1 conservatively retired during the probe correction; no live owner join or DataStore operation occurred)
- Studio live-store flag remains false; Studio must use ProfileStore.Mock.

B6 observer, B7 shutdown, B9 live request flooding, production place/data, other profiles, purchases, receipts, Robux, analytics delivery and gameplay are excluded. Batches C and D remain separately gated. See [[03 Development/Phase0-Batch-B-Live-Approval-Scope-2026-12-16]].

## Mandatory read order

1. [[Working Agreement]]
2. [[Operating Rules]] and [[Engineering Standards]]
3. [[Nugget Concept Master Guide]]
4. [[Decisions]] and [[Conflicts and Superseded]]
5. [[Phase Tracker]] and [[Dev Log]]
6. Relevant system notes and [[Script Registry]]
7. [[Technical Debt Register]]

## Non-negotiable rules

- Inspect current code and runtime before changing them.
- Documentation is not proof of implementation; compilation is not runtime proof; MOCK/STUDIO is not LIVE.
- Report PASS / FAIL / PARTIAL / SKIP / UNVERIFIED and label MOCK / STUDIO / LIVE.
- Keep gameplay, economy, inventory, receipts and persistence server-authoritative.
- Validate every client request; prioritize mobile performance.
- Never access production DataStores or production player profiles for testing.
- Never expand the approved Batch B boundary or spend Robux / test purchases under this approval.
- Stop writes immediately if Rustudio/Team Create disconnects or synchronization is ambiguous.
- Preserve historical findings and rollback archives; never fabricate hashes, logs, paths or test results.

## Immediate work

1. Reconnect Rustudio and inspect session state before any Studio action.
2. Independently verify the currently published isolated test-place version and live server PlaceVersion, PlaceId, UniverseId, JobId and exact configuration.
3. If all guards match, execute only the approved Batch B sequence and stop on any ambiguity.
4. After verified B10, restore exact version-33 Data/Config and original Main, remove the temporary probe, verify rollback and publish the restored isolated test place as the second approved publication.
5. Keep all excluded tests and production work out of this batch.

## Latest Batch B preflight update (2026-12-16)

- Main and probe both enforce minimum `game.PlaceVersion >= 46`, preventing the old version-45 publication with retired R1 code from starting the owner profile flow.
- Current corrected R2 guarded build: saved version 47, 195 instances, `unsaved_changes=false`; local backup confirmed. Version 45 remains the last observed Publish event; version 47 is not published.
- Main/Probe compile PASS; Studio Run guard PASS. Live Batch B remains NOT RUN / UNVERIFIED. No DataStore request or profile operation has occurred.
