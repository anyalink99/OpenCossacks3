# GLScene Image Constructors

This batch covers `TGLBlankImage.Create` and `TGLFloatDataImage.Create`. Both forward `AOwner` to the already installed `TGLTextureImage.Create` and initialize width and height to 256. Allocation and cleanup order are governed by existing GLScene methods.

Verification recompiles both source carriers fresh and checks MAP lines, class VMT, ABI, full CFG, and exact byte-for-byte replay for each. The already proven base constructor is re-verified in each carrier as a dependency. The batch adds 134 bytes outside the frozen index.

`python decomp/experiments/glscene-texture-image-subclasses-20261122/verify.py` reproduces verification. Sources live in [GLTexture.pas for TGLBlankImage](../../recovered/pascal-glscene-scene/091-GLScene/GLTexture.pas) and [GLTexture.pas for TGLFloatDataImage](../../recovered/pascal-glscene-scene/1000714-GLScene/GLTexture.pas). After editing and refreshing the proof, build the EXE with `python decomp/decomp.py mixed build` and verify initial dimensions of both types. Trial editing through the full EXE and in-game execution remain pending.
