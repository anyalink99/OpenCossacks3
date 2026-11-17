# TX64 fixup recording and linker passes

Eight full Pascal bodies / **404 indexed code bytes**, zero outside-index or
data bytes, installed as `tx64-linker-20261117` in the recovered manifest.
`x64_` is the native library's name; the target is x86. This increment preserves
the byte baseline and does not complete the compiler or linker.

`Tx64Linker.pas` exposes the connected passes used by the previously recovered
`DsCodegen.TLinkerView.Link`: prepare symbols, translate commands, assign frame
offsets, finalize programs, and reset programs after failure. Each visits program
entries backwards. Boolean passes stop at the first failure and accept an empty
list. The per-program symbol-preparation consumer invokes program VMT slot `+20`;
reset invokes `+50`. Their behavior remains controlled by the native program.

`RecordFixup` appends a 16-byte unmanaged record: code offset at `+0`, kind at
`+4`, width tag at `+5`, borrowed symbol at `+8`, target pointer at `+12`.
It preserves the original `High(Fixups) <= FixupCount` capacity condition and
growth by 1024 entries. These tags are native encoded widths, not byte counts.
Only the stream's existing dynamic array owns allocation; symbols and targets
are borrowed. The two padding bytes are intentionally left unchanged.

All view classes borrow original instances. Do not allocate, destroy, copy or
install their source VMTs. `TX64_LinkerProg` is 28 native bytes; the source view
exposes only its first 20. The stream layout is 80 bytes, fixups 16 bytes and
code-symbol records 12 bytes. The Pascal layout probe verifies these fields
without executing generated code. Existing native typeinfo at `0052D8B8` remains
the dynamic array's runtime descriptor; source metadata is not installed.

The eight code dependencies above are replaced by source. The existing linker
orchestrator already binds their native addresses explicitly, so it reaches the
new installed source bodies without another source-credit claim. Program count,
the underlying persistent-list accessor and the trivial per-program finalizer
reuse already accepted source. Program lookup wrapper, per-program translation
and frame layout, the scanner/parser, stream growth, instruction encoder,
resolver/relocator, executable-buffer lifetime, VMTs and metadata still have
native boundaries. The new consumers deliberately preserve virtual dispatch.

Relocation and program-lookup drafts failed exact proof and were excluded;
[evidence and remaining work](../../experiments/tx64-linker-20261117/README.md).
Their static interpretation is not accepted source. A next useful increment is
argument resolution with the symbol/type flags, followed by encoding and fixups.

To reproduce, use the configured interpreter when Python is not in PATH:

```powershell
python tools/recovery.py sync
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/tx64-linker-20261117/verify.py
python tools/recovery.py ledger --check
python tools/recovery_fast_validate.py --claim WINDOW --cache C:/cossacks-deep/.local/v54final --workers 4
```

The final command is the aggregate committed-tree checkpoint, using the current
publication-window resource claim; it does not publish. It compiles the full EXE
through the authenticated canonical cache and compares the complete image with
the pinned baseline. A checkpoint for earlier inputs does not validate this layer.

For a future behavior change, edit the record-growth or pass policy in this unit,
create a separate experimental project/proof, build its full EXE, then exercise
compilation and failure/reset paths on owned scripts and owned assets. The
ordinary baseline build intentionally rejects changed bytes. Source-edit,
CPU fixtures and engine runtime for this increment are **pending**; this guide
documents their path, not a completed behavior experiment.
