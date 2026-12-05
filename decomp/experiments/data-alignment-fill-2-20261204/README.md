# DCC32 alignment fill between typed constants in DATA, batch 2 (data-alignment-fill-2-20261204)

Rule, generator, witness ([FillWitness.dpr](FillWitness.dpr)), verify and storage adapter of data-alignment-fill-20261204
(owner decision Q-DATA9-2), unchanged except for the directory name and the chunk prefix (`data_alignment_fill_02/`);
inputs-sha256.json is the template's pin set with this directory (hashes of the current tree). Wave 13 FILLS3 copy.

Base: main 5f538019d (guarded inventory v6 5610040). `generate.py INV`: `{"gaps": 2, "bytes": 2, "skipped_bytes": 14}`.
Gaps (end-exclusive): 0x8F2ACB-0x8F2ACC (after data.VendorIDString, before InitializedGlobals2.G008F2ACC) and
0x8F706F-0x8F7070 (after data.LowResModes, before InitializedGlobals.G008F7070); both are new after
initialized-globals-13-20261204 (DATA10) made their left neighbours source-owned.
The chunk rows carry the neighbours' owner records (selection.json); if main moves before the install, rerun
`generate.py` on a fresh inventory and re-pin.

Proved in the scratch clone C:/Temp/w13-FILLS3 (no claim). Not covered: source-edit and runtime stages (pending);
full-EXE checkpoint (integrator).
