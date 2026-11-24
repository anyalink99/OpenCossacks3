# Delphi 7 class headers and virtual method storage

The mixed project installs 89,868 bytes of class headers and 21,012 bytes of virtual method storage. Its 68 NASM units use named class symbols, parent aliases, Delphi ABI offsets and qualified methods. Their assembler expressions remain part of the ordinary full EXE build. Earlier ASM inputs stay available so older data producers can be verified against their original source.

Class self-pointers and parent references come from the class graph. The parent is a pointer to the parent class's self-reference cell. Class names and initialization tables are placed after declared virtual slots and, where applicable, after the managed-field descriptors. Missing optional tables compile to zero. The verifier confirms the absence of an image relocation at each such location and checks the corresponding independent metadata when present.

An inherited method points to the parent's named field. A locally bound runtime method uses a unique IDR method name that matches the appropriate Delphi virtual method. Positive virtual slots use independently compiled Delphi MAP symbols linked to accepted Pascal implementations. The native implementation and the rest of the engine remain external dependencies where only an IDR symbol identifies the target. This package counts pointer storage only. Every slot not supported by these rules retains its earlier producer.

The class description lives in source-vmt-header-fields-20261124/class-headers.json. To try an edit, copy that file, change one supported method binding or inheritance choice in the copy and generate assembly into a new directory:

    python decomp/experiments/composed-vmt-storage-20261124/verify.py --class-description PATH/edited.json --emit-edited-asm PATH/generated

In an owned experimental checkout first materialize the canonical manifest, then copy the generated assembler files into decomp/recovered/asm and run:

    python decomp/decomp.py mixed build --project decomp/recovered --nasm decomp/recovered/tools/nasm.exe --allow-changes

The targeted verification in verify.py inverts every new storage byte in its input, rebuilds the affected chunks through mixed build and compares the complete result to the pinned EXE. A second build changes a single named self-pointer expression and checks that precisely the expected DWORD changed. The whole-project canonical baseline is verified separately by the integrator. Editing or running this metadata in the installed game has not been tested.
