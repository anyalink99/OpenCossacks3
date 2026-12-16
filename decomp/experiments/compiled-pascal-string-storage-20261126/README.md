# Strings from Installed Delphi Procedures

The mixed build constructs 2,309 AnsiString objects from Pascal expressions. In the full EXE they occupy 49,289 bytes. A single object may have multiple consumers; it enters the physical inventory once.

Each entry in `cases.json` links the source unit path and hash to the procedure VA, operand offset, literal address in the freshly compiled carrier, and hash of the entire Delphi object. Verification reconstructs the text from the Pascal expression, checks the accepted MAP/CFG, and verifies both sides of the pinned relocation. The builder emits the reference count, length, characters, and null terminator in place of the former template read. For verification, all selected bytes are inverted, and every affected block is then compared in full.

Run from the project root in the recovery environment:

    python decomp/experiments/compiled-pascal-string-storage-20261126/verify.py

To edit, change the expression in the specified Pascal unit, update the binding and the corresponding `source_strings` field, then build a mixed EXE with changes allowed. Changing the length requires re-verifying placement and all neighboring intervals. In-game execution of such an edit awaits separate testing.
