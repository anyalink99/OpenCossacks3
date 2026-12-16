# VCL Menu BiDi Direction

`TMenu.SetParentBiDiMode` totaling 14 unique bytes outside the fixed index is installed. Fresh Delphi MAP and RTTI confirm the source and native bounds. Full CFG, ABI, relocations, and byte-for-byte replay are verified. [Bounds](forecast.json) · [Proof](proof.json)

The `ParentBiDiModeChanged` call goes through the zero-argument overload. Both overloads are distinguished by MAP and Pascal declarations. The full body of the called overload is verified along with `FindControl` and `SetBiDiMode`, which use existing owners.

After editing, build the [full EXE](../../recovered/README.md) and test menu direction inheritance from the parent form in an isolated copy. This behavior check is pending.
