# Alignment fill before type-information records, batch 13 (linker-alignment-fill-typed-13-20261206)

Rule, generator, witness, verify, typed.py and storage adapter of linker-alignment-fill-typed-12-20261204, unchanged
except for the module name, the manifest tag (`alignment_fill_typed13_proof`) and [typed.py](typed.py): `TYPED_EVIDENCE`
additionally lists compiled-typeinfo-tails-71, -72 and -73, installed after typed-12 (same producer family, owner
decision Q-EXECB-1); inputs-sha256.json is typed-12's pin set with this directory (hashes of the current tree).
Earlier batches up to typed-12 are installed; wave 14 DATA14W copy.

Base: main 2ff67dc33 (guarded inventory v7 5,615,687). `generate.py INV`:
`{"chunks": 3, "fills": 4, "bytes": 7, "native_mismatch": 0, "unrouted": 30}`.
Ranges (end-exclusive): 0x5145AA-0x5145AC, 0x76837E-0x768380, 0x76B35F-0x76B360, 0x7F169A-0x7F169C (code fill
in front of the `.9` / `.7` / `.41` dynamic-array TypeInfo records of compiled-typeinfo-tails-72/-73).
The chunk rows carry `prior_row_sha256`: if main moves before the install, rerun `generate.py` on a fresh inventory
and re-pin.

Full-EXE checkpoint, source-edit and runtime stages are pending (a fill carries no behaviour).
