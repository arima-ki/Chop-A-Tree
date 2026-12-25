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
