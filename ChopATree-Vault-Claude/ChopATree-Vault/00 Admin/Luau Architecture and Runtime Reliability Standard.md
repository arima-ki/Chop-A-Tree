---
title: Luau Architecture and Runtime Reliability Standard
tags: [luau, strict, modules, events, scheduling, reliability, architecture, performance]
created: 2026-12-25
updated: 2026-12-25
status: active-guidance
---

# Luau Architecture and Runtime Reliability Standard

## Purpose

This standard turns the source library's Luau language, type-system, module, scheduling, error-handling, event-lifecycle and performance lessons into Steal a Stump code-review rules.

## 1. Luau is not identical to standard Lua

Roblox uses Luau, a Lua-derived language with its own syntax, runtime, types and Roblox-specific APIs. Do not assume a Lua tutorial or third-party library works unchanged in Luau.

For new or substantially modified code:
- Prefer strict type checking and define meaningful data types.
- Avoid accidental globals and shared mutable state.
- Use explicit nil checks; only nil and false are false-like (zero and empty strings are truthy).
- Remember strings are byte sequences; byte length is not always character count.
- Keep large scripts below compiler/source limits by splitting along real ownership boundaries.
- Avoid deprecated scheduling globals such as wait, spawn, delay and tick; use current task/time APIs after checking current docs.
- Do not silence type errors with repeated any casts. Narrow values with runtime checks.

Type annotations are development-time checks, not runtime validation. A typed remote handler still receives untrusted client input. Validate with type, typeof, IsA, range checks and state checks.

## 2. Strict typing that helps rather than hides bugs

- Define exported types for profile records, service inputs/results and configuration.
- Treat remote arguments as unknown at the trust boundary, then narrow them.
- Check an Instance's class with IsA before casting it.
- Represent optional results explicitly and check before indexing.
- Use tagged result types for operations that can fail for different reasons.
- Keep shared configuration types separate from runtime state.
- Avoid casts to any that make the analyzer stop helping.
- Type public module interfaces even if a legacy dependency is not strict yet.

Strict mode does not prove that a player owns an item, a profile is loaded or a target is in range. Runtime checks remain mandatory.

## 3. ModuleScript boundaries and initialization

A ModuleScript runs when required and returns one value. Its returned value is cached within that Luau VM. Server and each client have separate module environments; Actor contexts can also have isolated module state.

Consequences:
- A module-level table is not shared between server and client.
- Editing a module does not replace the already-cached return value in a running VM.
- A module required by several scripts in the same VM returns the same cached object.
- Initialization order and side effects at require time can create hard-to-debug dependencies.

Architecture rules:
- Use one predictable server entry point and one client entry point per established project architecture.
- Keep ModuleScript top-level code fast and non-yielding.
- Do not wait for Workspace objects, players, DataStores or remotes while a module is being required.
- Separate construction from activation: expose init/start or equivalent lifecycle methods where needed.
- Avoid cyclic requires; extract shared types/helpers into a lower-level module.
- Do not hide remote creation, DataStore writes or event connections inside module import side effects.
- Require dependencies in a known order and fail loudly when required dependencies are missing.

## 4. Yielding and task scheduling

Luau execution is cooperative within each VM. A thread continues until it returns or yields. An unbounded loop that does not yield can freeze that VM.

Use scheduling deliberately:
- Use task scheduling functions for deferred work and timers; check current official behavior before depending on precise frame timing.
- Use the appropriate RunService phase for per-frame work.
- Multiply time-based movement/interpolation by the supplied delta time.
- Store thread handles when work must be cancelled.
- Every repeating loop must have a stop condition, owner lifecycle and bounded workload.
- Avoid task creation for every tiny repeated action if one managed worker can process a queue.
- Do not assume pcall around a function catches errors in separately spawned threads.

Never yield inside a DataStore UpdateAsync transform. Never yield between a final economy validation and mutation unless a reservation/transaction design makes the operation safe.

## 5. Event and connection lifecycle

Every connection needs an owner and an end condition.

For every event-driven system:
1. Handle objects already present.
2. Subscribe to future additions.
3. Handle removals/destruction.
4. Disconnect when the owning player, character, object or service ends.
5. Clear tables and cached references at the same time.

Use one cleanup owner (for example a project-approved cleanup utility) for connections, tasks, tweens, tracks and temporary instances. Do not introduce a new Maid/Trove/Janitor dependency if the project already has an approved equivalent.

Deferred event delivery can mean a callback runs after the related object was removed or state changed. Validate the instance and current state at the beginning of handlers.

For CollectionService/tag-driven systems, process current tagged instances as well as added/removed signals. Clear per-instance state when tags are removed or instances leave the DataModel.

## 6. Error handling and retries

Catch errors at meaningful boundaries, not around every line.

- Wrap platform calls that can fail (DataStore, Marketplace, HTTP, teleport, user lookups) in protected calls.
- Check both whether the call succeeded and whether the returned value is valid.
- Use bounded retries with backoff and jitter for transient failures.
- Do not retry permanent validation or permission errors forever.
- Do not print secrets, purchase data or full private profile contents.
- Keep a structured error category, operation, player/session correlation and safe context.
- Capture tracebacks while the original stack is available when deeper diagnosis is needed.
- Errors in spawned tasks and separate event handlers need their own reporting path.

A missing Instance (FindFirstChild returns nil) is not a thrown error. A remote response that never arrives is not caught by pcall. Design timeouts and explicit result states for those cases.

Promises are not automatically better than plain Luau. Use a promise library only if it is already approved or it materially simplifies cancellation, sequencing and composition. Do not introduce a dependency for a single timer.

## 7. Per-frame and performance architecture

Do not optimize by guessing or relying on tiny microbenchmarks.

Measure the actual hot path first. Convert per-operation cost into total cost:

**Total cost ≈ cost per operation × number of objects × update frequency.**

A cheap operation repeated for every tree, pet and player every frame can become expensive. A slightly slower operation executed only when state changes may be cheaper overall.

- Prefer event-driven state changes over polling.
- Use spatial partitioning or bounded candidate sets when repeated full-world scans are measurable bottlenecks.
- Time-slice nonurgent work.
- Avoid creating/destroying many Instances every frame.
- Reuse query parameter objects in hot spatial-query paths when appropriate.
- Cache stable references, but invalidate them on removal/stream-out.
- Profile memory as well as CPU; allocation and garbage collection can create later frame spikes.
- Benchmark warm-up, multiple rounds, medians and heap changes; test in the actual Studio/runtime/device context.

Parallel Luau is advanced. Use Actors only after profiling proves a compute-heavy workload benefits. It is not a shortcut for ordinary server services or code that mostly mutates Instances. Parallel work requires thread-safety review, explicit synchronization and separate per-Actor state assumptions.

## 8. Project-specific application

For Steal a Stump:
- Tree growth and stump transitions should be event/state-driven, not a per-frame scan of every tree and stump.
- Axe swing input can be locally responsive, but server validation and damage resolution remain authoritative.
- Carrying/hauling should use one managed state/update path and clean up on death, drop, store and disconnect.
- Passive income should use bounded scheduled work, not a loop per visual object.
- Pet followers should be client presentation where possible; authoritative pet ownership and bonuses remain server-side.
- UI should react to state snapshots/attributes/events, not poll every frame.
- Six plots and six biomes must be considered in performance tests; do not use a single-player empty map as the only benchmark.

## 9. Code review checklist

- [ ] New code uses strict types where practical.
- [ ] Every trust boundary validates at runtime.
- [ ] No accidental globals or hidden cross-module mutable state.
- [ ] Module top-level execution does not yield.
- [ ] No cyclic require or hidden initialization side effects.
- [ ] Every task/loop has a bounded workload and cancellation/cleanup owner.
- [ ] Every long-lived event connection is disconnected when its owner ends.
- [ ] Deferred callbacks re-check object/state validity.
- [ ] Platform failures have explicit result handling and bounded retry policy.
- [ ] No yielding inside UpdateAsync transforms or critical transaction windows.
- [ ] Per-frame work uses the correct phase and delta time.
- [ ] Performance changes are supported by profiling on target hardware.
- [ ] Parallel Luau is used only after profiling and thread-safety analysis.
- [ ] Regression tests cover the defect or new behavior.

## Source trail and uncertainty

This original Steal a Stump standard was informed by owner-supplied Luau language, strict typing, ModuleScript caching, task scheduling, event lifecycle, error handling, parallel execution and benchmark references. Several technical details in the source were checked against October 2026 documentation; current APIs and engine behavior must be verified before implementation.


## 10. Serialization and table metatables

Luau tables crossing a remote, DataStore or other serialization boundary must be treated as plain data.

- Do not expect metatables, functions, closures, Instances or object identity to survive serialization.
- Validate data before saving or relaying it; reject NaN, infinities, unsupported types, excessive nesting and unexpected keys.
- Rebuild runtime objects and metatables from validated plain records after loading.
- Keep profile schemas composed of supported primitive values, arrays and dictionaries with documented shape.
- Never let a method-bearing object become the persisted source of truth.

## 11. Instance lookup and lifecycle-safe waits

- Use FindFirstChild when absence is a valid result; handle nil explicitly.
- Use WaitForChild only when the object is expected to arrive, and provide a timeout when indefinite waiting would strand a system.
- A successful WaitForChild does not prove the whole streamed model is present.
- After a yield, revalidate the player, character, target Instance and state before using them.
- For tagged objects, handle both already-existing objects and future additions/removals.
- Do not depend on auto-numbered duplicate names or arbitrary child order.

## 12. Yielding engine APIs and pathfinding

Treat engine calls that yield as asynchronous boundaries:
- Wrap expected-failure APIs (pathfinding, description application, HTTP, DataStore, Marketplace and teleport) in protected calls.
- Check returned status and object validity, not only pcall success.
- Do not hold a gameplay-critical lock while waiting unless the lock has timeout/recovery.
- Pathfinding requests must be rate-limited and triggered by meaningful target/route changes, not every frame.
- Re-check the NPC/character and current goal after ComputeAsync returns; discard stale results.
- Keep AI decision loops non-yielding; schedule expensive work outside the decision tick.

## 13. Physics ownership and server-observed state

- Network ownership determines which machine simulates an unanchored assembly; it does not transfer gameplay authority.
- Do not trust client-simulated position, velocity or Touched events as proof of a valid reward/action.
- Use server-observed range/state checks and explicit spatial-query filters.
- Set server ownership only for assemblies that need authoritative simulation; restore automatic ownership when appropriate and verify the assembly is unanchored/in Workspace.
- Avoid repeated ownership flips, which can cause jitter and extra network work.
- Bounds queries are broad-phase candidates; use exact geometry/raycast/overlap checks when false positives would affect gameplay.

## 14. Luau parallelism and optimization

- Do not introduce Actors/Parallel Luau just because multiple cores exist.
- First profile the real bottleneck and verify the work can be safely partitioned.
- Parallel work must not mutate shared DataModel state outside supported synchronization rules.
- Keep authoritative profile/economy mutations serialized through the established server service.
- A fixed timestep, BulkMoveTo or object pool is an optimization/design choice, not a default requirement. Require measured benefit and regression evidence.


## 15. Luau house style and lifecycle requirements

- New modules use `--!strict`; remote payloads enter as `unknown` and are narrowed by runtime checks. Type annotations are documentation/static analysis, never runtime security.
- Prefer explicit service modules with a small number of entry scripts. Module top-level code defines constants/functions only; side effects belong in explicit `init`/`start` phases.
- Avoid cyclic requires and module-load yields. Extract shared dependencies or inject them during initialization.
- Keep shared configuration immutable (`table.freeze` where appropriate); clone before mutation. Arrays must remain dense; use dictionaries for keyed records.
- Use strict sort comparators with stable tie-breakers. Never depend on unspecified child order or auto-generated duplicate names.
- Avoid deprecated scheduling globals (`wait`, `spawn`, `delay`, `tick)); use `task` APIs and explicit clock semantics.

## 16. Connection and entity lifecycle ownership

Every connection, spawned loop, per-player table entry, per-character resource and tag binder must have a clear owner and teardown path.

- Store connections in a cleanup object (Maid/Trove-style) owned by the player, character, service or entity that created them.
- Clean per-character resources on character removal/death; clean per-player tables on PlayerRemoving.
- With deferred signal behavior, handlers must tolerate the source Instance already being destroyed; use Once for one-shot events rather than hand-rolled disconnect races.
- For CollectionService, connect added/removed signals, enumerate already-tagged instances, and make setup idempotent. Client binders must handle streaming in/out repeatedly.
- Do not create per-object Heartbeat connections when one shared scheduler can handle the workload.

## 17. Failure handling and asynchronous boundaries

- Distinguish programmer bugs from expected service failures. Do not hide whole gameplay handlers inside broad pcall.
- Wrap only expected-failure boundaries (DataStore, HTTP, Marketplace, teleport, pathfinding, text filtering) and return an explicit success/failure result.
- Retries must be capped, exponential, jittered, idempotent and revalidated after waits. Never retry a failed player-data load as an empty profile.
- A spawned thread's failure is not automatically caught by the caller's pcall; report it at the thread boundary with a useful traceback.
- Timeouts and cancellation must be designed for long-running tasks. Re-check player/character/target identity after every yield.

## 18. Luau types, serialization and player-generated text

- Type remote payloads as unknown at the boundary, validate table shape and every field, then narrow. Check finite numbers, integer requirements, string lengths and allowed keys.
- Keep DataStore/remote records plain and versioned; do not expect metatables, functions, Instances or buffer references to retain object identity across boundaries.
- Buffer formats require explicit byte layout, versioning, bounds checks and writer-reader round-trip tests. Use buffers only when profiling justifies the complexity.
- All player-written text visible to another player must be filtered on the server for its audience. If filtering fails, show nothing/neutral placeholder; never display the raw string. Use platform chat for chat.
- String limits for player-facing text should account for UTF-8 code points, not just byte length. Use dedicated formatters for displayed currency, time and quantities.

## 19. Performance evidence

- Profile with MicroProfiler/Script Profiler on the target device before optimizing.
- A benchmark must warm up, run multiple rounds, prevent dead-code elimination, report median and heap delta, and account for object count × update rate.
- Avoid per-frame allocations, unbounded loops, per-instance connections and high-frequency polling. Stagger periodic work.
- Parallel Luau, native codegen, buffers, object pools, fixed-step loops and bulk movement are optional optimizations; require a measured bottleneck and regression tests before adopting them.
- Never use desktop benchmark results as proof of acceptable performance on the owner's Android test device.

