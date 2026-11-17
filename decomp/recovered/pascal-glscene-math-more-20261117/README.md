# Additional GLScene math methods

Twenty-two original Pascal methods add 991 unique indexed code bytes to the
main mixed build. With the previous 40, the math carriers install 62 bodies and
3,914 indexed bytes. Twenty compile from GLScene 0.9.1 `Geometry.pas`; two compile
from the 2006 `VectorGeometry.pas`. The selected overloads, prototypes and
source lines are in `../../experiments/geometry-more-20261117/selection.json`.
The companion proof records fresh Delphi 7 MAP, full CFG, typed constants,
named ABI boundaries, strict relocation and exact replay.

The methods expose vector construction/copy and related scalar geometry through
the source types of those units. `TAffineVector` is 12 bytes, `TVector` and
quaternion 16, and `TMatrix` 64 under the 32-bit Delphi ABI. Callers own input
and output storage; these selected routines do not allocate engine objects.
Native helpers, mutable globals, VMTs and all unselected GLScene methods remain
native dependencies. The installed code replaces only the 991 proved bytes.

Reproduce the proof and whole image under an owned coordination claim:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/geometry-more-20261117/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
```

For intentional edits, copy the project to `.local/my-glscene` using
`python decomp/decomp.py batch init --source recovered --project .local/my-glscene`,
then run `python decomp/decomp.py mixed build --project .local/my-glscene --allow-changes`.
The fixed slot and ABI restrict supported edits. Source edit and runtime behavior
for these additional methods remain pending; removing native helpers needs a
separate ownership and behavior proof.
