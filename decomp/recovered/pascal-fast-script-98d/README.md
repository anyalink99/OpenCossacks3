# PFX source library and effect dispatch

This extension recovers 11 complete bodies / 629 indexed bytes. It supplies
borrowed item and collection APIs while reusing the actual 98/98b/98c source types
and factory bindings. Reproduce strict source/MAP/complete-CFG/replay proof with
`python decomp/experiments/fast-script-98d/verify.py` through shared claim/run.

The item inherits TCollectionItem: SourceID at +0C, SourceName/ManagerName strings
at +10/+14, nine source backend references at +18..+38. The collection inherits
TCollection, with its manager collection reference at +18. Neither view may be
allocated, copied, finalized or destroyed as an owning native instance.

SetSource1/4/5/6/7/8/9 ignore nil inputs and call the retained source assignment.
SetSourceName invokes the backend virtual slot +0C, preserving the original
repeated calls for backends 4 and 5, then assigns its own managed string. No
source virtual-method body or VMT is installed; these declarations describe only
the observed callable slots. Existing backend instances provide their native VMT.
ItemAt checks both bounds. Item CreateEffect chooses a manager kind and native
factory, then applies source settings through ApplyNative. Kind 3 intentionally
uses the native finder (Find3), preserving the original distinction. Collection
CreateEffect requires a nonnil owner and active manager collection, finds the
named source, then delegates creation. All returned effects remain native-owned.

Native source lookup, source settings application, type discrimination, factories,
per-kind assignment and virtual backend implementations remain explicit boundaries.
The new functions remove opaque dispatch bodies without eliminating those retained
dependencies. Next work is source application/type metadata and owned lifecycle
behavior. Runtime rendering, source edits in a full EXE and lifecycle tests remain
pending; proof flags are false and the parent aggregates the common EXE build.
This exact baseline does not claim that the PFX subsystem is complete.
