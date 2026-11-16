# D: offline error resolver

`resolver.py` reads G0 v1 fault/source/generation packets and produces JSON and
readable reports without an installed game. It never loads a DLL or executes
captured machine code. Source snippets come from hash-validated archived bytes;
paths are labels, never instructions to reopen current installed sources.

This implementation supports exact script instruction origins for valid final
maps, decoded script CALL sites, native module/RVA, and separately labelled
last-observed context. It does not create maps or capture exceptions itself.
Real-game end-to-end verification remains pending A/B/C native integration and
later authorized runtime work. Recovered Pascal line support E is not included.

## Usage

Use the repository recovery environment (Capstone x86 decoder included):

```powershell
python decomp/diagnostics/resolve/resolver.py --event event.json --source-map source.json --generation generation.json --json-out report.json --text-out report.txt
```

Repeat `--source-map` and `--generation` for multiple packets. Retirement updates
may be supplied together with the immutable original generation. Outputs must
be new files: original evidence and earlier reports are never overwritten.
Without `--json-out`, JSON is written to stdout. Invalid/missing fault packets
produce an explained empty report and exit 2; a structurally valid event returns
0 even when some frames cannot be resolved. Check outcomes and warnings, not only
exit status. A packet read is limited to 64 MiB; choose a bounded number of input
packets when integrating the capture spool. No network or automatic transmission.

`--walk-ebp` adds bounded candidates from the archived stack window. The resolver
checks alignment, captured-memory bounds, ESP lower bound, increasing EBP and
cycles, with at most 256 displayed frames/observations. It never reads process
memory. EBP-based frames remain heuristic: optimized functions, exceptional
unwinding, missing prologues and script/native transitions can truncate or fool
this walk. It is not a complete x86 stack unwinder. Captured producer frames are
preserved with their original PC kind and collection method.

## Exactness and refusal rules

- Session, build, map and generation identities must agree. Historical lifetimes
  are half-open; address reuse never transfers a previous generation's sources.
  Overlapping code owners or live allocations are rejected.
- Fault PC must be at a decoded instruction boundary and agree with exception
  address and EIP. Decode begins at a supplied final-command boundary, using the
  archived relocated bytes. A wrong producer map cannot be made trustworthy by
  this resolver: correct native provenance remains B's obligation.
- A return PC is resolved only when a decoded CALL ends exactly at that PC.
  This includes indirect calls and the code-end boundary. No universal PC-1 rule
  is used. The CALL site is not the instruction that faulted in a native callee.
- Generated helpers, gaps, allocation slack, zero-width source locations,
  absent/corrupt sources, foreign packets and contradictory identities cannot
  acquire a guessed file/line. Available function/module information is retained.
- Approximate source anchors and stack scans are labelled `symbol-only`; an
  attached source is a candidate/anchor. Last-observed is always separate, with
  stale-generation and different-thread reasons. It is never promoted to fault.
- Display line numbers are one-based, byte columns zero-based. CRLF/CR/LF count
  as source line breaks, independently of native tokenizer counters. UTF-8 and
  CP1251 positions are byte positions, not visual tab/Unicode columns.
- EXCEPTION_RECORD parameters determine AV read/write/execute. Unknown parameter
  values stay unknown. Reports retain decoded registers and exception fields;
  original OS CONTEXT and stack remain in the untouched input packet.

Instruction decoding is capped at 65,536 bytes from a command boundary. Missing
raw OS CONTEXT and partial captures are reported. Text output escapes embedded
control characters in captured filenames and source text. Excerpts are bounded
to 512 source bytes and explicitly marked when truncated in JSON.

## Validation boundary

```powershell
python tools/diagnostics_workflow.py run D -- python decomp/diagnostics/resolve/verify.py -v
```

Synthetic cases cover exact source/instruction resolution, multibyte instruction
interiors, gaps/slack, direct/indirect calls, return-at-end, false callsites,
module/script mixed frames, build/session/hash conflicts, missing snapshots,
generation replacement and retirement update order, identity/overlap conflicts,
source anchors, scanned frames, context mismatch, CRLF/CR and UTF-8/CP1251 byte
columns, stale observations, corrupt EBP chains, AV parameter types, malformed
JSON and CLI preservation of inputs. No user crash sample is treated as a fixture
or solved incident. Native prologue-specific unwind rules, Pascal line maps,
native capture delivery and real-game/source-edit behavior remain unverified.

Result on 2026-11-16: 18 tests passed; no native execution.
