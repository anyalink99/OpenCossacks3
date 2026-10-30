# Save/replay paired state proof 05

37 installed complete bodies / 6,036 indexed + 44 outside-index bytes, covered by
`proof.json` and reproducible `verify.py`. The fixed index is unchanged. Source
API, format order, ownership, native boundaries and remaining work are described
in [the production guide](../../recovered/pascal-map-state/README.md).

`build.py` builds a fresh Delphi DLL/MAP and proves complete reachable compiler
and native bodies with the unchanged address linker. The narrow constructor
bounds helper requires exactly eight implicit A5 MOVSD copies, the original D7
constructor allocation/after-construction guards and canonical FS unlink; it does
not grant general segmented/SSE instruction acceptance. Negative tests reject
missing vector copies, altered segment encodings, wrong runtime helpers, truncated
bodies and opcode edits. No constructor helper is installed or counted.

Six dynamic argument-array descriptor pairs are independently checked as unmanaged
four-byte elements. Full season class sizes/managed fields and complete stock ABI
spans are pinned. Native facades/global pointer holders have explicit zero-credit
bindings. The 44 missing index-tail bytes come from complete independently bounded
single-finally CFGs and do not overlap another indexed function.

Owned fixtures cover wire lengths, short-string clamping, all four season slots,
cache callback ordering, stream position, zero padding, index bounds and script
arguments. Complete format/root bodies have exact native proofs; fixtures do not
replace native terrain/machine/child payloads or claim natural game execution.
`edit-demo.json` records the owned source edit through complete EXE and fixtures.
Compiler outputs, MAPs, executables, logs, candidate lists and timing data stay in
ignored local storage. Frozen earlier stage reports are preserved.
