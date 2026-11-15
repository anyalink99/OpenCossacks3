# FOW world-coordinate lookup and script-name binding

Two exact Pascal methods replace238 indexed bytes and reuse the actual borrowed
TFowGrid98/TLosCell98 types from98e. Reproduce source/MAP/complete-CFG/replay proof
with `python decomp/experiments/fast-script-98i/verify.py` through claim/run.

CellAt takes two Single world coordinates, resolves integer world extents, computes
Single cell dimensions and converts the shifted coordinates through the retained
native truncation function. It returns nil outside either grid dimension, otherwise
the existing borrowed LOS cell. Integer world half-extents and Single narrowing
are preserved. SetScriptName resolves a nonempty AnsiString through the native
script root/name lookup; empty clears the borrowed script pointer. No extra checks,
allocations or lifetime changes are added.

FowWorld98.World is only a typed linker declaration for the retained native live
variable referenced by cell008FC414. The unchanged accepted checker proves its
unique HIGHLOW reference-cell identity; no native initial data is copied into the
installed image and no data source credit is claimed. WorldWidth00710208,
WorldHeight00710210, truncation004A6AA0, script root00705944 and name lookup0070E9FC
remain explicit native boundaries. Object/world/script lifetimes remain native.

The script-name getter and budgeted source collector remain deferred after their
one correction. Source collector/radius evaluation, storage ownership, script
lookup and world services are the next dependencies. Runtime FOW images, lifecycle
behavior and full-image source edits remain untested; proof flags are false and
the parent integrates the common EXE. The subsystem is not declared complete.
