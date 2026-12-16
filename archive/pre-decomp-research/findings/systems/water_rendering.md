# Water Rendering in Cossacks 3

> **Historical / Speculative Notes Disclaimer:** This document contains early working notes and rough hypotheses gathered from raw Ghidra decompiler pseudocode *before* full Pascal source recovery was completed. Many assumptions, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior, refer directly to [`src/`](../../../../src/).

TL;DR: **engine water is not a static texture, it is a planar reflection** (render-to-texture + projective texgen). There is no static "water bitmap" that can simply be mapped onto an arbitrary quad. This is the key takeaway for the `water_edge` plugin (rendering beyond the map edge).

## Address Map

| Address | Name | Role |
|---|---|---|
| `0x0081e438` | `RenderTerrainAndWaterPass` | Top-level terrain+water render pass (called via vtable, 25 callees). |
| `0x0081c04c` | `SetupWaterReflectionTexture` | Allocates/configures the reflection texture (target `renderMgr+0xa4`), projective `glTexGeni`. |
| `0x0081d88c` | `RenderTerrainMesh` | Primary terrain mesh renderer (2895 bytes). Sole caller is `RenderTerrainAndWaterPass`. |
| `0x00553610` | `DrawSceneObjectModel` | Generic per-object model renderer (`glCallList` display list). **NOT water.** |
| `0x00811f68` | `GetWaterFieldHeightAtCell` | Water height at a topology cell (walks water-field list). Caller is `RayCastWater`. Query only, not rendering. |
| `0x004c06c0` | `EnsureTextureUploaded` | Lazy GL texture upload. **GL id is stored at `texObj+8`.** 38 callers. |
| `0x00603d30` | `WaterFieldAdd` | DWS native: add a water field to the list. See `decompiled/water.c`. |

The water-field list lives at `submanager+0x5c -> +0x24` (also `PTR_DAT_008fc414 + 0x5c -> +0x24`). Native data operations (`Add`/`Delete`/`SetCoord`/`GetOffsetY`/...) are in `decompiled/water.c`; rendering is separate (below).

## How the Engine Draws Water (Planar Reflection)

`RenderTerrainAndWaterPass` (`0x0081e438`), when reflection is enabled:

1. **`SetupWaterReflectionTexture`** (`0x0081c04c`) — creates/configures the reflection target texture at `renderMgr+0xa4` (second optional target at `+0xa8`): `EnsureTextureUploaded` -> `glTexImage2D` (empty buffer) -> wrap/filter -> `glTexGeni` (eye-linear texgen so the reflected scene projects onto the water plane). Gated by dirty flag `+0x18c`.
2. **`RenderTerrainMesh`** (`0x0081d88c`) — renders scene geometry (including into the mirrored projection).
3. **Copy frame into reflection:** `glBindTexture` + `glCopyTexSubImage2D` copy framebuffer contents into texture `+0xa4`.
4. **The water surface itself** is rendered through a deferred queue `FUN_0088f318(..., renderMgr+0xb0)` — `+0xb0` is the water surface mesh onto which the projected reflection is mapped (+ blending). There are no direct `glBegin`/`glVertex` calls on the main path — geometry goes through the deferred queue.

Result: the "water texture" in a frame is a **snapshot of the reflected scene**, projected onto the plane via `glTexGen` (eye-linear) rather than regular texcoords. It is not a tileable bitmap.

## Why This Breaks Naive "Texture Capture"

The `water_edge` plugin (`gl` mode) tried to capture the GL id of the water texture by hooking `glBindTexture` + an inline marker. It failed for two reasons:

1. **The marker was placed on `0x00553610`** — that is `DrawSceneObjectModel`, the generic renderer for any object, not water. The "drawing water" flag tripped on every object.
2. **Textures are baked into display lists** (`glCallList`). Binding (`glBindTexture`) happens at **list compilation time** (loading), not during rendering. A runtime `glBindTexture` hook during a match catches almost nothing -> `tex=0` in logs.

And even if the "water texture" were captured, it is a reflection render target projected via texgen onto the water plane; on an external quad with regular texcoords it would look wrong.

## Accessing a Texture's GL ID (If Needed)

The GL id of any engine texture is `*(int*)(texObj + 8)` (see `EnsureTextureUploaded`). The water reflection texture is `renderMgr+0xa4`, so `*(*(renderMgr+0xa4) + 8)`. However, that requires the `renderMgr` pointer (`param_1` of the renderer; not yet traced from a global), and as noted above it is a reflection target rather than diffuse water.

## Takeaways for the `water_edge` Plugin

"Stretching a static water texture onto a quad" is impossible — there is no reusable water texture, only a planar reflection tied to the water plane. The engine's reflection RT (`renderMgr+0xa4`, GL id at `+8`) can be reused (tested in prototype v3 `mode=ocean`), but projective reflection alignment is fragile.

**Current approach (v4, `native_mods/plugins/water_edge`): extend TERRAIN, not water.** Extending the map's terrain beyond the edge (grass->grass, water->water) is cleaner and far more robust (no reflections to break). Implementation:

- **Ground texture** is captured while drawing terrain: a wrapper hook on `RenderTerrainMesh` (`0x0081d88c`, 9-byte prologue — `add esp, -0x3BC`) sets a flag, and the first `glBindTexture` while set = ground texture. (Terrain is rendered procedurally, not via display list, so runtime `glBindTexture` fires unlike scene objects.)
- **Matrices** (proj + mv) are read with `glGetFloatv` immediately after terrain rendering (inside the same wrapper) -> reliable plane positioning.
- **Drawing** — wrapper hook on `RenderTerrainAndWaterPass` (`0x0081e438`, 6-byte prologue): EXACTLY once per frame, after terrain+water, draw a plane slightly below terrain level (`y_offset`). Existing terrain (already in the depth buffer) occludes it over the map via depth test, while it shows beyond the map edge. Texture tiles in world coordinates. No "first `glCallList`" hack — eliminates the missing bottom-right corner bug.

Both wrapper hooks are naked: they preserve `EAX`/`EDX` (Delphi register convention, neither has stack params -> `ret`), `call [trampoline]` runs the original completely, then returns to our code.

Open tuning items (for testing):
- `y_level`/`y_offset` — terrain height is proxied via `GetCurrentWaterOffset`; some maps may need an explicit `y_level`.
- `tile_world` — tile period tuned to match the map's ground texture scale.
- Is the first `glBindTexture` in `RenderTerrainMesh` always the base texture? If it grabs detail/blend instead, adjust the selection heuristic.

## Cross-References
- `decompiled/water.c` — DWS natives managing water fields.
- `decompiled/_anonymous/0081.c` — terrain/water rendering.
- `findings/meta/struct_layouts.md` — `texObj` layout (`+8` = GL id).
