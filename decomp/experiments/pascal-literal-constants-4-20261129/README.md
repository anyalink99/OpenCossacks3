# Read-only literal objects of installed Pascal bodies (batch 4, attested by round proofs)

Batch 3 ([pascal-literal-constants-3-20261129](../pascal-literal-constants-3-20261129/README.md)) owned the floating-point
and typed constants that round proofs attest in `float_bindings`/`tconst_bindings`. Round builds also bind the other
read-only literal objects a body addresses: `literal_object_bindings` (the d7_literal_objects rule — PChar literals,
WideString literals, typed constants copied by `rep movsd` — bound only when the whole object is byte-identical in the
compiled and the native image) and, since round 211, `pchar_bindings`. This batch owns **140 literals in 15 chunks,
3 112 bytes**: 2 191 bytes of literal objects, 917 bytes of PChar literals and 4 bytes of floating-point constants of
rounds accepted after batch 3.

Each `source_attested_literals` row names its attesting proof (an accepted experiment, pinned by SHA-256) and list, the
attested target address, its extent ([spans.py](spans.py): a WideString object starts four bytes before the target;
an extent that a WideString and a plain reading could both explain is refused), the installed ledger body and the
link-proof patch that reads it, and its bytes. Rows sit beside batch 3's rows of the same chunk: `additions.json`
records exactly this batch's rows, and [physical.py](physical.py) peels only those. Selection
([generate.py](generate.py)) takes only bytes unowned in the physical inventory and inside the opaque reads of a chunk
with the checked emission route; 364 bytes lie in chunks without that route.

```powershell
python decomp/experiments/pascal-literal-constants-4-20261129/verify.py
```

Not done: emission of literal rows by the whole-image builder (as for batches 1–3, the full EXE stays byte-exact
through the opaque template), edited-image and runtime checks.
