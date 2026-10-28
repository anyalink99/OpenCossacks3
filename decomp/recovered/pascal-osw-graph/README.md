# OSW node ownership, references and binary trees

This increment installs 27 complete Pascal bodies: 2,831 indexed bytes and 336
independently bounded outside-index bytes, 3,167 full bytes. The latter include
three complete destructors (210 bytes) located through native VMT slots and 126
cleanup continuation bytes. See [proofs and selection](../../experiments/object-graph-05/README.md).
Previously accepted node construction/search/attachment methods are reused;
they receive no duplicate credit. Compiler models and callbacks are not installed.

## API and ownership

C3OSWGraph describes the original layouts. TOSWParserStruct is 28 bytes:
borrowed Parent +04 and Parser +08, owned children list +0C, managed Value +10
and Name +14, and owned TOSWParserRef pointer +18. The last field is a pointer,
not an integer token kind as inferred by an earlier compiler model. TOSWParserRef
is 12 bytes, with managed FileName +04 and Key +08. SetReferenceFile/Key allocate
it lazily and free it once both strings are empty. Node destruction detaches it
from its parent or parser, destroys children/list and frees the reference object.

TOSWParserEx is 16 bytes: owned Nodes +04, Flag08 byte +08, Writing byte +09,
padding +0A and ErrorLine +0C. Its constructor initializes ErrorLine to -1 and
both flags to True. Clear repeatedly frees the first root; node destruction
removes that root. The list's OwnsObjects flag is False. The parser destructor
clears the tree, frees the list and restores ErrorLine to -1.

FindOrCreate trims its dotted key and reuses the first case-insensitive child
match. A literal '*' always creates another wildcard child. Empty dot components
create empty-name nodes. OSWChild trims the entire path, returns nil for an empty
path, skips empty dot components, applies reference fields and resolves references.
FindValue returns Boolean; the single NUL key #0 selects the receiver itself.

AttachRoot(nil,...) allocates a root. A node with a different Parser is detached
from its parent, attached to the new parser, renamed and given reference fields.
A same-parser call leaves it unchanged. Moving an existing root between parsers
requires explicit removal from its old parser first. Descendant Parser pointers
are not recursively rewritten. These are preserved native semantics, not a
general owning graph-transfer API. Never copy these objects as plain records.

TReferParser is 12 bytes: owned Parser +04 and managed URL +08. The global cache
uses case-insensitive URL comparison and inserts a newly loaded entry after its
load attempt; the load result is ignored. BeginReferences increments the shared
counter; EndReferences decrements positive values and clears the cache at zero.
An EndReferences call at zero does nothing. Nested owned fixtures check this
protocol. Cyclic external loads and exception rollback are not established.

SplitAssignment trims input and splits the first '='; without '=', it returns
False and preserves outputs. ParseReference recognizes case-insensitive refurl
and refkey assignments with the retained regex pattern `(\w*)(\s|)=(\s|)([^;]*)`.
It clears outputs first and lets the last recognized assignment win.
ResolveReferences returns Boolean, uses the node's own parser for an empty URL,
otherwise the cache, and calls the retained lookup/copy operations.

## Binary format and retained boundaries

Node WriteBinary writes little-endian 32-bit Name length, raw AnsiString bytes,
Value length and bytes, child count, then recursive children. ReadBinary clears
children and reads that structure. Reference metadata is not serialized and
survives the node's Clear/read operation. The parser reader expects magic bytes
14/15/16/17 hexadecimal, a 32-bit root count and recursive roots. It appends to
existing roots; the previously accepted outer OSW loader clears before reading.
Wrong magic returns False at the failed byte. The native code ignores short
read/write counts and adds no length validation or rollback. Arbitrary corrupt
or hostile streams are outside the verified scope.

CopyNodes, advanced/indexed lookup, enum lookup, IsIndexedName and the outer
parser binary writer remain native. TRegExpr construction/execution, file loading,
list storage and copying use explicit fixture models; their algorithms are not
credited as recovered source. Native class sizes/parents/managed fields, stock
RTL spans, original globals and virtual targets are independently pinned.
TPersistentObjectList is 28 bytes; the reference cache uses its native +4C virtual
slot, distinct from list Clear at +48. TRegExpr is an opaque 336-byte native class.
Carrier VMTs, global initialization and models never enter the full EXE.

GraphChecks executes 154 owned checks: golden binary bytes and roundtrips, append
semantics, paths, deletion/child transfer, reference lifetime, nested cache use,
and text import through the preceding readers. These are compiler fixtures and
explicit callbacks; they do not establish installed game save/load or rendering.

## Reproduce and edit

From a claimed task worktree:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/object-graph-05/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/object-graph-05/edit_demo.py --project .local/e5-new
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/object-graph-03/validate_short.py --claim CLAIM_UUID --storage C:/cossacks-deep/w
```

Choose a fresh short owned project name for the edit demonstration. It changes
the constructor's ErrorLine sentinel from -1 to -2 in an owned source copy,
rebuilds the entire EXE, proves exactly one expected operand byte changes and
executes 154 fixtures with the revised constructor expectation. This demonstrates
source editing within the fixed layout/body extents. The unedited full EXE is
byte-identical to the pinned baseline. No game or installed assets are touched.
