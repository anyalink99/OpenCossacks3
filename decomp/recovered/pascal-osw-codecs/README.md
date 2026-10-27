# OSW text readers and bidirectional value conversion

This increment installs 21 complete Pascal bodies in recovered/project.json:
3,165 indexed bytes plus 161 independently bounded managed cleanup bytes.
The scope includes the complete stream loader 0089917C (593 bytes), lexical
classifier 00898844 (819), recursive struct/section readers 00898D6C/00898F04
(362 each), GetConverted 00896024 (194), and 16 converter methods. Accepted
functions, compiler/native bytes, MAP extents and complete CFGs are archived in
[the proof experiment](../../experiments/object-graph-04/README.md).

## API, layouts and lifetime

C3OSWCodecs.TOSWParserMethods(Parser).LoadOSW(Stream) is a borrowed method view
on an existing native TOSWParserEx. It adds no fields, clears the current tree,
tries the retained native binary reader, then seeks back to the original Int64
stream position for text parsing. The caller owns Stream; the parser owns roots
and their children. Success/failure is Boolean. A text syntax failure clears the
partial tree and retains a zero-based error line at +0C. A nil stream clears the
tree and returns False. Empty text succeeds. The write-mode byte at +09 is cleared
for non-nil input. The native constructor and object/list destructors stay native.

ParseOSWLine classifies a trimmed line into TOSWToken: Name +00, Value +04,
ReferenceFile +08, ReferenceName +0C, Kind byte +10, total 20 bytes. Its four
AnsiString fields have compiler/native initialization descriptors checked
independently. Empty lines and lines beginning with slash are skipped. Assignment
uses '=', block labels use ':', and brackets in keys become dots. Section/struct
keywords are compared without case sensitivity. The supported owned text examples
use 'name : section.begin', assignments, nested 'name : struct.begin',
'struct.end' and 'section.end'. Malformed or unterminated nested blocks fail;
non-keyword free text inside a section is ignored, preserving the original logic.

ReadOSWStruct and ReadOSWSection operate on borrowed TStrings and a node view;
Last receives the consumed closing-line index, or the reader's failure position.
They use retained native path creation/reference helpers. They do not own Lines.
TOSWNodeMethods adds no fields to the native 28-byte node, and TOSWParserMethods
adds no fields to the 16-byte parser. These views do not authorize allocating,
copying or freeing game objects. Fixture allocations use separate owning models
from the preceding module; new source VMTs are never installed.

TOSWNodeMethods(Node).Convert(Output, Key, ConverterClass) reads or writes through
the same native entry, depending on Parser's +09 byte. The one-byte NUL key #0
selects the receiver itself; an empty string is a different search key. Read mode
finds an existing node and invokes Decode; write mode creates a path and invokes
Encode. Missing nodes, nil converters and rejected integer/Boolean conversions
return False. Node.Parser must be valid. Integer accepts the literal '0' specially;
other strings use StrToIntDef(...,0), so '-0' and invalid input fail without replacing
the output. Word conversion narrows before its zero test, Byte narrows after the
Integer conversion. Boolean accepts 0/1 and case-insensitive false/true, without
trimming. Encode string outputs are 'True' and 'False'. String output uses the
normal managed lifetime. Single/Double call retained custom float helpers.
LongWord Encode is recovered; its Decode and the base Decode are not credited.

## Retained boundaries and test scope

Only selection.json's whitelist is installed. Boundary callbacks, carrier-only
models, class VMTs, unit initialization, unaccepted helpers and stock RTL identities
are never installed or counted. The native binary reader, node/root attachment,
path creation, node copying, external reference parsing/cache, custom float
conversion/formatting and error-format helper remain native. Their addresses and
entry hashes, virtual slots, class layouts and managed-field metadata are pinned.
The 14 other audited native functions were released from this batch's claim.

CodecsChecks executes 165 owned checks using actual input text, recovered lexical
and recursive readers, source converters and the preceding source preset importer.
It verifies the resulting castle/wall graph, dotted properties, read/write mode,
#0 receiver selection, malformed text, preservation of failed conversion output,
stream position/ownership and clearing. Node creation/list storage and the binary
probe are explicit synthetic callbacks. A synthetic reference callback checks
field ABI only. Float tests execute the compiler model of the retained helper.
These checks do not establish the real binary/reference syntax, native custom
float semantics, installed game save/load, natural frames or rendering.

The original loader does not guard TStringList or reference-cache lifetime with
try/finally if a retained helper raises. This increment preserves that behavior;
it does not claim exception rollback, arbitrary malformed binary safety or cyclic
graph support. Root keyword failures can expose an uninitialized Last before a
reader runs; only the documented normal/error fixtures are verified.

## Reproduce and edit

From a claimed task worktree:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/object-graph-04/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/object-graph-04/edit_demo.py --project .local/e4
```

Use a fresh short owned project name on retry. The edit demo intentionally changes
Boolean Decode's false-token result from False to True, rebuilds the full EXE,
checks exactly one changed operand byte in 0089BCBC and executes all 165 checks
with two revised Boolean expectations. It demonstrates the stated edit path;
it is not proposed as game behavior. Layouts and installed body extents remain
fixed. No game process, installed assets, profiles or mods are changed.

For deeply nested worktrees, reuse the prior committed short-storage driver:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/object-graph-03/validate_short.py --claim CLAIM_UUID --storage C:/cossacks-deep/w
```

It uses unchanged Repository.validate and all mandatory checks; only the owned
validation storage moves to avoid a pinned Delphi 7 long-source-path fault.
The authentic receipt is copied back to the standard local recovery directory.
