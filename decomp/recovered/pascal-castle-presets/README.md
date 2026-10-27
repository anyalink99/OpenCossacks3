# Castle preset importer: object graph batch 03

This increment installs the complete `0074A658` preset importer: 1,138 Pascal
bytes, comprising 1,124 indexed bytes and 14 independently bounded finally bytes.
The preceding graph, variation and OSW modules remain unchanged and are reused.
Of three audited candidates, only this importer passed full byte matching.
`00746C24` preparation and `00895D70` full node name remain native: their register
assignments differ. Their attempted sources and diagnostic outputs stay local.
This proof supersedes the batch-02 refusal for 0074A658; previous frozen reports
remain historical and unchanged. Stage 1 and the complete save/replay subsystem
remain unfinished.

## API and ownership

Call `TCastleCollectionMethods(Castles).ReadCastlePresets(Stream)` over an existing
`C3CastleGraph.TXCastleCollection`. This method view adds no fields. It appends
castles, sets the logical CastleIndex to the collection ordinal, reads name and
RaceName, and imports MainWallBlocks, their type, size, independence and nested
WallBlocks. Parent paths are split on dots and resolved against the current main
block. Castle back-pointers borrow their castle. Collections own items; blocks
own their child collections. The caller owns Stream; this method does not free it.

TPresetBlock, TPresetMainBlock, TPresetCastle and their collection interfaces are
borrowed native views. Do not construct, copy or free objects through these view
types. Their checked instance sizes are 36, 108, 32 and 24 bytes respectively;
fixtures also check the child, block-type, size, independence, castle and main-list
offsets plus the one-byte enum width. Lookup/add facades bind to existing native
entries, including previously recovered bodies. C3CastleGraph supplies the owning
fixture graph and is not a production dependency of this carrier.

The parser and its node tree are owned by the call on the successful path. The
original frees the parser only after import finishes. Its finally handler cleans
three strings, not the parser or partially appended graph. A conversion exception
therefore leaves partial mutations and an allocated parser. The owned exception
fixture verifies this behavior and then explicitly releases its captured parser.
Do not infer rollback or exception-safe ownership from the managed-string handler.

The native importer has several observable quirks, preserved by this source:

- A castle is appended before checking whether a root node is nil.
- Parser.Load's Boolean result is ignored; a supplied partial tree is consumed.
- Each child entry first appends a main-level child. If Parent is present, another
  child is appended at the resolved parent, leaving the first empty placeholder.
  An explicitly empty Parent follows the same rule at the main block itself.
- A main-block entry without name reuses the preceding current block. An initial
  nameless block and missing parent-path targets are not supported fixture cases.
- Repeated imports append to the existing graph.

The local `absolute` aliases make the intended addressable D7 storage explicit.
The complete proof determines the accepted stack/register layout. Rebuild that
proof after layout or local-storage changes. The actual graph types and ownership implementation are
in the preceding [graph module](../pascal-castle-graph/README.md).

## Native and fixture boundaries

Only the whitelisted importer body is installed. Source VMTs, initialization,
retention exports, callbacks and the NativePresetFloat compiler model are not
installed or credited. Reused graph and OSW functions retain their existing proofs
and receive no additional credit. The native lexer, generic string conversion,
parser destruction and custom float parser remain explicit boundaries. The float
fixture model uses Delphi StrToFloatDef; it does not prove the custom native
parser's behavior. Stock StrToBool and string Delete identities have independent
normalized complete MAP-span evidence.

96 owned Delphi checks cover expected graph fields, multi-segment parents,
placeholder children, empty Parent, append behavior, nil roots, ignored parser
result, borrowed stream lifetime, invalid-float fixture fallback and partial
mutation/parser lifetime on a Boolean conversion exception. Trees and string
property conversion are supplied by callbacks. Real text files, native lexical
analysis, malformed parent references, engine loading and rendering are untested.
Five negative checks reject a truncated body, a changed prologue opcode, wrong
finally runtime, wrong frame count and a missing outer return.

## Reproduce and edit

From the claimed task worktree:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/object-graph-03/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/object-graph-03/edit_demo.py --project .local/p3
```

The edit demo changes only the CastleIndex assignment from Count-1 to Count+1 in
an owned project copy. It rebuilds the full EXE, checks a single changed byte in
this importer, and runs all 96 checks with revised index expectations. This proves
the stated source-to-EXE-to-fixture path; engine reference compatibility for the
changed indices is not tested. Layout and installed body extents must remain
compatible with the fixed-image integration. Broader format changes need separate
integration. No game process, installed assets, profiles or mods are used.

DPR dependencies use explicit relative sibling paths. Proof/behavior fixture
compilations use short owned TEMP paths for Delphi 7 portability. Full production
and edited EXE builds compile directly from their actual project source paths.

Use a short owned edit-project name: the pinned Delphi 7 compiler faults on
certain long source paths. Failed owned copies are preserved; choose a fresh
short name for a retry. No compiler or checker fallback is enabled.

For a deeply nested worktree, use the committed short-storage validation driver:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/object-graph-03/validate_short.py --claim CLAIM_UUID --storage C:/cossacks-deep/w
```

Choose a short dedicated directory inside the owning main clone. The driver uses
the unchanged Repository.validate guards and the same mandatory command list as
the ordinary CLI, including setup, exact full EXE, ledger and all fresh experiment
verifiers. Only validation storage moves. Owner tokens remain checked; the
unmodified authentic receipt is copied back to the ordinary CLI location. Local
storage is ignored through info/exclude; failed worktrees and logs are preserved.
No compiler flags, frozen reports, checkers or coordinator source are changed.
