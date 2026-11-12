# Heightfield sector cache93

Three complete Pascal bodies: Invalidate 00817F70 (233), Rebuild 0081805C (401),
ReleaseCache 008185F0 (150). Existing strict CFG/MAP/link checker is unchanged.
Fixed cache-data ABI checks validate two-level managed arrays, signed ordinal
RTTI, relocation-bearing PPTypeInfo cells, and the native sector allocation VMT.
The retained constructor is a native boundary and earns no source credit.

Run from the repository root through the guarded task launcher:

```
python tools/recovery.py run CLAIM -- python decomp/experiments/heightfield-cache-93/verify.py
python tools/recovery.py run CLAIM -- python decomp/experiments/heightfield-cache-93/edit_demo.py
```

The edit demonstration changes the invalidation height sentinel from -2 to -3,
rebuilds the complete image, and executes its actual installed invalidation body
against guarded synthetic pointer tables. Each full image passes 459141 checks
and384 calls:128 invalidations,128 empty-cache releases and128 no-rebuild calls.
All three installed bodies stay unpatched; there are no native callback models.
The two DynArrayClear calls per empty release execute only their nil branches.
The fixture never executes the PE entry. The source change affects exactly one
byte of the full5768048-byte EXE. 33 negative mutations and21 actual Delphi7
layout/ordinal checks supplement the complete body proofs.
Native allocation, destructor behavior, renderer frames and engine-owned cache
objects are not behavior-tested. This increment does not close that subsystem.
