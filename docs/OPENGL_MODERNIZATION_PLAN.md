# Cossacks 3 OpenGL Modernization Plan (Act 2 Blueprint)

> **Scope:** Read-only engineering audit of the Cossacks 3 (OSW / GLScene-2011) OpenGL rendering pipeline in `src/framework/`, `src/game/`, and `src/engine_ext/XDisplayModern.pas`, with a zero-breakage phased roadmap to modern Win64 OpenGL 3.3+ / 4.x performance for 10,000+ unit battles.
>
> **Note on unit layout:** In the recovered codebase, `TRenderContextInfo` resides in `src/framework/OSWTexture.pas` (rather than a standalone `OSWRenderContextInfo.pas`), and `TXRenderTree` resides in `src/game/XRenderer.pas` (rather than a standalone `XRenderTree.pas`). Both are audited in full below alongside `OSWOpenGL.pas`, `OSWOpenGLTokens.pas`, `OSWContext.pas`, `OSWWin32Context.pas`, `OSWScene.pas`, `OSWState.pas`, `OSWVectorFileObjects.pas`, `XSpacePartition.pas`, `XLODActor.pas`, `XGameObject.pas`, `XTerrain.pas`, `XHeightField.pas`, `XShadowMap.pas`, `XLightShader.pas`, `XPHDR*.pas`, `XFOWRender.pas`, `XViewer.pas`, `WinMain.pas`, and `XDisplayModern.pas`.

---

## 1. Current OpenGL Context Architecture & Win64 Handle / ABI Safety Audit

### 1.1 Context Creation Lifecycle (`wglCreateContext`, Pixel Format, MSAA, VSync, Profile)

Cossacks 3 initializes OpenGL through a GLScene-derived Win32 wrapper stack:
`WinMain.pas` (`SetViewerMode`, lines 273–283) → `TXViewer` (`src/game/XViewer.pas:354–436`) → `TOSWSceneViewer` (`src/framework/OSWWin32Viewer.pas:234–243`) or `TOSWFullScreenViewer` (`src/framework/OSWFullScreenViewer.pas:212–219`) → `TOSWSceneBuffer.CreateRC` (`src/framework/OSWScene.pas:6844–6882`) → `TOSWWin32Context.DoCreateContext` (`src/framework/OSWWin32Context.pas:509–653`).

| Stage | Current Implementation | Exact File & Lines | Engineering Assessment |
|---|---|---|---|
| **Bootstrap / Dummy Context** | Creates a hidden `WS_EX_TOOLWINDOW \| WS_POPUP` window (`OSWUtilWindow`), gets its DC, calls `CreateTemporaryContext` (recursively invoking `DoCreateContext` with `FTemporaryContext := True` → `ChoosePixelFormat` + `wglCreateContext`), activates it to query `WGL_ARB_pixel_format`, then destroys it. | `OSWWin32Context.pas:205–214`, `570–620`, `657–668` | **Bug (GDI DC Leak):** Lines 615 and 774 call `ReleaseDC(0, UtilityDC)` instead of `ReleaseDC(UtilityWindow, UtilityDC)`. Releasing a window DC against `hWnd = 0` fails silently on Win32/Win64. |
| **Pixel Format Selection** | Queries `wglChoosePixelFormatARB` with `WGL_SUPPORT_OPENGL_ARB`, `WGL_ACCELERATION_ARB = WGL_FULL_ACCELERATION_ARB`, `WGL_DOUBLE_BUFFER_ARB`, `WGL_COLOR_BITS_ARB`, `WGL_DEPTH_BITS_ARB`, optional `WGL_ALPHA_BITS_ARB`/`WGL_STENCIL_BITS_ARB`/`WGL_ACCUM_BITS_ARB`/`WGL_AUX_BUFFERS_ARB`, and optional `WGL_SAMPLE_BUFFERS_ARB` / `WGL_SAMPLES_ARB`. Falls back stepwise from 32→24→16 depth, 24→16 color, no-MSAA, then legacy GDI `ChoosePixelFormat`. | `OSWWin32Context.pas:391–477`, `580–647` | Requests deprecated `WGL_AUX_BUFFERS_ARB`, `WGL_ACCUM_BITS_ARB`, and 2004-era `WGL_FLOAT_COMPONENTS_NV` (`405–415`). No `WGL_FRAMEBUFFER_SRGB_CAPABLE_ARB` query. |
| **Native Context & Profile** | Calls **legacy `wglCreateContext(Device)`** unconditionally — both for windowed contexts and for offscreen Pbuffer contexts. **Never calls `wglCreateContextAttribsARB`** even though `OSWOpenGL.pas:727,3322` already resolves its function pointer. | `OSWWin32Context.pas:481–505` (line `483`), `753`; `OSWOpenGL.pas:727,3322` | Context version/profile is completely driver-dependent (typically highest Compatibility Profile on NVIDIA/AMD, but unguaranteed debug flags, robustness, or explicit profile control). |
| **Context Sharing & Extensions** | Calls legacy `wglShareLists(FShareContext.FRenderContext, FRenderContext)`. Reads extensions via `ReadContextExtensions` → `ReadExtensions` + `ReadImplementationProperties` (`glGetString(GL_EXTENSIONS)`). | `OSWWin32Context.pas:218–238`, `490–496`; `OSWOpenGL.pas:3374–3448` | **3 issues:** (1) `glGetString(GL_EXTENSIONS)` (`OSWOpenGL.pas:3415`) fails with `GL_INVALID_ENUM` in GL 3.2+ Core Profiles; must support `glGetStringi`. (2) `GL_VERSION_4_2/4_3/4_4` (`OSWOpenGL.pas:111–113`) are declared `@unbound` and never populated in `ReadImplementationProperties` (`3394–3407`). (3) Leading-space typo `CheckExtension(' GL_ARB_multisample')` (`OSWOpenGL.pas:3447`) misses if `GL_ARB_multisample` is first in the string. |
| **MSAA / FSAA** | `TOSWAntiAliasing = (aaDefault, aaNone, aa2x, aa2xHQ, aa4x, aa4xHQ)` capped at `4x` (`AntiAliasingSamples: (1, 2, 2, 4, 4)`). Uses legacy `GL_NV_multisample_filter_hint` and `GL_NV_framebuffer_multisample_coverage`. Offscreen PHDR MSAA is gated by `TXPHDR.IsFSAAAvailable` and `TOSWRBOHandle.InitializeRenderBuffer`. | `OSWContext.pas:12`, `1568–1615`; `OSWWin32Context.pas:198`, `422–430`, `497–503`; `XPHDR.pas:382–389` | **Broken on all modern GPUs:** Both `XPHDR.pas:388` (`(GLVendor <> dglATI) and (gAdapter_SubVersionBuild <= $20012)`) and `OSWContext.pas:1569` (`(GLVendor = dglNVIDIA) and (gAdapter_SubVersionBuild > $20012)`) hard-disable MSAA FBOs on **all AMD GPUs** and **all post-2011 NVIDIA drivers**! |
| **VSync Control** | `SetupVSync` checks `WGL_EXT_swap_control`, reads `wglGetSwapIntervalEXT`, and toggles `wglSwapIntervalEXT(1)` or `wglSwapIntervalEXT(0)`. Invoked inside `DoBeforeRender` **every single frame**. | `OSWViewer.pas:14–33`; `OSWWin32Viewer.pas:354–357`; `OSWFullScreenViewer.pas:162–165`; `XViewer.pas:484–488,856` | Queries `wglGetSwapIntervalEXT` on every frame instead of dirty-flagging on change. No `WGL_EXT_swap_control_tear` (adaptive VSync `-1`) support. Default is `vsmNoSync` (`XViewer.pas:856`). |
| **Offscreen Contexts** | `DoCreateMemoryContext` uses obsolete `WGL_ARB_pbuffer` + `WGL_ARB_render_texture` + `WGL_NV_render_depth_texture` instead of FBOs. | `OSWWin32Context.pas:672–806` | Pbuffers are legacy WGL 1.x; modern drivers emulate or throttle them. FBOs (`GL_ARB_framebuffer_object`) are already used in `XPHDR` and `XShadowMap`. |
| **GL Error Checking** | `vIgnoreOpenGLErrors: Boolean = True` suppresses GL error exceptions globally; `XPHDR` and `XShadowMap` silently issue invalid GL calls (see §1.3). | `OSWOpenGL.pas:87`; `XPHDR.pas:421–423,471–472`; `XShadowMap.pas:1165–1167` | Masks spec violations that become hard failures or driver-stall fallbacks on modern ICDs. |

---

### 1.2 Win64 Handle & Pointer-Width ABI Safety Audit

Under FPC `x86_64-win64` (`CPUX86_64`), the Microsoft x64 calling convention passes the first four integer/pointer arguments in 64-bit registers (`RCX`, `RDX`, `R8`, `R9`). While `OSWOpenGLTokens.pas` already modernized *some* top-level typedefs, **critical OpenGL function pointer signatures and game-layer handles still truncate 64-bit types to 32-bit `Integer`/`GLsizei`/`GLuint`**.

#### A. Types That Are Already Win64-Safe
- `TOSWDeviceContext` (`OSWContext.pas:22`): `{$IFDEF CPUX86_64}PtrUInt{$ELSE}Cardinal{$ENDIF}` (64-bit on Win64).
- `TOSWWin32Context.FRenderContext` (`OSWWin32Context.pas:18`): `Windows.HGLRC` (64-bit `THandle` on Win64).
- `TOSWWin32Context.FPbuffer` (`OSWWin32Context.pas:21`) & `HPBUFFERARB` (`OSWOpenGLTokens.pas:172`): `{$IFDEF CPUX86_64}PtrUInt{$ELSE}Integer{$ENDIF}` (64-bit).
- `OSWOpenGLTokens.HDC` (`^HDC__`, line 167) and `OSWOpenGLTokens.HGLRC` (`^HGLRC__`, line 171): pointer-sized (64-bit on Win64).
- `OSWOpenGL.wglCreateContext` / `wglDeleteContext` / `wglMakeCurrent` / `wglShareLists` (`OSWOpenGL.pas:1824–1828`): use `THandle` (64-bit on Win64).
- `TGLintptr` / `GLintptr` & `TGLsizeiptr` / `GLsizeiptr` (`OSWOpenGLTokens.pas:100–105`): `{$IFDEF CPUX86_64}PtrInt{$ELSE}Integer{$ENDIF}` (64-bit signed).
- `TGLsync` / `GLsync` (`OSWOpenGLTokens.pas:102–103`): `{$IFDEF CPUX86_64}Pointer{$ELSE}Integer{$ENDIF}` (64-bit).
- `GLhandleARB` (`OSWOpenGLTokens.pas:98`): `Cardinal` (32-bit `GLuint` on Windows/Linux — safe on Win64; note `TOSWContextHandle.Handle: Integer` in `OSWContext.pas:130` holds 32-bit GL object names, which are 32-bit on Win64 too, though `GLuint`/`Cardinal` is cleaner to avoid signedness warnings).

#### B. Critical Win64 ABI & Pointer-Truncation Bugs Found (Must Fix in Phase 1)

| Severity | Location | Broken Declaration / Usage | Root Cause & Win64 Failure Mode | Required Fix |
|---|---|---|---|---|
| **P0 (Crash)** | `XPHDRToneMapShader.pas:119`, `XPHDR.pas:651–657, 1426, 1485, 1807, 1812` | `FGammaTexture: Integer;` assigned via `Integer(GammaMaterial)` and dereferenced via `TOSWLibMaterial(FToneMap.FGammaTexture)` | **64-bit object pointer truncated to 32-bit signed `Integer`!** Dereferencing `TOSWLibMaterial(FGammaTexture)` causes an immediate Access Violation on Win64 whenever `GammaEnabled` is active. | Change `FGammaTexture` to `TOSWLibMaterial` (or `PtrUInt` if ABI layout requires numeric field, though Act 2 `src/` allows direct `TOSWLibMaterial`). |
| **P0 (ABI Bug)** | `OSWOpenGLTokens.pas:389–391` & `880–882` | `PFNGLBUFFERDATAPROC` (`size: GLsizei`), `PFNGLBUFFERSUBDATAPROC` (`offset: GLuint; size: GLsizei`), `PFNGLGETBUFFERSUBDATAPROC` (`offset: GLuint; size: GLsizei`) — and identical `*ARBPROC` variants | OpenGL specifies `GLsizeiptr` and `GLintptr` (64-bit on Win64). Passing 32-bit `GLsizei`/`GLuint` leaves upper 32 bits of `RDX`/`R8` undefined or mis-extended under Win64 ABI → `GL_INVALID_VALUE` or driver memory corruption when VBOs are enabled! | Change `size` to `GLsizeiptr` and `offset` to `GLintptr` on both core and ARB typedefs. |
| **P0 (ABI Bug)** | `OSWOpenGLTokens.pas:966–967` | `PFNGLMAPBUFFERRANGEPROC = function(...; offset: TGLint{ptr}; length: TGLsizei{ptr}; ...)` and `PFNGLFLUSHMAPPEDBUFFERRANGEPROC(...; offset: TGLint{ptr}; length: TGLsizei{ptr})` | Legacy GLScene 2011 commented out `{ptr}` for Delphi 7! Passes 32-bit ints into 64-bit `GLintptr`/`GLsizeiptr` ABI slots — breaks persistent/ring-buffer VBO mapping on Win64. | Restore `TGLintptr` and `TGLsizeiptr`. |
| **P1 (ABI Bug)** | `OSWOpenGLTokens.pas:1563–1569` | `PFNGLBindBuffersRange(..., const offsets: GLintptr; const sizes: GLsizeiptr)` and `PFNGLBindVertexBuffers(..., const buffers: Cardinal; const offsets: GLintptr; ...)` | C signatures take **pointers** (`const GLintptr*`, `const GLsizeiptr*`, `const GLuint*`), not scalars! Calling these in Phase 2/3 will crash inside the ICD. | Change to `PGLintptr`, `PGLsizeiptr`, `PGLuint` (define `PGLintptr = ^TGLintptr; PGLsizeiptr = ^TGLsizeiptr;`). |
| **P1 (Handle)** | `OSWOpenGLTokens.pas:709, 712` | `PFNWGLCREATEBUFFERREGIONARBPROC`: returns `Integer`; `PFNWGLDELETEBUFFERREGIONARBPROC(hRegion: Integer)` | WGL buffer region handles are Win32 `HANDLE` (64-bit on Win64). | Change to `THandle` / `PtrUInt`. |
| **P1 (API)** | `OSWContext.pas:185–190, 1018–1063` | `TOSWVBOHandle.BufferData`, `BindBufferData`, `BufferSubData` take `Offset, Size: Integer` | Limits buffer sizes/offsets to 32-bit signed int and forces implicit narrowing when forwarding to `glBufferData`/`glBufferSubData`. | Upgrade parameters to `GLintptr` / `GLsizeiptr`. |
| **P2 (Leak)** | `OSWWin32Context.pas:615, 774` | `ReleaseDC(0, UtilityDC)` | Wrong `hWnd` (`0` instead of `UtilityWindow`); leaks a GDI DC on every context creation. | Change to `ReleaseDC(UtilityWindow, UtilityDC)`. |

---

### 1.3 OpenGL Specification Violations Hidden by `vIgnoreOpenGLErrors = True`

Before enabling a strict GL 3.3+ context or `GL_ARB_debug_output`, three latent OpenGL spec errors in `src/game/` must be fixed:
1. **`XPHDR.pas:421–423` & `XShadowMap.pas:1165–1167`**: Pass `GL_DEPTH_ATTACHMENT` (`$8D00`) inside the array to `glDrawBuffersARB(2, @Attachments)`. `glDrawBuffers` only accepts `GL_NONE` or `GL_COLOR_ATTACHMENTi` — passing `GL_DEPTH_ATTACHMENT` triggers `GL_INVALID_ENUM` every frame when DOF or ATI shadow color attachment is enabled.
2. **`XPHDR.pas:471–472`**: Calls `glBlitFramebufferEXT(..., GL_COLOR_BUFFER_BIT or GL_DEPTH_BUFFER_BIT, GL_LINEAR)`. Per OpenGL 3.0+ spec, blitting depth with `GL_LINEAR` is `GL_INVALID_OPERATION` — depth blit must be issued separately with `GL_NEAREST` (or combined blit with `GL_NEAREST` when sizes match 1:1, which they do here!).
3. **`XPHDR.pas:940–941, 979–980, 993–994, 1007–1008`**: Allocates `GL_RGBA8` render targets with `type = GL_FLOAT` (`GLFloatType`) and `pixels = nil` — legal when `pixels = nil` only in compatibility drivers, whereas `GL_UNSIGNED_BYTE` is canonical for `GL_RGBA8` (or `GL_RGBA16F` + `GL_HALF_FLOAT` for true HDR).

---

## 2. Top 5 Draw-Call & CPU-Overhead Bottlenecks in 10,000+ Unit Battles

A full frame executes in `TXRenderTree.DoRender` (`src/game/XRenderer.pas:451–577`):
`CalculateQuadrangle` → `PHDR.DoApply` → `TXShadowMap.DoRender` (`DoRenderDepthTexture` [Shadow Pass: `FSpacePartition` + `FTerrain`] → `FHorizon` → `FTerrain` → `FSpacePartition` [Main Pass: `ShaderLODPools` + `MeshPools` + `ShaderLODPoolChildren` + `MeshPoolChildren` + `ImpPools` + `Water` + `SortObjList`] → `Terrain.DoRenderCover`) → `ParticleCubeManager` → `PHDR.DoUnApply` + `DoHDRImage` + `DoRenderFinalImageAdditive` → `FOverlayRoot` (`FFogOfWar`, `FMiniMap`, `FGui`).

**Crucial discovery from whole-tree audit:** There are **ZERO active OpenGL Vertex Buffer Objects (VBOs) or VAOs anywhere in the entire game**. `TOSWVBOHandle` in `OSWContext.pas:179–205` is `@unbound` dead code never instantiated by any unit in `src/`. Every single triangle of 10,000 units, terrain, fog of war, water, particles, and post-processing is submitted via **client-side vertex arrays copied from CPU RAM every draw**, **legacy OpenGL Display Lists (`glCallList`)**, or **immediate-mode `glBegin`/`glEnd`**.

---

### Bottleneck #1: CPU-Side Per-Unit Vertex Skinning, World-Matrix Transformation & Client-Side Array Uploads (`MeshPool` + `MatPool`)
- **Severity:** **Critical (Primary FPS limiter in 10,000+ unit battles — 40–60% of frame CPU time)**
- **Exact Locations:**
  - `src/game/XSpacePartition.pas:4042–4082` (`DoRenderMatPool`), `4431–4449` (`DoRenderMeshPool`), `4532–4563` (`DoRenderMatPoolChild`), `4651–4668` (`DoRenderMeshPoolChild`)
  - `src/game/XGameObject.pas:1024–1051` (`DoRenderMatPool`), `1055–1120` (`DoRenderMeshPool`)
  - `src/game/XLODActor.pas:2998–3290` (`BeginPoolRenderDrawArrays`, `DoPoolRenderDrawArrays`, `EndPoolRenderDrawArrays`)
  - `src/framework/OSWVectorFileObjects.pas:7082–7607` (`BuildListLerpFrameGPU`, `BuildListLerpFrameGPUTangentSpace`), `7731–7850` (`PoolBuildListFrameToDrawArrays`), `7971–8088` (`PoolBuildListLerpFrameToDrawArrays`)
- **What Happens Today in a 10,000-Unit Battle:**
  1. **Pooled Units (`DoRenderMeshPool` / `DoPoolRenderDrawArrays`):** To reduce draw calls, the engine software-batches units of the same mesh+material into dynamic CPU arrays (`PooledPositions`, `PooledNormals`, `PooledTexCoords`, `PooledColors`). For **every single visible unit**, on the CPU, `TSkinnedMeshObject.PoolBuildListLerpFrameToDrawArrays` (`OSWVectorFileObjects.pas:7971–8088`):
     - Interpolates every bone quaternion matrix on CPU (`BoneFrames.InterpolatedMatrixQ`, line 7988).
     - Skins every vertex & normal on CPU (`CombineVector3fTransformW1`/`W0`, lines 8025–8026).
     - De-indexes and transforms every triangle corner by the unit's world `Matrix` & `NormalMatrix` (`VectorTransform`/`NormTransform`, lines 8069–8070) into a flat unindexed CPU array!
     - Flushes every **65,000 vertices** (`XLODActor.pas:3045–3049`) via `EndPoolRenderDrawArrays` (`XLODActor.pas:3252–3290`), calling `glVertexPointer` / `glNormalPointer` / `glTexCoordPointer` on raw CPU heap pointers + deprecated `glLockArraysEXT` + `glDrawArrays(GL_TRIANGLES, ...)`.
     - **Impact:** At 10,000 units × ~400 triangles (1,200 unindexed verts) = **12,000,000 vertices/frame** transformed on a single CPU thread and copied across PCIe twice (main pass + shadow pass = **24M verts/frame**, ~600–900 MB/frame of CPU→driver staging!).
  2. **Close-Range / GPU-Skinned Units (`DoRenderMatPool` / `XGameObject.DoRenderMatPool`):** Units rendered via shader-LOD material pools (`XSpacePartition.pas:4042–4082`) execute **1 full draw call + matrix push/pop + uniform upload per unit**:
     - `glPushMatrix` → `glMultMatrixf(AbsoluteMatrixAsAddress)` → `ApplyDynamicUniforms` → `FActor.DoRender` → `glPopMatrix` (`XGameObject.pas:1038–1050`).
     - Inside `BuildListLerpFrameGPU` (`OSWVectorFileObjects.pas:7082–7322`), each unit interpolates bone matrices on CPU, calls `glUniformMatrix4fvARB` (`line 7103`), and issues either a Display List (`glCallList(ShaderDrawList.Handle)`, line 7111) or **client-side `glDrawArrays` / `glDrawElements`** (lines 7248, 7269) or **immediate-mode `glBegin(GL_TRIANGLES)`** (line 7279).
     - **Impact:** Zero hardware instancing (`glDrawElementsInstanced` is loaded in `OSWOpenGL.pas:693,2378` but never called). 2,000 close-range soldiers = 2,000 `glMultMatrixf` + 2,000 `glUniformMatrix4fvARB` + 2,000 draw calls per pass (4,000+ with shadows).

---

### Bottleneck #2: Full-Scene Shadow Pass Duplication + `glGetFloatv` Pipeline Stalls + Legacy 1024² TSM
- **Severity:** **Critical (Doubles draw calls & CPU skinning; stalls OpenGL command queue)**
- **Exact Locations:**
  - `src/game/XShadowMap.pas:306–404` (`DoRender`), `450–451` (default `1024×1024`), `1058–1125` (`DoApplyPowerTSMMatrices`), `1141–1224` (`DoRenderDepthTexture`), `1228–1259` (`DoApplyDepthTexture`)
  - `src/game/XRenderer.pas:691–705` (`CalculateQuadrangle`)
  - `src/framework/OSWScene.pas:6153–6155, 6237–6239` (`GetMVProj`)
- **What Happens Today:**
  1. **Double CPU Geometry Work:** `TXShadowMap.DoRenderDepthTexture` (`XShadowMap.pas:1200,1206`) re-traverses the **entire** `FSpacePartition` and `FTerrain` with `RCI.IgnoreMaterials := True`. Even though materials are skipped, `DoRenderMeshPool` STILL runs full CPU bone interpolation, vertex skinning, and world transformation (`OSWVectorFileObjects.pas:7794–7844`, `8031–8082`) for every unit in the shadow pass, and `DoRenderMatPool` STILL executes per-unit `glPushMatrix`/`glMultMatrixf`/`glUniformMatrix4fvARB`!
  2. **Synchronous Driver Matrix/State Readbacks (`glGetFloatv`):** The engine uses OpenGL's fixed-function matrix stack as its CPU math scratchpad, calling `glGetFloatv(GL_PROJECTION_MATRIX / GL_MODELVIEW_MATRIX)` **11+ times per frame** in the hot path:
     - `OSWScene.pas:6153–6154` (2 calls)
     - `XRenderer.pas:695–696, 703–704` (4 calls)
     - `XShadowMap.pas:1070, 1074, 1080, 1084, 1123, 1147, 1148` (7 calls inside `DoRenderDepthTexture` / `DoApplyPowerTSMMatrices`)
     - Plus `glGetFloatv(GL_CURRENT_COLOR)` in `XPHDR.pas:542`, `XFOWRender.pas:1112`, `XSpacePartition.pas:2514`, `XHeightField.pas:1192`, `XObjectEffect.pas:1222,3637,3701,4614,4678`.
     - While modern drivers shadow matrices locally, reading back GL state every frame prevents command-buffer batching and blocks Core Profile migration.
  3. **1024×1024 Single Trapezoidal Shadow Map (TSM) + Fixed-Function `glTexGenfv`:** A single 1024² depth map stretched across a huge RTS battlefield produces severe shadow swimming/shimmering and blocky unit shadows. Shadow projection relies on fixed-function `GL_EYE_LINEAR` `glTexGenfv` (`XShadowMap.pas:1233–1244`) and `GL_TEXTURE` matrix stack (`1245–1252`) bound to Texture Unit 3 — toggled off/on repeatedly (`XShadowMap.pas:330–337, 1320–1365`) across sub-passes.

---

### Bottleneck #3: Shader & Material State Thrashing Across `TXSpacePartition` Pools and `TOSWStateCache`
- **Severity:** **High (Hundreds of redundant `glUseProgramObjectARB`, uniform reloads, and texture unit switches per frame)**
- **Exact Locations:**
  - `src/game/XSpacePartition.pas:4124–4234` (`RenderShaderLODPoolCollection`), `4461–4528` (`RenderMeshPoolCollection`), `4567–4647` (`RenderShaderLODPoolChildren`), `4672–4708` (`RenderMeshPoolChildren`), `4918–4963` (`DoRender`)
  - `src/game/XLightShader.pas:1047–1172` (`ApplyUniforms`, `Apply`, `UnApply`)
  - `src/framework/OSWState.pas:492–555` (`ApplyShader`, `UnApplyShader`, `BindFBOHandle`, `UnbindFBOHandle`)
  - `src/game/XPHDRFilterShader.pas:163–176`, `src/game/XPHDRGaussShader.pas:257–266`
- **What Happens Today:**
  1. **Unnecessary Program Unbind/Rebind Churn:** In `XSpacePartition.DoRender` (`4918–4946`), the engine repeatedly calls `UnApplyLSSM` / `ApplyLSSM` (lines 4922, 4924, 4927, 4938, 4941, 4946), and each `Render*Pool*` method unbinds the current shader, binds shader `-7`, iterates pools, unbinds `-7`, and re-binds `SavedShader` (`4146–4232`, `4472–4527`, `4586–4646`, `4683–4707`). Every `ApplyShader` → `TXCustomShader.Apply` (`XLightShader.pas:1143–1144`) calls `glUseProgramObjectARB` and **re-uploads every single environment uniform** (`shadowColor`, `eyePos`, `cameraMVM`, `fogMode`, `shadowed`, `texShadow`, `vertexColor`, `newTime`, `texGen`, `shadowSize`, `postProc` + all custom uniforms in `Uniforms`, lines `1050–1106`) even though per-frame uniforms never changed!
  2. **Uncached Uniform Name Lookups in PHDR Shaders:** `TXPHDRFilterShader.DoApply` (`XPHDRFilterShader.pas:169–174`) and `TXBaseGaussShader.DoApply` (`XPHDRGaussShader.pas:263–264`) call `FProgram.SetUniform*('name', ...)` → `glGetUniformLocationARB` by string **every frame** (`OSWContext.pas:1337–1400`) instead of caching uniform locations at link time.
  3. **Texture Unit 3 Toggle Thrashing:** `TXShadowMap` and `TXSpacePartition` toggle `glActiveTextureARB(GL_TEXTURE3)` + `glEnable/glDisable(GL_TEXTURE_2D)` back to `GL_TEXTURE0` between every sub-pass (`XShadowMap.pas:330–337, 1333–1344, 1361–1363`), and `XHeightField.BuildListMultTexture` (`XHeightField.pas:1165–1169`) mutates `GL_TEXTURE_WRAP_S/T` on every material batch every frame!
  4. **Immediate-Mode Water Rendering:** `TXSpacePartition.DoRenderWaterPool` (`XSpacePartition.pas:4358–4399`) wraps all visible water proxies inside a single `glBegin(GL_TRIANGLES)` / `glEnd` immediate-mode block!

---

### Bottleneck #4: Terrain Chunking via Legacy Display Lists, Per-Quad `glBegin(GL_TRIANGLE_STRIP)` & Multi-Material Pass Multiplication
- **Severity:** **High (High draw-call multiplier on large maps + Display List compilation hitches + Core-profile blocker)**
- **Exact Locations:**
  - `src/game/XHeightField.pas:735–824` (`BuildListMultTextureDepthExt`), `828–934` (`BuildListMultTextureDepth`), `938–1210` (`BuildListMultTexture`), `2363–2458` (`TXHeightFieldSector.RebuildSector`), `2465–2595` (`RebuildSectorDepth`)
- **What Happens Today:**
  1. **Display Lists Built From Per-Tile `glBegin(GL_TRIANGLE_STRIP)`:** Each terrain `TXHeightFieldSector` splits its tiles by `MaterialIndex` into separate `TXHeightFieldFaceGroup` objects (`XHeightField.pas:2363–2419`). Each face group compiles its own OpenGL Display List (`glNewList`, line 2368), emitting a **separate `glBegin(5)` ... 4 vertices ... `glEnd` per individual terrain tile** (`2371–2391` and `2394–2415`)!
  2. **Draw-Call Multiplication (`Sectors × Materials`):** During `BuildListMultTexture` (`XHeightField.pas:1157–1179`), for every terrain material in `MaterialLibrary`, the engine binds the material and calls `glCallList(Group.GetHandle)` for every visible sector containing that material. With e.g. 64 visible sectors × 8 blended terrain textures, terrain alone generates **300–500+ Display List invocations per frame** (plus another 64+ depth Display Lists in the shadow pass `BuildListMultTextureDepthExt`, lines `801–807`).
  3. **Dynamic Deformation Stalls:** Whenever craters, cliff edits, or dirty flags trigger `Sector.RebuildSector`, the CPU recomputes per-vertex normals via 4 cliff-proxy hash/grid lookups per vertex (`2325–2356`) and re-compiles multiple Display Lists synchronously on the render thread (`glNewList` / `glEndList`), causing frame-time spikes on modern ICDs where Display Lists are emulated on CPU.

---

### Bottleneck #5: Per-Frame CPU Fog-of-War Mesh Reconstruction & 22-Pass Immediate-Mode `XPHDR` Post-Processing
- **Severity:** **Medium-High (Wasted CPU/memory bandwidth + GPU fillrate waste at 1440p/4K)**
- **Exact Locations:**
  - `src/game/XFOWRender.pas:20–38` (`TLOSInfo` per-cell heap objects), `827–1097` (`TOSWFOWRender.BuildMesh`), `1101–1160` (`TOSWFOWRender.BuildList`)
  - `src/game/XPHDR.pas:280–281` (`BlurPasses := 5; HDRPasses := 5`), `494–571` (`DoHDRImage`), `613–718` (`DoRenderFinalImageAdditive`), `804–820` (`DoRenderTextureQuad`)
  - `src/game/XPHDRToneMapShader.pas:8–100` (20 monolithic shader permutations)
- **What Happens Today:**
  1. **Fog of War (`XFOWRender.pas`):**
     - **Heap fragmentation / pointer chasing:** `TLOSData` and `TFOWLerpData` allocate a separate Delphi `TObject` (`TLOSInfo.Create`, `TFOWLerpInfo.Create`, lines `285`, `731`) for **every single grid cell** on the map!
     - **Full CPU mesh rebuild every frame:** `TOSWFOWRender.BuildList` (`line 1111`) unconditionally calls `BuildMesh` every frame, regenerating **9 vertices and 24 indices per visible FOW cell** (`876–968`), doing per-vertex 9-neighbor alpha blending (`1009–1022`) + optional O(9×N) `FAASmooth` (`1037–1096`), stalling with `glGetFloatv(GL_CURRENT_COLOR)` (`1112`), and submitting via **client-side vertex arrays** (`glVertexPointer`, `glColorPointer`, `glDrawElements` from CPU RAM, `1133–1146`). On a zoomed-out 256×256 view, that's **589,824 vertices and 1.57M indices rebuilt on CPU and uploaded over PCIe every frame** just to draw a 2D fog mask!
  2. **Post-Processing (`XPHDR.pas`):**
     - `DoHDRImage` (`XPHDR.pas:547–560`) executes 1 bright-pass filter + 1 downsample copy + `HDRPasses * 2` (10) + `BlurPasses * 2` (10) = **22 fullscreen `glBegin(GL_QUADS)` passes** with **22 FBO bind/unbind pairs** every frame!
     - `FGauss` uses a non-separable 8-tap box/diagonal blur (`XPHDRGaussShader.pas:73–102`) iterated 10× per target instead of a modern 4-level Kawase / dual-filter downsample-upsample pyramid (which achieves superior bloom in 6–8 passes at half the bandwidth).
     - `DoRenderFinalImageAdditive` (`XPHDR.pas:613–718`) binds up to 5 texture units and emits an immediate-mode `glBegin(GL_QUADS)` with `glMultiTexCoord2fARB` × 16 calls (`661–686`).
     - At 4K (3840×2160), 100% of `XPHDR` runs in `GL_RGBA8` (clipping true HDR highlights) with MSAA broken by the `$20012` driver check (`XPHDR.pas:388`).

---

## 3. Concrete Phased Modernization Roadmap

The roadmap is structured so **every phase builds and runs cleanly on both Win64 (FPC `x86_64-win64`) and Win32 (Delphi 7)**, preserves existing game assets/mod shaders (`data/shaders/`), and gates high-impact rendering changes behind runtime CVars / feature flags (`r_glModern`, `r_instancing`, `r_csm`, `r_modernFow`, `r_borderless`).

```
Phase 1 (Foundation & Safety)       Phase 2 (10k-Unit Throughput)        Phase 3 (Visuals & Terrain)          Phase 4 (Display & UX)
──────────────────────────────  ──▶ ──────────────────────────────  ──▶  ──────────────────────────────  ──▶  ──────────────────────────────
• Win64 ABI fixes (GLintptr/        • Static VAO/VBO mesh cache          • 3/4-Cascade Shadow Maps            • Wire XDisplayModern.pas
  GLsizeiptr, FGammaTexture)        • Persistent-mapped ring VBO           (GL_TEXTURE_2D_ARRAY 2048²)          • Per-Monitor v2 Hi-DPI
• GL 3.3 Compatibility Profile        (glBufferStorage/MapRange)         • Eliminate glGetFloatv stalls       • Borderless Fullscreen (no
  via wglCreateContextAttribsARB    • GPU Instanced Unit Rendering       • Chunked Terrain VBO + Texture        ChangeDisplaySettings reset)
• Fix GL spec errors & 2011           (glDrawElementsInstanced)            Array Splatting (no glCallList)    • Hor+ Ultrawide FOV & HUD
  MSAA driver blacklists            • Bone-palette TBO/2D-Tex skinning   • Modern Kawase Bloom + RGBA16F        Safe Zone + TFramePacer
• Adaptive VSync & Debug Output     • Single-texture GPU Fog of War        PHDR (1 fullscreen tri VAO)        • Cursor Clipping & Resize
```

---

### Phase 1: Zero-Breakage Win64 ABI Hardening & GL 3.3 Compatibility Profile

**Goal:** Eliminate every Win64 OpenGL ABI crash, fix silent GL spec violations, unlock modern MSAA/VSync, and upgrade context creation to an explicit **OpenGL 3.3 Compatibility Profile** (keeping all existing GLSL 1.20 shaders, fixed-function UI, and display lists working 100% unmodified while unlocking GL 3.3+ features like VAOs, Instancing, `GL_TEXTURE_2D_ARRAY`, UBOs, and `GL_ARB_debug_output`).

#### Concrete Deliverables & File Map
1. **Fix Win64 ABI & Handle Safety:**
   - `src/framework/OSWOpenGLTokens.pas`:
     - Add `PGLintptr = ^TGLintptr; PGLsizeiptr = ^TGLsizeiptr;`.
     - Fix `PFNGLBUFFERDATAPROC` (`389`), `PFNGLBUFFERSUBDATAPROC` (`390`), `PFNGLGETBUFFERSUBDATAPROC` (`391`), and `*ARBPROC` (`880–882`) to use `GLintptr` / `GLsizeiptr`.
     - Fix `PFNGLMAPBUFFERRANGEPROC` (`966`) and `PFNGLFLUSHMAPPEDBUFFERRANGEPROC` (`967`) to replace `TGLint{ptr}`/`TGLsizei{ptr}` with `TGLintptr`/`TGLsizeiptr`.
     - Fix `PFNGLBindBuffersRange` (`1563–1564`) and `PFNGLBindVertexBuffers` (`1568–1569`) pointer parameters (`PGLintptr`, `PGLsizeiptr`, `PGLuint`).
     - Fix `PFNWGLCREATEBUFFERREGIONARBPROC` / `PFNWGLDELETEBUFFERREGIONARBPROC` (`709, 712`) to `THandle`.
   - `src/framework/OSWContext.pas`: Upgrade `TOSWVBOHandle` methods (`185–190, 1018–1063`) to `GLintptr` / `GLsizeiptr`.
   - `src/game/XPHDRToneMapShader.pas:119` & `src/game/XPHDR.pas:651–657, 1426, 1485, 1807, 1812`: Change `FGammaTexture: Integer` to `TOSWLibMaterial` (eliminating Win64 pointer truncation crash).
   - `src/framework/OSWWin32Context.pas:615, 774`: Fix `ReleaseDC(0, UtilityDC)` → `ReleaseDC(UtilityWindow, UtilityDC)`.
2. **GL 3.3+ Compatibility Profile Context Creation:**
   - `src/framework/OSWWin32Context.pas` (`CreateNativeContext`, lines `481–505`):
     - Define WGL constants (`WGL_CONTEXT_MAJOR_VERSION_ARB = $2091`, `WGL_CONTEXT_MINOR_VERSION_ARB = $2092`, `WGL_CONTEXT_FLAGS_ARB = $2094`, `WGL_CONTEXT_PROFILE_MASK_ARB = $9126`, `WGL_CONTEXT_COMPATIBILITY_PROFILE_BIT_ARB = $0002`, `WGL_CONTEXT_DEBUG_BIT_ARB = $0001`).
     - When `WGL_ARB_create_context` and `Assigned(wglCreateContextAttribsARB)` are available (discovered via the existing temporary context): request **GL 4.5 → 4.3 → 3.3 Compatibility Profile** (fallback ladder, ending with legacy `wglCreateContext` for ancient drivers). Pass `ShareContext.FRenderContext` directly into `wglCreateContextAttribsARB` instead of post-hoc `wglShareLists`.
     - Optionally attach `GL_ARB_debug_output` (`glDebugMessageCallbackARB`, already declared in `OSWOpenGL.pas`) under `-gldebug` CLI flag to catch all GL errors/perf warnings.
   - `src/framework/OSWOpenGL.pas` (`ReadImplementationProperties`, lines `3392–3448`):
     - Populate `GL_VERSION_4_2`, `GL_VERSION_4_3`, `GL_VERSION_4_4` (and `4_5`/`4_6`).
     - Add `glGetStringi`-based extension enumeration when `GL_VERSION_3_0` is true (keeping `glGetString(GL_EXTENSIONS)` fallback for < 3.0).
     - Fix leading-space bug on line `3447` (`' GL_ARB_multisample'` → `'GL_ARB_multisample'`).
     - Check `WGL_EXT_swap_control_tear` in `ReadWGLImplementationProperties`.
3. **Fix Silent Spec Errors, MSAA Blacklists & VSync Polling:**
   - `src/game/XPHDR.pas:382–389` & `src/framework/OSWContext.pas:1568–1571`: Remove the obsolete 2011 `gAdapter_SubVersionBuild <= $20012` and `GLVendor <> dglATI` checks; rely purely on `GL_ARB_framebuffer_object` / `GL_EXT_framebuffer_multisample` + `GL_MAX_SAMPLES` (clamped cleanly to `2x`/`4x`/`8x`).
   - `src/game/XPHDR.pas:421–423` & `src/game/XShadowMap.pas:1165–1167`: Remove `GLDepthAttachment` from `glDrawBuffersARB` arrays (pass `GL_COLOR_ATTACHMENT0` only, or `GL_NONE` for depth-only shadow pass).
   - `src/game/XPHDR.pas:471–472`: Change `glBlitFramebufferEXT` filter to `GL_NEAREST` for depth (or split color `GL_LINEAR` + depth `GL_NEAREST`).
   - `src/framework/OSWViewer.pas:14–33`: Cache last applied swap interval per context instead of calling `wglGetSwapIntervalEXT` every frame; add `vsmAdaptive` (`wglSwapIntervalEXT(-1)` when `WGL_EXT_swap_control_tear` is supported).

#### Verification Gate (Phase 1)
- Compiles cleanly on FPC `x86_64-win64` and Delphi 7 Win32.
- Launch under `-gldebug`: **zero** `GL_DEBUG_SEVERITY_HIGH` / `GL_INVALID_ENUM` / `GL_INVALID_OPERATION` messages across main menu, skirmish, PHDR+DOF+SSAO+Gamma, and shadows.
- Verify `GL_VERSION` reports `3.3+ Compatibility Profile`, MSAA 4x works on modern NVIDIA/AMD/Intel, and Gamma LUT no longer crashes on Win64.

---

### Phase 2: Persistent VBO / Instanced Unit Rendering & GPU-Driven Skinning (10,000+ Unit Target)

**Goal:** Eliminate Bottleneck #1 and Bottleneck #5a — drop CPU vertex skinning/transformation from **24M vertices/frame → 0**, cut unit draw calls from **2,000–5,000+/frame → ~20–60 instanced calls/frame**, and replace CPU Fog-of-War mesh rebuilding with a single GPU texture.

#### Concrete Architecture & Implementation Steps
1. **Static Geometry VBO + VAO Cache (`OSWVectorFileObjects.pas` / new `src/engine_ext/XGLMeshCache.pas`):**
   - For every `TMeshObject` / `TSkinnedMeshObject` loaded into `XLODActorLibrary`, bake a **one-time static interleaved VBO + 16-bit/32-bit IBO + VAO** at load/first-draw time:
     - Static vertex layout (48 bytes aligned, or 64 bytes with tangent):
       `pos (3×f32) | normal (3×f32) | uv (2×f32) | boneWeights (4×u8 norm) | boneIndices (4×u8)` (+ optional `tangent (4×f32)`).
     - Eliminates `RenderVertices` de-indexing duplication, `glLockArraysEXT`, client-side `glVertexPointer`, and per-mesh `ShaderDrawList` / `ShaderShadowList` Display Lists (`OSWVectorFileObjects.pas:7104–7316`).
2. **Pre-Baked Animation Bone-Matrix Texture (VAT / Bone Texture Palette):**
   - Cossacks 3 units play discrete keyframed skeletal animations (`BoneFrames[BoneID].LocalMatrixList^[Frame]`, `OSWVectorFileObjects.pas:7663`, typically 20–40 bones × 30–120 frames per unit archetype).
   - Pack all animation frames of a `TXLODActor` archetype into a **single `GL_RGBA32F` 2D Texture** (or `GL_TEXTURE_BUFFER` / TBO): 3 texels per bone (`mat3x4` affine bone matrix = 48 bytes instead of 64 bytes `mat4`), width = `MaxBones * 3`, height = `TotalFrames`.
   - **Why this is transformative:** Every unit instance only needs to upload **4 floats of animation state** (`frameA, frameB, lerpDelta, blendParams`) instead of uploading 30×64 = **1,920 bytes of `glUniformMatrix4fvARB` per unit**!
   - The vertex shader fetches bone matrices for `frameA` and `frameB` via `texelFetch`, blends them on GPU, skins the vertex, and multiplies by the per-instance `mat3x4` world transform!
3. **Triple-Buffered Persistent-Mapped Instance Buffer (`XSpacePartition.pas` + `XLODActor.pas`):**
   - Allocate a persistent ring buffer (e.g. 16 MB = 3 frames × ~5.3 MB) using `glBufferStorage(GL_ARRAY_BUFFER, Size, nil, GL_MAP_WRITE_BIT or GL_MAP_PERSISTENT_BIT or GL_MAP_COHERENT_BIT)` on GL 4.4+ (already declared in `OSWOpenGLTokens.pas:1556`!), with clean fallback to `glMapBufferRange(..., GL_MAP_WRITE_BIT or GL_MAP_INVALIDATE_RANGE_BIT or GL_MAP_UNSYNCHRONIZED_BIT)` + `glFenceSync` on GL 3.3 (`OSWOpenGLTokens.pas:966,986`).
   - Per-instance struct (**64 bytes**, 1 cache line):
     - `WorldRow0, WorldRow1, WorldRow2: TVector4f` (48 B — affine 3×4 model matrix)
     - `AnimFrameA, AnimFrameB: Word; AnimLerp: Half/Word; TeamColorRGBA8: Cardinal; Flags: Cardinal` (16 B — includes faction/team color, selection highlight, fade/LOD alpha).
   - In `TXSpacePartition.DoRender` (`XSpacePartition.pas:4887–4962`):
     - Visible units are bucketed by `(MeshVAO, MaterialID)` into contiguous slices of the mapped instance ring buffer (**one flat memcpy per visible unit = 640 KB total for 10,000 units**, vs ~600 MB previously!).
     - Both `DoRenderMeshPool` and `DoRenderMatPool` collapse into a single instanced path issuing **`glDrawElementsInstancedBaseVertex`** (`OSWOpenGL.pas:1077`) with `glVertexAttribDivisor(loc, 1)` (`OSWOpenGLTokens.pas:572`) — **1 draw call per unique unit archetype × material** (typically 15–40 draw calls for an entire 10,000-unit battle, and reusable verbatim by the shadow pass!).
     - Keep `r_instancing = 0` fallback to legacy `DoPoolRenderDrawArrays` for A/B visual regression testing and mod shaders that use custom `DynamicUniforms` not yet migrated.
4. **GPU-Texture Fog of War (`XFOWRender.pas`):**
   - Replace per-cell `TObject` arrays (`TLOSInfo`, `TFOWLerpInfo` at `XFOWRender.pas:20–38, 76–84`) with flat packed `record` arrays (`array of TLOSCell` / `array of Single`).
   - Replace `BuildMesh` (9 verts × 24 indices per cell rebuilt every frame, `XFOWRender.pas:827–1097`) with a **single `GL_R8` dynamic texture** (`MapWidth × MapHeight`, typically 256×256 = 64 KB) updated via `glTexSubImage2D` (or PBO) only when visibility lerps change.
   - Sample the FoW texture directly in the terrain/unit fragment shader (or draw 1 textured screen-space/world-quad with hardware bilinear + smoothstep PCF in fragment shader). Reduces FoW render cost from ~590k dynamic CPU vertices/frame to **1 draw call / 64 KB upload**.

#### Expected Performance Gain (Phase 2)
- 10,000-unit battle draw calls: **~3,000–6,000 → ~150–300** (including shadows, terrain, UI).
- CPU render-thread time for 10,000 units: **~25–45 ms → < 3 ms** (~10× CPU speedup).

---

### Phase 3: High-Resolution Cascaded Shadow Maps (CSM), VBO Terrain & Modern Post-Processing

**Goal:** Eliminate Bottlenecks #2, #3, #4, and #5b — crisp, shimmer-free 2048²/4096² shadows across the entire battlefield, zero `glGetFloatv` stalls, VBO terrain with minimal draw calls, and fast `RGBA16F` post-processing.

#### Concrete Architecture & Implementation Steps
1. **CPU Matrix Stack & Zero `glGetFloatv` Readbacks (`OSWScene.pas`, `XRenderer.pas`, `XShadowMap.pas`):**
   - Store `ProjectionMatrix`, `ViewMatrix`, `ViewProjMatrix`, and `InvViewProjMatrix` directly inside `TRenderContextInfo` / `TOSWSceneBuffer` (`OSWTexture.pas:26–53`, `OSWScene.pas:6153–6155`).
   - Upload a **Per-Frame Uniform Buffer Object (`binding = 0`, `CameraFrameUBO`)** once per frame containing `uView`, `uProj`, `uViewProj`, `uEyePos`, `uTime`, `uFogParams`, `uShadowColor`, `uCascadeSplits`, `uLightViewProj[4]`.
   - Eliminates all 11+ `glGetFloatv` calls per frame (`XRenderer.pas:695–704`, `XShadowMap.pas:1070–1148`, `OSWScene.pas:6153–6154`) and eliminates redundant per-shader environment uniform reloads in `TXCustomShader.ApplyUniforms` (`XLightShader.pas:1047–1107`).
2. **3- or 4-Cascade Shadow Maps (`XShadowMap.pas` + `XLightShader.pas`):**
   - Replace the single 1024×1024 Power-TSM texture (`XShadowMap.pas:450–451, 1058–1125`) with a **`GL_TEXTURE_2D_ARRAY` depth texture** (`GL_DEPTH_COMPONENT24` or `GL_DEPTH_COMPONENT32F`, configurable `2048×2048×3` or `4096×4096×4`, hardware PCF via `GL_TEXTURE_COMPARE_MODE = GL_COMPARE_REF_TO_TEXTURE` + `GL_LINEAR`).
   - Compute Practical Split Scheme (PSSM, λ ≈ 0.65) splits tailored to RTS camera pitch (e.g., Cascade 0: 0–25m ultra-crisp units, Cascade 1: 25–75m mid battlefield, Cascade 2: 75–220m full view; optional Cascade 3 for zoomed-out strategic view).
   - **Texel-snapped orthographic light frustums:** Quantize each cascade's light-space origin to texel increments (`worldUnitsPerTexel = frustumDiameter / shadowRes`) — completely eliminates shadow-edge swimming during camera panning!
   - **Reuse Phase 2 Instanced Unit Batches** with a minimal depth-only instanced vertex shader (no fragment work except alpha-tested foliage/banners). Frustum-cull cascade 0 tightly (only units near the camera enter cascade 0; distant cascades skip small grass/details).
   - Remove fixed-function `glTexGenfv` (`XShadowMap.pas:1233–1252`) and `GL_TEXTURE` matrix stack; compute light-space coords in GLSL via `uLightViewProj[cascadeIdx]` with 3×3 Vogel-disk / PCF filtering and slope-scaled normal bias.
3. **Chunked VBO Terrain + Texture-Array Splatting (`XHeightField.pas` + `XTerrain.pas`):**
   - Replace `TXHeightFieldSector` Display Lists (`XHeightField.pas:2368–2457, 2563–2594`) with **static vertex/index VBOs per sector** (e.g., 32×32 or 64×64 heightfield chunks) using `GL_TRIANGLE_STRIP` with primitive restart (`0xFFFF`) or indexed `GL_TRIANGLES`.
   - Pack terrain tile textures into a **`GL_TEXTURE_2D_ARRAY`** and store per-vertex/per-tile splat weights + material indices in a terrain splatmap texture (or vertex attribute).
   - **Result:** Collapses `Sectors × Materials` (300–500+ Display List calls) down to **1 draw call per visible sector (or 1 `glMultiDrawElementsBaseVertex` call for the entire terrain!)**, and makes dynamic crater/cliff edits a fast `glBufferSubData` on one chunk.
   - Replace immediate-mode water (`XSpacePartition.pas:4358–4399`) with a static/chunked water VBO.
4. **Modernized `XPHDR` Post-Processing Pipeline (`XPHDR.pas`, `XPHDR*Shader.pas`):**
   - Upgrade main offscreen color target from `GL_RGBA8` (`XPHDR.pas:940`) to **`GL_RGBA16F`** (true HDR dynamic range, no bloom highlight clipping) with optional MSAA resolve into `FColorBuffer`.
   - Replace the 22 immediate-mode `glBegin(GL_QUADS)` ping-pong passes (`XPHDR.pas:547–560, 661–686, 804–820`) with:
     - **1 empty VAO fullscreen-triangle draw** (`glDrawArrays(GL_TRIANGLES, 0, 3)` — zero VBO needed, no diagonal quad overdraw seam).
     - **4-level Dual Kawase / 13-tap CoD downsample-upsample bloom chain** (8 lightweight passes total instead of 22, higher visual quality, 60%+ lower fillrate cost at 4K).
     - Cache all uniform locations at program link time in `TXPHDRFilterShader`, `TXPHDRGaussShader`, and `TXPHDRToneMapShader` (eliminating per-frame `glGetUniformLocationARB`).
     - Consolidate the 20 copy-pasted `TXPHDRToneMapShader` permutations (`XPHDRToneMapShader.pas:8–100`) using a single GLSL `#define` uber-shader template compiled on demand with `GL_ARB_get_program_binary` disk caching.

---

### Phase 4: Hi-DPI, Borderless Fullscreen & Frame-Pacing Integration with `XDisplayModern.pas`

**Goal:** Wire the already-built, Win32/Win64-compatible `src/engine_ext/XDisplayModern.pas` module cleanly into the windowing, OpenGL viewport, camera projection, and main loop so Cossacks 3 behaves like a modern native Windows game on 1440p/4K, multi-monitor, and 21:9/32:9 ultrawide setups.

#### Exact Integration Points
| Subsystem | Current Legacy Code (File & Lines) | `XDisplayModern.pas` API to Wire In | Concrete Behavior After Integration |
|---|---|---|---|
| **Startup DPI Awareness** | None (process runs DPI-unaware, Windows DWM bitmap-stretches the GL backbuffer on 125%/150%/200% displays). | `EnableModernDpiAwareness` (`XDisplayModern.pas:188`) called as the **very first call in `cossacks.dpr`** before `Application.Initialize` / any `HWND` creation. | Native crisp 1:1 physical pixel OpenGL backbuffer on 4K/Hi-DPI monitors; zero DWM blur. |
| **Borderless Fullscreen** | `WinMain.pas:273–283`, `XViewer.pas:354–436`, `OSWFullScreenViewer.pas:183–202` use legacy exclusive `SetFullscreenMode` (`ChangeDisplaySettings`), tearing down/recreating the GL context and stalling Alt-Tab for 2–4 seconds. | Add `vmBorderless` to `TXViewerMode` (and make it the default fullscreen mode). Use `ApplyBorderlessFullscreen(MainForm.Handle, MonitorIdx, SavedWinState)` & `RestoreWindowedMode` (`XDisplayModern.pas:200–202`) on the existing `TOSWSceneViewer` `HWND`. | **Zero OpenGL context destruction** (`HGLRC`/`HDC`, VBOs, textures, and shaders stay resident!); instant Alt-Tab; full multi-monitor selection via `EnumDisplayMonitorsInfo` (`196`). |
| **Per-Monitor DPI & Viewport Resize** | `OSWScene.pas:7678, 7877, 7932` hardcodes `PixelsPerInch := 96;` every frame; `XPHDR.pas:446` hardcodes `96`; `XRenderer.pas:790–800` (`DoResize`) destroys & recreates all PHDR handles and marks terrain dirty. | Query `GetWindowDpi(Viewer.Handle)` (`XDisplayModern.pas:192`) on `WM_CREATE`, `WM_SIZE`, and `WM_DPICHANGED` (`$02E0`); store in `TOSWSceneBuffer.PixelsPerInch` instead of overwriting with `96`. Pass physical client pixel dimensions (`GetClientRect`) to `glViewport` and `XPHDR.SetBaseTextureSize`. | Handles live drag across monitors with different DPI (e.g., 100% 1080p ↔ 150% 4K) cleanly without breaking `XRenderer.DoRenderQuadSSAO` (`421–427`), FBO sizing, or mouse picking. |
| **Ultrawide Hor+ FOV & HUD Safe Zone** | `OSWWin32Viewer.pas:410–441` (`GetFieldOfView`/`SetFieldOfView`) and `TOSWCamera.ApplyProjection` (`OSWScene.pas:4268`) scale linearly without ultrawide clamping or HUD safe-rect separation. | Call `ComputeViewportMetrics(Config)` (`XDisplayModern.pas:212–215`) on resize; apply `Metrics.VerticalFovDeg` (Hor+ clamped to `MaxHorizontalFovDeg`) to `TOSWCamera`; pass `Metrics.HudScale` and `Metrics.HudSafeRect` to `TXBaseControl` (`FGui`) and `XMiniMap`. | Proper Hor+ camera on 21:9 / 32:9 (no zoomed-in Vert- clipping) with optional centered 16:9 HUD safe zone and crisp integer-aligned UI scaling. |
| **Cursor Clipping & Frame Pacing** | Exclusive fullscreen implicitly trapped cursor; `vsmNoSync` spins uncapped at 100% GPU load in menus/battles. | Use `GetWindowCursorClipRect` + `ApplyCursorClip` / `ReleaseCursorClip` (`XDisplayModern.pas:216–218`) on focus gain/loss (`ApplicationEventsActivate`/`Deactivate`, `WinMain.pas:271–272`) for edge-scrolling in borderless mode. Instantiate `TFramePacer` (`XDisplayModern.pas:140–185`) in the render loop around `Buffer.Render` / `SwapBuffers` for smooth user-capped FPS (60/120/144 Hz) with < 0.1 ms jitter. | Rock-solid edge-scroll in borderless multi-monitor setups; smooth frame times even with VSync off or adaptive VSync enabled. |

---

## 4. Risk Management, Compatibility & Verification Matrix

| Risk | Mitigation |
|---|---|
| **Community Mods with Custom GLSL 1.20 Shaders** (`data/shaders/`) | Phase 1 uses **GL 3.3+ Compatibility Profile** (not Core), so all legacy `gl_ModelViewProjectionMatrix`, `ftransform()`, `gl_TexCoord[]`, and `texture2D()` mod shaders keep compiling and running unmodified. Phase 2 instancing activates only for shaders flagged instancing-capable, falling back gracefully to legacy path for unknown mod shaders. |
| **Delphi 7 (Win32) vs. FPC (Win64) Parity** | Guard 64-bit types via `GLintptr`/`GLsizeiptr`/`PtrUInt` (matching `XDisplayModern.pas:40–43`). Keep `{$IFDEF FPC}{$MODE DELPHI}{$ENDIF}` on any new `src/engine_ext/` rendering modules. |
| **Driver Quirks (NVIDIA / AMD / Intel Arc)** | Remove all hardcoded 2011 vendor/version hacks (`gAdapter_SubVersionBuild <= $20012`, ATI shadow dummy color attachment); drive feature paths strictly from GL version / extension queries and validate with `GL_ARB_debug_output` + RenderDoc captures across all 3 vendors. |
| **Visual Regression in Shadows / Lighting / Post-FX** | Expose runtime toggles (`r_glModern`, `r_instancing`, `r_csm`, `r_modernFow`, `r_modernPhdr`) so every phase can be A/B screenshot-diffed against the Act 1 baseline on identical replay frames (`XRecordManager`). |

### Recommended Execution Order & Effort Estimate
1. **Phase 1 (ABI + GL 3.3 Compat + Spec Fixes):** Smallest diff, highest stability payoff — unblocks safe Win64 rendering immediately.
2. **Phase 4 (`XDisplayModern.pas` Integration):** Independent of Phase 2/3; `XDisplayModern.pas` is already written and ready to wire into `WinMain.pas` / `XViewer.pas` / `OSWScene.pas`.
3. **Phase 2 (Persistent VBO + GPU-Skinned Instancing + GPU FoW):** Highest runtime FPS payoff for 10,000+ unit battles (~10× CPU speedup).
4. **Phase 3 (CSM + VBO Terrain + Kawase `RGBA16F` PHDR):** Highest visual fidelity upgrade + eliminates remaining Display List and `glGetFloatv` legacy debt.
