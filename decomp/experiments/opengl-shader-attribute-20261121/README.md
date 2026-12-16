# OpenGL Program Attribute Lookup

`TGLProgramHandle.GetAttribLocation` passes the loaded program handle
and attribute name to `glGetAttribLocationARB`. The full body occupies 30
bytes, with 0 outside the historical index.

A fresh MAP and full CFGs are matched against the original body. The extension
loader confirms the driver function name and final slot. Verification checks both
pointer indirection levels, initial slot state, and argument passing. The driver
and handle lifetime remain on existing boundaries.

From the root, run `python decomp/experiments/opengl-shader-attribute-20261121/verify.py`.
[Proof](proof.json) stores addresses and full replay. Editing and live game GL-context
verification stages remain ahead. The EXE path is documented in
[CONTRIBUTING.md](../../../CONTRIBUTING.md).
