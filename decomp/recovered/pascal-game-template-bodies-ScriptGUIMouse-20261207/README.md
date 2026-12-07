# ScriptGUI mouse handlers (source revision, no byte credit)

`ScriptGUI.pas` holds two accepted script-values-61 routines of the generated unit ScriptGUI (pascal-script-values):
GUIElementInternalMouseMove (0x67CA44, 92 B) and GUIInternalMouseEnter (0x67CAA4, 80 B), bodies unchanged except that
the shift state passed to the element's mouse handlers (virtual slot 0x124; the routine 0x86AA58) is the empty set
literal `[]` of Classes.TShiftState instead of the uninstalled data stand-ins NativeData_0067CAA0_Byte /
NativeData_0067CAF4_Byte (initial value $53): the compile emits that one-byte set as each routine's literal pool
(0x67CAA0 and 0x67CAF4, native 00 00 00 00). `ValueViews.pas` and `ValueNative.pas` are copies of the accepted
declarations these routines use (three field views, four retained native boundaries, the slot-0x124 dispatch view,
two owner keepers); the shift-state parameter is TShiftState (before: Byte). Coordinator decision 2026-12-07 (LIT15
COORD (b)): template-builder revision, helper symbols bound in targets.json. Eliminated dependencies: the two data
stand-ins. Remaining boundaries: 0x705944, 0x7061C8, 0x710248, 0x86AA58 and the handler's virtual slot. Behavior and
source-edit tests: pending.
