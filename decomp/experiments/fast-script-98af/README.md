# Exact original Delphi Variant Pascal bodies

The original Delphi Variant sources are compiled through an alternate unit
name to avoid the compiler's recursive implicit Variants import. The selected
scalar, managed setter, conversion, custom registry and error routines have
fresh complete MAP/CFG, relocation and replay proofs. System and VarUtils
boundaries keep their original native initialization and ownership.

The ABI evidence independently verifies 22 named VarUtils assignments,
the variant runtime hooks, the custom registry and lock owner, complete
resource strings and typed tables, the registered TVarData deep clear
delegate and the original CvtInt dependency. Native or DCU-backed utilities,
ASM and compiler startup receive zero source credit.

Run `python decomp/experiments/fast-script-98af/verify.py` through a shared
claim. Full-image and source-edit behavior checks are pending.
