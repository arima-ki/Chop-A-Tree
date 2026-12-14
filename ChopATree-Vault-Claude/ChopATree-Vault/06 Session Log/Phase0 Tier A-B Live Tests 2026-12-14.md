# Phase 0 live tests in the isolated test experience (Tier A and Tier B), 2026-12-14

Author: Claude #2 (integration and QA lead). Evidence types: CREATOR HUB DATA STORE READ (owner screenshots and pasted values), OWNER SCREENSHOTS of live servers, RUSTUDIO SOURCE AND OUTPUT READ. Nothing here touched the production place, a production DataStore, a purchase, or Robux.

Target: test experience ChopATree_Phase0_Test, place 122381743902063, universe 10787052135. Store `P0Accept_20261214`, keys `P0T_LOCK_K1` and `P0T_LOCK_K2`. Test copy `Main` loads Net, Analytics, Phase0TierAProbe and Phase0TierBProbe only; Data and ReceiptService were intentionally not started.

Context: owner decision D16 (2026-12-14, see [[Decisions]]) defers the remaining Phase 0 live acceptance into Phases 2 to 3. This note records what the owner had already run before that decision. It does not change D16 and does not relabel any check as PASS.

## 1. Tier B (cross-server profile lock), runs R1 and R2: PARTIAL, no handoff observed
Both keys were read in the Creator Hub Data Stores viewer (Production environment). Times are Manila (UTC+8); timestamps are Unix seconds.

| Key | Run | Records | JobId | Written | Metadata |
|---|---|---|---|---|---|
| `P0T_LOCK_K1` | `T6-20261214-R1` | 60 x `A_WRITE`, seq 1 to 60, no gaps | `36126e08-5411-4096-954d-53b9c6d31f3c` | 14:27:06 to 14:29:05 (1797229626 to 1797229745) | created 14:27:05, last update 14:49:13, SessionLoadCount 5, WasOverwritten false |
| `P0T_LOCK_K2` | `T6-20261214-R2` | 24 x `A_WRITE`, seq 1 to 24, no gaps | `70514182-b85d-49d9-9eb3-a9a9483d05ec` | 15:00:35 to 15:01:21 (1797231635 to 1797231681) | created 15:00:33, last update 15:37:35, SessionLoadCount 5, WasOverwritten false |

- Neither key has an `A_RELEASE`, `B_ACQUIRED`, `B_WRITE` or any release marker. The release marker is only written when A receives an external end-session request from a second server. None was received.
- Both runs show one live server claiming and holding a ProfileStore lock on the real DataStore, and its writes persisting. They do not show the second-server behaviour. Criterion 3 stays UNVERIFIED (deferred by D16). The A-side hold is PARTIAL evidence only.
- No active-session field is visible in either latest version (assumption about the stored format). The in-game INSPECT read-only report agreed: `activeSession=none`.
- Each key was loaded four more times after the original run without any record being written. This matches blocked A attempts (the run-ID guard returns before writing). Not proven individually without the version history.

### Why the "run ID already exists" block fired
`Phase0TierBProbe` lines 185 to 192: role A, after loading the key, refuses if any record carries the current `RUN_ID`, then ends its session without inserting anything. Role B has no such guard. So the block is the guard working as designed, against evidence left by an earlier run on the same key (R1 on K1 until R2/K2 went live, then R2 on K2). It cannot overwrite evidence. The message names neither the run ID nor the key (improvement for a later build).

### Publication timeline (inference)
- Rustudio Output (test window): "Published new changes" at 14:44:19 and 14:55:42; later saves at 15:46:58 and 15:47:43 say only "Saved new changes".
- K1 was last touched at 14:49:13, so the K1 build was still live then. K2 was created at 15:00:33, so a live server was running code naming K2 by then. Inference: the R2 build went live with the 14:55:42 publish. Whether the 15:46 and 15:47 saves are live is unverified.

### Owner screenshots (live servers, filename times 14:31, 14:36, 14:49, 15:00, 15:37)
- 14:31: Tier B panel `REJECTED: this server already has a Tier B role (A_FAILED)`.
- 14:36: `BLOCKED: This run ID already exists in the synthetic test key.` (K1/R1 era).
- 14:49: INSPECT: total=60, A_WRITE=60, Aseq 1-60, JobId 36126e08..., activeSession=none. Matches Creator Hub.
- 15:00: `A wrote synthetic record 4; profile remains active.` (R2 build live).
- 15:37: INSPECT: total=24, Aseq 1-24, JobId 70514182..., activeSession=none. Matches Creator Hub.
- The INSPECT button worked in both sessions although `Phase0TierBClient` lines 93 to 100 nest its connection inside the "ATTEMPT AS B" callback. Likely B had been pressed first in those sessions; not shown in the screenshots.
- Hypothesis (unverified): A ended early (2 min and 46 s of a planned 6 min) and no second server reached the key because the same account cannot sit in two servers; a second account is needed.

## 2. Tier A (real client-to-server RemoteEvent) on live servers
- Every screenshot shows the client banner `PASS: server received the valid client request.` That text is sent by the server handler of `Phase0Probe`, so a real client `FireServer` reached the validated handler on a live server. Result: valid-payload path observed LIVE-ONLY by owner screenshots (PARTIAL for check "real client RemoteEvent").
- The invalid payload (`FireServer(123)`) was sent too, but the banner says only "inspect server Output". No live server log was captured. The rejection `[Net] rejected Phase0Probe ... argument 1 invalid` appeared only in a Rustudio Play run (STUDIO). Rejection on a live server: UNVERIFIED.
- Rate limits under real latency (T3): not run.

## 3. Tier A v2 (TA2), not run
Written the same day to make T2 and T3 readable from a phone (server counters returned as a REPORT, build id shown). It was never saved to Roblox, published or run. A Studio Play session was started and its check did not complete. Source and fingerprints: [[03 Development/Phase 0 Live Test Harness/README|Phase 0 live test harness]]. Running it needs a publish of the test place, so under D16 it needs the owner's approval for that batch first.

## 4. Other facts recorded
- Rustudio DataStores are in-memory; a read from Studio cannot show live data. Use the Creator Hub viewer.
- The test place was at version 13 when last read; the live scripts matched what was read (Tier A probe 22 lines, Tier B probe 574, Tier B client 103).
- Not done: no second server, no handoff, no analytics delivery, no persistence-across-restart test, no throttling, no receipt test.
