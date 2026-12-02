# Compiled TypeInfo, batch 14: the anonymous records of the XWorld revision (owner decision 2026-12-01, elType witness v2)

Batch 14 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
10's (compiled-typeinfo-tails-10-20261202, itself batch 8's) with the chunk prefix `compiled_typeinfo_tails_14_31/`
and the module/scratch names changed. Same models, encoding, element witness, whole-record rule and emitter; version
1's plan.py and describe.py are imported unchanged from compiled-typeinfo-tails-20261130. It composes by peeling.

## What it owns

| Record | Pairing | Bytes |
| --- | --- | ---: |
| XWorld `.3` (0x7D700C, TX3DArray's innermost level: array of Integer: self, kind, name, element size/type, varType, element type 2, unit) | patch of TXWorld.sub_007D9A98 | 31 |
| XWorld `.4` (0x7D702C, TX3DArray's middle level: array of `.3`) | patch of TXWorld.sub_007D9A98 | 31 |
| TX3DArray (0x7D704C), its unit name `XWorld` (the record's only unowned field) | patch of TXWorld.sub_007D9A98 (unique declared name) | 7 |

Not owned: XWorld `.2` (0x7D6FC0) and XPathTypes `.1`/`.2`: no installed body of a revisable layer reads them (see
the revision's README).

Scratch `C:/Temp/anonb/s`: HEAD 6b67789af, ANONB's XPath and OSWSoundFileObjects revisions and batches 10/12
installed, then the source revision
[game-template-bodies-XWorld-20261202](../game-template-bodies-XWorld-20261202/README.md) frozen. Discovery read the guarded inventory taken after batch 12 (`C:/Temp/anonb/inv/x3`; the revision changes no
ownership): 220 targets, 179 layers compiled, 3 records paired, 17 fields, 69 B, no mismatch. The records were in
ANONU2's blocked list (TXWorld's large layout); the revision completes it from the native constructor and the C3 pool
views, with B2 for the fork's classes.

Rebase check on a fresh scratch `C:/Temp/anonb/r` at HEAD 9c7b5c499 (`tools/rebase_chain.sh`, after the
OSWSoundFileObjects revision and batch 12, inventory masked by it): the revision froze again and `discover --check`
reproduced the selection (218 targets, 178 layers compiled, 69 B; `evidence/rebase/`).

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values,
so verify.py refuses the edit until discover.py regenerates the selection.
