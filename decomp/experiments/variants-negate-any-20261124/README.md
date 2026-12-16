# Negating Custom Any Variant Values

Delphi passes `Dest` by reference to `Variants.NegateAny`. After conversion via `ChangeAnyProc`, the same address returns to the `_VarNeg` dispatcher. The accepted dispatcher calls this procedure via the operand at offset 330. The Variants initializer independently establishes the callback cell address.

[Verification](verify.py) compiles the editable `C3StockVariants.pas`, checks the declaration against MAP, verifies the full eight-instruction CFG, relocation types, and byte-exact replay of 20 bytes. To edit, modify the body in the [Variants carrier](../../recovered/pascal-variant-source-probe-20261121/C3StockVariants.pas) and rebuild the main project. Running the modified EXE in-game awaits separate verification.
