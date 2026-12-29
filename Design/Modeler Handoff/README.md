---
title: Steal a Stump — Modeler Handoff
tags: [modeler, asset-handoff, references, world, trees, mobile]
created: 2026-12-27
updated: 2026-12-29
status: PRELIMINARY — reference inventory and handoff routing; asset inputs remain incomplete
authority: Nugget Concept Master Guide v1.4; owner decisions D38, D53, D65, D68, D71, D77/C58-C60; Map Brief v1.8 (D72)
---

# Steal a Stump — Modeler Handoff

> [!warning] Read this before modelling
> This page routes modelers to the current design authority and lists the files actually present in the public repository. It is **not** a complete per-asset art brief. Several required visual-reference categories are empty, and critical measurements/interfaces remain unverified. Do not invent biome themes, species identities/silhouettes, color palettes, dimensions, Watering Pot visuals or gameplay placement to fill gaps. The tree-growth sequence and label mapping are now owner-approved under D77/C58: 2.0s pour, 2.4s decelerating reel across four size silhouettes, stop on the stored result and show the approved label, enter Growing/start income, then 1.2s full-tree reveal. Modelers still own the actual silhouette artwork, Pot model, water VFX, final tree scale/meshes and reveal animation. Use the exact C58 sequence; do not independently alter gameplay timings or labels. Request missing art direction before finalizing a model.

## 1. Read in this order

1. [Nugget Concept Master Guide v1.4](../../ChopATree-Vault-Claude/ChopATree-Vault/02%20Game/00%20Overview/Nugget%20Concept%20Master%20Guide.md) — single active game-design authority.
2. [Field 02 — Biomes](../../ChopATree-Vault-Claude/ChopATree-Vault/02%20Game/08%20Game%20Field%20Directory/02%20Biomes.md) — six-biome order, ordinary species roster, spawn and event-area requirements.
3. [Field 03 — Trees and Specimens](../../ChopATree-Vault-Claude/ChopATree-Vault/02%20Game/08%20Game%20Field%20Directory/03%20Trees%20and%20Specimens.md) — rarity, tree data and footprint targets.
4. [Field 05 — Plots and Growth](../../ChopATree-Vault-Claude/ChopATree-Vault/02%20Game/08%20Game%20Field%20Directory/05%20Plots%20and%20Growth.md) — free-placement Branch placement, 3-second conversion, Pre-planted Branch, Watering Pot and watering-triggered growth presentation; the old bottom-up layered-slice direction is rejected by D77.
5. [World and Biome Asset Production Standard](../../ChopATree-Vault-Claude/ChopATree-Vault/00%20Admin/World%20and%20Biome%20Asset%20Production%20Standard.md) and [3D Asset, VFX, Audio and Mobile Integration Standard](../../ChopATree-Vault-Claude/ChopATree-Vault/00%20Admin/3D%20Asset%20VFX%20Audio%20and%20Mobile%20Integration%20Standard.md) — asset brief, export, collision, material and mobile review expectations.
6. [Production Responsibilities and Asset Handoff Agreement](../../ChopATree-Vault-Claude/ChopATree-Vault/03%20Development/Production%20Responsibilities%20and%20Asset%20Handoff%20Agreement.md) — ownership and code-facing handoff.

The [Reference Asset Library index](../Reference%20Assets/README%20%28Tree%20index%29.md) lists the visual-reference categories. Images are inspiration/communication inputs; they do not automatically approve copying a third-party design or change game mechanics.

## 2. Current approved biome and tree names

D68 controls the approved public-facing biome and tree labels. D71 separately resets map production: the old GLBs and their node hierarchy are retired. New Blender collection/object names must follow the v1.8 brief; no legacy GLB node names or asset IDs need to be preserved.

| Biome | Common | Uncommon | Rare | Legendary | Mythical | Secret | Colossal |
|---|---|---|---|---|---|---|---|
| Woodland | Moss Oak | Fernbark | Dewbirch | OPEN | OPEN | The Worldroot | The Mother Tree |
| Autumn Grove | Cinder Maple | Russet Elm | Flameash | OPEN | OPEN | OPEN | The Crimson Harvest |
| Sandstone Valley | Dune Palm | Sandcedar | Oasis Date | OPEN | OPEN | The Sunken Sun | The Living Oasis |
| Crystal Peaks | Quartz Pine | Geode Spruce | Prism Fir | OPEN | OPEN | The Shattered Crown | The Crystal Heart |
| Twilight Forest | Dusk Willow | Moonpetal | Whisperbark | OPEN | OPEN | Evernight | The Nightwing Bloom |
| Heaven's Garden | Halo Poplar | Dawn Aspen | Cloudbloom | OPEN | OPEN | Icarus' Promise | Tree of Life |

**Important:** Legendary and Mythical species remain OPEN in all biomes. Autumn Grove's Secret species remains OPEN. Do not create placeholder species or assume the names dictate a specific silhouette, species, color palette, material or animation.

### Retired map-source identifiers

D71 rejects and retires both previous map GLBs. Their legacy node names, hierarchy, coordinates, anchors, markers, transforms and asset identifiers are not part of the new map contract. Build all new collections and object names from the clean Blender scene and the v1.8 brief. Do not preserve or import a legacy GLB node identifier solely for compatibility.

## 3. Current map handoff and retained visual references

### Active map authority — D71

The current map brief is [Map Brief v1.8](v1.8/Chop%20A%20Tree%20-%20Map%20Brief%20v1.8.md) (D72). It calls for a **completely new map from a clean Blender scene**. The former original and repaired map GLB binaries have been removed from the current repository tree and must not be used as sources, templates or measurement references. Do not reuse their geometry, transforms, coordinates, node names, hierarchy, spawn markers or event anchors.

The new editable `.blend` is the working source. The owner/modelers must deliver a neutral blockout, top-down/elevation/player-eye views and a measured area report for owner approval before detailed modelling. A new GLB is exported only from that approved new scene and must be separately validated before Roblox import or gameplay use. No new map geometry has been delivered or imported by this documentation decision.

### Retained image references — visual context only

The following images remain in the repository as older visual-reference material. They are **not** authoritative map geometry, layout, scale, coordinate or measurement sources. The v1.8 brief and latest owner decisions override any conflicting details in these images.

- [Base plots reference](../../ChopATree-Vault-Claude/ChopATree-Vault/03%20Development/02%20Phase%201%20-%20Core%20Vertical%20Slice/Assets/03%20Map%20References/Base%20Plots%20Reference.jpg)
- [Map biomes reference](../../ChopATree-Vault-Claude/ChopATree-Vault/03%20Development/02%20Phase%201%20-%20Core%20Vertical%20Slice/Assets/03%20Map%20References/Map%27s%20Biomes%20Reference.png)
- [Map front-view reference](../../ChopATree-Vault-Claude/ChopATree-Vault/03%20Development/02%20Phase%201%20-%20Core%20Vertical%20Slice/Assets/03%20Map%20References/Map%27s%20Front%20View.png)
- [Map top-view reference](../../ChopATree-Vault-Claude/ChopATree-Vault/03%20Development/02%20Phase%201%20-%20Core%20Vertical%20Slice/Assets/03%20Map%20References/Map%27s%20Top%20View.png)

**Historical technical records:** the Phase 1 GLB handoff, structural audits, comparison report and repaired-GLB anchor inventory are retained only as historical records of the rejected files. They are not current map specifications and must not supply coordinates, geometry, object names or implementation anchors.

**Plot-count authority:** the approved game has exactly six plots, Plot_01 through Plot_06. The v1.8 brief's six-plot layout overrides older screenshots that show eight beds or any other earlier plot arrangement.

### Other design references

| Category | Files present | What they help communicate |
|---|---|---|
| Axe Shop | 4 JPGs in [Axe-Shop](../Reference%20Assets/Axe-Shop/) | Axe-shop panel/presentation inspiration; not approved shop UI or building geometry |
| Inventory HUD | 3 JPGs in [Inventory-HUD](../Reference%20Assets/Inventory-HUD/) | Inventory panel and information hierarchy |
| Pet Index | 2 JPGs in [Pet-Index](../Reference%20Assets/Pet-Index/) | Pet Index presentation only; not pet models/species |
| Stump carrying | 1 blueprint JPG + 1 gameplay reference JPG in [Stump-Carrying](../Reference%20Assets/Stump-Carrying/) | Horizontal shoulder/upper-back carry arrangement and reference pose |

The repository also contains written video-reference notes, but the original MP4 recordings are not committed here; the source register says they are retained outside GitHub. No raw video file is available in this repository for frame-by-frame inspection.

## 4. Reference categories currently missing actual images

The following folders currently contain README files but no image/blueprint attachments:

- [Tree and Biome Visuals](../Reference%20Assets/Tree-and-Biome-Visuals/) — no actual tree-species, silhouette, material or biome-look reference images.
- [Tree Felling and Animations](../Reference%20Assets/Tree-Felling-and-Animations/) — no tree-fall/animation reference images.
- [Tree Index](../Reference%20Assets/Tree-Index/) — no Tree Index screenshots.
- [Lobby and Plots](../Reference%20Assets/Lobby-and-Plots/) — no dedicated lobby/plot references in this category; use the four map-reference files above as current layout context.
- [Stump and Branch Converter](../Reference%20Assets/Stump-and-Branch-Machine/) — no branch-machine or stump-presentation image in this folder.
- [Hauling Station](../Reference%20Assets/Hauling-Station/) — no hauling-station model/presentation images.
- [Player GUI](../Reference%20Assets/Player-GUI/) — no player-HUD/control references.
- [Gameplay Screenshots](../Reference%20Assets/Gameplay-Screenshots/) — no gameplay stills.

This is the main reason the repository alone is **not yet sufficient for accurate, owner-approved modelling of every tree, biome, machine, station or UI element**. Do not fill these gaps by inventing an art direction.

## 5. Known technical/asset inputs still incomplete

1. **Per-biome visual briefs:** the project has a workflow standard requiring each biome brief (identity, silhouette, palette, lighting/atmosphere, landmark, materials, scale and “not this” constraints), but this handoff has not found six complete owner-approved visual briefs in the current reference library. The biome labels alone are not art direction.
2. **Tree-growth presentation (D77/C58 approved):** after server-confirmed watering and a durable one-time size roll, the supplied water-pour presentation runs for 2.0 seconds; then a 2.4-second decelerating silhouette reel cycles Small/Medium/Large/Gigantic and stops on the saved result; the matching announcement appears (Small 2× BIG!, Medium 4× BIG!, Large 7× HUGE!, Gigantic 10× GIGANTIC!); the specimen enters Growing and passive income begins; a 1.2-second full-tree reveal follows. Labels and timings are presentation only; size odds and income multipliers are unchanged. The reel is not another random roll. Modelers provide the four silhouette states and final tree reveal; reduced-motion/static fallbacks must preserve the same saved result. The old bottom-to-top layered-slice system is rejected; no top-to-bottom layered-slice system is approved.
3. **Model dimensions:** Colossal footprint values are targets (30%, 32%, 34%, 36%, 38%, 40% of usable biome ground area); they are not fixed stud dimensions or verified fit. The Mythical model target is approximately 5–20% of usable biome ground area. Actual projected bounds and usable areas must be measured against the new owner-approved Blender blockout and actual supplied models.
4. **Ordinary tree spawn markers:** the checked-in anchor inventory lists 21 tree-spawn markers under the legacy Woodland/Tier 1 source group only. It does not provide an equivalent documented marker inventory for the other five biomes.
5. **Colossal anchors:** the checked-in anchor inventory does not list six verified gate-front Colossal anchor coordinates. These must be authored in the new clean Blender scene and checked against the new owner-approved map blockout and approved model bounds.
6. **Stump rig interface:** the images communicate a shoulder-mounted horizontal carry pose, but do not define final Roblox attachment names, pivot, weld/constraint, collision/query properties or character-rig interface.
7. **Physical building references:** D53 approves four shop building placements; D65 schedules a Branch Converter in front of each plot/base and a hauling station opposite it. The repository currently lacks dedicated building-model image references for those assets. Shop UI is not approved.

## 6. Approved owner/modeler asset schedule

**Current base-map deliverable:** new clean-Blender lobby, six equal plots, open natural entrance and safe strip, central route and six connected biomes under v1.8. The map export excludes gameplay trees, stumps, pets, characters, scripts, UI, shop buildings, Branch Converters and hauling stations.

**Separate approved/scheduled asset work:** D53's four shop placements and D65's Branch Converters/hauling stations remain on the owner/modeler schedule, but their models are delivered and positioned separately after the new map blockout is approved. Their exclusion from the current base-map export does not cancel those approved/scheduled assets. Shop interfaces/windows remain NOT APPROVED; branch-machine queue/interface details still require an approved implementation contract.

The owner/modelers create and place all visuals under D38. Approval/scheduling is not evidence that an asset has been created, delivered, imported, placed or verified.

## 7. Required modeler delivery package

For each significant asset or batch, provide:

- Editable source file(s), e.g. `.blend`, plus all required texture/material source files.
- Exported `.glb`/`.fbx` file and export settings/version.
- Exact asset name/key and intended hierarchy.
- Dimensions in the approved project scale, pivot/origin, forward/up axis and placement convention.
- Intended collision/query/touch behavior and separate collision geometry where needed.
- Triangle count, unique mesh count, material count, texture dimensions/format and expected in-world simultaneous copy count.
- Rig/bone/attachment requirements for animated or carried assets.
- Preview screenshots at the intended gameplay camera distance.
- Source filename/version/hash and a delivery manifest; Roblox asset IDs are recorded only after actual upload/readback.
- Known issues and assets/dependencies not included.

No universal project-specific triangle/material budget is invented by this handoff. Use the asset standards and obtain a project-specific measured budget before high-volume asset production.

## 8. Handoff and access boundary

This GitHub repository is public, so anyone with the link can view and download its tracked project files. Read access does not grant permission to edit the repository or Roblox experience; no collaborator or Studio permissions are implied. Use a review branch/PR for repository changes and an isolated Roblox test place for any approved integration. Do not give a contributor live production-place access merely to deliver a model.

**Engineering source status:** the isolated Rustudio test place has since been saved as PlaceVersion 79 (save only, not published). A focused D69 delta snapshot now archives the exact Config, PlantingService and PlantingServiceTests sources from v79, including the 8-to-40 capacity rules and free-placement footprint check. This is not a full export of all Phase 1 services or Main; the remaining service-source parity work is still open. The code snapshot does not establish map/plot geometry or model integration. See the [Script Registry](../../ChopATree-Vault-Claude/ChopATree-Vault/03%20Development/Script%20Registry.md), [D69 source snapshot](../../ChopATree-Vault-Claude/ChopATree-Vault/03%20Development/02%20Phase%201%20-%20Core%20Vertical%20Slice/05%20Source%20Snapshots/D69%20Plot%20Capacity%202026-12-28/README.md) and [D69 implementation evidence](../../ChopATree-Vault-Claude/ChopATree-Vault/03%20Development/02%20Phase%201%20-%20Core%20Vertical%20Slice/04%20Reports/D69%20Plot%20Capacity%20Implementation%20Evidence%202026-12-28.md).

**External reference boundary:** an earlier repository snapshot contained partial copies of the owner's LihFolk-related external AI knowledge collections. The 2026-12-28 cleanup review branch removes those raw source folders; the original collections remain in the owner's Dropbox. The repository retains only Steal a Stump-specific standards and summaries. Modelers should use the project design and asset links above, not external AI knowledge collections. Follow the source licensing and attribution requirements recorded in the project's AI Agent Knowledge Integration Standard.

## 9. Current handoff verdict

**PRELIMINARY — NOT MODEL-COMPLETE**

The repo gives a modeler a useful starting point for the map structure, six-plot scope, selected names, some UI presentation and stump-carry concept. It does **not** yet provide enough visual direction to accurately reproduce all six biomes and every tree species without owner-supplied briefs/reference boards. The main missing inputs are tree/biome visuals, six biome art briefs, actual Pot/water VFX/silhouette/reveal assets, model dimensions/scale and machine/station/building visual references. The growth sequence and labels are now specified under C58; the visual assets and mobile validation are not delivered or verified.

Do not treat modeler delivery as accepted until the owner approves appearance and the asset is technically inspected/imported/tested under the existing project acceptance standards.


## D79 — Branch assets

The active plantable-item identity is Branch. See [Branch Cutting and Converter Asset Requirements D79](Branch%20Cutting%20and%20Converter%20Asset%20Requirements%20D79.md). The item is a prepared viable branch cutting representing the same unique specimen as the delivered stump; the existing one-to-one 3-second conversion and D77 growth function remain unchanged. All models, visual design, animations and VFX are owner/modeler supplied.
