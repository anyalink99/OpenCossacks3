# Published-field class tables: pointer and count (class-reflection-tables version 2, wave 13 PROP)

Follow-up of [class-reflection-tables-20261124](../class-reflection-tables-20261124/README.md), which serializes the
published-field tables of the form classes (field count, each field's offset, class index and name, each class-table
cell) but leaves two words per table to the native image: the **class-table pointer** (field table + 2) and the
**class-table count** (first word of the class table). This batch derives both from what that family already owns and
from its class catalogue ([declare.py](declare.py)); the emitter, producer, adapter and NASM replay are the accepted
editor-type-declarations ones (as in class-typeinfo-counts-2..4), chunk prefix `class_reflection_tables_2/`.

* count = number of distinct component classes of the published fields (the catalogue's `TypeIndex(n)` values, required
  to be exactly 0..n-1);
* pointer = address of the class's own ClassName ShortString (an accepted row) + 1 + its length.

A class is selected only when the accepted family owns its field count, every field entry, its class name and every
class-table cell (so the class table has no other unowned word). Compiler oracle (verify.py `oracle()`): the pinned
DCC32 compiles TProbeForm = class(TComponent) with published fields A: TProbeChild; B: TComponent; C: TProbeChild; the
field table holds indices 0, 1, 0, its class-table pointer is relocated and addresses the word right after the
ClassName string, and the class table holds count 2 and the references TProbeChild, TComponent (first-use order).
Native consistency: all 15 game classes with a field table follow both rules.

Extends the accepted family's own rules (its compiler fixture already checks the class-table count of its probe); no
check removed, bytes compared to native (COORDINATOR item Q-PROP-3).

## Selection (inventory C:/Temp/integ11/inv-pack-C): 28 words, 84 B (14 pointers 56 B, 14 counts 28 B)

TMemoEditor 5, TAIXVarsEditor 5, TFrmScriptFields 3, TAIXArgsEditor 3, TFormStateMachines 6, TAIXEditor 21,
TFormScriptEvaluate 11, TFormDWSDebugger 10, TFormDbgCtrl 4, TfrmDebug 4, TFormHelloScreen 1, TProgressForm 1,
TFormConfig 10, TMainForm 1 (class-table counts). TXDebugLinesManager is not selected (its field table is not owned).
0 mismatches.

## Commands

```
python decomp/experiments/class-reflection-tables-2-20261205/discover.py INVENTORY_DIR [--check]
python decomp/experiments/class-reflection-tables-2-20261205/tests.py        # 6 tests, no compiler
python decomp/experiments/class-reflection-tables-2-20261205/verify.py [--install]
```

The relocation records of the pointer cells stay with the RELOC families. Full EXE checkpoint, source-edit and runtime
stages are pending.
