# Delphi rectangle operations and Win32 queries

This layer installs nine Pascal routines for point and rectangle operations,
Win32 window creation and wheel queries, and list-view queries. It accounts for
475 indexed bytes and 121 bytes in three independently established intervals
outside the frozen index. The three intervals have distinct IDR entry labels,
closed CFGs, neighboring entry bounds and verified direct calls from separate
`ComCtrls` methods. The verifier inspects relative references and PE relocations
for entries into those intervals and checks ownership against the manifest and
accepted ledger.

The carrier at `pascal-win32-geometry-and-query/Win32GeometryAndOriginProbe.dpr`
uses the recovered `Types`, `Windows` and `CommCtrl` sources. The installed
queries are `ListView_GetSelectedCount`, which sends `LVM_GETSELECTEDCOUNT`
(`$1032`), and `ListView_GetOrigin`, which sends `LVM_GETORIGIN` (`$1029`)
with a `var TPoint` result. The [VCL consumer proof](../vcl-listview-query-and-images-20261118/README.md)
ties these operations to the selected-count VMT slot and the two `DrawWorkAreas`
calls that read the point coordinates.

`proof-semantic.json` is the active report. `proof.json` preserves the original
byte proof with the two superseded IDR-derived identities. It was produced at
`ee06663d`. Its compatibility carrier and input pins remain available for audit.

The `CreateWindowEx` wrapper uses the native 16-bit FPU control-word cell and
the validated 8087 get/set routines. `HwndMSWheel` refers to five named,
NUL-terminated string spans in read-only memory. The RTL functions, imports and
data remain at their native boundaries and receive zero new source credit.

Run `python decomp/experiments/win32-geometry-and-query-20261118/verify.py` to
recompile and check the MAP, full CFG, import identities, relocation operands
and bytes. Follow the [editable build instructions](../../recovered/README.md)
to build the full EXE after refreshing any affected proofs. The intentional
source-edit demonstration and runtime or UI checks remain pending.
