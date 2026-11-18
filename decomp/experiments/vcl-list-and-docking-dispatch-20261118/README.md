# Delphi list-box text, drag-end and docking dispatch

This layer installs six Pascal methods from `StdCtrls`, `ComCtrls` and
`Controls`. It covers ANSI list-box text retrieval, drag cancellation and
completion, page docking notification, button activation and control extents.
The methods account for 180 indexed bytes and 526 bytes outside the frozen
index.

The verifier checks the paired native and compiled dispatch slots, the full
CFGs, Win32 imports and accepted targets. Native and compiled RTTI identify
the previously accepted `TabVisible` setter. The retained `StrCopy` routine
has a complete identical 40-byte CFG and the Delphi `PChar` ABI. Neither
dependency earns new source credit. Every installed body replays exactly.

Run `python decomp/experiments/vcl-list-and-docking-dispatch-20261118/verify.py`
to regenerate the carrier and proof. The [editable build instructions](../../recovered/README.md)
cover the complete EXE path. Source-edit and runtime tests of ANSI list-box
messages, drag completion and docking remain pending.
