# Binding rule v2, batch 3: TWinHelpViewer's IInterface thunk operands into the System TInterfacedObject bodies

Batch 3 of [compiled-thunk-targets-20261130](../compiled-thunk-targets-20261130/README.md). The files are batch 2's
(compiled-thunk-targets-2-20261204) with the chunk prefix `compiled_thunk_targets_3_31/` and the scratch name changed,
and binding.py is **binding rule v2** (staged by REVS2, wave 13; coordinator extension Q-REVS2-2 of rule v1 and
Q-REVS-1): it executes the SHA-pinned v1 binding.py unchanged and additionally lets an editable Delphi System layer
(`d7-system-unit-source-v1`) be the installing layer L2. Such an L2 is compiled afresh with its own pinned producer
(decomp/toolchain/c3/d7_system_compile.py) and its detailed MAP must carry, at F's compiled_va, the same unique public
as the paired layer's compiled thunk target. tests.py: v1's 5 tests plus 3 for System layers (8 pass).

## What it owns

| Field | Thunk target | L (pairing layer) | L2 (installing layer) | Bytes |
| --- | --- | --- | --- | ---: |
| VMT.TWinHelpViewer@0046E508.thunk_14_target (0x46E407) | `TInterfacedObject.QueryInterface` 0x4076C8 | pascal-vcl-window-graphics | [System revision](../delphi-system-interfaced-object-20261204/README.md) (pascal-system-interfaced-object) | 4 |
| VMT.TWinHelpViewer@0046E508.thunk_15_target (0x46E411) | `TInterfacedObject._AddRef` 0x4076F0 | pascal-vcl-window-graphics | System revision | 4 |
| VMT.TWinHelpViewer@0046E508.thunk_16_target (0x46E41B) | `TInterfacedObject._Release` 0x407704 | pascal-vcl-window-graphics | System revision | 4 |

12 B, 3 fields, 1 record, 1 layer. Ranges (end-exclusive): 0x46E407-0x46E40B, 0x46E411-0x46E415, 0x46E41B-0x46E41F.
Before the System revision the three targets were template stubs and rule v1 refused them.

Discovery (wave 13 REVS2, clone C:/Temp/w13-REVS on main fe63a741d with the dsDebugger and TInterfacedObject System
revisions frozen, WITHOUT REVS's WinHelpViewer revision): read a copy of INTEG11's inventory inv-cbt4 (5,608,128);
excluded-reservations = batch 2's list plus batch 2's own ranges: {"targets": 2, "paired": 1, "fields": 3,
"bytes": 12, "kinds": {"VMT": 12}, "layers": 1, "mismatches": [], "mismatch_count": 0, "refused": 1} (refused: batch
2's thunk_8/11 in this clone, unpaired TFormDWSDebugger); pins 797 (pins_rule.py); tests 8/8; `--check` identical
(without `--cache`); clone-only install + view {"bytes": 12} + project_manifest check passed (reverted).

Full EXE checkpoint, source-edit and runtime stages are pending.
