# Executable-buffer ownership — 17 November 2026

Four newly installed full Pascal bodies / **243 code bytes**: 152 indexed and
91 outside-index, zero data. [API, ownership and remaining dependencies](../../recovered/pascal-ds-code-buffer/README.md).

`ownership.json` predates candidate compilation. Four independent native VMT
`+54` witnesses establish entry `0051F8A8`; the unchanged full CFG checker closes
its 91-byte body at RET `0051F902` before independent entry `0051F904`. The
verifier rejects overlap with frozen indexed owners, other source layers and
accepted ledger, and reproduces the full native ownership graph. A catalog's
conditional candidate is not used as proof of ownership.

`proof.json` contains fresh real Pascal/MAP/full CFG/ABI/relocation/exact replay,
four source offset checks, 96-byte common borrowed prefix/native extent checks,
seven explicit boundary contracts, named compiled/native Kernel32 import
identities, live error-cell binding and five targeted corruption refusals.
`inputs-sha256.json` pins sources and transitive proof dependencies; old checkers
and historical frozen reports are unchanged.

All four source bodies matched without source-code correction. Initial proof
bindings used a nonexistent Windows.Sleep MAP name; actual Sleep is declared by
SysUtils, while the other wrappers belong to Windows. MAP and PE imports resolve
that distinction independently. The unaltered strict linker then accepts all
four bodies. `deferred.json` preserves this failed proof-setup attempt; local
source/DLL/MAP/log/CFG archives remain in `.local/ds-code-buffer-20261117/`.

The fixed index and ledger already contain the six-byte protection-policy
helper `0051F140`; it is reused and receives zero new credit. Runtime memory
manager, program metadata and error-counter storage remain original boundaries.
The native empty-install branch's uninitialized locals are preserved and
documented, not repaired or presented as validated behavior.

Run `verify.py` under the shared claim. Normal verification freshly compiles
and compares to the immutable report and installed manifest. `--freeze --install`
is the initial development acceptance operation. Aggregate full-EXE checkpoint,
source-edit and runtime have separate evidence; the latter remain pending.
The ongoing journal `.local/measure-ds-tx64-20261117-01.jsonl` includes rejected
proof-binding attempts and integration time. Resource use is not measured.
