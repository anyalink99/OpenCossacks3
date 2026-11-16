# Original auxiliary VCL source133

This carrier compiles the original Graphics, Controls, Forms, StdCtrls, ComCtrls,
Dialogs, ExtCtrls, Grids, Mask, Buttons, AppEvnts, WinHelpViewer, OleServer, ExtDlgs
and Themes sources. upstream.json pins the unchanged files from the official ISO.
Only ../../experiments/official-vcl-133/api.json is installed. Other methods,
stock DCUs, ASM, resources and startup receive no source credit.

Original full types preserve ABI and ownership. Native objects, VMTs, RTTI,
globals, handles, callbacks and initialization stay native-owned; carrier startup
is not installed. See ../../experiments/official-vcl-133/GUIDE.md for proof,
editing commands, remaining dependencies and pending runtime stages.
