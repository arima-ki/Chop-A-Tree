---
title: Batch B R4 shutdown-aware review and MOCK verification — 2026-12-19
tags: [session-log, phase0, batch-b, r4, lifecycle, mock, handoff]
created: 2026-12-19
status: CANDIDATE REWORKED AND MOCK VERIFIED — OWNER LIVE-TEST GATE
---

# Batch B R4 shutdown-aware review and MOCK verification — 2026-12-19

## Outcome

The paused R4 candidate was reviewed and its test-only profile-preservation bypass was removed. A narrower shutdown-aware PlayerRemoving path is now in the isolated test place's Rustudio Edit DataModel. All five changed scripts compile and the final targeted Studio/Mock Data suite reports **52 PASS / 0 FAIL / 4 LIVE-ONLY SKIP**.

**This is not an R4 live pass.** The edited candidate remains unsaved at displayed PlaceVersion 57. Version 57 is the previous published baseline; today's edits are not in that publication. No R4 key was accessed; no production place/profile was touched.

## Starting state and changes

- Target: isolated `ChopATree_Phase0_Test`, PlaceId `122381743902063`, UniverseId `10787052135`.
- Start: v57, Edit, 1,334 instances, `unsaved_changes=false`. End: v57, Edit, 1,334 instances, `unsaved_changes=true`.
- Removed `PreserveProfileForShutdownTest`, the owner-only preservation setter and the branch that skipped EndSession after departure.
- Data now waits one Heartbeat in `releaseAfterPlayerRemoving` and then invokes the normal release path. It calls `profile:EndSession()` unless `ProfileStore.IsClosing` is true.
- Main and Probe no longer require the special config flag. B3 reports B7 READY; B6 stays read-only `ProfileStore:GetAsync`.
- DataTests verifies normal departure and simulated shutdown state beginning during the Heartbeat handoff.
- Five exact current scripts are archived in [[03 Development/01 Phase 0 - Foundation/06 Source Snapshots/Batch B/R4 Candidate 2026-12-19 Shutdown-Aware Release/README|R4 shutdown-aware source snapshot]].

## Lifecycle reasoning and limitation

Vendored ProfileStore tracks active profiles in AutoSaveList. Its BindToClose callback sets `ProfileStore.IsClosing=true`, snapshots active profiles, saves each with reason `Shutdown`, and waits for those saves. Shutdown writes emit `OnLastSave("Shutdown")` before the final write and `OnAfterSave` after the result.

The one-Heartbeat handoff is intended to give ProfileStore's callback a chance to set IsClosing before the PlayerRemoving cleanup decides whether to call Manual EndSession. This is **a timing mitigation, not a deterministic ordering guarantee**. Current Roblox documentation says PlayerRemoving fires just before a Player is removed and multiple BindToClose callbacks run in parallel; it does not promise ordering between the PlayerRemoving handler and ProfileStore's BindToClose callback. Live B7 remains necessary.

References:
- https://create.roblox.com/docs/reference/engine/classes/Players
- https://create.roblox.com/docs/reference/engine/classes/DataModel
- https://create.roblox.com/docs/reference/engine/enums/PlayerExitReason

B7 requires live `OnLastSave("Shutdown")`, marker confirmation through `OnAfterSave`, and fresh-server readback.

## Verification

**Compiler:** Config (2 functions), Data (29), Main (1), Probe (30), DataTests (34) all returned `ok=true`: **5/5 PASS**.

**Studio Play / ProfileStore.Mock only:** pre-test assertions required Studio true, `UseLiveStoreInStudio=false`, ProfileStore `DataStoreState="NoAccess"`, and `storeIsMock()=true`.

- **52 PASS / 0 FAIL / 4 LIVE-ONLY SKIP**
- Output seq185: ordinary PlayerRemoving handoff then Manual EndSession passed.
- Output seq186: simulated shutdown begins during handoff; Data/Trove clear without Manual EndSession.
- Output seq218/219: module and suite summaries 52/0/4.

Skipped: actual cross-server held-profile contention; persistence across a real server restart; real DataStore failures/throttling/retries; actual ProfileStore BindToClose shutdown. They remain SKIP, not PASS.

## Rustudio client-context anomaly

Fresh Play emitted `[Client] [Loader] Data.init failed: DataStore can't be accessed from client` (Output seq142; stack seq144–146) with an older local source-bundle path. The inspected client hierarchy exposed no project LocalScript or replicated ServerScriptService code; Edit DataModel contained zero LocalScripts. This remains an unresolved Rustudio Play/source-context anomaly. Do not weaken server/client boundaries or add client DataStore calls to mask it; recheck using a clean/current Rustudio context or published client. Server Main's Studio refusal (seq147) is expected.

## Safety and unfinished work

No R4 B1/B2/B3/B4/B6/B7/B10 live run. No R2/R3/R4 key was read, written, deleted or recreated. No R4 live join/B10 cleanup, production profile/place, purchase, receipt, analytics, Robux or visual-asset action occurred. Main PlaceId `99568640958553` was not opened or changed. No cloud save or publication of today's candidate occurred.

| Area | State |
|---|---|
| Candidate code | Implemented in Rustudio Edit DataModel only |
| Compiler | PASS 5/5 |
| Studio/Mock Data suite | PASS 52 / FAIL 0 / SKIP 4 |
| Published test place | Existing v57; does not contain today's unsaved edits |
| Candidate save/publication | NOT DONE |
| R4 live checks | NOT RUN — UNVERIFIED |
| Client-labelled Data.init error | UNRESOLVED |
| PlayerRemoving/BindToClose ordering | Candidate mitigation; LIVE UNVERIFIED |

## Owner gate

The next owner decision is whether to approve: (1) saving this isolated candidate and verifying reopened source; (2) publishing it as the next test-place version (expected v58, but verify actual result); and (3) executing the one-use R4 sequence using the documented namespace/key/marker, owner/observer accounts, B6 read-only observation, controlled server-management shutdown for B7, fresh-server readback and B10 cleanup of only the exact owner key after evidence is secured. If a single-use run is inconclusive and consumes/cleans its key, a retry requires a new namespace/marker and separate approval.
