# Original VCL source ExtCtrls grid/mask extension130

The original Delphi7 Graphics, Controls, Forms, StdCtrls, ComCtrls, Dialogs, ExtCtrls, Grids and Mask
sources compile together with their complete public/private class declarations.
`upstream.json` pins each unchanged original source against the official ISO.
Only the exact selected inventory in `../../experiments/official-vcl-130/api.json`
is installed by the official-vcl-130 layer. Other emitted methods, upstream ASM,
empty methods, stock DCUs, unit startup and resources receive no source credit.

Selected methods retain the original native objects, VMTs, RTTI, global cells,
Win32 handles, managed strings, GUI thread, resource and initialization ownership.
Carrier objects and initialization are never installed. Complete source types
preserve register/stack arguments, hidden results and virtual offsets. These are
native GUI methods, not permission to allocate or destroy partial borrowed views.
Existing accepted Pascal callees remain installed at their explicit native VAs;
unselected routines and runtime/data services remain named native boundaries.

Run `python decomp/experiments/official-vcl-130/verify.py` for a fresh Pascal/DCU,
DLL, MAP, whole CFG, strict relocation/ABI proof, replay and ownership check.
Local archives retain generated build outputs. See `../../experiments/official-vcl-130/GUIDE.md` for the supported
editing path, remaining dependencies and unexecuted runtime stages.
