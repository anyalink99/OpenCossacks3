# Alignment fill before type-information records, batch 12 (linker-alignment-fill-typed-12-20261204)

Rule, generator, witness, verify, typed.py and storage adapter of linker-alignment-fill-typed-11-20261204, unchanged
except for the module name, the manifest tag (`alignment_fill_typed12_proof`) and [typed.py](typed.py): `TYPED_EVIDENCE`
additionally lists compiled-typeinfo-tails-70, installed after typed-11 (same producer family, owner decision Q-EXECB-1); inputs-sha256.json is typed-11's pin
set with this directory (hashes of the current tree). Earlier batches up to typed-11
are installed; wave 13 FILLS3 copy.

Base: main 11579fd2e (guarded inventory v6 5,613,876). `generate.py INV`:
`{"chunks": 4, "fills": 6, "bytes": 10, "native_mismatch": 0, "unrouted": 0}`.
Ranges (end-exclusive): 0x4BF82A-0x4BF82C, 0x4E762A-0x4E762C, 0x72E2F5-0x72E2F8, 0x72E6C3-0x72E6C4, 0x84E547-0x84E548, 0x84E57B-0x84E57C.
The chunk rows carry `prior_row_sha256`: if main moves before the install, rerun `generate.py` on a fresh inventory
and re-pin.

Proved in the scratch clone C:/Temp/w13-FILLS3 (wave 13 FILLS3, no claim). Full-EXE checkpoint, source-edit and
runtime stages are pending (a fill carries no behaviour).
