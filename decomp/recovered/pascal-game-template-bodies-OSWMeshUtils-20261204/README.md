# Real unit OSWMeshUtils for one template body (source revision, no byte credit)

`OSWMeshUtils.pas` is the OSW fork of GLScene's MeshUtils as far as its implementation global goes: the unit's
first global `v0to255reciproquals: array of Single` (DATA 0x902EDC) with its GLScene reader Get0to255reciproquals,
and the unit finalization that the compiler generates for the global. It implements one accepted body: the
finalization 0x4F50E8 (round 140, 64 B, `GB004F50E8a.Finalization`). The unit name comes from the PACKAGEINFO unit
list and from the unit's anonymous TypeInfo record 0x4F4F94, which names OSWMeshUtils.

Anonymous TypeInfo: the implementation takes `.1` (MeshUtils declares no class or anonymous type in its interface),
`v0to255reciproquals` is `.2` (native 0x4F4F94, `array of Single`, unit OSWMeshUtils), measured in the compiled
image. The finalization references `.2`; a compiled-typeinfo-tails batch then owns it.

Why Get0to255reciproquals: DCC32 7 emits the finalization (and the TypeInfo) of a global only when a compiled
routine of its unit uses the global, even when the smart linker drops that routine (lab measurement 2026-12-04: an
unreferenced global yields neither). In the game nothing but the finalization reads 0x902EDC, so the routine that
uses the global was compiled and dropped, as GLScene's implementation-only reader is. It is not linked in this
layer's image either.

Companion unit: `OSWGeometry.pas`, the OSW fork of GLScene's VectorGeometry, declares only the array pointer types
the reader returns (as in GLScene's VectorGeometry of 2004-06-30; no TypeInfo, nothing reaches the image).

Boundaries: the global by name (targets.json); the unit counter by the builder's finalization counter binding.
Eliminated dependency: round 140's stand-in procedure `GB004F50E8a.sub_004F50E8` (an invented `SetLength` user of
the global). Remaining: the interface routines (ConvertStripToList in their own layer, the others not linked).
Behavior and source-edit tests: pending.
