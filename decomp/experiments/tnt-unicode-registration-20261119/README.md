# TNT Unicode Window Registration and Initial Subclassing

`RegisterUnicodeClass`, `InitWndProcW`, and `SubClassUnicodeControl` are installed totaling 615 unique bytes. Procedure bindings are confirmed by fresh Delphi MAP, full CFG, relocation, and byte-exact replay. Boundaries of 245 off-index bytes are confirmed by call sites and handler registration. [Bounds](forecast.json) · [Proofs](proof.json)

Registration uses the existing `TCreateParams` and Win32. The initial window procedure retrieves the borrowed `CreationControl` reference, assigns the Unicode procedure and window properties, then clears the reference. Traps remain owned by the existing component list. List initialization and the sources of both Win32 atoms are verified.

After editing, build the [full EXE](../../recovered/README.md). Test Unicode window creation and recreation, initial message delivery, component instance preservation, and trap cleanup. These checks remain pending.
