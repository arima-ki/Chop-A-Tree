---
title: Phase 0 Batch A — Boot and Network Live Test Plan
tags:
  - development
  - phase0
  - batch-a
  - test-plan
created: 2026-12-15
status: EXECUTED — RESTORED; EVIDENCE QUALIFIED
---

# Phase 0 Batch A — Boot and Network Live Test Plan

Date prepared: 2026-12-15 (Asia/Manila)
Repository base: `main` at `13f91fbfa79ba3e2d5cef89ab40bef468ec7f0fb`
Target experience: `ChopATree_Phase0_Test`
Target place ID: `122381743902063`
Target universe ID: `10787052135`
Test category: LIVE, non-purchase, isolated test experience
Approval status: **OWNER AUTHORIZED EXECUTION (2026-12-15)**

## 1. Objective and boundaries

Complete D17 Batch A:
1. Verify a normal published test-server boot and Loader service startup.
2. Verify Loader failure handling using a controlled, test-only failure fixture.
3. Verify real client-to-server RemoteEvent payload validation.
4. Verify token-bucket rate limiting under actual mobile client/network conditions.

This plan does not include DataStore/profile actions, analytics delivery tests, receipts, purchases, production systems, gameplay, or production place changes. Tier B controls must not be pressed during Batch A.

## 2. Source inspection — current evidence

### Rustudio session at plan preparation

| Item | Observed |
|---|---|
| Platform | Android |
| Place | `ChopATree_Phase0_Test` |
| Place ID / Universe ID | `122381743902063` / `10787052135` |
| Edit DataModel version field | `28` |
| Mode | Edit |
| Unsaved changes | `true` |
| Team Create | `none` |
| Instance count | `193` |
| Auto-recovery message | Rustudio Output reported recovery of 95 instances and asked for a save |

**Preflight blocker:** the current edit session has unsaved changes and no Team Create session. The version field alone does not establish which exact source is currently published. Do not save, discard, or publish this session as part of preparation. Before execution, the owner must reconcile the unsaved state and the exact intended test build; capture a fresh source snapshot and confirm the published version.

### Current entry point

`ServerScriptService.Server.Main` currently calls:

```lua
require(server.Loader).start({
    server.Net,
    server.Analytics,
    server.Phase0TierAProbe,
    server.Phase0TierBProbe,
})
```

The source comment explicitly says Player Data and ReceiptService are intentionally not started in this isolated acceptance boot. The source also prints `[P0-TIER-AB]` boot messages.

### Loader behavior

`ServerScriptService.Server.Loader`:
- Requires every supplied ModuleScript under `pcall`; a require failure raises `[Loader] could not require <name>: ...`.
- Calls every service's `init()` before calling any service's `start()`.
- A failing init/start raises `[Loader] <name>.<phase> failed: ...` and aborts the remaining boot.
- Logs each successful init/start with elapsed milliseconds.

No dedicated Loader live-failure probe was found in the current Tier A harness. A test-only fixture is required to exercise the failure branch on a live server.

### Current Net implementation

`ServerScriptService.Server.Net` creates `ReplicatedStorage.Remotes`, registers server-side RemoteEvents, and connects each registered event's `OnServerEvent` to the same `process()` validation path used by `Net.simulate()`.

The processing path:
- Checks that the sender is a Player.
- Applies a per-player, per-remote token bucket.
- Validates argument count and each typed validator.
- Rejects malformed or over-limit calls, warns, and increments the player's strike counter.
- Runs accepted handlers in `task.spawn` with `pcall`.
- Kicks at 25 strikes within the configured 60-second window.

Important known risk (F2): rate-limited calls also count as strikes. The live burst is therefore deliberately capped at 10 requests, below the 25-strike kick threshold. Do not increase the burst size.

### Existing Tier A probe

`ServerScriptService.Server.Phase0TierAProbe` registers:
- `Phase0Probe`: one string argument, max 32 characters, rate 10 per 5 seconds.
- `Phase0RateProbe`: one string argument, rate 3 per 5 seconds.
- `Phase0ProbeCtl`: RESET / REPORT control, rate 6 per 5 seconds.

The server keeps per-player valid/rate handler counts and reports the server JobId prefix and PlaceVersion. The current client LocalScript `StarterPlayer.StarterPlayerScripts.Phase0TierAClient` provides T2, T3a, and T3b buttons and computes expected verdicts from the server report.

The existing controls exercise actual client `RemoteEvent:FireServer()` calls; this is materially stronger than the earlier MOCK-only `Net.simulate()` tests.

### Existing client tests and expected outcomes

| Test | Client behavior | Expected server report |
|---|---|---|
| T2 validation | One valid string; then wrong type, 40-character string, extra argument, and missing argument | `valid=1 rate=0 strikes=4`; T2 PASS |
| T3a legitimate cadence | 15 requests, one every 2 seconds over 30 seconds | `rate=15 strikes=0`; T3a PASS |
| T3b burst | 10 requests sent in one burst | `rate=3–4`, `strikes=10-rate`; T3b PASS |

Each test calls RESET first, which clears that player's strikes and token buckets. Run one test at a time and wait for its REPORT before starting another.

The current probe counts accepted/rejected requests but does not measure precise round-trip latency. T3a can establish whether a legitimate cadence survives the actual mobile network path without being rate-limited; it must not be described as an RTT benchmark.

## 3. Exact execution sequence — executed

### A0 — preflight and build freeze

1. Resolve the Rustudio unsaved-change state without discarding user work.
2. Confirm the exact source snapshot and compare it with the intended test build.
3. Confirm the test place and universe IDs above.
4. Confirm the published version through a fresh live test-server join; record `game.PlaceVersion` and JobId from the server report/logs.
5. Confirm the test UI shows client build `TA2-20261214-2` and the server logs show the matching Tier A build.
6. Confirm no production place is open and no production DataStore namespace is referenced by Batch A.
7. Confirm the owner is the only tester or has coordinated all testers; no public player traffic is expected.

**Stop** if source, place, universe, build ID, or published version cannot be reconciled.

### A1 — normal live boot

1. Publish the reconciled stable test build only after Batch A approval.
2. Join the published test experience in a fresh live server.
3. Record server JobId, PlaceVersion, and timestamp.
4. Capture Output lines for:
   - `[P0-TIER-AB] Boot sequence beginning.`
   - successful `Net.init` and `Analytics.init`
   - successful `Phase0TierAProbe.init` and `Phase0TierBProbe.init`
   - successful `Phase0TierAProbe.start` and `Phase0TierBProbe.start`
   - final `[P0-TIER-AB]` boot-complete message
5. Confirm the client Tier A panel reports `TA2-20261214-2` and becomes ready.
6. Confirm no unexpected errors or failed service startup.

PASS requires the expected startup sequence on the published live server. Studio Play/Run output alone is not sufficient.

### A2 — live RemoteEvent validation (T2)

1. Use the Tier A panel's `T2 VALIDATION` button once.
2. Wait for the server REPORT; do not tap another control while the test is busy.
3. Capture client verdict and matching server Output.

PASS requires exactly one valid request handled, four invalid requests rejected before the handler, and `strikes=4`. No invalid payload may increment the valid handler count.

### A3 — live rate-limit behavior under mobile conditions (T3a and T3b)

1. Record whether the device is on Wi-Fi or mobile data; do not change network during a run.
2. Tap `T3a LEGIT CADENCE (30 s)` once. Wait for the final REPORT.
3. PASS requires 15 accepted calls and zero strikes. Any legitimate call rejected or a missing REPORT is PARTIAL/FAIL and must be investigated before retrying.
4. After T3a finishes and the panel is idle, tap `T3b BURST OF 10` once.
5. PASS requires 3–4 accepted calls and the remaining 6–7 rejected. The player must not be kicked.
6. Capture the server's `[Net] rejected` lines and the final REPORT.

Do not repeat a test against the same run state until the prior report is captured. Do not send extra manual requests. Do not raise the burst size.

### A4 — controlled Loader failure behavior

The current harness has no Loader failure fixture. This subtest requires a temporary test-only ModuleScript and a temporary Main entry-point variant in the isolated test place. No shared production module is to be changed.

Run two independent fresh-server cases:
- **Require failure:** fixture ModuleScript throws during require. Expected: Loader emits `could not require <fixture>`; the Main boot aborts; no later service init/start is reported as successful.
- **Init failure:** fixture ModuleScript returns a service whose `init()` deliberately errors. Expected: Loader emits `<fixture>.init failed`; no service start phase is reported after the failure.

The Loader uses the same protected-call/error path for init and start; an additional start-failure case is optional unless the owner requests full phase coverage. Each failure case must use a fresh server JobId. Never inject a failure into the production experience.

After each case, stop the server and capture the complete relevant Output. Do not count the expected fixture error as a test-harness defect.

### A5 — restore and verify

1. Restore the exact pre-test Main source captured during A0.
2. Remove only the temporary Batch A failure fixture(s) created for A4.
3. Re-read restored source and verify the original service order.
4. Save and publish the stable test build only if that restoration publication was included in the approved plan.
5. Join a fresh live server and repeat the A1 normal boot smoke check.
6. Confirm the test UI is present and no temporary fixture remains.
7. Record final PlaceVersion and JobId.

No production DataStore access, profile mutation, receipt processing, purchase, or Robux spend is permitted at any point.

## 4. Target effects, safeguards, cleanup, and rollback

### Expected effects
- Temporary test-only server boot errors in the isolated test place during A4.
- Test-only remote calls and server Output logs during T2/T3.
- No player profile writes or economy changes.
- No analytics event is intentionally emitted by the Tier A probe.
- No purchase prompt or receipt action.

### Safeguards
- Target only place `122381743902063` in universe `10787052135`.
- Never open or publish the production place as part of this batch.
- Do not press either Tier B session-test control.
- Do not enable `UseLiveStoreInStudio`.
- Do not call `Data.load`, `Data.save`, ProfileStore session methods, or ReceiptService.
- Keep the burst at exactly 10 requests; 25 strikes in 60 seconds is the kick threshold.
- Run tests sequentially, not concurrently.
- Stop on unexpected DataStore access, any production identifier, unexpected player traffic, source mismatch, missing server logs, or any sign that the wrong place/universe is active.

### Cleanup and rollback
- Preserve the A0 source snapshot before any edit.
- Restore Main byte-for-byte to that snapshot after A4.
- Delete only the temporary failure fixture modules created for this batch.
- Re-read and verify all restored paths.
- If restoration cannot be verified, do not publish; leave the test place stopped and report BLOCKED.
- No rollback of ProfileStore/DataStore is needed because Batch A does not perform profile operations.

## 5. Publish and approval requirements

Publishing is required for live-server acceptance. This plan anticipates:
- one stable baseline test build;
- temporary failure-fixture build(s) for A4;
- one restored stable build after A4.

The exact number of publishes may be reduced only if a safe isolated failure harness is designed and reviewed before execution. All publishes are to the isolated test place only.

No purchase or Robux spend is involved. No production DataStore access is involved. The existing Tier B code is present in the test place, so the operator must not press its controls during this batch.

**Execution completed in the isolated test experience only.** See the execution record and evidence-qualified results in the closeout note.

## 6. Acceptance matrix

| Check | Expected evidence | Status before execution |
|---|---|---|
| Published normal server boot | Server Output with complete service startup and build/place identifiers | UNVERIFIED |
| Loader require-failure handling | Fresh JobId; expected Loader error; no false startup success | UNVERIFIED |
| Loader init-failure handling | Fresh JobId; expected Loader error; start phase aborted | UNVERIFIED |
| T2 real RemoteEvent validation | Client verdict + server report + reject logs | UNVERIFIED |
| T3a legitimate mobile cadence | 15 handled, 0 strikes on actual mobile connection | UNVERIFIED |
| T3b burst rate limit | 3–4 handled, 6–7 rejected, no kick | UNVERIFIED |
| Restoration and final normal boot | Source comparison + fresh server smoke test | UNVERIFIED |

## 7. Open implementation note

The current Tier A harness verifies acceptance counts under real client-to-server transport but does not report measured round-trip latency. This plan treats T3a as a live cadence/rate-limit tolerance test, not an RTT measurement. If a numeric latency requirement is later added, implement a separate test-only timestamp/ack instrumentation change and review it as a scope change before execution.

## 8. Decision gate

The owner must approve this exact Batch A plan before any test action, source edit for failure fixtures, save, or publish. If the owner changes the scope, place, build, or expected effects, stop and present the revised plan for approval.


## 9. Final execution status

Batch A was executed under owner authorization and restored in the isolated test experience. Verdict: **PASS WITH EVIDENCE LIMITATIONS**. T2, T3a, T3b outcome, require-failure, init-failure, restoration, and final boot outcome were observed. T3b procedure is PARTIAL because the owner reported a misclick; network type and numeric RTT are UNVERIFIED; final live smoke is owner-reported without screenshot evidence. The restored place is PlaceVersion 33 with original Main source and no temporary fixture. See [[Phase0-Batch-A-Live-Evidence-2026-12-15]].
