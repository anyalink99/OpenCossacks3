# Real unit XStateMachine for one template body (source revision, no byte credit)

`XStateMachine.pas` declares the record TXStateMachineStackItem (TypeInfo 0x8622B4: size 0x0C, AnsiStrings at 0 and
4, a byte set at 8) and the real class TXStateMachineStack (VMT 0x862360, size 0x0C, parent TObject, InitTable: the
dynamic array at 4) with its complete field layout, and implements one accepted body: TXStateMachineStack.sub_00865458
(0x865458; it updates the value of a named item or appends a new item). The find routine it calls (0x865338) stays
native and is declared as a `dep_<VA>` boundary, as in every template round. Field and method names are the
template's `F<offset>`/`sub_<VA>` names; they do not reach the image (the class has no class TypeInfo).

Unit evidence: the anonymous dynamic array `.2` (0x8622EC) names the unit XStateMachine in its DynUnitName and is
the InitTable field type of TXStateMachineStack; IDR puts TXStateMachineStack.Create/Destroy and 0x865458 into the
same unit segment (`_Unit323`). The field at 8 is the stack's parser object (Create clears it, Destroy frees it through
0x866140; the C3 save view names it `Parser`); its class is not declared here, so the field is typed as its nearest
declarable ancestor TObject (owner decision B2, 2026-12-02).

The field at 4 is the source of the unit's anonymous TypeInfo `.2` (the native ordinal: the record and the class are
the unit's first declarations).

Eliminated dependency: the borrowed view `GB00865458.TX` for this body. Remaining: the other methods of
TXStateMachineStack live in other template layers with their own views (rounds 12, 40, 89, 131, 136, 140, 142, 90 and
the C3 save views); the unit's other classes (TXArgInfo, TXStateMachineArgs, TXStateMachine) are not declared here.
Behavior and source-edit tests: pending.
