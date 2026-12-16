# Corona Tangent Lookup Table in GLScene Imposter

`TGLStaticImposterBuilderCoronas.PrepareCoronaTangentLookup` installs 346 unique indexed Pascal bytes in `[0055E79C,0055E8F6)`.

The body from `GLImposter.pas` operates on a borrowed view of the collection. Native VMT and RTTI confirm the owner, the array field at offset 28, and the 12-byte record size. The native table lookup confirms the upper bound at offset 4 and the corona reference at offset 8. The final upper bound receives `1e30`, matching the native instruction; the pinned reference source assigns that value to the lower-bound field.

Re-run verification with `python decomp/experiments/glscene-corona-tangent-20261122/verify.py`. Fresh compilation, MAP, ABI, full CFG, relocations, ownership, and exact replay are verified. Native dependencies include collection item access and typed Delphi dynamic-array operations; the native lookup remains unchanged. Full checkpoint, source-edit check, and behavioral verification remain pending. The editable behavioral scenario covers preparing and selecting coronas at the lower bound, between coronas, and at the upper bound.
