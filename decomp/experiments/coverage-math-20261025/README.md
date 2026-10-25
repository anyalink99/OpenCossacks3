# Vector and matrix source recovery, 25 October 2026

This increment installs **13 new complete Pascal bodies / 1,232 unique indexed
bytes**. All entries were absent from the accepted ledger at selection. The
fixed index and its denominator remain unchanged. There is no outside-index
credit and no source credit for `NativeSinCos`.

The layer provides three-component interpolation and weighted sums, cross
products over three/four-component borrowed inputs, axis rotations, matrix
interpolation/equality and accumulated transformed directions/points. The
259-byte interpolation traverses all sixteen matrix components in native
column-stride order; the 198-byte equality routine preserves the exact x87
comparison/branch behavior rather than replacing it with integer comparisons.

`decomp/recovered/pascal-coverage-math/CoverageMath.pas` is the development source.
Vectors are 12 or 16 bytes and matrices are 64 bytes. All inputs/outputs borrow
caller-owned unmanaged storage; nothing is allocated or freed. Distinct outputs
must not overlap source vectors/matrices. `RotateYInPlace` intentionally supports
in-place mutation; `RotateY4View` reads a four-component input view and writes
exactly twelve bytes through an explicit `TVector3` output. It does not promise
to initialize a fourth component. Directions ignore matrix translation while
points include it. Interpolation permits extrapolation.

The sole native boundary, `NativeSinCos` at `004A6634`, retains the existing
Delphi register/stack ABI. Its empty compiler carrier declaration is not installed
or counted. The generic address linker and MAP/CFG checker are unchanged. Every
accepted function has independent indexed ownership, native bytes, complete MAP
and reachable-CFG bounds, and an exact full-body address-resolved proof.

Integration is intentionally separate from shared manifest/ledger edits:

```powershell
python decomp/experiments/coverage-math-20261025/integrate.py
python decomp/decomp.py mixed build --project recovered
```

`integrate.py` adds only `layer.json`, refuses overlap, and is idempotent when the
same layer is already present. Local integration rebuilt the entire 867-body
Pascal mixed EXE with the original SHA-256
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.
The parent integration owns the shared ledger and documentation updates.

Fresh verification, suitable for guarded `validate --proof-script`:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/coverage-math-20261025/verify.py
```

It checks frozen archive hashes, recompiles all thirteen bodies, repeats complete
strict proofs and executes **663 checks** in a compiled owned Pascal fixture.
Checks cover matrix endpoints and every component, cross-product orthogonality
and antisymmetry, translation distinctions, 25 angles of rotation/inverse/norm
invariants, quarter turns, in-place consistency and an output canary. Only the
fixture's `NativeSinCos` body uses `System.Sin/Cos`; this explicitly does not
prove the native boundary or rendered game behavior. No game process is run.

`pass01/` freezes source, carrier DPR/DLL/MAP/compiler.log and all proofs;
`evidence/` contains saved-project Ghidra decompilation and CFG responses.
The native instruction listing and original/fresh verification reports are
retained. Raw proof bytes use `-text` before Git staging and are hash checked.
Three scalar x87-return candidates were rejected after bounded source attempts;
their larger compiler-generated temporaries/return stores did not match the
native bodies. They are excluded from the production API and layer; the checker
was not weakened to accept them.
