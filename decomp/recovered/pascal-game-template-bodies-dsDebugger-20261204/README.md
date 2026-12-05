# Real unit dsDebugger for two accepted bodies (source revision, no byte credit)

`dsDebugger.pas` declares the debugger registration SetDebugger (0x51B69C, 74 B) and GetDebugger (0x51B6E8, 18 B),
accepted in script-diagnostics-20261116 as `DsDebugger.SetDebugger/GetDebugger`, in their real unit dsDebugger.
Unit evidence: the interface TypeInfo of IDSDebugger (0x51B664, directly before SetDebugger in the same IDR unit
segment _Unit185) carries the unit name `dsDebugger`, spelled with a lower-case d; the accepted layer's unit header
`DsDebugger` emits a different unit-name string, so no compiled TypeInfo matched the native one.

The interface and both routines are the accepted declarations, unchanged except for the unit name. The global
`Debugger` is the native cell 0x902F64 (bound by name in targets.json; the cell itself is not installed). TWatcherView
is the accepted DsLocations view (DsLocations.pas copied unchanged from pascal-script-diagnostics); the native class
of this unit segment is TDSWatcher (IDR), which is outside this description (method parameter types do not reach the
image: IDSDebugger has no method RTTI).

The DPR retains TypeInfo(IDSDebugger) (as the accepted ScriptDiagnosticsProbe.dpr does): in the image the record is
referenced by the FinalizeArray calls of its users 0x51D010/0x51D0C4/0x51D174 (template stubs in another unit),
which are not part of this layer. The harness is not installed.

Eliminated dependency: none new (the bodies had no native call boundary). Remaining: TDSWatcher and the other
dsDebugger routines (0x51B6FC.. in ds-watcher-construction and template layers), the DebugPoint/Enter/Leave bodies
deferred by script-diagnostics. Behavior and source-edit tests: pending.
