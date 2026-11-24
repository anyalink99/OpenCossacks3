# Read-only literals of installed Pascal bodies

Delphi 7 places the read-only literals a procedure reads (floating-point constants, other
typed literals, immortal AnsiString objects) next to its code. Every accepted link proof
records, per patch, the native literal address and the SHA-256 of the literal that the
compiler produced from the Pascal source (`dependency`). The mixed build now writes such a
literal from its value instead of copying it, after checking against the installed body's
link proof that the encoded value hashes to the compiled literal.

638 literals in 55 chunks, **3,256 bytes**: 287 `Single`, 54 `AnsiString` objects and 297
raw-byte literals (values that are not an exact Single/Double). Literals whose native bytes
differ from the compiled literal (846 bytes), already owned ones, and ones outside a chunk
with the checked emission route (465 bytes) stay as they were.

[generate.py](generate.py) selects the literals from an inventory; [physical.py](physical.py)
re-checks every binding (ledger body, patch, hash, address) and the native bytes. Not done:
publication route, edited-image and runtime checks.
