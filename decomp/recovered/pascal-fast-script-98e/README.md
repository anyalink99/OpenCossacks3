# Fog-of-war grids: native storage, copy and update scheduling

Eight exact Pascal bodies replace 780 indexed bytes. Reproduce complete
source/MAP/CFG/replay proof with `python decomp/experiments/fast-script-98e/verify.py`
through shared claim/run. No source VMT or native anchor body is installed.

TFowGrid98 is a borrowed view: Count/Width/Height at +4/+8/+0C, cell pointer array
at +10, Phase+14, timing Double+28 and flag+30, settings+38/+3C, native reference
lists+40/+44, script+48, default radius+4C, time+50, group/object cursors+58/+5C and
budget+60. TFadeGrid98 exposes the common storage prefix only. Array declarations
are indexing views, not owned allocation extents. Cells retain native lifetimes;
LOS cells expose time+8, strength/source/previous/run-end at +10/+14/+18/+1C.

Visibility returns zero for positive previous strength and one otherwise.
FreeCells frees each native cell backwards with pinned TObject.Free, deliberately
leaving stale pointers/count until native Resize replaces storage. SetCount calls
native RTL ReallocMem only when count changes and does not construct new entries.
Do not allocate/free a source view, call cleanup twice, or treat these borrowed
classes as owning native layouts. The recovered methods retain native ownership
policies; this module does not establish independent source ownership.

Assign resizes through the native service, copies LOS cell values and selected
settings, then invokes native reference-list assignment at virtual slot+8.
UpdateAll collects every source, sweeps horizontally then vertically, and optionally
records elapsed seconds. UpdateStep uses the original three phases and budget;
it advances collection only when both cursors are zero, and returns phase>2.
Counters/frequency are native Int64 boundaries; Elapsed remains Double.

Remaining dependencies are native resize/cell construction, LOS collection and
propagation algorithms, script evaluation, reference-list implementations and RTL.
The loops/copy/scheduling are now editable source; source-owned cells, resize and
propagation remain next work. Fade-copy recovery was deferred after its one targeted
correction. Runtime FOW rendering, lifecycle behavior and full-image source edits
remain untested in this increment; proof flags say false. The parent owns the
common EXE build. Exact source coverage alone does not complete the FOW subsystem.
