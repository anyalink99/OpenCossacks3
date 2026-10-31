# OSW document, collection and named-set serialization

This increment installs10 complete Pascal bodies:3,700 unique indexed bytes plus142
independently bounded exception-cleanup/continuation bytes,3,842 full bytes within
the user ceiling10,000. It accepts10 of18 surveyed candidates; the remaining8 are
listed in retained-native.json and earn no credit. The subsystem remains partial.

## API and wire behavior

`TDocumentArchive.WriteText(Stream)` borrows a caller-owned stream. Nil returns
false without changing mode; a nonnil stream sets Writing=true and returns true,
including an empty root collection. It uses virtual Write, preserving the native
lack of a short-write check. The Roots collection must already be initialized.
Writing is not restored on return or exception.

`WriteNode(Node,Stream,Indent)` and its complete nested CompactKey/ExpandedKey
functions preserve native formatting. Nonzero Encoding uses compact keys and
structured groups; zero flattens groups with expanded paths. Caller-provided Indent
contains any desired newline; leaf writes do not append one automatically.

```
SectionName : section.begin
   scalar = value
   group : struct.begin
      x = value
   struct.end
section.end
```

The section terminator includes CRLF and an additional blank line. Numeric keys
are bracketed. The retained native NumericSection also treats every name starting
with an asterisk as numeric; the following characters are not validated. Compact
keys collapse single-child ancestry. Expanded paths concatenate a direct section
prefix without a dot and add dots for deeper nonnumeric components. Node.Text=#0
(one NUL) suppresses its value line; empty string is a different value. References
retain braces and exact order: ` {refurl=URL; refkey=KEY}`, including empty braces
when the reference flag is true and both strings are empty.

`SaveTextFile(Name)` extracts the directory, optionally prepares it, obtains an
owned stream with a16-bit mode $FFFF and32-bit flags zero, calls WriteText and frees
the stream on both success and exceptions. Directory/open failures return false;
write exceptions propagate. Actual path extraction and filesystem factories remain
native. The native directory extractor differs from the pinned DCU implementation;
it is an explicit facade, not a falsely claimed RTL identity. Fixture extraction
uses SysUtils.ExtractFilePath only as an explicit model.

`TNode.ReadIntegerList/WriteIntegerList` use a4-byte `TIntegerListHandle` containing
a borrowed `TIntegerListView` pointer. The view describes Count+8, not owning storage.
Read clears the destination on missing sections; empty names and nil handles are
inert. Invalid child integers retain the direct getter's -1 sentinel. Write replaces
children and delegates repeated asterisk entries to native storage. #0 selects Self
for writing. Handle records preserve native register argument bits and must not be
confused with complete list objects; they do not own, clone or free the pointer.

`SerializeLines` similarly accepts a4-byte `TStringsHandle`. Write mode is selected
only when the document mode byte equals1. It appends children without clearing them
and preserves the legacy false result in write mode. Read clears a nonnil list,
returns whether its section exists, and optionally strips exactly one semicolon.
Empty names and nil handles preserve the list. `SerializeMultiline` uses the shared
engine-owned multiline buffer, initializes it from the incoming value, and copies
its Text back after nonempty-name processing. Its write result is also false. An
empty name leaves Value unchanged even though the shared buffer was initialized.
The shared buffer is not independently reentrant; the source-local symbol binds
to the same native slot as the earlier property unit, not a second engine buffer.

`ReadSet(Name,Names,Value,Size)` clones/finalizes its by-value managed AnsiString
open array. Its native guards require a found node, Size<=8 and Names length<=Size*8.
Public callers must provide a writable caller-owned buffer of at least Size bytes,
with0<=Size<=8. No extra lower-bound check is invented in the restored body.
Unknown names/bits are preserved. Names and children are searched in reverse order;
duplicate names select the highest name index, and earlier duplicate child entries
are applied last. Native name comparison and Boolean parsing remain boundaries.
The complete copy/finalize path uses the independently checked native String RTTI
holder at00401118 (kind10, String, four-byte AnsiString element).

## Ownership, boundaries and source edits

TNode inherits the earlier borrowed native prefix. TDocumentArchive describes only
Roots+4, Encoding+8 and Writing+9; TCollectionView describes Count+12. These prefixes
must not be constructed, resized, copied or freed as owning game objects. Use native
factories and owners. Source fixture subclasses are separate owned test allocations.
Node lookup/creation, collection mutation, reference getters, integer storage,
string serialization, name comparison, numeric-key classification, directory
extraction and filesystem entry points remain native facades with zero credit.
Stock ABI identities and carrier records earn no separate source coverage.

The verified supported edit is stricter named-set capacity. Text framing/order,
compact/expanded path and prefix policy are source extension points requiring
fresh link/bounds/behavior checks for each change, particularly new string data.
Preserve the documented ABI, managed ownership and native child factories.
The edit demonstration reduces the maximum set buffer width8->7: one comparison immediate changes in the full EXE and
revised fixture expectations pass. Wire/layout or native codec changes need new
independent evidence. Binary writer status, dotted/indexed lookup, vector helpers,
wide decoder, FullKey, numeric classifier and set writing remain unfinished.

## Reproduce and assess the evidence

After sync and shared claim, run expensive work through recovery.py run --claim ID --:

```
python decomp/experiments/save-replay-10/verify.py
python decomp/decomp.py mixed build --project recovered
python decomp/experiments/save-replay-10/edit_demo.py --storage C:/cossacks-deep/w
```

The short storage must first be marked by the existing guarded validation driver.
The immutable body checker compares every instruction after explicit address
binding, with complete compiler MAP/native bounds and CFG. Native-index omissions
are counted separately; old frozen proofs and the denominator are unchanged.
Nested lexical helpers retain their static-link ABI and are separately bounded
by their compiler MAP symbols. ReadSet's exact managed-array saved-slot restore,
registration/relocations, runtime identity, FS ownership and complete return are
required. Negative cases mutate these shapes, opcode/hash/truncation and byte cap.

DocumentChecks runs20,974 assertions using a synthetic owned node tree, owned
memory streams and explicit opt-in native-boundary models. It covers exact output
in both encodings, nesting/references/numeric keys, file-wrapper failures and
exceptional disposal, Integer ordering, line append/read modes, every byte seed
across all set sizes0..9, buffer preservation and alias precedence. The file callbacks
never open installed files. Fixture models do not prove native codec/storage/path
or filesystem equivalence. No installed game, profile/mod, natural save/replay load,
actual native document reader, or rendered frame is tested. Source edits operate
on an owned copy and produce a complete EXE; baseline builds remain byte-exact.
