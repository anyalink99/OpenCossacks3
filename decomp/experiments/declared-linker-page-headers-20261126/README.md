# PE Page Headers from Installed Address-Field Descriptions

Each PE32 relocation directory page begins with two 32-bit fields: `PageRVA` and `SizeOfBlock`. The linker aligns the header on a four-byte boundary. Verification recovers 922 `PageRVA` fields and 733 `SizeOfBlock` fields from the order of `HIGHLOW` entries in source NASM—6,620 bytes total.

When two known address fields belong to different pages and only a single eight-byte header with valid alignment fits between their entries, its address and `PageRVA` are uniquely determined. The block size equals the distance to the next proven header when page addresses differ by exactly 4,096. Remaining fields keep their current owners. The generator reads address expressions from the previous NASM layer. During verification, all new fields are inverted in a copy of the source file, after which NASM reproduces the entire section.

    python decomp/experiments/declared-linker-page-headers-20261126/verify.py

When moving functions or data, recompute bindings in the `HIGHLOW` descriptions, then re-run header calculation and full-image comparison. Launching the game with an altered layout awaits separate verification.
