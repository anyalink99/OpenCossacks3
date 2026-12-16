# SysUtils Calendar and File Constants

This batch installs 84 bytes from Delphi 7: `MonthDays` holds 24 `Word` values for regular and leap years, `AccessMode` and `ShareMode` hold 32-bit Windows flags, and the four ASCII bytes of `Format` specify numeric zero-padding in `AppendNumber`.

[Verification](verify.py) extracts values from Pascal declarations, compiles `SysUtils`, and checks MAP and fields of fully proven consumers. The mixed build restores all 84 tampered bytes. Full build and running a modified EXE remain for integration.

## Integration into main (2026-11-24)

During branch integration, other initial-data batches were installed after this batch, so their manifest rows follow its rows. The check was therefore updated to version `own-rows-v2` (`check` field in [proof.json](proof.json)). Instead of asserting equality of the entire project with "previous project plus own rows at the end", it separately compares this batch's rows against freshly derived rows and all other rows against the previous project. All other assertions remain unchanged.

The proof was re-pinned on the integration tree using option A: the batch's rows, its `.asm` files, and `proof.json` were removed, followed by `verify.py --install`. Freshly derived rows and `.asm` matched previous outputs byte-for-byte, and the rows returned to their exact position in the manifest so `project.json` stayed unchanged. In `proof.json`, only `verify.py` input hashes and the `check` field changed; tables and substitutions stayed identical.
