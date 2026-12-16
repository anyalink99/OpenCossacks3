# Composition of Recovered Delphi RTTI Data

The standard mixed build obtains 61,003 bytes from two sources: 32,754 bytes are defined by the published-property model, and another 28,249 bytes by Delphi type declarations and named property addresses. The composer preserves legacy ASM from prior versions, adding expressions into 18 new ASM files only in place of former `opaque.bin` reads. Fields spanning an original read boundary are split across the same expression.

Original property and type names are visible in NASM. Instance field offsets and virtual method slots are encoded with Delphi tags. Indexes and default values preserve their signed representation. Numeric RTTI kind codes and parameter flags are emitted from named enums. References to types, VMTs, and procedures use placement symbols or named accepted Pascal methods. Identifier strings are emitted with length prefixes. Manually changing a field size requires re-running placement and checking adjacent owners.

    python decomp/experiments/composed-delphi-rtti-20261124/verify.py

This command verifies installed manifest and ASM entries, creates its own copy of the opaque input, inverts all 61,003 bytes, and assembles affected blocks with pinned NASM. Every produced byte of each block is checked. The physical adapter separately reconstructs the exact pre-batch manifest shape and recomputes ownership of the new fields. The full EXE is verified by the integrator on the merged revision; game launch and behavioral edit tests were not performed separately.

To change a property's shape or signature, update the original Pascal declaration, then the corresponding field model and build inputs. Details live in `source-rtti-property-fields-20261124` and `delphi-type-descriptors-20261124`. From a normal working checkout, building uses `decomp/decomp.py mixed build` with project `decomp/recovered`. Publication follows `CONTRIBUTING.md`.
