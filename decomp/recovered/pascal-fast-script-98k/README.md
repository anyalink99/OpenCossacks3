# Pattern-map world/grid coordinate conversions

Three exact Pascal methods replace194 indexed bytes. VectorToGrid reads X/Z from
a const12-byte vector and writes Col/Row to an8-byte point. WorldToGrid accepts
two Single values and produces the same centered grid coordinates. GridToVector
subtracts signed integer half-extents from column/row, writes X/Z as Single, and
preserves the caller's existing Y component. The retained native truncation
function004A6AA0 and signed division by2 behavior are unchanged.

The class extends the actual borrowed98j pattern-grid type; vector/point records
are ordinary owned values, while grid/row storage and lifetime remain native.
No source class/VMT or copied native data is installed. Reproduce source/MAP/full-
CFG/replay proof with `python decomp/experiments/fast-script-98k/verify.py` through
shared claim/run. Record shapes and caller ABI are recorded in abi.json.

Selection-fill recovery was deferred after one correction. Native pattern-map
allocation and selection geometry remain dependencies; their recovery and owned
pattern editing behavior are next steps. Runtime/full-image edits and lifecycle
tests remain unperformed in this increment; proof flags are false and the parent
integrates the common EXE. Exact coverage does not complete the pattern subsystem.
