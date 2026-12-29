# Runtime API Atlas — Remote, Receipt, Lifecycle and World-Object Crosswalk

**Status:** Original Steal a Stump application notes from a selected deep-review batch of the owner-provided API and Concept Atlas. This is not a copy of the source notes.

## Source notes reviewed

- `ProcessReceipt`
- `ProfileStore`
- `DataStoreService`
- `RemoteEvent`
- `RemoteFunction`
- `PlayerRemoving`
- `BindToClose`
- `HttpService`
- `CollectionService`
- `SetNetworkOwner`

The source atlas is dated in places to an October 2026 API snapshot. Verify version-sensitive behavior against current Roblox documentation before implementation.

## 1. Remote communication contracts

### RemoteEvent

Use `RemoteEvent` for asynchronous client/server requests and server-to-client notifications. Treat every client payload as untrusted.

For Steal a Stump requests (chop, pickup, drop, store, steal, shop purchase, equip, upgrade), the server must validate:
- Player identity from the remote's supplied `player` argument, never from a client-supplied user ID.
- Argument types and structure; reject unexpected instances and oversized strings/tables.
- Finite numeric values and domain-specific bounds.
- Ownership of the referenced plot, tree, stump, tool, pet, or item.
- Current gameplay state, range, line of sight where relevant, cooldown, and per-player rate limit.
- Price and reward from server-owned configuration, never from client-provided amounts.

The server changes authoritative state only after validation. The client can show input feedback immediately, but the server response/state replication wins.

### UnreliableRemoteEvent

Use only when losing an update is acceptable because a newer update replaces it—for example, high-frequency cosmetic or positional presentation data. Do not use it for currency, inventory, purchases, ownership, rewards, or other state transitions that must arrive reliably.

### RemoteFunction

Avoid using a yielding RemoteFunction as the default path for frequent gameplay actions. A yielding callback can produce out-of-order responses; an error can propagate to the invoking client and leave UI flows in a poor state if no timeout/fallback exists.

Prefer RemoteEvents plus explicit request IDs/response messages for asynchronous workflows that need correlation, cancellation, retries, or clear loading states. If a RemoteFunction is retained, keep it bounded, validate inputs, protect server code with appropriate error handling, and design a client timeout/fallback. Never expose raw server error details to clients.

## 2. Receipt processing and purchase guarantees

- The codebase should have exactly one assignment to `MarketplaceService.ProcessReceipt`.
- That one callback routes every supported product ID to the correct server-side grant handler.
- Do not grant from `PromptProductPurchaseFinished` or another client-side signal.
- Make each grant idempotent using the receipt's durable identity so repeated callbacks cannot grant twice.
- If the grant cannot be safely confirmed and persisted, return the platform's not-yet-processed result rather than acknowledging an uncertain grant.
- Serialize or transactionally coordinate receipt grants with the player's profile writer; avoid race conditions between a receipt and an ordinary save.
- Keep product ownership/grant records and resulting inventory/currency consistent across retries and server changes.

**Project gate:** this is an engineering requirement, not approval to add a paid product, alter prices, or change the live economy.

## 3. Profile libraries and DataStore ownership

A profile library such as ProfileStore is a wrapper around DataStore operations that adds profile/session ownership and save lifecycle behavior. Its presence in the atlas is not proof it is installed in Steal a Stump.

Before using or changing a profile library:
1. Inspect the current project for its actual dependency, version, initialization and callers.
2. Confirm there is one profile owner/writer.
3. Check load failure, session conflict, release, retry, autosave, shutdown and migration behavior.
4. Do not run two persistence systems against the same player key.
5. Do not introduce or replace a library without an approved migration plan and isolated tests.

The source atlas describes DataStoreService as durable cross-server storage. Treat request budgets as shared platform resources; inspect budgets for diagnosis, but do not hard-code old quota values.

## 4. PlayerRemoving and BindToClose

These are complementary lifecycle paths, not independent permission to write the same profile concurrently.

- `PlayerRemoving` fires while the Player is still available, so player-owned state can be finalized and saved before references are released.
- On departure, serialize the final save with any autosave or receipt write for that profile. Make save/release behavior idempotent.
- Remove per-player tables, connections, delayed tasks, subscriptions, and character-specific work when their owner leaves.
- `BindToClose` is a final server shutdown opportunity, not a replacement for autosaving.
- Shutdown saves should be coordinated with any in-flight `PlayerRemoving` saves; do not launch duplicate concurrent writes for one profile.
- Save multiple independent profiles concurrently within a bounded shutdown deadline rather than serially waiting on every player.
- A shutdown hook has a finite platform time window. It cannot guarantee recovery from every crash or forced termination.

**Steal a Stump application:** profile lifecycle must cover coins, inventory, owned axes, pets, upgrades, plots and other persisted progression. A test that only exercises a mock profile does not prove actual DataStore/session behavior.

## 5. HttpService and external requests

- Server-side `HttpService` is the boundary for outbound HTTP; a client should request an approved server action rather than attempting to make privileged external requests itself.
- Batch events where possible instead of making one HTTP request per player action.
- Use bounded timeouts, error handling, throttling, and retry/backoff policies that avoid retry storms.
- Keep API keys and credentials out of client code, ReplicatedStorage, logs, and repository files.
- Send only the minimum data needed; define retention and privacy handling for any external telemetry.
- Verify current quotas and service restrictions. The source atlas includes dated quota snapshots that must not be copied into production constants.

No external endpoint, webhook, analytics vendor, or Open Cloud integration is authorized by this guide.

## 6. CollectionService, streaming and tagged instances

CollectionService tags can help attach shared behavior to tagged trees, plots, spawn points, or interactable world objects. They do not remove lifecycle responsibilities.

- Subscribe to tag-added and tag-removed signals, then process already-tagged instances at startup.
- Make setup idempotent so startup enumeration and tag-added events cannot attach duplicate handlers.
- A tag removal, destruction, or client stream-out must release the component's connections and external subscriptions.
- A streamed-out instance may later stream back in; setup must safely support a new lifetime.
- Do not assume tagged descendants are immediately available. Use bounded waits and missing-content handling.
- Keep authoritative behavior on the server; client-side tags or attributes are not proof of permission.

## 7. Network ownership and physics trust

Network ownership affects who simulates an unanchored physics assembly. It is not the same as gameplay ownership or inventory ownership.

- Anchored parts are server-owned; `SetNetworkOwner` applies to eligible unanchored parts in Workspace.
- For gameplay-critical unanchored assemblies, consider explicit server ownership with `SetNetworkOwner(nil)` when server simulation is required.
- Do not blindly force server ownership on every physical object; evaluate responsiveness and performance.
- A client-owned character or assembly can report physics/touch outcomes that the server must not trust blindly.
- Validate gameplay-critical interactions independently: server-side range, state, target, line of sight, and legal movement checks as applicable.

**Steal a Stump application:** stump carrying, bat hits, tree interaction, and any physics-driven object need a deliberate ownership policy. A weld or touch event alone does not prove a legitimate interaction.

## 8. Review checklist

- [ ] Every remote has a documented request schema and server validation.
- [ ] Reliable state changes use reliable transport.
- [ ] Any unreliable messages are replaceable presentation updates only.
- [ ] RemoteFunction calls have bounded work and a timeout/fallback, or are replaced with an asynchronous contract.
- [ ] Exactly one `ProcessReceipt` assignment exists and covers every product ID.
- [ ] Receipt grants are idempotent and durably recorded before success is acknowledged.
- [ ] Profile library and version are confirmed from actual project code.
- [ ] One profile writer coordinates autosave, receipts, PlayerRemoving and BindToClose.
- [ ] Per-player and per-character resources are cleaned up on lifecycle end.
- [ ] CollectionService setup is idempotent and stream-out safe.
- [ ] Network ownership is chosen per physics assembly; gameplay validation remains server-side.
- [ ] HTTP credentials remain server-side and outbound calls are batched/throttled.
- [ ] Tests are labeled MOCK, STUDIO, or LIVE and claims match actual evidence.

## Limits

This crosswalk documents review requirements. It does not establish that the corresponding systems are present in the current Steal a Stump place, nor that any runtime or live-platform test has passed. No production data, place, monetization, external service, or asset was modified.
