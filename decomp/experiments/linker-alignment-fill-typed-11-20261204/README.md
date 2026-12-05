# Alignment fill before type-information records, batch 11 (linker-alignment-fill-typed-11-20261204)

Rule, generator, witness, verify, typed.py and storage adapter of linker-alignment-fill-typed-10-20261204, unchanged
except for the module name, the manifest tag (`alignment_fill_typed11_proof`) and [typed.py](typed.py): `TYPED_EVIDENCE`
additionally lists compiled-typeinfo-tails-55 and class-typeinfo-counts-4, installed after typed-10 (same producer
families, owner decision Q-EXECB-1); inputs-sha256.json is typed-10's pin
set with this directory (hashes of the current tree). Earlier batches up to typed-10
are installed; wave 13 FILLS3 copy.

Base: main 7abb24daa (guarded inventory v6 5,612,374). `generate.py INV`:
`{"chunks": 3, "fills": 3, "bytes": 5, "native_mismatch": 0, "unrouted": 0}`.
Ranges (end-exclusive): 0x55C1A7-0x55C1A8, 0x769967-0x769968, 0x89B1E1-0x89B1E4.
The chunk rows carry `prior_row_sha256`: if main moves before the install, rerun `generate.py` on a fresh inventory
and re-pin.

Proved in the scratch clone C:/Temp/w13-FILLS3 (wave 13 FILLS3, no claim). Full-EXE checkpoint, source-edit and
runtime stages are pending (a fill carries no behaviour).
