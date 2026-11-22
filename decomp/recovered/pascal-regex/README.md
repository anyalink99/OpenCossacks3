# Editable regular-expression compiler increment

37 complete Pascal functions are installed by the `regex-62` layer in
`../project.json`: 8,255 unique indexed bytes and 85 additional owned bytes
(57 cleanup/code bytes and 28 dense-case table bytes). Literal constant arrays,
class metadata, uninstalled helper bodies and the assembler `ReturnAddr` routine
earn no source credit. This is a compiler/parser and property increment; the
entire regular-expression engine is not yet recovered.

The `regex-unquote-20261122` layer installs the nested escape decoder from this
same unit. Its 333 bytes include 56 bytes of compiler-generated switch data.
`UnQuoteChar` borrows the parser cursor and parent frame, calls the admitted
`HexDig` routine, and dispatches errors through the native VMT.
[Proof and edit path](../../experiments/regex-unquote-20261122/README.md)

The `regex-bitset-switch-20261122` layer installs `TRegExpr.regrepeat` and
`TRegExpr.MatchPrim` from this unit, including their Delphi opcode tables.
They borrow the existing instance and keep the installed callback and virtual
error ABI. [Proof and edit path](../../experiments/regex-bitset-switch-20261122/README.md)

The `regex-first-set-20261122` layer installs `TRegExpr.FillFirstCharSet` from
the [older source variant](../pascal-regex-first-set/RegExpr.pas). It updates
the existing object's character set and retains three typed native constant
bindings. [Proof and edit path](../../experiments/regex-first-set-20261122/README.md)

The `regex-error-raise-20261122` layer installs the Pascal `TRegExpr.Error`
body and its compiler-generated cleanup. The separate lexical `ReturnAddr`
helper and the Delphi RTL exception runtime retain their native bindings.
[Proof and edit path](../../experiments/regex-error-raise-20261122/README.md)

The mixed image can generate the matcher's three fixed byte sets and the
error method's two string literals from typed declarations. The five objects
cover 121 bytes. [Data proof](../../experiments/regex-typed-data-20261122/README.md)

`RegExpr.pas` retains the public `TRegExpr` API: `Expression`, `InputString`,
`Compile`, `Exec`, `ExecNext`, `Match`, `MatchPos`, `MatchLen`, modifiers and
`SubExprMatchCount`. The accepted subset includes expression/input setters,
match getters, modifier parsing, program validation and most compiler emission
and parsing routines. The exact installed list is
[`api.json`](../../experiments/regex-62/api.json).

The source derives from the author's
[TRegExpr repository](https://github.com/andgineer/TRegExpr/tree/34fef69ededf05cbb98a00b062eb79df19f6a3bc),
`Source/RegExpr.pas`; its attribution and license remain in the unit. Recovery
adaptations restore legacy opcodes before `\b`/`\B`, `OPEN=37`, the older
`StrPCopy` expression setter, direct signed tail offsets and older compiler
bookkeeping. Source support methods outside the accepted list are not native
equivalence claims and are not installed.

`TRegExpr` and `ERegExpr` have independently checked native/source instance sizes
336 and 20 bytes. Installed methods operate on existing native instances and
their native VMTs. No source VMT is installed. Native construction, destruction,
heap lifetime, exception dispatch and other unaccepted helpers remain boundaries.
Do not infer native allocation or destruction authority from the matching class
size. `AnsiString` results use the original managed-string ABI; compiled source
setters preserve their exact native allocation/copy/cleanup calls.

Reproduce through a current shared claim and the local sealed launcher:

```powershell
python tools/recovery.py run --claim <claim> -- python decomp/experiments/regex-62/verify.py
python tools/recovery.py run --claim <claim> -- python decomp/experiments/regex-62/edit_demo.py
```

Use the existing cache54 launcher for cache-consuming work; its profile,
environment, paths and cache remain ignored local data. The original uncached
CLI remains available.

The demonstrated edit changes `HexDig`'s `ord('0')` subtraction to `ord('1')`.
A full 5,768,048-byte baseline EXE is byte-exact; the edited full EXE differs by
one byte at `004ACC43`. Each image's actual 72-byte function executes all 256
byte inputs eight times in an owned Win32 process. Valid results decrease by one;
invalid inputs keep error108 and return0. Hidden static-link ABI, virtual error
callback, stack and callee-saved registers are checked. No image code is patched
by the fixture and its PE entry point is not executed.

The source integration fixture exercises accepted parsing/properties with the
unit's uninstalled upstream support constructor, matcher, escape and error
methods. It does not prove those support bodies against the native engine.
Natural game/VM execution, native object lifetime, renderer and arbitrary parser
or matcher edits remain unverified. Supported edits must retain the fixed-slot
layout and pinned address dependencies and receive their own behavior checks.
