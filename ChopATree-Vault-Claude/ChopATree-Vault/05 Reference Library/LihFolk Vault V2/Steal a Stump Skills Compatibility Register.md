---
title: Steal a Stump — Roblox Skills Compatibility Register
tags:
  - reference
  - engineering
  - skills
  - compatibility
created: 2026-12-26
updated: 2026-12-26
status: active
---

# Steal a Stump — Roblox Skills Compatibility Register

## Purpose

This is an original project-specific guide to using selected skills from the Dropbox `AI Agent Skills` source library. It is **not** a wholesale copy of that library and does not install any external skill, framework, source module or tool.

The goal is to bring useful engineering practices into Steal a Stump without importing incompatible architecture, stale platform facts, desktop-only workflows or unapproved game features.

## Authority and precedence

Apply this order when an external skill conflicts with project instructions:

1. Latest explicit owner instruction or approval.
2. **Nugget Concept Master Guide v1.5** — the sole active design authority.
3. Approved Decisions and resolved conflict records.
4. Current place, scripts, dependencies and runtime evidence.
5. Phase Tracker, Dev Log, test evidence and existing engineering standards.
6. External skills and reference material.

An external skill is advice, not a game requirement. It cannot approve a feature, change the design, change a product, add a dependency or prove implementation.

Keep these separate in every report:
- **Design:** what v1.4 says should exist.
- **Implementation:** what inspected scripts and place state actually contain.
- **Verification:** what a named MOCK, STUDIO or LIVE test has demonstrated.

## Source inventory and review scope

A complete recursive Dropbox listing on 2026-12-26 returned:

| Measure | Result |
|---|---:|
| Files | 306 |
| Folders | 104 |
| Reported file bytes | 3,117,062 |
| Markdown | 90 |
| Luau | 184 |
| CSV | 10 |
| Python | 12 |
| JSON | 8 |
| JSONL | 2 |
| `SKILL.md` files | 44 |

Eight skill documents were read for this first compatibility pass. This is a targeted review, **not** a review of all 306 files or all 44 skill documents.

Six case-variant pairs of core `SKILL.md` files were fetched from both paths and compared; their extracted text was identical:
- `Roblox System Builder` / `roblox-system-builder`
- `Roblox Datastore Safety` / `roblox-datastore-safety`
- `Roblox Secure Remotes` / `roblox-secure-remotes`
- `Roblox Anti Exploit Review` / `roblox-anti-exploit-review`
- `Roblox Performance Audit` / `roblox-performance-audit`
- `Roblox Monetization Compliance` / `roblox-monetization-compliance`

Do not assume every similarly named folder or example file is a duplicate. Preserve original source paths and capitalization in the Dropbox source. This pass creates no second copy of those six identical documents.

## Compatibility decisions

### 1. Core engineering practices — adopt with project-specific controls

| Source skill | Decision | What we will use | What we will not import unchanged |
|---|---|---|---|
| `roblox-secure-remotes/SKILL.md` | CORE | Treat client requests as untrusted intent. Validate sender, payload shape/types, finite numeric values, bounds, ownership, legal state, distance where needed, cooldowns and rate limits on the server. Avoid yielding between a validation check and the state mutation it protects. Build outbound state from server-owned data. Clean per-player state on departure. | Do not create a second remote framework, replace the current Net layer, add a honeypot, or copy rate values merely because the source suggests them. Follow the current v1.4 remote contract and inspect existing callers first. |
| `Roblox Datastore Safety/SKILL.md` | CORE | Preserve a single authoritative profile writer; distinguish ready, locked and failed loads; never save defaults after a failed load; keep session ownership, migrations and receipt grants safe against retries; isolate test data from production. | Do not copy its fixed lease duration, renewal interval, retry count, autosave interval, request-budget figures or shutdown sequence. These are not universal constants. The existing ProfileStore implementation and its lifecycle must be inspected before changing save/release order. |
| `Roblox Anti Exploit Review/SKILL.md` | CORE — defensive review only | Map what data matters, who owns it, and every client/server boundary. Review remotes, interactions, physics ownership, persistence and economic mutations. Test only our own handlers with isolated Studio data. Prioritize prevention and invariant checks over speculative detection. | Do not build an unrelated anti-cheat framework, import exploit tooling, deploy automatic enforcement, or add account bans/detectors from this reference. Any enforcement design requires separate evidence, policy review and owner approval. |
| `Roblox Debugging/SKILL.md` | CORE | Reproduce the issue; record expected versus actual behaviour; identify client/server side; trace the first incorrect value; explain the cause; make a narrow fix; rerun the relevant test and add a regression guard. | Do not disable systems in a shared place, silence errors with broad `pcall` blocks, or use fixed waits to hide ordering defects. A written reproduction is preferred, but routine implementation does not need unnecessary process overhead. |
| `Roblox Performance Audit/SKILL.md` | CORE | Measure before optimizing. Identify whether the problem is frame time, memory, loading or network traffic. Compare the same workload before and after one focused change. Include actual low-end mobile behaviour and leave a regression guard. | Do not import the source's numerical performance budgets as project facts or optimize by intuition. Desktop keyboard shortcuts and desktop-only profiling steps are not Android instructions. Use only instrumentation actually available through Rustudio and the target phone. |

### 2. Conditional engineering references — consult only when the task needs them

| Source skill | Decision | Conditions |
|---|---|---|
| `Roblox System Builder/SKILL.md` | CONDITIONAL | Use its decision-first, end-to-end checklist when a new feature is genuinely required. Reuse the current project modules and contracts. Its generic folder layout, single-script bootstrap prescription and ready-made system library are examples, not authority. Do not create parallel Data, Net, profile or receipt systems. |
| `roblox-monetization-compliance/SKILL.md` | CONDITIONAL — HIGH RISK | Use it as a reminder checklist for server-owned grants, idempotent receipts, honest purchase presentation and per-player platform policy. Verify every platform-policy and API detail against current official Roblox documentation before implementation. Current product scope and open decisions in Master Guide v1.5 take precedence. |
| `lihfolk/SKILL.md` | REFERENCE ROUTER ONLY | Its principle of searching relevant knowledge before complex work is useful. Its specific Claude Code plugin paths, Python launcher, local filesystem assumptions and sub-agent delegation are not available as written in this mobile ChatGPT/Rustudio workflow. Use repository search and read only the relevant note sections instead. |

## Steal a Stump integration rules

### Architecture and server authority

Master Guide v1.5 §7.1 defines the project's module responsibilities and build order, including Loader, Config, Net, Data, Analytics, the receipt handler and gameplay services. Preserve those contracts.

- The server owns coins, tree outcomes, stump state, progression, inventory, purchase grants and saved data.
- The client requests actions and displays server-confirmed state. It does not choose prices, rewards, damage, odds, ownership or saved values.
- Reuse the existing Net, Data/ProfileStore, Config and service boundaries. Inspect the current place and callers before deciding a module is missing.
- Do not introduce an ECS, framework, new dependency, second profile system or parallel remote layer without a demonstrated need and an approved design change.
- Keep state mutation synchronous around validation where a race could duplicate or lose value. Do not yield inside a DataStore `UpdateAsync` transform.

### Data, persistence and receipts

Master Guide v1.5 §§7.2–7.4 controls the profile contract, v1-to-v2 migration behaviour, remote rules and receipt semantics.

- One authoritative player-data writer; all other systems call its interface.
- Preserve the approved v2 schema and migration constraints. The `petIndex` field is a placeholder, not permission to invent pet species, abilities or ownership rules.
- Never save a profile that did not load successfully.
- A purchase grant must be durable and idempotent. The purchase identifier and grant must be recorded together; return a successful receipt result only after the save is confirmed.
- Do not treat candidate code, MOCK tests or a compiled module as proof that production persistence or platform receipts work.
- Never use production player profiles or production DataStore keys for debugging. Use the isolated test place/store and synthetic fixtures.
- Recheck current Roblox limits and budgets at implementation time. Do not hard-code numbers copied from an external skill.

### Remote and exploit review

Use the current v1.4 remote table and existing Net implementation as the starting point.

For every client-triggered action, review:
1. Correct sender and argument count.
2. Expected Roblox types and valid values.
3. Finite numbers, reasonable bounds and bounded table/string sizes.
4. Ownership, distance, alive/eligible state, cooldown and game-state checks.
5. Rate limiting that does not mistake an ordinary latency burst for abuse.
6. No yield between the final check and protected state change.
7. Server-computed result and safe replication.
8. Per-player cleanup on leave, character replacement and failed initialization.

The project already has approved rate-limit behaviour. Do not replace its thresholds, strike policy or handling with generic source values.

### Debugging and QA

- Follow the project's evidence labels: PASS, FAIL, PARTIAL, SKIP and UNVERIFIED.
- Label the environment: MOCK, STUDIO or LIVE.
- A skipped or unverified check is never a pass.
- For a defect, identify the reproduction, first wrong value, cause, fix, test conditions and remaining uncertainty.
- Do not claim that a Studio test proves cross-server locking, real DataStore durability, actual receipt delivery or live-server behaviour.
- Preserve the distinction between code written, compiled, locally saved, synchronized, published and live.

### Mobile performance

Master Guide v1.5 §9 sets the phone-first design target and identifies the Infinix Smart 9 baseline with a 30 FPS target.

- Treat Android usability and low-end-device performance as design constraints, not late polish.
- Measure the actual target phone under a repeatable gameplay scenario; Studio's device simulator is not proof of real-device performance.
- Compare frame time, memory, join/load behaviour and network activity where measurements are available.
- Test realistic gameplay load, including multiple clients where the system replicates.
- Do not add pooling, ECS, streaming changes or broad asset changes without evidence of a specific bottleneck.
- Do not perform visual asset creation, redesign, importing, moving or placement. Master Guide D38 assigns those visual responsibilities to the owner and appointed modelers. ChatGPT's responsibility is code, technical compatibility review and tests.

### Monetization and paid randomness

Master Guide v1.5 §6 is the game-specific authority. It approves only the listed Speed, Coin and Luck Developer Product categories, while several integration details remain unresolved. It does not approve shop UI, new product IDs, or a direct Robux egg purchase.

Current official Roblox documentation was checked on 2026-12-26:
- Paid random item rules include randomized outcomes funded directly or indirectly through Robux-purchased currency, and probability modifiers such as luck boosts. Odds and eligibility handling must be designed around the current official requirements.
- `PolicyService:GetPolicyInfoForPlayerAsync()` exposes player-specific policy fields including `ArePaidRandomItemsRestricted` and `IsPaidItemTradingAllowed`.
- The content-rating guidance treats gambling content and paid random items as distinct categories. Do not conflate the two policy concepts.

**Project gates:**
- Egg acquisition, currency, contents and odds remain OPEN. Do not turn the Egg Shop's approved placement into approval for an egg economy or paid-random outcome.
- Because coin packs may supply Robux-derived currency, any randomized egg outcome funded by those coins requires owner-approved acquisition rules and a current policy review before implementation.
- Do not carry forward old odds, product terms, UI assumptions or October 2026 policy statements from the source skill without rechecking the current Creator Hub documentation.
- No purchase UI, product ID, real transaction, live grant or production economy change is performed by this reference process.

Official references:
- [Paid random items policy guidelines](https://create.roblox.com/docs/production/monetization/paid-random-items)
- [PolicyService API](https://create.roblox.com/docs/reference/engine/classes/PolicyService)
- [Monetization documentation](https://create.roblox.com/docs/production/monetization)

## Material not activated by this review

The following parts of the 306-file source tree remain unreviewed or reference-only. They are not installed in the place:

- The 184 Luau files are examples, modules, libraries or test code. None is approved for direct insertion into the current game.
- The Python tools and Figma conversion scripts require a compatible execution environment and dependency review; they are not assumed to run on Android or through Rustudio.
- UI and Figma skills may be consulted for code integration only after the owner supplies or approves the required UI specification. Shop UI/windows are not approved by the building-placement decision.
- Blender, modeling, worldbuilding, asset-import, VFX, animation and SFX skills do not override D38 or authorize visual creation/import/placement by ChatGPT.
- Quality-score and council-method skills are not part of routine implementation; use only when a task explicitly calls for that type of review.
- The remaining skill documents, examples, rubrics, tools and datasets have not been fully read or tested.

## Current development context recorded during this review

The current repository contains Master Guide v1.5. The latest Phase Tracker entry dated 2026-12-26 records:
- Focused isolated MOCK checks: 17 PASS, 0 FAIL.
- Four affected modules compile.
- Full Studio Play: 278 PASS, 1 FAIL, 12 LIVE-ONLY SKIP.
- The only failing assertion was corrected and compiled, but the full Play suite has not yet been rerun.
- A later save-state confirmation is UNVERIFIED after Rustudio disconnected/backgrounded.

Accordingly, Phase 0 is accepted for progression but is not fully accepted. This knowledge-library update does not change that status or prove any gameplay system.

## Recommended use on each task

1. Read the relevant Master Guide and latest project code/evidence first.
2. Search for only the matching skill or reference; usually one to three are enough.
3. Mark any mismatch between the skill and project authority before applying it.
4. Reuse existing modules and contracts; choose the smallest compatible change.
5. Select tests that match the risk, and label MOCK/STUDIO/LIVE correctly.
6. Inspect fresh output and runtime state where available.
7. Update the Script Registry, Phase Tracker, Dev Log and acceptance evidence only from confirmed results.

## Next highest-value QA action

After the documentation work, the next useful project action is to restore/confirm the isolated Phase 0 test candidate's saved state and rerun the full Studio Play suite after the corrected assertion. This is a QA follow-up, not a production publish or live-data action.

## Review limits

- Reviewed: eight selected `SKILL.md` documents and six case-variant equality pairs.
- Inventoried: the complete 306-file Dropbox Skills listing as of 2026-12-26.
- Not reviewed: the other 36 skill documents and the remaining source examples/tools/data files.
- Not copied: the original skill documents and their code examples.
- Not installed or executed: any external skill, script, module, Python tool, test harness or framework.
- Not changed: Roblox place files, game configuration, assets, DataStores, player data, purchases, published versions or live experience.

This register is an original project compatibility synthesis. Revisit it when the source library changes, Roblox platform documentation changes, or the owner updates Master Guide v1.5.
