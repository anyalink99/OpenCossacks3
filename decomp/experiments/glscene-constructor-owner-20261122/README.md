# TGLDamping Constructor

53 bytes of `TGLDamping.Create(aOwner: TPersistent)` have been recovered. Verification matches the source method against the native VMT slot. Rebuilding `TGLUpdateAbleObject.Create` confirms the exact binding of the inherited call. Instance allocation, the native VMT, and the remaining object methods follow existing Delphi rules and GLScene boundaries.

`python decomp/experiments/glscene-constructor-owner-20261122/verify.py` recompiles the source fresh and checks MAP, boundaries, full reachability, and address operands. Constructor edits start in [GLBehaviours.pas](../../recovered/pascal-glscene-behaviours-156/GLBehaviours.pas). After refreshing the proof, run `python decomp/decomp.py mixed build`. Trial editing through the full EXE and GLScene behavioral testing remain pending.

`TGLFlareGradient`'s constructor still has an unconfirmed link to `004E9988`; `TVertexList.Create` remains queued.
