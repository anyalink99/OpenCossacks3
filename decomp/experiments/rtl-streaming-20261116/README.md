# Delphi RTL streaming, strings and property access — 16 November 2026

This continuation installs 66 original Delphi 7 Pascal bodies from the retained
`Classes.pas`, `SysUtils.pas` and `TypInfo.pas` source in
`../../recovered/pascal-fast-rtl-123/`. It adds 5,061 unique indexed bytes and
77 separately owned `finally` bytes. The exact native intervals and per-body
Pascal/MAP/CFG/replay evidence are frozen in `proof.json`; `selection.json`
records the 66 entry addresses. Source routines written in `asm`/`assembler`
were excluded even when their compiled bytes matched. Six candidates that
overlapped the immutable stock DCU layer were also excluded from this installed
batch and replaced by five nonoverlapping Pascal bodies.
Eleven Delphi MAP names are overloaded. For those entries, the installed layer
uses the compiled address pinned by each complete `link_proof`; the verifier
checks the full MAP against that set on a fresh compilation. Unique MAP names
remain direct build-time lookups.

The added APIs cover stream/collection reading and writing, list and string
helpers, conversion and date/time helpers, and RTTI string/interface property
access. Use the Delphi declarations in the three source units as the public
contract. `TReader` and `TWriter` borrow their stream and component graph;
`TCollection` and `TStrings` retain their Delphi owner. Managed strings and
interfaces follow Delphi reference-counted lifetime. Property-info and object
pointers are borrowed views, not separately allocated owning records.

The new source bodies and their exact native code intervals are installed in
`../../recovered/project.json`. They do not transfer ownership of native VMT,
RTTI, global data, resource, stream buffer, or OS state. Calls into such native
boundaries remain. The proof DLL is a compiler carrier, not a game runtime.
The full-image baseline verifies unchanged behavior for these bodies; source
edits and live behavior are still pending. In particular, modified stream
graphs, interface lifetimes, and natural game callbacks have not been run.

From the repository root, reproduce the current unedited source proof and
whole EXE build:

```powershell
python decomp/experiments/rtl-streaming-20261116/verify.py
python decomp/decomp.py mixed build --project recovered
```

For an edit, change the relevant original Pascal declaration/body in the
retained source unit, preserving its ABI and ownership contract. Build the
complete recovered EXE, then exercise that stream/string/property scenario in
an owned test environment. A changed body needs a fresh corresponding proof
and behavior check; the frozen exact baseline does not certify that edit.
