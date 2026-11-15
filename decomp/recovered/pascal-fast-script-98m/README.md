# Neighbor terrain sizes and scene transform binding

Two exact Pascal methods replace639 indexed bytes. ResizeNeighbors reuses actual
98l terrain/tile/dimension types and resizes corners first, then horizontal and
vertical edge tiles, preserving native border rounding and dimension order.
Allocation remains in native tile Resize0059BA44; the source only coordinates it.

SetScene stores its borrowed owner+100 and assigns three existing coordinate
objects at +48/+4C/+44 for each of four destination scene objects. Virtual Assign
slot+8 belongs to the existing native instances; no source VMT or empty virtual
anchor is installed. All scene/owner/coordinate views are borrowed and must not
be allocated, copied or freed as native owners. Source-owner fields+138 and+E8
and destination fields+108/+10C/+110/+114 are caller/disassembly-grounded.

The explicit UpperSource777A20/LowerSource777A30 bindings resolve already accepted
C3NativePrimitives source bodies at their installed addresses; they receive no
second source credit. Retained external boundaries are rounding004A6A5C, native
tile resize0059BA44 and existing coordinate virtual implementations. Source-owned
height storage and coordinate assignment are the next dependencies. Reproduce
source/MAP/full-CFG/replay proof with
`python decomp/experiments/fast-script-98m/verify.py` through shared claim/run.

No native render/lifecycle behavior test or full-image source-edit demonstration
ran in this fast increment. Proof flags are false; the parent owns aggregate EXE
integration. These editable bindings do not complete the terrain subsystem.
