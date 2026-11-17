# Script diagnostics prerequisites

This increment installs **26 complete Pascal bodies**, **1,581 indexed bytes**
and **88 separately owned bytes outside the fixed index**, through the
`script-diagnostics-20261116` layer in `../project.json`. It preserves original
behavior and adds no diagnostics. It is not a complete stack-trace subsystem.

The proposed next stages and parallel work packages are in the
[script and engine error diagnostics roadmap](../../../docs/SCRIPT_ERROR_DIAGNOSTICS_ROADMAP.md).
That roadmap is a plan; it does not change the verified scope of this increment.

The exact source/MAP/CFG/ABI/relocation/replay report and native research are in
[`../../experiments/script-diagnostics-20261116`](../../experiments/script-diagnostics-20261116/README.md).
Names introduced here are descriptive recovery names, not claimed original API names.

## Recovered APIs

| Unit | Installed behavior |
| --- | --- |
| `DsLocations` | Token clear/copy and tokenizer source reset/advance preserve line and column; program source attachment/detachment and root lookup; watcher-to-program lookup; error formatting and failure flag; compile options/wrapper; shared symbol address assignment |
| `DsDebugger` | Registration/retrieval of the existing `IDSDebugger` interface, preserving reference counting and finally cleanup |
| `DsSourceFiles` | Assign merged source and rebuild its filename list; extract a filename from an include marker, using the existing recovered `RegExpr` API |
| `DsCodegen` | Existing debug-location dispatch; packed command/argument initialization; record symbol/code offsets; emit a byte; finalize the instruction stream; orchestrate all linker phases and release the native stream in `finally` |

`DiagnosticsLayout.pas` and the DPR are compile-only retention/layout probes.
They are neither installed nor executed. `*Native` raising bodies are compiler
anchors only: installed calls bind to explicitly verified native entries (or to
another installed recovered body). They never enter the output EXE or source count.

## What the address/source mechanism actually does

1. A generated kind-2 pseudo-command identifies a program or label symbol.
   Native encoding at `0052DA48` calls recovered `RecordSymbol` (`0052E3E4`),
   which stores a **12-byte record: code offset, width tag 3, symbol pointer**.
   The capacity check uses `High(Symbols) <= SymbolCount`, including its original
   early growth behavior. It is not a length-based replacement.
2. Native relocation (`0052DE34`) visits these records and calls the symbol's
   virtual slot `+14` with **buffer base + offset**. Recovered `AssignAddress`
   (`0051FB6C`) stores that value at symbol `+14` and sets flag bit 1, only if
   it was not already assigned. The same base-object setter also serves stack
   offsets for other symbol kinds; an arbitrary symbol value is not always a PC.
3. Recovered stream `Finish` invokes relocation, transfers the buffer/size,
   and clears symbol/fixup counts. Recovered `Link` installs the buffer through
   the native root-program slot `+54`. The native owner records `CodeBuffer +4C`
   and `CodeSize +5C`. This establishes the **forward function/symbol → address**
   relationship, not an enduring reverse PC-to-line index.
   The transferred size is `BufferSize`, not the emitted-byte `Position`.
   Program `CodeSize` therefore must not be treated as a proved exact function
   extent. The [buffer-owner increment](../pascal-ds-code-buffer/README.md)
   now installs that shared setter from source; this does not create a reverse index.
4. The separate debug path emits calls carrying **current block, EBP frame,
   line and column**. Native bridges at `0051D010`, `0051D0C4`, `0051D174`
   construct a watcher and invoke interface slots `+10`, `+0C`, `+14`
   (source point, enter, leave). Each frees the watcher and releases interface
   temporaries through two finally frames. These bridges are researched and
   CFG-checked but are **not accepted Pascal bodies** in this increment.
5. Recovered `TWatcherView.ProgramObject` follows `Block +64` to its program;
   `RootProgram` follows parents at `+6C`. `AttachSource` retains the source at
   `+44` while compile information is attached. Token coordinates remain raw
   native values; this increment introduces no line-base conversion.
6. The native loader prefixes file text with CRLF + `//#include<filename>` + CRLF.
   Recovered `AssignMergedSource` finds these markers and rebuilds `Files`.
   `IncludeFileName` extracts the filename; native `007098A8` uses it when
   splitting merged text back into files. These are provenance markers, not
   evidence of an existing arbitrary-PC → original-file-line routine.

Thus the existing pieces are **symbol → generated address** and
**executing debug hook → frame/block/program + source coordinates**. Joining an
arbitrary fault address to a function interval, then to an original filename and
line, remains open. A call stack is not the same thing as the lexical program
parent chain. No stack walker or post-exception source resolver is claimed here.

## Ownership and remaining native dependencies

All `*View` classes borrow native objects. Even matching instance sizes do not
authorize source-side allocation, copying, destruction, or VMT replacement.
The installed linker constructs the instruction stream through the **native**
constructor/VMT and frees that native instance in its original finally block.
The existing stream owns its dynamic arrays. The debugger's live interface cell
is retained at `00902F64`; the carrier's cell and RTTI are not installed.
`AnsiString`, open-array formatting, interfaces and native VMT calls retain
their original Delphi 7 ABI. Source filename extraction preserves the original
regex lifetime behavior, including its existing exception paths.

Removed code dependencies: the 26 installed bodies, including symbol recording,
address assignment, source attachment, source-marker consumers and linker
orchestration. The regex expression/match accessors reuse already recovered code;
they receive no duplicate credit.

Still native: the full tokenizer scanner/parser, compiler finish, raw file/mod
loading and merging, command emitters, instruction encoder/resolver/relocator,
code-buffer protection/installation, class metadata, constructors/destructors,
regex execution, debugger UI callbacks and general exception dispatch/unwinding.
Two emitter drafts and three callback-bridge drafts failed strict byte proof
and were excluded; reasons are recorded in `deferred.json`. Reopen them only
with additional ABI/frame evidence. Next work should close those exact bodies,
recover the complete function interval/line association and exception propagation,
and determine whether a reverse lookup exists or would require a later behavior change.

## Reproduce and edit

From the repository root, after `sync` and the appropriate shared claim:

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/script-diagnostics-20261116/verify.py
python decomp/experiments/network-sockets-20261115/checkpoint.py validate --claim WINDOW --storage C:/fv119-b4ed2d81 --cache C:/cossacks-deep/.local/cache310 --workers 4
python tools/recovery.py ledger --check
```

Use the configured Python from `.local/recovery-config.json` when `python` is
not on PATH. The complete baseline is `decomp/recovered/build/cossacks.exe` in
the returned validation snapshot. The existing checkpoint adapter archives
exactly three generated JPEG sidecars before the unchanged cache inventory
checks. The local RTL adapter in `script-diagnostics-integration-20261116`
preserves its frozen proof while resolving a CODE/DATA `Format` name collision.
The verifier freshly compiles actual Pascal and checks 42 layout constants,
native class extents, explicit boundaries, complete CFG/finally tails,
relocations, interval ownership and exact replay. Historical proofs are preserved.

These sources support inspection and future changes to the recovered mechanisms.
The ordinary build intentionally rejects behavior-changing edits against the
pinned baseline; such edits need a separate project/proof and an authorized
source-edit validation path. No source-edit demonstration, DLL execution, game
launch or runtime experiment was performed for this increment. Those stages
remain **pending**, as required by the current task's static-only scope.
