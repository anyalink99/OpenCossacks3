# Linker Entries for Procedures Shared by Game and Editor

This batch covers 5,352 `HIGHLOW` words, or 10,704 bytes of the PE relocation directory. For each entry, `declarations.json` records the function, instruction offset, four-byte field offset, addressing mode, and target section. The corresponding machine code remains a separate recovery item.

Across the game and editor, 1,098 matched procedures have different address bindings. The verifier decodes both bodies from entry to the declared boundary, comparing instructions, sizes, registers, and all bytes outside the verified link fields. Internal branch offsets match. For each credited field, reachability from entry in both images, exact operand type, differing values, matching target section, and a `HIGHLOW` record in the independent editor are verified. The original game relocation table confirms placement of the derived declarations.

NASM computes each word using the PE32 formula from the procedure address and field offset within the instruction. A separate check inverts all selected template bytes and rebuilds their section. To reproduce verification against the original `editor.exe`, pass the path via `COSSACKS_EDITOR_EXE` or as a command-line argument.

    python decomp/experiments/editor-operand-relocations-20261126/witness.py --editor PATH_TO_EDITOR_EXE
    python decomp/experiments/editor-operand-relocations-20261126/verify.py

Moving a procedure or shifting a field requires recomputing the declaration, its entry position within the block, and verifying the full EXE. The editor serves as an independent witness during re-verification. The standard mixed build reads the generated NASM. Testing a modified game remains pending.
