# Performance and Verification Standard

Status: Engineering standard for Steal a Stump. Performance claims require measured evidence on the target device class.

## 1. Measure before optimizing

Every performance issue must identify:
- Client, server or both.
- CPU/script, physics, rendering, memory, network or join/load time.
- Reproducible scenario and player/object count.
- Baseline and target device.
- Frame time (milliseconds), not only average FPS.
- Worst-frame/percentile behavior, not one screenshot or one frame.

Use MicroProfiler/Script Profiler to identify the expensive category before changing code. Studio solo performance is not equivalent to a live client/server split.

## 2. Mobile-first budgets

- Test on a real low-end Android device, not only Device Simulator.
- Record client memory by category, join time, frame time and server cost under representative load.
- Keep gameplay information and interaction available at every quality tier.
- Scale decorative effects, particles, shadows, post-processing and view distance without changing gameplay outcomes.
- Re-test the busiest camera view and worst-case simultaneous effects.
- A successful import or a low triangle count alone does not prove mobile performance.

## 3. Memory and lifecycle

- Every connection, event listener, task, table entry, effect and per-player/per-character resource has a cleanup owner.
- Test repeated respawn, equip/unequip, plot changes, biome transitions, UI open/close and player leave/rejoin.
- A leak is a sustained upward memory slope under a constant workload after warm-up, not merely memory that remains allocated after one player leaves.
- Pool only frequently created/destroyed objects when profiling shows allocation cost; reset every mutable property before reuse.
- Avoid per-object infinite loops and per-frame table/closure/thread/string allocations.

## 4. Rendering, physics and world scale

- Repeated meshes should share reusable assets/materials where possible; avoid unnecessary unique mesh/material variants.
- Test the busiest view on a real phone; measure draw calls, triangles, texture memory, transparency overdraw and effects.
- Keep collision simple and deliberate; visual meshes need not be gameplay collision.
- Register collision groups once and document their interaction matrix.
- Streaming remains enabled for large worlds unless measured evidence and owner approval justify otherwise.
- Streaming QA must force stream-out/in and retest every important interaction, teleport and respawn.

## 5. Network budgets

- Measure per-player outgoing/incoming traffic during busy gameplay, UI, effects and simultaneous player actions.
- Estimate broadcast cost as recipients × update frequency × payload size.
- Avoid FireAllClients for effects only nearby players can see.
- Throttle aim/cursor/visual streams; send only meaningful changes.
- Avoid frequently changing large replicated attributes.
- Persistent state uses a reliable/current-state channel; replaceable high-frequency samples may use UnreliableRemoteEvent with sequence numbers.

## 6. Test strategy

- MOCK: pure logic and failure-state tests.
- STUDIO: engine instances, UI, remotes, collision, lifecycle, streaming and multi-client behavior.
- LIVE TEST PLACE: real persistence, multi-server ownership, platform purchase callbacks, cross-server messaging and target-device behavior.
- Do not label Edit-mode checks as gameplay verification.
- Use deterministic injected clocks and seeded RNG for repeatable time/RNG tests.
- Test historical schema fixtures, pathological data and idempotence.
- Test exploit/dupe paths with multiple clients and simulated slow/failing persistence in isolated environments only.

## 7. Soak and release evidence

- Long sessions include join/leave churn; a static server hides player-lifecycle leaks.
- Track memory, instance counts, heartbeat/script time, bandwidth, errors and custom counters.
- Record build/place version and device/network conditions for every test report.
- Every release checklist row needs evidence; skipped tests remain SKIP, not PASS.
- Keep known issues and unverified risks explicit.
- No production release recommendation until mobile usability, economy, persistence, remote security, purchases, analytics, error rates and recovery have evidence.


## 8. Deterministic test seams

- Pure economy, progression, drop, validation and migration logic should accept dependencies such as clock and RNG as inputs.
- Time-based systems use one injectable clock abstraction; test just before, at and after expiry/reset boundaries without waiting real hours.
- Randomized systems use injected seeded Random instances in tests; production reward randomness remains server-owned.
- Fakes must model both success and failure, including throttling, timeout, unknown write outcome and duplicate callback delivery.
- Prefer testing pure decisions directly, then a smaller number of engine integration tests that verify Roblox behavior.

## 9. Multiplayer and persistence verification

- Test each multiplayer feature with two clients in both join orders; include late join, leave/rejoin during interaction and network latency.
- Test duplicate and concurrent requests, stale requests, slow/failing saves, full inventory, death/respawn and player departure.
- Verify saved data read back after test scenarios; in-memory state alone is insufficient for persistence claims.
- Dupe/security tests run only against isolated mock/test profiles and never against the production universe.
- A fuzz harness must be impossible to invoke from live servers and must have no production DataStore path.

## 10. Physics and asset performance gates

- Static environment geometry should be anchored; visual-only geometry should disable CanCollide/CanTouch/CanQuery unless a specific use needs them.
- Imported meshes need collision-fidelity review; use simple gameplay colliders for complex visuals where appropriate.
- Avoid precise collision fidelity on distant/decorative assets unless required and measured.
- Debug and tester commands are server-authorized per command, gated to the test environment and validated on every invocation.
- Bug reports must derive identity from the server, cap payload size/rate, and avoid collecting unnecessary personal data.

## 11. Test result discipline

Every acceptance row records: build/place version, test class (MOCK/STUDIO/LIVE), device/client count, setup, action, expected result, actual result, evidence reference and status.
- PASS: expected behavior demonstrated.
- FAIL: test ran and behavior failed.
- PARTIAL: only some acceptance criteria demonstrated.
- SKIP: not run.
- UNVERIFIED: evidence is insufficient.
A skipped test never becomes a pass by inference. A clean static-analysis hook is not a security review or runtime proof.
