# SysUtils and Buttons Initial Arrays

Six DATA regions take their contents from typed Delphi 7 sources. In `SysUtils`, installed empty strings, the formatting error table, four contiguous calendar resource arrays, and two error-handler tables. In `Buttons`, installed the `BitBtnCaptions` caption array.

In an error record, the first field holds a code or exception class VMT pointer, and the second holds a null string prior to resource loading. Classes are bound by name, VMT slot, and instance size. String descriptors and array positions are confirmed by accepted routines and startup-table proofs.

[Verification](verify.py) recompiles two Delphi 7 carriers and checks relocation types and contents of all slots. The mixed build restores 444 tampered bytes. Full build and running modified sources remain for integration.

## Integration into main (2026-11-24)

During branch integration, other initial-data batches were installed after this batch, so their manifest rows follow its rows. The check was therefore updated to version `own-rows-v2` (`check` field in [proof.json](proof.json)). Instead of asserting equality of the entire project with "previous project plus own rows at the end", it separately compares this batch's rows against freshly derived rows and all other rows against the previous project. All other assertions remain unchanged.

The proof was re-pinned on the integration tree using option A: the batch's rows, its `.asm` files, and `proof.json` were removed, followed by `verify.py --install`. Freshly derived rows and `.asm` matched previous outputs byte-for-byte, and the rows returned to their exact position in the manifest so `project.json` stayed unchanged. In `proof.json`, only `verify.py` input hashes and the `check` field changed; tables and substitutions stayed identical.
