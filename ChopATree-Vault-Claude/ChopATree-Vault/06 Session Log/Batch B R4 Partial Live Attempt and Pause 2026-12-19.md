---
title: Batch B R4 — Partial Live Attempt and Pause
tags: [session-log, phase0, batch-b, r4, live-evidence]
created: 2026-12-19
updated: 2026-12-19
status: PARTIAL — B6, B7 and B10 UNVERIFIED; continuation required
---

# 2026-12-19 — Batch B R4 partial live attempt and pause

## Outcome

**R4 live attempt: PARTIAL — EVIDENCE INCOMPLETE.** The owner requested a pause and continuation on another day.

| Check | Result | Evidence boundary |
|---|---|---|
| B1 — exact configuration | **PASS** | Screenshot-inspected in the observer server; exact isolated place/universe, published PlaceVersion 58, owner, namespace and designated no-profile observer configuration accepted. |
| B2/B3 — owner profile load and marker setup | **PARTIAL / direct logs not retained** | Fresh-server B4 confirms the marker was read back, but direct B2/B3 PASS log lines were not captured in retained screenshots. |
| B4 — fresh-server marker readback | **PASS** | Screenshot showed B4 PASS. First JobId: 2509235f-ae50-4441-b31d-49a9cc24f76. Rejoin JobId: 2d8ed004-be64-4bd2-b388-46d767349978. |
| B5 — PlayerRemoving release | **NOT RUN in R4** | Not repeated because R3 already supplied sequential PlayerRemoving evidence. |
| B6 — observer read-only active-session check | **UNVERIFIED** | Friend's Creator Hub log said the read-only view lacked the exact R4 confirmed marker or its JobId did not match the active session. Observer JobId: fa6a92fb-29e3-41db-8f89-46cb7e861817. |
| B7 — ProfileStore shutdown save | **UNVERIFIED** | Fresh-server log said no confirmed ProfileStore Shutdown save marker was found. |
| B10 — exact-key cleanup | **UNVERIFIED; cleanup state UNKNOWN** | Owner left the fresh server, but no B10 log confirmed exact-key removal plus uncached absence readback. Expected server was no longer listed. A different shut-down server had no B10 result. |

## Run identifiers and scope

- Isolated place: ChopATree_Phase0_Test
- PlaceId: 122381743902063
- UniverseId: 10787052135
- Published PlaceVersion: 58
- Owner UserId: 1692466097
- Designated no-profile observer UserId: 1673651023
- DataStore: P0_PlayerProfiles_BatchB_20261218_R4
- Prefix: P0B_R4_Player_
- Exact owner key: P0B_R4_Player_1692466097
- Marker: P0B-20261218-R4
- Intended single-use run.

Observed server IDs:
- First owner server: 2509235f-ae50-4441-b31d-49a9cc24f76
- Fresh owner rejoin server: 2d8ed004-be64-4bd2-b388-46d767349978
- Friend observer server: fa6a92fb-29e3-41db-8f89-46cb7e861817
- Later server page screenshot (not the expected fresh owner JobId): d335a768-6649-46ec-879d-1ee7775988ae

## Interpretation and limits

- B4 proves the confirmed R4 marker was readable on a different owner JobId. It does not prove a controlled server shutdown.
- B6 is a read-only GetAsync observation. It does not attempt StartSessionAsync and does not prove competing-session takeover denial.
- B7 remains unverified because the required ProfileStore Shutdown save marker was not found on the fresh-server readback.
- The original owner server was not preserved through a documented controlled Server Management shutdown sequence. Do not reinterpret an ordinary owner departure or automatic server disappearance as a B7 PASS.
- The cleanup code's expected invocation is not evidence that cleanup completed. B10 requires a log confirming removal of only the exact R4 owner key, followed by an uncached raw GetAsync absence readback.
- A server disappearing from the Server Management list is not proof that a DataStore key was removed.
- No manual key deletion was performed. No production place/data, other player key, purchases, receipts, analytics or Robux were touched.

## Pause and next-session requirements

**R4 is consumed as a single-use run. Do not rejoin or replay the same R4 marker/key.** The next session must review this record and the R4 source/probe behavior, prepare a separately identified continuation run with a fresh namespace and marker, and obtain fresh owner approval before any live DataStore action.

Carry forward these unresolved objectives:
1. **B6:** demonstrate a read-only observer result matching the exact confirmed continuation marker and active owner JobId from a different server.
2. **B7:** preserve the owner in the original server until a controlled Server Management shutdown; capture the ProfileStore Shutdown save evidence and verify it on a fresh server.
3. **B10:** after the required evidence sequence, verify exact-key cleanup and uncached absence readback. Never manually delete the key as a substitute.

Before a new live run, verify the published candidate, exact place/universe/version guards, owner/observer identities, namespace/key/marker uniqueness, shutdown procedure, evidence capture route and cleanup behavior. Do not assume the consumed R4 key is absent.

No source code or Roblox place was modified during this closeout documentation task.