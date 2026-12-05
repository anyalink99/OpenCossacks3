# DCC32 alignment fill between typed constants in DATA, batch 3 (data-alignment-fill-3-20261205)

Rule, generator, witness ([FillWitness.dpr](FillWitness.dpr)), verify and storage adapter of data-alignment-fill-20261204
(owner decision Q-DATA9-2), unchanged except for the directory name and the chunk prefix (`data_alignment_fill_03/`);
inputs-sha256.json is the template's pin set with this directory (hashes of the current tree). Wave 13 MAP2 copy
(follow-ups of DATA11 IG19 and DATA12 IG21).

Base: main e50791db9 (guarded inventory v7 inv-pack-E 5,613,378). `generate.py INV`: `{"gaps": 2, "bytes": 5, "skipped_bytes": 14}`.
Gaps (end-exclusive): 0x8F6146-0x8F6148 (`8BC0`, after the BytePairs table of IG21/IG22) and 0x8FA295-0x8FA298
(`8D4000`, after KeyAliases, before the ExtendedKeys table of IG19). Not covered: 0x8FA71D (`8D4000` after IG24's
SignedSteps): its physical row runs to 0x8FA722 because the first two bytes of the next object (0x8FA720) are
unowned, so it is not a 1..3-byte gap.
The chunk rows carry the neighbours' owner records (selection.json); if main moves before the install, rerun
`generate.py` on a fresh inventory and re-pin.

Proved in the scratch clone C:/Temp/w13-MAP (no claim). Not covered: source-edit and runtime stages (pending);
full-EXE checkpoint (integrator).
