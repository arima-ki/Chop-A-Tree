# Mobile UI and Player Experience Standard

**Status:** Project-specific standard.  
**Primary target:** Android and touch devices; preserve future tablet/controller/desktop support where practical.  
**Authority:** Follow the Master Guide, approved UI decisions and owner direction.

## Input and device detection
- Use input capabilities and preferred input; TouchEnabled alone does not mean phone.
- Use GuiButton.Activated for cross-input buttons.
- Respect gameProcessedEvent and context ownership; unbind ContextActionService actions when modes end, the player dies or UI closes.
- Do not bind gameplay actions globally when a modal/text box should own input.
- Reset hold/toggle controls safely on death, menu opening, focus loss and character replacement.

## Layout and safe areas
- Design a real phone layout, not a desktop layout merely shrunk to fit.
- Use Scale for responsive placement and Offset for deliberate fixed-size details; constrain readable minimums and maximums.
- Keep controls inside device-safe areas and account for Roblox top-bar insets dynamically.
- Avoid stacking UIScale objects that fight each other.
- Test narrow, tall, short and tablet aspect ratios.
- A modal must block input behind it; a decorative Frame alone does not guarantee that.

## Accessibility and comfort
- Support readable text sizing; do not rely on TextScaled for every label.
- Keep critical information available at low graphics settings.
- Respect transparency/comfort preferences where supported.
- Do not communicate rarity/state/success with colour alone; pair colour with labels, shapes or icons.
- Avoid excessive flashing, camera shake and motion that obscures controls.
- Separate touch targets enough to reduce accidental presses.

## HUD and feedback
- Use shared layout tokens and one HUD layout owner so new features do not overlap existing controls.
- Use one notification presenter with priority, bounded queue, expiry and interruption rules.
- Show validation errors beside the control that caused them; keep important actionable information visible.
- Show pending, success, failure and retry states for purchases, saves, claims and long actions.
- Server sends semantic event types and parameters; client formats and localises text.
- Celebrations must not cover death, critical errors or active modals.

## Shop and inventory interactions
- Debounce while a request is pending, but re-enable on failure/timeout.
- Client may preview item/price; server rechecks current price, ownership, funds and purchase state.
- Never grant an item from a client-only prompt callback.
- Keep selection and scroll position stable when inventory changes.
- Key UI state by stable item UID, not recycled UI cell.
- For large lists, update affected cells rather than rebuilding every card.

## Onboarding
- Teach the first core action in context; do not front-load every progression system.
- Tutorial steps complete from trusted server gameplay events, not client assertions.
- Keep one focused objective active at a time.
- Ensure the player has the resources/items needed to complete the step.
- Provide replayable tips where appropriate without forcing repeated tutorials.

## Motion
- Motion communicates state; it must not delay essential input or hide state changes.
- Cancel stale tweens when UI state changes.
- Avoid animating every element independently every frame.
- Respect reduced-motion preferences where available.
- UI animation never grants rewards, validates purchases or changes authoritative gameplay.

## Verification
- Test on the actual low-end Android target, not only Studio device emulation.
- Test touch, safe areas, text size, orientation/aspect variation and other supported inputs.
- Test pending/failed/retried requests and rapid double taps.
- Test modal blocking, death/respawn, menu interruption and teardown.
- Test low graphics settings and high player/object counts.
- Record evidence with build and device labels.

This standard does not approve a specific art direction, shop layout, monetization design or new social feature.
