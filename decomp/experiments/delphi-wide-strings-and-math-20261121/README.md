# Math Overloads, Registry, and Delphi TWideStrings

Nine math bodies, both `TRegistry` constructors, and three `TWideStrings` methods have been recovered. The harness uses copies of `Math.pas`, `Registry.pas`, and `WSDLIntf.pas` from the pinned Delphi 7 snapshot. For eight `Min`, `Max`, and `InRange` overloads, the full Pascal signature, argument passing, return type, and stack cleanup size are matched across both builds.

`TRegistry` preserves both the default signature and the explicit access-mask overload. `TWideStrings.Create` allocates `TList` through its verified VMT slot. `Get` and `IndexOf` access the `WideString` field at offset 0; they leave ownership of existing entries to the native list and rely on standard Delphi managed-string semantics. For `Clear`, verification revealed an 8-byte native `TWString` versus a 4-byte declaration in the snapshot. Because `Clear` frees records via RTTI, its installation is deferred until the full layout is confirmed.

```powershell
python decomp/experiments/delphi-wide-strings-and-math-20261121/verify.py
```

The editable sources live in `decomp/recovered/pascal-delphi-wide-and-math`. After editing, refresh the local proofs, then run the image build and behavioral check per [CONTRIBUTING](../../../CONTRIBUTING.md). Sources in this batch have so far been verified for exact byte reproduction; a standalone edit demonstration and in-game execution remain pending.
