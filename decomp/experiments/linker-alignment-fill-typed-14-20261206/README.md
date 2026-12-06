# Alignment fill before type-information records, batch 14 (linker-alignment-fill-typed-14-20261206)

Rule, generator, witness, verify, typed.py and storage adapter of linker-alignment-fill-typed-13-20261206, unchanged
except for the module name, the manifest tag (`alignment_fill_typed14_proof`) and [typed.py](typed.py): `TYPED_EVIDENCE`
additionally lists compiled-typeinfo-tails-74, installed after typed-13 (same producer family, owner decision
Q-EXECB-1); inputs-sha256.json is typed-13's pin set with this directory (hashes of the current tree). Wave 14 DATA14W.

Base: main fe4d54d96 (guarded inventory v7 5,616,889). `generate.py INV`:
`{"chunks": 1, "fills": 1, "bytes": 2, "native_mismatch": 0, "unrouted": 0}`.
Range (end-exclusive): 0x85BB76-0x85BB78 (code fill `8B C0` in front of the XPath `.5` TypeInfo record of
compiled-typeinfo-tails-74). The chunk rows carry `prior_row_sha256`: if main moves before the install, rerun
`generate.py` on a fresh inventory and re-pin.

Full-EXE checkpoint, source-edit and runtime stages are pending (a fill carries no behaviour).
