# Source-owned RegExpr sets and exception text

The ordinary mixed build produces three Delphi sets of byte characters and two immutable `AnsiString` objects from typed declarations. The sets cover all characters, ASCII digits, and the complement of the digit set. The strings come from the Pascal `TRegExpr.Error` declaration.

The verifier recompiles the [first-character set variant](../../recovered/pascal-regex-first-set/RegExpr.pas) and [error-reporting unit](../../recovered/pascal-regex/RegExpr.pas). It checks the consumers' full existing proofs, confirms the generated object bytes and binarily inverts all 121 destination bytes. The production assembler/overlay restores the complete original selected chunk. The physical inventory checks the five typed declarations against distinct previously opaque ranges and accounts for 121 new source-owned bytes.

Run `verify.py` under the active data claim to reproduce the test. Compatible edits retain the set width or string allocation and require refreshing the compiled object proof and declarations before building. Whole-image validation, the exact checkpoint metadata transition, and execution of edited data remain integration checks.
