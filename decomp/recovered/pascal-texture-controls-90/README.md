# Shader lifecycle and mipmap controls

This increment installs14 complete methods (566 indexed /584 owned bytes) in
the main mixed project. It is a usable scalar/lifecycle increment, not a complete
shader, texture or OpenGL subsystem.

`TShaderView` borrows the native72-byte TOSWShader object. `Allocate` registers
native handle callbacks, allocates through the retained handle API and marks the
shader dirty. `Initialize` conditionally activates the context and dispatches
virtual initialization with a finally cleanup. `Apply`, `Unapply`, `SetEnabled`
preserve the native flags and virtual call ABI. Apply and Unapply pass the
104-byte render context by `var`; Apply also forwards its TObject sender.

`TMipmapView` borrows the24-byte TOSWMipmapControl object. It exposes change-aware
BaseLevel/MaxLevel/MinLOD/MaxLOD setters, scalar Assign, Reset, default LOD values
and four ordered OpenGL texture-parameter writes through explicit native APIs.
Assign copies four scalar fields, keeps the destination owner and does nothing
for nil. Reset uses the existing native level defaults and restored LOD defaults.

`TTextureView` is a224-byte borrowed owner view; `THandleView` is a32-byte borrowed
prefix sufficient for the handle/context/callback fields used here. Context,
observer, GL, callback implementations and level-default functions remain named
native boundaries in the experiment inventory. Source VMTs and boundary stubs
are not installed as recovered bodies.

Do not Create, Free, allocate, serialize, copy or treat these views as owning
records. Native factories/lifetimes, managed fields hidden by reserved prefixes
and full renderer state remain outside this increment. Virtual slot positions,
field widths and the var calling convention must match the native objects.

Supported example: change `TMipmapView.DefaultMaxLOD` from1000 to999 in
`TextureControl90.pas`. The reproducible source-edit/full-image/CPU path is
`decomp/experiments/texture-controls-90/edit_demo.py`, under the normal claimed
guarded workflow. It checks exact baseline, a two-byte edited EXE and execution
of all14 methods from each mapped full image. No source body is patched by the
fixture. Context/handle/GL/observer services are explicit models; real rendering,
natural frames, exception unwinding and object ownership are not validated.

The native shader and mipmap constructors were left untouched because their FS
patterns are outside the selected existing checker. Do not infer subsystem
completion from the14 methods or source percentage. See the
[proof/fixture guide](../../experiments/texture-controls-90/README.md).
