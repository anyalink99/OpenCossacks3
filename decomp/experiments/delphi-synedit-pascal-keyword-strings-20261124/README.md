# SynEdit Pascal highlighter keyword strings

This round recovers 111 immutable Delphi AnsiString objects from the Pascal highlighter. The literals are the keyword arguments to `KeyComp` in 73 routines with accepted instruction proofs. The highlighter's existing string pointer operands identify each native object.

The verifier freshly compiles the Pascal source with both Delphi 7 settings used by the accepted routines. It compares the MAP-owned routine bytes and address bindings with the accepted proofs and checks each complete string object, including its reference count, length and NUL terminator. The installed typed fields generate those objects in the mixed build. The scoped build gives the same result after changing every selected input byte in `opaque.bin`.

The physical inventory credits 1,682 bytes. Alignment between strings remains outside the claimed intervals. Runtime and source-edit verification are pending.
