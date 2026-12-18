# Tree Growth Vision — Bottom-to-Top Layered Growth

**Status:** APPROVED DESIGN DIRECTION  
**Owner decision confirmed:** 2026-12-18  
**Reference:** [TikTok reference](https://vt.tiktok.com/ZSGxcSU2w/)  
**Source media:** Owner-uploaded video, 45.93 seconds  
**Scope:** Design intent and future implementation requirements. This document does not claim the mechanic is implemented or tested.

---

## 1. Purpose

This document records the owner's intended tree-growth mechanic for Chop A Tree. It is a durable design reference for future architecture, implementation, asset integration, and QA.

The defining mechanic is **bottom-to-top growth through actual layered slices inside tree chunks**. The whole tree progresses upward together. Growth is not represented by simply scaling the entire tree, nor by finishing one chunk before beginning the next.

This distinction is a core part of Chop A Tree's identity and must not be lost when the system is implemented.

## 2. Confirmed owner decisions

The following requirements are confirmed:

1. **Growth direction is bottom-to-top.** New growth progresses vertically from the bottom of the tree toward the top.
2. **Growth is physically represented by layers/slices.** Each tree chunk is composed of multiple growth layers. The visible tree gains those layers as growth progresses.
3. **Growth amount controls layer completion.** The amount of growth determines how many layers are present/completed.
4. **The whole tree grows together (Option A).** All chunks participate in the same overall growth progression. Growth does not wait for the bottom chunk to finish before the next chunk starts.
5. **Each chunk retains its own layer structure.** Slices belong to their respective tree chunk, even though the chunks advance together.
6. **This layered, bottom-to-top behavior is the game's intended point of distinction.** Do not replace it with a conventional trunk-to-branches/leaves growth sequence.

## 3. Reference analysis versus our design

### What the reference contributes

The owner supplied a TikTok video as a visual/gameplay reference for progressive tree growth. The footage shows a tree changing through visible growth stages, with its overall form becoming more developed over time.

The reference is inspiration for progressive, visible growth. It is not the specification for Chop A Tree's exact tree construction, growth order, assets, timings, or code.

### What Chop A Tree changes and makes its own

Chop A Tree's mechanic is more specific:

- Growth is organized into vertical slices/layers.
- The slices are contained within individual tree chunks.
- Growth advances upward from the bottom.
- All chunks advance as part of the same tree-wide growth progression.
- The amount of growth determines the visible/completed layers.

Do not copy the reference game's distinctive models, textures, UI, branding, or exact presentation. Extract only the high-level inspiration and implement Chop A Tree's original mechanic and art direction.

## 4. Growth behavior model

### 4.1 Tree structure

For design purposes, think of a tree as:

- A tree made from multiple ordered chunks.
- Each chunk containing a sequence of vertical growth layers/slices.
- Each layer having a known position in that chunk's bottom-to-top order.

The actual number of chunks, number of layers per chunk, dimensions, and asset hierarchy remain to be defined from the approved tree assets and concept specification. Do not hardcode guessed counts.

### 4.2 Tree-wide progression

There is one overall growth progression for the tree. As that progression advances, every chunk advances in coordination. Within each chunk, the newly revealed/completed layers follow its bottom-to-top order.

**Important interpretation of “all chunks grow together”:** the mechanic is not sequential chunk completion. The system must not require chunk 1 to become fully grown before chunk 2 begins. The chunks participate in the same ongoing tree-wide growth process.

The exact mapping from overall growth progress to each chunk's layer visibility/completion must be designed after inspecting the real asset layout. This document does not assume that every chunk has identical layer counts or identical physical dimensions.

### 4.3 Growth amount and visible layers

Growth amount is the input to the visual progression. The system must be able to determine which layers should be visible/completed at a given growth amount.

Future design must explicitly decide:
- Whether growth is represented as a normalized value, a level, accumulated growth points, or another existing project-approved unit.
- Whether a layer appears only when fully reached or can be partially revealed.
- How different chunk layer counts/heights map to the shared tree-wide progress.
- Whether growth is continuous, tick-based, or triggered by discrete gameplay events.

These details are intentionally unresolved; do not invent values or formulas.

### 4.4 Not simple whole-model scaling

Scaling the whole tree model may be used for a separate visual effect only if explicitly approved, but it is not a substitute for the core mechanic. The growth state must correspond to the actual layer/slice structure.

### 4.5 Not trunk-to-leaves sequencing

Do not design this as:
- trunk appears first, then branches, then leaves; or
- one whole chunk finishes before the next chunk starts.

Those are not the owner's intended growth rules.

## 5. Required player-visible result

As the tree grows, the player should be able to perceive that:
- the tree is becoming taller through upward progression;
- the newly grown portions correspond to actual slices/layers;
- the bottom-to-top direction is visually clear;
- all chunks are participating in the same growth event/progression;
- the tree's visible state accurately reflects its growth amount.

The precise appearance, materials, foliage treatment, animation easing, sound, particles, camera response, and UI are not defined by this document. They require separate owner/modeler direction or approved references.

## 6. Future technical design requirements

These are implementation constraints to evaluate during the future growth-system design. They are not claims about existing code.

### 6.1 State ownership

- The server must own the authoritative growth amount and resulting tree growth state.
- A client may request an allowed gameplay action that affects growth, but must not dictate the growth amount or which layers are unlocked.
- The server validates the action and calculates the resulting state.
- Clients render the server-approved layer state.

### 6.2 Deterministic layer mapping

The implementation should use a deterministic mapping from tree growth state to the set of visible/completed layers. Given the same tree configuration and growth state, the server and clients should agree on the expected layer state.

Avoid independent client-side growth calculations that can drift from the server.

### 6.3 Chunk/layer metadata

When the real tree assets are available, inspect and document:
- tree/chunk identifiers and ordering;
- layer identifiers and bottom-to-top ordering within each chunk;
- each layer's intended visibility/activation behavior;
- pivots, dimensions, and attachment relationships;
- whether chunk layer counts differ;
- which instances are visual-only versus gameplay-relevant.

Do not assume asset names or hierarchy before inspecting the actual model.

### 6.4 Replication and performance

- Replicate meaningful growth-state changes, not unnecessary per-frame remote traffic.
- Prefer compact state updates or existing project replication conventions.
- Avoid repeatedly rebuilding every tree instance on every update.
- Consider mobile rendering cost, instance count, and the number of trees visible at once.
- Handle late joiners so they receive the current growth state, not only future changes.
- Define behavior for a tree being removed, replaced, reset, or unloaded while growth is in progress.

### 6.5 Persistence

Whether tree growth persists across sessions, server restarts, or plot ownership changes is **not decided here**. Follow the Nugget Concept Master Guide and approved data design. Do not add DataStore fields or migrations based only on this reference.

## 7. Ownership and production boundaries

- The owner/modeler controls visual asset creation and the intended visual appearance.
- Engineering inspects the supplied hierarchy and connects the approved assets to the growth system.
- Do not generate, import, move, resize, or otherwise modify visual assets as part of implementing this design unless the owner separately authorizes that work.
- Preserve source assets and use reversible integration steps.

## 8. Acceptance criteria for a future implementation

A future implementation cannot be marked verified until evidence demonstrates all applicable criteria:

1. **Bottom-to-top order:** within each chunk, growth layers appear in the correct bottom-to-top sequence.
2. **Tree-wide coordination:** all chunks participate in the same ongoing growth progression; no chunk waits for another chunk to finish completely.
3. **Growth amount mapping:** changing the authoritative growth amount produces the expected layer state.
4. **No scale-only substitute:** the core growth result is driven by layer/slice progression, not merely whole-model scaling.
5. **Consistency:** a late-joining client receives the current tree growth state correctly.
6. **Server authority:** clients cannot spoof growth amount, layer count, or unlocked layers.
7. **Lifecycle:** removal/reset/replacement does not leave stale layers or connections.
8. **Mobile performance:** the chosen update and rendering approach is tested on representative mobile conditions.
9. **Persistence behavior:** if persistence is part of the approved design, it is separately tested with isolated test data and correct test classification.

Test evidence must distinguish MOCK, STUDIO, and LIVE. Mock tests do not prove real networking, DataStore persistence, or live server behavior.

## 9. Open design decisions

Do not silently resolve these during implementation:

- What exactly constitutes a “tree chunk” in the final asset hierarchy?
- How many slices/layers does each chunk contain?
- Do chunks have equal or different layer counts and heights?
- Is layer appearance binary, or can a layer be partially revealed?
- What determines the growth amount and its rate?
- Does growth happen over time, through gameplay actions, or a combination?
- What happens at maximum growth?
- Does growth persist, and under what ownership/lifecycle rules?
- What animation, sound, VFX, and UI feedback should accompany layer appearance?

Resolve these from the master concept guide, approved owner decisions, actual assets, and focused references.

## 10. Source and confidence record

| Item | Source | Status |
|---|---|---|
| Progressive tree-growth inspiration | Owner-provided TikTok link and uploaded 45.93-second video | REFERENCE |
| Bottom-to-top layer/slice growth | Owner's explicit explanation | APPROVED |
| Layers exist within each tree chunk | Owner's explicit explanation | APPROVED |
| Growth amount determines how many layers are present | Owner's explicit explanation | APPROVED |
| All chunks grow together (Option A) | Owner's explicit correction and confirmation | APPROVED |
| Exact growth formula, layer counts, timing, persistence | Not yet specified | OPEN |
| Code implementation and runtime behavior | Not established by this document | NOT IMPLEMENTED / UNVERIFIED |

---

## Change-control note

This document records approved design intent only. It does not authorize a broad architecture change, live configuration change, production DataStore change, or publishing. Before implementation, inspect the current master guide, approved decisions, current asset hierarchy, and existing code. Then design the smallest compatible system and define test evidence.
