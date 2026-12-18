---
title: Phase 0 Batch A — Live Evidence and Closeout
tags:
  - development
  - phase0
  - batch-a
  - live-evidence
created: 2026-12-15
status: PASS WITH EVIDENCE LIMITATIONS
---

# Phase 0 Batch A — Live Evidence and Closeout

Target: ChopATree_Phase0_Test
Place ID: 122381743902063
Universe ID: 10787052135
Final restored PlaceVersion: 33
Tier A build: TA2-20261214-2

## Executive verdict

**PASS WITH EVIDENCE LIMITATIONS.** Live payload validation, legitimate cadence, burst limiting outcome, both Loader failure branches, restoration, and the final boot outcome were observed to match expectations. T3b execution procedure is PARTIAL because the owner reported a misclick. Network type and numeric RTT are UNVERIFIED. The final normal live boot is owner-reported without a screenshot because attachment capacity was exhausted; Studio Play independently corroborated the restored boot but is not live-server proof.

## Results

| Test | Verdict | Evidence |
|---|---|---|
| A0 preflight | PASS | Reloaded published version 29; Rustudio reported no unsaved changes; Main matched baseline; Tests folder empty |
| A1 normal live boot | PASS, owner-reported | Final restored live join showed no errors; last message reported: “Tier A and Tier B probes started. PlayerData and ReceiptService were not started.” |
| T2 payload validation | PASS | Live screenshot: 1 valid handled, 4 invalid rejected, 0 rate handlers; JobId prefix aea757c1; version 29 |
| T3a cadence | PASS | Live screenshot: 15 sent, 15 handled, 0 rejected/strikes; JobId prefix aea757c1; version 29 |
| T3b burst | PASS outcome / PARTIAL procedure | Live screenshot: 10-request burst, 3 handled, 7 rejected; JobId prefix 9782133c; version 29; owner reported misclick |
| Require failure | PASS | Live screenshot/server Output: expected fixture error and Loader could not require BatchARequireFailure; version 31; JobId 25810fe3-5ef0-4fb2-a19b-55da10728577 |
| Init failure | PASS | Live screenshot/server Output: successful earlier init phases, fixture init error, Loader BatchAInitFailure.init failed, no starts after failure; version 32; JobId 1856a650-1f62-4ef1-83b1-12fb91624111 |
| Restoration | PASS | Main restored to original 11-line source; temporary fixture removed; Tests folder empty |
| Final saved build | PASS | PlaceVersion 33 saved, reopened from Roblox, and verified with unsaved_changes=false |
| Final live smoke | PASS, owner-reported | No errors; expected final boot message. Screenshot unavailable due attachment limit |
| Studio Play corroboration | PASS | Version 33 server Output showed Net, Analytics, Tier A/Tier B init and start success, followed by final boot-complete print |

## Loader failure details

### Require failure

The fixture was reached on JobId 25810fe3-5ef0-4fb2-a19b-55da10728577 and threw PHASE0_BATCH_A_EXPECTED_REQUIRE_FAILURE. Loader emitted could not require BatchARequireFailure and aborted boot. This is the expected test result.

### Init failure

The fixture was reached on JobId 1856a650-1f62-4ef1-83b1-12fb91624111 and threw PHASE0_BATCH_A_EXPECTED_INIT_FAILURE. Net, Analytics, Tier A, and Tier B init had succeeded before the fixture; Loader emitted BatchAInitFailure.init failed. No service start phase followed. This is the expected test result.

## Restoration verification

Restored Main to the original 11-line source and original module order: Net, Analytics, Phase0TierAProbe, Phase0TierBProbe. The temporary BatchAInitFailure ModuleScript was deleted. The Tests folder was empty. Main and tree were re-read after cleanup. The restored place was saved as version 33 and reopened from Roblox with no unsaved changes.

## Limitations and non-claims

- T3b produced the expected 3/7 outcome, but owner reported a misclick; procedure fidelity is PARTIAL.
- Wi-Fi versus mobile data was not recorded. Results exercise the actual mobile client/server path but do not characterize a known network type.
- The harness does not measure round-trip latency. No RTT benchmark is claimed.
- The final live boot is owner-reported, not screenshot-backed. Studio Play output is corroboration, not a substitute for live-server evidence.
- Failure-test screenshots are conversation evidence and were not committed as image files.
- This batch did not test player profile persistence, analytics delivery, receipt idempotency, purchases, or full Phase 0 acceptance.

## Crosswalk to the original 11 LIVE-only checks

Batch A contributes evidence to checks 1–3 only:

| Original check | Batch A result | Basis and limitation |
|---|---|---|
| 1. Live Loader failure behavior | PASS | The live require-failure and init-failure fixtures produced their expected Loader abort behavior in separate fresh JobIds. |
| 2. Real client-to-server RemoteEvent validation | PASS | T2 used the real mobile client `RemoteEvent:FireServer()` path; one valid request was handled and four malformed requests were rejected. |
| 3. Rate limiting under real mobile/network latency | PARTIAL | T3a accepted all 15 cadence requests. T3b produced the expected 3 accepted / 7 rejected outcome, but the owner reported a misclick, so procedure fidelity is PARTIAL. Network type and numeric RTT were not recorded or measured. |

Batch A did not test checks 4–11. Their status must be taken from the separate Tier B, Batch B, Batch C and Batch D evidence; this Batch A report does not upgrade or replace those records.

## Final status

**Batch A: PASS WITH EVIDENCE LIMITATIONS.**
**Phase 0 overall: NOT COMPLETE.** Profile persistence, analytics delivery, receipts, and other acceptance criteria remain open in the Phase Tracker.