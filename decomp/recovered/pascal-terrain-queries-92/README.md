# Editable terrain queries and brush operations

This increment installs 25 complete Pascal bodies (4,569 indexed bytes) in
`recovered/project.json`. It does not complete the terrain subsystem.

| Unit | Installed API | Bodies / bytes |
| --- | --- | --- |
| TerrainQueries92 | Dimension forwarding and half-cell height/occupied reads | 4 / 225 |
| BrushQueries92 | Raise, lower, plateau, smooth and random-height brush orchestration | 5 / 1,536 |
| TerrainCoordinates92 | X/Z slope queries, height offset and grid coordinate conversions | 7 / 527 |
| HeightCells92 | Texture handle, height delta, smoothing and its actual nested procedure | 6 / 1,166 |
| HeightSlope92 | Adjacent marks, Z slope and constrained vertex sample | 3 / 1,115 |

All classes are borrowed native views. Do not instantiate, copy, resize or destroy
them as source-owned objects. Native owning extents and the actual compiled field
offsets are checked in the experiment. The unmanaged tile/pattern is 13 bytes;
the vector is 12 bytes. Native array ownership, texture allocation and scene
synchronization remain explicit boundaries. The original X-axis vector stays in
native storage; no source VMT, global initializer or boundary stub is installed.

`SampleOccupied` retains the original use of Width for its Y bound. Brush methods
retain their actual Round/Radius/Delta declaration order and native conditional
behavior. The two scalar comparison operands and record temporary lifetimes in
the sample are significant for exact Delphi output. Maximum-pattern sampling is
a separate boundary; the existing minimum-pattern binding is unchanged.

The supported demonstrated edit changes SetWidth's companion dimension from
Height to Width. It changes exactly one byte of the complete EXE. The owned CPU
fixture exercises four actual installed methods from both complete images with
explicit native resize/tile models; it does not execute the PE entry or game.
Brush scene effects, rendering, allocations, natural frames and edits of the
other methods have not been behavior-tested here.

From the repository root, under the current shared claim:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/terrain-queries-92/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/terrain-queries-92/edit_demo.py
```

The second command builds the full baseline and source-edited EXEs and executes
the scoped CPU fixture. Private binaries, compiler output and timing journals
stay outside Git. Proof details are in the matching experiment directory.
