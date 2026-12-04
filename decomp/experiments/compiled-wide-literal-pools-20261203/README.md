# Compiled WideString literal pool and init table: TntDialogs.ButtonNames

Owner decision 2026-12-03 22:38 (wave 13, Q-EXECB-4): DATA7 Q2 (typed constants: DATA cell + CODE literal from one
declaring-layer compile) **extended to WideString typed constants**. Declaring unit: TNT Unicode Controls'
TntDialogs.pas, `ButtonNames: array[TMsgDlgBtn] of WideString = ('Yes', 'No', 'OK', 'Cancel', 'Abort', 'Retry',
'Ignore', 'All', 'NoToAll', 'YesToAll', 'Help')`. Declaring layer: the installed source revision
[tnt-dialogs-lifecycle-20261203](../tnt-dialogs-lifecycle-20261203/README.md) (install it first), whose initializer
and finalizer are the only readers of this data.

[derive.py](derive.py): a fresh compile of that layer (its build.py) yields, in the TntDialogs CODE module,
* the 11 WideString literals (length dword, UTF-16 text, NUL word, fill) before the finalizer: 0x8DFC48, 180 B;
* the InitWideStrings table before the initializer; its count dword is owned already, the 11 entries
  (variable, literal) are 0x8DFD48, 88 B, with native addresses from the installed finalizer's pinned array operand
  and from the literal piece's layout.
Values come from the compile only; native bytes are compared. Emission through the SHA-pinned editor-type-declarations
emitter as compiled-literal-pools-4 (chunk prefix `compiled_wide_literal_pools_31/`). The ButtonNames DATA array
(0x8FB920, 44 B, nil at load) is bound by the finalizer's patch to the MAP object and is owned by an
initialized-globals batch (IG9 route), not here.
Pending: source-edit and runtime stages; full-EXE checkpoint (integrator).
