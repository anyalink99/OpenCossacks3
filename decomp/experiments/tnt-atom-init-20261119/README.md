# TNT Win32 Atom Initialization

`InitAtomStrings_D6_D7_D9`, `InitAtomStrings`, and `InitControls` are installed totaling 253 unique bytes. Fresh Delphi MAP, full CFG, relocation, and byte-exact replay are verified. Twelve bytes of `finally` cleanup are verified outside the index. [Bounds](forecast.json) · [Proofs](proof.json)

The procedures format atom names from the process, thread, and control module identifiers. Both strings are proven to be written to the exact cells read by `GlobalAddAtomA` registration. TNT stores the 16-bit atom values and releases them during finalization.

After editing, build the [full EXE](../../recovered/README.md) and verify registration of both atoms, behavior of dependent controls, and atom cleanup on exit. These checks remain pending.
