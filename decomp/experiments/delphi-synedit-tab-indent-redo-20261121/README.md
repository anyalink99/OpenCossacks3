# SynEdit Tab, Indent, and Redo

Recovered five bodies from [SynEdit.pas](../../recovered/pascal-synedit79/upstream/SynEdit.pas), including `DoTabKey`, `DoBlockIndent`, and `Redo`. Ownership is confirmed by paired traversal of virtual `ExecuteCommand` branches for numeric constants from `SynEditKeyCmds.pas`. For `InsertBlock` and nested `RemoveGroupBreak`, direct calls and Pascal scopes are verified. `ExecuteCommand`, `RedoItem`, and `AddChange` remain dependencies and add no credit here.

`python decomp/experiments/delphi-synedit-tab-indent-redo-20261121/verify.py` recompiles the harness, checks full CFGs, and reproduces 2,976 bytes. Full-EXE edit testing and in-game execution remain open stages.
