# Graphics Format Lists and System Palette

`GetClipboardFormats`, `GetFileFormats`, and `InternalDeletePalette` have been installed, totaling 83 unique Pascal bytes. [Source](../../recovered/pascal-vcl-142/Graphics.pas) · [Proof](proof.json)

Both accessors check, lazily instantiate, and return the `Graphics`-owned list via the same original slot; the returned list remains borrowed. The third method frees a non-zero palette handle via GDI while preserving `SystemPalette16`. VMTs, constructors, the original 16-color table, system-palette creation, and exclusion of that handle from deletion are confirmed. The storage slots and initialization remain original.

Fresh `verify.py` via a guarded run verifies Pascal/MAP, full CFG, ABI, relocations, and replay. For future edit testing, build the [full image](../../recovered/README.md) from a working copy and test registering both format kinds plus freeing normal and system palettes in an owned process. Intentional edit and behavioral checks remain open.
