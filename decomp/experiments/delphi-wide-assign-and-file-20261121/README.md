# TNT Wide-String Copying and Indy File Helper

`TWideStrings.Assign`, `TWideStrings.AssignTo`, and `IdStackWindows.ServeFile` have been recovered. All three bodies are built from pinned editable Pascal sources. In `Assign`, two distinct exit paths through `finally` are verified. In `AssignTo`, the inner and outer resource-cleanup frames are verified separately. The `TStrings` VMT slot, handlers, stack-restoration points, and full control-flow graph are matched.

The file helper uses the existing 112-entry Winsock resolver. The `TransmitFile` binding is verified by slot name, pointers, and initialization table. The Winsock table and native initialization remain at their existing addresses. Verification uses probe DLL compilation.

```powershell
python decomp/experiments/delphi-wide-assign-and-file-20261121/verify.py
```

The sources live in `decomp/recovered/pascal-fast-tnt-112` and `decomp/recovered/pascal-network-indy-20261115`. Post-edit full-build verification and runtime behavior remain pending. General commands are documented in [CONTRIBUTING](../../../CONTRIBUTING.md).
