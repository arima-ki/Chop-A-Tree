---
title: Mobile UI and Release Verification Standard
tags: [ui, ux, mobile, performance, qa, release]
created: 2026-12-25
updated: 2026-12-25
status: active-guidance
---

# Mobile UI and Release Verification Standard

## Purpose

Steal a Stump is developed and tested with a mobile-first constraint. This standard translates UI, accessibility, device testing and performance practices into measurable acceptance requirements. It complements the existing AI Production Quality Gates and project QA rules.

## 1. Mobile-first layout

Design around capabilities and available screen space rather than guessing a device from one input property.

- Keep touch controls reachable without blocking the main gameplay view.
- Give important actions clear, sufficiently large targets.
- Place interactive content inside the active device-safe area.
- Keep edge-to-edge decorative art separate from interactive safe-area UI.
- Do not hard-code Roblox's top-bar height; use current inset information.
- Explicitly configure the insets behaviour for each ScreenGui.
- Plan ScreenGui DisplayOrder bands. ZIndex only orders content within its own GUI layer.
- Check ResetOnSpawn and hierarchy deliberately for persistent screens.
- Build alternate phone arrangements where desktop-like layouts would become cramped.

The external reference suggests starting QA targets of roughly 44 px for touch targets, 8 px spacing and 12 px drawn text, plus zero overlaps. Treat these as design baselines, not a guarantee that every device renders them identically. Verify actual legibility and reachability on the target Android device and other supported devices.

## 2. Interaction and navigation

- Use touch-friendly activation paths; do not assume mouse hover exists.
- Provide visible alternatives to gestures.
- Keep one predictable close/back behaviour across panels.
- Ensure only the intended modal/panel owns input while open.
- A modal must actually block unintended world input.
- Show clear pending, success, unavailable, locked and failure states.
- Disable repeated purchase/claim input while a request is pending, but keep server validation as the real protection.
- Keep UI state derived from the server's authoritative result.
- Do not use a LocalScript to grant items, currency or upgrades.

## 3. HUD composition

Make a layout map before adding feature widgets. Reserve stable regions for core status and gameplay controls. Queue popups through one presenter rather than allowing separate systems to cover each other.

On phones, reveal information progressively and avoid persistent decorative elements that add no gameplay value. Never hide an essential gameplay signal merely because graphics quality is low.

## 4. Accessibility and motion

- Do not communicate rarity, ownership, lock state or warnings by colour alone.
- Maintain sufficient text/background contrast.
- Support user text-size and reduced-motion preferences where available.
- Make important audio information available visually as well.
- Avoid rapid flashing and unnecessary camera motion.
- Provide a low-motion presentation that preserves feedback without requiring movement.
- Test the largest supported text setting and small viewports for clipping.

## 5. Inventory and repeated UI

For a small inventory, a straightforward layout is acceptable. For a large or growing inventory:

- Keep data separate from reusable visual cells.
- Store selection/favourite/locked state by stable item ID, not by recycled cell.
- Create event connections once and reuse them; do not add more on every rebind.
- Filter then sort deterministically with a stable tiebreaker.
- Update only affected visible cells where feasible.
- Avoid a heavy 3D preview viewport in every inventory cell.
- Send a reliable initial snapshot when the client is ready, then controlled updates.

Any actual item-cap, stack size or inventory restriction remains a game-design decision and cannot be invented by the UI implementation.

## 6. UI motion

Use a small shared motion vocabulary and central timing rules so menus feel consistent. Make interruptions safe: a panel reopened during a close tween must end in the latest requested state. Do not rely on a tween's Completed event without checking both playback state and current panel intent.

Avoid unnecessary per-frame loops while a screen is hidden. Use lightweight scale/fade feedback where appropriate, and honour reduced-motion settings.

## 7. Performance measurement

Classify a performance issue before optimizing:

- CPU/script execution.
- Rendering and draw calls.
- Physics simulation.
- Memory growth.
- Network traffic.
- Asset and world loading.
- UI or effect overdraw.

Record a baseline, change the largest measured cost, then measure again under the same workload. For memory leaks, warm up first and take multiple measurements with a stable workload; report a growth rate rather than a single number. Keep long-running and repeated tests reproducible.

For asset-heavy worlds, account for repeated mesh instances, materials, texture memory, collision geometry, particles, lights, animation and streaming. A low triangle count alone does not prove that an area is cheap.

## 8. Test matrix

For a UI or gameplay feature, test as applicable:

- Small phone viewport.
- Larger phone and tablet.
- Landscape and portrait where supported.
- Device safe areas/notches.
- Touch input without keyboard or mouse.
- Respawn and panel reopening.
- Slow network and delayed responses.
- Other players joining before and after the feature state changes.
- Streaming out and back in.
- Long sessions and repeated use.

Studio's device simulator is useful for layout checks but is not a substitute for playing on a real low-end phone. A practical release pass should include a real-device soak long enough to expose thermal, memory and repeated-effect issues, with the duration and device recorded.

## 9. Release evidence

Every checklist item must point to evidence. A checked box without a screenshot, test result, log, measurement or explicit owner observation is not proof.

Before release recommendation, review:
- Functional gameplay and progression.
- Data save/load, migrations and recovery.
- Server validation and abuse/race resistance.
- Purchase/receipt delivery and current policy compliance.
- Mobile usability and low-end performance.
- UI overlap, safe areas and input.
- Audio/VFX/animation integration and fallback behaviour.
- Error telemetry, kill switches and operational response.
- Rollback target and post-release monitoring.

Use MOCK, STUDIO or LIVE and PASS, FAIL, PARTIAL, SKIP or UNVERIFIED. A local compile pass, import pass, mock test, Studio test or screenshot does not establish live platform behaviour unless that is what was actually tested.

## 10. Steal a Stump-specific safeguards

- The owner's Android/Rustudio workflow is the supported development path; do not require a desktop-only QA operation.
- Do not save, revert, publish or alter a shared place merely because a review task is underway.
- Compare the active Rustudio state with current agent/repository work before saving.
- Do not edit production places, production settings or live economy without explicit approval.
- Do not replace or delete source assets as a shortcut. Retain source and use reversible versions.
- A visual asset's successful import is only one verification gate; inspect hierarchy, pivots, scale, collision, materials, anchoring, placement and mobile performance.

## Source note

This is an original project-specific synthesis of the owner-supplied references on UI/UX, accessibility, motion design, mobile optimization, testing, performance and release QA. Verify current Roblox UI properties and platform APIs against official documentation before implementation.


## 11. Shared settings and player QoL foundation

Build the settings foundation before adding many individual toggles.

- Define one typed settings schema: stable key, type, default, minimum/maximum, step, platform scope and whether the setting is saved.
- Keep platform-owned preferences separate. Read and respect Roblox accessibility and input preferences; do not create a conflicting duplicate where the platform already provides the setting.
- Save only values that differ from defaults. Apply a shared server-side sanitizer to every submitted patch; reject unknown keys, incorrect types, NaN/infinity, out-of-range values and oversized patches.
- Debounce client changes and batch updates. Do not write to DataStore on every slider tick; use the approved profile persistence/autosave path.
- Apply saved settings before showing the main HUD to avoid a visible default-to-saved layout jump.
- Keep per-device display preferences separate where appropriate. Do not assume a single phone/tablet/desktop layout is enough.
- All gameplay actions affected by settings remain server validated. A local WalkSpeed, cooldown, purchase or ownership override is never authoritative.

QoL requirements to consider during future design approval include a single notification queue with priority and limits, clear server-driven saving/retrying/failure indicators, camera FOV/shake controls, reduced motion and flash controls, optional damage-number density, audio category controls, mobile button placement, hold/toggle controls, and stable inventory sort/filter/lock behaviour.

These are architecture recommendations, not a decision that every listed setting or menu is part of Steal a Stump's approved UI scope. Owner-approved design and current phase work orders still control what is built.


## 12. Notifications, localization and large inventories

- Route notifications through one client presenter with a finite queue, priority, merge rules, expiry and a visible-item cap. Drop stale low-priority items instead of letting the queue grow without bound.
- Use inline feedback for a failed button action or form. A disappearing toast must not be the only record of an actionable warning or important purchase/save result.
- The server sends a stable message kind plus typed parameters; the client formats and localizes it. Do not send preformatted English prose as the only state representation.
- Use stable localization keys and parameters rather than concatenating translated sentences. Re-translate scripted text when the player's locale changes.
- Keep player names, item names, IDs and numeric values from accidental automatic translation; choose AutoLocalize deliberately for scripted labels.
- Avoid embedding important text in images. Allow text containers and buttons to grow or wrap for longer translations and pseudolocalization.
- For large inventories, keep stable item UIDs, deterministic sorting with unique/gapped LayoutOrder values, pooled/virtualized rows, stable selection state and scroll position. Never key persistent identity by recycled cell index.
- Drag-and-drop is optional; provide a tap-to-move alternative and a non-drag control path for touch, keyboard and gamepad. A client drag is only a request; the server checks ownership, locks, capacity, compatibility and the destination before mutation.

The project must define the supported languages, text review process and any user-generated text policy before localization ships. This section does not approve new languages or UI features by itself.


## 13. Join-time and deferred-loading verification

A loading screen is presentation, not optimisation. Measure the stages that matter:
- Connection/load complete.
- Player profile and essential character state ready.
- First playable control/action available.
- First gameplay area visible and interactive.

Record each stage by device class, app/platform version, graphics preset and build/PlaceVersion where available. Use real low-end phones as the main performance reference. A good average can hide poor p90/p95 join times or device-specific stalls.

Before adding more content to the join path:
- Audit what replicates to every client before the experience is ready. Large static libraries in ReplicatedStorage are downloaded/deserialised for all clients even if each player only needs a small subset.
- Keep ReplicatedFirst small and self-contained; do not make the early loading path depend on content that has not replicated yet.
- Put server-only templates and source assets in server-only storage. Put owner-only or late-needed content behind the appropriate controlled delivery path.
- Defer non-essential pet, cosmetic, shop, animation and biome assets until they are needed; prefetch before the player reaches the interaction when possible.
- Use streaming deliberately for the world. Client scripts must tolerate Workspace instances being absent, streaming in later or streaming out again.
- Do not preload the entire future game to hide a slow first screen. Preload only what is needed for the first playable moment, then stage subsequent content.
- When a player moves/teleports to a distant area, request or stage the destination content where supported and handle timeout/failure.

A join-time improvement is accepted only when the same device/test conditions show a measurable improvement in ready/playable times and no new missing-asset, nil-reference or stream-in defects. Studio device emulation is a layout aid, not proof of performance on the target phone.


## 13. Player settings, comfort and controls

- Use one versioned settings schema shared by client and server. Each setting defines type, default, allowed values/range, step and whether it is device-specific.
- The server validates setting patches, caps patch size and update rate, and stores only overrides from defaults. Client previews may apply immediately, but saving is batched through the profile's normal persistence path—not one write per slider tick.
- Distinguish account-wide preferences from device-specific graphics/control layouts. Do not force a phone's Low graphics choice onto the same player's tablet/PC.
- One central comfort/settings service owns reduced motion, flash intensity, damage-number visibility, camera shake, audio groups and other shared presentation preferences. Every effect asks this service rather than implementing its own incompatible toggle.
- Reduced graphics may scale decorative VFX, shadows and post-processing, but must not hide gameplay-critical warnings, hit indicators or objective cues.
- Camera effects need one owner per property (especially FieldOfView) and must respect platform sensitivity/inversion where custom camera input is used.
- Hold/toggle actions must reset on death, menu open, focus loss, stun and character removal. Quick slots and auto-equip remain server-validated by item identity, ownership and cooldown.
- Colour must never be the only information channel. Pair it with icons, shapes, labels or patterns; respect platform text-size preferences and allow containers to grow.
- Settings must be accessible before the tutorial and should never remove the only channel for important gameplay information.

## 14. Touch and controller acceptance

- Test primary actions with actual touch input and one-handed reach; keep critical controls inside safe areas and away from system gestures.
- If player-configurable button layout is later approved, store positions relative to the safe-area container and by device class; provide Save, Cancel and Reset that remain pinned.
- Menus must set a deterministic selected object for gamepad, contain focus, support Back/Cancel, and restore focus to the control that opened them.
- Rebinding controls must disable gameplay input during capture, reject reserved keys and resolve conflicts explicitly.
- Tooltips need a touch path (long-press or an information control); hover-only explanations are insufficient.
- Any future social/trade/invite interaction must honour platform block state on the server in both directions and must not disclose who blocked whom.

## 15. Respawn, loading and player feedback

- Respawn is server-controlled, with one death/respawn token preventing duplicate character loads. Spawn protection ends on offensive action and is enforced in the common damage path.
- Loading screens close on an actual server/client readiness signal or a hard timeout; never hold the player indefinitely for an optional asset preload.
- A "Saved" indicator is driven by server persistence results, not a client timer. Show retrying/failure states honestly.
- Every rejected action returns a typed result code; the client maps it to a clear next step. Do not expose raw internal errors.
- Purchase history/receipt UI reflects server-confirmed receipt state; no client completion event may grant the item or declare it granted.
