# Terrain tile libraries and cliff geometry

This increment provides editable internal Pascal methods for terrain tile
selection, pattern selection and corner descriptors, distribution-profile XML
reading, locomotion animation-name invalidation, cliff assignment and setters,
four-corner mesh deformation and propagation of a material index through a cliff
library. It is an increment, not a complete terrain/asset subsystem.

Library `Clear` and `Deactivate` preserve the original owner's traversal and
release order. They call retained native lifetime methods for subordinate owned
objects; this does not authorize callers to free a borrowed view themselves.
The CPU fixture models those lifetime calls explicitly and checks reverse list
deletion and release counts. Real destructor/resource/render lifetimes remain
untested.

All classes are **borrowed views of existing native objects**. Do not construct,
copy as owning records, finalize or free them. The compile-only `Keep` functions,
raising native-boundary implementations, carrier initializers and VMTs are never
installed and earn no source credit. Native owners retain allocation, managed
strings, parser services, lists, model creation, rendering and object lifetime.
Abstract virtual slots preserve the native ABI; they are not an independent
implementation of GLScene.

`TTerrainTilesView.SetMaterialIndex(Integer)` and
`TCliffLibraryView.SetMaterialIndex(Integer)` use an ordinal material index, not a
library pointer. `TCliffBlockView.CornerHeights` and `HeightDelta` are terrain
corner values, not rotations. `ScaleAxis20` deliberately names the native offset;
the physical world-axis interpretation is not established. The live world-scale
and minimum-weight globals and the named `HeightUnit: Single = 1` coefficient
remain in their original native storage. No source-data credit is claimed.

An address-bound service is not necessarily unrecovered: accepted Pascal already
exists for the [OSW property readers](../pascal-osw-properties/C3OSWProperties.pas),
[parser nodes](../pascal-castle-import/C3CastleImport.pas),
[storage lists](../pascal-coverage-data/StorageList.pas),
[coordinate views](../pascal-coverage-scene/ScenePrimitives.pas) and several
vector helpers. This module reuses their installed addresses and adds no credit
for them. Consolidating those source-level types is separate from recovering
the remaining native owners and lifetime services.

Supported editing route from a configured checkout:

```powershell
python decomp/experiments/asset-libraries-83/verify.py
python decomp/decomp.py mixed build --project recovered
python decomp/experiments/asset-libraries-83/edit_demo.py --cache .local/v54final
```

The edit demonstration builds complete baseline and edited EXEs, changes Pascal
tile invalid-selection policy and the cliff scale guard, and executes installed
methods from both images in guarded CPU fixtures. Those fixtures model explicit
native list/material/parent/model boundaries and execute native pure vector/plane
helpers. They do not enter the game, renderer or asset-loading GUI, and do not
establish native allocation/destruction or natural-frame behavior.

`CliffPatterns83.DecodeCliffPattern` preserves the original argument order of its
native range predicate, including its surprising result. Do not silently repair
the baseline while reconstructing it. Independent boundary/format tests and
support for native factories, complete file loaders, missing XML semantics and
rendered terrain remain future work.
