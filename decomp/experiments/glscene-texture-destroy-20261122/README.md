# Releasing GLScene Texture Handles

This batch installs 66 indexed Pascal bytes: `TGLTexture.DestroyHandles` occupies `[004ED22C,004ED248)`, `TGLMaterial.DestroyHandles` occupies `[004EFD18,004EFD27)`, and `TGLCustomSceneObject.DestroyHandle` occupies `[004CD104,004CD11B)`.

The method bodies are preserved from GLScene, with borrowed classes accessing fields of live native objects. The texture constructor confirms offsets of the handle, change set, and size cache; RTTI and the `Texture` getter confirm the field in material. Scene calls are verified via DMT in Delphi and VMT in the native EXE, and context release preserves the proven ancestor address. Full CFG, relocations, and exact replay are verified for all three bodies.

Re-run verification with `python decomp/experiments/glscene-texture-destroy-20261122/verify.py`. Full checkpoint, source-edit check, and behavioral verification remain open; behavioral testing requires releasing an existing handle, handling a textureless material, and recreating the resource in an OpenGL context.
