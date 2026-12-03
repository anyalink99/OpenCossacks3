# tnt-dialogs-lifecycle-20261203: TntDialogs unit initializer/finalizer, source revision (no credit)

TNT Unicode Controls' TntDialogs.pas (unchanged, [pascal-fast-tnt-112](../../recovered/pascal-fast-tnt-112)) declares
`ButtonNames: array[TMsgDlgBtn] of WideString = ('Yes', ..., 'Help')` and has no initialization/finalization section,
so DCC32 emits exactly two lifecycle bodies: the initializer (InitWideStrings over an 11-entry (variable, literal)
table) and the finalizer (FinalizeArray(ButtonNames, TypeInfo(WideString), 11)). The game holds them at 0x8DFDA0 (20 B)
and 0x8DFCFC (69 B), installed so far from template stand-ins (game-template-bodies-300 / -87). This revision installs
them again, identical intervals, from the layer [pascal-tnt-dialogs](../../recovered/pascal-tnt-dialogs/README.md)
(carrier `uses TntDialogs`; unit directory pascal-fast-tnt-112). Source revision v1, no new credit.

Bindings are structural (build.py docstring; pattern of indy-status-array-finalization-20261124): native and compiled
startup-table pairs, shared unit guard, ButtonNames array (MAP), TypeInfo(WideString) cell, FinalizeArray /
InitWideStrings (MAP publics vs the installed native bodies of the same name), HandleFinally, and the init table whose
11 entries are (ButtonNames + 4*(10-i), the WideString literal of the declaration, byte-equal in both images).
verify.py: fresh compile/MAP/CFG/link proof and replay of both bodies, ownership, negatives (truncation, opcode,
binding per body; corrupted guard, element count, TypeInfo, table count, literal text, declaration order).

The compiled TntDialogs CODE module (364 B: literals 180, finalizer 69, fill 3, table 92, initializer 20) has the native
layout 0x8DFC48..0x8DFDB3; the literals, table and the DATA array 0x8FB920 (44 B) are left to the WideString
typed-constant data family (owner decision Q-EXECB-4 / extended Q2). Pending: source-edit and runtime stages.
