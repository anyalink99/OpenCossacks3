# Alignment fill before type-information records, batch 16 (linker-alignment-fill-typed-16-20261207)

Rule, generator, witness, verify, typed.py and storage adapter of linker-alignment-fill-typed-15-20261207, unchanged
except for the module name, the manifest tag (`alignment_fill_typed16_proof`) and [typed.py](typed.py): `TYPED_EVIDENCE`
additionally lists compiled-typeinfo-library-elements-2-20261207 (Variants `.20`), installed after typed-15 (same
producer family as compiled-typeinfo-library-elements, owner decision Q-EXECB-1); inputs-sha256.json is typed-15's pin
set with this directory (hashes of the current tree). Wave 14 DATA14W.

Base: main 1775a20ba (guarded inventory v7 5,617,642). `generate.py INV`:
`{"chunks": 1, "fills": 1, "bytes": 2, "native_mismatch": 6, "unrouted": 0}`.
Range (end-exclusive): 0x4204FA-0x4204FC (code fill `8B C0` between VarIsArray and the Variants `.20` TypeInfo record).
The chunk rows carry `prior_row_sha256`: if main moves before the install, rerun `generate.py`.

Full-EXE checkpoint, source-edit and runtime stages are pending (a fill carries no behaviour).
