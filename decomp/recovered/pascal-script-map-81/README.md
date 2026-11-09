# Map, track, terrain and region source increment 81

308 complete Pascal bodies are installed by `../project.json`: 50,112 unique
indexed bytes and 50,453 full bytes, including 341 separately owned continuation
bytes. This is an editable increment, not completion of maps, AI or Script VM.

`ScriptMap81.pas` contains 168 registered stdcall callbacks. The 140 native
methods/helpers in `ScriptMapNative81.pas` supply connected map/terrain/track
implementation. `api.json` in the experiment is the exact address/prototype list.
The pinned compiler and the existing strict byte/CFG/SEH/HIGHLOW checkers prove
complete bodies; source-shaped facades, globals, initializers and VMTs are never
installed and receive no credit. `KeepNativeBodies` only retains compiler MAP
symbols. Never execute it or the carrier DLL initializer as a game component.

## Supported API

| Front | Recovered operations |
| --- | --- |
| Track graph | node lookup/position/category/tag, neighbors/links, reindex, reachability, nearest node, cones, path search/build/trim and original-position randomization |
| Terrain/map | tile/color/height grids, min/max/average/frequency/angle queries, grid dimensions, pattern corner/threshold edits, slope and coordinate spans, height texture refresh |
| World and water | generation requests/keys, water geometry and height/depth bounds, map callbacks, visibility and time queries |
| AI regions | bounds, membership/counts, groups/objects/player filters, native binary/text stream read/write and region collection access |
| Resources and tools | profile map/replay catalog names, decal properties/linking, mesh/material/LOD/PFX queries, filtering/render modes, locale and brush settings, ray queries |

These names describe the selected source behavior. An original method with a
similar name may remain native. Consult the exact manifest and API list.

## Types and ownership

The `...View` classes are borrowed prefixes of native objects. They are not
owning Delphi classes: never call their constructors, allocate them, copy whole
objects, free their buffers, or retain a pointer after its native owner changes.
Opaque fields and virtual slots are intentional; owning layouts and most native
notifications/rendering/interpreter services remain boundaries.

`TMapVector3` is a naturally aligned 12-byte record; `TMapVector4` is 16 bytes.
The 24-byte packed terrain cell includes four tile bytes and vector color.
Pattern cells are 13 bytes with signed height/threshold fields. Real compiler
offset/width/alignment tests accompany the native instruction proof.

Strings are Delphi AnsiString with compiler-generated lifetime handling. Returned
arrays use the independently checked native signed-Integer dynamic-array RTTI;
no managed element is invented. Retained globals point to original native storage;
the zero-valued carrier globals are never copied into the image. Matrix vector
construction uses the already proved `C3TerrainDeps.MakeHeights` ABI at 004A225C:
four stack Singles plus the var-result in EAX, with no duplicate source credit.

Native quirks are preserved: missing-handle paths can leave results undefined;
some original functions consume uninitialized locals; height-texture row stride
uses the original height; the path trim cosine threshold is -0.8; generator-key
setters retain their original zero checks. The paint parameter frame contains
known fields plus an opaque unwritten tail. Do not infer safe owning semantics
from an exact baseline. Managed/native lifecycle changes require new tests.

## Editing and checks

From repository root, under a current coordination claim:

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/script-map-81/verify.py
python tools/recovery.py run --claim CLAIM -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/script-map-81/edit_demo.py
```

The edit demonstration changes `GetTrackNodePositionByHandle` to return Z in X,
builds the complete EXE, checks the single changed operand, and executes twelve
installed callback/native bodies in isolated owned CPU fixtures from both full
images. Six map/track callbacks and six graph/grid/pattern functions are exercised;
context, lookups, vector/string helpers and range/rounding are explicit models.
This is not PE entry, natural game/VM/GUI, graphics-driver or owning-lifetime
validation. No installed game assets or profile/mod settings are touched.

Keep callback stack ABI and borrowed offsets intact. Changes to a function's
semantics can be rebuilt through the mixed builder; changes to layout/ownership,
native helper ABI or unsupported control flow need their own strict evidence.
The mixed builder handles changed-body linking; the demonstrated edit is one byte.
See [proof/behavior evidence](../../experiments/script-map-81/README.md).
