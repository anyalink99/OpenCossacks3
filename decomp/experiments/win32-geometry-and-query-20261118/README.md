# Delphi rectangle operations and Win32 queries

This layer installs nine Pascal routines for point and rectangle operations,
Win32 window creation and wheel queries, and list-view queries. It accounts for
475 indexed bytes and 121 bytes in three independently established intervals
outside the frozen index. The three intervals have distinct IDR entry labels,
closed CFGs, neighboring entry bounds and verified direct calls from separate
`ComCtrls` methods. The verifier inspects relative references and PE relocations
for entries into those intervals and checks ownership against the manifest and
accepted ledger.

The carrier at `pascal-win32-geometry-and-query/Win32GeometryAndQueryProbe.dpr`
reuses the recovered `Types`, `Windows` and `CommCtrl` sources. The small
`ListViewQueryCompatibility` unit preserves two message operands confirmed by
native callers. `GetHoverTime` sends `LVM_GETSELECTEDCOUNT` (`$1032`) and the
`GetBoundingRect` caller reaches the wrapper that sends `LVM_GETORIGIN` (`$1029`).
The latter retains the original `var TRect` signature and passes the same
pointer. Both reproduce the baseline message protocol.

The `CreateWindowEx` wrapper uses the native 16-bit FPU control-word cell and
the validated 8087 get/set routines. `HwndMSWheel` refers to five named,
NUL-terminated string spans in read-only memory. The RTL functions, imports and
data remain at their native boundaries and receive zero new source credit.

Run `python decomp/experiments/win32-geometry-and-query-20261118/verify.py` to
recompile and check the MAP, full CFG, import identities, relocation operands
and bytes. Follow the [editable build instructions](../../recovered/README.md)
to build the full EXE after refreshing any affected proofs. The intentional
source-edit demonstration and runtime or UI checks remain pending.
