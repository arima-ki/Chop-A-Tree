# Steal a Stump: Map Brief v1.8

**Date:** 28 December 2026. **Replaces:** v1.7. **Authority:** Master Guide v1.5 and Decisions D34–D79. If this brief and the Guide disagree, the Guide wins; tell the owner.

**Words used here:** CONFIRMED = decided by the owner. TEST VALUE = a starting number for the blockout, expected to change. OPEN = not decided; do not guess.

## 1. What to build (CONFIRMED)

One new map made from an empty Blender scene: a lobby with six player plots, a safe entrance strip and six connected biomes. Nothing from either old map file may be reused (no shapes, sizes, names or positions).

**Order of work:** (1) plain grey-box blockout, (2) owner approval, (3) detail, materials and dressing. Do not start step 3 before step 2.

**Included:** ground, lobby, plots and fences, walkway, static scenery and landmarks, the hidden helper objects in section 6.

**Not included:** shop buildings, Branch Converters, hauling stations, totems, gameplay trees and stumps, pets, characters, screens or menus, effects, animations, scripts. Their **space** is still reserved (section 3).

**No visible text anywhere.** No signs, plaques, logos, numbers or named gates. No round planter or centre monument. No checkerboard or tiled floor. No gates between biomes: each biome blends into the next with a natural edge.

## 2. Size and layout

![World plan](figure1-world.png)

TEST VALUE: 175 studs wide, 560 long (about 1 : 3.2). 1 Blender unit = 1 stud. Include a 5-stud-tall reference figure that is not exported.

| Area, from spawn | Share of map | Depth (studs) | Colour direction |
|---|---|---|---|
| Lobby including 6 plots | 18% (lobby 6, plots 12) | 101 | natural grass and earth |
| Safe entrance strip | 4% | 22 | calm transition |
| Woodland | 10% | 56 | fresh green, warm bark |
| Autumn Grove | 11% | 62 | burnt orange, amber, russet |
| Sandstone Valley | 12% | 67 | sand, ochre, terracotta |
| Crystal Peaks | 13% | 73 | cool blue, cyan, pale ice |
| Twilight Forest | 15% | 84 | indigo, muted teal, soft glow |
| Heaven's Garden | 17% | 95 | ivory, pale gold, sky blue |

Shares are TEST VALUES. The biome order is CONFIRMED.

## 3. Lobby and plots

![Lobby plan](figure2-lobby.png)

**CONFIRMED**

- Two banks of three plots, one on each side of a shared walkway that runs toward the biomes.
- **Plot_01 and Plot_02 are nearest the biomes**, then 03 and 04, then 05 and 06 nearest spawn. Looking from spawn toward the biomes, odd numbers are on the left.
- The spawn plaza is at the end of the lobby **farthest from the biomes**, with 6 spawn points facing them.
- All six plots are identical: same size, fence, gate and decoration.
- Each plot holds 8 trees at the start and up to 40 after eight expansions. Reserve the full 40 space from the first day, with a gap between neighbouring plots. Trees are placed freely: no pads, pots or marked cells.
- Low timber fence, one gate facing the walkway. Fence, gap, gate and walkway stay outside the planting area.

**TEST VALUES**

- Plot planting area 65 × 26 studs. Walkway 30 wide.
- Put the 8-tree starting area next to the gate, so a new player plants quickly.
- **Empty pads:** 8 × 8 for a Branch Converter in front of each plot, 8 × 8 for its hauling station on the other side of the gate, and four 14 × 14 shop pads (Axe, Egg, Speed Multiplier, Equipment) beside the spawn plaza. Keep pads clear of the gates and walking line.

**Check in the blockout:** show 40 stand-in discs in one plot. At 65 × 26 each tree gets about 6 × 7 studs. If real trees are bigger, report it.

## 4. Route, biomes and the giant tree

- One wide, continuous, walkable route from the lobby through all six biomes. No jumps, cliffs, narrow bridges or anything hanging over it. Scenery goes on both sides.
- Each biome is 85% main area and 15% blending edge (never more than 20%). TEST VALUE.
- Each biome needs broad open ground for normal trees. A Mythical tree may cover 5–20% of usable ground.
- **Giant (Colossal) tree clearing (CONFIRMED):** one per biome, at its far end, before the next biome begins. It is centred, and **the route splits and passes around both sides**. Landmarks stay outside it.
- Giant tree footprint targets (CONFIRMED) of usable biome ground: 30, 32, 34, 36, 38, 40%.
- **OPEN, tight fit:** counting usable ground as about 68% of a biome, a round footprint leaves only 3 to 10 studs of depth to spare. The dashed ovals show one way to fit it (wider than deep). Show this for all six in the blockout, with the route around it, and let the owner choose: oval clearing, deeper biome or larger map.
- **Totem hiding spot (CONFIRMED that each biome has one):** leave one tucked-away nook per biome, out of the main sight line, at least 10 × 10 studs (TEST VALUE). Do not model the totem.

## 5. Look of each biome

Shared style: bright, clean, chunky low-poly; large shapes first; easy to read on a small phone. Each landmark sits to one side in the far half, **outside the giant tree clearing**.

| Biome | Ground and shapes | Landmark idea | Avoid |
|---|---|---|---|
| Woodland | rolling grass, mossy mounds, round canopies, root flares; bright daylight | moss-covered root arch | orange, sand, crystals, night colours, dense foliage |
| Autumn Grove | gentle rises, leaf clearings, broad crowns; golden hour | large fan-shaped autumn canopy | snow, crystals, red fog, night |
| Sandstone Valley | wide valley, layered rock, mesas, broad arches; warm dry sun | natural sandstone arch | narrow canyon, climbing, water, dense trees |
| Crystal Peaks | foothills and shelves with ramps, faceted rock and crystals; crisp cool light | crown-like crystal ridge | spikes on the route, snowstorm, glowing fog |
| Twilight Forest | uneven floor, curved trunks, arching branches; readable dusk | crescent stone arch | black floor, horror props, thick fog, neon everywhere |
| Heaven's Garden | broad terraces joined by ramps, pale stone, gold accents; open sky | halo-like garden arch | floating islands, white glare, crowded towers |

## 6. Hidden helper objects (CONFIRMED, invisible in game)

Names must be exact. Use simple boxes or points. They are not scenery.

| Name | What it marks |
|---|---|
| `Plot_01` … `Plot_06` | each plot's own collection; must end up as a **Model** with this name in Roblox |
| `PlantableBounds` (one inside each plot) | a flat box covering only ground where trees may go |
| `Zone_Lobby`, `Zone_EntranceStrip`, `Zone_Biome_01` … `_06` | boxes that tell the game where players are |
| `Spawn_01` … `Spawn_06` | spawn points, facing the biomes |
| `TreeArea_01` … `_06` (add `_A`, `_B` if split) | open ground where normal trees may appear |
| `ColossalAnchor_01` … `_06` | centre of each giant tree clearing |
| `TotemSpot_01` … `_06` | each totem nook |
| `BranchConverterPad_01` … `_06`, `HaulPad_01` … `_06`, `ShopPad_Axe`, `ShopPad_Egg`, `ShopPad_Speed`, `ShopPad_Equipment` | the empty pads |

Visible groups: `World_Lobby`, `World_EntranceStrip`, `Biome_01_Woodland` … `Biome_06_HeavensGarden`, `World_MainRoute`. Keep reference objects under `REF_`.

Empty points can be lost on import, so use small boxes, and test one small export in Roblox before building everything.

## 7. Technical limits

- Separate meshes by area; never one giant mesh. Under 10,000 triangles per mesh where practical, never over 20,000.
- **Vertex colours only.** No image textures unless the owner approves one.
- Simple collision. Small plants and decoration do not block players.
- No third-party models or textures without recorded permission.
- State your up axis, forward axis and export settings.

## 8. Deliver

**Blockout:** `.blend`; top view; one player-eye view of the lobby and each biome; all plots at 8 and at 40; the clearings with footprint discs; a sheet of measured sizes and area shares; a list of anything that did not fit.

**Final:** `.blend` and exported `.glb`; list of object names, sizes, triangle counts; note of what blocks players.

## 9. Acceptance

- No visible text. Six identical plots in the right order. Spawn faces the biomes.
- Route is continuous and walkable. Six biomes in order and easy to tell apart.
- 40-tree areas and gaps fit. Pads and helper objects are present with exact names.
- After import into the test place: scale, collision, walking and phone performance are checked. None of this is proven yet.
