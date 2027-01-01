---
title: D95 Mutation Guard and Incubation HUD Implementation Contract
created: 2027-01-01
authority: Owner clarification following D94; Master Guide v1.5
status: OWNER-APPROVED IMPLEMENTATION REQUIREMENTS / NOT YET IMPLEMENTED
---

# D95 — Mutation duplicate guard, persistence, lifecycle arbitration and incubation HUD

## Owner direction

The server must recognize the mutation types already attached to each Branch. Once a mutation type has been successfully applied to a specimen, no later weather, pet or other provider may roll another chance for that same mutation on that specimen. Different mutation types remain eligible during Pre-planted incubation.

The owner supplied a Grow a Garden image as a visual reference for a readable list of acquired mutations. Steal a Stump must show the current mutation set in a right-side HUD/label associated with the Pre-planted Branch. The reference establishes the information purpose and placement direction; it does not authorize copying the other game's exact visual design. Owner/modelers continue to supply all physical models and visual assets.

The owner directed that the previously identified mutation-system risks be implemented, not left as documentation-only observations. This record defines the implementation and acceptance requirements. It does not claim that runtime work is already complete.

## Binding rules

1. **One successful copy per mutation type per specimen.** The server checks the specimen's authoritative mutation set before a provider performs its chance roll. If that mutation is already present, reject the attempt without consuming another RNG roll, changing the set, changing income, or producing a duplicate.
2. **Different mutation types may accumulate.** Every distinct successful mutation is retained permanently through watering, growth and rejoin. Preserve the existing D94 additive income formula and all approved mutation values.
3. **Failed chance is not ownership.** If a valid chance roll fails, do not add the mutation. A later legitimate provider opportunity may try again while the specimen remains Pre-planted. A successful mutation permanently closes further attempts for that type.
4. **No duplicate race.** Mutation application is a server-owned, non-yielding check-and-commit operation. Concurrent providers for the same specimen/type must serialize or use an in-flight reservation so only one chance is evaluated at a time. Release a temporary reservation after a failed roll; commit the type permanently after success.
5. **Incubation-only window.** Mutation providers may apply mutations only while the specimen is in the authoritative Pre-planted Branch state. Once accepted watering begins, no new mutation can be applied. Growing, removed, missing, unowned or invalid specimens reject mutation attempts.
6. **Watering arbitration.** Mutation application and accepted watering must share one server-side state transition boundary. If a mutation commits first, watering captures it. If watering commits first, later mutation attempts are rejected. There must be no yield between checking the state and committing either transition. The watering result and locked mutation set must be saved through the existing profile writer before the system acknowledges durable completion.
7. **Persistence.** Every successful mutation is stored on the same unique specimen record through the existing session-locked profile writer and dirty-save path. Rejoin restores the exact mutation set. Do not create a second DataStore writer, new independent save path, per-second writes, or a new profile migration unless inspection proves one is required. Any required additive schema change must be versioned and tested with isolated data.
8. **Server-truth HUD.** The right-side incubation HUD/label displays the authoritative set of successfully acquired mutations for the relevant Pre-planted Branch. It updates when a mutation is successfully committed, on selection/target change, on profile restore and when the Branch enters/leaves the Pre-planted state. It must not display a client-predicted or merely attempted mutation. Empty state must be clear and must not imply an unearned mutation.
9. **Mobile and readability.** The HUD must remain readable on phone screens, respect safe areas, avoid blocking movement/touch controls, handle long mutation lists without clipping (scroll or compact wrapping), and have a defined empty/hidden state outside incubation. Use responsive layout and server-fed data. The exact final art treatment remains subject to the supplied game UI style; no AI-authored visual asset is required.
10. **Income integration.** Tree income must use the committed mutation set and D94's additive mutation factor. Do not count a rejected duplicate twice. Do not change D93 size-luck stacking or D92 Tree Index rules.
11. **Scope boundaries.** Preserve D94's 14 ordinary mutation types and values, distinct-type stacking, Notorious qualification timing, D93 size luck, D92 species-only Tree Index, D92 permanent shovel removal and the first durable Watering/Destroyed arbitration. Celestial/Colossal remains separate under C61.

## Required implementation review

Before code changes, inspect the current authoritative Rustudio place and the existing GitHub candidate source. Map:
- mutation provider entry points and provider ordering;
- specimen identity and mutation serialization;
- profile schema, session lock, writer and dirty-mark API;
- watering transition and its save/acknowledgement path;
- income recomputation/replication;
- existing HUD architecture, target/selection binding, safe-area and mobile layout;
- remote, prompt and rate-limit boundaries.

Do not add a parallel service, remote, profile writer or UI framework if an existing component can be extended. Compare current source against its exact base before writing; cancel/re-read on stale changes. Do not use Undo in a shared place. Do not start or stop Play through agent tools.

## Acceptance tests

All tests use isolated test profiles/place data. No production DataStore key or real player profile may be used.

| Test | Required result |
|---|---|
| Same mutation already present | Server rejects before another RNG roll; mutation set and income remain unchanged |
| Same mutation from two providers at once | At most one chance evaluation; at most one stored copy |
| Different mutation types | Both can succeed and remain in the set |
| Failed chance | No mutation stored; a later valid opportunity remains possible |
| Mutation during incubation | Valid successful application is stored, marked dirty and replicated to HUD |
| Mutation after watering starts | Rejected; no set or income change |
| Mutation/watering race | Exactly one serialized order; watering captures all mutations committed before it, none after |
| Leave/rejoin | Exact distinct mutation set restored; HUD rebuilds from restored server state |
| Income | D94 additive factor includes each committed distinct type once and only once |
| Invalid ownership/state/range/provider request | Server rejects without changing another player's specimen |
| HUD long list | All mutations remain discoverable without clipping or blocking mobile controls |
| Six-player integration | One player's mutation state and HUD never leak into another player's plot |
| Save failure/unknown outcome | No false durable-success acknowledgement; retry cannot duplicate or reroll a committed mutation |

## Verification requirements

- MOCK can verify pure dedupe, state arbitration, and income functions only.
- STUDIO must verify server/client replication, UI state, provider timing, mobile layout and isolated-profile persistence.
- INTEGRATION must verify two or more clients, concurrent provider requests, watering races, leave/rejoin and session contention.
- LIVE remains SKIP until separately authorized by the owner.
- PASS requires observed expected behavior and recorded evidence. Compilation alone is not a functional pass.

## Current status and risks

- Design requirements: recorded under D95.
- Runtime implementation: NOT STARTED / UNVERIFIED in this documentation checkpoint.
- Rustudio: unavailable during this session because its browser tab is disconnected or backgrounded.
- Current place version/source: not inspected in this session.
- Candidate branch `gameplay/version-84-backend-foundations-2026-12-31` is known from prior checkpoint but must be re-fetched and reviewed against current main and current Rustudio source before code is applied.
- No Luau, Config, profile schema, DataStore, place, asset, live setting or player data is changed by this record.


## Candidate source inspection — known Version 84 backend branch

A read-only inspection of `gameplay/version-84-backend-foundations-2026-12-31` found these pre-D94/pre-D95 gaps:

- `PlantingService.normalizeMutations` validates names and removes duplicate names while normalizing an incoming record. This is defensive normalization only; it is not a provider-level guard and does not stop a provider from rolling a chance for an already-owned mutation.
- The candidate contains no mutation-provider/application service or provider entry points. Weather/pet mutation application is therefore not present in this candidate source tree.
- `WateringService.water` sets a per-player/specimen busy flag during watering, then commits `Stage = "Watering"` and the watering result. No shared mutation-service lock or mutation commit API exists in this candidate.
- `IncomeService.getMutationProduct` multiplies individual mutation factors. This is pre-D94 behavior and conflicts with the now-approved D94 additive formula. It must be corrected before this candidate can be treated as D94-aligned.
- `ProfileSchema` already validates planted mutation data and existing stage/watering records. Do not assume a new schema field is needed; inspect actual specimen record shape and test the current save path before proposing migration.
- The candidate's existing `Data.saveConfirmed` and ProfileStore path are the intended persistence boundary to reuse, subject to current-place inspection.

These findings are limited to the Version 84 candidate branch. They do not prove what is currently present in the disconnected Rustudio place. No source was modified in this audit.


## D97 weather pulse timing for D95 mutation protection

Weather-provider attempts follow D97. For each active 10-minute weather window, the server checks at elapsed minutes 0, 2, 4, 6 and 8. A connected profile-Ready player with at least one eligible Pre-planted Branch receives an 8.183% attempt chance per pulse. A failed chance can retry on the next pulse. A successful strike sets a per-player/per-window success flag and selects one eligible Branch uniformly; later pulses for that player in that window are skipped. The eligible set is rebuilt before each pulse and excludes any Branch that already owns the active weather mutation. An empty eligible set causes no RNG roll, queue or offline replay. Duplicate checks and state commits remain server-authoritative and non-yielding. The unified hourly rate includes the scheduled Bloodmoon window: five 8.183% pulses produce a 34.7449% per-window success chance, and 3.2776 expected weather windows/hour preserve the 1.1388 player-strikes/hour baseline. The complete timing and balance derivation are recorded under D97 in Decisions, Field 07 and Economy Values and the D97 calculation report.
