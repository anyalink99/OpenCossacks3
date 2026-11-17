# Prepared x86 instruction output — 17 November 2026

Five installed full Pascal bodies / **785 indexed code bytes**, zero data or
outside-index bytes. [API, layouts and boundaries](../../recovered/pascal-tx64-encoding/README.md).

`proof.json` records fresh real Pascal/MAP/full CFG/ABI/relocation/exact replay,
16 actual type size/offset probes, native stream extent, five named boundary
contracts, exact readonly-cell obligations, ownership and five corruption
refusals. `inputs-sha256.json` pins source and transitive proof dependencies.
Existing checkers and historical frozen reports are unchanged.

The initial small const records passed by value, producing a 669-byte emitter
and 24-byte packers. One inspected ABI correction to `var` yielded the exact
653-byte emitter; packing probes still differed at 19 versus native 21 and were
excluded. State reset and three clearers matched immediately. `deferred.json`
preserves the decisions; source/DLL/MAP/log/disassembly archives remain in
`.local/tx64-encoding-20261117/`.

A wrong-binding negative initially referenced another equal readonly literal.
The unchanged generic linker permits literal equivalence and accepted that
proposal. A contract-only test alternative was rejected by automatic approval
review before execution as potentially weaker. The primitive test was restored
while the checker was inspected. The accepted alternative adds exact cell,
value, readonly and operand preconditions to the actual positive admission,
then calls unchanged full `prove_body`; that same combined function rejects
the negative. This adds an obligation without changing shared checkers or old
proofs. Full strengthened verification and all corruption refusals passed.

The two empty-set cells remain original data. Native packing kernels and the
already accepted scalar getter are explicit boundaries, with zero new credit
for their carriers/identities. No source-edit, CPU fixture, DLL execution or
game runtime was performed.

Run `verify.py` under a current claim. Normal verification freshly compiles and
compares frozen evidence and installation. `--freeze --install` is initial
acceptance, separate from aggregate full-EXE checkpoint. Measurement includes
failed probes, proof refusal and integration; resource use is not measured.
