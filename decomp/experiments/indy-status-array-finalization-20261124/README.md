# Finalizing the Indy Status Array

[IdComponent.pas](../../recovered/pascal-network-indy-20261115/IdComponent.pas) declares the `IdStati` array of nine Delphi strings, which the initializer populates with resource strings. On unit finalization, compiler-generated code calls `System.@FinalizeArray` with the array address, `String` type, and count 9. Comments in the `finalization` section refer to the separate `GStackCriticalSection` object.

[Verification](verify.py) compiles the pinned Indy sources, locates the finalizer via the paired addresses in the Delphi startup table, and links it to the [accepted initializer](../delphi-unit-import-tables-20261121/README.md). Across DLL and EXE, all nine strings in order, the unit state counter, RTTI, and the full control-flow graph with its `finally` handler are verified. Range `005B13BC..005B1401` holds 69 bytes ending before the alignment padding of the next procedure. Only the finalizer body is credited.

```powershell
python tools/recovery.py run --claim CLAIM --batch decomp/experiments/indy-status-array-finalization-20261124/cases.json -- python decomp/experiments/validation-catalog-122/compiler_paths.py decomp/experiments/indy-status-array-finalization-20261124/verify.py
```

In a [separate trial DLL](check_source_edit.py), a tenth status was added, causing both compiled element-count constants to increase from 9 to 10. To reproduce, run the same guarded command with `check_source_edit.py` in place of `verify.py`.

Addresses of the resource loader, string RTTI, and `System` routines remain dependencies. To edit a status, modify the Indy source declarations, build the [full EXE](../../recovered/README.md), and test receiving notifications and program shutdown. In-game edit testing remains pending.


Auditing `opaque.bin` reads against the current manifest leaves a separate candidate: 76 bytes of the `IdComponent` import table at `005B1370` and 36 bytes of initial `IdStati` slots at `008F78F8`. The six tables from the initialization report (`Menus`, `IdComponent`, `Buttons`, `Dialogs`, `ExtCtrls`, and `Forms`) together occupy 928 still-read bytes. Installing them separately will require independent field bindings, ownership checks, and template byte inversion. Only the executable finalizer is counted in this increment.
