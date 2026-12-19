---
title: Batch B R4 Candidate Verification
tags: [development, phase0, batch-b, mock, studio, verification, r4]
created: 2026-12-18
status: PARTIAL — SHUTDOWN-AWARE CANDIDATE REWORKED; 52 MOCK/STUDIO PASS; LIVE B6/B7 NOT RUN
---

# Batch B R4 candidate verification

## Verdict

**PARTIAL.** The R4 candidate source compiles and its targeted Data MOCK/STUDIO suite passes. This does not prove live cross-server observation, real server shutdown, real DataStore persistence, or published integration.

## Rustudio target and state

- Target: isolated ChopATree_Phase0_Test, PlaceId 122381743902063, UniverseId 10787052135.
- Published baseline at inspection: PlaceVersion 55.
- Active Edit DataModel: 1,334 instances, unsaved_changes=true.
- Candidate guard: MINIMUM_PLACE_VERSION=56; therefore the currently published v55 must not start the R4 probe.
- A local candidate backup was saved at:
  /data/user/0/io.github.rippelz.rustudio/files/imports/ChopATree_Phase0_Test_R4_B6B7_Candidate_Final_20261218.rbxl
  (247,459 bytes; 1,334 instances). This is a local backup, not a cloud save or published version.

## Changes

1. Config now uses the separate R4 DataStore and prefix, owner ID 1692466097, and observer ID 1673651023.
2. Main is guarded for the exact isolated place/universe, R4 namespace, owner/observer IDs, and PlaceVersion 56 or later. It starts only the existing Data module and server-only Batch B probe.
3. Data has a test-only active Profile accessor and a Studio-only Mock exception. The exception applies only when Studio is active and UseLiveStoreInStudio=false; live place/universe and identity guards remain strict.
4. The B6 observer path uses ProfileStore GetAsync only, with exact marker/session JobId matching and a 30-second observer watchdog. No competing StartSessionAsync path is present in B6.
5. The B7 hook observes OnLastSave("Shutdown"), writes the R4 shutdown marker into the isolated test profile, and confirms the saved snapshot through OnAfterSave. A fresh-server readback is required for B7 PASS.
6. DataTests now verifies the active Profile accessor, no-profile observer admission, and read-only ProfileStore GetAsync while a profile remains held.

No ProfileStore library code was changed. No gameplay, economy, receipts, analytics, or production code was changed.

## Compile evidence

| Source | Result |
|---|---|
| ReplicatedStorage.Shared.Config | PASS |
| ServerScriptService.Server.Data | PASS |
| ServerScriptService.Server.Main | PASS |
| ServerScriptService.Server.Phase0BatchBProbe | PASS |
| ServerScriptService.Server.Tests.DataTests | PASS |
| ServerScriptService.Server.Packages.ProfileStore (unchanged dependency) | PASS |

**6/6 compile checks PASS.**

## Targeted Data MOCK/STUDIO test

The targeted server-side DataTests run used the in-memory ProfileStore.Mock. It asserted Data._test.storeIsMock()==true and ProfileStore.DataStoreState=="NoAccess"; no live DataStore was used.

- **50 PASS**
- **0 FAIL**
- **4 LIVE-ONLY SKIP**

Newly relevant assertions that passed:
- Data._test.getProfile returns the active owner Profile.
- The designated observer is admitted without a profile, Trove, or StartSessionAsync call.
- ProfileStore GetAsync returns a read-only view while the owner profile remains held.
- The existing duplicate-session test still rejects a second session start while the first is held.

The four expected LIVE-ONLY skips remain: cross-server held-profile contention, real server-restart persistence, real DataStore failure/throttling, and shutdown release.

## Evidence limitations and unrelated Output finding

- B6 has not been executed in two live servers.
- B7 has not been executed through a real server shutdown.
- B4 and B10 have not been executed with the R4 namespace.
- The 30-second B6 watchdog bounds the probe's wait. If ProfileStore GetAsync has entered its internal retry loop, one read-only background call may remain pending until it returns or the server closes. It performs no session acquisition or write.
- An initial broad manual harness attempt was not accepted as a full Phase 0 suite result: the Studio Main guard prevented the normal service boot, while the manual harness started only Data and did not start Net, Analytics, or ReceiptService. The unrelated module failures from that incomplete harness are not counted as R4 failures or passes.
- Studio Output also contained "[Client] [Loader] Data.init failed: DataStore can't be accessed from client". The source of that client-side call was not traced in this R4 task; it is not attributed to the server-only R4 probe and remains a separate investigation item.
- No real DataStore access, live key creation/read/write/delete, cloud save, publish, purchase, receipt, Robux spend, or main-place change occurred.

## Next owner action

Review the candidate plan and source snapshot PR. Then, if approved, save and publish the active isolated test-place Edit DataModel as PlaceVersion 56 or later and perform the R4 two-server B6 / controlled-shutdown B7 sequence. Do not publish the main experience.


---

## 2026-12-18 follow-up — current Rustudio source delta at pause

This addendum supersedes neither the baseline R4 candidate record above nor its historical test result. It records a later current-editor delta captured after the initial candidate snapshot.

### Current source state

The five actual Rustudio Edit DataModel scripts were exported to [[03 Development/01 Phase 0 - Foundation/06 Source Snapshots/Batch B/R4 Paused Candidate 2026-12-18/README|R4 Paused Candidate source manifest]]. They contain later edits beyond the original `R4 Candidate` baseline, including the B7 deferred-release path in `Data.release` and a new MOCK assertion in DataTests. At capture, Rustudio reported Edit mode, 1,334 instances, PlaceVersion 55, and `unsaved_changes=true`. Output included a prior cloud-save line, but the final saved version and inclusion of these exact edits are not confirmed.

### Follow-up checks

| Check | Follow-up result |
|---|---|
| Current Config | Compiler `ok=true` |
| Current Data | Compiler `ok=true` |
| Current Main | Compiler `ok=true` |
| Current Phase0BatchBProbe | Compiler `ok=true` |
| Current DataTests | Compiler `ok=true` |
| Current Data module output | 50 PASS / 0 FAIL / 4 LIVE-ONLY SKIP |
| New R4 deferred-release assertion | **UNVERIFIED individually** — no matching assertion PASS line was found in inspected Output |
| R4 B6/B7 live execution | NOT RUN |
| R4 final save/publish | NOT CONFIRMED |

### Plan deviation requiring review

The current `Data.release` path conditionally skips `profile:EndSession()` for the configured owner when the test-only shutdown-preserve flag is armed. The original R4 plan states that it would not change the shared Data PlayerRemoving release lifecycle. This current candidate edit is therefore a deviation. Review it before any save, publish, or live execution; do not adopt it into main or production by implication.

### Evidence boundary

The B6 observer still uses only bounded read-only `ProfileStore:GetAsync` and does not attempt a competing `StartSessionAsync`. This follows the written R4 scope, which excludes a competing acquisition attempt because ProfileStore's force-load path could progress toward takeover. B6 can only be credited for the planned read-only active-session observation, not for proving denial of a second-server takeover attempt.

The ProfileStore source review confirmed that active profiles remain in its internal AutoSaveList until ended, and its BindToClose handler attempts the shutdown save for those active profiles. This is design/source inspection, not proof of a successful live shutdown or persistence result.

See the complete [[06 Session Log/Batch B2 R4 Preparation and Pause 2026-12-18|pause and resume checkpoint]].


---

## 2026-12-19 follow-up — shutdown-aware release rework and fresh Mock evidence

This addendum updates only the current candidate status; historical source/test results above remain intact.

- Rustudio target: isolated PlaceId `122381743902063`, UniverseId `10787052135`. Published baseline v57. Current Edit DataModel: 1,334 instances, Edit mode, `unsaved_changes=true`; today's edits were not saved or published.
- Removed `PreserveProfileForShutdownTest`, its owner-only setter, and the release branch that held a profile open after owner departure. PlayerRemoving now waits one Heartbeat, then the normal release checks `ProfileStore.IsClosing`: ordinary departure ends the session, while an already-closing ProfileStore retains the final save path.
- Updated B3 messaging to report B7 READY without arming a bypass. B6 remains read-only GetAsync.
- Fresh compiler: **5/5 PASS** (Config, Data, Main, Probe, DataTests).
- Studio/Mock Data suite: **52 PASS / 0 FAIL / 4 LIVE-ONLY SKIP**. Pre-test assertions confirmed Studio, `UseLiveStoreInStudio=false`, `DataStoreState="NoAccess"`, and `storeIsMock()=true`. Output seq185/186 are lifecycle regression PASS lines; seq218/219 are suite summaries.
- Roblox docs do not guarantee callback ordering between PlayerRemoving and BindToClose; the one-Heartbeat handoff is a candidate mitigation, not a deterministic guarantee. Live B7 remains unverified.
- Rustudio Play still logged a client-labelled Data.init/DataStore access error with an older source path. The inspected hierarchy had no project LocalScript/client caller. Keep this as an unresolved Rustudio source-context anomaly.
- No R4 live checks or key operations; no production place/data changes. Current candidate is unsaved/unpublished. Full session log: [[06 Session Log/Batch B R4 Shutdown-Aware Review and MOCK Verification 2026-12-19|R4 shutdown-aware review and Mock verification]]; source archive: [[03 Development/01 Phase 0 - Foundation/06 Source Snapshots/Batch B/R4 Candidate 2026-12-19 Shutdown-Aware Release/README|R4 shutdown-aware source snapshot]].
