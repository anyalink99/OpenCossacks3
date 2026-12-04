# Real unit OSWXOpenGL for three accepted bodies (source revision, no byte credit)

`OSWXOpenGL.pas` is the real unit OSWXOpenGL (the OSW fork of GLScene's XOpenGL; IDR segment `_Unit98`) in the part
three accepted bodies need: GLScene's TMapTexCoordMode (TypeInfo 0x4BDD4C, unit OSWXOpenGL), the fork's interface
typed constant `cMapTexCoordModeNames: array [TMapTexCoordMode] of String` (DATA 0x8F4CE8; its six literals at CODE
0x4BDDBC..0x4BDE3B), GLScene's implementation variables, and three bodies:

| VA | Size | Body | Was |
| --- | ---: | --- | --- |
| 0x4BE960 | 136 | `xglPopState` (guarded dense case) | game-template-bodies-139-20261123 `GB004BE960.sub_004BE960` |
| 0x4BEEA8 | 164 | `xglMapTexCoordMask` | opengl-loader-57 `C3XOpenGL.xglMapTexCoordMask` |
| 0x4BEFD4 | 101 | the unit finalization (compiler generated) | game-template-bodies-94-20261123 `GB004BEFD4.Finalization` |

The code text is GLScene's as in the accepted `pascal-opengl/C3XOpenGL.pas`; the assertions compile away under the
project's `-$C-`. `C3GLTypes.pas` is opengl-loader-57's unit, copied unchanged (owner decision V1), for
`GL_TEXTURE0_ARB` as C3XOpenGL uses it.

Evidence: all OSWXOpenGL code in the C3 game, Steam, GOG, editor, config and modman images and in Eador MotBW
(eador_mbw.dll, config, update) is byte-identical after relocation masking (4,912 B; OSWXGL, wave 13); the 2011 Real
Warfare / XIII builds lack the names constant. The constant is read only by XObjectEffect (through the imported-data
cell 0x8FC114) and finalized by this unit's finalization (the only direct reference, 0x4BF00E). Its identifier is in
no image (typed constants have no RTTI); `cMapTexCoordModeNames` follows GLScene's `c` prefix. Lab compiles of the
whole accepted C3XOpenGL text with and without the constant (OSWXGL ct4/ct5) give `.2`..`.4` without it (= RW/XIII)
and `.3`..`.5` with it (= C3), with the same literal placement and finalization order.

Anonymous TypeInfo (measured in this layer's compile): the constant's array type and entering the implementation
section take the first two numbers (the array type's tkArray TypeInfo is unreferenced and dropped), so vStateStack is
`.3` (0x4BDE3C, element TMapTexCoordMode), vComplexMapping `.4` (0x4BDE60, element Cardinal) and
xglMapTexCoordMask's local `units` `.5` (0x4BEE84, element Cardinal), all with DynUnitName OSWXOpenGL. A
compiled-typeinfo-tails batch owns them through these bodies' patches. The finalization finalizes vComplexMapping,
vStateStack and the constant (reverse declaration order, as native); PopState keeps both variables linked (with the
finalization alone they and their DynArrayClear are smart-linked away, as measured for OSWScreen). The constant needs
no reader to stay linked (measured: a harness without any reference to it gives the same finalization).

Bindings: vStateStack 0x902E50, vComplexMapping 0x902E54 (BSS) and cMapTexCoordModeNames 0x8F4CE8 (initialized
DATA) by their MAP symbols (owner decision 2026-12-01); the unit init counter 0x902E44 by the builder's counter
binding; TypeInfo .3/.4/.5 by d7-typeinfo-objects; the System helpers by IDR name.

Catalog: xglMapTexCoordMask's row (0x4BEEA8) belongs to the audited 2026-11-16 ledger base, whose label swap the
catalog generator v2 (native-index-integration-20261122) refuses; generator v3 (native-index-integration-20261203,
owner decision Q-DATA8-1, 2026-12-04) admits it once this revision is in the source revision record v2, so the
catalog step runs after the record build.

Remaining boundaries (`dep_<VA>`): xglMapTexCoordToNull 0x4BEA50, xglMapTexCoordToMain 0x4BEB0C,
xglMapTexCoordToSecond 0x4BEBC8, xglMapTexCoordToDual 0x4BEC98, xglMapTexCoordToArbitrary 0x4BED68 (opengl-loader-57,
opengl-texcoord-modes-20261121). Eliminated dependencies: round 94's explicit DynArrayClear/FinalizeArray calls and its
`array[0..5] of Pointer` view of the names table (now the compiler's finalization of real declarations), round 139's
`array of Integer` view of vComplexMapping (now `array of Cardinal`). Remaining: the other OSWXOpenGL routines stay in
opengl-loader-57, opengl-texcoord-modes-20261121 and template rounds 7/9/17/30/34/37/84/140/234; the six literals stay
owned by editor-typed-ansistrings-20261128 (`Table_008F4CE8`) and the DATA cells by the enum-names data description
(`asm/initialized_data_008f4ce8.asm`); the XObjectEffect readers (rounds 73, 88, 94, 96) keep their `dep_` views of the
cell 0x8FC114 / the table. Behavior and source-edit tests: pending.
