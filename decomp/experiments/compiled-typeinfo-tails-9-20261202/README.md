# Compiled TypeInfo, batch 9: the anonymous records of the XDScriptSteamAPP revision (owner decision 2026-12-01, elType witness v2)

Batch 9 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
8's (compiled-typeinfo-tails-8-20261202) with the chunk prefix `compiled_typeinfo_tails_9_31/` and the module/scratch
names changed. Same models, encoding, element witness, whole-record rule and emitter; version 1's plan.py and
describe.py are imported unchanged from compiled-typeinfo-tails-20261130. It composes by peeling.

## What it owns

| Record | Pairing | Bytes |
| --- | --- | ---: |
| XDScriptSteamAPP `.148` (0x704420, the `array of Pointer` argument list of 0x70444C: self, kind, name, element size/type, varType, element type 2, unit) | patch of TSteamCallbacksManager.sub_0070444C | 43 |
| XDScriptSteamAPP `.149` (0x704FF8, the `array of PChar` tag list of 0x705024) | patch of TSteamCallbacksManager.sub_00705024 | 43 |

Scratch `C:/Temp/anona/s`: HEAD 91d7939b2, then the source revision
[game-template-bodies-XDScriptSteamAPP-20261202](../game-template-bodies-XDScriptSteamAPP-20261202/README.md).
Discovery read the route-16 guarded inventory (validation 6be79a71, coverage30p16): 225 targets, 179 layers
compiled, 2 records paired, 16 fields, 86 B, no mismatch. Both records had no installed reader of their unit: the
earlier sources (rounds 270/277) compiled them as `.1`/`.2` of GB units; the real unit numbers them after its class
(`.1`), the implementation section (`.2`) and the 145 adapters' argument arrays (`.3`..`.147`).

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values,
so verify.py refuses the edit until discover.py regenerates the selection.
