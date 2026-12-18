---
title: Batch B R3 Candidate Verification — 2026-12-17
tags: [development, phase0, batch-b, r3, mock, evidence]
created: 2026-12-17
status: MOCK/STUDIO PASS — LIVE NOT RUN
---

# Batch B R3 Candidate Verification — 2026-12-17

## Verdict

**R3 candidate source compile: PASS. Studio fake-store harness: 16/16 PASS, 0 FAIL. Environment: MOCK/STUDIO. Live Batch B R3: NOT RUN.**

This record documents only the R3 candidate hardening and fake-store verification described in the 2026-12-17 Dev Log. It does not certify live DataStore behavior or complete Batch B.

## Candidate identity

- DataStore namespace: `P0_PlayerProfiles_BatchB_20261216_R3`
- Key prefix: `P0B_R3_Player_`
- Exact owner-key pattern: `P0B_R3_Player_<UserId>`
- Run marker: `P0B-20261216-R3`
- This namespace is separate from R2's `P0_PlayerProfiles_BatchB_20261215` / `P0B_Player_` namespace.

## Compile verification

| Candidate | Result | Compiler report |
|---|---|---|
| Probe | PASS | 27 functions; 1,528 instructions |
| Data | PASS | 25 functions; 1,095 instructions |
| Config | PASS | 2 functions; 142 instructions |
| Main | PASS | 1 function; 129 instructions |
| Fake-store harness | PASS | 51 functions; 2,152 instructions |

All compile results were returned by Roblox Studio's Luau compiler. Compilation is not runtime or live DataStore evidence.

## Fake-store result

**H0–H15: 16/16 PASS, 0 FAIL.** The harness used the isolated Studio test environment and an injected fake store. The run reported `storeRestored=true` and `liveStoreInStudio=false`; Studio Output sequence 35 recorded the summary.

H0–H14 cover the established fake-store profile lifecycle, migration, failure, session-loss, release and save-confirmation cases. H15 exercises the keepalive identity test seam, including valid identity, nil-disabled behavior and owner/observer overlap rejection. The H15 export test seam was added in the separate one-line helper-export correction recorded in Dev Log / PR #25.

## Restoration and resulting Studio state

- After the harness run, the original R2 Config, Data and Phase0BatchBProbe sources were restored to the Edit DataModel.
- No R3 source was left installed in Studio.
- Studio Save succeeded; final readback recorded Edit mode, saved place version 48 and `unsaved_changes=false`.
- No Publish was performed.

## Not tested / not authorized

- No R3 live DataStore request or player-profile load/save occurred.
- No R3 owner join/rejoin, fresh-server verification, key cleanup, or server-release operation occurred.
- No observer/keepalive account was configured; `ObserverUserId` remains nil and B6 remains excluded.
- No production edit, purchase, receipt, Robux spend or production DataStore operation occurred.
- The R2 single-use authorization does not authorize R3. A renewed, exact owner-approved R3 scope is required before any live action or publication.

## Related records

- [[03 Development/01 Phase 0 - Foundation/03 Batch B - Player Data and Sessions/00 Batch B Overview]]
- [[03 Development/01 Phase 0 - Foundation/00 Phase 0 Overview]]
- [[Dev Log]] — chronological source of the recorded compile, harness, restoration and saved-state observations.
- [[03 Development/01 Phase 0 - Foundation/06 Source Snapshots/Phase 0 Source Snapshots Index]] — location of the R3 candidate source snapshots.

## 2026-12-18 — R3 version-54 integration review

This is a separate verification record for the R3 build integrated into the latest saved Phase 0 test place. It does not replace the 2026-12-17 16/16 fake-store harness result; that earlier result applies to the original R3 candidate source. The version-54 integration was adapted to the current version-53 Phase 1 foundation candidate and retained its profile schema version 2.

### Implementation

- Opened the latest cloud version 53 after detecting that version 48 was stale. Preserved the version-53 pre-R3 state and the version-48 R2 restoration state as separate local backups.
- Changed only the test-place Data configuration to the dedicated R3 namespace `P0_PlayerProfiles_BatchB_20261216_R3` and prefix `P0B_R3_Player_`; retained `ProfileVersion = 2`.
- Added the R3 Batch B gate to `Server.Data.loadProfile` before Trove creation and before `StartSessionAsync`. UserId `1673651023` returns through the no-profile keepalive path; all other non-owner accounts are rejected.
- Replaced `Server.Main` with the guarded R3 boot, which starts only Data and the server-only Batch B probe. Added `Server.Phase0BatchBProbe` with the R3 marker and fail-closed B5/B10 checks.
- `Server.Phase0Tests.Disabled = true`; `Players.MaxPlayers = 6`. No client remotes are involved in this boot.

### Verification evidence

| Check | Result | Evidence / limit |
|---|---|---|
| Config, Data, Main and Probe compilation | PASS | Rustudio Luau bytecode compilation |
| Other relevant modules (Loader, Trove, ProfileStore, Net, Analytics, PlotService, Phase0Tests) | PASS | Rustudio Luau bytecode compilation; 11 relevant scripts/modules compiled in total |
| Keepalive identity and no-profile path | PASS | 20 targeted MOCK assertions; keepalive has no profile/Trove and caused zero `StartSessionAsync` calls |
| Unlisted account rejection | PASS | MOCK fake-player load; kicked before Trove/profile-store use |
| Owner/keepalive overlap guard | PASS | MOCK helper assertion |
| Studio live-start guard | PASS | Guard condition evaluated in Studio; it blocks live boot |
| Save to Roblox | PASS | Output confirmed save; latest cloud version reopened as version 54, 1,334 instances, `unsaved_changes=false` |
| Publish | NOT DONE | Version 54 is saved but not published; Rustudio integration has no working Publish action |
| R3 live DataStore, B1–B5, B10 | NOT RUN | No live player profile load, R3 marker write, session-release probe, rejoin or cleanup occurred |

The exact version-54 source snapshots are stored in `06 Source Snapshots/Batch B/R3 v54 Saved Build/` (Config, Data, Main and Probe). Local backups were saved at:

- `/data/user/0/io.github.rippelz.rustudio/files/imports/ChopATree_Phase1_FoundationAudit_v53_Pre_R3_Backup_20261218.rbxl`
- `/data/user/0/io.github.rippelz.rustudio/files/imports/ChopATree_Phase0_Test_v48_R2_Restore_Pre_R3_Backup_20261218.rbxl`
- `/data/user/0/io.github.rippelz.rustudio/files/imports/ChopATree_Phase0_Test_v53_R3_KeepAlive_1673651023_PrePublish_20261218.rbxl`

### Remaining work

Manual publication of version 54 to the isolated test place is still required. After verifying the published version, execute the approved B1–B5 + B10 sequence exactly as recorded in [[Phase0 BatchB Approval Scope]]. The keepalive must remain in Server A until B5 PASS, then join Server B and remain there until B10 PASS. Do not reuse R2 or R3 markers after an owner join/test attempt, and do not touch the R2 key.


## Subsequent live execution update — 2026-12-18

This file remains the historical **MOCK/STUDIO candidate verification** record. Its earlier “Remaining work” section accurately described the state when this candidate report was written; it is not the current R3 live status.

The integrated R3 source snapshot was saved as v54 and then published/tested in isolated test-place **PlaceVersion 55**. The separately recorded live run completed B1–B5 and B10. See [[05 R3 Live Evidence and Closeout/Batch B R3 Live Evidence and Closeout 2026-12-18]] for the live outcomes, evidence provenance, JobIds, and limitations. The 16/16 H0–H15 fake-store result remains MOCK/STUDIO evidence and is not being reclassified as LIVE evidence.
