# Terrain generator mask snapshot

TTerrainMask98.SnapshotMask copies the existing square placement mask into its
existing snapshot grid. Both dimensions use the outer source length, preserving
the native rectangle assumption and exact iteration order. The borrowed native
view extends TTerrainSlope98 with dynamic Byte row arrays at offsets A4 and A8.
The call requires live, preallocated rows. It copies individual bytes and leaves
array references, allocation, and ownership with the terrain generator.

The Delphi dynamic-array high helper remains a named native binding. The view
shares the stage98y terrain prefix and stage81 row dependencies.

Edit TerrainMask98.pas and reproduce the original baseline with
`python decomp/experiments/fast-script-98z/verify.py` through shared claim/run.
After an intentional edit, use the mixed build described in CONTRIBUTING.md and
exercise snapshot/restore in an isolated placement generator fixture. The edited
build and placement fixture are pending.
