# Delphi 7 exception frames

Five scoped Delphi probes produce 26 editable bodies covering 5,204 unique
installed bytes. Of these, 1,774 bytes lie outside the historical index.

The proof covers native and compiled frame registration, normal unlink and
skip, nested finally continuations, catch-all and typed dispatch, completion or
rethrow, and every reachable instruction and exception-table byte. The named
stock runtime spans are checked independently. The source verifier establishes
ownership from paired MAP names, VMT or message slots, or exact accepted direct
callers. Retained runtime and data targets carry no source credit.

Run `verify.py` with the pinned recovery Python for a fresh Pascal/MAP replay.
Run `check_installation.py decomp/game/cossacks.exe` from the repository root to
exercise the production callback on only the switch and exception slots. The
test compiles the declared probes and compares the restored slots in memory.

A changed body requires fresh proofs for this profile. The source-edit and
runtime stages remain pending.
