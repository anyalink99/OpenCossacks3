# Original RTL108 exact source proof

Six original Pascal bodies /544 indexed bytes, with strict fresh compiler/MAP,
independent full native CFG bounds, checked ABI closure and exact address replay.
Unchanged original checkers are reused. ASM/DCU/identities and dependency-only
bodies do not receive source credit. Provenance pins the official source files.

Run `python tools/recovery.py run --claim CLAIM -- python decomp/experiments/fast-rtl-108/verify.py`.
The default verifier checks frozen inputs, freshly compiles and reproduces the
complete proof. No historical suite, runtime or edit test is invoked. Full EXE
comparison belongs to the aggregate checkpoint rather than each small layer.
