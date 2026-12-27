# Dropbox Knowledge Application — Batch 02: Gameplay, Inventory, RNG, Pets and Progression

> [!warning] Reference application note — not current design authority (2026-12-27)
> This file records a task-specific application of external LihFolk knowledge at an earlier date. Its proposal/open labels are a historical snapshot, not the current approved gameplay contract. Owner Decisions D43/D45-D58 subsequently finalized chopping contribution, totems, Index, leaderboards, Colossal rewards, mutation values, hauling, coin packs and ordinary-tree HP/income/size values. Owner Decisions D60-D62 later finalized Legendary stump lifetime, Colossal contest-drop position and per-biome tree-slot replacement.
>
> In particular, any text below that still says S3 threshold/ownership is DRAFT, Legendary stump lifetime is unresolved, global six-rarity probabilities are the active spawn pool, or Colossal physical specimen ownership is automatic has been superseded. Consult Master Guide v1.4, Decisions D39-D62, the current Conflict Register and Fields 03/04/07 before using this note. Preserve its engineering knowledge, but do not implement its historical proposed contracts.

**Status:** Original Chop A Tree application guide, paired with a path-preserving source-reference mirror.
**Date:** 2026-12-26.
**Design authority:** Nugget Concept Master Guide v1.4 and latest owner-approved decisions.
**Implementation evidence:** Repository Script Registry, Phase 1 Kickoff/Implementation Plan, and latest Phase 0 engineering records.
**External source topics:** Inventory systems, progression, economy, RNG/rarity/pity, pets/hatching, purchase flows and status-effect stacking in LihFolk Vault V2.

## 1. Important distinction

The Dropbox source library contains complete worked systems for several Roblox genres. Those examples are technical references, not automatic approval to add their features or content to Chop A Tree.

Use the source's engineering patterns only where they fit the current game design. Do not import its example pet species, egg contents, drop rates, pity rules, inventory features, purchase model or UI as new Chop A Tree design decisions.

The source Pet Hatching and Following worked build explicitly describes its code as reviewed, not run. Treat its code as reference material, not production-ready implementation.

## 2. Current Chop A Tree state boundary

The current active design authority is Nugget Concept Master Guide v1.4. It separates APPROVED, DEFERRED, REJECTED, DRAFT and OPEN items. The implementation plan and Script Registry record the Phase 1 extraction services as absent in the last documented source inspection. The PR #76 merge improves Phase 0 profile serialization and hauling migration; it does not prove that tree extraction, stump carrying, bat combat, pets, shops or gameplay HUD are implemented.

Before writing any gameplay service, refresh the live Rustudio place and current code. Reconcile the exact script paths, ModuleScript dependencies, remotes, Config, profile schema and current test state. Never infer implementation from a plan or this document.

## 3. Core extraction loop: proposed engineering contracts

The product loop is: find a tree, compete for extraction, chop it, secure the stump, deliver it, convert/plant, grow income, display and upgrade. Preserve this focus; avoid adding systems that distract from extraction and stump ownership.

### 3.1 Tree spawning and identity

- The server chooses when and where an ordinary tree spawns. Clients do not create trees or choose rarity.
- Every spawned tree needs a stable server-owned identity and a clear lifecycle. A request should refer to the tree by a bounded identifier, not send a client-created Instance or arbitrary position as authority.
- Rarity and tree statistics must come from one server-owned, versioned configuration table.
- Event trees remain a separate classification; do not insert the Colossal event into the ordinary Common-to-Secret ladder.
- The six approved ordinary rarities are Common, Uncommon, Rare, Legendary, Mythical and Secret. Actual spawn probabilities, HP and income multipliers remain subject to the latest approved complete table. An example probability in a reference note is not a game decision.

### 3.2 Chopping and contribution

The client sends swing intent. The server validates:

- Player and character are present and in a valid state.
- The requested axe is actually owned and currently equipped in server state.
- Swing cadence/cooldown is valid.
- Target tree exists, is alive, is in an allowed world area, and is within the approved range and line-of-sight rules.
- Payload shape, numeric values and any action token are valid.
- The request is not a duplicate or a rate-limit violation.

The server calculates damage from the approved axe Config and updates tree health and contributor tracking. Do not accept client damage, axe tier, contribution totals, finishing-hit status or stump reward selection.

**Design gate:** contributor threshold, ownership-selection and tie rules are not to be invented. The Master Guide marks participation details DRAFT/OPEN. Keep the service interface capable of recording accepted damage, but do not grant contribution-based rewards until the latest owner decision explicitly settles the qualification rules.

### 3.3 Stump state machine

The server owns the stump lifecycle. The approved state names are:

- `Standing`: attached to the source tree before extraction.
- `Dropped`: physical stump exists in the world and may be picked up.
- `Held`: one player currently carries it.
- `Stored`: delivery has placed it into the owner's inventory/specimen record.

Only valid transitions are accepted. Enforce one stump identity, one current carrier, and at most one carried stump per player. A client cannot set a stump's state or carrier by writing an attribute.

The external inventory note's plan-then-apply rule applies directly: validate current state, calculate the complete transition, then update state without yielding. Bat hit, player death, disconnect, out-of-bounds, pickup, drop and lobby delivery must share one transition authority so two systems cannot disagree about who owns a stump.

Timer and respawn details must follow the newest owner-approved stump rules. The current design notes contain a historical Legendary lifetime ambiguity; do not copy a timer from an older external example. Treat a new owner clarification as the authority and record it in the Decisions log before coding.

### 3.4 Theft and bat interaction

The client requests a swing; the server validates target eligibility, valid biome area, cooldown, distance/cone and line of sight. Lobby and entrance-strip safety must be enforced by server-known zone membership, not by client UI state. A successful hit may cause the target's currently held stump to drop; a hit against a non-carrier must not fabricate a stump.

The hit itself and the later theft are separate events. Increment a theft statistic only when a different player successfully picks up the dropped stump, not merely when a bat connects. Apply the approved immunity windows server-side, including while the protected player is not carrying a stump. Prevent simultaneous hit/pickup requests from producing double ownership.

### 3.5 Delivery, conversion, and planting

Entering the lobby while carrying a stump triggers server-validated automatic storage. This is a zone transition, not a client-confirmed reward. The stored specimen retains the required species/rarity/mutation/provenance identity. Delivery itself does not grant coins.

Seed conversion and planting are separate transactions. A conversion consumes one eligible stored specimen and creates its approved seed/specimen result exactly once. Planting verifies plot ownership and clear placement bounds, locks the approved size result, and creates one income-producing tree. Shovel removal must follow the approved rule and must not create a refund unless the design explicitly says so.

## 4. Inventory architecture

The external inventory examples reinforce a useful separation:

- The profile stores item data and stable identities.
- The server owns the authoritative inventory catalog, ownership, equip state, item stats and capacity.
- A Roblox Tool/model is a runtime representation of an equipped item, not the saved inventory itself.
- Non-fungible specimen/pet/axe copies need stable unique IDs if each copy can have its own state or provenance.
- Use dense arrays for ordered lists and stable string IDs for unique-item maps; avoid sparse arrays and arbitrary client-chosen keys.
- Resolve item definitions from server Config. Do not store trusted item power or price in a client-provided payload.
- Send only the player's own inventory snapshot/diff to that player. Do not replicate every player's full inventory to everyone for convenience.
- For any future bulk destructive action, protect equipped/locked/special/trade-busy items and use a server-issued one-time quote/commit flow. These protections are an engineering pattern, not approval to add favorites, locks, salvage, fusion or trading features now.

The current game design does not authorize new inventory UI or convenience features just because the external worked build contains them. The Tree Index, specimen inventory and Pet Index must follow the approved game specifications.

## 5. Axes, shops and purchases

Use server Config for all prices, products, upgrade outputs and ownership. The client's displayed price is informational; the server recomputes the actual cost at commit time.

For coin-only purchases such as approved axes:

1. Check that the profile is loaded and writable.
2. Resolve the item ID in a server-owned catalog.
3. Check current ownership and whether it is a valid re-equip.
4. Check integer-safe sufficient coin balance.
5. Apply the coin deduction and ownership/equip change in one non-yielding transaction.
6. Mark the profile dirty through the existing persistence owner.
7. Return the authoritative result to the client.

Buying an owned axe again must not charge a second time when the design specifies free re-equipping. The approved axe ladder permits purchasing in any order; do not create sequential locks.

The four approved shop placements do not approve shop UI layouts. Do not create or place visual shop assets from the external examples. Do not infer additional monetization products from the source shop worked build. Developer Product receipts remain on the one approved receipt-processing path; a client remote or purchase-finished prompt is never proof of payment.

## 6. Eggs, pets and random outcomes

Approved egg identity and rarity mapping:

| Egg | Rarity |
|---|---|
| Wild | Common |
| Enchanted | Uncommon |
| Ancient | Rare |
| Primal | Legendary |
| Mystic | Mythical |
| Eternal | Secret |

Egg contents, pet species, pet appearances, passive abilities, statistics, acquisition rules, exact odds and equip capacity remain OPEN in the content registry. Do not fill these holes with external sample data.

When owner-approved content tables exist:

- Server rolls use a dedicated server-side `Random` object. Client requests hatch; server decides and records the result.
- Keep one versioned odds/config source for both the server roll and player-facing odds display. Never hand-type an odds label separately.
- Separate weighted-selection tables from independent per-item chance checks. Validate tables at startup: unique IDs, finite non-negative weights, valid totals, known rarity keys, bounded nesting and no missing definitions.
- Calculate expected rates from the actual roll algorithm. For pity systems, include exact counter reset/interaction rules and evaluate multi-hatch batches sequentially. Do not add pity unless the owner approves the mechanic and its disclosure.
- Store the resulting pet with a stable unique ID, not merely as an ambiguous ordinal position or kind count when per-copy identity matters.
- Equip/delete/equip-best requests are server-validated, rate-limited, ownership checked and subject to the approved capacity.
- Cosmetic following should be client-rendered from server-approved equipped pet identities. Avoid server-owned physics assemblies for every pet; profile and measure any per-frame client render loop and cull distant pets.

The current Master Guide allows one Robux Luck Developer Product affecting size luck with required odds disclosure. It does not authorize treating every egg as a Robux product. Any paid-random-item design must be separately reviewed against current Roblox policy and the approved design; no external note overrides that gate.

## 7. Progression and modifier stacking

Use the active game Config as the single source of truth for permanent progression. The integrated hauling/speed track has six paid levels and a fixed one-second haul interval; PR #76 added rate-preserving migration logic for legacy speed data. Temporary boosts must remain separate from permanent progression and must not be accidentally converted into a permanent upgrade.

For effective stats, use a central calculation pipeline with a written order:

1. Base value from the server catalog.
2. Approved flat additions.
3. Approved additive percentage bonuses.
4. Independent multiplicative bonuses, only where the design specifies multiplication.
5. Final hard clamps and eligibility rules.

Tree mutation income multipliers are explicitly multiplicative and vary by tree rarity. Do not apply a universal multiplier from an old external example. Totems, weather, paid luck and temporary boosts must use their own approved interaction rules. No separate service may independently overwrite `WalkSpeed` or another shared stat property; one authoritative movement/stat owner computes the final result.

## 8. Economy telemetry and tuning

Maintain an explicit list of coin faucets (passive income, approved gameplay rewards, sales/refunds if any) and sinks (axe purchases, approved upgrades, totems and other owner-approved spending). Measure value created and destroyed by source and progression stage.

Useful aggregate metrics include:

- Coins created and removed by source per hour.
- Time to each approved purchase at representative progression points.
- Passive income by planted tree count and mutation mix.
- Haul output and boost usage.
- Purchase failures by reason (insufficient coins, already owned, profile unavailable, invalid product).
- Egg hatch counts and observed rarity distribution after owner-approved odds exist.

Do not emit an analytics event for every passive-income second or every frame. Aggregate or sample at sensible intervals through the existing Analytics wrapper. Prices are not changed from intuition alone; use measured playtest results and record an owner-approved tuning decision. Respect the approved coin cap and number-precision limits.

## 9. Mobile inventory and pet presentation

Inventory, Index, egg and pet presentation must be touch-first and responsive. On large inventories, avoid rebuilding hundreds of UI objects on every update; use paging/virtualized rendering once profiling justifies it. Preserve a stable sort order so the list does not jump around after each update.

For cosmetic followers, the source pattern offers local rendering, frame-rate-independent smoothing, snap-on-teleport, distance culling and non-colliding/non-queryable pet models. Treat any specific distances, pet counts or per-frame raycast budgets as source examples, not approved game constants. Profile on the baseline phone and in a full six-player scene before adoption.

## 10. Required tests for these systems

| Test | Type | Expected result |
|---|---|---|
| Two simultaneous chop requests against the same tree | MOCK + STUDIO | Server applies only valid cadence/damage; no duplicate stump creation |
| Client sends fake axe tier/damage/price/reward | MOCK + STUDIO | Server ignores/rejects client-authored outcomes |
| Pickup requests from two players in same time window | MOCK + STUDIO | Exactly one carrier wins; no duplicate stump |
| Bat hits carrier and non-carrier | STUDIO | Carrier may drop one stump; non-carrier does not create one |
| Bat hit inside lobby/entrance strip | STUDIO | Rejected by server zone validation |
| Two players attempt pickup after bat drop | STUDIO | One successful transfer; theft counter only after successful rival pickup |
| Death/disconnect/out-of-bounds while carrying | STUDIO | One deterministic drop/cleanup; no phantom held stump |
| Automatic lobby delivery repeated twice | MOCK + STUDIO | Stored once; no coin reward from delivery |
| Buy axe twice / re-equip owned axe | MOCK + STUDIO | First purchase deducts once; re-equip is free where approved |
| Purchase with concurrent requests | MOCK + STUDIO | No double charge or double grant |
| Egg hatch with forged ID/insufficient balance/duplicate request | MOCK + STUDIO | Invalid requests rejected; one server-generated result per accepted hatch |
| RNG frequency test | MOCK | Observed distribution within statistical tolerance of exact config |
| Pity multi-hatch boundary | MOCK | Every roll advances/resets counters according to documented rule |
| Pet equip beyond cap / unowned pet | MOCK + STUDIO | Rejected; inventory remains unchanged |
| Rejoin after item/egg/axe transaction | STUDIO isolated test store | Saved state restored; no real-player/production key touched |
| Six-player scene with pets and inventory UI | STUDIO on baseline phone | No material frame-time/memory regression; record measurements |

Mocks prove logic only. Studio integration proves real Instances/remotes within the test place. Neither proves production DataStore, cross-server or live purchase behaviour without a separately approved LIVE test.

## 11. Implementation sequence

1. Refresh current Rustudio and repository source inventory.
2. Lock the world/asset interface contract with the owner/modelers before wiring physical tree, stump, station, shop, zone and plot models.
3. Implement tree identity/spawn and chop validation.
4. Implement stump state machine and deterministic pickup/drop/theft tests.
5. Implement bat validation and lobby/biome boundaries.
6. Implement automatic delivery and specimen inventory.
7. Implement seed conversion and planting.
8. Implement server income and six-level hauling interaction.
9. Implement approved axe coin purchases and re-equip.
10. Add egg/pet systems only after owner-led content definitions and odds are final.
11. Add touch-first UI and local cosmetic presentation after remote and data contracts are stable.
12. Run staged MOCK and STUDIO acceptance with up to six players; measure on the baseline Android device.

Do not start a later system while its required design values, asset interface or upstream state machine remain unresolved.

## 12. Source references reviewed

LihFolk Vault V2:

- `Tools and Inventory Systems`
- `Progression Levels and Unlocks`
- `Economies and Currencies`
- `Drop Tables Rarity and Pity Systems`
- `RNG Drops and Luck Systems`
- `Pet Hatching and Following End to End`
- `Shop with Game Passes and Developer Products End to End`
- `Status Effects Buffs and Stacking Rules`
- `Saved Inventory End to End`

Chop A Tree authority sources:

- `Nugget Concept Master Guide.md` v1.4
- `Content Registry.md`
- `Script Registry.md`
- `Phase1 Core Vertical Slice Implementation Plan.md`
- PR #76 profile-serialization and rate-preserving hauling migration merge

## 13. Evidence limitations

- The current Roblox place was not modified by this documentation batch.
- No gameplay service was implemented or tested in this batch.
- Source worked-build scripts were not copied into active game code.
- The source Pet Hatching worked build says reviewed, not run.
- No RNG simulation, benchmark, Blender script, hook or asset pipeline was executed here.
- All design OPEN/DRAFT constraints remain open; this document does not close them.
