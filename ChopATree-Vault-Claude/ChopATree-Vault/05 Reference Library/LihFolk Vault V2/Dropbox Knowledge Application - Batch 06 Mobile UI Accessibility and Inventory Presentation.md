# Chop A Tree — Mobile UI, Safe Areas, Accessibility and Inventory Presentation Standard

**Date:** 2026-12-26  
**Source:** Original Chop A Tree-specific application of owner-provided LihFolk Vault V2 references.  
**Design authority:** Nugget Concept Master Guide v1.4 and current owner-approved UI decisions.  
**Implementation state:** This document defines quality requirements. It does not approve unapproved shop layouts or claim the current HUD/UI is implemented.

## 1. Purpose

Chop A Tree targets PC and mobile, but the Android experience must be treated as a primary experience—not a scaled-down desktop layout.

The goal is to keep essential gameplay information visible, controls reachable, text readable, and screens stable across phone sizes, notches, user text-size settings, and reduced-motion preferences.

Do not create a new shop layout, shop interface, visual design or UI asset based on external examples. The current Master Guide distinguishes approved shop placements from unapproved shop interfaces. This standard governs engineering quality once a UI design is approved.

## 2. Responsive layout rules

### 2.1 Layout family versus input method

Do not use a single signal such as TouchEnabled to decide the entire layout. Device size and input method are separate concerns.

Use a responsive layout family for screen size/aspect ratio and a separate input scheme for touch, keyboard/mouse or gamepad. A tablet may have touch and keyboard; a small laptop may have a narrow viewport but mouse input.

### 2.2 Phone adaptation

For narrow phone layouts:

- Prefer one primary content panel at a time rather than squeezing a desktop two-pane layout.
- Use larger cards and fewer grid columns.
- Place secondary tabs/filter chips into horizontal strips when that preserves the main vertical content area.
- Keep the most important action reachable without precision tapping.
- Do not hide essential gameplay information at low graphics quality.
- Avoid relying on hover-only descriptions or desktop-only context menus.
- Keep close/back controls visible and reachable.
- Preserve a predictable back-navigation path.

A phone layout should be deliberately composed, not made by scaling the entire desktop screen until text and buttons become too small.

### 2.3 Viewport test set

At minimum, review representative phone viewports including a compact landscape phone, a wider landscape phone and a notched device. The source reference uses examples such as 844×390 and 667×375, but these are test examples rather than universal device guarantees.

Also test:

- Portrait and landscape where the game supports both.
- Roblox top bar visible/hidden states.
- Chat/player list visibility.
- Minimum and maximum in-game UI scale.
- Preferred text sizes from Medium through Largest.
- PC keyboard/mouse and gamepad navigation.

## 3. Safe areas and ScreenGui

Roblox provides ScreenGui.ScreenInsets to define which screen-safe region contains the UI.

Current Roblox documentation recommends CoreUISafeInsets for interactive or important UI because it avoids both device cutouts and Roblox core UI controls. ScreenInsets.None should be reserved for non-interactive edge-to-edge art such as backgrounds, because content may be obscured by notches or Roblox controls.

Recommended separation:

- **Interactive HUD/UI ScreenGui:** CoreUISafeInsets.
- **Decorative full-screen background ScreenGui:** None, with no essential buttons or text.
- **Top-bar-aligned custom controls:** use the appropriate top-bar safe region/live TopbarInset where that is the intended placement.

Do not hard-code the Roblox top-bar height. GuiService.TopbarInset can change when core UI controls or player state change. Read it live and listen for changes if the layout depends on it.

New UI should set ScreenInsets intentionally. Avoid relying on legacy fullscreen-extension behaviour as a replacement for designing against the safe area.

Official current references:
- ScreenInsets: https://create.roblox.com/docs/reference/engine/enums/ScreenInsets
- ScreenGui: https://create.roblox.com/docs/reference/engine/classes/ScreenGui
- GuiService: https://create.roblox.com/docs/reference/engine/classes/GuiService

## 4. Touch-target and text readability

The source UI review uses these starting thresholds for phone layouts:

- At least 44 px rendered tap targets.
- At least 8 px gap between adjacent targets.
- At least 12 px rendered text for ordinary UI copy.
- Zero unintended overlaps or off-screen controls.

These are review thresholds, not a guarantee that every control is easy to use. Test the actual device and the player's thumb reach. Important controls should be larger when they are used frequently or during active gameplay.

### 4.1 Preferred text size

Roblox's current GuiService.PreferredTextSize reflects the player's chosen Text Size setting: Medium, Large, Larger or Largest.

Design consequences:

- Avoid using TextScaled for ordinary content when that prevents the preferred text-size setting from applying.
- Prefer containers that can grow with text, such as AutomaticSize where appropriate.
- Use TextWrapped and adequate container height.
- Do not set UITextSizeConstraint.MaxTextSize so low that it blocks the player's chosen accessibility size.
- Test every screen at Largest, not only the default.
- Use TextFits and TextBounds-based audits to find clipping, but confirm findings visually.

### 4.2 World-space text

BillboardGui labels, interaction prompts and signs are also UI:

- Keep wording short.
- Ensure important information remains readable at normal interaction distance.
- Use a maximum distance when the label becomes clutter.
- Do not put an essential requirement only on a physical sign that a moving player may pass too quickly to read.
- Keep colour and icon cues paired with text so players do not need to distinguish colour alone.

Official current references:
- Accessibility guidelines: https://create.roblox.com/docs/production/publishing/accessibility
- PreferredTextSize: https://create.roblox.com/docs/reference/engine/enums/PreferredTextSize
- UITextSizeConstraint: https://create.roblox.com/docs/reference/engine/classes/UITextSizeConstraint

## 5. Reduced motion and UI animation

Roblox's GuiService.ReducedMotionEnabled indicates whether the player has enabled reduced motion.

When enabled, reduce or remove UI motion such as:

- Panel slide/scale animations.
- Bouncy spring effects.
- Idle bobbing or rotating decorative elements.
- Camera shake and screen punch effects.
- Parallax and sweeping shines.
- Typewriter text and count-up numbers.

Prefer fades or immediate final states when motion is reduced. The setting may change during a session, so the UI should respond to the change rather than checking it only at startup.

Use motion only when it performs a job:

1. Orientation — show where a panel came from or where it went.
2. Causality — show what the player's input changed.
3. Hierarchy — draw attention to the most important result first.
4. State — show whether an item is busy, ready, locked or new.

Keep motion timings consistent. Handle interruption safely: a player can close a panel before it finishes opening or open another panel during an exit tween. Cancel or retarget the old motion cleanly.

Official current reference:
- Accessibility guidelines: https://create.roblox.com/docs/production/publishing/accessibility

## 6. Input and one-handed usability

The source accessibility notes recommend presets rather than asking players with limited reach to build every layout from scratch.

For current Chop A Tree controls:

- Avoid requiring rapid repeated taps for essential actions.
- Avoid requiring multi-finger gestures as the only way to perform an important action.
- Provide clear pressed/active feedback.
- Make the primary control reachable on common phone grips.
- Keep camera movement from accidentally activating nearby buttons.
- Do not capture gameplay input while a control-layout editor or key-binding capture is active.
- Ensure menus and respawn do not leave a gameplay button permanently stuck in a toggled state.

A movable/resizable touch-layout editor is a potential later accessibility feature, not an automatically approved feature. If approved, use stable control IDs, store positions in scale relative to the safe-area container, clamp sizes and positions, validate saved layouts, provide reset and left-handed presets, and check for overlap after device changes.

Do not use pixel positions as saved layout data; they break when resolution changes.

## 7. Inventory and large lists

The source virtualisation guide makes an important distinction: do not virtualise every list by default.

- Under about 100 simple entries, a normal list/grid may be simpler and fast enough.
- If items can be stacked, stack them first; 900 copies of 40 item types should not require 900 visual cards.
- Use paging for variable-height rich content where fixed cell sizes are difficult.
- Consider virtualised grids for genuinely large collections with fixed cell sizes and measured UI rebuild cost.

For any list:

- Keep a stable sort order.
- Do not jump the player's scroll position when an item arrives.
- Reset to the top only when search/filter/sort makes the old position meaningless.
- Rebind only visible cells when possible.
- Cancel animations when a cell is recycled/reused for a different item.
- Provide keyboard/controller selection where the UI is available on those platforms.
- Use visible empty/loading/error states.

The approved Tree Index, specimen inventory and future Pet Index should use their own game-specific specifications. The external example's favorites, locks, fusion or delete modes do not approve those features for Chop A Tree.

## 8. UI motion and performance

Roblox caches ScreenGui appearance until descendants or properties change. Avoid needless property writes and full-grid rebuilds during scrolling.

- Do not rebuild hundreds of cards for every small inventory update.
- Do not tween a virtualised cell's Position while the virtualiser owns that position.
- Animate an inner visual element instead of the cell's layout position.
- Keep entrance animations limited to the initial visible group; newly scrolled-in rows should not animate as if the list is lagging.
- Use one shared motion standard rather than arbitrary tween timings in every screen.
- Avoid leaving hidden menus and giant textures alive when they are not needed.

Profile before adding a virtualisation framework. Unnecessary complexity can create selection, focus, animation and accessibility bugs.

## 9. Chop A Tree UI verification checklist

### Phone layout

- [ ] Primary screens have a deliberate phone arrangement.
- [ ] No important text/buttons fall under notches or Roblox top-bar controls.
- [ ] Tap targets and spacing pass the agreed minimum review thresholds.
- [ ] No unintended overlap, clipped panels or unreachable controls.
- [ ] Tested on compact and wide phone viewports.
- [ ] Tested on a real Android phone, not only the Studio emulator.

### Accessibility

- [ ] PreferredTextSize changes are respected.
- [ ] Screens remain usable at Largest.
- [ ] ReducedMotionEnabled is respected, including mid-session changes.
- [ ] Colour is not the only way to convey rarity/status.
- [ ] Essential information is not hover-only.
- [ ] No essential action requires rapid tapping or a multi-finger gesture.

### Inventory/Index

- [ ] Layout is based on measured item count and item complexity.
- [ ] Sorting/filtering has deterministic behaviour.
- [ ] Scroll position does not jump unexpectedly.
- [ ] Large lists do not rebuild unnecessarily.
- [ ] Virtualised cells cancel animation before being rebound.
- [ ] Private player data is shown only to the owner.

### Input

- [ ] Touch, keyboard/mouse and gamepad controls are reviewed separately.
- [ ] Menu open/close and respawn do not leave stuck input states.
- [ ] Edit/configuration modes do not trigger gameplay actions.
- [ ] Back navigation and selection remain predictable.

## 10. Source references reviewed

LihFolk Vault V2:

- Responsive UI for Phone Tablet Console and PC.
- Safe Areas and Insets.
- Virtualized Lists and Large Inventories.
- Input Remapping and One-Handed Play.
- Mobile Button Layout Editor.
- UI Motion Language and Timing.
- Readable Text and UI Scale.
- Accessibility.

Chop A Tree authority sources:

- Nugget Concept Master Guide v1.4.
- Current UI/Index/Inventory specifications.
- Phase 1 touch-first acceptance requirements.
- Current approved shop placement/UI approval boundaries.

## 11. Evidence limitations

- No HUD, shop, inventory or Index UI was created or modified in this batch.
- No UI layout test or device performance test was run.
- No touch-layout editor or accessibility setting was implemented.
- Current API information was checked against official Roblox Creator Hub documentation on 2026-12-26. Recheck before implementation.
- This standard does not approve new UI designs or shop interfaces; it defines quality requirements for future approved UI work.
