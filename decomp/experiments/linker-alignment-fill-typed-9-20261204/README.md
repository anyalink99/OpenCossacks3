# Alignment fill before type-information records, batch 9 (linker-alignment-fill-typed-9-20261204)

Rule, generator, witness, verify, typed.py and storage adapter of linker-alignment-fill-typed-7-20261204, unchanged
except for the module name and the manifest tag (`alignment_fill_typed9_proof`); inputs-sha256.json is typed-7's pin
set with this directory (hashes of the current tree). Batch 8 is TINFO2's linker-alignment-fill-typed-8-20261204
(installed); this copy continues FILLS2's proposal (wave 13 FILLS3).

Base: main 5f538019d (guarded inventory v6 5610040). `generate.py INV`:
`{"chunks": 5, "fills": 6, "bytes": 16, "native_mismatch": 0, "unrouted": 0}`.
Ranges (end-exclusive): 0x4BF416-0x4BF418, 0x53E8F5-0x53E8F8, 0x55717E-0x557180, 0x75438D-0x754390, 0x836CB9-0x836CBC, 0x836FB1-0x836FB4.
The chunk rows carry `prior_row_sha256`: if main moves before the install, rerun `generate.py` on a fresh inventory
and re-pin.

Proved in the scratch clone C:/Temp/w13-FILLS3 (wave 13 FILLS3, no claim). Full-EXE checkpoint, source-edit and
runtime stages are pending (a fill carries no behaviour).
