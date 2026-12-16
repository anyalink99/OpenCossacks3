# Virtual Method Addresses from Delphi Sources

Recovers 5,253 four-byte pointers in the `CODE` section across 246 RTL, VCL, and third-party Delphi library classes (21,012 bytes total). Pointers preserve the existing native ABI and target already-accepted Pascal implementations; method bodies receive no duplicate credit.

The verifier compiles nine pinned source sets, confirming class declaration in its unit, VMT class name, instance size, and parent class when specified. The fresh VMT resolves the method address in the DLL by slot number, detailed MAP gives its qualified name, and the linker resolves that name to a unique accepted Pascal implementation address. Independent native IDR and the value at the same offset in the native VMT confirm the match. Both images carry `HIGHLOW` on the slots. During initial selection, the `opaque.bin` read map verifies the slot was not yet recovered by the mixed build.

`selection.json` records placement, class, VMT base, slot index, implementation symbol, and source set. Field payloads are generated from the accepted symbol without reading the original table. `code_entries(root)` supplies placement, NASM expression, and shared-installer value. A fresh verification pass inverts the slot bytes in a separate copy and requires full-EXE reconstruction. The full mixed build of the final installed tree is verified at the shared checkpoint.

From the root of a prepared clone:

    python tools/recovery.py run --claim CLAIM --batch decomp/experiments/source-vmt-slots-20261124/recovery-targets.json -- python decomp/experiments/source-vmt-slots-20261124/verify.py

Adding or reordering a virtual method requires re-matching class, slot, target implementation, and ABI. Behavioral edits and live game calls are verified separately.
