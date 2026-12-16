# Matrix Transforms, Quaternions, and Frustum Planes

`TransformMath.pas` contains three complete Pascal bodies installed by the main mixed
build. The algorithms are matched against historical GLScene `Geometry` (0.9.1, 2003)
and `VectorGeometry` (1.0.0.0714, 2006); the exact version of the game's fork is not
established. API names are semantic correspondences to historical sources.

| API | Native VA | Bytes | Contract |
| --- | --- | ---: | --- |
| `MatrixDecompose` | `004A5218` | 1,079 | Reads a 64-byte matrix, writes 16 Singles: scale, shear, angles, translation, and perspective; returns Boolean |
| `QuaternionSlerp` | `004A6FA4` | 334 | Reads two 16-byte quaternions and Single `T`; returns a 16-byte result, selects the shortest arc, and calls native normalization |
| `ExtractFrustumFromModelViewProjection` | `004A7D00` | 293 | Reads a 64-byte matrix, returns six normalized 4-component planes |

## Types and Ownership

32-bit Delphi register ABI. `TAffineVector` is 12 bytes, `TVector` is 16, `TMatrix` is
64. A matrix is stored as four vectors/columns; transposing rows and columns changes
the algorithm. `TQuaternion` stores XYZ in the 12-byte `ImagPart` followed by Single
`RealPart`. `TFrustum` is 96 bytes; storage order is **left, top, right, bottom, near,
far**, even though `far` is computed before `near`. `TTransformations` is 16 Singles in
the order given by the `TTransType` enum.

All inputs and outputs reside in caller-owned memory. There is no memory
allocation/deallocation, no owning objects, and no managed fields. Input/output memory
must be valid and non-overlapping. Tests check sizes, input preservation, and guard
words around outputs. Zero norms, NaN/Inf, and degenerate planes have no separate
contract; external helper behavior remains native.

## Preserved Baseline Quirks

`MatrixDecompose` intentionally preserves the original code, including questionable spots:

- the result of `NativeVectorScale` is not written back to the rows; for a positive
  diagonal matrix, scale outputs equal the squares of the diagonal entries;
- the perspective branch passes an uninitialized `tinvpmat` into the transform; this
  branch is included in the full byte-exact proof but is not exercised by fixtures;
- zero `M[3,3]` and a degenerate affine determinant return `False` without writing output;
- `NativeArcSin` takes and returns **Extended**, not `Single`.

This is baseline recovery, not a bugfix for historical defects and not a claim of
mathematically valid decomposition for arbitrary matrices.

## Native Boundaries and Edits

17 native helpers are explicitly declared in the source. Addresses, prototypes, and ABI
evidence are recorded in `../../experiments/math-transform-recovery-20261025/source-provenance.json`.
Their empty bodies exist only for the compiler and are **never installed**. `COS`/`SIN`
from D7 match the full native bodies, but are runtime identities with no source credit.
`EPSILON2` is bound to the existing mutable `Single` at `008F4BD8`; changing the initial
value in the compiler carrier does not alter that game global. `Epsilon2Address` is a
compiler-only anchor and is not installed either.

Baseline:

```powershell
python decomp/decomp.py mixed build --project recovered
python decomp/experiments/math-transform-recovery-20261025/verify.py
```

For your own edits, first run `python decomp/decomp.py batch init --source recovered --project .local/my-transform`.
File to edit: `decomp/.local/my-transform/pascal-math-transform/TransformMath.pas`.
Build the full modified EXE via `python decomp/decomp.py mixed build --project .local/my-transform --allow-changes`.
This is a fixed-slot path: body length, instruction/address bindings, and public ABI
must satisfy the linker checks. Growing or restructuring the algorithm requires a
separate relocation backend; arbitrary editability is not claimed here. For new
baseline sources, accuracy is established by full compilation and EXE comparison.
In-game verification of edited behavior is outside this stage.
