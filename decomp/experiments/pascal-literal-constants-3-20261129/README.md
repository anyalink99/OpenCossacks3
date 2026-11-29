# Read-only literals of installed Pascal bodies (batch 3, attested by round proofs)

Delphi 7 places the floating-point and typed constants a procedure reads next to its code. Batches 1–2 bound such a
literal through the `dependency` of its link-proof patch (SHA-256 of the compiled literal). Template rounds bind them
through the round build's own rules instead: `float_bindings` and `tconst_bindings` compare the compiled literal with
the native bytes and record native address, width and the native bytes (or their SHA-256) in the round's `proof.json`,
which the round's `verify.py` rebuilds from a fresh Delphi 7 compilation. Their patches carry no dependency, so the
earlier batches left them unowned.

This batch owns **1 561 literals in 58 chunks, 6 625 bytes** (1 040 `Single`, 1 `Double`, 520 raw-byte values). Each
`source_attested_literals` row names:

* its attesting proof — an experiment of `recovery/accepted.json`, pinned by SHA-256 — and the list there that holds the
  literal's native address, width and bytes;
* the installed ledger body and the `literal_read` patch that reads it (native target = the literal);
* its value (Single/Double when the bytes round-trip exactly, raw bytes otherwise).

Selection ([generate.py](generate.py)) takes only bytes unowned in the physical inventory and inside the opaque reads of a
chunk with the checked emission route (as batch 2); 364 bytes lie in chunks without that route and stay as they were.
[physical.py](physical.py) is the inventory adapter: `prior_manifest` peels this batch's rows, `owners` re-checks every
attestation, binding and native byte. [verify.py](verify.py) runs both on the installed manifest.

```powershell
python decomp/experiments/pascal-literal-constants-3-20261129/verify.py
```

Not done: emission of these rows by the whole-image builder (like batches 1–2, the canonical chain of iteration 149 does
not emit literal rows; the full EXE stays byte-exact through the opaque template), publication route, edited-image and
runtime checks.
