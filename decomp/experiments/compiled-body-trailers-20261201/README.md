# Body trailers from a fresh compile of the installed layer

After the last reachable instruction of a routine Delphi 7 still emits bytes that belong to that routine:

* the end RET the compiler appends after a BASM body that ends in JMP or RET (Error, _LStrFrom*, __lldiv,
  _VarAdd, ObjectDispatch, Backwards_SSE ...), and the epilogue after a call that does not return
  (`raise ... at ReturnAddr`, _Halt0);
* zero or code fill up to the next four-byte boundary, and occasionally a pool constant.

An installed body's extent stops at its last reachable instruction (the prover's bounds walk stops at the JMP:
wave 6 SMALL, rule candidate `d7-basm-dead-end-ret`), so these bytes stayed native. This family owns them as
data from the body's own round compile, without re-extending any accepted row:

* **Anchor** ([discover.py](discover.py) `anchors`): an installed body of a compilable layer (plan.py of
  compiled-typeinfo-tails-20261130) with a link-proof `compiled_va`; native end `va + size`, compiled end
  `compiled_va + size`.
* **Piece**: the maximal unowned run that starts exactly at the native body end, inside one opaque read, outside
  every excluded reservation, ending on a four-byte boundary.
* **Value**: the same number of bytes at the compiled body end of a fresh DCC32 compile of that layer. Selected
  only when equal to the native bytes. Emission through the accepted editor-type-declarations emitter
  (`compiled_body_trailers_31/`), row format and checks of compiled-literal-operands-20261130.

No value is taken from the native image; the native bytes are only compared.

## What this batch owns (scratch base = 88a49837a + FRAG families 1-4)

**301 pieces, 1,053 B from 82 layers** on the proposal base (installed: 299 pieces, 1,058 B from 80 layers, see
INTEGRATION.md): 182 dead end-RET/epilogue tails (633 B, 177 pieces open with `C3`),
fills after code that the alignment rules do not take (zero before a typed constant, fill before an unowned
neighbour: 267 B), one pool constant (137 B), 16 B of strings.

## Checks (verify.py)

Pins; every row starts at the native end of an installed body of its layer whose compiled end is the row's
compiled address; every layer compiled afresh and the piece bytes equal the row value; the value equals native;
the accepted verifier inverts every selected byte, reassembles each chunk with NASM and requires the native
chunk; `--install` writes the chunks, rows and proof.json.

## Not covered

73 pieces, 5,484 B, where the bytes after the compiled body differ (the round DLL places another routine or a
different pool there, or the native run continues into code/data of another routine). If the owner prefers the
prover route for dead tails (re-extending accepted rows by the compiler's own end-RET), this family's 633 B of
`C3` tails should not be installed; the other 420 B are unaffected.
