# Delphi Variant comparisons

[The editable Delphi unit](../../recovered/pascal-variant-source-probe-20261121/C3StockVariants.pas) supplies comparison of custom variants, normalization of varAny operands, and recursive dispatch for by-reference values. The unit name is the only change to the Delphi 7 reference. [The producer](../../recovered/pascal-stock-variant-operators/VariantOperationProbe.dpr) retains the public comparison operators and their private implementations.

| Routine | Native VA | Installed bytes |
|---|---|---:|
| VarCompareAny | 0041F36C | 212 |
| VarCompareRare | 0041F800 | 1,053 |
| VarCompare | 0041FC20 | 103 |

The [verifier](verify.py) compiles the producer, checks the detailed MAP source lines and the complete native and compiled control-flow graphs, validates the call and cleanup paths, and replays every instruction and address field. Each of the six comparison operators loads its own operation number and calls the same dispatcher. Their named native entry points independently identify VarCompare. Earlier verified call sites identify the overloads, the varAny callback and the Boolean comparison table. The native interval of the dispatcher also has a frozen owner in the address index.

1,368 distinct bytes are installed in this batch, including 59 bytes outside the historical index. The compiler-provided Variant unit, the operator wrappers and the typed data receive no credit here. The installed code retains the original calls to the runtime, user-defined comparison handlers and cast-error handling. Source-edit and runtime checks are pending. [Frozen proof](proof.json)
