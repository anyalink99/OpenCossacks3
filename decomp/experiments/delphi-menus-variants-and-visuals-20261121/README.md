# Delphi Menus, Variants, and VCL Virtual Methods

This batch installs menu constructors and updates, help-viewer
registration, image drawing, dialog preview, server socket
disconnect, and four `Variants` procedures.
Window and image-list code is matched via positive VMT slots and
instance sizes in both images. Native metadata retain object
ownership. The `Classes.Rect` wrapper uses accepted `Types.Rect`.

Editable Delphi `Variants` differs from the pinned original only in
unit name. A distinct unit name allows DCC32 to keep its own Variant
operations in stock DCU while compiling the selected Pascal bodies.
The layer preserves original Variant manager addresses and global data.
Initialization of the copy unit is not wired into the main build.

From the root, run `python decomp/experiments/delphi-menus-variants-and-visuals-20261121/verify.py`.
Test-edit workflow is described in the [build guide](../../recovered/README.md).
Test edits and in-game execution await verification.
