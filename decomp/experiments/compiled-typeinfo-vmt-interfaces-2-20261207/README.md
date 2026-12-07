# Compiled VMT interface data by the version 1 rule, batch 2: TFormDWSDebugger's interface block

Batch 2 of [compiled-typeinfo-vmt-interfaces-20261207](../compiled-typeinfo-vmt-interfaces-20261207/README.md) (the
scoped version 1 rule family); the files are batch 1's with the chunk prefix `compiled_typeinfo_vmt_interfaces_2_31/`,
scope.json naming TFormDWSDebugger, excluded-reservations.json adding batch 1's range and compiled-typeinfo-tails-81's,
and tests.py adapted to the class (6 IMT slots, a one-byte int3 tail, the 16-letter class name). Wave 14 THUNK16.

## What it owns

TFormDWSDebugger (VMT 0x8CA28C, unit frmDWSDebugger), paired by its unique declared name in the layer of the
[frmDWSDebugger source revision](../game-template-bodies-frmDWSDebugger-20261207/README.md), whose compile lays out the
interface block at the native distances from the VMT (DCC32 7.0 and 7.1 oracle: one int3 after the thunks, IMT at 3 mod
4, one 0x90 before the VMT; this needs the linker-dropped declaration before the form, owner rule (b) extension
2026-12-07):

| Part | Ranges (end-exclusive) | Bytes |
| --- | --- | ---: |
| adjustor thunks (6; EnterProgram/SourcePoint/LeaveProgram jumps bound to the revised bodies, QueryInterface by its virtual slot) | 0x8CA1BD..0x8CA1F5, 0x8CA1F9..0x8CA202 | 65 |
| last thunk's int3 tail | 0x8CA206..0x8CA207 | 1 |
| IMT of IDSDebugger, 6 slots | 0x8CA207..0x8CA21F | 24 |
| IntfTable: count 1, GUID zero, IMT pointer, IOffset 0x3BC, getter 0 | 0x8CA21F..0x8CA23F | 32 |
| VMT instance size 0x3C0 | 0x8CA264..0x8CA268 | 4 |
| **total** | | **126** |

22 fields, 1 record from 1 layer. Not owned: the leading int3 0x8CA1BC and the 0x90 at 0x8CA23F (fill families), the
rel32 operands of the _AddRef/_Release thunks to TComponent 0x42EBA4/0x42EBC4 (0x8CA1F5..0x8CA1F8,
0x8CA202..0x8CA205: no accepted rule binds them).

Discovery (clone C:/Temp/w14-THUNK16 with the revision frozen): the guarded inventory v7 of 962be831c
(C:/Temp/w14-ANON14-inv/inv-main-ctt78): 1 target, 6 layers compiled, 1 paired, 22 fields, 126 B, no mismatch.

Full EXE checkpoint, source-edit and runtime stages are pending.
