# Terrain mesh and cell reconstruction

Batch14 installs 31 complete Pascal bodies, 7,767 native bytes: 7,692 indexed
bytes and 75 independently bounded cleanup bytes outside the fixed index.
The original EXE is the byte-matching target; this is an increment of the terrain
backend used by map/state restoration, not a complete terrain editor or renderer.

## Editable API and storage

`C3TerrainMesh.pas` provides height-grid access and seam joins,
`TTerrainRender.RebuildMesh`, cell height/flag/pattern operations,
`TTerrainArchive.UpdateCell`, `WriteCellPattern`, `RebuildCliffs`,
`TTerrainData.SplitCell`, material selection, proxy constructors and cliff attachment.
`targets.json` and the complete proof list the exact installed entries.

`TCell` is a 13-byte packed nonvirtual object. Four signed levels occupy bytes
0..3, flags 4..7, material 8, variant 9, reserved bytes 10..11 and dirty flag 12.
The matching record view has the same storage. Explicit `var` record facades
preserve the native output-pointer ABI; they do not allocate or copy owning scene
objects. The source class declarations are borrowed prefixes, not replacement
owning layouts. In particular the cliff proxy prefix is 168 bytes while its
native allocation is 176; the native water proxy allocation is 184 bytes.
Keep native VMTs, parent constructors, destruction and ownership services.

Managed names are Delphi AnsiStrings or ShortStrings as declared; changing their
passing mode changes lifetime/ABI. Production methods call named native facades
for mask codecs, graphics, factories, position setters, texture/definition lookup
and batch callbacks. Native class slots and metadata are audited in the proof.
Callback code/data pairs are checked by fixtures; invocation of the original
render callbacks has not been behavior-tested.

`TDefinitionLibrary.GetPattern` (`008505D0`,149 bytes) and
`TTerrainArchive.AttachWater` (`0080FC44`,112 bytes) remain native because complete
compiler output does not match yet. Their opt-in source fixture models and other
facades are excluded from installation and source credit. `C3TerrainModelState`
starts disabled; fixtures enable it only for isolated source-owned stand-ins.

## Original behavior and supported edits

The source preserves original quirks: the vertical seam neighbor condition uses
the edge coordinate; `FlatPattern` compares its first character with the length
byte, whereas `FlatPattern4` compares four characters; material fallback returns
the current cell material. Do not silently repair these in a baseline match.
One release path in `RebuildCliffs` reads an uninitialized local cell before a
new definition is selected. Fixtures avoid that original undefined-local path;
it remains an explicitly unverified behavior boundary.

Supported source work includes height/seam policy, cell patterns, border mesh
refresh and reconstruction/attachment policy while preserving the documented
native data layout. The owned edit demonstration changes the final `FlagF0`
assignment in `RebuildMesh` from True to False, rebuilds a complete EXE and checks
the single changed byte at `0077B995`, then runs revised fixture expectations.
It does not assert native rendered output or natural game loading behavior.

## Reproduce

Run from the task checkout with a current shared claim and the pinned environment:

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/save-replay-14/verify.py
python tools/recovery.py run --claim CLAIM -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/save-replay-14/edit_demo.py --storage C:/cossacks-deep/w
```

The short storage must first be initialized by the owned validation driver.
The verifier rebuilds actual Pascal/MAP, bounds complete CFGs, checks native ABI
dependencies and runs 7,006 synthetic checks. These exercise signed heights,
625 level combinations, 81 ternary patterns, border grids, seam averages, split
success/rejection and the connected cell/cliff/water reconstruction graph.
The new short-string bounds profile accepts only the named Delphi SEH/copy grammar;
mutation tests reject truncated bodies, altered instructions and malformed frames.
Native rendering, save-file loading and replay playback are outside this fixture
evidence. Compiler products and logs stay in ignored owned storage.
