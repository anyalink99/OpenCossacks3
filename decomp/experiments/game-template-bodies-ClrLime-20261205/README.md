# Source revision: an editor brush constructor with GLScene's clrLime as a typed constant

No byte credit. The accepted row 0x742C94 (round 91, 456 B, `GB00742C94.TV00742C94.Create`, IDR `XEditorBrushes.TXEditorBrush.Create`) moves into the
revision layer [pascal-game-template-bodies-ClrLime-20261205](../../recovered/pascal-game-template-bodies-ClrLime-20261205/README.md).
The round declared `dep_008FCD30: PVec4` (the native imported-data cell 0x8FCD30); the revision reads clrLime:
TVec4 = (0, 1, 0, 1), GLScene GLColor's name for this value, declared in the companion unit GC00742C94 and read through
its imported-data cell (identifier not evidenced in the game, owner decision Q-DATA9-1), as the GLColorVectors revision
does for clrYellow; the native object sits between GLColor's clrRed-valued and clrYellow objects. Native object
0x8F596C (16 B) and its cell 0x8FCD30 (4 B). The other colour cells of the unit stay `dep_<VA>`.
The builder is the FrameRecord revision's (round 315's with the d7-declared-global-spans-v1 addition, COORDINATOR
Q-DATA11-2: declared globals of targets.json get the dep_ span and array-low-bound extents); verify.py is the FrameRecord revision's verifier with COUNT/BYTES
1/456. Purpose: the colour and its cell (20 B) through an initialized-globals copy (cell mode 'both': the object and its imported-data cell).
Behavior and source-edit tests: pending.
