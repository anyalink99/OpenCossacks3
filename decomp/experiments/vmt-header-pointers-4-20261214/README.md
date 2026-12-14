# VMT header pointers to source-owned class metadata (batch 4: remaining vmtIntfTable cells)

Versioned copy of [vmt-header-pointers-3-20261204](../vmt-header-pointers-3-20261204/README.md): the same checks,
producer and replay ([hdr.py](hdr.py), [physical.py](physical.py), [verify.py](verify.py)); module, symbol and chunk
prefixes `C3Hdr33_`, `vmt_header_pointers_33/`.

No rule change. Discovered on guarded inventory v10 of main `d69003f07` (`5,619,353`):

| Cell | Field | Class | Target (owned item) | Owner of the target |
| --- | --- | --- | --- | --- |
| 0x418C74 | vmtIntfTable | TCustomVariantType | 0x418C4E (`VMT.TCustomVariantType@00418cbc.interface_count`) | interface-thunk-witness-3-20261204 |
| 0x8CA244 | vmtIntfTable | TFormDWSDebugger | 0x8CA21F (`VMT.TFormDWSDebugger@008ca28c.interface_count`) | compiled-typeinfo-vmt-interfaces-2-20261207 |

2 cells, 8 B. Full EXE checkpoint, source-edit and runtime stages are pending.
