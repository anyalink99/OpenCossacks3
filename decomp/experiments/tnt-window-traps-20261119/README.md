# TNT Window Trap Management

`FindOrCreateWinControlTrap`, nested `GetObjectInstance`, `SubClassWindowProc`, and `SubClassControl` are installed totaling 355 unique bytes. Fresh Delphi MAP, full CFG, relocation, and byte-exact replay are verified. [Bounds](forecast.json) · [Proofs](proof.json)

The lookup body reuses an existing trap from the transient list or delegates creation to the constructor. The list and instance remain owned by TNT. The `WindowProc` procedure and instance fields are updated together. Original handlers and text are preserved through existing methods. The handler's full CFG confirms the call boundary; its body remains in the original EXE.

After editing, build the [full EXE](../../recovered/README.md). Test window recreation, absence of duplicate traps, text preservation, and restoring the original handler on destruction. These checks remain pending.
