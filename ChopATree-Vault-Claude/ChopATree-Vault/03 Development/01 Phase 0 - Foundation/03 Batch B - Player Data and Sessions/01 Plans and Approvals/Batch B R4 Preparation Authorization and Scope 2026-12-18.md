---
title: Batch B R4 Preparation Authorization and Scope
tags: [development, phase0, batch-b, approval, r4]
created: 2026-12-18
status: CANDIDATE PREPARATION AUTHORIZED — OWNER SAVE/PUBLISH/LIVE ACTION NEXT
---

# Batch B R4 — preparation authorization and scope

## Authorization record

On 2026-12-18, the owner instructed ChatGPT to proceed with Batch B work, granted full permission and explicit authority for the assigned work, and directed ChatGPT to continue until the next required action belonged to the owner.

ChatGPT clarified that **B2 (first player-profile load) already passed in R3** and interpreted the next unresolved Batch B work as preparation for **B6 (read-only cross-server active-session observation)** and **B7 (real server-shutdown save/release)**. R4 is the working interpretation of that instruction. This record does not relabel any R3 evidence or claim that R4 has run live.

## Authorized ChatGPT work

- Inspect the current isolated test-place source and vendored ProfileStore implementation.
- Prepare a new, isolated R4 namespace and single-use run marker.
- Add a server-only, read-only B6 observer path. It must use ProfileStore GetAsync; it must not call StartSessionAsync, EndSession, Save, or any write path for the owner profile.
- Add B7 observation of ProfileStore OnLastSave("Shutdown") and successful OnAfterSave, followed by a fresh-server readback.
- Add only the minimal test seam and MOCK assertions needed to verify observer admission and the read-only view.
- Compile, run the isolated Studio/MOCK tests, archive exact source snapshots, and prepare a live evidence template.

## Owner-controlled next actions

The candidate is currently in the active Rustudio Edit DataModel for the isolated test place, but it is **not saved to Roblox or published**. The owner must review the candidate and then perform the isolated-place save/publish and live two-server procedure. ChatGPT did not publish or perform live DataStore operations.

The next live procedure must remain limited to the isolated test place and the exact R4 owner key. The owner controls the Roblox publishing action, the server-management shutdown action, and the two-account join sequence.

## Exact isolation

| Setting | R4 value |
|---|---|
| Place | ChopATree_Phase0_Test |
| PlaceId | 122381743902063 |
| UniverseId | 10787052135 |
| Minimum published PlaceVersion | 56 |
| Owner UserId | 1692466097 |
| Observer UserId | 1673651023 |
| DataStore | P0_PlayerProfiles_BatchB_20261218_R4 |
| Key prefix | P0B_R4_Player_ |
| Exact owner key | P0B_R4_Player_1692466097 |
| Run marker | P0B-20261218-R4 |
| Marker field | stats.phase0BatchB |
| Studio live-store flag | UseLiveStoreInStudio=false |

The observer UserId was supplied and owner-confirmed in the earlier R3 authorization. It has not been independently identity-verified by ChatGPT. The observer is permitted only as a no-profile account for B6. The server must reject any other non-owner account.

## Explicit exclusions

- Main experience PlaceId 99568640958553, its live configuration, and all production player profiles/DataStore keys.
- Any R2 or R3 namespace, key, or marker reuse.
- Purchases, Developer Products, receipts, Robux, analytics delivery, economy changes, or external spending.
- A competing StartSessionAsync attempt in B6.
- Deliberate DataStore request flooding or induced platform throttling.
- Publishing or saving the candidate by ChatGPT.

## Evidence status

Preparation authorization is recorded. R4 live execution remains pending. B1/B2/B3/B4/B6/B7/B10 must not be marked PASS until the exact live evidence is captured. R3 B5 remains a separate PASS and is not repeated by R4.
