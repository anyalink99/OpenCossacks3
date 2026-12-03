# Literal-pool tail fill, batch 4 (rule v2: pinned-symbol-bound pool end)

Owner decision 2026-12-03 (wave 13, Q-EXECB-2 / Q-EXECA-1): YES - a versioned rule may accept a pinned-symbol-bound
owned literal as the pool end. [rule.py](rule.py) = rule v2: it loads the SHA-pinned v1 rule of
[literal-pool-zero-fill-20261130](../literal-pool-zero-fill-20261130/README.md) and uses it unchanged (shape, the
installed routine at the gap end, the reader immediately before, emitted bytes `bytes(size)`); the pool binding is v1's
(round-DLL distance) **or** an absolute link-proof patch of the reader with evidence `pinned_symbol_binding` whose
native target lies in the declared preceding literal, the reader ending at or before it. witness.py (DCC32 pool
tail fixture), discover.py, physical.py, verify.py are batch 3's (prefix `literal_pool_fill_4_31/`).

**52 gaps, 153 B** (whole image; all 52 need v2 - none qualifies under v1), discovered on the guarded inventory of
3e61e6402 (5,601,244): `{"gaps": 52, "bytes": 153, "native_mismatch": 0, "readers": 52}`.
Source-edit and runtime stages are pending; full-EXE checkpoint pending.
