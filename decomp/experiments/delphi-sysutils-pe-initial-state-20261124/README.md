# SysUtils Initial Data in the DATA Section

Six DATA ranges occupy 72 bytes. Five slots hold initial Windows version state. `LeadBytes` starts as an empty byte set, and `ExitProcList` as nil. `HexDisplayPrefix` and `cSimpleBoolStrs` point to Delphi strings, while `WesternGroups` encodes a set of language groups.

Fresh Delphi carriers and MAP confirm declarations and widths. Each range is verified via an independently matched operand of an accepted procedure. Strings are identified via complete literal descriptors outside the target slots. In the mixed build, all 72 bytes are inverted and restored from typed values. [Verification](verify.py)

## Integration into main (2026-11-24)

During branch integration, other initial-data batches were installed after this batch, so their manifest rows follow its rows. The check was therefore updated to version `own-rows-v2` (`check` field in [proof.json](proof.json)). Instead of asserting equality of the entire project with "previous project plus own rows at the end", it separately compares this batch's rows against freshly derived rows and all other rows against the previous project. All other assertions remain unchanged.

The proof was re-pinned on the integration tree using option A: the batch's rows, its `.asm` files, and `proof.json` were removed, followed by `verify.py --install`. Freshly derived rows and `.asm` matched previous outputs byte-for-byte, and the rows returned to their exact position in the manifest so `project.json` stayed unchanged. In `proof.json`, only `verify.py` input hashes and the `check` field changed; tables and substitutions stayed identical.
