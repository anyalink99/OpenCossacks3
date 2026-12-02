# Compiled TypeInfo, batch 7: the anonymous records of the OSWWin32Context revision (owner decision 2026-12-01, elType witness v2)

Batch 7 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
6's (compiled-typeinfo-tails-6-20261202, ANONU) with the chunk prefix `compiled_typeinfo_tails_7_31/` and the
module/scratch names changed. Same models, encoding, element witness, whole-record rule and emitter; version 1's
plan.py and describe.py are imported unchanged from compiled-typeinfo-tails-20261130. It composes by peeling.

## What it owns

| Record | Pairing | Bytes |
| --- | --- | ---: |
| OSWWin32Context `.2` (0x577A10, TOSWWin32Context.FiAttribs: array of Integer) | patch of TOSWWin32Context.ClearIAttribs | 40 |
| OSWWin32Context `.3` (0x577A38, TOSWWin32Context.FfAttribs: array of Single) | patch of TOSWWin32Context.ClearFAttribs | 40 |
| OSWWin32Context `.4` (0x577A60, TOSWWin32Context.FPAttribs: array of Integer) | patch of TOSWWin32Context.ClearPAttribs | 40 |

Each record: self, kind, name, element size/type, varType, element type 2, unit (24 fields in all).

Scratch `C:/Temp/anonu2/s`: HEAD 4db42f7f6 plus ANONU's four source revisions plus the source revision
[game-template-bodies-OSWWin32Context-20261202](../game-template-bodies-OSWWin32Context-20261202/README.md). Discovery
read INTEG3's guarded inventory of bc8ad985a (`C:/Temp/integ3/inv8`, 5,589,135) with ANONU's batches 3-6 (405 B)
marked owned (`.local/wave10/ANONU/tools/invmask.py`): 229 targets, 179 layers compiled, 3 records paired, 24 fields,
120 B, no mismatch. The records were ANON3's blocked OSWWin32Context `.2`/`.3`/`.4`: round 162's templates declare one
class per body and compile `.2` under GB unit names; the real unit's first class gives `.2`..`.4` with the parent
TOSWContext declared and the never-accessed dword at 0x44 declared as a layout-only field (owner decision V5).

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values,
so verify.py refuses the edit until discover.py regenerates the selection.
