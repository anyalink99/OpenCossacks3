# Initialized DATA globals, batch 30 (IG27 code + `thunk` binding): UtilWindowClass.lpfnWndProc

Code: [initialized-globals-27-20261207](../initialized-globals-27-20261207/README.md) (IG20 code + `pchar`) unchanged
except names (prefix `initialized_globals_30_01/`, scratch path) and one more pointer binding in [plan.py](plan.py),
`thunk` (`thunk_match`; wave 14 POOL17, COORDINATOR 2026-12-08 "DATA14W blocked cells", cell agreed with DATA14W).
It extends the approved `object` binding (a cell bound to an object that a proved family owns) to an import thunk:

* the native cell is relocated; the compiled value v lies outside the compiled DATA section in an executable
  section and is an import thunk `jmp dword ptr [slot]` (FF 25 slot) whose IAT slot names (DLL, function) in the
  compile's import directory;
* the native target t = [cell] lies in an executable section and is an import thunk of the same (DLL casefolded,
  function) in the native import directory;
* [t, t + 6) is exactly one installed Pascal body of the guarded inventory (`installed_pascal`, va t, size 6).
  Its owner record (va, size, name, module) is kept in the placement
  `[thunk, layer, owner, compiled cell, v, DLL, function]`; verify.py --inventory requires it in the inventory and
  physical.pins requires the module's proof.json to be pinned.

[tests.py](tests.py): 20 tests (13 `thunk`: acceptance, other import, unowned thunk, owner of another size, owner not
at the entry, bytes that are not a thunk, value in compiled DATA, non-executable, unknown compiled slot, same name in
another DLL, inventory reading only 6-byte installed bodies, owner record from a placement; plus IG27's 7 `pchar`).

excluded-reservations.json: `reservations.py` on `recovery.py status` (every active claim but this batch's own,
including POOL17's IG29 claim) plus the five intervals DATA14W keeps (0x8FA71D..0x8FA728, 0x8FBF50, 0x8FC028,
0x8FC5D4, 0x8FCCEC).

Discover (worktree of d76cbab92, guarded inventory C:/Temp/integ15/inv-pack-4, layer cache of compiles keyed by
settings hash; verify recompiles fresh):
`{"targets": 303, "layers_compiled": 179, "pointer_bytes_by_rule": {"thunk": 4}, "objects": 1, "fields": 1, "bytes": 4, "pointers": 4, "layers": 1, "mismatch_bytes": 0}`.

| Object | Cell | Bytes | Layer | Binding |
| --- | --- | ---: | --- | --- |
| UtilWindowClass.lpfnWndProc (`@DefWindowProc`) | 0x8F6FD0 | 4 | pascal-game-template-bodies-UtilWindowClass-20261205 | thunk user32!DefWindowProcA -> 0x40888C (installed `dep_0040888C`, game-template-bodies-166-20261123) |

Claim 7b32ac00 (0x8F6FD0..0x8F6FD4). Install: `verify.py --install --inventory INV`, then `verify.py --inventory INV`,
pm check, register `.local/wave13/POOL17/registration-ig30.py.txt`. Follow-up: its HIGHLOW word (next RELOC round).
Pending: source-edit/runtime stages; full-EXE checkpoint (integrator).

verify.py (batch 30 change): the replay with the full guarded inventory may lack only `pchar` bindings of cells that
this batch does not select (a `pchar` binding requires that no owner covers the literal, which recorded owners
cannot express; lpszClassName 0x8F6FF0 is owned by batch 27 and its literal by compiled-literal-pools-11 now); every
other binding, every recorded placement and the paired objects must be identical, as before.
