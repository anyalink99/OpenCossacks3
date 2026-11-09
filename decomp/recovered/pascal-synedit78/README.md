# Selected SynEdit 2.0.6 source in the main image

This increment installs 169 freshly compiled Pascal bodies: 14,648 fixed-index
bytes and 192 separately reported bytes in complete CFG/SEH/case-table intervals.
It does not replace the editor component, its VMTs, unit initialization or object
construction. Only the entries enumerated in
`../../experiments/synedit-78/abi.json` with `selected: true` are installed.

The unmodified upstream source is the official SynEdit 2.0.6 release, with its
MPL/GPL notices and contributor information retained. `upstream.json` records the
archive and source hashes. Sixteen transitive Pascal units, one include and the
required 1,268-byte upstream resource are supplied. The compiler also reuses the
three already versioned VCL resources from the GLScene source tree; generated
DLLs, DCUs and compiler logs are not source deliverables.

The selected API includes coordinate construction, clamping and tab helpers;
text-buffer/undo and word-wrap operations; highlighter attributes and Pascal
keyword dispatch; search progression; and specific selection/caret/scroll/editor
methods. The proof lists the exact methods. `DisplayCoord` and `BufferCoord`
share the same native six-byte implementation and receive one coverage row.
Only `DisplayCoord` is the installed MAP entry for that alias.

All existing game/editor objects remain native-owned. Treat upstream class
declarations as views for the selected methods, not permission to construct,
copy, resize or destroy native objects using the carrier's class implementation.
In particular, upstream `TSynEditMark` and `TSynEditMarkList` have instance extents
36/16 versus native 28/32 and are not accepted as owning layouts. Compiler VMTs,
RTTI, registration code, source globals, unmatched methods and stock DCU bodies
are never copied into the game. Calls to native framework/runtime methods retain
their original ABI and lifetime requirements.

The Pascal highlighter keeps its native static `array[Char] of ByteBool` (256
bytes, true=$FF) and `array[Char] of Integer` (1,024 bytes). A separate native
initialization root and complete writer proof establish their identities; the
compiler MAP independently bounds the 1,284-byte unit BSS including its counter.
The main build installs the source table writer and keyword methods while
preserving the native unit initialization and storage. Do not run these views
against an uninitialized or destroyed native editor.

Supported editing example: in `upstream/SynEditMiscProcs.pas`, change the initial
candidate in `IsPowerOfTwo` from `nW := 2` to `nW := 4`. The full EXE changes one
byte and the width-two fast-tab eligibility changes. Other edits must stay within
the selected methods and their native layouts/ABI and pass the same proof/build
contract; a source file's presence does not make all of its methods installed.

From the repository root, with its configured recovery interpreter:

```powershell
python decomp/decomp.py mixed build --project recovered
python decomp/experiments/synedit-78/verify.py
python decomp/experiments/synedit-78/edit_demo.py --cache PATH_TO_OWNED_CACHE
```

Use these expensive commands through the current claim's guarded `run`.
The edit demonstration executes eight installed pure helper/table/key-comparison
APIs from two owned complete EXEs, with character-table/owner guards and unchanged
CODE, stack, FS and nonvolatile-register checks. It never starts the PE entry,
Steam or the game and patches no selected entry or dependency. Natural editor
windows, interactive selection/painting, native construction/destruction and
exception unwinding are not behavior-tested by this fixture. This is a bounded
source increment, not completion of SynEdit or the editor subsystem.
