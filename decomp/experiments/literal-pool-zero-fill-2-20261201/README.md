# Literal-pool tail fill, batch 2

The rule, witness, per-gap evidence, emitter and checks of
[literal-pool-zero-fill-20261130](../literal-pool-zero-fill-20261130/README.md), unchanged (rule.py and
witness.py are byte-identical copies; discover.py, physical.py and verify.py differ only in the chunk prefix
`literal_pool_fill_2_31/` and the module-name prefix), applied to the pools that became owned after it ran:
the 2026-11-30 evening literal families (compiled-string-literals, compiled-literal-operands) and
compiled-literal-pools-20261201.

**87 gaps, 212 B** after the pools of 87 installed routines: zero bytes from the end of the routine's last
owned literal to the next installed procedure, where the routine immediately before the gap reads that literal
through a pinned link-proof patch at the round-DLL distance.

Selection on the scratch ROOT after linker-alignment-fill-21-20261201 and compiled-literal-pools-20261201 were
installed (inventory of that tree): `{"gaps": 87, "bytes": 212, "native_mismatch": 0, "readers": 87}`.

## Not covered

Zero tails after literals that no adjacent installed routine binds (readers elsewhere, typed constants, or
literals not owned yet): about 290 B of the census class `zero fill data->code`.
