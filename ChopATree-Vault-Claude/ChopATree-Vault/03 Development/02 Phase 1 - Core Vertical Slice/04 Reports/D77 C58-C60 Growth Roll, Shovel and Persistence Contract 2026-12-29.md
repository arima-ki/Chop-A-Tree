> [!important] D79 terminology amendment — 2026-12-29
> The player-facing plantable-item identity in this report is now Branch, and the conversion asset is the Branch Converter. This amendment changes UI terminology and model requirements only. Preserve technical identifiers `profile.seeds`, `PlantSeed`, `WaterSeed`, and `SeedLuck.*` as internal compatibility names; they are not shown to players. The D77/C58-C60 behaviors, formulas, data-accounting rules, timing, odds, mutation window, shovel outcomes and income start remain unchanged. This remains a design/engineering contract; it is not proof of implementation.

---
title: D77 C58-C60 Tree Growth Roll, Shovel and Persistence Contract
tags: [development, gameplay, tree-growth, silhouette-roll, persistence, datastores, C58, C59, C60]
created: 2026-12-29
updated: 2026-12-29
status: OWNER-APPROVED DESIGN — READY TO IMPLEMENT; implementation unverified
authority: Owner D77/C58-C60; Master Guide v1.5; Field 05; Data and Remotes
---

# D77 C58-C60 — Tree Growth Roll, Shovel and Persistence Contract

> **Status:** C58, C59 and C60 are owner-approved on 2026-12-29 and ready for implementation planning. This report is the engineering contract. It does not claim code, profile fields, inventory grants, animation/VFX assets or runtime behavior exist.

## 1. Final lifecycle

```text
Delivered stump
    | existing 3-second conversion; preserve same SpecimenId/provenance
    v
Branch in inventory
    | owner places on valid clear ground in own plot
    v
PrePlanted
    | no growth and no passive income
    | Branch Luck rises; weather/pet mutation checks may add distinct mutations
    | owner equips permanent Watering Pot and taps/clicks this branch
    v
Watering
    | mutation window closes atomically
    | highest eligible size-luck source is captured
    | server rolls size exactly once
    | save Stage + luck source/value + RolledSize
    v
2.0-second water-pour presentation
    v
2.4-second decelerating silhouette reel
    | cycles Small / Medium / Large / Gigantic silhouettes
    | stops exactly on persisted RolledSize; NOT another RNG roll
    v
Growing
    | passive income begins immediately at this state transition
    | show matching announcement label
    v
1.2-second full-tree reveal
    | final asset/scale supplied by owner/modeler
    v
Growing tree remains active until shovel removal
```

Growth is not automatic on Branch placement. The Watering Pot is the only growth trigger. The former bottom-to-top layered-slice system is rejected; no top-to-bottom layered-slice system is approved.

## 2. C58 — Approved silhouette-roll presentation

### Approved sequence and timing

| Order | Presentation/state | Approved target |
|---:|---|---:|
| 1 | Water pouring into PrePlanted branch | 2.0 seconds |
| 2 | Four-size silhouette reel, fast initially then decelerating | 2.4 seconds |
| 3 | Stop on saved server result and show size announcement | At reel stop |
| 4 | Enter Growing and start passive income | At reel stop |
| 5 | Full-tree reveal at final approved size | 1.2 seconds |

Total presentation target is approximately 5.6 seconds, with the Growing transition and income beginning at about 4.4 seconds after accepted watering (after pour and silhouette reel, before/during the final reveal). The 2.0s / 2.4s / 1.2s values are owner-approved initial presentation targets and must be checked on low-end mobile hardware. They are not cooldowns or gameplay multipliers.

### Size labels

| Server-rolled size | Announcement shown | Existing income multiplier |
|---|---|---:|
| Small | **2× BIG!** | ×1.00 |
| Medium | **4× BIG!** | ×1.50 |
| Large | **7× HUGE!** | ×2.50 |
| Gigantic | **10× GIGANTIC!** | ×5.00 |

The announcement labels are presentation copy only. They do not replace physical size data, alter probability, or directly multiply income. The existing size distribution and normalized luck formula remain exactly as defined in Master Guide §5.6.

### Server/client boundary

- Server validates Pot entitlement, profile readiness/session lock, specimen ID, ownership, plot membership, distance, Stage=PrePlanted and shovel/watering exclusion.
- Server atomically closes mutation eligibility, calculates the highest applicable size-luck source only, rolls one size result and persists the result before it acknowledges the watering action or starts the reveal.
- Client receives the saved size result and animates the silhouette reel. It cannot roll, select, replace or reroll the outcome.
- The reel is an animation of the already-persisted result. It must always stop on that result.
- If the animation/VFX is missing, interrupted, rejected or fails to load, the client displays the correct final size/tree without blocking the Growing transition or income.
- Reduced-motion mode may replace the moving reel with a short fade to the same locked result. This is a presentation fallback only.
- Animation completion must never mutate gameplay outcome. Client-side completion/failure is not the authority for entering Growing; the server owns the state transition.

### Reference-video interpretation

The owner-supplied file `1000092702.mp4` is 43.03 seconds, 576×1024 at 30 fps. The relevant reveal visibly contains a central light/ring contraction, a narrow bright flash and then a tree reveal. At this resolution, intermediate silhouette frames are not individually clear enough to describe with confidence. The cycling of tree silhouettes is therefore taken from the owner's explicit description, while the clip supplies the reveal/flash motion reference.

Ignore the reference game's rarity text, 1/n odds, luck multipliers, XP, currency, prices, rewards and progression. None of those mechanics are imported into Steal a Stump.

### Asset ownership

Owner/modelers supply the Watering Pot model, pouring VFX, four silhouette states/presentation, tree models and full-tree reveal animation. Engineering may define interfaces and connect code to delivered assets, but must not create, redesign, model, animate, author VFX, import, move or position those assets.

## 3. C59 — Approved permanent shovel destruction

- Shovel may remove an eligible PrePlanted branch or Growing tree in the player's own plot.
- Removal is permanent. It returns no branch, stump, coins, refund or replacement and has no rollback/restore path.
- The removed specimen leaves the active plot/inventory record and plot capacity is freed.
- Its unique specimen ID is never reused.
- Tree Index species/mutation discovery history remains. Removing a specimen does not erase previously earned discovery records.
- A specimen in Stage=Watering is locked and cannot be shovel-removed.
- If a shovel removal commits durably before WaterSeed, WaterBranch is rejected. If WaterBranch commits durably first, shovel removal is rejected. The first durable Stage transition wins.
- Server validates profile Ready/session ownership, shovel entitlement/equip, specimen ownership, own plot, reach, confirmation and Stage.
- Server must durably save specimen removal through the existing profile writer before confirming success. A failed or ambiguous save is not shown as a completed destruction; retry the same idempotent operation. A durably acknowledged removal must never be resurrected on rejoin.

## 4. C60 — Approved Branch Luck accounting and persistence

### Logical saved fields per specimen

| Logical field | Unit / purpose |
|---|---|
| Stage | PrePlanted, Watering, Growing; destroyed specimens are removed from active records |
| SeedLuck.OnlineSeconds | Cumulative connected online seconds while the profile is Ready and specimen is PrePlanted |
| SeedLuck.OfflineSecondsCredited | Actual disconnected seconds credited; cap 28,800 seconds per specimen |
| SeedLuck.LastCheckpointAtUnix | Trusted server UTC timestamp of last successfully saved accounting checkpoint |
| Watering.AcceptedAtUnix | Trusted server timestamp at WaterBranch acceptance |
| Watering.LockedLuckValue | Full-precision effective source value captured for the roll |
| Watering.LockedLuckSource | Server-defined identifier for the selected highest applicable source |
| Watering.RolledSize | Exactly one persisted size result |
| GrowingStartedAtUnix | Trusted server timestamp when Stage enters Growing |

These are approved logical field names for the implementation contract, not claims about current serialized ProfileSchema names. Before code, inspect the actual Phase 1 ProfileSchema/ProfileStore, inventory entitlement service and every profile writer. Map these fields to the existing schema. Use an additive versioned migration only if the inspected schema needs one; never assume or rewrite production fields.

### Units and formula mapping

The existing Branch Luck formula uses minutes. Store elapsed time as seconds and convert only when evaluating the formula:

```text
A_minutes = OnlineSeconds / 60
O_minutes = OfflineSecondsCredited / 60
T = min(540, A_minutes + 0.30 × min(O_minutes, 480))
```

The already-approved piecewise Branch Luck curve remains unchanged: start ×1.10; reach ×1.40 at 20 active-equivalent minutes; ×1.90 at 60 minutes; cap ×4.20 at 540 minutes. Offline time is credited at 30% and actual offline seconds are capped at 28,800 per specimen. Do not pre-multiply the saved OfflineSecondsCredited; the formula applies 0.30 once.

### Connected and disconnected accounting

1. Only a successfully Ready/session-locked profile accrues online time. A Loading, Locked, Failed, Lost or Released profile accrues nothing.
2. Every PrePlanted specimen accrues independently and simultaneously. The player's online time is not divided between branches. Online idle time counts; no movement/input detector is required.
3. The active connected segment may remain in server memory between saves. Add it to each eligible branch's OnlineSeconds when checkpointing through the existing profile writer.
4. On clean leave, flush the active online segment and save the final trusted server checkpoint before releasing the session.
5. On rejoin, after a successful Ready/session-locked load, calculate elapsed disconnected time from the last successfully saved checkpoint. Credit only the remaining portion of the 28,800-second per-branch offline allowance, then checkpoint the current trusted server time.
6. If a server crashes and the exact disconnect boundary is unknown, treat the uncheckpointed gap since the last successful checkpoint conservatively as offline. This may under-credit some interrupted online time but cannot award more online progress or double-credit an interval.
7. Once WaterBranch is accepted, Branch Luck accounting stops for that specimen. Offline mutation checks are not replayed; only already-acquired mutations remain.
8. Never accept client-supplied timestamps, elapsed seconds, Branch Luck or profile state.

### Saving strategy

- Use the project's existing single session-locked profile writer. Do not create a new DataStore for Branch Luck or specimen lifecycle state.
- Do not write every second or every frame. Use the existing staggered, dirty-gated autosave to checkpoint accumulated OnlineSeconds and timestamps.
- Use the existing save-soon path for high-value lifecycle transitions: Watering acceptance + saved roll, Growing transition, and shovel destruction.
- On PlayerRemoving, flush the active online segment, save and release through the existing profile/session path.
- On BindToClose, rely on existing parallel saves and bounded shutdown deadline; wait for in-flight leave saves according to the current profile service.
- Do not choose a new save interval or lease length in this design document. Inspect the current ProfileStore/ProfileSchema/loader settings first and preserve the existing lease/interval relationship.

### Crash-safe Watering

1. Validate profile Ready/session ownership, Pot entitlement, specimen owner, own plot, range and PrePlanted state.
2. Without yielding between validation and commit, change Stage to Watering and close mutation eligibility.
3. Capture full-precision Branch Luck and highest valid external source only.
4. Roll once on the server and store LockedLuckValue, LockedLuckSource and RolledSize with Stage=Watering.
5. Durably save the stage, mutation lock and rolled result through the existing profile writer.
6. Only after successful durable confirmation, acknowledge WaterBranch and begin the 2.0-second pour plus silhouette reel.
7. When the reel stops on the stored result, transition Stage to Growing, save the transition through the existing save-soon path, begin passive income and play the 1.2-second reveal.
8. If the server restarts during committed Watering, recover directly to Growing using the saved RolledSize. Do not roll again and do not replay the full pour/reel.
9. If the save result is ambiguous, retry the same specimen transition and stored result idempotently. Never generate a second result.

### Crash-safe shovel destruction

- Validate Stage is PrePlanted or Growing; Stage=Watering is locked.
- Commit specimen removal through the existing profile mutation/writer path.
- Acknowledge destruction only after the removal is durably saved.
- If save status is ambiguous, retry the same removal idempotently. Do not restore a previously confirmed removal.
- For a concurrent WaterBranch/Shovel request, serialize the server state transition; first durable commit wins.

## 5. Required implementation and QA checklist

- [ ] Inspect current Rustudio Explorer and exact Phase 1 source before edits: ProfileSchema, ProfileStore, inventory/tool grant, remote creation list, service loader, Planting/Specimen/Income services and all profile writers.
- [ ] Confirm there is exactly one player-profile writer and a Ready/session-locked mutation API.
- [ ] Map logical fields to the actual schema; write a reviewed additive migration only if required. Test migrations against anonymized/fixture shapes, never production profiles.
- [ ] Reconcile exactly one permanent Watering Pot on successful profile load and after respawn; duplicate/drop/trade paths must not create multiple tools.
- [ ] Test simultaneous per-branch OnlineSeconds accumulation for multiple PrePlanted branches.
- [ ] Test clean leave checkpoint and offline rejoin calculation, including the 8-hour per-branch cap.
- [ ] Test crash gap is conservatively offline and cannot exceed remaining allowance.
- [ ] Test Branch Luck boundary continuity at T=20, T=60 and cap T=540.
- [ ] Test WaterBranch validation, concurrent duplicate requests, profile save failure and ambiguous response.
- [ ] Confirm the saved RolledSize is generated once; the client cannot choose or reroll it.
- [ ] Confirm C58 reel always stops on the saved result; missing asset/reduced motion shows the same outcome.
- [ ] Confirm Growing/income begins at reel stop, not after the 1.2-second reveal.
- [ ] Test Watering recovery across a fresh isolated session: stored result reused, no reroll/full-reel replay.
- [ ] Test shovel remove PrePlanted and Growing, no return/refund, freed capacity, persistent Tree Index history.
- [ ] Test Watering shovel rejection and both WaterBranch/Shovel race orders; first durable state wins.
- [ ] Use isolated Studio test data only. Never use production profiles or production DataStore keys.
- [ ] Label evidence MOCK/STUDIO/INTEGRATION/LIVE. A mock does not prove DataStore persistence or cross-server recovery.
- [ ] Owner-operated Play testing is required where Studio Play is needed; agent tools do not start/stop Play.

## 6. Status and open gates

**Owner-approved / ready to implement:** C58 presentation sequence and labels; C59 permanent shovel destruction; C60 Branch Luck persistence, save strategy and crash-safe Watering/shovel behavior.

**Not implemented or verified:** actual Luau services/remotes, inventory Pot entitlement, profile field mapping/migration, autosave/save-soon integration, reel playback and assets, size roll runtime, shovel handler, real DataStore behavior, mobile timing and all acceptance tests.

**Still OPEN:** C61 Colossal mutation-income mapping and full payout simulation. Modeler assets are supplied by owner/modelers. No Roblox place was saved or published by this documentation work.