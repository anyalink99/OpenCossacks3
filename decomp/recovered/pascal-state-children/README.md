# State and library child streams

The recovered project installs twenty complete Pascal bodies: 9,179 full native
bytes, comprising 9,110 indexed bytes and 69 independently bounded finally tails.

| Unit / source API | Installed native entries | Wire or parser scope |
| --- | --- | --- |
| C3ArchiveChildren.TAttachmentOwner.LoadAttachmentA/B | 004C9BD8 / 004C9C90 | Real TReader, 16 KiB buffering, retained child reader, finally cleanup |
| TCollectionState.Load/Save | 00599588 / 005996E8 | Track name, nested entries, scalar fields and enabled setter |
| TTerrainLayer.Load/Save | 0059C17C / 0059C32C | Dimensions, inclusive vertex grid, 24-byte cells; legacy reader consumes 5-byte cells and default tail |
| TWaterState.Load | 0073B734 | Reset, name/scalars and Y/X/Z coordinates; paired existing writer |
| TDecalState.Save | 0080B5C0 | Position/scalars, five flags, raw16 and material/name/text fields |
| TRenderState.Load | 0081FBD8 | Render bytes/block, four setters, two reserved bytes and deferred enabled setter |
| TArchivePart.Load | 0086FD34 | Names, owner-gated callbacks, scalar fields and reserved8 |
| C3PointState.TTrackPointState.Load/Save | 007D4DD4 / 007D5494 | Point vectors, property strings/flags, preset IDs, extension marker, version0/1/2 fields |
| C3ProfileChildren.TGlobalsState.WriteCore/ReadCore | 008661C8 / 00866334 | Typed value headers, inline or indexed descriptors, type size/kind compatibility, skip/log paths |
| TGlobalsState.ReadParser/WriteParser | 00866878 / 008669BC | k/s/t/i/a descriptor fields, serialized-only output and archive ID assignment |
| TGUIState.Save / TCycleState.Load | 00868E68 / 0086E284 | GUI key/value fields and alignments; animation-cycle labels/defaults and callbacks |
| C3NamedChildren.TNamedState.Load/Save | 008365B0 / 008369EC | Child stream, flags/values/name/index, reverse definition marking and visibility notification |

Names are navigation aids. Uninterpreted fields retain their physical offsets.
Only these bodies are installed. Native constructors, VMT/init tables, globals,
parser implementations, typed value codecs, child factories, lookup services,
post-load callbacks and every fixture helper remain explicitly retained.

All engine-facing classes are **borrowed views**. Never construct, copy, free or
finalize an engine object through these declarations. Even a matching extent
is not an owning definition: the 376-byte track-point view deliberately leaves
three native managed strings inside an unused gap. The track collection has
native managed arrays inside unused gaps too. The fixtures create only their
own model objects. Terrain arrays own row/cell storage, not engine objects;
legacy padding stays zero after allocation and its16-byte tail comes from the
original global default cell. The source globals are fixture-only BSS and are
not installed. Real calls bind original global slots and tables.

TPointHandler describes an eight-byte code/data **carrier**, not a recovered
native invocation signature. Tests capture it and never invoke it. The source
adapter uses @@Value to inspect the record; installed callers bind the original
native setter and handler. PointMake is an already accepted, independently
matched complete24-byte helper; it earns no new credit here.

The globals reader preserves the original error-path quirk: indexed failures
log the existing local Name/TypeName, which may be empty or left by an earlier
inline entry. It is not silently repaired. TStream.Read/Write transfer counts,
negative dimensions, untrusted counts and arbitrary engine lifetime are not
hardened by this recovery. Nil gates and partial side effects follow the binary.

Reproduce with a current shared claim from the repository root:

```powershell
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-41/verify.py
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-41/edit_demo.py
```

The standalone verifier freshly compiles the actual units, proves full native
and MAP/CFG/SEH bounds, every non-address byte and declared address binding,
checks borrowed metadata and nested terrain RTTI, and runs129 rejection trials,
three Python -O refusals and1,870 owned CPU assertions. It does not rerun an
earlier batch verifier recursively or reuse earlier execution results.

The supported source edit changes only LoadAttachmentA's TReader buffer from
16 KiB to8 KiB. Two complete EXEs must differ in exactly one PUSH immediate
byte. Real TReader/TWriter fixtures observe the changed stream read request,
unchanged B buffer size and reader cleanup after both normal and exception
callbacks; all1,870 assertions execute on the edited source too. This is CPU
behavior evidence, not a natural game replay or a rendering test. No game is run.

This increment does not close saves/replays/maps. The old direct-child frontier
still contains the object-payload writer007C965C and two camera collection
methods (3,356 indexed bytes). Six difficult original candidates, unknown
virtual target families, native lifetime and a representative versioned corpus
remain separate work. The next frontier is a lower bound, not an estimate of
all remaining code.
