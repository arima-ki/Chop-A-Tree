# World Interaction and Presentation API Crosswalk

**Status:** Original Steal a Stump application notes from a selected deep-review batch of the owner-provided API and Concept Atlas. This document does not copy the source notes.

## Source notes reviewed

- `ProximityPrompt`
- `GetPartBoundsInBox`
- `Workspace`
- `WaitForChild`
- `Animator`
- `MeshPart`
- `SurfaceAppearance`
- `TweenService`
- `Raycast`
- `StreamingEnabled`

The API snapshot in the source atlas is dated October 2026. Verify version-sensitive properties and behavior against current Roblox documentation before implementation.

## 1. Player interaction choice

Use the interaction mechanism that matches the player's intention:

- **ProximityPrompt:** player deliberately chooses an action near an object. It supports device-appropriate prompt glyphs and mobile tapping.
- **Touched:** an action is meant to happen because physical contact occurs. Do not use it as proof of a secure purchase, pickup, reward, or hit.
- **Spatial query / point-in-zone check:** determine whether a character or object occupies an area.

For every important prompt, the server must still validate the player, target identity, distance, ownership, current state, cooldown and rate limit. A visible prompt is an input affordance, not an authorization system.

**Steal a Stump application:** axe-shop, egg-shop, plot, seed-machine, and hauling-station interactions should be designed for touch-first use. Avoid requiring a keyboard key or tiny click target.

## 2. Spatial queries and exact hit validation

`GetPartBoundsInBox` is a broad-phase bounding-box query. It can report an overlap even when the actual mesh surfaces do not touch, especially with large or rotated meshes.

Use it to find possible candidates, not as the final proof of a precise hit. Follow with a more exact check where gameplay fairness requires it, such as a raycast, shape query, distance check, or explicit geometry rule.

For a raycast-based interaction, configure the filter deliberately and validate:
- The ray begins at a server-trusted origin or a server-checked character position.
- The target is the intended object and is in range.
- The line of sight is clear when required.
- The hit is legal for the current tool/action/state.
- The request is within its server cooldown and rate limit.

**Steal a Stump application:** a client saying “my axe hit this tree” is not enough. The server must determine whether the selected tree/chunk is valid and reachable. A bat attack also needs server-side target/range/line-of-sight checks consistent with the approved gameplay rules.

## 3. Workspace and streaming

Workspace content replicates to clients, but with instance streaming enabled, distant objects may not currently exist on a particular client's local DataModel.

- Never assume a Workspace descendant is present merely because it exists on the server.
- Do not place secrets or privileged configuration in replicated containers.
- Make streamed object setup resilient to stream-out and stream-in.
- Keep essential gameplay state on the server; client rendering must tolerate missing distant instances.
- Do not assume ReplicatedStorage is streamed like Workspace.
- Streaming settings and server-authority modes are version-sensitive; inspect current place settings and official documentation.

A map of six biomes can still have a large asset and instance footprint. Decide streaming and model-atomicity behavior based on the actual map hierarchy, target device tests, and current implementation—not solely on a note that says streaming is mandatory for another project.

## 4. WaitForChild and asynchronous readiness

`WaitForChild` is useful for replication-order races, but it can also wait forever if the expected child never appears.

- Use a timeout where absence is possible.
- Handle the timeout explicitly; do not continue as if the child exists.
- Do not “fix” every missing child by increasing the timeout.
- For streamed/tagged world objects, prefer lifecycle-aware setup that handles tag-added, stream-out, and stream-in.
- A parent folder arriving does not guarantee every descendant is already available.
- Avoid large unbounded waits during startup that can leave a loading screen stuck.

## 5. Animator and rig replication

- Use the supported Animator loading path rather than the deprecated Humanoid convenience loader when writing new code.
- For character animation replication, use the server-created Animator under the Humanoid/AnimationController as appropriate.
- Do not create a replacement Animator locally for a character and expect the server/client replication path to match.
- Confirm rig type, joints, animation ownership/permissions, and runtime replication in a real multi-client test.
- Animation markers may trigger presentation effects, but must not independently authorize damage, currency, drops, or purchases.

**Steal a Stump application:** axe swing, carrying, bat, pet idle/follow, and tree growth presentation must use the correct rig/controller setup. The server remains authoritative for gameplay outcomes.

## 6. MeshPart and SurfaceAppearance

- `SurfaceAppearance` is intended as a child of a `MeshPart`; it does not provide PBR mapping to an ordinary Part or Union.
- Inspect the expected color/normal/roughness/metalness/emissive maps on the actual imported asset.
- Check texture resolution, memory cost, material appearance under game lighting, and visual consistency on a phone.
- Preserve source assets and test a small import sample before mass integration.
- A correct thumbnail or successful import is not proof of correct materials, collision, pivots, scale, or mobile performance.

## 7. TweenService and responsive motion

TweenService is useful for simple transitions, but it is not a general spring/physics animation system. Rapidly interrupted motion can feel wrong if every new tween restarts from a fixed curve.

- Cancel or replace the previous tween deliberately when a new state supersedes it.
- For highly interruptible motion, choose a state-based interpolation/spring approach only when needed and measured.
- Keep motion duration and distance modest on touch-first UI.
- Provide reduced-motion behavior where the UI design requires it.
- Do not let UI tween completion decide server gameplay state.

## 8. Review checklist

- [ ] Interaction type matches player intent and mobile input.
- [ ] Prompt activation is revalidated on the server.
- [ ] Spatial queries are treated as candidate detection, not exact contact.
- [ ] Line of sight and range are checked for sensitive world interactions.
- [ ] Workspace access handles streaming and missing descendants.
- [ ] Every potentially unbounded WaitForChild has a timeout and fallback.
- [ ] Tagged world components are idempotent and stream-out safe.
- [ ] Animator creation and animation replication match the rig and server ownership path.
- [ ] Animation markers trigger presentation, not authoritative rewards.
- [ ] SurfaceAppearance maps are checked on the actual MeshPart.
- [ ] Imported assets are tested for scale, pivot, collision, materials and mobile cost.
- [ ] UI motion handles interruption and reduced-motion requirements.
- [ ] Runtime behavior is tested on a phone and with multiple clients where relevant.

## Limits

These notes define engineering review criteria, not proof that any feature exists in Steal a Stump. No map import, model replacement, asset upload, animation publish, place save, or runtime test was performed.
