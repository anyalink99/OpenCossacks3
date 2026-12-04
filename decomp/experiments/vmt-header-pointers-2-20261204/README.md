# VMT header pointers to source-owned class metadata (batch 2)

Versioned copy of [vmt-header-pointers-20261128](../vmt-header-pointers-20261128/README.md): the same rule, checks,
producer and replay ([hdr.py](hdr.py), [physical.py](physical.py), [verify.py](verify.py)); only the module, symbol and
chunk prefixes differ (`C3Hdr31_`, chunk prefix `vmt_header_pointers_31/`). No rule or check changed; the field list
is still vmtTypeInfo, vmtClassName, vmtDynamicTable, vmtMethodTable, vmtFieldTable.

Each selected cell belongs to a class of `delphi_metadata.json` whose VMT self cell, class name and parent check, sits
at the vmt offset of one of the five fields with a PE HIGHLOW record, and points exactly at the start of an item that
the guarded inventory taken before installation shows owned by an installed source. The targets below became owned
after batch 1 (2026-11-28):

| Cell | Field | Class | Target (owned item) | Owner of the target |
| --- | --- | --- | --- | --- |
| 0x8900E4 | vmtClassName | TOSWUpdateAbleObject | 0x89012C class name | class-metadata-witness-5-20261201 |
| 0x8D17B8 | vmtTypeInfo | TXBaseVideoPlayer | 0x8D1864 TypeInfo | class-metadata-witness-9-20261203 |
| 0x8D19A0 | vmtTypeInfo | TXVideoPlayer | 0x8D1A80 TypeInfo | class-metadata-witness-9-20261203 |
| 0x8D1B24 | vmtTypeInfo | TXVideoPlayList | 0x8D1BA8 TypeInfo | class-metadata-witness-9-20261203 |
| 0x8EE0A4 | vmtTypeInfo | TMainForm | 0x8EE380 TypeInfo | class-metadata-witness-6-20261202 |

5 cells, 20 B. Discovery (wave 13 META11): `python hdr.py --discover C:/Temp/integ10/inv-m10` on the guarded inventory
v6 of main 082211925 (5,605,743). `python hdr.py INVENTORY_DIR` re-checks that every target is still an owned item
start. [excluded-reservations.json](excluded-reservations.json) is empty (refresh it with the other actors' active
claims at integration). Relocation records of these cells stay with their current owner. Full EXE checkpoint,
source-edit and runtime stages are pending.
