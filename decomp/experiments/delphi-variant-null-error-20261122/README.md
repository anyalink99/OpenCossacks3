# Invalid NULL Variant Operation Error

84 bytes of `VarInvalidNullOp` have been recovered in the main project from [editable Pascal](../../recovered/pascal-variant-source-probe-20261121/C3StockVariants.pas). The full body raises `EVariantInvalidNullOpError` with the stock resource string. The Delphi runtime handles exception allocation, control transfer, and releasing the temporary string.

The [proof](proof.json) records the source declaration, fresh MAP, full CFG, and exact relocations. It confirms the exception class via its VMT, the readable string resource via descriptor identity, and the binary-verified ABI of the resource loader. The body reproduces the anchored 84 bytes.

Run `verify.py` under an active guarded run to recompile and replay. To test an edit, create a separate clone, modify the invalid NULL Variant handling, update the proof, and [build the mixed EXE](../../recovered/README.md). In an owned process, verify the exception type and message on an invalid NULL Variant operation. Edit verification and in-game execution remain pending.
