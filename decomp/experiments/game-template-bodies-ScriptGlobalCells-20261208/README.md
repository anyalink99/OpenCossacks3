# Source revision: five script accessor pairs reading their globals through import cells

No byte credit (source revision v1). Wave 14 POOL17 (DATA14W's remaining DATA cells, COORDINATOR 2026-12-08). The 10
accepted rows of game-template-bodies-9-20261123 below (script getter/setter pairs of _Unit315) declared the linker's
import cell itself as a `dep_<cell>: ^T` stand-in. The revision declares the five globals they access in a companion
unit GC0060F254 (`G009059DC..G009059EC: Integer`, BSS, VA names: the real names are unknown) and the bodies read and
assign them by name, so the compile emits the import cells as natively and `cell_bindings` binds each compiled cell to
the native cell (and the compiled variable to its native BSS address, constant delta). The native cells 0x8FC8B0,
0x8FC200, 0x8FC2A8, 0x8FBC60, 0x8FCB54 can then be owned by the approved IG15 rule (import cells whose pointee is a
public BSS variable of the layer's compile, constant-delta layout witness) in initialized-globals-revision-1.

| Setter (stdcall, V: Integer) | Getter (: Pointer) | Import cell | Global |
| --- | --- | --- | --- |
| 0x60F254 | 0x60F268 | 0x8FC8B0 | 0x9059DC |
| 0x60F310 | 0x60F324 | 0x8FC200 | 0x9059E0 |
| 0x60F3CC | 0x60F3E0 | 0x8FC2A8 | 0x9059E4 |
| 0x60F488 | 0x60F49C | 0x8FBC60 | 0x9059E8 |
| 0x60F544 | 0x60F558 | 0x8FCB54 | 0x9059EC |

The getters return the global as a Pointer (cast), as the accepted template did. The builder and verifier are the
CustomDirectoryCell revision's (SignIndices / round 315 chain) with COUNT/BYTES 10/125. Dry build: 10/125
full_pascal_exact; 5 cell bindings, compiled variables at a constant delta from 0x9059DC. Behaviour and source-edit
tests: pending.
