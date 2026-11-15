# FOW bounded vertical source spread

The exact413-byte SpreadVertical body initializes visibility strength around a
source before the recovered axis sweeps. It reuses the actual98e grid/cell types
and98f math boundaries without second source credit. Reproduce full source/MAP/
CFG/replay proof with `python decomp/experiments/fast-script-98g/verify.py` through
shared claim/run.

Starting from the source cell, the two loops propagate forward/backward within
the source radius and grid boundaries. Each stops at an equally strong or stronger
neighbor, copies the winning source index, subtracts rounded Euclidean distance
from that source strength and clamps to zero. The original signed integer div/mod,
integer square behavior, Single narrowing before native rounding, and dynamic loop
bounds are preserved exactly. Cells remain native-owned; no allocation/free occurs.
Inputs retain the original valid-index and dimension preconditions.

This replaces another propagation dependency of the native source collector.
Rounding004A6A5C, min004A6D10 and max004A6D18 remain explicit uninstalled anchors;
grid resize/ownership, source collection, script radius evaluation and reference
lists remain native. Source recovery of collection and owned FOW render tests are
next steps. Runtime/full-image source-edit checks were not run; proof flags remain
false and the parent integrates the aggregate EXE. The subsystem is not complete.
