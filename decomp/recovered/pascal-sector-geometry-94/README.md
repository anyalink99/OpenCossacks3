# Sector geometry and geometry buffers

TBuildContext94 is a borrowed460-byte native TXHeightFieldCacheInfo view. Never
allocate, finalize or copy it as a source-owned object. It owns its native vertex
and bucket arrays; AppendVertex and AppendQuad require that actual context.
AppendQuad preserves the original Material<count check; callers must supply
nonnegative material indices. Row pointers passed to Stitch must contain entries
1..Max(Count,1), with a valid face callback for Count>=2. Stitch always emits
the first pair, even for Count=0. It appends material quads through the exact
Code/Data face callback. This is a data-building API, not a complete renderer.

TSector94 and TFaceGroup94 describe all48/16 native bytes. Source VMTs are not
installed: allocation uses original native metaclasses, nested native list/handle
constructors and Delphi helpers. Original destruction and renderer dependencies
remain. Complete field extents do not demonstrate standalone source ownership.
Do not create these as independent source-owned objects outside the mixed build.

The new constructors replace their existing native addresses when called by the
installed cache module93; no changes or duplicate credit for that old code.
Supported source edit and scoped full-image behavior evidence are in the linked
experiment guide. Engine allocations, nonempty object destruction, natural frames
and rendered output are not claimed by a synthetic fixture.

The demonstrated edit changes AppendVertex reserve from100 to64. The mapped
fixture verifies the requested lengths, reallocation counts, preserved old/input
vertices and identical vertex/quad content. Native allocations, list access,
material count and handle creation are explicitly modeled; the eight exercised
installed method bodies stay unchanged. AddGroup has byte proof but its owning
allocation path is not behavior-tested. See the experiment README for commands.
