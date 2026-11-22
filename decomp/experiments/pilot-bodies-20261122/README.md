# Install the October pilot bodies

The accepted ledger credits 80 functions (4,826 indexed bytes) whose only proofs
were October pilot reports: Ghidra RPC pilot/medium, the workflow calibration,
the Sol repeat, the complex-recovery probes, the REA pilot and the division
regression. Their Pascal was never added to the manifest, so the installed
source coverage was 4,826 bytes below the ledger. This experiment closes that
gap. It adds **no new source credit**: each body reuses the ledger interval its
pilot already proved, and the ledger VA set and byte totals do not change. The
experiment is registered in the ledger with this `verify.py`; its 80 entries gain
this proof and the installed layer as additional proof sources. The preflight
admits exactly that change (`tools/test_recovery_preflight_reuse.py`) and refuses
any other edit to an accepted entry.

The installed sources are the pilot texts themselves. `selection.json` pins each
origin file by SHA-256 and `prepare.py --check` regenerates the layer from it.
79 units are the whole pilot unit with only the `unit` header renamed. For
`005E9480` the routine's declaration and body are copied verbatim out of the
multi-routine `recovery-pipeline-20261016/frame-compiler/C3NativePrimitives.pas`;
the pass-2 rewrite of that function no longer compiles. Where a pilot had several
passing passes, the latest pass that proves today is used.

All 80 bodies were proved again from a fresh compile with the current carrier
profile (`d7-save-closure-no-carrier-assert-literals-v1`), MAP ownership,
complete source/native CFG, exact instruction replay and exclusive interval
ownership. Nothing in the old pilot reports was reused as proof. Two bodies
(`004CC794`, `006AFABC`) carry a try/finally frame; the carrier's
`System.@HandleFinally` is bound to the native finally runtime `00404D1C`.

Calls into unrecovered game code go through 77 declared native boundaries in
`targets.json`. 68 stubs encode their target in the name (`dep_<VA>`); 9
(`GetRoot`, `GetPool`, `RemoveNode`, ...) take it from the pilot's own submission
records, listed under `declared_from`. Every external call target in the proofs is
one of these boundaries or the finally runtime. Stub bodies only give calls an
address: they are not installed and get no credit. Six abstract virtual slots in
`004EC3E8` are dispatch declarations, not boundaries.

Names and prototypes remain the pilots' hypotheses (`sub_<VA>`); they are not
original declarations. Run

    python decomp/experiments/pilot-bodies-20261122/verify.py

through the claim guard to reproduce the proof. A source edit and runtime check
of these bodies are pending; the full-image check belongs to the publication
checkpoint.
