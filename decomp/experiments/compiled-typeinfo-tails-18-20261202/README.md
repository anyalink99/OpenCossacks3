# Compiled TypeInfo, batch 18: the anonymous records of the OSWWin32Track revision (owner decision 2026-12-01, elType witness v2)

Batch 18 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
10's (compiled-typeinfo-tails-10-20261202, itself batch 8's) with the chunk prefix `compiled_typeinfo_tails_18_31/`
and the module/scratch names changed. Same models, encoding, element witness, whole-record rule and emitter; version
1's plan.py and describe.py are imported unchanged from compiled-typeinfo-tails-20261130. It composes by peeling.

## What it owns

| Record | Pairing | Bytes |
| --- | --- | ---: |
| OSWWin32Context `.6` (0x577B5C, vTrackedHwnd: array of HWND: self, kind, name, element size/type, varType, element type 2, unit) | patches of UnTrackWindow | 40 |
| OSWWin32Context `.7` (0x577B84, vTrackedEvents: array of TNotifyEvent) | patches of UnTrackWindow | 40 |

ANONU2 left these blocked: in stock GLScene they would be `.5`/`.6`, and no trace of a `.5` was found. ANONA's
measurement (wave 11) that entering the implementation section takes one anonymous ordinal supplies it: the
variables are GLScene's implementation-section globals of GLWin32Context.

Scratch `C:/Temp/anonb/s`: HEAD 6b67789af, ANONB's XPath, OSWSoundFileObjects, XWorld and (later dropped) OSWPak
revisions and batches 10-16 installed, then the source revision
[game-template-bodies-OSWWin32Track-20261202](../game-template-bodies-OSWWin32Track-20261202/README.md) frozen.
Discovery read the guarded inventory taken after batch 14 with batch 16's 47 B marked owned
(`.local/wave10/ANONU/tools/invmask.py`): 215 targets, 180 layers compiled, 2 records paired, 16 fields, 80 B, no
mismatch. Rebase check on a fresh scratch `C:/Temp/anonb/r` at HEAD 9c7b5c499 (`tools/rebase_chain.sh`, after the
OSWSoundFileObjects and XWorld revisions and batches 12/14, inventory masked by them): `discover --check` reproduced
the selection (215 targets, 179 layers compiled, 80 B; `evidence/rebase/`).

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values,
so verify.py refuses the edit until discover.py regenerates the selection.
