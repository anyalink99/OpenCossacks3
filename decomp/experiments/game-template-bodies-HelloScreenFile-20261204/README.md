# Source revision: the hello-screen constructor with its picture file name under a descriptive name

No byte credit. The accepted row 0x8D34FC (round 269, 492 B, `GB008D34FC_G3.TFormHelloScreen.Create`, hand-written)
moves into the revision layer
[pascal-game-template-bodies-HelloScreenFile-20261204](../../recovered/pascal-game-template-bodies-HelloScreenFile-20261204/README.md)
whose unit is frmHelloScreen (evidenced by PACKAGEINFO and the IDR names). The round already declared the initialized
AnsiString `dep_008FB918 = '.\data\images\helloscreen.bmp'`; the revision names it HelloScreenFileName (owner decision
Q-DATA9-1: identifier not evidenced - value, type and placement proved by the compile). The builder is round 269's
with the names changed (round 315's refuses this except-combo body); verify.py is the FastcodeVendor revision's
verifier with COUNT/BYTES 1/492. Purpose: the AnsiString pair route (initialized-globals-14 + compiled-literal-pools-7).
Behavior and source-edit tests: pending.
