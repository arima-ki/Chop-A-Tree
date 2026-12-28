---
title: Phase 0 Batch B live approval scope
tags:
  - development
  - phase0
  - persistence
  - approval
created: 2026-12-16
status: APPROVED — B1–B5 + B10 only (owner approval recorded 2026-12-16)
---

# Phase 0 Batch B — approved live scope

This document records the bounded Batch B live test scope explicitly approved by the owner in ChatGPT on 2026-12-16. The approval covers only B1–B5 and B10 in the isolated Phase 0 test place.

## Target and exact identifiers

| Item | Exact value |
|---|---|
| Experience | ChopATree_Phase0_Test |
| Place ID | 122381743902063 |
| Universe ID | 10787052135 |
| Owner profile subject | Roblox UserId 1692466097 |
| DataStore | P0_PlayerProfiles_BatchB_20261215 |
| Key prefix | P0B_Player_ |
| Exact owner key | P0B_Player_1692466097 |
| Run marker | P0B-20261216-R2 (single-use replacement) |
| Studio live-store flag | false; Studio must use ProfileStore.Mock |

**Run marker is single-use.** It may only identify this one authorized execution. Do not reuse it after the first owner join/test attempt, even if cleanup succeeds. Publishing a guarded build without an owner join does not consume the marker. Any retry after a join/test attempt must use a new marker, update the probe and this record, and must not treat a retained marker from an earlier run as evidence for the new run. R1 was conservatively retired during the probe correction; no live owner join or DataStore operation occurred. R2 is the replacement marker for the next single authorized execution.

Only the isolated test place is in scope. Production places, production DataStores, other players' profiles, receipts, purchases, Robux, analytics delivery, and gameplay are excluded.

## Exact live checks included

- B1 — Verify exact place, universe, DataStore name, key prefix, owner ID, and live-only configuration before activation.
- B2 — On the owner's first live join, load only UserId 1692466097's profile through Server.Data.
- B3 — Write one marker to stats.phase0BatchB and require Data.saveConfirmed to confirm the exact runId, placeId, universeId, and first JobId.
- B4 — Owner leaves only after the first server has reported B5 PASS (raw `MetaData.ActiveSession == nil`). Then the owner rejoins; the same marker must load on a different JobId. Do not rejoin before B5 PASS, because that could turn the observation into a session takeover rather than a clean release.
- B5 — On the first server, confirm `PlayerRemoving` cleanup and observe the exact key's `ActiveSession == nil` before any rejoin. A different active JobId is a FAIL for clean release, not a PASS. The subsequent B4 load on a fresh JobId confirms reacquisition.
- B10 — After evidence capture and confirmation that the session is inactive, remove only P0B_Player_1692466097 from P0_PlayerProfiles_BatchB_20261215. If deletion cannot be confirmed, retain and document the one test key; never claim cleanup PASS.

B6 (second-server observer) and B7 (controlled shutdown) are explicitly excluded from this proposed batch. B6 remains disabled until a second Roblox account's exact UserId is verified and configured. B7 requires a separate controlled-restart plan and approval. B8 Studio fake-store testing is already complete; B9 is static review only, with no deliberate live request flooding.

## Required temporary test build

- Replace Main only in the isolated test place with the archived guarded Main draft.
- Add the archived server-only Batch B probe.
- Main must refuse to start in Studio or on any place/universe/namespace mismatch.
- Main starts only Data and the Batch B probe; it does not start Tier A, Tier B, Net, Analytics, or ReceiptService for this batch.
- Data.loadProfile enforces the exact place/universe and namespace, rejects every non-owner before Trove creation and profile-store calls, and preserves the optional no-profile observer bypass only when a verified distinct ObserverUserId is configured. For this batch no observer ID is configured; all non-owner accounts remain rejected.
- UseLiveStoreInStudio remains false. No Studio test may access live DataStores.
- No client remotes, client payloads, or client-supplied keys are involved.

## Publication scope

The approved batch includes two publications, both to the isolated test place only:

1. Publish the guarded temporary Batch B build after verifying the current published version and all exact source/config guards.
2. After B1–B5 and exact-key cleanup, restore original Config and Main, remove the temporary probe, verify the rollback, and publish the restored isolated test place. This second publication is part of the rollback and prevents the temporary Batch B boot from remaining the published test-place build.

Neither publication touches the production place.

## Effects and limits

The approved live operation would create or update only the exact dedicated owner key above. It will persist one test marker in that profile. The owner will join and leave the isolated test experience and rejoin on a fresh server. No other profile is to be loaded or modified.

This test is a real DataStore operation and will create persistent test data. It is not a production profile test. No Robux or purchase is involved.

## Rollback and cleanup

- Stop immediately on wrong place/universe, wrong namespace, unexpected existing marker, non-owner profile load, missing/ambiguous profile, unconfirmed save, or unexpected DataStore response.
- Do not automatically retry a failed profile acquisition or save.
- Do not run B6/B7 or any additional live checks under this approval.
- The server-only probe observes the first PlayerRemoving release using raw, read-only DataStore GetAsync with `DataStoreGetOptions.UseCache = false` on the exact profile record and checks stored ActiveSession metadata. The owner must wait for the B5 PASS log before rejoining; a changed active JobId is not treated as release. If ProfileStore enters shutdown during the observation, the check fails closed and does not attribute shutdown release to PlayerRemoving. The B10 deletion readback also bypasses local caching and is refused during shutdown. After successful fresh-server rejoin, its PlayerRemoving path confirms local Data/Trove cleanup, confirms ActiveSession is nil for the exact run marker, calls ProfileStore:RemoveAsync only for P0B_Player_1692466097, and verifies absence with raw GetAsync. Any mismatch, active session, read error, or unconfirmed removal stops cleanup; no automatic retry.
- Restore the original Data module from [[Phase0-Batch-B-Data-Rollback-Baseline-2026-12-16]], original Config from [[Phase0-Batch-B-Config-Rollback-Draft-2026-12-16]], and original 11-line Tier A + Tier B Main. The archived Config and Data sources were independently compared against historical isolated test-place version 33 and match exactly. Remove the temporary probe and verify all changed sources before the approved restored-build publication.
- Save and publish the restored isolated test place as the second, rollback publication included in this approval.
- Never open or publish the production place.

## Rollback source evidence

- Original Data baseline is archived at `09 Rollback and Recovery/Batch B/Phase0-Batch-B-Data-Rollback-Baseline-2026-12-16.luau` (215 lines). The file is byte-identical to `06 Source Snapshots/Verified Repaired Source/ServerScriptService/Server/Data.luau`; this repository-side blob comparison was repeated during the 2026-12-28 reconciliation.
- Original Config baseline is archived at `09 Rollback and Recovery/Batch B/Phase0-Batch-B-Config-Rollback-Draft-2026-12-16.luau` (85 lines). The 2026-12-16 verification record states that the reconstructed pre-Batch-B Config matched the archived file byte-for-byte after reversing only the temporary `BatchBTest` block and restoring `StoreName = PlayerData` / `KeyPrefix = Player_` in the saved Config. The archived Config compiles (2 functions, 139 instructions at optimization level 1 / 361 at O0).
- Original Main is the current unchanged 11-line Tier A + Tier B boot.
- These checks establish the archived source baselines only. Before any future rollback publication, re-read the exact active Rustudio sources and compare them against these baselines; if either differs, stop. This historical R2 approval does not authorize any new live DataStore operation or rollback publication.

## Current readiness

- Owner UserId verified: 1692466097.
- Owner guard and dedicated namespace prepared and saved to test place version 42.
- H0–H14 fake-store suite: 15/15 PASS, including regression after the observer guard change.
- Synthetic observer bypass: PASS; no real observer account configured.
- Actual Player Studio Mock lifecycle: PASS for load, confirmed save callback, and PlayerRemoving cleanup.
- Guarded Main draft: compile PASS; 1 function, 126 instructions.
- Player-profile probe draft: compile PASS; 15 functions, 878 instructions.
- Current Studio Main remains unchanged; Data is not started by normal boot.
- Current published place version is not independently verified.
- No Batch B live DataStore key has been created, read, or written.

## Approval record

**APPROVED by the owner on 2026-12-16:** exact B1–B5 + B10 scope in this document, initially including two isolated-test-place publications and exact dedicated test-key cleanup. The owner's later full-authority instruction of 2026-12-16 authorizes additional publications only to the isolated test place as needed for the corrected guarded build and final restoration. Production remains excluded. B6, B7, B9 live request flooding, production places/data, other player profiles, purchases, receipts, Robux, analytics delivery, and gameplay remain excluded. Any material scope change requires fresh approval.


## 2026-12-16 — Run marker rotation and shutdown-read correction

The first guarded publication carried `P0B-20261216-R1`, which was conservatively retired during the probe correction. No live owner join or DataStore operation occurred. The replacement marker is `P0B-20261216-R2`; publication without an owner join does not consume it, but the first owner join/test attempt does.

Static review found a shutdown race in B5/B10 session-release verification: `GetAsync` yields, so shutdown could begin after the pre-read check. The probe now re-checks `ProfileStore.IsClosing` immediately after the read returns and fails closed before interpreting `ActiveSession`. Luau compile PASS; Studio guard PASS; no live DataStore operation has occurred.


## Run-marker and publication clarification (2026-12-16)

The run marker is consumed by the first owner join/test attempt, not by a publication that occurs without an owner join. This permits publishing a corrected guarded build before the single live execution. Any owner join/test attempt consumes the marker regardless of outcome; a retry requires a new marker and new guarded build. R1 was retired conservatively during the code correction; R2 is the current marker.


## Corrected guarded build state (2026-12-16)

The version-45 Publish event is recorded in Rustudio Output seq56. After the shutdown-read fix and R2 marker rotation, the corrected guarded build was saved as version 46 (Output seq95; 195 instances; `unsaved_changes=false`). Version 46 is not yet published. Publish only this corrected build to the isolated test place, then verify the live server's exact PlaceVersion, PlaceId, UniverseId, JobId and configuration before B2/B3. No live DataStore request has occurred.


## Minimum published-version guard (2026-12-16)

Both guarded Main and the server-only Batch B probe now require `game.PlaceVersion >= 46`, in addition to the exact PlaceId, UniverseId, Studio and namespace checks. This prevents the last observed version-45 publication (which carried retired R1 code) from entering the owner-profile test flow. The corrected guarded build is saved as version 47 but is not yet published. No live DataStore operation has occurred.


## R2 execution result and R3 remediation addendum — 2026-12-16

**R2 was consumed by the first owner join and must never be reused.** Published version 47 ran in the exact test place/universe. The first JobId was `d335a768-6649-46ec-879d-1ee7775988ae`. The owner observed:
- B1 runtime identity: PASS.
- B2 owner profile load: PASS.
- B3 exact marker save confirmation: PASS.
- B5: UNVERIFIED. The owner left before capturing a B5 result; server log evidence was not recovered.
- B4 and B10: NOT TESTED.
- Exact-key cleanup: NOT CONFIRMED. Do not rejoin using R2 or delete the key without a verified inactive-session check.

### R3 remediation requirements

- Use the single-use marker `P0B-20261216-R3`; never reuse R2.
- Keep the exact same dedicated DataStore and exact owner key. No additional DataStore key or additional evidence write is planned.
- Set `stats.phase0BatchB.b3Confirmed = true` only after the initial exact `Data.saveConfirmed` callback succeeds. B5 checks this flag in the persisted profile; B4 rejects a matching marker without it. This closes the stale/unconfirmed-marker path.
- Extend the B2 bounded wait to 125 seconds, slightly beyond ProfileStore's 120-second session-start timeout.
- Check `ProfileStore.IsClosing` before and after yielding B10 removal/readback operations. Shutdown during cleanup must be UNVERIFIED, never PASS.
- Emit acceptance outcomes at Warning severity as well as ordinary Output. Roblox documents per-server Warning/Error logs in Creator Hub Server Management and notes that newly emitted logs may take around three minutes to populate. The documentation does not guarantee a retention period after server termination. Before relying on this evidence path, verify that logs for the completed first server are actually retrievable in this experience. Capture B5 before rejoining.
- Correct sequence: owner joins first server; B1–B3; owner leaves; B5 completes and is captured from the first server's Logs; only then rejoin a different JobId for B4; after B4, B10 runs when the owner leaves the second server.

### Optional no-profile keepalive

A distinct `KeepAliveUserId` path may be prepared separately from `ObserverUserId`. It must be nil by default, require a verified positive integer distinct from the owner and observer, and return before Trove creation or any ProfileStore call. It must not read the owner's profile, trigger B6, or be treated as an observer. All other non-owner accounts remain rejected. The account must be present in whichever server needs to remain alive for B5/B10. No keepalive ID is currently verified or configured.

### R3 status

- Source remediation is being prepared on branch `phase0-batch-b-r3-hardening-2026-12-16`.
- No R3 marker has been used.
- No R3 DataStore request, publish, or live server test has occurred.
- The R2 key remains a retained/unknown-cleanup test artifact until its session state and cleanup are safely verified. No automatic cleanup is authorized by this addendum.
- This addendum records R2 results and the R3 remediation plan. It does not claim R3 has passed live acceptance or that a keepalive account has been configured.


## R3 namespace isolation correction — 2026-12-16 (supersedes the initial R3 datastore/key proposal)

Static review after recording R2 found that the R2 marker remains in the original exact key and cleanup was not confirmed. The R3 probe correctly refuses to overwrite a marker whose `runId` belongs to another execution. Therefore R3 cannot safely reuse the R2 DataStore/key.

The R3 candidate is now isolated in a **new dedicated test namespace and key**:

| Item | R2 retained record | Proposed R3 |
|---|---|---|
| DataStore | `P0_PlayerProfiles_BatchB_20261215` | `P0_PlayerProfiles_BatchB_20261216_R3` |
| Key prefix | `P0B_Player_` | `P0B_R3_Player_` |
| Exact owner key | `P0B_Player_1692466097` | `P0B_R3_Player_1692466097` |
| Run marker | `P0B-20261216-R2` | `P0B-20261216-R3` |

R2's exact key remains untouched and its active-session/cleanup state is UNKNOWN. Do not rejoin R2, overwrite its marker, or remove it without a separate verified recovery/cleanup procedure.

The proposed R3 store/key are not covered by the original R2 live approval. The branch-only source uses the R3 values in Config, Main, and the server-only probe. **No live request is authorized by this source change.** Before any R3 publication or DataStore operation, the owner must explicitly approve the new exact namespace/key, the no-profile keepalive account admission (once its UserId is verified), the B1–B5 + B10 sequence, and its cleanup/retention plan. The original R2 approval remains a historical record and is not silently expanded.

This separation avoids interpreting R2 data as R3 evidence and ensures the R3 probe can preserve its fail-closed conflicting-marker rule.


## 2026-12-18 — R3 live authorization and version-54 preparation

The owner explicitly authorized isolated R3 preparation and publication in ChatGPT on 2026-12-18. This is a new authorization; it does not retroactively expand or reuse the historical R2 approval.

### Authorized identities and isolated data scope

- Test experience: `ChopATree_Phase0_Test`
- PlaceId: `122381743902063`
- UniverseId: `10787052135`
- Owner profile account: UserId `1692466097`
- Owner-designated no-profile keepalive account: UserId `1673651023`
- R3 DataStore: `P0_PlayerProfiles_BatchB_20261216_R3`
- R3 key prefix: `P0B_R3_Player_`
- Exact owner key: `P0B_R3_Player_1692466097`
- Single-use run marker: `P0B-20261216-R3`
- Approved live checks: B1–B5 and B10 only. B6/B7, production, other player profiles, purchases, receipts, analytics delivery and Robux remain excluded.

The keepalive account is admitted only to keep the isolated server alive. It receives no profile, no Trove, and no ProfileStore call. All other non-owner accounts remain rejected. B6 observer configuration remains nil.

### Saved build state at authorization checkpoint

- The cloud place was at saved version 53. Version 48 was stale; it was not forced over version 53.
- Version 53 was preserved before R3 edits. The R3 boot was integrated into version 53 while retaining profile schema version 2 and the six-player setting.
- Rustudio saved the prepared R3 build as version 54. Reopening the latest cloud version confirmed version 54, 1,334 instances, and `unsaved_changes=false`.
- Local backups: `ChopATree_Phase1_FoundationAudit_v53_Pre_R3_Backup_20261218.rbxl`, `ChopATree_Phase0_Test_v48_R2_Restore_Pre_R3_Backup_20261218.rbxl`, and `ChopATree_Phase0_Test_v53_R3_KeepAlive_1673651023_PrePublish_20261218.rbxl`.
- **Version 54 is saved, not published.** A Save event is not publication. The available Rustudio integration exposes Save but no working Publish action; publication must be completed manually in Studio and then verified against the isolated place's published version.

### Live execution sequence

1. Publish the reviewed version-54 build to the isolated Phase 0 test place. Verify the published version before any test join.
2. Owner and keepalive join the same Server A. Wait for B1 and B2/B3 PASS evidence. Do not let the owner leave before B3 is confirmed.
3. Owner leaves Server A; keepalive remains connected. Wait for and capture B5 PASS before the owner rejoins.
4. After B5 PASS, the keepalive may leave Server A. Owner rejoins into a different JobId (Server B) and waits for B4 PASS.
5. Keepalive joins Server B. Owner leaves Server B; keepalive remains until B10 PASS and evidence is captured.
6. B10 may remove only the exact R3 owner key after inactive-session verification and uncached absence readback. If any stage is FAIL or UNVERIFIED, stop and retain the key; do not retry the marker or manually delete data.

R2 remains consumed and untouched. Its retained key and unknown cleanup state are not part of R3. At this checkpoint, no R3 live DataStore request, owner profile load, marker write, B4/B5/B10 execution, or publication has occurred.


---

## 2026-12-18 — R3 live execution closeout (PlaceVersion 55)

The owner separately authorized R3 preparation/publication and the exact isolated B1–B5 + B10 sequence on 2026-12-18. The integrated source snapshots are v54; live Creator Hub evidence shows the test server ran published PlaceVersion **55**. This does not change or reuse the historical R2 run.

**R3 result: B1, B2, B3, B4, B5 and B10 PASS.** Evidence levels vary:
- B1, B4 and B10 were visually inspected in screenshots supplied in the conversation.
- B2 and B3 were owner-reported; screenshots were not retained in the repository.
- B5 was owner-reported after the PASS log appeared in Creator Hub; its screenshot was not retained in the repository.

Server A JobId: `e6ff2b2d-8441-4328-a2fa-87cb81116660`.  
Server B JobId: `099f5faa-130c-4a05-842e-8fa6d2b781b4`.  
The different JobIds establish that B4 occurred in a different live server. B5's release observation preceded the B4 rejoin.

B10 removed only `P0B_R3_Player_1692466097` from `P0_PlayerProfiles_BatchB_20261216_R3`; the server log showed raw uncached `GetAsync` readback confirming absence and reported no other key changed. The R2 key `P0B_Player_1692466097` remains untouched with its earlier cleanup status unknown.

The owner reported accidentally tapping Publish twice. PlaceVersion 55 is the version shown by the live evidence; there is no evidence that the test sequence itself ran twice. Do not infer a duplicate test run.

The R3 single-use marker is consumed. Do not reuse it, manually delete the key, or rerun the same scope. B6/B7 and all other excluded operations remain outside this approval. This sequential PlayerRemoving-release/fresh-JobId-rejoin test does not prove simultaneous second-server contention or server-shutdown release.

Detailed results and evidence qualifications: [[05 R3 Live Evidence and Closeout/Batch B R3 Live Evidence and Closeout 2026-12-18]].


## 2026-12-28 — Archived rollback baseline reconciliation

This dated note ports the source-verification clarification originally recorded in PR [#14](https://github.com/arima-ki/Chop-A-Tree/pull/14). The original PR targets two pre-reorganization file paths that no longer exist in the canonical vault; the equivalent current documents are maintained at the paths above.

- Data rollback source: 215 lines and byte-identical to the repository's Verified Repaired Source Data archive (confirmed by comparing the current Git blobs on 2026-12-28).
- Config rollback source: 85 lines. The 2026-12-16 source-verification record documents the byte-for-byte comparison against the reconstructed pre-Batch-B Config and records its compile result. This historical comparison was not re-run against a current Rustudio Edit DataModel in this reconciliation.
- Original Main remains the unchanged 11-line Tier A + Tier B boot, as recorded in the historical source evidence.
- This documentation reconciliation does not restore or publish a place, touch player data, or authorize a new live test. The historical R2 run and its data-key status remain governed by the later R2/R3/R4 evidence records.
