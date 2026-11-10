# Water resources and uniform dataflow

This increment adds editable water-library lookup/clear methods, uniform-name
defaults and cloning, named material caches, parameter-to-runtime application
and conditional uniform dispatch. Existing `WaterParameters` and
`WaterUniformNames` schemas are reused through the pinned compiler's
`unit_directories`; their original files are not copied or modified in Git.

All runtime, context, matrix, library and service classes are borrowed views.
Do not construct, free, finalize or copy them as complete native owners. The
104-byte render-context record is a borrowed prefix, not the whole native RCI.
Its eye vector is 16 bytes; the referenced matrix value is 64 bytes. Existing
native factories/lifetimes retain ownership. `Clear` delegates to the existing
native list owner. Compiler-only `Keep`, VMTs and raising boundary implementations
are never installed or credited.

`WaterParameterApply84.ApplyTo` transfers the existing water schema into a live
runtime view, including normal/diffuse/custom material lookup and uniform names.
`ApplyUniforms` preserves every original flag and heightmap/shadow condition,
including the original placement of camera-matrix dispatch inside the shadow
branch. Native GL, custom-uniform, material and shadow services remain explicit
boundaries; complete rendering and allocation/destruction are not implemented.
The named default mask and uniform-name literals still use original native data.

Supported source edit -> full EXE -> behavior route:

```powershell
python decomp/experiments/water-resources-84/verify.py
python decomp/decomp.py mixed build --project recovered
python decomp/experiments/water-resources-84/edit_demo.py --cache .local/v54final
```

The edit demonstration routes the cloned reflection sampler name through the
wave-name source field, changes one byte of the complete EXE and checks the
resulting uniform dispatch. Owned CPU fixtures cover all flags and unused high
bits, nil/disabled heightmaps and shadows, materials, list/name lookup and guarded
borrowed buffers. GL/text/material/shadow/custom-data callbacks are explicit
models. No game entry, renderer, native factories, natural camera frame or owning
native lifetime executes.

The full library XML loader remains deferred because the existing strict CFG
checker rejects an unreachable compiler byte. It is not installed or credited.
