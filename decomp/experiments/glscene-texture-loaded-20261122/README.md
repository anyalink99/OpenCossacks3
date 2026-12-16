# Loading Material and TextureEx in GLScene

This batch installs 82 indexed Pascal bytes: `TGLTextureEx.Loaded` occupies `[004EE7D8,004EE804)`, `TGLMaterial.Loaded` occupies `[004EF41C,004EF42B)`, and `TGLCustomSceneObject.Loaded` occupies `[004CD0DC,004CD0F3)`.

The collection compiles from original `GLTexture.pas`. Borrowed classes access material and collection fields on live native objects. The material offset is confirmed by the native constructor, and the collection offset and type by proven `GetTextureEx` and RTTI. In the material loader, the getter call is replaced by a field read guarded by `Assigned`, preserving call order and exact native bytes. The inherited load slot, item accessor, and preserved texture-matrix calculation call are also verified.

Re-run verification with `python decomp/experiments/glscene-texture-loaded-20261122/verify.py`. Full checkpoint, source-edit check, and behavioral verification remain open; behavioral testing requires loading a scene object with an empty collection and loading multiple items while recalculating their texture matrices.
