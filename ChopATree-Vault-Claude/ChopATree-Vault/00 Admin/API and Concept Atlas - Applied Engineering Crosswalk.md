# API and Concept Atlas — Applied Engineering Crosswalk

**Status:** Source inventory complete; selected high-impact notes reviewed; this document is an original Steal a Stump application guide, not a copy of the source atlas.

**Source location:** Owner-provided Dropbox `AI Agent Knowledge/57 API and Concept Atlas`.
**Inventory checked:** 310 files total: one Start Here index and 309 short API/concept nodes. The Start Here page describes the 309 nodes and explicitly warns that atlas entries are navigation summaries; the linked full notes hold the detail, code, and trust labels.
**Review depth:** This batch deep-reviewed the Start Here index and the notes for `UpdateAsync`, `Replication`, `Cooldowns`, `Developer Products`, `MessagingService`, `Subscriptions`, `Funnels`, `Quests`, and `Open Cloud`. Other atlas nodes were inventoried, not all individually deep-read. The source's API snapshot references an October 27, 2026 documentation build; verify current Roblox documentation before implementation.

## 1. How both agents should use the Atlas

The Atlas is a retrieval index, not an implementation specification.

1. Identify the system being changed.
2. Find the matching API or concept node.
3. Open the full source note linked by that node before relying on detailed claims.
4. Check the note's trust labels, date, and source references.
5. Compare the guidance with the current Steal a Stump architecture and live code.
6. Verify version-sensitive API behavior against current Roblox documentation.
7. Record the applied decision and test evidence in the project vault.

Do not treat a short node, generated cross-link, or old API snapshot as proof that a method still exists or behaves the same way.

## 2. High-impact rules applied to Steal a Stump

### 2.1 Player data and UpdateAsync

- Keep player-profile writes behind one clearly owned data/persistence module.
- Use session ownership/locking so two servers cannot independently write the same active profile.
- The session lease and the profile update must be coordinated in the same atomic update operation where the chosen data library requires it.
- Do not replace this with a simple `GetAsync` followed by `SetAsync` for active player data.
- Treat retries, player departure, server shutdown, failed loads, and stale ownership as first-class cases.
- Never interpret a successful mock test as proof of real DataStore persistence or cross-server locking.

**Steal a Stump application:** currency, axes, stump inventory, pets, plot ownership, upgrades, and progression must have a single authoritative persistence path. Never create a second writer to “quickly” save one subsystem.

### 2.2 Replication and animation

- Replication keeps client DataModels approximately synchronized with server-owned state; it is not instantaneous.
- Classify each state as server-authoritative, replicated presentation state, or client-only presentation.
- Design late-join behavior: a player joining after an event begins must receive enough current state to render the correct world.
- Animation playback that must replicate should follow Roblox's supported Animator replication path and valid rig/ownership setup.
- Do not assume a local cosmetic effect is authoritative gameplay.

**Steal a Stump application:** the server decides tree health, chop rewards, stump state, theft eligibility, plot ownership, and income. Clients may immediately show swing animation, hit feedback, sound, particles, and UI prediction, but must reconcile to the server's accepted result.

### 2.3 Cooldowns and client prediction

- A client clock starts when the player presses an input; the server clock starts when the request reaches the server. These are not identical under latency.
- The server enforces cooldown eligibility using server-owned timestamps/state.
- The client may predict the visual cooldown for responsiveness, then correct it using the server's authoritative timing.
- Never allow a client timestamp or local cooldown flag to authorize a reward, hit, purchase, or other gameplay outcome.

**Steal a Stump application:** axe swing cadence and bat cooldowns must be enforced on the server. Client animation can begin immediately, but the server validates tool ownership, character state, range/target, cooldown, and rate limits before changing tree or stump state.

### 2.4 Developer products and purchases

- A developer product is repeatable; its grant must be handled through the server receipt-processing path.
- Do not grant a product merely because a client-side purchase-finished signal fired.
- Receipt handling must be idempotent: retries or concurrent processing must not duplicate the reward.
- Persist the receipt/grant state safely before acknowledging success.
- Keep game-pass ownership checks distinct from developer-product receipt grants.
- Refund/chargeback and subscription lifecycle details require their own supported platform workflows and current policy review.

**Steal a Stump application:** no client request may directly add coins, pets, eggs, boosts, or inventory. The server validates and grants. No new paid product or monetization behavior is authorized by this technical guide; the owner must approve product design and live economy changes.

### 2.5 MessagingService and cross-server state

- Use MessagingService for cross-server notifications, not as the durable database.
- A server may miss a message; therefore a message alone cannot be the only record of a critical state transition.
- Persist authoritative state separately and make subscribers reconcile from that durable source.
- Wrap publish/subscribe operations in error handling and implement bounded retry/recovery behavior.
- Treat rate limits and shared budgets as version-sensitive; verify current platform limits rather than copying old numeric quotas.

**Steal a Stump application:** if future global events, restocks, or server-wide announcements are added, persist the event state and schedule first. Messages should tell servers to refresh/re-read state, not be the only source of truth.

### 2.6 Quests and stable progression data

- Separate quest definitions from quest progress.
- Use stable quest identifiers, not array positions or generated list indexes as persistent identity.
- Keep quest-specific logic modular rather than growing one large conditional chain.
- Version saved progress and define how removed or changed quest definitions are handled.
- Keep quest tracking separate from unrelated gameplay handlers through explicit events/signals or a project-approved interface.

**Steal a Stump application:** future daily/biome/challenge quests should track stable IDs and server-observed progress. Do not add a quest framework until the feature is approved and its scope is defined.

### 2.7 Analytics funnels

- Instrument player journeys as ordered stages, such as join → spawn → first chop → first stump pickup → return/store → first upgrade.
- Version funnel names when stage order or meaning changes; otherwise historical comparisons become misleading.
- Diagnose the stage where players stop progressing rather than treating CCU or total sessions as the only explanation.
- Analytics events must not become the authority for currency, inventory, purchases, or progression.

**Steal a Stump application:** first-session funnel instrumentation can help identify confusing mobile controls, unclear plot assignment, weak first-chop feedback, or a confusing return/store step. Event names and privacy/policy handling must be approved before live telemetry is added.

### 2.8 Open Cloud and external automation

- Open Cloud is an external API surface, not a reason to expose credentials in client code.
- Scope API keys to the minimum required resources and operations; protect secrets server-side or in approved secret storage.
- Batch and throttle external requests; do not issue one external request for every player action.
- Verify current quotas, authentication rules, and endpoint behavior before building automation.
- Publishing places, modifying live configuration, or changing production data remains approval-gated.

**Steal a Stump application:** do not use Open Cloud as an improvised way around the mobile workflow or as a second unsupervised production pipeline. Any future integration needs a documented purpose, minimum permissions, rate limits, failure behavior, and rollback plan.

## 3. Implementation review checklist

Before approving a system change, both agents should answer:

- [ ] Which server-owned state changes?
- [ ] What exact client request or server event triggers it?
- [ ] What runtime validation is performed?
- [ ] What happens if the request is duplicated, delayed, malformed, or retried?
- [ ] What is the single authoritative writer?
- [ ] What state must replicate to existing clients and late joiners?
- [ ] What is persisted, and how are schema changes migrated?
- [ ] What happens on player leave, character respawn, server shutdown, or failed load?
- [ ] What does the client predict, and how does it reconcile?
- [ ] Which tests are MOCK, STUDIO, or LIVE?
- [ ] What evidence proves the behavior, and what remains unverified?
- [ ] Does the change touch production data, monetization, publishing, external spending, or destructive assets? If so, obtain owner approval first.

## 4. Source notes reviewed in this batch

- API and Concept Atlas Start Here
- UpdateAsync
- Replication
- Cooldowns
- Developer Products
- MessagingService
- Subscriptions
- Funnels
- Quests
- Open Cloud

This is a selected deep-review batch. The remaining 300 atlas nodes are not represented as individually deep-reviewed merely because they were inventoried or fetched in earlier batches.

## 5. Known limits

- The source atlas is a generated index. Its short summaries can omit conditions, exceptions, and implementation context.
- The source notes include dated Roblox API/policy snapshots. Current official documentation takes precedence for version-sensitive behavior.
- No source scripts, hooks, benchmarks, or Blender automation were executed as part of this review.
- This document does not prove that any corresponding Steal a Stump system is implemented or tested. It defines review criteria for future implementation work.
