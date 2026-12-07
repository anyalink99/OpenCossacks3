# Source revision: the IDSDebugger implementations of TFormDWSDebugger in their real unit frmDWSDebugger

No byte credit. Three accepted rows move into a revision layer whose unit is the real frmDWSDebugger (see
[the unit README](../../recovered/pascal-game-template-bodies-frmDWSDebugger-20261207/README.md)):

| VA | Bytes | Revised layer | Old symbol | New symbol |
| --- | ---: | --- | --- | --- |
| 0x8CC754 | 63 | game-template-bodies-151-20261123 | GB008CC754.TX.sub_008CC754 | frmDWSDebugger.TFormDWSDebugger.LeaveProgram |
| 0x8CC794 | 518 | game-template-bodies-73-20261123 | GB008CC794.TX.sub_008CC794 | frmDWSDebugger.TFormDWSDebugger.SourcePoint |
| 0x8CC9F4 | 23 | game-template-bodies-37-20261123 | GB008CC9F4.TV008CC9F4.sub_008CC9F4 | frmDWSDebugger.TFormDWSDebugger.EnterProgram |

The builder is THUNK15's OSWPersistentClasses revision builder with the names changed; verify.py with COUNT/BYTES
3/604. Bindings (targets.json): TToolButton.SetDown, TWatcherView.ProgramObject 0x51B760, TProgramView.RootProgram
0x51D710, SynEdit's SetCaretX/SetCaretY/SetTopLine, the state flag 0x864A80, Application's cell, the form's methods
0x8CAA5C/0x8CB2E4/0x8CB844. Dry build: 3 fn / 604 B full_pascal_exact. Behavior and source-edit tests: pending.
