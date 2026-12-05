# Alignment fill before type-information records, batch 10 (linker-alignment-fill-typed-10-20261204)

Rule, generator, witness, verify, typed.py and storage adapter of linker-alignment-fill-typed-7-20261204, unchanged
except for the module name, the manifest tag (`alignment_fill_typed10_proof`) and [typed.py](typed.py): `TYPED_EVIDENCE`
additionally lists six TypeInfo producers installed after typed-7 - the three TINFO/TINFO2 producers of typed-8
(class-propdata-witness, method-typeinfo-tails-2, enum-subrange-typeinfo) and compiled-typeinfo-tails-49, -66 and
class-typeinfo-counts-3 (same producer families, owner decision Q-EXECB-1; gaps found by MAP's fill diagnosis F1). No
generate.py scope filter (unlike typed-8). inputs-sha256.json is typed-7's pin
set with this directory (hashes of the current tree). Earlier batches up to typed-9
are installed; wave 13 FILLS3 copy.

Base: main 339d417e3 (guarded inventory v6 5,611,364). `generate.py INV`:
`{"chunks": 11, "fills": 27, "bytes": 50, "native_mismatch": 0, "unrouted": 0}`.
Ranges (end-exclusive): 0x4F4F8E-0x4F4F90, 0x512BB3-0x512BB4, 0x53E8CF-0x53E8D0, 0x584553-0x584554, 0x58FAE6-0x58FAE8, 0x59775F-0x597760, 0x597785-0x597788, 0x5977AD-0x5977B0, 0x5977D5-0x5977D8, 0x706B62-0x706B64, 0x70CDCB-0x70CDCC, 0x70CE79-0x70CE7C, 0x70CF29-0x70CF2C, 0x70CFD9-0x70CFDC, 0x70D089-0x70D08C, 0x70D139-0x70D13C, 0x70D8AF-0x70D8B0, 0x729175-0x729178, 0x7291A2-0x7291A4, 0x72D677-0x72D678, 0x74907B-0x74907C, 0x80A5CB-0x80A5CC, 0x80A5EB-0x80A5EC, 0x80A60B-0x80A60C, 0x80A62B-0x80A62C, 0x81ED8F-0x81ED90, 0x8375C2-0x8375C4.
The chunk rows carry `prior_row_sha256`: if main moves before the install, rerun `generate.py` on a fresh inventory
and re-pin.

Proved in the scratch clone C:/Temp/w13-FILLS3 (wave 13 FILLS3, no claim). Full-EXE checkpoint, source-edit and
runtime stages are pending (a fill carries no behaviour).
