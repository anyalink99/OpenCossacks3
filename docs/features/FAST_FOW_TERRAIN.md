# GPU Fog-of-War & Fast Terrain Chunk Cache (`XFastFowTerrain`)

**Module:** [`src/engine_ext/XFastFowTerrain.pas`](../../src/engine_ext/XFastFowTerrain.pas)  
**Target Toolchains:** Free Pascal 3.2.2 (`x86_64-win64`, `-Mdelphi`) **and** Delphi 7.1 (`DCC32.EXE`, Win32) — **0 errors, 0 warnings**  
**Runtime Dependencies:** Pure Pascal + `Windows`, `SysUtils`, `Math`; optional `opengl32.dll` entry points resolved dynamically via `GetModuleHandleA` / `LoadLibraryA` + `GetProcAddress` (zero hard GL unit dependencies).

---

## 1. Motivation & Legacy Bottlenecks Eliminated

This extension directly eliminates **Bottleneck #4** and **Bottleneck #5a** audited in [`docs/OPENGL_MODERNIZATION_PLAN.md`](../OPENGL_MODERNIZATION_PLAN.md):

| Legacy Bottleneck | Legacy Location | Legacy Cost | `XFastFowTerrain` Replacement |
|---|---|---|---|
| **Bottleneck #5a:** Per-frame CPU Fog-of-War mesh rebuild & heap object fragmentation | `src/game/XFOWRender.pas` (`TLOSInfo`, `TFOWLerpInfo`, `TOSWFOWRender.BuildMesh` / `BuildList`) | Allocates one Delphi `TObject` per grid cell; rebuilds up to **589,824 vertices & 1.57M indices** on CPU every frame on a 256×256 view; stalls with `glGetFloatv(GL_CURRENT_COLOR)`; uploads from client-side RAM every frame. | **`TFastFowGrid`**: 3 flat pre-allocated `Byte` arrays (64 KB each for 256×256), **zero per-frame heap allocations**, branchless SWAR vision clearing, precomputed circle-span stamping, smooth temporal fade, and tight `TDirtyRect` `glTexSubImage2D` (`GL_R8` / `GL_RED` or `GL_LUMINANCE8` / `GL_LUMINANCE`) upload for 1-draw-call GPU shader fog. |
| **Bottleneck #4:** Synchronous Terrain Display List compilation hitches & per-tile `glBegin` | `src/game/XHeightField.pas` (`TXHeightFieldSector.RebuildSector`, `BuildListMultTexture`) | Emits per-tile `glBegin(GL_TRIANGLE_STRIP)` inside legacy OpenGL Display Lists (`glNewList`/`glEndList`), causing `Sectors × Materials` (300–500+) draw calls and render-thread spikes whenever craters or buildings deform terrain. | **`TTerrainChunkCache`**: partitions maps up to **512×512 tiles** into **16×16 VBO-ready chunks** (`TTerrainVertex`, 48-byte stride + static 16-bit indices), border-halo-aware dirty propagation, frustum-cullable AABBs, and a **frame-budgeted priority rebuild queue** (`MaxChunksPerFrame` + optional ms cap) for zero-hitch deformation. |

---

## 2. Subsystem 1: `TFastFowGrid` (Flat `GL_R8` Visibility Texture + Dirty-Rect Tracker)

### 2.1 Memory Layout & Zero-Allocation Guarantee

All storage is allocated **once** inside `Create` / `Resize`:

- **`FTargetGrid: array of Byte`** (`W × H` bytes): exact logical gameplay visibility state:
  - `FOW_STATE_SHROUD = 0` (`$00`, unexplored black shroud)
  - `FOW_STATE_EXPLORED = 128` (`$80`, previously explored fog)
  - `FOW_STATE_VISIBLE = 255` (`$FF`, actively visible)
- **`FTextureData: array of Byte`** (`W × H` bytes): contiguous `GL_R8` texture buffer uploaded to the GPU.
- **`FFadeFrac: array of Byte`** (`W × H` bytes): 0.8 fixed-point sub-byte fractional accumulator so `StepSmoothFade(DeltaSec)` advances smoothly and deterministically even at 144–360+ FPS without stalling below 1 byte/frame.
- **`FUploadScratch: array of Byte`** (`W × H` bytes): pre-allocated staging buffer for contiguous sub-rect packing (`PackDirtySubRect`) when `GL_UNPACK_ROW_LENGTH` is not used.

For a `256×256` map, total RAM footprint is **256 KB** (64 KB × 4) — vs. multi-megabyte scattered `TLOSInfo` / `TFOWLerpInfo` object graphs and vertex buffers in `XFOWRender.pas`.

### 2.2 Hot-Path Optimizations

1. **Branchless SWAR `ClearActiveVisionToExplored`:**  
   Because the three canonical states satisfy `0 and $80 = 0`, `128 and $80 = 128`, and `255 and $80 = 128`, active vision demotion inside `FActiveVisionRect` executes **8 pixels per instruction** on Win64 (`Int64($8080808080808080)`) and **4 pixels per instruction** on Win32 (`Cardinal($80808080)`) with zero branches.
2. **Precomputed Circle-Span Scanline `RevealCircle`:**  
   Exact Euclidean half-widths (`dx² + dy² <= r²`) for radii `0..64` (`FOW_MAX_CACHED_RADIUS`) are precomputed once into a 2.1 KB static lookup table. Interior circles fill symmetric rows `(CenterY - dy)` and `(CenterY + dy)` using overlapping 64-bit/32-bit stores with zero `Sqrt`, zero per-row clamping, and zero RTL `FillChar` call overhead.
3. **SWAR Fast-Skip Temporal Smooth Fade (`StepSmoothFade`):**  
   Maintains a shrinking `FFadePendingRect` bounding only non-converged tiles. Inside the fade loop, 8-pixel (Win64) / 4-pixel (Win32) blocks where `Target == Display` and `FadeFrac == 0` are skipped in two integer comparisons. Once all tiles converge to `0`, `128`, or `255`, `HasPendingFade` clears to `False` and subsequent idle frames run in **O(1)**.
4. **Tight GPU Upload Dirty Rectangle (`TDirtyRect`):**  
   Only tiles whose `FTextureData` byte actually changed expand `FDirtyRect` (`MinX, MinY, MaxX, MaxY, Valid`). Stationary units re-stamped to `255` before `StepSmoothFade` never dirty the texture. `UploadDirtyToGLTexture` uploads only the dirty sub-rectangle via `glTexSubImage2D`:
   - `UseRowLength = True` (default): zero-copy upload using `glPixelStorei(GL_UNPACK_ROW_LENGTH, Width)`.
   - `UseRowLength = False`: packs into pre-allocated `FUploadScratch` via `PackDirtySubRect`.
   - `UseRedFormat = True` uses `GL_R8` / `GL_RED` (OpenGL 3.0+); `UseRedFormat = False` uses `GL_LUMINANCE8` / `GL_LUMINANCE` (OpenGL 2.1 compatibility).

### 2.3 Key API

```pascal
Fow := TFastFowGrid.Create(256, 256, True); // ASmoothFade = True
Fow.SetWorldBounds(-512.0, -512.0, 1024.0, 1024.0);
Fow.InitializeGLTexture(FowTexId, True);    // GL_R8 + GL_LINEAR + GL_CLAMP_TO_EDGE

// Per frame (zero heap allocations):
Fow.ClearActiveVisionToExplored;
Fow.RevealUnitsBatch(VisibleUnits, UnitCount); // or RevealCircle / RevealCircleWorld
Fow.StepSmoothFade(DeltaSec);
Fow.UploadDirtyToGLTexture(FowTexId, True, True);
```

### 2.4 Minimal GLSL Fragment Sampling Pattern

```glsl
uniform sampler2D uFowTex;      // GL_R8 (or GL_LUMINANCE8), GL_LINEAR
uniform vec3      uShroudColor; // e.g. vec3(0.02, 0.02, 0.03)
uniform float     uFogDim;      // e.g. 0.42 brightness in explored fog

float vis = texture2D(uFowTex, vMapUV).r; // 0.0=shroud, ~0.5=explored, 1.0=visible
float shroudMask = smoothstep(0.05, 0.45, vis);
float fogFactor  = mix(uFogDim, 1.0, smoothstep(0.50, 0.98, vis));
vec3  finalColor = mix(uShroudColor, litColor * fogFactor, shroudMask);
```

---

## 3. Subsystem 2: `TTerrainChunkCache` (16×16 VBO Chunks & Frame-Budgeted Queue)

### 3.1 Partitioning & VBO Vertex Format

`TTerrainChunkCache` partitions maps up to **`512×512` tiles** (including non-multiples of 16) into **`16×16` tile chunks** (`32×32 = 1,024` chunks at 512×512). Every chunk's `Vertices` (`17×17 = 289`) and `Indices` (`16×16×6 = 1,536` 16-bit `Word` indices, `512` triangles) are pre-allocated once at map load (`~17.4 MB` total for a full 512×512 map), with index topology precomputed once so rebuilds touch only vertex data and AABBs.

`TTerrainVertex` is a **48-byte**, 16-byte-aligned interleaved VBO record:

| Offset | Field | Type | Size | Description |
|---:|---|---|---:|---|
| 0 | `PosX, PosY, PosZ` | `3 × Single` | 12 B | World position (`PosY` = elevation) |
| 12 | `NormX, NormY, NormZ` | `3 × Single` | 12 B | Unit surface normal (central finite difference across neighbors) |
| 24 | `U, V` | `2 × Single` | 8 B | Normalized `[0..1]` global map UV (directly samples `TFastFowGrid`!) |
| 32 | `TileU, TileV` | `2 × Single` | 8 B | Tiled terrain detail UV |
| 40 | `MaterialSplat` | `Cardinal` | 4 B | Packed primary material, secondary material, and blend factor |
| 44 | `ColorRGBA` | `Cardinal` | 4 B | Packed slope-AO / vertex tint (`RGBA8`) |

### 3.2 Border-Halo Dirty Propagation

When a vertex height at `(VX, VZ)` changes (via `SetVertexHeight`, `ApplyCraterDeformation`, or `ApplyFlattenRect`), both the shared edge vertex and its ±1 finite-difference normal neighbors are expanded before resolving owning chunks:

- Modifying a single corner vertex at `(16, 16)` on a 16×16 grid automatically dirties all **4** adjacent chunks `(0,0)`, `(1,0)`, `(0,1)`, `(1,1)` — preventing height cracks or normal lighting seams across chunk boundaries.
- Distant unaffected chunks remain clean (`Dirty = False`).

### 3.3 Frame-Budgeted Priority Rebuild Queue & Frustum Culling

- **`ProcessRebuildQueue(MaxChunksPerFrame, MaxBudgetMs)`**:
  - Rebuilds at most `MaxChunksPerFrame` dirty chunks per frame (default `4`), and optionally stops early once `MaxBudgetMs > 0` is reached (always guaranteeing at least 1 chunk of forward progress).
  - Schedules strictly by `TTerrainDirtyPriority` (`tdpImmediate` > `tdpHigh` > `tdpNormal` > `tdpLow`), optionally breaking equal-priority ties by proximity to `SetCameraFocus(WorldX, WorldZ)` so player-visible craters rebuild first, with deterministic FIFO ordering otherwise.
- **`FlushGpuUploads(MaxUploadsPerFrame, Callback, UserData)`**:
  - Dispatches dirty rebuilt chunks (`GpuNeedsUpload = True`) to the caller's OpenGL `glBufferSubData` uploader under a matching per-frame upload budget.
- **Frustum Culling (`ExtractFrustumFromViewProj`, `MakeOrthoBoxFrustum`, `AABBIntersectsFrustum`, `CullVisibleChunks`)**:
  - Extracts 6 normalized planes from any column-major OpenGL ViewProj matrix (Gribb-Hartmann method) and performs fast positive-vertex (p-vertex) AABB rejection (up to 6 dot products, early exit on first outside plane).
  - Includes a zero-allocation `CullVisibleChunks(Frustum, OutBuffer: PInteger, MaxOut)` overload for hot render loops.

### 3.4 Key API

```pascal
Terrain := TTerrainChunkCache.Create(512, 512, 16, 1.0, 1.0);
Terrain.FillHeightsFromFunc(@MyHeightCallback, MapPtr);
Terrain.FlushAllDirtyChunks; // Map load screen

// During gameplay (artillery shell impact or building placement):
Terrain.ApplyCraterDeformation(HitTileX, HitTileZ, 8.0, 4.5, tdpHigh);
Terrain.ApplyFlattenRect(BuildX, BuildZ, BuildX + 5, BuildZ + 5, FoundationH, tdpHigh);

// Per frame (zero frame hitches):
Terrain.SetCameraFocus(CamTargetX, CamTargetZ);
Terrain.ProcessRebuildQueue(4, 1.0); // At most 4 chunks or 1.0 ms/frame
Terrain.FlushGpuUploads(4, @UploadChunkVBO, nil);
VisibleCount := Terrain.CullVisibleChunks(CamFrustum, @VisibleChunkIds[0], Length(VisibleChunkIds));
```

---

## 4. Integration Guide (`XFOWRender.pas` & `XHeightField.pas`)

1. **`src/game/XFOWRender.pas` (`TOSWFOWRender`)**:
   - Guard behind a runtime CVar (e.g. `r_modernFow = 1`).
   - Instantiate `FFastFow: TFastFowGrid` in `TOSWFOWRender.Size(Width, Height)` instead of allocating `TLOSInfo` / `TFOWLerpInfo` objects per cell.
   - In `TOSWFOWRender.DoProgress`, stamp each allied unit's `(X, Y, DOV)` via `RevealCircle` and call `StepSmoothFade(Times.DeltaTime)`.
   - In `TOSWFOWRender.BuildList`, replace `BuildMesh` + client-side `glDrawElements` with `FFastFow.UploadDirtyToGLTexture(FFowTexId)` and bind `FFowTexId` for the terrain/overlay shader pass.
2. **`src/game/XHeightField.pas` (`TXHeightField` / `TXHeightFieldSector`)**:
   - Mirror height/crater edits (`SetHeight`, cliff/building deformations) into `TTerrainChunkCache`.
   - Replace synchronous `TXHeightFieldSector.RebuildSector` (`glNewList`/`glEndList`) with `ProcessRebuildQueue(4, 1.0)` + `FlushGpuUploads(4, @UpdateChunkVBO)` and draw `CullVisibleChunks` via static VBO/IBO (`glDrawElements(GL_TRIANGLES, Chunk^.IndexCount, GL_UNSIGNED_SHORT, nil)`).

---

## 5. Verification & Live Benchmarks (`RunFastFowTerrainSelfTest`)

`RunFastFowTerrainSelfTest` executes **10 automated verification & live benchmark checks**:

1. FoW initialization to shroud (`0`) and clean dirty-rect state.
2. Exact Euclidean circle stamping & tight `TDirtyRect` verification (`[92..108, 112..128]` = 289 tiles).
3. Map-edge clamping and `ClearActiveVisionToExplored` (`255 → 128`, `0 → 0`).
4. Smooth temporal fade convergence (`0 → mid → 255 → mid → 128`) and `O(1)` idle early-out.
5. Sub-rect staging buffer byte-exact verification & `glTexSubImage2D` upload callback (`81 B` vs `65,536 B`).
6. **Live 256×256 FoW Benchmark with 500 moving units** (10 warm-up + 120 timed QPC frames: clear + 500 circles + smooth fade + sub-rect pack; asserts `< 0.500 ms/frame`).
7. 512×512 terrain partitioning (`32×32 = 1,024` chunks) & 4-chunk corner-border normal halo dirtying.
8. Strict frame-budgeted rebuild (`MaxChunksPerFrame = 4` draining 40 dirty chunks across 10 frames) + crater AABB & unit-length normal validation.
9. Priority scheduling (`tdpHigh` preempting `tdpLow`) + OrthoBox & Gribb-Hartmann ViewProj frustum culling (`16 / 1,024` visible = `98.4%` culled).
10. Non-multiple-of-16 map edge chunk handling (`50×35` → `4×3` chunks, corner chunk `2×3` tiles).

### Measured Live Results

| Target Toolchain | Compiler Diagnostics | Self-Test Result | 256×256 FoW / 500 Moving Units (avg / min) | 512×512 Terrain Chunk Rebuild (per chunk / 4-chunk frame) |
|---|---|---|---:|---:|
| **FPC 3.2.2 (`x86_64-win64`, `-O2`)** | **0 errors, 0 warnings, 0 notes** | **10 / 10 PASS** | **0.260 ms/frame** (min 0.229 ms) | **0.0053 ms/chunk** (0.0256 ms/frame) |
| **Delphi 7.1 (`DCC32.EXE`, Win32, `-$O+`)** | **0 errors, 0 warnings, 0 hints** | **10 / 10 PASS** | **0.308 ms/frame** (min 0.264 ms) | **0.0151 ms/chunk** (0.0641 ms/frame) |

Both targets beat the `< 0.500 ms/frame` FoW budget with substantial headroom while executing **4 terrain chunk rebuilds in < 0.07 ms/frame** with zero heap allocations.
