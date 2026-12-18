---
title: Batch B R3 — Live Evidence and Closeout
tags: [development, phase0, batch-b, r3, live-evidence, closeout]
created: 2026-12-18
status: LIVE PASS — B1–B5 and B10; evidence provenance qualified
---

# Batch B R3 — Live Evidence and Closeout

## Verdict

**R3 live checks B1–B5 and B10: PASS in the isolated test experience, published PlaceVersion 55.** The run used the separately approved R3 namespace and single-use marker. The B5 release check completed before the owner rejoined a different JobId for B4. B10 then removed only the exact R3 owner key and verified its absence with an uncached raw readback.

Evidence provenance is not uniform: B1, B4 and B10 were inspected in user-provided Creator Hub/server-log screenshots in this conversation; B2 and B3 were owner-reported; B5 was owner-reported after the PASS log appeared in Creator Hub. The B5 screenshot was not retained in the repository. Do not describe every result as independently screenshot-verified.

## Target and isolated data scope

- Experience: `ChopATree_Phase0_Test`
- PlaceId: `122381743902063`
- UniverseId: `10787052135`
- Published PlaceVersion shown by the live evidence: **55**
- Source-snapshot build prepared/saved before publication: v54 (the v54 source snapshots remain an archive of the prepared source, not proof that the live server ran v54).
- Owner profile UserId: `1692466097`
- Owner-designated no-profile keepalive UserId: `1673651023`
- DataStore: `P0_PlayerProfiles_BatchB_20261216_R3`
- Key prefix: `P0B_R3_Player_`
- Exact owner key: `P0B_R3_Player_1692466097`
- Single-use marker: `P0B-20261216-R3`
- Scope: B1–B5 and B10 only. B6/B7, production places/data, other player profiles, purchases, receipts, analytics delivery and Robux were excluded.

The v54 Config source snapshot confirms the approved keepalive identity `1673651023`; it does not use the stale `10755960263` value that appeared in an earlier Phase Tracker note.

## Live results

| Check | Result | Evidence provenance |
|---|---|---|
| B1 — runtime identity and configuration guard | PASS | Creator Hub/log screenshot inspected in this conversation; PlaceVersion 55 displayed. |
| B2 — owner profile load | PASS | Owner-reported live result; no screenshot retained in the repository. |
| B3 — exact initial marker save confirmation | PASS | Owner-reported live result; no screenshot retained in the repository. |
| B4 — fresh-server rejoin | PASS | Creator Hub/log screenshot inspected; Server B JobId differed from Server A. |
| B5 — PlayerRemoving session release | PASS | Owner reported that the B5 PASS log appeared in Creator Hub after leaving Server A while the keepalive remained. Screenshot not retained in the repository. |
| B10 — exact-key cleanup | PASS | Server-log screenshot inspected; exact owner key removal was followed by raw uncached `GetAsync` absence readback. The log reported no other key changed. |

## Server identity and sequence

- Server A JobId: `e6ff2b2d-8441-4328-a2fa-87cb81116660`
- Server B JobId: `099f5faa-130c-4a05-842e-8fa6d2b781b4`
- The two JobIds are distinct. B5 was observed after the owner left Server A and before the fresh-server B4 rejoin in Server B.
- B10 completed after the subsequent Server B release path; the exact R3 owner key was removed and its absence was verified.

The owner reported accidentally tapping Publish twice. The available evidence confirms the test server ran PlaceVersion 55; it does **not** establish that the test sequence executed twice. No duplicate live run is claimed.

## Cleanup and safety boundary

- B10 confirmed removal of only `P0B_R3_Player_1692466097` and raw-readback absence.
- The R2 namespace/key `P0_PlayerProfiles_BatchB_20261215` / `P0B_Player_1692466097` was not part of R3 and remains untouched; its historical cleanup status remains unknown.
- The R3 marker was consumed. Do not rerun R3 with the same marker or recreate/delete the key manually.
- B6/B7 and all other excluded live checks were not run.
- No production place, production player profile, purchase, receipt, Robux spend or main-game live configuration was involved.

## Evidence limitations and remaining acceptance work

- B1/B4/B10 screenshots were visually inspected in the conversation but are not committed as repository image files.
- B2/B3 are owner-reported results without retained screenshots.
- B5 is owner-reported from the Creator Hub PASS log; no screenshot was retained.
- This run demonstrates the tested owner's profile load/save, PlayerRemoving release and sequential rejoin on a different JobId. It does **not** prove a simultaneous second-server attempt against a still-held profile, actual Roblox server shutdown release, DataStore failure/throttling behavior, or persistence through a server restart.
- The run does not close analytics delivery/budget or real MarketplaceService receipt/retry checks.

## Final status

**R3 B1–B5 and B10: LIVE PASS, with the evidence-provenance qualifications above.**  
**Batch B: not fully complete until the remaining player-data/session acceptance cases are reviewed and any additional required checks receive their own exact approval.**  
**Phase 0: accepted for progression, not fully accepted.**
