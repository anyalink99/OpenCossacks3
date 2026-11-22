# GLScene bodies with anonymous native entries

Nine GLScene routines, 1,355 bytes (1,316 indexed, 39 in handler/epilogue tails up
to the next indexed start). The scanner had deferred them with "Independent native
entry and complete owned interval required": IDR names their native entry only
`sub_XXXXXXXX`, or puts the routine in an anonymous `_unitNN` (after the OSW fork's
`osw`→`gl` rename). The source is the already installed GLScene layers; each case
names its layer folder, native VA and compiled routine in `cases.json`.

`build.py` compiles each layer's pinned sources fresh, picks the recipe in which the
routine sits at the recorded compiled VA, and runs the strict proof: MAP ownership,
D7 frame-aware CFG bounds on both sides, full `prove_body` and exact replay. Calls
into routines that the image only knows as `sub_` entries are declared native
boundaries (the compiled callee is a MAP routine, the native target an indexed entry);
they are listed in `proof.json` with a prefix hash, get no credit and are not
installed.

Look-alike bodies are the risk of this route: the scanner first paired both
`004CFD2C` and `004CFD7C` with `TGLScene.AddLights`. Two guards are checked on every
run: each compiled routine proves at exactly one native VA, and each declared callee
maps to one native target. `004CFD7C` therefore proves as `TGLScene.RemoveLights`
(its callee is `RemoveLight`, not `AddLight`).

Seven further deferrals of the same group have no native index entry and are left
for an ownership proof; five reference unproved globals.

    python decomp/experiments/glscene-unnamed-bodies-20261122/verify.py

Source edits and runtime behavior are pending.
