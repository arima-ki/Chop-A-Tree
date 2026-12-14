# Phase 0 live test harness (test experience only)

Target: isolated test experience **ChopATree_Phase0_Test** (place 122381743902063, universe 10787052135). Never the production place (99568640958553 / 10781856284).
Store/key namespace in use by Tier B: store `P0Accept_20261214`, keys `P0T_LOCK_K1` and `P0T_LOCK_K2` (both now hold preserved evidence; do not reuse or clear them).

## Contents
| Folder | Status |
|---|---|
| `TierA-v2-PENDING/` | Written 2026-12-14 by Claude #2 in the test-place Rustudio window. **NOT saved to Roblox, NOT published, NOT tested.** The copy here may be the only surviving copy. Replaces the Tier A probe/client that are currently live in the test place (build before TA2). |

Fingerprints (SHA-256 of these files):
```
7c8eae9a8c711d257c6e6b60ab36d29ad93f8185a337424728744779aa3cc72c  ServerScriptService/Server/Phase0TierAProbe.luau
851a883a98ac3aa4f95e22d8bb81b580c1c77a6b872b8e894e52d83e83c6ecf8  StarterPlayer/StarterPlayerScripts/Phase0TierAClient.luau
```

## What TA2 changes
- Adds counters and a REPORT so a phone can read the *server-side* result of a real client-to-server test (valid handled, rate-limited handled, strikes). The old build only showed a client banner, so rejection of invalid payloads on a live server could not be evidenced.
- T2: 1 valid + 4 invalid calls (wrong type, over-long string, extra argument, missing argument). Expect valid=1, strikes=4.
- T3a: 15 calls at 1 per 2 s on a 3-per-5-s remote. Expect rate=15, strikes=0.
- T3b: burst of 10. Expect 3 to 4 handled, the rest rejected (strikes = 10 - handled), no kick.
- A build id is shown on the client panel and returned by the server in the REPORT (with JobId prefix and PlaceVersion), so the published build can be proven from a phone.

## Gate
Deferred live-test batches need the owner's separate approval before execution (Decisions D16): exact checks, target place, store/key namespace, publishing, expected effects, safeguards, cleanup, stop conditions. Tier A touches no DataStore and no purchase. It does need a publish of the test place.
