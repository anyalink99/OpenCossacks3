# Resourcestring import cells read by one game reader (linked-resource-descriptors-4-20261208)

Extension of [linked-resource-descriptors-20261128](../linked-resource-descriptors-20261128/README.md)'s import cells
(COORDINATOR 2026-12-08, DATA14W blocked cells, wave 14 POOL17). Version 1 owned the DATA import cell of a
descriptor only when the game and the editor both had one. Here a game reader is enough when it is the only reader in
the build and reads the cell as a resourcestring record pointer ([rule.py](rule.py)):

* exactly one 4-aligned DATA cell C is relocated and holds the descriptor address (an unrelocated dword does not count;
  two cells are refused as ambiguous);
* exactly one relocated reference to C exists in the image, in CODE, the operand of `mov eax, [C]` (A1 C);
* that instruction lies in one installed, accepted Pascal body whose link proof pins the operand
  (`pinned_symbol_binding`, image_memory, width 4, native_target C);
* the next instruction is `call System.LoadResString` (the installed accepted body named LoadResString), so the
  cell's value is the PResStringRec argument; any other use is a reader of another type.

Descriptors: the records of [version 2](../linked-resource-descriptors-2-20261204/README.md) and the version-1 records
whose import cell version 1 left unbound. Emission: one appended fixed-address DATA chunk row per run of cells
(`dd <descriptor>`, placed by version 1's append_chunks.py, SHA-pinned, prefix `resource_import_cells_4/chunk_`). The
relocation words stay with the .reloc families (next RELOC round).

[tests.py](tests.py): 10 tests on a synthetic image of the native pattern (acceptance; no reader; a reader of another
type (`mov eax, [eax]` after the load); a call of another routine; an unrelocated cell; a second cell; a second
reference; another instruction (`push [C]`); a reader outside the installed bodies; an unpinned reader).

Discover (worktree of d76cbab92, inventory C:/Temp/integ15/inv-pack-4): 1 cell, 4 B; refused: no_import_cell 68,
several_import_cells 65, reader_not_mov_eax 39, several_references 3.

| Cell | Descriptor | Reader |
| --- | --- | --- |
| 0x8FC90C | 0x8A2D94 SynEditStrConst.SYNS_AttrSpace (65130, version 2) | SynHighlighterPas.TSynPasSyn.Create 0x8BF3F1 `mov eax, [0x8FC90C]`; `call 0x407AE0` (LoadResString) |

Claim f78e1a6d (0x8FC90C..0x8FC910). Install: `verify.py --install`, `verify.py`, `discover.py --check`, pm check,
register `.local/wave13/POOL17/registration-lrd4.py.txt`. Pending: source-edit/runtime stages; full-EXE checkpoint.
