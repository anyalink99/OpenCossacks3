# TNT Unicode list and combobox dispatch

This layer installs eight complete Pascal methods from `TntStdCtrls.pas` and
`TntControls.pas` in the pinned TNT carrier. It covers list-box text reads and
writes, string matching, combo-box initialization and drawing, and releasing a
window-procedure trap. It adds 216 indexed bytes and 584 bytes outside the
frozen index.

The virtual and dynamic entries identify native and compiled bodies. The
accepted field getters have checked class widths and pointer offsets. The proof
also verifies the ANSI `SendMessageA` import, the typed parent list-box handler,
the empty UTF-16 literal owned by the RTL intrinsic, and the 4-byte
`InstFreeList` cell used by the retained callback allocator and releaser. All
eight installed bodies replay exactly. These dependencies carry zero new
source credit in this layer.

Run `python decomp/experiments/tnt-list-control-dispatch-20261118/verify.py` to
recompile the carrier and check its full proof. The [editable build instructions](../../recovered/README.md)
cover the full EXE path. Intentional edits and runtime tests of Unicode list
items and window-procedure cleanup remain pending.
