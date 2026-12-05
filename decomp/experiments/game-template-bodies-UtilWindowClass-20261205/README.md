# Source revision: a utility window creator with its window class as an initialized variable

No byte credit. The accepted row 0x577DA8 (round 277, 101 B, `GB00577DA8_G5.CreateUtilWindow`, IDR `_Unit227.sub_00577DA8`) moves into the
revision layer [pascal-game-template-bodies-UtilWindowClass-20261205](../../recovered/pascal-game-template-bodies-UtilWindowClass-20261205/README.md).
The round declared `dep_008F6FCC: TWndClass`; the revision declares the initialized variable UtilWindowClass:
TWndClass = (lpfnWndProc: @DefWindowProc; lpszClassName: 'OSWUtilWindow'; other fields 0/nil) as Classes.pas
declares its UtilWindowClass (identifier not evidenced; value, type and placement proved by the compile, owner decision
Q-DATA9-1). Its hInstance/lpszClassName fields bind through the declared-global spans (Q-DATA11-2). The IG route owns the
eight non-pointer fields (32 B); the two pointer cells (DefWindowProc thunk 0x8F6FD0, class name 0x8F6FF0) stay.
The builder is the FrameRecord revision's (round 315's with the d7-declared-global-spans-v1 addition, COORDINATOR
Q-DATA11-2: declared globals of targets.json get the dep_ span and array-low-bound extents); verify.py is the FrameRecord revision's verifier with COUNT/BYTES
1/101. Purpose: the non-pointer fields (32 B) through an initialized-globals copy with the array-low-bound pairing (Q-DATA12-1).
Behavior and source-edit tests: pending.
