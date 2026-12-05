# Binding rule v1, batch 2: TWinHelpViewer's thunk operands after the WinHelpViewer source revision

Batch 2 of [compiled-thunk-targets-20261130](../compiled-thunk-targets-20261130/README.md) (binding rule v1, owner
approval 2026-12-01): the files are version 1's (binding.py, discover.py, physical.py, verify.py, tests.py) with the
chunk prefix `compiled_thunk_targets_2_31/` and the scratch name changed (staged by REVS, wave 13). Same rule: a
refused `thunk_N_target` is bound only when the thunk's compiled target in the pairing layer L and the installed body
at the native target (layer L2) carry the same unique MAP public.

## What it owns

| Field | Thunk target | L (pairing layer) | L2 (installing layer) | Bytes |
| --- | --- | --- | --- | ---: |
| VMT.TWinHelpViewer@0046E508.thunk_8_target (0x46E3D5) | `WinHelpViewer.TWinHelpViewer.CanShowTableOfContents` 0x46E75C | pascal-vcl-window-graphics | [WinHelpViewer revision](../game-template-bodies-WinHelpViewer-20261204/README.md) | 4 |
| VMT.TWinHelpViewer@0046E508.thunk_11_target (0x46E3ED) | `WinHelpViewer.TWinHelpViewer.NotifyID` 0x46E930 | pascal-vcl-window-graphics | WinHelpViewer revision | 4 |

8 B, 2 fields, 1 record, 1 layer. Ranges (end-exclusive): 0x46E3D5-0x46E3D9, 0x46E3ED-0x46E3F1 (recovery-targets.json).
Before the revision both targets were template stubs (`sub_0046E75C`, `sub_0046E930`) and the rule refused them.
Still refused (`symbol differs in the installing layer`): thunk_14/15/16 of the same block, whose targets are the
TInterfacedObject template stubs 0x4076C8/0x4076F0/0x407704 (a System revision is needed, REVS/QUESTIONS.md Q-REVS-1).

Discovery (wave 13 REVS, clone C:/Temp/w13-REVS on main 5a8f3bed7 with the WinHelpViewer and OSWSerializer
revisions frozen): read a copy of INTEG11's guarded inventory v6 of main ac3ba9e06 (5,607,573); excluded-reservations
= version 1's list plus the claim ranges of interface-thunk-witness-2/-3/-4: {"targets": 3, "paired": 1, "fields": 2,
"bytes": 8, "kinds": {"VMT": 8}, "layers": 1, "mismatches": [], "mismatch_count": 0, "refused": 1}; pins 797
(pins_rule.py); tests 5/5; `--check` identical (without `--cache`: the rule needs the detailed MAPs).

Full EXE checkpoint, source-edit and runtime stages are pending.
