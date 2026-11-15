# ExtCtrls source extension127

This batch installs 16 complete bodies / 1355 new indexed bytes,
plus 0 independently owned bytes outside the fixed index.

The exact inventory in decomp/experiments/official-vcl-127/api.json is installed
from the original full Delphi7 sources in pascal-vcl-127. ExtCtrls is compiled
alongside Graphics, Controls, Forms, StdCtrls, ComCtrls and Dialogs with complete
class declarations. Its selected image/panel/timer/control methods remain part of
the original native GUI lifetime; this is a source increment, not completed VCL.

All pointer/managed-data ownership, register/stack ABI, virtual slots and record
widths retain the original source definitions. Native VMTs, resources, globals,
initialization, timers, callback dispatch and unselected helpers remain explicit
boundaries. Already accepted Pascal callees keep their installed native symbols
without repeated credit. The carrier does not allocate runtime replacement state.

Fresh proof: python decomp/experiments/official-vcl-127/verify.py.
For an edit, copy the recovered project, change a selected Pascal method and run
python decomp/decomp.py mixed build --project PROJECT --allow-changes.
Fixed slots require unchanged ABI and admissible body shape/size. Demonstrate the
intended GUI behavior in an owned asset/process/window context before claiming it
verified. Source edits, natural timer/image/panel interactions and rendering remain
pending here. Parent owns the aggregate whole-EXE comparison.

Next steps are independent closure of remaining native data and helpers, followed
by useful source edits and lifetime/GUI behavior demonstrations. Coverage alone
does not eliminate dependence on native initialization or the original image.
