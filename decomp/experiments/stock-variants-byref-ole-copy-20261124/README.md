# Delphi by-reference Variant copy and OLE string conversion

[The editable Variant unit](../../recovered/pascal-variant-source-probe-20261121/C3StockVariants.pas) handles the by-reference Variant type switch and conversion of an ANSI string to an OLE Variant through a temporary WideString. [The Pascal producer](../../recovered/pascal-stock-variants-byref-ole-copy/VariantCopyProbe.dpr) holds both routines and the accepted caller needed to identify the private copy helpers.

| Source routine | Native VA | Installed bytes |
|---|---|---:|
| VarCopyByRef | 00419FD4 | 469 |
| _OleVarFromLStr | 0041E2C0 | 79 |

[The verifier](verify.py) checks all switch targets and table entries in the by-reference copy, both complete control-flow graphs, source lines, every relocated operand, and replay into the original intervals. The named VarCopy entry and the accepted VarOp caller anchor the consecutive copy helpers on both sides. The previously accepted VarCopyNoInd routine calls VarCopyByRef at offset 13. The OLE conversion calls the named WideString conversion and cleanup routines and the accepted Variant writer for WideString. A scanner also produced an equal-sized ShortString candidate with different callees. Its string type and ownership are incompatible with the native body.

The installed total is 548 unique bytes, including 96 outside the historical index. Tables within the case body are included once. External helper entry points, data and runtime routines receive no additional credit. Native backing storage for variants and OLE strings remains managed by the runtime. Source-edit and runtime checks are pending. [Frozen proof](proof.json)
