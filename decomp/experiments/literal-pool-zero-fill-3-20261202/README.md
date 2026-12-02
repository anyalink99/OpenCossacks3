# Literal-pool tail fill, batch 3

The rule, witness, per-gap evidence, emitter and checks of
[literal-pool-zero-fill-20261130](../literal-pool-zero-fill-20261130/README.md) through
[batch 2](../literal-pool-zero-fill-2-20261201/README.md), unchanged (rule.py and witness.py are byte-identical
copies; discover.py, physical.py and verify.py differ only in the chunk prefix `literal_pool_fill_3_31/` and the
module-name prefix), applied to the pools that became owned after batch 2 ran (compiled-literal-pools-2/-3,
compiled-literal-operands-2 of wave 11).

**1 gap, 2 B** at 0x535772: the zero bytes from the end of the owned literal at 0x535734 (read by Compile's layer
through a pinned link-proof patch at the round-DLL distance) to the next installed procedure at 0x535774
(ParseStatement). Scratch selection on the inventory after the LITS families (inv2):
`{"gaps": 1, "bytes": 2, "native_mismatch": 0, "readers": 1}`.

Source-edit and runtime stages are pending; full-EXE checkpoint pending.
