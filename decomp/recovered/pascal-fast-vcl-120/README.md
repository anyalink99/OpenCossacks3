# Delphi 7 grids, masked edit controls and socket components

This layer installs 139 original Pascal bodies from Grids, Mask and ScktComp.
The selected routines cover grid geometry, scrolling, editor messages, sparse
cell storage, masked-edit methods, and socket wrapper notifications and setters.
The source files retain their original bytes and copyright. Their official
archive paths and hashes are recorded in upstream.json.

Use the native Delphi method contracts. Grid records and sparse-list references
use the original layouts. Delphi retains managed string ownership. VMTs, RTTI,
component instances, socket handles, global state, resource cells and
initialization remain owned by the native image. The carrier compiles these
same declarations and provides the MAP. Its classes, startup code and
resources are excluded from the mixed image.

Reproduce the static proof and the complete build:

```powershell
python decomp/experiments/fast-vcl-120/verify.py
python decomp/decomp.py mixed build --project recovered
```

Selected Pascal methods can be edited in a new proof experiment that preserves
their ABI and retained native boundaries. Assemble the edited full image and
exercise the affected grid or masked-edit operation with owned assets and
processes. Source-edit and runtime demonstrations are pending. For further
recovery, start with independently identifying unresolved editor methods and
the original grid and socket state globals.
