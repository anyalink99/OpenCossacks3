# GLScene Math: 40 Installed Pascal Bodies

Two source-pinned historical carrier modules serve as inputs to real Delphi 7:
`2003/Geometry.pas` from GLScene 0.9.1 and `2006/VectorGeometry.pas` from 1.0.0.0714.
Original notices are preserved in the files themselves. This is a partial match against
the game's fork: the exact GLScene version of the entire engine is not asserted.

**Only the whitelist in `recovered/project.json` is installed: 40 complete Pascal
bodies / 2,923 new bytes.** Other functions in the carriers, their inline ASM, CPU
initialization, and built DLLs are neither installed into the game nor credited as
recovered source. The three bodies from the earlier stage remain in their separate
`pascal-math-transform` layer; there is no double counting.

## Supported API

Full list of addresses, overloads, prototypes, and source lines: [API.md](API.md).
Names from old GLScene are semantic correspondences; the detailed MAP links each
installed body to its exact source overload.

- points, XYZ/W copying, and scalar addition;
- scalar/vector interpolation, positive vector3/vector4 arrays, angular equality path;
  squared norm and component-wise scale/abs;
- scale/translation/combined and axis rotation matrices;
- perpendicular component, triangle normal, plane, and area;
- quaternion angle-axis, Extended degrees/radians and asin/acos, angle normalization,
  Single sign, max of three, and minimum clamp;
- sphere visible radius, box clipping wrapper, vector reflection, and reflection matrix;
- homogeneous-axis rotation wrapper and approximate `FastArcTan2`.

## Types, Units, and Ownership

32-bit Delphi ABI. `TAffineVector` is 12 bytes, `TVector`/quaternion is 16, `TMatrix`
is 64. Matrices are four columns; homogeneous W must not be treated as XYZ.
`TQuaternion` stores XYZ in `ImagPart` followed by scalar `RealPart`.
`QuaternionFromAngleAxis` takes **degrees**; rotation matrices take sine/cosine or
radians per their specific prototypes. Extended asin/acos/degrees use the 10-byte
scalar ABI and must not be replaced with `Single`. `VectorNorm(x,y)` returns the
squared length. `FastArcTan2(y,x)` is an approximation, not exact `Math.ArcTan2`.

Input/output memory belongs to the caller; these routines neither allocate nor free
engine objects or managed strings. Arrays require positive `n` and sufficient
contiguous memory. Array overlap, zero lengths, NaN/Inf, and degenerate geometric cases
were not verified. Normals for reflection/perpendicular are unit-length, quaternion
axis is non-zero; `SphereVisibleRadius` is verified for `distance > radius > 0`.

Native helpers keep their original addresses. Their named ABI bindings, exact
overloads, and typed global spans are listed in the proof reports. Mutable globals
(such as `vSIMD` and angular constants) belong to the engine; editing initial values in
a compiler carrier does not change those native storage slots. Historical math in
dependencies is used in CPU fixtures, not proved as native code by them. Legacy SIMD
branches were intentionally not enabled via special switches.

## Reproducibility and Edits

One documented carrier adaptation is `{$C-}` on the unit declaration line. It removes
absolute paths from assertion metadata in **uninstalled helper bodies only**. All
selected source routines are verified to contain no `Assert`; algorithm lines and line
numbers are preserved. Game native assertions stay original. Address references and
every byte of installed bodies are proved completely.

```powershell
python decomp/decomp.py mixed build --project recovered
python decomp/experiments/glscene-math-batch-20261025/verify.py
```

For your own edits:
`python decomp/decomp.py batch init --source recovered --project .local/my-glscene`.
Edit only an actually installed overload from `API.md`, then run
`python decomp/decomp.py mixed build --project .local/my-glscene --allow-changes`.
This is a fixed-slot path: public ABI, compiler root locations, lengths, and verified
instructions/references are constrained by the linker. Adding an unverified method to a
carrier or editing an uninstalled helper does not change the game. Growing or
relocating bodies requires a separate backend; general editability of all of GLScene is
not claimed. In-game behavior of edits was not tested in this step; the baseline is
defined by full-build byte matching without launching the game.
