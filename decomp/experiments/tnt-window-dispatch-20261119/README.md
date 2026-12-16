# TNT Message Dispatch and Unsubclassing

`IsInSubclassChain`, `WindowProc`, `MakeWMCharMsgSafeForAnsi`, and `UnSubClassUnicodeControl` are installed totaling 495 unique bytes. Fresh Delphi MAP, full CFG, relocation, and byte-exact replay confirm 157 handler bytes outside the fixed index. [Bounds](forecast.json) · [Proofs](proof.json)

The handler receives the existing `TMessage`, preserves the procedure chain, and translates wide characters for ANSI compatibility. Unsubclassing uses the registered TNT message. The control and transient list retain ownership of their objects.

After editing, build the [full EXE](../../recovered/README.md). Test wide characters, hints, text preservation, and restoring the prior window procedure on window destruction. These checks remain pending.
