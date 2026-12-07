# Alignment fill before type-information records, batch 15 (linker-alignment-fill-typed-15-20261207)

Rule, generator, witness, verify, typed.py and storage adapter of linker-alignment-fill-typed-14-20261206, unchanged
except for the module name, the manifest tag (`alignment_fill_typed15_proof`) and [typed.py](typed.py): `TYPED_EVIDENCE`
additionally lists compiled-typeinfo-tails-75, -76 and -77, installed after typed-14 (same producer family, owner
decision Q-EXECB-1); inputs-sha256.json is typed-14's pin set with this directory (hashes of the current tree).
Wave 14 DATA14W.

Base: main d6f9ed707 (guarded inventory v7 5,617,426). `generate.py INV`:
`{"chunks": 2, "fills": 4, "bytes": 8, "native_mismatch": 6, "unrouted": 0}`.
Ranges (end-exclusive): 0x558133-0x558134, 0x558157-0x558158 (OSWFileOSS records of ctt76), 0x6A930D-0x6A9310,
0x6AFEC9-0x6AFECC (XDScriptProject records of ctt76). The 6 mismatching bytes stay native (their native bytes are not the
Delphi code fill). The chunk rows carry `prior_row_sha256`: if main moves before the install, rerun `generate.py`.

Full-EXE checkpoint, source-edit and runtime stages are pending (a fill carries no behaviour).
