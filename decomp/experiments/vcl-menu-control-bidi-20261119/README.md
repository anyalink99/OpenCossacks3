# Menu BiDi Mode Change from a Control

The overload `TMenu.ParentBiDiModeChanged(AControl: TObject)` totaling 42 indexed bytes is installed. A fresh MAP distinguishes both overload implementations, and the inline type cast is verified against class `TControl` and the exact `System.@AsClass` call. Full CFGs, ABI, relocations, and replay are confirmed. [Proof](proof.json)

`SetBiDiMode` and the type cast use existing owners. After editing, build the [full EXE](../../recovered/README.md) and test inheriting direction from a passed control and handling an incompatible class in an isolated copy. These behavior checks are pending.
