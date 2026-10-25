# Geometry follow-up: six bodies, 563 indexed bytes

This separate layer preserves the first batch's frozen inputs. It adds:

| Function | Native VA | Complete bytes |
| --- | --- | ---: |
| MatrixToDouble | 004A3D40 | 111 |
| TransformPoint | 004A4964 | 83 |
| TransformDirection | 004A4A04 | 74 |
| MaxVector4 | 004A6DAC | 67 |
| Between | 004A6B30 | 76 |
| PointInPolygon | 004A6EF0 | 152 |

`CoverageGeometry.pas` lives under `recovered/pascal-coverage-math/geometry`.
All routines use caller-owned unmanaged values; no native helper boundaries,
allocations or compiler placeholders are needed. Distinct destination buffers
must not overlap input matrices/vectors. Single matrices contain 16 components
in 64 bytes; the conversion destination contains 16 Doubles in 128 bytes.
Point transforms include translation, direction transforms omit it.

`PointInPolygon` preserves Delphi's open-array ABI, including both hidden high
indices. Empty arrays and mismatched X/Y lengths return false. The ray-crossing
algorithm keeps the original half-open boundary convention: for the tested
axis-aligned square the left/lower edges belong, right/upper edges do not.
It does not provide a new universal on-edge classification rule. `Between`
accepts either order of inclusive limits. Floating comparisons retain original
x87 behavior; no new NaN or exception-handling contract is asserted.

The top-level `integrate.py` adds both independent layers and still adds this
layer when the first already exists. Local combined integration rebuilt the
entire EXE exactly at SHA-256
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`:
873 Pascal bodies in the main build. Together the two batches add **19 new
bodies / 1,795 unique indexed bytes**; the denominator and outside-index count
are unchanged.

Fresh verifier:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/coverage-math-20261025/batch02/verify.py
```

It verifies archive/source hashes, recompiles and reproves all six complete
bodies, then runs **607 real compiled Pascal checks** with no substituted
helpers. Tests cover a polygon grid in both winding orders, empty/mismatched and
degenerate arrays, boundary conventions, reversed/equal ranges, all sixteen
Single-to-Double conversions, and transformed point/direction distinctions.
The game is not launched. `pass01` contains the complete compiler carrier,
source, MAP, DLL, compiler log and strict proofs; Ghidra decompilation/CFG and
native preflight are archived separately. A scalar-factor addressing variant
of Lerp4 remained nonexact and is excluded without weakening the checker.
