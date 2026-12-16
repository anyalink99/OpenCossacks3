# Window, Dialog, and Scroll Dispatch Tables

Delphi 7 builds Windows form parameters, handles open-file dialog messages, and computes `Grids` scrolling. The installed functions preserve window data and the original Win32 ABI. Verification matches sizes, `case` tables, control-flow graphs, and references. Full identity of `DefMDIChildProcA` is also verified when the function address is passed as an argument.

From the repository root, run `python decomp/experiments/delphi-window-dispatch-cases-20261121/verify.py`.
Further verification steps are described in the [build guide](../../recovered/README.md).
Trial edits and in-game execution remain pending.
