# Alignment fill before type-information records (linker-alignment-fill-typed-7-20261204)

Rule, generator, witness, verify and storage adapter of linker-alignment-fill-typed-6-20261204, unchanged except for the
module name, the manifest tag (`alignment_fill_typed7_proof`) and [typed.py](typed.py): `TYPED_EVIDENCE` additionally
lists the compiled-typeinfo-tails batches 44, 45 and 46 installed after typed-6 (same producer family, owner decision
Q-EXECB-1; 43 does not exist, 47/48 were absorbed by 46). Their records open with the same PPTypeInfo self cell and
the typed-3 witness (fresh DCC32: code fill before every type-information record) applies unchanged.

Base: main 082211925 (guarded inventory v6 5,605,743, INTEG10 inv-m10). `generate.py INV`:
`{"chunks": 4, "fills": 8, "bytes": 17, "native_mismatch": 0, "unrouted": 35}` (also identical on 3b78b3e4e).
Ranges (end-exclusive): 0x4BDE5F-0x4BDE60, 0x4BEE81-0x4BEE84, 0x54177F-0x541780, 0x5417B1-0x5417B4,
0x5417D7-0x5417D8, 0x57F21E-0x57F220, 0x57F245-0x57F248, 0x764B4D-0x764B50.

Proved in the scratch clone C:/Temp/w13-EXECD (wave 13 EXECD, no claim): verify.py --install, verify.py and the
project manifest check passed. Full-EXE checkpoint, source-edit and runtime stages are pending (a fill carries no
behaviour).
