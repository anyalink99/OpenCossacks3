# VMT header pointers to source-owned class metadata (batch 3: + vmtIntfTable)

Versioned copy of [vmt-header-pointers-2-20261204](../vmt-header-pointers-2-20261204/README.md): the same checks,
producer and replay ([hdr.py](hdr.py), [physical.py](physical.py), [verify.py](verify.py)); module, symbol and chunk
prefixes `C3Hdr32_`, `vmt_header_pointers_32/`.

One extension, decided by the coordinator under the standing owner rule of 2026-12-04 17:00 (extension of an approved
rule, no check weakened; logged in `.local/wave13/BRIEF.md`, 2026-12-04 17:36): the field list also holds
**vmtIntfTable** (System.pas `vmtIntfTable = -72`). The field list is now vmtTypeInfo, vmtClassName, vmtDynamicTable,
vmtMethodTable, vmtFieldTable, vmtIntfTable. Every check applies to the new field exactly as to the others: the cell
belongs to a class of `delphi_metadata.json` whose VMT self cell, class name and parent check, sits at the vmt offset
of the field with a PE HIGHLOW record, and points exactly at the start of an item that the guarded inventory taken
before installation shows owned by an installed source.

| Cell | Field | Class | Target (owned item) | Owner of the target |
| --- | --- | --- | --- | --- |
| 0x8A8CDC | vmtIntfTable | TSynWordWrapPlugin | 0x8A8CB7 interface table (`VMT.TSynWordWrapPlugin@008a8d24.interface_count`) | compiled-typeinfo-tails-20261130 |

1 cell, 4 B. Discovery (wave 13 META12): `python hdr.py --discover INVENTORY_DIR` on the guarded inventory v6 of main
ae6d2f15b (5,606,612; `C:/Temp/integ10/inv-tinfo1`). The other unowned vmtIntfTable cells (TInterfacedObject
0x40127C, TCustomVariantType 0x418C74, TFormDWSDebugger 0x8CA244) point at interface tables that are not owned yet;
they follow those tables.

[excluded-reservations.json](excluded-reservations.json) lists the five cells of the not yet installed batch 2
(vmt-header-pointers-2-20261204: 0x8900E4, 0x8D17B8, 0x8D19A0, 0x8D1B24, 0x8EE0A4), so that the two batches stay
disjoint in either installation order (refresh it with the other actors' active claims at integration).
`python hdr.py INVENTORY_DIR` re-checks that the target is still an owned item start. Relocation records of the cell
stay with their current owner. Full EXE checkpoint, source-edit and runtime stages are pending.

Integration note (INTEG11, wave 13): main moved after the proposal (interface-thunk-witness-2-20261204 installed the
interface table of TInterfacedObject at 0x401255). `hdr.py --discover` on the guarded inventory of main ac3ba9e06
(5,607,573) now selects 2 cells, 8 B: the cell above plus 0x40127C vmtIntfTable of TInterfacedObject -> 0x401255
(`VMT.TInterfacedObject@004012c4.interface_count`, owner interface-thunk-witness-2-20261204). Same rule, no tool
change; recovery-targets.json, selection.json and their two pins regenerated (a batch-boundary shift).
