# Arbitrary-axis rotation: two bodies, 326 indexed bytes

The final bounded batch recovers `AxisRotation` (`004A3F34`, 263 bytes) and
`RotateAxis3` (`004A3A84`, 63 bytes). This brings the math lane to **21 new
complete bodies / 2,121 unique indexed bytes** across three independent layers.
No new outside-index bytes or denominator changes are claimed.

The source under `recovered/pascal-coverage-math/axis` constructs the complete
64-byte Rodrigues rotation matrix from a borrowed three-component axis and a
Single angle in radians. The wrapper uses a temporary matrix/result before
updating its caller-owned 12-byte vector. There are no allocations or managed
fields. Axis, matrix result and vector storage must remain valid and separate
for the call. The helpers `NativeSinCos`, `NativeNormalize` and
`NativeTransform3` are explicit native ABI boundaries; their compiler carrier
bodies are never installed or counted by this layer. Zero-axis behavior is not
established here because normalization remains external.

The native arbitrary-axis matrix uses the opposite sign convention to the
earlier fixed-axis `RotateY3` example. With the owned helper fixtures,
`RotateAxis3((2,3,4),(0,2,0),Pi/2)` yields `(-4,3,2)`. The source preserves the
native coefficient ordering and sign rather than changing it to match an
intuitive convention.

Each entire body has independent indexed ownership and fresh MAP/reachable-CFG
proof. The native `1.0` scalar outside the code range is bound by the existing
strict read-only literal identity check and earns no source credit. No generic
checker was changed. The debug disassembler stops naturally at undecodable
alignment/literal bytes; it does not determine acceptance or body bounds.

Fresh verifier:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/coverage-math-20261025/batch03/verify.py
```

It checks archived bytes, recompiles/reproves both functions and executes
**2,527 compiled Pascal fixture checks**. Tests cover three nonzero axes,
25 angles, axis-magnitude invariance, zero-angle identity, homogeneous fields,
unit/orthogonal matrix columns, inverse rotation, preserved vector norm and a
signed quarter turn. Fixture implementations of the three native boundaries
are explicit; no game, native normalization implementation or zero axis is
tested. `pass01/` freezes the complete successful compiler carrier and proofs;
Ghidra decompilation/CFG evidence is retained for all four claimed candidates.
Two 4D wrappers stayed nonexact after bounded copy-order variants and are
excluded from the API/layer without relaxing comparison.

The top-level integrator discovers all three separate `layer.json` files and
adds missing layers without rewriting earlier frozen proofs. Combined full-EXE
validation is recorded in `main-build-report.json`.
