# Mobile UI and Player Experience Standard

**Status:** Project-specific standard  
**Primary target:** Android and other touch devices; preserve future tablet, controller and desktop support where practical.  
**Authority:** Must follow the Master Guide, approved UI decisions and current owner direction.

## 1. Input and device detection

- Use input capabilities and preferred input rather than assuming TouchEnabled means phone.
- Use GuiButton.Activated for cross-input buttons.
- Respect gameProcessedEvent and context ownership; unbind ContextActionService actions when the mode ends, the player dies or the UI closes.
- Do not bind gameplay actions globally when a modal, text box or focused interface should own input.
- Make hold/toggle controls reset safely on death, menu opening, focus loss and character replacement.

## 2. Layout and safe areas

- Design a real phone layout, not a desktop layout shrunk to fit.
- Use Scale for responsive placement and Offset for deliberate fixed-size details; apply constraints to preserve readable minimums and maximums.
- Keep interactive controls inside device-safe areas and account for Roblox top-bar insets dynamically.
- Avoid stacking multiple UIScale objects that fight each other.
- Test narrow, tall, short and tablet aspect ratios, not just one emulator preset.
- A modal must block input behind it; a decorative Frame alone does not guarantee that.

## 3. Accessibility and comfort

- Support readable text sizing and avoid relying on TextScaled for every label.
- Keep critical information available at low graphics settings.
- Respect player transparency/comfort preferences where supported.
- Do not rely on colour alone to communicate rarity, state or success; pair colour with labels, shapes or icons.
- Avoid excessive flashing, camera shake and motion that obscures controls.
- Keep touch targets separated enough to reduce accidental presses.

## 4. HUD and feedback

- Use shared layout tokens and a single HUD layout owner so new features do not overlap old controls.
- Use one notification presenter with priority, bounded queue, expiry and interruption rules.
- Show validation errors beside the control that caused them; keep important actionable information visible until resolved.
- Show pending, success, failure and retry states for purchases, saves, claims and long actions.
- The server sends semantic event types and parameters; the client formats text and localises it.
- Do not allow celebration to cover death, critical errors or an active modal.

## 5. Shop and inventory interactions

- Disable or debounce a button while a request is pending, but always re-enable it on failure/timeout.
- The client may preview an item and price, but the server rechecks the current price, ownership, funds and purchase state.
- Never grant an item from a client-only prompt callback.
- Keep selection and scroll position stable when inventory contents change.
- Key inventory UI state by stable item UID, not by the recycled UI cell.
- For large lists, update only affected cells; do not rebuild every card for every small change.

## 6. Onboarding and first-session flow

- Teach the first core action in context; do not front-load every shop, pet, mutation and progression system.
- A tutorial step completes from a trusted server-side gameplay event, not a client assertion.
- Keep one focused tutorial objective active at a time.
- Ensure the player can complete the tutorial with the resources and items actually available to them.
- Provide replayable tips or help where the design requires it, without forcing repeated tutorials.

## 7. Animation and motion

- Motion communicates state and hierarchy; it must not delay essential input or hide state changes.
- Use short, consistent transitions and cancel stale tweens when the UI state changes.
- Avoid animating every element independently on every frame.
- Respect reduced-motion/comfort preferences where available.
- UI animation never grants rewards, validates a purchase or changes authoritative gameplay state.

## 8. Verification checklist

- Test on the actual low-end Android target, not only Studio's device emulator.
- Test touch, keyboard/gamepad where supported, safe areas, text size and orientation/aspect-ratio variation.
- Test pending/failed/retried network requests and rapid double taps.
- Test modal input blocking, death/respawn, menu interruption and UI teardown.
- Test low graphics settings and high player/object counts.
- Record screenshots or a short evidence capture for each acceptance case; label the build and device.

This standard does not approve any particular UI art direction, shop layout, monetization design or new social feature. Those remain governed by project decisions.


## 9. HUD layout arbitration and viewport acceptance

Treat the HUD as one coordinated layout, not independent features placing controls wherever they fit.

- Define reserved zones for core movement, action controls, status, objectives and temporary notifications before adding another HUD element.
- Give each element a priority, allowed region, minimum/maximum size and stacking behavior.
- Route popups through one presenter/queue; lower-priority notifications must not cover critical errors, active modals or required gameplay controls.
- Check overlap at multiple real viewport aspect ratios and safe-area configurations.
- Re-run the full layout check whenever a new persistent HUD element is introduced.

The external reference's zero-overlap target across five viewports is a useful acceptance concept, not evidence that Steal a Stump has passed it. Record our own viewport set and evidence.

## 10. Input modes and touch gestures

- Use Activated for UI buttons so touch, mouse and gamepad activation share one path.
- Check processed input and ensure only the active context owns an action.
- Unbind contextual actions when the mode ends, UI closes, character is replaced or player lifecycle ends.
- Do not let custom gestures compete with Roblox camera controls or thumbsticks.
- Choose GuiObject input events, UserInputService events or a custom recognizer intentionally; avoid registering multiple overlapping handlers for one gesture.
- Use screen-relative thresholds rather than fixed pixel distances.
- Test multi-touch, interrupted touches, focus loss and mode transitions.

## 11. Notifications and asynchronous feedback

Represent notifications as semantic data (kind, parameters, priority, merge key and lifetime), not server-authored English strings.

- Localize and format on the client.
- Inline validation failures beside the relevant control.
- Use persistent UI for information that must not disappear before the player acts.
- Merge repetitive low-value events (for example rapid coin increments) rather than flooding the screen.
- Queue and arbitrate notifications; never allow a low-priority toast to obscure a modal or critical state.
- Every asynchronous action needs visible pending, success, failure and retry behavior where appropriate.

## 12. Accessibility and localization

- Test the largest supported text setting and ensure panels can grow or scroll without clipping.
- Respect platform transparency/comfort preferences where supported.
- Maintain readable contrast; do not communicate rarity or state by colour alone.
- Avoid flashing and excessive motion; allow essential input immediately rather than waiting for a decorative entrance tween.
- Keep dynamic text localizable; avoid sentence concatenation that breaks word order in other languages.
- Design for translated text expansion and right-to-left layouts if those languages are supported.
- Rebuild scripted text when the player's locale changes.

## 13. UI motion lifecycle

All transitions need an explicit owner and cancellation path:
- A newer UI state cancels or supersedes stale tweens.
- Completion callbacks confirm the tween actually completed and that the target state is still current.
- Closing transitions should not leave invisible overlays intercepting input.
- Decorative motion must not delay critical actions or become gameplay authority.
- Use shared motion tokens rather than unrelated per-panel timing values.

## 14. Inventory drag and list behavior

- Use stable item UIDs; never trust a client-reported slot index as item identity.
- A drag is an intent. The server validates ownership, current slot, item lock state and allowed destination.
- Keep drag ghosts in a top-level layer so clipping/layout containers do not hide them.
- Do not rebuild every visible card for a one-item change; update the affected cells.
- Virtualize only when the actual inventory size and profiling justify it; test recycled-cell rebinding and selection state.



## 15. Reduced motion and visual comfort

- Treat reduced-motion preference as a runtime input; do not read it once and assume it never changes.
- Provide a clear policy for following the Roblox preference versus an in-game override.
- Reduce or remove camera shake, large zoom/pan transitions and decorative motion when requested.
- Keep flashes as a separate comfort setting; reduced motion alone does not cover every photosensitivity concern.
- Essential feedback must remain understandable without animation.
- Test all UI states with motion enabled and reduced.

## 16. InputAction and ContextActionService coexistence

- Use one stable action identity per gameplay mechanic (for example Chop, Interact, Sprint) rather than separate ad hoc handlers per screen.
- If the newer Input Action System is adopted, verify API availability, touch binding, gamepad glyph selection and compatibility with current controls before migrating.
- If ContextActionService remains in use, audit bound action priority and unbind on every teardown path.
- Never run both systems as competing owners for the same physical input.
- Show device-appropriate prompts, but treat displayed bindings as hints; server validation remains unchanged.


## 17. HUD arbitration and notification channels

- Define screen zones and DisplayOrder bands before adding panels; every HUD element has an owner, priority and placement rule.
- Only one modal panel owns input at a time. Closing a modal restores focus/selection and input to the prior context.
- Popups use a central queue/arbitrator so celebrations, warnings, tutorial prompts and death/respawn screens do not overlap.
- Errors should appear inline beside the control that failed where possible; transient toasts are for short-lived information, not actions that must be completed later.
- Server messages send a stable notification kind plus parameters; the client localises and formats the visible text.
- Buy/claim controls have explicit pending, success, already-owned, locked and failure states to prevent duplicate requests.

## 18. Touch-first responsive layout

- Classify layout family separately from input capability; TouchEnabled does not prove the device is a phone.
- Test phone portrait/landscape, tablet, desktop and gamepad where supported; test a notched/safe-area device.
- Use explicit ScreenInsets/safe-area policy. Do not hard-code top-bar dimensions or cache TopbarInset at startup.
- Every interactive control has a generous hit target and visible pressed/disabled/selected states. Important actions must not depend on hover.
- UI text and spacing must remain readable at the largest supported text preference; avoid TextScaled as a universal layout fix.
- Support reduced motion, preferred transparency and text-size preferences without removing essential gameplay feedback.

## 19. Inventory and large-list UI

- Inventory data is keyed by stable item UID; UI cell state is keyed by UID, not by recycled cell index.
- Separate filtering/sorting from rendering; use deterministic tie-breakers.
- Rebind only changed visible cells. Connect cell events once and update the bound item reference when recycled.
- A simple scrolling layout is acceptable for small lists; virtualization is justified only when list size and profiling warrant it.
- Locked/busy items visibly disable actions; drag/drop sends an intent and the server validates ownership, slot, capacity and current item state.

## 20. Localization and player text

- Do not concatenate translated sentence fragments around numbers; use keyed format strings with named parameters.
- Re-resolve translation when player locale changes. Dynamic numeric/name labels should not be auto-localized as whole sentences.
- Player-generated text shown to others is server-filtered before display. Rich text must escape untrusted strings.
- Keep number/time formatting centralised and consistent across HUD, inventory, shops and leaderboards.

## 21. UI animation ownership

- UI tweens use shared named motion tokens and one controller per property.
- Every transition is interruptible; completion callbacks verify the tween actually completed and that the current intent still matches.
- Input remains available as soon as the control is visibly active; entrance animation should not create invisible dead time.
- Reduced-motion mode must preserve state clarity and access to controls.
