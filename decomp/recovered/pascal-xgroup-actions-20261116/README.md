# XGroup action creation and removal

This source layer creates an action through the original native class and
adds it to the native-owned list. Indexed removal uses the native 64-bit
bounds comparison and list method. `TGroup`, `TActionList` and `TActionItem`
are borrowed views; action object construction and lifetime remain native.

Run `python decomp/experiments/xgroup-actions-20261116/verify.py` for exact
source proof and the complete EXE comparison in `CONTRIBUTING.md` after edits.
The source edit to engine behavior path and action ownership scenarios are
pending. Action lookup and track deletion are deferred.
