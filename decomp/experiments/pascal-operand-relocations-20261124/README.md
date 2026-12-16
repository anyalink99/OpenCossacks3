# PE Relocations of Absolute Fields in Accepted Delphi Code

This module recovers 33,390 HIGHLOW entries, each occupying 2 bytes in the PE `.reloc` section. Only established `recovered_pascal` layers owning the corresponding four bytes in the accepted ledger are included. Each field address is sourced from the Pascal function VA and operand offset established by a full MAP/CFG/link proof. For `case` tables and exception handlers, the source is a verified typed slot in the same body. Eight specific absolute field types are supported. Relative branch fields, `stock_dcu` layers, and layers without the `recovered_pascal` flag are excluded.

The pure generator `entries(root)` obtains its inputs from the accepted project and ledger. For each field it rediscovers its owner, checks width, type, both positions, and the proof hash, and emits a NASM expression from the function VA and offset. The upper four bits specify the HIGHLOW type; the lower twelve specify the field offset within the page. `selection.json` records the word placement in the output file and its link to the function field. The linker does not need the original EXE to generate these words.

Verification `derive(manifest, ledger, native)` additionally parses PE blocks, checks the source identifier and operand value, and verifies each word's position in the directory. The verifier inverts all claimed bytes in a local copy of the image, writes the pure generator output, and compares the entire file against the pinned baseline.

From the root of a prepared clone:

    python tools/recovery.py run --claim CLAIM --batch decomp/experiments/pascal-operand-relocations-20261124/recovery-targets.json -- python decomp/experiments/pascal-operand-relocations-20261124/operands.py

The accounting contribution is 66,780 physical bytes when installed through the shared section generator. Executable function bytes were already accounted for. `proof.json` pins hashes of the fields and selection. Full build and verification of the main EXE are performed at the shared checkpoint.
