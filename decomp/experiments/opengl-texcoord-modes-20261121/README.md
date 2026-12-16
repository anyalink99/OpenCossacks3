# OpenGL Texture Coordinate Mapping Modes

`xglMapTexCoordToSecond` and `xglMapTexCoordToDual` switch 15 typed
callbacks. They account for disabling the second texture unit and deferred
updates. `xglMapTexCoordToArbitraryAdd` adds bits to the current mask
before forwarding to the standard handler. The three Pascal bodies occupy 431 bytes,
with 0 outside the historical index.

Verification matches a fresh MAP against the source and separately reproduces the old
modes and accepted callbacks. For each new switcher it checks the slot and the
specific target procedure. Full CFGs and byte-exact replay are stored in
[proof](proof.json). Global slots, the driver table, and context state
remain on existing native boundaries.

From the root, run `python decomp/experiments/opengl-texcoord-modes-20261121/verify.py`.
Editing and live game GL-context verification stages remain ahead.
The EXE path is documented in [CONTRIBUTING.md](../../../CONTRIBUTING.md).
