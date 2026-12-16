---
title: Phase 0 Tier B Live Evidence — 2026-12-15
tags:
  - development
  - phase0
  - live-test
  - evidence
created: 2026-12-15
---

# Phase 0 Tier B — live cross-server session evidence

Date: 2026-12-15 (Asia/Manila)
Environment: LIVE Roblox test experience; synthetic ProfileStore key only.
Evidence source: owner-provided in-game screenshots of the Tier B control panel and read-only record inspection, plus prior Rustudio source/configuration and publication verification recorded in this conversation.

## Scope

Verify a synthetic ProfileStore session handoff between two distinct live Roblox server instances:
1. Server A acquires and holds the synthetic profile.
2. Server B attempts to start a session while A owns it.
3. A releases the profile and confirms its final external save through `OnAfterSave`.
4. B acquires the profile after A's release, writes records, releases, and performs a later readback session.
5. A read-only inspection confirms the saved record sequence and no remaining active session.

This is a test-harness result. It does not certify the full production player-data integration or complete Phase 0.

## Test target and identifiers

| Field | Value |
|---|---|
| Test place | `ChopATree_Phase0_Test` |
| Place ID | `122381743902063` |
| Universe ID | `10787052135` |
| Published test-place version | `27` |
| ProfileStore name | `P0Accept_20261214` |
| Synthetic profile key | `P0T_LOCK_K4` |
| Run ID | `T6-20261215-R2` |

The store/key/run identifiers were read from the Rustudio source before the version-27 publication verification. They are not displayed in the in-game inspection panel itself.

No production place, production DataStore namespace, or real player profile was intentionally used.

## Observed live evidence

The final read-only inspection panel reported:

- `total=25`, `run=25`
- `A_WRITE=18`
- `A_RELEASE=1`
- `B_ACQUIRED=1`
- `B_WRITE=3`
- `B_RELEASE=1`
- `READBACK_RELEASE=1`
- A sequence: `1–18`
- B sequence: `1–3`
- Two distinct server JobIds:
  - `43e45bc3-8109-49dd-8c29-ba58410b2abd`
  - `bf23d830-8ebf-41d6-8a16-e4602412d24a`
- `activeSession=none`
- Last four records shown were B_WRITE sequence 2, B_WRITE sequence 3, B_RELEASE, and READBACK_RELEASE.
- Inspection explicitly reported: `No records changed.`

A separate live panel message reported: `A final External save is confirmed by OnAfterSave.`

## Result

| Check | Result | Evidence |
|---|---|---|
| A acquired synthetic profile | PASS | A_WRITE sequence 1–18 |
| A final external save confirmed | PASS | OnAfterSave status shown in live panel |
| A release recorded | PASS | A_RELEASE count 1 |
| B ran on a distinct server | PASS | Two distinct JobIds |
| B acquired after A's release | PASS | B_ACQUIRED record; probe flow waits on the existing session lock before acquisition |
| B writes persisted | PASS | B_WRITE sequence 1–3 present in read-only inspection |
| B release recorded | PASS | B_RELEASE count 1 |
| Later readback session released | PASS | READBACK_RELEASE count 1 |
| No active session remains | PASS | activeSession=none |
| Inspection was non-mutating | PASS | No records changed |

**Tier B synthetic cross-server session handoff: PASS.**

The evidence supports the ProfileStore lock handoff and saved-record readback for this synthetic key. It does not prove all Data acceptance requirements.

## Remaining Phase 0 / Batch B work

Still outstanding:
- Persistence across an actual server restart / player rejoin lifecycle beyond this synthetic handoff flow.
- DataStore failure and throttling behavior.
- Session release during server shutdown.
- Full production Data service integration with real player profiles (must remain isolated from production data during testing).

Other Phase 0 acceptance batches remain outstanding:
- Batch A: live boot/Loader failure behavior, real client-to-server RemoteEvent validation, and rate limits under real/mobile latency.
- Batch C: Creator Hub analytics event delivery and budget under controlled concurrency.
- Batch D: real receipt delivery and Roblox retry/idempotency using an isolated test product, with separate explicit approval before any purchase or Robux spend.

## Limitations and evidence handling

- The owner supplied the in-game screenshots; this report records the visible values. The screenshots were not uploaded as repository image assets in this documentation pass.
- The Rustudio browser tab was disconnected during the repository documentation update. The exact live probe source could not be re-exported and archived in this pass.
- Version 27 and the K4/R2 source configuration had been read back and verified in Rustudio before this documentation pass. The current inspection screenshot does not itself display those identifiers.
- No claim is made that the complete Phase 0 exit condition has been met. The original exit condition remains all five acceptance criteria passing with their live-only requirements satisfied.

## Next action

Continue Phase 0 acceptance under D17. Prepare the bounded Batch A plan first, as directed by the current Phase Tracker. Keep remaining Batch B persistence/failure/shutdown checks visible. Obtain explicit owner approval for each live-test batch before execution.
