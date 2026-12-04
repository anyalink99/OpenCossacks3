# Initialized DATA globals, batch 11 (IG9 route, versioned copy)

Code: initialized-globals-9-20261203 unchanged except names (prefix `initialized_globals_11_01/`, cell-mode "both";
owner decision DATA7 Q1 a+b). Run on the tree with the TntDialogs lifecycle source revision installed
(tnt-dialogs-lifecycle-20261203), its only new object is **TntDialogs.ButtonNames** (DATA 0x8FB920, 44 B, eleven nil
WideString slots at load), bound by the revision finalizer's pinned patch (`mov eax, offset ButtonNames`) to the MAP
public of the fresh layer compile (pascal-tnt-dialogs), compiled bytes == native.
Scratch proof base 3e61e6402 + revision + compiled-wide-literal-pools-20261203: discover `{"objects": 1, "fields": 1,
"bytes": 44, "layers": 1, "mismatch_bytes": 0}`, verify --install `{"bytes": 44, "chunks": 1}`.
With the InitWinColors revision (gated, Q-DATA8-1) the same code would also own the 25 clr* vectors + 25 cells.
Pending: source-edit/runtime stages; full-EXE checkpoint (integrator).

Integration (INTEG6, wave 13): the InitWinColors revision was recorded together with the TntDialogs revision before
this batch ran in main, so the same unchanged code selects ButtonNames and the clr* objects together: discover on the
guarded inventory 5,601,653 `{"objects": 51, "fields": 51, "bytes": 544, "pointers": 100, "layers": 2, "mismatch_bytes": 0}`
(re-pinned with DATA7 tools/pins.py). initialized-globals-12-20261203 (the clr* split) is therefore not installed.
