# Source revision: TGLContextManager.DestroyingContextBy in its real unit OSWContext

No byte credit. The accepted row 0x4C1E34 (176 B, `C3GLContext.TGLContextManager.DestroyingContextBy` of the
pascal-opengl layer, module opengl-loader-57) moves into one revision layer whose unit is the real OSWContext (the
fork's GLContext) with its classes in native order, as TOSWContextManager.DestroyingContextBy (see
[the unit README](../../recovered/pascal-game-template-bodies-OSWContext-20261205/README.md)). The builder is round
315's (as in the XProgressBar revision) with the names changed; verify.py is that revision's with COUNT/BYTES 1/176.
The pascal-opengl layer keeps its other rows (a partial revision).

Purpose: the body's SetLength references the manager's notification array, which this compile emits as `.91` with
the unit OSWContext, as the native record 0x4BF830 (the C3 compile names it `.71` of C3GLContext). A
compiled-typeinfo-tails batch then owns the record (36 B with its self cell).

Bindings (targets.json): Lock 0x4C1C4C and UnLock 0x4C1C58 by name; the System helpers by name; `.91` by
d7-typeinfo-objects-v3; the finally runtime by address.

Owner/coordinator decisions used: B3 (the fork's names), Q-META6-1 A (type stubs), Q-ANONL-2 (COORDINATOR: the four
C3 classes the game does not link keep their places for the numbering). Behavior and source-edit tests: pending.
