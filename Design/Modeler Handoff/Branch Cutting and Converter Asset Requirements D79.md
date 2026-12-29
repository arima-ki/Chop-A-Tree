# Branch Cutting and Branch Converter — Asset Requirements (D79)

**Project:** Steal a Stump  
**Status:** OWNER-APPROVED ITEM IDENTITY; asset design and delivery remain owner/modeler work.  
**Authority:** D79, Master Guide v1.5, Field 05, D77/C58-C60.

## 1. Asset identity

The plantable item is **Branch**: a prepared, viable branch cutting representing the exact unique tree specimen that the player carried home as a stump. It must read clearly as a plantable branch cutting rather than a seed. This is the game's fictionalized propagation representation; no claim is made that every real species naturally roots from an unprepared branch.

The modeler owns the visual design. This brief intentionally does not prescribe silhouette geometry, branch count, foliage, palette, materials, textures, dimensions, VFX, animation or style. Do not copy third-party game assets or art.

## 2. Existing conversion function — unchanged

- One Branch Converter remains assigned in front of each plot/base in the existing approved location.
- It converts one delivered stump into exactly one Branch through the existing **3-second background process**.
- Conversion does not create a second specimen, choose a new species, reroll rarity/size/mutations, alter a mutation, award a bonus or change provenance.
- The resulting Branch is the same unique specimen: preserve specimen ID, species, biome, rarity, mutations and qualifying-returner provenance.
- Do not add a new crafting recipe, manual branch-cutting step, consumable tool, extra conversion timer or additional progression gate.

## 3. Unchanged player lifecycle

Branch inventory → free placement in the owner's plot → Pre-planted Branch → existing Branch Luck/mutation waiting stage → permanent reusable Watering Pot → existing server-locked size roll and presentation → Growing tree and passive income.

D77/C58-C60 mechanics remain unchanged: Branch Luck formula and caps, eligible mutation window, one server-generated size result, 2.0-second pour presentation, 2.4-second silhouette reel, income beginning when the reel resolves, 1.2-second reveal, permanent shovel removal rules, offline credit, persistence/recovery and Tree Index provenance.

## 4. Integration boundary

- Supply the Branch model and Branch Converter model/presentation according to the owner's art direction.
- Coordinate the model hierarchy, pivot, attachment/interaction surface and required attributes with engineering before delivery; do not assume the old asset's hierarchy is reusable.
- The existing Watering Pot remains the growth trigger. Any required Branch attachment/pivot adjustment is an asset compatibility matter; do not alter growth mechanics to fit an unreviewed model.
- Do not create or modify Roblox scripts, remotes, saved profiles or place settings as part of the modelling deliverable.

## 5. Acceptance checks after owner delivery

- The item is visibly a Branch and not a seed.
- One conversion produces one Branch for the same specimen; no duplication or data loss.
- Species, biome, rarity, mutation set, unique identity and qualifying-returner provenance remain the same.
- The existing 3-second conversion and plot placement flow still fit the supplied asset.
- Watering Pot interaction remains compatible without changing the approved timings or result.
- Mobile readability, draw cost, collision and hierarchy are inspected after the actual asset is supplied.

**Not implied:** asset creation, import, placement, runtime integration, code implementation or testing. Those remain separate deliverables and require fresh evidence.
