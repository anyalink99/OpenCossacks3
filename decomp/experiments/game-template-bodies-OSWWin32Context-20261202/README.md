# Source revision: TOSWWin32Context's attribute clear routines in their real unit OSWWin32Context

No byte credit. The accepted rows 0x578038, 0x578154 and 0x578178 (round 162, 36 B each) move into one revision
layer whose unit is the real OSWWin32Context with its first class TOSWWin32Context and that class's parent TOSWContext
(see [the unit README](../../recovered/pascal-game-template-bodies-OSWWin32Context-20261202/README.md)). The builder
is round 162's with the names changed; verify.py is the RealUnits revision's with COUNT/BYTES 3/108.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.2` (0x577A10, array of Integer),
`.3` (0x577A38, array of Single) and `.4` (0x577A60, array of Integer) with the native names and unit, which
compiled-typeinfo-tails-7-20261202 then owns through the bodies' patches. Round 162's templates declare one class
per body (units GB00578038, GB00578154, GB00578178A) and compile `.2` under those unit names.

Owner decisions used: V5 of 2026-12-02 (second round) for TOSWWin32Context's field at 0x44, which no native code
reads or writes (a layout-only Integer); B3 for TOSWContext as the fork's GLScene TGLContext; B2 for its FManager
(a TOSWContextManager typed as TObject).
