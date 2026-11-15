# Exact GLScene skeleton and face group bodies

This layer compiles the June 2004 GLScene source and uses the existing pinned
scene sources as compiler dependencies. Exact selected bodies cover skeleton
frame matrix calculation and cache ownership, face group lifetime, indexed
face list allocation and material cache lookup. The selected original class
extents and native CFG intervals are checked independently.

The retained MatrixMultiply and SinCos helpers have full instruction and
relocation evidence. These upstream ASM helpers and their native CPU selector
earn zero source credit. The layer reuses accepted rotation and vector-list
dependencies. Broad mesh/render bodies with incompatible native field
layouts are deferred.

Reproduce with `python decomp/experiments/fast-script-98ac/verify.py` through
a shared claim. Full-image and edited runtime verification are pending.
