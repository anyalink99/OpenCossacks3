# TGLFlareGradient Constructor

87 bytes outside the frozen index for `GLLensFlare.TGLFlareGradient.Create(AOwner: TPersistent)` have been integrated into the main project. The constructor forwards `AOwner` to the base object and instantiates two owned `TGLColor` instances. Color cleanup remains in the existing destructor.

A fresh DLL carrier confirmed both `TGLColor.Create` calls and the `TGLUpdateAbleObject.Create` call against already accepted bodies. For `TGLColor.Create`, verification uses the declared 16-byte `GLTexture.clrBlack` and the accepted `TGLColor.Initialize` match from the same compiler profile. Bindings use existing GLScene addresses. The proof records MAP source-line bindings, the VMT slot, full CFG, ABI, and exact constructor replay.

`python decomp/experiments/glscene-flaregradient-constructor-20261122/verify.py` reproduces verification. Edits start in [GLLensFlare.pas](../../recovered/pascal-fast-lens-137/GLLensFlare.pas). After updating the proof, run `python decomp/decomp.py mixed build`, then test gradient creation, initial colors, and destruction. Trial editing through the full EXE and behavioral verification remain pending.
