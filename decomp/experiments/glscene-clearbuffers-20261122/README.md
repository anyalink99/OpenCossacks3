# Clearing GLScene Scene Buffers

`GLScene.TGLSceneBuffer.ClearBuffers` contributes 64 indexed Pascal bytes in `[004D1FBC,004D1FFC)`. The body is preserved from `GLScene.pas`. The renderer holds the current OpenGL context and clears through the live native buffer.

The borrowed `TSceneBufferClearView` reads `ContextOptions` at offset 291. RTTI from both builds confirms the two-byte flag set. A fresh MAP confirms the call from `Render`, and the native chain `glClearColor` → `ClearBuffers` confirms receiver and boundary. `glClear` is bound via the `opengl32.dll` import. Mask constants are emitted by the Pascal compiler.

To repeat verification, run `python decomp/experiments/glscene-clearbuffers-20261122/verify.py`. Full CFG, calling convention, relocations, and exact replay are confirmed. Full checkpoint, source-edit check, and behavioral verification remain open; behavioral testing requires color-buffer and stencil flags in a live context.
