# Delphi 7 Collection and Event Constructors

Five constructors from [Contnrs.pas](../../recovered/pascal-stock-support-20261120/Contnrs.pas)
and [SyncObjs.pas](../../recovered/pascal-stock-support-20261120/SyncObjs.pas)
contribute 341 source bytes to the main build. [Proof](proof.json)
records fresh Delphi bodies, MAP lines, CFGs, and exact replay.

- Two `TObjectList.Create` overloads configure item ownership: default owns
  objects, while the `AOwnsObjects` overload stores the passed flag.
- `TOrderedList.Create` creates the collection's owned `TList`. Verification
  confirmed name, VMT, and class-pointer relocation; the list destructor keeps
  its previously established binding.
- `TEvent.Create` creates a Win32 event handle with the supplied attributes,
  reset mode, initial state, and name. `TSimpleEvent.Create` creates an unnamed
  manual-reset event initially unsignaled. Handle ownership closes through the
  existing `THandleObject.Destroy` path.

Carrier [RTLConstructors.dpr](../../recovered/pascal-rtl-constructors-20261120/RTLConstructors.dpr)
keeps all five bodies reachable during DLL build; carrier entry points remain
outside the game image.

```powershell
python tools/recovery.py run --claim CLAIM -- PATH_TO_CORE_PYTHON decomp/experiments/rtl-container-event-constructors-20261120/verify.py
```

`--work NEW_DIRECTORY` saves DLL and MAP outputs. After editing Pascal, build
the [full EXE](../../recovered/README.md). In an isolated environment, test
item deletion for both `AOwnsObjects` values, manual and automatic event reset,
state transitions, and handle closing. These scenarios and full checkpoint remain pending.
