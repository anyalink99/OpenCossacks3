# FOW resize and pattern-map byte operations

Five exact Pascal methods replace455 indexed bytes. Renderer Resize delegates both
existing LOS and fade grids to their native resize services and clears Initialized.
Pattern Clear zeros every existing byte, GetValue returns zero outside bounds,
SetValue ignores out-of-range coordinates, and Flood marks a connected zero region
within its rectangle. Flood retains the original recursion and valid-seed
precondition; no new checks or algorithm substitutions are added.

The renderer view borrows native fields: time storage+A0, initialized+C4, LOS+C8,
fade+CC, reusing real98e grid types. The pattern-grid view borrows ColCount+A0,
RowCount+A4 and row-pointer array+A8. Every row remains native-owned; array types
provide indexing only. Do not allocate/copy/free these views as native owners.
Neither recovered body constructs or destroys a native object. Native resize
007622C4/00762DF8 retains grid and cell allocation ownership.

Flood source order is Row,Col,MinRow,MinCol,MaxRow,MaxCol: D7 places MaxCol nearest
the return address. Recursive calls preserve all four bounds exactly. Native
pattern-map scripts supply caller evidence; row/column roles are kept explicit.
Reproduce source/MAP/full-CFG/replay proof with
`python decomp/experiments/fast-script-98j/verify.py` through shared claim/run.

Renderer initialization remains deferred after one correction, and pattern-map
allocation/geometry conversion plus native resize remain dependencies. Next work
is their source recovery and owned render/pattern behavior tests. No runtime,
full-image edit or historical test ran in this increment; proof flags are false
and the parent integrates the aggregate EXE. Exact coverage does not establish a
completed subsystem or source-owned native lifetime.
