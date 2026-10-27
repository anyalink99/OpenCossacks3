# Castle variation import and OSW property trees: batch 02

This increment installs 16 complete Pascal bodies in `recovered/project.json`:
1,980 indexed bytes plus 136 independently bounded finally/continuation bytes.
It extends the preceding castle graph with the variation importer, OSW node
construction, attachment/detachment, recursive lookup, typed property getters,
node cleanup and the parser input-file wrapper. The complete EXE matches baseline.

## API and ownership

`TCastleCollectionMethods(Castles).ReadBlockVariations(Stream)` is a borrowed
method view over an existing `TXCastleCollection`; it adds no fields. It resolves
CastleName, MainWallBlocks and BlockVariations against an existing preset graph,
appends variations and selects index zero as the initial variation. Missing
castles/blocks are skipped. IncludedWallBlocks entries are borrowed references to
the main block, recursive children or nil when a name cannot be resolved. These
entries never own or free blocks. Repeated imports append, rather than replace,
variations. The input requires at least one variation for each processed block;
the original code dereferences item zero without an empty-list guard.

`TCastleView`, `TMainWallBlockView` and `TWallBlockCollectionView` expose only the
fields and methods used by this importer. They borrow native objects: do not
allocate, copy or free objects using these view types. In particular, the main
block view places Children at +14, BlockVariations at +48, VariationName at +4C
and CurrentVariation at +50. Lookups bind to the original native methods. The
carrier depends on C3MapNative; the preceding C3CastleGraph source is used only
to construct the owned fixture graph, keeping the production unit independent
of that large compiler-only implementation.

`TOSWParserStruct` has the native 28-byte layout: Parent +04, Parser +08,
Children +0C, Value +10, Name +14 and token kind +18. Constructor attachment sets
Parent and inherits the parent's Parser pointer. Attach alone updates the list
and Parser, but does not set Parent. Detach clears Parent on successful removal,
while retaining Parser. Callers must maintain consistent, acyclic owning trees.

Children are owned by a node; Parent and Parser are borrowed. Clear detaches and
frees child nodes, empties the child list and resets Value to a one-byte NUL string
(`#0`), retaining Name. FreeDetachedNode clears Parent/Parser before destruction so
clearing a parent list does not mutate it during iteration. Find trims edge spaces
and tabs for keys longer than one byte, splits dotted paths and returns the first
case-insensitive match. Parser Item returns nil for invalid indices; node Item
delegates to the retained native list accessor.

Boolean, Integer, Word, Single, String and Byte getters preserve managed key
lifetimes and pass the appropriate native converter class to GetConverted. The
conversion implementation remains native. The owning tree and borrowed inclusion
list have different lifetimes and must not be managed as the same kind of graph.

## Native boundaries and deferred work

The source VMTs, unit initialization and compiler-fixture implementations are never
installed. Class references bind to original VMTs after name/size/parent checks;
all installed bodies have full MAP/CFG/address-link proofs. Native lexer/stream
parsing, generic conversion, parser destruction/clear, and persistent-list storage
operations remain retained native boundaries. The fixture list uses an owned
sidecar TList in Tag; this is a synthetic implementation, not native engine list
storage. Never allocate engine objects using these fixture implementations.

Three audited candidates remain native and receive no source credit:

| Entry | Function | Current refusal |
| --- | --- | --- |
| 00746C24 | Prepare castle variations | Register allocation differs |
| 0074A658 | Read castle presets | Full compiler body differs in size/layout |
| 00895D70 | Build full node name | Full compiler body differs in size/layout |

Their unfinished Pascal attempts stay in ignored local research. No unmatched
candidate implementation is installed or shipped in this module. This batch does
not complete stage 1, the saved-game graph, the OSW lexer or native rendering.

## Reproduce and edit

From the claimed task worktree:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/object-graph-02/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/object-graph-02/edit_demo.py --project .local/my-import-edit
```

70 synthetic checks exercise constructor layout, attachment, detachment, dotted
search, duplicate names, all six typed getters through explicit conversion
callbacks, nil references in variation lists, initial variation selection, file
wrapper results, and stream cleanup after an injected load exception. The preset
graph and lexical tree are supplied by owned fixtures; real native text parsing,
actual files, malformed input, engine save/load and rendered output are untested.
The original variation importer frees its parser only on success; its managed
string cleanup is not a parser-ownership exception guard.

Supported edits keep the native layouts and proved function extents. The edit demo
changes LoadFile's sharing mode from $40 (share deny none) to $20 (share deny write)
in an owned project copy. It rebuilds the complete EXE, confines the difference to
one byte in LoadFile, then runs the updated golden fixture. It changes no installed
game data or profiles and launches no game process. New formats, resized types or
native lexer/renderer changes require separate integration and validation.

The DPRs name sibling units with explicit relative paths. Proof and behavior
fixtures compile in short, disposable TEMP directories to avoid a Delphi 7 fault
with the large fixture dependency in deeply nested paths. Main-project and edited
full EXE builds compile the production module directly from their project paths.
