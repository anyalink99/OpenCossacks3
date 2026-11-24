# Delphi Variant-to-Double conversion and custom deep copy

[The stock Variant unit](../../recovered/pascal-variant-source-probe-20261121/C3StockVariants.pas) supplies _VarToDouble and VarCopyNoIndDeep. The first dispatches across immediate and referenced types, recursively handles a referenced Variant and delegates string, custom, any and OLE cases. The second asks a custom type to copy the value or calls the operating-system helper.

| Routine | Native address | Installed bytes |
|---|---|---:|
| VarCopyNoIndDeep | 00419FA0 | 51 |
| _VarToDouble | 0041BDE0 | 885 |

[The verifier](verify.py) rebuilds the source, checks detailed MAP line ownership and proves both complete graphs. The previously accepted RealOp call identifies the double dispatcher. Four named conversions, two checked call sites in _VarToIntf and a floating-point divisor account for the external dependencies. In both emitted currency branches FDIV reads a four-byte 10000.0 operand at the next aligned address after the function. The previous copy-family proof anchors VarCopyNoIndDeep between VarCopy and VarCopyNoInd. The numeric overload of FindCustomVariantType and the OS fallback preserve custom-copy behavior.

The installed code and its two switch tables occupy 936 unique bytes, including 168 outside the historical index. The floating-point divisor and external runtime remain dependencies. Source-edit and runtime checks are pending. [Frozen proof](proof.json)
