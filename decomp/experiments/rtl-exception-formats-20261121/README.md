# Delphi Exception format constructors

The existing RTLProbe123 carrier emits both constructors in one Delphi 7
build. The MAP line table selects the PResStringRec overload of CreateResFmt.
The verifier checks allocation, the saved constructor flag, both managed
cleanup paths, the relocated handler and continuation, and the RET 8 ABI.
It then replays all address operands to reproduce both original bodies.

The resource loader, formatter and exception runtime retain their current
owners. No code credit is added for these dependencies. Source-edit and
in-game verification are pending.
