C3AlignZero30 equ 0x0
C3AlignZero27 equ 0x0
; Generated fixed-address x86-32 source. Edit with --allow-changes.
bits 32
org 0x0067101d
; Explicit ModRM direction: NASM otherwise chooses a different, equivalent
; register-register opcode. Operands, not original encoded bytes, define ModRM.
%define c3_eax 0
%define c3_ecx 1
%define c3_edx 2
%define c3_ebx 3
%define c3_esp 4
%define c3_ebp 5
%define c3_esi 6
%define c3_edi 7
%define c3_al 0
%define c3_cl 1
%define c3_dl 2
%define c3_bl 3
%define c3_ah 4
%define c3_ch 5
%define c3_dh 6
%define c3_bh 7
%macro c3rr 3
    db %1, 0xc0 + ((c3_ %+ %2) << 3) + (c3_ %+ %3)
%endmacro
%macro c3_at 3+
    times %1 - ($-$$) db 0
    %3
    times (%1 + %2) - ($-$$) db 0
%endmacro
%macro opaque 3
    incbin "../opaque.bin", %2, %3
%endmacro
; Script API declaration C3ScriptRuntime.RegisterGUI[463], VA 0067101D..00671041
    db `ventStateOnBeforeCmdExecute: String`
    db 0
opaque 0x24, 0x270441, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[464], VA 00671044..0067107C
    dd -1, 47
    db ` function GetGUIEventStateOnProgressGUI: String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[465], VA 0067107C..006710B5
    dd -1, 48
    db ` function GetGUIEventStateOnPressMiniMap: String`
    db 0
opaque 0x98, 0x2704b5, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[466], VA 006710B8..006710EE
    dd -1, 45
    db ` function GetGUIEventStateOnResizeGUI: String`
    db 0
opaque 0xd1, 0x2704ee, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[467], VA 006710F0..00671124
    dd -1, 43
    db ` function GetGUIEventStateOnKeyDown: String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[468], VA 00671124..00671157
    dd -1, 42
    db ` function GetGUIEventStateOnChange: String`
    db 0
opaque 0x13a, 0x270557, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[469], VA 00671158..0067118E
    dd -1, 45
    db ` function GetGUIEventStateOnLanChange: String`
    db 0
opaque 0x171, 0x27058e, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[470], VA 00671190..006711C9
    dd -1, 48
    db ` function GetGUIEventStateOnGUIHookEvent: String`
    db 0
opaque 0x1ac, 0x2705c9, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[471], VA 006711CC..00671206
    dd -1, 49
    db ` function GetGUIEventStateOnBeforeLoadMap: String`
    db 0
opaque 0x1e9, 0x270606, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[472], VA 00671208..00671241
    dd -1, 48
    db ` function GetGUIEventStateOnAfterLoadMap: String`
    db 0
opaque 0x224, 0x270641, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[473], VA 00671244..00671281
    dd -1, 52
    db ` function GetGUIEventStateOnAfterFullLoadMap: String`
    db 0
opaque 0x264, 0x270681, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[474], VA 00671284..006712BE
    dd -1, 49
    db ` function GetGUIEventStateOnBeforeSaveMap: String`
    db 0
opaque 0x2a1, 0x2706be, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[475], VA 006712C0..006712F9
    dd -1, 48
    db ` function GetGUIEventStateOnAfterSaveMap: String`
    db 0
opaque 0x2dc, 0x2706f9, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[476], VA 006712FC..0067133F
    dd -1, 58
    db `procedure SetGUIEventStateOnCreateGUI(const aname: String)`
    db 0
opaque 0x322, 0x27073f, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[477], VA 00671340..00671384
    dd -1, 59
    db `procedure SetGUIEventStateOnDestroyGUI(const aname: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[478], VA 00671384..006713C7
    dd -1, 58
    db `procedure SetGUIEventStateOnUpdateGUI(const aname: String)`
    db 0
opaque 0x3aa, 0x2707c7, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[479], VA 006713C8..0067140A
    dd -1, 57
    db `procedure SetGUIEventStateOnPressGUI(const aname: String)`
    db 0
opaque 0x3ed, 0x27080a, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[480], VA 0067140C..00671450
    dd -1, 59
    db `procedure SetGUIEventStateOnUnPressGUI(const aname: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[481], VA 00671450..00671492
    dd -1, 57
    db `procedure SetGUIEventStateOnClickGUI(const aname: String)`
    db 0
opaque 0x475, 0x270892, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[482], VA 00671494..006714DB
    dd -1, 62
    db `procedure SetGUIEventStateOnMouseEnterGUI(const aname: String)`
    db 0
opaque 0x4be, 0x2708db, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[483], VA 006714DC..00671523
    dd -1, 62
    db `procedure SetGUIEventStateOnMouseLeaveGUI(const aname: String)`
    db 0
opaque 0x506, 0x270923, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[484], VA 00671524..00671567
    dd -1, 58
    db `procedure SetGUIEventStateOnMouseMove(const aname: String)`
    db 0
opaque 0x54a, 0x270967, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[485], VA 00671568..006715AB
    dd -1, 58
    db `procedure SetGUIEventStateOnMouseDown(const aname: String)`
    db 0
opaque 0x58e, 0x2709ab, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[486], VA 006715AC..006715ED
    dd -1, 56
    db `procedure SetGUIEventStateOnMouseUp(const aname: String)`
    db 0
opaque 0x5d0, 0x2709ed, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[487], VA 006715F0..00671631
    dd -1, 56
    db `procedure SetGUIEventStateOnHintGUI(const aname: String)`
    db 0
opaque 0x614, 0x270a31, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[488], VA 00671634..0067167E
    dd -1, 65
    db `procedure SetGUIEventStateOnProcessSelection(const aname: String)`
    db 0
opaque 0x661, 0x270a7e, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[489], VA 00671680..006716C8
    dd -1, 63
    db `procedure SetGUIEventStateOnBeginSelection(const aname: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[490], VA 006716C8..0067170E
    dd -1, 61
    db `procedure SetGUIEventStateOnEndSelection(const aname: String)`
    db 0
opaque 0x6f1, 0x270b0e, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[491], VA 00671710..00671756
    dd -1, 61
    db `procedure SetGUIEventStateOnCameraRotate(const aname: String)`
    db 0
opaque 0x739, 0x270b56, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[492], VA 00671758..006717A0
    dd -1, 63
    db `procedure SetGUIEventStateOnCameraDistance(const aname: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[493], VA 006717A0..006717E4
    dd -1, 59
    db `procedure SetGUIEventStateOnCmdExecute(const aname: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[494], VA 006717E4..0067182E
    dd -1, 65
    db `procedure SetGUIEventStateOnBeforeCmdExecute(const aname: String)`
    db 0
opaque 0x811, 0x270c2e, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[495], VA 00671830..00671875
    dd -1, 60
    db `procedure SetGUIEventStateOnProgressGUI(const aname: String)`
    db 0
opaque 0x858, 0x270c75, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[496], VA 00671878..006718BE
    dd -1, 61
    db `procedure SetGUIEventStateOnPressMiniMap(const aname: String)`
    db 0
opaque 0x8a1, 0x270cbe, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[497], VA 006718C0..00671903
    dd -1, 58
    db `procedure SetGUIEventStateOnResizeGUI(const aname: String)`
    db 0
opaque 0x8e6, 0x270d03, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[498], VA 00671904..00671945
    dd -1, 56
    db `procedure SetGUIEventStateOnKeyDown(const aname: String)`
    db 0
opaque 0x928, 0x270d45, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[499], VA 00671948..00671988
    dd -1, 55
    db `procedure SetGUIEventStateOnChange(const aname: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[500], VA 00671988..006719CB
    dd -1, 58
    db `procedure SetGUIEventStateOnLanChange(const aname: String)`
    db 0
opaque 0x9ae, 0x270dcb, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[501], VA 006719CC..00671A12
    dd -1, 61
    db `procedure SetGUIEventStateOnGUIHookEvent(const aname: String)`
    db 0
opaque 0x9f5, 0x270e12, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[502], VA 00671A14..00671A5B
    dd -1, 62
    db `procedure SetGUIEventStateOnBeforeLoadMap(const aname: String)`
    db 0
opaque 0xa3e, 0x270e5b, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[503], VA 00671A5C..00671AA2
    dd -1, 61
    db `procedure SetGUIEventStateOnAfterLoadMap(const aname: String)`
    db 0
opaque 0xa85, 0x270ea2, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[504], VA 00671AA4..00671AEE
    dd -1, 65
    db `procedure SetGUIEventStateOnAfterFullLoadMap(const aname: String)`
    db 0
opaque 0xad1, 0x270eee, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[505], VA 00671AF0..00671B37
    dd -1, 62
    db `procedure SetGUIEventStateOnBeforeSaveMap(const aname: String)`
    db 0
opaque 0xb1a, 0x270f37, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[506], VA 00671B38..00671B7E
    dd -1, 61
    db `procedure SetGUIEventStateOnAfterSaveMap(const aname: String)`
    db 0
opaque 0xb61, 0x270f7e, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[507], VA 00671B80..00671BA1
    dd -1, 24
    db `procedure GUIPrepareLoad`
    db 0
opaque 0xb84, 0x270fa1, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[508], VA 00671BA4..00671BED
    dd -1, 64
    db ` function GetGUICursorIndexByName(const cursor: String): Integer`
    db 0
opaque 0xbd0, 0x270fed, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[509], VA 00671BF0..00671C29
    dd -1, 48
    db `procedure SetGUIKeyRepeatDelay(const val: Float)`
    db 0
opaque 0xc0c, 0x271029, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[510], VA 00671C2C..00671C5A
    dd -1, 37
    db ` function GetGUIKeyRepeatDelay: Float`
    db 0
opaque 0xc3d, 0x27105a, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[511], VA 00671C5C..00671C95
    dd -1, 48
    db `procedure SetGUIKeyDoubleDelay(const val: Float)`
    db 0
opaque 0xc78, 0x271095, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[512], VA 00671C98..00671CC6
    dd -1, 37
    db ` function GetGUIKeyDoubleDelay: Float`
    db 0
opaque 0xca9, 0x2710c6, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[513], VA 00671CC8..00671D00
    dd -1, 47
    db `procedure SetGUIHintWaitDelay(const val: Float)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[514], VA 00671D00..00671D2D
    dd -1, 36
    db ` function GetGUIHintWaitDelay: Float`
    db 0
opaque 0xd10, 0x27112d, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[515], VA 00671D30..00671D62
    dd -1, 41
    db ` function GetGUIProgressInterval: Integer`
    db 0
opaque 0xd45, 0x271162, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[516], VA 00671D64..00671DA1
    dd -1, 52
    db `procedure SetGUIProgressInterval(const val: Integer)`
    db 0
opaque 0xd84, 0x2711a1, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[517], VA 00671DA4..00671DC6
    dd -1, 25
    db `procedure GUILoadTextures`
    db 0
opaque 0xda9, 0x2711c6, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[518], VA 00671DC8..00671DEC
    dd -1, 27
    db `procedure GUIUnloadTextures`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[519], VA 00671DEC..00671E10
    dd -1, 27
    db `procedure GUIReloadTextures`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[520], VA 00671E10..00671E35
    dd -1, 28
    db `procedure GUIInvokeMouseMove`
    db 0
opaque 0xe18, 0x271235, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[521], VA 00671E38..00671E66
    dd -1, 37
    db `procedure GUIMouseMove(x, y: Integer)`
    db 0
opaque 0xe49, 0x271266, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[522], VA 00671E68..00671EB5
    dd -1, 68
    db ` function GetGUITextureWidth(const libmaterialname: String): Integer`
    db 0
opaque 0xe98, 0x2712b5, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[523], VA 00671EB8..00671F06
    dd -1, 69
    db ` function GetGUITextureHeight(const libmaterialname: String): Integer`
    db 0
opaque 0xee9, 0x271306, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[524], VA 00671F08..00671F57
    dd -1, 70
    db `procedure GUIDelayExecuteState(const state: String; const time: Float)`
    db 0
opaque 0xf3a, 0x271357, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[525], VA 00671F58..00671F8A
    dd -1, 41
    db ` function GetGUIDelayExecuteState: String`
    db 0
opaque 0xf6d, 0x27138a, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[526], VA 00671F8C..00671FBC
    dd -1, 39
    db ` function GetGUIDelayExecuteTime: Float`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[527], VA 00671FBC..0067200C
    dd -1, 71
    db `procedure GUIAddDelayState(const state: String; unique, first: Boolean)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[528], VA 0067200C..00672047
    dd -1, 50
    db `procedure GUIRemoveDelayState(const state: String)`
    db 0
opaque 0x102a, 0x271447, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[529], VA 00672048..0067206E
    dd -1, 29
    db `procedure GUIClearDelayStates`
    db 0
opaque 0x1051, 0x27146e, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[530], VA 00672070..0067209F
    dd -1, 38
    db ` function GUICountDelayStates: Integer`
    db 0
opaque 0x1082, 0x27149f, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[531], VA 006720A0..006720E2
    dd -1, 57
    db ` function GUIFindDelayState(const state: String): Integer`
    db 0
opaque 0x10c5, 0x2714e2, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[532], VA 006720E4..0067210D
    dd -1, 32
    db `procedure GUIEvaluateDelayStates`
    db 0
opaque 0x10f0, 0x27150d, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[533], VA 00672110..0067214E
    dd -1, 53
    db `procedure GUIElementInternalMouseMove(index: Integer)`
    db 0
opaque 0x1131, 0x27154e, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[534], VA 00672150..00672188
    dd -1, 47
    db `procedure GUIInternalMouseEnter(index: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[535], VA 00672188..006721BC
    dd -1, 43
    db ` function GUITestElementUnderMouse: Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[536], VA 006721BC..006721F2
    dd -1, 45
    db ` function GUIUpdateElementUnderMouse: Integer`
    db 0
opaque 0x11d5, 0x2715f2, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[537], VA 006721F4..0067226D
    dd -1, 112
    db `procedure GetGUIElementFontTextFormatRect(const fontname, text: String; var width: Integer; var height: Integer)`
    db 0
opaque 0x1250, 0x27166d, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[538], VA 00672270..006722F5
    dd -1, 124
    db `procedure GetGUIElementFontWideTextFormatRect(const fontname: String; arg: Integer; var width: Integer; var height: Integer)`
    db 0
opaque 0x12d8, 0x2716f5, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[539], VA 006722F8..0067235E
    dd -1, 93
    db ` function GetGUIWrappedTextFormatByFont(const fontname, text: String; width: Integer): String`
    db 0
opaque 0x1341, 0x27175e, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[540], VA 00672360..006723C1
    dd -1, 88
    db `procedure GetGUIWrappedWideTextFormatByFont(const fontname: String; arg, width: Integer)`
    db 0
opaque 0x13a4, 0x2717c1, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[541], VA 006723C4..00672415
    dd -1, 72
    db `procedure SetGUIElementColorAttention(index: Integer; r, g, b, a: Float)`
    db 0
opaque 0x13f8, 0x271815, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[542], VA 00672418..00672464
    dd -1, 67
    db `procedure SetGUIElementColorInfo(index: Integer; r, g, b, a: Float)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[543], VA 00672464..006724B5
    dd -1, 72
    db `procedure SetGUIElementColorExtraInfo(index: Integer; r, g, b, a: Float)`
    db 0
opaque 0x1498, 0x2718b5, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[544], VA 006724B8..00672507
    dd -1, 70
    db `procedure SetGUIElementColorWarning(index: Integer; r, g, b, a: Float)`
    db 0
opaque 0x14ea, 0x271907, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[545], VA 00672508..0067255D
    dd -1, 76
    db `procedure GetGUIElementColorAttention(index: Integer; var r, g, b, a: Float)`
    db 0
opaque 0x1540, 0x27195d, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[546], VA 00672560..006725B0
    dd -1, 71
    db `procedure GetGUIElementColorInfo(index: Integer; var r, g, b, a: Float)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[547], VA 006725B0..00672605
    dd -1, 76
    db `procedure GetGUIElementColorExtraInfo(index: Integer; var r, g, b, a: Float)`
    db 0
opaque 0x15e8, 0x271a05, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[548], VA 00672608..0067265B
    dd -1, 74
    db `procedure GetGUIElementColorWarning(index: Integer; var r, g, b, a: Float)`
    db 0
opaque 0x163e, 0x271a5b, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[549], VA 0067265C..006726A8
    dd -1, 67
    db `procedure GetGUIElementColor(index: Integer; var r, g, b, a: Float)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[550], VA 006726A8..006726F9
    dd -1, 72
    db `procedure SetGUIElementTextFormatted(index: Integer; formatted: Boolean)`
    db 0
opaque 0x16dc, 0x271af9, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[551], VA 006726FC..00672742
    dd -1, 61
    db ` function GetGUIElementTextFormatted(index: Integer): Boolean`
    db 0
opaque 0x1725, 0x271b42, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[552], VA 00672744..00672790
    dd -1, 67
    db ` function GetFormatFontFamilyCount(const fontname: String): Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[553], VA 00672790..006727F5
    dd -1, 92
    db ` function GetFormatFontFamilyNameByIndex(const fontname: String; const idx: Integer): String`
    db 0
opaque 0x17d8, 0x271bf5, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[554], VA 006727F8..0067285E
    dd -1, 93
    db ` function GetFormatFontFamilyStyleByIndex(const fontname: String; const idx: Integer): String`
    db 0
opaque 0x1841, 0x271c5e, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[555], VA 00672860..006728C8
    dd -1, 95
    db ` function GetFormatFontFamilyIndexByStyle(const fontname: String; const style: String): Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[556], VA 006728C8..0067292E
    dd -1, 93
    db ` function GetFormatFontFamilyNameByStyle(const fontname: String; const style: String): String`
    db 0
opaque 0x1911, 0x271d2e, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[557], VA 00672930..00672962
    dd -1, 41
    db ` function GetFormatSyntaxTagStyle: String`
    db 0
opaque 0x1945, 0x271d62, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[558], VA 00672964..006729A1
    dd -1, 52
    db `procedure SetFormatSyntaxTagStyle(const val: String)`
    db 0
opaque 0x1984, 0x271da1, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[559], VA 006729A4..006729D6
    dd -1, 41
    db ` function GetFormatSyntaxTagColor: String`
    db 0
opaque 0x19b9, 0x271dd6, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[560], VA 006729D8..00672A15
    dd -1, 52
    db `procedure SetFormatSyntaxTagColor(const val: String)`
    db 0
opaque 0x19f8, 0x271e15, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[561], VA 00672A18..00672A4C
    dd -1, 43
    db ` function GetFormatSyntaxTagRefOpen: String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[562], VA 00672A4C..00672A8B
    dd -1, 54
    db `procedure SetFormatSyntaxTagRefOpen(const val: String)`
    db 0
opaque 0x1a6e, 0x271e8b, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[563], VA 00672A8C..00672AC1
    dd -1, 44
    db ` function GetFormatSyntaxTagRefClose: String`
    db 0
opaque 0x1aa4, 0x271ec1, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[564], VA 00672AC4..00672B04
    dd -1, 55
    db `procedure SetFormatSyntaxTagRefClose(const val: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[565], VA 00672B04..00672B3A
    dd -1, 45
    db ` function GetFormatSyntaxArgAttention: String`
    db 0
opaque 0x1b1d, 0x271f3a, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[566], VA 00672B3C..00672B7D
    dd -1, 56
    db `procedure SetFormatSyntaxArgAttention(const val: String)`
    db 0
opaque 0x1b60, 0x271f7d, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[567], VA 00672B80..00672BB1
    dd -1, 40
    db ` function GetFormatSyntaxArgInfo: String`
    db 0
opaque 0x1b94, 0x271fb1, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[568], VA 00672BB4..00672BF0
    dd -1, 51
    db `procedure SetFormatSyntaxArgInfo(const val: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[569], VA 00672BF0..00672C26
    dd -1, 45
    db ` function GetFormatSyntaxArgExtraInfo: String`
    db 0
opaque 0x1c09, 0x272026, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[570], VA 00672C28..00672C69
    dd -1, 56
    db `procedure SetFormatSyntaxArgExtraInfo(const val: String)`
    db 0
opaque 0x1c4c, 0x272069, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[571], VA 00672C6C..00672CA0
    dd -1, 43
    db ` function GetFormatSyntaxArgWarning: String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[572], VA 00672CA0..00672CDF
    dd -1, 54
    db `procedure SetFormatSyntaxArgWarning(const val: String)`
    db 0
opaque 0x1cc2, 0x2720df, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[573], VA 00672CE0..00672D14
    dd -1, 43
    db ` function GetFormatSyntaxArgDefault: String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[574], VA 00672D14..00672D53
    dd -1, 54
    db `procedure SetFormatSyntaxArgDefault(const val: String)`
    db 0
opaque 0x1d36, 0x272153, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[575], VA 00672D54..00672D87
    dd -1, 42
    db ` function GetFormatSyntaxArgIgnore: String`
    db 0
opaque 0x1d6a, 0x272187, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[576], VA 00672D88..00672DC6
    dd -1, 53
    db `procedure SetFormatSyntaxArgIgnore(const val: String)`
    db 0
opaque 0x1da9, 0x2721c6, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[577], VA 00672DC8..00672DFC
    dd -1, 43
    db ` function GetFormatSyntaxArgRestore: String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[578], VA 00672DFC..00672E3B
    dd -1, 54
    db `procedure SetFormatSyntaxArgRestore(const val: String)`
    db 0
opaque 0x1e1e, 0x27223b, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[579], VA 00672E3C..00672E91
    dd -1, 76
    db ` function FormatPosToTextPos(const val: String; const pos: Integer): Integer`
    db 0
opaque 0x1e74, 0x272291, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[580], VA 00672E94..00672F17
    dd -1, 122
    db `procedure FormatGetGUIElementTextPosData(index, pos: Integer; var x, y: Integer; var style: String; var r, g, b, a: Float)`
    db 0
opaque 0x1efa, 0x272317, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[581], VA 00672F18..00672F55
    dd -1, 52
    db ` function FormatRefCount(const val: String): Integer`
    db 0
opaque 0x1f38, 0x272355, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[582], VA 00672F58..00672FDC
    dd -1, 123
    db ` function FormatRefData(const val: String; const refind: Integer; var refpos: Integer; var refarg, refval: String): Boolean`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[583], VA 00672FDC..0067309C
    dd -1, 183
    db ` function FormatGetGUIElementTextRefData(index, refind: Integer; var refpos: Integer; var refarg, refval: String; var x, y: Integer; var style: String; var r, g, b, a: Float): Boolean`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[584], VA 0067309C..00673131
    dd -1, 140
    db ` function FormatTagData(const val: String; const tagind: Integer; var tag: String; var tagpos, taglen: Integer; var tagarg: String): Boolean`
    db 0
opaque 0x2114, 0x272531, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[585], VA 00673134..00673205
    dd -1, 200
    db ` function FormatGetGUIElementTextTagData(index, tagind: Integer; var tag: String; var tagpos, taglen: Integer; var tagarg: String; var x, y: Integer; var style: String; var r, g, b, a: Float): Boolean`
    db 0
opaque 0x21e8, 0x272605, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[586], VA 00673208..00673252
    dd -1, 65
    db ` function FormatTagCount(const val: String; tag: String): Integer`
    db 0
opaque 0x2235, 0x272652, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[587], VA 00673254..006732CD
    dd -1, 112
    db ` function FormatTagCountData(const val: String; var color, style, refer: Integer; var justtext: String): Integer`
    db 0
opaque 0x22b0, 0x2726cd, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[588], VA 006732D0..00673312
    dd -1, 57
    db ` function FormatStyleTagCount(const val: String): Integer`
    db 0
opaque 0x22f5, 0x272712, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[589], VA 00673314..00673356
    dd -1, 57
    db ` function FormatColorTagCount(const val: String): Integer`
    db 0
opaque 0x2339, 0x272756, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[590], VA 00673358..006733AF
    dd -1, 78
    db ` function FormatGetJustTextWithoutTags(const val: String; tag: String): String`
    db 0
opaque 0x2392, 0x2727af, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[591], VA 006733B0..006733EA
    dd -1, 49
    db ` function FormatIsHexString(hex: String): Boolean`
    db 0
opaque 0x23cd, 0x2727ea, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[592], VA 006733EC..0067342B
    dd -1, 54
    db ` function FormatColorToHex3(c0, c1, c2: Float): String`
    db 0
opaque 0x240e, 0x27282b, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[593], VA 0067342C..0067346F
    dd -1, 58
    db ` function FormatColorToHex4(c0, c1, c2, c3: Float): String`
    db 0
opaque 0x2452, 0x27286f, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[594], VA 00673470..006734B8
    dd -1, 63
    db `procedure FormatHexToColor3(hex: String; var c0, c1, c2: Float)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[595], VA 006734B8..00673504
    dd -1, 67
    db `procedure FormatHexToColor4(hex: String; var c0, c1, c2, c3: Float)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[596], VA 00673504..0067354E
    dd -1, 65
    db `procedure GUIElementAddDelayTimeFree(index: Integer; time: Float)`
    db 0
opaque 0x2531, 0x27294e, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[597], VA 00673550..00673595
    dd -1, 60
    db ` function GUIElementIsDelayTimeFree(index: Integer): Boolean`
    db 0
opaque 0x2578, 0x272995, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[598], VA 00673598..006735D8
    dd -1, 55
    db `procedure GUIElementRemoveDelayTimeFree(index: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[599], VA 006735D8..00673614
    dd -1, 51
    db ` function GUIEventToParent(index: Integer): Boolean`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[600], VA 00673614..00673653
    dd -1, 54
    db ` function GUIEventToInherited(index: Integer): Boolean`
    db 0
opaque 0x2636, 0x272a53, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[601], VA 00673654..00673687
    dd -1, 42
    db `procedure GUIEventAccepted(index: Integer)`
    db 0
opaque 0x266a, 0x272a87, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[602], VA 00673688..006736C6
    dd -1, 53
    db ` function GUIIsEventAccepted(index: Integer): Boolean`
    db 0
opaque 0x26a9, 0x272ac6, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[603], VA 006736C8..006736EF
    dd -1, 30
    db ` function GUIEventInfo: String`
    db 0
opaque 0x26d2, 0x272aef, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[604], VA 006736F0..0067371A
    dd -1, 33
    db ` function GUIEventSender: Integer`
    db 0
opaque 0x26fd, 0x272b1a, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[605], VA 0067371C..00673788
    dd -1, 99
    db ` function GUIDelayTimeExecAdd(const state: String; const time: Float; const uniq: Boolean): Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[606], VA 00673788..006737DE
    dd -1, 77
    db `procedure GUIDelayTimeExecDelete(const ind: Integer; const evaluate: Boolean)`
    db 0
opaque 0x27c1, 0x272bde, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[607], VA 006737E0..00673821
    dd -1, 56
    db `procedure GUIDelayTimeExecClear(const evaluate: Boolean)`
    db 0
opaque 0x2804, 0x272c21, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[608], VA 00673824..00673855
    dd -1, 40
    db ` function GUIDelayTimeExecCount: Integer`
    db 0
opaque 0x2838, 0x272c55, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[609], VA 00673858..0067389D
    dd -1, 60
    db ` function GUIDelayTimeExecFind(const state: String): Integer`
    db 0
opaque 0x2880, 0x272c9d, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[610], VA 006738A0..006738DF
    dd -1, 54
    db `procedure GUIDelayTimeExecEvaluate(const ind: Integer)`
    db 0
opaque 0x28c2, 0x272cdf, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[611], VA 006738E0..00673915
    dd -1, 44
    db ` function GUIDelayTimeExecNextIndex: Integer`
    db 0
opaque 0x28f8, 0x272d15, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[612], VA 00673918..00673976
    dd -1, 85
    db `procedure GUIDelayTimeExecGet(const ind: Integer; var state: String; var time: Float)`
    db 0
opaque 0x2959, 0x272d76, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[613], VA 00673978..006739AF
    dd -1, 46
    db ` function GetGUIEventStateOnMouseWheel: String`
    db 0
opaque 0x2992, 0x272daf, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[614], VA 006739B0..006739F4
    dd -1, 59
    db `procedure SetGUIEventStateOnMouseWheel(const state: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[615], VA 006739F4..00673A2A
    dd -1, 45
    db ` function GetGUIEventMouseWheelDelta: Integer`
    db 0
opaque 0x2a0d, 0x272e2a, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[616], VA 00673A2C..00673A63
    dd -1, 46
    db ` function GetGUIFontCollectionFileName: String`
    db 0
opaque 0x2a46, 0x272e63, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[617], VA 00673A64..00673AA6
    dd -1, 57
    db `procedure SetGUIFontCollectionFileName(const val: String)`
    db 0
opaque 0x2a89, 0x272ea6, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[618], VA 00673AA8..00673AC8
    dd -1, 23
    db `procedure GUIResetFonts`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[619], VA 00673AC8..00673AF7
    dd -1, 38
    db `procedure GUIShowCursor(show: Boolean)`
    db 0
opaque 0x2ada, 0x272ef7, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[620], VA 00673AF8..00673B35
    dd -1, 52
    db `procedure GUISetCursorPos(screenx, screeny: Integer)`
    db 0
opaque 0x2b18, 0x272f35, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[621], VA 00673B38..00673B86
    dd -1, 69
    db `procedure GUIGetCursorPos(var screenx: Integer; var screeny: Integer)`
    db 0
opaque 0x2b69, 0x272f86, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[622], VA 00673B88..00673BB5
    dd -1, 36
    db ` function GUIGetScreenWidth: Integer`
    db 0
opaque 0x2b98, 0x272fb5, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[623], VA 00673BB8..00673BE6
    dd -1, 37
    db ` function GUIGetScreenHeight: Integer`
    db 0
opaque 0x2bc9, 0x272fe6, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[624], VA 00673BE8..00673C18
    dd -1, 39
    db `procedure GUIMiniMapExcludePlayersClear`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[625], VA 00673C18..00673C60
    dd -1, 63
    db `procedure GUIMiniMapExcludePlayersAdd(const playername: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[626], VA 00673C60..00673C90
    dd -1, 39
    db `procedure GUIMiniMapIncludePlayersClear`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[627], VA 00673C90..00673CD8
    dd -1, 63
    db `procedure GUIMiniMapIncludePlayersAdd(const playername: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[628], VA 00673CD8..00673D06
    dd -1, 37
    db ` function GetGUIMiniMapLayer: Integer`
    db 0
opaque 0x2ce9, 0x273106, 0x2
; Script API declaration C3ScriptRuntime.RegisterGUI[629], VA 00673D08..00673D39
    dd -1, 40
    db `procedure SetGUIMiniMapLayer(i: Integer)`
    db 0
opaque 0x2d1c, 0x273139, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[630], VA 00673D3C..00673D6C
    dd -1, 39
    db ` function GetGUIClipboardAsText: String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[631], VA 00673D6C..00673DA5
    dd -1, 48
    db `procedure SetGUIClipboardAsText(const v: String)`
    db 0
opaque 0x2d88, 0x2731a5, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[632], VA 00673DA8..00673DDF
    dd -1, 46
    db ` function GetGUIProgressControlThread: Boolean`
    db 0
opaque 0x2dc2, 0x2731df, 0x1
; Script API declaration C3ScriptRuntime.RegisterGUI[633], VA 00673DE0..00673E20
    dd -1, 55
    db `procedure SetGUIProgressControlThread(const v: Boolean)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[634], VA 00673E20..00673E59
    dd -1, 48
    db ` function GetGUIProgressControlPriority: Integer`
    db 0
opaque 0x2e3c, 0x273259, 0x3
; Script API declaration C3ScriptRuntime.RegisterGUI[635], VA 00673E5C..00673E9E
    dd -1, 57
    db `procedure SetGUIProgressControlPriority(const v: Integer)`
    db 0
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00665CC8 before SetGUIValue
c3_at 0x2e83, 1, push ebp ; VA=00673EA0
c3_at 0x2e84, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00673EA1
c3_at 0x2e86, 5, call near 0x705944 ; VA=00673EA3
c3_at 0x2e8b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00673EA8
c3_at 0x2e8e, 5, call near 0x710248 ; VA=00673EAB
c3_at 0x2e93, 6, mov eax, dword [dword eax + 0x2c0] ; VA=00673EB0
c3_at 0x2e99, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00673EB6
c3_at 0x2e9c, 3, mov edx, dword [byte ebp + 8] ; VA=00673EB9
c3_at 0x2e9f, 5, call near 0x863fd0 ; VA=00673EBC
c3_at 0x2ea4, 1, pop ebp ; VA=00673EC1
c3_at 0x2ea5, 3, ret 8 ; VA=00673EC2
opaque 0x2ea8, 0x2732c5, 0x3
c3_at 0x2eab, 1, push ebp ; VA=00673EC8
c3_at 0x2eac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00673EC9
c3_at 0x2eae, 5, call near 0x705944 ; VA=00673ECB
c3_at 0x2eb3, 3, mov eax, dword [byte eax + 0x4c] ; VA=00673ED0
c3_at 0x2eb6, 5, call near 0x710248 ; VA=00673ED3
c3_at 0x2ebb, 6, mov eax, dword [dword eax + 0x2c0] ; VA=00673ED8
c3_at 0x2ec1, 3, mov ecx, dword [byte ebp + 8] ; VA=00673EDE
c3_at 0x2ec4, 3, mov edx, dword [byte ebp + 0xc] ; VA=00673EE1
c3_at 0x2ec7, 5, call near 0x863fb4 ; VA=00673EE4
c3_at 0x2ecc, 1, pop ebp ; VA=00673EE9
c3_at 0x2ecd, 3, ret 8 ; VA=00673EEA
opaque 0x2ed0, 0x2732ed, 0x3
c3_at 0x2ed3, 1, push ebp ; VA=00673EF0
c3_at 0x2ed4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00673EF1
c3_at 0x2ed6, 5, call near 0x705944 ; VA=00673EF3
c3_at 0x2edb, 3, mov eax, dword [byte eax + 0x4c] ; VA=00673EF8
c3_at 0x2ede, 5, call near 0x710248 ; VA=00673EFB
c3_at 0x2ee3, 6, mov eax, dword [dword eax + 0x2c0] ; VA=00673F00
c3_at 0x2ee9, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00673F06
c3_at 0x2eec, 3, mov edx, dword [byte ebp + 8] ; VA=00673F09
c3_at 0x2eef, 5, call near 0x8640f4 ; VA=00673F0C
c3_at 0x2ef4, 1, pop ebp ; VA=00673F11
c3_at 0x2ef5, 3, ret 8 ; VA=00673F12
opaque 0x2ef8, 0x273315, 0x3
c3_at 0x2efb, 1, push ebp ; VA=00673F18
c3_at 0x2efc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00673F19
c3_at 0x2efe, 5, call near 0x705944 ; VA=00673F1B
c3_at 0x2f03, 3, mov eax, dword [byte eax + 0x4c] ; VA=00673F20
c3_at 0x2f06, 5, call near 0x710248 ; VA=00673F23
c3_at 0x2f0b, 6, mov eax, dword [dword eax + 0x2c0] ; VA=00673F28
c3_at 0x2f11, 3, mov edx, dword [byte ebp + 8] ; VA=00673F2E
c3_at 0x2f14, 5, call near 0x86409c ; VA=00673F31
c3_at 0x2f19, 1, pop ebp ; VA=00673F36
c3_at 0x2f1a, 3, ret 4 ; VA=00673F37
opaque 0x2f1d, 0x27333a, 0x2
c3_at 0x2f1f, 1, push ebp ; VA=00673F3C
c3_at 0x2f20, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00673F3D
c3_at 0x2f22, 3, push dword [byte ebp + 0xc] ; VA=00673F3F
c3_at 0x2f25, 5, call near 0x705944 ; VA=00673F42
c3_at 0x2f2a, 3, mov eax, dword [byte eax + 0x4c] ; VA=00673F47
c3_at 0x2f2d, 5, call near 0x710248 ; VA=00673F4A
c3_at 0x2f32, 6, mov eax, dword [dword eax + 0x2c0] ; VA=00673F4F
c3_at 0x2f38, 3, mov edx, dword [byte ebp + 8] ; VA=00673F55
c3_at 0x2f3b, 5, call near 0x864040 ; VA=00673F58
c3_at 0x2f40, 1, pop ebp ; VA=00673F5D
c3_at 0x2f41, 3, ret 8 ; VA=00673F5E
opaque 0x2f44, 0x273361, 0x3
c3_at 0x2f47, 1, push ebp ; VA=00673F64
c3_at 0x2f48, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00673F65
c3_at 0x2f4a, 1, push ecx ; VA=00673F67
c3_at 0x2f4b, 5, call near 0x705944 ; VA=00673F68
c3_at 0x2f50, 3, mov eax, dword [byte eax + 0x4c] ; VA=00673F6D
c3_at 0x2f53, 5, call near 0x710248 ; VA=00673F70
c3_at 0x2f58, 6, mov eax, dword [dword eax + 0x2c0] ; VA=00673F75
c3_at 0x2f5e, 3, mov edx, dword [byte ebp + 8] ; VA=00673F7B
c3_at 0x2f61, 5, call near 0x863fdc ; VA=00673F7E
c3_at 0x2f66, 3, fstp dword [byte ebp - 4] ; VA=00673F83
c3_at 0x2f69, 1, wait ; VA=00673F86
c3_at 0x2f6a, 3, fld dword [byte ebp - 4] ; VA=00673F87
c3_at 0x2f6d, 1, pop ecx ; VA=00673F8A
c3_at 0x2f6e, 1, pop ebp ; VA=00673F8B
c3_at 0x2f6f, 3, ret 4 ; VA=00673F8C
opaque 0x2f72, 0x27338f, 0x1
c3_at 0x2f73, 1, push ebp ; VA=00673F90
c3_at 0x2f74, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00673F91
c3_at 0x2f76, 5, call near 0x705944 ; VA=00673F93
c3_at 0x2f7b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00673F98
c3_at 0x2f7e, 5, call near 0x710248 ; VA=00673F9B
c3_at 0x2f83, 6, mov eax, dword [dword eax + 0x2c0] ; VA=00673FA0
c3_at 0x2f89, 3, mov edx, dword [byte ebp + 8] ; VA=00673FA6
c3_at 0x2f8c, 5, call near 0x86414c ; VA=00673FA9
c3_at 0x2f91, 1, pop ebp ; VA=00673FAE
c3_at 0x2f92, 3, ret 4 ; VA=00673FAF
opaque 0x2f95, 0x2733b2, 0x2
c3_at 0x2f97, 1, push ebp ; VA=00673FB4
c3_at 0x2f98, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00673FB5
c3_at 0x2f9a, 5, call near 0x705944 ; VA=00673FB7
c3_at 0x2f9f, 3, mov eax, dword [byte eax + 0x4c] ; VA=00673FBC
c3_at 0x2fa2, 5, call near 0x710248 ; VA=00673FBF
c3_at 0x2fa7, 6, mov eax, dword [dword eax + 0x2c0] ; VA=00673FC4
c3_at 0x2fad, 3, mov cl, byte [byte ebp + 0xc] ; VA=00673FCA
c3_at 0x2fb0, 3, mov edx, dword [byte ebp + 8] ; VA=00673FCD
c3_at 0x2fb3, 5, call near 0x8641d8 ; VA=00673FD0
c3_at 0x2fb8, 1, pop ebp ; VA=00673FD5
c3_at 0x2fb9, 3, ret 8 ; VA=00673FD6
opaque 0x2fbc, 0x2733d9, 0x3
c3_at 0x2fbf, 1, push ebp ; VA=00673FDC
c3_at 0x2fc0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00673FDD
c3_at 0x2fc2, 5, call near 0x705944 ; VA=00673FDF
c3_at 0x2fc7, 3, mov eax, dword [byte eax + 0x4c] ; VA=00673FE4
c3_at 0x2fca, 5, call near 0x710248 ; VA=00673FE7
c3_at 0x2fcf, 6, mov eax, dword [dword eax + 0x2c0] ; VA=00673FEC
c3_at 0x2fd5, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00673FF2
c3_at 0x2fd8, 3, mov edx, dword [byte ebp + 8] ; VA=00673FF5
c3_at 0x2fdb, 5, call near 0x86422c ; VA=00673FF8
c3_at 0x2fe0, 1, pop ebp ; VA=00673FFD
c3_at 0x2fe1, 3, ret 8 ; VA=00673FFE
opaque 0x2fe4, 0x273401, 0x3
c3_at 0x2fe7, 1, push ebp ; VA=00674004
c3_at 0x2fe8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674005
c3_at 0x2fea, 5, call near 0x705944 ; VA=00674007
c3_at 0x2fef, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067400C
c3_at 0x2ff2, 5, call near 0x710248 ; VA=0067400F
c3_at 0x2ff7, 6, mov eax, dword [dword eax + 0x2c0] ; VA=00674014
c3_at 0x2ffd, 3, mov ecx, dword [byte ebp + 8] ; VA=0067401A
c3_at 0x3000, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067401D
c3_at 0x3003, 5, call near 0x864210 ; VA=00674020
c3_at 0x3008, 1, pop ebp ; VA=00674025
c3_at 0x3009, 3, ret 8 ; VA=00674026
opaque 0x300c, 0x273429, 0x3
c3_at 0x300f, 1, push ebp ; VA=0067402C
c3_at 0x3010, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067402D
c3_at 0x3012, 5, call near 0x705944 ; VA=0067402F
c3_at 0x3017, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674034
c3_at 0x301a, 5, call near 0x710248 ; VA=00674037
c3_at 0x301f, 6, mov eax, dword [dword eax + 0x2c0] ; VA=0067403C
c3_at 0x3025, 3, mov edx, dword [byte ebp + 8] ; VA=00674042
c3_at 0x3028, 5, call near 0x8642f8 ; VA=00674045
c3_at 0x302d, 1, pop ebp ; VA=0067404A
c3_at 0x302e, 3, ret 4 ; VA=0067404B
opaque 0x3031, 0x27344e, 0x2
c3_at 0x3033, 1, push ebp ; VA=00674050
c3_at 0x3034, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674051
c3_at 0x3036, 5, call near 0x705944 ; VA=00674053
c3_at 0x303b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674058
c3_at 0x303e, 5, call near 0x710248 ; VA=0067405B
c3_at 0x3043, 6, mov eax, dword [dword eax + 0x2c0] ; VA=00674060
c3_at 0x3049, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00674066
c3_at 0x304c, 3, mov edx, dword [byte ebp + 8] ; VA=00674069
c3_at 0x304f, 5, call near 0x864350 ; VA=0067406C
c3_at 0x3054, 1, pop ebp ; VA=00674071
c3_at 0x3055, 3, ret 8 ; VA=00674072
opaque 0x3058, 0x273475, 0x3
c3_at 0x305b, 1, push ebp ; VA=00674078
c3_at 0x305c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674079
c3_at 0x305e, 1, push ecx ; VA=0067407B
c3_at 0x305f, 5, call near 0x705944 ; VA=0067407C
c3_at 0x3064, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674081
c3_at 0x3067, 5, call near 0x710248 ; VA=00674084
c3_at 0x306c, 6, mov eax, dword [dword eax + 0x2c0] ; VA=00674089
c3_at 0x3072, 3, mov edx, dword [byte ebp + 8] ; VA=0067408F
c3_at 0x3075, 5, call near 0x864238 ; VA=00674092
c3_at 0x307a, 3, fstp dword [byte ebp - 4] ; VA=00674097
c3_at 0x307d, 1, wait ; VA=0067409A
c3_at 0x307e, 3, fld dword [byte ebp - 4] ; VA=0067409B
c3_at 0x3081, 1, pop ecx ; VA=0067409E
c3_at 0x3082, 1, pop ebp ; VA=0067409F
c3_at 0x3083, 3, ret 4 ; VA=006740A0
opaque 0x3086, 0x2734a3, 0x1
c3_at 0x3087, 1, push ebp ; VA=006740A4
c3_at 0x3088, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006740A5
c3_at 0x308a, 3, push dword [byte ebp + 0xc] ; VA=006740A7
c3_at 0x308d, 5, call near 0x705944 ; VA=006740AA
c3_at 0x3092, 3, mov eax, dword [byte eax + 0x4c] ; VA=006740AF
c3_at 0x3095, 5, call near 0x710248 ; VA=006740B2
c3_at 0x309a, 6, mov eax, dword [dword eax + 0x2c0] ; VA=006740B7
c3_at 0x30a0, 3, mov edx, dword [byte ebp + 8] ; VA=006740BD
c3_at 0x30a3, 5, call near 0x86429c ; VA=006740C0
c3_at 0x30a8, 1, pop ebp ; VA=006740C5
c3_at 0x30a9, 3, ret 8 ; VA=006740C6
opaque 0x30ac, 0x2734c9, 0x3
c3_at 0x30af, 1, push ebp ; VA=006740CC
c3_at 0x30b0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006740CD
c3_at 0x30b2, 5, call near 0x705944 ; VA=006740CF
c3_at 0x30b7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006740D4
c3_at 0x30ba, 5, call near 0x710248 ; VA=006740D7
c3_at 0x30bf, 6, mov eax, dword [dword eax + 0x2c0] ; VA=006740DC
c3_at 0x30c5, 3, mov edx, dword [byte ebp + 8] ; VA=006740E2
c3_at 0x30c8, 5, call near 0x8643a8 ; VA=006740E5
c3_at 0x30cd, 1, pop ebp ; VA=006740EA
c3_at 0x30ce, 3, ret 4 ; VA=006740EB
opaque 0x30d1, 0x2734ee, 0x2
c3_at 0x30d3, 1, push ebp ; VA=006740F0
c3_at 0x30d4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006740F1
c3_at 0x30d6, 5, call near 0x705944 ; VA=006740F3
c3_at 0x30db, 3, mov eax, dword [byte eax + 0x4c] ; VA=006740F8
c3_at 0x30de, 5, call near 0x710248 ; VA=006740FB
c3_at 0x30e3, 6, mov eax, dword [dword eax + 0x2c0] ; VA=00674100
c3_at 0x30e9, 3, mov cl, byte [byte ebp + 0xc] ; VA=00674106
c3_at 0x30ec, 3, mov edx, dword [byte ebp + 8] ; VA=00674109
c3_at 0x30ef, 5, call near 0x86444c ; VA=0067410C
c3_at 0x30f4, 1, pop ebp ; VA=00674111
c3_at 0x30f5, 3, ret 8 ; VA=00674112
opaque 0x30f8, 0x273515, 0x3
c3_at 0x30fb, 1, push ebp ; VA=00674118
c3_at 0x30fc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674119
c3_at 0x30fe, 5, call near 0x705944 ; VA=0067411B
c3_at 0x3103, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674120
c3_at 0x3106, 5, call near 0x710248 ; VA=00674123
c3_at 0x310b, 6, mov eax, dword [dword eax + 0x2c0] ; VA=00674128
c3_at 0x3111, 3, mov edx, dword [byte ebp + 8] ; VA=0067412E
c3_at 0x3114, 5, call near 0x8638e0 ; VA=00674131
c3_at 0x3119, 1, pop ebp ; VA=00674136
c3_at 0x311a, 3, ret 4 ; VA=00674137
opaque 0x311d, 0x27353a, 0x2
c3_at 0x311f, 5, call near 0x705944 ; VA=0067413C
c3_at 0x3124, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674141
c3_at 0x3127, 5, call near 0x710248 ; VA=00674144
c3_at 0x312c, 3, mov al, byte [byte eax + 0x64] ; VA=00674149
c3_at 0x312f, 1, ret ; VA=0067414C
opaque 0x3130, 0x27354d, 0x3
c3_at 0x3133, 1, push ebp ; VA=00674150
c3_at 0x3134, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674151
c3_at 0x3136, 5, call near 0x705944 ; VA=00674153
c3_at 0x313b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674158
c3_at 0x313e, 5, call near 0x710248 ; VA=0067415B
c3_at 0x3143, 3, mov dl, byte [byte ebp + 8] ; VA=00674160
c3_at 0x3146, 2, mov ecx, dword [eax] ; VA=00674163
c3_at 0x3148, 3, call dword [byte ecx + 0x38] ; VA=00674165
c3_at 0x314b, 1, pop ebp ; VA=00674168
c3_at 0x314c, 3, ret 4 ; VA=00674169
c3_at 0x314f, 5, call near 0x705944 ; VA=0067416C
c3_at 0x3154, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674171
c3_at 0x3157, 5, call near 0x710248 ; VA=00674174
c3_at 0x315c, 2, mov edx, dword [eax] ; VA=00674179
c3_at 0x315e, 3, call dword [byte edx + 0x78] ; VA=0067417B
c3_at 0x3161, 5, call near 0x705944 ; VA=0067417E
c3_at 0x3166, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674183
c3_at 0x3169, 5, call near 0x710248 ; VA=00674186
c3_at 0x316e, 5, call near 0x76fd10 ; VA=0067418B
c3_at 0x3173, 1, ret ; VA=00674190
opaque 0x3174, 0x273591, 0x3
c3_at 0x3177, 5, call near 0x705944 ; VA=00674194
c3_at 0x317c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674199
c3_at 0x317f, 5, call near 0x710248 ; VA=0067419C
c3_at 0x3184, 5, call near 0x76fd10 ; VA=006741A1
c3_at 0x3189, 1, ret ; VA=006741A6
opaque 0x318a, 0x2735a7, 0x1
c3_at 0x318b, 5, call near 0x705944 ; VA=006741A8
c3_at 0x3190, 3, mov eax, dword [byte eax + 0x4c] ; VA=006741AD
c3_at 0x3193, 5, call near 0x710248 ; VA=006741B0
c3_at 0x3198, 5, call near 0x76fd50 ; VA=006741B5
c3_at 0x319d, 1, ret ; VA=006741BA
opaque 0x319e, 0x2735bb, 0x1
c3_at 0x319f, 1, push ebp ; VA=006741BC
c3_at 0x31a0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006741BD
c3_at 0x31a2, 5, call near 0x705944 ; VA=006741BF
c3_at 0x31a7, 3, mov edx, dword [byte ebp + 8] ; VA=006741C4
c3_at 0x31aa, 5, call near 0x7061c8 ; VA=006741C7
c3_at 0x31af, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006741CC
c3_at 0x31b1, 2, je short 0x6741d5 ; VA=006741CE
c3_at 0x31b3, 3, mov eax, dword [byte eax + 0x58] ; VA=006741D0
c3_at 0x31b6, 2, jmp short 0x6741d7 ; VA=006741D3
c3_at 0x31b8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006741D5
c3_at 0x31ba, 1, pop ebp ; VA=006741D7
c3_at 0x31bb, 3, ret 4 ; VA=006741D8
opaque 0x31be, 0x2735db, 0x1
c3_at 0x31bf, 1, push ebp ; VA=006741DC
c3_at 0x31c0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006741DD
c3_at 0x31c2, 5, call near 0x705944 ; VA=006741DF
c3_at 0x31c7, 3, mov edx, dword [byte ebp + 8] ; VA=006741E4
c3_at 0x31ca, 5, call near 0x7061c8 ; VA=006741E7
c3_at 0x31cf, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006741EC
c3_at 0x31d1, 2, je short 0x6741f7 ; VA=006741EE
c3_at 0x31d3, 5, call near 0x4c9d90 ; VA=006741F0
c3_at 0x31d8, 2, jmp short 0x6741f9 ; VA=006741F5
c3_at 0x31da, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006741F7
c3_at 0x31dc, 1, pop ebp ; VA=006741F9
c3_at 0x31dd, 3, ret 4 ; VA=006741FA
opaque 0x31e0, 0x2735fd, 0x3
c3_at 0x31e3, 1, push ebp ; VA=00674200
c3_at 0x31e4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674201
c3_at 0x31e6, 1, push ebx ; VA=00674203
c3_at 0x31e7, 1, push esi ; VA=00674204
c3_at 0x31e8, 3, mov esi, dword [byte ebp + 0xc] ; VA=00674205
c3_at 0x31eb, 5, call near 0x705944 ; VA=00674208
c3_at 0x31f0, 3, mov edx, dword [byte ebp + 8] ; VA=0067420D
c3_at 0x31f3, 5, call near 0x7061c8 ; VA=00674210
c3_at 0x31f8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00674215
c3_at 0x31fa, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00674217
c3_at 0x31fc, 2, je short 0x674247 ; VA=00674219
c3_at 0x31fe, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067421B
c3_at 0x3200, 5, call near 0x4c9d90 ; VA=0067421D
c3_at 0x3205, 1, cdq ; VA=00674222
c3_at 0x3206, 1, push edx ; VA=00674223
c3_at 0x3207, 1, push eax ; VA=00674224
c3_at 0x3208, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00674225
c3_at 0x320a, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00674227
c3_at 0x320c, 4, cmp edx, dword [byte esp + 4] ; VA=00674229
c3_at 0x3210, 2, jne short 0x674238 ; VA=0067422D
c3_at 0x3212, 3, cmp eax, dword [esp] ; VA=0067422F
c3_at 0x3215, 1, pop edx ; VA=00674232
c3_at 0x3216, 1, pop eax ; VA=00674233
c3_at 0x3217, 2, jae short 0x674247 ; VA=00674234
c3_at 0x3219, 2, jmp short 0x67423c ; VA=00674236
c3_at 0x321b, 1, pop edx ; VA=00674238
c3_at 0x321c, 1, pop eax ; VA=00674239
c3_at 0x321d, 2, jge short 0x674247 ; VA=0067423A
c3_at 0x321f, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0067423C
c3_at 0x3221, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067423E
c3_at 0x3223, 5, call near 0x4c9d70 ; VA=00674240
c3_at 0x3228, 2, jmp short 0x674249 ; VA=00674245
c3_at 0x322a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00674247
c3_at 0x322c, 1, pop esi ; VA=00674249
c3_at 0x322d, 1, pop ebx ; VA=0067424A
c3_at 0x322e, 1, pop ebp ; VA=0067424B
c3_at 0x322f, 3, ret 8 ; VA=0067424C
opaque 0x3232, 0x27364f, 0x1
c3_at 0x3233, 1, push ebp ; VA=00674250
c3_at 0x3234, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674251
c3_at 0x3236, 3, mov eax, dword [byte ebp + 0x10] ; VA=00674253
c3_at 0x3239, 1, push eax ; VA=00674256
c3_at 0x323a, 5, call near 0x705944 ; VA=00674257
c3_at 0x323f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067425C
c3_at 0x3242, 5, call near 0x710248 ; VA=0067425F
c3_at 0x3247, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00674264
c3_at 0x324a, 3, mov edx, dword [byte ebp + 8] ; VA=00674267
c3_at 0x324d, 5, call near 0x76f8fc ; VA=0067426A
c3_at 0x3252, 1, pop ebp ; VA=0067426F
c3_at 0x3253, 3, ret 0xc ; VA=00674270
opaque 0x3256, 0x273673, 0x1
c3_at 0x3257, 1, push ebp ; VA=00674274
c3_at 0x3258, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674275
c3_at 0x325a, 1, push ebx ; VA=00674277
c3_at 0x325b, 5, call near 0x705944 ; VA=00674278
c3_at 0x3260, 3, mov edx, dword [byte ebp + 0x14] ; VA=0067427D
c3_at 0x3263, 5, call near 0x7061c8 ; VA=00674280
c3_at 0x3268, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00674285
c3_at 0x326a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00674287
c3_at 0x326c, 2, je short 0x6742aa ; VA=00674289
c3_at 0x326e, 3, mov eax, dword [byte ebp + 0x10] ; VA=0067428B
c3_at 0x3271, 1, push eax ; VA=0067428E
c3_at 0x3272, 1, push ebx ; VA=0067428F
c3_at 0x3273, 5, call near 0x705944 ; VA=00674290
c3_at 0x3278, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674295
c3_at 0x327b, 5, call near 0x710248 ; VA=00674298
c3_at 0x3280, 3, mov ecx, dword [byte ebp + 0xc] ; VA=0067429D
c3_at 0x3283, 3, mov edx, dword [byte ebp + 8] ; VA=006742A0
c3_at 0x3286, 5, call near 0x76f918 ; VA=006742A3
c3_at 0x328b, 2, jmp short 0x6742ac ; VA=006742A8
c3_at 0x328d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006742AA
c3_at 0x328f, 1, pop ebx ; VA=006742AC
c3_at 0x3290, 1, pop ebp ; VA=006742AD
c3_at 0x3291, 3, ret 0x10 ; VA=006742AE
opaque 0x3294, 0x2736b1, 0x3
c3_at 0x3297, 1, push ebp ; VA=006742B4
c3_at 0x3298, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006742B5
c3_at 0x329a, 1, push ebx ; VA=006742B7
c3_at 0x329b, 5, call near 0x705944 ; VA=006742B8
c3_at 0x32a0, 3, mov edx, dword [byte ebp + 0xc] ; VA=006742BD
c3_at 0x32a3, 5, call near 0x7061c8 ; VA=006742C0
c3_at 0x32a8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006742C5
c3_at 0x32aa, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006742C7
c3_at 0x32ac, 2, je short 0x6742ec ; VA=006742C9
c3_at 0x32ae, 6, mov edx, dword [dword 0x5a8e28] ; VA=006742CB
c3_at 0x32b4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006742D1
c3_at 0x32b6, 2, mov ecx, dword [eax] ; VA=006742D3
c3_at 0x32b8, 3, call dword [byte ecx + 0x6c] ; VA=006742D5
c3_at 0x32bb, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006742D8
c3_at 0x32bd, 6, lea eax, [dword ebx + 0x174] ; VA=006742DA
c3_at 0x32c3, 3, mov edx, dword [byte ebp + 8] ; VA=006742E0
c3_at 0x32c6, 5, call near 0x405454 ; VA=006742E3
c3_at 0x32cb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006742E8
c3_at 0x32cd, 2, jmp short 0x6742ee ; VA=006742EA
c3_at 0x32cf, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006742EC
c3_at 0x32d1, 1, pop ebx ; VA=006742EE
c3_at 0x32d2, 1, pop ebp ; VA=006742EF
c3_at 0x32d3, 3, ret 8 ; VA=006742F0
opaque 0x32d6, 0x2736f3, 0x1
c3_at 0x32d7, 1, push ebp ; VA=006742F4
c3_at 0x32d8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006742F5
c3_at 0x32da, 3, mov eax, dword [byte ebp + 0x10] ; VA=006742F7
c3_at 0x32dd, 1, push eax ; VA=006742FA
c3_at 0x32de, 5, call near 0x705944 ; VA=006742FB
c3_at 0x32e3, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674300
c3_at 0x32e6, 5, call near 0x710248 ; VA=00674303
c3_at 0x32eb, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00674308
c3_at 0x32ee, 3, mov edx, dword [byte ebp + 8] ; VA=0067430B
c3_at 0x32f1, 5, call near 0x76f9fc ; VA=0067430E
c3_at 0x32f6, 1, pop ebp ; VA=00674313
c3_at 0x32f7, 3, ret 0xc ; VA=00674314
opaque 0x32fa, 0x273717, 0x1
c3_at 0x32fb, 1, push ebp ; VA=00674318
c3_at 0x32fc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674319
c3_at 0x32fe, 1, push ebx ; VA=0067431B
c3_at 0x32ff, 5, call near 0x705944 ; VA=0067431C
c3_at 0x3304, 3, mov edx, dword [byte ebp + 0x14] ; VA=00674321
c3_at 0x3307, 5, call near 0x7061c8 ; VA=00674324
c3_at 0x330c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00674329
c3_at 0x330e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067432B
c3_at 0x3310, 2, je short 0x67434e ; VA=0067432D
c3_at 0x3312, 3, mov eax, dword [byte ebp + 0x10] ; VA=0067432F
c3_at 0x3315, 1, push eax ; VA=00674332
c3_at 0x3316, 1, push ebx ; VA=00674333
c3_at 0x3317, 5, call near 0x705944 ; VA=00674334
c3_at 0x331c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674339
c3_at 0x331f, 5, call near 0x710248 ; VA=0067433C
c3_at 0x3324, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00674341
c3_at 0x3327, 3, mov edx, dword [byte ebp + 8] ; VA=00674344
c3_at 0x332a, 5, call near 0x76fa18 ; VA=00674347
c3_at 0x332f, 2, jmp short 0x674350 ; VA=0067434C
c3_at 0x3331, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067434E
c3_at 0x3333, 1, pop ebx ; VA=00674350
c3_at 0x3334, 1, pop ebp ; VA=00674351
c3_at 0x3335, 3, ret 0x10 ; VA=00674352
opaque 0x3338, 0x273755, 0x3
c3_at 0x333b, 1, push ebp ; VA=00674358
c3_at 0x333c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674359
c3_at 0x333e, 1, push ebx ; VA=0067435B
c3_at 0x333f, 1, push esi ; VA=0067435C
c3_at 0x3340, 5, call near 0x705944 ; VA=0067435D
c3_at 0x3345, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=00674362
c3_at 0x3349, 2, je short 0x6743a3 ; VA=00674366
c3_at 0x334b, 5, call near 0x705944 ; VA=00674368
c3_at 0x3350, 3, mov edx, dword [byte ebp + 8] ; VA=0067436D
c3_at 0x3353, 5, call near 0x7061c8 ; VA=00674370
c3_at 0x3358, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00674375
c3_at 0x335a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00674377
c3_at 0x335c, 2, je short 0x6743a3 ; VA=00674379
c3_at 0x335e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067437B
c3_at 0x3360, 6, mov edx, dword [dword 0x57d4ec] ; VA=0067437D
c3_at 0x3366, 5, call near 0x40470c ; VA=00674383
c3_at 0x336b, 2, c3rr 0x84, al, al ; test al, al ; VA=00674388
c3_at 0x336d, 2, je short 0x6743a3 ; VA=0067438A
c3_at 0x336f, 5, call near 0x705944 ; VA=0067438C
c3_at 0x3374, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674391
c3_at 0x3377, 5, call near 0x710248 ; VA=00674394
c3_at 0x337c, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00674399
c3_at 0x337f, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0067439C
c3_at 0x3381, 5, call near 0x76fc88 ; VA=0067439E
c3_at 0x3386, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006743A3
c3_at 0x3388, 1, pop esi ; VA=006743A5
c3_at 0x3389, 1, pop ebx ; VA=006743A6
c3_at 0x338a, 1, pop ebp ; VA=006743A7
c3_at 0x338b, 3, ret 8 ; VA=006743A8
opaque 0x338e, 0x2737ab, 0x1
c3_at 0x338f, 1, push ebp ; VA=006743AC
c3_at 0x3390, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006743AD
c3_at 0x3392, 1, push ebx ; VA=006743AF
c3_at 0x3393, 5, call near 0x705944 ; VA=006743B0
c3_at 0x3398, 3, mov edx, dword [byte ebp + 0xc] ; VA=006743B5
c3_at 0x339b, 5, call near 0x7061c8 ; VA=006743B8
c3_at 0x33a0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006743BD
c3_at 0x33a2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006743BF
c3_at 0x33a4, 2, je short 0x6743cf ; VA=006743C1
c3_at 0x33a6, 3, mov edx, dword [byte ebp + 8] ; VA=006743C3
c3_at 0x33a9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006743C6
c3_at 0x33ab, 5, call near 0x869d10 ; VA=006743C8
c3_at 0x33b0, 2, jmp short 0x6743d1 ; VA=006743CD
c3_at 0x33b2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006743CF
c3_at 0x33b4, 1, pop ebx ; VA=006743D1
c3_at 0x33b5, 1, pop ebp ; VA=006743D2
c3_at 0x33b6, 3, ret 8 ; VA=006743D3
opaque 0x33b9, 0x2737d6, 0x2
c3_at 0x33bb, 1, push ebp ; VA=006743D8
c3_at 0x33bc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006743D9
c3_at 0x33be, 5, call near 0x705944 ; VA=006743DB
c3_at 0x33c3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006743E0
c3_at 0x33c6, 5, call near 0x710248 ; VA=006743E3
c3_at 0x33cb, 6, mov eax, dword [dword eax + 0x2b0] ; VA=006743E8
c3_at 0x33d1, 3, mov edx, dword [byte ebp + 8] ; VA=006743EE
c3_at 0x33d4, 5, call near 0x869d10 ; VA=006743F1
c3_at 0x33d9, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006743F6
c3_at 0x33db, 2, jne short 0x6743fc ; VA=006743F8
c3_at 0x33dd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006743FA
c3_at 0x33df, 1, pop ebp ; VA=006743FC
c3_at 0x33e0, 3, ret 4 ; VA=006743FD
c3_at 0x33e3, 1, push ebp ; VA=00674400
c3_at 0x33e4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674401
c3_at 0x33e6, 1, push ebx ; VA=00674403
c3_at 0x33e7, 1, push esi ; VA=00674404
c3_at 0x33e8, 3, mov esi, dword [byte ebp + 8] ; VA=00674405
c3_at 0x33eb, 5, call near 0x705944 ; VA=00674408
c3_at 0x33f0, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067440D
c3_at 0x33f3, 5, call near 0x7061c8 ; VA=00674410
c3_at 0x33f8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00674415
c3_at 0x33fa, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00674417
c3_at 0x33fc, 2, je short 0x67442a ; VA=00674419
c3_at 0x33fe, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067441B
c3_at 0x3400, 6, mov edx, dword [dword ebx + 0x174] ; VA=0067441D
c3_at 0x3406, 5, call near 0x405454 ; VA=00674423
c3_at 0x340b, 2, jmp short 0x674439 ; VA=00674428
c3_at 0x340d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067442A
c3_at 0x340f, 6, mov edx, dword [dword 0x8fc930] ; VA=0067442C
c3_at 0x3415, 2, mov edx, dword [edx] ; VA=00674432
c3_at 0x3417, 5, call near 0x405454 ; VA=00674434
c3_at 0x341c, 1, pop esi ; VA=00674439
c3_at 0x341d, 1, pop ebx ; VA=0067443A
c3_at 0x341e, 1, pop ebp ; VA=0067443B
c3_at 0x341f, 3, ret 8 ; VA=0067443C
opaque 0x3422, 0x27383f, 0x1
c3_at 0x3423, 1, push ebp ; VA=00674440
c3_at 0x3424, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674441
c3_at 0x3426, 5, call near 0x705944 ; VA=00674443
c3_at 0x342b, 3, mov edx, dword [byte ebp + 8] ; VA=00674448
c3_at 0x342e, 5, call near 0x7061c8 ; VA=0067444B
c3_at 0x3433, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00674450
c3_at 0x3435, 2, je short 0x67445c ; VA=00674452
c3_at 0x3437, 6, mov eax, dword [dword eax + 0xb8] ; VA=00674454
c3_at 0x343d, 2, jmp short 0x67445e ; VA=0067445A
c3_at 0x343f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067445C
c3_at 0x3441, 1, pop ebp ; VA=0067445E
c3_at 0x3442, 3, ret 4 ; VA=0067445F
opaque 0x3445, 0x273862, 0x2
c3_at 0x3447, 1, push ebp ; VA=00674464
c3_at 0x3448, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674465
c3_at 0x344a, 5, call near 0x705944 ; VA=00674467
c3_at 0x344f, 3, mov edx, dword [byte ebp + 8] ; VA=0067446C
c3_at 0x3452, 5, call near 0x7061c8 ; VA=0067446F
c3_at 0x3457, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00674474
c3_at 0x3459, 2, je short 0x674480 ; VA=00674476
c3_at 0x345b, 6, mov eax, dword [dword eax + 0xbc] ; VA=00674478
c3_at 0x3461, 2, jmp short 0x674482 ; VA=0067447E
c3_at 0x3463, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00674480
c3_at 0x3465, 1, pop ebp ; VA=00674482
c3_at 0x3466, 3, ret 4 ; VA=00674483
opaque 0x3469, 0x273886, 0x2
c3_at 0x346b, 1, push ebp ; VA=00674488
c3_at 0x346c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674489
c3_at 0x346e, 5, call near 0x705944 ; VA=0067448B
c3_at 0x3473, 3, mov edx, dword [byte ebp + 8] ; VA=00674490
c3_at 0x3476, 5, call near 0x7061c8 ; VA=00674493
c3_at 0x347b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00674498
c3_at 0x347d, 2, je short 0x6744a5 ; VA=0067449A
c3_at 0x347f, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067449C
c3_at 0x3482, 6, mov dword [dword eax + 0xb8], edx ; VA=0067449F
c3_at 0x3488, 1, pop ebp ; VA=006744A5
c3_at 0x3489, 3, ret 8 ; VA=006744A6
opaque 0x348c, 0x2738a9, 0x3
c3_at 0x348f, 1, push ebp ; VA=006744AC
c3_at 0x3490, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006744AD
c3_at 0x3492, 5, call near 0x705944 ; VA=006744AF
c3_at 0x3497, 3, mov edx, dword [byte ebp + 8] ; VA=006744B4
c3_at 0x349a, 5, call near 0x7061c8 ; VA=006744B7
c3_at 0x349f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006744BC
c3_at 0x34a1, 2, je short 0x6744c9 ; VA=006744BE
c3_at 0x34a3, 3, mov edx, dword [byte ebp + 0xc] ; VA=006744C0
c3_at 0x34a6, 6, mov dword [dword eax + 0xbc], edx ; VA=006744C3
c3_at 0x34ac, 1, pop ebp ; VA=006744C9
c3_at 0x34ad, 3, ret 8 ; VA=006744CA
opaque 0x34b0, 0x2738cd, 0x3
c3_at 0x34b3, 1, push ebp ; VA=006744D0
c3_at 0x34b4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006744D1
c3_at 0x34b6, 5, call near 0x705944 ; VA=006744D3
c3_at 0x34bb, 3, mov edx, dword [byte ebp + 8] ; VA=006744D8
c3_at 0x34be, 5, call near 0x7061c8 ; VA=006744DB
c3_at 0x34c3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006744E0
c3_at 0x34c5, 2, je short 0x6744f6 ; VA=006744E2
c3_at 0x34c7, 3, mov edx, dword [byte ebp + 0xc] ; VA=006744E4
c3_at 0x34ca, 6, mov dword [dword eax + 0xb8], edx ; VA=006744E7
c3_at 0x34d0, 3, mov edx, dword [byte ebp + 0x10] ; VA=006744ED
c3_at 0x34d3, 6, mov dword [dword eax + 0xbc], edx ; VA=006744F0
c3_at 0x34d9, 1, pop ebp ; VA=006744F6
c3_at 0x34da, 3, ret 0xc ; VA=006744F7
opaque 0x34dd, 0x2738fa, 0x2
c3_at 0x34df, 1, push ebp ; VA=006744FC
c3_at 0x34e0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006744FD
c3_at 0x34e2, 5, call near 0x705944 ; VA=006744FF
c3_at 0x34e7, 3, mov edx, dword [byte ebp + 8] ; VA=00674504
c3_at 0x34ea, 5, call near 0x7061c8 ; VA=00674507
c3_at 0x34ef, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067450C
c3_at 0x34f1, 2, je short 0x674528 ; VA=0067450E
c3_at 0x34f3, 3, mov edx, dword [byte eax + 0x50] ; VA=00674510
c3_at 0x34f6, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00674513
c3_at 0x34f9, 3, mov dword [byte edx + 0x1c], ecx ; VA=00674516
c3_at 0x34fc, 3, push dword [byte ebp + 0x10] ; VA=00674519
c3_at 0x34ff, 2, c3rr 0x8b, eax, edx ; mov eax, edx ; VA=0067451C
c3_at 0x3501, 5, mov edx, strict dword 1 ; VA=0067451E
c3_at 0x3506, 5, call near 0x890d34 ; VA=00674523
c3_at 0x350b, 1, pop ebp ; VA=00674528
c3_at 0x350c, 3, ret 0xc ; VA=00674529
c3_at 0x350f, 1, push ebp ; VA=0067452C
c3_at 0x3510, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067452D
c3_at 0x3512, 1, push ebx ; VA=0067452F
c3_at 0x3513, 1, push esi ; VA=00674530
c3_at 0x3514, 3, mov esi, dword [byte ebp + 0x10] ; VA=00674531
c3_at 0x3517, 3, mov ebx, dword [byte ebp + 0xc] ; VA=00674534
c3_at 0x351a, 5, call near 0x705944 ; VA=00674537
c3_at 0x351f, 3, mov edx, dword [byte ebp + 8] ; VA=0067453C
c3_at 0x3522, 5, call near 0x7061c8 ; VA=0067453F
c3_at 0x3527, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00674544
c3_at 0x3529, 2, je short 0x67455a ; VA=00674546
c3_at 0x352b, 3, mov edx, dword [byte eax + 0x50] ; VA=00674548
c3_at 0x352e, 3, mov edx, dword [byte edx + 0x1c] ; VA=0067454B
c3_at 0x3531, 2, mov dword [ebx], edx ; VA=0067454E
c3_at 0x3533, 3, mov eax, dword [byte eax + 0x50] ; VA=00674550
c3_at 0x3536, 3, mov eax, dword [byte eax + 0x20] ; VA=00674553
c3_at 0x3539, 2, mov dword [esi], eax ; VA=00674556
c3_at 0x353b, 2, jmp short 0x674566 ; VA=00674558
c3_at 0x353d, 6, mov dword [ebx], strict dword 0x3f800000 ; VA=0067455A
c3_at 0x3543, 6, mov dword [esi], strict dword 0x3f800000 ; VA=00674560
c3_at 0x3549, 1, pop esi ; VA=00674566
c3_at 0x354a, 1, pop ebx ; VA=00674567
c3_at 0x354b, 1, pop ebp ; VA=00674568
c3_at 0x354c, 3, ret 0xc ; VA=00674569
c3_at 0x354f, 1, push ebp ; VA=0067456C
c3_at 0x3550, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067456D
c3_at 0x3552, 1, push ecx ; VA=0067456F
c3_at 0x3553, 5, call near 0x705944 ; VA=00674570
c3_at 0x3558, 3, mov edx, dword [byte ebp + 8] ; VA=00674575
c3_at 0x355b, 5, call near 0x7061c8 ; VA=00674578
c3_at 0x3560, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067457D
c3_at 0x3562, 2, je short 0x67458c ; VA=0067457F
c3_at 0x3564, 3, mov eax, dword [byte eax + 0x50] ; VA=00674581
c3_at 0x3567, 3, mov eax, dword [byte eax + 0x1c] ; VA=00674584
c3_at 0x356a, 3, mov dword [byte ebp - 4], eax ; VA=00674587
c3_at 0x356d, 2, jmp short 0x674593 ; VA=0067458A
c3_at 0x356f, 7, mov dword [byte ebp - 4], strict dword 0x3f800000 ; VA=0067458C
c3_at 0x3576, 3, fld dword [byte ebp - 4] ; VA=00674593
c3_at 0x3579, 1, pop ecx ; VA=00674596
c3_at 0x357a, 1, pop ebp ; VA=00674597
c3_at 0x357b, 3, ret 4 ; VA=00674598
opaque 0x357e, 0x27399b, 0x1
c3_at 0x357f, 1, push ebp ; VA=0067459C
c3_at 0x3580, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067459D
c3_at 0x3582, 1, push ecx ; VA=0067459F
c3_at 0x3583, 5, call near 0x705944 ; VA=006745A0
c3_at 0x3588, 3, mov edx, dword [byte ebp + 8] ; VA=006745A5
c3_at 0x358b, 5, call near 0x7061c8 ; VA=006745A8
c3_at 0x3590, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006745AD
c3_at 0x3592, 2, je short 0x6745bc ; VA=006745AF
c3_at 0x3594, 3, mov eax, dword [byte eax + 0x50] ; VA=006745B1
c3_at 0x3597, 3, mov eax, dword [byte eax + 0x20] ; VA=006745B4
c3_at 0x359a, 3, mov dword [byte ebp - 4], eax ; VA=006745B7
c3_at 0x359d, 2, jmp short 0x6745c3 ; VA=006745BA
c3_at 0x359f, 7, mov dword [byte ebp - 4], strict dword 0x3f800000 ; VA=006745BC
c3_at 0x35a6, 3, fld dword [byte ebp - 4] ; VA=006745C3
c3_at 0x35a9, 1, pop ecx ; VA=006745C6
c3_at 0x35aa, 1, pop ebp ; VA=006745C7
c3_at 0x35ab, 3, ret 4 ; VA=006745C8
opaque 0x35ae, 0x2739cb, 0x1
c3_at 0x35af, 1, push ebp ; VA=006745CC
c3_at 0x35b0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006745CD
c3_at 0x35b2, 5, call near 0x705944 ; VA=006745CF
c3_at 0x35b7, 3, mov edx, dword [byte ebp + 8] ; VA=006745D4
c3_at 0x35ba, 5, call near 0x7061c8 ; VA=006745D7
c3_at 0x35bf, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006745DC
c3_at 0x35c1, 2, je short 0x6745ed ; VA=006745DE
c3_at 0x35c3, 3, push dword [byte ebp + 0xc] ; VA=006745E0
c3_at 0x35c6, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006745E3
c3_at 0x35c8, 3, mov eax, dword [byte eax + 0x50] ; VA=006745E5
c3_at 0x35cb, 5, call near 0x890d34 ; VA=006745E8
c3_at 0x35d0, 1, pop ebp ; VA=006745ED
c3_at 0x35d1, 3, ret 8 ; VA=006745EE
opaque 0x35d4, 0x2739f1, 0x3
c3_at 0x35d7, 1, push ebp ; VA=006745F4
c3_at 0x35d8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006745F5
c3_at 0x35da, 5, call near 0x705944 ; VA=006745F7
c3_at 0x35df, 3, mov edx, dword [byte ebp + 8] ; VA=006745FC
c3_at 0x35e2, 5, call near 0x7061c8 ; VA=006745FF
c3_at 0x35e7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00674604
c3_at 0x35e9, 2, je short 0x674618 ; VA=00674606
c3_at 0x35eb, 3, push dword [byte ebp + 0xc] ; VA=00674608
c3_at 0x35ee, 5, mov edx, strict dword 1 ; VA=0067460B
c3_at 0x35f3, 3, mov eax, dword [byte eax + 0x50] ; VA=00674610
c3_at 0x35f6, 5, call near 0x890d34 ; VA=00674613
c3_at 0x35fb, 1, pop ebp ; VA=00674618
c3_at 0x35fc, 3, ret 8 ; VA=00674619
c3_at 0x35ff, 1, push ebp ; VA=0067461C
c3_at 0x3600, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067461D
c3_at 0x3602, 1, push ebx ; VA=0067461F
c3_at 0x3603, 1, push esi ; VA=00674620
c3_at 0x3604, 3, mov esi, dword [byte ebp + 8] ; VA=00674621
c3_at 0x3607, 5, call near 0x705944 ; VA=00674624
c3_at 0x360c, 3, mov edx, dword [byte ebp + 0xc] ; VA=00674629
c3_at 0x360f, 5, call near 0x7061c8 ; VA=0067462C
c3_at 0x3614, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00674631
c3_at 0x3616, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00674633
c3_at 0x3618, 2, je short 0x674646 ; VA=00674635
c3_at 0x361a, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00674637
c3_at 0x361c, 6, mov al, byte [dword ebx + 0xb4] ; VA=00674639
c3_at 0x3622, 5, call near 0x846ecc ; VA=0067463F
c3_at 0x3627, 2, jmp short 0x674655 ; VA=00674644
c3_at 0x3629, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00674646
c3_at 0x362b, 6, mov edx, dword [dword 0x8fc930] ; VA=00674648
c3_at 0x3631, 2, mov edx, dword [edx] ; VA=0067464E
c3_at 0x3633, 5, call near 0x405454 ; VA=00674650
c3_at 0x3638, 1, pop esi ; VA=00674655
c3_at 0x3639, 1, pop ebx ; VA=00674656
c3_at 0x363a, 1, pop ebp ; VA=00674657
c3_at 0x363b, 3, ret 8 ; VA=00674658
opaque 0x363e, 0x273a5b, 0x1
c3_at 0x363f, 1, push ebp ; VA=0067465C
c3_at 0x3640, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067465D
c3_at 0x3642, 1, push ebx ; VA=0067465F
c3_at 0x3643, 1, push esi ; VA=00674660
c3_at 0x3644, 3, mov esi, dword [byte ebp + 8] ; VA=00674661
c3_at 0x3647, 5, call near 0x705944 ; VA=00674664
c3_at 0x364c, 3, mov edx, dword [byte ebp + 0xc] ; VA=00674669
c3_at 0x364f, 5, call near 0x7061c8 ; VA=0067466C
c3_at 0x3654, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00674671
c3_at 0x3656, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00674673
c3_at 0x3658, 2, je short 0x674686 ; VA=00674675
c3_at 0x365a, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00674677
c3_at 0x365c, 6, mov al, byte [dword ebx + 0xb5] ; VA=00674679
c3_at 0x3662, 5, call near 0x846f04 ; VA=0067467F
c3_at 0x3667, 2, jmp short 0x674695 ; VA=00674684
c3_at 0x3669, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00674686
c3_at 0x366b, 6, mov edx, dword [dword 0x8fc930] ; VA=00674688
c3_at 0x3671, 2, mov edx, dword [edx] ; VA=0067468E
c3_at 0x3673, 5, call near 0x405454 ; VA=00674690
c3_at 0x3678, 1, pop esi ; VA=00674695
c3_at 0x3679, 1, pop ebx ; VA=00674696
c3_at 0x367a, 1, pop ebp ; VA=00674697
c3_at 0x367b, 3, ret 8 ; VA=00674698
opaque 0x367e, 0x273a9b, 0x1
c3_at 0x367f, 1, push ebp ; VA=0067469C
c3_at 0x3680, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067469D
c3_at 0x3682, 1, push ebx ; VA=0067469F
c3_at 0x3683, 5, call near 0x705944 ; VA=006746A0
c3_at 0x3688, 3, mov edx, dword [byte ebp + 8] ; VA=006746A5
c3_at 0x368b, 5, call near 0x7061c8 ; VA=006746A8
c3_at 0x3690, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006746AD
c3_at 0x3692, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006746AF
c3_at 0x3694, 2, je short 0x6746c1 ; VA=006746B1
c3_at 0x3696, 3, mov eax, dword [byte ebp + 0xc] ; VA=006746B3
c3_at 0x3699, 5, call near 0x846eec ; VA=006746B6
c3_at 0x369e, 6, mov byte [dword ebx + 0xb4], al ; VA=006746BB
c3_at 0x36a4, 1, pop ebx ; VA=006746C1
c3_at 0x36a5, 1, pop ebp ; VA=006746C2
c3_at 0x36a6, 3, ret 8 ; VA=006746C3
opaque 0x36a9, 0x273ac6, 0x2
c3_at 0x36ab, 1, push ebp ; VA=006746C8
c3_at 0x36ac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006746C9
c3_at 0x36ae, 1, push ebx ; VA=006746CB
c3_at 0x36af, 5, call near 0x705944 ; VA=006746CC
c3_at 0x36b4, 3, mov edx, dword [byte ebp + 8] ; VA=006746D1
c3_at 0x36b7, 5, call near 0x7061c8 ; VA=006746D4
c3_at 0x36bc, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006746D9
c3_at 0x36be, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006746DB
c3_at 0x36c0, 2, je short 0x6746ed ; VA=006746DD
c3_at 0x36c2, 3, mov eax, dword [byte ebp + 0xc] ; VA=006746DF
c3_at 0x36c5, 5, call near 0x846f24 ; VA=006746E2
c3_at 0x36ca, 6, mov byte [dword ebx + 0xb5], al ; VA=006746E7
c3_at 0x36d0, 1, pop ebx ; VA=006746ED
c3_at 0x36d1, 1, pop ebp ; VA=006746EE
c3_at 0x36d2, 3, ret 8 ; VA=006746EF
opaque 0x36d5, 0x273af2, 0x2
c3_at 0x36d7, 1, push ebp ; VA=006746F4
c3_at 0x36d8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006746F5
c3_at 0x36da, 1, push ebx ; VA=006746F7
c3_at 0x36db, 5, call near 0x705944 ; VA=006746F8
c3_at 0x36e0, 3, mov edx, dword [byte ebp + 8] ; VA=006746FD
c3_at 0x36e3, 5, call near 0x7061c8 ; VA=00674700
c3_at 0x36e8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00674705
c3_at 0x36ea, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00674707
c3_at 0x36ec, 2, je short 0x674727 ; VA=00674709
c3_at 0x36ee, 3, mov eax, dword [byte ebp + 0xc] ; VA=0067470B
c3_at 0x36f1, 5, call near 0x846f24 ; VA=0067470E
c3_at 0x36f6, 6, mov byte [dword ebx + 0xb5], al ; VA=00674713
c3_at 0x36fc, 3, mov eax, dword [byte ebp + 0x10] ; VA=00674719
c3_at 0x36ff, 5, call near 0x846eec ; VA=0067471C
c3_at 0x3704, 6, mov byte [dword ebx + 0xb4], al ; VA=00674721
c3_at 0x370a, 1, pop ebx ; VA=00674727
c3_at 0x370b, 1, pop ebp ; VA=00674728
c3_at 0x370c, 3, ret 0xc ; VA=00674729
c3_at 0x370f, 1, push ebp ; VA=0067472C
c3_at 0x3710, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067472D
c3_at 0x3712, 1, push ebx ; VA=0067472F
c3_at 0x3713, 1, push esi ; VA=00674730
c3_at 0x3714, 5, call near 0x705944 ; VA=00674731
c3_at 0x3719, 3, mov edx, dword [byte ebp + 8] ; VA=00674736
c3_at 0x371c, 5, call near 0x7061c8 ; VA=00674739
c3_at 0x3721, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067473E
c3_at 0x3723, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00674740
c3_at 0x3725, 2, je short 0x674785 ; VA=00674742
c3_at 0x3727, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00674744
c3_at 0x3729, 6, mov edx, dword [dword 0x867434] ; VA=00674746
c3_at 0x372f, 5, call near 0x40470c ; VA=0067474C
c3_at 0x3734, 2, c3rr 0x84, al, al ; test al, al ; VA=00674751
c3_at 0x3736, 2, je short 0x674785 ; VA=00674753
c3_at 0x3738, 3, mov eax, dword [byte ebp + 0xc] ; VA=00674755
c3_at 0x373b, 5, call near 0x846f24 ; VA=00674758
c3_at 0x3740, 2, c3rr 0x8b, esi, ebx ; mov esi, ebx ; VA=0067475D
c3_at 0x3742, 6, mov byte [dword esi + 0x189], al ; VA=0067475F
c3_at 0x3748, 3, mov eax, dword [byte ebp + 0x10] ; VA=00674765
c3_at 0x374b, 5, call near 0x846eec ; VA=00674768
c3_at 0x3750, 6, mov byte [dword esi + 0x188], al ; VA=0067476D
c3_at 0x3756, 3, mov eax, dword [byte ebp + 0x14] ; VA=00674773
c3_at 0x3759, 6, mov dword [dword esi + 0x18c], eax ; VA=00674776
c3_at 0x375f, 3, mov eax, dword [byte ebp + 0x18] ; VA=0067477C
c3_at 0x3762, 6, mov dword [dword esi + 0x190], eax ; VA=0067477F
c3_at 0x3768, 1, pop esi ; VA=00674785
c3_at 0x3769, 1, pop ebx ; VA=00674786
c3_at 0x376a, 1, pop ebp ; VA=00674787
c3_at 0x376b, 3, ret 0x14 ; VA=00674788
opaque 0x376e, 0x273b8b, 0x1
c3_at 0x376f, 1, push ebp ; VA=0067478C
c3_at 0x3770, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067478D
c3_at 0x3772, 2, push strict byte 0 ; VA=0067478F
c3_at 0x3774, 2, push strict byte 0 ; VA=00674791
c3_at 0x3776, 1, push ebx ; VA=00674793
c3_at 0x3777, 1, push esi ; VA=00674794
c3_at 0x3778, 1, push edi ; VA=00674795
c3_at 0x3779, 3, mov edi, dword [byte ebp + 0xc] ; VA=00674796
c3_at 0x377c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00674799
c3_at 0x377e, 1, push ebp ; VA=0067479B
c3_at 0x377f, 5, push strict dword 0x67485e ; VA=0067479C
c3_at 0x3784, 3, push dword fs:[eax] ; VA=006747A1
c3_at 0x3787, 3, mov dword fs:[eax], esp ; VA=006747A4
c3_at 0x378a, 5, call near 0x705944 ; VA=006747A7
c3_at 0x378f, 3, mov edx, dword [byte ebp + 8] ; VA=006747AC
c3_at 0x3792, 5, call near 0x7061c8 ; VA=006747AF
c3_at 0x3797, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006747B4
c3_at 0x3799, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006747B6
c3_at 0x379b, 2, je short 0x674816 ; VA=006747B8
c3_at 0x379d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006747BA
c3_at 0x379f, 6, mov edx, dword [dword 0x867434] ; VA=006747BC
c3_at 0x37a5, 5, call near 0x40470c ; VA=006747C2
c3_at 0x37aa, 2, c3rr 0x84, al, al ; test al, al ; VA=006747C7
c3_at 0x37ac, 2, je short 0x674816 ; VA=006747C9
c3_at 0x37ae, 3, lea edx, [byte ebp - 4] ; VA=006747CB
c3_at 0x37b1, 2, c3rr 0x8b, esi, ebx ; mov esi, ebx ; VA=006747CE
c3_at 0x37b3, 6, mov al, byte [dword esi + 0x189] ; VA=006747D0
c3_at 0x37b9, 5, call near 0x846f04 ; VA=006747D6
c3_at 0x37be, 3, mov edx, dword [byte ebp - 4] ; VA=006747DB
c3_at 0x37c1, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006747DE
c3_at 0x37c3, 5, call near 0x405454 ; VA=006747E0
c3_at 0x37c8, 3, lea edx, [byte ebp - 8] ; VA=006747E5
c3_at 0x37cb, 6, mov al, byte [dword esi + 0x188] ; VA=006747E8
c3_at 0x37d1, 5, call near 0x846ecc ; VA=006747EE
c3_at 0x37d6, 3, mov edx, dword [byte ebp - 8] ; VA=006747F3
c3_at 0x37d9, 3, mov eax, dword [byte ebp + 0x10] ; VA=006747F6
c3_at 0x37dc, 5, call near 0x405454 ; VA=006747F9
c3_at 0x37e1, 6, mov eax, dword [dword esi + 0x18c] ; VA=006747FE
c3_at 0x37e7, 3, mov edx, dword [byte ebp + 0x14] ; VA=00674804
c3_at 0x37ea, 2, mov dword [edx], eax ; VA=00674807
c3_at 0x37ec, 6, mov eax, dword [dword esi + 0x190] ; VA=00674809
c3_at 0x37f2, 3, mov edx, dword [byte ebp + 0x18] ; VA=0067480F
c3_at 0x37f5, 2, mov dword [edx], eax ; VA=00674812
c3_at 0x37f7, 2, jmp short 0x674843 ; VA=00674814
c3_at 0x37f9, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00674816
c3_at 0x37fb, 6, mov edx, dword [dword 0x8fc930] ; VA=00674818
c3_at 0x3801, 2, mov edx, dword [edx] ; VA=0067481E
c3_at 0x3803, 5, call near 0x405454 ; VA=00674820
c3_at 0x3808, 3, mov eax, dword [byte ebp + 0x10] ; VA=00674825
c3_at 0x380b, 6, mov edx, dword [dword 0x8fc930] ; VA=00674828
c3_at 0x3811, 2, mov edx, dword [edx] ; VA=0067482E
c3_at 0x3813, 5, call near 0x405454 ; VA=00674830
c3_at 0x3818, 3, mov eax, dword [byte ebp + 0x14] ; VA=00674835
c3_at 0x381b, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00674838
c3_at 0x381d, 2, mov dword [eax], edx ; VA=0067483A
c3_at 0x381f, 3, mov eax, dword [byte ebp + 0x18] ; VA=0067483C
c3_at 0x3822, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0067483F
c3_at 0x3824, 2, mov dword [eax], edx ; VA=00674841
c3_at 0x3826, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00674843
c3_at 0x3828, 1, pop edx ; VA=00674845
c3_at 0x3829, 1, pop ecx ; VA=00674846
c3_at 0x382a, 1, pop ecx ; VA=00674847
c3_at 0x382b, 3, mov dword fs:[eax], edx ; VA=00674848
c3_at 0x382e, 5, push strict dword 0x674865 ; VA=0067484B
c3_at 0x3833, 3, lea eax, [byte ebp - 8] ; VA=00674850
c3_at 0x3836, 5, mov edx, strict dword 2 ; VA=00674853
c3_at 0x383b, 5, call near 0x405424 ; VA=00674858
c3_at 0x3840, 1, ret ; VA=0067485D
c3_at 0x3841, 5, jmp near 0x404d1c ; VA=0067485E
c3_at 0x3846, 2, jmp short 0x674850 ; VA=00674863
c3_at 0x3848, 1, pop edi ; VA=00674865
c3_at 0x3849, 1, pop esi ; VA=00674866
c3_at 0x384a, 1, pop ebx ; VA=00674867
c3_at 0x384b, 1, pop ecx ; VA=00674868
c3_at 0x384c, 1, pop ecx ; VA=00674869
c3_at 0x384d, 1, pop ebp ; VA=0067486A
c3_at 0x384e, 3, ret 0x14 ; VA=0067486B
opaque 0x3851, 0x273c6e, 0x2
c3_at 0x3853, 1, push ebp ; VA=00674870
c3_at 0x3854, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674871
c3_at 0x3856, 1, push ebx ; VA=00674873
c3_at 0x3857, 5, call near 0x705944 ; VA=00674874
c3_at 0x385c, 3, mov edx, dword [byte ebp + 8] ; VA=00674879
c3_at 0x385f, 5, call near 0x7061c8 ; VA=0067487C
c3_at 0x3864, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00674881
c3_at 0x3866, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00674883
c3_at 0x3868, 2, je short 0x67489f ; VA=00674885
c3_at 0x386a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00674887
c3_at 0x386c, 5, call near 0x868138 ; VA=00674889
c3_at 0x3871, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067488E
c3_at 0x3874, 2, mov dword [edx], eax ; VA=00674891
c3_at 0x3876, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00674893
c3_at 0x3878, 5, call near 0x86835c ; VA=00674895
c3_at 0x387d, 3, mov edx, dword [byte ebp + 0x10] ; VA=0067489A
c3_at 0x3880, 2, mov dword [edx], eax ; VA=0067489D
c3_at 0x3882, 1, pop ebx ; VA=0067489F
c3_at 0x3883, 1, pop ebp ; VA=006748A0
c3_at 0x3884, 3, ret 0xc ; VA=006748A1
c3_at 0x3887, 1, push ebp ; VA=006748A4
c3_at 0x3888, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006748A5
c3_at 0x388a, 1, push ebx ; VA=006748A7
c3_at 0x388b, 3, mov ebx, dword [byte ebp + 8] ; VA=006748A8
c3_at 0x388e, 6, cmp ebx, strict dword 0xffff ; VA=006748AB
c3_at 0x3894, 2, jge short 0x6748b8 ; VA=006748B1
c3_at 0x3896, 3, cmp ebx, strict byte -0xa ; VA=006748B3
c3_at 0x3899, 2, jg short 0x6748de ; VA=006748B6
c3_at 0x389b, 5, call near 0x705944 ; VA=006748B8
c3_at 0x38a0, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006748BD
c3_at 0x38a2, 5, call near 0x7061c8 ; VA=006748BF
c3_at 0x38a7, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006748C4
c3_at 0x38a9, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006748C6
c3_at 0x38ab, 2, je short 0x6748de ; VA=006748C8
c3_at 0x38ad, 5, call near 0x705944 ; VA=006748CA
c3_at 0x38b2, 3, mov eax, dword [byte eax + 0x4c] ; VA=006748CF
c3_at 0x38b5, 5, call near 0x710248 ; VA=006748D2
c3_at 0x38ba, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006748D7
c3_at 0x38bc, 5, call near 0x770bb8 ; VA=006748D9
c3_at 0x38c1, 1, pop ebx ; VA=006748DE
c3_at 0x38c2, 1, pop ebp ; VA=006748DF
c3_at 0x38c3, 3, ret 4 ; VA=006748E0
opaque 0x38c6, 0x273ce3, 0x1
c3_at 0x38c7, 1, push ebp ; VA=006748E4
c3_at 0x38c8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006748E5
c3_at 0x38ca, 1, push ebx ; VA=006748E7
c3_at 0x38cb, 1, push esi ; VA=006748E8
c3_at 0x38cc, 3, mov ebx, dword [byte ebp + 8] ; VA=006748E9
c3_at 0x38cf, 6, cmp ebx, strict dword 0xffff ; VA=006748EC
c3_at 0x38d5, 2, jge short 0x6748f9 ; VA=006748F2
c3_at 0x38d7, 3, cmp ebx, strict byte -0xa ; VA=006748F4
c3_at 0x38da, 2, jg short 0x674955 ; VA=006748F7
c3_at 0x38dc, 5, call near 0x705944 ; VA=006748F9
c3_at 0x38e1, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006748FE
c3_at 0x38e3, 5, call near 0x7061c8 ; VA=00674900
c3_at 0x38e8, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00674905
c3_at 0x38ea, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00674907
c3_at 0x38ec, 2, je short 0x674955 ; VA=00674909
c3_at 0x38ee, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067490B
c3_at 0x38f0, 5, call near 0x4c9d90 ; VA=0067490D
c3_at 0x38f5, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00674912
c3_at 0x38f7, 1, dec ebx ; VA=00674914
c3_at 0x38f8, 3, cmp ebx, strict byte 0 ; VA=00674915
c3_at 0x38fb, 2, jl short 0x674955 ; VA=00674918
c3_at 0x38fd, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0067491A
c3_at 0x38ff, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067491C
c3_at 0x3901, 5, call near 0x4c9d70 ; VA=0067491E
c3_at 0x3906, 6, mov edx, dword [dword 0x86724c] ; VA=00674923
c3_at 0x390c, 5, call near 0x40470c ; VA=00674929
c3_at 0x3911, 2, c3rr 0x84, al, al ; test al, al ; VA=0067492E
c3_at 0x3913, 2, je short 0x67494f ; VA=00674930
c3_at 0x3915, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00674932
c3_at 0x3917, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00674934
c3_at 0x3919, 5, call near 0x4c9d70 ; VA=00674936
c3_at 0x391e, 1, push eax ; VA=0067493B
c3_at 0x391f, 5, call near 0x705944 ; VA=0067493C
c3_at 0x3924, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674941
c3_at 0x3927, 5, call near 0x710248 ; VA=00674944
c3_at 0x392c, 1, pop edx ; VA=00674949
c3_at 0x392d, 5, call near 0x770bb8 ; VA=0067494A
c3_at 0x3932, 1, dec ebx ; VA=0067494F
c3_at 0x3933, 3, cmp ebx, strict byte -1 ; VA=00674950
c3_at 0x3936, 2, jne short 0x67491a ; VA=00674953
c3_at 0x3938, 1, pop esi ; VA=00674955
c3_at 0x3939, 1, pop ebx ; VA=00674956
c3_at 0x393a, 1, pop ebp ; VA=00674957
c3_at 0x393b, 3, ret 4 ; VA=00674958
opaque 0x393e, 0x273d5b, 0x1
c3_at 0x393f, 1, push ebp ; VA=0067495C
c3_at 0x3940, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067495D
c3_at 0x3942, 1, push ebx ; VA=0067495F
c3_at 0x3943, 3, mov ebx, dword [byte ebp + 8] ; VA=00674960
c3_at 0x3946, 6, cmp ebx, strict dword 0xffff ; VA=00674963
c3_at 0x394c, 2, jge short 0x674970 ; VA=00674969
c3_at 0x394e, 3, cmp ebx, strict byte -0xa ; VA=0067496B
c3_at 0x3951, 2, jg short 0x674987 ; VA=0067496E
c3_at 0x3953, 5, call near 0x705944 ; VA=00674970
c3_at 0x3958, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00674975
c3_at 0x395a, 5, call near 0x7061c8 ; VA=00674977
c3_at 0x395f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067497C
c3_at 0x3961, 2, je short 0x674987 ; VA=0067497E
c3_at 0x3963, 2, mov dl, strict byte 1 ; VA=00674980
c3_at 0x3965, 2, mov ecx, dword [eax] ; VA=00674982
c3_at 0x3967, 3, call dword [byte ecx - 4] ; VA=00674984
c3_at 0x396a, 1, pop ebx ; VA=00674987
c3_at 0x396b, 1, pop ebp ; VA=00674988
c3_at 0x396c, 3, ret 4 ; VA=00674989
c3_at 0x396f, 1, push ebp ; VA=0067498C
c3_at 0x3970, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067498D
c3_at 0x3972, 1, push ebx ; VA=0067498F
c3_at 0x3973, 1, push esi ; VA=00674990
c3_at 0x3974, 1, push edi ; VA=00674991
c3_at 0x3975, 3, mov ebx, dword [byte ebp + 8] ; VA=00674992
c3_at 0x3978, 6, cmp ebx, strict dword 0xffff ; VA=00674995
c3_at 0x397e, 2, jge short 0x6749a2 ; VA=0067499B
c3_at 0x3980, 3, cmp ebx, strict byte -0xa ; VA=0067499D
c3_at 0x3983, 2, jg short 0x6749ee ; VA=006749A0
c3_at 0x3985, 5, call near 0x705944 ; VA=006749A2
c3_at 0x398a, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006749A7
c3_at 0x398c, 5, call near 0x7061c8 ; VA=006749A9
c3_at 0x3991, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=006749AE
c3_at 0x3993, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=006749B0
c3_at 0x3995, 2, je short 0x6749ee ; VA=006749B2
c3_at 0x3997, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006749B4
c3_at 0x3999, 5, call near 0x4c9d90 ; VA=006749B6
c3_at 0x399e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006749BB
c3_at 0x39a0, 1, dec ebx ; VA=006749BD
c3_at 0x39a1, 3, cmp ebx, strict byte 0 ; VA=006749BE
c3_at 0x39a4, 2, jl short 0x6749ee ; VA=006749C1
c3_at 0x39a6, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006749C3
c3_at 0x39a8, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006749C5
c3_at 0x39aa, 5, call near 0x4c9d70 ; VA=006749C7
c3_at 0x39af, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006749CC
c3_at 0x39b1, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006749CE
c3_at 0x39b3, 6, mov edx, dword [dword 0x86724c] ; VA=006749D0
c3_at 0x39b9, 5, call near 0x40470c ; VA=006749D6
c3_at 0x39be, 2, c3rr 0x84, al, al ; test al, al ; VA=006749DB
c3_at 0x39c0, 2, je short 0x6749e8 ; VA=006749DD
c3_at 0x39c2, 2, mov dl, strict byte 1 ; VA=006749DF
c3_at 0x39c4, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006749E1
c3_at 0x39c6, 2, mov ecx, dword [eax] ; VA=006749E3
c3_at 0x39c8, 3, call dword [byte ecx - 4] ; VA=006749E5
c3_at 0x39cb, 1, dec ebx ; VA=006749E8
c3_at 0x39cc, 3, cmp ebx, strict byte -1 ; VA=006749E9
c3_at 0x39cf, 2, jne short 0x6749c3 ; VA=006749EC
c3_at 0x39d1, 1, pop edi ; VA=006749EE
c3_at 0x39d2, 1, pop esi ; VA=006749EF
c3_at 0x39d3, 1, pop ebx ; VA=006749F0
c3_at 0x39d4, 1, pop ebp ; VA=006749F1
c3_at 0x39d5, 3, ret 4 ; VA=006749F2
opaque 0x39d8, 0x273df5, 0x3
c3_at 0x39db, 1, push ebp ; VA=006749F8
c3_at 0x39dc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006749F9
c3_at 0x39de, 1, push ebx ; VA=006749FB
c3_at 0x39df, 1, push esi ; VA=006749FC
c3_at 0x39e0, 5, call near 0x705944 ; VA=006749FD
c3_at 0x39e5, 3, mov edx, dword [byte ebp + 8] ; VA=00674A02
c3_at 0x39e8, 5, call near 0x7061c8 ; VA=00674A05
c3_at 0x39ed, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00674A0A
c3_at 0x39ef, 5, call near 0x705944 ; VA=00674A0C
c3_at 0x39f4, 3, mov edx, dword [byte ebp + 0xc] ; VA=00674A11
c3_at 0x39f7, 5, call near 0x7061c8 ; VA=00674A14
c3_at 0x39fc, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00674A19
c3_at 0x39fe, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00674A1B
c3_at 0x3a00, 2, je short 0x674a2f ; VA=00674A1D
c3_at 0x3a02, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00674A1F
c3_at 0x3a04, 2, je short 0x674a2f ; VA=00674A21
c3_at 0x3a06, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00674A23
c3_at 0x3a08, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00674A25
c3_at 0x3a0a, 2, mov ecx, dword [eax] ; VA=00674A27
c3_at 0x3a0c, 6, call dword [dword ecx + 0x84] ; VA=00674A29
c3_at 0x3a12, 1, pop esi ; VA=00674A2F
c3_at 0x3a13, 1, pop ebx ; VA=00674A30
c3_at 0x3a14, 1, pop ebp ; VA=00674A31
c3_at 0x3a15, 3, ret 8 ; VA=00674A32
opaque 0x3a18, 0x273e35, 0x3
c3_at 0x3a1b, 5, call near 0x705944 ; VA=00674A38
c3_at 0x3a20, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674A3D
c3_at 0x3a23, 5, call near 0x710248 ; VA=00674A40
c3_at 0x3a28, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00674A45
c3_at 0x3a2e, 3, mov al, byte [byte eax + 0x64] ; VA=00674A4B
c3_at 0x3a31, 1, ret ; VA=00674A4E
opaque 0x3a32, 0x273e4f, 0x1
c3_at 0x3a33, 1, push ebp ; VA=00674A50
c3_at 0x3a34, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674A51
c3_at 0x3a36, 5, call near 0x705944 ; VA=00674A53
c3_at 0x3a3b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674A58
c3_at 0x3a3e, 5, call near 0x710248 ; VA=00674A5B
c3_at 0x3a43, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00674A60
c3_at 0x3a49, 3, mov dl, byte [byte ebp + 8] ; VA=00674A66
c3_at 0x3a4c, 2, mov ecx, dword [eax] ; VA=00674A69
c3_at 0x3a4e, 3, call dword [byte ecx + 0x38] ; VA=00674A6B
c3_at 0x3a51, 1, pop ebp ; VA=00674A6E
c3_at 0x3a52, 3, ret 4 ; VA=00674A6F
opaque 0x3a55, 0x273e72, 0x2
c3_at 0x3a57, 1, push ebp ; VA=00674A74
c3_at 0x3a58, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674A75
c3_at 0x3a5a, 5, call near 0x705944 ; VA=00674A77
c3_at 0x3a5f, 3, mov edx, dword [byte ebp + 8] ; VA=00674A7C
c3_at 0x3a62, 5, call near 0x7061c8 ; VA=00674A7F
c3_at 0x3a67, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00674A84
c3_at 0x3a69, 2, je short 0x674a8d ; VA=00674A86
c3_at 0x3a6b, 3, mov al, byte [byte eax + 0x64] ; VA=00674A88
c3_at 0x3a6e, 2, jmp short 0x674a8f ; VA=00674A8B
c3_at 0x3a70, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00674A8D
c3_at 0x3a72, 1, pop ebp ; VA=00674A8F
c3_at 0x3a73, 3, ret 4 ; VA=00674A90
opaque 0x3a76, 0x273e93, 0x1
c3_at 0x3a77, 1, push ebp ; VA=00674A94
c3_at 0x3a78, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674A95
c3_at 0x3a7a, 5, call near 0x705944 ; VA=00674A97
c3_at 0x3a7f, 3, mov edx, dword [byte ebp + 8] ; VA=00674A9C
c3_at 0x3a82, 5, call near 0x7061c8 ; VA=00674A9F
c3_at 0x3a87, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00674AA4
c3_at 0x3a89, 2, je short 0x674ab0 ; VA=00674AA6
c3_at 0x3a8b, 3, mov dl, byte [byte ebp + 0xc] ; VA=00674AA8
c3_at 0x3a8e, 2, mov ecx, dword [eax] ; VA=00674AAB
c3_at 0x3a90, 3, call dword [byte ecx + 0x38] ; VA=00674AAD
c3_at 0x3a93, 1, pop ebp ; VA=00674AB0
c3_at 0x3a94, 3, ret 8 ; VA=00674AB1
c3_at 0x3a97, 1, push ebp ; VA=00674AB4
c3_at 0x3a98, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674AB5
c3_at 0x3a9a, 5, call near 0x705944 ; VA=00674AB7
c3_at 0x3a9f, 3, mov edx, dword [byte ebp + 8] ; VA=00674ABC
c3_at 0x3aa2, 5, call near 0x7061c8 ; VA=00674ABF
c3_at 0x3aa7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00674AC4
c3_at 0x3aa9, 2, je short 0x674ad0 ; VA=00674AC6
c3_at 0x3aab, 6, mov al, byte [dword eax + 0x100] ; VA=00674AC8
c3_at 0x3ab1, 2, jmp short 0x674ad2 ; VA=00674ACE
c3_at 0x3ab3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00674AD0
c3_at 0x3ab5, 1, pop ebp ; VA=00674AD2
c3_at 0x3ab6, 3, ret 4 ; VA=00674AD3
opaque 0x3ab9, 0x273ed6, 0x2
c3_at 0x3abb, 1, push ebp ; VA=00674AD8
c3_at 0x3abc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674AD9
c3_at 0x3abe, 5, call near 0x705944 ; VA=00674ADB
c3_at 0x3ac3, 3, mov edx, dword [byte ebp + 8] ; VA=00674AE0
c3_at 0x3ac6, 5, call near 0x7061c8 ; VA=00674AE3
c3_at 0x3acb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00674AE8
c3_at 0x3acd, 2, je short 0x674af5 ; VA=00674AEA
c3_at 0x3acf, 3, mov dl, byte [byte ebp + 0xc] ; VA=00674AEC
c3_at 0x3ad2, 6, mov byte [dword eax + 0x100], dl ; VA=00674AEF
c3_at 0x3ad8, 1, pop ebp ; VA=00674AF5
c3_at 0x3ad9, 3, ret 8 ; VA=00674AF6
opaque 0x3adc, 0x273ef9, 0x3
c3_at 0x3adf, 1, push ebp ; VA=00674AFC
c3_at 0x3ae0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674AFD
c3_at 0x3ae2, 5, call near 0x705944 ; VA=00674AFF
c3_at 0x3ae7, 3, mov edx, dword [byte ebp + 8] ; VA=00674B04
c3_at 0x3aea, 5, call near 0x7061c8 ; VA=00674B07
c3_at 0x3aef, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00674B0C
c3_at 0x3af1, 2, je short 0x674b18 ; VA=00674B0E
c3_at 0x3af3, 6, mov al, byte [dword eax + 0x101] ; VA=00674B10
c3_at 0x3af9, 2, jmp short 0x674b1a ; VA=00674B16
c3_at 0x3afb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00674B18
c3_at 0x3afd, 1, pop ebp ; VA=00674B1A
c3_at 0x3afe, 3, ret 4 ; VA=00674B1B
opaque 0x3b01, 0x273f1e, 0x2
c3_at 0x3b03, 1, push ebp ; VA=00674B20
c3_at 0x3b04, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674B21
c3_at 0x3b06, 5, call near 0x705944 ; VA=00674B23
c3_at 0x3b0b, 3, mov edx, dword [byte ebp + 8] ; VA=00674B28
c3_at 0x3b0e, 5, call near 0x7061c8 ; VA=00674B2B
c3_at 0x3b13, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00674B30
c3_at 0x3b15, 2, je short 0x674b3d ; VA=00674B32
c3_at 0x3b17, 3, mov dl, byte [byte ebp + 0xc] ; VA=00674B34
c3_at 0x3b1a, 6, mov byte [dword eax + 0x101], dl ; VA=00674B37
c3_at 0x3b20, 1, pop ebp ; VA=00674B3D
c3_at 0x3b21, 3, ret 8 ; VA=00674B3E
opaque 0x3b24, 0x273f41, 0x3
c3_at 0x3b27, 1, push ebp ; VA=00674B44
c3_at 0x3b28, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674B45
c3_at 0x3b2a, 1, push ebx ; VA=00674B47
c3_at 0x3b2b, 5, call near 0x705944 ; VA=00674B48
c3_at 0x3b30, 3, mov edx, dword [byte ebp + 8] ; VA=00674B4D
c3_at 0x3b33, 5, call near 0x7061c8 ; VA=00674B50
c3_at 0x3b38, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00674B55
c3_at 0x3b3a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00674B57
c3_at 0x3b3c, 2, je short 0x674b6f ; VA=00674B59
c3_at 0x3b3e, 3, push dword [byte ebp + 0xc] ; VA=00674B5B
c3_at 0x3b41, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00674B5E
c3_at 0x3b43, 5, call near 0x8690c8 ; VA=00674B60
c3_at 0x3b48, 3, mov edx, dword [byte ebp + 0x10] ; VA=00674B65
c3_at 0x3b4b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00674B68
c3_at 0x3b4d, 5, call near 0x86911c ; VA=00674B6A
c3_at 0x3b52, 1, pop ebx ; VA=00674B6F
c3_at 0x3b53, 1, pop ebp ; VA=00674B70
c3_at 0x3b54, 3, ret 0xc ; VA=00674B71
c3_at 0x3b57, 1, push ebp ; VA=00674B74
c3_at 0x3b58, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674B75
c3_at 0x3b5a, 5, call near 0x705944 ; VA=00674B77
c3_at 0x3b5f, 3, mov edx, dword [byte ebp + 8] ; VA=00674B7C
c3_at 0x3b62, 5, call near 0x7061c8 ; VA=00674B7F
c3_at 0x3b67, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00674B84
c3_at 0x3b69, 2, je short 0x674b8f ; VA=00674B86
c3_at 0x3b6b, 5, call near 0x86914c ; VA=00674B88
c3_at 0x3b70, 2, jmp short 0x674b91 ; VA=00674B8D
c3_at 0x3b72, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00674B8F
c3_at 0x3b74, 1, pop ebp ; VA=00674B91
c3_at 0x3b75, 3, ret 4 ; VA=00674B92
opaque 0x3b78, 0x273f95, 0x3
c3_at 0x3b7b, 1, push ebp ; VA=00674B98
c3_at 0x3b7c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674B99
c3_at 0x3b7e, 5, call near 0x705944 ; VA=00674B9B
c3_at 0x3b83, 3, mov edx, dword [byte ebp + 8] ; VA=00674BA0
c3_at 0x3b86, 5, call near 0x7061c8 ; VA=00674BA3
c3_at 0x3b8b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00674BA8
c3_at 0x3b8d, 2, je short 0x674bb4 ; VA=00674BAA
c3_at 0x3b8f, 3, mov dl, byte [byte ebp + 0xc] ; VA=00674BAC
c3_at 0x3b92, 5, call near 0x868768 ; VA=00674BAF
c3_at 0x3b97, 1, pop ebp ; VA=00674BB4
c3_at 0x3b98, 3, ret 8 ; VA=00674BB5
c3_at 0x3b9b, 1, push ebp ; VA=00674BB8
c3_at 0x3b9c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674BB9
c3_at 0x3b9e, 1, push ebx ; VA=00674BBB
c3_at 0x3b9f, 5, call near 0x705944 ; VA=00674BBC
c3_at 0x3ba4, 3, mov edx, dword [byte ebp + 8] ; VA=00674BC1
c3_at 0x3ba7, 5, call near 0x7061c8 ; VA=00674BC4
c3_at 0x3bac, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00674BC9
c3_at 0x3bae, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00674BCB
c3_at 0x3bb0, 2, je short 0x674bdb ; VA=00674BCD
c3_at 0x3bb2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00674BCF
c3_at 0x3bb4, 5, call near 0x8687a4 ; VA=00674BD1
c3_at 0x3bb9, 3, and eax, strict byte 0x7f ; VA=00674BD6
c3_at 0x3bbc, 2, jmp short 0x674bdd ; VA=00674BD9
c3_at 0x3bbe, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00674BDB
c3_at 0x3bc0, 1, pop ebx ; VA=00674BDD
c3_at 0x3bc1, 1, pop ebp ; VA=00674BDE
c3_at 0x3bc2, 3, ret 4 ; VA=00674BDF
opaque 0x3bc5, 0x273fe2, 0x2
c3_at 0x3bc7, 5, call near 0x705944 ; VA=00674BE4
c3_at 0x3bcc, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674BE9
c3_at 0x3bcf, 5, call near 0x710248 ; VA=00674BEC
c3_at 0x3bd4, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00674BF1
c3_at 0x3bda, 7, mov byte [dword eax + 0x190], strict byte 0 ; VA=00674BF7
c3_at 0x3be1, 1, ret ; VA=00674BFE
opaque 0x3be2, 0x273fff, 0x1
c3_at 0x3be3, 1, push ecx ; VA=00674C00
c3_at 0x3be4, 5, call near 0x705944 ; VA=00674C01
c3_at 0x3be9, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674C06
c3_at 0x3bec, 5, call near 0x710248 ; VA=00674C09
c3_at 0x3bf1, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00674C0E
c3_at 0x3bf7, 6, mov eax, dword [dword eax + 0xa8] ; VA=00674C14
c3_at 0x3bfd, 3, mov dword [esp], eax ; VA=00674C1A
c3_at 0x3c00, 3, fld dword [esp] ; VA=00674C1D
c3_at 0x3c03, 1, pop edx ; VA=00674C20
c3_at 0x3c04, 1, ret ; VA=00674C21
opaque 0x3c05, 0x274022, 0x2
c3_at 0x3c07, 1, push ecx ; VA=00674C24
c3_at 0x3c08, 5, call near 0x705944 ; VA=00674C25
c3_at 0x3c0d, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674C2A
c3_at 0x3c10, 5, call near 0x710248 ; VA=00674C2D
c3_at 0x3c15, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00674C32
c3_at 0x3c1b, 6, mov eax, dword [dword eax + 0xac] ; VA=00674C38
c3_at 0x3c21, 3, mov dword [esp], eax ; VA=00674C3E
c3_at 0x3c24, 3, fld dword [esp] ; VA=00674C41
c3_at 0x3c27, 1, pop edx ; VA=00674C44
c3_at 0x3c28, 1, ret ; VA=00674C45
opaque 0x3c29, 0x274046, 0x2
c3_at 0x3c2b, 1, push ebp ; VA=00674C48
c3_at 0x3c2c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674C49
c3_at 0x3c2e, 3, push dword [byte ebp + 8] ; VA=00674C4B
c3_at 0x3c31, 5, call near 0x705944 ; VA=00674C4E
c3_at 0x3c36, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674C53
c3_at 0x3c39, 5, call near 0x710248 ; VA=00674C56
c3_at 0x3c3e, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00674C5B
c3_at 0x3c44, 5, call near 0x876b7c ; VA=00674C61
c3_at 0x3c49, 1, pop ebp ; VA=00674C66
c3_at 0x3c4a, 3, ret 4 ; VA=00674C67
opaque 0x3c4d, 0x27406a, 0x2
c3_at 0x3c4f, 1, push ebp ; VA=00674C6C
c3_at 0x3c50, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674C6D
c3_at 0x3c52, 3, push dword [byte ebp + 8] ; VA=00674C6F
c3_at 0x3c55, 5, call near 0x705944 ; VA=00674C72
c3_at 0x3c5a, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674C77
c3_at 0x3c5d, 5, call near 0x710248 ; VA=00674C7A
c3_at 0x3c62, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00674C7F
c3_at 0x3c68, 5, call near 0x876b9c ; VA=00674C85
c3_at 0x3c6d, 1, pop ebp ; VA=00674C8A
c3_at 0x3c6e, 3, ret 4 ; VA=00674C8B
opaque 0x3c71, 0x27408e, 0x2
c3_at 0x3c73, 1, push ebp ; VA=00674C90
c3_at 0x3c74, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674C91
c3_at 0x3c76, 5, call near 0x705944 ; VA=00674C93
c3_at 0x3c7b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674C98
c3_at 0x3c7e, 5, call near 0x710248 ; VA=00674C9B
c3_at 0x3c83, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00674CA0
c3_at 0x3c89, 3, mov edx, dword [byte ebp + 8] ; VA=00674CA6
c3_at 0x3c8c, 5, call near 0x774020 ; VA=00674CA9
c3_at 0x3c91, 5, call near 0x705944 ; VA=00674CAE
c3_at 0x3c96, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674CB3
c3_at 0x3c99, 5, call near 0x710248 ; VA=00674CB6
c3_at 0x3c9e, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00674CBB
c3_at 0x3ca4, 3, mov edx, dword [byte ebp + 0xc] ; VA=00674CC1
c3_at 0x3ca7, 5, call near 0x77402c ; VA=00674CC4
c3_at 0x3cac, 1, pop ebp ; VA=00674CC9
c3_at 0x3cad, 3, ret 8 ; VA=00674CCA
opaque 0x3cb0, 0x2740cd, 0x3
c3_at 0x3cb3, 5, call near 0x705944 ; VA=00674CD0
c3_at 0x3cb8, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674CD5
c3_at 0x3cbb, 5, call near 0x710248 ; VA=00674CD8
c3_at 0x3cc0, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00674CDD
c3_at 0x3cc6, 6, mov eax, dword [dword eax + 0x194] ; VA=00674CE3
c3_at 0x3ccc, 1, ret ; VA=00674CE9
opaque 0x3ccd, 0x2740ea, 0x2
c3_at 0x3ccf, 5, call near 0x705944 ; VA=00674CEC
c3_at 0x3cd4, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674CF1
c3_at 0x3cd7, 5, call near 0x710248 ; VA=00674CF4
c3_at 0x3cdc, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00674CF9
c3_at 0x3ce2, 6, mov eax, dword [dword eax + 0x198] ; VA=00674CFF
c3_at 0x3ce8, 1, ret ; VA=00674D05
opaque 0x3ce9, 0x274106, 0x2
c3_at 0x3ceb, 1, push ebp ; VA=00674D08
c3_at 0x3cec, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674D09
c3_at 0x3cee, 5, call near 0x705944 ; VA=00674D0B
c3_at 0x3cf3, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674D10
c3_at 0x3cf6, 5, call near 0x710248 ; VA=00674D13
c3_at 0x3cfb, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00674D18
c3_at 0x3d01, 3, mov edx, dword [byte ebp + 8] ; VA=00674D1E
c3_at 0x3d04, 5, call near 0x773fd0 ; VA=00674D21
c3_at 0x3d09, 1, pop ebp ; VA=00674D26
c3_at 0x3d0a, 3, ret 4 ; VA=00674D27
opaque 0x3d0d, 0x27412a, 0x2
c3_at 0x3d0f, 5, call near 0x705944 ; VA=00674D2C
c3_at 0x3d14, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674D31
c3_at 0x3d17, 5, call near 0x710248 ; VA=00674D34
c3_at 0x3d1c, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00674D39
c3_at 0x3d22, 6, mov al, byte [dword eax + 0x234] ; VA=00674D3F
c3_at 0x3d28, 1, ret ; VA=00674D45
opaque 0x3d29, 0x274146, 0x2
c3_at 0x3d2b, 1, push ebp ; VA=00674D48
c3_at 0x3d2c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674D49
c3_at 0x3d2e, 5, call near 0x705944 ; VA=00674D4B
c3_at 0x3d33, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674D50
c3_at 0x3d36, 5, call near 0x710248 ; VA=00674D53
c3_at 0x3d3b, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00674D58
c3_at 0x3d41, 3, mov dl, byte [byte ebp + 8] ; VA=00674D5E
c3_at 0x3d44, 6, mov byte [dword eax + 0x234], dl ; VA=00674D61
c3_at 0x3d4a, 1, pop ebp ; VA=00674D67
c3_at 0x3d4b, 3, ret 4 ; VA=00674D68
opaque 0x3d4e, 0x27416b, 0x1
c3_at 0x3d4f, 1, push ebp ; VA=00674D6C
c3_at 0x3d50, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674D6D
c3_at 0x3d52, 5, call near 0x705944 ; VA=00674D6F
c3_at 0x3d57, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674D74
c3_at 0x3d5a, 5, call near 0x710248 ; VA=00674D77
c3_at 0x3d5f, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00674D7C
c3_at 0x3d65, 3, mov edx, dword [byte ebp + 8] ; VA=00674D82
c3_at 0x3d68, 5, call near 0x775cb0 ; VA=00674D85
c3_at 0x3d6d, 1, pop ebp ; VA=00674D8A
c3_at 0x3d6e, 3, ret 4 ; VA=00674D8B
opaque 0x3d71, 0x27418e, 0x2
c3_at 0x3d73, 1, push ebp ; VA=00674D90
c3_at 0x3d74, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674D91
c3_at 0x3d76, 5, call near 0x705944 ; VA=00674D93
c3_at 0x3d7b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674D98
c3_at 0x3d7e, 5, call near 0x710248 ; VA=00674D9B
c3_at 0x3d83, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00674DA0
c3_at 0x3d89, 3, mov edx, dword [byte ebp + 8] ; VA=00674DA6
c3_at 0x3d8c, 5, call near 0x775d28 ; VA=00674DA9
c3_at 0x3d91, 1, pop ebp ; VA=00674DAE
c3_at 0x3d92, 3, ret 4 ; VA=00674DAF
opaque 0x3d95, 0x2741b2, 0x2
c3_at 0x3d97, 1, push ebp ; VA=00674DB4
c3_at 0x3d98, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674DB5
c3_at 0x3d9a, 5, call near 0x705944 ; VA=00674DB7
c3_at 0x3d9f, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674DBC
c3_at 0x3da2, 5, call near 0x710248 ; VA=00674DBF
c3_at 0x3da7, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00674DC4
c3_at 0x3dad, 6, mov al, byte [dword eax + 0x20c] ; VA=00674DCA
c3_at 0x3db3, 3, mov edx, dword [byte ebp + 8] ; VA=00674DD0
c3_at 0x3db6, 5, call near 0x846ecc ; VA=00674DD3
c3_at 0x3dbb, 1, pop ebp ; VA=00674DD8
c3_at 0x3dbc, 3, ret 4 ; VA=00674DD9
c3_at 0x3dbf, 1, push ebp ; VA=00674DDC
c3_at 0x3dc0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674DDD
c3_at 0x3dc2, 5, call near 0x705944 ; VA=00674DDF
c3_at 0x3dc7, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674DE4
c3_at 0x3dca, 5, call near 0x710248 ; VA=00674DE7
c3_at 0x3dcf, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00674DEC
c3_at 0x3dd5, 6, mov al, byte [dword eax + 0x20d] ; VA=00674DF2
c3_at 0x3ddb, 3, mov edx, dword [byte ebp + 8] ; VA=00674DF8
c3_at 0x3dde, 5, call near 0x846f04 ; VA=00674DFB
c3_at 0x3de3, 1, pop ebp ; VA=00674E00
c3_at 0x3de4, 3, ret 4 ; VA=00674E01
c3_at 0x3de7, 1, push ebp ; VA=00674E04
c3_at 0x3de8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674E05
c3_at 0x3dea, 1, push ebx ; VA=00674E07
c3_at 0x3deb, 3, mov eax, dword [byte ebp + 8] ; VA=00674E08
c3_at 0x3dee, 5, call near 0x846eec ; VA=00674E0B
c3_at 0x3df3, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00674E10
c3_at 0x3df5, 5, call near 0x705944 ; VA=00674E12
c3_at 0x3dfa, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674E17
c3_at 0x3dfd, 5, call near 0x710248 ; VA=00674E1A
c3_at 0x3e02, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00674E1F
c3_at 0x3e08, 6, mov byte [dword eax + 0x20c], bl ; VA=00674E25
c3_at 0x3e0e, 1, pop ebx ; VA=00674E2B
c3_at 0x3e0f, 1, pop ebp ; VA=00674E2C
c3_at 0x3e10, 3, ret 4 ; VA=00674E2D
c3_at 0x3e13, 1, push ebp ; VA=00674E30
c3_at 0x3e14, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674E31
c3_at 0x3e16, 1, push ebx ; VA=00674E33
c3_at 0x3e17, 3, mov eax, dword [byte ebp + 8] ; VA=00674E34
c3_at 0x3e1a, 5, call near 0x846f24 ; VA=00674E37
c3_at 0x3e1f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00674E3C
c3_at 0x3e21, 5, call near 0x705944 ; VA=00674E3E
c3_at 0x3e26, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674E43
c3_at 0x3e29, 5, call near 0x710248 ; VA=00674E46
c3_at 0x3e2e, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00674E4B
c3_at 0x3e34, 6, mov byte [dword eax + 0x20d], bl ; VA=00674E51
c3_at 0x3e3a, 1, pop ebx ; VA=00674E57
c3_at 0x3e3b, 1, pop ebp ; VA=00674E58
c3_at 0x3e3c, 3, ret 4 ; VA=00674E59
c3_at 0x3e3f, 1, push ecx ; VA=00674E5C
c3_at 0x3e40, 5, call near 0x705944 ; VA=00674E5D
c3_at 0x3e45, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674E62
c3_at 0x3e48, 5, call near 0x710248 ; VA=00674E65
c3_at 0x3e4d, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00674E6A
c3_at 0x3e53, 3, mov eax, dword [byte eax + 0x44] ; VA=00674E70
c3_at 0x3e56, 3, mov eax, dword [byte eax + 0x1c] ; VA=00674E73
c3_at 0x3e59, 3, mov dword [esp], eax ; VA=00674E76
c3_at 0x3e5c, 3, fld dword [esp] ; VA=00674E79
c3_at 0x3e5f, 1, pop edx ; VA=00674E7C
c3_at 0x3e60, 1, ret ; VA=00674E7D
opaque 0x3e61, 0x27427e, 0x2
c3_at 0x3e63, 1, push ecx ; VA=00674E80
c3_at 0x3e64, 5, call near 0x705944 ; VA=00674E81
c3_at 0x3e69, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674E86
c3_at 0x3e6c, 5, call near 0x710248 ; VA=00674E89
c3_at 0x3e71, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00674E8E
c3_at 0x3e77, 3, mov eax, dword [byte eax + 0x44] ; VA=00674E94
c3_at 0x3e7a, 3, mov eax, dword [byte eax + 0x20] ; VA=00674E97
c3_at 0x3e7d, 3, mov dword [esp], eax ; VA=00674E9A
c3_at 0x3e80, 3, fld dword [esp] ; VA=00674E9D
c3_at 0x3e83, 1, pop edx ; VA=00674EA0
c3_at 0x3e84, 1, ret ; VA=00674EA1
opaque 0x3e85, 0x2742a2, 0x2
c3_at 0x3e87, 1, push ecx ; VA=00674EA4
c3_at 0x3e88, 5, call near 0x705944 ; VA=00674EA5
c3_at 0x3e8d, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674EAA
c3_at 0x3e90, 5, call near 0x710248 ; VA=00674EAD
c3_at 0x3e95, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00674EB2
c3_at 0x3e9b, 3, mov eax, dword [byte eax + 0x44] ; VA=00674EB8
c3_at 0x3e9e, 3, mov eax, dword [byte eax + 0x24] ; VA=00674EBB
c3_at 0x3ea1, 3, mov dword [esp], eax ; VA=00674EBE
c3_at 0x3ea4, 3, fld dword [esp] ; VA=00674EC1
c3_at 0x3ea7, 1, pop edx ; VA=00674EC4
c3_at 0x3ea8, 1, ret ; VA=00674EC5
opaque 0x3ea9, 0x2742c6, 0x2
c3_at 0x3eab, 1, push ebp ; VA=00674EC8
c3_at 0x3eac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674EC9
c3_at 0x3eae, 3, push dword [byte ebp + 8] ; VA=00674ECB
c3_at 0x3eb1, 5, call near 0x705944 ; VA=00674ECE
c3_at 0x3eb6, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674ED3
c3_at 0x3eb9, 5, call near 0x710248 ; VA=00674ED6
c3_at 0x3ebe, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00674EDB
c3_at 0x3ec4, 3, mov eax, dword [byte eax + 0x44] ; VA=00674EE1
c3_at 0x3ec7, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00674EE4
c3_at 0x3ec9, 5, call near 0x890d34 ; VA=00674EE6
c3_at 0x3ece, 3, push dword [byte ebp + 0xc] ; VA=00674EEB
c3_at 0x3ed1, 5, call near 0x705944 ; VA=00674EEE
c3_at 0x3ed6, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674EF3
c3_at 0x3ed9, 5, call near 0x710248 ; VA=00674EF6
c3_at 0x3ede, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00674EFB
c3_at 0x3ee4, 3, mov eax, dword [byte eax + 0x44] ; VA=00674F01
c3_at 0x3ee7, 5, mov edx, strict dword 1 ; VA=00674F04
c3_at 0x3eec, 5, call near 0x890d34 ; VA=00674F09
c3_at 0x3ef1, 3, push dword [byte ebp + 0x10] ; VA=00674F0E
c3_at 0x3ef4, 5, call near 0x705944 ; VA=00674F11
c3_at 0x3ef9, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674F16
c3_at 0x3efc, 5, call near 0x710248 ; VA=00674F19
c3_at 0x3f01, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00674F1E
c3_at 0x3f07, 3, mov eax, dword [byte eax + 0x44] ; VA=00674F24
c3_at 0x3f0a, 5, mov edx, strict dword 2 ; VA=00674F27
c3_at 0x3f0f, 5, call near 0x890d34 ; VA=00674F2C
c3_at 0x3f14, 1, pop ebp ; VA=00674F31
c3_at 0x3f15, 3, ret 0xc ; VA=00674F32
opaque 0x3f18, 0x274335, 0x3
c3_at 0x3f1b, 5, call near 0x705944 ; VA=00674F38
c3_at 0x3f20, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674F3D
c3_at 0x3f23, 5, call near 0x710248 ; VA=00674F40
c3_at 0x3f28, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00674F45
c3_at 0x3f2e, 6, mov al, byte [dword eax + 0x1fc] ; VA=00674F4B
c3_at 0x3f34, 1, ret ; VA=00674F51
opaque 0x3f35, 0x274352, 0x2
c3_at 0x3f37, 1, push ebp ; VA=00674F54
c3_at 0x3f38, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674F55
c3_at 0x3f3a, 5, call near 0x705944 ; VA=00674F57
c3_at 0x3f3f, 3, mov eax, dword [byte eax + 0x4c] ; VA=00674F5C
c3_at 0x3f42, 5, call near 0x710248 ; VA=00674F5F
c3_at 0x3f47, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00674F64
c3_at 0x3f4d, 3, mov dl, byte [byte ebp + 8] ; VA=00674F6A
c3_at 0x3f50, 6, mov byte [dword eax + 0x1fc], dl ; VA=00674F6D
c3_at 0x3f56, 1, pop ebp ; VA=00674F73
c3_at 0x3f57, 3, ret 4 ; VA=00674F74
opaque 0x3f5a, 0x274377, 0x1
c3_at 0x3f5b, 1, push ebp ; VA=00674F78
c3_at 0x3f5c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674F79
c3_at 0x3f5e, 5, call near 0x705944 ; VA=00674F7B
c3_at 0x3f63, 3, mov edx, dword [byte ebp + 8] ; VA=00674F80
c3_at 0x3f66, 5, call near 0x7061c8 ; VA=00674F83
c3_at 0x3f6b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00674F88
c3_at 0x3f6d, 2, je short 0x674f94 ; VA=00674F8A
c3_at 0x3f6f, 6, mov eax, dword [dword eax + 0xa0] ; VA=00674F8C
c3_at 0x3f75, 2, jmp short 0x674f96 ; VA=00674F92
c3_at 0x3f77, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00674F94
c3_at 0x3f79, 1, pop ebp ; VA=00674F96
c3_at 0x3f7a, 3, ret 4 ; VA=00674F97
opaque 0x3f7d, 0x27439a, 0x2
c3_at 0x3f7f, 1, push ebp ; VA=00674F9C
c3_at 0x3f80, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674F9D
c3_at 0x3f82, 5, call near 0x705944 ; VA=00674F9F
c3_at 0x3f87, 3, mov edx, dword [byte ebp + 8] ; VA=00674FA4
c3_at 0x3f8a, 5, call near 0x7061c8 ; VA=00674FA7
c3_at 0x3f8f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00674FAC
c3_at 0x3f91, 2, je short 0x674fb8 ; VA=00674FAE
c3_at 0x3f93, 6, mov eax, dword [dword eax + 0xa4] ; VA=00674FB0
c3_at 0x3f99, 2, jmp short 0x674fba ; VA=00674FB6
c3_at 0x3f9b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00674FB8
c3_at 0x3f9d, 1, pop ebp ; VA=00674FBA
c3_at 0x3f9e, 3, ret 4 ; VA=00674FBB
opaque 0x3fa1, 0x2743be, 0x2
c3_at 0x3fa3, 1, push ebp ; VA=00674FC0
c3_at 0x3fa4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674FC1
c3_at 0x3fa6, 5, call near 0x705944 ; VA=00674FC3
c3_at 0x3fab, 3, mov edx, dword [byte ebp + 8] ; VA=00674FC8
c3_at 0x3fae, 5, call near 0x7061c8 ; VA=00674FCB
c3_at 0x3fb3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00674FD0
c3_at 0x3fb5, 2, je short 0x674fdd ; VA=00674FD2
c3_at 0x3fb7, 3, mov edx, dword [byte ebp + 0xc] ; VA=00674FD4
c3_at 0x3fba, 6, mov dword [dword eax + 0xa0], edx ; VA=00674FD7
c3_at 0x3fc0, 1, pop ebp ; VA=00674FDD
c3_at 0x3fc1, 3, ret 8 ; VA=00674FDE
opaque 0x3fc4, 0x2743e1, 0x3
c3_at 0x3fc7, 1, push ebp ; VA=00674FE4
c3_at 0x3fc8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00674FE5
c3_at 0x3fca, 5, call near 0x705944 ; VA=00674FE7
c3_at 0x3fcf, 3, mov edx, dword [byte ebp + 8] ; VA=00674FEC
c3_at 0x3fd2, 5, call near 0x7061c8 ; VA=00674FEF
c3_at 0x3fd7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00674FF4
c3_at 0x3fd9, 2, je short 0x675001 ; VA=00674FF6
c3_at 0x3fdb, 3, mov edx, dword [byte ebp + 0xc] ; VA=00674FF8
c3_at 0x3fde, 6, mov dword [dword eax + 0xa4], edx ; VA=00674FFB
c3_at 0x3fe4, 1, pop ebp ; VA=00675001
c3_at 0x3fe5, 3, ret 8 ; VA=00675002
opaque 0x3fe8, 0x274405, 0x3
c3_at 0x3feb, 1, push ebp ; VA=00675008
c3_at 0x3fec, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675009
c3_at 0x3fee, 5, call near 0x705944 ; VA=0067500B
c3_at 0x3ff3, 3, mov edx, dword [byte ebp + 8] ; VA=00675010
c3_at 0x3ff6, 5, call near 0x7061c8 ; VA=00675013
c3_at 0x3ffb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00675018
c3_at 0x3ffd, 2, je short 0x675024 ; VA=0067501A
c3_at 0x3fff, 6, mov eax, dword [dword eax + 0xa8] ; VA=0067501C
c3_at 0x4005, 2, jmp short 0x675026 ; VA=00675022
c3_at 0x4007, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00675024
c3_at 0x4009, 1, pop ebp ; VA=00675026
c3_at 0x400a, 3, ret 4 ; VA=00675027
opaque 0x400d, 0x27442a, 0x2
c3_at 0x400f, 1, push ebp ; VA=0067502C
c3_at 0x4010, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067502D
c3_at 0x4012, 5, call near 0x705944 ; VA=0067502F
c3_at 0x4017, 3, mov edx, dword [byte ebp + 8] ; VA=00675034
c3_at 0x401a, 5, call near 0x7061c8 ; VA=00675037
c3_at 0x401f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067503C
c3_at 0x4021, 2, je short 0x675048 ; VA=0067503E
c3_at 0x4023, 6, mov eax, dword [dword eax + 0xac] ; VA=00675040
c3_at 0x4029, 2, jmp short 0x67504a ; VA=00675046
c3_at 0x402b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00675048
c3_at 0x402d, 1, pop ebp ; VA=0067504A
c3_at 0x402e, 3, ret 4 ; VA=0067504B
opaque 0x4031, 0x27444e, 0x2
c3_at 0x4033, 1, push ebp ; VA=00675050
c3_at 0x4034, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675051
c3_at 0x4036, 5, call near 0x705944 ; VA=00675053
c3_at 0x403b, 3, mov edx, dword [byte ebp + 8] ; VA=00675058
c3_at 0x403e, 5, call near 0x7061c8 ; VA=0067505B
c3_at 0x4043, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00675060
c3_at 0x4045, 2, je short 0x67506f ; VA=00675062
c3_at 0x4047, 3, mov edx, dword [byte ebp + 0xc] ; VA=00675064
c3_at 0x404a, 2, mov ecx, dword [eax] ; VA=00675067
c3_at 0x404c, 6, call dword [dword ecx + 0xb0] ; VA=00675069
c3_at 0x4052, 1, pop ebp ; VA=0067506F
c3_at 0x4053, 3, ret 8 ; VA=00675070
opaque 0x4056, 0x274473, 0x1
c3_at 0x4057, 1, push ebp ; VA=00675074
c3_at 0x4058, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675075
c3_at 0x405a, 5, call near 0x705944 ; VA=00675077
c3_at 0x405f, 3, mov edx, dword [byte ebp + 8] ; VA=0067507C
c3_at 0x4062, 5, call near 0x7061c8 ; VA=0067507F
c3_at 0x4067, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00675084
c3_at 0x4069, 2, je short 0x675093 ; VA=00675086
c3_at 0x406b, 3, mov edx, dword [byte ebp + 0xc] ; VA=00675088
c3_at 0x406e, 2, mov ecx, dword [eax] ; VA=0067508B
c3_at 0x4070, 6, call dword [dword ecx + 0xb4] ; VA=0067508D
c3_at 0x4076, 1, pop ebp ; VA=00675093
c3_at 0x4077, 3, ret 8 ; VA=00675094
opaque 0x407a, 0x274497, 0x1
c3_at 0x407b, 1, push ebp ; VA=00675098
c3_at 0x407c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675099
c3_at 0x407e, 5, call near 0x705944 ; VA=0067509B
c3_at 0x4083, 3, mov edx, dword [byte ebp + 8] ; VA=006750A0
c3_at 0x4086, 5, call near 0x7061c8 ; VA=006750A3
c3_at 0x408b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006750A8
c3_at 0x408d, 2, je short 0x6750be ; VA=006750AA
c3_at 0x408f, 3, mov edx, dword [byte ebp + 0xc] ; VA=006750AC
c3_at 0x4092, 6, mov dword [dword eax + 0xa0], edx ; VA=006750AF
c3_at 0x4098, 3, mov edx, dword [byte ebp + 0x10] ; VA=006750B5
c3_at 0x409b, 6, mov dword [dword eax + 0xa4], edx ; VA=006750B8
c3_at 0x40a1, 1, pop ebp ; VA=006750BE
c3_at 0x40a2, 3, ret 0xc ; VA=006750BF
opaque 0x40a5, 0x2744c2, 0x2
c3_at 0x40a7, 1, push ebp ; VA=006750C4
c3_at 0x40a8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006750C5
c3_at 0x40aa, 1, push ebx ; VA=006750C7
c3_at 0x40ab, 5, call near 0x705944 ; VA=006750C8
c3_at 0x40b0, 3, mov edx, dword [byte ebp + 8] ; VA=006750CD
c3_at 0x40b3, 5, call near 0x7061c8 ; VA=006750D0
c3_at 0x40b8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006750D5
c3_at 0x40ba, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006750D7
c3_at 0x40bc, 2, je short 0x6750f5 ; VA=006750D9
c3_at 0x40be, 3, mov edx, dword [byte ebp + 0xc] ; VA=006750DB
c3_at 0x40c1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006750DE
c3_at 0x40c3, 2, mov ecx, dword [eax] ; VA=006750E0
c3_at 0x40c5, 6, call dword [dword ecx + 0xb0] ; VA=006750E2
c3_at 0x40cb, 3, mov edx, dword [byte ebp + 0x10] ; VA=006750E8
c3_at 0x40ce, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006750EB
c3_at 0x40d0, 2, mov ecx, dword [eax] ; VA=006750ED
c3_at 0x40d2, 6, call dword [dword ecx + 0xb4] ; VA=006750EF
c3_at 0x40d8, 1, pop ebx ; VA=006750F5
c3_at 0x40d9, 1, pop ebp ; VA=006750F6
c3_at 0x40da, 3, ret 0xc ; VA=006750F7
opaque 0x40dd, 0x2744fa, 0x2
c3_at 0x40df, 1, push ebp ; VA=006750FC
c3_at 0x40e0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006750FD
c3_at 0x40e2, 1, push ebx ; VA=006750FF
c3_at 0x40e3, 5, call near 0x705944 ; VA=00675100
c3_at 0x40e8, 3, mov edx, dword [byte ebp + 8] ; VA=00675105
c3_at 0x40eb, 5, call near 0x7061c8 ; VA=00675108
c3_at 0x40f0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067510D
c3_at 0x40f2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067510F
c3_at 0x40f4, 2, je short 0x675145 ; VA=00675111
c3_at 0x40f6, 3, mov edx, dword [byte ebp + 0xc] ; VA=00675113
c3_at 0x40f9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00675116
c3_at 0x40fb, 2, mov ecx, dword [eax] ; VA=00675118
c3_at 0x40fd, 6, call dword [dword ecx + 0xb0] ; VA=0067511A
c3_at 0x4103, 3, mov edx, dword [byte ebp + 0x10] ; VA=00675120
c3_at 0x4106, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00675123
c3_at 0x4108, 2, mov ecx, dword [eax] ; VA=00675125
c3_at 0x410a, 6, call dword [dword ecx + 0xb4] ; VA=00675127
c3_at 0x4110, 6, mov eax, dword [dword ebx + 0xa8] ; VA=0067512D
c3_at 0x4116, 6, mov dword [dword ebx + 0xa0], eax ; VA=00675133
c3_at 0x411c, 6, mov eax, dword [dword ebx + 0xac] ; VA=00675139
c3_at 0x4122, 6, mov dword [dword ebx + 0xa4], eax ; VA=0067513F
c3_at 0x4128, 1, pop ebx ; VA=00675145
c3_at 0x4129, 1, pop ebp ; VA=00675146
c3_at 0x412a, 3, ret 0xc ; VA=00675147
opaque 0x412d, 0x27454a, 0x2
c3_at 0x412f, 1, push ebp ; VA=0067514C
c3_at 0x4130, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067514D
c3_at 0x4132, 5, call near 0x705944 ; VA=0067514F
c3_at 0x4137, 3, mov edx, dword [byte ebp + 8] ; VA=00675154
c3_at 0x413a, 5, call near 0x7061c8 ; VA=00675157
c3_at 0x413f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067515C
c3_at 0x4141, 2, je short 0x675184 ; VA=0067515E
c3_at 0x4143, 3, mov edx, dword [byte ebp + 0xc] ; VA=00675160
c3_at 0x4146, 6, mov dword [dword eax + 0xb8], edx ; VA=00675163
c3_at 0x414c, 3, mov edx, dword [byte ebp + 0x10] ; VA=00675169
c3_at 0x414f, 6, mov dword [dword eax + 0xbc], edx ; VA=0067516C
c3_at 0x4155, 3, mov edx, dword [byte ebp + 0x14] ; VA=00675172
c3_at 0x4158, 6, mov dword [dword eax + 0xa0], edx ; VA=00675175
c3_at 0x415e, 3, mov edx, dword [byte ebp + 0x18] ; VA=0067517B
c3_at 0x4161, 6, mov dword [dword eax + 0xa4], edx ; VA=0067517E
c3_at 0x4167, 1, pop ebp ; VA=00675184
c3_at 0x4168, 3, ret 0x14 ; VA=00675185
c3_at 0x416b, 1, push ebp ; VA=00675188
c3_at 0x416c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675189
c3_at 0x416e, 1, push ebx ; VA=0067518B
c3_at 0x416f, 5, call near 0x705944 ; VA=0067518C
c3_at 0x4174, 3, mov edx, dword [byte ebp + 8] ; VA=00675191
c3_at 0x4177, 5, call near 0x7061c8 ; VA=00675194
c3_at 0x417c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00675199
c3_at 0x417e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067519B
c3_at 0x4180, 2, je short 0x6751cb ; VA=0067519D
c3_at 0x4182, 3, mov eax, dword [byte ebp + 0xc] ; VA=0067519F
c3_at 0x4185, 6, mov dword [dword ebx + 0xb8], eax ; VA=006751A2
c3_at 0x418b, 3, mov eax, dword [byte ebp + 0x10] ; VA=006751A8
c3_at 0x418e, 6, mov dword [dword ebx + 0xbc], eax ; VA=006751AB
c3_at 0x4194, 3, mov edx, dword [byte ebp + 0x14] ; VA=006751B1
c3_at 0x4197, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006751B4
c3_at 0x4199, 2, mov ecx, dword [eax] ; VA=006751B6
c3_at 0x419b, 6, call dword [dword ecx + 0xb0] ; VA=006751B8
c3_at 0x41a1, 3, mov edx, dword [byte ebp + 0x18] ; VA=006751BE
c3_at 0x41a4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006751C1
c3_at 0x41a6, 2, mov ecx, dword [eax] ; VA=006751C3
c3_at 0x41a8, 6, call dword [dword ecx + 0xb4] ; VA=006751C5
c3_at 0x41ae, 1, pop ebx ; VA=006751CB
c3_at 0x41af, 1, pop ebp ; VA=006751CC
c3_at 0x41b0, 3, ret 0x14 ; VA=006751CD
c3_at 0x41b3, 1, push ebp ; VA=006751D0
c3_at 0x41b4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006751D1
c3_at 0x41b6, 1, push ebx ; VA=006751D3
c3_at 0x41b7, 5, call near 0x705944 ; VA=006751D4
c3_at 0x41bc, 3, mov edx, dword [byte ebp + 8] ; VA=006751D9
c3_at 0x41bf, 5, call near 0x7061c8 ; VA=006751DC
c3_at 0x41c4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006751E1
c3_at 0x41c6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006751E3
c3_at 0x41c8, 2, je short 0x67522b ; VA=006751E5
c3_at 0x41ca, 3, mov eax, dword [byte ebp + 0xc] ; VA=006751E7
c3_at 0x41cd, 6, mov dword [dword ebx + 0xb8], eax ; VA=006751EA
c3_at 0x41d3, 3, mov eax, dword [byte ebp + 0x10] ; VA=006751F0
c3_at 0x41d6, 6, mov dword [dword ebx + 0xbc], eax ; VA=006751F3
c3_at 0x41dc, 3, mov edx, dword [byte ebp + 0x14] ; VA=006751F9
c3_at 0x41df, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006751FC
c3_at 0x41e1, 2, mov ecx, dword [eax] ; VA=006751FE
c3_at 0x41e3, 6, call dword [dword ecx + 0xb0] ; VA=00675200
c3_at 0x41e9, 3, mov edx, dword [byte ebp + 0x18] ; VA=00675206
c3_at 0x41ec, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00675209
c3_at 0x41ee, 2, mov ecx, dword [eax] ; VA=0067520B
c3_at 0x41f0, 6, call dword [dword ecx + 0xb4] ; VA=0067520D
c3_at 0x41f6, 6, mov eax, dword [dword ebx + 0xa8] ; VA=00675213
c3_at 0x41fc, 6, mov dword [dword ebx + 0xa0], eax ; VA=00675219
c3_at 0x4202, 6, mov eax, dword [dword ebx + 0xac] ; VA=0067521F
c3_at 0x4208, 6, mov dword [dword ebx + 0xa4], eax ; VA=00675225
c3_at 0x420e, 1, pop ebx ; VA=0067522B
c3_at 0x420f, 1, pop ebp ; VA=0067522C
c3_at 0x4210, 3, ret 0x14 ; VA=0067522D
c3_at 0x4213, 1, push ebp ; VA=00675230
c3_at 0x4214, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675231
c3_at 0x4216, 3, add esp, strict byte -0x10 ; VA=00675233
c3_at 0x4219, 5, call near 0x705944 ; VA=00675236
c3_at 0x421e, 3, mov edx, dword [byte ebp + 8] ; VA=0067523B
c3_at 0x4221, 5, call near 0x7061c8 ; VA=0067523E
c3_at 0x4226, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00675243
c3_at 0x4228, 2, je short 0x675251 ; VA=00675245
c3_at 0x422a, 3, lea edx, [byte ebp - 0x10] ; VA=00675247
c3_at 0x422d, 5, call near 0x86973c ; VA=0067524A
c3_at 0x4232, 2, jmp short 0x675262 ; VA=0067524F
c3_at 0x4234, 2, push strict byte 0 ; VA=00675251
c3_at 0x4236, 3, lea eax, [byte ebp - 0x10] ; VA=00675253
c3_at 0x4239, 1, push eax ; VA=00675256
c3_at 0x423a, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=00675257
c3_at 0x423c, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00675259
c3_at 0x423e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067525B
c3_at 0x4240, 5, call near 0x4236a8 ; VA=0067525D
c3_at 0x4245, 3, mov edx, dword [byte ebp + 0xc] ; VA=00675262
c3_at 0x4248, 3, mov eax, dword [byte ebp - 0x10] ; VA=00675265
c3_at 0x424b, 2, mov dword [edx], eax ; VA=00675268
c3_at 0x424d, 3, mov ecx, dword [byte ebp + 0x10] ; VA=0067526A
c3_at 0x4250, 3, mov edx, dword [byte ebp - 0xc] ; VA=0067526D
c3_at 0x4253, 2, mov dword [ecx], edx ; VA=00675270
c3_at 0x4255, 3, mov ecx, dword [byte ebp - 8] ; VA=00675272
c3_at 0x4258, 2, c3rr 0x2b, ecx, eax ; sub ecx, eax ; VA=00675275
c3_at 0x425a, 3, mov eax, dword [byte ebp + 0x14] ; VA=00675277
c3_at 0x425d, 2, mov dword [eax], ecx ; VA=0067527A
c3_at 0x425f, 3, sub edx, dword [byte ebp - 4] ; VA=0067527C
c3_at 0x4262, 3, mov eax, dword [byte ebp + 0x18] ; VA=0067527F
c3_at 0x4265, 2, mov dword [eax], edx ; VA=00675282
c3_at 0x4267, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00675284
c3_at 0x4269, 1, pop ebp ; VA=00675286
c3_at 0x426a, 3, ret 0x14 ; VA=00675287
opaque 0x426d, 0x27468a, 0x2
c3_at 0x426f, 1, push ebp ; VA=0067528C
c3_at 0x4270, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067528D
c3_at 0x4272, 3, add esp, strict byte -0x10 ; VA=0067528F
c3_at 0x4275, 5, call near 0x705944 ; VA=00675292
c3_at 0x427a, 3, mov edx, dword [byte ebp + 8] ; VA=00675297
c3_at 0x427d, 5, call near 0x7061c8 ; VA=0067529A
c3_at 0x4282, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067529F
c3_at 0x4284, 2, je short 0x6752ad ; VA=006752A1
c3_at 0x4286, 3, lea edx, [byte ebp - 0x10] ; VA=006752A3
c3_at 0x4289, 5, call near 0x869804 ; VA=006752A6
c3_at 0x428e, 2, jmp short 0x6752be ; VA=006752AB
c3_at 0x4290, 2, push strict byte 0 ; VA=006752AD
c3_at 0x4292, 3, lea eax, [byte ebp - 0x10] ; VA=006752AF
c3_at 0x4295, 1, push eax ; VA=006752B2
c3_at 0x4296, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006752B3
c3_at 0x4298, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006752B5
c3_at 0x429a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006752B7
c3_at 0x429c, 5, call near 0x4236a8 ; VA=006752B9
c3_at 0x42a1, 3, mov edx, dword [byte ebp + 0xc] ; VA=006752BE
c3_at 0x42a4, 3, mov eax, dword [byte ebp - 0x10] ; VA=006752C1
c3_at 0x42a7, 2, mov dword [edx], eax ; VA=006752C4
c3_at 0x42a9, 3, mov ecx, dword [byte ebp + 0x10] ; VA=006752C6
c3_at 0x42ac, 3, mov edx, dword [byte ebp - 0xc] ; VA=006752C9
c3_at 0x42af, 2, mov dword [ecx], edx ; VA=006752CC
c3_at 0x42b1, 3, mov ecx, dword [byte ebp - 8] ; VA=006752CE
c3_at 0x42b4, 2, c3rr 0x2b, ecx, eax ; sub ecx, eax ; VA=006752D1
c3_at 0x42b6, 3, mov eax, dword [byte ebp + 0x14] ; VA=006752D3
c3_at 0x42b9, 2, mov dword [eax], ecx ; VA=006752D6
c3_at 0x42bb, 3, mov eax, dword [byte ebp - 4] ; VA=006752D8
c3_at 0x42be, 2, c3rr 0x2b, eax, edx ; sub eax, edx ; VA=006752DB
c3_at 0x42c0, 3, mov edx, dword [byte ebp + 0x18] ; VA=006752DD
c3_at 0x42c3, 2, mov dword [edx], eax ; VA=006752E0
c3_at 0x42c5, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006752E2
c3_at 0x42c7, 1, pop ebp ; VA=006752E4
c3_at 0x42c8, 3, ret 0x14 ; VA=006752E5
c3_at 0x42cb, 1, push ebp ; VA=006752E8
c3_at 0x42cc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006752E9
c3_at 0x42ce, 1, push ebx ; VA=006752EB
c3_at 0x42cf, 5, call near 0x705944 ; VA=006752EC
c3_at 0x42d4, 3, mov edx, dword [byte ebp + 8] ; VA=006752F1
c3_at 0x42d7, 5, call near 0x7061c8 ; VA=006752F4
c3_at 0x42dc, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006752F9
c3_at 0x42de, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006752FB
c3_at 0x42e0, 2, je short 0x675324 ; VA=006752FD
c3_at 0x42e2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006752FF
c3_at 0x42e4, 6, mov edx, dword [dword 0x867804] ; VA=00675301
c3_at 0x42ea, 5, call near 0x40470c ; VA=00675307
c3_at 0x42ef, 2, c3rr 0x84, al, al ; test al, al ; VA=0067530C
c3_at 0x42f1, 2, je short 0x675324 ; VA=0067530E
c3_at 0x42f3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00675310
c3_at 0x42f5, 3, mov edx, dword [byte ebp + 0xc] ; VA=00675312
c3_at 0x42f8, 6, mov dword [dword eax + 0x254], edx ; VA=00675315
c3_at 0x42fe, 3, mov edx, dword [byte ebp + 0x10] ; VA=0067531B
c3_at 0x4301, 6, mov dword [dword eax + 0x258], edx ; VA=0067531E
c3_at 0x4307, 1, pop ebx ; VA=00675324
c3_at 0x4308, 1, pop ebp ; VA=00675325
c3_at 0x4309, 3, ret 0xc ; VA=00675326
opaque 0x430c, 0x274729, 0x3
c3_at 0x430f, 1, push ebp ; VA=0067532C
c3_at 0x4310, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067532D
c3_at 0x4312, 1, push ebx ; VA=0067532F
c3_at 0x4313, 5, call near 0x705944 ; VA=00675330
c3_at 0x4318, 3, mov edx, dword [byte ebp + 8] ; VA=00675335
c3_at 0x431b, 5, call near 0x7061c8 ; VA=00675338
c3_at 0x4320, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067533D
c3_at 0x4322, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067533F
c3_at 0x4324, 2, je short 0x67536c ; VA=00675341
c3_at 0x4326, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00675343
c3_at 0x4328, 6, mov edx, dword [dword 0x867804] ; VA=00675345
c3_at 0x432e, 5, call near 0x40470c ; VA=0067534B
c3_at 0x4333, 2, c3rr 0x84, al, al ; test al, al ; VA=00675350
c3_at 0x4335, 2, je short 0x67536c ; VA=00675352
c3_at 0x4337, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00675354
c3_at 0x4339, 6, mov edx, dword [dword eax + 0x254] ; VA=00675356
c3_at 0x433f, 3, mov ecx, dword [byte ebp + 0xc] ; VA=0067535C
c3_at 0x4342, 2, mov dword [ecx], edx ; VA=0067535F
c3_at 0x4344, 6, mov eax, dword [dword eax + 0x258] ; VA=00675361
c3_at 0x434a, 3, mov edx, dword [byte ebp + 0x10] ; VA=00675367
c3_at 0x434d, 2, mov dword [edx], eax ; VA=0067536A
c3_at 0x434f, 1, pop ebx ; VA=0067536C
c3_at 0x4350, 1, pop ebp ; VA=0067536D
c3_at 0x4351, 3, ret 0xc ; VA=0067536E
opaque 0x4354, 0x274771, 0x3
c3_at 0x4357, 5, call near 0x705944 ; VA=00675374
c3_at 0x435c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00675379
c3_at 0x435f, 3, mov eax, dword [byte eax + 0x68] ; VA=0067537C
c3_at 0x4362, 7, test byte [dword eax + 0x114], strict byte 8 ; VA=0067537F
c3_at 0x4369, 2, je short 0x67538b ; VA=00675386
c3_at 0x436b, 2, mov al, strict byte 1 ; VA=00675388
c3_at 0x436d, 1, ret ; VA=0067538A
c3_at 0x436e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067538B
c3_at 0x4370, 1, ret ; VA=0067538D
opaque 0x4371, 0x27478e, 0x2
c3_at 0x4373, 5, call near 0x705944 ; VA=00675390
c3_at 0x4378, 3, mov eax, dword [byte eax + 0x4c] ; VA=00675395
c3_at 0x437b, 3, mov eax, dword [byte eax + 0x68] ; VA=00675398
c3_at 0x437e, 7, test byte [dword eax + 0x114], strict byte 0x10 ; VA=0067539B
c3_at 0x4385, 2, je short 0x6753a7 ; VA=006753A2
c3_at 0x4387, 2, mov al, strict byte 1 ; VA=006753A4
c3_at 0x4389, 1, ret ; VA=006753A6
c3_at 0x438a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006753A7
c3_at 0x438c, 1, ret ; VA=006753A9
opaque 0x438d, 0x2747aa, 0x2
c3_at 0x438f, 5, call near 0x705944 ; VA=006753AC
c3_at 0x4394, 3, mov eax, dword [byte eax + 0x4c] ; VA=006753B1
c3_at 0x4397, 3, mov eax, dword [byte eax + 0x68] ; VA=006753B4
c3_at 0x439a, 7, test byte [dword eax + 0x114], strict byte 0x20 ; VA=006753B7
c3_at 0x43a1, 2, je short 0x6753c3 ; VA=006753BE
c3_at 0x43a3, 2, mov al, strict byte 1 ; VA=006753C0
c3_at 0x43a5, 1, ret ; VA=006753C2
c3_at 0x43a6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006753C3
c3_at 0x43a8, 1, ret ; VA=006753C5
opaque 0x43a9, 0x2747c6, 0x2
c3_at 0x43ab, 5, call near 0x705944 ; VA=006753C8
c3_at 0x43b0, 3, mov eax, dword [byte eax + 0x4c] ; VA=006753CD
c3_at 0x43b3, 3, mov eax, dword [byte eax + 0x68] ; VA=006753D0
c3_at 0x43b6, 7, test byte [dword eax + 0x114], strict byte 0x40 ; VA=006753D3
c3_at 0x43bd, 2, je short 0x6753df ; VA=006753DA
c3_at 0x43bf, 2, mov al, strict byte 1 ; VA=006753DC
c3_at 0x43c1, 1, ret ; VA=006753DE
c3_at 0x43c2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006753DF
c3_at 0x43c4, 1, ret ; VA=006753E1
opaque 0x43c5, 0x2747e2, 0x2
c3_at 0x43c7, 5, call near 0x705944 ; VA=006753E4
c3_at 0x43cc, 3, mov eax, dword [byte eax + 0x4c] ; VA=006753E9
c3_at 0x43cf, 3, mov eax, dword [byte eax + 0x68] ; VA=006753EC
c3_at 0x43d2, 7, test byte [dword eax + 0x114], strict byte 1 ; VA=006753EF
c3_at 0x43d9, 2, je short 0x6753fb ; VA=006753F6
c3_at 0x43db, 2, mov al, strict byte 1 ; VA=006753F8
c3_at 0x43dd, 1, ret ; VA=006753FA
c3_at 0x43de, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006753FB
c3_at 0x43e0, 1, ret ; VA=006753FD
opaque 0x43e1, 0x2747fe, 0x2
c3_at 0x43e3, 5, call near 0x705944 ; VA=00675400
c3_at 0x43e8, 3, mov eax, dword [byte eax + 0x4c] ; VA=00675405
c3_at 0x43eb, 3, mov eax, dword [byte eax + 0x68] ; VA=00675408
c3_at 0x43ee, 7, test byte [dword eax + 0x114], strict byte 2 ; VA=0067540B
c3_at 0x43f5, 2, je short 0x675417 ; VA=00675412
c3_at 0x43f7, 2, mov al, strict byte 1 ; VA=00675414
c3_at 0x43f9, 1, ret ; VA=00675416
c3_at 0x43fa, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00675417
c3_at 0x43fc, 1, ret ; VA=00675419
opaque 0x43fd, 0x27481a, 0x2
c3_at 0x43ff, 5, call near 0x705944 ; VA=0067541C
c3_at 0x4404, 3, mov eax, dword [byte eax + 0x4c] ; VA=00675421
c3_at 0x4407, 3, mov eax, dword [byte eax + 0x68] ; VA=00675424
c3_at 0x440a, 7, test byte [dword eax + 0x114], strict byte 4 ; VA=00675427
c3_at 0x4411, 2, je short 0x675433 ; VA=0067542E
c3_at 0x4413, 2, mov al, strict byte 1 ; VA=00675430
c3_at 0x4415, 1, ret ; VA=00675432
c3_at 0x4416, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00675433
c3_at 0x4418, 1, ret ; VA=00675435
opaque 0x4419, 0x274836, 0x2
c3_at 0x441b, 1, push ebp ; VA=00675438
c3_at 0x441c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675439
c3_at 0x441e, 4, mov dx, word [byte ebp + 8] ; VA=0067543B
c3_at 0x4422, 5, mov eax, dword [dword 0x5a2184] ; VA=0067543F
c3_at 0x4427, 5, call near 0x5a22a4 ; VA=00675444
c3_at 0x442c, 1, pop ebp ; VA=00675449
c3_at 0x442d, 3, ret 4 ; VA=0067544A
opaque 0x4430, 0x27484d, 0x3
c3_at 0x4433, 1, push ebp ; VA=00675450
c3_at 0x4434, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675451
c3_at 0x4436, 4, mov dx, word [byte ebp + 8] ; VA=00675453
c3_at 0x443a, 5, mov eax, dword [dword 0x5a2184] ; VA=00675457
c3_at 0x443f, 5, call near 0x5a2374 ; VA=0067545C
c3_at 0x4444, 3, movzx eax, ax ; VA=00675461
c3_at 0x4447, 1, pop ebp ; VA=00675464
c3_at 0x4448, 3, ret 4 ; VA=00675465
c3_at 0x444b, 1, push ebp ; VA=00675468
c3_at 0x444c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675469
c3_at 0x444e, 3, mov eax, dword [byte ebp + 8] ; VA=0067546B
c3_at 0x4451, 1, push eax ; VA=0067546E
c3_at 0x4452, 5, call near 0x675484 ; VA=0067546F
c3_at 0x4457, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00675474
c3_at 0x4459, 5, mov eax, dword [dword 0x5a2184] ; VA=00675476
c3_at 0x445e, 5, call near 0x5a22a4 ; VA=0067547B
c3_at 0x4463, 1, pop ebp ; VA=00675480
c3_at 0x4464, 3, ret 4 ; VA=00675481
c3_at 0x4467, 1, push ebp ; VA=00675484
c3_at 0x4468, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675485
c3_at 0x446a, 3, mov edx, dword [byte ebp + 8] ; VA=00675487
c3_at 0x446d, 5, mov eax, dword [dword 0x5a2184] ; VA=0067548A
c3_at 0x4472, 5, call near 0x5a2340 ; VA=0067548F
c3_at 0x4477, 3, movzx eax, ax ; VA=00675494
c3_at 0x447a, 1, pop ebp ; VA=00675497
c3_at 0x447b, 3, ret 4 ; VA=00675498
opaque 0x447e, 0x27489b, 0x1
c3_at 0x447f, 1, push ebp ; VA=0067549C
c3_at 0x4480, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067549D
c3_at 0x4482, 3, mov ecx, dword [byte ebp + 8] ; VA=0067549F
c3_at 0x4485, 4, mov dx, word [byte ebp + 0xc] ; VA=006754A2
c3_at 0x4489, 5, mov eax, dword [dword 0x5a2184] ; VA=006754A6
c3_at 0x448e, 5, call near 0x5a2544 ; VA=006754AB
c3_at 0x4493, 1, pop ebp ; VA=006754B0
c3_at 0x4494, 3, ret 8 ; VA=006754B1
c3_at 0x4497, 5, mov eax, dword [dword 0x5a2184] ; VA=006754B4
c3_at 0x449c, 5, call near 0x5a23b4 ; VA=006754B9
c3_at 0x44a1, 1, ret ; VA=006754BE
opaque 0x44a2, 0x2748bf, 0x1
c3_at 0x44a3, 5, mov eax, dword [dword 0x5a2184] ; VA=006754C0
c3_at 0x44a8, 5, call near 0x5a23cc ; VA=006754C5
c3_at 0x44ad, 1, ret ; VA=006754CA
opaque 0x44ae, 0x2748cb, 0x1
c3_at 0x44af, 5, call near 0x705944 ; VA=006754CC
c3_at 0x44b4, 3, mov eax, dword [byte eax + 0x4c] ; VA=006754D1
c3_at 0x44b7, 5, call near 0x710248 ; VA=006754D4
c3_at 0x44bc, 5, call near 0x7704c8 ; VA=006754D9
c3_at 0x44c1, 1, ret ; VA=006754DE
opaque 0x44c2, 0x2748df, 0x1
c3_at 0x44c3, 1, push ebp ; VA=006754E0
c3_at 0x44c4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006754E1
c3_at 0x44c6, 1, push ebx ; VA=006754E3
c3_at 0x44c7, 1, push esi ; VA=006754E4
c3_at 0x44c8, 5, call near 0x705944 ; VA=006754E5
c3_at 0x44cd, 3, mov edx, dword [byte ebp + 8] ; VA=006754EA
c3_at 0x44d0, 5, call near 0x7061c8 ; VA=006754ED
c3_at 0x44d5, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006754F2
c3_at 0x44d7, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006754F4
c3_at 0x44d9, 2, je short 0x67553c ; VA=006754F6
c3_at 0x44db, 5, call near 0x705944 ; VA=006754F8
c3_at 0x44e0, 3, mov eax, dword [byte eax + 0x4c] ; VA=006754FD
c3_at 0x44e3, 3, mov eax, dword [byte eax + 0x50] ; VA=00675500
c3_at 0x44e6, 6, mov eax, dword [dword eax + 0xf0] ; VA=00675503
c3_at 0x44ec, 3, mov edx, dword [byte ebp + 0xc] ; VA=00675509
c3_at 0x44ef, 5, call near 0x5a6908 ; VA=0067550C
c3_at 0x44f4, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00675511
c3_at 0x44f6, 2, je short 0x67551a ; VA=00675513
c3_at 0x44f8, 3, mov esi, dword [byte eax + 0xc] ; VA=00675515
c3_at 0x44fb, 2, jmp short 0x67551c ; VA=00675518
c3_at 0x44fd, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=0067551A
c3_at 0x44ff, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067551C
c3_at 0x4501, 6, mov edx, dword [dword 0x57d4ec] ; VA=0067551E
c3_at 0x4507, 5, call near 0x40470c ; VA=00675524
c3_at 0x450c, 2, c3rr 0x84, al, al ; test al, al ; VA=00675529
c3_at 0x450e, 2, je short 0x675536 ; VA=0067552B
c3_at 0x4510, 6, mov eax, dword [dword ebx + 0x27c] ; VA=0067552D
c3_at 0x4516, 3, mov dword [byte eax + 0x1c], esi ; VA=00675533
c3_at 0x4519, 6, mov dword [dword ebx + 0xb0], esi ; VA=00675536
c3_at 0x451f, 1, pop esi ; VA=0067553C
c3_at 0x4520, 1, pop ebx ; VA=0067553D
c3_at 0x4521, 1, pop ebp ; VA=0067553E
c3_at 0x4522, 3, ret 8 ; VA=0067553F
opaque 0x4525, 0x274942, 0x2
c3_at 0x4527, 1, push ebp ; VA=00675544
c3_at 0x4528, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675545
c3_at 0x452a, 5, call near 0x705944 ; VA=00675547
c3_at 0x452f, 3, mov edx, dword [byte ebp + 8] ; VA=0067554C
c3_at 0x4532, 5, call near 0x7061c8 ; VA=0067554F
c3_at 0x4537, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00675554
c3_at 0x4539, 2, je short 0x675561 ; VA=00675556
c3_at 0x453b, 3, mov edx, dword [byte ebp + 0xc] ; VA=00675558
c3_at 0x453e, 6, mov dword [dword eax + 0xb0], edx ; VA=0067555B
c3_at 0x4544, 1, pop ebp ; VA=00675561
c3_at 0x4545, 3, ret 8 ; VA=00675562
opaque 0x4548, 0x274965, 0x3
c3_at 0x454b, 1, push ebp ; VA=00675568
c3_at 0x454c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675569
c3_at 0x454e, 1, push ebx ; VA=0067556B
c3_at 0x454f, 1, push esi ; VA=0067556C
c3_at 0x4550, 3, mov esi, dword [byte ebp + 8] ; VA=0067556D
c3_at 0x4553, 5, call near 0x705944 ; VA=00675570
c3_at 0x4558, 3, mov edx, dword [byte ebp + 0xc] ; VA=00675575
c3_at 0x455b, 5, call near 0x7061c8 ; VA=00675578
c3_at 0x4560, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067557D
c3_at 0x4562, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067557F
c3_at 0x4564, 2, je short 0x6755bf ; VA=00675581
c3_at 0x4566, 5, call near 0x705944 ; VA=00675583
c3_at 0x456b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00675588
c3_at 0x456e, 3, mov eax, dword [byte eax + 0x50] ; VA=0067558B
c3_at 0x4571, 6, mov eax, dword [dword eax + 0xf0] ; VA=0067558E
c3_at 0x4577, 6, mov edx, dword [dword ebx + 0xb0] ; VA=00675594
c3_at 0x457d, 5, call near 0x5a68c0 ; VA=0067559A
c3_at 0x4582, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067559F
c3_at 0x4584, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006755A1
c3_at 0x4586, 2, je short 0x6755b1 ; VA=006755A3
c3_at 0x4588, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006755A5
c3_at 0x458a, 3, mov edx, dword [byte ebx + 0x10] ; VA=006755A7
c3_at 0x458d, 5, call near 0x405454 ; VA=006755AA
c3_at 0x4592, 2, jmp short 0x6755cb ; VA=006755AF
c3_at 0x4594, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006755B1
c3_at 0x4596, 5, mov edx, strict dword 0x6755dc ; VA=006755B3
c3_at 0x459b, 5, call near 0x405454 ; VA=006755B8
c3_at 0x45a0, 2, jmp short 0x6755cb ; VA=006755BD
c3_at 0x45a2, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006755BF
c3_at 0x45a4, 5, mov edx, strict dword 0x6755dc ; VA=006755C1
c3_at 0x45a9, 5, call near 0x405454 ; VA=006755C6
c3_at 0x45ae, 1, pop esi ; VA=006755CB
c3_at 0x45af, 1, pop ebx ; VA=006755CC
c3_at 0x45b0, 1, pop ebp ; VA=006755CD
c3_at 0x45b1, 3, ret 8 ; VA=006755CE
opaque 0x45b4, 0x2749d1, 0x15
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00675568 before GetGUIElementCursorByIndex
c3_at 0x45cb, 1, push ebp ; VA=006755E8
c3_at 0x45cc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006755E9
c3_at 0x45ce, 5, call near 0x705944 ; VA=006755EB
c3_at 0x45d3, 3, mov edx, dword [byte ebp + 8] ; VA=006755F0
c3_at 0x45d6, 5, call near 0x7061c8 ; VA=006755F3
c3_at 0x45db, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006755F8
c3_at 0x45dd, 2, je short 0x675604 ; VA=006755FA
c3_at 0x45df, 6, mov eax, dword [dword eax + 0xb0] ; VA=006755FC
c3_at 0x45e5, 2, jmp short 0x675606 ; VA=00675602
c3_at 0x45e7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00675604
c3_at 0x45e9, 1, pop ebp ; VA=00675606
c3_at 0x45ea, 3, ret 4 ; VA=00675607
opaque 0x45ed, 0x274a0a, 0x2
c3_at 0x45ef, 1, push ebp ; VA=0067560C
c3_at 0x45f0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067560D
c3_at 0x45f2, 1, push ebx ; VA=0067560F
c3_at 0x45f3, 5, call near 0x705944 ; VA=00675610
c3_at 0x45f8, 3, mov eax, dword [byte eax + 0x4c] ; VA=00675615
c3_at 0x45fb, 3, mov eax, dword [byte eax + 0x50] ; VA=00675618
c3_at 0x45fe, 6, mov eax, dword [dword eax + 0xf0] ; VA=0067561B
c3_at 0x4604, 3, mov edx, dword [byte ebp + 8] ; VA=00675621
c3_at 0x4607, 5, call near 0x5a6908 ; VA=00675624
c3_at 0x460c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00675629
c3_at 0x460e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067562B
c3_at 0x4610, 2, je short 0x675647 ; VA=0067562D
c3_at 0x4612, 5, call near 0x705944 ; VA=0067562F
c3_at 0x4617, 3, mov eax, dword [byte eax + 0x4c] ; VA=00675634
c3_at 0x461a, 5, call near 0x710248 ; VA=00675637
c3_at 0x461f, 3, mov edx, dword [byte ebx + 0xc] ; VA=0067563C
c3_at 0x4622, 6, mov dword [dword eax + 0xb0], edx ; VA=0067563F
c3_at 0x4628, 2, jmp short 0x67565c ; VA=00675645
c3_at 0x462a, 5, call near 0x705944 ; VA=00675647
c3_at 0x462f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067564C
c3_at 0x4632, 5, call near 0x710248 ; VA=0067564F
c3_at 0x4637, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00675654
c3_at 0x4639, 6, mov dword [dword eax + 0xb0], edx ; VA=00675656
c3_at 0x463f, 1, pop ebx ; VA=0067565C
c3_at 0x4640, 1, pop ebp ; VA=0067565D
c3_at 0x4641, 3, ret 4 ; VA=0067565E
opaque 0x4644, 0x274a61, 0x3
c3_at 0x4647, 1, push ebp ; VA=00675664
c3_at 0x4648, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675665
c3_at 0x464a, 5, call near 0x705944 ; VA=00675667
c3_at 0x464f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067566C
c3_at 0x4652, 5, call near 0x710248 ; VA=0067566F
c3_at 0x4657, 3, mov edx, dword [byte ebp + 8] ; VA=00675674
c3_at 0x465a, 6, mov dword [dword eax + 0xb0], edx ; VA=00675677
c3_at 0x4660, 1, pop ebp ; VA=0067567D
c3_at 0x4661, 3, ret 4 ; VA=0067567E
opaque 0x4664, 0x274a81, 0x3
c3_at 0x4667, 1, push ebp ; VA=00675684
c3_at 0x4668, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675685
c3_at 0x466a, 1, push ebx ; VA=00675687
c3_at 0x466b, 1, push esi ; VA=00675688
c3_at 0x466c, 3, mov esi, dword [byte ebp + 8] ; VA=00675689
c3_at 0x466f, 5, call near 0x705944 ; VA=0067568C
c3_at 0x4674, 3, mov eax, dword [byte eax + 0x4c] ; VA=00675691
c3_at 0x4677, 5, call near 0x710248 ; VA=00675694
c3_at 0x467c, 6, mov eax, dword [dword eax + 0xb0] ; VA=00675699
c3_at 0x4682, 1, push eax ; VA=0067569F
c3_at 0x4683, 5, call near 0x705944 ; VA=006756A0
c3_at 0x4688, 3, mov eax, dword [byte eax + 0x4c] ; VA=006756A5
c3_at 0x468b, 3, mov eax, dword [byte eax + 0x50] ; VA=006756A8
c3_at 0x468e, 6, mov eax, dword [dword eax + 0xf0] ; VA=006756AB
c3_at 0x4694, 1, pop edx ; VA=006756B1
c3_at 0x4695, 5, call near 0x5a68c0 ; VA=006756B2
c3_at 0x469a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006756B7
c3_at 0x469c, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006756B9
c3_at 0x469e, 2, je short 0x6756c9 ; VA=006756BB
c3_at 0x46a0, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006756BD
c3_at 0x46a2, 3, mov edx, dword [byte ebx + 0x10] ; VA=006756BF
c3_at 0x46a5, 5, call near 0x405454 ; VA=006756C2
c3_at 0x46aa, 2, jmp short 0x6756d5 ; VA=006756C7
c3_at 0x46ac, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006756C9
c3_at 0x46ae, 5, mov edx, strict dword 0x6756e4 ; VA=006756CB
c3_at 0x46b3, 5, call near 0x405454 ; VA=006756D0
c3_at 0x46b8, 1, pop esi ; VA=006756D5
c3_at 0x46b9, 1, pop ebx ; VA=006756D6
c3_at 0x46ba, 1, pop ebp ; VA=006756D7
c3_at 0x46bb, 3, ret 4 ; VA=006756D8
opaque 0x46be, 0x274adb, 0x13
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00675684 before GetGUICursorByIndex
c3_at 0x46d3, 5, call near 0x705944 ; VA=006756F0
c3_at 0x46d8, 3, mov eax, dword [byte eax + 0x4c] ; VA=006756F5
c3_at 0x46db, 5, call near 0x710248 ; VA=006756F8
c3_at 0x46e0, 6, mov eax, dword [dword eax + 0xb0] ; VA=006756FD
c3_at 0x46e6, 1, ret ; VA=00675703
c3_at 0x46e7, 1, push ebp ; VA=00675704
c3_at 0x46e8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675705
c3_at 0x46ea, 1, push ebx ; VA=00675707
c3_at 0x46eb, 5, call near 0x705944 ; VA=00675708
c3_at 0x46f0, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067570D
c3_at 0x46f3, 3, mov eax, dword [byte eax + 0x50] ; VA=00675710
c3_at 0x46f6, 6, mov eax, dword [dword eax + 0xf0] ; VA=00675713
c3_at 0x46fc, 3, mov edx, dword [byte ebp + 8] ; VA=00675719
c3_at 0x46ff, 5, call near 0x5a6908 ; VA=0067571C
c3_at 0x4704, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00675721
c3_at 0x4706, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00675723
c3_at 0x4708, 2, je short 0x67573f ; VA=00675725
c3_at 0x470a, 5, call near 0x705944 ; VA=00675727
c3_at 0x470f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067572C
c3_at 0x4712, 5, call near 0x710248 ; VA=0067572F
c3_at 0x4717, 3, mov edx, dword [byte ebx + 0xc] ; VA=00675734
c3_at 0x471a, 6, mov dword [dword eax + 0xb0], edx ; VA=00675737
c3_at 0x4720, 2, jmp short 0x675754 ; VA=0067573D
c3_at 0x4722, 5, call near 0x705944 ; VA=0067573F
c3_at 0x4727, 3, mov eax, dword [byte eax + 0x4c] ; VA=00675744
c3_at 0x472a, 5, call near 0x710248 ; VA=00675747
c3_at 0x472f, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0067574C
c3_at 0x4731, 6, mov dword [dword eax + 0xb0], edx ; VA=0067574E
c3_at 0x4737, 5, call near 0x705944 ; VA=00675754
c3_at 0x473c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00675759
c3_at 0x473f, 5, call near 0x710248 ; VA=0067575C
c3_at 0x4744, 6, mov eax, dword [dword eax + 0xb0] ; VA=00675761
c3_at 0x474a, 1, push eax ; VA=00675767
c3_at 0x474b, 5, call near 0x705944 ; VA=00675768
c3_at 0x4750, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067576D
c3_at 0x4753, 5, call near 0x7174b4 ; VA=00675770
c3_at 0x4758, 1, pop edx ; VA=00675775
c3_at 0x4759, 5, call near 0x5a6b60 ; VA=00675776
c3_at 0x475e, 1, pop ebx ; VA=0067577B
c3_at 0x475f, 1, pop ebp ; VA=0067577C
c3_at 0x4760, 3, ret 4 ; VA=0067577D
c3_at 0x4763, 1, push ebp ; VA=00675780
c3_at 0x4764, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675781
c3_at 0x4766, 1, push ebx ; VA=00675783
c3_at 0x4767, 3, mov ebx, dword [byte ebp + 8] ; VA=00675784
c3_at 0x476a, 5, call near 0x705944 ; VA=00675787
c3_at 0x476f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067578C
c3_at 0x4772, 5, call near 0x710248 ; VA=0067578F
c3_at 0x4777, 6, mov dword [dword eax + 0xb0], ebx ; VA=00675794
c3_at 0x477d, 5, call near 0x705944 ; VA=0067579A
c3_at 0x4782, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067579F
c3_at 0x4785, 5, call near 0x7174b4 ; VA=006757A2
c3_at 0x478a, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006757A7
c3_at 0x478c, 5, call near 0x5a6b60 ; VA=006757A9
c3_at 0x4791, 1, pop ebx ; VA=006757AE
c3_at 0x4792, 1, pop ebp ; VA=006757AF
c3_at 0x4793, 3, ret 4 ; VA=006757B0
opaque 0x4796, 0x274bb3, 0x1
c3_at 0x4797, 1, push ebp ; VA=006757B4
c3_at 0x4798, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006757B5
c3_at 0x479a, 1, push ebx ; VA=006757B7
c3_at 0x479b, 1, push esi ; VA=006757B8
c3_at 0x479c, 3, mov esi, dword [byte ebp + 8] ; VA=006757B9
c3_at 0x479f, 5, call near 0x705944 ; VA=006757BC
c3_at 0x47a4, 3, mov eax, dword [byte eax + 0x4c] ; VA=006757C1
c3_at 0x47a7, 5, call near 0x7174b4 ; VA=006757C4
c3_at 0x47ac, 6, mov eax, dword [dword eax + 0x188] ; VA=006757C9
c3_at 0x47b2, 1, push eax ; VA=006757CF
c3_at 0x47b3, 5, call near 0x705944 ; VA=006757D0
c3_at 0x47b8, 3, mov eax, dword [byte eax + 0x4c] ; VA=006757D5
c3_at 0x47bb, 3, mov eax, dword [byte eax + 0x50] ; VA=006757D8
c3_at 0x47be, 6, mov eax, dword [dword eax + 0xf0] ; VA=006757DB
c3_at 0x47c4, 1, pop edx ; VA=006757E1
c3_at 0x47c5, 5, call near 0x5a68c0 ; VA=006757E2
c3_at 0x47ca, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006757E7
c3_at 0x47cc, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006757E9
c3_at 0x47ce, 2, je short 0x6757f9 ; VA=006757EB
c3_at 0x47d0, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006757ED
c3_at 0x47d2, 3, mov edx, dword [byte ebx + 0x10] ; VA=006757EF
c3_at 0x47d5, 5, call near 0x405454 ; VA=006757F2
c3_at 0x47da, 2, jmp short 0x675805 ; VA=006757F7
c3_at 0x47dc, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006757F9
c3_at 0x47de, 5, mov edx, strict dword 0x675814 ; VA=006757FB
c3_at 0x47e3, 5, call near 0x405454 ; VA=00675800
c3_at 0x47e8, 1, pop esi ; VA=00675805
c3_at 0x47e9, 1, pop ebx ; VA=00675806
c3_at 0x47ea, 1, pop ebp ; VA=00675807
c3_at 0x47eb, 3, ret 4 ; VA=00675808
opaque 0x47ee, 0x274c0b, 0x13
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006757B4 before GetGUIDirectCursorByIndex
c3_at 0x4803, 5, call near 0x705944 ; VA=00675820
c3_at 0x4808, 3, mov eax, dword [byte eax + 0x4c] ; VA=00675825
c3_at 0x480b, 5, call near 0x7174b4 ; VA=00675828
c3_at 0x4810, 6, mov eax, dword [dword eax + 0x188] ; VA=0067582D
c3_at 0x4816, 1, ret ; VA=00675833
c3_at 0x4817, 5, call near 0x705944 ; VA=00675834
c3_at 0x481c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00675839
c3_at 0x481f, 5, call near 0x7174b4 ; VA=0067583C
c3_at 0x4824, 5, call near 0x5a6ba0 ; VA=00675841
c3_at 0x4829, 1, ret ; VA=00675846
opaque 0x482a, 0x274c47, 0x1
c3_at 0x482b, 1, push ebp ; VA=00675848
c3_at 0x482c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675849
c3_at 0x482e, 1, pop ebp ; VA=0067584B
c3_at 0x482f, 3, ret 4 ; VA=0067584C
opaque 0x4832, 0x274c4f, 0x1
c3_at 0x4833, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00675850
c3_at 0x4835, 1, ret ; VA=00675852
opaque 0x4836, 0x274c53, 0x1
c3_at 0x4837, 1, push ebp ; VA=00675854
c3_at 0x4838, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675855
c3_at 0x483a, 5, call near 0x705944 ; VA=00675857
c3_at 0x483f, 3, mov edx, dword [byte ebp + 8] ; VA=0067585C
c3_at 0x4842, 5, call near 0x7061c8 ; VA=0067585F
c3_at 0x4847, 1, push eax ; VA=00675864
c3_at 0x4848, 5, call near 0x705944 ; VA=00675865
c3_at 0x484d, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067586A
c3_at 0x4850, 5, call near 0x710248 ; VA=0067586D
c3_at 0x4855, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00675872
c3_at 0x4858, 1, pop edx ; VA=00675875
c3_at 0x4859, 5, call near 0x7708b8 ; VA=00675876
c3_at 0x485e, 1, pop ebp ; VA=0067587B
c3_at 0x485f, 3, ret 8 ; VA=0067587C
opaque 0x4862, 0x274c7f, 0x1
c3_at 0x4863, 1, push ebp ; VA=00675880
c3_at 0x4864, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675881
c3_at 0x4866, 5, call near 0x705944 ; VA=00675883
c3_at 0x486b, 3, mov edx, dword [byte ebp + 0xc] ; VA=00675888
c3_at 0x486e, 5, call near 0x7061c8 ; VA=0067588B
c3_at 0x4873, 1, push eax ; VA=00675890
c3_at 0x4874, 5, call near 0x705944 ; VA=00675891
c3_at 0x4879, 3, mov eax, dword [byte eax + 0x4c] ; VA=00675896
c3_at 0x487c, 5, call near 0x710248 ; VA=00675899
c3_at 0x4881, 3, mov ecx, dword [byte ebp + 8] ; VA=0067589E
c3_at 0x4884, 1, pop edx ; VA=006758A1
c3_at 0x4885, 5, call near 0x7708e8 ; VA=006758A2
c3_at 0x488a, 1, pop ebp ; VA=006758A7
c3_at 0x488b, 3, ret 8 ; VA=006758A8
opaque 0x488e, 0x274cab, 0x1
c3_at 0x488f, 1, push ebp ; VA=006758AC
c3_at 0x4890, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006758AD
c3_at 0x4892, 1, push ebx ; VA=006758AF
c3_at 0x4893, 5, call near 0x705944 ; VA=006758B0
c3_at 0x4898, 3, mov edx, dword [byte ebp + 8] ; VA=006758B5
c3_at 0x489b, 5, call near 0x7061c8 ; VA=006758B8
c3_at 0x48a0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006758BD
c3_at 0x48a2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006758BF
c3_at 0x48a4, 2, je short 0x6758d7 ; VA=006758C1
c3_at 0x48a6, 5, call near 0x705944 ; VA=006758C3
c3_at 0x48ab, 3, mov eax, dword [byte eax + 0x4c] ; VA=006758C8
c3_at 0x48ae, 5, call near 0x710248 ; VA=006758CB
c3_at 0x48b3, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006758D0
c3_at 0x48b5, 5, call near 0x76dacc ; VA=006758D2
c3_at 0x48ba, 1, pop ebx ; VA=006758D7
c3_at 0x48bb, 1, pop ebp ; VA=006758D8
c3_at 0x48bc, 3, ret 4 ; VA=006758D9
c3_at 0x48bf, 1, push ebp ; VA=006758DC
c3_at 0x48c0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006758DD
c3_at 0x48c2, 1, push ebx ; VA=006758DF
c3_at 0x48c3, 1, push esi ; VA=006758E0
c3_at 0x48c4, 3, mov esi, dword [byte ebp + 8] ; VA=006758E1
c3_at 0x48c7, 5, call near 0x705944 ; VA=006758E4
c3_at 0x48cc, 3, mov edx, dword [byte ebp + 0xc] ; VA=006758E9
c3_at 0x48cf, 5, call near 0x7061c8 ; VA=006758EC
c3_at 0x48d4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006758F1
c3_at 0x48d6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006758F3
c3_at 0x48d8, 2, je short 0x675917 ; VA=006758F5
c3_at 0x48da, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006758F7
c3_at 0x48dc, 6, mov edx, dword [dword 0x867434] ; VA=006758F9
c3_at 0x48e2, 5, call near 0x40470c ; VA=006758FF
c3_at 0x48e7, 2, c3rr 0x84, al, al ; test al, al ; VA=00675904
c3_at 0x48e9, 2, je short 0x675917 ; VA=00675906
c3_at 0x48eb, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00675908
c3_at 0x48ed, 6, mov edx, dword [dword ebx + 0x1bc] ; VA=0067590A
c3_at 0x48f3, 5, call near 0x405454 ; VA=00675910
c3_at 0x48f8, 2, jmp short 0x675926 ; VA=00675915
c3_at 0x48fa, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00675917
c3_at 0x48fc, 6, mov edx, dword [dword 0x8fc930] ; VA=00675919
c3_at 0x4902, 2, mov edx, dword [edx] ; VA=0067591F
c3_at 0x4904, 5, call near 0x405454 ; VA=00675921
c3_at 0x4909, 1, pop esi ; VA=00675926
c3_at 0x490a, 1, pop ebx ; VA=00675927
c3_at 0x490b, 1, pop ebp ; VA=00675928
c3_at 0x490c, 3, ret 8 ; VA=00675929
c3_at 0x490f, 1, push ebp ; VA=0067592C
c3_at 0x4910, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067592D
c3_at 0x4912, 1, push ebx ; VA=0067592F
c3_at 0x4913, 1, push esi ; VA=00675930
c3_at 0x4914, 1, push edi ; VA=00675931
c3_at 0x4915, 3, mov esi, dword [byte ebp + 0xc] ; VA=00675932
c3_at 0x4918, 5, call near 0x705944 ; VA=00675935
c3_at 0x491d, 3, mov edx, dword [byte ebp + 8] ; VA=0067593A
c3_at 0x4920, 5, call near 0x7061c8 ; VA=0067593D
c3_at 0x4925, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00675942
c3_at 0x4927, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00675944
c3_at 0x4929, 6, je near 0x6759e6 ; VA=00675946
c3_at 0x492f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067594C
c3_at 0x4931, 6, mov edx, dword [dword 0x867434] ; VA=0067594E
c3_at 0x4937, 5, call near 0x40470c ; VA=00675954
c3_at 0x493c, 2, c3rr 0x84, al, al ; test al, al ; VA=00675959
c3_at 0x493e, 6, je near 0x6759e6 ; VA=0067595B
c3_at 0x4944, 5, call near 0x705944 ; VA=00675961
c3_at 0x4949, 3, mov eax, dword [byte eax + 0x4c] ; VA=00675966
c3_at 0x494c, 5, call near 0x710248 ; VA=00675969
c3_at 0x4951, 6, mov eax, dword [dword eax + 0x26c] ; VA=0067596E
c3_at 0x4957, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00675974
c3_at 0x4959, 5, call near 0x5a4734 ; VA=00675976
c3_at 0x495e, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067597B
c3_at 0x4960, 2, je short 0x67598e ; VA=0067597D
c3_at 0x4962, 3, mov edx, dword [byte eax + 0xc] ; VA=0067597F
c3_at 0x4965, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00675982
c3_at 0x4967, 2, mov ecx, dword [eax] ; VA=00675984
c3_at 0x4969, 6, call dword [dword ecx + 0x138] ; VA=00675986
c3_at 0x496f, 2, jmp short 0x6759d9 ; VA=0067598C
c3_at 0x4971, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0067598E
c3_at 0x4973, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00675990
c3_at 0x4975, 2, mov ecx, dword [eax] ; VA=00675992
c3_at 0x4977, 6, call dword [dword ecx + 0x138] ; VA=00675994
c3_at 0x497d, 5, call near 0x705944 ; VA=0067599A
c3_at 0x4982, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067599F
c3_at 0x4985, 3, mov eax, dword [byte eax + 0x50] ; VA=006759A2
c3_at 0x4988, 6, mov eax, dword [dword eax + 0x100] ; VA=006759A5
c3_at 0x498e, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006759AB
c3_at 0x4990, 5, call near 0x5a566c ; VA=006759AD
c3_at 0x4995, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=006759B2
c3_at 0x4997, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=006759B4
c3_at 0x4999, 2, je short 0x6759cd ; VA=006759B6
c3_at 0x499b, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006759B8
c3_at 0x499d, 5, call near 0x5a4e78 ; VA=006759BA
c3_at 0x49a2, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006759BF
c3_at 0x49a4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006759C1
c3_at 0x49a6, 2, mov ecx, dword [eax] ; VA=006759C3
c3_at 0x49a8, 6, call dword [dword ecx + 0x13c] ; VA=006759C5
c3_at 0x49ae, 2, jmp short 0x6759d9 ; VA=006759CB
c3_at 0x49b0, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006759CD
c3_at 0x49b2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006759CF
c3_at 0x49b4, 2, mov ecx, dword [eax] ; VA=006759D1
c3_at 0x49b6, 6, call dword [dword ecx + 0x13c] ; VA=006759D3
c3_at 0x49bc, 6, lea eax, [dword ebx + 0x1bc] ; VA=006759D9
c3_at 0x49c2, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006759DF
c3_at 0x49c4, 5, call near 0x405454 ; VA=006759E1
c3_at 0x49c9, 1, pop edi ; VA=006759E6
c3_at 0x49ca, 1, pop esi ; VA=006759E7
c3_at 0x49cb, 1, pop ebx ; VA=006759E8
c3_at 0x49cc, 1, pop ebp ; VA=006759E9
c3_at 0x49cd, 3, ret 8 ; VA=006759EA
opaque 0x49d0, 0x274ded, 0x3
c3_at 0x49d3, 1, push ebp ; VA=006759F0
c3_at 0x49d4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006759F1
c3_at 0x49d6, 5, call near 0x705944 ; VA=006759F3
c3_at 0x49db, 3, mov edx, dword [byte ebp + 8] ; VA=006759F8
c3_at 0x49de, 5, call near 0x7061c8 ; VA=006759FB
c3_at 0x49e3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00675A00
c3_at 0x49e5, 2, je short 0x675a13 ; VA=00675A02
c3_at 0x49e7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00675A04
c3_at 0x49e9, 2, je short 0x675a13 ; VA=00675A06
c3_at 0x49eb, 3, mov edx, dword [byte ebp + 0xc] ; VA=00675A08
c3_at 0x49ee, 2, mov ecx, dword [eax] ; VA=00675A0B
c3_at 0x49f0, 6, call dword [dword ecx + 0x140] ; VA=00675A0D
c3_at 0x49f6, 1, pop ebp ; VA=00675A13
c3_at 0x49f7, 3, ret 8 ; VA=00675A14
opaque 0x49fa, 0x274e17, 0x1
c3_at 0x49fb, 1, push ebp ; VA=00675A18
c3_at 0x49fc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675A19
c3_at 0x49fe, 1, push ebx ; VA=00675A1B
c3_at 0x49ff, 1, push esi ; VA=00675A1C
c3_at 0x4a00, 3, mov esi, dword [byte ebp + 8] ; VA=00675A1D
c3_at 0x4a03, 5, call near 0x705944 ; VA=00675A20
c3_at 0x4a08, 3, mov edx, dword [byte ebp + 0xc] ; VA=00675A25
c3_at 0x4a0b, 5, call near 0x7061c8 ; VA=00675A28
c3_at 0x4a10, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00675A2D
c3_at 0x4a12, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00675A2F
c3_at 0x4a14, 2, je short 0x675a46 ; VA=00675A31
c3_at 0x4a16, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00675A33
c3_at 0x4a18, 2, je short 0x675a46 ; VA=00675A35
c3_at 0x4a1a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00675A37
c3_at 0x4a1c, 6, mov edx, dword [dword ebx + 0x1c0] ; VA=00675A39
c3_at 0x4a22, 5, call near 0x405454 ; VA=00675A3F
c3_at 0x4a27, 2, jmp short 0x675a55 ; VA=00675A44
c3_at 0x4a29, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00675A46
c3_at 0x4a2b, 6, mov edx, dword [dword 0x8fc930] ; VA=00675A48
c3_at 0x4a31, 2, mov edx, dword [edx] ; VA=00675A4E
c3_at 0x4a33, 5, call near 0x405454 ; VA=00675A50
c3_at 0x4a38, 1, pop esi ; VA=00675A55
c3_at 0x4a39, 1, pop ebx ; VA=00675A56
c3_at 0x4a3a, 1, pop ebp ; VA=00675A57
c3_at 0x4a3b, 3, ret 8 ; VA=00675A58
opaque 0x4a3e, 0x274e5b, 0x1
c3_at 0x4a3f, 1, push ebp ; VA=00675A5C
c3_at 0x4a40, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675A5D
c3_at 0x4a42, 1, push ebx ; VA=00675A5F
c3_at 0x4a43, 3, mov ebx, dword [byte ebp + 0xc] ; VA=00675A60
c3_at 0x4a46, 5, mov ecx, strict dword 0xff ; VA=00675A63
c3_at 0x4a4b, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00675A68
c3_at 0x4a4d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00675A6A
c3_at 0x4a4f, 5, call near 0x4a6e54 ; VA=00675A6C
c3_at 0x4a54, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00675A71
c3_at 0x4a56, 5, call near 0x705944 ; VA=00675A73
c3_at 0x4a5b, 3, mov edx, dword [byte ebp + 8] ; VA=00675A78
c3_at 0x4a5e, 5, call near 0x7061c8 ; VA=00675A7B
c3_at 0x4a63, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00675A80
c3_at 0x4a65, 2, je short 0x675a99 ; VA=00675A82
c3_at 0x4a67, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00675A84
c3_at 0x4a69, 2, je short 0x675a99 ; VA=00675A86
c3_at 0x4a6b, 6, mov edx, dword [dword 0x8fc6d8] ; VA=00675A88
c3_at 0x4a71, 3, mov edx, dword [edx + ebx*4] ; VA=00675A8E
c3_at 0x4a74, 2, mov ecx, dword [eax] ; VA=00675A91
c3_at 0x4a76, 6, call dword [dword ecx + 0x144] ; VA=00675A93
c3_at 0x4a7c, 1, pop ebx ; VA=00675A99
c3_at 0x4a7d, 1, pop ebp ; VA=00675A9A
c3_at 0x4a7e, 3, ret 8 ; VA=00675A9B
opaque 0x4a81, 0x274e9e, 0x2
c3_at 0x4a83, 1, push ebp ; VA=00675AA0
c3_at 0x4a84, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675AA1
c3_at 0x4a86, 1, push ebx ; VA=00675AA3
c3_at 0x4a87, 1, push esi ; VA=00675AA4
c3_at 0x4a88, 3, mov esi, dword [byte ebp + 0xc] ; VA=00675AA5
c3_at 0x4a8b, 5, mov ecx, strict dword 0xff ; VA=00675AA8
c3_at 0x4a90, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00675AAD
c3_at 0x4a92, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00675AAF
c3_at 0x4a94, 5, call near 0x4a6e54 ; VA=00675AB1
c3_at 0x4a99, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00675AB6
c3_at 0x4a9b, 5, call near 0x705944 ; VA=00675AB8
c3_at 0x4aa0, 3, mov edx, dword [byte ebp + 8] ; VA=00675ABD
c3_at 0x4aa3, 5, call near 0x7061c8 ; VA=00675AC0
c3_at 0x4aa8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00675AC5
c3_at 0x4aaa, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00675AC7
c3_at 0x4aac, 2, je short 0x675ae4 ; VA=00675AC9
c3_at 0x4aae, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00675ACB
c3_at 0x4ab0, 2, je short 0x675ae4 ; VA=00675ACD
c3_at 0x4ab2, 5, mov eax, dword [dword 0x8fc6d8] ; VA=00675ACF
c3_at 0x4ab7, 3, lea eax, [eax + esi*4] ; VA=00675AD4
c3_at 0x4aba, 6, mov edx, dword [dword ebx + 0x1c4] ; VA=00675AD7
c3_at 0x4ac0, 5, call near 0x405b84 ; VA=00675ADD
c3_at 0x4ac5, 2, jmp short 0x675af9 ; VA=00675AE2
c3_at 0x4ac7, 5, mov eax, dword [dword 0x8fc6d8] ; VA=00675AE4
c3_at 0x4acc, 3, lea eax, [eax + esi*4] ; VA=00675AE9
c3_at 0x4acf, 6, mov edx, dword [dword 0x8fc930] ; VA=00675AEC
c3_at 0x4ad5, 2, mov edx, dword [edx] ; VA=00675AF2
c3_at 0x4ad7, 5, call near 0x405cf8 ; VA=00675AF4
c3_at 0x4adc, 1, pop esi ; VA=00675AF9
c3_at 0x4add, 1, pop ebx ; VA=00675AFA
c3_at 0x4ade, 1, pop ebp ; VA=00675AFB
c3_at 0x4adf, 3, ret 8 ; VA=00675AFC
opaque 0x4ae2, 0x274eff, 0x1
c3_at 0x4ae3, 1, push ebp ; VA=00675B00
c3_at 0x4ae4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675B01
c3_at 0x4ae6, 1, push ebx ; VA=00675B03
c3_at 0x4ae7, 1, push esi ; VA=00675B04
c3_at 0x4ae8, 1, push edi ; VA=00675B05
c3_at 0x4ae9, 3, mov edi, dword [byte ebp + 0x14] ; VA=00675B06
c3_at 0x4aec, 3, mov esi, dword [byte ebp + 0x10] ; VA=00675B09
c3_at 0x4aef, 5, call near 0x705944 ; VA=00675B0C
c3_at 0x4af4, 3, mov edx, dword [byte ebp + 8] ; VA=00675B11
c3_at 0x4af7, 5, call near 0x7061c8 ; VA=00675B14
c3_at 0x4afc, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00675B19
c3_at 0x4afe, 2, je short 0x675b33 ; VA=00675B1B
c3_at 0x4b00, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00675B1D
c3_at 0x4b02, 2, je short 0x675b33 ; VA=00675B1F
c3_at 0x4b04, 1, push edi ; VA=00675B21
c3_at 0x4b05, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=00675B22
c3_at 0x4b07, 3, mov edx, dword [byte ebp + 0xc] ; VA=00675B24
c3_at 0x4b0a, 2, mov ebx, dword [eax] ; VA=00675B27
c3_at 0x4b0c, 6, call dword [dword ebx + 0x150] ; VA=00675B29
c3_at 0x4b12, 2, mov al, strict byte 1 ; VA=00675B2F
c3_at 0x4b14, 2, jmp short 0x675b3d ; VA=00675B31
c3_at 0x4b16, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00675B33
c3_at 0x4b18, 2, mov dword [esi], eax ; VA=00675B35
c3_at 0x4b1a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00675B37
c3_at 0x4b1c, 2, mov dword [edi], eax ; VA=00675B39
c3_at 0x4b1e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00675B3B
c3_at 0x4b20, 1, pop edi ; VA=00675B3D
c3_at 0x4b21, 1, pop esi ; VA=00675B3E
c3_at 0x4b22, 1, pop ebx ; VA=00675B3F
c3_at 0x4b23, 1, pop ebp ; VA=00675B40
c3_at 0x4b24, 3, ret 0x10 ; VA=00675B41
c3_at 0x4b27, 1, push ebp ; VA=00675B44
c3_at 0x4b28, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675B45
c3_at 0x4b2a, 2, push strict byte 0 ; VA=00675B47
c3_at 0x4b2c, 1, push ebx ; VA=00675B49
c3_at 0x4b2d, 1, push esi ; VA=00675B4A
c3_at 0x4b2e, 1, push edi ; VA=00675B4B
c3_at 0x4b2f, 3, mov edi, dword [byte ebp + 0x10] ; VA=00675B4C
c3_at 0x4b32, 3, mov esi, dword [byte ebp + 0xc] ; VA=00675B4F
c3_at 0x4b35, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00675B52
c3_at 0x4b37, 1, push ebp ; VA=00675B54
c3_at 0x4b38, 5, push strict dword 0x675bd2 ; VA=00675B55
c3_at 0x4b3d, 3, push dword fs:[eax] ; VA=00675B5A
c3_at 0x4b40, 3, mov dword fs:[eax], esp ; VA=00675B5D
c3_at 0x4b43, 5, call near 0x705944 ; VA=00675B60
c3_at 0x4b48, 3, mov edx, dword [byte ebp + 8] ; VA=00675B65
c3_at 0x4b4b, 5, call near 0x7061c8 ; VA=00675B68
c3_at 0x4b50, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00675B6D
c3_at 0x4b52, 5, mov ecx, strict dword 0xff ; VA=00675B6F
c3_at 0x4b57, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00675B74
c3_at 0x4b59, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00675B76
c3_at 0x4b5b, 5, call near 0x4a6e54 ; VA=00675B78
c3_at 0x4b60, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00675B7D
c3_at 0x4b62, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00675B7F
c3_at 0x4b64, 2, je short 0x675baf ; VA=00675B81
c3_at 0x4b66, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00675B83
c3_at 0x4b68, 2, je short 0x675baf ; VA=00675B85
c3_at 0x4b6a, 3, mov eax, dword [byte ebp + 0x14] ; VA=00675B87
c3_at 0x4b6d, 1, push eax ; VA=00675B8A
c3_at 0x4b6e, 3, lea eax, [byte ebp - 4] ; VA=00675B8B
c3_at 0x4b71, 6, mov edx, dword [dword 0x8fc6d8] ; VA=00675B8E
c3_at 0x4b77, 3, mov edx, dword [edx + esi*4] ; VA=00675B94
c3_at 0x4b7a, 5, call near 0x405688 ; VA=00675B97
c3_at 0x4b7f, 3, mov edx, dword [byte ebp - 4] ; VA=00675B9C
c3_at 0x4b82, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=00675B9F
c3_at 0x4b84, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00675BA1
c3_at 0x4b86, 2, mov ebx, dword [eax] ; VA=00675BA3
c3_at 0x4b88, 6, call dword [dword ebx + 0x150] ; VA=00675BA5
c3_at 0x4b8e, 2, mov bl, strict byte 1 ; VA=00675BAB
c3_at 0x4b90, 2, jmp short 0x675bbc ; VA=00675BAD
c3_at 0x4b92, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00675BAF
c3_at 0x4b94, 2, mov dword [edi], eax ; VA=00675BB1
c3_at 0x4b96, 3, mov eax, dword [byte ebp + 0x14] ; VA=00675BB3
c3_at 0x4b99, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00675BB6
c3_at 0x4b9b, 2, mov dword [eax], edx ; VA=00675BB8
c3_at 0x4b9d, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00675BBA
c3_at 0x4b9f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00675BBC
c3_at 0x4ba1, 1, pop edx ; VA=00675BBE
c3_at 0x4ba2, 1, pop ecx ; VA=00675BBF
c3_at 0x4ba3, 1, pop ecx ; VA=00675BC0
c3_at 0x4ba4, 3, mov dword fs:[eax], edx ; VA=00675BC1
c3_at 0x4ba7, 5, push strict dword 0x675bd9 ; VA=00675BC4
c3_at 0x4bac, 3, lea eax, [byte ebp - 4] ; VA=00675BC9
c3_at 0x4baf, 5, call near 0x405400 ; VA=00675BCC
c3_at 0x4bb4, 1, ret ; VA=00675BD1
opaque 0x4bb5, 0x274fd2, 0x12
c3_at 0x4bc7, 1, push ebp ; VA=00675BE4
c3_at 0x4bc8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675BE5
c3_at 0x4bca, 3, add esp, strict byte -0x10 ; VA=00675BE7
c3_at 0x4bcd, 1, push ebx ; VA=00675BEA
c3_at 0x4bce, 1, push esi ; VA=00675BEB
c3_at 0x4bcf, 1, push edi ; VA=00675BEC
c3_at 0x4bd0, 5, call near 0x705944 ; VA=00675BED
c3_at 0x4bd5, 3, mov edx, dword [byte ebp + 8] ; VA=00675BF2
c3_at 0x4bd8, 5, call near 0x7061c8 ; VA=00675BF5
c3_at 0x4bdd, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00675BFA
c3_at 0x4bdf, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00675BFC
c3_at 0x4be1, 2, je short 0x675c32 ; VA=00675BFE
c3_at 0x4be3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00675C00
c3_at 0x4be5, 6, mov edx, dword [dword 0x867434] ; VA=00675C02
c3_at 0x4beb, 5, call near 0x40470c ; VA=00675C08
c3_at 0x4bf0, 2, c3rr 0x84, al, al ; test al, al ; VA=00675C0D
c3_at 0x4bf2, 2, je short 0x675c32 ; VA=00675C0F
c3_at 0x4bf4, 3, push dword [byte ebp + 0xc] ; VA=00675C11
c3_at 0x4bf7, 3, push dword [byte ebp + 0x10] ; VA=00675C14
c3_at 0x4bfa, 3, push dword [byte ebp + 0x14] ; VA=00675C17
c3_at 0x4bfd, 3, push dword [byte ebp + 0x18] ; VA=00675C1A
c3_at 0x4c00, 3, lea eax, [byte ebp - 0x10] ; VA=00675C1D
c3_at 0x4c03, 5, call near 0x4a21e8 ; VA=00675C20
c3_at 0x4c08, 3, lea esi, [byte ebp - 0x10] ; VA=00675C25
c3_at 0x4c0b, 6, lea edi, [dword ebx + 0x19c] ; VA=00675C28
c3_at 0x4c11, 1, db 0xa5 ; VA=00675C2E OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x4c12, 1, db 0xa5 ; VA=00675C2F OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x4c13, 1, db 0xa5 ; VA=00675C30 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x4c14, 1, db 0xa5 ; VA=00675C31 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x4c15, 1, pop edi ; VA=00675C32
c3_at 0x4c16, 1, pop esi ; VA=00675C33
c3_at 0x4c17, 1, pop ebx ; VA=00675C34
c3_at 0x4c18, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00675C35
c3_at 0x4c1a, 1, pop ebp ; VA=00675C37
c3_at 0x4c1b, 3, ret 0x14 ; VA=00675C38
opaque 0x4c1e, 0x27503b, 0x1
c3_at 0x4c1f, 1, push ebp ; VA=00675C3C
c3_at 0x4c20, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675C3D
c3_at 0x4c22, 3, add esp, strict byte -0x10 ; VA=00675C3F
c3_at 0x4c25, 1, push ebx ; VA=00675C42
c3_at 0x4c26, 1, push esi ; VA=00675C43
c3_at 0x4c27, 1, push edi ; VA=00675C44
c3_at 0x4c28, 5, call near 0x705944 ; VA=00675C45
c3_at 0x4c2d, 3, mov edx, dword [byte ebp + 8] ; VA=00675C4A
c3_at 0x4c30, 5, call near 0x7061c8 ; VA=00675C4D
c3_at 0x4c35, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00675C52
c3_at 0x4c37, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00675C54
c3_at 0x4c39, 2, je short 0x675c8a ; VA=00675C56
c3_at 0x4c3b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00675C58
c3_at 0x4c3d, 6, mov edx, dword [dword 0x867434] ; VA=00675C5A
c3_at 0x4c43, 5, call near 0x40470c ; VA=00675C60
c3_at 0x4c48, 2, c3rr 0x84, al, al ; test al, al ; VA=00675C65
c3_at 0x4c4a, 2, je short 0x675c8a ; VA=00675C67
c3_at 0x4c4c, 3, push dword [byte ebp + 0xc] ; VA=00675C69
c3_at 0x4c4f, 3, push dword [byte ebp + 0x10] ; VA=00675C6C
c3_at 0x4c52, 3, push dword [byte ebp + 0x14] ; VA=00675C6F
c3_at 0x4c55, 3, push dword [byte ebp + 0x18] ; VA=00675C72
c3_at 0x4c58, 3, lea eax, [byte ebp - 0x10] ; VA=00675C75
c3_at 0x4c5b, 5, call near 0x4a21e8 ; VA=00675C78
c3_at 0x4c60, 3, lea esi, [byte ebp - 0x10] ; VA=00675C7D
c3_at 0x4c63, 6, lea edi, [dword ebx + 0x1ac] ; VA=00675C80
c3_at 0x4c69, 1, db 0xa5 ; VA=00675C86 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x4c6a, 1, db 0xa5 ; VA=00675C87 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x4c6b, 1, db 0xa5 ; VA=00675C88 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x4c6c, 1, db 0xa5 ; VA=00675C89 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x4c6d, 1, pop edi ; VA=00675C8A
c3_at 0x4c6e, 1, pop esi ; VA=00675C8B
c3_at 0x4c6f, 1, pop ebx ; VA=00675C8C
c3_at 0x4c70, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00675C8D
c3_at 0x4c72, 1, pop ebp ; VA=00675C8F
c3_at 0x4c73, 3, ret 0x14 ; VA=00675C90
opaque 0x4c76, 0x275093, 0x1
c3_at 0x4c77, 1, push ebp ; VA=00675C94
c3_at 0x4c78, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675C95
c3_at 0x4c7a, 5, call near 0x705944 ; VA=00675C97
c3_at 0x4c7f, 3, mov edx, dword [byte ebp + 8] ; VA=00675C9C
c3_at 0x4c82, 5, call near 0x7061c8 ; VA=00675C9F
c3_at 0x4c87, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00675CA4
c3_at 0x4c89, 2, je short 0x675cb4 ; VA=00675CA6
c3_at 0x4c8b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00675CA8
c3_at 0x4c8d, 2, je short 0x675cb4 ; VA=00675CAA
c3_at 0x4c8f, 3, push dword [byte ebp + 0xc] ; VA=00675CAC
c3_at 0x4c92, 5, call near 0x869174 ; VA=00675CAF
c3_at 0x4c97, 1, pop ebp ; VA=00675CB4
c3_at 0x4c98, 3, ret 8 ; VA=00675CB5
c3_at 0x4c9b, 1, push ebp ; VA=00675CB8
c3_at 0x4c9c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675CB9
c3_at 0x4c9e, 1, push ecx ; VA=00675CBB
c3_at 0x4c9f, 5, call near 0x705944 ; VA=00675CBC
c3_at 0x4ca4, 3, mov edx, dword [byte ebp + 8] ; VA=00675CC1
c3_at 0x4ca7, 5, call near 0x7061c8 ; VA=00675CC4
c3_at 0x4cac, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00675CC9
c3_at 0x4cae, 2, je short 0x675cdc ; VA=00675CCB
c3_at 0x4cb0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00675CCD
c3_at 0x4cb2, 2, je short 0x675cdc ; VA=00675CCF
c3_at 0x4cb4, 6, mov eax, dword [dword eax + 0xdc] ; VA=00675CD1
c3_at 0x4cba, 3, mov dword [byte ebp - 4], eax ; VA=00675CD7
c3_at 0x4cbd, 2, jmp short 0x675ce3 ; VA=00675CDA
c3_at 0x4cbf, 7, mov dword [byte ebp - 4], strict dword 0x3f800000 ; VA=00675CDC
c3_at 0x4cc6, 3, fld dword [byte ebp - 4] ; VA=00675CE3
c3_at 0x4cc9, 1, pop ecx ; VA=00675CE6
c3_at 0x4cca, 1, pop ebp ; VA=00675CE7
c3_at 0x4ccb, 3, ret 4 ; VA=00675CE8
opaque 0x4cce, 0x2750eb, 0x1
c3_at 0x4ccf, 1, push ebp ; VA=00675CEC
c3_at 0x4cd0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675CED
c3_at 0x4cd2, 1, push ebx ; VA=00675CEF
c3_at 0x4cd3, 5, call near 0x705944 ; VA=00675CF0
c3_at 0x4cd8, 3, mov edx, dword [byte ebp + 8] ; VA=00675CF5
c3_at 0x4cdb, 5, call near 0x7061c8 ; VA=00675CF8
c3_at 0x4ce0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00675CFD
c3_at 0x4ce2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00675CFF
c3_at 0x4ce4, 2, je short 0x675d1d ; VA=00675D01
c3_at 0x4ce6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00675D03
c3_at 0x4ce8, 6, mov edx, dword [dword 0x867804] ; VA=00675D05
c3_at 0x4cee, 5, call near 0x40470c ; VA=00675D0B
c3_at 0x4cf3, 2, c3rr 0x84, al, al ; test al, al ; VA=00675D10
c3_at 0x4cf5, 2, je short 0x675d1d ; VA=00675D12
c3_at 0x4cf7, 3, mov al, byte [byte ebp + 0xc] ; VA=00675D14
c3_at 0x4cfa, 6, mov byte [dword ebx + 0xe0], al ; VA=00675D17
c3_at 0x4d00, 1, pop ebx ; VA=00675D1D
c3_at 0x4d01, 1, pop ebp ; VA=00675D1E
c3_at 0x4d02, 3, ret 8 ; VA=00675D1F
opaque 0x4d05, 0x275122, 0x2
c3_at 0x4d07, 1, push ebp ; VA=00675D24
c3_at 0x4d08, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675D25
c3_at 0x4d0a, 1, push ebx ; VA=00675D27
c3_at 0x4d0b, 5, call near 0x705944 ; VA=00675D28
c3_at 0x4d10, 3, mov edx, dword [byte ebp + 8] ; VA=00675D2D
c3_at 0x4d13, 5, call near 0x7061c8 ; VA=00675D30
c3_at 0x4d18, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00675D35
c3_at 0x4d1a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00675D37
c3_at 0x4d1c, 2, je short 0x675d54 ; VA=00675D39
c3_at 0x4d1e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00675D3B
c3_at 0x4d20, 6, mov edx, dword [dword 0x867804] ; VA=00675D3D
c3_at 0x4d26, 5, call near 0x40470c ; VA=00675D43
c3_at 0x4d2b, 2, c3rr 0x84, al, al ; test al, al ; VA=00675D48
c3_at 0x4d2d, 2, je short 0x675d54 ; VA=00675D4A
c3_at 0x4d2f, 6, mov al, byte [dword ebx + 0xe0] ; VA=00675D4C
c3_at 0x4d35, 2, jmp short 0x675d56 ; VA=00675D52
c3_at 0x4d37, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00675D54
c3_at 0x4d39, 1, pop ebx ; VA=00675D56
c3_at 0x4d3a, 1, pop ebp ; VA=00675D57
c3_at 0x4d3b, 3, ret 4 ; VA=00675D58
opaque 0x4d3e, 0x27515b, 0x1
c3_at 0x4d3f, 1, push ebp ; VA=00675D5C
c3_at 0x4d40, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675D5D
c3_at 0x4d42, 3, add esp, strict byte -0x10 ; VA=00675D5F
c3_at 0x4d45, 1, push ebx ; VA=00675D62
c3_at 0x4d46, 1, push esi ; VA=00675D63
c3_at 0x4d47, 1, push edi ; VA=00675D64
c3_at 0x4d48, 5, call near 0x705944 ; VA=00675D65
c3_at 0x4d4d, 3, mov edx, dword [byte ebp + 8] ; VA=00675D6A
c3_at 0x4d50, 5, call near 0x7061c8 ; VA=00675D6D
c3_at 0x4d55, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00675D72
c3_at 0x4d57, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00675D74
c3_at 0x4d59, 2, je short 0x675daa ; VA=00675D76
c3_at 0x4d5b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00675D78
c3_at 0x4d5d, 6, mov edx, dword [dword 0x867804] ; VA=00675D7A
c3_at 0x4d63, 5, call near 0x40470c ; VA=00675D80
c3_at 0x4d68, 2, c3rr 0x84, al, al ; test al, al ; VA=00675D85
c3_at 0x4d6a, 2, je short 0x675daa ; VA=00675D87
c3_at 0x4d6c, 3, push dword [byte ebp + 0xc] ; VA=00675D89
c3_at 0x4d6f, 3, push dword [byte ebp + 0x10] ; VA=00675D8C
c3_at 0x4d72, 3, push dword [byte ebp + 0x14] ; VA=00675D8F
c3_at 0x4d75, 3, push dword [byte ebp + 0x18] ; VA=00675D92
c3_at 0x4d78, 3, lea eax, [byte ebp - 0x10] ; VA=00675D95
c3_at 0x4d7b, 5, call near 0x4a21e8 ; VA=00675D98
c3_at 0x4d80, 3, lea esi, [byte ebp - 0x10] ; VA=00675D9D
c3_at 0x4d83, 6, lea edi, [dword ebx + 0xe4] ; VA=00675DA0
c3_at 0x4d89, 1, db 0xa5 ; VA=00675DA6 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x4d8a, 1, db 0xa5 ; VA=00675DA7 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x4d8b, 1, db 0xa5 ; VA=00675DA8 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x4d8c, 1, db 0xa5 ; VA=00675DA9 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x4d8d, 1, pop edi ; VA=00675DAA
c3_at 0x4d8e, 1, pop esi ; VA=00675DAB
c3_at 0x4d8f, 1, pop ebx ; VA=00675DAC
c3_at 0x4d90, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00675DAD
c3_at 0x4d92, 1, pop ebp ; VA=00675DAF
c3_at 0x4d93, 3, ret 0x14 ; VA=00675DB0
opaque 0x4d96, 0x2751b3, 0x1
c3_at 0x4d97, 1, push ebp ; VA=00675DB4
c3_at 0x4d98, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675DB5
c3_at 0x4d9a, 1, push ebx ; VA=00675DB7
c3_at 0x4d9b, 5, call near 0x705944 ; VA=00675DB8
c3_at 0x4da0, 3, mov edx, dword [byte ebp + 8] ; VA=00675DBD
c3_at 0x4da3, 5, call near 0x7061c8 ; VA=00675DC0
c3_at 0x4da8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00675DC5
c3_at 0x4daa, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00675DC7
c3_at 0x4dac, 2, je short 0x675e0a ; VA=00675DC9
c3_at 0x4dae, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00675DCB
c3_at 0x4db0, 6, mov edx, dword [dword 0x867804] ; VA=00675DCD
c3_at 0x4db6, 5, call near 0x40470c ; VA=00675DD3
c3_at 0x4dbb, 2, c3rr 0x84, al, al ; test al, al ; VA=00675DD8
c3_at 0x4dbd, 2, je short 0x675e0a ; VA=00675DDA
c3_at 0x4dbf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00675DDC
c3_at 0x4dc1, 6, mov edx, dword [dword eax + 0xe4] ; VA=00675DDE
c3_at 0x4dc7, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00675DE4
c3_at 0x4dca, 2, mov dword [ecx], edx ; VA=00675DE7
c3_at 0x4dcc, 6, mov edx, dword [dword eax + 0xe8] ; VA=00675DE9
c3_at 0x4dd2, 3, mov ecx, dword [byte ebp + 0x10] ; VA=00675DEF
c3_at 0x4dd5, 2, mov dword [ecx], edx ; VA=00675DF2
c3_at 0x4dd7, 6, mov edx, dword [dword eax + 0xec] ; VA=00675DF4
c3_at 0x4ddd, 3, mov ecx, dword [byte ebp + 0x14] ; VA=00675DFA
c3_at 0x4de0, 2, mov dword [ecx], edx ; VA=00675DFD
c3_at 0x4de2, 6, mov eax, dword [dword eax + 0xf0] ; VA=00675DFF
c3_at 0x4de8, 3, mov edx, dword [byte ebp + 0x18] ; VA=00675E05
c3_at 0x4deb, 2, mov dword [edx], eax ; VA=00675E08
c3_at 0x4ded, 1, pop ebx ; VA=00675E0A
c3_at 0x4dee, 1, pop ebp ; VA=00675E0B
c3_at 0x4def, 3, ret 0x14 ; VA=00675E0C
opaque 0x4df2, 0x27520f, 0x1
c3_at 0x4df3, 1, push ebp ; VA=00675E10
c3_at 0x4df4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675E11
c3_at 0x4df6, 1, push ecx ; VA=00675E13
c3_at 0x4df7, 1, push ebx ; VA=00675E14
c3_at 0x4df8, 5, call near 0x705944 ; VA=00675E15
c3_at 0x4dfd, 3, mov edx, dword [byte ebp + 8] ; VA=00675E1A
c3_at 0x4e00, 5, call near 0x7061c8 ; VA=00675E1D
c3_at 0x4e05, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00675E22
c3_at 0x4e07, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00675E24
c3_at 0x4e09, 2, je short 0x675e73 ; VA=00675E26
c3_at 0x4e0b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00675E28
c3_at 0x4e0d, 6, mov edx, dword [dword 0x867804] ; VA=00675E2A
c3_at 0x4e13, 5, call near 0x40470c ; VA=00675E30
c3_at 0x4e18, 2, c3rr 0x84, al, al ; test al, al ; VA=00675E35
c3_at 0x4e1a, 2, je short 0x675e73 ; VA=00675E37
c3_at 0x4e1c, 3, mov eax, dword [byte ebp + 0xc] ; VA=00675E39
c3_at 0x4e1f, 3, mov dword [byte ebp - 4], eax ; VA=00675E3C
c3_at 0x4e22, 3, fld dword [byte ebp - 4] ; VA=00675E3F
c3_at 0x4e25, 6, fcomp dword [dword 0x675e7c] ; VA=00675E42
c3_at 0x4e2b, 2, fnstsw ax ; VA=00675E48
c3_at 0x4e2d, 1, sahf ; VA=00675E4A
c3_at 0x4e2e, 2, jb short 0x675e56 ; VA=00675E4B
c3_at 0x4e30, 3, mov eax, dword [byte ebp - 4] ; VA=00675E4D
c3_at 0x4e33, 6, mov dword [dword ebx + 0x218], eax ; VA=00675E50
c3_at 0x4e39, 3, mov eax, dword [byte ebp + 0x10] ; VA=00675E56
c3_at 0x4e3c, 3, mov dword [byte ebp - 4], eax ; VA=00675E59
c3_at 0x4e3f, 3, fld dword [byte ebp - 4] ; VA=00675E5C
c3_at 0x4e42, 6, fcomp dword [dword 0x675e7c] ; VA=00675E5F
c3_at 0x4e48, 2, fnstsw ax ; VA=00675E65
c3_at 0x4e4a, 1, sahf ; VA=00675E67
c3_at 0x4e4b, 2, jb short 0x675e73 ; VA=00675E68
c3_at 0x4e4d, 3, mov eax, dword [byte ebp - 4] ; VA=00675E6A
c3_at 0x4e50, 6, mov dword [dword ebx + 0x220], eax ; VA=00675E6D
c3_at 0x4e56, 1, pop ebx ; VA=00675E73
c3_at 0x4e57, 1, pop ecx ; VA=00675E74
c3_at 0x4e58, 1, pop ebp ; VA=00675E75
c3_at 0x4e59, 3, ret 0xc ; VA=00675E76
opaque 0x4e5c, 0x275279, 0x7
c3_at 0x4e63, 1, push ebp ; VA=00675E80
c3_at 0x4e64, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675E81
c3_at 0x4e66, 1, push ebx ; VA=00675E83
c3_at 0x4e67, 1, push esi ; VA=00675E84
c3_at 0x4e68, 5, call near 0x705944 ; VA=00675E85
c3_at 0x4e6d, 3, mov edx, dword [byte ebp + 8] ; VA=00675E8A
c3_at 0x4e70, 5, call near 0x7061c8 ; VA=00675E8D
c3_at 0x4e75, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00675E92
c3_at 0x4e77, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00675E94
c3_at 0x4e79, 2, je short 0x675eda ; VA=00675E96
c3_at 0x4e7b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00675E98
c3_at 0x4e7d, 6, mov edx, dword [dword 0x867804] ; VA=00675E9A
c3_at 0x4e83, 5, call near 0x40470c ; VA=00675EA0
c3_at 0x4e88, 2, c3rr 0x84, al, al ; test al, al ; VA=00675EA5
c3_at 0x4e8a, 2, je short 0x675eda ; VA=00675EA7
c3_at 0x4e8c, 4, cmp byte [byte ebp + 0xc], strict byte 1 ; VA=00675EA9
c3_at 0x4e90, 2, jne short 0x675ec5 ; VA=00675EAD
c3_at 0x4e92, 2, c3rr 0x8b, esi, ebx ; mov esi, ebx ; VA=00675EAF
c3_at 0x4e94, 6, mov al, byte [dword esi + 0x214] ; VA=00675EB1
c3_at 0x4e9a, 6, or al, byte [dword 0x675ee0] ; VA=00675EB7
c3_at 0x4ea0, 6, mov byte [dword esi + 0x214], al ; VA=00675EBD
c3_at 0x4ea6, 2, jmp short 0x675eda ; VA=00675EC3
c3_at 0x4ea8, 2, c3rr 0x8b, esi, ebx ; mov esi, ebx ; VA=00675EC5
c3_at 0x4eaa, 5, mov al, byte [dword 0x675ee0] ; VA=00675EC7
c3_at 0x4eaf, 2, not eax ; VA=00675ECC
c3_at 0x4eb1, 6, and al, byte [dword esi + 0x214] ; VA=00675ECE
c3_at 0x4eb7, 6, mov byte [dword esi + 0x214], al ; VA=00675ED4
c3_at 0x4ebd, 1, pop esi ; VA=00675EDA
c3_at 0x4ebe, 1, pop ebx ; VA=00675EDB
c3_at 0x4ebf, 1, pop ebp ; VA=00675EDC
c3_at 0x4ec0, 3, ret 8 ; VA=00675EDD
opaque 0x4ec3, 0x2752e0, 0x1
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00675E80 before SetGUIElementFadeOutEnabled
c3_at 0x4ec7, 1, push ebp ; VA=00675EE4
c3_at 0x4ec8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675EE5
c3_at 0x4eca, 1, push ebx ; VA=00675EE7
c3_at 0x4ecb, 1, push esi ; VA=00675EE8
c3_at 0x4ecc, 5, call near 0x705944 ; VA=00675EE9
c3_at 0x4ed1, 3, mov edx, dword [byte ebp + 8] ; VA=00675EEE
c3_at 0x4ed4, 5, call near 0x7061c8 ; VA=00675EF1
c3_at 0x4ed9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00675EF6
c3_at 0x4edb, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00675EF8
c3_at 0x4edd, 2, je short 0x675f3e ; VA=00675EFA
c3_at 0x4edf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00675EFC
c3_at 0x4ee1, 6, mov edx, dword [dword 0x867804] ; VA=00675EFE
c3_at 0x4ee7, 5, call near 0x40470c ; VA=00675F04
c3_at 0x4eec, 2, c3rr 0x84, al, al ; test al, al ; VA=00675F09
c3_at 0x4eee, 2, je short 0x675f3e ; VA=00675F0B
c3_at 0x4ef0, 4, cmp byte [byte ebp + 0xc], strict byte 1 ; VA=00675F0D
c3_at 0x4ef4, 2, jne short 0x675f29 ; VA=00675F11
c3_at 0x4ef6, 2, c3rr 0x8b, esi, ebx ; mov esi, ebx ; VA=00675F13
c3_at 0x4ef8, 6, mov al, byte [dword esi + 0x214] ; VA=00675F15
c3_at 0x4efe, 6, or al, byte [dword 0x675f44] ; VA=00675F1B
c3_at 0x4f04, 6, mov byte [dword esi + 0x214], al ; VA=00675F21
c3_at 0x4f0a, 2, jmp short 0x675f3e ; VA=00675F27
c3_at 0x4f0c, 2, c3rr 0x8b, esi, ebx ; mov esi, ebx ; VA=00675F29
c3_at 0x4f0e, 5, mov al, byte [dword 0x675f44] ; VA=00675F2B
c3_at 0x4f13, 2, not eax ; VA=00675F30
c3_at 0x4f15, 6, and al, byte [dword esi + 0x214] ; VA=00675F32
c3_at 0x4f1b, 6, mov byte [dword esi + 0x214], al ; VA=00675F38
c3_at 0x4f21, 1, pop esi ; VA=00675F3E
c3_at 0x4f22, 1, pop ebx ; VA=00675F3F
c3_at 0x4f23, 1, pop ebp ; VA=00675F40
c3_at 0x4f24, 3, ret 8 ; VA=00675F41
opaque 0x4f27, 0x275344, 0x1
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00675EE4 before SetGUIElementFadeRecursiveEnabled
c3_at 0x4f2b, 1, push ebp ; VA=00675F48
c3_at 0x4f2c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675F49
c3_at 0x4f2e, 1, push ebx ; VA=00675F4B
c3_at 0x4f2f, 5, call near 0x705944 ; VA=00675F4C
c3_at 0x4f34, 3, mov edx, dword [byte ebp + 8] ; VA=00675F51
c3_at 0x4f37, 5, call near 0x7061c8 ; VA=00675F54
c3_at 0x4f3c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00675F59
c3_at 0x4f3e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00675F5B
c3_at 0x4f40, 2, je short 0x675f8c ; VA=00675F5D
c3_at 0x4f42, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00675F5F
c3_at 0x4f44, 6, mov edx, dword [dword 0x867804] ; VA=00675F61
c3_at 0x4f4a, 5, call near 0x40470c ; VA=00675F67
c3_at 0x4f4f, 2, c3rr 0x84, al, al ; test al, al ; VA=00675F6C
c3_at 0x4f51, 2, je short 0x675f8c ; VA=00675F6E
c3_at 0x4f53, 4, cmp byte [byte ebp + 0xc], strict byte 1 ; VA=00675F70
c3_at 0x4f57, 2, jne short 0x675f82 ; VA=00675F74
c3_at 0x4f59, 10, mov dword [dword ebx + 0x224], strict dword 0xffffffff ; VA=00675F76
c3_at 0x4f63, 2, jmp short 0x675f8c ; VA=00675F80
c3_at 0x4f65, 10, mov dword [dword ebx + 0x224], strict dword 1 ; VA=00675F82
c3_at 0x4f6f, 1, pop ebx ; VA=00675F8C
c3_at 0x4f70, 1, pop ebp ; VA=00675F8D
c3_at 0x4f71, 3, ret 8 ; VA=00675F8E
opaque 0x4f74, 0x275391, 0x3
c3_at 0x4f77, 1, push ebp ; VA=00675F94
c3_at 0x4f78, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675F95
c3_at 0x4f7a, 1, push ebx ; VA=00675F97
c3_at 0x4f7b, 5, call near 0x705944 ; VA=00675F98
c3_at 0x4f80, 3, mov edx, dword [byte ebp + 8] ; VA=00675F9D
c3_at 0x4f83, 5, call near 0x7061c8 ; VA=00675FA0
c3_at 0x4f88, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00675FA5
c3_at 0x4f8a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00675FA7
c3_at 0x4f8c, 2, je short 0x675fc5 ; VA=00675FA9
c3_at 0x4f8e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00675FAB
c3_at 0x4f90, 6, mov edx, dword [dword 0x867804] ; VA=00675FAD
c3_at 0x4f96, 5, call near 0x40470c ; VA=00675FB3
c3_at 0x4f9b, 2, c3rr 0x84, al, al ; test al, al ; VA=00675FB8
c3_at 0x4f9d, 2, je short 0x675fc5 ; VA=00675FBA
c3_at 0x4f9f, 3, mov eax, dword [byte ebp + 0xc] ; VA=00675FBC
c3_at 0x4fa2, 6, mov dword [dword ebx + 0x224], eax ; VA=00675FBF
c3_at 0x4fa8, 1, pop ebx ; VA=00675FC5
c3_at 0x4fa9, 1, pop ebp ; VA=00675FC6
c3_at 0x4faa, 3, ret 8 ; VA=00675FC7
opaque 0x4fad, 0x2753ca, 0x2
c3_at 0x4faf, 1, push ebp ; VA=00675FCC
c3_at 0x4fb0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00675FCD
c3_at 0x4fb2, 1, push ebx ; VA=00675FCF
c3_at 0x4fb3, 1, push esi ; VA=00675FD0
c3_at 0x4fb4, 5, call near 0x705944 ; VA=00675FD1
c3_at 0x4fb9, 3, mov edx, dword [byte ebp + 8] ; VA=00675FD6
c3_at 0x4fbc, 5, call near 0x7061c8 ; VA=00675FD9
c3_at 0x4fc1, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00675FDE
c3_at 0x4fc3, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00675FE0
c3_at 0x4fc5, 2, je short 0x676026 ; VA=00675FE2
c3_at 0x4fc7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00675FE4
c3_at 0x4fc9, 6, mov edx, dword [dword 0x867804] ; VA=00675FE6
c3_at 0x4fcf, 5, call near 0x40470c ; VA=00675FEC
c3_at 0x4fd4, 2, c3rr 0x84, al, al ; test al, al ; VA=00675FF1
c3_at 0x4fd6, 2, je short 0x676026 ; VA=00675FF3
c3_at 0x4fd8, 4, cmp byte [byte ebp + 0xc], strict byte 1 ; VA=00675FF5
c3_at 0x4fdc, 2, jne short 0x676011 ; VA=00675FF9
c3_at 0x4fde, 2, c3rr 0x8b, esi, ebx ; mov esi, ebx ; VA=00675FFB
c3_at 0x4fe0, 6, mov al, byte [dword esi + 0x214] ; VA=00675FFD
c3_at 0x4fe6, 6, or al, byte [dword 0x67602c] ; VA=00676003
c3_at 0x4fec, 6, mov byte [dword esi + 0x214], al ; VA=00676009
c3_at 0x4ff2, 2, jmp short 0x676026 ; VA=0067600F
c3_at 0x4ff4, 2, c3rr 0x8b, esi, ebx ; mov esi, ebx ; VA=00676011
c3_at 0x4ff6, 5, mov al, byte [dword 0x67602c] ; VA=00676013
c3_at 0x4ffb, 2, not eax ; VA=00676018
c3_at 0x4ffd, 6, and al, byte [dword esi + 0x214] ; VA=0067601A
c3_at 0x5003, 6, mov byte [dword esi + 0x214], al ; VA=00676020
c3_at 0x5009, 1, pop esi ; VA=00676026
c3_at 0x500a, 1, pop ebx ; VA=00676027
c3_at 0x500b, 1, pop ebp ; VA=00676028
c3_at 0x500c, 3, ret 8 ; VA=00676029
opaque 0x500f, 0x27542c, 0x1
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00675FCC before SetGUIElementFadeAutoDestroy
c3_at 0x5013, 1, push ebp ; VA=00676030
c3_at 0x5014, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676031
c3_at 0x5016, 1, push ebx ; VA=00676033
c3_at 0x5017, 5, call near 0x705944 ; VA=00676034
c3_at 0x501c, 3, mov edx, dword [byte ebp + 8] ; VA=00676039
c3_at 0x501f, 5, call near 0x7061c8 ; VA=0067603C
c3_at 0x5024, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00676041
c3_at 0x5026, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00676043
c3_at 0x5028, 2, je short 0x676061 ; VA=00676045
c3_at 0x502a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00676047
c3_at 0x502c, 6, mov edx, dword [dword 0x867804] ; VA=00676049
c3_at 0x5032, 5, call near 0x40470c ; VA=0067604F
c3_at 0x5037, 2, c3rr 0x84, al, al ; test al, al ; VA=00676054
c3_at 0x5039, 2, je short 0x676061 ; VA=00676056
c3_at 0x503b, 3, mov al, byte [byte ebp + 0xc] ; VA=00676058
c3_at 0x503e, 6, mov byte [dword ebx + 0x21c], al ; VA=0067605B
c3_at 0x5044, 1, pop ebx ; VA=00676061
c3_at 0x5045, 1, pop ebp ; VA=00676062
c3_at 0x5046, 3, ret 8 ; VA=00676063
opaque 0x5049, 0x275466, 0x2
c3_at 0x504b, 1, push ebp ; VA=00676068
c3_at 0x504c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676069
c3_at 0x504e, 1, push ebx ; VA=0067606B
c3_at 0x504f, 5, call near 0x705944 ; VA=0067606C
c3_at 0x5054, 3, mov edx, dword [byte ebp + 8] ; VA=00676071
c3_at 0x5057, 5, call near 0x7061c8 ; VA=00676074
c3_at 0x505c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00676079
c3_at 0x505e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067607B
c3_at 0x5060, 2, je short 0x67609a ; VA=0067607D
c3_at 0x5062, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067607F
c3_at 0x5064, 6, mov edx, dword [dword 0x867804] ; VA=00676081
c3_at 0x506a, 5, call near 0x40470c ; VA=00676087
c3_at 0x506f, 2, c3rr 0x84, al, al ; test al, al ; VA=0067608C
c3_at 0x5071, 2, je short 0x67609a ; VA=0067608E
c3_at 0x5073, 3, mov dl, byte [byte ebp + 0xc] ; VA=00676090
c3_at 0x5076, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00676093
c3_at 0x5078, 5, call near 0x86d31c ; VA=00676095
c3_at 0x507d, 1, pop ebx ; VA=0067609A
c3_at 0x507e, 1, pop ebp ; VA=0067609B
c3_at 0x507f, 3, ret 8 ; VA=0067609C
opaque 0x5082, 0x27549f, 0x1
c3_at 0x5083, 1, push ebp ; VA=006760A0
c3_at 0x5084, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006760A1
c3_at 0x5086, 5, call near 0x705944 ; VA=006760A3
c3_at 0x508b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006760A8
c3_at 0x508e, 5, call near 0x710248 ; VA=006760AB
c3_at 0x5093, 6, mov eax, dword [dword eax + 0x2bc] ; VA=006760B0
c3_at 0x5099, 3, mov edx, dword [byte ebp + 8] ; VA=006760B6
c3_at 0x509c, 5, call near 0x7744cc ; VA=006760B9
c3_at 0x50a1, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006760BE
c3_at 0x50a3, 2, je short 0x6760c7 ; VA=006760C0
c3_at 0x50a5, 3, mov eax, dword [byte eax + 0x44] ; VA=006760C2
c3_at 0x50a8, 2, jmp short 0x6760ca ; VA=006760C5
c3_at 0x50aa, 3, or eax, strict byte 0xffffffff ; VA=006760C7
c3_at 0x50ad, 1, pop ebp ; VA=006760CA
c3_at 0x50ae, 3, ret 4 ; VA=006760CB
opaque 0x50b1, 0x2754ce, 0x2
c3_at 0x50b3, 1, push ebp ; VA=006760D0
c3_at 0x50b4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006760D1
c3_at 0x50b6, 5, call near 0x705944 ; VA=006760D3
c3_at 0x50bb, 3, mov eax, dword [byte eax + 0x4c] ; VA=006760D8
c3_at 0x50be, 5, call near 0x710248 ; VA=006760DB
c3_at 0x50c3, 6, mov eax, dword [dword eax + 0x2bc] ; VA=006760E0
c3_at 0x50c9, 3, mov edx, dword [byte ebp + 8] ; VA=006760E6
c3_at 0x50cc, 5, call near 0x7745b0 ; VA=006760E9
c3_at 0x50d1, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006760EE
c3_at 0x50d3, 2, je short 0x6760fd ; VA=006760F0
c3_at 0x50d5, 3, push dword [byte ebp + 0xc] ; VA=006760F2
c3_at 0x50d8, 3, push dword [byte ebp + 0x10] ; VA=006760F5
c3_at 0x50db, 5, call near 0x776464 ; VA=006760F8
c3_at 0x50e0, 1, pop ebp ; VA=006760FD
c3_at 0x50e1, 3, ret 0xc ; VA=006760FE
opaque 0x50e4, 0x275501, 0x3
c3_at 0x50e7, 1, push ebp ; VA=00676104
c3_at 0x50e8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676105
c3_at 0x50ea, 5, call near 0x705944 ; VA=00676107
c3_at 0x50ef, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067610C
c3_at 0x50f2, 5, call near 0x710248 ; VA=0067610F
c3_at 0x50f7, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00676114
c3_at 0x50fd, 3, mov edx, dword [byte ebp + 8] ; VA=0067611A
c3_at 0x5100, 5, call near 0x7745b0 ; VA=0067611D
c3_at 0x5105, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00676122
c3_at 0x5107, 2, je short 0x676131 ; VA=00676124
c3_at 0x5109, 3, push dword [byte ebp + 0xc] ; VA=00676126
c3_at 0x510c, 3, push dword [byte ebp + 0x10] ; VA=00676129
c3_at 0x510f, 5, call near 0x776478 ; VA=0067612C
c3_at 0x5114, 1, pop ebp ; VA=00676131
c3_at 0x5115, 3, ret 0xc ; VA=00676132
opaque 0x5118, 0x275535, 0x3
c3_at 0x511b, 1, push ebp ; VA=00676138
c3_at 0x511c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676139
c3_at 0x511e, 5, call near 0x705944 ; VA=0067613B
c3_at 0x5123, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676140
c3_at 0x5126, 5, call near 0x710248 ; VA=00676143
c3_at 0x512b, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00676148
c3_at 0x5131, 3, mov edx, dword [byte ebp + 8] ; VA=0067614E
c3_at 0x5134, 5, call near 0x7745b0 ; VA=00676151
c3_at 0x5139, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00676156
c3_at 0x513b, 2, je short 0x676160 ; VA=00676158
c3_at 0x513d, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067615A
c3_at 0x5140, 3, mov dword [byte eax + 0x3c], edx ; VA=0067615D
c3_at 0x5143, 1, pop ebp ; VA=00676160
c3_at 0x5144, 3, ret 8 ; VA=00676161
c3_at 0x5147, 1, push ebp ; VA=00676164
c3_at 0x5148, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676165
c3_at 0x514a, 1, push ebx ; VA=00676167
c3_at 0x514b, 1, push esi ; VA=00676168
c3_at 0x514c, 5, call near 0x705944 ; VA=00676169
c3_at 0x5151, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067616E
c3_at 0x5154, 5, call near 0x710248 ; VA=00676171
c3_at 0x5159, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00676176
c3_at 0x515f, 3, mov edx, dword [byte ebp + 8] ; VA=0067617C
c3_at 0x5162, 5, call near 0x7745b0 ; VA=0067617F
c3_at 0x5167, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00676184
c3_at 0x5169, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00676186
c3_at 0x516b, 2, je short 0x6761bb ; VA=00676188
c3_at 0x516d, 5, call near 0x705944 ; VA=0067618A
c3_at 0x5172, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067618F
c3_at 0x5175, 5, call near 0x710248 ; VA=00676192
c3_at 0x517a, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00676197
c3_at 0x5180, 6, mov eax, dword [dword eax + 0x21c] ; VA=0067619D
c3_at 0x5186, 3, mov edx, dword [byte ebp + 0xc] ; VA=006761A3
c3_at 0x5189, 5, call near 0x5a1f74 ; VA=006761A6
c3_at 0x518e, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006761AB
c3_at 0x5190, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006761AD
c3_at 0x5192, 2, je short 0x6761bb ; VA=006761AF
c3_at 0x5194, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006761B1
c3_at 0x5196, 5, call near 0x425a7c ; VA=006761B3
c3_at 0x519b, 3, mov dword [byte ebx + 0x38], eax ; VA=006761B8
c3_at 0x519e, 1, pop esi ; VA=006761BB
c3_at 0x519f, 1, pop ebx ; VA=006761BC
c3_at 0x51a0, 1, pop ebp ; VA=006761BD
c3_at 0x51a1, 3, ret 8 ; VA=006761BE
opaque 0x51a4, 0x2755c1, 0x3
c3_at 0x51a7, 1, push ebp ; VA=006761C4
c3_at 0x51a8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006761C5
c3_at 0x51aa, 5, call near 0x705944 ; VA=006761C7
c3_at 0x51af, 3, mov eax, dword [byte eax + 0x4c] ; VA=006761CC
c3_at 0x51b2, 5, call near 0x710248 ; VA=006761CF
c3_at 0x51b7, 6, mov eax, dword [dword eax + 0x2bc] ; VA=006761D4
c3_at 0x51bd, 3, mov edx, dword [byte ebp + 8] ; VA=006761DA
c3_at 0x51c0, 5, call near 0x7745b0 ; VA=006761DD
c3_at 0x51c5, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006761E2
c3_at 0x51c7, 2, c3rr 0x85, edx, edx ; test edx, edx ; VA=006761E4
c3_at 0x51c9, 2, je short 0x676212 ; VA=006761E6
c3_at 0x51cb, 3, fld dword [byte ebp + 0xc] ; VA=006761E8
c3_at 0x51ce, 6, fcomp dword [dword 0x676218] ; VA=006761EB
c3_at 0x51d4, 2, fnstsw ax ; VA=006761F1
c3_at 0x51d6, 1, sahf ; VA=006761F3
c3_at 0x51d7, 2, jbe short 0x67620b ; VA=006761F4
c3_at 0x51d9, 4, cmp dword [byte ebp + 0x10], strict byte 0 ; VA=006761F6
c3_at 0x51dd, 2, jle short 0x67620b ; VA=006761FA
c3_at 0x51df, 3, push dword [byte ebp + 0xc] ; VA=006761FC
c3_at 0x51e2, 2, c3rr 0x8b, eax, edx ; mov eax, edx ; VA=006761FF
c3_at 0x51e4, 3, mov edx, dword [byte ebp + 0x10] ; VA=00676201
c3_at 0x51e7, 5, call near 0x77648c ; VA=00676204
c3_at 0x51ec, 2, jmp short 0x676212 ; VA=00676209
c3_at 0x51ee, 2, c3rr 0x8b, eax, edx ; mov eax, edx ; VA=0067620B
c3_at 0x51f0, 5, call near 0x7764b8 ; VA=0067620D
c3_at 0x51f5, 1, pop ebp ; VA=00676212
c3_at 0x51f6, 3, ret 0xc ; VA=00676213
opaque 0x51f9, 0x275616, 0x6
c3_at 0x51ff, 1, push ebp ; VA=0067621C
c3_at 0x5200, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067621D
c3_at 0x5202, 5, call near 0x705944 ; VA=0067621F
c3_at 0x5207, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676224
c3_at 0x520a, 5, call near 0x710248 ; VA=00676227
c3_at 0x520f, 6, mov eax, dword [dword eax + 0x2bc] ; VA=0067622C
c3_at 0x5215, 3, mov edx, dword [byte ebp + 8] ; VA=00676232
c3_at 0x5218, 5, call near 0x7745b0 ; VA=00676235
c3_at 0x521d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067623A
c3_at 0x521f, 2, je short 0x676244 ; VA=0067623C
c3_at 0x5221, 3, mov dl, byte [byte ebp + 0xc] ; VA=0067623E
c3_at 0x5224, 3, mov byte [byte eax + 4], dl ; VA=00676241
c3_at 0x5227, 1, pop ebp ; VA=00676244
c3_at 0x5228, 3, ret 8 ; VA=00676245
c3_at 0x522b, 5, call near 0x705944 ; VA=00676248
c3_at 0x5230, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067624D
c3_at 0x5233, 5, call near 0x710248 ; VA=00676250
c3_at 0x5238, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00676255
c3_at 0x523e, 5, call near 0x774594 ; VA=0067625B
c3_at 0x5243, 1, ret ; VA=00676260
opaque 0x5244, 0x275661, 0x3
c3_at 0x5247, 1, push ebp ; VA=00676264
c3_at 0x5248, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676265
c3_at 0x524a, 5, call near 0x705944 ; VA=00676267
c3_at 0x524f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067626C
c3_at 0x5252, 5, call near 0x710248 ; VA=0067626F
c3_at 0x5257, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00676274
c3_at 0x525d, 3, mov edx, dword [byte ebp + 8] ; VA=0067627A
c3_at 0x5260, 5, call near 0x7745b0 ; VA=0067627D
c3_at 0x5265, 1, push eax ; VA=00676282
c3_at 0x5266, 5, call near 0x705944 ; VA=00676283
c3_at 0x526b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676288
c3_at 0x526e, 5, call near 0x710248 ; VA=0067628B
c3_at 0x5273, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00676290
c3_at 0x5279, 1, pop edx ; VA=00676296
c3_at 0x527a, 5, call near 0x7745dc ; VA=00676297
c3_at 0x527f, 1, pop ebp ; VA=0067629C
c3_at 0x5280, 3, ret 4 ; VA=0067629D
c3_at 0x5283, 1, push ebp ; VA=006762A0
c3_at 0x5284, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006762A1
c3_at 0x5286, 5, call near 0x705944 ; VA=006762A3
c3_at 0x528b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006762A8
c3_at 0x528e, 5, call near 0x710248 ; VA=006762AB
c3_at 0x5293, 6, mov eax, dword [dword eax + 0x2bc] ; VA=006762B0
c3_at 0x5299, 3, mov edx, dword [byte ebp + 8] ; VA=006762B6
c3_at 0x529c, 5, call near 0x7745b0 ; VA=006762B9
c3_at 0x52a1, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006762BE
c3_at 0x52a3, 2, je short 0x6762c7 ; VA=006762C0
c3_at 0x52a5, 3, mov eax, dword [byte eax + 0x3c] ; VA=006762C2
c3_at 0x52a8, 2, jmp short 0x6762c9 ; VA=006762C5
c3_at 0x52aa, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006762C7
c3_at 0x52ac, 1, pop ebp ; VA=006762C9
c3_at 0x52ad, 3, ret 4 ; VA=006762CA
opaque 0x52b0, 0x2756cd, 0x3
c3_at 0x52b3, 1, push ebp ; VA=006762D0
c3_at 0x52b4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006762D1
c3_at 0x52b6, 5, call near 0x705944 ; VA=006762D3
c3_at 0x52bb, 3, mov eax, dword [byte eax + 0x4c] ; VA=006762D8
c3_at 0x52be, 5, call near 0x710248 ; VA=006762DB
c3_at 0x52c3, 6, mov eax, dword [dword eax + 0x2bc] ; VA=006762E0
c3_at 0x52c9, 3, mov edx, dword [byte ebp + 8] ; VA=006762E6
c3_at 0x52cc, 5, call near 0x7745b0 ; VA=006762E9
c3_at 0x52d1, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006762EE
c3_at 0x52d3, 2, je short 0x6762f7 ; VA=006762F0
c3_at 0x52d5, 3, mov al, byte [byte eax + 4] ; VA=006762F2
c3_at 0x52d8, 2, jmp short 0x6762f9 ; VA=006762F5
c3_at 0x52da, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006762F7
c3_at 0x52dc, 1, pop ebp ; VA=006762F9
c3_at 0x52dd, 3, ret 4 ; VA=006762FA
opaque 0x52e0, 0x2756fd, 0x3
c3_at 0x52e3, 5, call near 0x705944 ; VA=00676300
c3_at 0x52e8, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676305
c3_at 0x52eb, 5, call near 0x710248 ; VA=00676308
c3_at 0x52f0, 6, mov eax, dword [dword eax + 0x2bc] ; VA=0067630D
c3_at 0x52f6, 5, call near 0x7745d0 ; VA=00676313
c3_at 0x52fb, 1, ret ; VA=00676318
opaque 0x52fc, 0x275719, 0x3
c3_at 0x52ff, 1, push ebp ; VA=0067631C
c3_at 0x5300, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067631D
c3_at 0x5302, 1, push ebx ; VA=0067631F
c3_at 0x5303, 1, push esi ; VA=00676320
c3_at 0x5304, 1, push edi ; VA=00676321
c3_at 0x5305, 3, mov edi, dword [byte ebp + 8] ; VA=00676322
c3_at 0x5308, 5, call near 0x705944 ; VA=00676325
c3_at 0x530d, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067632A
c3_at 0x5310, 5, call near 0x710248 ; VA=0067632D
c3_at 0x5315, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00676332
c3_at 0x531b, 5, call near 0x7745d0 ; VA=00676338
c3_at 0x5320, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067633D
c3_at 0x5322, 1, dec ebx ; VA=0067633F
c3_at 0x5323, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00676340
c3_at 0x5325, 2, jl short 0x67636a ; VA=00676342
c3_at 0x5327, 1, inc ebx ; VA=00676344
c3_at 0x5328, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=00676345
c3_at 0x532a, 5, call near 0x705944 ; VA=00676347
c3_at 0x532f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067634C
c3_at 0x5332, 5, call near 0x710248 ; VA=0067634F
c3_at 0x5337, 6, mov eax, dword [dword eax + 0x2bc] ; VA=00676354
c3_at 0x533d, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0067635A
c3_at 0x533f, 5, call near 0x7745b0 ; VA=0067635C
c3_at 0x5344, 3, cmp edi, dword [byte eax + 0x3c] ; VA=00676361
c3_at 0x5347, 2, je short 0x67636d ; VA=00676364
c3_at 0x5349, 1, inc esi ; VA=00676366
c3_at 0x534a, 1, dec ebx ; VA=00676367
c3_at 0x534b, 2, jne short 0x676347 ; VA=00676368
c3_at 0x534d, 3, or esi, strict byte 0xffffffff ; VA=0067636A
c3_at 0x5350, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067636D
c3_at 0x5352, 1, pop edi ; VA=0067636F
c3_at 0x5353, 1, pop esi ; VA=00676370
c3_at 0x5354, 1, pop ebx ; VA=00676371
c3_at 0x5355, 1, pop ebp ; VA=00676372
c3_at 0x5356, 3, ret 4 ; VA=00676373
opaque 0x5359, 0x275776, 0x2
c3_at 0x535b, 1, push ebp ; VA=00676378
c3_at 0x535c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676379
c3_at 0x535e, 5, call near 0x705944 ; VA=0067637B
c3_at 0x5363, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676380
c3_at 0x5366, 5, call near 0x7101f0 ; VA=00676383
c3_at 0x536b, 6, mov eax, dword [dword eax + 0x11c] ; VA=00676388
c3_at 0x5371, 3, mov edx, dword [byte ebp + 8] ; VA=0067638E
c3_at 0x5374, 6, mov dword [dword eax + 0x210], edx ; VA=00676391
c3_at 0x537a, 1, pop ebp ; VA=00676397
c3_at 0x537b, 3, ret 4 ; VA=00676398
opaque 0x537e, 0x27579b, 0x1
c3_at 0x537f, 1, push ecx ; VA=0067639C
c3_at 0x5380, 5, call near 0x705944 ; VA=0067639D
c3_at 0x5385, 3, mov eax, dword [byte eax + 0x4c] ; VA=006763A2
c3_at 0x5388, 5, call near 0x7101f0 ; VA=006763A5
c3_at 0x538d, 6, mov eax, dword [dword eax + 0x11c] ; VA=006763AA
c3_at 0x5393, 6, mov eax, dword [dword eax + 0x210] ; VA=006763B0
c3_at 0x5399, 3, mov dword [esp], eax ; VA=006763B6
c3_at 0x539c, 3, fld dword [esp] ; VA=006763B9
c3_at 0x539f, 1, pop edx ; VA=006763BC
c3_at 0x53a0, 1, ret ; VA=006763BD
opaque 0x53a1, 0x2757be, 0x2
c3_at 0x53a3, 1, push ebp ; VA=006763C0
c3_at 0x53a4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006763C1
c3_at 0x53a6, 5, call near 0x705944 ; VA=006763C3
c3_at 0x53ab, 3, mov eax, dword [byte eax + 0x4c] ; VA=006763C8
c3_at 0x53ae, 3, mov eax, dword [byte eax + 0x5c] ; VA=006763CB
c3_at 0x53b1, 3, mov edx, dword [byte ebp + 8] ; VA=006763CE
c3_at 0x53b4, 3, mov dword [byte eax + 0x5c], edx ; VA=006763D1
c3_at 0x53b7, 1, pop ebp ; VA=006763D4
c3_at 0x53b8, 3, ret 4 ; VA=006763D5
c3_at 0x53bb, 1, push ebp ; VA=006763D8
c3_at 0x53bc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006763D9
c3_at 0x53be, 1, push ebx ; VA=006763DB
c3_at 0x53bf, 5, call near 0x705944 ; VA=006763DC
c3_at 0x53c4, 3, mov eax, dword [byte eax + 0x4c] ; VA=006763E1
c3_at 0x53c7, 3, mov eax, dword [byte eax + 0x50] ; VA=006763E4
c3_at 0x53ca, 6, mov eax, dword [dword eax + 0x108] ; VA=006763E7
c3_at 0x53d0, 3, mov edx, dword [byte ebp + 8] ; VA=006763ED
c3_at 0x53d3, 5, call near 0x5dcc24 ; VA=006763F0
c3_at 0x53d8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006763F5
c3_at 0x53da, 5, call near 0x705944 ; VA=006763F7
c3_at 0x53df, 3, mov eax, dword [byte eax + 0x4c] ; VA=006763FC
c3_at 0x53e2, 3, mov eax, dword [byte eax + 0x5c] ; VA=006763FF
c3_at 0x53e5, 3, mov dword [byte eax + 0x5c], ebx ; VA=00676402
c3_at 0x53e8, 1, pop ebx ; VA=00676405
c3_at 0x53e9, 1, pop ebp ; VA=00676406
c3_at 0x53ea, 3, ret 4 ; VA=00676407
opaque 0x53ed, 0x27580a, 0x2
c3_at 0x53ef, 1, push ebp ; VA=0067640C
c3_at 0x53f0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067640D
c3_at 0x53f2, 5, call near 0x705944 ; VA=0067640F
c3_at 0x53f7, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676414
c3_at 0x53fa, 3, mov eax, dword [byte eax + 0x5c] ; VA=00676417
c3_at 0x53fd, 3, mov edx, dword [byte ebp + 8] ; VA=0067641A
c3_at 0x5400, 3, mov dword [byte eax + 0x60], edx ; VA=0067641D
c3_at 0x5403, 1, pop ebp ; VA=00676420
c3_at 0x5404, 3, ret 4 ; VA=00676421
c3_at 0x5407, 1, push ebp ; VA=00676424
c3_at 0x5408, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676425
c3_at 0x540a, 1, push ebx ; VA=00676427
c3_at 0x540b, 5, call near 0x705944 ; VA=00676428
c3_at 0x5410, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067642D
c3_at 0x5413, 3, mov eax, dword [byte eax + 0x50] ; VA=00676430
c3_at 0x5416, 6, mov eax, dword [dword eax + 0x108] ; VA=00676433
c3_at 0x541c, 3, mov edx, dword [byte ebp + 8] ; VA=00676439
c3_at 0x541f, 5, call near 0x5dcc24 ; VA=0067643C
c3_at 0x5424, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00676441
c3_at 0x5426, 5, call near 0x705944 ; VA=00676443
c3_at 0x542b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676448
c3_at 0x542e, 3, mov eax, dword [byte eax + 0x5c] ; VA=0067644B
c3_at 0x5431, 3, mov dword [byte eax + 0x60], ebx ; VA=0067644E
c3_at 0x5434, 1, pop ebx ; VA=00676451
c3_at 0x5435, 1, pop ebp ; VA=00676452
c3_at 0x5436, 3, ret 4 ; VA=00676453
opaque 0x5439, 0x275856, 0x2
c3_at 0x543b, 5, call near 0x705944 ; VA=00676458
c3_at 0x5440, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067645D
c3_at 0x5443, 3, mov eax, dword [byte eax + 0x5c] ; VA=00676460
c3_at 0x5446, 3, mov eax, dword [byte eax + 0x60] ; VA=00676463
c3_at 0x5449, 1, ret ; VA=00676466
opaque 0x544a, 0x275867, 0x1
c3_at 0x544b, 1, push ebp ; VA=00676468
c3_at 0x544c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676469
c3_at 0x544e, 5, call near 0x705944 ; VA=0067646B
c3_at 0x5453, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676470
c3_at 0x5456, 3, mov eax, dword [byte eax + 0x5c] ; VA=00676473
c3_at 0x5459, 3, mov eax, dword [byte eax + 0x60] ; VA=00676476
c3_at 0x545c, 1, push eax ; VA=00676479
c3_at 0x545d, 5, call near 0x705944 ; VA=0067647A
c3_at 0x5462, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067647F
c3_at 0x5465, 3, mov eax, dword [byte eax + 0x50] ; VA=00676482
c3_at 0x5468, 6, mov eax, dword [dword eax + 0x108] ; VA=00676485
c3_at 0x546e, 3, mov ecx, dword [byte ebp + 8] ; VA=0067648B
c3_at 0x5471, 1, pop edx ; VA=0067648E
c3_at 0x5472, 5, call near 0x5dcc9c ; VA=0067648F
c3_at 0x5477, 1, pop ebp ; VA=00676494
c3_at 0x5478, 3, ret 4 ; VA=00676495
c3_at 0x547b, 5, call near 0x705944 ; VA=00676498
c3_at 0x5480, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067649D
c3_at 0x5483, 3, mov eax, dword [byte eax + 0x5c] ; VA=006764A0
c3_at 0x5486, 3, mov eax, dword [byte eax + 0x5c] ; VA=006764A3
c3_at 0x5489, 1, ret ; VA=006764A6
opaque 0x548a, 0x2758a7, 0x1
c3_at 0x548b, 1, push ebp ; VA=006764A8
c3_at 0x548c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006764A9
c3_at 0x548e, 5, call near 0x705944 ; VA=006764AB
c3_at 0x5493, 3, mov eax, dword [byte eax + 0x4c] ; VA=006764B0
c3_at 0x5496, 3, mov eax, dword [byte eax + 0x5c] ; VA=006764B3
c3_at 0x5499, 3, mov eax, dword [byte eax + 0x5c] ; VA=006764B6
c3_at 0x549c, 1, push eax ; VA=006764B9
c3_at 0x549d, 5, call near 0x705944 ; VA=006764BA
c3_at 0x54a2, 3, mov eax, dword [byte eax + 0x4c] ; VA=006764BF
c3_at 0x54a5, 3, mov eax, dword [byte eax + 0x50] ; VA=006764C2
c3_at 0x54a8, 6, mov eax, dword [dword eax + 0x108] ; VA=006764C5
c3_at 0x54ae, 3, mov ecx, dword [byte ebp + 8] ; VA=006764CB
c3_at 0x54b1, 1, pop edx ; VA=006764CE
c3_at 0x54b2, 5, call near 0x5dcc9c ; VA=006764CF
c3_at 0x54b7, 1, pop ebp ; VA=006764D4
c3_at 0x54b8, 3, ret 4 ; VA=006764D5
c3_at 0x54bb, 5, call near 0x705944 ; VA=006764D8
c3_at 0x54c0, 3, mov eax, dword [byte eax + 0x4c] ; VA=006764DD
c3_at 0x54c3, 5, call near 0x7101f0 ; VA=006764E0
c3_at 0x54c8, 6, mov eax, dword [dword eax + 0x13c] ; VA=006764E5
c3_at 0x54ce, 1, ret ; VA=006764EB
c3_at 0x54cf, 1, push ebp ; VA=006764EC
c3_at 0x54d0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006764ED
c3_at 0x54d2, 5, call near 0x705944 ; VA=006764EF
c3_at 0x54d7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006764F4
c3_at 0x54da, 5, call near 0x7101f0 ; VA=006764F7
c3_at 0x54df, 6, mov eax, dword [dword eax + 0x13c] ; VA=006764FC
c3_at 0x54e5, 3, mov dl, byte [byte ebp + 8] ; VA=00676502
c3_at 0x54e8, 6, mov byte [dword eax + 0x28c], dl ; VA=00676505
c3_at 0x54ee, 1, pop ebp ; VA=0067650B
c3_at 0x54ef, 3, ret 4 ; VA=0067650C
opaque 0x54f2, 0x27590f, 0x1
c3_at 0x54f3, 5, call near 0x705944 ; VA=00676510
c3_at 0x54f8, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676515
c3_at 0x54fb, 5, call near 0x7101f0 ; VA=00676518
c3_at 0x5500, 6, mov eax, dword [dword eax + 0x13c] ; VA=0067651D
c3_at 0x5506, 6, mov al, byte [dword eax + 0x28c] ; VA=00676523
c3_at 0x550c, 1, ret ; VA=00676529
opaque 0x550d, 0x27592a, 0x2
c3_at 0x550f, 1, push ebp ; VA=0067652C
c3_at 0x5510, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067652D
c3_at 0x5512, 2, push strict byte 0 ; VA=0067652F
c3_at 0x5514, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00676531
c3_at 0x5516, 1, push ebp ; VA=00676533
c3_at 0x5517, 5, push strict dword 0x67659e ; VA=00676534
c3_at 0x551c, 3, push dword fs:[eax] ; VA=00676539
c3_at 0x551f, 3, mov dword fs:[eax], esp ; VA=0067653C
c3_at 0x5522, 5, call near 0x705944 ; VA=0067653F
c3_at 0x5527, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676544
c3_at 0x552a, 3, mov eax, dword [byte eax + 0x5c] ; VA=00676547
c3_at 0x552d, 3, mov eax, dword [byte eax + 0x5c] ; VA=0067654A
c3_at 0x5530, 1, push eax ; VA=0067654D
c3_at 0x5531, 5, call near 0x705944 ; VA=0067654E
c3_at 0x5536, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676553
c3_at 0x5539, 3, mov eax, dword [byte eax + 0x50] ; VA=00676556
c3_at 0x553c, 6, mov eax, dword [dword eax + 0x108] ; VA=00676559
c3_at 0x5542, 3, lea ecx, [byte ebp - 4] ; VA=0067655F
c3_at 0x5545, 1, pop edx ; VA=00676562
c3_at 0x5546, 5, call near 0x5dcbec ; VA=00676563
c3_at 0x554b, 3, mov eax, dword [byte ebp - 4] ; VA=00676568
c3_at 0x554e, 1, push eax ; VA=0067656B
c3_at 0x554f, 5, call near 0x705944 ; VA=0067656C
c3_at 0x5554, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676571
c3_at 0x5557, 5, call near 0x7101f0 ; VA=00676574
c3_at 0x555c, 6, mov eax, dword [dword eax + 0x13c] ; VA=00676579
c3_at 0x5562, 1, pop edx ; VA=0067657F
c3_at 0x5563, 2, mov ecx, dword [eax] ; VA=00676580
c3_at 0x5565, 6, call dword [dword ecx + 0x170] ; VA=00676582
c3_at 0x556b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00676588
c3_at 0x556d, 1, pop edx ; VA=0067658A
c3_at 0x556e, 1, pop ecx ; VA=0067658B
c3_at 0x556f, 1, pop ecx ; VA=0067658C
c3_at 0x5570, 3, mov dword fs:[eax], edx ; VA=0067658D
c3_at 0x5573, 5, push strict dword 0x6765a5 ; VA=00676590
c3_at 0x5578, 3, lea eax, [byte ebp - 4] ; VA=00676595
c3_at 0x557b, 5, call near 0x405400 ; VA=00676598
c3_at 0x5580, 1, ret ; VA=0067659D
c3_at 0x5581, 5, jmp near 0x404d1c ; VA=0067659E
c3_at 0x5586, 2, jmp short 0x676595 ; VA=006765A3
c3_at 0x5588, 1, pop ecx ; VA=006765A5
c3_at 0x5589, 1, pop ebp ; VA=006765A6
c3_at 0x558a, 1, ret ; VA=006765A7
c3_at 0x558b, 1, push ebp ; VA=006765A8
c3_at 0x558c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006765A9
c3_at 0x558e, 2, push strict byte 0 ; VA=006765AB
c3_at 0x5590, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006765AD
c3_at 0x5592, 1, push ebp ; VA=006765AF
c3_at 0x5593, 5, push strict dword 0x67661a ; VA=006765B0
c3_at 0x5598, 3, push dword fs:[eax] ; VA=006765B5
c3_at 0x559b, 3, mov dword fs:[eax], esp ; VA=006765B8
c3_at 0x559e, 5, call near 0x705944 ; VA=006765BB
c3_at 0x55a3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006765C0
c3_at 0x55a6, 3, mov eax, dword [byte eax + 0x5c] ; VA=006765C3
c3_at 0x55a9, 3, mov eax, dword [byte eax + 0x60] ; VA=006765C6
c3_at 0x55ac, 1, push eax ; VA=006765C9
c3_at 0x55ad, 5, call near 0x705944 ; VA=006765CA
c3_at 0x55b2, 3, mov eax, dword [byte eax + 0x4c] ; VA=006765CF
c3_at 0x55b5, 3, mov eax, dword [byte eax + 0x50] ; VA=006765D2
c3_at 0x55b8, 6, mov eax, dword [dword eax + 0x108] ; VA=006765D5
c3_at 0x55be, 3, lea ecx, [byte ebp - 4] ; VA=006765DB
c3_at 0x55c1, 1, pop edx ; VA=006765DE
c3_at 0x55c2, 5, call near 0x5dcbec ; VA=006765DF
c3_at 0x55c7, 3, mov eax, dword [byte ebp - 4] ; VA=006765E4
c3_at 0x55ca, 1, push eax ; VA=006765E7
c3_at 0x55cb, 5, call near 0x705944 ; VA=006765E8
c3_at 0x55d0, 3, mov eax, dword [byte eax + 0x4c] ; VA=006765ED
c3_at 0x55d3, 5, call near 0x7101f0 ; VA=006765F0
c3_at 0x55d8, 6, mov eax, dword [dword eax + 0x13c] ; VA=006765F5
c3_at 0x55de, 1, pop edx ; VA=006765FB
c3_at 0x55df, 2, mov ecx, dword [eax] ; VA=006765FC
c3_at 0x55e1, 6, call dword [dword ecx + 0x170] ; VA=006765FE
c3_at 0x55e7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00676604
c3_at 0x55e9, 1, pop edx ; VA=00676606
c3_at 0x55ea, 1, pop ecx ; VA=00676607
c3_at 0x55eb, 1, pop ecx ; VA=00676608
c3_at 0x55ec, 3, mov dword fs:[eax], edx ; VA=00676609
c3_at 0x55ef, 5, push strict dword 0x676621 ; VA=0067660C
c3_at 0x55f4, 3, lea eax, [byte ebp - 4] ; VA=00676611
c3_at 0x55f7, 5, call near 0x405400 ; VA=00676614
c3_at 0x55fc, 1, ret ; VA=00676619
c3_at 0x55fd, 5, jmp near 0x404d1c ; VA=0067661A
c3_at 0x5602, 2, jmp short 0x676611 ; VA=0067661F
c3_at 0x5604, 1, pop ecx ; VA=00676621
c3_at 0x5605, 1, pop ebp ; VA=00676622
c3_at 0x5606, 1, ret ; VA=00676623
c3_at 0x5607, 1, push ebp ; VA=00676624
c3_at 0x5608, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676625
c3_at 0x560a, 1, push ebx ; VA=00676627
c3_at 0x560b, 5, call near 0x705944 ; VA=00676628
c3_at 0x5610, 3, mov edx, dword [byte ebp + 8] ; VA=0067662D
c3_at 0x5613, 5, call near 0x7061c8 ; VA=00676630
c3_at 0x5618, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00676635
c3_at 0x561a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00676637
c3_at 0x561c, 2, je short 0x676656 ; VA=00676639
c3_at 0x561e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067663B
c3_at 0x5620, 6, mov edx, dword [dword 0x5a6cb4] ; VA=0067663D
c3_at 0x5626, 5, call near 0x40470c ; VA=00676643
c3_at 0x562b, 2, c3rr 0x84, al, al ; test al, al ; VA=00676648
c3_at 0x562d, 2, je short 0x676656 ; VA=0067664A
c3_at 0x562f, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067664C
c3_at 0x5632, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067664F
c3_at 0x5634, 5, call near 0x5a7a04 ; VA=00676651
c3_at 0x5639, 1, pop ebx ; VA=00676656
c3_at 0x563a, 1, pop ebp ; VA=00676657
c3_at 0x563b, 3, ret 8 ; VA=00676658
opaque 0x563e, 0x275a5b, 0x1
c3_at 0x563f, 1, push ebp ; VA=0067665C
c3_at 0x5640, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067665D
c3_at 0x5642, 2, push strict byte 0 ; VA=0067665F
c3_at 0x5644, 1, push ebx ; VA=00676661
c3_at 0x5645, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00676662
c3_at 0x5647, 1, push ebp ; VA=00676664
c3_at 0x5648, 5, push strict dword 0x6766cc ; VA=00676665
c3_at 0x564d, 3, push dword fs:[eax] ; VA=0067666A
c3_at 0x5650, 3, mov dword fs:[eax], esp ; VA=0067666D
c3_at 0x5653, 5, call near 0x705944 ; VA=00676670
c3_at 0x5658, 3, mov edx, dword [byte ebp + 8] ; VA=00676675
c3_at 0x565b, 5, call near 0x7061c8 ; VA=00676678
c3_at 0x5660, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067667D
c3_at 0x5662, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067667F
c3_at 0x5664, 2, je short 0x6766b6 ; VA=00676681
c3_at 0x5666, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00676683
c3_at 0x5668, 6, mov edx, dword [dword 0x5a6cb4] ; VA=00676685
c3_at 0x566e, 5, call near 0x40470c ; VA=0067668B
c3_at 0x5673, 2, c3rr 0x84, al, al ; test al, al ; VA=00676690
c3_at 0x5675, 2, je short 0x6766b6 ; VA=00676692
c3_at 0x5677, 3, lea eax, [byte ebp - 4] ; VA=00676694
c3_at 0x567a, 3, mov edx, dword [byte ebp + 0xc] ; VA=00676697
c3_at 0x567d, 5, call near 0x405498 ; VA=0067669A
c3_at 0x5682, 3, mov eax, dword [byte ebp - 4] ; VA=0067669F
c3_at 0x5685, 5, call near 0x4056c0 ; VA=006766A2
c3_at 0x568a, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006766A7
c3_at 0x568c, 2, jle short 0x6766b6 ; VA=006766A9
c3_at 0x568e, 3, mov eax, dword [byte ebp - 4] ; VA=006766AB
c3_at 0x5691, 2, mov al, byte [eax] ; VA=006766AE
c3_at 0x5693, 6, mov byte [dword ebx + 0x27c], al ; VA=006766B0
c3_at 0x5699, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006766B6
c3_at 0x569b, 1, pop edx ; VA=006766B8
c3_at 0x569c, 1, pop ecx ; VA=006766B9
c3_at 0x569d, 1, pop ecx ; VA=006766BA
c3_at 0x569e, 3, mov dword fs:[eax], edx ; VA=006766BB
c3_at 0x56a1, 5, push strict dword 0x6766d3 ; VA=006766BE
c3_at 0x56a6, 3, lea eax, [byte ebp - 4] ; VA=006766C3
c3_at 0x56a9, 5, call near 0x405400 ; VA=006766C6
c3_at 0x56ae, 1, ret ; VA=006766CB
c3_at 0x56af, 5, jmp near 0x404d1c ; VA=006766CC
c3_at 0x56b4, 2, jmp short 0x6766c3 ; VA=006766D1
c3_at 0x56b6, 1, pop ebx ; VA=006766D3
c3_at 0x56b7, 1, pop ecx ; VA=006766D4
c3_at 0x56b8, 1, pop ebp ; VA=006766D5
c3_at 0x56b9, 3, ret 8 ; VA=006766D6
opaque 0x56bc, 0x275ad9, 0x3
c3_at 0x56bf, 1, push ebp ; VA=006766DC
c3_at 0x56c0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006766DD
c3_at 0x56c2, 1, push ebx ; VA=006766DF
c3_at 0x56c3, 5, call near 0x705944 ; VA=006766E0
c3_at 0x56c8, 3, mov edx, dword [byte ebp + 8] ; VA=006766E5
c3_at 0x56cb, 5, call near 0x7061c8 ; VA=006766E8
c3_at 0x56d0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006766ED
c3_at 0x56d2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006766EF
c3_at 0x56d4, 2, je short 0x676712 ; VA=006766F1
c3_at 0x56d6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006766F3
c3_at 0x56d8, 6, mov edx, dword [dword 0x5a6cb4] ; VA=006766F5
c3_at 0x56de, 5, call near 0x40470c ; VA=006766FB
c3_at 0x56e3, 2, c3rr 0x84, al, al ; test al, al ; VA=00676700
c3_at 0x56e5, 2, je short 0x676712 ; VA=00676702
c3_at 0x56e7, 6, lea eax, [dword ebx + 0x284] ; VA=00676704
c3_at 0x56ed, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067670A
c3_at 0x56f0, 5, call near 0x405454 ; VA=0067670D
c3_at 0x56f5, 1, pop ebx ; VA=00676712
c3_at 0x56f6, 1, pop ebp ; VA=00676713
c3_at 0x56f7, 3, ret 8 ; VA=00676714
opaque 0x56fa, 0x275b17, 0x1
c3_at 0x56fb, 1, push ebp ; VA=00676718
c3_at 0x56fc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676719
c3_at 0x56fe, 1, push ebx ; VA=0067671B
c3_at 0x56ff, 5, call near 0x705944 ; VA=0067671C
c3_at 0x5704, 3, mov edx, dword [byte ebp + 8] ; VA=00676721
c3_at 0x5707, 5, call near 0x7061c8 ; VA=00676724
c3_at 0x570c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00676729
c3_at 0x570e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067672B
c3_at 0x5710, 2, je short 0x676749 ; VA=0067672D
c3_at 0x5712, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067672F
c3_at 0x5714, 6, mov edx, dword [dword 0x5a6cb4] ; VA=00676731
c3_at 0x571a, 5, call near 0x40470c ; VA=00676737
c3_at 0x571f, 2, c3rr 0x84, al, al ; test al, al ; VA=0067673C
c3_at 0x5721, 2, je short 0x676749 ; VA=0067673E
c3_at 0x5723, 3, mov al, byte [byte ebp + 0xc] ; VA=00676740
c3_at 0x5726, 6, mov byte [dword ebx + 0x28c], al ; VA=00676743
c3_at 0x572c, 1, pop ebx ; VA=00676749
c3_at 0x572d, 1, pop ebp ; VA=0067674A
c3_at 0x572e, 3, ret 8 ; VA=0067674B
opaque 0x5731, 0x275b4e, 0x2
c3_at 0x5733, 1, push ebp ; VA=00676750
c3_at 0x5734, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676751
c3_at 0x5736, 1, push ebx ; VA=00676753
c3_at 0x5737, 5, call near 0x705944 ; VA=00676754
c3_at 0x573c, 3, mov edx, dword [byte ebp + 8] ; VA=00676759
c3_at 0x573f, 5, call near 0x7061c8 ; VA=0067675C
c3_at 0x5744, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00676761
c3_at 0x5746, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00676763
c3_at 0x5748, 2, je short 0x676780 ; VA=00676765
c3_at 0x574a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00676767
c3_at 0x574c, 6, mov edx, dword [dword 0x5a6cb4] ; VA=00676769
c3_at 0x5752, 5, call near 0x40470c ; VA=0067676F
c3_at 0x5757, 2, c3rr 0x84, al, al ; test al, al ; VA=00676774
c3_at 0x5759, 2, je short 0x676780 ; VA=00676776
c3_at 0x575b, 6, mov al, byte [dword ebx + 0x28c] ; VA=00676778
c3_at 0x5761, 2, jmp short 0x676782 ; VA=0067677E
c3_at 0x5763, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00676780
c3_at 0x5765, 1, pop ebx ; VA=00676782
c3_at 0x5766, 1, pop ebp ; VA=00676783
c3_at 0x5767, 3, ret 4 ; VA=00676784
opaque 0x576a, 0x275b87, 0x1
c3_at 0x576b, 1, push ebp ; VA=00676788
c3_at 0x576c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676789
c3_at 0x576e, 1, push ebx ; VA=0067678B
c3_at 0x576f, 5, call near 0x705944 ; VA=0067678C
c3_at 0x5774, 3, mov edx, dword [byte ebp + 8] ; VA=00676791
c3_at 0x5777, 5, call near 0x7061c8 ; VA=00676794
c3_at 0x577c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00676799
c3_at 0x577e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067679B
c3_at 0x5780, 2, je short 0x6767ba ; VA=0067679D
c3_at 0x5782, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067679F
c3_at 0x5784, 6, mov edx, dword [dword 0x5a6cb4] ; VA=006767A1
c3_at 0x578a, 5, call near 0x40470c ; VA=006767A7
c3_at 0x578f, 2, c3rr 0x84, al, al ; test al, al ; VA=006767AC
c3_at 0x5791, 2, je short 0x6767ba ; VA=006767AE
c3_at 0x5793, 3, mov edx, dword [byte ebp + 0xc] ; VA=006767B0
c3_at 0x5796, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006767B3
c3_at 0x5798, 5, call near 0x5a7acc ; VA=006767B5
c3_at 0x579d, 1, pop ebx ; VA=006767BA
c3_at 0x579e, 1, pop ebp ; VA=006767BB
c3_at 0x579f, 3, ret 8 ; VA=006767BC
opaque 0x57a2, 0x275bbf, 0x1
c3_at 0x57a3, 1, push ebp ; VA=006767C0
c3_at 0x57a4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006767C1
c3_at 0x57a6, 3, mov eax, dword [byte ebp + 0x14] ; VA=006767C3
c3_at 0x57a9, 5, call near 0x76b750 ; VA=006767C6
c3_at 0x57ae, 1, push eax ; VA=006767CB
c3_at 0x57af, 3, mov eax, dword [byte ebp + 0xc] ; VA=006767CC
c3_at 0x57b2, 1, push eax ; VA=006767CF
c3_at 0x57b3, 3, mov eax, dword [byte ebp + 0x18] ; VA=006767D0
c3_at 0x57b6, 1, push eax ; VA=006767D3
c3_at 0x57b7, 3, mov eax, dword [byte ebp + 0x1c] ; VA=006767D4
c3_at 0x57ba, 1, push eax ; VA=006767D7
c3_at 0x57bb, 3, mov al, byte [byte ebp + 8] ; VA=006767D8
c3_at 0x57be, 1, push eax ; VA=006767DB
c3_at 0x57bf, 5, call near 0x705944 ; VA=006767DC
c3_at 0x57c4, 3, mov eax, dword [byte eax + 0x4c] ; VA=006767E1
c3_at 0x57c7, 5, call near 0x710248 ; VA=006767E4
c3_at 0x57cc, 5, mov ecx, strict dword 0x676804 ; VA=006767E9
c3_at 0x57d1, 3, mov edx, dword [byte ebp + 0x10] ; VA=006767EE
c3_at 0x57d4, 5, call near 0x7701f0 ; VA=006767F1
c3_at 0x57d9, 1, pop ebp ; VA=006767F6
c3_at 0x57da, 3, ret 0x18 ; VA=006767F7
opaque 0x57dd, 0x275bfa, 0x31
    db 0x00 ; Delphi literal-pool tail fill after the pool of 006767C0 before GetRegisterGUIShortcut
c3_at 0x580f, 1, push ebp ; VA=0067682C
c3_at 0x5810, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067682D
c3_at 0x5812, 1, push ebx ; VA=0067682F
c3_at 0x5813, 1, push esi ; VA=00676830
c3_at 0x5814, 3, mov esi, dword [byte ebp + 8] ; VA=00676831
c3_at 0x5817, 5, call near 0x705944 ; VA=00676834
c3_at 0x581c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676839
c3_at 0x581f, 5, call near 0x710248 ; VA=0067683C
c3_at 0x5824, 3, mov edx, dword [byte ebp + 0xc] ; VA=00676841
c3_at 0x5827, 5, call near 0x770440 ; VA=00676844
c3_at 0x582c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00676849
c3_at 0x582e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067684B
c3_at 0x5830, 2, je short 0x67685b ; VA=0067684D
c3_at 0x5832, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067684F
c3_at 0x5834, 3, mov edx, dword [byte ebx + 8] ; VA=00676851
c3_at 0x5837, 5, call near 0x405454 ; VA=00676854
c3_at 0x583c, 2, jmp short 0x67686a ; VA=00676859
c3_at 0x583e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067685B
c3_at 0x5840, 6, mov edx, dword [dword 0x8fc930] ; VA=0067685D
c3_at 0x5846, 2, mov edx, dword [edx] ; VA=00676863
c3_at 0x5848, 5, call near 0x405454 ; VA=00676865
c3_at 0x584d, 1, pop esi ; VA=0067686A
c3_at 0x584e, 1, pop ebx ; VA=0067686B
c3_at 0x584f, 1, pop ebp ; VA=0067686C
c3_at 0x5850, 3, ret 8 ; VA=0067686D
c3_at 0x5853, 1, push ebp ; VA=00676870
c3_at 0x5854, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676871
c3_at 0x5856, 5, call near 0x705944 ; VA=00676873
c3_at 0x585b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676878
c3_at 0x585e, 5, call near 0x710248 ; VA=0067687B
c3_at 0x5863, 3, mov edx, dword [byte ebp + 8] ; VA=00676880
c3_at 0x5866, 5, call near 0x770440 ; VA=00676883
c3_at 0x586b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00676888
c3_at 0x586d, 2, je short 0x676895 ; VA=0067688A
c3_at 0x586f, 4, cmp byte [byte eax + 0x20], strict byte 1 ; VA=0067688C
c3_at 0x5873, 3, sete al ; VA=00676890
c3_at 0x5876, 2, jmp short 0x676897 ; VA=00676893
c3_at 0x5878, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00676895
c3_at 0x587a, 1, pop ebp ; VA=00676897
c3_at 0x587b, 3, ret 4 ; VA=00676898
opaque 0x587e, 0x275c9b, 0x1
c3_at 0x587f, 1, push ebp ; VA=0067689C
c3_at 0x5880, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067689D
c3_at 0x5882, 3, mov eax, dword [byte ebp + 0x18] ; VA=0067689F
c3_at 0x5885, 5, call near 0x76b750 ; VA=006768A2
c3_at 0x588a, 1, push eax ; VA=006768A7
c3_at 0x588b, 3, mov eax, dword [byte ebp + 0xc] ; VA=006768A8
c3_at 0x588e, 1, push eax ; VA=006768AB
c3_at 0x588f, 3, mov eax, dword [byte ebp + 0x1c] ; VA=006768AC
c3_at 0x5892, 1, push eax ; VA=006768AF
c3_at 0x5893, 3, mov eax, dword [byte ebp + 0x20] ; VA=006768B0
c3_at 0x5896, 1, push eax ; VA=006768B3
c3_at 0x5897, 3, mov al, byte [byte ebp + 8] ; VA=006768B4
c3_at 0x589a, 1, push eax ; VA=006768B7
c3_at 0x589b, 5, call near 0x705944 ; VA=006768B8
c3_at 0x58a0, 3, mov eax, dword [byte eax + 0x4c] ; VA=006768BD
c3_at 0x58a3, 5, call near 0x710248 ; VA=006768C0
c3_at 0x58a8, 3, mov ecx, dword [byte ebp + 0x14] ; VA=006768C5
c3_at 0x58ab, 3, mov edx, dword [byte ebp + 0x10] ; VA=006768C8
c3_at 0x58ae, 5, call near 0x7701f0 ; VA=006768CB
c3_at 0x58b3, 1, pop ebp ; VA=006768D0
c3_at 0x58b4, 3, ret 0x1c ; VA=006768D1
c3_at 0x58b7, 1, push ebp ; VA=006768D4
c3_at 0x58b8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006768D5
c3_at 0x58ba, 5, call near 0x705944 ; VA=006768D7
c3_at 0x58bf, 3, mov eax, dword [byte eax + 0x4c] ; VA=006768DC
c3_at 0x58c2, 5, call near 0x710248 ; VA=006768DF
c3_at 0x58c7, 3, mov edx, dword [byte ebp + 8] ; VA=006768E4
c3_at 0x58ca, 5, call near 0x770330 ; VA=006768E7
c3_at 0x58cf, 1, pop ebp ; VA=006768EC
c3_at 0x58d0, 3, ret 4 ; VA=006768ED
c3_at 0x58d3, 5, call near 0x705944 ; VA=006768F0
c3_at 0x58d8, 3, mov eax, dword [byte eax + 0x4c] ; VA=006768F5
c3_at 0x58db, 5, call near 0x710248 ; VA=006768F8
c3_at 0x58e0, 5, call near 0x7703d4 ; VA=006768FD
c3_at 0x58e5, 1, ret ; VA=00676902
opaque 0x58e6, 0x275d03, 0x1
c3_at 0x58e7, 1, push ebp ; VA=00676904
c3_at 0x58e8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676905
c3_at 0x58ea, 5, call near 0x705944 ; VA=00676907
c3_at 0x58ef, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067690C
c3_at 0x58f2, 5, call near 0x710248 ; VA=0067690F
c3_at 0x58f7, 3, mov edx, dword [byte ebp + 8] ; VA=00676914
c3_at 0x58fa, 5, call near 0x7703e8 ; VA=00676917
c3_at 0x58ff, 1, pop ebp ; VA=0067691C
c3_at 0x5900, 3, ret 4 ; VA=0067691D
c3_at 0x5903, 1, push ebp ; VA=00676920
c3_at 0x5904, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676921
c3_at 0x5906, 1, push ebx ; VA=00676923
c3_at 0x5907, 5, call near 0x705944 ; VA=00676924
c3_at 0x590c, 3, mov edx, dword [byte ebp + 8] ; VA=00676929
c3_at 0x590f, 5, call near 0x7061c8 ; VA=0067692C
c3_at 0x5914, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00676931
c3_at 0x5916, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00676933
c3_at 0x5918, 2, je short 0x676952 ; VA=00676935
c3_at 0x591a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00676937
c3_at 0x591c, 2, je short 0x676952 ; VA=00676939
c3_at 0x591e, 5, call near 0x705944 ; VA=0067693B
c3_at 0x5923, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676940
c3_at 0x5926, 5, call near 0x710248 ; VA=00676943
c3_at 0x592b, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00676948
c3_at 0x592e, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0067694B
c3_at 0x5930, 5, call near 0x7707d0 ; VA=0067694D
c3_at 0x5935, 1, pop ebx ; VA=00676952
c3_at 0x5936, 1, pop ebp ; VA=00676953
c3_at 0x5937, 3, ret 8 ; VA=00676954
opaque 0x593a, 0x275d57, 0x1
c3_at 0x593b, 1, push ebp ; VA=00676958
c3_at 0x593c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676959
c3_at 0x593e, 1, push ebx ; VA=0067695B
c3_at 0x593f, 5, call near 0x705944 ; VA=0067695C
c3_at 0x5944, 3, mov edx, dword [byte ebp + 8] ; VA=00676961
c3_at 0x5947, 5, call near 0x7061c8 ; VA=00676964
c3_at 0x594c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00676969
c3_at 0x594e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067696B
c3_at 0x5950, 2, je short 0x67698a ; VA=0067696D
c3_at 0x5952, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067696F
c3_at 0x5954, 2, je short 0x67698a ; VA=00676971
c3_at 0x5956, 5, call near 0x705944 ; VA=00676973
c3_at 0x595b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676978
c3_at 0x595e, 5, call near 0x710248 ; VA=0067697B
c3_at 0x5963, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00676980
c3_at 0x5966, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00676983
c3_at 0x5968, 5, call near 0x770834 ; VA=00676985
c3_at 0x596d, 1, pop ebx ; VA=0067698A
c3_at 0x596e, 1, pop ebp ; VA=0067698B
c3_at 0x596f, 3, ret 8 ; VA=0067698C
opaque 0x5972, 0x275d8f, 0x1
c3_at 0x5973, 1, push ebp ; VA=00676990
c3_at 0x5974, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676991
c3_at 0x5976, 1, push ebx ; VA=00676993
c3_at 0x5977, 5, call near 0x705944 ; VA=00676994
c3_at 0x597c, 3, mov edx, dword [byte ebp + 8] ; VA=00676999
c3_at 0x597f, 5, call near 0x7061c8 ; VA=0067699C
c3_at 0x5984, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006769A1
c3_at 0x5986, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006769A3
c3_at 0x5988, 2, je short 0x6769c8 ; VA=006769A5
c3_at 0x598a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006769A7
c3_at 0x598c, 2, je short 0x6769c8 ; VA=006769A9
c3_at 0x598e, 5, call near 0x705944 ; VA=006769AB
c3_at 0x5993, 3, mov eax, dword [byte eax + 0x4c] ; VA=006769B0
c3_at 0x5996, 5, call near 0x710248 ; VA=006769B3
c3_at 0x599b, 6, mov eax, dword [dword eax + 0x268] ; VA=006769B8
c3_at 0x59a1, 3, mov ecx, dword [byte ebp + 0xc] ; VA=006769BE
c3_at 0x59a4, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006769C1
c3_at 0x59a6, 5, call near 0x57e844 ; VA=006769C3
c3_at 0x59ab, 1, pop ebx ; VA=006769C8
c3_at 0x59ac, 1, pop ebp ; VA=006769C9
c3_at 0x59ad, 3, ret 8 ; VA=006769CA
opaque 0x59b0, 0x275dcd, 0x3
c3_at 0x59b3, 1, push ebp ; VA=006769D0
c3_at 0x59b4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006769D1
c3_at 0x59b6, 1, push ebx ; VA=006769D3
c3_at 0x59b7, 5, call near 0x705944 ; VA=006769D4
c3_at 0x59bc, 3, mov eax, dword [byte eax + 0x4c] ; VA=006769D9
c3_at 0x59bf, 3, mov eax, dword [byte eax + 0x68] ; VA=006769DC
c3_at 0x59c2, 2, mov dl, strict byte 2 ; VA=006769DF
c3_at 0x59c4, 5, call near 0x7415a0 ; VA=006769E1
c3_at 0x59c9, 2, c3rr 0x84, al, al ; test al, al ; VA=006769E6
c3_at 0x59cb, 2, jne short 0x676a5a ; VA=006769E8
c3_at 0x59cd, 5, call near 0x705944 ; VA=006769EA
c3_at 0x59d2, 3, mov edx, dword [byte ebp + 8] ; VA=006769EF
c3_at 0x59d5, 5, call near 0x706180 ; VA=006769F2
c3_at 0x59da, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006769F7
c3_at 0x59dc, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006769F9
c3_at 0x59de, 2, jne short 0x676a16 ; VA=006769FB
c3_at 0x59e0, 5, call near 0x705944 ; VA=006769FD
c3_at 0x59e5, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676A02
c3_at 0x59e8, 3, mov eax, dword [byte eax + 0x68] ; VA=00676A05
c3_at 0x59eb, 5, call near 0x742070 ; VA=00676A08
c3_at 0x59f0, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00676A0D
c3_at 0x59f2, 5, call near 0x795ccc ; VA=00676A0F
c3_at 0x59f7, 2, jmp short 0x676a2b ; VA=00676A14
c3_at 0x59f9, 5, call near 0x705944 ; VA=00676A16
c3_at 0x59fe, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676A1B
c3_at 0x5a01, 3, mov eax, dword [byte eax + 0x68] ; VA=00676A1E
c3_at 0x5a04, 5, call near 0x742070 ; VA=00676A21
c3_at 0x5a09, 5, call near 0x795d20 ; VA=00676A26
c3_at 0x5a0e, 5, call near 0x705944 ; VA=00676A2B
c3_at 0x5a13, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676A30
c3_at 0x5a16, 3, mov eax, dword [byte eax + 0x68] ; VA=00676A33
c3_at 0x5a19, 3, mov dl, byte [byte ebp + 0xc] ; VA=00676A36
c3_at 0x5a1c, 5, call near 0x742a2c ; VA=00676A39
c3_at 0x5a21, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00676A3E
c3_at 0x5a23, 2, je short 0x676a5a ; VA=00676A40
c3_at 0x5a25, 5, call near 0x705944 ; VA=00676A42
c3_at 0x5a2a, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676A47
c3_at 0x5a2d, 3, mov eax, dword [byte eax + 0x68] ; VA=00676A4A
c3_at 0x5a30, 5, call near 0x742070 ; VA=00676A4D
c3_at 0x5a35, 3, mov edx, dword [byte ebx + 0x48] ; VA=00676A52
c3_at 0x5a38, 5, call near 0x795e18 ; VA=00676A55
c3_at 0x5a3d, 1, pop ebx ; VA=00676A5A
c3_at 0x5a3e, 1, pop ebp ; VA=00676A5B
c3_at 0x5a3f, 3, ret 8 ; VA=00676A5C
opaque 0x5a42, 0x275e5f, 0x1
c3_at 0x5a43, 5, call near 0x705944 ; VA=00676A60
c3_at 0x5a48, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676A65
c3_at 0x5a4b, 3, mov eax, dword [byte eax + 0x68] ; VA=00676A68
c3_at 0x5a4e, 5, call near 0x742070 ; VA=00676A6B
c3_at 0x5a53, 3, mov al, byte [byte eax + 0x64] ; VA=00676A70
c3_at 0x5a56, 1, ret ; VA=00676A73
c3_at 0x5a57, 1, push ebp ; VA=00676A74
c3_at 0x5a58, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676A75
c3_at 0x5a5a, 5, call near 0x705944 ; VA=00676A77
c3_at 0x5a5f, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676A7C
c3_at 0x5a62, 3, mov eax, dword [byte eax + 0x68] ; VA=00676A7F
c3_at 0x5a65, 3, mov dl, byte [byte ebp + 8] ; VA=00676A82
c3_at 0x5a68, 6, mov byte [dword eax + 0x136], dl ; VA=00676A85
c3_at 0x5a6e, 1, pop ebp ; VA=00676A8B
c3_at 0x5a6f, 3, ret 4 ; VA=00676A8C
opaque 0x5a72, 0x275e8f, 0x1
c3_at 0x5a73, 1, push ebp ; VA=00676A90
c3_at 0x5a74, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676A91
c3_at 0x5a76, 5, call near 0x705944 ; VA=00676A93
c3_at 0x5a7b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676A98
c3_at 0x5a7e, 3, mov eax, dword [byte eax + 0x68] ; VA=00676A9B
c3_at 0x5a81, 5, call near 0x742070 ; VA=00676A9E
c3_at 0x5a86, 3, mov dl, byte [byte ebp + 8] ; VA=00676AA3
c3_at 0x5a89, 6, mov byte [dword eax + 0x10c], dl ; VA=00676AA6
c3_at 0x5a8f, 1, pop ebp ; VA=00676AAC
c3_at 0x5a90, 3, ret 4 ; VA=00676AAD
c3_at 0x5a93, 1, push ebp ; VA=00676AB0
c3_at 0x5a94, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676AB1
c3_at 0x5a96, 5, call near 0x705944 ; VA=00676AB3
c3_at 0x5a9b, 3, mov edx, dword [byte ebp + 8] ; VA=00676AB8
c3_at 0x5a9e, 5, call near 0x7061c8 ; VA=00676ABB
c3_at 0x5aa3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00676AC0
c3_at 0x5aa5, 2, je short 0x676aca ; VA=00676AC2
c3_at 0x5aa7, 3, mov edx, dword [byte ebp + 0xc] ; VA=00676AC4
c3_at 0x5aaa, 3, mov dword [byte eax + 0xc], edx ; VA=00676AC7
c3_at 0x5aad, 1, pop ebp ; VA=00676ACA
c3_at 0x5aae, 3, ret 8 ; VA=00676ACB
opaque 0x5ab1, 0x275ece, 0x2
c3_at 0x5ab3, 1, push ebp ; VA=00676AD0
c3_at 0x5ab4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676AD1
c3_at 0x5ab6, 5, call near 0x705944 ; VA=00676AD3
c3_at 0x5abb, 3, mov edx, dword [byte ebp + 8] ; VA=00676AD8
c3_at 0x5abe, 5, call near 0x7061c8 ; VA=00676ADB
c3_at 0x5ac3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00676AE0
c3_at 0x5ac5, 2, je short 0x676ae9 ; VA=00676AE2
c3_at 0x5ac7, 3, mov eax, dword [byte eax + 0xc] ; VA=00676AE4
c3_at 0x5aca, 2, jmp short 0x676aeb ; VA=00676AE7
c3_at 0x5acc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00676AE9
c3_at 0x5ace, 1, pop ebp ; VA=00676AEB
c3_at 0x5acf, 3, ret 4 ; VA=00676AEC
opaque 0x5ad2, 0x275eef, 0x1
c3_at 0x5ad3, 1, push ebp ; VA=00676AF0
c3_at 0x5ad4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676AF1
c3_at 0x5ad6, 1, push ebx ; VA=00676AF3
c3_at 0x5ad7, 5, call near 0x705944 ; VA=00676AF4
c3_at 0x5adc, 3, mov edx, dword [byte ebp + 8] ; VA=00676AF9
c3_at 0x5adf, 5, call near 0x7061c8 ; VA=00676AFC
c3_at 0x5ae4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00676B01
c3_at 0x5ae6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00676B03
c3_at 0x5ae8, 2, je short 0x676b15 ; VA=00676B05
c3_at 0x5aea, 6, lea eax, [dword ebx + 0xfc] ; VA=00676B07
c3_at 0x5af0, 3, mov edx, dword [byte ebp + 0xc] ; VA=00676B0D
c3_at 0x5af3, 5, call near 0x405454 ; VA=00676B10
c3_at 0x5af8, 1, pop ebx ; VA=00676B15
c3_at 0x5af9, 1, pop ebp ; VA=00676B16
c3_at 0x5afa, 3, ret 8 ; VA=00676B17
opaque 0x5afd, 0x275f1a, 0x2
c3_at 0x5aff, 1, push ebp ; VA=00676B1C
c3_at 0x5b00, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676B1D
c3_at 0x5b02, 1, push ebx ; VA=00676B1F
c3_at 0x5b03, 1, push esi ; VA=00676B20
c3_at 0x5b04, 3, mov esi, dword [byte ebp + 8] ; VA=00676B21
c3_at 0x5b07, 5, call near 0x705944 ; VA=00676B24
c3_at 0x5b0c, 3, mov edx, dword [byte ebp + 0xc] ; VA=00676B29
c3_at 0x5b0f, 5, call near 0x7061c8 ; VA=00676B2C
c3_at 0x5b14, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00676B31
c3_at 0x5b16, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00676B33
c3_at 0x5b18, 2, je short 0x676b46 ; VA=00676B35
c3_at 0x5b1a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00676B37
c3_at 0x5b1c, 6, mov edx, dword [dword ebx + 0xfc] ; VA=00676B39
c3_at 0x5b22, 5, call near 0x405454 ; VA=00676B3F
c3_at 0x5b27, 2, jmp short 0x676b55 ; VA=00676B44
c3_at 0x5b29, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00676B46
c3_at 0x5b2b, 6, mov edx, dword [dword 0x8fc930] ; VA=00676B48
c3_at 0x5b31, 2, mov edx, dword [edx] ; VA=00676B4E
c3_at 0x5b33, 5, call near 0x405454 ; VA=00676B50
c3_at 0x5b38, 1, pop esi ; VA=00676B55
c3_at 0x5b39, 1, pop ebx ; VA=00676B56
c3_at 0x5b3a, 1, pop ebp ; VA=00676B57
c3_at 0x5b3b, 3, ret 8 ; VA=00676B58
opaque 0x5b3e, 0x275f5b, 0x1
c3_at 0x5b3f, 1, push ebp ; VA=00676B5C
c3_at 0x5b40, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676B5D
c3_at 0x5b42, 1, push ebx ; VA=00676B5F
c3_at 0x5b43, 1, push esi ; VA=00676B60
c3_at 0x5b44, 1, push edi ; VA=00676B61
c3_at 0x5b45, 3, mov esi, dword [byte ebp + 8] ; VA=00676B62
c3_at 0x5b48, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00676B65
c3_at 0x5b4a, 1, push ebp ; VA=00676B67
c3_at 0x5b4b, 5, push strict dword 0x676bae ; VA=00676B68
c3_at 0x5b50, 3, push dword fs:[eax] ; VA=00676B6D
c3_at 0x5b53, 3, mov dword fs:[eax], esp ; VA=00676B70
c3_at 0x5b56, 5, call near 0x705944 ; VA=00676B73
c3_at 0x5b5b, 3, mov edx, dword [byte ebp + 0xc] ; VA=00676B78
c3_at 0x5b5e, 5, call near 0x7061c8 ; VA=00676B7B
c3_at 0x5b63, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00676B80
c3_at 0x5b65, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00676B82
c3_at 0x5b67, 2, je short 0x676b95 ; VA=00676B84
c3_at 0x5b69, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00676B86
c3_at 0x5b6b, 6, mov edx, dword [dword ebx + 0x17c] ; VA=00676B88
c3_at 0x5b71, 5, call near 0x405454 ; VA=00676B8E
c3_at 0x5b76, 2, jmp short 0x676ba4 ; VA=00676B93
c3_at 0x5b78, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00676B95
c3_at 0x5b7a, 6, mov edx, dword [dword 0x8fc930] ; VA=00676B97
c3_at 0x5b80, 2, mov edx, dword [edx] ; VA=00676B9D
c3_at 0x5b82, 5, call near 0x405454 ; VA=00676B9F
c3_at 0x5b87, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00676BA4
c3_at 0x5b89, 1, pop edx ; VA=00676BA6
c3_at 0x5b8a, 1, pop ecx ; VA=00676BA7
c3_at 0x5b8b, 1, pop ecx ; VA=00676BA8
c3_at 0x5b8c, 3, mov dword fs:[eax], edx ; VA=00676BA9
c3_at 0x5b8f, 2, jmp short 0x676bb8 ; VA=00676BAC
opaque 0x5b91, 0x275fae, 0xa
c3_at 0x5b9b, 1, pop edi ; VA=00676BB8
c3_at 0x5b9c, 1, pop esi ; VA=00676BB9
c3_at 0x5b9d, 1, pop ebx ; VA=00676BBA
c3_at 0x5b9e, 1, pop ebp ; VA=00676BBB
c3_at 0x5b9f, 3, ret 8 ; VA=00676BBC
opaque 0x5ba2, 0x275fbf, 0x1
c3_at 0x5ba3, 1, push ebp ; VA=00676BC0
c3_at 0x5ba4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676BC1
c3_at 0x5ba6, 1, push ebx ; VA=00676BC3
c3_at 0x5ba7, 5, call near 0x705944 ; VA=00676BC4
c3_at 0x5bac, 3, mov edx, dword [byte ebp + 8] ; VA=00676BC9
c3_at 0x5baf, 5, call near 0x7061c8 ; VA=00676BCC
c3_at 0x5bb4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00676BD1
c3_at 0x5bb6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00676BD3
c3_at 0x5bb8, 2, je short 0x676be5 ; VA=00676BD5
c3_at 0x5bba, 6, lea eax, [dword ebx + 0x17c] ; VA=00676BD7
c3_at 0x5bc0, 3, mov edx, dword [byte ebp + 0xc] ; VA=00676BDD
c3_at 0x5bc3, 5, call near 0x405454 ; VA=00676BE0
c3_at 0x5bc8, 1, pop ebx ; VA=00676BE5
c3_at 0x5bc9, 1, pop ebp ; VA=00676BE6
c3_at 0x5bca, 3, ret 8 ; VA=00676BE7
opaque 0x5bcd, 0x275fea, 0x2
c3_at 0x5bcf, 1, push ebp ; VA=00676BEC
c3_at 0x5bd0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676BED
c3_at 0x5bd2, 3, mov eax, dword [byte ebp + 8] ; VA=00676BEF
c3_at 0x5bd5, 3, cmp eax, strict byte 0xb ; VA=00676BF2
c3_at 0x5bd8, 6, ja near 0x676db5 ; VA=00676BF5
c3_at 0x5bde, 7, jmp dword [dword eax*4 + 0x676c02] ; VA=00676BFB
opaque 0x5be5, 0x276002, 0x30
c3_at 0x5c15, 5, call near 0x705944 ; VA=00676C32
c3_at 0x5c1a, 5, call near 0x705dbc ; VA=00676C37
c3_at 0x5c1f, 3, mov eax, dword [byte eax + 0x5c] ; VA=00676C3C
c3_at 0x5c22, 1, push eax ; VA=00676C3F
c3_at 0x5c23, 5, call near 0x705944 ; VA=00676C40
c3_at 0x5c28, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676C45
c3_at 0x5c2b, 3, mov eax, dword [byte eax + 0x68] ; VA=00676C48
c3_at 0x5c2e, 1, pop edx ; VA=00676C4B
c3_at 0x5c2f, 5, call near 0x7424fc ; VA=00676C4C
c3_at 0x5c34, 5, jmp near 0x676dd4 ; VA=00676C51
c3_at 0x5c39, 5, call near 0x705944 ; VA=00676C56
c3_at 0x5c3e, 5, call near 0x705dbc ; VA=00676C5B
c3_at 0x5c43, 3, mov eax, dword [byte eax + 0x64] ; VA=00676C60
c3_at 0x5c46, 1, push eax ; VA=00676C63
c3_at 0x5c47, 5, call near 0x705944 ; VA=00676C64
c3_at 0x5c4c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676C69
c3_at 0x5c4f, 3, mov eax, dword [byte eax + 0x68] ; VA=00676C6C
c3_at 0x5c52, 1, pop edx ; VA=00676C6F
c3_at 0x5c53, 5, call near 0x7424fc ; VA=00676C70
c3_at 0x5c58, 5, jmp near 0x676dd4 ; VA=00676C75
c3_at 0x5c5d, 5, call near 0x705944 ; VA=00676C7A
c3_at 0x5c62, 5, call near 0x705dbc ; VA=00676C7F
c3_at 0x5c67, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676C84
c3_at 0x5c6a, 1, push eax ; VA=00676C87
c3_at 0x5c6b, 5, call near 0x705944 ; VA=00676C88
c3_at 0x5c70, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676C8D
c3_at 0x5c73, 3, mov eax, dword [byte eax + 0x68] ; VA=00676C90
c3_at 0x5c76, 1, pop edx ; VA=00676C93
c3_at 0x5c77, 5, call near 0x7424fc ; VA=00676C94
c3_at 0x5c7c, 5, jmp near 0x676dd4 ; VA=00676C99
c3_at 0x5c81, 5, call near 0x705944 ; VA=00676C9E
c3_at 0x5c86, 5, call near 0x705dbc ; VA=00676CA3
c3_at 0x5c8b, 3, mov eax, dword [byte eax + 0x54] ; VA=00676CA8
c3_at 0x5c8e, 1, push eax ; VA=00676CAB
c3_at 0x5c8f, 5, call near 0x705944 ; VA=00676CAC
c3_at 0x5c94, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676CB1
c3_at 0x5c97, 3, mov eax, dword [byte eax + 0x68] ; VA=00676CB4
c3_at 0x5c9a, 1, pop edx ; VA=00676CB7
c3_at 0x5c9b, 5, call near 0x7424fc ; VA=00676CB8
c3_at 0x5ca0, 5, jmp near 0x676dd4 ; VA=00676CBD
c3_at 0x5ca5, 5, call near 0x705944 ; VA=00676CC2
c3_at 0x5caa, 5, call near 0x705dbc ; VA=00676CC7
c3_at 0x5caf, 3, mov eax, dword [byte eax + 0x60] ; VA=00676CCC
c3_at 0x5cb2, 1, push eax ; VA=00676CCF
c3_at 0x5cb3, 5, call near 0x705944 ; VA=00676CD0
c3_at 0x5cb8, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676CD5
c3_at 0x5cbb, 3, mov eax, dword [byte eax + 0x68] ; VA=00676CD8
c3_at 0x5cbe, 1, pop edx ; VA=00676CDB
c3_at 0x5cbf, 5, call near 0x7424fc ; VA=00676CDC
c3_at 0x5cc4, 5, jmp near 0x676dd4 ; VA=00676CE1
c3_at 0x5cc9, 5, call near 0x705944 ; VA=00676CE6
c3_at 0x5cce, 5, call near 0x705dbc ; VA=00676CEB
c3_at 0x5cd3, 3, mov eax, dword [byte eax + 0x68] ; VA=00676CF0
c3_at 0x5cd6, 1, push eax ; VA=00676CF3
c3_at 0x5cd7, 5, call near 0x705944 ; VA=00676CF4
c3_at 0x5cdc, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676CF9
c3_at 0x5cdf, 3, mov eax, dword [byte eax + 0x68] ; VA=00676CFC
c3_at 0x5ce2, 1, pop edx ; VA=00676CFF
c3_at 0x5ce3, 5, call near 0x7424fc ; VA=00676D00
c3_at 0x5ce8, 5, jmp near 0x676dd4 ; VA=00676D05
c3_at 0x5ced, 5, call near 0x705944 ; VA=00676D0A
c3_at 0x5cf2, 5, call near 0x705dbc ; VA=00676D0F
c3_at 0x5cf7, 3, mov eax, dword [byte eax + 0x50] ; VA=00676D14
c3_at 0x5cfa, 1, push eax ; VA=00676D17
c3_at 0x5cfb, 5, call near 0x705944 ; VA=00676D18
c3_at 0x5d00, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676D1D
c3_at 0x5d03, 3, mov eax, dword [byte eax + 0x68] ; VA=00676D20
c3_at 0x5d06, 1, pop edx ; VA=00676D23
c3_at 0x5d07, 5, call near 0x7424fc ; VA=00676D24
c3_at 0x5d0c, 5, jmp near 0x676dd4 ; VA=00676D29
c3_at 0x5d11, 5, call near 0x705944 ; VA=00676D2E
c3_at 0x5d16, 5, call near 0x705dbc ; VA=00676D33
c3_at 0x5d1b, 3, mov eax, dword [byte eax + 0x58] ; VA=00676D38
c3_at 0x5d1e, 1, push eax ; VA=00676D3B
c3_at 0x5d1f, 5, call near 0x705944 ; VA=00676D3C
c3_at 0x5d24, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676D41
c3_at 0x5d27, 3, mov eax, dword [byte eax + 0x68] ; VA=00676D44
c3_at 0x5d2a, 1, pop edx ; VA=00676D47
c3_at 0x5d2b, 5, call near 0x7424fc ; VA=00676D48
c3_at 0x5d30, 5, jmp near 0x676dd4 ; VA=00676D4D
c3_at 0x5d35, 5, call near 0x705944 ; VA=00676D52
c3_at 0x5d3a, 5, call near 0x705dbc ; VA=00676D57
c3_at 0x5d3f, 3, mov eax, dword [byte eax + 0x70] ; VA=00676D5C
c3_at 0x5d42, 1, push eax ; VA=00676D5F
c3_at 0x5d43, 5, call near 0x705944 ; VA=00676D60
c3_at 0x5d48, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676D65
c3_at 0x5d4b, 3, mov eax, dword [byte eax + 0x68] ; VA=00676D68
c3_at 0x5d4e, 1, pop edx ; VA=00676D6B
c3_at 0x5d4f, 5, call near 0x7424fc ; VA=00676D6C
c3_at 0x5d54, 2, jmp short 0x676dd4 ; VA=00676D71
c3_at 0x5d56, 5, call near 0x705944 ; VA=00676D73
c3_at 0x5d5b, 5, call near 0x705dbc ; VA=00676D78
c3_at 0x5d60, 3, mov eax, dword [byte eax + 0x78] ; VA=00676D7D
c3_at 0x5d63, 1, push eax ; VA=00676D80
c3_at 0x5d64, 5, call near 0x705944 ; VA=00676D81
c3_at 0x5d69, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676D86
c3_at 0x5d6c, 3, mov eax, dword [byte eax + 0x68] ; VA=00676D89
c3_at 0x5d6f, 1, pop edx ; VA=00676D8C
c3_at 0x5d70, 5, call near 0x7424fc ; VA=00676D8D
c3_at 0x5d75, 2, jmp short 0x676dd4 ; VA=00676D92
c3_at 0x5d77, 5, call near 0x705944 ; VA=00676D94
c3_at 0x5d7c, 5, call near 0x705dbc ; VA=00676D99
c3_at 0x5d81, 3, mov eax, dword [byte eax + 0x7c] ; VA=00676D9E
c3_at 0x5d84, 1, push eax ; VA=00676DA1
c3_at 0x5d85, 5, call near 0x705944 ; VA=00676DA2
c3_at 0x5d8a, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676DA7
c3_at 0x5d8d, 3, mov eax, dword [byte eax + 0x68] ; VA=00676DAA
c3_at 0x5d90, 1, pop edx ; VA=00676DAD
c3_at 0x5d91, 5, call near 0x7424fc ; VA=00676DAE
c3_at 0x5d96, 2, jmp short 0x676dd4 ; VA=00676DB3
c3_at 0x5d98, 5, call near 0x705944 ; VA=00676DB5
c3_at 0x5d9d, 5, call near 0x705dbc ; VA=00676DBA
c3_at 0x5da2, 3, mov eax, dword [byte eax + 0x74] ; VA=00676DBF
c3_at 0x5da5, 1, push eax ; VA=00676DC2
c3_at 0x5da6, 5, call near 0x705944 ; VA=00676DC3
c3_at 0x5dab, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676DC8
c3_at 0x5dae, 3, mov eax, dword [byte eax + 0x68] ; VA=00676DCB
c3_at 0x5db1, 1, pop edx ; VA=00676DCE
c3_at 0x5db2, 5, call near 0x7424fc ; VA=00676DCF
c3_at 0x5db7, 1, pop ebp ; VA=00676DD4
c3_at 0x5db8, 3, ret 4 ; VA=00676DD5
c3_at 0x5dbb, 1, push ebx ; VA=00676DD8
c3_at 0x5dbc, 5, call near 0x705944 ; VA=00676DD9
c3_at 0x5dc1, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676DDE
c3_at 0x5dc4, 3, mov ebx, dword [byte eax + 0x68] ; VA=00676DE1
c3_at 0x5dc7, 5, call near 0x705944 ; VA=00676DE4
c3_at 0x5dcc, 5, call near 0x705dbc ; VA=00676DE9
c3_at 0x5dd1, 3, mov eax, dword [byte eax + 0x5c] ; VA=00676DEE
c3_at 0x5dd4, 6, cmp eax, dword [dword ebx + 0x120] ; VA=00676DF1
c3_at 0x5dda, 2, jne short 0x676e00 ; VA=00676DF7
c3_at 0x5ddc, 5, mov eax, strict dword 1 ; VA=00676DF9
c3_at 0x5de1, 1, pop ebx ; VA=00676DFE
c3_at 0x5de2, 1, ret ; VA=00676DFF
c3_at 0x5de3, 5, call near 0x705944 ; VA=00676E00
c3_at 0x5de8, 5, call near 0x705dbc ; VA=00676E05
c3_at 0x5ded, 3, mov eax, dword [byte eax + 0x64] ; VA=00676E0A
c3_at 0x5df0, 6, cmp eax, dword [dword ebx + 0x120] ; VA=00676E0D
c3_at 0x5df6, 2, jne short 0x676e1f ; VA=00676E13
c3_at 0x5df8, 5, mov eax, strict dword 2 ; VA=00676E15
c3_at 0x5dfd, 5, jmp near 0x676f29 ; VA=00676E1A
c3_at 0x5e02, 5, call near 0x705944 ; VA=00676E1F
c3_at 0x5e07, 5, call near 0x705dbc ; VA=00676E24
c3_at 0x5e0c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00676E29
c3_at 0x5e0f, 6, cmp eax, dword [dword ebx + 0x120] ; VA=00676E2C
c3_at 0x5e15, 2, jne short 0x676e3e ; VA=00676E32
c3_at 0x5e17, 5, mov eax, strict dword 3 ; VA=00676E34
c3_at 0x5e1c, 5, jmp near 0x676f29 ; VA=00676E39
c3_at 0x5e21, 5, call near 0x705944 ; VA=00676E3E
c3_at 0x5e26, 5, call near 0x705dbc ; VA=00676E43
c3_at 0x5e2b, 3, mov eax, dword [byte eax + 0x54] ; VA=00676E48
c3_at 0x5e2e, 6, cmp eax, dword [dword ebx + 0x120] ; VA=00676E4B
c3_at 0x5e34, 2, jne short 0x676e5d ; VA=00676E51
c3_at 0x5e36, 5, mov eax, strict dword 4 ; VA=00676E53
c3_at 0x5e3b, 5, jmp near 0x676f29 ; VA=00676E58
c3_at 0x5e40, 5, call near 0x705944 ; VA=00676E5D
c3_at 0x5e45, 5, call near 0x705dbc ; VA=00676E62
c3_at 0x5e4a, 3, mov eax, dword [byte eax + 0x60] ; VA=00676E67
c3_at 0x5e4d, 6, cmp eax, dword [dword ebx + 0x120] ; VA=00676E6A
c3_at 0x5e53, 2, jne short 0x676e7c ; VA=00676E70
c3_at 0x5e55, 5, mov eax, strict dword 5 ; VA=00676E72
c3_at 0x5e5a, 5, jmp near 0x676f29 ; VA=00676E77
c3_at 0x5e5f, 5, call near 0x705944 ; VA=00676E7C
c3_at 0x5e64, 5, call near 0x705dbc ; VA=00676E81
c3_at 0x5e69, 3, mov eax, dword [byte eax + 0x68] ; VA=00676E86
c3_at 0x5e6c, 6, cmp eax, dword [dword ebx + 0x120] ; VA=00676E89
c3_at 0x5e72, 2, jne short 0x676e9b ; VA=00676E8F
c3_at 0x5e74, 5, mov eax, strict dword 6 ; VA=00676E91
c3_at 0x5e79, 5, jmp near 0x676f29 ; VA=00676E96
c3_at 0x5e7e, 5, call near 0x705944 ; VA=00676E9B
c3_at 0x5e83, 5, call near 0x705dbc ; VA=00676EA0
c3_at 0x5e88, 3, mov eax, dword [byte eax + 0x50] ; VA=00676EA5
c3_at 0x5e8b, 6, cmp eax, dword [dword ebx + 0x120] ; VA=00676EA8
c3_at 0x5e91, 2, jne short 0x676eb7 ; VA=00676EAE
c3_at 0x5e93, 5, mov eax, strict dword 7 ; VA=00676EB0
c3_at 0x5e98, 2, jmp short 0x676f29 ; VA=00676EB5
c3_at 0x5e9a, 5, call near 0x705944 ; VA=00676EB7
c3_at 0x5e9f, 5, call near 0x705dbc ; VA=00676EBC
c3_at 0x5ea4, 3, mov eax, dword [byte eax + 0x58] ; VA=00676EC1
c3_at 0x5ea7, 6, cmp eax, dword [dword ebx + 0x120] ; VA=00676EC4
c3_at 0x5ead, 2, jne short 0x676ed3 ; VA=00676ECA
c3_at 0x5eaf, 5, mov eax, strict dword 8 ; VA=00676ECC
c3_at 0x5eb4, 2, jmp short 0x676f29 ; VA=00676ED1
c3_at 0x5eb6, 5, call near 0x705944 ; VA=00676ED3
c3_at 0x5ebb, 5, call near 0x705dbc ; VA=00676ED8
c3_at 0x5ec0, 3, mov eax, dword [byte eax + 0x70] ; VA=00676EDD
c3_at 0x5ec3, 6, cmp eax, dword [dword ebx + 0x120] ; VA=00676EE0
c3_at 0x5ec9, 2, jne short 0x676eef ; VA=00676EE6
c3_at 0x5ecb, 5, mov eax, strict dword 9 ; VA=00676EE8
c3_at 0x5ed0, 2, jmp short 0x676f29 ; VA=00676EED
c3_at 0x5ed2, 5, call near 0x705944 ; VA=00676EEF
c3_at 0x5ed7, 5, call near 0x705dbc ; VA=00676EF4
c3_at 0x5edc, 3, mov eax, dword [byte eax + 0x78] ; VA=00676EF9
c3_at 0x5edf, 6, cmp eax, dword [dword ebx + 0x120] ; VA=00676EFC
c3_at 0x5ee5, 2, jne short 0x676f0b ; VA=00676F02
c3_at 0x5ee7, 5, mov eax, strict dword 0xa ; VA=00676F04
c3_at 0x5eec, 2, jmp short 0x676f29 ; VA=00676F09
c3_at 0x5eee, 5, call near 0x705944 ; VA=00676F0B
c3_at 0x5ef3, 5, call near 0x705dbc ; VA=00676F10
c3_at 0x5ef8, 3, mov eax, dword [byte eax + 0x7c] ; VA=00676F15
c3_at 0x5efb, 6, cmp eax, dword [dword ebx + 0x120] ; VA=00676F18
c3_at 0x5f01, 2, jne short 0x676f27 ; VA=00676F1E
c3_at 0x5f03, 5, mov eax, strict dword 0xb ; VA=00676F20
c3_at 0x5f08, 2, jmp short 0x676f29 ; VA=00676F25
c3_at 0x5f0a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00676F27
c3_at 0x5f0c, 1, pop ebx ; VA=00676F29
c3_at 0x5f0d, 1, ret ; VA=00676F2A
opaque 0x5f0e, 0x27632b, 0x1
c3_at 0x5f0f, 1, push ebp ; VA=00676F2C
c3_at 0x5f10, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676F2D
c3_at 0x5f12, 1, push ebx ; VA=00676F2F
c3_at 0x5f13, 5, call near 0x705944 ; VA=00676F30
c3_at 0x5f18, 3, mov edx, dword [byte ebp + 8] ; VA=00676F35
c3_at 0x5f1b, 5, call near 0x7061c8 ; VA=00676F38
c3_at 0x5f20, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00676F3D
c3_at 0x5f22, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00676F3F
c3_at 0x5f24, 2, je short 0x676f6f ; VA=00676F41
c3_at 0x5f26, 4, cmp byte [byte ebp + 0xc], strict byte 1 ; VA=00676F43
c3_at 0x5f2a, 2, jne short 0x676f5c ; VA=00676F47
c3_at 0x5f2c, 5, mov al, byte [dword 0x676f74] ; VA=00676F49
c3_at 0x5f31, 6, or al, byte [dword ebx + 0x170] ; VA=00676F4E
c3_at 0x5f37, 6, mov byte [dword ebx + 0x170], al ; VA=00676F54
c3_at 0x5f3d, 2, jmp short 0x676f6f ; VA=00676F5A
c3_at 0x5f3f, 5, mov al, byte [dword 0x676f74] ; VA=00676F5C
c3_at 0x5f44, 2, not eax ; VA=00676F61
c3_at 0x5f46, 6, and al, byte [dword ebx + 0x170] ; VA=00676F63
c3_at 0x5f4c, 6, mov byte [dword ebx + 0x170], al ; VA=00676F69
c3_at 0x5f52, 1, pop ebx ; VA=00676F6F
c3_at 0x5f53, 1, pop ebp ; VA=00676F70
c3_at 0x5f54, 3, ret 8 ; VA=00676F71
opaque 0x5f57, 0x276374, 0x1
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00676F2C before sub_00676F78
c3_at 0x5f5b, 1, push ebp ; VA=00676F78
c3_at 0x5f5c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00676F79
c3_at 0x5f5e, 1, push ebx ; VA=00676F7B
c3_at 0x5f5f, 5, call near 0x705944 ; VA=00676F7C
c3_at 0x5f64, 3, mov edx, dword [byte ebp + 8] ; VA=00676F81
c3_at 0x5f67, 5, call near 0x7061c8 ; VA=00676F84
c3_at 0x5f6c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00676F89
c3_at 0x5f6e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00676F8B
c3_at 0x5f70, 6, je near 0x677017 ; VA=00676F8D
c3_at 0x5f76, 4, cmp byte [byte ebp + 0xc], strict byte 1 ; VA=00676F93
c3_at 0x5f7a, 2, jne short 0x676fac ; VA=00676F97
c3_at 0x5f7c, 5, mov al, byte [dword 0x67701c] ; VA=00676F99
c3_at 0x5f81, 6, or al, byte [dword ebx + 0x170] ; VA=00676F9E
c3_at 0x5f87, 6, mov byte [dword ebx + 0x170], al ; VA=00676FA4
c3_at 0x5f8d, 2, jmp short 0x676fbf ; VA=00676FAA
c3_at 0x5f8f, 5, mov al, byte [dword 0x67701c] ; VA=00676FAC
c3_at 0x5f94, 2, not eax ; VA=00676FB1
c3_at 0x5f96, 6, and al, byte [dword ebx + 0x170] ; VA=00676FB3
c3_at 0x5f9c, 6, mov byte [dword ebx + 0x170], al ; VA=00676FB9
c3_at 0x5fa2, 4, cmp byte [byte ebp + 0x10], strict byte 1 ; VA=00676FBF
c3_at 0x5fa6, 2, jne short 0x676fd8 ; VA=00676FC3
c3_at 0x5fa8, 5, mov al, byte [dword 0x677020] ; VA=00676FC5
c3_at 0x5fad, 6, or al, byte [dword ebx + 0x170] ; VA=00676FCA
c3_at 0x5fb3, 6, mov byte [dword ebx + 0x170], al ; VA=00676FD0
c3_at 0x5fb9, 2, jmp short 0x676feb ; VA=00676FD6
c3_at 0x5fbb, 5, mov al, byte [dword 0x677020] ; VA=00676FD8
c3_at 0x5fc0, 2, not eax ; VA=00676FDD
c3_at 0x5fc2, 6, and al, byte [dword ebx + 0x170] ; VA=00676FDF
c3_at 0x5fc8, 6, mov byte [dword ebx + 0x170], al ; VA=00676FE5
c3_at 0x5fce, 4, cmp byte [byte ebp + 0x14], strict byte 1 ; VA=00676FEB
c3_at 0x5fd2, 2, jne short 0x677004 ; VA=00676FEF
c3_at 0x5fd4, 5, mov al, byte [dword 0x677024] ; VA=00676FF1
c3_at 0x5fd9, 6, or al, byte [dword ebx + 0x170] ; VA=00676FF6
c3_at 0x5fdf, 6, mov byte [dword ebx + 0x170], al ; VA=00676FFC
c3_at 0x5fe5, 2, jmp short 0x677017 ; VA=00677002
c3_at 0x5fe7, 5, mov al, byte [dword 0x677024] ; VA=00677004
c3_at 0x5fec, 2, not eax ; VA=00677009
c3_at 0x5fee, 6, and al, byte [dword ebx + 0x170] ; VA=0067700B
c3_at 0x5ff4, 6, mov byte [dword ebx + 0x170], al ; VA=00677011
c3_at 0x5ffa, 1, pop ebx ; VA=00677017
c3_at 0x5ffb, 1, pop ebp ; VA=00677018
c3_at 0x5ffc, 3, ret 0x10 ; VA=00677019
opaque 0x5fff, 0x27641c, 0x1
    dw C3AlignZero30 ; zero alignment before literal Bytes 02 read by Pascal 0x676f78+78 (game-template-bodies-80-20261123)
    db C3AlignZero30 ; zero alignment before literal Bytes 02 read by Pascal 0x676f78+78 (game-template-bodies-80-20261123)
opaque 0x6003, 0x276420, 0x1
    dw C3AlignZero30 ; zero alignment before literal Bytes 04 read by Pascal 0x676f78+122 (game-template-bodies-80-20261123)
    db C3AlignZero30 ; zero alignment before literal Bytes 04 read by Pascal 0x676f78+122 (game-template-bodies-80-20261123)
opaque 0x6007, 0x276424, 0x1
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00676F78 before GetGUIAllowEvents
c3_at 0x600b, 1, push ebp ; VA=00677028
c3_at 0x600c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00677029
c3_at 0x600e, 1, push ebx ; VA=0067702B
c3_at 0x600f, 1, push esi ; VA=0067702C
c3_at 0x6010, 1, push edi ; VA=0067702D
c3_at 0x6011, 3, mov edi, dword [byte ebp + 0x14] ; VA=0067702E
c3_at 0x6014, 3, mov esi, dword [byte ebp + 0x10] ; VA=00677031
c3_at 0x6017, 3, mov ebx, dword [byte ebp + 0xc] ; VA=00677034
c3_at 0x601a, 5, call near 0x705944 ; VA=00677037
c3_at 0x601f, 3, mov edx, dword [byte ebp + 8] ; VA=0067703C
c3_at 0x6022, 5, call near 0x7061c8 ; VA=0067703F
c3_at 0x6027, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00677044
c3_at 0x6029, 2, je short 0x67706e ; VA=00677046
c3_at 0x602b, 7, test byte [dword eax + 0x170], strict byte 1 ; VA=00677048
c3_at 0x6032, 3, setne dl ; VA=0067704F
c3_at 0x6035, 2, mov byte [ebx], dl ; VA=00677052
c3_at 0x6037, 7, test byte [dword eax + 0x170], strict byte 2 ; VA=00677054
c3_at 0x603e, 3, setne dl ; VA=0067705B
c3_at 0x6041, 2, mov byte [esi], dl ; VA=0067705E
c3_at 0x6043, 7, test byte [dword eax + 0x170], strict byte 4 ; VA=00677060
c3_at 0x604a, 3, setne al ; VA=00677067
c3_at 0x604d, 2, mov byte [edi], al ; VA=0067706A
c3_at 0x604f, 2, jmp short 0x677077 ; VA=0067706C
c3_at 0x6051, 3, mov byte [ebx], strict byte 0 ; VA=0067706E
c3_at 0x6054, 3, mov byte [esi], strict byte 0 ; VA=00677071
c3_at 0x6057, 3, mov byte [edi], strict byte 0 ; VA=00677074
c3_at 0x605a, 1, pop edi ; VA=00677077
c3_at 0x605b, 1, pop esi ; VA=00677078
c3_at 0x605c, 1, pop ebx ; VA=00677079
c3_at 0x605d, 1, pop ebp ; VA=0067707A
c3_at 0x605e, 3, ret 0x10 ; VA=0067707B
opaque 0x6061, 0x27647e, 0x2
c3_at 0x6063, 1, push ebp ; VA=00677080
c3_at 0x6064, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00677081
c3_at 0x6066, 1, push ebx ; VA=00677083
c3_at 0x6067, 5, call near 0x705944 ; VA=00677084
c3_at 0x606c, 3, mov edx, dword [byte ebp + 8] ; VA=00677089
c3_at 0x606f, 5, call near 0x7061c8 ; VA=0067708C
c3_at 0x6074, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00677091
c3_at 0x6076, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00677093
c3_at 0x6078, 2, je short 0x6770e7 ; VA=00677095
c3_at 0x607a, 5, mov al, byte [dword 0x6770ec] ; VA=00677097
c3_at 0x607f, 6, mov byte [dword ebx + 0x171], al ; VA=0067709C
c3_at 0x6085, 4, cmp byte [byte ebp + 0xc], strict byte 0 ; VA=006770A2
c3_at 0x6089, 2, je short 0x6770b9 ; VA=006770A6
c3_at 0x608b, 5, mov al, byte [dword 0x6770f0] ; VA=006770A8
c3_at 0x6090, 6, or al, byte [dword ebx + 0x171] ; VA=006770AD
c3_at 0x6096, 6, mov byte [dword ebx + 0x171], al ; VA=006770B3
c3_at 0x609c, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=006770B9
c3_at 0x60a0, 2, je short 0x6770d0 ; VA=006770BD
c3_at 0x60a2, 5, mov al, byte [dword 0x6770f4] ; VA=006770BF
c3_at 0x60a7, 6, or al, byte [dword ebx + 0x171] ; VA=006770C4
c3_at 0x60ad, 6, mov byte [dword ebx + 0x171], al ; VA=006770CA
c3_at 0x60b3, 4, cmp byte [byte ebp + 0x14], strict byte 0 ; VA=006770D0
c3_at 0x60b7, 2, je short 0x6770e7 ; VA=006770D4
c3_at 0x60b9, 5, mov al, byte [dword 0x6770f8] ; VA=006770D6
c3_at 0x60be, 6, or al, byte [dword ebx + 0x171] ; VA=006770DB
c3_at 0x60c4, 6, mov byte [dword ebx + 0x171], al ; VA=006770E1
c3_at 0x60ca, 1, pop ebx ; VA=006770E7
c3_at 0x60cb, 1, pop ebp ; VA=006770E8
c3_at 0x60cc, 3, ret 0x10 ; VA=006770E9
opaque 0x60cf, 0x2764ec, 0x1
    dw C3AlignZero30 ; zero alignment before literal Bytes 01 read by Pascal 0x677080+41 (game-template-bodies-81-20261123)
    db C3AlignZero30 ; zero alignment before literal Bytes 01 read by Pascal 0x677080+41 (game-template-bodies-81-20261123)
opaque 0x60d3, 0x2764f0, 0x1
    dw C3AlignZero30 ; zero alignment before literal Bytes 02 read by Pascal 0x677080+64 (game-template-bodies-81-20261123)
    db C3AlignZero30 ; zero alignment before literal Bytes 02 read by Pascal 0x677080+64 (game-template-bodies-81-20261123)
opaque 0x60d7, 0x2764f4, 0x1
    dw C3AlignZero30 ; zero alignment before literal Bytes 04 read by Pascal 0x677080+87 (game-template-bodies-81-20261123)
    db C3AlignZero30 ; zero alignment before literal Bytes 04 read by Pascal 0x677080+87 (game-template-bodies-81-20261123)
opaque 0x60db, 0x2764f8, 0x1
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00677080 before SetGUIElementMaterial
c3_at 0x60df, 1, push ebp ; VA=006770FC
c3_at 0x60e0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006770FD
c3_at 0x60e2, 1, push ebx ; VA=006770FF
c3_at 0x60e3, 5, call near 0x705944 ; VA=00677100
c3_at 0x60e8, 3, mov edx, dword [byte ebp + 8] ; VA=00677105
c3_at 0x60eb, 5, call near 0x7061c8 ; VA=00677108
c3_at 0x60f0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067710D
c3_at 0x60f2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067710F
c3_at 0x60f4, 2, je short 0x677131 ; VA=00677111
c3_at 0x60f6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00677113
c3_at 0x60f8, 6, mov edx, dword [dword 0x867804] ; VA=00677115
c3_at 0x60fe, 5, call near 0x40470c ; VA=0067711B
c3_at 0x6103, 2, c3rr 0x84, al, al ; test al, al ; VA=00677120
c3_at 0x6105, 2, je short 0x677131 ; VA=00677122
c3_at 0x6107, 3, mov edx, dword [byte ebp + 0xc] ; VA=00677124
c3_at 0x610a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00677127
c3_at 0x610c, 2, mov ecx, dword [eax] ; VA=00677129
c3_at 0x610e, 6, call dword [dword ecx + 0x158] ; VA=0067712B
c3_at 0x6114, 1, pop ebx ; VA=00677131
c3_at 0x6115, 1, pop ebp ; VA=00677132
c3_at 0x6116, 3, ret 8 ; VA=00677133
opaque 0x6119, 0x276536, 0x2
c3_at 0x611b, 1, push ebp ; VA=00677138
c3_at 0x611c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00677139
c3_at 0x611e, 1, push ebx ; VA=0067713B
c3_at 0x611f, 1, push esi ; VA=0067713C
c3_at 0x6120, 3, mov esi, dword [byte ebp + 8] ; VA=0067713D
c3_at 0x6123, 5, call near 0x705944 ; VA=00677140
c3_at 0x6128, 3, mov edx, dword [byte ebp + 0xc] ; VA=00677145
c3_at 0x612b, 5, call near 0x7061c8 ; VA=00677148
c3_at 0x6130, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067714D
c3_at 0x6132, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067714F
c3_at 0x6134, 2, je short 0x67716f ; VA=00677151
c3_at 0x6136, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00677153
c3_at 0x6138, 6, mov edx, dword [dword 0x867804] ; VA=00677155
c3_at 0x613e, 5, call near 0x40470c ; VA=0067715B
c3_at 0x6143, 2, c3rr 0x84, al, al ; test al, al ; VA=00677160
c3_at 0x6145, 2, je short 0x67716f ; VA=00677162
c3_at 0x6147, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00677164
c3_at 0x6149, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00677166
c3_at 0x614b, 5, call near 0x86c89c ; VA=00677168
c3_at 0x6150, 2, jmp short 0x67717e ; VA=0067716D
c3_at 0x6152, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067716F
c3_at 0x6154, 6, mov edx, dword [dword 0x8fc930] ; VA=00677171
c3_at 0x615a, 2, mov edx, dword [edx] ; VA=00677177
c3_at 0x615c, 5, call near 0x405454 ; VA=00677179
c3_at 0x6161, 1, pop esi ; VA=0067717E
c3_at 0x6162, 1, pop ebx ; VA=0067717F
c3_at 0x6163, 1, pop ebp ; VA=00677180
c3_at 0x6164, 3, ret 8 ; VA=00677181
c3_at 0x6167, 1, push ebp ; VA=00677184
c3_at 0x6168, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00677185
c3_at 0x616a, 1, push ebx ; VA=00677187
c3_at 0x616b, 1, push esi ; VA=00677188
c3_at 0x616c, 5, call near 0x705944 ; VA=00677189
c3_at 0x6171, 3, mov edx, dword [byte ebp + 8] ; VA=0067718E
c3_at 0x6174, 5, call near 0x7061c8 ; VA=00677191
c3_at 0x6179, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00677196
c3_at 0x617b, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00677198
c3_at 0x617d, 2, je short 0x6771c3 ; VA=0067719A
c3_at 0x617f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067719C
c3_at 0x6181, 6, mov edx, dword [dword 0x5a6cb4] ; VA=0067719E
c3_at 0x6187, 5, call near 0x40470c ; VA=006771A4
c3_at 0x618c, 2, c3rr 0x84, al, al ; test al, al ; VA=006771A9
c3_at 0x618e, 2, je short 0x6771c3 ; VA=006771AB
c3_at 0x6190, 3, mov edx, dword [byte ebp + 0xc] ; VA=006771AD
c3_at 0x6193, 2, c3rr 0x8b, esi, ebx ; mov esi, ebx ; VA=006771B0
c3_at 0x6195, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006771B2
c3_at 0x6197, 5, call near 0x5a7c44 ; VA=006771B4
c3_at 0x619c, 3, mov edx, dword [byte ebp + 0x10] ; VA=006771B9
c3_at 0x619f, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006771BC
c3_at 0x61a1, 5, call near 0x5a7c14 ; VA=006771BE
c3_at 0x61a6, 1, pop esi ; VA=006771C3
c3_at 0x61a7, 1, pop ebx ; VA=006771C4
c3_at 0x61a8, 1, pop ebp ; VA=006771C5
c3_at 0x61a9, 3, ret 0xc ; VA=006771C6
opaque 0x61ac, 0x2765c9, 0x3
c3_at 0x61af, 1, push ebp ; VA=006771CC
c3_at 0x61b0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006771CD
c3_at 0x61b2, 1, push ebx ; VA=006771CF
c3_at 0x61b3, 1, push esi ; VA=006771D0
c3_at 0x61b4, 3, mov esi, dword [byte ebp + 8] ; VA=006771D1
c3_at 0x61b7, 5, call near 0x705944 ; VA=006771D4
c3_at 0x61bc, 3, mov edx, dword [byte ebp + 0xc] ; VA=006771D9
c3_at 0x61bf, 5, call near 0x7061c8 ; VA=006771DC
c3_at 0x61c4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006771E1
c3_at 0x61c6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006771E3
c3_at 0x61c8, 2, je short 0x677207 ; VA=006771E5
c3_at 0x61ca, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006771E7
c3_at 0x61cc, 6, mov edx, dword [dword 0x5a6cb4] ; VA=006771E9
c3_at 0x61d2, 5, call near 0x40470c ; VA=006771EF
c3_at 0x61d7, 2, c3rr 0x84, al, al ; test al, al ; VA=006771F4
c3_at 0x61d9, 2, je short 0x677207 ; VA=006771F6
c3_at 0x61db, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006771F8
c3_at 0x61dd, 6, mov edx, dword [dword ebx + 0x268] ; VA=006771FA
c3_at 0x61e3, 5, call near 0x405454 ; VA=00677200
c3_at 0x61e8, 2, jmp short 0x677216 ; VA=00677205
c3_at 0x61ea, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00677207
c3_at 0x61ec, 6, mov edx, dword [dword 0x8fc930] ; VA=00677209
c3_at 0x61f2, 2, mov edx, dword [edx] ; VA=0067720F
c3_at 0x61f4, 5, call near 0x405454 ; VA=00677211
c3_at 0x61f9, 1, pop esi ; VA=00677216
c3_at 0x61fa, 1, pop ebx ; VA=00677217
c3_at 0x61fb, 1, pop ebp ; VA=00677218
c3_at 0x61fc, 3, ret 8 ; VA=00677219
c3_at 0x61ff, 1, push ebp ; VA=0067721C
c3_at 0x6200, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067721D
c3_at 0x6202, 1, push ebx ; VA=0067721F
c3_at 0x6203, 1, push esi ; VA=00677220
c3_at 0x6204, 3, mov esi, dword [byte ebp + 8] ; VA=00677221
c3_at 0x6207, 5, call near 0x705944 ; VA=00677224
c3_at 0x620c, 3, mov edx, dword [byte ebp + 0xc] ; VA=00677229
c3_at 0x620f, 5, call near 0x7061c8 ; VA=0067722C
c3_at 0x6214, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00677231
c3_at 0x6216, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00677233
c3_at 0x6218, 2, je short 0x677257 ; VA=00677235
c3_at 0x621a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00677237
c3_at 0x621c, 6, mov edx, dword [dword 0x5a6cb4] ; VA=00677239
c3_at 0x6222, 5, call near 0x40470c ; VA=0067723F
c3_at 0x6227, 2, c3rr 0x84, al, al ; test al, al ; VA=00677244
c3_at 0x6229, 2, je short 0x677257 ; VA=00677246
c3_at 0x622b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00677248
c3_at 0x622d, 6, mov edx, dword [dword ebx + 0x26c] ; VA=0067724A
c3_at 0x6233, 5, call near 0x405454 ; VA=00677250
c3_at 0x6238, 2, jmp short 0x677266 ; VA=00677255
c3_at 0x623a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00677257
c3_at 0x623c, 6, mov edx, dword [dword 0x8fc930] ; VA=00677259
c3_at 0x6242, 2, mov edx, dword [edx] ; VA=0067725F
c3_at 0x6244, 5, call near 0x405454 ; VA=00677261
c3_at 0x6249, 1, pop esi ; VA=00677266
c3_at 0x624a, 1, pop ebx ; VA=00677267
c3_at 0x624b, 1, pop ebp ; VA=00677268
c3_at 0x624c, 3, ret 8 ; VA=00677269
c3_at 0x624f, 1, push ebp ; VA=0067726C
c3_at 0x6250, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067726D
c3_at 0x6252, 1, push ebx ; VA=0067726F
c3_at 0x6253, 5, call near 0x705944 ; VA=00677270
c3_at 0x6258, 3, mov edx, dword [byte ebp + 8] ; VA=00677275
c3_at 0x625b, 5, call near 0x7061c8 ; VA=00677278
c3_at 0x6260, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067727D
c3_at 0x6262, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067727F
c3_at 0x6264, 2, je short 0x6772a8 ; VA=00677281
c3_at 0x6266, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00677283
c3_at 0x6268, 6, mov edx, dword [dword 0x867804] ; VA=00677285
c3_at 0x626e, 5, call near 0x40470c ; VA=0067728B
c3_at 0x6273, 2, c3rr 0x84, al, al ; test al, al ; VA=00677290
c3_at 0x6275, 2, je short 0x6772a8 ; VA=00677292
c3_at 0x6277, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00677294
c3_at 0x6279, 3, mov edx, dword [byte ebp + 0xc] ; VA=00677296
c3_at 0x627c, 6, mov dword [dword eax + 0x25c], edx ; VA=00677299
c3_at 0x6282, 3, mov edx, dword [byte ebp + 0x10] ; VA=0067729F
c3_at 0x6285, 6, mov dword [dword eax + 0x260], edx ; VA=006772A2
c3_at 0x628b, 1, pop ebx ; VA=006772A8
c3_at 0x628c, 1, pop ebp ; VA=006772A9
c3_at 0x628d, 3, ret 0xc ; VA=006772AA
opaque 0x6290, 0x2766ad, 0x3
c3_at 0x6293, 5, call near 0x705944 ; VA=006772B0
c3_at 0x6298, 3, mov eax, dword [byte eax + 0x4c] ; VA=006772B5
c3_at 0x629b, 3, mov eax, dword [byte eax + 0x68] ; VA=006772B8
c3_at 0x629e, 6, mov eax, dword [dword eax + 0xf4] ; VA=006772BB
c3_at 0x62a4, 5, call near 0x425ddc ; VA=006772C1
c3_at 0x62a9, 1, ret ; VA=006772C6
opaque 0x62aa, 0x2766c7, 0x1
c3_at 0x62ab, 1, push ebp ; VA=006772C8
c3_at 0x62ac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006772C9
c3_at 0x62ae, 1, push ebx ; VA=006772CB
c3_at 0x62af, 3, mov ebx, dword [byte ebp + 8] ; VA=006772CC
c3_at 0x62b2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006772CF
c3_at 0x62b4, 2, jl short 0x677324 ; VA=006772D1
c3_at 0x62b6, 5, call near 0x705944 ; VA=006772D3
c3_at 0x62bb, 3, mov eax, dword [byte eax + 0x4c] ; VA=006772D8
c3_at 0x62be, 3, mov eax, dword [byte eax + 0x68] ; VA=006772DB
c3_at 0x62c1, 6, mov eax, dword [dword eax + 0xf4] ; VA=006772DE
c3_at 0x62c7, 5, call near 0x425ddc ; VA=006772E4
c3_at 0x62cc, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=006772E9
c3_at 0x62ce, 2, jge short 0x677324 ; VA=006772EB
c3_at 0x62d0, 5, call near 0x705944 ; VA=006772ED
c3_at 0x62d5, 3, mov eax, dword [byte eax + 0x4c] ; VA=006772F2
c3_at 0x62d8, 3, mov eax, dword [byte eax + 0x68] ; VA=006772F5
c3_at 0x62db, 6, mov eax, dword [dword eax + 0xf4] ; VA=006772F8
c3_at 0x62e1, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006772FE
c3_at 0x62e3, 5, call near 0x849334 ; VA=00677300
c3_at 0x62e8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00677305
c3_at 0x62ea, 5, call near 0x705944 ; VA=00677307
c3_at 0x62ef, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067730C
c3_at 0x62f2, 5, call near 0x710248 ; VA=0067730F
c3_at 0x62f7, 6, mov eax, dword [dword eax + 0x2b8] ; VA=00677314
c3_at 0x62fd, 3, mov edx, dword [byte ebx + 0x14] ; VA=0067731A
c3_at 0x6300, 5, call near 0x869c40 ; VA=0067731D
c3_at 0x6305, 2, jmp short 0x677326 ; VA=00677322
c3_at 0x6307, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00677324
c3_at 0x6309, 1, pop ebx ; VA=00677326
c3_at 0x630a, 1, pop ebp ; VA=00677327
c3_at 0x630b, 3, ret 4 ; VA=00677328
opaque 0x630e, 0x27672b, 0x1
c3_at 0x630f, 1, push ebp ; VA=0067732C
c3_at 0x6310, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067732D
c3_at 0x6312, 5, call near 0x705944 ; VA=0067732F
c3_at 0x6317, 3, mov eax, dword [byte eax + 0x4c] ; VA=00677334
c3_at 0x631a, 3, mov eax, dword [byte eax + 0x68] ; VA=00677337
c3_at 0x631d, 6, mov eax, dword [dword eax + 0xf4] ; VA=0067733A
c3_at 0x6323, 3, mov edx, dword [byte ebp + 8] ; VA=00677340
c3_at 0x6326, 5, call near 0x8493c8 ; VA=00677343
c3_at 0x632b, 1, pop ebp ; VA=00677348
c3_at 0x632c, 3, ret 4 ; VA=00677349
c3_at 0x632f, 1, push ebp ; VA=0067734C
c3_at 0x6330, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067734D
c3_at 0x6332, 1, push ebx ; VA=0067734F
c3_at 0x6333, 1, push esi ; VA=00677350
c3_at 0x6334, 3, mov esi, dword [byte ebp + 8] ; VA=00677351
c3_at 0x6337, 3, mov ebx, dword [byte ebp + 0xc] ; VA=00677354
c3_at 0x633a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00677357
c3_at 0x633c, 2, jl short 0x677399 ; VA=00677359
c3_at 0x633e, 5, call near 0x705944 ; VA=0067735B
c3_at 0x6343, 3, mov eax, dword [byte eax + 0x4c] ; VA=00677360
c3_at 0x6346, 3, mov eax, dword [byte eax + 0x68] ; VA=00677363
c3_at 0x6349, 6, mov eax, dword [dword eax + 0xf4] ; VA=00677366
c3_at 0x634f, 5, call near 0x425ddc ; VA=0067736C
c3_at 0x6354, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=00677371
c3_at 0x6356, 2, jge short 0x677399 ; VA=00677373
c3_at 0x6358, 5, call near 0x705944 ; VA=00677375
c3_at 0x635d, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067737A
c3_at 0x6360, 3, mov eax, dword [byte eax + 0x68] ; VA=0067737D
c3_at 0x6363, 6, mov eax, dword [dword eax + 0xf4] ; VA=00677380
c3_at 0x6369, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00677386
c3_at 0x636b, 5, call near 0x849334 ; VA=00677388
c3_at 0x6370, 3, mov edx, dword [byte eax + 0xc] ; VA=0067738D
c3_at 0x6373, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00677390
c3_at 0x6375, 5, call near 0x405454 ; VA=00677392
c3_at 0x637a, 2, jmp short 0x6773a8 ; VA=00677397
c3_at 0x637c, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00677399
c3_at 0x637e, 6, mov edx, dword [dword 0x8fc930] ; VA=0067739B
c3_at 0x6384, 2, mov edx, dword [edx] ; VA=006773A1
c3_at 0x6386, 5, call near 0x405454 ; VA=006773A3
c3_at 0x638b, 1, pop esi ; VA=006773A8
c3_at 0x638c, 1, pop ebx ; VA=006773A9
c3_at 0x638d, 1, pop ebp ; VA=006773AA
c3_at 0x638e, 3, ret 8 ; VA=006773AB
opaque 0x6391, 0x2767ae, 0x2
c3_at 0x6393, 1, push ebp ; VA=006773B0
c3_at 0x6394, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006773B1
c3_at 0x6396, 1, push ebx ; VA=006773B3
c3_at 0x6397, 1, push esi ; VA=006773B4
c3_at 0x6398, 3, mov esi, dword [byte ebp + 8] ; VA=006773B5
c3_at 0x639b, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006773B8
c3_at 0x639e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006773BB
c3_at 0x63a0, 2, jl short 0x6773fd ; VA=006773BD
c3_at 0x63a2, 5, call near 0x705944 ; VA=006773BF
c3_at 0x63a7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006773C4
c3_at 0x63aa, 3, mov eax, dword [byte eax + 0x68] ; VA=006773C7
c3_at 0x63ad, 6, mov eax, dword [dword eax + 0xf4] ; VA=006773CA
c3_at 0x63b3, 5, call near 0x425ddc ; VA=006773D0
c3_at 0x63b8, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=006773D5
c3_at 0x63ba, 2, jge short 0x6773fd ; VA=006773D7
c3_at 0x63bc, 5, call near 0x705944 ; VA=006773D9
c3_at 0x63c1, 3, mov eax, dword [byte eax + 0x4c] ; VA=006773DE
c3_at 0x63c4, 3, mov eax, dword [byte eax + 0x68] ; VA=006773E1
c3_at 0x63c7, 6, mov eax, dword [dword eax + 0xf4] ; VA=006773E4
c3_at 0x63cd, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006773EA
c3_at 0x63cf, 5, call near 0x849334 ; VA=006773EC
c3_at 0x63d4, 3, mov edx, dword [byte eax + 0x14] ; VA=006773F1
c3_at 0x63d7, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006773F4
c3_at 0x63d9, 5, call near 0x405454 ; VA=006773F6
c3_at 0x63de, 2, jmp short 0x67740c ; VA=006773FB
c3_at 0x63e0, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006773FD
c3_at 0x63e2, 6, mov edx, dword [dword 0x8fc930] ; VA=006773FF
c3_at 0x63e8, 2, mov edx, dword [edx] ; VA=00677405
c3_at 0x63ea, 5, call near 0x405454 ; VA=00677407
c3_at 0x63ef, 1, pop esi ; VA=0067740C
c3_at 0x63f0, 1, pop ebx ; VA=0067740D
c3_at 0x63f1, 1, pop ebp ; VA=0067740E
c3_at 0x63f2, 3, ret 8 ; VA=0067740F
opaque 0x63f5, 0x276812, 0x2
c3_at 0x63f7, 1, push ebp ; VA=00677414
c3_at 0x63f8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00677415
c3_at 0x63fa, 1, push ebx ; VA=00677417
c3_at 0x63fb, 3, mov ebx, dword [byte ebp + 8] ; VA=00677418
c3_at 0x63fe, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067741B
c3_at 0x6400, 2, jl short 0x677456 ; VA=0067741D
c3_at 0x6402, 5, call near 0x705944 ; VA=0067741F
c3_at 0x6407, 3, mov eax, dword [byte eax + 0x4c] ; VA=00677424
c3_at 0x640a, 3, mov eax, dword [byte eax + 0x68] ; VA=00677427
c3_at 0x640d, 6, mov eax, dword [dword eax + 0xf4] ; VA=0067742A
c3_at 0x6413, 5, call near 0x425ddc ; VA=00677430
c3_at 0x6418, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=00677435
c3_at 0x641a, 2, jge short 0x677456 ; VA=00677437
c3_at 0x641c, 5, call near 0x705944 ; VA=00677439
c3_at 0x6421, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067743E
c3_at 0x6424, 3, mov eax, dword [byte eax + 0x68] ; VA=00677441
c3_at 0x6427, 6, mov eax, dword [dword eax + 0xf4] ; VA=00677444
c3_at 0x642d, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0067744A
c3_at 0x642f, 5, call near 0x849334 ; VA=0067744C
c3_at 0x6434, 3, mov al, byte [byte eax + 0x19] ; VA=00677451
c3_at 0x6437, 2, jmp short 0x677458 ; VA=00677454
c3_at 0x6439, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00677456
c3_at 0x643b, 1, pop ebx ; VA=00677458
c3_at 0x643c, 1, pop ebp ; VA=00677459
c3_at 0x643d, 3, ret 4 ; VA=0067745A
opaque 0x6440, 0x27685d, 0x3
c3_at 0x6443, 1, push ebp ; VA=00677460
c3_at 0x6444, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00677461
c3_at 0x6446, 1, push ebx ; VA=00677463
c3_at 0x6447, 3, mov ebx, dword [byte ebp + 8] ; VA=00677464
c3_at 0x644a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00677467
c3_at 0x644c, 2, jl short 0x6774a2 ; VA=00677469
c3_at 0x644e, 5, call near 0x705944 ; VA=0067746B
c3_at 0x6453, 3, mov eax, dword [byte eax + 0x4c] ; VA=00677470
c3_at 0x6456, 3, mov eax, dword [byte eax + 0x68] ; VA=00677473
c3_at 0x6459, 6, mov eax, dword [dword eax + 0xf4] ; VA=00677476
c3_at 0x645f, 5, call near 0x425ddc ; VA=0067747C
c3_at 0x6464, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=00677481
c3_at 0x6466, 2, jge short 0x6774a2 ; VA=00677483
c3_at 0x6468, 5, call near 0x705944 ; VA=00677485
c3_at 0x646d, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067748A
c3_at 0x6470, 3, mov eax, dword [byte eax + 0x68] ; VA=0067748D
c3_at 0x6473, 6, mov eax, dword [dword eax + 0xf4] ; VA=00677490
c3_at 0x6479, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00677496
c3_at 0x647b, 5, call near 0x849334 ; VA=00677498
c3_at 0x6480, 3, mov al, byte [byte eax + 0x18] ; VA=0067749D
c3_at 0x6483, 2, jmp short 0x6774a4 ; VA=006774A0
c3_at 0x6485, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006774A2
c3_at 0x6487, 1, pop ebx ; VA=006774A4
c3_at 0x6488, 1, pop ebp ; VA=006774A5
c3_at 0x6489, 3, ret 4 ; VA=006774A6
opaque 0x648c, 0x2768a9, 0x3
c3_at 0x648f, 1, push ebp ; VA=006774AC
c3_at 0x6490, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006774AD
c3_at 0x6492, 1, push ebx ; VA=006774AF
c3_at 0x6493, 1, push esi ; VA=006774B0
c3_at 0x6494, 3, mov esi, dword [byte ebp + 8] ; VA=006774B1
c3_at 0x6497, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006774B4
c3_at 0x649a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006774B7
c3_at 0x649c, 2, jl short 0x6774f9 ; VA=006774B9
c3_at 0x649e, 5, call near 0x705944 ; VA=006774BB
c3_at 0x64a3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006774C0
c3_at 0x64a6, 3, mov eax, dword [byte eax + 0x68] ; VA=006774C3
c3_at 0x64a9, 6, mov eax, dword [dword eax + 0xf4] ; VA=006774C6
c3_at 0x64af, 5, call near 0x425ddc ; VA=006774CC
c3_at 0x64b4, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=006774D1
c3_at 0x64b6, 2, jge short 0x6774f9 ; VA=006774D3
c3_at 0x64b8, 5, call near 0x705944 ; VA=006774D5
c3_at 0x64bd, 3, mov eax, dword [byte eax + 0x4c] ; VA=006774DA
c3_at 0x64c0, 3, mov eax, dword [byte eax + 0x68] ; VA=006774DD
c3_at 0x64c3, 6, mov eax, dword [dword eax + 0xf4] ; VA=006774E0
c3_at 0x64c9, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006774E6
c3_at 0x64cb, 5, call near 0x849334 ; VA=006774E8
c3_at 0x64d0, 3, mov edx, dword [byte eax + 0x48] ; VA=006774ED
c3_at 0x64d3, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006774F0
c3_at 0x64d5, 5, call near 0x405454 ; VA=006774F2
c3_at 0x64da, 2, jmp short 0x677508 ; VA=006774F7
c3_at 0x64dc, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006774F9
c3_at 0x64de, 6, mov edx, dword [dword 0x8fc930] ; VA=006774FB
c3_at 0x64e4, 2, mov edx, dword [edx] ; VA=00677501
c3_at 0x64e6, 5, call near 0x405454 ; VA=00677503
c3_at 0x64eb, 1, pop esi ; VA=00677508
c3_at 0x64ec, 1, pop ebx ; VA=00677509
c3_at 0x64ed, 1, pop ebp ; VA=0067750A
c3_at 0x64ee, 3, ret 8 ; VA=0067750B
opaque 0x64f1, 0x27690e, 0x2
c3_at 0x64f3, 1, push ebp ; VA=00677510
c3_at 0x64f4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00677511
c3_at 0x64f6, 1, push ebx ; VA=00677513
c3_at 0x64f7, 3, mov ebx, dword [byte ebp + 8] ; VA=00677514
c3_at 0x64fa, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00677517
c3_at 0x64fc, 2, jl short 0x677552 ; VA=00677519
c3_at 0x64fe, 5, call near 0x705944 ; VA=0067751B
c3_at 0x6503, 3, mov eax, dword [byte eax + 0x4c] ; VA=00677520
c3_at 0x6506, 3, mov eax, dword [byte eax + 0x68] ; VA=00677523
c3_at 0x6509, 6, mov eax, dword [dword eax + 0xf4] ; VA=00677526
c3_at 0x650f, 5, call near 0x425ddc ; VA=0067752C
c3_at 0x6514, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=00677531
c3_at 0x6516, 2, jge short 0x677552 ; VA=00677533
c3_at 0x6518, 5, call near 0x705944 ; VA=00677535
c3_at 0x651d, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067753A
c3_at 0x6520, 3, mov eax, dword [byte eax + 0x68] ; VA=0067753D
c3_at 0x6523, 6, mov eax, dword [dword eax + 0xf4] ; VA=00677540
c3_at 0x6529, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00677546
c3_at 0x652b, 5, call near 0x849334 ; VA=00677548
c3_at 0x6530, 3, mov al, byte [byte eax + 0x4c] ; VA=0067754D
c3_at 0x6533, 2, jmp short 0x677554 ; VA=00677550
c3_at 0x6535, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00677552
c3_at 0x6537, 1, pop ebx ; VA=00677554
c3_at 0x6538, 1, pop ebp ; VA=00677555
c3_at 0x6539, 3, ret 4 ; VA=00677556
opaque 0x653c, 0x276959, 0x3
c3_at 0x653f, 1, push ebp ; VA=0067755C
c3_at 0x6540, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067755D
c3_at 0x6542, 1, push ebx ; VA=0067755F
c3_at 0x6543, 3, mov ebx, dword [byte ebp + 8] ; VA=00677560
c3_at 0x6546, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00677563
c3_at 0x6548, 2, jl short 0x6775a4 ; VA=00677565
c3_at 0x654a, 5, call near 0x705944 ; VA=00677567
c3_at 0x654f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067756C
c3_at 0x6552, 3, mov eax, dword [byte eax + 0x68] ; VA=0067756F
c3_at 0x6555, 6, mov eax, dword [dword eax + 0xf4] ; VA=00677572
c3_at 0x655b, 5, call near 0x425ddc ; VA=00677578
c3_at 0x6560, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=0067757D
c3_at 0x6562, 2, jge short 0x6775a4 ; VA=0067757F
c3_at 0x6564, 5, call near 0x705944 ; VA=00677581
c3_at 0x6569, 3, mov eax, dword [byte eax + 0x4c] ; VA=00677586
c3_at 0x656c, 3, mov eax, dword [byte eax + 0x68] ; VA=00677589
c3_at 0x656f, 6, mov eax, dword [dword eax + 0xf4] ; VA=0067758C
c3_at 0x6575, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00677592
c3_at 0x6577, 5, call near 0x849334 ; VA=00677594
c3_at 0x657c, 3, add eax, strict byte 0x48 ; VA=00677599
c3_at 0x657f, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067759C
c3_at 0x6582, 5, call near 0x405454 ; VA=0067759F
c3_at 0x6587, 1, pop ebx ; VA=006775A4
c3_at 0x6588, 1, pop ebp ; VA=006775A5
c3_at 0x6589, 3, ret 8 ; VA=006775A6
opaque 0x658c, 0x2769a9, 0x3
c3_at 0x658f, 1, push ebp ; VA=006775AC
c3_at 0x6590, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006775AD
c3_at 0x6592, 1, push ebx ; VA=006775AF
c3_at 0x6593, 5, call near 0x705944 ; VA=006775B0
c3_at 0x6598, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006775B5
c3_at 0x659c, 2, je short 0x6775ec ; VA=006775B9
c3_at 0x659e, 5, call near 0x705944 ; VA=006775BB
c3_at 0x65a3, 3, mov edx, dword [byte ebp + 8] ; VA=006775C0
c3_at 0x65a6, 5, call near 0x7061c8 ; VA=006775C3
c3_at 0x65ab, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006775C8
c3_at 0x65ad, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006775CA
c3_at 0x65af, 2, je short 0x6775ec ; VA=006775CC
c3_at 0x65b1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006775CE
c3_at 0x65b3, 6, mov edx, dword [dword 0x57d4ec] ; VA=006775D0
c3_at 0x65b9, 5, call near 0x40470c ; VA=006775D6
c3_at 0x65be, 2, c3rr 0x84, al, al ; test al, al ; VA=006775DB
c3_at 0x65c0, 2, je short 0x6775ec ; VA=006775DD
c3_at 0x65c2, 3, mov dl, byte [byte ebp + 0xc] ; VA=006775DF
c3_at 0x65c5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006775E2
c3_at 0x65c7, 2, mov ecx, dword [eax] ; VA=006775E4
c3_at 0x65c9, 6, call dword [dword ecx + 0x170] ; VA=006775E6
c3_at 0x65cf, 1, pop ebx ; VA=006775EC
c3_at 0x65d0, 1, pop ebp ; VA=006775ED
c3_at 0x65d1, 3, ret 8 ; VA=006775EE
opaque 0x65d4, 0x2769f1, 0x3
c3_at 0x65d7, 1, push ebp ; VA=006775F4
c3_at 0x65d8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006775F5
c3_at 0x65da, 1, push ebx ; VA=006775F7
c3_at 0x65db, 5, call near 0x705944 ; VA=006775F8
c3_at 0x65e0, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006775FD
c3_at 0x65e4, 2, je short 0x677631 ; VA=00677601
c3_at 0x65e6, 5, call near 0x705944 ; VA=00677603
c3_at 0x65eb, 3, mov edx, dword [byte ebp + 8] ; VA=00677608
c3_at 0x65ee, 5, call near 0x7061c8 ; VA=0067760B
c3_at 0x65f3, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00677610
c3_at 0x65f5, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00677612
c3_at 0x65f7, 2, je short 0x67762f ; VA=00677614
c3_at 0x65f9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00677616
c3_at 0x65fb, 6, mov edx, dword [dword 0x57d4ec] ; VA=00677618
c3_at 0x6601, 5, call near 0x40470c ; VA=0067761E
c3_at 0x6606, 2, c3rr 0x84, al, al ; test al, al ; VA=00677623
c3_at 0x6608, 2, je short 0x67762f ; VA=00677625
c3_at 0x660a, 6, mov bl, byte [dword ebx + 0x284] ; VA=00677627
c3_at 0x6610, 2, jmp short 0x677631 ; VA=0067762D
c3_at 0x6612, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=0067762F
c3_at 0x6614, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00677631
c3_at 0x6616, 1, pop ebx ; VA=00677633
c3_at 0x6617, 1, pop ebp ; VA=00677634
c3_at 0x6618, 3, ret 4 ; VA=00677635
c3_at 0x661b, 1, push ebp ; VA=00677638
c3_at 0x661c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00677639
c3_at 0x661e, 3, add esp, strict byte -8 ; VA=0067763B
c3_at 0x6621, 1, push ebx ; VA=0067763E
c3_at 0x6622, 1, push esi ; VA=0067763F
c3_at 0x6623, 3, mov esi, dword [byte ebp + 0x10] ; VA=00677640
c3_at 0x6626, 3, mov ebx, dword [byte ebp + 8] ; VA=00677643
c3_at 0x6629, 5, call near 0x705944 ; VA=00677646
c3_at 0x662e, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067764B
c3_at 0x6631, 5, call near 0x710248 ; VA=0067764E
c3_at 0x6636, 6, mov eax, dword [dword eax + 0x26c] ; VA=00677653
c3_at 0x663c, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00677659
c3_at 0x663e, 5, call near 0x5a4734 ; VA=0067765B
c3_at 0x6643, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00677660
c3_at 0x6645, 2, je short 0x677679 ; VA=00677662
c3_at 0x6647, 3, mov edx, dword [byte ebp + 0x14] ; VA=00677664
c3_at 0x664a, 1, push edx ; VA=00677667
c3_at 0x664b, 2, push strict byte 0 ; VA=00677668
c3_at 0x664d, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=0067766A
c3_at 0x664f, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067766C
c3_at 0x6652, 3, mov eax, dword [byte eax + 0xc] ; VA=0067766F
c3_at 0x6655, 5, call near 0x53c558 ; VA=00677672
c3_at 0x665a, 2, jmp short 0x6776d1 ; VA=00677677
c3_at 0x665c, 5, call near 0x705944 ; VA=00677679
c3_at 0x6661, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067767E
c3_at 0x6664, 3, mov eax, dword [byte eax + 0x50] ; VA=00677681
c3_at 0x6667, 6, mov eax, dword [dword eax + 0x100] ; VA=00677684
c3_at 0x666d, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0067768A
c3_at 0x666f, 5, call near 0x5a566c ; VA=0067768C
c3_at 0x6674, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00677691
c3_at 0x6676, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00677693
c3_at 0x6678, 2, je short 0x6776c6 ; VA=00677695
c3_at 0x667a, 3, lea eax, [byte ebp - 8] ; VA=00677697
c3_at 0x667d, 1, push eax ; VA=0067769A
c3_at 0x667e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067769B
c3_at 0x6680, 5, call near 0x5a4e78 ; VA=0067769D
c3_at 0x6685, 3, lea ecx, [byte ebp - 4] ; VA=006776A2
c3_at 0x6688, 3, mov edx, dword [byte ebp + 0xc] ; VA=006776A5
c3_at 0x668b, 5, call near 0x53f068 ; VA=006776A8
c3_at 0x6690, 3, push dword [byte ebp - 4] ; VA=006776AD
c3_at 0x6693, 5, call near 0x4a6a5c ; VA=006776B0
c3_at 0x6698, 2, mov dword [esi], eax ; VA=006776B5
c3_at 0x669a, 3, push dword [byte ebp - 8] ; VA=006776B7
c3_at 0x669d, 5, call near 0x4a6a5c ; VA=006776BA
c3_at 0x66a2, 3, mov edx, dword [byte ebp + 0x14] ; VA=006776BF
c3_at 0x66a5, 2, mov dword [edx], eax ; VA=006776C2
c3_at 0x66a7, 2, jmp short 0x6776d1 ; VA=006776C4
c3_at 0x66a9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006776C6
c3_at 0x66ab, 2, mov dword [esi], eax ; VA=006776C8
c3_at 0x66ad, 3, mov eax, dword [byte ebp + 0x14] ; VA=006776CA
c3_at 0x66b0, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006776CD
c3_at 0x66b2, 2, mov dword [eax], edx ; VA=006776CF
c3_at 0x66b4, 1, pop esi ; VA=006776D1
c3_at 0x66b5, 1, pop ebx ; VA=006776D2
c3_at 0x66b6, 1, pop ecx ; VA=006776D3
c3_at 0x66b7, 1, pop ecx ; VA=006776D4
c3_at 0x66b8, 1, pop ebp ; VA=006776D5
c3_at 0x66b9, 3, ret 0x10 ; VA=006776D6
opaque 0x66bc, 0x276ad9, 0x3
c3_at 0x66bf, 1, push ebp ; VA=006776DC
c3_at 0x66c0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006776DD
c3_at 0x66c2, 3, add esp, strict byte -0xc ; VA=006776DF
c3_at 0x66c5, 1, push ebx ; VA=006776E2
c3_at 0x66c6, 1, push esi ; VA=006776E3
c3_at 0x66c7, 1, push edi ; VA=006776E4
c3_at 0x66c8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006776E5
c3_at 0x66ca, 3, mov dword [byte ebp - 0xc], eax ; VA=006776E7
c3_at 0x66cd, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006776EA
c3_at 0x66d0, 3, mov edi, dword [byte ebp + 8] ; VA=006776ED
c3_at 0x66d3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006776F0
c3_at 0x66d5, 1, push ebp ; VA=006776F2
c3_at 0x66d6, 5, push strict dword 0x6777cf ; VA=006776F3
c3_at 0x66db, 3, push dword fs:[eax] ; VA=006776F8
c3_at 0x66de, 3, mov dword fs:[eax], esp ; VA=006776FB
c3_at 0x66e1, 5, call near 0x705944 ; VA=006776FE
c3_at 0x66e6, 3, mov eax, dword [byte eax + 0x4c] ; VA=00677703
c3_at 0x66e9, 5, call near 0x710248 ; VA=00677706
c3_at 0x66ee, 6, mov eax, dword [dword eax + 0x26c] ; VA=0067770B
c3_at 0x66f4, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00677711
c3_at 0x66f6, 5, call near 0x5a4734 ; VA=00677713
c3_at 0x66fb, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00677718
c3_at 0x66fd, 5, mov ecx, strict dword 0xff ; VA=0067771A
c3_at 0x6702, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0067771F
c3_at 0x6704, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00677721
c3_at 0x6706, 5, call near 0x4a6e54 ; VA=00677723
c3_at 0x670b, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00677728
c3_at 0x670d, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0067772A
c3_at 0x670f, 2, je short 0x677755 ; VA=0067772C
c3_at 0x6711, 3, mov eax, dword [byte ebp + 0x14] ; VA=0067772E
c3_at 0x6714, 1, push eax ; VA=00677731
c3_at 0x6715, 2, push strict byte 0 ; VA=00677732
c3_at 0x6717, 3, lea eax, [byte ebp - 0xc] ; VA=00677734
c3_at 0x671a, 6, mov edx, dword [dword 0x8fc6d8] ; VA=00677737
c3_at 0x6720, 3, mov edx, dword [edx + ebx*4] ; VA=0067773D
c3_at 0x6723, 5, call near 0x405688 ; VA=00677740
c3_at 0x6728, 3, mov edx, dword [byte ebp - 0xc] ; VA=00677745
c3_at 0x672b, 3, mov ecx, dword [byte ebp + 0x10] ; VA=00677748
c3_at 0x672e, 3, mov eax, dword [byte esi + 0xc] ; VA=0067774B
c3_at 0x6731, 5, call near 0x53c558 ; VA=0067774E
c3_at 0x6736, 2, jmp short 0x6777b9 ; VA=00677753
c3_at 0x6738, 5, call near 0x705944 ; VA=00677755
c3_at 0x673d, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067775A
c3_at 0x6740, 3, mov eax, dword [byte eax + 0x50] ; VA=0067775D
c3_at 0x6743, 6, mov eax, dword [dword eax + 0x100] ; VA=00677760
c3_at 0x6749, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00677766
c3_at 0x674b, 5, call near 0x5a566c ; VA=00677768
c3_at 0x6750, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0067776D
c3_at 0x6752, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0067776F
c3_at 0x6754, 2, je short 0x6777ab ; VA=00677771
c3_at 0x6756, 3, lea eax, [byte ebp - 8] ; VA=00677773
c3_at 0x6759, 1, push eax ; VA=00677776
c3_at 0x675a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00677777
c3_at 0x675c, 5, call near 0x5a4e78 ; VA=00677779
c3_at 0x6761, 3, lea ecx, [byte ebp - 4] ; VA=0067777E
c3_at 0x6764, 6, mov edx, dword [dword 0x8fc6d8] ; VA=00677781
c3_at 0x676a, 3, mov edx, dword [edx + ebx*4] ; VA=00677787
c3_at 0x676d, 5, call near 0x53eedc ; VA=0067778A
c3_at 0x6772, 3, push dword [byte ebp - 4] ; VA=0067778F
c3_at 0x6775, 5, call near 0x4a6a5c ; VA=00677792
c3_at 0x677a, 3, mov edx, dword [byte ebp + 0x10] ; VA=00677797
c3_at 0x677d, 2, mov dword [edx], eax ; VA=0067779A
c3_at 0x677f, 3, push dword [byte ebp - 8] ; VA=0067779C
c3_at 0x6782, 5, call near 0x4a6a5c ; VA=0067779F
c3_at 0x6787, 3, mov edx, dword [byte ebp + 0x14] ; VA=006777A4
c3_at 0x678a, 2, mov dword [edx], eax ; VA=006777A7
c3_at 0x678c, 2, jmp short 0x6777b9 ; VA=006777A9
c3_at 0x678e, 3, mov eax, dword [byte ebp + 0x10] ; VA=006777AB
c3_at 0x6791, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006777AE
c3_at 0x6793, 2, mov dword [eax], edx ; VA=006777B0
c3_at 0x6795, 3, mov eax, dword [byte ebp + 0x14] ; VA=006777B2
c3_at 0x6798, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006777B5
c3_at 0x679a, 2, mov dword [eax], edx ; VA=006777B7
c3_at 0x679c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006777B9
c3_at 0x679e, 1, pop edx ; VA=006777BB
c3_at 0x679f, 1, pop ecx ; VA=006777BC
c3_at 0x67a0, 1, pop ecx ; VA=006777BD
c3_at 0x67a1, 3, mov dword fs:[eax], edx ; VA=006777BE
c3_at 0x67a4, 5, push strict dword 0x6777d6 ; VA=006777C1
c3_at 0x67a9, 3, lea eax, [byte ebp - 0xc] ; VA=006777C6
c3_at 0x67ac, 5, call near 0x405400 ; VA=006777C9
c3_at 0x67b1, 1, ret ; VA=006777CE
opaque 0x67b2, 0x276bcf, 0x11
c3_at 0x67c3, 1, push ebp ; VA=006777E0
c3_at 0x67c4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006777E1
c3_at 0x67c6, 1, push ebx ; VA=006777E3
c3_at 0x67c7, 1, push esi ; VA=006777E4
c3_at 0x67c8, 3, mov esi, dword [byte ebp + 8] ; VA=006777E5
c3_at 0x67cb, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006777E8
c3_at 0x67cd, 5, call near 0x705944 ; VA=006777EA
c3_at 0x67d2, 3, mov eax, dword [byte eax + 0x4c] ; VA=006777EF
c3_at 0x67d5, 5, call near 0x710248 ; VA=006777F2
c3_at 0x67da, 6, mov eax, dword [dword eax + 0x26c] ; VA=006777F7
c3_at 0x67e0, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006777FD
c3_at 0x67e2, 5, call near 0x5a4734 ; VA=006777FF
c3_at 0x67e7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00677804
c3_at 0x67e9, 2, je short 0x677810 ; VA=00677806
c3_at 0x67eb, 3, mov eax, dword [byte eax + 0xc] ; VA=00677808
c3_at 0x67ee, 3, mov ebx, dword [byte eax + 0x48] ; VA=0067780B
c3_at 0x67f1, 2, jmp short 0x677842 ; VA=0067780E
c3_at 0x67f3, 5, call near 0x705944 ; VA=00677810
c3_at 0x67f8, 3, mov eax, dword [byte eax + 0x4c] ; VA=00677815
c3_at 0x67fb, 3, mov eax, dword [byte eax + 0x50] ; VA=00677818
c3_at 0x67fe, 6, mov eax, dword [dword eax + 0x100] ; VA=0067781B
c3_at 0x6804, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00677821
c3_at 0x6806, 5, call near 0x5a566c ; VA=00677823
c3_at 0x680b, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00677828
c3_at 0x680d, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0067782A
c3_at 0x680f, 2, je short 0x677842 ; VA=0067782C
c3_at 0x6811, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067782E
c3_at 0x6813, 5, call near 0x5a4e78 ; VA=00677830
c3_at 0x6818, 6, push dword [dword eax + 0xd4] ; VA=00677835
c3_at 0x681e, 5, call near 0x4a6a5c ; VA=0067783B
c3_at 0x6823, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00677840
c3_at 0x6825, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00677842
c3_at 0x6827, 1, pop esi ; VA=00677844
c3_at 0x6828, 1, pop ebx ; VA=00677845
c3_at 0x6829, 1, pop ebp ; VA=00677846
c3_at 0x682a, 3, ret 4 ; VA=00677847
opaque 0x682d, 0x276c4a, 0x2
c3_at 0x682f, 1, push ebp ; VA=0067784C
c3_at 0x6830, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067784D
c3_at 0x6832, 1, push ebx ; VA=0067784F
c3_at 0x6833, 3, mov ebx, dword [byte ebp + 8] ; VA=00677850
c3_at 0x6836, 5, call near 0x705944 ; VA=00677853
c3_at 0x683b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00677858
c3_at 0x683e, 5, call near 0x710248 ; VA=0067785B
c3_at 0x6843, 6, mov eax, dword [dword eax + 0x26c] ; VA=00677860
c3_at 0x6849, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00677866
c3_at 0x684b, 5, call near 0x5a4734 ; VA=00677868
c3_at 0x6850, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067786D
c3_at 0x6852, 2, je short 0x67787c ; VA=0067786F
c3_at 0x6854, 3, mov eax, dword [byte eax + 0xc] ; VA=00677871
c3_at 0x6857, 3, mov edx, dword [byte ebp + 0xc] ; VA=00677874
c3_at 0x685a, 3, mov dword [byte eax + 0x48], edx ; VA=00677877
c3_at 0x685d, 2, jmp short 0x6778b0 ; VA=0067787A
c3_at 0x685f, 5, call near 0x705944 ; VA=0067787C
c3_at 0x6864, 3, mov eax, dword [byte eax + 0x4c] ; VA=00677881
c3_at 0x6867, 3, mov eax, dword [byte eax + 0x50] ; VA=00677884
c3_at 0x686a, 6, mov eax, dword [dword eax + 0x100] ; VA=00677887
c3_at 0x6870, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0067788D
c3_at 0x6872, 5, call near 0x5a566c ; VA=0067788F
c3_at 0x6877, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00677894
c3_at 0x6879, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00677896
c3_at 0x687b, 2, je short 0x6778b0 ; VA=00677898
c3_at 0x687d, 3, fild dword [byte ebp + 0xc] ; VA=0067789A
c3_at 0x6880, 3, add esp, strict byte -4 ; VA=0067789D
c3_at 0x6883, 3, fstp dword [esp] ; VA=006778A0
c3_at 0x6886, 1, wait ; VA=006778A3
c3_at 0x6887, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006778A4
c3_at 0x6889, 5, call near 0x5a4e78 ; VA=006778A6
c3_at 0x688e, 5, call near 0x540464 ; VA=006778AB
c3_at 0x6893, 1, pop ebx ; VA=006778B0
c3_at 0x6894, 1, pop ebp ; VA=006778B1
c3_at 0x6895, 3, ret 8 ; VA=006778B2
opaque 0x6898, 0x276cb5, 0x3
c3_at 0x689b, 1, push ebp ; VA=006778B8
c3_at 0x689c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006778B9
c3_at 0x689e, 1, push ebx ; VA=006778BB
c3_at 0x689f, 1, push esi ; VA=006778BC
c3_at 0x68a0, 3, mov ebx, dword [byte ebp + 8] ; VA=006778BD
c3_at 0x68a3, 5, call near 0x705944 ; VA=006778C0
c3_at 0x68a8, 3, mov eax, dword [byte eax + 0x4c] ; VA=006778C5
c3_at 0x68ab, 5, call near 0x710248 ; VA=006778C8
c3_at 0x68b0, 6, mov eax, dword [dword eax + 0x26c] ; VA=006778CD
c3_at 0x68b6, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006778D3
c3_at 0x68b8, 5, call near 0x5a4734 ; VA=006778D5
c3_at 0x68bd, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006778DA
c3_at 0x68bf, 2, je short 0x6778ed ; VA=006778DC
c3_at 0x68c1, 3, mov edx, dword [byte ebp + 0xc] ; VA=006778DE
c3_at 0x68c4, 3, mov eax, dword [byte eax + 0xc] ; VA=006778E1
c3_at 0x68c7, 5, call near 0x53c318 ; VA=006778E4
c3_at 0x68cc, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006778E9
c3_at 0x68ce, 2, jmp short 0x67791f ; VA=006778EB
c3_at 0x68d0, 5, call near 0x705944 ; VA=006778ED
c3_at 0x68d5, 3, mov eax, dword [byte eax + 0x4c] ; VA=006778F2
c3_at 0x68d8, 3, mov eax, dword [byte eax + 0x50] ; VA=006778F5
c3_at 0x68db, 6, mov eax, dword [dword eax + 0x100] ; VA=006778F8
c3_at 0x68e1, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006778FE
c3_at 0x68e3, 5, call near 0x5a566c ; VA=00677900
c3_at 0x68e8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00677905
c3_at 0x68ea, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00677907
c3_at 0x68ec, 2, je short 0x67791f ; VA=00677909
c3_at 0x68ee, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067790B
c3_at 0x68f0, 5, call near 0x5a4e78 ; VA=0067790D
c3_at 0x68f5, 6, push dword [dword eax + 0xfc] ; VA=00677912
c3_at 0x68fb, 5, call near 0x4a6a5c ; VA=00677918
c3_at 0x6900, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0067791D
c3_at 0x6902, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067791F
c3_at 0x6904, 1, pop esi ; VA=00677921
c3_at 0x6905, 1, pop ebx ; VA=00677922
c3_at 0x6906, 1, pop ebp ; VA=00677923
c3_at 0x6907, 3, ret 8 ; VA=00677924
opaque 0x690a, 0x276d27, 0x1
c3_at 0x690b, 1, push ebp ; VA=00677928
c3_at 0x690c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00677929
c3_at 0x690e, 1, push ebx ; VA=0067792B
c3_at 0x690f, 3, mov ebx, dword [byte ebp + 8] ; VA=0067792C
c3_at 0x6912, 5, call near 0x705944 ; VA=0067792F
c3_at 0x6917, 3, mov eax, dword [byte eax + 0x4c] ; VA=00677934
c3_at 0x691a, 5, call near 0x710248 ; VA=00677937
c3_at 0x691f, 6, mov eax, dword [dword eax + 0x26c] ; VA=0067793C
c3_at 0x6925, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00677942
c3_at 0x6927, 5, call near 0x5a4734 ; VA=00677944
c3_at 0x692c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00677949
c3_at 0x692e, 2, je short 0x67795d ; VA=0067794B
c3_at 0x6930, 3, mov ecx, dword [byte ebp + 0x10] ; VA=0067794D
c3_at 0x6933, 3, mov edx, dword [byte ebp + 0xc] ; VA=00677950
c3_at 0x6936, 3, mov eax, dword [byte eax + 0xc] ; VA=00677953
c3_at 0x6939, 5, call near 0x53c32c ; VA=00677956
c3_at 0x693e, 2, jmp short 0x67798c ; VA=0067795B
c3_at 0x6940, 5, call near 0x705944 ; VA=0067795D
c3_at 0x6945, 3, mov eax, dword [byte eax + 0x4c] ; VA=00677962
c3_at 0x6948, 3, mov eax, dword [byte eax + 0x50] ; VA=00677965
c3_at 0x694b, 6, mov eax, dword [dword eax + 0x100] ; VA=00677968
c3_at 0x6951, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0067796E
c3_at 0x6953, 5, call near 0x5a566c ; VA=00677970
c3_at 0x6958, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00677975
c3_at 0x695a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00677977
c3_at 0x695c, 2, je short 0x67798c ; VA=00677979
c3_at 0x695e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067797B
c3_at 0x6960, 5, call near 0x5a4e78 ; VA=0067797D
c3_at 0x6965, 3, fild dword [byte ebp + 0x10] ; VA=00677982
c3_at 0x6968, 6, fstp dword [dword eax + 0xfc] ; VA=00677985
c3_at 0x696e, 1, wait ; VA=0067798B
c3_at 0x696f, 1, pop ebx ; VA=0067798C
c3_at 0x6970, 1, pop ebp ; VA=0067798D
c3_at 0x6971, 3, ret 0xc ; VA=0067798E
opaque 0x6974, 0x276d91, 0x3
c3_at 0x6977, 1, push ebp ; VA=00677994
c3_at 0x6978, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00677995
c3_at 0x697a, 1, push ebx ; VA=00677997
c3_at 0x697b, 1, push esi ; VA=00677998
c3_at 0x697c, 3, mov ebx, dword [byte ebp + 8] ; VA=00677999
c3_at 0x697f, 5, call near 0x705944 ; VA=0067799C
c3_at 0x6984, 3, mov eax, dword [byte eax + 0x4c] ; VA=006779A1
c3_at 0x6987, 5, call near 0x710248 ; VA=006779A4
c3_at 0x698c, 6, mov eax, dword [dword eax + 0x26c] ; VA=006779A9
c3_at 0x6992, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006779AF
c3_at 0x6994, 5, call near 0x5a4734 ; VA=006779B1
c3_at 0x6999, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006779B6
c3_at 0x699b, 2, je short 0x6779c9 ; VA=006779B8
c3_at 0x699d, 3, mov edx, dword [byte ebp + 0xc] ; VA=006779BA
c3_at 0x69a0, 3, mov eax, dword [byte eax + 0xc] ; VA=006779BD
c3_at 0x69a3, 5, call near 0x53c340 ; VA=006779C0
c3_at 0x69a8, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006779C5
c3_at 0x69aa, 2, jmp short 0x677a04 ; VA=006779C7
c3_at 0x69ac, 5, call near 0x705944 ; VA=006779C9
c3_at 0x69b1, 3, mov eax, dword [byte eax + 0x4c] ; VA=006779CE
c3_at 0x69b4, 3, mov eax, dword [byte eax + 0x50] ; VA=006779D1
c3_at 0x69b7, 6, mov eax, dword [dword eax + 0x100] ; VA=006779D4
c3_at 0x69bd, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006779DA
c3_at 0x69bf, 5, call near 0x5a566c ; VA=006779DC
c3_at 0x69c4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006779E1
c3_at 0x69c6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006779E3
c3_at 0x69c8, 2, je short 0x677a04 ; VA=006779E5
c3_at 0x69ca, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006779E7
c3_at 0x69cc, 5, call near 0x5a4e78 ; VA=006779E9
c3_at 0x69d1, 3, mov dl, byte [byte ebp + 0xc] ; VA=006779EE
c3_at 0x69d4, 5, call near 0x53f5b8 ; VA=006779F1
c3_at 0x69d9, 3, add esp, strict byte -4 ; VA=006779F6
c3_at 0x69dc, 3, fstp dword [esp] ; VA=006779F9
c3_at 0x69df, 1, wait ; VA=006779FC
c3_at 0x69e0, 5, call near 0x4a6a5c ; VA=006779FD
c3_at 0x69e5, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00677A02
c3_at 0x69e7, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00677A04
c3_at 0x69e9, 1, pop esi ; VA=00677A06
c3_at 0x69ea, 1, pop ebx ; VA=00677A07
c3_at 0x69eb, 1, pop ebp ; VA=00677A08
c3_at 0x69ec, 3, ret 8 ; VA=00677A09
c3_at 0x69ef, 1, push ebp ; VA=00677A0C
c3_at 0x69f0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00677A0D
c3_at 0x69f2, 5, call near 0x705944 ; VA=00677A0F
c3_at 0x69f7, 3, mov eax, dword [byte eax + 0x4c] ; VA=00677A14
c3_at 0x69fa, 5, call near 0x710248 ; VA=00677A17
c3_at 0x69ff, 6, mov eax, dword [dword eax + 0x26c] ; VA=00677A1C
c3_at 0x6a05, 3, mov edx, dword [byte ebp + 8] ; VA=00677A22
c3_at 0x6a08, 5, call near 0x5a4734 ; VA=00677A25
c3_at 0x6a0d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00677A2A
c3_at 0x6a0f, 2, je short 0x677a3c ; VA=00677A2C
c3_at 0x6a11, 3, mov ecx, dword [byte ebp + 0x10] ; VA=00677A2E
c3_at 0x6a14, 3, mov edx, dword [byte ebp + 0xc] ; VA=00677A31
c3_at 0x6a17, 3, mov eax, dword [byte eax + 0xc] ; VA=00677A34
c3_at 0x6a1a, 5, call near 0x53c354 ; VA=00677A37
c3_at 0x6a1f, 1, pop ebp ; VA=00677A3C
c3_at 0x6a20, 3, ret 0xc ; VA=00677A3D
c3_at 0x6a23, 1, push ebp ; VA=00677A40
c3_at 0x6a24, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00677A41
c3_at 0x6a26, 1, push ecx ; VA=00677A43
c3_at 0x6a27, 1, push ebx ; VA=00677A44
c3_at 0x6a28, 1, push esi ; VA=00677A45
c3_at 0x6a29, 1, push edi ; VA=00677A46
c3_at 0x6a2a, 3, mov edi, dword [byte ebp + 0x14] ; VA=00677A47
c3_at 0x6a2d, 3, mov ebx, dword [byte ebp + 0x10] ; VA=00677A4A
c3_at 0x6a30, 3, mov eax, dword [byte ebp + 8] ; VA=00677A4D
c3_at 0x6a33, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00677A50
c3_at 0x6a35, 5, call near 0x405454 ; VA=00677A52
c3_at 0x6a3a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00677A57
c3_at 0x6a3c, 2, je short 0x677ad5 ; VA=00677A59
c3_at 0x6a3e, 3, cmp edi, strict byte 1 ; VA=00677A5B
c3_at 0x6a41, 2, jl short 0x677ad5 ; VA=00677A5E
c3_at 0x6a43, 5, call near 0x705944 ; VA=00677A60
c3_at 0x6a48, 3, mov eax, dword [byte eax + 0x4c] ; VA=00677A65
c3_at 0x6a4b, 5, call near 0x710248 ; VA=00677A68
c3_at 0x6a50, 6, mov eax, dword [dword eax + 0x26c] ; VA=00677A6D
c3_at 0x6a56, 3, mov edx, dword [byte ebp + 0xc] ; VA=00677A73
c3_at 0x6a59, 5, call near 0x5a4734 ; VA=00677A76
c3_at 0x6a5e, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00677A7B
c3_at 0x6a60, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00677A7D
c3_at 0x6a62, 2, je short 0x677a95 ; VA=00677A7F
c3_at 0x6a64, 2, push strict byte 0 ; VA=00677A81
c3_at 0x6a66, 3, mov eax, dword [byte ebp + 8] ; VA=00677A83
c3_at 0x6a69, 1, push eax ; VA=00677A86
c3_at 0x6a6a, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=00677A87
c3_at 0x6a6c, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00677A89
c3_at 0x6a6e, 3, mov eax, dword [byte esi + 0xc] ; VA=00677A8B
c3_at 0x6a71, 5, call near 0x53cbac ; VA=00677A8E
c3_at 0x6a76, 2, jmp short 0x677ad5 ; VA=00677A93
c3_at 0x6a78, 5, call near 0x705944 ; VA=00677A95
c3_at 0x6a7d, 3, mov eax, dword [byte eax + 0x4c] ; VA=00677A9A
c3_at 0x6a80, 3, mov eax, dword [byte eax + 0x50] ; VA=00677A9D
c3_at 0x6a83, 6, mov eax, dword [dword eax + 0x100] ; VA=00677AA0
c3_at 0x6a89, 3, mov edx, dword [byte ebp + 0xc] ; VA=00677AA6
c3_at 0x6a8c, 5, call near 0x5a566c ; VA=00677AA9
c3_at 0x6a91, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00677AAE
c3_at 0x6a93, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00677AB0
c3_at 0x6a95, 2, je short 0x677ad5 ; VA=00677AB2
c3_at 0x6a97, 3, mov dword [byte ebp - 4], edi ; VA=00677AB4
c3_at 0x6a9a, 3, fild dword [byte ebp - 4] ; VA=00677AB7
c3_at 0x6a9d, 3, add esp, strict byte -4 ; VA=00677ABA
c3_at 0x6aa0, 3, fstp dword [esp] ; VA=00677ABD
c3_at 0x6aa3, 1, wait ; VA=00677AC0
c3_at 0x6aa4, 3, mov eax, dword [byte ebp + 8] ; VA=00677AC1
c3_at 0x6aa7, 1, push eax ; VA=00677AC4
c3_at 0x6aa8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00677AC5
c3_at 0x6aaa, 5, call near 0x5a4e78 ; VA=00677AC7
c3_at 0x6aaf, 2, mov cl, strict byte 0xd ; VA=00677ACC
c3_at 0x6ab1, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00677ACE
c3_at 0x6ab3, 5, call near 0x53f200 ; VA=00677AD0
c3_at 0x6ab8, 1, pop edi ; VA=00677AD5
c3_at 0x6ab9, 1, pop esi ; VA=00677AD6
c3_at 0x6aba, 1, pop ebx ; VA=00677AD7
c3_at 0x6abb, 1, pop ecx ; VA=00677AD8
c3_at 0x6abc, 1, pop ebp ; VA=00677AD9
c3_at 0x6abd, 3, ret 0x10 ; VA=00677ADA
opaque 0x6ac0, 0x276edd, 0x3
c3_at 0x6ac3, 1, push ebp ; VA=00677AE0
c3_at 0x6ac4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00677AE1
c3_at 0x6ac6, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=00677AE3
c3_at 0x6ac8, 1, push ecx ; VA=00677AE5
c3_at 0x6ac9, 1, push ecx ; VA=00677AE6
c3_at 0x6aca, 1, push ecx ; VA=00677AE7
c3_at 0x6acb, 1, push ecx ; VA=00677AE8
c3_at 0x6acc, 1, push ebx ; VA=00677AE9
c3_at 0x6acd, 1, push esi ; VA=00677AEA
c3_at 0x6ace, 1, push edi ; VA=00677AEB
c3_at 0x6acf, 3, mov edi, dword [byte ebp + 0x10] ; VA=00677AEC
c3_at 0x6ad2, 3, mov ebx, dword [byte ebp + 0xc] ; VA=00677AEF
c3_at 0x6ad5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00677AF2
c3_at 0x6ad7, 1, push ebp ; VA=00677AF4
c3_at 0x6ad8, 5, push strict dword 0x677bec ; VA=00677AF5
c3_at 0x6add, 3, push dword fs:[eax] ; VA=00677AFA
c3_at 0x6ae0, 3, mov dword fs:[eax], esp ; VA=00677AFD
c3_at 0x6ae3, 5, mov ecx, strict dword 0xff ; VA=00677B00
c3_at 0x6ae8, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00677B05
c3_at 0x6aea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00677B07
c3_at 0x6aec, 5, call near 0x4a6e54 ; VA=00677B09
c3_at 0x6af1, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00677B0E
c3_at 0x6af3, 3, cmp edi, strict byte 1 ; VA=00677B10
c3_at 0x6af6, 6, jl near 0x677bc9 ; VA=00677B13
c3_at 0x6afc, 5, call near 0x705944 ; VA=00677B19
c3_at 0x6b01, 3, mov eax, dword [byte eax + 0x4c] ; VA=00677B1E
c3_at 0x6b04, 5, call near 0x710248 ; VA=00677B21
c3_at 0x6b09, 6, mov eax, dword [dword eax + 0x26c] ; VA=00677B26
c3_at 0x6b0f, 3, mov edx, dword [byte ebp + 8] ; VA=00677B2C
c3_at 0x6b12, 5, call near 0x5a4734 ; VA=00677B2F
c3_at 0x6b17, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00677B34
c3_at 0x6b19, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00677B36
c3_at 0x6b1b, 2, je short 0x677b70 ; VA=00677B38
c3_at 0x6b1d, 2, push strict byte 0 ; VA=00677B3A
c3_at 0x6b1f, 3, lea eax, [byte ebp - 4] ; VA=00677B3C
c3_at 0x6b22, 1, push eax ; VA=00677B3F
c3_at 0x6b23, 3, lea eax, [byte ebp - 8] ; VA=00677B40
c3_at 0x6b26, 6, mov edx, dword [dword 0x8fc6d8] ; VA=00677B43
c3_at 0x6b2c, 3, mov edx, dword [edx + ebx*4] ; VA=00677B49
c3_at 0x6b2f, 5, call near 0x405688 ; VA=00677B4C
c3_at 0x6b34, 3, mov edx, dword [byte ebp - 8] ; VA=00677B51
c3_at 0x6b37, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=00677B54
c3_at 0x6b39, 3, mov eax, dword [byte esi + 0xc] ; VA=00677B56
c3_at 0x6b3c, 5, call near 0x53cbac ; VA=00677B59
c3_at 0x6b41, 3, mov edx, dword [byte ebp - 4] ; VA=00677B5E
c3_at 0x6b44, 5, mov eax, dword [dword 0x8fc6d8] ; VA=00677B61
c3_at 0x6b49, 3, lea eax, [eax + ebx*4] ; VA=00677B66
c3_at 0x6b4c, 5, call near 0x405cf8 ; VA=00677B69
c3_at 0x6b51, 2, jmp short 0x677bc9 ; VA=00677B6E
c3_at 0x6b53, 5, call near 0x705944 ; VA=00677B70
c3_at 0x6b58, 3, mov eax, dword [byte eax + 0x4c] ; VA=00677B75
c3_at 0x6b5b, 3, mov eax, dword [byte eax + 0x50] ; VA=00677B78
c3_at 0x6b5e, 6, mov eax, dword [dword eax + 0x100] ; VA=00677B7B
c3_at 0x6b64, 3, mov edx, dword [byte ebp + 8] ; VA=00677B81
c3_at 0x6b67, 5, call near 0x5a566c ; VA=00677B84
c3_at 0x6b6c, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00677B89
c3_at 0x6b6e, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00677B8B
c3_at 0x6b70, 2, je short 0x677bc9 ; VA=00677B8D
c3_at 0x6b72, 3, mov dword [byte ebp - 0x10], edi ; VA=00677B8F
c3_at 0x6b75, 3, fild dword [byte ebp - 0x10] ; VA=00677B92
c3_at 0x6b78, 3, add esp, strict byte -4 ; VA=00677B95
c3_at 0x6b7b, 3, fstp dword [esp] ; VA=00677B98
c3_at 0x6b7e, 1, wait ; VA=00677B9B
c3_at 0x6b7f, 3, lea eax, [byte ebp - 0xc] ; VA=00677B9C
c3_at 0x6b82, 1, push eax ; VA=00677B9F
c3_at 0x6b83, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00677BA0
c3_at 0x6b85, 5, call near 0x5a4e78 ; VA=00677BA2
c3_at 0x6b8a, 6, mov edx, dword [dword 0x8fc6d8] ; VA=00677BA7
c3_at 0x6b90, 3, mov edx, dword [edx + ebx*4] ; VA=00677BAD
c3_at 0x6b93, 4, mov cx, strict word 0xd ; VA=00677BB0
c3_at 0x6b97, 5, call near 0x53f3dc ; VA=00677BB4
c3_at 0x6b9c, 3, mov edx, dword [byte ebp - 0xc] ; VA=00677BB9
c3_at 0x6b9f, 5, mov eax, dword [dword 0x8fc6d8] ; VA=00677BBC
c3_at 0x6ba4, 3, lea eax, [eax + ebx*4] ; VA=00677BC1
c3_at 0x6ba7, 5, call near 0x405b84 ; VA=00677BC4
c3_at 0x6bac, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00677BC9
c3_at 0x6bae, 1, pop edx ; VA=00677BCB
c3_at 0x6baf, 1, pop ecx ; VA=00677BCC
c3_at 0x6bb0, 1, pop ecx ; VA=00677BCD
c3_at 0x6bb1, 3, mov dword fs:[eax], edx ; VA=00677BCE
c3_at 0x6bb4, 5, push strict dword 0x677bf3 ; VA=00677BD1
c3_at 0x6bb9, 3, lea eax, [byte ebp - 0xc] ; VA=00677BD6
c3_at 0x6bbc, 5, call near 0x405b48 ; VA=00677BD9
c3_at 0x6bc1, 3, lea eax, [byte ebp - 8] ; VA=00677BDE
c3_at 0x6bc4, 5, mov edx, strict dword 2 ; VA=00677BE1
c3_at 0x6bc9, 5, call near 0x405424 ; VA=00677BE6
c3_at 0x6bce, 1, ret ; VA=00677BEB
opaque 0x6bcf, 0x276fec, 0x10
c3_at 0x6bdf, 1, push ebp ; VA=00677BFC
c3_at 0x6be0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00677BFD
c3_at 0x6be2, 1, push ebx ; VA=00677BFF
c3_at 0x6be3, 5, call near 0x705944 ; VA=00677C00
c3_at 0x6be8, 3, mov edx, dword [byte ebp + 8] ; VA=00677C05
c3_at 0x6beb, 5, call near 0x7061c8 ; VA=00677C08
c3_at 0x6bf0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00677C0D
c3_at 0x6bf2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00677C0F
c3_at 0x6bf4, 2, je short 0x677c2d ; VA=00677C11
c3_at 0x6bf6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00677C13
c3_at 0x6bf8, 6, mov edx, dword [dword 0x57d4ec] ; VA=00677C15
c3_at 0x6bfe, 5, call near 0x40470c ; VA=00677C1B
c3_at 0x6c03, 2, c3rr 0x84, al, al ; test al, al ; VA=00677C20
c3_at 0x6c05, 2, je short 0x677c2d ; VA=00677C22
c3_at 0x6c07, 3, mov al, byte [byte ebp + 0xc] ; VA=00677C24
c3_at 0x6c0a, 6, mov byte [dword ebx + 0x2a4], al ; VA=00677C27
c3_at 0x6c10, 1, pop ebx ; VA=00677C2D
c3_at 0x6c11, 1, pop ebp ; VA=00677C2E
c3_at 0x6c12, 3, ret 8 ; VA=00677C2F
opaque 0x6c15, 0x277032, 0x2
c3_at 0x6c17, 1, push ebp ; VA=00677C34
c3_at 0x6c18, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00677C35
c3_at 0x6c1a, 1, push ebx ; VA=00677C37
c3_at 0x6c1b, 5, call near 0x705944 ; VA=00677C38
c3_at 0x6c20, 3, mov edx, dword [byte ebp + 8] ; VA=00677C3D
c3_at 0x6c23, 5, call near 0x7061c8 ; VA=00677C40
c3_at 0x6c28, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00677C45
c3_at 0x6c2a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00677C47
c3_at 0x6c2c, 2, je short 0x677cc9 ; VA=00677C49
c3_at 0x6c2e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00677C4B
c3_at 0x6c30, 6, mov edx, dword [dword 0x57d4ec] ; VA=00677C4D
c3_at 0x6c36, 5, call near 0x40470c ; VA=00677C53
c3_at 0x6c3b, 2, c3rr 0x84, al, al ; test al, al ; VA=00677C58
c3_at 0x6c3d, 2, je short 0x677cc9 ; VA=00677C5A
c3_at 0x6c3f, 5, mov edx, strict dword 0x677cd8 ; VA=00677C5C
c3_at 0x6c44, 3, mov eax, dword [byte ebp + 0xc] ; VA=00677C61
c3_at 0x6c47, 5, call near 0x40be30 ; VA=00677C64
c3_at 0x6c4c, 2, c3rr 0x84, al, al ; test al, al ; VA=00677C69
c3_at 0x6c4e, 2, je short 0x677c7c ; VA=00677C6B
c3_at 0x6c50, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00677C6D
c3_at 0x6c52, 6, mov edx, dword [dword eax + 0x268] ; VA=00677C6F
c3_at 0x6c58, 5, call near 0x57efc4 ; VA=00677C75
c3_at 0x6c5d, 2, jmp short 0x677cc9 ; VA=00677C7A
c3_at 0x6c5f, 5, mov edx, strict dword 0x677cf0 ; VA=00677C7C
c3_at 0x6c64, 3, mov eax, dword [byte ebp + 0xc] ; VA=00677C81
c3_at 0x6c67, 5, call near 0x40be30 ; VA=00677C84
c3_at 0x6c6c, 2, c3rr 0x84, al, al ; test al, al ; VA=00677C89
c3_at 0x6c6e, 2, je short 0x677c9c ; VA=00677C8B
c3_at 0x6c70, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00677C8D
c3_at 0x6c72, 6, mov edx, dword [dword eax + 0x26c] ; VA=00677C8F
c3_at 0x6c78, 5, call near 0x57efc4 ; VA=00677C95
c3_at 0x6c7d, 2, jmp short 0x677cc9 ; VA=00677C9A
c3_at 0x6c7f, 5, mov edx, strict dword 0x677d08 ; VA=00677C9C
c3_at 0x6c84, 3, mov eax, dword [byte ebp + 0xc] ; VA=00677CA1
c3_at 0x6c87, 5, call near 0x40be30 ; VA=00677CA4
c3_at 0x6c8c, 2, c3rr 0x84, al, al ; test al, al ; VA=00677CA9
c3_at 0x6c8e, 2, je short 0x677cbc ; VA=00677CAB
c3_at 0x6c90, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00677CAD
c3_at 0x6c92, 6, mov edx, dword [dword eax + 0x270] ; VA=00677CAF
c3_at 0x6c98, 5, call near 0x57efc4 ; VA=00677CB5
c3_at 0x6c9d, 2, jmp short 0x677cc9 ; VA=00677CBA
c3_at 0x6c9f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00677CBC
c3_at 0x6ca1, 6, mov edx, dword [dword eax + 0x274] ; VA=00677CBE
c3_at 0x6ca7, 5, call near 0x57efc4 ; VA=00677CC4
c3_at 0x6cac, 1, pop ebx ; VA=00677CC9
c3_at 0x6cad, 1, pop ebp ; VA=00677CCA
c3_at 0x6cae, 3, ret 8 ; VA=00677CCB
opaque 0x6cb1, 0x2770ce, 0x45
    db 0x00 ; Delphi literal-pool tail fill after the pool of 00677C34 before SetGUIElementVisibleProperties
c3_at 0x6cf7, 1, push ebp ; VA=00677D14
c3_at 0x6cf8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00677D15
c3_at 0x6cfa, 3, add esp, strict byte -0x10 ; VA=00677D17
c3_at 0x6cfd, 1, push ebx ; VA=00677D1A
c3_at 0x6cfe, 1, push esi ; VA=00677D1B
c3_at 0x6cff, 1, push edi ; VA=00677D1C
c3_at 0x6d00, 5, call near 0x705944 ; VA=00677D1D
c3_at 0x6d05, 3, mov edx, dword [byte ebp + 8] ; VA=00677D22
c3_at 0x6d08, 5, call near 0x7061c8 ; VA=00677D25
c3_at 0x6d0d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00677D2A
c3_at 0x6d0f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00677D2C
c3_at 0x6d11, 6, je near 0x677dfd ; VA=00677D2E
c3_at 0x6d17, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00677D34
c3_at 0x6d19, 6, mov edx, dword [dword 0x57d4ec] ; VA=00677D36
c3_at 0x6d1f, 5, call near 0x40470c ; VA=00677D3C
c3_at 0x6d24, 2, c3rr 0x84, al, al ; test al, al ; VA=00677D41
c3_at 0x6d26, 6, je near 0x677dfd ; VA=00677D43
c3_at 0x6d2c, 5, mov edx, strict dword 0x677e10 ; VA=00677D49
c3_at 0x6d31, 3, mov eax, dword [byte ebp + 0xc] ; VA=00677D4E
c3_at 0x6d34, 5, call near 0x40be30 ; VA=00677D51
c3_at 0x6d39, 2, c3rr 0x84, al, al ; test al, al ; VA=00677D56
c3_at 0x6d3b, 2, je short 0x677d62 ; VA=00677D58
c3_at 0x6d3d, 6, mov ebx, dword [dword ebx + 0x268] ; VA=00677D5A
c3_at 0x6d43, 2, jmp short 0x677db3 ; VA=00677D60
c3_at 0x6d45, 5, mov edx, strict dword 0x677e28 ; VA=00677D62
c3_at 0x6d4a, 3, mov eax, dword [byte ebp + 0xc] ; VA=00677D67
c3_at 0x6d4d, 5, call near 0x40be30 ; VA=00677D6A
c3_at 0x6d52, 2, c3rr 0x84, al, al ; test al, al ; VA=00677D6F
c3_at 0x6d54, 2, je short 0x677d7b ; VA=00677D71
c3_at 0x6d56, 6, mov ebx, dword [dword ebx + 0x26c] ; VA=00677D73
c3_at 0x6d5c, 2, jmp short 0x677db3 ; VA=00677D79
c3_at 0x6d5e, 5, mov edx, strict dword 0x677e40 ; VA=00677D7B
c3_at 0x6d63, 3, mov eax, dword [byte ebp + 0xc] ; VA=00677D80
c3_at 0x6d66, 5, call near 0x40be30 ; VA=00677D83
c3_at 0x6d6b, 2, c3rr 0x84, al, al ; test al, al ; VA=00677D88
c3_at 0x6d6d, 2, je short 0x677d94 ; VA=00677D8A
c3_at 0x6d6f, 6, mov ebx, dword [dword ebx + 0x270] ; VA=00677D8C
c3_at 0x6d75, 2, jmp short 0x677db3 ; VA=00677D92
c3_at 0x6d77, 5, mov edx, strict dword 0x677e54 ; VA=00677D94
c3_at 0x6d7c, 3, mov eax, dword [byte ebp + 0xc] ; VA=00677D99
c3_at 0x6d7f, 5, call near 0x40be30 ; VA=00677D9C
c3_at 0x6d84, 2, c3rr 0x84, al, al ; test al, al ; VA=00677DA1
c3_at 0x6d86, 2, je short 0x677dad ; VA=00677DA3
c3_at 0x6d88, 6, mov ebx, dword [dword ebx + 0x278] ; VA=00677DA5
c3_at 0x6d8e, 2, jmp short 0x677db3 ; VA=00677DAB
c3_at 0x6d90, 6, mov ebx, dword [dword ebx + 0x274] ; VA=00677DAD
c3_at 0x6d96, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00677DB3
c3_at 0x6d98, 2, je short 0x677dfd ; VA=00677DB5
c3_at 0x6d9a, 3, mov edx, dword [byte ebp + 0x10] ; VA=00677DB7
c3_at 0x6d9d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00677DBA
c3_at 0x6d9f, 5, call near 0x57dc54 ; VA=00677DBC
c3_at 0x6da4, 3, mov eax, dword [byte ebp + 0x14] ; VA=00677DC1
c3_at 0x6da7, 3, mov dword [byte ebx + 0xc], eax ; VA=00677DC4
c3_at 0x6daa, 3, mov eax, dword [byte ebp + 0x18] ; VA=00677DC7
c3_at 0x6dad, 3, mov dword [byte ebx + 0x10], eax ; VA=00677DCA
c3_at 0x6db0, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00677DCD
c3_at 0x6db3, 3, mov dword [byte ebx + 0x18], eax ; VA=00677DD0
c3_at 0x6db6, 3, mov eax, dword [byte ebp + 0x20] ; VA=00677DD3
c3_at 0x6db9, 3, mov dword [byte ebx + 0x14], eax ; VA=00677DD6
c3_at 0x6dbc, 3, mov eax, dword [byte ebp + 0x24] ; VA=00677DD9
c3_at 0x6dbf, 3, mov dword [byte ebx + 0x1c], eax ; VA=00677DDC
c3_at 0x6dc2, 3, push dword [byte ebp + 0x28] ; VA=00677DDF
c3_at 0x6dc5, 3, push dword [byte ebp + 0x2c] ; VA=00677DE2
c3_at 0x6dc8, 3, push dword [byte ebp + 0x30] ; VA=00677DE5
c3_at 0x6dcb, 3, push dword [byte ebp + 0x34] ; VA=00677DE8
c3_at 0x6dce, 3, lea eax, [byte ebp - 0x10] ; VA=00677DEB
c3_at 0x6dd1, 5, call near 0x4a225c ; VA=00677DEE
c3_at 0x6dd6, 3, lea esi, [byte ebp - 0x10] ; VA=00677DF3
c3_at 0x6dd9, 3, lea edi, [byte ebx + 0x24] ; VA=00677DF6
c3_at 0x6ddc, 1, db 0xa5 ; VA=00677DF9 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x6ddd, 1, db 0xa5 ; VA=00677DFA OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x6dde, 1, db 0xa5 ; VA=00677DFB OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x6ddf, 1, db 0xa5 ; VA=00677DFC OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x6de0, 1, pop edi ; VA=00677DFD
c3_at 0x6de1, 1, pop esi ; VA=00677DFE
c3_at 0x6de2, 1, pop ebx ; VA=00677DFF
c3_at 0x6de3, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00677E00
c3_at 0x6de5, 1, pop ebp ; VA=00677E02
c3_at 0x6de6, 3, ret 0x30 ; VA=00677E03
opaque 0x6de9, 0x277206, 0x5c
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00677D14 before GetGUIElementHoverEnabled
c3_at 0x6e47, 1, push ebp ; VA=00677E64
c3_at 0x6e48, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00677E65
c3_at 0x6e4a, 1, push ebx ; VA=00677E67
c3_at 0x6e4b, 5, call near 0x705944 ; VA=00677E68
c3_at 0x6e50, 3, mov edx, dword [byte ebp + 8] ; VA=00677E6D
c3_at 0x6e53, 5, call near 0x7061c8 ; VA=00677E70
c3_at 0x6e58, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00677E75
c3_at 0x6e5a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00677E77
c3_at 0x6e5c, 2, je short 0x677e94 ; VA=00677E79
c3_at 0x6e5e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00677E7B
c3_at 0x6e60, 6, mov edx, dword [dword 0x57d4ec] ; VA=00677E7D
c3_at 0x6e66, 5, call near 0x40470c ; VA=00677E83
c3_at 0x6e6b, 2, c3rr 0x84, al, al ; test al, al ; VA=00677E88
c3_at 0x6e6d, 2, je short 0x677e94 ; VA=00677E8A
c3_at 0x6e6f, 6, mov al, byte [dword ebx + 0x2a4] ; VA=00677E8C
c3_at 0x6e75, 2, jmp short 0x677e96 ; VA=00677E92
c3_at 0x6e77, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00677E94
c3_at 0x6e79, 1, pop ebx ; VA=00677E96
c3_at 0x6e7a, 1, pop ebp ; VA=00677E97
c3_at 0x6e7b, 3, ret 4 ; VA=00677E98
opaque 0x6e7e, 0x27729b, 0x1
c3_at 0x6e7f, 1, push ebp ; VA=00677E9C
c3_at 0x6e80, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00677E9D
c3_at 0x6e82, 1, push ebx ; VA=00677E9F
c3_at 0x6e83, 5, call near 0x705944 ; VA=00677EA0
c3_at 0x6e88, 3, mov edx, dword [byte ebp + 8] ; VA=00677EA5
c3_at 0x6e8b, 5, call near 0x7061c8 ; VA=00677EA8
c3_at 0x6e90, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00677EAD
c3_at 0x6e92, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00677EAF
c3_at 0x6e94, 2, je short 0x677ed2 ; VA=00677EB1
c3_at 0x6e96, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00677EB3
c3_at 0x6e98, 6, mov edx, dword [dword 0x57d4ec] ; VA=00677EB5
c3_at 0x6e9e, 5, call near 0x40470c ; VA=00677EBB
c3_at 0x6ea3, 2, c3rr 0x84, al, al ; test al, al ; VA=00677EC0
c3_at 0x6ea5, 2, je short 0x677ed2 ; VA=00677EC2
c3_at 0x6ea7, 3, mov eax, dword [byte ebp + 0xc] ; VA=00677EC4
c3_at 0x6eaa, 5, call near 0x57d950 ; VA=00677EC7
c3_at 0x6eaf, 6, mov byte [dword ebx + 0x2a5], al ; VA=00677ECC
c3_at 0x6eb5, 1, pop ebx ; VA=00677ED2
c3_at 0x6eb6, 1, pop ebp ; VA=00677ED3
c3_at 0x6eb7, 3, ret 8 ; VA=00677ED4
opaque 0x6eba, 0x2772d7, 0x1
c3_at 0x6ebb, 1, push ebp ; VA=00677ED8
c3_at 0x6ebc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00677ED9
c3_at 0x6ebe, 1, push ebx ; VA=00677EDB
c3_at 0x6ebf, 1, push esi ; VA=00677EDC
c3_at 0x6ec0, 3, mov esi, dword [byte ebp + 8] ; VA=00677EDD
c3_at 0x6ec3, 5, call near 0x705944 ; VA=00677EE0
c3_at 0x6ec8, 3, mov edx, dword [byte ebp + 0xc] ; VA=00677EE5
c3_at 0x6ecb, 5, call near 0x7061c8 ; VA=00677EE8
c3_at 0x6ed0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00677EED
c3_at 0x6ed2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00677EEF
c3_at 0x6ed4, 2, je short 0x677f13 ; VA=00677EF1
c3_at 0x6ed6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00677EF3
c3_at 0x6ed8, 6, mov edx, dword [dword 0x57d4ec] ; VA=00677EF5
c3_at 0x6ede, 5, call near 0x40470c ; VA=00677EFB
c3_at 0x6ee3, 2, c3rr 0x84, al, al ; test al, al ; VA=00677F00
c3_at 0x6ee5, 2, je short 0x677f13 ; VA=00677F02
c3_at 0x6ee7, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00677F04
c3_at 0x6ee9, 6, mov al, byte [dword ebx + 0x2a5] ; VA=00677F06
c3_at 0x6eef, 5, call near 0x57d968 ; VA=00677F0C
c3_at 0x6ef4, 2, jmp short 0x677f22 ; VA=00677F11
c3_at 0x6ef6, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00677F13
c3_at 0x6ef8, 6, mov edx, dword [dword 0x8fc930] ; VA=00677F15
c3_at 0x6efe, 2, mov edx, dword [edx] ; VA=00677F1B
c3_at 0x6f00, 5, call near 0x405454 ; VA=00677F1D
c3_at 0x6f05, 1, pop esi ; VA=00677F22
c3_at 0x6f06, 1, pop ebx ; VA=00677F23
c3_at 0x6f07, 1, pop ebp ; VA=00677F24
c3_at 0x6f08, 3, ret 8 ; VA=00677F25
c3_at 0x6f0b, 1, push ebp ; VA=00677F28
c3_at 0x6f0c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00677F29
c3_at 0x6f0e, 1, push ebx ; VA=00677F2B
c3_at 0x6f0f, 5, call near 0x705944 ; VA=00677F2C
c3_at 0x6f14, 3, mov edx, dword [byte ebp + 8] ; VA=00677F31
c3_at 0x6f17, 5, call near 0x7061c8 ; VA=00677F34
c3_at 0x6f1c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00677F39
c3_at 0x6f1e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00677F3B
c3_at 0x6f20, 2, je short 0x677f59 ; VA=00677F3D
c3_at 0x6f22, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00677F3F
c3_at 0x6f24, 6, mov edx, dword [dword 0x57d4ec] ; VA=00677F41
c3_at 0x6f2a, 5, call near 0x40470c ; VA=00677F47
c3_at 0x6f2f, 2, c3rr 0x84, al, al ; test al, al ; VA=00677F4C
c3_at 0x6f31, 2, je short 0x677f59 ; VA=00677F4E
c3_at 0x6f33, 3, mov al, byte [byte ebp + 0xc] ; VA=00677F50
c3_at 0x6f36, 6, mov byte [dword ebx + 0x2a6], al ; VA=00677F53
c3_at 0x6f3c, 1, pop ebx ; VA=00677F59
c3_at 0x6f3d, 1, pop ebp ; VA=00677F5A
c3_at 0x6f3e, 3, ret 8 ; VA=00677F5B
opaque 0x6f41, 0x27735e, 0x2
c3_at 0x6f43, 1, push ebp ; VA=00677F60
c3_at 0x6f44, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00677F61
c3_at 0x6f46, 1, push ebx ; VA=00677F63
c3_at 0x6f47, 5, call near 0x705944 ; VA=00677F64
c3_at 0x6f4c, 3, mov edx, dword [byte ebp + 8] ; VA=00677F69
c3_at 0x6f4f, 5, call near 0x7061c8 ; VA=00677F6C
c3_at 0x6f54, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00677F71
c3_at 0x6f56, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00677F73
c3_at 0x6f58, 2, je short 0x677f90 ; VA=00677F75
c3_at 0x6f5a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00677F77
c3_at 0x6f5c, 6, mov edx, dword [dword 0x57d4ec] ; VA=00677F79
c3_at 0x6f62, 5, call near 0x40470c ; VA=00677F7F
c3_at 0x6f67, 2, c3rr 0x84, al, al ; test al, al ; VA=00677F84
c3_at 0x6f69, 2, je short 0x677f90 ; VA=00677F86
c3_at 0x6f6b, 6, mov al, byte [dword ebx + 0x2a6] ; VA=00677F88
c3_at 0x6f71, 2, jmp short 0x677f92 ; VA=00677F8E
c3_at 0x6f73, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00677F90
c3_at 0x6f75, 1, pop ebx ; VA=00677F92
c3_at 0x6f76, 1, pop ebp ; VA=00677F93
c3_at 0x6f77, 3, ret 4 ; VA=00677F94
opaque 0x6f7a, 0x277397, 0x1
c3_at 0x6f7b, 1, push ebp ; VA=00677F98
c3_at 0x6f7c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00677F99
c3_at 0x6f7e, 1, push ebx ; VA=00677F9B
c3_at 0x6f7f, 5, call near 0x705944 ; VA=00677F9C
c3_at 0x6f84, 3, mov edx, dword [byte ebp + 8] ; VA=00677FA1
c3_at 0x6f87, 5, call near 0x7061c8 ; VA=00677FA4
c3_at 0x6f8c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00677FA9
c3_at 0x6f8e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00677FAB
c3_at 0x6f90, 2, je short 0x677fc6 ; VA=00677FAD
c3_at 0x6f92, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00677FAF
c3_at 0x6f94, 6, mov edx, dword [dword 0x5f4650] ; VA=00677FB1
c3_at 0x6f9a, 5, call near 0x40470c ; VA=00677FB7
c3_at 0x6f9f, 2, c3rr 0x84, al, al ; test al, al ; VA=00677FBC
c3_at 0x6fa1, 2, je short 0x677fc6 ; VA=00677FBE
c3_at 0x6fa3, 6, mov ebx, dword [dword ebx + 0x268] ; VA=00677FC0
c3_at 0x6fa9, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00677FC6
c3_at 0x6fab, 6, je near 0x678134 ; VA=00677FC8
c3_at 0x6fb1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00677FCE
c3_at 0x6fb3, 6, mov edx, dword [dword 0x5a8e28] ; VA=00677FD0
c3_at 0x6fb9, 5, call near 0x40470c ; VA=00677FD6
c3_at 0x6fbe, 2, c3rr 0x84, al, al ; test al, al ; VA=00677FDB
c3_at 0x6fc0, 6, je near 0x678134 ; VA=00677FDD
c3_at 0x6fc6, 3, mov eax, dword [byte ebp + 0xc] ; VA=00677FE3
c3_at 0x6fc9, 3, cmp eax, strict byte 5 ; VA=00677FE6
c3_at 0x6fcc, 6, ja near 0x67829b ; VA=00677FE9
c3_at 0x6fd2, 7, jmp dword [dword eax*4 + 0x677ff6] ; VA=00677FEF
opaque 0x6fd9, 0x2773f6, 0x13e
c3_at 0x7117, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00678134
c3_at 0x7119, 6, je near 0x6781e7 ; VA=00678136
c3_at 0x711f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067813C
c3_at 0x7121, 6, mov edx, dword [dword 0x5a7cc0] ; VA=0067813E
c3_at 0x7127, 5, call near 0x40470c ; VA=00678144
c3_at 0x712c, 2, c3rr 0x84, al, al ; test al, al ; VA=00678149
c3_at 0x712e, 6, je near 0x6781e7 ; VA=0067814B
c3_at 0x7134, 3, mov eax, dword [byte ebp + 0xc] ; VA=00678151
c3_at 0x7137, 3, sub eax, strict byte 1 ; VA=00678154
c3_at 0x713a, 2, jb short 0x678163 ; VA=00678157
c3_at 0x713c, 2, je short 0x67818f ; VA=00678159
c3_at 0x713e, 1, dec eax ; VA=0067815B
c3_at 0x713f, 2, je short 0x6781bb ; VA=0067815C
c3_at 0x7141, 5, jmp near 0x67829b ; VA=0067815E
c3_at 0x7146, 5, call near 0x705944 ; VA=00678163
c3_at 0x714b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678168
c3_at 0x714e, 5, call near 0x710248 ; VA=0067816B
c3_at 0x7153, 6, mov eax, dword [dword eax + 0x268] ; VA=00678170
c3_at 0x7159, 3, mov edx, dword [byte ebp + 0x10] ; VA=00678176
c3_at 0x715c, 5, call near 0x57e6a0 ; VA=00678179
c3_at 0x7161, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=0067817E
c3_at 0x7163, 3, mov cl, byte [byte ebp + 0x14] ; VA=00678180
c3_at 0x7166, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00678183
c3_at 0x7168, 5, call near 0x5a8b6c ; VA=00678185
c3_at 0x716d, 5, jmp near 0x67829b ; VA=0067818A
c3_at 0x7172, 5, call near 0x705944 ; VA=0067818F
c3_at 0x7177, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678194
c3_at 0x717a, 5, call near 0x710248 ; VA=00678197
c3_at 0x717f, 6, mov eax, dword [dword eax + 0x268] ; VA=0067819C
c3_at 0x7185, 3, mov edx, dword [byte ebp + 0x10] ; VA=006781A2
c3_at 0x7188, 5, call near 0x57e6a0 ; VA=006781A5
c3_at 0x718d, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006781AA
c3_at 0x718f, 3, mov cl, byte [byte ebp + 0x14] ; VA=006781AC
c3_at 0x7192, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006781AF
c3_at 0x7194, 5, call near 0x5a8ac4 ; VA=006781B1
c3_at 0x7199, 5, jmp near 0x67829b ; VA=006781B6
c3_at 0x719e, 5, call near 0x705944 ; VA=006781BB
c3_at 0x71a3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006781C0
c3_at 0x71a6, 5, call near 0x710248 ; VA=006781C3
c3_at 0x71ab, 6, mov eax, dword [dword eax + 0x268] ; VA=006781C8
c3_at 0x71b1, 3, mov edx, dword [byte ebp + 0x10] ; VA=006781CE
c3_at 0x71b4, 5, call near 0x57e6a0 ; VA=006781D1
c3_at 0x71b9, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006781D6
c3_at 0x71bb, 3, mov cl, byte [byte ebp + 0x14] ; VA=006781D8
c3_at 0x71be, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006781DB
c3_at 0x71c0, 5, call near 0x5a8a1c ; VA=006781DD
c3_at 0x71c5, 5, jmp near 0x67829b ; VA=006781E2
c3_at 0x71ca, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006781E7
c3_at 0x71cc, 6, je near 0x67829b ; VA=006781E9
c3_at 0x71d2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006781EF
c3_at 0x71d4, 6, mov edx, dword [dword 0x5f4458] ; VA=006781F1
c3_at 0x71da, 5, call near 0x40470c ; VA=006781F7
c3_at 0x71df, 2, c3rr 0x84, al, al ; test al, al ; VA=006781FC
c3_at 0x71e1, 6, je near 0x67829b ; VA=006781FE
c3_at 0x71e7, 3, mov eax, dword [byte ebp + 0xc] ; VA=00678204
c3_at 0x71ea, 3, sub eax, strict byte 1 ; VA=00678207
c3_at 0x71ed, 2, jb short 0x678216 ; VA=0067820A
c3_at 0x71ef, 2, je short 0x678243 ; VA=0067820C
c3_at 0x71f1, 1, dec eax ; VA=0067820E
c3_at 0x71f2, 2, je short 0x678270 ; VA=0067820F
c3_at 0x71f4, 5, jmp near 0x67829b ; VA=00678211
c3_at 0x71f9, 5, call near 0x705944 ; VA=00678216
c3_at 0x71fe, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067821B
c3_at 0x7201, 5, call near 0x710248 ; VA=0067821E
c3_at 0x7206, 6, mov eax, dword [dword eax + 0x268] ; VA=00678223
c3_at 0x720c, 3, mov edx, dword [byte ebp + 0x10] ; VA=00678229
c3_at 0x720f, 5, call near 0x57e6a0 ; VA=0067822C
c3_at 0x7214, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00678231
c3_at 0x7216, 6, mov eax, dword [dword ebx + 0x2a8] ; VA=00678233
c3_at 0x721c, 3, mov cl, byte [byte ebp + 0x14] ; VA=00678239
c3_at 0x721f, 5, call near 0x5a8b6c ; VA=0067823C
c3_at 0x7224, 2, jmp short 0x67829b ; VA=00678241
c3_at 0x7226, 5, call near 0x705944 ; VA=00678243
c3_at 0x722b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678248
c3_at 0x722e, 5, call near 0x710248 ; VA=0067824B
c3_at 0x7233, 6, mov eax, dword [dword eax + 0x268] ; VA=00678250
c3_at 0x7239, 3, mov edx, dword [byte ebp + 0x10] ; VA=00678256
c3_at 0x723c, 5, call near 0x57e6a0 ; VA=00678259
c3_at 0x7241, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=0067825E
c3_at 0x7243, 6, mov eax, dword [dword ebx + 0x2a8] ; VA=00678260
c3_at 0x7249, 3, mov cl, byte [byte ebp + 0x14] ; VA=00678266
c3_at 0x724c, 5, call near 0x5a8ac4 ; VA=00678269
c3_at 0x7251, 2, jmp short 0x67829b ; VA=0067826E
c3_at 0x7253, 5, call near 0x705944 ; VA=00678270
c3_at 0x7258, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678275
c3_at 0x725b, 5, call near 0x710248 ; VA=00678278
c3_at 0x7260, 6, mov eax, dword [dword eax + 0x268] ; VA=0067827D
c3_at 0x7266, 3, mov edx, dword [byte ebp + 0x10] ; VA=00678283
c3_at 0x7269, 5, call near 0x57e6a0 ; VA=00678286
c3_at 0x726e, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=0067828B
c3_at 0x7270, 6, mov eax, dword [dword ebx + 0x2a8] ; VA=0067828D
c3_at 0x7276, 3, mov cl, byte [byte ebp + 0x14] ; VA=00678293
c3_at 0x7279, 5, call near 0x5a8a1c ; VA=00678296
c3_at 0x727e, 1, pop ebx ; VA=0067829B
c3_at 0x727f, 1, pop ebp ; VA=0067829C
c3_at 0x7280, 3, ret 0x10 ; VA=0067829D
c3_at 0x7283, 1, push ebp ; VA=006782A0
c3_at 0x7284, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006782A1
c3_at 0x7286, 1, push ebx ; VA=006782A3
c3_at 0x7287, 5, call near 0x705944 ; VA=006782A4
c3_at 0x728c, 3, mov edx, dword [byte ebp + 8] ; VA=006782A9
c3_at 0x728f, 5, call near 0x7061c8 ; VA=006782AC
c3_at 0x7294, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006782B1
c3_at 0x7296, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006782B3
c3_at 0x7298, 2, je short 0x6782d2 ; VA=006782B5
c3_at 0x729a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006782B7
c3_at 0x729c, 6, mov edx, dword [dword 0x5a7cc0] ; VA=006782B9
c3_at 0x72a2, 5, call near 0x40470c ; VA=006782BF
c3_at 0x72a7, 2, c3rr 0x84, al, al ; test al, al ; VA=006782C4
c3_at 0x72a9, 2, je short 0x6782d2 ; VA=006782C6
c3_at 0x72ab, 3, push dword [byte ebp + 0xc] ; VA=006782C8
c3_at 0x72ae, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006782CB
c3_at 0x72b0, 5, call near 0x5a8c70 ; VA=006782CD
c3_at 0x72b5, 1, pop ebx ; VA=006782D2
c3_at 0x72b6, 1, pop ebp ; VA=006782D3
c3_at 0x72b7, 3, ret 8 ; VA=006782D4
opaque 0x72ba, 0x2776d7, 0x1
c3_at 0x72bb, 1, push ebp ; VA=006782D8
c3_at 0x72bc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006782D9
c3_at 0x72be, 1, push ecx ; VA=006782DB
c3_at 0x72bf, 1, push ebx ; VA=006782DC
c3_at 0x72c0, 5, call near 0x705944 ; VA=006782DD
c3_at 0x72c5, 3, mov edx, dword [byte ebp + 8] ; VA=006782E2
c3_at 0x72c8, 5, call near 0x7061c8 ; VA=006782E5
c3_at 0x72cd, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006782EA
c3_at 0x72cf, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006782EC
c3_at 0x72d1, 2, je short 0x67830e ; VA=006782EE
c3_at 0x72d3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006782F0
c3_at 0x72d5, 6, mov edx, dword [dword 0x5a7cc0] ; VA=006782F2
c3_at 0x72db, 5, call near 0x40470c ; VA=006782F8
c3_at 0x72e0, 2, c3rr 0x84, al, al ; test al, al ; VA=006782FD
c3_at 0x72e2, 2, je short 0x67830e ; VA=006782FF
c3_at 0x72e4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00678301
c3_at 0x72e6, 5, call near 0x5a8c14 ; VA=00678303
c3_at 0x72eb, 3, fstp dword [byte ebp - 4] ; VA=00678308
c3_at 0x72ee, 1, wait ; VA=0067830B
c3_at 0x72ef, 2, jmp short 0x678313 ; VA=0067830C
c3_at 0x72f1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067830E
c3_at 0x72f3, 3, mov dword [byte ebp - 4], eax ; VA=00678310
c3_at 0x72f6, 3, fld dword [byte ebp - 4] ; VA=00678313
c3_at 0x72f9, 1, pop ebx ; VA=00678316
c3_at 0x72fa, 1, pop ecx ; VA=00678317
c3_at 0x72fb, 1, pop ebp ; VA=00678318
c3_at 0x72fc, 3, ret 4 ; VA=00678319
c3_at 0x72ff, 1, push ebp ; VA=0067831C
c3_at 0x7300, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067831D
c3_at 0x7302, 1, push ebx ; VA=0067831F
c3_at 0x7303, 5, call near 0x705944 ; VA=00678320
c3_at 0x7308, 3, mov edx, dword [byte ebp + 8] ; VA=00678325
c3_at 0x730b, 5, call near 0x7061c8 ; VA=00678328
c3_at 0x7310, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067832D
c3_at 0x7312, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067832F
c3_at 0x7314, 2, je short 0x67834d ; VA=00678331
c3_at 0x7316, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00678333
c3_at 0x7318, 6, mov edx, dword [dword 0x5a7cc0] ; VA=00678335
c3_at 0x731e, 5, call near 0x40470c ; VA=0067833B
c3_at 0x7323, 2, c3rr 0x84, al, al ; test al, al ; VA=00678340
c3_at 0x7325, 2, je short 0x67834d ; VA=00678342
c3_at 0x7327, 3, mov eax, dword [byte ebp + 0xc] ; VA=00678344
c3_at 0x732a, 6, mov dword [dword ebx + 0x294], eax ; VA=00678347
c3_at 0x7330, 1, pop ebx ; VA=0067834D
c3_at 0x7331, 1, pop ebp ; VA=0067834E
c3_at 0x7332, 3, ret 8 ; VA=0067834F
opaque 0x7335, 0x277752, 0x2
c3_at 0x7337, 1, push ebp ; VA=00678354
c3_at 0x7338, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678355
c3_at 0x733a, 1, push ecx ; VA=00678357
c3_at 0x733b, 1, push ebx ; VA=00678358
c3_at 0x733c, 5, call near 0x705944 ; VA=00678359
c3_at 0x7341, 3, mov edx, dword [byte ebp + 8] ; VA=0067835E
c3_at 0x7344, 5, call near 0x7061c8 ; VA=00678361
c3_at 0x7349, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00678366
c3_at 0x734b, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00678368
c3_at 0x734d, 2, je short 0x678388 ; VA=0067836A
c3_at 0x734f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067836C
c3_at 0x7351, 6, mov edx, dword [dword 0x5a7cc0] ; VA=0067836E
c3_at 0x7357, 5, call near 0x40470c ; VA=00678374
c3_at 0x735c, 2, c3rr 0x84, al, al ; test al, al ; VA=00678379
c3_at 0x735e, 2, je short 0x678388 ; VA=0067837B
c3_at 0x7360, 6, mov eax, dword [dword ebx + 0x294] ; VA=0067837D
c3_at 0x7366, 3, mov dword [byte ebp - 4], eax ; VA=00678383
c3_at 0x7369, 2, jmp short 0x67838d ; VA=00678386
c3_at 0x736b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00678388
c3_at 0x736d, 3, mov dword [byte ebp - 4], eax ; VA=0067838A
c3_at 0x7370, 3, fld dword [byte ebp - 4] ; VA=0067838D
c3_at 0x7373, 1, pop ebx ; VA=00678390
c3_at 0x7374, 1, pop ecx ; VA=00678391
c3_at 0x7375, 1, pop ebp ; VA=00678392
c3_at 0x7376, 3, ret 4 ; VA=00678393
opaque 0x7379, 0x277796, 0x2
c3_at 0x737b, 1, push ebp ; VA=00678398
c3_at 0x737c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678399
c3_at 0x737e, 1, push ebx ; VA=0067839B
c3_at 0x737f, 5, call near 0x705944 ; VA=0067839C
c3_at 0x7384, 3, mov edx, dword [byte ebp + 8] ; VA=006783A1
c3_at 0x7387, 5, call near 0x7061c8 ; VA=006783A4
c3_at 0x738c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006783A9
c3_at 0x738e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006783AB
c3_at 0x7390, 2, je short 0x6783c9 ; VA=006783AD
c3_at 0x7392, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006783AF
c3_at 0x7394, 6, mov edx, dword [dword 0x5a8e28] ; VA=006783B1
c3_at 0x739a, 5, call near 0x40470c ; VA=006783B7
c3_at 0x739f, 2, c3rr 0x84, al, al ; test al, al ; VA=006783BC
c3_at 0x73a1, 2, je short 0x6783c9 ; VA=006783BE
c3_at 0x73a3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006783C0
c3_at 0x73a5, 5, call near 0x5a9d8c ; VA=006783C2
c3_at 0x73aa, 2, jmp short 0x6783cb ; VA=006783C7
c3_at 0x73ac, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006783C9
c3_at 0x73ae, 1, pop ebx ; VA=006783CB
c3_at 0x73af, 1, pop ebp ; VA=006783CC
c3_at 0x73b0, 3, ret 4 ; VA=006783CD
c3_at 0x73b3, 1, push ebp ; VA=006783D0
c3_at 0x73b4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006783D1
c3_at 0x73b6, 1, push ebx ; VA=006783D3
c3_at 0x73b7, 5, call near 0x705944 ; VA=006783D4
c3_at 0x73bc, 3, mov edx, dword [byte ebp + 8] ; VA=006783D9
c3_at 0x73bf, 5, call near 0x7061c8 ; VA=006783DC
c3_at 0x73c4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006783E1
c3_at 0x73c6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006783E3
c3_at 0x73c8, 2, je short 0x678401 ; VA=006783E5
c3_at 0x73ca, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006783E7
c3_at 0x73cc, 6, mov edx, dword [dword 0x5a8e28] ; VA=006783E9
c3_at 0x73d2, 5, call near 0x40470c ; VA=006783EF
c3_at 0x73d7, 2, c3rr 0x84, al, al ; test al, al ; VA=006783F4
c3_at 0x73d9, 2, je short 0x678401 ; VA=006783F6
c3_at 0x73db, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006783F8
c3_at 0x73dd, 5, call near 0x5a9d1c ; VA=006783FA
c3_at 0x73e2, 2, jmp short 0x678403 ; VA=006783FF
c3_at 0x73e4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00678401
c3_at 0x73e6, 1, pop ebx ; VA=00678403
c3_at 0x73e7, 1, pop ebp ; VA=00678404
c3_at 0x73e8, 3, ret 4 ; VA=00678405
c3_at 0x73eb, 1, push ebp ; VA=00678408
c3_at 0x73ec, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678409
c3_at 0x73ee, 5, call near 0x705944 ; VA=0067840B
c3_at 0x73f3, 3, mov edx, dword [byte ebp + 8] ; VA=00678410
c3_at 0x73f6, 5, call near 0x7061c8 ; VA=00678413
c3_at 0x73fb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00678418
c3_at 0x73fd, 2, je short 0x678429 ; VA=0067841A
c3_at 0x73ff, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067841C
c3_at 0x7401, 2, je short 0x678429 ; VA=0067841E
c3_at 0x7403, 3, mov dl, byte [byte ebp + 0xc] ; VA=00678420
c3_at 0x7406, 6, mov byte [dword eax + 0xc5], dl ; VA=00678423
c3_at 0x740c, 1, pop ebp ; VA=00678429
c3_at 0x740d, 3, ret 8 ; VA=0067842A
opaque 0x7410, 0x27782d, 0x3
c3_at 0x7413, 1, push ebp ; VA=00678430
c3_at 0x7414, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678431
c3_at 0x7416, 5, call near 0x705944 ; VA=00678433
c3_at 0x741b, 3, mov edx, dword [byte ebp + 8] ; VA=00678438
c3_at 0x741e, 5, call near 0x7061c8 ; VA=0067843B
c3_at 0x7423, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00678440
c3_at 0x7425, 2, je short 0x678450 ; VA=00678442
c3_at 0x7427, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00678444
c3_at 0x7429, 2, je short 0x678450 ; VA=00678446
c3_at 0x742b, 6, mov al, byte [dword eax + 0xc5] ; VA=00678448
c3_at 0x7431, 2, jmp short 0x678452 ; VA=0067844E
c3_at 0x7433, 2, mov al, strict byte 1 ; VA=00678450
c3_at 0x7435, 1, pop ebp ; VA=00678452
c3_at 0x7436, 3, ret 4 ; VA=00678453
opaque 0x7439, 0x277856, 0x2
c3_at 0x743b, 1, push ebp ; VA=00678458
c3_at 0x743c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678459
c3_at 0x743e, 1, push ebx ; VA=0067845B
c3_at 0x743f, 5, call near 0x705944 ; VA=0067845C
c3_at 0x7444, 3, mov edx, dword [byte ebp + 8] ; VA=00678461
c3_at 0x7447, 5, call near 0x7061c8 ; VA=00678464
c3_at 0x744c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00678469
c3_at 0x744e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067846B
c3_at 0x7450, 2, je short 0x678489 ; VA=0067846D
c3_at 0x7452, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067846F
c3_at 0x7454, 6, mov edx, dword [dword 0x5a8e28] ; VA=00678471
c3_at 0x745a, 5, call near 0x40470c ; VA=00678477
c3_at 0x745f, 2, c3rr 0x84, al, al ; test al, al ; VA=0067847C
c3_at 0x7461, 2, je short 0x678489 ; VA=0067847E
c3_at 0x7463, 3, mov al, byte [byte ebp + 0xc] ; VA=00678480
c3_at 0x7466, 6, mov byte [dword ebx + 0x278], al ; VA=00678483
c3_at 0x746c, 1, pop ebx ; VA=00678489
c3_at 0x746d, 1, pop ebp ; VA=0067848A
c3_at 0x746e, 3, ret 8 ; VA=0067848B
opaque 0x7471, 0x27788e, 0x2
c3_at 0x7473, 1, push ebp ; VA=00678490
c3_at 0x7474, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678491
c3_at 0x7476, 1, push ebx ; VA=00678493
c3_at 0x7477, 5, call near 0x705944 ; VA=00678494
c3_at 0x747c, 3, mov edx, dword [byte ebp + 8] ; VA=00678499
c3_at 0x747f, 5, call near 0x7061c8 ; VA=0067849C
c3_at 0x7484, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006784A1
c3_at 0x7486, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006784A3
c3_at 0x7488, 2, je short 0x6784c0 ; VA=006784A5
c3_at 0x748a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006784A7
c3_at 0x748c, 6, mov edx, dword [dword 0x5a8e28] ; VA=006784A9
c3_at 0x7492, 5, call near 0x40470c ; VA=006784AF
c3_at 0x7497, 2, c3rr 0x84, al, al ; test al, al ; VA=006784B4
c3_at 0x7499, 2, je short 0x6784c0 ; VA=006784B6
c3_at 0x749b, 6, mov al, byte [dword ebx + 0x278] ; VA=006784B8
c3_at 0x74a1, 2, jmp short 0x6784c2 ; VA=006784BE
c3_at 0x74a3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006784C0
c3_at 0x74a5, 1, pop ebx ; VA=006784C2
c3_at 0x74a6, 1, pop ebp ; VA=006784C3
c3_at 0x74a7, 3, ret 4 ; VA=006784C4
opaque 0x74aa, 0x2778c7, 0x1
c3_at 0x74ab, 1, push ebp ; VA=006784C8
c3_at 0x74ac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006784C9
c3_at 0x74ae, 1, push ebx ; VA=006784CB
c3_at 0x74af, 5, call near 0x705944 ; VA=006784CC
c3_at 0x74b4, 3, mov edx, dword [byte ebp + 8] ; VA=006784D1
c3_at 0x74b7, 5, call near 0x7061c8 ; VA=006784D4
c3_at 0x74bc, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006784D9
c3_at 0x74be, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006784DB
c3_at 0x74c0, 2, je short 0x6784ed ; VA=006784DD
c3_at 0x74c2, 6, lea eax, [dword ebx + 0x174] ; VA=006784DF
c3_at 0x74c8, 3, mov edx, dword [byte ebp + 0xc] ; VA=006784E5
c3_at 0x74cb, 5, call near 0x405454 ; VA=006784E8
c3_at 0x74d0, 1, pop ebx ; VA=006784ED
c3_at 0x74d1, 1, pop ebp ; VA=006784EE
c3_at 0x74d2, 3, ret 8 ; VA=006784EF
opaque 0x74d5, 0x2778f2, 0x2
c3_at 0x74d7, 1, push ebp ; VA=006784F4
c3_at 0x74d8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006784F5
c3_at 0x74da, 1, push ebx ; VA=006784F7
c3_at 0x74db, 1, push esi ; VA=006784F8
c3_at 0x74dc, 5, call near 0x705944 ; VA=006784F9
c3_at 0x74e1, 3, mov edx, dword [byte ebp + 8] ; VA=006784FE
c3_at 0x74e4, 5, call near 0x7061c8 ; VA=00678501
c3_at 0x74e9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00678506
c3_at 0x74eb, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00678508
c3_at 0x74ed, 2, je short 0x67853e ; VA=0067850A
c3_at 0x74ef, 4, cmp dword [byte ebx + 0x58], strict byte 0 ; VA=0067850C
c3_at 0x74f3, 2, je short 0x67853e ; VA=00678510
c3_at 0x74f5, 3, mov esi, dword [byte ebp + 0xc] ; VA=00678512
c3_at 0x74f8, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00678515
c3_at 0x74fa, 2, jge short 0x67851b ; VA=00678517
c3_at 0x74fc, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=00678519
c3_at 0x74fe, 3, mov eax, dword [byte ebx + 0x58] ; VA=0067851B
c3_at 0x7501, 5, call near 0x4c9d90 ; VA=0067851E
c3_at 0x7506, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=00678523
c3_at 0x7508, 2, jl short 0x678532 ; VA=00678525
c3_at 0x750a, 3, mov eax, dword [byte ebx + 0x58] ; VA=00678527
c3_at 0x750d, 5, call near 0x4c9d90 ; VA=0067852A
c3_at 0x7512, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0067852F
c3_at 0x7514, 1, dec esi ; VA=00678531
c3_at 0x7515, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=00678532
c3_at 0x7517, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00678534
c3_at 0x7519, 3, mov eax, dword [byte ebx + 0x58] ; VA=00678536
c3_at 0x751c, 2, mov ebx, dword [eax] ; VA=00678539
c3_at 0x751e, 3, call dword [byte ebx + 0x7c] ; VA=0067853B
c3_at 0x7521, 1, pop esi ; VA=0067853E
c3_at 0x7522, 1, pop ebx ; VA=0067853F
c3_at 0x7523, 1, pop ebp ; VA=00678540
c3_at 0x7524, 3, ret 8 ; VA=00678541
c3_at 0x7527, 1, push ebp ; VA=00678544
c3_at 0x7528, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678545
c3_at 0x752a, 5, call near 0x705944 ; VA=00678547
c3_at 0x752f, 3, mov edx, dword [byte ebp + 8] ; VA=0067854C
c3_at 0x7532, 5, call near 0x7061c8 ; VA=0067854F
c3_at 0x7537, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00678554
c3_at 0x7539, 2, je short 0x678565 ; VA=00678556
c3_at 0x753b, 4, cmp dword [byte eax + 0x58], strict byte 0 ; VA=00678558
c3_at 0x753f, 2, je short 0x678565 ; VA=0067855C
c3_at 0x7541, 5, call near 0x4cb730 ; VA=0067855E
c3_at 0x7546, 2, jmp short 0x678567 ; VA=00678563
c3_at 0x7548, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00678565
c3_at 0x754a, 1, pop ebp ; VA=00678567
c3_at 0x754b, 3, ret 4 ; VA=00678568
opaque 0x754e, 0x27796b, 0x1
c3_at 0x754f, 1, push ebp ; VA=0067856C
c3_at 0x7550, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067856D
c3_at 0x7552, 1, push ebx ; VA=0067856F
c3_at 0x7553, 5, call near 0x705944 ; VA=00678570
c3_at 0x7558, 3, mov edx, dword [byte ebp + 8] ; VA=00678575
c3_at 0x755b, 5, call near 0x7061c8 ; VA=00678578
c3_at 0x7560, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067857D
c3_at 0x7562, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067857F
c3_at 0x7564, 6, je near 0x678627 ; VA=00678581
c3_at 0x756a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00678587
c3_at 0x756c, 6, mov edx, dword [dword 0x5a8e28] ; VA=00678589
c3_at 0x7572, 5, call near 0x40470c ; VA=0067858F
c3_at 0x7577, 2, c3rr 0x84, al, al ; test al, al ; VA=00678594
c3_at 0x7579, 6, je near 0x678627 ; VA=00678596
c3_at 0x757f, 3, mov eax, dword [byte ebp + 0xc] ; VA=0067859C
c3_at 0x7582, 3, cmp eax, strict byte 5 ; VA=0067859F
c3_at 0x7585, 2, ja short 0x678623 ; VA=006785A2
c3_at 0x7587, 7, jmp dword [dword eax*4 + 0x6785ab] ; VA=006785A4
opaque 0x758e, 0x2779ab, 0x78
c3_at 0x7606, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00678623
c3_at 0x7608, 2, jmp short 0x678669 ; VA=00678625
c3_at 0x760a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00678627
c3_at 0x760c, 2, je short 0x678667 ; VA=00678629
c3_at 0x760e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067862B
c3_at 0x7610, 6, mov edx, dword [dword 0x5a7cc0] ; VA=0067862D
c3_at 0x7616, 5, call near 0x40470c ; VA=00678633
c3_at 0x761b, 2, c3rr 0x84, al, al ; test al, al ; VA=00678638
c3_at 0x761d, 2, je short 0x678667 ; VA=0067863A
c3_at 0x761f, 3, mov eax, dword [byte ebp + 0xc] ; VA=0067863C
c3_at 0x7622, 3, sub eax, strict byte 1 ; VA=0067863F
c3_at 0x7625, 2, jb short 0x67864b ; VA=00678642
c3_at 0x7627, 2, je short 0x678653 ; VA=00678644
c3_at 0x7629, 1, dec eax ; VA=00678646
c3_at 0x762a, 2, je short 0x67865b ; VA=00678647
c3_at 0x762c, 2, jmp short 0x678663 ; VA=00678649
c3_at 0x762e, 6, mov eax, dword [dword ebx + 0x270] ; VA=0067864B
c3_at 0x7634, 2, jmp short 0x678669 ; VA=00678651
c3_at 0x7636, 6, mov eax, dword [dword ebx + 0x268] ; VA=00678653
c3_at 0x763c, 2, jmp short 0x678669 ; VA=00678659
c3_at 0x763e, 6, mov eax, dword [dword ebx + 0x26c] ; VA=0067865B
c3_at 0x7644, 2, jmp short 0x678669 ; VA=00678661
c3_at 0x7646, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00678663
c3_at 0x7648, 2, jmp short 0x678669 ; VA=00678665
c3_at 0x764a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00678667
c3_at 0x764c, 1, pop ebx ; VA=00678669
c3_at 0x764d, 1, pop ebp ; VA=0067866A
c3_at 0x764e, 3, ret 8 ; VA=0067866B
opaque 0x7651, 0x277a6e, 0x2
c3_at 0x7653, 1, push ebp ; VA=00678670
c3_at 0x7654, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678671
c3_at 0x7656, 5, call near 0x705944 ; VA=00678673
c3_at 0x765b, 3, mov edx, dword [byte ebp + 8] ; VA=00678678
c3_at 0x765e, 5, call near 0x7061c8 ; VA=0067867B
c3_at 0x7663, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00678680
c3_at 0x7665, 2, je short 0x678689 ; VA=00678682
c3_at 0x7667, 5, call near 0x869cd4 ; VA=00678684
c3_at 0x766c, 1, pop ebp ; VA=00678689
c3_at 0x766d, 3, ret 4 ; VA=0067868A
opaque 0x7670, 0x277a8d, 0x3
c3_at 0x7673, 1, push ebp ; VA=00678690
c3_at 0x7674, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678691
c3_at 0x7676, 5, call near 0x705944 ; VA=00678693
c3_at 0x767b, 3, mov edx, dword [byte ebp + 8] ; VA=00678698
c3_at 0x767e, 5, call near 0x7061c8 ; VA=0067869B
c3_at 0x7683, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006786A0
c3_at 0x7685, 2, je short 0x6786a9 ; VA=006786A2
c3_at 0x7687, 5, call near 0x869cf8 ; VA=006786A4
c3_at 0x768c, 1, pop ebp ; VA=006786A9
c3_at 0x768d, 3, ret 4 ; VA=006786AA
opaque 0x7690, 0x277aad, 0x3
c3_at 0x7693, 1, push ebp ; VA=006786B0
c3_at 0x7694, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006786B1
c3_at 0x7696, 1, push ebx ; VA=006786B3
c3_at 0x7697, 5, call near 0x705944 ; VA=006786B4
c3_at 0x769c, 3, mov edx, dword [byte ebp + 8] ; VA=006786B9
c3_at 0x769f, 5, call near 0x7061c8 ; VA=006786BC
c3_at 0x76a4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006786C1
c3_at 0x76a6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006786C3
c3_at 0x76a8, 2, je short 0x678720 ; VA=006786C5
c3_at 0x76aa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006786C7
c3_at 0x76ac, 6, mov edx, dword [dword 0x5a8e28] ; VA=006786C9
c3_at 0x76b2, 5, call near 0x40470c ; VA=006786CF
c3_at 0x76b7, 2, c3rr 0x84, al, al ; test al, al ; VA=006786D4
c3_at 0x76b9, 2, je short 0x678720 ; VA=006786D6
c3_at 0x76bb, 4, cmp byte [byte ebp + 0xc], strict byte 1 ; VA=006786D8
c3_at 0x76bf, 2, jne short 0x6786ff ; VA=006786DC
c3_at 0x76c1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006786DE
c3_at 0x76c3, 7, cmp byte [dword eax + 0x278], strict byte 0 ; VA=006786E0
c3_at 0x76ca, 2, je short 0x6786f7 ; VA=006786E7
c3_at 0x76cc, 6, mov edx, dword [dword eax + 0xa0] ; VA=006786E9
c3_at 0x76d2, 6, cmp edx, dword [dword eax + 0xa8] ; VA=006786EF
c3_at 0x76d8, 2, jg short 0x6786fb ; VA=006786F5
c3_at 0x76da, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006786F7
c3_at 0x76dc, 2, jmp short 0x678722 ; VA=006786F9
c3_at 0x76de, 2, mov al, strict byte 1 ; VA=006786FB
c3_at 0x76e0, 2, jmp short 0x678722 ; VA=006786FD
c3_at 0x76e2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006786FF
c3_at 0x76e4, 7, cmp byte [dword eax + 0x278], strict byte 0 ; VA=00678701
c3_at 0x76eb, 2, je short 0x678718 ; VA=00678708
c3_at 0x76ed, 6, mov edx, dword [dword eax + 0xa4] ; VA=0067870A
c3_at 0x76f3, 6, cmp edx, dword [dword eax + 0xac] ; VA=00678710
c3_at 0x76f9, 2, jg short 0x67871c ; VA=00678716
c3_at 0x76fb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00678718
c3_at 0x76fd, 2, jmp short 0x678722 ; VA=0067871A
c3_at 0x76ff, 2, mov al, strict byte 1 ; VA=0067871C
c3_at 0x7701, 2, jmp short 0x678722 ; VA=0067871E
c3_at 0x7703, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00678720
c3_at 0x7705, 1, pop ebx ; VA=00678722
c3_at 0x7706, 1, pop ebp ; VA=00678723
c3_at 0x7707, 3, ret 8 ; VA=00678724
opaque 0x770a, 0x277b27, 0x1
c3_at 0x770b, 1, push ebp ; VA=00678728
c3_at 0x770c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678729
c3_at 0x770e, 1, push ebx ; VA=0067872B
c3_at 0x770f, 5, call near 0x705944 ; VA=0067872C
c3_at 0x7714, 3, mov edx, dword [byte ebp + 8] ; VA=00678731
c3_at 0x7717, 5, call near 0x7061c8 ; VA=00678734
c3_at 0x771c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00678739
c3_at 0x771e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067873B
c3_at 0x7720, 2, je short 0x678758 ; VA=0067873D
c3_at 0x7722, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067873F
c3_at 0x7724, 6, mov edx, dword [dword 0x867804] ; VA=00678741
c3_at 0x772a, 5, call near 0x40470c ; VA=00678747
c3_at 0x772f, 2, c3rr 0x84, al, al ; test al, al ; VA=0067874C
c3_at 0x7731, 2, je short 0x678758 ; VA=0067874E
c3_at 0x7733, 6, mov al, byte [dword ebx + 0x248] ; VA=00678750
c3_at 0x7739, 2, jmp short 0x67875a ; VA=00678756
c3_at 0x773b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00678758
c3_at 0x773d, 1, pop ebx ; VA=0067875A
c3_at 0x773e, 1, pop ebp ; VA=0067875B
c3_at 0x773f, 3, ret 4 ; VA=0067875C
opaque 0x7742, 0x277b5f, 0x1
c3_at 0x7743, 1, push ebp ; VA=00678760
c3_at 0x7744, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678761
c3_at 0x7746, 1, push ebx ; VA=00678763
c3_at 0x7747, 5, call near 0x705944 ; VA=00678764
c3_at 0x774c, 3, mov edx, dword [byte ebp + 8] ; VA=00678769
c3_at 0x774f, 5, call near 0x7061c8 ; VA=0067876C
c3_at 0x7754, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00678771
c3_at 0x7756, 5, call near 0x705944 ; VA=00678773
c3_at 0x775b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678778
c3_at 0x775e, 5, call near 0x710248 ; VA=0067877B
c3_at 0x7763, 6, mov dword [dword eax + 0x2ac], ebx ; VA=00678780
c3_at 0x7769, 1, pop ebx ; VA=00678786
c3_at 0x776a, 1, pop ebp ; VA=00678787
c3_at 0x776b, 3, ret 4 ; VA=00678788
opaque 0x776e, 0x277b8b, 0x1
c3_at 0x776f, 1, push ebp ; VA=0067878C
c3_at 0x7770, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067878D
c3_at 0x7772, 5, call near 0x705944 ; VA=0067878F
c3_at 0x7777, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678794
c3_at 0x777a, 5, call near 0x710248 ; VA=00678797
c3_at 0x777f, 3, mov edx, dword [byte ebp + 8] ; VA=0067879C
c3_at 0x7782, 6, mov ecx, dword [dword eax + 0x360] ; VA=0067879F
c3_at 0x7788, 2, mov dword [edx], ecx ; VA=006787A5
c3_at 0x778a, 3, mov edx, dword [byte ebp + 0xc] ; VA=006787A7
c3_at 0x778d, 6, mov eax, dword [dword eax + 0x364] ; VA=006787AA
c3_at 0x7793, 2, mov dword [edx], eax ; VA=006787B0
c3_at 0x7795, 1, pop ebp ; VA=006787B2
c3_at 0x7796, 3, ret 8 ; VA=006787B3
opaque 0x7799, 0x277bb6, 0x2
c3_at 0x779b, 1, push ebp ; VA=006787B8
c3_at 0x779c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006787B9
c3_at 0x779e, 5, call near 0x705944 ; VA=006787BB
c3_at 0x77a3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006787C0
c3_at 0x77a6, 5, call near 0x710248 ; VA=006787C3
c3_at 0x77ab, 3, mov edx, dword [byte ebp + 8] ; VA=006787C8
c3_at 0x77ae, 6, mov ecx, dword [dword eax + 0x368] ; VA=006787CB
c3_at 0x77b4, 2, mov dword [edx], ecx ; VA=006787D1
c3_at 0x77b6, 3, mov edx, dword [byte ebp + 0xc] ; VA=006787D3
c3_at 0x77b9, 6, mov eax, dword [dword eax + 0x36c] ; VA=006787D6
c3_at 0x77bf, 2, mov dword [edx], eax ; VA=006787DC
c3_at 0x77c1, 1, pop ebp ; VA=006787DE
c3_at 0x77c2, 3, ret 8 ; VA=006787DF
opaque 0x77c5, 0x277be2, 0x2
c3_at 0x77c7, 1, push ebp ; VA=006787E4
c3_at 0x77c8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006787E5
c3_at 0x77ca, 5, call near 0x705944 ; VA=006787E7
c3_at 0x77cf, 3, mov eax, dword [byte eax + 0x4c] ; VA=006787EC
c3_at 0x77d2, 6, mov eax, dword [dword eax + 0xc4] ; VA=006787EF
c3_at 0x77d8, 3, mov edx, dword [byte ebp + 8] ; VA=006787F5
c3_at 0x77db, 2, mov dword [edx], eax ; VA=006787F8
c3_at 0x77dd, 5, call near 0x705944 ; VA=006787FA
c3_at 0x77e2, 3, mov eax, dword [byte eax + 0x4c] ; VA=006787FF
c3_at 0x77e5, 6, mov eax, dword [dword eax + 0xcc] ; VA=00678802
c3_at 0x77eb, 3, mov edx, dword [byte ebp + 0xc] ; VA=00678808
c3_at 0x77ee, 2, mov dword [edx], eax ; VA=0067880B
c3_at 0x77f0, 5, call near 0x705944 ; VA=0067880D
c3_at 0x77f5, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678812
c3_at 0x77f8, 6, fld dword [dword eax + 0xc8] ; VA=00678815
c3_at 0x77fe, 2, fchs ; VA=0067881B
c3_at 0x7800, 3, mov eax, dword [byte ebp + 0x10] ; VA=0067881D
c3_at 0x7803, 2, fstp dword [eax] ; VA=00678820
c3_at 0x7805, 1, wait ; VA=00678822
c3_at 0x7806, 1, pop ebp ; VA=00678823
c3_at 0x7807, 3, ret 0xc ; VA=00678824
opaque 0x780a, 0x277c27, 0x1
c3_at 0x780b, 5, call near 0x705944 ; VA=00678828
c3_at 0x7810, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067882D
c3_at 0x7813, 5, call near 0x710248 ; VA=00678830
c3_at 0x7818, 5, call near 0x76fe78 ; VA=00678835
c3_at 0x781d, 1, ret ; VA=0067883A
opaque 0x781e, 0x277c3b, 0x1
c3_at 0x781f, 5, call near 0x705944 ; VA=0067883C
c3_at 0x7824, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678841
c3_at 0x7827, 5, call near 0x710248 ; VA=00678844
c3_at 0x782c, 6, mov ecx, dword [dword eax + 0x36c] ; VA=00678849
c3_at 0x7832, 6, mov edx, dword [dword eax + 0x368] ; VA=0067884F
c3_at 0x7838, 5, call near 0x76c7f0 ; VA=00678855
c3_at 0x783d, 1, ret ; VA=0067885A
opaque 0x783e, 0x277c5b, 0x1
c3_at 0x783f, 1, push ebp ; VA=0067885C
c3_at 0x7840, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067885D
c3_at 0x7842, 5, call near 0x705944 ; VA=0067885F
c3_at 0x7847, 3, mov edx, dword [byte ebp + 8] ; VA=00678864
c3_at 0x784a, 5, call near 0x7061c8 ; VA=00678867
c3_at 0x784f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067886C
c3_at 0x7851, 2, je short 0x678879 ; VA=0067886E
c3_at 0x7853, 2, mov dl, strict byte 1 ; VA=00678870
c3_at 0x7855, 5, call near 0x86a1d8 ; VA=00678872
c3_at 0x785a, 2, jmp short 0x67888e ; VA=00678877
c3_at 0x785c, 5, call near 0x867f24 ; VA=00678879
c3_at 0x7861, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067887E
c3_at 0x7863, 2, je short 0x67888e ; VA=00678880
c3_at 0x7865, 5, call near 0x867f24 ; VA=00678882
c3_at 0x786a, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00678887
c3_at 0x786c, 5, call near 0x86a1d8 ; VA=00678889
c3_at 0x7871, 1, pop ebp ; VA=0067888E
c3_at 0x7872, 3, ret 4 ; VA=0067888F
opaque 0x7875, 0x277c92, 0x2
c3_at 0x7877, 5, call near 0x867f24 ; VA=00678894
c3_at 0x787c, 1, ret ; VA=00678899
opaque 0x787d, 0x277c9a, 0x2
c3_at 0x787f, 1, push ebp ; VA=0067889C
c3_at 0x7880, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067889D
c3_at 0x7882, 5, call near 0x705944 ; VA=0067889F
c3_at 0x7887, 3, mov edx, dword [byte ebp + 8] ; VA=006788A4
c3_at 0x788a, 5, call near 0x7061c8 ; VA=006788A7
c3_at 0x788f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006788AC
c3_at 0x7891, 2, je short 0x6788b7 ; VA=006788AE
c3_at 0x7893, 5, call near 0x86a1cc ; VA=006788B0
c3_at 0x7898, 2, jmp short 0x6788b9 ; VA=006788B5
c3_at 0x789a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006788B7
c3_at 0x789c, 1, pop ebp ; VA=006788B9
c3_at 0x789d, 3, ret 4 ; VA=006788BA
opaque 0x78a0, 0x277cbd, 0x3
c3_at 0x78a3, 1, push ebp ; VA=006788C0
c3_at 0x78a4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006788C1
c3_at 0x78a6, 5, call near 0x705944 ; VA=006788C3
c3_at 0x78ab, 3, mov edx, dword [byte ebp + 8] ; VA=006788C8
c3_at 0x78ae, 5, call near 0x7061c8 ; VA=006788CB
c3_at 0x78b3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006788D0
c3_at 0x78b5, 2, je short 0x6788db ; VA=006788D2
c3_at 0x78b7, 5, call near 0x8698cc ; VA=006788D4
c3_at 0x78bc, 2, jmp short 0x6788ed ; VA=006788D9
c3_at 0x78be, 5, call near 0x705944 ; VA=006788DB
c3_at 0x78c3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006788E0
c3_at 0x78c6, 5, call near 0x710248 ; VA=006788E3
c3_at 0x78cb, 5, call near 0x8698cc ; VA=006788E8
c3_at 0x78d0, 1, pop ebp ; VA=006788ED
c3_at 0x78d1, 3, ret 4 ; VA=006788EE
opaque 0x78d4, 0x277cf1, 0x3
c3_at 0x78d7, 1, push ebp ; VA=006788F4
c3_at 0x78d8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006788F5
c3_at 0x78da, 5, call near 0x705944 ; VA=006788F7
c3_at 0x78df, 3, mov edx, dword [byte ebp + 8] ; VA=006788FC
c3_at 0x78e2, 5, call near 0x7061c8 ; VA=006788FF
c3_at 0x78e7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00678904
c3_at 0x78e9, 2, je short 0x67890d ; VA=00678906
c3_at 0x78eb, 5, call near 0x8699dc ; VA=00678908
c3_at 0x78f0, 1, pop ebp ; VA=0067890D
c3_at 0x78f1, 3, ret 4 ; VA=0067890E
opaque 0x78f4, 0x277d11, 0x3
c3_at 0x78f7, 1, push ebp ; VA=00678914
c3_at 0x78f8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678915
c3_at 0x78fa, 1, push ebx ; VA=00678917
c3_at 0x78fb, 5, call near 0x705944 ; VA=00678918
c3_at 0x7900, 3, mov edx, dword [byte ebp + 8] ; VA=0067891D
c3_at 0x7903, 5, call near 0x7061c8 ; VA=00678920
c3_at 0x7908, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00678925
c3_at 0x790a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00678927
c3_at 0x790c, 6, je near 0x6789e8 ; VA=00678929
c3_at 0x7912, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067892F
c3_at 0x7914, 6, mov edx, dword [dword 0x5f6e24] ; VA=00678931
c3_at 0x791a, 5, call near 0x40470c ; VA=00678937
c3_at 0x791f, 2, c3rr 0x84, al, al ; test al, al ; VA=0067893C
c3_at 0x7921, 6, je near 0x6789e8 ; VA=0067893E
c3_at 0x7927, 3, mov eax, dword [byte ebp + 0xc] ; VA=00678944
c3_at 0x792a, 3, add eax, strict byte 4 ; VA=00678947
c3_at 0x792d, 3, cmp eax, strict byte 8 ; VA=0067894A
c3_at 0x7930, 6, ja near 0x6789e8 ; VA=0067894D
c3_at 0x7936, 7, jmp dword [dword eax*4 + 0x67895a] ; VA=00678953
opaque 0x793d, 0x277d5a, 0x24
c3_at 0x7961, 3, mov edx, dword [byte ebp + 0x10] ; VA=0067897E
c3_at 0x7964, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00678981
c3_at 0x7966, 5, call near 0x5f7d3c ; VA=00678983
c3_at 0x796b, 2, jmp short 0x6789e8 ; VA=00678988
c3_at 0x796d, 3, mov edx, dword [byte ebp + 0x10] ; VA=0067898A
c3_at 0x7970, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067898D
c3_at 0x7972, 5, call near 0x5f7d00 ; VA=0067898F
c3_at 0x7977, 2, jmp short 0x6789e8 ; VA=00678994
c3_at 0x7979, 3, mov edx, dword [byte ebp + 0x10] ; VA=00678996
c3_at 0x797c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00678999
c3_at 0x797e, 5, call near 0x5f7d48 ; VA=0067899B
c3_at 0x7983, 2, jmp short 0x6789e8 ; VA=006789A0
c3_at 0x7985, 3, mov edx, dword [byte ebp + 0x10] ; VA=006789A2
c3_at 0x7988, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006789A5
c3_at 0x798a, 5, call near 0x5f7d24 ; VA=006789A7
c3_at 0x798f, 2, jmp short 0x6789e8 ; VA=006789AC
c3_at 0x7991, 3, mov edx, dword [byte ebp + 0x10] ; VA=006789AE
c3_at 0x7994, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006789B1
c3_at 0x7996, 5, call near 0x5f7ce8 ; VA=006789B3
c3_at 0x799b, 2, jmp short 0x6789e8 ; VA=006789B8
c3_at 0x799d, 3, mov edx, dword [byte ebp + 0x10] ; VA=006789BA
c3_at 0x79a0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006789BD
c3_at 0x79a2, 5, call near 0x5f7d0c ; VA=006789BF
c3_at 0x79a7, 2, jmp short 0x6789e8 ; VA=006789C4
c3_at 0x79a9, 3, mov edx, dword [byte ebp + 0x10] ; VA=006789C6
c3_at 0x79ac, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006789C9
c3_at 0x79ae, 5, call near 0x5f7d30 ; VA=006789CB
c3_at 0x79b3, 2, jmp short 0x6789e8 ; VA=006789D0
c3_at 0x79b5, 3, mov edx, dword [byte ebp + 0x10] ; VA=006789D2
c3_at 0x79b8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006789D5
c3_at 0x79ba, 5, call near 0x5f7d18 ; VA=006789D7
c3_at 0x79bf, 2, jmp short 0x6789e8 ; VA=006789DC
c3_at 0x79c1, 3, mov edx, dword [byte ebp + 0x10] ; VA=006789DE
c3_at 0x79c4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006789E1
c3_at 0x79c6, 5, call near 0x5f7cf4 ; VA=006789E3
c3_at 0x79cb, 1, pop ebx ; VA=006789E8
c3_at 0x79cc, 1, pop ebp ; VA=006789E9
c3_at 0x79cd, 3, ret 0xc ; VA=006789EA
opaque 0x79d0, 0x277ded, 0x3
c3_at 0x79d3, 1, push ebp ; VA=006789F0
c3_at 0x79d4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006789F1
c3_at 0x79d6, 1, push ebx ; VA=006789F3
c3_at 0x79d7, 5, call near 0x705944 ; VA=006789F4
c3_at 0x79dc, 3, mov edx, dword [byte ebp + 8] ; VA=006789F9
c3_at 0x79df, 5, call near 0x7061c8 ; VA=006789FC
c3_at 0x79e4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00678A01
c3_at 0x79e6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00678A03
c3_at 0x79e8, 2, je short 0x678a21 ; VA=00678A05
c3_at 0x79ea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00678A07
c3_at 0x79ec, 6, mov edx, dword [dword 0x5f6e24] ; VA=00678A09
c3_at 0x79f2, 5, call near 0x40470c ; VA=00678A0F
c3_at 0x79f7, 2, c3rr 0x84, al, al ; test al, al ; VA=00678A14
c3_at 0x79f9, 2, je short 0x678a21 ; VA=00678A16
c3_at 0x79fb, 3, mov eax, dword [byte ebp + 0xc] ; VA=00678A18
c3_at 0x79fe, 6, mov dword [dword ebx + 0x1ac], eax ; VA=00678A1B
c3_at 0x7a04, 1, pop ebx ; VA=00678A21
c3_at 0x7a05, 1, pop ebp ; VA=00678A22
c3_at 0x7a06, 3, ret 8 ; VA=00678A23
opaque 0x7a09, 0x277e26, 0x2
c3_at 0x7a0b, 1, push ebp ; VA=00678A28
c3_at 0x7a0c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678A29
c3_at 0x7a0e, 1, push ebx ; VA=00678A2B
c3_at 0x7a0f, 5, call near 0x705944 ; VA=00678A2C
c3_at 0x7a14, 3, mov edx, dword [byte ebp + 8] ; VA=00678A31
c3_at 0x7a17, 5, call near 0x7061c8 ; VA=00678A34
c3_at 0x7a1c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00678A39
c3_at 0x7a1e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00678A3B
c3_at 0x7a20, 2, je short 0x678a59 ; VA=00678A3D
c3_at 0x7a22, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00678A3F
c3_at 0x7a24, 6, mov edx, dword [dword 0x5f6e24] ; VA=00678A41
c3_at 0x7a2a, 5, call near 0x40470c ; VA=00678A47
c3_at 0x7a2f, 2, c3rr 0x84, al, al ; test al, al ; VA=00678A4C
c3_at 0x7a31, 2, je short 0x678a59 ; VA=00678A4E
c3_at 0x7a33, 3, mov eax, dword [byte ebp + 0xc] ; VA=00678A50
c3_at 0x7a36, 6, mov dword [dword ebx + 0x1b0], eax ; VA=00678A53
c3_at 0x7a3c, 1, pop ebx ; VA=00678A59
c3_at 0x7a3d, 1, pop ebp ; VA=00678A5A
c3_at 0x7a3e, 3, ret 8 ; VA=00678A5B
opaque 0x7a41, 0x277e5e, 0x2
c3_at 0x7a43, 1, push ebp ; VA=00678A60
c3_at 0x7a44, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678A61
c3_at 0x7a46, 3, add esp, strict byte -8 ; VA=00678A63
c3_at 0x7a49, 1, push ebx ; VA=00678A66
c3_at 0x7a4a, 1, push esi ; VA=00678A67
c3_at 0x7a4b, 5, call near 0x705944 ; VA=00678A68
c3_at 0x7a50, 3, mov edx, dword [byte ebp + 8] ; VA=00678A6D
c3_at 0x7a53, 5, call near 0x7061c8 ; VA=00678A70
c3_at 0x7a58, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00678A75
c3_at 0x7a5a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00678A77
c3_at 0x7a5c, 2, je short 0x678ad2 ; VA=00678A79
c3_at 0x7a5e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00678A7B
c3_at 0x7a60, 6, mov edx, dword [dword 0x5f6e24] ; VA=00678A7D
c3_at 0x7a66, 5, call near 0x40470c ; VA=00678A83
c3_at 0x7a6b, 2, c3rr 0x84, al, al ; test al, al ; VA=00678A88
c3_at 0x7a6d, 2, je short 0x678ad2 ; VA=00678A8A
c3_at 0x7a6f, 2, c3rr 0x8b, esi, ebx ; mov esi, ebx ; VA=00678A8C
c3_at 0x7a71, 3, mov eax, dword [byte ebp + 0xc] ; VA=00678A8E
c3_at 0x7a74, 6, mov dword [dword esi + 0x1b4], eax ; VA=00678A91
c3_at 0x7a7a, 3, mov eax, dword [byte ebp + 0x10] ; VA=00678A97
c3_at 0x7a7d, 6, mov dword [dword esi + 0x1b8], eax ; VA=00678A9A
c3_at 0x7a83, 3, mov eax, dword [byte ebp + 0x14] ; VA=00678AA0
c3_at 0x7a86, 6, mov dword [dword esi + 0x1bc], eax ; VA=00678AA3
c3_at 0x7a8c, 3, mov eax, dword [byte ebp + 0x18] ; VA=00678AA9
c3_at 0x7a8f, 6, mov dword [dword esi + 0x1c0], eax ; VA=00678AAC
c3_at 0x7a95, 3, push dword [byte ebp + 0x1c] ; VA=00678AB2
c3_at 0x7a98, 3, push dword [byte ebp + 0x20] ; VA=00678AB5
c3_at 0x7a9b, 3, lea eax, [byte ebp - 8] ; VA=00678AB8
c3_at 0x7a9e, 5, call near 0x4a2130 ; VA=00678ABB
c3_at 0x7aa3, 3, mov eax, dword [byte ebp - 8] ; VA=00678AC0
c3_at 0x7aa6, 6, mov dword [dword esi + 0x1c4], eax ; VA=00678AC3
c3_at 0x7aac, 3, mov eax, dword [byte ebp - 4] ; VA=00678AC9
c3_at 0x7aaf, 6, mov dword [dword esi + 0x1c8], eax ; VA=00678ACC
c3_at 0x7ab5, 1, pop esi ; VA=00678AD2
c3_at 0x7ab6, 1, pop ebx ; VA=00678AD3
c3_at 0x7ab7, 1, pop ecx ; VA=00678AD4
c3_at 0x7ab8, 1, pop ecx ; VA=00678AD5
c3_at 0x7ab9, 1, pop ebp ; VA=00678AD6
c3_at 0x7aba, 3, ret 0x1c ; VA=00678AD7
opaque 0x7abd, 0x277eda, 0x2
c3_at 0x7abf, 1, push ebp ; VA=00678ADC
c3_at 0x7ac0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678ADD
c3_at 0x7ac2, 1, push ebx ; VA=00678ADF
c3_at 0x7ac3, 5, call near 0x705944 ; VA=00678AE0
c3_at 0x7ac8, 3, mov edx, dword [byte ebp + 8] ; VA=00678AE5
c3_at 0x7acb, 5, call near 0x7061c8 ; VA=00678AE8
c3_at 0x7ad0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00678AED
c3_at 0x7ad2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00678AEF
c3_at 0x7ad4, 2, je short 0x678b48 ; VA=00678AF1
c3_at 0x7ad6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00678AF3
c3_at 0x7ad8, 6, mov edx, dword [dword 0x5f6e24] ; VA=00678AF5
c3_at 0x7ade, 5, call near 0x40470c ; VA=00678AFB
c3_at 0x7ae3, 2, c3rr 0x84, al, al ; test al, al ; VA=00678B00
c3_at 0x7ae5, 2, je short 0x678b48 ; VA=00678B02
c3_at 0x7ae7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00678B04
c3_at 0x7ae9, 6, mov edx, dword [dword eax + 0x1b4] ; VA=00678B06
c3_at 0x7aef, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00678B0C
c3_at 0x7af2, 2, mov dword [ecx], edx ; VA=00678B0F
c3_at 0x7af4, 6, mov edx, dword [dword eax + 0x1b8] ; VA=00678B11
c3_at 0x7afa, 3, mov ecx, dword [byte ebp + 0x10] ; VA=00678B17
c3_at 0x7afd, 2, mov dword [ecx], edx ; VA=00678B1A
c3_at 0x7aff, 6, mov edx, dword [dword eax + 0x1bc] ; VA=00678B1C
c3_at 0x7b05, 3, mov ecx, dword [byte ebp + 0x14] ; VA=00678B22
c3_at 0x7b08, 2, mov dword [ecx], edx ; VA=00678B25
c3_at 0x7b0a, 6, mov edx, dword [dword eax + 0x1c0] ; VA=00678B27
c3_at 0x7b10, 3, mov ecx, dword [byte ebp + 0x18] ; VA=00678B2D
c3_at 0x7b13, 2, mov dword [ecx], edx ; VA=00678B30
c3_at 0x7b15, 6, mov edx, dword [dword eax + 0x1c4] ; VA=00678B32
c3_at 0x7b1b, 3, mov ecx, dword [byte ebp + 0x1c] ; VA=00678B38
c3_at 0x7b1e, 2, mov dword [ecx], edx ; VA=00678B3B
c3_at 0x7b20, 6, mov eax, dword [dword eax + 0x1c8] ; VA=00678B3D
c3_at 0x7b26, 3, mov edx, dword [byte ebp + 0x20] ; VA=00678B43
c3_at 0x7b29, 2, mov dword [edx], eax ; VA=00678B46
c3_at 0x7b2b, 1, pop ebx ; VA=00678B48
c3_at 0x7b2c, 1, pop ebp ; VA=00678B49
c3_at 0x7b2d, 3, ret 0x1c ; VA=00678B4A
opaque 0x7b30, 0x277f4d, 0x3
c3_at 0x7b33, 1, push ebp ; VA=00678B50
c3_at 0x7b34, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678B51
c3_at 0x7b36, 1, push ebx ; VA=00678B53
c3_at 0x7b37, 5, call near 0x705944 ; VA=00678B54
c3_at 0x7b3c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678B59
c3_at 0x7b3f, 5, call near 0x7101f0 ; VA=00678B5C
c3_at 0x7b44, 6, mov eax, dword [dword eax + 0xe8] ; VA=00678B61
c3_at 0x7b4a, 6, mov eax, dword [dword eax + 0xb0] ; VA=00678B67
c3_at 0x7b50, 3, mov edx, dword [byte ebp + 8] ; VA=00678B6D
c3_at 0x7b53, 5, call near 0x870ae0 ; VA=00678B70
c3_at 0x7b58, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00678B75
c3_at 0x7b5a, 5, call near 0x705944 ; VA=00678B77
c3_at 0x7b5f, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678B7C
c3_at 0x7b62, 5, call near 0x7101f0 ; VA=00678B7F
c3_at 0x7b67, 6, mov eax, dword [dword eax + 0xe8] ; VA=00678B84
c3_at 0x7b6d, 6, mov dword [dword eax + 0xc8], ebx ; VA=00678B8A
c3_at 0x7b73, 1, pop ebx ; VA=00678B90
c3_at 0x7b74, 1, pop ebp ; VA=00678B91
c3_at 0x7b75, 3, ret 4 ; VA=00678B92
opaque 0x7b78, 0x277f95, 0x3
c3_at 0x7b7b, 1, push ebp ; VA=00678B98
c3_at 0x7b7c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678B99
c3_at 0x7b7e, 5, call near 0x705944 ; VA=00678B9B
c3_at 0x7b83, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678BA0
c3_at 0x7b86, 5, call near 0x7101f0 ; VA=00678BA3
c3_at 0x7b8b, 6, mov eax, dword [dword eax + 0xe8] ; VA=00678BA8
c3_at 0x7b91, 3, mov dl, byte [byte ebp + 8] ; VA=00678BAE
c3_at 0x7b94, 6, mov byte [dword eax + 0xcc], dl ; VA=00678BB1
c3_at 0x7b9a, 1, pop ebp ; VA=00678BB7
c3_at 0x7b9b, 3, ret 4 ; VA=00678BB8
opaque 0x7b9e, 0x277fbb, 0x1
c3_at 0x7b9f, 1, push ebp ; VA=00678BBC
c3_at 0x7ba0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678BBD
c3_at 0x7ba2, 5, call near 0x705944 ; VA=00678BBF
c3_at 0x7ba7, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678BC4
c3_at 0x7baa, 5, call near 0x7101f0 ; VA=00678BC7
c3_at 0x7baf, 6, mov eax, dword [dword eax + 0xe8] ; VA=00678BCC
c3_at 0x7bb5, 3, mov edx, dword [byte ebp + 8] ; VA=00678BD2
c3_at 0x7bb8, 6, mov dword [dword eax + 0xd0], edx ; VA=00678BD5
c3_at 0x7bbe, 1, pop ebp ; VA=00678BDB
c3_at 0x7bbf, 3, ret 4 ; VA=00678BDC
opaque 0x7bc2, 0x277fdf, 0x1
c3_at 0x7bc3, 1, push ebp ; VA=00678BE0
c3_at 0x7bc4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678BE1
c3_at 0x7bc6, 5, call near 0x705944 ; VA=00678BE3
c3_at 0x7bcb, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678BE8
c3_at 0x7bce, 5, call near 0x7101f0 ; VA=00678BEB
c3_at 0x7bd3, 6, mov eax, dword [dword eax + 0xe8] ; VA=00678BF0
c3_at 0x7bd9, 3, mov edx, dword [byte ebp + 8] ; VA=00678BF6
c3_at 0x7bdc, 6, mov dword [dword eax + 0xd4], edx ; VA=00678BF9
c3_at 0x7be2, 1, pop ebp ; VA=00678BFF
c3_at 0x7be3, 3, ret 4 ; VA=00678C00
opaque 0x7be6, 0x278003, 0x1
c3_at 0x7be7, 1, push ebp ; VA=00678C04
c3_at 0x7be8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678C05
c3_at 0x7bea, 5, call near 0x705944 ; VA=00678C07
c3_at 0x7bef, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678C0C
c3_at 0x7bf2, 5, call near 0x7101f0 ; VA=00678C0F
c3_at 0x7bf7, 6, mov eax, dword [dword eax + 0xe8] ; VA=00678C14
c3_at 0x7bfd, 3, mov dl, byte [byte ebp + 8] ; VA=00678C1A
c3_at 0x7c00, 6, mov byte [dword eax + 0xd8], dl ; VA=00678C1D
c3_at 0x7c06, 1, pop ebp ; VA=00678C23
c3_at 0x7c07, 3, ret 4 ; VA=00678C24
opaque 0x7c0a, 0x278027, 0x1
c3_at 0x7c0b, 1, push ebp ; VA=00678C28
c3_at 0x7c0c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678C29
c3_at 0x7c0e, 5, call near 0x705944 ; VA=00678C2B
c3_at 0x7c13, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678C30
c3_at 0x7c16, 5, call near 0x7101f0 ; VA=00678C33
c3_at 0x7c1b, 6, mov eax, dword [dword eax + 0xe8] ; VA=00678C38
c3_at 0x7c21, 3, mov edx, dword [byte ebp + 8] ; VA=00678C3E
c3_at 0x7c24, 6, mov dword [dword eax + 0xdc], edx ; VA=00678C41
c3_at 0x7c2a, 1, pop ebp ; VA=00678C47
c3_at 0x7c2b, 3, ret 4 ; VA=00678C48
opaque 0x7c2e, 0x27804b, 0x1
c3_at 0x7c2f, 1, push ebp ; VA=00678C4C
c3_at 0x7c30, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678C4D
c3_at 0x7c32, 5, call near 0x705944 ; VA=00678C4F
c3_at 0x7c37, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678C54
c3_at 0x7c3a, 5, call near 0x7101f0 ; VA=00678C57
c3_at 0x7c3f, 6, mov eax, dword [dword eax + 0xe8] ; VA=00678C5C
c3_at 0x7c45, 3, mov edx, dword [byte ebp + 8] ; VA=00678C62
c3_at 0x7c48, 6, mov dword [dword eax + 0xe0], edx ; VA=00678C65
c3_at 0x7c4e, 1, pop ebp ; VA=00678C6B
c3_at 0x7c4f, 3, ret 4 ; VA=00678C6C
opaque 0x7c52, 0x27806f, 0x1
c3_at 0x7c53, 1, push ebp ; VA=00678C70
c3_at 0x7c54, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678C71
c3_at 0x7c56, 5, call near 0x705944 ; VA=00678C73
c3_at 0x7c5b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678C78
c3_at 0x7c5e, 5, call near 0x7101f0 ; VA=00678C7B
c3_at 0x7c63, 6, mov eax, dword [dword eax + 0xe8] ; VA=00678C80
c3_at 0x7c69, 3, mov edx, dword [byte ebp + 8] ; VA=00678C86
c3_at 0x7c6c, 6, mov dword [dword eax + 0xe4], edx ; VA=00678C89
c3_at 0x7c72, 1, pop ebp ; VA=00678C8F
c3_at 0x7c73, 3, ret 4 ; VA=00678C90
opaque 0x7c76, 0x278093, 0x1
c3_at 0x7c77, 1, push ebp ; VA=00678C94
c3_at 0x7c78, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678C95
c3_at 0x7c7a, 5, call near 0x705944 ; VA=00678C97
c3_at 0x7c7f, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678C9C
c3_at 0x7c82, 5, call near 0x7101f0 ; VA=00678C9F
c3_at 0x7c87, 6, mov eax, dword [dword eax + 0xe8] ; VA=00678CA4
c3_at 0x7c8d, 3, mov edx, dword [byte ebp + 8] ; VA=00678CAA
c3_at 0x7c90, 6, mov dword [dword eax + 0xe8], edx ; VA=00678CAD
c3_at 0x7c96, 1, pop ebp ; VA=00678CB3
c3_at 0x7c97, 3, ret 4 ; VA=00678CB4
opaque 0x7c9a, 0x2780b7, 0x1
c3_at 0x7c9b, 1, push ebp ; VA=00678CB8
c3_at 0x7c9c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678CB9
c3_at 0x7c9e, 5, call near 0x705944 ; VA=00678CBB
c3_at 0x7ca3, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678CC0
c3_at 0x7ca6, 5, call near 0x7101f0 ; VA=00678CC3
c3_at 0x7cab, 6, mov eax, dword [dword eax + 0xe8] ; VA=00678CC8
c3_at 0x7cb1, 3, mov edx, dword [byte ebp + 8] ; VA=00678CCE
c3_at 0x7cb4, 6, mov dword [dword eax + 0xec], edx ; VA=00678CD1
c3_at 0x7cba, 1, pop ebp ; VA=00678CD7
c3_at 0x7cbb, 3, ret 4 ; VA=00678CD8
opaque 0x7cbe, 0x2780db, 0x1
c3_at 0x7cbf, 1, push ebp ; VA=00678CDC
c3_at 0x7cc0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678CDD
c3_at 0x7cc2, 5, call near 0x705944 ; VA=00678CDF
c3_at 0x7cc7, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678CE4
c3_at 0x7cca, 5, call near 0x7101f0 ; VA=00678CE7
c3_at 0x7ccf, 6, mov eax, dword [dword eax + 0xe8] ; VA=00678CEC
c3_at 0x7cd5, 3, mov edx, dword [byte ebp + 8] ; VA=00678CF2
c3_at 0x7cd8, 6, mov dword [dword eax + 0xf0], edx ; VA=00678CF5
c3_at 0x7cde, 1, pop ebp ; VA=00678CFB
c3_at 0x7cdf, 3, ret 4 ; VA=00678CFC
opaque 0x7ce2, 0x2780ff, 0x1
c3_at 0x7ce3, 1, push ebp ; VA=00678D00
c3_at 0x7ce4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678D01
c3_at 0x7ce6, 5, call near 0x705944 ; VA=00678D03
c3_at 0x7ceb, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678D08
c3_at 0x7cee, 5, call near 0x7101f0 ; VA=00678D0B
c3_at 0x7cf3, 6, mov eax, dword [dword eax + 0xe8] ; VA=00678D10
c3_at 0x7cf9, 3, mov dl, byte [byte ebp + 8] ; VA=00678D16
c3_at 0x7cfc, 6, mov byte [dword eax + 0xf4], dl ; VA=00678D19
c3_at 0x7d02, 1, pop ebp ; VA=00678D1F
c3_at 0x7d03, 3, ret 4 ; VA=00678D20
opaque 0x7d06, 0x278123, 0x1
c3_at 0x7d07, 1, push ebp ; VA=00678D24
c3_at 0x7d08, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678D25
c3_at 0x7d0a, 1, push ebx ; VA=00678D27
c3_at 0x7d0b, 5, call near 0x705944 ; VA=00678D28
c3_at 0x7d10, 3, mov edx, dword [byte ebp + 8] ; VA=00678D2D
c3_at 0x7d13, 5, call near 0x7060d8 ; VA=00678D30
c3_at 0x7d18, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00678D35
c3_at 0x7d1a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00678D37
c3_at 0x7d1c, 2, je short 0x678d5c ; VA=00678D39
c3_at 0x7d1e, 5, call near 0x705944 ; VA=00678D3B
c3_at 0x7d23, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678D40
c3_at 0x7d26, 5, call near 0x7101f0 ; VA=00678D43
c3_at 0x7d2b, 6, mov eax, dword [dword eax + 0xe8] ; VA=00678D48
c3_at 0x7d31, 6, mov eax, dword [dword eax + 0xa4] ; VA=00678D4E
c3_at 0x7d37, 5, call near 0x5d7064 ; VA=00678D54
c3_at 0x7d3c, 3, mov dword [byte eax + 0xc], ebx ; VA=00678D59
c3_at 0x7d3f, 1, pop ebx ; VA=00678D5C
c3_at 0x7d40, 1, pop ebp ; VA=00678D5D
c3_at 0x7d41, 3, ret 4 ; VA=00678D5E
opaque 0x7d44, 0x278161, 0x3
c3_at 0x7d47, 1, push ebp ; VA=00678D64
c3_at 0x7d48, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678D65
c3_at 0x7d4a, 1, push ebx ; VA=00678D67
c3_at 0x7d4b, 5, call near 0x705944 ; VA=00678D68
c3_at 0x7d50, 3, mov edx, dword [byte ebp + 8] ; VA=00678D6D
c3_at 0x7d53, 5, call near 0x7060d8 ; VA=00678D70
c3_at 0x7d58, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00678D75
c3_at 0x7d5a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00678D77
c3_at 0x7d5c, 2, je short 0x678d9b ; VA=00678D79
c3_at 0x7d5e, 5, call near 0x705944 ; VA=00678D7B
c3_at 0x7d63, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678D80
c3_at 0x7d66, 5, call near 0x7101f0 ; VA=00678D83
c3_at 0x7d6b, 6, mov eax, dword [dword eax + 0xe8] ; VA=00678D88
c3_at 0x7d71, 6, mov eax, dword [dword eax + 0xa4] ; VA=00678D8E
c3_at 0x7d77, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00678D94
c3_at 0x7d79, 5, call near 0x5d70d0 ; VA=00678D96
c3_at 0x7d7e, 1, pop ebx ; VA=00678D9B
c3_at 0x7d7f, 1, pop ebp ; VA=00678D9C
c3_at 0x7d80, 3, ret 4 ; VA=00678D9D
c3_at 0x7d83, 1, push ebp ; VA=00678DA0
c3_at 0x7d84, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678DA1
c3_at 0x7d86, 1, push ebx ; VA=00678DA3
c3_at 0x7d87, 5, call near 0x705944 ; VA=00678DA4
c3_at 0x7d8c, 3, mov edx, dword [byte ebp + 8] ; VA=00678DA9
c3_at 0x7d8f, 5, call near 0x7060d8 ; VA=00678DAC
c3_at 0x7d94, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00678DB1
c3_at 0x7d96, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00678DB3
c3_at 0x7d98, 2, je short 0x678dde ; VA=00678DB5
c3_at 0x7d9a, 5, call near 0x705944 ; VA=00678DB7
c3_at 0x7d9f, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678DBC
c3_at 0x7da2, 5, call near 0x7101f0 ; VA=00678DBF
c3_at 0x7da7, 6, mov eax, dword [dword eax + 0xe8] ; VA=00678DC4
c3_at 0x7dad, 6, mov eax, dword [dword eax + 0xa4] ; VA=00678DCA
c3_at 0x7db3, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00678DD0
c3_at 0x7db5, 5, call near 0x5d715c ; VA=00678DD2
c3_at 0x7dba, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00678DD7
c3_at 0x7dbc, 3, setge al ; VA=00678DD9
c3_at 0x7dbf, 2, jmp short 0x678de0 ; VA=00678DDC
c3_at 0x7dc1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00678DDE
c3_at 0x7dc3, 1, pop ebx ; VA=00678DE0
c3_at 0x7dc4, 1, pop ebp ; VA=00678DE1
c3_at 0x7dc5, 3, ret 4 ; VA=00678DE2
opaque 0x7dc8, 0x2781e5, 0x3
c3_at 0x7dcb, 1, push ebp ; VA=00678DE8
c3_at 0x7dcc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678DE9
c3_at 0x7dce, 1, push ebx ; VA=00678DEB
c3_at 0x7dcf, 5, call near 0x705944 ; VA=00678DEC
c3_at 0x7dd4, 3, mov edx, dword [byte ebp + 8] ; VA=00678DF1
c3_at 0x7dd7, 5, call near 0x7060d8 ; VA=00678DF4
c3_at 0x7ddc, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00678DF9
c3_at 0x7dde, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00678DFB
c3_at 0x7de0, 2, je short 0x678e20 ; VA=00678DFD
c3_at 0x7de2, 5, call near 0x705944 ; VA=00678DFF
c3_at 0x7de7, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678E04
c3_at 0x7dea, 5, call near 0x7101f0 ; VA=00678E07
c3_at 0x7def, 6, mov eax, dword [dword eax + 0xe8] ; VA=00678E0C
c3_at 0x7df5, 6, mov eax, dword [dword eax + 0xac] ; VA=00678E12
c3_at 0x7dfb, 5, call near 0x5d7064 ; VA=00678E18
c3_at 0x7e00, 3, mov dword [byte eax + 0xc], ebx ; VA=00678E1D
c3_at 0x7e03, 1, pop ebx ; VA=00678E20
c3_at 0x7e04, 1, pop ebp ; VA=00678E21
c3_at 0x7e05, 3, ret 4 ; VA=00678E22
opaque 0x7e08, 0x278225, 0x3
c3_at 0x7e0b, 1, push ebp ; VA=00678E28
c3_at 0x7e0c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678E29
c3_at 0x7e0e, 1, push ebx ; VA=00678E2B
c3_at 0x7e0f, 5, call near 0x705944 ; VA=00678E2C
c3_at 0x7e14, 3, mov edx, dword [byte ebp + 8] ; VA=00678E31
c3_at 0x7e17, 5, call near 0x7060d8 ; VA=00678E34
c3_at 0x7e1c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00678E39
c3_at 0x7e1e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00678E3B
c3_at 0x7e20, 2, je short 0x678e85 ; VA=00678E3D
c3_at 0x7e22, 5, call near 0x705944 ; VA=00678E3F
c3_at 0x7e27, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678E44
c3_at 0x7e2a, 5, call near 0x7101f0 ; VA=00678E47
c3_at 0x7e2f, 6, mov eax, dword [dword eax + 0xe8] ; VA=00678E4C
c3_at 0x7e35, 6, mov eax, dword [dword eax + 0xac] ; VA=00678E52
c3_at 0x7e3b, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00678E58
c3_at 0x7e3d, 5, call near 0x5d715c ; VA=00678E5A
c3_at 0x7e42, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00678E5F
c3_at 0x7e44, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00678E61
c3_at 0x7e46, 2, jl short 0x678e85 ; VA=00678E63
c3_at 0x7e48, 5, call near 0x705944 ; VA=00678E65
c3_at 0x7e4d, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678E6A
c3_at 0x7e50, 5, call near 0x7101f0 ; VA=00678E6D
c3_at 0x7e55, 6, mov eax, dword [dword eax + 0xe8] ; VA=00678E72
c3_at 0x7e5b, 6, mov eax, dword [dword eax + 0xac] ; VA=00678E78
c3_at 0x7e61, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00678E7E
c3_at 0x7e63, 5, call near 0x4260dc ; VA=00678E80
c3_at 0x7e68, 1, pop ebx ; VA=00678E85
c3_at 0x7e69, 1, pop ebp ; VA=00678E86
c3_at 0x7e6a, 3, ret 4 ; VA=00678E87
opaque 0x7e6d, 0x27828a, 0x2
c3_at 0x7e6f, 1, push ebp ; VA=00678E8C
c3_at 0x7e70, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678E8D
c3_at 0x7e72, 1, push ebx ; VA=00678E8F
c3_at 0x7e73, 5, call near 0x705944 ; VA=00678E90
c3_at 0x7e78, 3, mov edx, dword [byte ebp + 8] ; VA=00678E95
c3_at 0x7e7b, 5, call near 0x7060d8 ; VA=00678E98
c3_at 0x7e80, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00678E9D
c3_at 0x7e82, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00678E9F
c3_at 0x7e84, 2, je short 0x678eca ; VA=00678EA1
c3_at 0x7e86, 5, call near 0x705944 ; VA=00678EA3
c3_at 0x7e8b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678EA8
c3_at 0x7e8e, 5, call near 0x7101f0 ; VA=00678EAB
c3_at 0x7e93, 6, mov eax, dword [dword eax + 0xe8] ; VA=00678EB0
c3_at 0x7e99, 6, mov eax, dword [dword eax + 0xac] ; VA=00678EB6
c3_at 0x7e9f, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00678EBC
c3_at 0x7ea1, 5, call near 0x5d715c ; VA=00678EBE
c3_at 0x7ea6, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00678EC3
c3_at 0x7ea8, 3, setge al ; VA=00678EC5
c3_at 0x7eab, 2, jmp short 0x678ecc ; VA=00678EC8
c3_at 0x7ead, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00678ECA
c3_at 0x7eaf, 1, pop ebx ; VA=00678ECC
c3_at 0x7eb0, 1, pop ebp ; VA=00678ECD
c3_at 0x7eb1, 3, ret 4 ; VA=00678ECE
opaque 0x7eb4, 0x2782d1, 0x3
c3_at 0x7eb7, 5, call near 0x705944 ; VA=00678ED4
c3_at 0x7ebc, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678ED9
c3_at 0x7ebf, 5, call near 0x7101f0 ; VA=00678EDC
c3_at 0x7ec4, 6, mov eax, dword [dword eax + 0xe8] ; VA=00678EE1
c3_at 0x7eca, 6, mov eax, dword [dword eax + 0xac] ; VA=00678EE7
c3_at 0x7ed0, 5, call near 0x425d38 ; VA=00678EED
c3_at 0x7ed5, 1, ret ; VA=00678EF2
opaque 0x7ed6, 0x2782f3, 0x1
c3_at 0x7ed7, 5, call near 0x705944 ; VA=00678EF4
c3_at 0x7edc, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678EF9
c3_at 0x7edf, 5, call near 0x7101f0 ; VA=00678EFC
c3_at 0x7ee4, 6, mov eax, dword [dword eax + 0xe8] ; VA=00678F01
c3_at 0x7eea, 6, mov eax, dword [dword eax + 0xa4] ; VA=00678F07
c3_at 0x7ef0, 5, call near 0x425d38 ; VA=00678F0D
c3_at 0x7ef5, 1, ret ; VA=00678F12
opaque 0x7ef6, 0x278313, 0x1
c3_at 0x7ef7, 5, call near 0x705944 ; VA=00678F14
c3_at 0x7efc, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678F19
c3_at 0x7eff, 5, call near 0x7101f0 ; VA=00678F1C
c3_at 0x7f04, 6, mov eax, dword [dword eax + 0xe8] ; VA=00678F21
c3_at 0x7f0a, 5, call near 0x5d8460 ; VA=00678F27
c3_at 0x7f0f, 1, ret ; VA=00678F2C
opaque 0x7f10, 0x27832d, 0x3
c3_at 0x7f13, 1, push ebp ; VA=00678F30
c3_at 0x7f14, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678F31
c3_at 0x7f16, 1, push ebx ; VA=00678F33
c3_at 0x7f17, 5, call near 0x705944 ; VA=00678F34
c3_at 0x7f1c, 3, mov edx, dword [byte ebp + 8] ; VA=00678F39
c3_at 0x7f1f, 5, call near 0x7060d8 ; VA=00678F3C
c3_at 0x7f24, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00678F41
c3_at 0x7f26, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00678F43
c3_at 0x7f28, 2, je short 0x678f67 ; VA=00678F45
c3_at 0x7f2a, 5, call near 0x705944 ; VA=00678F47
c3_at 0x7f2f, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678F4C
c3_at 0x7f32, 5, call near 0x7101f0 ; VA=00678F4F
c3_at 0x7f37, 6, mov eax, dword [dword eax + 0xe8] ; VA=00678F54
c3_at 0x7f3d, 6, mov eax, dword [dword eax + 0xb4] ; VA=00678F5A
c3_at 0x7f43, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00678F60
c3_at 0x7f45, 5, call near 0x5d77d0 ; VA=00678F62
c3_at 0x7f4a, 1, pop ebx ; VA=00678F67
c3_at 0x7f4b, 1, pop ebp ; VA=00678F68
c3_at 0x7f4c, 3, ret 4 ; VA=00678F69
c3_at 0x7f4f, 1, push ebp ; VA=00678F6C
c3_at 0x7f50, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678F6D
c3_at 0x7f52, 1, push ebx ; VA=00678F6F
c3_at 0x7f53, 5, call near 0x705944 ; VA=00678F70
c3_at 0x7f58, 3, mov edx, dword [byte ebp + 8] ; VA=00678F75
c3_at 0x7f5b, 5, call near 0x7060d8 ; VA=00678F78
c3_at 0x7f60, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00678F7D
c3_at 0x7f62, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00678F7F
c3_at 0x7f64, 2, je short 0x678fa8 ; VA=00678F81
c3_at 0x7f66, 5, call near 0x705944 ; VA=00678F83
c3_at 0x7f6b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678F88
c3_at 0x7f6e, 5, call near 0x7101f0 ; VA=00678F8B
c3_at 0x7f73, 6, mov eax, dword [dword eax + 0xe8] ; VA=00678F90
c3_at 0x7f79, 6, mov eax, dword [dword eax + 0xb4] ; VA=00678F96
c3_at 0x7f7f, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00678F9C
c3_at 0x7f81, 5, call near 0x5d7808 ; VA=00678F9E
c3_at 0x7f86, 5, call near 0x404574 ; VA=00678FA3
c3_at 0x7f8b, 1, pop ebx ; VA=00678FA8
c3_at 0x7f8c, 1, pop ebp ; VA=00678FA9
c3_at 0x7f8d, 3, ret 4 ; VA=00678FAA
opaque 0x7f90, 0x2783ad, 0x3
c3_at 0x7f93, 1, push ebp ; VA=00678FB0
c3_at 0x7f94, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00678FB1
c3_at 0x7f96, 1, push ebx ; VA=00678FB3
c3_at 0x7f97, 5, call near 0x705944 ; VA=00678FB4
c3_at 0x7f9c, 3, mov edx, dword [byte ebp + 8] ; VA=00678FB9
c3_at 0x7f9f, 5, call near 0x7060d8 ; VA=00678FBC
c3_at 0x7fa4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00678FC1
c3_at 0x7fa6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00678FC3
c3_at 0x7fa8, 2, je short 0x678fee ; VA=00678FC5
c3_at 0x7faa, 5, call near 0x705944 ; VA=00678FC7
c3_at 0x7faf, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678FCC
c3_at 0x7fb2, 5, call near 0x7101f0 ; VA=00678FCF
c3_at 0x7fb7, 6, mov eax, dword [dword eax + 0xe8] ; VA=00678FD4
c3_at 0x7fbd, 6, mov eax, dword [dword eax + 0xb4] ; VA=00678FDA
c3_at 0x7fc3, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00678FE0
c3_at 0x7fc5, 5, call near 0x5d7808 ; VA=00678FE2
c3_at 0x7fca, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00678FE7
c3_at 0x7fcc, 3, setne al ; VA=00678FE9
c3_at 0x7fcf, 2, jmp short 0x678ff0 ; VA=00678FEC
c3_at 0x7fd1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00678FEE
c3_at 0x7fd3, 1, pop ebx ; VA=00678FF0
c3_at 0x7fd4, 1, pop ebp ; VA=00678FF1
c3_at 0x7fd5, 3, ret 4 ; VA=00678FF2
opaque 0x7fd8, 0x2783f5, 0x3
c3_at 0x7fdb, 5, call near 0x705944 ; VA=00678FF8
c3_at 0x7fe0, 3, mov eax, dword [byte eax + 0x4c] ; VA=00678FFD
c3_at 0x7fe3, 5, call near 0x7101f0 ; VA=00679000
c3_at 0x7fe8, 6, mov eax, dword [dword eax + 0xe8] ; VA=00679005
c3_at 0x7fee, 6, mov eax, dword [dword eax + 0xb4] ; VA=0067900B
c3_at 0x7ff4, 5, call near 0x425d38 ; VA=00679011
c3_at 0x7ff9, 1, ret ; VA=00679016
opaque 0x7ffa, 0x278417, 0x1
c3_at 0x7ffb, 1, push ebp ; VA=00679018
c3_at 0x7ffc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00679019
c3_at 0x7ffe, 1, push ebx ; VA=0067901B
c3_at 0x7fff, 5, call near 0x705944 ; VA=0067901C
c3_at 0x8004, 3, mov edx, dword [byte ebp + 8] ; VA=00679021
c3_at 0x8007, 5, call near 0x706180 ; VA=00679024
c3_at 0x800c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00679029
c3_at 0x800e, 5, call near 0x705944 ; VA=0067902B
c3_at 0x8013, 3, mov eax, dword [byte eax + 0x4c] ; VA=00679030
c3_at 0x8016, 5, call near 0x7101f0 ; VA=00679033
c3_at 0x801b, 6, mov eax, dword [dword eax + 0xe8] ; VA=00679038
c3_at 0x8021, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0067903E
c3_at 0x8023, 5, call near 0x5d84b4 ; VA=00679040
c3_at 0x8028, 1, pop ebx ; VA=00679045
c3_at 0x8029, 1, pop ebp ; VA=00679046
c3_at 0x802a, 3, ret 4 ; VA=00679047
opaque 0x802d, 0x27844a, 0x2
c3_at 0x802f, 5, call near 0x705944 ; VA=0067904C
c3_at 0x8034, 3, mov eax, dword [byte eax + 0x4c] ; VA=00679051
c3_at 0x8037, 5, call near 0x7101f0 ; VA=00679054
c3_at 0x803c, 6, mov eax, dword [dword eax + 0xe8] ; VA=00679059
c3_at 0x8042, 5, call near 0x5d84a8 ; VA=0067905F
c3_at 0x8047, 1, ret ; VA=00679064
opaque 0x8048, 0x278465, 0x3
c3_at 0x804b, 5, call near 0x705944 ; VA=00679068
c3_at 0x8050, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067906D
c3_at 0x8053, 5, call near 0x7101f0 ; VA=00679070
c3_at 0x8058, 6, mov eax, dword [dword eax + 0xe8] ; VA=00679075
c3_at 0x805e, 7, cmp dword [dword eax + 0xf8], strict byte 0 ; VA=0067907B
c3_at 0x8065, 2, je short 0x6790a2 ; VA=00679082
c3_at 0x8067, 5, call near 0x705944 ; VA=00679084
c3_at 0x806c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00679089
c3_at 0x806f, 5, call near 0x7101f0 ; VA=0067908C
c3_at 0x8074, 6, mov eax, dword [dword eax + 0xe8] ; VA=00679091
c3_at 0x807a, 6, mov eax, dword [dword eax + 0xf8] ; VA=00679097
c3_at 0x8080, 5, call near 0x5d89b8 ; VA=0067909D
c3_at 0x8085, 1, ret ; VA=006790A2
opaque 0x8086, 0x2784a3, 0x1
c3_at 0x8087, 1, push ebp ; VA=006790A4
c3_at 0x8088, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006790A5
c3_at 0x808a, 1, push ebx ; VA=006790A7
c3_at 0x808b, 5, call near 0x705944 ; VA=006790A8
c3_at 0x8090, 3, mov edx, dword [byte ebp + 8] ; VA=006790AD
c3_at 0x8093, 5, call near 0x7060d8 ; VA=006790B0
c3_at 0x8098, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006790B5
c3_at 0x809a, 5, call near 0x705944 ; VA=006790B7
c3_at 0x809f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006790BC
c3_at 0x80a2, 5, call near 0x7101f0 ; VA=006790BF
c3_at 0x80a7, 6, mov eax, dword [dword eax + 0xe8] ; VA=006790C4
c3_at 0x80ad, 7, cmp dword [dword eax + 0xf8], strict byte 0 ; VA=006790CA
c3_at 0x80b4, 2, je short 0x6790f3 ; VA=006790D1
c3_at 0x80b6, 5, call near 0x705944 ; VA=006790D3
c3_at 0x80bb, 3, mov eax, dword [byte eax + 0x4c] ; VA=006790D8
c3_at 0x80be, 5, call near 0x7101f0 ; VA=006790DB
c3_at 0x80c3, 6, mov eax, dword [dword eax + 0xe8] ; VA=006790E0
c3_at 0x80c9, 6, mov eax, dword [dword eax + 0xf8] ; VA=006790E6
c3_at 0x80cf, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006790EC
c3_at 0x80d1, 5, call near 0x5d8970 ; VA=006790EE
c3_at 0x80d6, 1, pop ebx ; VA=006790F3
c3_at 0x80d7, 1, pop ebp ; VA=006790F4
c3_at 0x80d8, 3, ret 4 ; VA=006790F5
c3_at 0x80db, 1, push ebp ; VA=006790F8
c3_at 0x80dc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006790F9
c3_at 0x80de, 1, push ebx ; VA=006790FB
c3_at 0x80df, 5, call near 0x705944 ; VA=006790FC
c3_at 0x80e4, 3, mov edx, dword [byte ebp + 8] ; VA=00679101
c3_at 0x80e7, 5, call near 0x7060d8 ; VA=00679104
c3_at 0x80ec, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00679109
c3_at 0x80ee, 5, call near 0x705944 ; VA=0067910B
c3_at 0x80f3, 3, mov eax, dword [byte eax + 0x4c] ; VA=00679110
c3_at 0x80f6, 5, call near 0x7101f0 ; VA=00679113
c3_at 0x80fb, 6, mov eax, dword [dword eax + 0xe8] ; VA=00679118
c3_at 0x8101, 7, cmp dword [dword eax + 0xf8], strict byte 0 ; VA=0067911E
c3_at 0x8108, 2, je short 0x679147 ; VA=00679125
c3_at 0x810a, 5, call near 0x705944 ; VA=00679127
c3_at 0x810f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067912C
c3_at 0x8112, 5, call near 0x7101f0 ; VA=0067912F
c3_at 0x8117, 6, mov eax, dword [dword eax + 0xe8] ; VA=00679134
c3_at 0x811d, 6, mov eax, dword [dword eax + 0xf8] ; VA=0067913A
c3_at 0x8123, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00679140
c3_at 0x8125, 5, call near 0x5d89a0 ; VA=00679142
c3_at 0x812a, 1, pop ebx ; VA=00679147
c3_at 0x812b, 1, pop ebp ; VA=00679148
c3_at 0x812c, 3, ret 4 ; VA=00679149
c3_at 0x812f, 1, push ebp ; VA=0067914C
c3_at 0x8130, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067914D
c3_at 0x8132, 1, push ebx ; VA=0067914F
c3_at 0x8133, 1, push esi ; VA=00679150
c3_at 0x8134, 5, call near 0x705944 ; VA=00679151
c3_at 0x8139, 3, mov edx, dword [byte ebp + 8] ; VA=00679156
c3_at 0x813c, 5, call near 0x7060d8 ; VA=00679159
c3_at 0x8141, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0067915E
c3_at 0x8143, 5, call near 0x705944 ; VA=00679160
c3_at 0x8148, 3, mov eax, dword [byte eax + 0x4c] ; VA=00679165
c3_at 0x814b, 5, call near 0x7101f0 ; VA=00679168
c3_at 0x8150, 6, mov eax, dword [dword eax + 0xe8] ; VA=0067916D
c3_at 0x8156, 7, cmp dword [dword eax + 0xf8], strict byte 0 ; VA=00679173
c3_at 0x815d, 2, je short 0x6791a1 ; VA=0067917A
c3_at 0x815f, 5, call near 0x705944 ; VA=0067917C
c3_at 0x8164, 3, mov eax, dword [byte eax + 0x4c] ; VA=00679181
c3_at 0x8167, 5, call near 0x7101f0 ; VA=00679184
c3_at 0x816c, 6, mov eax, dword [dword eax + 0xe8] ; VA=00679189
c3_at 0x8172, 6, mov eax, dword [dword eax + 0xf8] ; VA=0067918F
c3_at 0x8178, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00679195
c3_at 0x817a, 5, call near 0x5d89ac ; VA=00679197
c3_at 0x817f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067919C
c3_at 0x8181, 3, setge bl ; VA=0067919E
c3_at 0x8184, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006791A1
c3_at 0x8186, 1, pop esi ; VA=006791A3
c3_at 0x8187, 1, pop ebx ; VA=006791A4
c3_at 0x8188, 1, pop ebp ; VA=006791A5
c3_at 0x8189, 3, ret 4 ; VA=006791A6
opaque 0x818c, 0x2785a9, 0x3
c3_at 0x818f, 5, call near 0x705944 ; VA=006791AC
c3_at 0x8194, 3, mov eax, dword [byte eax + 0x4c] ; VA=006791B1
c3_at 0x8197, 5, call near 0x7101f0 ; VA=006791B4
c3_at 0x819c, 6, mov eax, dword [dword eax + 0xe8] ; VA=006791B9
c3_at 0x81a2, 7, cmp dword [dword eax + 0xf8], strict byte 0 ; VA=006791BF
c3_at 0x81a9, 2, je short 0x6791e6 ; VA=006791C6
c3_at 0x81ab, 5, call near 0x705944 ; VA=006791C8
c3_at 0x81b0, 3, mov eax, dword [byte eax + 0x4c] ; VA=006791CD
c3_at 0x81b3, 5, call near 0x7101f0 ; VA=006791D0
c3_at 0x81b8, 6, mov eax, dword [dword eax + 0xe8] ; VA=006791D5
c3_at 0x81be, 6, mov eax, dword [dword eax + 0xf8] ; VA=006791DB
c3_at 0x81c4, 5, call near 0x5d89c4 ; VA=006791E1
c3_at 0x81c9, 1, ret ; VA=006791E6
opaque 0x81ca, 0x2785e7, 0x1
c3_at 0x81cb, 1, push ebp ; VA=006791E8
c3_at 0x81cc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006791E9
c3_at 0x81ce, 5, call near 0x705944 ; VA=006791EB
c3_at 0x81d3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006791F0
c3_at 0x81d6, 5, call near 0x7101f0 ; VA=006791F3
c3_at 0x81db, 6, mov eax, dword [dword eax + 0xe8] ; VA=006791F8
c3_at 0x81e1, 7, cmp dword [dword eax + 0xf8], strict byte 0 ; VA=006791FE
c3_at 0x81e8, 2, je short 0x679226 ; VA=00679205
c3_at 0x81ea, 5, call near 0x705944 ; VA=00679207
c3_at 0x81ef, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067920C
c3_at 0x81f2, 5, call near 0x7101f0 ; VA=0067920F
c3_at 0x81f7, 6, mov eax, dword [dword eax + 0xe8] ; VA=00679214
c3_at 0x81fd, 6, mov eax, dword [dword eax + 0xf8] ; VA=0067921A
c3_at 0x8203, 3, mov dl, byte [byte ebp + 8] ; VA=00679220
c3_at 0x8206, 3, mov byte [byte eax + 0x10], dl ; VA=00679223
c3_at 0x8209, 1, pop ebp ; VA=00679226
c3_at 0x820a, 3, ret 4 ; VA=00679227
opaque 0x820d, 0x27862a, 0x2
c3_at 0x820f, 1, push ebp ; VA=0067922C
c3_at 0x8210, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067922D
c3_at 0x8212, 5, call near 0x705944 ; VA=0067922F
c3_at 0x8217, 3, mov eax, dword [byte eax + 0x4c] ; VA=00679234
c3_at 0x821a, 5, call near 0x7101f0 ; VA=00679237
c3_at 0x821f, 6, mov eax, dword [dword eax + 0xe8] ; VA=0067923C
c3_at 0x8225, 7, cmp dword [dword eax + 0xa4], strict byte 0 ; VA=00679242
c3_at 0x822c, 2, je short 0x67926a ; VA=00679249
c3_at 0x822e, 5, call near 0x705944 ; VA=0067924B
c3_at 0x8233, 3, mov eax, dword [byte eax + 0x4c] ; VA=00679250
c3_at 0x8236, 5, call near 0x7101f0 ; VA=00679253
c3_at 0x823b, 6, mov eax, dword [dword eax + 0xe8] ; VA=00679258
c3_at 0x8241, 6, mov eax, dword [dword eax + 0xb4] ; VA=0067925E
c3_at 0x8247, 3, mov dl, byte [byte ebp + 8] ; VA=00679264
c3_at 0x824a, 3, mov byte [byte eax + 0x1c], dl ; VA=00679267
c3_at 0x824d, 1, pop ebp ; VA=0067926A
c3_at 0x824e, 3, ret 4 ; VA=0067926B
opaque 0x8251, 0x27866e, 0x2
c3_at 0x8253, 1, push ebp ; VA=00679270
c3_at 0x8254, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00679271
c3_at 0x8256, 3, add esp, strict byte -0x10 ; VA=00679273
c3_at 0x8259, 1, push esi ; VA=00679276
c3_at 0x825a, 1, push edi ; VA=00679277
c3_at 0x825b, 5, call near 0x705944 ; VA=00679278
c3_at 0x8260, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067927D
c3_at 0x8263, 5, call near 0x7101f0 ; VA=00679280
c3_at 0x8268, 6, mov eax, dword [dword eax + 0xe8] ; VA=00679285
c3_at 0x826e, 7, cmp dword [dword eax + 0xa4], strict byte 0 ; VA=0067928B
c3_at 0x8275, 2, je short 0x6792cb ; VA=00679292
c3_at 0x8277, 3, push dword [byte ebp + 8] ; VA=00679294
c3_at 0x827a, 3, push dword [byte ebp + 0xc] ; VA=00679297
c3_at 0x827d, 3, push dword [byte ebp + 0x10] ; VA=0067929A
c3_at 0x8280, 3, push dword [byte ebp + 0x14] ; VA=0067929D
c3_at 0x8283, 3, lea eax, [byte ebp - 0x10] ; VA=006792A0
c3_at 0x8286, 5, call near 0x4a21e8 ; VA=006792A3
c3_at 0x828b, 5, call near 0x705944 ; VA=006792A8
c3_at 0x8290, 3, mov eax, dword [byte eax + 0x4c] ; VA=006792AD
c3_at 0x8293, 5, call near 0x7101f0 ; VA=006792B0
c3_at 0x8298, 6, mov eax, dword [dword eax + 0xe8] ; VA=006792B5
c3_at 0x829e, 6, mov eax, dword [dword eax + 0xb4] ; VA=006792BB
c3_at 0x82a4, 3, lea esi, [byte ebp - 0x10] ; VA=006792C1
c3_at 0x82a7, 3, lea edi, [byte eax + 0x20] ; VA=006792C4
c3_at 0x82aa, 1, db 0xa5 ; VA=006792C7 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x82ab, 1, db 0xa5 ; VA=006792C8 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x82ac, 1, db 0xa5 ; VA=006792C9 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x82ad, 1, db 0xa5 ; VA=006792CA OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x82ae, 1, pop edi ; VA=006792CB
c3_at 0x82af, 1, pop esi ; VA=006792CC
c3_at 0x82b0, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006792CD
c3_at 0x82b2, 1, pop ebp ; VA=006792CF
c3_at 0x82b3, 3, ret 0x10 ; VA=006792D0
opaque 0x82b6, 0x2786d3, 0x1
c3_at 0x82b7, 1, push ebp ; VA=006792D4
c3_at 0x82b8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006792D5
c3_at 0x82ba, 3, add esp, strict byte -0x10 ; VA=006792D7
c3_at 0x82bd, 1, push esi ; VA=006792DA
c3_at 0x82be, 1, push edi ; VA=006792DB
c3_at 0x82bf, 5, call near 0x705944 ; VA=006792DC
c3_at 0x82c4, 3, mov eax, dword [byte eax + 0x4c] ; VA=006792E1
c3_at 0x82c7, 5, call near 0x7101f0 ; VA=006792E4
c3_at 0x82cc, 6, mov eax, dword [dword eax + 0xe8] ; VA=006792E9
c3_at 0x82d2, 7, cmp dword [dword eax + 0xa4], strict byte 0 ; VA=006792EF
c3_at 0x82d9, 2, je short 0x67932f ; VA=006792F6
c3_at 0x82db, 3, push dword [byte ebp + 8] ; VA=006792F8
c3_at 0x82de, 3, push dword [byte ebp + 0xc] ; VA=006792FB
c3_at 0x82e1, 3, push dword [byte ebp + 0x10] ; VA=006792FE
c3_at 0x82e4, 3, push dword [byte ebp + 0x14] ; VA=00679301
c3_at 0x82e7, 3, lea eax, [byte ebp - 0x10] ; VA=00679304
c3_at 0x82ea, 5, call near 0x4a21e8 ; VA=00679307
c3_at 0x82ef, 5, call near 0x705944 ; VA=0067930C
c3_at 0x82f4, 3, mov eax, dword [byte eax + 0x4c] ; VA=00679311
c3_at 0x82f7, 5, call near 0x7101f0 ; VA=00679314
c3_at 0x82fc, 6, mov eax, dword [dword eax + 0xe8] ; VA=00679319
c3_at 0x8302, 6, mov eax, dword [dword eax + 0xb4] ; VA=0067931F
c3_at 0x8308, 3, lea esi, [byte ebp - 0x10] ; VA=00679325
c3_at 0x830b, 3, lea edi, [byte eax + 0x30] ; VA=00679328
c3_at 0x830e, 1, db 0xa5 ; VA=0067932B OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x830f, 1, db 0xa5 ; VA=0067932C OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x8310, 1, db 0xa5 ; VA=0067932D OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x8311, 1, db 0xa5 ; VA=0067932E OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x8312, 1, pop edi ; VA=0067932F
c3_at 0x8313, 1, pop esi ; VA=00679330
c3_at 0x8314, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00679331
c3_at 0x8316, 1, pop ebp ; VA=00679333
c3_at 0x8317, 3, ret 0x10 ; VA=00679334
opaque 0x831a, 0x278737, 0x1
c3_at 0x831b, 1, push ebp ; VA=00679338
c3_at 0x831c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00679339
c3_at 0x831e, 5, call near 0x705944 ; VA=0067933B
c3_at 0x8323, 3, mov eax, dword [byte eax + 0x4c] ; VA=00679340
c3_at 0x8326, 5, call near 0x7101f0 ; VA=00679343
c3_at 0x832b, 6, mov eax, dword [dword eax + 0xe8] ; VA=00679348
c3_at 0x8331, 7, cmp dword [dword eax + 0xa4], strict byte 0 ; VA=0067934E
c3_at 0x8338, 2, je short 0x679376 ; VA=00679355
c3_at 0x833a, 5, call near 0x705944 ; VA=00679357
c3_at 0x833f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067935C
c3_at 0x8342, 5, call near 0x7101f0 ; VA=0067935F
c3_at 0x8347, 6, mov eax, dword [dword eax + 0xe8] ; VA=00679364
c3_at 0x834d, 6, mov eax, dword [dword eax + 0xb4] ; VA=0067936A
c3_at 0x8353, 3, mov edx, dword [byte ebp + 8] ; VA=00679370
c3_at 0x8356, 3, mov dword [byte eax + 0x40], edx ; VA=00679373
c3_at 0x8359, 1, pop ebp ; VA=00679376
c3_at 0x835a, 3, ret 4 ; VA=00679377
opaque 0x835d, 0x27877a, 0x2
c3_at 0x835f, 1, push ebp ; VA=0067937C
c3_at 0x8360, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067937D
c3_at 0x8362, 5, call near 0x705944 ; VA=0067937F
c3_at 0x8367, 3, mov eax, dword [byte eax + 0x4c] ; VA=00679384
c3_at 0x836a, 5, call near 0x7101f0 ; VA=00679387
c3_at 0x836f, 6, mov eax, dword [dword eax + 0xe8] ; VA=0067938C
c3_at 0x8375, 7, cmp dword [dword eax + 0xa4], strict byte 0 ; VA=00679392
c3_at 0x837c, 2, je short 0x6793ba ; VA=00679399
c3_at 0x837e, 5, call near 0x705944 ; VA=0067939B
c3_at 0x8383, 3, mov eax, dword [byte eax + 0x4c] ; VA=006793A0
c3_at 0x8386, 5, call near 0x7101f0 ; VA=006793A3
c3_at 0x838b, 6, mov eax, dword [dword eax + 0xe8] ; VA=006793A8
c3_at 0x8391, 6, mov eax, dword [dword eax + 0xb4] ; VA=006793AE
c3_at 0x8397, 3, mov edx, dword [byte ebp + 8] ; VA=006793B4
c3_at 0x839a, 3, mov dword [byte eax + 0x44], edx ; VA=006793B7
c3_at 0x839d, 1, pop ebp ; VA=006793BA
c3_at 0x839e, 3, ret 4 ; VA=006793BB
opaque 0x83a1, 0x2787be, 0x2
c3_at 0x83a3, 1, push ebp ; VA=006793C0
c3_at 0x83a4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006793C1
c3_at 0x83a6, 5, call near 0x705944 ; VA=006793C3
c3_at 0x83ab, 3, mov eax, dword [byte eax + 0x4c] ; VA=006793C8
c3_at 0x83ae, 5, call near 0x7101f0 ; VA=006793CB
c3_at 0x83b3, 6, mov eax, dword [dword eax + 0xe8] ; VA=006793D0
c3_at 0x83b9, 7, cmp dword [dword eax + 0xa4], strict byte 0 ; VA=006793D6
c3_at 0x83c0, 2, je short 0x6793fe ; VA=006793DD
c3_at 0x83c2, 5, call near 0x705944 ; VA=006793DF
c3_at 0x83c7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006793E4
c3_at 0x83ca, 5, call near 0x7101f0 ; VA=006793E7
c3_at 0x83cf, 6, mov eax, dword [dword eax + 0xe8] ; VA=006793EC
c3_at 0x83d5, 6, mov eax, dword [dword eax + 0xb4] ; VA=006793F2
c3_at 0x83db, 3, mov edx, dword [byte ebp + 8] ; VA=006793F8
c3_at 0x83de, 3, mov dword [byte eax + 0x54], edx ; VA=006793FB
c3_at 0x83e1, 1, pop ebp ; VA=006793FE
c3_at 0x83e2, 3, ret 4 ; VA=006793FF
opaque 0x83e5, 0x278802, 0x2
c3_at 0x83e7, 1, push ebp ; VA=00679404
c3_at 0x83e8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00679405
c3_at 0x83ea, 5, call near 0x705944 ; VA=00679407
c3_at 0x83ef, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067940C
c3_at 0x83f2, 5, call near 0x7101f0 ; VA=0067940F
c3_at 0x83f7, 6, mov eax, dword [dword eax + 0xe8] ; VA=00679414
c3_at 0x83fd, 7, cmp dword [dword eax + 0xa4], strict byte 0 ; VA=0067941A
c3_at 0x8404, 2, je short 0x679442 ; VA=00679421
c3_at 0x8406, 5, call near 0x705944 ; VA=00679423
c3_at 0x840b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00679428
c3_at 0x840e, 5, call near 0x7101f0 ; VA=0067942B
c3_at 0x8413, 6, mov eax, dword [dword eax + 0xe8] ; VA=00679430
c3_at 0x8419, 6, mov eax, dword [dword eax + 0xb4] ; VA=00679436
c3_at 0x841f, 3, mov edx, dword [byte ebp + 8] ; VA=0067943C
c3_at 0x8422, 3, mov dword [byte eax + 0x48], edx ; VA=0067943F
c3_at 0x8425, 1, pop ebp ; VA=00679442
c3_at 0x8426, 3, ret 4 ; VA=00679443
opaque 0x8429, 0x278846, 0x2
c3_at 0x842b, 1, push ebp ; VA=00679448
c3_at 0x842c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00679449
c3_at 0x842e, 5, call near 0x705944 ; VA=0067944B
c3_at 0x8433, 3, mov eax, dword [byte eax + 0x4c] ; VA=00679450
c3_at 0x8436, 5, call near 0x7101f0 ; VA=00679453
c3_at 0x843b, 6, mov eax, dword [dword eax + 0xe8] ; VA=00679458
c3_at 0x8441, 7, cmp dword [dword eax + 0xa4], strict byte 0 ; VA=0067945E
c3_at 0x8448, 2, je short 0x679486 ; VA=00679465
c3_at 0x844a, 5, call near 0x705944 ; VA=00679467
c3_at 0x844f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067946C
c3_at 0x8452, 5, call near 0x7101f0 ; VA=0067946F
c3_at 0x8457, 6, mov eax, dword [dword eax + 0xe8] ; VA=00679474
c3_at 0x845d, 6, mov eax, dword [dword eax + 0xb4] ; VA=0067947A
c3_at 0x8463, 3, mov edx, dword [byte ebp + 8] ; VA=00679480
c3_at 0x8466, 3, mov dword [byte eax + 0x4c], edx ; VA=00679483
c3_at 0x8469, 1, pop ebp ; VA=00679486
c3_at 0x846a, 3, ret 4 ; VA=00679487
opaque 0x846d, 0x27888a, 0x2
c3_at 0x846f, 1, push ebp ; VA=0067948C
c3_at 0x8470, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067948D
c3_at 0x8472, 5, call near 0x705944 ; VA=0067948F
c3_at 0x8477, 3, mov eax, dword [byte eax + 0x4c] ; VA=00679494
c3_at 0x847a, 5, call near 0x7101f0 ; VA=00679497
c3_at 0x847f, 6, mov eax, dword [dword eax + 0xe8] ; VA=0067949C
c3_at 0x8485, 7, cmp dword [dword eax + 0xa4], strict byte 0 ; VA=006794A2
c3_at 0x848c, 2, je short 0x6794ca ; VA=006794A9
c3_at 0x848e, 5, call near 0x705944 ; VA=006794AB
c3_at 0x8493, 3, mov eax, dword [byte eax + 0x4c] ; VA=006794B0
c3_at 0x8496, 5, call near 0x7101f0 ; VA=006794B3
c3_at 0x849b, 6, mov eax, dword [dword eax + 0xe8] ; VA=006794B8
c3_at 0x84a1, 6, mov eax, dword [dword eax + 0xb4] ; VA=006794BE
c3_at 0x84a7, 3, mov dl, byte [byte ebp + 8] ; VA=006794C4
c3_at 0x84aa, 3, mov byte [byte eax + 0x50], dl ; VA=006794C7
c3_at 0x84ad, 1, pop ebp ; VA=006794CA
c3_at 0x84ae, 3, ret 4 ; VA=006794CB
opaque 0x84b1, 0x2788ce, 0x2
c3_at 0x84b3, 1, push ebp ; VA=006794D0
c3_at 0x84b4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006794D1
c3_at 0x84b6, 1, push ebx ; VA=006794D3
c3_at 0x84b7, 5, call near 0x705944 ; VA=006794D4
c3_at 0x84bc, 3, mov edx, dword [byte ebp + 8] ; VA=006794D9
c3_at 0x84bf, 5, call near 0x7061c8 ; VA=006794DC
c3_at 0x84c4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006794E1
c3_at 0x84c6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006794E3
c3_at 0x84c8, 2, je short 0x6794fe ; VA=006794E5
c3_at 0x84ca, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006794E7
c3_at 0x84cc, 6, mov edx, dword [dword 0x5f4650] ; VA=006794E9
c3_at 0x84d2, 5, call near 0x40470c ; VA=006794EF
c3_at 0x84d7, 2, c3rr 0x84, al, al ; test al, al ; VA=006794F4
c3_at 0x84d9, 2, je short 0x6794fe ; VA=006794F6
c3_at 0x84db, 6, mov ebx, dword [dword ebx + 0x268] ; VA=006794F8
c3_at 0x84e1, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006794FE
c3_at 0x84e3, 2, je short 0x67951d ; VA=00679500
c3_at 0x84e5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679502
c3_at 0x84e7, 6, mov edx, dword [dword 0x5f4458] ; VA=00679504
c3_at 0x84ed, 5, call near 0x40470c ; VA=0067950A
c3_at 0x84f2, 2, c3rr 0x84, al, al ; test al, al ; VA=0067950F
c3_at 0x84f4, 2, je short 0x67951d ; VA=00679511
c3_at 0x84f6, 3, mov dl, byte [byte ebp + 0xc] ; VA=00679513
c3_at 0x84f9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679516
c3_at 0x84fb, 5, call near 0x5f5f04 ; VA=00679518
c3_at 0x8500, 1, pop ebx ; VA=0067951D
c3_at 0x8501, 1, pop ebp ; VA=0067951E
c3_at 0x8502, 3, ret 8 ; VA=0067951F
opaque 0x8505, 0x278922, 0x2
c3_at 0x8507, 1, push ebp ; VA=00679524
c3_at 0x8508, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00679525
c3_at 0x850a, 1, push ebx ; VA=00679527
c3_at 0x850b, 5, call near 0x705944 ; VA=00679528
c3_at 0x8510, 3, mov edx, dword [byte ebp + 8] ; VA=0067952D
c3_at 0x8513, 5, call near 0x7061c8 ; VA=00679530
c3_at 0x8518, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00679535
c3_at 0x851a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679537
c3_at 0x851c, 2, je short 0x679552 ; VA=00679539
c3_at 0x851e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067953B
c3_at 0x8520, 6, mov edx, dword [dword 0x5f4650] ; VA=0067953D
c3_at 0x8526, 5, call near 0x40470c ; VA=00679543
c3_at 0x852b, 2, c3rr 0x84, al, al ; test al, al ; VA=00679548
c3_at 0x852d, 2, je short 0x679552 ; VA=0067954A
c3_at 0x852f, 6, mov ebx, dword [dword ebx + 0x268] ; VA=0067954C
c3_at 0x8535, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679552
c3_at 0x8537, 2, je short 0x67956f ; VA=00679554
c3_at 0x8539, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679556
c3_at 0x853b, 6, mov edx, dword [dword 0x5f4458] ; VA=00679558
c3_at 0x8541, 5, call near 0x40470c ; VA=0067955E
c3_at 0x8546, 2, c3rr 0x84, al, al ; test al, al ; VA=00679563
c3_at 0x8548, 2, je short 0x67956f ; VA=00679565
c3_at 0x854a, 6, mov al, byte [dword ebx + 0x2b4] ; VA=00679567
c3_at 0x8550, 2, jmp short 0x679571 ; VA=0067956D
c3_at 0x8552, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067956F
c3_at 0x8554, 1, pop ebx ; VA=00679571
c3_at 0x8555, 1, pop ebp ; VA=00679572
c3_at 0x8556, 3, ret 4 ; VA=00679573
opaque 0x8559, 0x278976, 0x2
c3_at 0x855b, 1, push ebp ; VA=00679578
c3_at 0x855c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00679579
c3_at 0x855e, 1, push ebx ; VA=0067957B
c3_at 0x855f, 5, call near 0x705944 ; VA=0067957C
c3_at 0x8564, 3, mov edx, dword [byte ebp + 8] ; VA=00679581
c3_at 0x8567, 5, call near 0x7061c8 ; VA=00679584
c3_at 0x856c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00679589
c3_at 0x856e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067958B
c3_at 0x8570, 2, je short 0x6795a6 ; VA=0067958D
c3_at 0x8572, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067958F
c3_at 0x8574, 6, mov edx, dword [dword 0x5f4650] ; VA=00679591
c3_at 0x857a, 5, call near 0x40470c ; VA=00679597
c3_at 0x857f, 2, c3rr 0x84, al, al ; test al, al ; VA=0067959C
c3_at 0x8581, 2, je short 0x6795a6 ; VA=0067959E
c3_at 0x8583, 6, mov ebx, dword [dword ebx + 0x268] ; VA=006795A0
c3_at 0x8589, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006795A6
c3_at 0x858b, 2, je short 0x6795c9 ; VA=006795A8
c3_at 0x858d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006795AA
c3_at 0x858f, 6, mov edx, dword [dword 0x5f4458] ; VA=006795AC
c3_at 0x8595, 5, call near 0x40470c ; VA=006795B2
c3_at 0x859a, 2, c3rr 0x84, al, al ; test al, al ; VA=006795B7
c3_at 0x859c, 2, je short 0x6795c9 ; VA=006795B9
c3_at 0x859e, 6, mov eax, dword [dword ebx + 0x268] ; VA=006795BB
c3_at 0x85a4, 3, mov edx, dword [byte ebp + 0xc] ; VA=006795C1
c3_at 0x85a7, 5, call near 0x4ef2c0 ; VA=006795C4
c3_at 0x85ac, 1, pop ebx ; VA=006795C9
c3_at 0x85ad, 1, pop ebp ; VA=006795CA
c3_at 0x85ae, 3, ret 8 ; VA=006795CB
opaque 0x85b1, 0x2789ce, 0x2
c3_at 0x85b3, 1, push ebp ; VA=006795D0
c3_at 0x85b4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006795D1
c3_at 0x85b6, 1, push ebx ; VA=006795D3
c3_at 0x85b7, 5, call near 0x705944 ; VA=006795D4
c3_at 0x85bc, 3, mov edx, dword [byte ebp + 8] ; VA=006795D9
c3_at 0x85bf, 5, call near 0x7061c8 ; VA=006795DC
c3_at 0x85c4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006795E1
c3_at 0x85c6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006795E3
c3_at 0x85c8, 2, je short 0x6795fe ; VA=006795E5
c3_at 0x85ca, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006795E7
c3_at 0x85cc, 6, mov edx, dword [dword 0x5f4650] ; VA=006795E9
c3_at 0x85d2, 5, call near 0x40470c ; VA=006795EF
c3_at 0x85d7, 2, c3rr 0x84, al, al ; test al, al ; VA=006795F4
c3_at 0x85d9, 2, je short 0x6795fe ; VA=006795F6
c3_at 0x85db, 6, mov ebx, dword [dword ebx + 0x268] ; VA=006795F8
c3_at 0x85e1, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006795FE
c3_at 0x85e3, 2, je short 0x679624 ; VA=00679600
c3_at 0x85e5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679602
c3_at 0x85e7, 6, mov edx, dword [dword 0x5f4458] ; VA=00679604
c3_at 0x85ed, 5, call near 0x40470c ; VA=0067960A
c3_at 0x85f2, 2, c3rr 0x84, al, al ; test al, al ; VA=0067960F
c3_at 0x85f4, 2, je short 0x679624 ; VA=00679611
c3_at 0x85f6, 6, mov eax, dword [dword ebx + 0x2a8] ; VA=00679613
c3_at 0x85fc, 3, mov edx, dword [byte ebp + 0xc] ; VA=00679619
c3_at 0x85ff, 2, mov ecx, dword [eax] ; VA=0067961C
c3_at 0x8601, 6, call dword [dword ecx + 0x158] ; VA=0067961E
c3_at 0x8607, 1, pop ebx ; VA=00679624
c3_at 0x8608, 1, pop ebp ; VA=00679625
c3_at 0x8609, 3, ret 8 ; VA=00679626
opaque 0x860c, 0x278a29, 0x3
c3_at 0x860f, 1, push ebp ; VA=0067962C
c3_at 0x8610, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067962D
c3_at 0x8612, 1, push ebx ; VA=0067962F
c3_at 0x8613, 5, call near 0x705944 ; VA=00679630
c3_at 0x8618, 3, mov edx, dword [byte ebp + 8] ; VA=00679635
c3_at 0x861b, 5, call near 0x7061c8 ; VA=00679638
c3_at 0x8620, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067963D
c3_at 0x8622, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067963F
c3_at 0x8624, 2, je short 0x67965a ; VA=00679641
c3_at 0x8626, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679643
c3_at 0x8628, 6, mov edx, dword [dword 0x5f4650] ; VA=00679645
c3_at 0x862e, 5, call near 0x40470c ; VA=0067964B
c3_at 0x8633, 2, c3rr 0x84, al, al ; test al, al ; VA=00679650
c3_at 0x8635, 2, je short 0x67965a ; VA=00679652
c3_at 0x8637, 6, mov ebx, dword [dword ebx + 0x268] ; VA=00679654
c3_at 0x863d, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067965A
c3_at 0x863f, 2, je short 0x67967d ; VA=0067965C
c3_at 0x8641, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067965E
c3_at 0x8643, 6, mov edx, dword [dword 0x5f4458] ; VA=00679660
c3_at 0x8649, 5, call near 0x40470c ; VA=00679666
c3_at 0x864e, 2, c3rr 0x84, al, al ; test al, al ; VA=0067966B
c3_at 0x8650, 2, je short 0x67967d ; VA=0067966D
c3_at 0x8652, 6, mov eax, dword [dword ebx + 0x26c] ; VA=0067966F
c3_at 0x8658, 3, mov edx, dword [byte ebp + 0xc] ; VA=00679675
c3_at 0x865b, 5, call near 0x4ef2c0 ; VA=00679678
c3_at 0x8660, 1, pop ebx ; VA=0067967D
c3_at 0x8661, 1, pop ebp ; VA=0067967E
c3_at 0x8662, 3, ret 8 ; VA=0067967F
opaque 0x8665, 0x278a82, 0x2
c3_at 0x8667, 1, push ebp ; VA=00679684
c3_at 0x8668, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00679685
c3_at 0x866a, 3, add esp, strict byte -0x10 ; VA=00679687
c3_at 0x866d, 1, push ebx ; VA=0067968A
c3_at 0x866e, 1, push esi ; VA=0067968B
c3_at 0x866f, 1, push edi ; VA=0067968C
c3_at 0x8670, 5, call near 0x705944 ; VA=0067968D
c3_at 0x8675, 3, mov edx, dword [byte ebp + 8] ; VA=00679692
c3_at 0x8678, 5, call near 0x7061c8 ; VA=00679695
c3_at 0x867d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067969A
c3_at 0x867f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067969C
c3_at 0x8681, 2, je short 0x6796b7 ; VA=0067969E
c3_at 0x8683, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006796A0
c3_at 0x8685, 6, mov edx, dword [dword 0x5f4650] ; VA=006796A2
c3_at 0x868b, 5, call near 0x40470c ; VA=006796A8
c3_at 0x8690, 2, c3rr 0x84, al, al ; test al, al ; VA=006796AD
c3_at 0x8692, 2, je short 0x6796b7 ; VA=006796AF
c3_at 0x8694, 6, mov ebx, dword [dword ebx + 0x268] ; VA=006796B1
c3_at 0x869a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006796B7
c3_at 0x869c, 2, je short 0x6796ed ; VA=006796B9
c3_at 0x869e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006796BB
c3_at 0x86a0, 6, mov edx, dword [dword 0x5f4458] ; VA=006796BD
c3_at 0x86a6, 5, call near 0x40470c ; VA=006796C3
c3_at 0x86ab, 2, c3rr 0x84, al, al ; test al, al ; VA=006796C8
c3_at 0x86ad, 2, je short 0x6796ed ; VA=006796CA
c3_at 0x86af, 3, push dword [byte ebp + 0xc] ; VA=006796CC
c3_at 0x86b2, 3, push dword [byte ebp + 0x10] ; VA=006796CF
c3_at 0x86b5, 3, push dword [byte ebp + 0x14] ; VA=006796D2
c3_at 0x86b8, 3, push dword [byte ebp + 0x18] ; VA=006796D5
c3_at 0x86bb, 3, lea eax, [byte ebp - 0x10] ; VA=006796D8
c3_at 0x86be, 5, call near 0x4a21e8 ; VA=006796DB
c3_at 0x86c3, 3, lea esi, [byte ebp - 0x10] ; VA=006796E0
c3_at 0x86c6, 6, lea edi, [dword ebx + 0x298] ; VA=006796E3
c3_at 0x86cc, 1, db 0xa5 ; VA=006796E9 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x86cd, 1, db 0xa5 ; VA=006796EA OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x86ce, 1, db 0xa5 ; VA=006796EB OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x86cf, 1, db 0xa5 ; VA=006796EC OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x86d0, 1, pop edi ; VA=006796ED
c3_at 0x86d1, 1, pop esi ; VA=006796EE
c3_at 0x86d2, 1, pop ebx ; VA=006796EF
c3_at 0x86d3, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006796F0
c3_at 0x86d5, 1, pop ebp ; VA=006796F2
c3_at 0x86d6, 3, ret 0x14 ; VA=006796F3
opaque 0x86d9, 0x278af6, 0x2
c3_at 0x86db, 1, push ebp ; VA=006796F8
c3_at 0x86dc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006796F9
c3_at 0x86de, 1, push ebx ; VA=006796FB
c3_at 0x86df, 5, call near 0x705944 ; VA=006796FC
c3_at 0x86e4, 3, mov edx, dword [byte ebp + 8] ; VA=00679701
c3_at 0x86e7, 5, call near 0x7061c8 ; VA=00679704
c3_at 0x86ec, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00679709
c3_at 0x86ee, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067970B
c3_at 0x86f0, 2, je short 0x679726 ; VA=0067970D
c3_at 0x86f2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067970F
c3_at 0x86f4, 6, mov edx, dword [dword 0x5f4650] ; VA=00679711
c3_at 0x86fa, 5, call near 0x40470c ; VA=00679717
c3_at 0x86ff, 2, c3rr 0x84, al, al ; test al, al ; VA=0067971C
c3_at 0x8701, 2, je short 0x679726 ; VA=0067971E
c3_at 0x8703, 6, mov ebx, dword [dword ebx + 0x268] ; VA=00679720
c3_at 0x8709, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679726
c3_at 0x870b, 2, je short 0x679744 ; VA=00679728
c3_at 0x870d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067972A
c3_at 0x870f, 6, mov edx, dword [dword 0x5f4458] ; VA=0067972C
c3_at 0x8715, 5, call near 0x40470c ; VA=00679732
c3_at 0x871a, 2, c3rr 0x84, al, al ; test al, al ; VA=00679737
c3_at 0x871c, 2, je short 0x679744 ; VA=00679739
c3_at 0x871e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067973B
c3_at 0x8720, 5, call near 0x5f5ae4 ; VA=0067973D
c3_at 0x8725, 2, jmp short 0x679746 ; VA=00679742
c3_at 0x8727, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00679744
c3_at 0x8729, 1, pop ebx ; VA=00679746
c3_at 0x872a, 1, pop ebp ; VA=00679747
c3_at 0x872b, 3, ret 4 ; VA=00679748
opaque 0x872e, 0x278b4b, 0x1
c3_at 0x872f, 1, push ebp ; VA=0067974C
c3_at 0x8730, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067974D
c3_at 0x8732, 1, push ebx ; VA=0067974F
c3_at 0x8733, 5, call near 0x705944 ; VA=00679750
c3_at 0x8738, 3, mov edx, dword [byte ebp + 8] ; VA=00679755
c3_at 0x873b, 5, call near 0x7061c8 ; VA=00679758
c3_at 0x8740, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067975D
c3_at 0x8742, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067975F
c3_at 0x8744, 2, je short 0x67977a ; VA=00679761
c3_at 0x8746, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679763
c3_at 0x8748, 6, mov edx, dword [dword 0x5f4650] ; VA=00679765
c3_at 0x874e, 5, call near 0x40470c ; VA=0067976B
c3_at 0x8753, 2, c3rr 0x84, al, al ; test al, al ; VA=00679770
c3_at 0x8755, 2, je short 0x67977a ; VA=00679772
c3_at 0x8757, 6, mov ebx, dword [dword ebx + 0x268] ; VA=00679774
c3_at 0x875d, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067977A
c3_at 0x875f, 2, je short 0x679796 ; VA=0067977C
c3_at 0x8761, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067977E
c3_at 0x8763, 6, mov edx, dword [dword 0x5f4458] ; VA=00679780
c3_at 0x8769, 5, call near 0x40470c ; VA=00679786
c3_at 0x876e, 2, c3rr 0x84, al, al ; test al, al ; VA=0067978B
c3_at 0x8770, 2, je short 0x679796 ; VA=0067978D
c3_at 0x8772, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067978F
c3_at 0x8774, 5, call near 0x5f5848 ; VA=00679791
c3_at 0x8779, 1, pop ebx ; VA=00679796
c3_at 0x877a, 1, pop ebp ; VA=00679797
c3_at 0x877b, 3, ret 4 ; VA=00679798
opaque 0x877e, 0x278b9b, 0x1
c3_at 0x877f, 1, push ebp ; VA=0067979C
c3_at 0x8780, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067979D
c3_at 0x8782, 3, add esp, strict byte -8 ; VA=0067979F
c3_at 0x8785, 1, push ebx ; VA=006797A2
c3_at 0x8786, 1, push esi ; VA=006797A3
c3_at 0x8787, 5, call near 0x705944 ; VA=006797A4
c3_at 0x878c, 3, mov edx, dword [byte ebp + 8] ; VA=006797A9
c3_at 0x878f, 5, call near 0x7061c8 ; VA=006797AC
c3_at 0x8794, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006797B1
c3_at 0x8796, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006797B3
c3_at 0x8798, 2, je short 0x6797ce ; VA=006797B5
c3_at 0x879a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006797B7
c3_at 0x879c, 6, mov edx, dword [dword 0x5f4650] ; VA=006797B9
c3_at 0x87a2, 5, call near 0x40470c ; VA=006797BF
c3_at 0x87a7, 2, c3rr 0x84, al, al ; test al, al ; VA=006797C4
c3_at 0x87a9, 2, je short 0x6797ce ; VA=006797C6
c3_at 0x87ab, 6, mov ebx, dword [dword ebx + 0x268] ; VA=006797C8
c3_at 0x87b1, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006797CE
c3_at 0x87b3, 2, je short 0x67981e ; VA=006797D0
c3_at 0x87b5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006797D2
c3_at 0x87b7, 6, mov edx, dword [dword 0x5f4458] ; VA=006797D4
c3_at 0x87bd, 5, call near 0x40470c ; VA=006797DA
c3_at 0x87c2, 2, c3rr 0x84, al, al ; test al, al ; VA=006797DF
c3_at 0x87c4, 2, je short 0x67981e ; VA=006797E1
c3_at 0x87c6, 2, c3rr 0x8b, esi, ebx ; mov esi, ebx ; VA=006797E3
c3_at 0x87c8, 6, mov eax, dword [dword esi + 0x288] ; VA=006797E5
c3_at 0x87ce, 3, mov dword [byte ebp - 8], eax ; VA=006797EB
c3_at 0x87d1, 6, mov eax, dword [dword esi + 0x28c] ; VA=006797EE
c3_at 0x87d7, 3, mov dword [byte ebp - 4], eax ; VA=006797F4
c3_at 0x87da, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006797F7
c3_at 0x87dc, 6, mov dword [dword esi + 0x288], eax ; VA=006797F9
c3_at 0x87e2, 6, mov dword [dword esi + 0x28c], eax ; VA=006797FF
c3_at 0x87e8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00679805
c3_at 0x87ea, 5, call near 0x5f5848 ; VA=00679807
c3_at 0x87ef, 3, mov eax, dword [byte ebp - 8] ; VA=0067980C
c3_at 0x87f2, 6, mov dword [dword esi + 0x288], eax ; VA=0067980F
c3_at 0x87f8, 3, mov eax, dword [byte ebp - 4] ; VA=00679815
c3_at 0x87fb, 6, mov dword [dword esi + 0x28c], eax ; VA=00679818
c3_at 0x8801, 1, pop esi ; VA=0067981E
c3_at 0x8802, 1, pop ebx ; VA=0067981F
c3_at 0x8803, 1, pop ecx ; VA=00679820
c3_at 0x8804, 1, pop ecx ; VA=00679821
c3_at 0x8805, 1, pop ebp ; VA=00679822
c3_at 0x8806, 3, ret 4 ; VA=00679823
opaque 0x8809, 0x278c26, 0x2
c3_at 0x880b, 1, push ebp ; VA=00679828
c3_at 0x880c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00679829
c3_at 0x880e, 1, push ebx ; VA=0067982B
c3_at 0x880f, 5, call near 0x705944 ; VA=0067982C
c3_at 0x8814, 3, mov edx, dword [byte ebp + 8] ; VA=00679831
c3_at 0x8817, 5, call near 0x7061c8 ; VA=00679834
c3_at 0x881c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00679839
c3_at 0x881e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067983B
c3_at 0x8820, 2, je short 0x679856 ; VA=0067983D
c3_at 0x8822, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067983F
c3_at 0x8824, 6, mov edx, dword [dword 0x5f4650] ; VA=00679841
c3_at 0x882a, 5, call near 0x40470c ; VA=00679847
c3_at 0x882f, 2, c3rr 0x84, al, al ; test al, al ; VA=0067984C
c3_at 0x8831, 2, je short 0x679856 ; VA=0067984E
c3_at 0x8833, 6, mov ebx, dword [dword ebx + 0x268] ; VA=00679850
c3_at 0x8839, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679856
c3_at 0x883b, 2, je short 0x679878 ; VA=00679858
c3_at 0x883d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067985A
c3_at 0x883f, 6, mov edx, dword [dword 0x5f4458] ; VA=0067985C
c3_at 0x8845, 5, call near 0x40470c ; VA=00679862
c3_at 0x884a, 2, c3rr 0x84, al, al ; test al, al ; VA=00679867
c3_at 0x884c, 2, je short 0x679878 ; VA=00679869
c3_at 0x884e, 3, mov ecx, dword [byte ebp + 0x10] ; VA=0067986B
c3_at 0x8851, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067986E
c3_at 0x8854, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679871
c3_at 0x8856, 5, call near 0x5f5728 ; VA=00679873
c3_at 0x885b, 1, pop ebx ; VA=00679878
c3_at 0x885c, 1, pop ebp ; VA=00679879
c3_at 0x885d, 3, ret 0xc ; VA=0067987A
opaque 0x8860, 0x278c7d, 0x3
c3_at 0x8863, 1, push ebp ; VA=00679880
c3_at 0x8864, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00679881
c3_at 0x8866, 1, push ebx ; VA=00679883
c3_at 0x8867, 1, push esi ; VA=00679884
c3_at 0x8868, 3, mov esi, dword [byte ebp + 0xc] ; VA=00679885
c3_at 0x886b, 5, call near 0x705944 ; VA=00679888
c3_at 0x8870, 3, mov edx, dword [byte ebp + 8] ; VA=0067988D
c3_at 0x8873, 5, call near 0x7061c8 ; VA=00679890
c3_at 0x8878, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00679895
c3_at 0x887a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679897
c3_at 0x887c, 2, je short 0x6798b2 ; VA=00679899
c3_at 0x887e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067989B
c3_at 0x8880, 6, mov edx, dword [dword 0x5f4650] ; VA=0067989D
c3_at 0x8886, 5, call near 0x40470c ; VA=006798A3
c3_at 0x888b, 2, c3rr 0x84, al, al ; test al, al ; VA=006798A8
c3_at 0x888d, 2, je short 0x6798b2 ; VA=006798AA
c3_at 0x888f, 6, mov ebx, dword [dword ebx + 0x268] ; VA=006798AC
c3_at 0x8895, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006798B2
c3_at 0x8897, 2, je short 0x6798e9 ; VA=006798B4
c3_at 0x8899, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006798B6
c3_at 0x889b, 6, mov edx, dword [dword 0x5f4458] ; VA=006798B8
c3_at 0x88a1, 5, call near 0x40470c ; VA=006798BE
c3_at 0x88a6, 2, c3rr 0x84, al, al ; test al, al ; VA=006798C3
c3_at 0x88a8, 2, je short 0x6798e9 ; VA=006798C5
c3_at 0x88aa, 5, mov ecx, strict dword 0xff ; VA=006798C7
c3_at 0x88af, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006798CC
c3_at 0x88b1, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006798CE
c3_at 0x88b3, 5, call near 0x4a6e54 ; VA=006798D0
c3_at 0x88b8, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006798D5
c3_at 0x88ba, 5, mov eax, dword [dword 0x8fc6d8] ; VA=006798D7
c3_at 0x88bf, 3, mov edx, dword [eax + esi*4] ; VA=006798DC
c3_at 0x88c2, 3, mov ecx, dword [byte ebp + 0x10] ; VA=006798DF
c3_at 0x88c5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006798E2
c3_at 0x88c7, 5, call near 0x5f57b8 ; VA=006798E4
c3_at 0x88cc, 1, pop esi ; VA=006798E9
c3_at 0x88cd, 1, pop ebx ; VA=006798EA
c3_at 0x88ce, 1, pop ebp ; VA=006798EB
c3_at 0x88cf, 3, ret 0xc ; VA=006798EC
opaque 0x88d2, 0x278cef, 0x1
c3_at 0x88d3, 1, push ebp ; VA=006798F0
c3_at 0x88d4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006798F1
c3_at 0x88d6, 1, push ebx ; VA=006798F3
c3_at 0x88d7, 5, call near 0x705944 ; VA=006798F4
c3_at 0x88dc, 3, mov edx, dword [byte ebp + 8] ; VA=006798F9
c3_at 0x88df, 5, call near 0x7061c8 ; VA=006798FC
c3_at 0x88e4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00679901
c3_at 0x88e6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679903
c3_at 0x88e8, 2, je short 0x67991e ; VA=00679905
c3_at 0x88ea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679907
c3_at 0x88ec, 6, mov edx, dword [dword 0x5f4650] ; VA=00679909
c3_at 0x88f2, 5, call near 0x40470c ; VA=0067990F
c3_at 0x88f7, 2, c3rr 0x84, al, al ; test al, al ; VA=00679914
c3_at 0x88f9, 2, je short 0x67991e ; VA=00679916
c3_at 0x88fb, 6, mov ebx, dword [dword ebx + 0x268] ; VA=00679918
c3_at 0x8901, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067991E
c3_at 0x8903, 2, je short 0x679944 ; VA=00679920
c3_at 0x8905, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679922
c3_at 0x8907, 6, mov edx, dword [dword 0x5f4458] ; VA=00679924
c3_at 0x890d, 5, call near 0x40470c ; VA=0067992A
c3_at 0x8912, 2, c3rr 0x84, al, al ; test al, al ; VA=0067992F
c3_at 0x8914, 2, je short 0x679944 ; VA=00679931
c3_at 0x8916, 3, mov eax, dword [byte ebp + 0xc] ; VA=00679933
c3_at 0x8919, 1, push eax ; VA=00679936
c3_at 0x891a, 3, mov ecx, dword [byte ebp + 0x14] ; VA=00679937
c3_at 0x891d, 3, mov edx, dword [byte ebp + 0x10] ; VA=0067993A
c3_at 0x8920, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067993D
c3_at 0x8922, 5, call near 0x5f5b08 ; VA=0067993F
c3_at 0x8927, 1, pop ebx ; VA=00679944
c3_at 0x8928, 1, pop ebp ; VA=00679945
c3_at 0x8929, 3, ret 0x10 ; VA=00679946
opaque 0x892c, 0x278d49, 0x3
c3_at 0x892f, 1, push ebp ; VA=0067994C
c3_at 0x8930, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067994D
c3_at 0x8932, 1, push ebx ; VA=0067994F
c3_at 0x8933, 1, push esi ; VA=00679950
c3_at 0x8934, 3, mov esi, dword [byte ebp + 0x10] ; VA=00679951
c3_at 0x8937, 5, call near 0x705944 ; VA=00679954
c3_at 0x893c, 3, mov edx, dword [byte ebp + 8] ; VA=00679959
c3_at 0x893f, 5, call near 0x7061c8 ; VA=0067995C
c3_at 0x8944, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00679961
c3_at 0x8946, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679963
c3_at 0x8948, 2, je short 0x67997e ; VA=00679965
c3_at 0x894a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679967
c3_at 0x894c, 6, mov edx, dword [dword 0x5f4650] ; VA=00679969
c3_at 0x8952, 5, call near 0x40470c ; VA=0067996F
c3_at 0x8957, 2, c3rr 0x84, al, al ; test al, al ; VA=00679974
c3_at 0x8959, 2, je short 0x67997e ; VA=00679976
c3_at 0x895b, 6, mov ebx, dword [dword ebx + 0x268] ; VA=00679978
c3_at 0x8961, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067997E
c3_at 0x8963, 2, je short 0x6799b9 ; VA=00679980
c3_at 0x8965, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679982
c3_at 0x8967, 6, mov edx, dword [dword 0x5f4458] ; VA=00679984
c3_at 0x896d, 5, call near 0x40470c ; VA=0067998A
c3_at 0x8972, 2, c3rr 0x84, al, al ; test al, al ; VA=0067998F
c3_at 0x8974, 2, je short 0x6799b9 ; VA=00679991
c3_at 0x8976, 5, mov ecx, strict dword 0xff ; VA=00679993
c3_at 0x897b, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00679998
c3_at 0x897d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067999A
c3_at 0x897f, 5, call near 0x4a6e54 ; VA=0067999C
c3_at 0x8984, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006799A1
c3_at 0x8986, 3, mov eax, dword [byte ebp + 0xc] ; VA=006799A3
c3_at 0x8989, 1, push eax ; VA=006799A6
c3_at 0x898a, 5, mov eax, dword [dword 0x8fc6d8] ; VA=006799A7
c3_at 0x898f, 3, mov edx, dword [eax + esi*4] ; VA=006799AC
c3_at 0x8992, 3, mov ecx, dword [byte ebp + 0x14] ; VA=006799AF
c3_at 0x8995, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006799B2
c3_at 0x8997, 5, call near 0x5f5bd8 ; VA=006799B4
c3_at 0x899c, 1, pop esi ; VA=006799B9
c3_at 0x899d, 1, pop ebx ; VA=006799BA
c3_at 0x899e, 1, pop ebp ; VA=006799BB
c3_at 0x899f, 3, ret 0x10 ; VA=006799BC
opaque 0x89a2, 0x278dbf, 0x1
c3_at 0x89a3, 1, push ebp ; VA=006799C0
c3_at 0x89a4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006799C1
c3_at 0x89a6, 1, push ebx ; VA=006799C3
c3_at 0x89a7, 5, call near 0x705944 ; VA=006799C4
c3_at 0x89ac, 3, mov edx, dword [byte ebp + 8] ; VA=006799C9
c3_at 0x89af, 5, call near 0x7061c8 ; VA=006799CC
c3_at 0x89b4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006799D1
c3_at 0x89b6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006799D3
c3_at 0x89b8, 2, je short 0x6799ee ; VA=006799D5
c3_at 0x89ba, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006799D7
c3_at 0x89bc, 6, mov edx, dword [dword 0x5f4650] ; VA=006799D9
c3_at 0x89c2, 5, call near 0x40470c ; VA=006799DF
c3_at 0x89c7, 2, c3rr 0x84, al, al ; test al, al ; VA=006799E4
c3_at 0x89c9, 2, je short 0x6799ee ; VA=006799E6
c3_at 0x89cb, 6, mov ebx, dword [dword ebx + 0x268] ; VA=006799E8
c3_at 0x89d1, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006799EE
c3_at 0x89d3, 2, je short 0x679a0d ; VA=006799F0
c3_at 0x89d5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006799F2
c3_at 0x89d7, 6, mov edx, dword [dword 0x5f4458] ; VA=006799F4
c3_at 0x89dd, 5, call near 0x40470c ; VA=006799FA
c3_at 0x89e2, 2, c3rr 0x84, al, al ; test al, al ; VA=006799FF
c3_at 0x89e4, 2, je short 0x679a0d ; VA=00679A01
c3_at 0x89e6, 3, mov edx, dword [byte ebp + 0xc] ; VA=00679A03
c3_at 0x89e9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679A06
c3_at 0x89eb, 5, call near 0x5f5898 ; VA=00679A08
c3_at 0x89f0, 1, pop ebx ; VA=00679A0D
c3_at 0x89f1, 1, pop ebp ; VA=00679A0E
c3_at 0x89f2, 3, ret 8 ; VA=00679A0F
opaque 0x89f5, 0x278e12, 0x2
c3_at 0x89f7, 1, push ebp ; VA=00679A14
c3_at 0x89f8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00679A15
c3_at 0x89fa, 3, add esp, strict byte -8 ; VA=00679A17
c3_at 0x89fd, 1, push ebx ; VA=00679A1A
c3_at 0x89fe, 1, push esi ; VA=00679A1B
c3_at 0x89ff, 5, call near 0x705944 ; VA=00679A1C
c3_at 0x8a04, 3, mov edx, dword [byte ebp + 8] ; VA=00679A21
c3_at 0x8a07, 5, call near 0x7061c8 ; VA=00679A24
c3_at 0x8a0c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00679A29
c3_at 0x8a0e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679A2B
c3_at 0x8a10, 2, je short 0x679a46 ; VA=00679A2D
c3_at 0x8a12, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679A2F
c3_at 0x8a14, 6, mov edx, dword [dword 0x5f4650] ; VA=00679A31
c3_at 0x8a1a, 5, call near 0x40470c ; VA=00679A37
c3_at 0x8a1f, 2, c3rr 0x84, al, al ; test al, al ; VA=00679A3C
c3_at 0x8a21, 2, je short 0x679a46 ; VA=00679A3E
c3_at 0x8a23, 6, mov ebx, dword [dword ebx + 0x268] ; VA=00679A40
c3_at 0x8a29, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679A46
c3_at 0x8a2b, 2, je short 0x679a99 ; VA=00679A48
c3_at 0x8a2d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679A4A
c3_at 0x8a2f, 6, mov edx, dword [dword 0x5f4458] ; VA=00679A4C
c3_at 0x8a35, 5, call near 0x40470c ; VA=00679A52
c3_at 0x8a3a, 2, c3rr 0x84, al, al ; test al, al ; VA=00679A57
c3_at 0x8a3c, 2, je short 0x679a99 ; VA=00679A59
c3_at 0x8a3e, 2, c3rr 0x8b, esi, ebx ; mov esi, ebx ; VA=00679A5B
c3_at 0x8a40, 6, mov eax, dword [dword esi + 0x288] ; VA=00679A5D
c3_at 0x8a46, 3, mov dword [byte ebp - 8], eax ; VA=00679A63
c3_at 0x8a49, 6, mov eax, dword [dword esi + 0x28c] ; VA=00679A66
c3_at 0x8a4f, 3, mov dword [byte ebp - 4], eax ; VA=00679A6C
c3_at 0x8a52, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00679A6F
c3_at 0x8a54, 6, mov dword [dword esi + 0x288], eax ; VA=00679A71
c3_at 0x8a5a, 6, mov dword [dword esi + 0x28c], eax ; VA=00679A77
c3_at 0x8a60, 3, mov edx, dword [byte ebp + 0xc] ; VA=00679A7D
c3_at 0x8a63, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00679A80
c3_at 0x8a65, 5, call near 0x5f5898 ; VA=00679A82
c3_at 0x8a6a, 3, mov eax, dword [byte ebp - 8] ; VA=00679A87
c3_at 0x8a6d, 6, mov dword [dword esi + 0x288], eax ; VA=00679A8A
c3_at 0x8a73, 3, mov eax, dword [byte ebp - 4] ; VA=00679A90
c3_at 0x8a76, 6, mov dword [dword esi + 0x28c], eax ; VA=00679A93
c3_at 0x8a7c, 1, pop esi ; VA=00679A99
c3_at 0x8a7d, 1, pop ebx ; VA=00679A9A
c3_at 0x8a7e, 1, pop ecx ; VA=00679A9B
c3_at 0x8a7f, 1, pop ecx ; VA=00679A9C
c3_at 0x8a80, 1, pop ebp ; VA=00679A9D
c3_at 0x8a81, 3, ret 8 ; VA=00679A9E
opaque 0x8a84, 0x278ea1, 0x3
c3_at 0x8a87, 1, push ebp ; VA=00679AA4
c3_at 0x8a88, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00679AA5
c3_at 0x8a8a, 1, push ebx ; VA=00679AA7
c3_at 0x8a8b, 5, call near 0x705944 ; VA=00679AA8
c3_at 0x8a90, 3, mov edx, dword [byte ebp + 8] ; VA=00679AAD
c3_at 0x8a93, 5, call near 0x7061c8 ; VA=00679AB0
c3_at 0x8a98, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00679AB5
c3_at 0x8a9a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679AB7
c3_at 0x8a9c, 2, je short 0x679ad2 ; VA=00679AB9
c3_at 0x8a9e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679ABB
c3_at 0x8aa0, 6, mov edx, dword [dword 0x5f4650] ; VA=00679ABD
c3_at 0x8aa6, 5, call near 0x40470c ; VA=00679AC3
c3_at 0x8aab, 2, c3rr 0x84, al, al ; test al, al ; VA=00679AC8
c3_at 0x8aad, 2, je short 0x679ad2 ; VA=00679ACA
c3_at 0x8aaf, 6, mov ebx, dword [dword ebx + 0x268] ; VA=00679ACC
c3_at 0x8ab5, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679AD2
c3_at 0x8ab7, 2, je short 0x679af4 ; VA=00679AD4
c3_at 0x8ab9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679AD6
c3_at 0x8abb, 6, mov edx, dword [dword 0x5f4458] ; VA=00679AD8
c3_at 0x8ac1, 5, call near 0x40470c ; VA=00679ADE
c3_at 0x8ac6, 2, c3rr 0x84, al, al ; test al, al ; VA=00679AE3
c3_at 0x8ac8, 2, je short 0x679af4 ; VA=00679AE5
c3_at 0x8aca, 3, mov ecx, dword [byte ebp + 0x10] ; VA=00679AE7
c3_at 0x8acd, 3, mov edx, dword [byte ebp + 0xc] ; VA=00679AEA
c3_at 0x8ad0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679AED
c3_at 0x8ad2, 5, call near 0x5f5db4 ; VA=00679AEF
c3_at 0x8ad7, 1, pop ebx ; VA=00679AF4
c3_at 0x8ad8, 1, pop ebp ; VA=00679AF5
c3_at 0x8ad9, 3, ret 0xc ; VA=00679AF6
opaque 0x8adc, 0x278ef9, 0x3
c3_at 0x8adf, 1, push ebp ; VA=00679AFC
c3_at 0x8ae0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00679AFD
c3_at 0x8ae2, 1, push ebx ; VA=00679AFF
c3_at 0x8ae3, 1, push esi ; VA=00679B00
c3_at 0x8ae4, 3, mov esi, dword [byte ebp + 0x10] ; VA=00679B01
c3_at 0x8ae7, 5, call near 0x705944 ; VA=00679B04
c3_at 0x8aec, 3, mov edx, dword [byte ebp + 8] ; VA=00679B09
c3_at 0x8aef, 5, call near 0x7061c8 ; VA=00679B0C
c3_at 0x8af4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00679B11
c3_at 0x8af6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679B13
c3_at 0x8af8, 2, je short 0x679b2e ; VA=00679B15
c3_at 0x8afa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679B17
c3_at 0x8afc, 6, mov edx, dword [dword 0x5f4650] ; VA=00679B19
c3_at 0x8b02, 5, call near 0x40470c ; VA=00679B1F
c3_at 0x8b07, 2, c3rr 0x84, al, al ; test al, al ; VA=00679B24
c3_at 0x8b09, 2, je short 0x679b2e ; VA=00679B26
c3_at 0x8b0b, 6, mov ebx, dword [dword ebx + 0x268] ; VA=00679B28
c3_at 0x8b11, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679B2E
c3_at 0x8b13, 2, je short 0x679b65 ; VA=00679B30
c3_at 0x8b15, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679B32
c3_at 0x8b17, 6, mov edx, dword [dword 0x5f4458] ; VA=00679B34
c3_at 0x8b1d, 5, call near 0x40470c ; VA=00679B3A
c3_at 0x8b22, 2, c3rr 0x84, al, al ; test al, al ; VA=00679B3F
c3_at 0x8b24, 2, je short 0x679b65 ; VA=00679B41
c3_at 0x8b26, 5, mov ecx, strict dword 0xff ; VA=00679B43
c3_at 0x8b2b, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00679B48
c3_at 0x8b2d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00679B4A
c3_at 0x8b2f, 5, call near 0x4a6e54 ; VA=00679B4C
c3_at 0x8b34, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00679B51
c3_at 0x8b36, 5, mov eax, dword [dword 0x8fc6d8] ; VA=00679B53
c3_at 0x8b3b, 3, mov ecx, dword [eax + esi*4] ; VA=00679B58
c3_at 0x8b3e, 3, mov edx, dword [byte ebp + 0xc] ; VA=00679B5B
c3_at 0x8b41, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679B5E
c3_at 0x8b43, 5, call near 0x5f5e38 ; VA=00679B60
c3_at 0x8b48, 1, pop esi ; VA=00679B65
c3_at 0x8b49, 1, pop ebx ; VA=00679B66
c3_at 0x8b4a, 1, pop ebp ; VA=00679B67
c3_at 0x8b4b, 3, ret 0xc ; VA=00679B68
opaque 0x8b4e, 0x278f6b, 0x1
c3_at 0x8b4f, 1, push ebp ; VA=00679B6C
c3_at 0x8b50, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00679B6D
c3_at 0x8b52, 1, push ebx ; VA=00679B6F
c3_at 0x8b53, 1, push esi ; VA=00679B70
c3_at 0x8b54, 3, mov esi, dword [byte ebp + 8] ; VA=00679B71
c3_at 0x8b57, 5, call near 0x705944 ; VA=00679B74
c3_at 0x8b5c, 3, mov edx, dword [byte ebp + 0xc] ; VA=00679B79
c3_at 0x8b5f, 5, call near 0x7061c8 ; VA=00679B7C
c3_at 0x8b64, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00679B81
c3_at 0x8b66, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679B83
c3_at 0x8b68, 2, je short 0x679b9e ; VA=00679B85
c3_at 0x8b6a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679B87
c3_at 0x8b6c, 6, mov edx, dword [dword 0x5f4650] ; VA=00679B89
c3_at 0x8b72, 5, call near 0x40470c ; VA=00679B8F
c3_at 0x8b77, 2, c3rr 0x84, al, al ; test al, al ; VA=00679B94
c3_at 0x8b79, 2, je short 0x679b9e ; VA=00679B96
c3_at 0x8b7b, 6, mov ebx, dword [dword ebx + 0x268] ; VA=00679B98
c3_at 0x8b81, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679B9E
c3_at 0x8b83, 2, je short 0x679bc1 ; VA=00679BA0
c3_at 0x8b85, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679BA2
c3_at 0x8b87, 6, mov edx, dword [dword 0x5f4458] ; VA=00679BA4
c3_at 0x8b8d, 5, call near 0x40470c ; VA=00679BAA
c3_at 0x8b92, 2, c3rr 0x84, al, al ; test al, al ; VA=00679BAF
c3_at 0x8b94, 2, je short 0x679bc1 ; VA=00679BB1
c3_at 0x8b96, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=00679BB3
c3_at 0x8b98, 3, mov edx, dword [byte ebp + 0x10] ; VA=00679BB5
c3_at 0x8b9b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679BB8
c3_at 0x8b9d, 5, call near 0x5f5968 ; VA=00679BBA
c3_at 0x8ba2, 2, jmp short 0x679bd0 ; VA=00679BBF
c3_at 0x8ba4, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00679BC1
c3_at 0x8ba6, 6, mov edx, dword [dword 0x8fc930] ; VA=00679BC3
c3_at 0x8bac, 2, mov edx, dword [edx] ; VA=00679BC9
c3_at 0x8bae, 5, call near 0x405454 ; VA=00679BCB
c3_at 0x8bb3, 1, pop esi ; VA=00679BD0
c3_at 0x8bb4, 1, pop ebx ; VA=00679BD1
c3_at 0x8bb5, 1, pop ebp ; VA=00679BD2
c3_at 0x8bb6, 3, ret 0xc ; VA=00679BD3
opaque 0x8bb9, 0x278fd6, 0x2
c3_at 0x8bbb, 1, push ebp ; VA=00679BD8
c3_at 0x8bbc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00679BD9
c3_at 0x8bbe, 2, push strict byte 0 ; VA=00679BDB
c3_at 0x8bc0, 1, push ebx ; VA=00679BDD
c3_at 0x8bc1, 1, push esi ; VA=00679BDE
c3_at 0x8bc2, 3, mov esi, dword [byte ebp + 0x10] ; VA=00679BDF
c3_at 0x8bc5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00679BE2
c3_at 0x8bc7, 1, push ebp ; VA=00679BE4
c3_at 0x8bc8, 5, push strict dword 0x679c89 ; VA=00679BE5
c3_at 0x8bcd, 3, push dword fs:[eax] ; VA=00679BEA
c3_at 0x8bd0, 3, mov dword fs:[eax], esp ; VA=00679BED
c3_at 0x8bd3, 5, call near 0x705944 ; VA=00679BF0
c3_at 0x8bd8, 3, mov edx, dword [byte ebp + 8] ; VA=00679BF5
c3_at 0x8bdb, 5, call near 0x7061c8 ; VA=00679BF8
c3_at 0x8be0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00679BFD
c3_at 0x8be2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679BFF
c3_at 0x8be4, 2, je short 0x679c1a ; VA=00679C01
c3_at 0x8be6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679C03
c3_at 0x8be8, 6, mov edx, dword [dword 0x5f4650] ; VA=00679C05
c3_at 0x8bee, 5, call near 0x40470c ; VA=00679C0B
c3_at 0x8bf3, 2, c3rr 0x84, al, al ; test al, al ; VA=00679C10
c3_at 0x8bf5, 2, je short 0x679c1a ; VA=00679C12
c3_at 0x8bf7, 6, mov ebx, dword [dword ebx + 0x268] ; VA=00679C14
c3_at 0x8bfd, 5, mov ecx, strict dword 0xff ; VA=00679C1A
c3_at 0x8c02, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00679C1F
c3_at 0x8c04, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00679C21
c3_at 0x8c06, 5, call near 0x4a6e54 ; VA=00679C23
c3_at 0x8c0b, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00679C28
c3_at 0x8c0d, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679C2A
c3_at 0x8c0f, 2, je short 0x679c5e ; VA=00679C2C
c3_at 0x8c11, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679C2E
c3_at 0x8c13, 6, mov edx, dword [dword 0x5f4458] ; VA=00679C30
c3_at 0x8c19, 5, call near 0x40470c ; VA=00679C36
c3_at 0x8c1e, 2, c3rr 0x84, al, al ; test al, al ; VA=00679C3B
c3_at 0x8c20, 2, je short 0x679c5e ; VA=00679C3D
c3_at 0x8c22, 3, lea ecx, [byte ebp - 4] ; VA=00679C3F
c3_at 0x8c25, 3, mov edx, dword [byte ebp + 0xc] ; VA=00679C42
c3_at 0x8c28, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679C45
c3_at 0x8c2a, 5, call near 0x5f5a04 ; VA=00679C47
c3_at 0x8c2f, 3, mov edx, dword [byte ebp - 4] ; VA=00679C4C
c3_at 0x8c32, 5, mov eax, dword [dword 0x8fc6d8] ; VA=00679C4F
c3_at 0x8c37, 3, lea eax, [eax + esi*4] ; VA=00679C54
c3_at 0x8c3a, 5, call near 0x405b84 ; VA=00679C57
c3_at 0x8c3f, 2, jmp short 0x679c73 ; VA=00679C5C
c3_at 0x8c41, 5, mov eax, dword [dword 0x8fc6d8] ; VA=00679C5E
c3_at 0x8c46, 3, lea eax, [eax + esi*4] ; VA=00679C63
c3_at 0x8c49, 6, mov edx, dword [dword 0x8fbee4] ; VA=00679C66
c3_at 0x8c4f, 2, mov edx, dword [edx] ; VA=00679C6C
c3_at 0x8c51, 5, call near 0x405b84 ; VA=00679C6E
c3_at 0x8c56, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00679C73
c3_at 0x8c58, 1, pop edx ; VA=00679C75
c3_at 0x8c59, 1, pop ecx ; VA=00679C76
c3_at 0x8c5a, 1, pop ecx ; VA=00679C77
c3_at 0x8c5b, 3, mov dword fs:[eax], edx ; VA=00679C78
c3_at 0x8c5e, 5, push strict dword 0x679c90 ; VA=00679C7B
c3_at 0x8c63, 3, lea eax, [byte ebp - 4] ; VA=00679C80
c3_at 0x8c66, 5, call near 0x405b48 ; VA=00679C83
c3_at 0x8c6b, 1, ret ; VA=00679C88
c3_at 0x8c6c, 5, jmp near 0x404d1c ; VA=00679C89
c3_at 0x8c71, 2, jmp short 0x679c80 ; VA=00679C8E
c3_at 0x8c73, 1, pop esi ; VA=00679C90
c3_at 0x8c74, 1, pop ebx ; VA=00679C91
c3_at 0x8c75, 1, pop ecx ; VA=00679C92
c3_at 0x8c76, 1, pop ebp ; VA=00679C93
c3_at 0x8c77, 3, ret 0xc ; VA=00679C94
opaque 0x8c7a, 0x279097, 0x1
c3_at 0x8c7b, 1, push ebp ; VA=00679C98
c3_at 0x8c7c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00679C99
c3_at 0x8c7e, 1, push ebx ; VA=00679C9B
c3_at 0x8c7f, 5, call near 0x705944 ; VA=00679C9C
c3_at 0x8c84, 3, mov edx, dword [byte ebp + 8] ; VA=00679CA1
c3_at 0x8c87, 5, call near 0x7061c8 ; VA=00679CA4
c3_at 0x8c8c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00679CA9
c3_at 0x8c8e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679CAB
c3_at 0x8c90, 2, je short 0x679cc6 ; VA=00679CAD
c3_at 0x8c92, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679CAF
c3_at 0x8c94, 6, mov edx, dword [dword 0x5f4650] ; VA=00679CB1
c3_at 0x8c9a, 5, call near 0x40470c ; VA=00679CB7
c3_at 0x8c9f, 2, c3rr 0x84, al, al ; test al, al ; VA=00679CBC
c3_at 0x8ca1, 2, je short 0x679cc6 ; VA=00679CBE
c3_at 0x8ca3, 6, mov ebx, dword [dword ebx + 0x268] ; VA=00679CC0
c3_at 0x8ca9, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679CC6
c3_at 0x8cab, 2, je short 0x679ce8 ; VA=00679CC8
c3_at 0x8cad, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679CCA
c3_at 0x8caf, 6, mov edx, dword [dword 0x5f4458] ; VA=00679CCC
c3_at 0x8cb5, 5, call near 0x40470c ; VA=00679CD2
c3_at 0x8cba, 2, c3rr 0x84, al, al ; test al, al ; VA=00679CD7
c3_at 0x8cbc, 2, je short 0x679ce8 ; VA=00679CD9
c3_at 0x8cbe, 3, mov ecx, dword [byte ebp + 0x10] ; VA=00679CDB
c3_at 0x8cc1, 3, mov edx, dword [byte ebp + 0xc] ; VA=00679CDE
c3_at 0x8cc4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679CE1
c3_at 0x8cc6, 5, call near 0x5f5ebc ; VA=00679CE3
c3_at 0x8ccb, 1, pop ebx ; VA=00679CE8
c3_at 0x8ccc, 1, pop ebp ; VA=00679CE9
c3_at 0x8ccd, 3, ret 0xc ; VA=00679CEA
opaque 0x8cd0, 0x2790ed, 0x3
c3_at 0x8cd3, 1, push ebp ; VA=00679CF0
c3_at 0x8cd4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00679CF1
c3_at 0x8cd6, 1, push ebx ; VA=00679CF3
c3_at 0x8cd7, 5, call near 0x705944 ; VA=00679CF4
c3_at 0x8cdc, 3, mov edx, dword [byte ebp + 8] ; VA=00679CF9
c3_at 0x8cdf, 5, call near 0x7061c8 ; VA=00679CFC
c3_at 0x8ce4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00679D01
c3_at 0x8ce6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679D03
c3_at 0x8ce8, 2, je short 0x679d1e ; VA=00679D05
c3_at 0x8cea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679D07
c3_at 0x8cec, 6, mov edx, dword [dword 0x5f4650] ; VA=00679D09
c3_at 0x8cf2, 5, call near 0x40470c ; VA=00679D0F
c3_at 0x8cf7, 2, c3rr 0x84, al, al ; test al, al ; VA=00679D14
c3_at 0x8cf9, 2, je short 0x679d1e ; VA=00679D16
c3_at 0x8cfb, 6, mov ebx, dword [dword ebx + 0x268] ; VA=00679D18
c3_at 0x8d01, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679D1E
c3_at 0x8d03, 2, je short 0x679d3f ; VA=00679D20
c3_at 0x8d05, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679D22
c3_at 0x8d07, 6, mov edx, dword [dword 0x5f4458] ; VA=00679D24
c3_at 0x8d0d, 5, call near 0x40470c ; VA=00679D2A
c3_at 0x8d12, 2, c3rr 0x84, al, al ; test al, al ; VA=00679D2F
c3_at 0x8d14, 2, je short 0x679d3f ; VA=00679D31
c3_at 0x8d16, 3, mov edx, dword [byte ebp + 0xc] ; VA=00679D33
c3_at 0x8d19, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679D36
c3_at 0x8d1b, 5, call near 0x5f5aa0 ; VA=00679D38
c3_at 0x8d20, 2, jmp short 0x679d41 ; VA=00679D3D
c3_at 0x8d22, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00679D3F
c3_at 0x8d24, 1, pop ebx ; VA=00679D41
c3_at 0x8d25, 1, pop ebp ; VA=00679D42
c3_at 0x8d26, 3, ret 8 ; VA=00679D43
opaque 0x8d29, 0x279146, 0x2
c3_at 0x8d2b, 1, push ebp ; VA=00679D48
c3_at 0x8d2c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00679D49
c3_at 0x8d2e, 1, push ebx ; VA=00679D4B
c3_at 0x8d2f, 5, call near 0x705944 ; VA=00679D4C
c3_at 0x8d34, 3, mov edx, dword [byte ebp + 8] ; VA=00679D51
c3_at 0x8d37, 5, call near 0x7061c8 ; VA=00679D54
c3_at 0x8d3c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00679D59
c3_at 0x8d3e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679D5B
c3_at 0x8d40, 2, je short 0x679d76 ; VA=00679D5D
c3_at 0x8d42, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679D5F
c3_at 0x8d44, 6, mov edx, dword [dword 0x5f4650] ; VA=00679D61
c3_at 0x8d4a, 5, call near 0x40470c ; VA=00679D67
c3_at 0x8d4f, 2, c3rr 0x84, al, al ; test al, al ; VA=00679D6C
c3_at 0x8d51, 2, je short 0x679d76 ; VA=00679D6E
c3_at 0x8d53, 6, mov ebx, dword [dword ebx + 0x268] ; VA=00679D70
c3_at 0x8d59, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679D76
c3_at 0x8d5b, 2, je short 0x679d95 ; VA=00679D78
c3_at 0x8d5d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679D7A
c3_at 0x8d5f, 6, mov edx, dword [dword 0x5f4458] ; VA=00679D7C
c3_at 0x8d65, 5, call near 0x40470c ; VA=00679D82
c3_at 0x8d6a, 2, c3rr 0x84, al, al ; test al, al ; VA=00679D87
c3_at 0x8d6c, 2, je short 0x679d95 ; VA=00679D89
c3_at 0x8d6e, 3, mov edx, dword [byte ebp + 0xc] ; VA=00679D8B
c3_at 0x8d71, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679D8E
c3_at 0x8d73, 5, call near 0x5f5674 ; VA=00679D90
c3_at 0x8d78, 1, pop ebx ; VA=00679D95
c3_at 0x8d79, 1, pop ebp ; VA=00679D96
c3_at 0x8d7a, 3, ret 8 ; VA=00679D97
opaque 0x8d7d, 0x27919a, 0x2
c3_at 0x8d7f, 1, push ebp ; VA=00679D9C
c3_at 0x8d80, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00679D9D
c3_at 0x8d82, 1, push ebx ; VA=00679D9F
c3_at 0x8d83, 5, call near 0x705944 ; VA=00679DA0
c3_at 0x8d88, 3, mov edx, dword [byte ebp + 8] ; VA=00679DA5
c3_at 0x8d8b, 5, call near 0x7061c8 ; VA=00679DA8
c3_at 0x8d90, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00679DAD
c3_at 0x8d92, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679DAF
c3_at 0x8d94, 2, je short 0x679dca ; VA=00679DB1
c3_at 0x8d96, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679DB3
c3_at 0x8d98, 6, mov edx, dword [dword 0x5f4650] ; VA=00679DB5
c3_at 0x8d9e, 5, call near 0x40470c ; VA=00679DBB
c3_at 0x8da3, 2, c3rr 0x84, al, al ; test al, al ; VA=00679DC0
c3_at 0x8da5, 2, je short 0x679dca ; VA=00679DC2
c3_at 0x8da7, 6, mov ebx, dword [dword ebx + 0x268] ; VA=00679DC4
c3_at 0x8dad, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679DCA
c3_at 0x8daf, 2, je short 0x679de7 ; VA=00679DCC
c3_at 0x8db1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679DCE
c3_at 0x8db3, 6, mov edx, dword [dword 0x5f4458] ; VA=00679DD0
c3_at 0x8db9, 5, call near 0x40470c ; VA=00679DD6
c3_at 0x8dbe, 2, c3rr 0x84, al, al ; test al, al ; VA=00679DDB
c3_at 0x8dc0, 2, je short 0x679de7 ; VA=00679DDD
c3_at 0x8dc2, 6, mov eax, dword [dword ebx + 0x278] ; VA=00679DDF
c3_at 0x8dc8, 2, jmp short 0x679de9 ; VA=00679DE5
c3_at 0x8dca, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00679DE7
c3_at 0x8dcc, 1, pop ebx ; VA=00679DE9
c3_at 0x8dcd, 1, pop ebp ; VA=00679DEA
c3_at 0x8dce, 3, ret 4 ; VA=00679DEB
opaque 0x8dd1, 0x2791ee, 0x2
c3_at 0x8dd3, 1, push ebp ; VA=00679DF0
c3_at 0x8dd4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00679DF1
c3_at 0x8dd6, 1, push ebx ; VA=00679DF3
c3_at 0x8dd7, 1, push esi ; VA=00679DF4
c3_at 0x8dd8, 5, call near 0x705944 ; VA=00679DF5
c3_at 0x8ddd, 3, mov edx, dword [byte ebp + 8] ; VA=00679DFA
c3_at 0x8de0, 5, call near 0x7061c8 ; VA=00679DFD
c3_at 0x8de5, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00679E02
c3_at 0x8de7, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679E04
c3_at 0x8de9, 2, je short 0x679e1f ; VA=00679E06
c3_at 0x8deb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679E08
c3_at 0x8ded, 6, mov edx, dword [dword 0x5f4650] ; VA=00679E0A
c3_at 0x8df3, 5, call near 0x40470c ; VA=00679E10
c3_at 0x8df8, 2, c3rr 0x84, al, al ; test al, al ; VA=00679E15
c3_at 0x8dfa, 2, je short 0x679e1f ; VA=00679E17
c3_at 0x8dfc, 6, mov ebx, dword [dword ebx + 0x268] ; VA=00679E19
c3_at 0x8e02, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679E1F
c3_at 0x8e04, 2, je short 0x679e58 ; VA=00679E21
c3_at 0x8e06, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679E23
c3_at 0x8e08, 6, mov edx, dword [dword 0x5f4458] ; VA=00679E25
c3_at 0x8e0e, 5, call near 0x40470c ; VA=00679E2B
c3_at 0x8e13, 2, c3rr 0x84, al, al ; test al, al ; VA=00679E30
c3_at 0x8e15, 2, je short 0x679e58 ; VA=00679E32
c3_at 0x8e17, 3, mov edx, dword [byte ebp + 0xc] ; VA=00679E34
c3_at 0x8e1a, 2, c3rr 0x8b, esi, ebx ; mov esi, ebx ; VA=00679E37
c3_at 0x8e1c, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00679E39
c3_at 0x8e1e, 5, call near 0x5f56b8 ; VA=00679E3B
c3_at 0x8e23, 6, mov eax, dword [dword esi + 0x2ac] ; VA=00679E40
c3_at 0x8e29, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00679E46
c3_at 0x8e2b, 2, je short 0x679e4f ; VA=00679E48
c3_at 0x8e2d, 5, call near 0x5f629c ; VA=00679E4A
c3_at 0x8e32, 2, mov dl, strict byte 0xa ; VA=00679E4F
c3_at 0x8e34, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00679E51
c3_at 0x8e36, 5, call near 0x867da4 ; VA=00679E53
c3_at 0x8e3b, 1, pop esi ; VA=00679E58
c3_at 0x8e3c, 1, pop ebx ; VA=00679E59
c3_at 0x8e3d, 1, pop ebp ; VA=00679E5A
c3_at 0x8e3e, 3, ret 8 ; VA=00679E5B
opaque 0x8e41, 0x27925e, 0x2
c3_at 0x8e43, 1, push ebp ; VA=00679E60
c3_at 0x8e44, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00679E61
c3_at 0x8e46, 3, add esp, strict byte -8 ; VA=00679E63
c3_at 0x8e49, 1, push ebx ; VA=00679E66
c3_at 0x8e4a, 1, push esi ; VA=00679E67
c3_at 0x8e4b, 5, call near 0x705944 ; VA=00679E68
c3_at 0x8e50, 3, mov edx, dword [byte ebp + 8] ; VA=00679E6D
c3_at 0x8e53, 5, call near 0x7061c8 ; VA=00679E70
c3_at 0x8e58, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00679E75
c3_at 0x8e5a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679E77
c3_at 0x8e5c, 2, je short 0x679e92 ; VA=00679E79
c3_at 0x8e5e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679E7B
c3_at 0x8e60, 6, mov edx, dword [dword 0x5f4650] ; VA=00679E7D
c3_at 0x8e66, 5, call near 0x40470c ; VA=00679E83
c3_at 0x8e6b, 2, c3rr 0x84, al, al ; test al, al ; VA=00679E88
c3_at 0x8e6d, 2, je short 0x679e92 ; VA=00679E8A
c3_at 0x8e6f, 6, mov ebx, dword [dword ebx + 0x268] ; VA=00679E8C
c3_at 0x8e75, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679E92
c3_at 0x8e77, 2, je short 0x679ee5 ; VA=00679E94
c3_at 0x8e79, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679E96
c3_at 0x8e7b, 6, mov edx, dword [dword 0x5f4458] ; VA=00679E98
c3_at 0x8e81, 5, call near 0x40470c ; VA=00679E9E
c3_at 0x8e86, 2, c3rr 0x84, al, al ; test al, al ; VA=00679EA3
c3_at 0x8e88, 2, je short 0x679ee5 ; VA=00679EA5
c3_at 0x8e8a, 2, c3rr 0x8b, esi, ebx ; mov esi, ebx ; VA=00679EA7
c3_at 0x8e8c, 6, mov eax, dword [dword esi + 0x288] ; VA=00679EA9
c3_at 0x8e92, 3, mov dword [byte ebp - 8], eax ; VA=00679EAF
c3_at 0x8e95, 6, mov eax, dword [dword esi + 0x28c] ; VA=00679EB2
c3_at 0x8e9b, 3, mov dword [byte ebp - 4], eax ; VA=00679EB8
c3_at 0x8e9e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00679EBB
c3_at 0x8ea0, 6, mov dword [dword esi + 0x288], eax ; VA=00679EBD
c3_at 0x8ea6, 6, mov dword [dword esi + 0x28c], eax ; VA=00679EC3
c3_at 0x8eac, 3, mov edx, dword [byte ebp + 0xc] ; VA=00679EC9
c3_at 0x8eaf, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00679ECC
c3_at 0x8eb1, 5, call near 0x5f56b8 ; VA=00679ECE
c3_at 0x8eb6, 3, mov eax, dword [byte ebp - 8] ; VA=00679ED3
c3_at 0x8eb9, 6, mov dword [dword esi + 0x288], eax ; VA=00679ED6
c3_at 0x8ebf, 3, mov eax, dword [byte ebp - 4] ; VA=00679EDC
c3_at 0x8ec2, 6, mov dword [dword esi + 0x28c], eax ; VA=00679EDF
c3_at 0x8ec8, 1, pop esi ; VA=00679EE5
c3_at 0x8ec9, 1, pop ebx ; VA=00679EE6
c3_at 0x8eca, 1, pop ecx ; VA=00679EE7
c3_at 0x8ecb, 1, pop ecx ; VA=00679EE8
c3_at 0x8ecc, 1, pop ebp ; VA=00679EE9
c3_at 0x8ecd, 3, ret 8 ; VA=00679EEA
opaque 0x8ed0, 0x2792ed, 0x3
c3_at 0x8ed3, 1, push ebp ; VA=00679EF0
c3_at 0x8ed4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00679EF1
c3_at 0x8ed6, 1, push ebx ; VA=00679EF3
c3_at 0x8ed7, 5, call near 0x705944 ; VA=00679EF4
c3_at 0x8edc, 3, mov edx, dword [byte ebp + 8] ; VA=00679EF9
c3_at 0x8edf, 5, call near 0x7061c8 ; VA=00679EFC
c3_at 0x8ee4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00679F01
c3_at 0x8ee6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679F03
c3_at 0x8ee8, 2, je short 0x679f1e ; VA=00679F05
c3_at 0x8eea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679F07
c3_at 0x8eec, 6, mov edx, dword [dword 0x5f4650] ; VA=00679F09
c3_at 0x8ef2, 5, call near 0x40470c ; VA=00679F0F
c3_at 0x8ef7, 2, c3rr 0x84, al, al ; test al, al ; VA=00679F14
c3_at 0x8ef9, 2, je short 0x679f1e ; VA=00679F16
c3_at 0x8efb, 6, mov ebx, dword [dword ebx + 0x268] ; VA=00679F18
c3_at 0x8f01, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679F1E
c3_at 0x8f03, 2, je short 0x679f3b ; VA=00679F20
c3_at 0x8f05, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679F22
c3_at 0x8f07, 6, mov edx, dword [dword 0x5f4458] ; VA=00679F24
c3_at 0x8f0d, 5, call near 0x40470c ; VA=00679F2A
c3_at 0x8f12, 2, c3rr 0x84, al, al ; test al, al ; VA=00679F2F
c3_at 0x8f14, 2, je short 0x679f3b ; VA=00679F31
c3_at 0x8f16, 6, mov eax, dword [dword ebx + 0x280] ; VA=00679F33
c3_at 0x8f1c, 2, jmp short 0x679f3e ; VA=00679F39
c3_at 0x8f1e, 3, or eax, strict byte 0xffffffff ; VA=00679F3B
c3_at 0x8f21, 1, pop ebx ; VA=00679F3E
c3_at 0x8f22, 1, pop ebp ; VA=00679F3F
c3_at 0x8f23, 3, ret 4 ; VA=00679F40
opaque 0x8f26, 0x279343, 0x1
c3_at 0x8f27, 1, push ebp ; VA=00679F44
c3_at 0x8f28, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00679F45
c3_at 0x8f2a, 1, push ebx ; VA=00679F47
c3_at 0x8f2b, 5, call near 0x705944 ; VA=00679F48
c3_at 0x8f30, 3, mov edx, dword [byte ebp + 8] ; VA=00679F4D
c3_at 0x8f33, 5, call near 0x7061c8 ; VA=00679F50
c3_at 0x8f38, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00679F55
c3_at 0x8f3a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679F57
c3_at 0x8f3c, 2, je short 0x679f72 ; VA=00679F59
c3_at 0x8f3e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679F5B
c3_at 0x8f40, 6, mov edx, dword [dword 0x5f4650] ; VA=00679F5D
c3_at 0x8f46, 5, call near 0x40470c ; VA=00679F63
c3_at 0x8f4b, 2, c3rr 0x84, al, al ; test al, al ; VA=00679F68
c3_at 0x8f4d, 2, je short 0x679f72 ; VA=00679F6A
c3_at 0x8f4f, 6, mov ebx, dword [dword ebx + 0x268] ; VA=00679F6C
c3_at 0x8f55, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679F72
c3_at 0x8f57, 2, je short 0x679f93 ; VA=00679F74
c3_at 0x8f59, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679F76
c3_at 0x8f5b, 6, mov edx, dword [dword 0x5f4458] ; VA=00679F78
c3_at 0x8f61, 5, call near 0x40470c ; VA=00679F7E
c3_at 0x8f66, 2, c3rr 0x84, al, al ; test al, al ; VA=00679F83
c3_at 0x8f68, 2, je short 0x679f93 ; VA=00679F85
c3_at 0x8f6a, 3, mov edx, dword [byte ebp + 0xc] ; VA=00679F87
c3_at 0x8f6d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679F8A
c3_at 0x8f6f, 5, call near 0x5f5ca8 ; VA=00679F8C
c3_at 0x8f74, 2, jmp short 0x679f96 ; VA=00679F91
c3_at 0x8f76, 3, or eax, strict byte 0xffffffff ; VA=00679F93
c3_at 0x8f79, 1, pop ebx ; VA=00679F96
c3_at 0x8f7a, 1, pop ebp ; VA=00679F97
c3_at 0x8f7b, 3, ret 8 ; VA=00679F98
opaque 0x8f7e, 0x27939b, 0x1
c3_at 0x8f7f, 1, push ebp ; VA=00679F9C
c3_at 0x8f80, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00679F9D
c3_at 0x8f82, 1, push ebx ; VA=00679F9F
c3_at 0x8f83, 1, push esi ; VA=00679FA0
c3_at 0x8f84, 3, mov esi, dword [byte ebp + 0xc] ; VA=00679FA1
c3_at 0x8f87, 5, call near 0x705944 ; VA=00679FA4
c3_at 0x8f8c, 3, mov edx, dword [byte ebp + 8] ; VA=00679FA9
c3_at 0x8f8f, 5, call near 0x7061c8 ; VA=00679FAC
c3_at 0x8f94, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00679FB1
c3_at 0x8f96, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679FB3
c3_at 0x8f98, 2, je short 0x679fce ; VA=00679FB5
c3_at 0x8f9a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679FB7
c3_at 0x8f9c, 6, mov edx, dword [dword 0x5f4650] ; VA=00679FB9
c3_at 0x8fa2, 5, call near 0x40470c ; VA=00679FBF
c3_at 0x8fa7, 2, c3rr 0x84, al, al ; test al, al ; VA=00679FC4
c3_at 0x8fa9, 2, je short 0x679fce ; VA=00679FC6
c3_at 0x8fab, 6, mov ebx, dword [dword ebx + 0x268] ; VA=00679FC8
c3_at 0x8fb1, 5, mov ecx, strict dword 0xff ; VA=00679FCE
c3_at 0x8fb6, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00679FD3
c3_at 0x8fb8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00679FD5
c3_at 0x8fba, 5, call near 0x4a6e54 ; VA=00679FD7
c3_at 0x8fbf, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00679FDC
c3_at 0x8fc1, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00679FDE
c3_at 0x8fc3, 2, je short 0x67a004 ; VA=00679FE0
c3_at 0x8fc5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679FE2
c3_at 0x8fc7, 6, mov edx, dword [dword 0x5f4458] ; VA=00679FE4
c3_at 0x8fcd, 5, call near 0x40470c ; VA=00679FEA
c3_at 0x8fd2, 2, c3rr 0x84, al, al ; test al, al ; VA=00679FEF
c3_at 0x8fd4, 2, je short 0x67a004 ; VA=00679FF1
c3_at 0x8fd6, 5, mov eax, dword [dword 0x8fc6d8] ; VA=00679FF3
c3_at 0x8fdb, 3, mov edx, dword [eax + esi*4] ; VA=00679FF8
c3_at 0x8fde, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00679FFB
c3_at 0x8fe0, 5, call near 0x5f5d1c ; VA=00679FFD
c3_at 0x8fe5, 2, jmp short 0x67a007 ; VA=0067A002
c3_at 0x8fe7, 3, or eax, strict byte 0xffffffff ; VA=0067A004
c3_at 0x8fea, 1, pop esi ; VA=0067A007
c3_at 0x8feb, 1, pop ebx ; VA=0067A008
c3_at 0x8fec, 1, pop ebp ; VA=0067A009
c3_at 0x8fed, 3, ret 8 ; VA=0067A00A
opaque 0x8ff0, 0x27940d, 0x3
c3_at 0x8ff3, 1, push ebp ; VA=0067A010
c3_at 0x8ff4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067A011
c3_at 0x8ff6, 1, push ebx ; VA=0067A013
c3_at 0x8ff7, 5, call near 0x705944 ; VA=0067A014
c3_at 0x8ffc, 3, mov edx, dword [byte ebp + 8] ; VA=0067A019
c3_at 0x8fff, 5, call near 0x7061c8 ; VA=0067A01C
c3_at 0x9004, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067A021
c3_at 0x9006, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A023
c3_at 0x9008, 2, je short 0x67a03e ; VA=0067A025
c3_at 0x900a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A027
c3_at 0x900c, 6, mov edx, dword [dword 0x5f4650] ; VA=0067A029
c3_at 0x9012, 5, call near 0x40470c ; VA=0067A02F
c3_at 0x9017, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A034
c3_at 0x9019, 2, je short 0x67a03e ; VA=0067A036
c3_at 0x901b, 6, mov ebx, dword [dword ebx + 0x268] ; VA=0067A038
c3_at 0x9021, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A03E
c3_at 0x9023, 2, je short 0x67a05f ; VA=0067A040
c3_at 0x9025, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A042
c3_at 0x9027, 6, mov edx, dword [dword 0x5f4458] ; VA=0067A044
c3_at 0x902d, 5, call near 0x40470c ; VA=0067A04A
c3_at 0x9032, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A04F
c3_at 0x9034, 2, je short 0x67a05f ; VA=0067A051
c3_at 0x9036, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067A053
c3_at 0x9039, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A056
c3_at 0x903b, 5, call near 0x5f5d90 ; VA=0067A058
c3_at 0x9040, 2, jmp short 0x67a062 ; VA=0067A05D
c3_at 0x9042, 3, or eax, strict byte 0xffffffff ; VA=0067A05F
c3_at 0x9045, 1, pop ebx ; VA=0067A062
c3_at 0x9046, 1, pop ebp ; VA=0067A063
c3_at 0x9047, 3, ret 8 ; VA=0067A064
opaque 0x904a, 0x279467, 0x1
c3_at 0x904b, 1, push ebp ; VA=0067A068
c3_at 0x904c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067A069
c3_at 0x904e, 1, push ebx ; VA=0067A06B
c3_at 0x904f, 5, call near 0x705944 ; VA=0067A06C
c3_at 0x9054, 3, mov edx, dword [byte ebp + 8] ; VA=0067A071
c3_at 0x9057, 5, call near 0x7061c8 ; VA=0067A074
c3_at 0x905c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067A079
c3_at 0x905e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A07B
c3_at 0x9060, 2, je short 0x67a0a6 ; VA=0067A07D
c3_at 0x9062, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A07F
c3_at 0x9064, 6, mov edx, dword [dword 0x5f4650] ; VA=0067A081
c3_at 0x906a, 5, call near 0x40470c ; VA=0067A087
c3_at 0x906f, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A08C
c3_at 0x9071, 2, je short 0x67a0a6 ; VA=0067A08E
c3_at 0x9073, 4, cmp byte [byte ebp + 0xc], strict byte 0 ; VA=0067A090
c3_at 0x9077, 2, je short 0x67a09f ; VA=0067A094
c3_at 0x9079, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A096
c3_at 0x907b, 5, call near 0x5f62c0 ; VA=0067A098
c3_at 0x9080, 2, jmp short 0x67a0a6 ; VA=0067A09D
c3_at 0x9082, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A09F
c3_at 0x9084, 5, call near 0x5f629c ; VA=0067A0A1
c3_at 0x9089, 1, pop ebx ; VA=0067A0A6
c3_at 0x908a, 1, pop ebp ; VA=0067A0A7
c3_at 0x908b, 3, ret 8 ; VA=0067A0A8
opaque 0x908e, 0x2794ab, 0x1
c3_at 0x908f, 1, push ebp ; VA=0067A0AC
c3_at 0x9090, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067A0AD
c3_at 0x9092, 1, push ebx ; VA=0067A0AF
c3_at 0x9093, 5, call near 0x705944 ; VA=0067A0B0
c3_at 0x9098, 3, mov edx, dword [byte ebp + 8] ; VA=0067A0B5
c3_at 0x909b, 5, call near 0x7061c8 ; VA=0067A0B8
c3_at 0x90a0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067A0BD
c3_at 0x90a2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A0BF
c3_at 0x90a4, 2, je short 0x67a0dd ; VA=0067A0C1
c3_at 0x90a6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A0C3
c3_at 0x90a8, 6, mov edx, dword [dword 0x5f4650] ; VA=0067A0C5
c3_at 0x90ae, 5, call near 0x40470c ; VA=0067A0CB
c3_at 0x90b3, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A0D0
c3_at 0x90b5, 2, je short 0x67a0dd ; VA=0067A0D2
c3_at 0x90b7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A0D4
c3_at 0x90b9, 5, call near 0x5f6390 ; VA=0067A0D6
c3_at 0x90be, 2, jmp short 0x67a0df ; VA=0067A0DB
c3_at 0x90c0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067A0DD
c3_at 0x90c2, 1, pop ebx ; VA=0067A0DF
c3_at 0x90c3, 1, pop ebp ; VA=0067A0E0
c3_at 0x90c4, 3, ret 4 ; VA=0067A0E1
c3_at 0x90c7, 1, push ebp ; VA=0067A0E4
c3_at 0x90c8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067A0E5
c3_at 0x90ca, 1, push ebx ; VA=0067A0E7
c3_at 0x90cb, 5, call near 0x705944 ; VA=0067A0E8
c3_at 0x90d0, 3, mov edx, dword [byte ebp + 8] ; VA=0067A0ED
c3_at 0x90d3, 5, call near 0x7061c8 ; VA=0067A0F0
c3_at 0x90d8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067A0F5
c3_at 0x90da, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A0F7
c3_at 0x90dc, 2, je short 0x67a112 ; VA=0067A0F9
c3_at 0x90de, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A0FB
c3_at 0x90e0, 6, mov edx, dword [dword 0x5f4650] ; VA=0067A0FD
c3_at 0x90e6, 5, call near 0x40470c ; VA=0067A103
c3_at 0x90eb, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A108
c3_at 0x90ed, 2, je short 0x67a112 ; VA=0067A10A
c3_at 0x90ef, 6, mov ebx, dword [dword ebx + 0x268] ; VA=0067A10C
c3_at 0x90f5, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A112
c3_at 0x90f7, 2, je short 0x67a131 ; VA=0067A114
c3_at 0x90f9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A116
c3_at 0x90fb, 6, mov edx, dword [dword 0x5f4458] ; VA=0067A118
c3_at 0x9101, 5, call near 0x40470c ; VA=0067A11E
c3_at 0x9106, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A123
c3_at 0x9108, 2, je short 0x67a131 ; VA=0067A125
c3_at 0x910a, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067A127
c3_at 0x910d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A12A
c3_at 0x910f, 5, call near 0x5f565c ; VA=0067A12C
c3_at 0x9114, 1, pop ebx ; VA=0067A131
c3_at 0x9115, 1, pop ebp ; VA=0067A132
c3_at 0x9116, 3, ret 8 ; VA=0067A133
opaque 0x9119, 0x279536, 0x2
c3_at 0x911b, 1, push ebp ; VA=0067A138
c3_at 0x911c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067A139
c3_at 0x911e, 1, push ebx ; VA=0067A13B
c3_at 0x911f, 5, call near 0x705944 ; VA=0067A13C
c3_at 0x9124, 3, mov edx, dword [byte ebp + 8] ; VA=0067A141
c3_at 0x9127, 5, call near 0x7061c8 ; VA=0067A144
c3_at 0x912c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067A149
c3_at 0x912e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A14B
c3_at 0x9130, 2, je short 0x67a166 ; VA=0067A14D
c3_at 0x9132, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A14F
c3_at 0x9134, 6, mov edx, dword [dword 0x5f4650] ; VA=0067A151
c3_at 0x913a, 5, call near 0x40470c ; VA=0067A157
c3_at 0x913f, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A15C
c3_at 0x9141, 2, je short 0x67a166 ; VA=0067A15E
c3_at 0x9143, 6, mov ebx, dword [dword ebx + 0x268] ; VA=0067A160
c3_at 0x9149, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A166
c3_at 0x914b, 2, je short 0x67a183 ; VA=0067A168
c3_at 0x914d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A16A
c3_at 0x914f, 6, mov edx, dword [dword 0x5f4458] ; VA=0067A16C
c3_at 0x9155, 5, call near 0x40470c ; VA=0067A172
c3_at 0x915a, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A177
c3_at 0x915c, 2, je short 0x67a183 ; VA=0067A179
c3_at 0x915e, 6, mov eax, dword [dword ebx + 0x27c] ; VA=0067A17B
c3_at 0x9164, 2, jmp short 0x67a188 ; VA=0067A181
c3_at 0x9166, 5, mov eax, strict dword 1 ; VA=0067A183
c3_at 0x916b, 1, pop ebx ; VA=0067A188
c3_at 0x916c, 1, pop ebp ; VA=0067A189
c3_at 0x916d, 3, ret 4 ; VA=0067A18A
opaque 0x9170, 0x27958d, 0x3
c3_at 0x9173, 1, push ebp ; VA=0067A190
c3_at 0x9174, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067A191
c3_at 0x9176, 1, push ebx ; VA=0067A193
c3_at 0x9177, 5, call near 0x705944 ; VA=0067A194
c3_at 0x917c, 3, mov edx, dword [byte ebp + 8] ; VA=0067A199
c3_at 0x917f, 5, call near 0x7061c8 ; VA=0067A19C
c3_at 0x9184, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067A1A1
c3_at 0x9186, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A1A3
c3_at 0x9188, 2, je short 0x67a1be ; VA=0067A1A5
c3_at 0x918a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A1A7
c3_at 0x918c, 6, mov edx, dword [dword 0x5f4650] ; VA=0067A1A9
c3_at 0x9192, 5, call near 0x40470c ; VA=0067A1AF
c3_at 0x9197, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A1B4
c3_at 0x9199, 2, je short 0x67a1be ; VA=0067A1B6
c3_at 0x919b, 6, mov ebx, dword [dword ebx + 0x268] ; VA=0067A1B8
c3_at 0x91a1, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A1BE
c3_at 0x91a3, 2, je short 0x67a1dd ; VA=0067A1C0
c3_at 0x91a5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A1C2
c3_at 0x91a7, 6, mov edx, dword [dword 0x5f4458] ; VA=0067A1C4
c3_at 0x91ad, 5, call near 0x40470c ; VA=0067A1CA
c3_at 0x91b2, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A1CF
c3_at 0x91b4, 2, je short 0x67a1dd ; VA=0067A1D1
c3_at 0x91b6, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067A1D3
c3_at 0x91b9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A1D6
c3_at 0x91bb, 5, call near 0x5f5608 ; VA=0067A1D8
c3_at 0x91c0, 1, pop ebx ; VA=0067A1DD
c3_at 0x91c1, 1, pop ebp ; VA=0067A1DE
c3_at 0x91c2, 3, ret 8 ; VA=0067A1DF
opaque 0x91c5, 0x2795e2, 0x2
c3_at 0x91c7, 1, push ebp ; VA=0067A1E4
c3_at 0x91c8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067A1E5
c3_at 0x91ca, 1, push ebx ; VA=0067A1E7
c3_at 0x91cb, 5, call near 0x705944 ; VA=0067A1E8
c3_at 0x91d0, 3, mov edx, dword [byte ebp + 8] ; VA=0067A1ED
c3_at 0x91d3, 5, call near 0x7061c8 ; VA=0067A1F0
c3_at 0x91d8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067A1F5
c3_at 0x91da, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A1F7
c3_at 0x91dc, 2, je short 0x67a212 ; VA=0067A1F9
c3_at 0x91de, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A1FB
c3_at 0x91e0, 6, mov edx, dword [dword 0x5f4650] ; VA=0067A1FD
c3_at 0x91e6, 5, call near 0x40470c ; VA=0067A203
c3_at 0x91eb, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A208
c3_at 0x91ed, 2, je short 0x67a212 ; VA=0067A20A
c3_at 0x91ef, 6, mov ebx, dword [dword ebx + 0x268] ; VA=0067A20C
c3_at 0x91f5, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A212
c3_at 0x91f7, 2, je short 0x67a22f ; VA=0067A214
c3_at 0x91f9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A216
c3_at 0x91fb, 6, mov edx, dword [dword 0x5f4458] ; VA=0067A218
c3_at 0x9201, 5, call near 0x40470c ; VA=0067A21E
c3_at 0x9206, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A223
c3_at 0x9208, 2, je short 0x67a22f ; VA=0067A225
c3_at 0x920a, 6, mov eax, dword [dword ebx + 0x274] ; VA=0067A227
c3_at 0x9210, 2, jmp short 0x67a234 ; VA=0067A22D
c3_at 0x9212, 5, mov eax, strict dword 1 ; VA=0067A22F
c3_at 0x9217, 1, pop ebx ; VA=0067A234
c3_at 0x9218, 1, pop ebp ; VA=0067A235
c3_at 0x9219, 3, ret 4 ; VA=0067A236
opaque 0x921c, 0x279639, 0x3
c3_at 0x921f, 1, push ebp ; VA=0067A23C
c3_at 0x9220, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067A23D
c3_at 0x9222, 1, push ebx ; VA=0067A23F
c3_at 0x9223, 5, call near 0x705944 ; VA=0067A240
c3_at 0x9228, 3, mov edx, dword [byte ebp + 8] ; VA=0067A245
c3_at 0x922b, 5, call near 0x7061c8 ; VA=0067A248
c3_at 0x9230, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067A24D
c3_at 0x9232, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A24F
c3_at 0x9234, 2, je short 0x67a26a ; VA=0067A251
c3_at 0x9236, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A253
c3_at 0x9238, 6, mov edx, dword [dword 0x5f4650] ; VA=0067A255
c3_at 0x923e, 5, call near 0x40470c ; VA=0067A25B
c3_at 0x9243, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A260
c3_at 0x9245, 2, je short 0x67a26a ; VA=0067A262
c3_at 0x9247, 6, mov ebx, dword [dword ebx + 0x268] ; VA=0067A264
c3_at 0x924d, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A26A
c3_at 0x924f, 2, je short 0x67a283 ; VA=0067A26C
c3_at 0x9251, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A26E
c3_at 0x9253, 6, mov edx, dword [dword 0x5f4458] ; VA=0067A270
c3_at 0x9259, 5, call near 0x40470c ; VA=0067A276
c3_at 0x925e, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A27B
c3_at 0x9260, 2, je short 0x67a283 ; VA=0067A27D
c3_at 0x9262, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A27F
c3_at 0x9264, 2, jmp short 0x67a285 ; VA=0067A281
c3_at 0x9266, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067A283
c3_at 0x9268, 1, pop ebx ; VA=0067A285
c3_at 0x9269, 1, pop ebp ; VA=0067A286
c3_at 0x926a, 3, ret 4 ; VA=0067A287
opaque 0x926d, 0x27968a, 0x2
c3_at 0x926f, 1, push ebp ; VA=0067A28C
c3_at 0x9270, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067A28D
c3_at 0x9272, 1, push ebx ; VA=0067A28F
c3_at 0x9273, 5, call near 0x705944 ; VA=0067A290
c3_at 0x9278, 3, mov edx, dword [byte ebp + 8] ; VA=0067A295
c3_at 0x927b, 5, call near 0x7061c8 ; VA=0067A298
c3_at 0x9280, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067A29D
c3_at 0x9282, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A29F
c3_at 0x9284, 2, je short 0x67a2ba ; VA=0067A2A1
c3_at 0x9286, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A2A3
c3_at 0x9288, 6, mov edx, dword [dword 0x5f4458] ; VA=0067A2A5
c3_at 0x928e, 5, call near 0x40470c ; VA=0067A2AB
c3_at 0x9293, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A2B0
c3_at 0x9295, 2, je short 0x67a2ba ; VA=0067A2B2
c3_at 0x9297, 6, mov ebx, dword [dword ebx + 0x2ac] ; VA=0067A2B4
c3_at 0x929d, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A2BA
c3_at 0x929f, 2, je short 0x67a2d3 ; VA=0067A2BC
c3_at 0x92a1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A2BE
c3_at 0x92a3, 6, mov edx, dword [dword 0x5f4650] ; VA=0067A2C0
c3_at 0x92a9, 5, call near 0x40470c ; VA=0067A2C6
c3_at 0x92ae, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A2CB
c3_at 0x92b0, 2, je short 0x67a2d3 ; VA=0067A2CD
c3_at 0x92b2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A2CF
c3_at 0x92b4, 2, jmp short 0x67a2d5 ; VA=0067A2D1
c3_at 0x92b6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067A2D3
c3_at 0x92b8, 1, pop ebx ; VA=0067A2D5
c3_at 0x92b9, 1, pop ebp ; VA=0067A2D6
c3_at 0x92ba, 3, ret 4 ; VA=0067A2D7
opaque 0x92bd, 0x2796da, 0x2
c3_at 0x92bf, 1, push ebp ; VA=0067A2DC
c3_at 0x92c0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067A2DD
c3_at 0x92c2, 1, push ebx ; VA=0067A2DF
c3_at 0x92c3, 5, call near 0x705944 ; VA=0067A2E0
c3_at 0x92c8, 3, mov edx, dword [byte ebp + 8] ; VA=0067A2E5
c3_at 0x92cb, 5, call near 0x7061c8 ; VA=0067A2E8
c3_at 0x92d0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067A2ED
c3_at 0x92d2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A2EF
c3_at 0x92d4, 2, je short 0x67a30a ; VA=0067A2F1
c3_at 0x92d6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A2F3
c3_at 0x92d8, 6, mov edx, dword [dword 0x5f4650] ; VA=0067A2F5
c3_at 0x92de, 5, call near 0x40470c ; VA=0067A2FB
c3_at 0x92e3, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A300
c3_at 0x92e5, 2, je short 0x67a30a ; VA=0067A302
c3_at 0x92e7, 6, mov ebx, dword [dword ebx + 0x268] ; VA=0067A304
c3_at 0x92ed, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A30A
c3_at 0x92ef, 2, je short 0x67a327 ; VA=0067A30C
c3_at 0x92f1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A30E
c3_at 0x92f3, 6, mov edx, dword [dword 0x5f4458] ; VA=0067A310
c3_at 0x92f9, 5, call near 0x40470c ; VA=0067A316
c3_at 0x92fe, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A31B
c3_at 0x9300, 2, je short 0x67a327 ; VA=0067A31D
c3_at 0x9302, 6, mov eax, dword [dword ebx + 0x2a8] ; VA=0067A31F
c3_at 0x9308, 2, jmp short 0x67a329 ; VA=0067A325
c3_at 0x930a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067A327
c3_at 0x930c, 1, pop ebx ; VA=0067A329
c3_at 0x930d, 1, pop ebp ; VA=0067A32A
c3_at 0x930e, 3, ret 4 ; VA=0067A32B
opaque 0x9311, 0x27972e, 0x2
c3_at 0x9313, 1, push ebp ; VA=0067A330
c3_at 0x9314, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067A331
c3_at 0x9316, 1, push ebx ; VA=0067A333
c3_at 0x9317, 5, call near 0x705944 ; VA=0067A334
c3_at 0x931c, 3, mov edx, dword [byte ebp + 8] ; VA=0067A339
c3_at 0x931f, 5, call near 0x7061c8 ; VA=0067A33C
c3_at 0x9324, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067A341
c3_at 0x9326, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A343
c3_at 0x9328, 2, je short 0x67a35e ; VA=0067A345
c3_at 0x932a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A347
c3_at 0x932c, 6, mov edx, dword [dword 0x5f4650] ; VA=0067A349
c3_at 0x9332, 5, call near 0x40470c ; VA=0067A34F
c3_at 0x9337, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A354
c3_at 0x9339, 2, je short 0x67a35e ; VA=0067A356
c3_at 0x933b, 6, mov ebx, dword [dword ebx + 0x268] ; VA=0067A358
c3_at 0x9341, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A35E
c3_at 0x9343, 2, je short 0x67a37c ; VA=0067A360
c3_at 0x9345, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A362
c3_at 0x9347, 6, mov edx, dword [dword 0x5f4458] ; VA=0067A364
c3_at 0x934d, 5, call near 0x40470c ; VA=0067A36A
c3_at 0x9352, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A36F
c3_at 0x9354, 2, je short 0x67a37c ; VA=0067A371
c3_at 0x9356, 3, mov al, byte [byte ebp + 0xc] ; VA=0067A373
c3_at 0x9359, 6, mov byte [dword ebx + 0x290], al ; VA=0067A376
c3_at 0x935f, 1, pop ebx ; VA=0067A37C
c3_at 0x9360, 1, pop ebp ; VA=0067A37D
c3_at 0x9361, 3, ret 8 ; VA=0067A37E
opaque 0x9364, 0x279781, 0x3
c3_at 0x9367, 5, call near 0x5f486c ; VA=0067A384
c3_at 0x936c, 1, ret ; VA=0067A389
opaque 0x936d, 0x27978a, 0x2
c3_at 0x936f, 1, push ebp ; VA=0067A38C
c3_at 0x9370, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067A38D
c3_at 0x9372, 1, push ecx ; VA=0067A38F
c3_at 0x9373, 1, push ebx ; VA=0067A390
c3_at 0x9374, 1, push esi ; VA=0067A391
c3_at 0x9375, 1, push edi ; VA=0067A392
c3_at 0x9376, 5, call near 0x705944 ; VA=0067A393
c3_at 0x937b, 3, mov edx, dword [byte ebp + 8] ; VA=0067A398
c3_at 0x937e, 5, call near 0x7061c8 ; VA=0067A39B
c3_at 0x9383, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067A3A0
c3_at 0x9385, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A3A2
c3_at 0x9387, 2, je short 0x67a3bd ; VA=0067A3A4
c3_at 0x9389, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A3A6
c3_at 0x938b, 6, mov edx, dword [dword 0x5f4650] ; VA=0067A3A8
c3_at 0x9391, 5, call near 0x40470c ; VA=0067A3AE
c3_at 0x9396, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A3B3
c3_at 0x9398, 2, je short 0x67a3bd ; VA=0067A3B5
c3_at 0x939a, 6, mov ebx, dword [dword ebx + 0x268] ; VA=0067A3B7
c3_at 0x93a0, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A3BD
c3_at 0x93a2, 2, je short 0x67a432 ; VA=0067A3BF
c3_at 0x93a4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A3C1
c3_at 0x93a6, 6, mov edx, dword [dword 0x5f4458] ; VA=0067A3C3
c3_at 0x93ac, 5, call near 0x40470c ; VA=0067A3C9
c3_at 0x93b1, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A3CE
c3_at 0x93b3, 2, je short 0x67a432 ; VA=0067A3D0
c3_at 0x93b5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A3D2
c3_at 0x93b7, 5, call near 0x5f5848 ; VA=0067A3D4
c3_at 0x93bc, 5, call near 0x705944 ; VA=0067A3D9
c3_at 0x93c1, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=0067A3DE
c3_at 0x93c5, 2, je short 0x67a432 ; VA=0067A3E2
c3_at 0x93c7, 5, call near 0x705944 ; VA=0067A3E4
c3_at 0x93cc, 3, mov eax, dword [byte eax + 0x74] ; VA=0067A3E9
c3_at 0x93cf, 5, call near 0x8959b0 ; VA=0067A3EC
c3_at 0x93d4, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=0067A3F1
c3_at 0x93d6, 1, dec edi ; VA=0067A3F3
c3_at 0x93d7, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=0067A3F4
c3_at 0x93d9, 2, jl short 0x67a432 ; VA=0067A3F6
c3_at 0x93db, 1, inc edi ; VA=0067A3F8
c3_at 0x93dc, 7, mov dword [byte ebp - 4], strict dword 0 ; VA=0067A3F9
c3_at 0x93e3, 5, call near 0x705944 ; VA=0067A400
c3_at 0x93e8, 3, mov eax, dword [byte eax + 0x74] ; VA=0067A405
c3_at 0x93eb, 3, mov edx, dword [byte ebp - 4] ; VA=0067A408
c3_at 0x93ee, 5, call near 0x895d5c ; VA=0067A40B
c3_at 0x93f3, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0067A410
c3_at 0x93f5, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=0067A412
c3_at 0x93f7, 5, mov edx, strict dword 0x67a444 ; VA=0067A414
c3_at 0x93fc, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067A419
c3_at 0x93fe, 5, call near 0x896a8c ; VA=0067A41B
c3_at 0x9403, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=0067A420
c3_at 0x9405, 3, mov edx, dword [byte esi + 0x10] ; VA=0067A422
c3_at 0x9408, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A425
c3_at 0x940a, 5, call near 0x5f5728 ; VA=0067A427
c3_at 0x940f, 3, inc dword [byte ebp - 4] ; VA=0067A42C
c3_at 0x9412, 1, dec edi ; VA=0067A42F
c3_at 0x9413, 2, jne short 0x67a400 ; VA=0067A430
c3_at 0x9415, 1, pop edi ; VA=0067A432
c3_at 0x9416, 1, pop esi ; VA=0067A433
c3_at 0x9417, 1, pop ebx ; VA=0067A434
c3_at 0x9418, 1, pop ecx ; VA=0067A435
c3_at 0x9419, 1, pop ebp ; VA=0067A436
c3_at 0x941a, 3, ret 4 ; VA=0067A437
opaque 0x941d, 0x27983a, 0xe
c3_at 0x942b, 1, push ebp ; VA=0067A448
c3_at 0x942c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067A449
c3_at 0x942e, 3, add esp, strict byte -8 ; VA=0067A44B
c3_at 0x9431, 1, push ebx ; VA=0067A44E
c3_at 0x9432, 1, push esi ; VA=0067A44F
c3_at 0x9433, 1, push edi ; VA=0067A450
c3_at 0x9434, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067A451
c3_at 0x9436, 3, mov dword [byte ebp - 8], eax ; VA=0067A453
c3_at 0x9439, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067A456
c3_at 0x943b, 1, push ebp ; VA=0067A458
c3_at 0x943c, 5, push strict dword 0x67a52f ; VA=0067A459
c3_at 0x9441, 3, push dword fs:[eax] ; VA=0067A45E
c3_at 0x9444, 3, mov dword fs:[eax], esp ; VA=0067A461
c3_at 0x9447, 5, call near 0x705944 ; VA=0067A464
c3_at 0x944c, 3, mov edx, dword [byte ebp + 8] ; VA=0067A469
c3_at 0x944f, 5, call near 0x7061c8 ; VA=0067A46C
c3_at 0x9454, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067A471
c3_at 0x9456, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A473
c3_at 0x9458, 2, je short 0x67a48e ; VA=0067A475
c3_at 0x945a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A477
c3_at 0x945c, 6, mov edx, dword [dword 0x5f4650] ; VA=0067A479
c3_at 0x9462, 5, call near 0x40470c ; VA=0067A47F
c3_at 0x9467, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A484
c3_at 0x9469, 2, je short 0x67a48e ; VA=0067A486
c3_at 0x946b, 6, mov ebx, dword [dword ebx + 0x268] ; VA=0067A488
c3_at 0x9471, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A48E
c3_at 0x9473, 6, je near 0x67a519 ; VA=0067A490
c3_at 0x9479, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A496
c3_at 0x947b, 6, mov edx, dword [dword 0x5f4458] ; VA=0067A498
c3_at 0x9481, 5, call near 0x40470c ; VA=0067A49E
c3_at 0x9486, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A4A3
c3_at 0x9488, 2, je short 0x67a519 ; VA=0067A4A5
c3_at 0x948a, 5, call near 0x705944 ; VA=0067A4A7
c3_at 0x948f, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=0067A4AC
c3_at 0x9493, 2, je short 0x67a519 ; VA=0067A4B0
c3_at 0x9495, 5, call near 0x705944 ; VA=0067A4B2
c3_at 0x949a, 3, mov eax, dword [byte eax + 0x74] ; VA=0067A4B7
c3_at 0x949d, 5, call near 0x895878 ; VA=0067A4BA
c3_at 0x94a2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A4BF
c3_at 0x94a4, 5, call near 0x5f5ae4 ; VA=0067A4C1
c3_at 0x94a9, 1, dec eax ; VA=0067A4C6
c3_at 0x94aa, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067A4C7
c3_at 0x94ac, 2, jl short 0x67a519 ; VA=0067A4C9
c3_at 0x94ae, 1, inc eax ; VA=0067A4CB
c3_at 0x94af, 3, mov dword [byte ebp - 4], eax ; VA=0067A4CC
c3_at 0x94b2, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=0067A4CF
c3_at 0x94b4, 5, call near 0x705944 ; VA=0067A4D1
c3_at 0x94b9, 3, mov eax, dword [byte eax + 0x74] ; VA=0067A4D6
c3_at 0x94bc, 5, mov edx, strict dword 0x67a548 ; VA=0067A4D9
c3_at 0x94c1, 5, call near 0x895430 ; VA=0067A4DE
c3_at 0x94c6, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=0067A4E3
c3_at 0x94c8, 3, lea ecx, [byte ebp - 8] ; VA=0067A4E5
c3_at 0x94cb, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0067A4E8
c3_at 0x94cd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A4EA
c3_at 0x94cf, 5, call near 0x5f5968 ; VA=0067A4EC
c3_at 0x94d4, 3, mov edx, dword [byte ebp - 8] ; VA=0067A4F1
c3_at 0x94d7, 3, lea eax, [byte edi + 0x10] ; VA=0067A4F4
c3_at 0x94da, 5, call near 0x405454 ; VA=0067A4F7
c3_at 0x94df, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0067A4FC
c3_at 0x94e1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A4FE
c3_at 0x94e3, 5, call near 0x5f5aa0 ; VA=0067A500
c3_at 0x94e8, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=0067A505
c3_at 0x94ea, 5, mov edx, strict dword 0x67a554 ; VA=0067A507
c3_at 0x94ef, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=0067A50C
c3_at 0x94f1, 5, call near 0x8970b0 ; VA=0067A50E
c3_at 0x94f6, 1, inc esi ; VA=0067A513
c3_at 0x94f7, 3, dec dword [byte ebp - 4] ; VA=0067A514
c3_at 0x94fa, 2, jne short 0x67a4d1 ; VA=0067A517
c3_at 0x94fc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067A519
c3_at 0x94fe, 1, pop edx ; VA=0067A51B
c3_at 0x94ff, 1, pop ecx ; VA=0067A51C
c3_at 0x9500, 1, pop ecx ; VA=0067A51D
c3_at 0x9501, 3, mov dword fs:[eax], edx ; VA=0067A51E
c3_at 0x9504, 5, push strict dword 0x67a536 ; VA=0067A521
c3_at 0x9509, 3, lea eax, [byte ebp - 8] ; VA=0067A526
c3_at 0x950c, 5, call near 0x405400 ; VA=0067A529
c3_at 0x9511, 1, ret ; VA=0067A52E
c3_at 0x9512, 5, jmp near 0x404d1c ; VA=0067A52F
c3_at 0x9517, 2, jmp short 0x67a526 ; VA=0067A534
c3_at 0x9519, 1, pop edi ; VA=0067A536
c3_at 0x951a, 1, pop esi ; VA=0067A537
c3_at 0x951b, 1, pop ebx ; VA=0067A538
c3_at 0x951c, 1, pop ecx ; VA=0067A539
c3_at 0x951d, 1, pop ecx ; VA=0067A53A
c3_at 0x951e, 1, pop ebp ; VA=0067A53B
c3_at 0x951f, 3, ret 4 ; VA=0067A53C
opaque 0x9522, 0x27993f, 0x19
c3_at 0x953b, 1, push ebp ; VA=0067A558
c3_at 0x953c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067A559
c3_at 0x953e, 1, push ebx ; VA=0067A55B
c3_at 0x953f, 5, call near 0x705944 ; VA=0067A55C
c3_at 0x9544, 3, mov edx, dword [byte ebp + 8] ; VA=0067A561
c3_at 0x9547, 5, call near 0x7061c8 ; VA=0067A564
c3_at 0x954c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067A569
c3_at 0x954e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A56B
c3_at 0x9550, 2, je short 0x67a586 ; VA=0067A56D
c3_at 0x9552, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A56F
c3_at 0x9554, 6, mov edx, dword [dword 0x5f4650] ; VA=0067A571
c3_at 0x955a, 5, call near 0x40470c ; VA=0067A577
c3_at 0x955f, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A57C
c3_at 0x9561, 2, je short 0x67a586 ; VA=0067A57E
c3_at 0x9563, 6, mov ebx, dword [dword ebx + 0x268] ; VA=0067A580
c3_at 0x9569, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A586
c3_at 0x956b, 2, je short 0x67a5a4 ; VA=0067A588
c3_at 0x956d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A58A
c3_at 0x956f, 6, mov edx, dword [dword 0x5f4458] ; VA=0067A58C
c3_at 0x9575, 5, call near 0x40470c ; VA=0067A592
c3_at 0x957a, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A597
c3_at 0x957c, 2, je short 0x67a5a4 ; VA=0067A599
c3_at 0x957e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A59B
c3_at 0x9580, 5, call near 0x5f616c ; VA=0067A59D
c3_at 0x9585, 2, jmp short 0x67a5a6 ; VA=0067A5A2
c3_at 0x9587, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067A5A4
c3_at 0x9589, 1, pop ebx ; VA=0067A5A6
c3_at 0x958a, 1, pop ebp ; VA=0067A5A7
c3_at 0x958b, 3, ret 4 ; VA=0067A5A8
opaque 0x958e, 0x2799ab, 0x1
c3_at 0x958f, 1, push ebp ; VA=0067A5AC
c3_at 0x9590, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067A5AD
c3_at 0x9592, 1, push ebx ; VA=0067A5AF
c3_at 0x9593, 1, push esi ; VA=0067A5B0
c3_at 0x9594, 1, push edi ; VA=0067A5B1
c3_at 0x9595, 3, mov edi, dword [byte ebp + 0x14] ; VA=0067A5B2
c3_at 0x9598, 3, mov esi, dword [byte ebp + 0x10] ; VA=0067A5B5
c3_at 0x959b, 5, call near 0x705944 ; VA=0067A5B8
c3_at 0x95a0, 3, mov edx, dword [byte ebp + 8] ; VA=0067A5BD
c3_at 0x95a3, 5, call near 0x7061c8 ; VA=0067A5C0
c3_at 0x95a8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067A5C5
c3_at 0x95aa, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A5C7
c3_at 0x95ac, 2, je short 0x67a5e2 ; VA=0067A5C9
c3_at 0x95ae, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A5CB
c3_at 0x95b0, 6, mov edx, dword [dword 0x5f4650] ; VA=0067A5CD
c3_at 0x95b6, 5, call near 0x40470c ; VA=0067A5D3
c3_at 0x95bb, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A5D8
c3_at 0x95bd, 2, je short 0x67a5e2 ; VA=0067A5DA
c3_at 0x95bf, 6, mov ebx, dword [dword ebx + 0x268] ; VA=0067A5DC
c3_at 0x95c5, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A5E2
c3_at 0x95c7, 2, je short 0x67a603 ; VA=0067A5E4
c3_at 0x95c9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A5E6
c3_at 0x95cb, 6, mov edx, dword [dword 0x5f4458] ; VA=0067A5E8
c3_at 0x95d1, 5, call near 0x40470c ; VA=0067A5EE
c3_at 0x95d6, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A5F3
c3_at 0x95d8, 2, je short 0x67a603 ; VA=0067A5F5
c3_at 0x95da, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067A5F7
c3_at 0x95dd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A5FA
c3_at 0x95df, 5, call near 0x5f6178 ; VA=0067A5FC
c3_at 0x95e4, 2, jmp short 0x67a605 ; VA=0067A601
c3_at 0x95e6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067A603
c3_at 0x95e8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067A605
c3_at 0x95ea, 2, jne short 0x67a630 ; VA=0067A607
c3_at 0x95ec, 6, mov dword [esi], strict dword 0x3f800000 ; VA=0067A609
c3_at 0x95f2, 6, mov dword [edi], strict dword 0x3f800000 ; VA=0067A60F
c3_at 0x95f8, 3, mov eax, dword [byte ebp + 0x18] ; VA=0067A615
c3_at 0x95fb, 6, mov dword [eax], strict dword 0x3f800000 ; VA=0067A618
c3_at 0x9601, 3, mov eax, dword [byte ebp + 0x1c] ; VA=0067A61E
c3_at 0x9604, 6, mov dword [eax], strict dword 0x3f800000 ; VA=0067A621
c3_at 0x960a, 3, mov eax, dword [byte ebp + 0x20] ; VA=0067A627
c3_at 0x960d, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0067A62A
c3_at 0x960f, 2, mov dword [eax], edx ; VA=0067A62C
c3_at 0x9611, 2, jmp short 0x67a652 ; VA=0067A62E
c3_at 0x9613, 3, mov edx, dword [byte eax + 4] ; VA=0067A630
c3_at 0x9616, 2, mov dword [esi], edx ; VA=0067A633
c3_at 0x9618, 3, mov edx, dword [byte ebp + 0x18] ; VA=0067A635
c3_at 0x961b, 3, mov ecx, dword [byte eax + 8] ; VA=0067A638
c3_at 0x961e, 2, mov dword [edx], ecx ; VA=0067A63B
c3_at 0x9620, 3, mov edx, dword [byte eax + 0xc] ; VA=0067A63D
c3_at 0x9623, 2, mov dword [edi], edx ; VA=0067A640
c3_at 0x9625, 3, mov edx, dword [byte ebp + 0x1c] ; VA=0067A642
c3_at 0x9628, 3, mov ecx, dword [byte eax + 0x10] ; VA=0067A645
c3_at 0x962b, 2, mov dword [edx], ecx ; VA=0067A648
c3_at 0x962d, 3, mov edx, dword [byte ebp + 0x20] ; VA=0067A64A
c3_at 0x9630, 3, mov eax, dword [byte eax + 0x14] ; VA=0067A64D
c3_at 0x9633, 2, mov dword [edx], eax ; VA=0067A650
c3_at 0x9635, 1, pop edi ; VA=0067A652
c3_at 0x9636, 1, pop esi ; VA=0067A653
c3_at 0x9637, 1, pop ebx ; VA=0067A654
c3_at 0x9638, 1, pop ebp ; VA=0067A655
c3_at 0x9639, 3, ret 0x1c ; VA=0067A656
opaque 0x963c, 0x279a59, 0x3
c3_at 0x963f, 1, push ebp ; VA=0067A65C
c3_at 0x9640, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067A65D
c3_at 0x9642, 3, add esp, strict byte -0x10 ; VA=0067A65F
c3_at 0x9645, 1, push ebx ; VA=0067A662
c3_at 0x9646, 1, push esi ; VA=0067A663
c3_at 0x9647, 5, call near 0x705944 ; VA=0067A664
c3_at 0x964c, 3, mov edx, dword [byte ebp + 8] ; VA=0067A669
c3_at 0x964f, 5, call near 0x7061c8 ; VA=0067A66C
c3_at 0x9654, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0067A671
c3_at 0x9656, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0067A673
c3_at 0x9658, 2, je short 0x67a68e ; VA=0067A675
c3_at 0x965a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067A677
c3_at 0x965c, 6, mov edx, dword [dword 0x5f4650] ; VA=0067A679
c3_at 0x9662, 5, call near 0x40470c ; VA=0067A67F
c3_at 0x9667, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A684
c3_at 0x9669, 2, je short 0x67a68e ; VA=0067A686
c3_at 0x966b, 6, mov esi, dword [dword esi + 0x268] ; VA=0067A688
c3_at 0x9671, 2, push strict byte 0 ; VA=0067A68E
c3_at 0x9673, 5, mov eax, dword [dword 0x8fca1c] ; VA=0067A690
c3_at 0x9678, 3, mov ecx, dword [byte ebp + 0x20] ; VA=0067A695
c3_at 0x967b, 5, mov edx, strict dword 1 ; VA=0067A698
c3_at 0x9680, 5, call near 0x895358 ; VA=0067A69D
c3_at 0x9685, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067A6A2
c3_at 0x9687, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0067A6A4
c3_at 0x9689, 2, je short 0x67a6db ; VA=0067A6A6
c3_at 0x968b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067A6A8
c3_at 0x968d, 6, mov edx, dword [dword 0x5f4458] ; VA=0067A6AA
c3_at 0x9693, 5, call near 0x40470c ; VA=0067A6B0
c3_at 0x9698, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A6B5
c3_at 0x969a, 2, je short 0x67a6db ; VA=0067A6B7
c3_at 0x969c, 1, push ebx ; VA=0067A6B9
c3_at 0x969d, 3, push dword [byte ebp + 0xc] ; VA=0067A6BA
c3_at 0x96a0, 3, push dword [byte ebp + 0x10] ; VA=0067A6BD
c3_at 0x96a3, 3, push dword [byte ebp + 0x14] ; VA=0067A6C0
c3_at 0x96a6, 3, push dword [byte ebp + 0x18] ; VA=0067A6C3
c3_at 0x96a9, 3, lea eax, [byte ebp - 0x10] ; VA=0067A6C6
c3_at 0x96ac, 5, call near 0x4a21e8 ; VA=0067A6C9
c3_at 0x96b1, 3, lea edx, [byte ebp - 0x10] ; VA=0067A6CE
c3_at 0x96b4, 3, mov ecx, dword [byte ebp + 0x1c] ; VA=0067A6D1
c3_at 0x96b7, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067A6D4
c3_at 0x96b9, 5, call near 0x5f606c ; VA=0067A6D6
c3_at 0x96be, 1, pop esi ; VA=0067A6DB
c3_at 0x96bf, 1, pop ebx ; VA=0067A6DC
c3_at 0x96c0, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0067A6DD
c3_at 0x96c2, 1, pop ebp ; VA=0067A6DF
c3_at 0x96c3, 3, ret 0x1c ; VA=0067A6E0
opaque 0x96c6, 0x279ae3, 0x1
c3_at 0x96c7, 1, push ebp ; VA=0067A6E4
c3_at 0x96c8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067A6E5
c3_at 0x96ca, 1, push ebx ; VA=0067A6E7
c3_at 0x96cb, 5, call near 0x705944 ; VA=0067A6E8
c3_at 0x96d0, 3, mov edx, dword [byte ebp + 8] ; VA=0067A6ED
c3_at 0x96d3, 5, call near 0x7061c8 ; VA=0067A6F0
c3_at 0x96d8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067A6F5
c3_at 0x96da, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A6F7
c3_at 0x96dc, 2, je short 0x67a712 ; VA=0067A6F9
c3_at 0x96de, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A6FB
c3_at 0x96e0, 6, mov edx, dword [dword 0x5f4650] ; VA=0067A6FD
c3_at 0x96e6, 5, call near 0x40470c ; VA=0067A703
c3_at 0x96eb, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A708
c3_at 0x96ed, 2, je short 0x67a712 ; VA=0067A70A
c3_at 0x96ef, 6, mov ebx, dword [dword ebx + 0x268] ; VA=0067A70C
c3_at 0x96f5, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A712
c3_at 0x96f7, 2, je short 0x67a731 ; VA=0067A714
c3_at 0x96f9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A716
c3_at 0x96fb, 6, mov edx, dword [dword 0x5f4458] ; VA=0067A718
c3_at 0x9701, 5, call near 0x40470c ; VA=0067A71E
c3_at 0x9706, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A723
c3_at 0x9708, 2, je short 0x67a731 ; VA=0067A725
c3_at 0x970a, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067A727
c3_at 0x970d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A72A
c3_at 0x970f, 5, call near 0x5f6134 ; VA=0067A72C
c3_at 0x9714, 1, pop ebx ; VA=0067A731
c3_at 0x9715, 1, pop ebp ; VA=0067A732
c3_at 0x9716, 3, ret 8 ; VA=0067A733
opaque 0x9719, 0x279b36, 0x2
c3_at 0x971b, 1, push ebp ; VA=0067A738
c3_at 0x971c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067A739
c3_at 0x971e, 1, push ebx ; VA=0067A73B
c3_at 0x971f, 5, call near 0x705944 ; VA=0067A73C
c3_at 0x9724, 3, mov edx, dword [byte ebp + 8] ; VA=0067A741
c3_at 0x9727, 5, call near 0x7061c8 ; VA=0067A744
c3_at 0x972c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067A749
c3_at 0x972e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A74B
c3_at 0x9730, 2, je short 0x67a776 ; VA=0067A74D
c3_at 0x9732, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A74F
c3_at 0x9734, 6, mov edx, dword [dword 0x5f67ac] ; VA=0067A751
c3_at 0x973a, 5, call near 0x40470c ; VA=0067A757
c3_at 0x973f, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A75C
c3_at 0x9741, 2, je short 0x67a776 ; VA=0067A75E
c3_at 0x9743, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067A760
c3_at 0x9746, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A763
c3_at 0x9748, 5, call near 0x5f6a30 ; VA=0067A765
c3_at 0x974d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067A76A
c3_at 0x974f, 2, je short 0x67a778 ; VA=0067A76C
c3_at 0x9751, 3, mov edx, dword [byte ebp + 0x10] ; VA=0067A76E
c3_at 0x9754, 3, mov dword [byte eax + 0xc], edx ; VA=0067A771
c3_at 0x9757, 2, jmp short 0x67a778 ; VA=0067A774
c3_at 0x9759, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067A776
c3_at 0x975b, 1, pop ebx ; VA=0067A778
c3_at 0x975c, 1, pop ebp ; VA=0067A779
c3_at 0x975d, 3, ret 0xc ; VA=0067A77A
opaque 0x9760, 0x279b7d, 0x3
c3_at 0x9763, 1, push ebp ; VA=0067A780
c3_at 0x9764, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067A781
c3_at 0x9766, 1, push ebx ; VA=0067A783
c3_at 0x9767, 5, call near 0x705944 ; VA=0067A784
c3_at 0x976c, 3, mov edx, dword [byte ebp + 8] ; VA=0067A789
c3_at 0x976f, 5, call near 0x7061c8 ; VA=0067A78C
c3_at 0x9774, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067A791
c3_at 0x9776, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A793
c3_at 0x9778, 2, je short 0x67a7b2 ; VA=0067A795
c3_at 0x977a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A797
c3_at 0x977c, 6, mov edx, dword [dword 0x5f67ac] ; VA=0067A799
c3_at 0x9782, 5, call near 0x40470c ; VA=0067A79F
c3_at 0x9787, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A7A4
c3_at 0x9789, 2, je short 0x67a7b2 ; VA=0067A7A6
c3_at 0x978b, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067A7A8
c3_at 0x978e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A7AB
c3_at 0x9790, 5, call near 0x5f6ab0 ; VA=0067A7AD
c3_at 0x9795, 1, pop ebx ; VA=0067A7B2
c3_at 0x9796, 1, pop ebp ; VA=0067A7B3
c3_at 0x9797, 3, ret 8 ; VA=0067A7B4
opaque 0x979a, 0x279bb7, 0x1
c3_at 0x979b, 1, push ebp ; VA=0067A7B8
c3_at 0x979c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067A7B9
c3_at 0x979e, 1, push ebx ; VA=0067A7BB
c3_at 0x979f, 5, call near 0x705944 ; VA=0067A7BC
c3_at 0x97a4, 3, mov edx, dword [byte ebp + 8] ; VA=0067A7C1
c3_at 0x97a7, 5, call near 0x7061c8 ; VA=0067A7C4
c3_at 0x97ac, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067A7C9
c3_at 0x97ae, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A7CB
c3_at 0x97b0, 2, je short 0x67a7e9 ; VA=0067A7CD
c3_at 0x97b2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A7CF
c3_at 0x97b4, 6, mov edx, dword [dword 0x5f67ac] ; VA=0067A7D1
c3_at 0x97ba, 5, call near 0x40470c ; VA=0067A7D7
c3_at 0x97bf, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A7DC
c3_at 0x97c1, 2, je short 0x67a7e9 ; VA=0067A7DE
c3_at 0x97c3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A7E0
c3_at 0x97c5, 5, call near 0x5f6ae4 ; VA=0067A7E2
c3_at 0x97ca, 2, jmp short 0x67a7eb ; VA=0067A7E7
c3_at 0x97cc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067A7E9
c3_at 0x97ce, 1, pop ebx ; VA=0067A7EB
c3_at 0x97cf, 1, pop ebp ; VA=0067A7EC
c3_at 0x97d0, 3, ret 4 ; VA=0067A7ED
c3_at 0x97d3, 1, push ebp ; VA=0067A7F0
c3_at 0x97d4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067A7F1
c3_at 0x97d6, 1, push ebx ; VA=0067A7F3
c3_at 0x97d7, 5, call near 0x705944 ; VA=0067A7F4
c3_at 0x97dc, 3, mov edx, dword [byte ebp + 8] ; VA=0067A7F9
c3_at 0x97df, 5, call near 0x7061c8 ; VA=0067A7FC
c3_at 0x97e4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067A801
c3_at 0x97e6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A803
c3_at 0x97e8, 2, je short 0x67a822 ; VA=0067A805
c3_at 0x97ea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A807
c3_at 0x97ec, 6, mov edx, dword [dword 0x5f67ac] ; VA=0067A809
c3_at 0x97f2, 5, call near 0x40470c ; VA=0067A80F
c3_at 0x97f7, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A814
c3_at 0x97f9, 2, je short 0x67a822 ; VA=0067A816
c3_at 0x97fb, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067A818
c3_at 0x97fe, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A81B
c3_at 0x9800, 5, call near 0x5f6b10 ; VA=0067A81D
c3_at 0x9805, 1, pop ebx ; VA=0067A822
c3_at 0x9806, 1, pop ebp ; VA=0067A823
c3_at 0x9807, 3, ret 8 ; VA=0067A824
opaque 0x980a, 0x279c27, 0x1
c3_at 0x980b, 1, push ebp ; VA=0067A828
c3_at 0x980c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067A829
c3_at 0x980e, 1, push ebx ; VA=0067A82B
c3_at 0x980f, 1, push esi ; VA=0067A82C
c3_at 0x9810, 5, call near 0x705944 ; VA=0067A82D
c3_at 0x9815, 3, mov edx, dword [byte ebp + 8] ; VA=0067A832
c3_at 0x9818, 5, call near 0x7061c8 ; VA=0067A835
c3_at 0x981d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067A83A
c3_at 0x981f, 5, call near 0x705944 ; VA=0067A83C
c3_at 0x9824, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067A841
c3_at 0x9827, 5, call near 0x7061c8 ; VA=0067A844
c3_at 0x982c, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0067A849
c3_at 0x982e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A84B
c3_at 0x9830, 2, je short 0x67a87e ; VA=0067A84D
c3_at 0x9832, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A84F
c3_at 0x9834, 6, mov edx, dword [dword 0x5f67ac] ; VA=0067A851
c3_at 0x983a, 5, call near 0x40470c ; VA=0067A857
c3_at 0x983f, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A85C
c3_at 0x9841, 2, je short 0x67a87e ; VA=0067A85E
c3_at 0x9843, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0067A860
c3_at 0x9845, 2, je short 0x67a875 ; VA=0067A862
c3_at 0x9847, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067A864
c3_at 0x9849, 6, mov edx, dword [dword 0x5f659c] ; VA=0067A866
c3_at 0x984f, 5, call near 0x40470c ; VA=0067A86C
c3_at 0x9854, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A871
c3_at 0x9856, 2, je short 0x67a87e ; VA=0067A873
c3_at 0x9858, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0067A875
c3_at 0x985a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A877
c3_at 0x985c, 5, call near 0x5f6af0 ; VA=0067A879
c3_at 0x9861, 1, pop esi ; VA=0067A87E
c3_at 0x9862, 1, pop ebx ; VA=0067A87F
c3_at 0x9863, 1, pop ebp ; VA=0067A880
c3_at 0x9864, 3, ret 8 ; VA=0067A881
c3_at 0x9867, 1, push ebp ; VA=0067A884
c3_at 0x9868, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067A885
c3_at 0x986a, 1, push ebx ; VA=0067A887
c3_at 0x986b, 5, call near 0x705944 ; VA=0067A888
c3_at 0x9870, 3, mov edx, dword [byte ebp + 8] ; VA=0067A88D
c3_at 0x9873, 5, call near 0x7061c8 ; VA=0067A890
c3_at 0x9878, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067A895
c3_at 0x987a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A897
c3_at 0x987c, 2, je short 0x67a8b5 ; VA=0067A899
c3_at 0x987e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A89B
c3_at 0x9880, 6, mov edx, dword [dword 0x5f2f54] ; VA=0067A89D
c3_at 0x9886, 5, call near 0x40470c ; VA=0067A8A3
c3_at 0x988b, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A8A8
c3_at 0x988d, 2, je short 0x67a8b5 ; VA=0067A8AA
c3_at 0x988f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A8AC
c3_at 0x9891, 5, call near 0x5f3bf8 ; VA=0067A8AE
c3_at 0x9896, 2, jmp short 0x67a8d1 ; VA=0067A8B3
c3_at 0x9898, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A8B5
c3_at 0x989a, 2, je short 0x67a8d1 ; VA=0067A8B7
c3_at 0x989c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A8B9
c3_at 0x989e, 6, mov edx, dword [dword 0x5f2d94] ; VA=0067A8BB
c3_at 0x98a4, 5, call near 0x40470c ; VA=0067A8C1
c3_at 0x98a9, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A8C6
c3_at 0x98ab, 2, je short 0x67a8d1 ; VA=0067A8C8
c3_at 0x98ad, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A8CA
c3_at 0x98af, 5, call near 0x5f3178 ; VA=0067A8CC
c3_at 0x98b4, 1, pop ebx ; VA=0067A8D1
c3_at 0x98b5, 1, pop ebp ; VA=0067A8D2
c3_at 0x98b6, 3, ret 4 ; VA=0067A8D3
opaque 0x98b9, 0x279cd6, 0x2
c3_at 0x98bb, 1, push ebp ; VA=0067A8D8
c3_at 0x98bc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067A8D9
c3_at 0x98be, 1, push ebx ; VA=0067A8DB
c3_at 0x98bf, 5, call near 0x705944 ; VA=0067A8DC
c3_at 0x98c4, 3, mov edx, dword [byte ebp + 8] ; VA=0067A8E1
c3_at 0x98c7, 5, call near 0x7061c8 ; VA=0067A8E4
c3_at 0x98cc, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067A8E9
c3_at 0x98ce, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A8EB
c3_at 0x98d0, 2, je short 0x67a90b ; VA=0067A8ED
c3_at 0x98d2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A8EF
c3_at 0x98d4, 6, mov edx, dword [dword 0x5f2f54] ; VA=0067A8F1
c3_at 0x98da, 5, call near 0x40470c ; VA=0067A8F7
c3_at 0x98df, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A8FC
c3_at 0x98e1, 2, je short 0x67a90b ; VA=0067A8FE
c3_at 0x98e3, 3, mov al, byte [byte ebp + 0xc] ; VA=0067A900
c3_at 0x98e6, 6, mov byte [dword ebx + 0x1a4], al ; VA=0067A903
c3_at 0x98ec, 2, jmp short 0x67a929 ; VA=0067A909
c3_at 0x98ee, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A90B
c3_at 0x98f0, 2, je short 0x67a929 ; VA=0067A90D
c3_at 0x98f2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A90F
c3_at 0x98f4, 6, mov edx, dword [dword 0x5f2d94] ; VA=0067A911
c3_at 0x98fa, 5, call near 0x40470c ; VA=0067A917
c3_at 0x98ff, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A91C
c3_at 0x9901, 2, je short 0x67a929 ; VA=0067A91E
c3_at 0x9903, 3, mov al, byte [byte ebp + 0xc] ; VA=0067A920
c3_at 0x9906, 6, mov byte [dword ebx + 0x1ac], al ; VA=0067A923
c3_at 0x990c, 1, pop ebx ; VA=0067A929
c3_at 0x990d, 1, pop ebp ; VA=0067A92A
c3_at 0x990e, 3, ret 8 ; VA=0067A92B
opaque 0x9911, 0x279d2e, 0x2
c3_at 0x9913, 1, push ebp ; VA=0067A930
c3_at 0x9914, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067A931
c3_at 0x9916, 1, push ebx ; VA=0067A933
c3_at 0x9917, 5, call near 0x705944 ; VA=0067A934
c3_at 0x991c, 3, mov edx, dword [byte ebp + 8] ; VA=0067A939
c3_at 0x991f, 5, call near 0x7061c8 ; VA=0067A93C
c3_at 0x9924, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067A941
c3_at 0x9926, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A943
c3_at 0x9928, 2, je short 0x67a963 ; VA=0067A945
c3_at 0x992a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A947
c3_at 0x992c, 6, mov edx, dword [dword 0x5f2f54] ; VA=0067A949
c3_at 0x9932, 5, call near 0x40470c ; VA=0067A94F
c3_at 0x9937, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A954
c3_at 0x9939, 2, je short 0x67a963 ; VA=0067A956
c3_at 0x993b, 3, mov eax, dword [byte ebp + 0xc] ; VA=0067A958
c3_at 0x993e, 6, mov dword [dword ebx + 0x190], eax ; VA=0067A95B
c3_at 0x9944, 2, jmp short 0x67a981 ; VA=0067A961
c3_at 0x9946, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A963
c3_at 0x9948, 2, je short 0x67a981 ; VA=0067A965
c3_at 0x994a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A967
c3_at 0x994c, 6, mov edx, dword [dword 0x5f2d94] ; VA=0067A969
c3_at 0x9952, 5, call near 0x40470c ; VA=0067A96F
c3_at 0x9957, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A974
c3_at 0x9959, 2, je short 0x67a981 ; VA=0067A976
c3_at 0x995b, 3, mov eax, dword [byte ebp + 0xc] ; VA=0067A978
c3_at 0x995e, 6, mov dword [dword ebx + 0x198], eax ; VA=0067A97B
c3_at 0x9964, 1, pop ebx ; VA=0067A981
c3_at 0x9965, 1, pop ebp ; VA=0067A982
c3_at 0x9966, 3, ret 8 ; VA=0067A983
opaque 0x9969, 0x279d86, 0x2
c3_at 0x996b, 1, push ebp ; VA=0067A988
c3_at 0x996c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067A989
c3_at 0x996e, 1, push ebx ; VA=0067A98B
c3_at 0x996f, 5, call near 0x705944 ; VA=0067A98C
c3_at 0x9974, 3, mov edx, dword [byte ebp + 8] ; VA=0067A991
c3_at 0x9977, 5, call near 0x7061c8 ; VA=0067A994
c3_at 0x997c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067A999
c3_at 0x997e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A99B
c3_at 0x9980, 2, je short 0x67a9bb ; VA=0067A99D
c3_at 0x9982, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A99F
c3_at 0x9984, 6, mov edx, dword [dword 0x5f2f54] ; VA=0067A9A1
c3_at 0x998a, 5, call near 0x40470c ; VA=0067A9A7
c3_at 0x998f, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A9AC
c3_at 0x9991, 2, je short 0x67a9bb ; VA=0067A9AE
c3_at 0x9993, 3, mov eax, dword [byte ebp + 0xc] ; VA=0067A9B0
c3_at 0x9996, 6, mov dword [dword ebx + 0x18c], eax ; VA=0067A9B3
c3_at 0x999c, 2, jmp short 0x67a9d9 ; VA=0067A9B9
c3_at 0x999e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A9BB
c3_at 0x99a0, 2, je short 0x67a9d9 ; VA=0067A9BD
c3_at 0x99a2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A9BF
c3_at 0x99a4, 6, mov edx, dword [dword 0x5f2d94] ; VA=0067A9C1
c3_at 0x99aa, 5, call near 0x40470c ; VA=0067A9C7
c3_at 0x99af, 2, c3rr 0x84, al, al ; test al, al ; VA=0067A9CC
c3_at 0x99b1, 2, je short 0x67a9d9 ; VA=0067A9CE
c3_at 0x99b3, 3, mov eax, dword [byte ebp + 0xc] ; VA=0067A9D0
c3_at 0x99b6, 6, mov dword [dword ebx + 0x194], eax ; VA=0067A9D3
c3_at 0x99bc, 1, pop ebx ; VA=0067A9D9
c3_at 0x99bd, 1, pop ebp ; VA=0067A9DA
c3_at 0x99be, 3, ret 8 ; VA=0067A9DB
opaque 0x99c1, 0x279dde, 0x2
c3_at 0x99c3, 1, push ebp ; VA=0067A9E0
c3_at 0x99c4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067A9E1
c3_at 0x99c6, 1, push ebx ; VA=0067A9E3
c3_at 0x99c7, 5, call near 0x705944 ; VA=0067A9E4
c3_at 0x99cc, 3, mov edx, dword [byte ebp + 8] ; VA=0067A9E9
c3_at 0x99cf, 5, call near 0x7061c8 ; VA=0067A9EC
c3_at 0x99d4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067A9F1
c3_at 0x99d6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067A9F3
c3_at 0x99d8, 2, je short 0x67aa13 ; VA=0067A9F5
c3_at 0x99da, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067A9F7
c3_at 0x99dc, 6, mov edx, dword [dword 0x5f2f54] ; VA=0067A9F9
c3_at 0x99e2, 5, call near 0x40470c ; VA=0067A9FF
c3_at 0x99e7, 2, c3rr 0x84, al, al ; test al, al ; VA=0067AA04
c3_at 0x99e9, 2, je short 0x67aa13 ; VA=0067AA06
c3_at 0x99eb, 3, mov eax, dword [byte ebp + 0xc] ; VA=0067AA08
c3_at 0x99ee, 6, mov dword [dword ebx + 0x198], eax ; VA=0067AA0B
c3_at 0x99f4, 2, jmp short 0x67aa31 ; VA=0067AA11
c3_at 0x99f6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067AA13
c3_at 0x99f8, 2, je short 0x67aa31 ; VA=0067AA15
c3_at 0x99fa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AA17
c3_at 0x99fc, 6, mov edx, dword [dword 0x5f2d94] ; VA=0067AA19
c3_at 0x9a02, 5, call near 0x40470c ; VA=0067AA1F
c3_at 0x9a07, 2, c3rr 0x84, al, al ; test al, al ; VA=0067AA24
c3_at 0x9a09, 2, je short 0x67aa31 ; VA=0067AA26
c3_at 0x9a0b, 3, mov eax, dword [byte ebp + 0xc] ; VA=0067AA28
c3_at 0x9a0e, 6, mov dword [dword ebx + 0x1a0], eax ; VA=0067AA2B
c3_at 0x9a14, 1, pop ebx ; VA=0067AA31
c3_at 0x9a15, 1, pop ebp ; VA=0067AA32
c3_at 0x9a16, 3, ret 8 ; VA=0067AA33
opaque 0x9a19, 0x279e36, 0x2
c3_at 0x9a1b, 1, push ebp ; VA=0067AA38
c3_at 0x9a1c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067AA39
c3_at 0x9a1e, 1, push ebx ; VA=0067AA3B
c3_at 0x9a1f, 5, call near 0x705944 ; VA=0067AA3C
c3_at 0x9a24, 3, mov edx, dword [byte ebp + 8] ; VA=0067AA41
c3_at 0x9a27, 5, call near 0x7061c8 ; VA=0067AA44
c3_at 0x9a2c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067AA49
c3_at 0x9a2e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067AA4B
c3_at 0x9a30, 2, je short 0x67aa6b ; VA=0067AA4D
c3_at 0x9a32, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AA4F
c3_at 0x9a34, 6, mov edx, dword [dword 0x5f2f54] ; VA=0067AA51
c3_at 0x9a3a, 5, call near 0x40470c ; VA=0067AA57
c3_at 0x9a3f, 2, c3rr 0x84, al, al ; test al, al ; VA=0067AA5C
c3_at 0x9a41, 2, je short 0x67aa6b ; VA=0067AA5E
c3_at 0x9a43, 3, mov eax, dword [byte ebp + 0xc] ; VA=0067AA60
c3_at 0x9a46, 6, mov dword [dword ebx + 0x1a0], eax ; VA=0067AA63
c3_at 0x9a4c, 2, jmp short 0x67aa89 ; VA=0067AA69
c3_at 0x9a4e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067AA6B
c3_at 0x9a50, 2, je short 0x67aa89 ; VA=0067AA6D
c3_at 0x9a52, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AA6F
c3_at 0x9a54, 6, mov edx, dword [dword 0x5f2d94] ; VA=0067AA71
c3_at 0x9a5a, 5, call near 0x40470c ; VA=0067AA77
c3_at 0x9a5f, 2, c3rr 0x84, al, al ; test al, al ; VA=0067AA7C
c3_at 0x9a61, 2, je short 0x67aa89 ; VA=0067AA7E
c3_at 0x9a63, 3, mov eax, dword [byte ebp + 0xc] ; VA=0067AA80
c3_at 0x9a66, 6, mov dword [dword ebx + 0x1a8], eax ; VA=0067AA83
c3_at 0x9a6c, 1, pop ebx ; VA=0067AA89
c3_at 0x9a6d, 1, pop ebp ; VA=0067AA8A
c3_at 0x9a6e, 3, ret 8 ; VA=0067AA8B
opaque 0x9a71, 0x279e8e, 0x2
c3_at 0x9a73, 1, push ebp ; VA=0067AA90
c3_at 0x9a74, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067AA91
c3_at 0x9a76, 1, push ebx ; VA=0067AA93
c3_at 0x9a77, 5, call near 0x705944 ; VA=0067AA94
c3_at 0x9a7c, 3, mov edx, dword [byte ebp + 8] ; VA=0067AA99
c3_at 0x9a7f, 5, call near 0x7061c8 ; VA=0067AA9C
c3_at 0x9a84, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067AAA1
c3_at 0x9a86, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067AAA3
c3_at 0x9a88, 2, je short 0x67aac3 ; VA=0067AAA5
c3_at 0x9a8a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AAA7
c3_at 0x9a8c, 6, mov edx, dword [dword 0x5f2f54] ; VA=0067AAA9
c3_at 0x9a92, 5, call near 0x40470c ; VA=0067AAAF
c3_at 0x9a97, 2, c3rr 0x84, al, al ; test al, al ; VA=0067AAB4
c3_at 0x9a99, 2, je short 0x67aac3 ; VA=0067AAB6
c3_at 0x9a9b, 3, mov eax, dword [byte ebp + 0xc] ; VA=0067AAB8
c3_at 0x9a9e, 6, mov dword [dword ebx + 0x19c], eax ; VA=0067AABB
c3_at 0x9aa4, 2, jmp short 0x67aae1 ; VA=0067AAC1
c3_at 0x9aa6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067AAC3
c3_at 0x9aa8, 2, je short 0x67aae1 ; VA=0067AAC5
c3_at 0x9aaa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AAC7
c3_at 0x9aac, 6, mov edx, dword [dword 0x5f2d94] ; VA=0067AAC9
c3_at 0x9ab2, 5, call near 0x40470c ; VA=0067AACF
c3_at 0x9ab7, 2, c3rr 0x84, al, al ; test al, al ; VA=0067AAD4
c3_at 0x9ab9, 2, je short 0x67aae1 ; VA=0067AAD6
c3_at 0x9abb, 3, mov eax, dword [byte ebp + 0xc] ; VA=0067AAD8
c3_at 0x9abe, 6, mov dword [dword ebx + 0x1a4], eax ; VA=0067AADB
c3_at 0x9ac4, 1, pop ebx ; VA=0067AAE1
c3_at 0x9ac5, 1, pop ebp ; VA=0067AAE2
c3_at 0x9ac6, 3, ret 8 ; VA=0067AAE3
opaque 0x9ac9, 0x279ee6, 0x2
c3_at 0x9acb, 1, push ebp ; VA=0067AAE8
c3_at 0x9acc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067AAE9
c3_at 0x9ace, 1, push ebx ; VA=0067AAEB
c3_at 0x9acf, 5, call near 0x705944 ; VA=0067AAEC
c3_at 0x9ad4, 3, mov edx, dword [byte ebp + 8] ; VA=0067AAF1
c3_at 0x9ad7, 5, call near 0x7061c8 ; VA=0067AAF4
c3_at 0x9adc, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067AAF9
c3_at 0x9ade, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067AAFB
c3_at 0x9ae0, 2, je short 0x67ab1b ; VA=0067AAFD
c3_at 0x9ae2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AAFF
c3_at 0x9ae4, 6, mov edx, dword [dword 0x5f2f54] ; VA=0067AB01
c3_at 0x9aea, 5, call near 0x40470c ; VA=0067AB07
c3_at 0x9aef, 2, c3rr 0x84, al, al ; test al, al ; VA=0067AB0C
c3_at 0x9af1, 2, je short 0x67ab1b ; VA=0067AB0E
c3_at 0x9af3, 3, mov eax, dword [byte ebp + 0xc] ; VA=0067AB10
c3_at 0x9af6, 6, mov dword [dword ebx + 0x1ac], eax ; VA=0067AB13
c3_at 0x9afc, 2, jmp short 0x67ab39 ; VA=0067AB19
c3_at 0x9afe, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067AB1B
c3_at 0x9b00, 2, je short 0x67ab39 ; VA=0067AB1D
c3_at 0x9b02, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AB1F
c3_at 0x9b04, 6, mov edx, dword [dword 0x5f2d94] ; VA=0067AB21
c3_at 0x9b0a, 5, call near 0x40470c ; VA=0067AB27
c3_at 0x9b0f, 2, c3rr 0x84, al, al ; test al, al ; VA=0067AB2C
c3_at 0x9b11, 2, je short 0x67ab39 ; VA=0067AB2E
c3_at 0x9b13, 3, mov eax, dword [byte ebp + 0xc] ; VA=0067AB30
c3_at 0x9b16, 6, mov dword [dword ebx + 0x1b4], eax ; VA=0067AB33
c3_at 0x9b1c, 1, pop ebx ; VA=0067AB39
c3_at 0x9b1d, 1, pop ebp ; VA=0067AB3A
c3_at 0x9b1e, 3, ret 8 ; VA=0067AB3B
opaque 0x9b21, 0x279f3e, 0x2
c3_at 0x9b23, 1, push ebp ; VA=0067AB40
c3_at 0x9b24, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067AB41
c3_at 0x9b26, 1, push ebx ; VA=0067AB43
c3_at 0x9b27, 5, call near 0x705944 ; VA=0067AB44
c3_at 0x9b2c, 3, mov edx, dword [byte ebp + 8] ; VA=0067AB49
c3_at 0x9b2f, 5, call near 0x7061c8 ; VA=0067AB4C
c3_at 0x9b34, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067AB51
c3_at 0x9b36, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067AB53
c3_at 0x9b38, 2, je short 0x67ab73 ; VA=0067AB55
c3_at 0x9b3a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AB57
c3_at 0x9b3c, 6, mov edx, dword [dword 0x5f2f54] ; VA=0067AB59
c3_at 0x9b42, 5, call near 0x40470c ; VA=0067AB5F
c3_at 0x9b47, 2, c3rr 0x84, al, al ; test al, al ; VA=0067AB64
c3_at 0x9b49, 2, je short 0x67ab73 ; VA=0067AB66
c3_at 0x9b4b, 3, mov eax, dword [byte ebp + 0xc] ; VA=0067AB68
c3_at 0x9b4e, 6, mov dword [dword ebx + 0x1a8], eax ; VA=0067AB6B
c3_at 0x9b54, 2, jmp short 0x67ab91 ; VA=0067AB71
c3_at 0x9b56, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067AB73
c3_at 0x9b58, 2, je short 0x67ab91 ; VA=0067AB75
c3_at 0x9b5a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AB77
c3_at 0x9b5c, 6, mov edx, dword [dword 0x5f2d94] ; VA=0067AB79
c3_at 0x9b62, 5, call near 0x40470c ; VA=0067AB7F
c3_at 0x9b67, 2, c3rr 0x84, al, al ; test al, al ; VA=0067AB84
c3_at 0x9b69, 2, je short 0x67ab91 ; VA=0067AB86
c3_at 0x9b6b, 3, mov eax, dword [byte ebp + 0xc] ; VA=0067AB88
c3_at 0x9b6e, 6, mov dword [dword ebx + 0x1b0], eax ; VA=0067AB8B
c3_at 0x9b74, 1, pop ebx ; VA=0067AB91
c3_at 0x9b75, 1, pop ebp ; VA=0067AB92
c3_at 0x9b76, 3, ret 8 ; VA=0067AB93
opaque 0x9b79, 0x279f96, 0x2
c3_at 0x9b7b, 1, push ebp ; VA=0067AB98
c3_at 0x9b7c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067AB99
c3_at 0x9b7e, 1, push ebx ; VA=0067AB9B
c3_at 0x9b7f, 5, call near 0x705944 ; VA=0067AB9C
c3_at 0x9b84, 3, mov edx, dword [byte ebp + 8] ; VA=0067ABA1
c3_at 0x9b87, 5, call near 0x7061c8 ; VA=0067ABA4
c3_at 0x9b8c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067ABA9
c3_at 0x9b8e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067ABAB
c3_at 0x9b90, 2, je short 0x67abcb ; VA=0067ABAD
c3_at 0x9b92, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067ABAF
c3_at 0x9b94, 6, mov edx, dword [dword 0x5f2f54] ; VA=0067ABB1
c3_at 0x9b9a, 5, call near 0x40470c ; VA=0067ABB7
c3_at 0x9b9f, 2, c3rr 0x84, al, al ; test al, al ; VA=0067ABBC
c3_at 0x9ba1, 2, je short 0x67abcb ; VA=0067ABBE
c3_at 0x9ba3, 3, mov al, byte [byte ebp + 0xc] ; VA=0067ABC0
c3_at 0x9ba6, 6, mov byte [dword ebx + 0x188], al ; VA=0067ABC3
c3_at 0x9bac, 2, jmp short 0x67abe9 ; VA=0067ABC9
c3_at 0x9bae, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067ABCB
c3_at 0x9bb0, 2, je short 0x67abe9 ; VA=0067ABCD
c3_at 0x9bb2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067ABCF
c3_at 0x9bb4, 6, mov edx, dword [dword 0x5f2d94] ; VA=0067ABD1
c3_at 0x9bba, 5, call near 0x40470c ; VA=0067ABD7
c3_at 0x9bbf, 2, c3rr 0x84, al, al ; test al, al ; VA=0067ABDC
c3_at 0x9bc1, 2, je short 0x67abe9 ; VA=0067ABDE
c3_at 0x9bc3, 3, mov al, byte [byte ebp + 0xc] ; VA=0067ABE0
c3_at 0x9bc6, 6, mov byte [dword ebx + 0x191], al ; VA=0067ABE3
c3_at 0x9bcc, 1, pop ebx ; VA=0067ABE9
c3_at 0x9bcd, 1, pop ebp ; VA=0067ABEA
c3_at 0x9bce, 3, ret 8 ; VA=0067ABEB
opaque 0x9bd1, 0x279fee, 0x2
c3_at 0x9bd3, 1, push ebp ; VA=0067ABF0
c3_at 0x9bd4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067ABF1
c3_at 0x9bd6, 1, push ebx ; VA=0067ABF3
c3_at 0x9bd7, 5, call near 0x705944 ; VA=0067ABF4
c3_at 0x9bdc, 3, mov edx, dword [byte ebp + 8] ; VA=0067ABF9
c3_at 0x9bdf, 5, call near 0x7061c8 ; VA=0067ABFC
c3_at 0x9be4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067AC01
c3_at 0x9be6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067AC03
c3_at 0x9be8, 2, je short 0x67ac23 ; VA=0067AC05
c3_at 0x9bea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AC07
c3_at 0x9bec, 6, mov edx, dword [dword 0x5f2f54] ; VA=0067AC09
c3_at 0x9bf2, 5, call near 0x40470c ; VA=0067AC0F
c3_at 0x9bf7, 2, c3rr 0x84, al, al ; test al, al ; VA=0067AC14
c3_at 0x9bf9, 2, je short 0x67ac23 ; VA=0067AC16
c3_at 0x9bfb, 3, mov eax, dword [byte ebp + 0xc] ; VA=0067AC18
c3_at 0x9bfe, 6, mov dword [dword ebx + 0x194], eax ; VA=0067AC1B
c3_at 0x9c04, 2, jmp short 0x67ac41 ; VA=0067AC21
c3_at 0x9c06, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067AC23
c3_at 0x9c08, 2, je short 0x67ac41 ; VA=0067AC25
c3_at 0x9c0a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AC27
c3_at 0x9c0c, 6, mov edx, dword [dword 0x5f2d94] ; VA=0067AC29
c3_at 0x9c12, 5, call near 0x40470c ; VA=0067AC2F
c3_at 0x9c17, 2, c3rr 0x84, al, al ; test al, al ; VA=0067AC34
c3_at 0x9c19, 2, je short 0x67ac41 ; VA=0067AC36
c3_at 0x9c1b, 3, mov eax, dword [byte ebp + 0xc] ; VA=0067AC38
c3_at 0x9c1e, 6, mov dword [dword ebx + 0x19c], eax ; VA=0067AC3B
c3_at 0x9c24, 1, pop ebx ; VA=0067AC41
c3_at 0x9c25, 1, pop ebp ; VA=0067AC42
c3_at 0x9c26, 3, ret 8 ; VA=0067AC43
opaque 0x9c29, 0x27a046, 0x2
c3_at 0x9c2b, 1, push ebp ; VA=0067AC48
c3_at 0x9c2c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067AC49
c3_at 0x9c2e, 1, push ebx ; VA=0067AC4B
c3_at 0x9c2f, 5, call near 0x705944 ; VA=0067AC4C
c3_at 0x9c34, 3, mov edx, dword [byte ebp + 8] ; VA=0067AC51
c3_at 0x9c37, 5, call near 0x7061c8 ; VA=0067AC54
c3_at 0x9c3c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067AC59
c3_at 0x9c3e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067AC5B
c3_at 0x9c40, 2, je short 0x67ac88 ; VA=0067AC5D
c3_at 0x9c42, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AC5F
c3_at 0x9c44, 6, mov edx, dword [dword 0x5f2f54] ; VA=0067AC61
c3_at 0x9c4a, 5, call near 0x40470c ; VA=0067AC67
c3_at 0x9c4f, 2, c3rr 0x84, al, al ; test al, al ; VA=0067AC6C
c3_at 0x9c51, 2, je short 0x67ac88 ; VA=0067AC6E
c3_at 0x9c53, 5, call near 0x705944 ; VA=0067AC70
c3_at 0x9c58, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067AC75
c3_at 0x9c5b, 5, call near 0x7060d8 ; VA=0067AC78
c3_at 0x9c60, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=0067AC7D
c3_at 0x9c62, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AC7F
c3_at 0x9c64, 5, call near 0x5f3b58 ; VA=0067AC81
c3_at 0x9c69, 2, jmp short 0x67ac8a ; VA=0067AC86
c3_at 0x9c6b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067AC88
c3_at 0x9c6d, 1, pop ebx ; VA=0067AC8A
c3_at 0x9c6e, 1, pop ebp ; VA=0067AC8B
c3_at 0x9c6f, 3, ret 8 ; VA=0067AC8C
opaque 0x9c72, 0x27a08f, 0x1
c3_at 0x9c73, 1, push ebp ; VA=0067AC90
c3_at 0x9c74, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067AC91
c3_at 0x9c76, 1, push ebx ; VA=0067AC93
c3_at 0x9c77, 5, call near 0x705944 ; VA=0067AC94
c3_at 0x9c7c, 3, mov edx, dword [byte ebp + 8] ; VA=0067AC99
c3_at 0x9c7f, 5, call near 0x7061c8 ; VA=0067AC9C
c3_at 0x9c84, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067ACA1
c3_at 0x9c86, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067ACA3
c3_at 0x9c88, 2, je short 0x67acd0 ; VA=0067ACA5
c3_at 0x9c8a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067ACA7
c3_at 0x9c8c, 6, mov edx, dword [dword 0x5f2f54] ; VA=0067ACA9
c3_at 0x9c92, 5, call near 0x40470c ; VA=0067ACAF
c3_at 0x9c97, 2, c3rr 0x84, al, al ; test al, al ; VA=0067ACB4
c3_at 0x9c99, 2, je short 0x67acd0 ; VA=0067ACB6
c3_at 0x9c9b, 5, call near 0x705944 ; VA=0067ACB8
c3_at 0x9ca0, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067ACBD
c3_at 0x9ca3, 5, call near 0x7060d8 ; VA=0067ACC0
c3_at 0x9ca8, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=0067ACC5
c3_at 0x9caa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067ACC7
c3_at 0x9cac, 5, call near 0x5f391c ; VA=0067ACC9
c3_at 0x9cb1, 2, jmp short 0x67acd2 ; VA=0067ACCE
c3_at 0x9cb3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067ACD0
c3_at 0x9cb5, 1, pop ebx ; VA=0067ACD2
c3_at 0x9cb6, 1, pop ebp ; VA=0067ACD3
c3_at 0x9cb7, 3, ret 8 ; VA=0067ACD4
opaque 0x9cba, 0x27a0d7, 0x1
c3_at 0x9cbb, 1, push ebp ; VA=0067ACD8
c3_at 0x9cbc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067ACD9
c3_at 0x9cbe, 1, push ebx ; VA=0067ACDB
c3_at 0x9cbf, 5, call near 0x705944 ; VA=0067ACDC
c3_at 0x9cc4, 3, mov edx, dword [byte ebp + 8] ; VA=0067ACE1
c3_at 0x9cc7, 5, call near 0x7061c8 ; VA=0067ACE4
c3_at 0x9ccc, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067ACE9
c3_at 0x9cce, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067ACEB
c3_at 0x9cd0, 2, je short 0x67ad16 ; VA=0067ACED
c3_at 0x9cd2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067ACEF
c3_at 0x9cd4, 6, mov edx, dword [dword 0x5f2f54] ; VA=0067ACF1
c3_at 0x9cda, 5, call near 0x40470c ; VA=0067ACF7
c3_at 0x9cdf, 2, c3rr 0x84, al, al ; test al, al ; VA=0067ACFC
c3_at 0x9ce1, 2, je short 0x67ad16 ; VA=0067ACFE
c3_at 0x9ce3, 5, call near 0x705944 ; VA=0067AD00
c3_at 0x9ce8, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067AD05
c3_at 0x9ceb, 5, call near 0x7060d8 ; VA=0067AD08
c3_at 0x9cf0, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=0067AD0D
c3_at 0x9cf2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AD0F
c3_at 0x9cf4, 5, call near 0x5f3a94 ; VA=0067AD11
c3_at 0x9cf9, 1, pop ebx ; VA=0067AD16
c3_at 0x9cfa, 1, pop ebp ; VA=0067AD17
c3_at 0x9cfb, 3, ret 8 ; VA=0067AD18
opaque 0x9cfe, 0x27a11b, 0x1
c3_at 0x9cff, 1, push ebp ; VA=0067AD1C
c3_at 0x9d00, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067AD1D
c3_at 0x9d02, 1, push ebx ; VA=0067AD1F
c3_at 0x9d03, 5, call near 0x705944 ; VA=0067AD20
c3_at 0x9d08, 3, mov edx, dword [byte ebp + 8] ; VA=0067AD25
c3_at 0x9d0b, 5, call near 0x7061c8 ; VA=0067AD28
c3_at 0x9d10, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067AD2D
c3_at 0x9d12, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067AD2F
c3_at 0x9d14, 2, je short 0x67ad5a ; VA=0067AD31
c3_at 0x9d16, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AD33
c3_at 0x9d18, 6, mov edx, dword [dword 0x5f2f54] ; VA=0067AD35
c3_at 0x9d1e, 5, call near 0x40470c ; VA=0067AD3B
c3_at 0x9d23, 2, c3rr 0x84, al, al ; test al, al ; VA=0067AD40
c3_at 0x9d25, 2, je short 0x67ad5a ; VA=0067AD42
c3_at 0x9d27, 5, call near 0x705944 ; VA=0067AD44
c3_at 0x9d2c, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067AD49
c3_at 0x9d2f, 5, call near 0x706180 ; VA=0067AD4C
c3_at 0x9d34, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=0067AD51
c3_at 0x9d36, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AD53
c3_at 0x9d38, 5, call near 0x5f3aac ; VA=0067AD55
c3_at 0x9d3d, 1, pop ebx ; VA=0067AD5A
c3_at 0x9d3e, 1, pop ebp ; VA=0067AD5B
c3_at 0x9d3f, 3, ret 8 ; VA=0067AD5C
opaque 0x9d42, 0x27a15f, 0x1
c3_at 0x9d43, 1, push ebp ; VA=0067AD60
c3_at 0x9d44, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067AD61
c3_at 0x9d46, 1, push ebx ; VA=0067AD63
c3_at 0x9d47, 5, call near 0x705944 ; VA=0067AD64
c3_at 0x9d4c, 3, mov edx, dword [byte ebp + 8] ; VA=0067AD69
c3_at 0x9d4f, 5, call near 0x7061c8 ; VA=0067AD6C
c3_at 0x9d54, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067AD71
c3_at 0x9d56, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067AD73
c3_at 0x9d58, 2, je short 0x67ad8f ; VA=0067AD75
c3_at 0x9d5a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AD77
c3_at 0x9d5c, 6, mov edx, dword [dword 0x5f2f54] ; VA=0067AD79
c3_at 0x9d62, 5, call near 0x40470c ; VA=0067AD7F
c3_at 0x9d67, 2, c3rr 0x84, al, al ; test al, al ; VA=0067AD84
c3_at 0x9d69, 2, je short 0x67ad8f ; VA=0067AD86
c3_at 0x9d6b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AD88
c3_at 0x9d6d, 2, mov edx, dword [eax] ; VA=0067AD8A
c3_at 0x9d6f, 3, call dword [byte edx + 0x78] ; VA=0067AD8C
c3_at 0x9d72, 1, pop ebx ; VA=0067AD8F
c3_at 0x9d73, 1, pop ebp ; VA=0067AD90
c3_at 0x9d74, 3, ret 4 ; VA=0067AD91
c3_at 0x9d77, 1, push ebp ; VA=0067AD94
c3_at 0x9d78, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067AD95
c3_at 0x9d7a, 1, push ebx ; VA=0067AD97
c3_at 0x9d7b, 5, call near 0x705944 ; VA=0067AD98
c3_at 0x9d80, 3, mov edx, dword [byte ebp + 8] ; VA=0067AD9D
c3_at 0x9d83, 5, call near 0x7061c8 ; VA=0067ADA0
c3_at 0x9d88, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067ADA5
c3_at 0x9d8a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067ADA7
c3_at 0x9d8c, 2, je short 0x67adc8 ; VA=0067ADA9
c3_at 0x9d8e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067ADAB
c3_at 0x9d90, 6, mov edx, dword [dword 0x5f2f54] ; VA=0067ADAD
c3_at 0x9d96, 5, call near 0x40470c ; VA=0067ADB3
c3_at 0x9d9b, 2, c3rr 0x84, al, al ; test al, al ; VA=0067ADB8
c3_at 0x9d9d, 2, je short 0x67adc8 ; VA=0067ADBA
c3_at 0x9d9f, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067ADBC
c3_at 0x9da2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067ADBF
c3_at 0x9da4, 5, call near 0x5f3ba8 ; VA=0067ADC1
c3_at 0x9da9, 2, jmp short 0x67adca ; VA=0067ADC6
c3_at 0x9dab, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067ADC8
c3_at 0x9dad, 1, pop ebx ; VA=0067ADCA
c3_at 0x9dae, 1, pop ebp ; VA=0067ADCB
c3_at 0x9daf, 3, ret 8 ; VA=0067ADCC
opaque 0x9db2, 0x27a1cf, 0x1
c3_at 0x9db3, 1, push ebp ; VA=0067ADD0
c3_at 0x9db4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067ADD1
c3_at 0x9db6, 1, push ebx ; VA=0067ADD3
c3_at 0x9db7, 1, push esi ; VA=0067ADD4
c3_at 0x9db8, 5, call near 0x705944 ; VA=0067ADD5
c3_at 0x9dbd, 3, mov edx, dword [byte ebp + 8] ; VA=0067ADDA
c3_at 0x9dc0, 5, call near 0x7061c8 ; VA=0067ADDD
c3_at 0x9dc5, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067ADE2
c3_at 0x9dc7, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067ADE4
c3_at 0x9dc9, 2, je short 0x67ae05 ; VA=0067ADE6
c3_at 0x9dcb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067ADE8
c3_at 0x9dcd, 6, mov edx, dword [dword 0x5f2f54] ; VA=0067ADEA
c3_at 0x9dd3, 5, call near 0x40470c ; VA=0067ADF0
c3_at 0x9dd8, 2, c3rr 0x84, al, al ; test al, al ; VA=0067ADF5
c3_at 0x9dda, 2, je short 0x67ae05 ; VA=0067ADF7
c3_at 0x9ddc, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067ADF9
c3_at 0x9ddf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067ADFC
c3_at 0x9de1, 5, call near 0x5f39d8 ; VA=0067ADFE
c3_at 0x9de6, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0067AE03
c3_at 0x9de8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067AE05
c3_at 0x9dea, 1, pop esi ; VA=0067AE07
c3_at 0x9deb, 1, pop ebx ; VA=0067AE08
c3_at 0x9dec, 1, pop ebp ; VA=0067AE09
c3_at 0x9ded, 3, ret 8 ; VA=0067AE0A
opaque 0x9df0, 0x27a20d, 0x3
c3_at 0x9df3, 1, push ebp ; VA=0067AE10
c3_at 0x9df4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067AE11
c3_at 0x9df6, 1, push ebx ; VA=0067AE13
c3_at 0x9df7, 5, call near 0x705944 ; VA=0067AE14
c3_at 0x9dfc, 3, mov edx, dword [byte ebp + 8] ; VA=0067AE19
c3_at 0x9dff, 5, call near 0x7061c8 ; VA=0067AE1C
c3_at 0x9e04, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067AE21
c3_at 0x9e06, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067AE23
c3_at 0x9e08, 2, je short 0x67ae42 ; VA=0067AE25
c3_at 0x9e0a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AE27
c3_at 0x9e0c, 6, mov edx, dword [dword 0x5f2f54] ; VA=0067AE29
c3_at 0x9e12, 5, call near 0x40470c ; VA=0067AE2F
c3_at 0x9e17, 2, c3rr 0x84, al, al ; test al, al ; VA=0067AE34
c3_at 0x9e19, 2, je short 0x67ae42 ; VA=0067AE36
c3_at 0x9e1b, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067AE38
c3_at 0x9e1e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AE3B
c3_at 0x9e20, 5, call near 0x5f3b40 ; VA=0067AE3D
c3_at 0x9e25, 1, pop ebx ; VA=0067AE42
c3_at 0x9e26, 1, pop ebp ; VA=0067AE43
c3_at 0x9e27, 3, ret 8 ; VA=0067AE44
opaque 0x9e2a, 0x27a247, 0x1
c3_at 0x9e2b, 1, push ebp ; VA=0067AE48
c3_at 0x9e2c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067AE49
c3_at 0x9e2e, 1, push ebx ; VA=0067AE4B
c3_at 0x9e2f, 5, call near 0x705944 ; VA=0067AE4C
c3_at 0x9e34, 3, mov edx, dword [byte ebp + 8] ; VA=0067AE51
c3_at 0x9e37, 5, call near 0x7061c8 ; VA=0067AE54
c3_at 0x9e3c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067AE59
c3_at 0x9e3e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067AE5B
c3_at 0x9e40, 2, je short 0x67ae79 ; VA=0067AE5D
c3_at 0x9e42, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AE5F
c3_at 0x9e44, 6, mov edx, dword [dword 0x5f2d94] ; VA=0067AE61
c3_at 0x9e4a, 5, call near 0x40470c ; VA=0067AE67
c3_at 0x9e4f, 2, c3rr 0x84, al, al ; test al, al ; VA=0067AE6C
c3_at 0x9e51, 2, je short 0x67ae79 ; VA=0067AE6E
c3_at 0x9e53, 3, mov al, byte [byte ebp + 0xc] ; VA=0067AE70
c3_at 0x9e56, 6, mov byte [dword ebx + 0x1b8], al ; VA=0067AE73
c3_at 0x9e5c, 1, pop ebx ; VA=0067AE79
c3_at 0x9e5d, 1, pop ebp ; VA=0067AE7A
c3_at 0x9e5e, 3, ret 8 ; VA=0067AE7B
opaque 0x9e61, 0x27a27e, 0x2
c3_at 0x9e63, 1, push ebp ; VA=0067AE80
c3_at 0x9e64, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067AE81
c3_at 0x9e66, 1, push ebx ; VA=0067AE83
c3_at 0x9e67, 5, call near 0x705944 ; VA=0067AE84
c3_at 0x9e6c, 3, mov edx, dword [byte ebp + 8] ; VA=0067AE89
c3_at 0x9e6f, 5, call near 0x7061c8 ; VA=0067AE8C
c3_at 0x9e74, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067AE91
c3_at 0x9e76, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067AE93
c3_at 0x9e78, 2, je short 0x67aeaf ; VA=0067AE95
c3_at 0x9e7a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AE97
c3_at 0x9e7c, 6, mov edx, dword [dword 0x5f2f54] ; VA=0067AE99
c3_at 0x9e82, 5, call near 0x40470c ; VA=0067AE9F
c3_at 0x9e87, 2, c3rr 0x84, al, al ; test al, al ; VA=0067AEA4
c3_at 0x9e89, 2, je short 0x67aeaf ; VA=0067AEA6
c3_at 0x9e8b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AEA8
c3_at 0x9e8d, 5, call near 0x5f3d64 ; VA=0067AEAA
c3_at 0x9e92, 1, pop ebx ; VA=0067AEAF
c3_at 0x9e93, 1, pop ebp ; VA=0067AEB0
c3_at 0x9e94, 3, ret 4 ; VA=0067AEB1
c3_at 0x9e97, 1, push ebp ; VA=0067AEB4
c3_at 0x9e98, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067AEB5
c3_at 0x9e9a, 1, push ebx ; VA=0067AEB7
c3_at 0x9e9b, 5, call near 0x705944 ; VA=0067AEB8
c3_at 0x9ea0, 3, mov edx, dword [byte ebp + 8] ; VA=0067AEBD
c3_at 0x9ea3, 5, call near 0x7061c8 ; VA=0067AEC0
c3_at 0x9ea8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067AEC5
c3_at 0x9eaa, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067AEC7
c3_at 0x9eac, 2, je short 0x67aeed ; VA=0067AEC9
c3_at 0x9eae, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AECB
c3_at 0x9eb0, 6, mov edx, dword [dword 0x5f2f54] ; VA=0067AECD
c3_at 0x9eb6, 5, call near 0x40470c ; VA=0067AED3
c3_at 0x9ebb, 2, c3rr 0x84, al, al ; test al, al ; VA=0067AED8
c3_at 0x9ebd, 2, je short 0x67aeed ; VA=0067AEDA
c3_at 0x9ebf, 3, mov eax, dword [byte ebp + 0x14] ; VA=0067AEDC
c3_at 0x9ec2, 1, push eax ; VA=0067AEDF
c3_at 0x9ec3, 3, mov ecx, dword [byte ebp + 0x10] ; VA=0067AEE0
c3_at 0x9ec6, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067AEE3
c3_at 0x9ec9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AEE6
c3_at 0x9ecb, 5, call near 0x5f3c54 ; VA=0067AEE8
c3_at 0x9ed0, 1, pop ebx ; VA=0067AEED
c3_at 0x9ed1, 1, pop ebp ; VA=0067AEEE
c3_at 0x9ed2, 3, ret 0x10 ; VA=0067AEEF
opaque 0x9ed5, 0x27a2f2, 0x2
c3_at 0x9ed7, 1, push ebp ; VA=0067AEF4
c3_at 0x9ed8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067AEF5
c3_at 0x9eda, 1, push ebx ; VA=0067AEF7
c3_at 0x9edb, 5, call near 0x705944 ; VA=0067AEF8
c3_at 0x9ee0, 3, mov edx, dword [byte ebp + 8] ; VA=0067AEFD
c3_at 0x9ee3, 5, call near 0x7061c8 ; VA=0067AF00
c3_at 0x9ee8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067AF05
c3_at 0x9eea, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067AF07
c3_at 0x9eec, 2, je short 0x67af2d ; VA=0067AF09
c3_at 0x9eee, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AF0B
c3_at 0x9ef0, 6, mov edx, dword [dword 0x5f2f54] ; VA=0067AF0D
c3_at 0x9ef6, 5, call near 0x40470c ; VA=0067AF13
c3_at 0x9efb, 2, c3rr 0x84, al, al ; test al, al ; VA=0067AF18
c3_at 0x9efd, 2, je short 0x67af2d ; VA=0067AF1A
c3_at 0x9eff, 3, mov eax, dword [byte ebp + 0x14] ; VA=0067AF1C
c3_at 0x9f02, 1, push eax ; VA=0067AF1F
c3_at 0x9f03, 3, mov ecx, dword [byte ebp + 0x10] ; VA=0067AF20
c3_at 0x9f06, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067AF23
c3_at 0x9f09, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AF26
c3_at 0x9f0b, 5, call near 0x5f3d20 ; VA=0067AF28
c3_at 0x9f10, 1, pop ebx ; VA=0067AF2D
c3_at 0x9f11, 1, pop ebp ; VA=0067AF2E
c3_at 0x9f12, 3, ret 0x10 ; VA=0067AF2F
opaque 0x9f15, 0x27a332, 0x2
c3_at 0x9f17, 1, push ebp ; VA=0067AF34
c3_at 0x9f18, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067AF35
c3_at 0x9f1a, 1, push ebx ; VA=0067AF37
c3_at 0x9f1b, 5, call near 0x705944 ; VA=0067AF38
c3_at 0x9f20, 3, mov edx, dword [byte ebp + 8] ; VA=0067AF3D
c3_at 0x9f23, 5, call near 0x7061c8 ; VA=0067AF40
c3_at 0x9f28, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067AF45
c3_at 0x9f2a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067AF47
c3_at 0x9f2c, 2, je short 0x67af6d ; VA=0067AF49
c3_at 0x9f2e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AF4B
c3_at 0x9f30, 6, mov edx, dword [dword 0x5f2f54] ; VA=0067AF4D
c3_at 0x9f36, 5, call near 0x40470c ; VA=0067AF53
c3_at 0x9f3b, 2, c3rr 0x84, al, al ; test al, al ; VA=0067AF58
c3_at 0x9f3d, 2, je short 0x67af6d ; VA=0067AF5A
c3_at 0x9f3f, 3, mov eax, dword [byte ebp + 0x14] ; VA=0067AF5C
c3_at 0x9f42, 1, push eax ; VA=0067AF5F
c3_at 0x9f43, 3, mov ecx, dword [byte ebp + 0x10] ; VA=0067AF60
c3_at 0x9f46, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067AF63
c3_at 0x9f49, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AF66
c3_at 0x9f4b, 5, call near 0x5f3c98 ; VA=0067AF68
c3_at 0x9f50, 1, pop ebx ; VA=0067AF6D
c3_at 0x9f51, 1, pop ebp ; VA=0067AF6E
c3_at 0x9f52, 3, ret 0x10 ; VA=0067AF6F
opaque 0x9f55, 0x27a372, 0x2
c3_at 0x9f57, 1, push ebp ; VA=0067AF74
c3_at 0x9f58, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067AF75
c3_at 0x9f5a, 1, push ebx ; VA=0067AF77
c3_at 0x9f5b, 5, call near 0x705944 ; VA=0067AF78
c3_at 0x9f60, 3, mov edx, dword [byte ebp + 8] ; VA=0067AF7D
c3_at 0x9f63, 5, call near 0x7061c8 ; VA=0067AF80
c3_at 0x9f68, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067AF85
c3_at 0x9f6a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067AF87
c3_at 0x9f6c, 2, je short 0x67afad ; VA=0067AF89
c3_at 0x9f6e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AF8B
c3_at 0x9f70, 6, mov edx, dword [dword 0x5f2f54] ; VA=0067AF8D
c3_at 0x9f76, 5, call near 0x40470c ; VA=0067AF93
c3_at 0x9f7b, 2, c3rr 0x84, al, al ; test al, al ; VA=0067AF98
c3_at 0x9f7d, 2, je short 0x67afad ; VA=0067AF9A
c3_at 0x9f7f, 3, mov eax, dword [byte ebp + 0x14] ; VA=0067AF9C
c3_at 0x9f82, 1, push eax ; VA=0067AF9F
c3_at 0x9f83, 3, mov ecx, dword [byte ebp + 0x10] ; VA=0067AFA0
c3_at 0x9f86, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067AFA3
c3_at 0x9f89, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067AFA6
c3_at 0x9f8b, 5, call near 0x5f3cdc ; VA=0067AFA8
c3_at 0x9f90, 1, pop ebx ; VA=0067AFAD
c3_at 0x9f91, 1, pop ebp ; VA=0067AFAE
c3_at 0x9f92, 3, ret 0x10 ; VA=0067AFAF
opaque 0x9f95, 0x27a3b2, 0x2
c3_at 0x9f97, 1, push ecx ; VA=0067AFB4
c3_at 0x9f98, 5, call near 0x705944 ; VA=0067AFB5
c3_at 0x9f9d, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067AFBA
c3_at 0x9fa0, 6, fld qword [dword eax + 0xd8] ; VA=0067AFBD
c3_at 0x9fa6, 3, fstp dword [esp] ; VA=0067AFC3
c3_at 0x9fa9, 1, wait ; VA=0067AFC6
c3_at 0x9faa, 3, fld dword [esp] ; VA=0067AFC7
c3_at 0x9fad, 1, pop edx ; VA=0067AFCA
c3_at 0x9fae, 1, ret ; VA=0067AFCB
c3_at 0x9faf, 1, push ebp ; VA=0067AFCC
c3_at 0x9fb0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067AFCD
c3_at 0x9fb2, 5, mov ecx, strict dword 5 ; VA=0067AFCF
c3_at 0x9fb7, 2, push strict byte 0 ; VA=0067AFD4
c3_at 0x9fb9, 2, push strict byte 0 ; VA=0067AFD6
c3_at 0x9fbb, 1, dec ecx ; VA=0067AFD8
c3_at 0x9fbc, 2, jne short 0x67afd4 ; VA=0067AFD9
c3_at 0x9fbe, 1, push ecx ; VA=0067AFDB
c3_at 0x9fbf, 1, push ebx ; VA=0067AFDC
c3_at 0x9fc0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067AFDD
c3_at 0x9fc2, 1, push ebp ; VA=0067AFDF
c3_at 0x9fc3, 5, push strict dword 0x67b1fd ; VA=0067AFE0
c3_at 0x9fc8, 3, push dword fs:[eax] ; VA=0067AFE5
c3_at 0x9fcb, 3, mov dword fs:[eax], esp ; VA=0067AFE8
c3_at 0x9fce, 5, call near 0x705944 ; VA=0067AFEB
c3_at 0x9fd3, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067AFF0
c3_at 0x9fd6, 5, call near 0x710248 ; VA=0067AFF3
c3_at 0x9fdb, 3, mov al, byte [byte eax + 0x64] ; VA=0067AFF8
c3_at 0x9fde, 3, mov byte [byte ebp - 0xd], al ; VA=0067AFFB
c3_at 0x9fe1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067AFFE
c3_at 0x9fe3, 3, mov dword [byte ebp - 4], eax ; VA=0067B000
c3_at 0x9fe6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067B003
c3_at 0x9fe8, 1, push ebp ; VA=0067B005
c3_at 0x9fe9, 5, push strict dword 0x67b1ce ; VA=0067B006
c3_at 0x9fee, 3, push dword fs:[eax] ; VA=0067B00B
c3_at 0x9ff1, 3, mov dword fs:[eax], esp ; VA=0067B00E
c3_at 0x9ff4, 5, call near 0x705944 ; VA=0067B011
c3_at 0x9ff9, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B016
c3_at 0x9ffc, 5, call near 0x710248 ; VA=0067B019
c3_at 0xa001, 3, mov dl, byte [byte ebp + 8] ; VA=0067B01E
c3_at 0xa004, 2, mov ecx, dword [eax] ; VA=0067B021
c3_at 0xa006, 3, call dword [byte ecx + 0x38] ; VA=0067B023
c3_at 0xa009, 5, call near 0x705944 ; VA=0067B026
c3_at 0xa00e, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B02B
c3_at 0xa011, 3, mov eax, dword [byte eax + 0x54] ; VA=0067B02E
c3_at 0xa014, 5, call near 0x57c968 ; VA=0067B031
c3_at 0xa019, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0067B036
c3_at 0xa01b, 5, call near 0x4d24d8 ; VA=0067B038
c3_at 0xa020, 5, call near 0x705944 ; VA=0067B03D
c3_at 0xa025, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B042
c3_at 0xa028, 3, mov eax, dword [byte eax + 0x54] ; VA=0067B045
c3_at 0xa02b, 5, call near 0x57c968 ; VA=0067B048
c3_at 0xa030, 5, call near 0x4d15b8 ; VA=0067B04D
c3_at 0xa035, 3, mov dword [byte ebp - 4], eax ; VA=0067B052
c3_at 0xa038, 5, call near 0x705944 ; VA=0067B055
c3_at 0xa03d, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B05A
c3_at 0xa040, 7, cmp byte [dword eax + 0x1a5], strict byte 0 ; VA=0067B05D
c3_at 0xa047, 2, je short 0x67b09b ; VA=0067B064
c3_at 0xa049, 5, push strict dword 0x67b214 ; VA=0067B066
c3_at 0xa04e, 5, call near 0x40f008 ; VA=0067B06B
c3_at 0xa053, 3, add esp, strict byte -8 ; VA=0067B070
c3_at 0xa056, 3, fstp qword [esp] ; VA=0067B073
c3_at 0xa059, 1, wait ; VA=0067B076
c3_at 0xa05a, 3, lea edx, [byte ebp - 0x14] ; VA=0067B077
c3_at 0xa05d, 5, mov eax, strict dword 0x67b22c ; VA=0067B07A
c3_at 0xa062, 5, call near 0x40fc98 ; VA=0067B07F
c3_at 0xa067, 3, push dword [byte ebp - 0x14] ; VA=0067B084
c3_at 0xa06a, 5, push strict dword 0x67b240 ; VA=0067B087
c3_at 0xa06f, 3, lea eax, [byte ebp - 0xc] ; VA=0067B08C
c3_at 0xa072, 5, mov edx, strict dword 3 ; VA=0067B08F
c3_at 0xa077, 5, call near 0x405780 ; VA=0067B094
c3_at 0xa07c, 2, jmp short 0x67b0de ; VA=0067B099
c3_at 0xa07e, 3, lea eax, [byte ebp - 0x18] ; VA=0067B09B
c3_at 0xa081, 5, call near 0x891ee0 ; VA=0067B09E
c3_at 0xa086, 3, push dword [byte ebp - 0x18] ; VA=0067B0A3
c3_at 0xa089, 5, push strict dword 0x67b24c ; VA=0067B0A6
c3_at 0xa08e, 5, push strict dword 0x67b240 ; VA=0067B0AB
c3_at 0xa093, 5, call near 0x40f008 ; VA=0067B0B0
c3_at 0xa098, 3, add esp, strict byte -8 ; VA=0067B0B5
c3_at 0xa09b, 3, fstp qword [esp] ; VA=0067B0B8
c3_at 0xa09e, 1, wait ; VA=0067B0BB
c3_at 0xa09f, 3, lea edx, [byte ebp - 0x1c] ; VA=0067B0BC
c3_at 0xa0a2, 5, mov eax, strict dword 0x67b22c ; VA=0067B0BF
c3_at 0xa0a7, 5, call near 0x40fc98 ; VA=0067B0C4
c3_at 0xa0ac, 3, push dword [byte ebp - 0x1c] ; VA=0067B0C9
c3_at 0xa0af, 5, push strict dword 0x67b240 ; VA=0067B0CC
c3_at 0xa0b4, 3, lea eax, [byte ebp - 0xc] ; VA=0067B0D1
c3_at 0xa0b7, 5, mov edx, strict dword 5 ; VA=0067B0D4
c3_at 0xa0bc, 5, call near 0x405780 ; VA=0067B0D9
c3_at 0xa0c1, 3, push dword [byte ebp - 0xc] ; VA=0067B0DE
c3_at 0xa0c4, 5, push strict dword 0x67b260 ; VA=0067B0E1
c3_at 0xa0c9, 5, call near 0x40f008 ; VA=0067B0E6
c3_at 0xa0ce, 3, add esp, strict byte -8 ; VA=0067B0EB
c3_at 0xa0d1, 3, fstp qword [esp] ; VA=0067B0EE
c3_at 0xa0d4, 1, wait ; VA=0067B0F1
c3_at 0xa0d5, 3, lea edx, [byte ebp - 0x20] ; VA=0067B0F2
c3_at 0xa0d8, 5, mov eax, strict dword 0x67b270 ; VA=0067B0F5
c3_at 0xa0dd, 5, call near 0x40fc98 ; VA=0067B0FA
c3_at 0xa0e2, 3, push dword [byte ebp - 0x20] ; VA=0067B0FF
c3_at 0xa0e5, 3, lea eax, [byte ebp - 0xc] ; VA=0067B102
c3_at 0xa0e8, 5, mov edx, strict dword 3 ; VA=0067B105
c3_at 0xa0ed, 5, call near 0x405780 ; VA=0067B10A
c3_at 0xa0f2, 3, lea eax, [byte ebp - 0x24] ; VA=0067B10F
c3_at 0xa0f5, 5, mov ecx, strict dword 0x67b284 ; VA=0067B112
c3_at 0xa0fa, 3, mov edx, dword [byte ebp - 0xc] ; VA=0067B117
c3_at 0xa0fd, 5, call near 0x40570c ; VA=0067B11A
c3_at 0xa102, 3, mov eax, dword [byte ebp - 0x24] ; VA=0067B11F
c3_at 0xa105, 5, call near 0x4c3618 ; VA=0067B122
c3_at 0xa10a, 2, c3rr 0x84, al, al ; test al, al ; VA=0067B127
c3_at 0xa10c, 2, je short 0x67b168 ; VA=0067B129
c3_at 0xa10e, 2, mov bl, strict byte 0x61 ; VA=0067B12B
c3_at 0xa110, 3, push dword [byte ebp - 0xc] ; VA=0067B12D
c3_at 0xa113, 5, push strict dword 0x67b294 ; VA=0067B130
c3_at 0xa118, 3, lea eax, [byte ebp - 0x28] ; VA=0067B135
c3_at 0xa11b, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0067B138
c3_at 0xa11d, 5, call near 0x4055e8 ; VA=0067B13A
c3_at 0xa122, 3, push dword [byte ebp - 0x28] ; VA=0067B13F
c3_at 0xa125, 5, push strict dword 0x67b284 ; VA=0067B142
c3_at 0xa12a, 3, lea eax, [byte ebp - 8] ; VA=0067B147
c3_at 0xa12d, 5, mov edx, strict dword 4 ; VA=0067B14A
c3_at 0xa132, 5, call near 0x405780 ; VA=0067B14F
c3_at 0xa137, 3, mov eax, dword [byte ebp - 8] ; VA=0067B154
c3_at 0xa13a, 5, call near 0x4c3618 ; VA=0067B157
c3_at 0xa13f, 2, c3rr 0x84, al, al ; test al, al ; VA=0067B15C
c3_at 0xa141, 2, je short 0x67b178 ; VA=0067B15E
c3_at 0xa143, 1, inc ebx ; VA=0067B160
c3_at 0xa144, 3, cmp bl, strict byte 0x7b ; VA=0067B161
c3_at 0xa147, 2, jne short 0x67b12d ; VA=0067B164
c3_at 0xa149, 2, jmp short 0x67b178 ; VA=0067B166
c3_at 0xa14b, 3, lea eax, [byte ebp - 8] ; VA=0067B168
c3_at 0xa14e, 5, mov ecx, strict dword 0x67b284 ; VA=0067B16B
c3_at 0xa153, 3, mov edx, dword [byte ebp - 0xc] ; VA=0067B170
c3_at 0xa156, 5, call near 0x40570c ; VA=0067B173
c3_at 0xa15b, 3, lea edx, [byte ebp - 0x2c] ; VA=0067B178
c3_at 0xa15e, 3, mov eax, dword [byte ebp - 8] ; VA=0067B17B
c3_at 0xa161, 5, call near 0x40d0a4 ; VA=0067B17E
c3_at 0xa166, 3, mov eax, dword [byte ebp - 0x2c] ; VA=0067B183
c3_at 0xa169, 5, call near 0x4c322c ; VA=0067B186
c3_at 0xa16e, 3, mov edx, dword [byte ebp - 8] ; VA=0067B18B
c3_at 0xa171, 3, mov eax, dword [byte ebp - 4] ; VA=0067B18E
c3_at 0xa174, 2, mov ecx, dword [eax] ; VA=0067B191
c3_at 0xa176, 3, call dword [byte ecx + 0x50] ; VA=0067B193
c3_at 0xa179, 5, mov eax, strict dword 0x8fa3b0 ; VA=0067B196
c3_at 0xa17e, 3, mov edx, dword [byte ebp - 8] ; VA=0067B19B
c3_at 0xa181, 5, call near 0x405454 ; VA=0067B19E
c3_at 0xa186, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067B1A3
c3_at 0xa188, 1, pop edx ; VA=0067B1A5
c3_at 0xa189, 1, pop ecx ; VA=0067B1A6
c3_at 0xa18a, 1, pop ecx ; VA=0067B1A7
c3_at 0xa18b, 3, mov dword fs:[eax], edx ; VA=0067B1A8
c3_at 0xa18e, 5, push strict dword 0x67b1d5 ; VA=0067B1AB
c3_at 0xa193, 5, call near 0x705944 ; VA=0067B1B0
c3_at 0xa198, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B1B5
c3_at 0xa19b, 5, call near 0x710248 ; VA=0067B1B8
c3_at 0xa1a0, 3, mov dl, byte [byte ebp - 0xd] ; VA=0067B1BD
c3_at 0xa1a3, 2, mov ecx, dword [eax] ; VA=0067B1C0
c3_at 0xa1a5, 3, call dword [byte ecx + 0x38] ; VA=0067B1C2
c3_at 0xa1a8, 3, mov eax, dword [byte ebp - 4] ; VA=0067B1C5
c3_at 0xa1ab, 5, call near 0x404574 ; VA=0067B1C8
c3_at 0xa1b0, 1, ret ; VA=0067B1CD
opaque 0xa1b1, 0x27a5ce, 0x76
    db 0xff, 0xff, 0xff, 0xff, 0xb, 0x0, 0x0, 0x0, 0x73, 0x63, 0x72, 0x65, 0x65, 0x6e, 0x73, 0x68, 0x6f, 0x74, 0x73, 0x0 ; string@0067b244.sub_0067AFCC
opaque 0xa23b, 0x27a658, 0x21
    dw C3AlignZero27 ; zero alignment before AnsiString passed to system.@LStrCat3 by 0x67afcc at 0x67b11a (typed-static-string-layout-20261126)
    db C3AlignZero27 ; zero alignment before AnsiString passed to system.@LStrCat3 by 0x67afcc at 0x67b11a (typed-static-string-layout-20261126)
    dd -1 ; AnsiString passed to system.@LStrCat3 by 0x67afcc at 0x67b11a
    dd 0x67b288 - 0x67b284 ; payload extent ; AnsiString passed to system.@LStrCat3 by 0x67afcc at 0x67b11a
    db 0x2e, 0x62, 0x6d, 0x70 ; DirectLiterals[325].payload
    db 0 ; AnsiString passed to system.@LStrCat3 by 0x67afcc at 0x67b11a
opaque 0xa26c, 0x27a689, 0xd
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 0067AFCC before sub_0067B298
c3_at 0xa27b, 1, push ebp ; VA=0067B298
c3_at 0xa27c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067B299
c3_at 0xa27e, 5, mov ecx, strict dword 5 ; VA=0067B29B
c3_at 0xa283, 2, push strict byte 0 ; VA=0067B2A0
c3_at 0xa285, 2, push strict byte 0 ; VA=0067B2A2
c3_at 0xa287, 1, dec ecx ; VA=0067B2A4
c3_at 0xa288, 2, jne short 0x67b2a0 ; VA=0067B2A5
c3_at 0xa28a, 1, push ecx ; VA=0067B2A7
c3_at 0xa28b, 1, push ebx ; VA=0067B2A8
c3_at 0xa28c, 1, push esi ; VA=0067B2A9
c3_at 0xa28d, 1, push edi ; VA=0067B2AA
c3_at 0xa28e, 3, mov edi, dword [byte ebp + 0x14] ; VA=0067B2AB
c3_at 0xa291, 3, mov esi, dword [byte ebp + 0x10] ; VA=0067B2AE
c3_at 0xa294, 3, mov ebx, dword [byte ebp + 0xc] ; VA=0067B2B1
c3_at 0xa297, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067B2B4
c3_at 0xa299, 1, push ebp ; VA=0067B2B6
c3_at 0xa29a, 5, push strict dword 0x67b504 ; VA=0067B2B7
c3_at 0xa29f, 3, push dword fs:[eax] ; VA=0067B2BC
c3_at 0xa2a2, 3, mov dword fs:[eax], esp ; VA=0067B2BF
c3_at 0xa2a5, 5, call near 0x705944 ; VA=0067B2C2
c3_at 0xa2aa, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B2C7
c3_at 0xa2ad, 5, call near 0x710248 ; VA=0067B2CA
c3_at 0xa2b2, 3, mov al, byte [byte eax + 0x64] ; VA=0067B2CF
c3_at 0xa2b5, 3, mov byte [byte ebp - 0xd], al ; VA=0067B2D2
c3_at 0xa2b8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067B2D5
c3_at 0xa2ba, 3, mov dword [byte ebp - 4], eax ; VA=0067B2D7
c3_at 0xa2bd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067B2DA
c3_at 0xa2bf, 1, push ebp ; VA=0067B2DC
c3_at 0xa2c0, 5, push strict dword 0x67b4d5 ; VA=0067B2DD
c3_at 0xa2c5, 3, push dword fs:[eax] ; VA=0067B2E2
c3_at 0xa2c8, 3, mov dword fs:[eax], esp ; VA=0067B2E5
c3_at 0xa2cb, 5, call near 0x705944 ; VA=0067B2E8
c3_at 0xa2d0, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B2ED
c3_at 0xa2d3, 5, call near 0x710248 ; VA=0067B2F0
c3_at 0xa2d8, 3, mov dl, byte [byte ebp + 8] ; VA=0067B2F5
c3_at 0xa2db, 2, mov ecx, dword [eax] ; VA=0067B2F8
c3_at 0xa2dd, 3, call dword [byte ecx + 0x38] ; VA=0067B2FA
c3_at 0xa2e0, 5, call near 0x705944 ; VA=0067B2FD
c3_at 0xa2e5, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B302
c3_at 0xa2e8, 3, mov eax, dword [byte eax + 0x54] ; VA=0067B305
c3_at 0xa2eb, 5, call near 0x57c968 ; VA=0067B308
c3_at 0xa2f0, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0067B30D
c3_at 0xa2f2, 5, call near 0x4d24d8 ; VA=0067B30F
c3_at 0xa2f7, 5, call near 0x705944 ; VA=0067B314
c3_at 0xa2fc, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B319
c3_at 0xa2ff, 3, mov eax, dword [byte eax + 0x54] ; VA=0067B31C
c3_at 0xa302, 5, call near 0x57c968 ; VA=0067B31F
c3_at 0xa307, 5, call near 0x4d15b8 ; VA=0067B324
c3_at 0xa30c, 3, mov dword [byte ebp - 4], eax ; VA=0067B329
c3_at 0xa30f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067B32C
c3_at 0xa311, 6, jne near 0x67b459 ; VA=0067B32E
c3_at 0xa317, 5, call near 0x705944 ; VA=0067B334
c3_at 0xa31c, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B339
c3_at 0xa31f, 7, cmp byte [dword eax + 0x1a5], strict byte 0 ; VA=0067B33C
c3_at 0xa326, 2, je short 0x67b37a ; VA=0067B343
c3_at 0xa328, 5, push strict dword 0x67b51c ; VA=0067B345
c3_at 0xa32d, 5, call near 0x40f008 ; VA=0067B34A
c3_at 0xa332, 3, add esp, strict byte -8 ; VA=0067B34F
c3_at 0xa335, 3, fstp qword [esp] ; VA=0067B352
c3_at 0xa338, 1, wait ; VA=0067B355
c3_at 0xa339, 3, lea edx, [byte ebp - 0x14] ; VA=0067B356
c3_at 0xa33c, 5, mov eax, strict dword 0x67b534 ; VA=0067B359
c3_at 0xa341, 5, call near 0x40fc98 ; VA=0067B35E
c3_at 0xa346, 3, push dword [byte ebp - 0x14] ; VA=0067B363
c3_at 0xa349, 5, push strict dword 0x67b548 ; VA=0067B366
c3_at 0xa34e, 3, lea eax, [byte ebp - 0xc] ; VA=0067B36B
c3_at 0xa351, 5, mov edx, strict dword 3 ; VA=0067B36E
c3_at 0xa356, 5, call near 0x405780 ; VA=0067B373
c3_at 0xa35b, 2, jmp short 0x67b3bd ; VA=0067B378
c3_at 0xa35d, 3, lea eax, [byte ebp - 0x18] ; VA=0067B37A
c3_at 0xa360, 5, call near 0x891ee0 ; VA=0067B37D
c3_at 0xa365, 3, push dword [byte ebp - 0x18] ; VA=0067B382
c3_at 0xa368, 5, push strict dword 0x67b554 ; VA=0067B385
c3_at 0xa36d, 5, push strict dword 0x67b548 ; VA=0067B38A
c3_at 0xa372, 5, call near 0x40f008 ; VA=0067B38F
c3_at 0xa377, 3, add esp, strict byte -8 ; VA=0067B394
c3_at 0xa37a, 3, fstp qword [esp] ; VA=0067B397
c3_at 0xa37d, 1, wait ; VA=0067B39A
c3_at 0xa37e, 3, lea edx, [byte ebp - 0x1c] ; VA=0067B39B
c3_at 0xa381, 5, mov eax, strict dword 0x67b534 ; VA=0067B39E
c3_at 0xa386, 5, call near 0x40fc98 ; VA=0067B3A3
c3_at 0xa38b, 3, push dword [byte ebp - 0x1c] ; VA=0067B3A8
c3_at 0xa38e, 5, push strict dword 0x67b548 ; VA=0067B3AB
c3_at 0xa393, 3, lea eax, [byte ebp - 0xc] ; VA=0067B3B0
c3_at 0xa396, 5, mov edx, strict dword 5 ; VA=0067B3B3
c3_at 0xa39b, 5, call near 0x405780 ; VA=0067B3B8
c3_at 0xa3a0, 3, push dword [byte ebp - 0xc] ; VA=0067B3BD
c3_at 0xa3a3, 5, push strict dword 0x67b568 ; VA=0067B3C0
c3_at 0xa3a8, 5, call near 0x40f008 ; VA=0067B3C5
c3_at 0xa3ad, 3, add esp, strict byte -8 ; VA=0067B3CA
c3_at 0xa3b0, 3, fstp qword [esp] ; VA=0067B3CD
c3_at 0xa3b3, 1, wait ; VA=0067B3D0
c3_at 0xa3b4, 3, lea edx, [byte ebp - 0x20] ; VA=0067B3D1
c3_at 0xa3b7, 5, mov eax, strict dword 0x67b578 ; VA=0067B3D4
c3_at 0xa3bc, 5, call near 0x40fc98 ; VA=0067B3D9
c3_at 0xa3c1, 3, push dword [byte ebp - 0x20] ; VA=0067B3DE
c3_at 0xa3c4, 3, lea eax, [byte ebp - 0xc] ; VA=0067B3E1
c3_at 0xa3c7, 5, mov edx, strict dword 3 ; VA=0067B3E4
c3_at 0xa3cc, 5, call near 0x405780 ; VA=0067B3E9
c3_at 0xa3d1, 3, lea eax, [byte ebp - 0x24] ; VA=0067B3EE
c3_at 0xa3d4, 5, mov ecx, strict dword 0x67b58c ; VA=0067B3F1
c3_at 0xa3d9, 3, mov edx, dword [byte ebp - 0xc] ; VA=0067B3F6
c3_at 0xa3dc, 5, call near 0x40570c ; VA=0067B3F9
c3_at 0xa3e1, 3, mov eax, dword [byte ebp - 0x24] ; VA=0067B3FE
c3_at 0xa3e4, 5, call near 0x4c3618 ; VA=0067B401
c3_at 0xa3e9, 2, c3rr 0x84, al, al ; test al, al ; VA=0067B406
c3_at 0xa3eb, 2, je short 0x67b447 ; VA=0067B408
c3_at 0xa3ed, 2, mov bl, strict byte 0x61 ; VA=0067B40A
c3_at 0xa3ef, 3, push dword [byte ebp - 0xc] ; VA=0067B40C
c3_at 0xa3f2, 5, push strict dword 0x67b59c ; VA=0067B40F
c3_at 0xa3f7, 3, lea eax, [byte ebp - 0x28] ; VA=0067B414
c3_at 0xa3fa, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0067B417
c3_at 0xa3fc, 5, call near 0x4055e8 ; VA=0067B419
c3_at 0xa401, 3, push dword [byte ebp - 0x28] ; VA=0067B41E
c3_at 0xa404, 5, push strict dword 0x67b58c ; VA=0067B421
c3_at 0xa409, 3, lea eax, [byte ebp - 8] ; VA=0067B426
c3_at 0xa40c, 5, mov edx, strict dword 4 ; VA=0067B429
c3_at 0xa411, 5, call near 0x405780 ; VA=0067B42E
c3_at 0xa416, 3, mov eax, dword [byte ebp - 8] ; VA=0067B433
c3_at 0xa419, 5, call near 0x4c3618 ; VA=0067B436
c3_at 0xa41e, 2, c3rr 0x84, al, al ; test al, al ; VA=0067B43B
c3_at 0xa420, 2, je short 0x67b463 ; VA=0067B43D
c3_at 0xa422, 1, inc ebx ; VA=0067B43F
c3_at 0xa423, 3, cmp bl, strict byte 0x7b ; VA=0067B440
c3_at 0xa426, 2, jne short 0x67b40c ; VA=0067B443
c3_at 0xa428, 2, jmp short 0x67b463 ; VA=0067B445
c3_at 0xa42a, 3, lea eax, [byte ebp - 8] ; VA=0067B447
c3_at 0xa42d, 5, mov ecx, strict dword 0x67b58c ; VA=0067B44A
c3_at 0xa432, 3, mov edx, dword [byte ebp - 0xc] ; VA=0067B44F
c3_at 0xa435, 5, call near 0x40570c ; VA=0067B452
c3_at 0xa43a, 2, jmp short 0x67b463 ; VA=0067B457
c3_at 0xa43c, 3, lea eax, [byte ebp - 8] ; VA=0067B459
c3_at 0xa43f, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0067B45C
c3_at 0xa441, 5, call near 0x405498 ; VA=0067B45E
c3_at 0xa446, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0067B463
c3_at 0xa448, 2, jle short 0x67b47f ; VA=0067B465
c3_at 0xa44a, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=0067B467
c3_at 0xa44c, 2, jle short 0x67b47f ; VA=0067B469
c3_at 0xa44e, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0067B46B
c3_at 0xa450, 3, mov eax, dword [byte ebp - 4] ; VA=0067B46D
c3_at 0xa453, 2, mov ecx, dword [eax] ; VA=0067B470
c3_at 0xa455, 3, call dword [byte ecx + 0x40] ; VA=0067B472
c3_at 0xa458, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=0067B475
c3_at 0xa45a, 3, mov eax, dword [byte ebp - 4] ; VA=0067B477
c3_at 0xa45d, 2, mov ecx, dword [eax] ; VA=0067B47A
c3_at 0xa45f, 3, call dword [byte ecx + 0x34] ; VA=0067B47C
c3_at 0xa462, 3, lea edx, [byte ebp - 0x2c] ; VA=0067B47F
c3_at 0xa465, 3, mov eax, dword [byte ebp - 8] ; VA=0067B482
c3_at 0xa468, 5, call near 0x40d0a4 ; VA=0067B485
c3_at 0xa46d, 3, mov eax, dword [byte ebp - 0x2c] ; VA=0067B48A
c3_at 0xa470, 5, call near 0x4c322c ; VA=0067B48D
c3_at 0xa475, 3, mov edx, dword [byte ebp - 8] ; VA=0067B492
c3_at 0xa478, 3, mov eax, dword [byte ebp - 4] ; VA=0067B495
c3_at 0xa47b, 2, mov ecx, dword [eax] ; VA=0067B498
c3_at 0xa47d, 3, call dword [byte ecx + 0x50] ; VA=0067B49A
c3_at 0xa480, 5, mov eax, strict dword 0x8fa3b0 ; VA=0067B49D
c3_at 0xa485, 3, mov edx, dword [byte ebp - 8] ; VA=0067B4A2
c3_at 0xa488, 5, call near 0x405454 ; VA=0067B4A5
c3_at 0xa48d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067B4AA
c3_at 0xa48f, 1, pop edx ; VA=0067B4AC
c3_at 0xa490, 1, pop ecx ; VA=0067B4AD
c3_at 0xa491, 1, pop ecx ; VA=0067B4AE
c3_at 0xa492, 3, mov dword fs:[eax], edx ; VA=0067B4AF
c3_at 0xa495, 5, push strict dword 0x67b4dc ; VA=0067B4B2
c3_at 0xa49a, 5, call near 0x705944 ; VA=0067B4B7
c3_at 0xa49f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B4BC
c3_at 0xa4a2, 5, call near 0x710248 ; VA=0067B4BF
c3_at 0xa4a7, 3, mov dl, byte [byte ebp - 0xd] ; VA=0067B4C4
c3_at 0xa4aa, 2, mov ecx, dword [eax] ; VA=0067B4C7
c3_at 0xa4ac, 3, call dword [byte ecx + 0x38] ; VA=0067B4C9
c3_at 0xa4af, 3, mov eax, dword [byte ebp - 4] ; VA=0067B4CC
c3_at 0xa4b2, 5, call near 0x404574 ; VA=0067B4CF
c3_at 0xa4b7, 1, ret ; VA=0067B4D4
opaque 0xa4b8, 0x27a8d5, 0x77
    db 0xff, 0xff, 0xff, 0xff, 0xb, 0x0, 0x0, 0x0, 0x73, 0x63, 0x72, 0x65, 0x65, 0x6e, 0x73, 0x68, 0x6f, 0x74, 0x73, 0x0 ; string@0067b54c.sub_0067B298
opaque 0xa543, 0x27a960, 0x21
    dw C3AlignZero27 ; zero alignment before AnsiString passed to system.@LStrCat3 by 0x67b298 at 0x67b3f9 (typed-static-string-layout-20261126)
    db C3AlignZero27 ; zero alignment before AnsiString passed to system.@LStrCat3 by 0x67b298 at 0x67b3f9 (typed-static-string-layout-20261126)
    dd -1 ; AnsiString passed to system.@LStrCat3 by 0x67b298 at 0x67b3f9
    dd 0x67b590 - 0x67b58c ; payload extent ; AnsiString passed to system.@LStrCat3 by 0x67b298 at 0x67b3f9
    db 0x2e, 0x62, 0x6d, 0x70 ; DirectLiterals[326].payload
    db 0 ; AnsiString passed to system.@LStrCat3 by 0x67b298 at 0x67b3f9
opaque 0xa574, 0x27a991, 0xd
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 0067B298 before GetLastCreateSnapShotFileName
c3_at 0xa583, 1, push ebp ; VA=0067B5A0
c3_at 0xa584, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067B5A1
c3_at 0xa586, 3, mov eax, dword [byte ebp + 8] ; VA=0067B5A3
c3_at 0xa589, 6, mov edx, dword [dword 0x8fa3b0] ; VA=0067B5A6
c3_at 0xa58f, 5, call near 0x405454 ; VA=0067B5AC
c3_at 0xa594, 1, pop ebp ; VA=0067B5B1
c3_at 0xa595, 3, ret 4 ; VA=0067B5B2
opaque 0xa598, 0x27a9b5, 0x3
c3_at 0xa59b, 1, push ebp ; VA=0067B5B8
c3_at 0xa59c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067B5B9
c3_at 0xa59e, 3, add esp, strict byte -0xc ; VA=0067B5BB
c3_at 0xa5a1, 1, push ebx ; VA=0067B5BE
c3_at 0xa5a2, 3, mov ebx, dword [byte ebp + 8] ; VA=0067B5BF
c3_at 0xa5a5, 4, mov byte [byte ebp - 1], strict byte 0 ; VA=0067B5C2
c3_at 0xa5a9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067B5C6
c3_at 0xa5ab, 3, mov dword [byte ebp - 0xc], eax ; VA=0067B5C8
c3_at 0xa5ae, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067B5CB
c3_at 0xa5b0, 3, mov dword [byte ebp - 8], eax ; VA=0067B5CD
c3_at 0xa5b3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067B5D0
c3_at 0xa5b5, 1, push ebp ; VA=0067B5D2
c3_at 0xa5b6, 5, push strict dword 0x67b658 ; VA=0067B5D3
c3_at 0xa5bb, 3, push dword fs:[eax] ; VA=0067B5D8
c3_at 0xa5be, 3, mov dword fs:[eax], esp ; VA=0067B5DB
c3_at 0xa5c1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067B5DE
c3_at 0xa5c3, 5, call near 0x4c3618 ; VA=0067B5E0
c3_at 0xa5c8, 2, c3rr 0x84, al, al ; test al, al ; VA=0067B5E5
c3_at 0xa5ca, 2, je short 0x67b63a ; VA=0067B5E7
c3_at 0xa5cc, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=0067B5E9
c3_at 0xa5ce, 4, mov dx, strict word 0x40 ; VA=0067B5EB
c3_at 0xa5d2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067B5EF
c3_at 0xa5d4, 5, call near 0x4c32fc ; VA=0067B5F1
c3_at 0xa5d9, 3, mov dword [byte ebp - 0xc], eax ; VA=0067B5F6
c3_at 0xa5dc, 2, mov dl, strict byte 1 ; VA=0067B5F9
c3_at 0xa5de, 5, mov eax, dword [dword 0x43087c] ; VA=0067B5FB
c3_at 0xa5e3, 5, call near 0x437030 ; VA=0067B600
c3_at 0xa5e8, 3, mov dword [byte ebp - 8], eax ; VA=0067B605
c3_at 0xa5eb, 5, call near 0x705944 ; VA=0067B608
c3_at 0xa5f0, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B60D
c3_at 0xa5f3, 3, mov ecx, dword [byte ebp - 8] ; VA=0067B610
c3_at 0xa5f6, 3, mov edx, dword [byte ebp - 0xc] ; VA=0067B613
c3_at 0xa5f9, 5, call near 0x7144c0 ; VA=0067B616
c3_at 0xa5fe, 2, c3rr 0x84, al, al ; test al, al ; VA=0067B61B
c3_at 0xa600, 2, je short 0x67b63a ; VA=0067B61D
c3_at 0xa602, 5, call near 0x705944 ; VA=0067B61F
c3_at 0xa607, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B624
c3_at 0xa60a, 5, call near 0x710248 ; VA=0067B627
c3_at 0xa60f, 3, mov ecx, dword [byte ebp - 8] ; VA=0067B62C
c3_at 0xa612, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067B62F
c3_at 0xa615, 5, call near 0x770a50 ; VA=0067B632
c3_at 0xa61a, 3, mov byte [byte ebp - 1], al ; VA=0067B637
c3_at 0xa61d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067B63A
c3_at 0xa61f, 1, pop edx ; VA=0067B63C
c3_at 0xa620, 1, pop ecx ; VA=0067B63D
c3_at 0xa621, 1, pop ecx ; VA=0067B63E
c3_at 0xa622, 3, mov dword fs:[eax], edx ; VA=0067B63F
c3_at 0xa625, 5, push strict dword 0x67b65f ; VA=0067B642
c3_at 0xa62a, 3, mov eax, dword [byte ebp - 0xc] ; VA=0067B647
c3_at 0xa62d, 5, call near 0x404574 ; VA=0067B64A
c3_at 0xa632, 3, mov eax, dword [byte ebp - 8] ; VA=0067B64F
c3_at 0xa635, 5, call near 0x404574 ; VA=0067B652
c3_at 0xa63a, 1, ret ; VA=0067B657
opaque 0xa63b, 0x27aa58, 0x14
c3_at 0xa64f, 1, push ebp ; VA=0067B66C
c3_at 0xa650, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067B66D
c3_at 0xa652, 3, add esp, strict byte -8 ; VA=0067B66F
c3_at 0xa655, 4, mov byte [byte ebp - 1], strict byte 0 ; VA=0067B672
c3_at 0xa659, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067B676
c3_at 0xa65b, 3, mov dword [byte ebp - 8], eax ; VA=0067B678
c3_at 0xa65e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067B67B
c3_at 0xa660, 1, push ebp ; VA=0067B67D
c3_at 0xa661, 5, push strict dword 0x67b6e2 ; VA=0067B67E
c3_at 0xa666, 3, push dword fs:[eax] ; VA=0067B683
c3_at 0xa669, 3, mov dword fs:[eax], esp ; VA=0067B686
c3_at 0xa66c, 2, mov dl, strict byte 1 ; VA=0067B689
c3_at 0xa66e, 5, mov eax, dword [dword 0x4305d0] ; VA=0067B68B
c3_at 0xa673, 5, call near 0x434d58 ; VA=0067B690
c3_at 0xa678, 3, mov dword [byte ebp - 8], eax ; VA=0067B695
c3_at 0xa67b, 2, push strict byte 0 ; VA=0067B698
c3_at 0xa67d, 3, mov ecx, dword [byte ebp - 8] ; VA=0067B69A
c3_at 0xa680, 3, mov edx, dword [byte ebp + 8] ; VA=0067B69D
c3_at 0xa683, 5, mov eax, dword [dword 0x4e62a8] ; VA=0067B6A0
c3_at 0xa688, 5, call near 0x4e659c ; VA=0067B6A5
c3_at 0xa68d, 2, c3rr 0x84, al, al ; test al, al ; VA=0067B6AA
c3_at 0xa68f, 2, je short 0x67b6cc ; VA=0067B6AC
c3_at 0xa691, 5, call near 0x705944 ; VA=0067B6AE
c3_at 0xa696, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B6B3
c3_at 0xa699, 5, call near 0x710248 ; VA=0067B6B6
c3_at 0xa69e, 3, mov edx, dword [byte ebp - 8] ; VA=0067B6BB
c3_at 0xa6a1, 3, mov ecx, dword [byte edx + 0xc] ; VA=0067B6BE
c3_at 0xa6a4, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067B6C1
c3_at 0xa6a7, 5, call near 0x770a50 ; VA=0067B6C4
c3_at 0xa6ac, 3, mov byte [byte ebp - 1], al ; VA=0067B6C9
c3_at 0xa6af, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067B6CC
c3_at 0xa6b1, 1, pop edx ; VA=0067B6CE
c3_at 0xa6b2, 1, pop ecx ; VA=0067B6CF
c3_at 0xa6b3, 1, pop ecx ; VA=0067B6D0
c3_at 0xa6b4, 3, mov dword fs:[eax], edx ; VA=0067B6D1
c3_at 0xa6b7, 5, push strict dword 0x67b6e9 ; VA=0067B6D4
c3_at 0xa6bc, 3, mov eax, dword [byte ebp - 8] ; VA=0067B6D9
c3_at 0xa6bf, 5, call near 0x404574 ; VA=0067B6DC
c3_at 0xa6c4, 1, ret ; VA=0067B6E1
opaque 0xa6c5, 0x27aae2, 0x12
c3_at 0xa6d7, 1, push ebp ; VA=0067B6F4
c3_at 0xa6d8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067B6F5
c3_at 0xa6da, 1, push ebx ; VA=0067B6F7
c3_at 0xa6db, 5, call near 0x705944 ; VA=0067B6F8
c3_at 0xa6e0, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B6FD
c3_at 0xa6e3, 5, call near 0x710248 ; VA=0067B700
c3_at 0xa6e8, 3, mov edx, dword [byte ebp + 8] ; VA=0067B705
c3_at 0xa6eb, 5, call near 0x770af0 ; VA=0067B708
c3_at 0xa6f0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067B70D
c3_at 0xa6f2, 1, pop ebx ; VA=0067B70F
c3_at 0xa6f3, 1, pop ebp ; VA=0067B710
c3_at 0xa6f4, 3, ret 4 ; VA=0067B711
c3_at 0xa6f7, 1, push ebp ; VA=0067B714
c3_at 0xa6f8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067B715
c3_at 0xa6fa, 5, call near 0x705944 ; VA=0067B717
c3_at 0xa6ff, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B71C
c3_at 0xa702, 3, mov eax, dword [byte eax + 0x68] ; VA=0067B71F
c3_at 0xa705, 3, mov edx, dword [byte ebp + 8] ; VA=0067B722
c3_at 0xa708, 5, call near 0x740878 ; VA=0067B725
c3_at 0xa70d, 1, pop ebp ; VA=0067B72A
c3_at 0xa70e, 3, ret 4 ; VA=0067B72B
opaque 0xa711, 0x27ab2e, 0x2
c3_at 0xa713, 5, call near 0x705944 ; VA=0067B730
c3_at 0xa718, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B735
c3_at 0xa71b, 5, call near 0x710248 ; VA=0067B738
c3_at 0xa720, 5, call near 0x76c710 ; VA=0067B73D
c3_at 0xa725, 1, ret ; VA=0067B742
opaque 0xa726, 0x27ab43, 0x1
c3_at 0xa727, 1, push ebp ; VA=0067B744
c3_at 0xa728, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067B745
c3_at 0xa72a, 5, call near 0x705944 ; VA=0067B747
c3_at 0xa72f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B74C
c3_at 0xa732, 5, call near 0x710248 ; VA=0067B74F
c3_at 0xa737, 5, add eax, strict dword 0x310 ; VA=0067B754
c3_at 0xa73c, 3, mov edx, dword [byte ebp + 8] ; VA=0067B759
c3_at 0xa73f, 5, call near 0x405454 ; VA=0067B75C
c3_at 0xa744, 1, pop ebp ; VA=0067B761
c3_at 0xa745, 3, ret 4 ; VA=0067B762
opaque 0xa748, 0x27ab65, 0x3
c3_at 0xa74b, 1, push ebp ; VA=0067B768
c3_at 0xa74c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067B769
c3_at 0xa74e, 5, call near 0x705944 ; VA=0067B76B
c3_at 0xa753, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B770
c3_at 0xa756, 5, call near 0x710248 ; VA=0067B773
c3_at 0xa75b, 5, add eax, strict dword 0x314 ; VA=0067B778
c3_at 0xa760, 3, mov edx, dword [byte ebp + 8] ; VA=0067B77D
c3_at 0xa763, 5, call near 0x405454 ; VA=0067B780
c3_at 0xa768, 1, pop ebp ; VA=0067B785
c3_at 0xa769, 3, ret 4 ; VA=0067B786
opaque 0xa76c, 0x27ab89, 0x3
c3_at 0xa76f, 1, push ebp ; VA=0067B78C
c3_at 0xa770, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067B78D
c3_at 0xa772, 1, push ebx ; VA=0067B78F
c3_at 0xa773, 5, call near 0x705944 ; VA=0067B790
c3_at 0xa778, 3, mov edx, dword [byte ebp + 8] ; VA=0067B795
c3_at 0xa77b, 5, call near 0x706180 ; VA=0067B798
c3_at 0xa780, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067B79D
c3_at 0xa782, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067B79F
c3_at 0xa784, 2, je short 0x67b7c3 ; VA=0067B7A1
c3_at 0xa786, 5, call near 0x705944 ; VA=0067B7A3
c3_at 0xa78b, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B7A8
c3_at 0xa78e, 5, call near 0x7101f0 ; VA=0067B7AB
c3_at 0xa793, 6, mov eax, dword [dword eax + 0xe8] ; VA=0067B7B0
c3_at 0xa799, 6, mov eax, dword [dword eax + 0xb8] ; VA=0067B7B6
c3_at 0xa79f, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0067B7BC
c3_at 0xa7a1, 5, call near 0x5d909c ; VA=0067B7BE
c3_at 0xa7a6, 1, pop ebx ; VA=0067B7C3
c3_at 0xa7a7, 1, pop ebp ; VA=0067B7C4
c3_at 0xa7a8, 3, ret 4 ; VA=0067B7C5
c3_at 0xa7ab, 1, push ebp ; VA=0067B7C8
c3_at 0xa7ac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067B7C9
c3_at 0xa7ae, 3, add esp, strict byte -0x10 ; VA=0067B7CB
c3_at 0xa7b1, 1, push ebx ; VA=0067B7CE
c3_at 0xa7b2, 1, push esi ; VA=0067B7CF
c3_at 0xa7b3, 1, push edi ; VA=0067B7D0
c3_at 0xa7b4, 5, call near 0x705944 ; VA=0067B7D1
c3_at 0xa7b9, 3, mov edx, dword [byte ebp + 8] ; VA=0067B7D6
c3_at 0xa7bc, 5, call near 0x706180 ; VA=0067B7D9
c3_at 0xa7c1, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067B7DE
c3_at 0xa7c3, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067B7E0
c3_at 0xa7c5, 2, je short 0x67b842 ; VA=0067B7E2
c3_at 0xa7c7, 5, call near 0x705944 ; VA=0067B7E4
c3_at 0xa7cc, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B7E9
c3_at 0xa7cf, 5, call near 0x7101f0 ; VA=0067B7EC
c3_at 0xa7d4, 6, mov eax, dword [dword eax + 0xe8] ; VA=0067B7F1
c3_at 0xa7da, 6, mov eax, dword [dword eax + 0xb8] ; VA=0067B7F7
c3_at 0xa7e0, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0067B7FD
c3_at 0xa7e2, 5, call near 0x5d909c ; VA=0067B7FF
c3_at 0xa7e7, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067B804
c3_at 0xa7e9, 3, push dword [byte ebp + 0xc] ; VA=0067B806
c3_at 0xa7ec, 3, push dword [byte ebp + 0x10] ; VA=0067B809
c3_at 0xa7ef, 3, push dword [byte ebp + 0x14] ; VA=0067B80C
c3_at 0xa7f2, 3, push dword [byte ebp + 0x18] ; VA=0067B80F
c3_at 0xa7f5, 3, lea eax, [byte ebp - 0x10] ; VA=0067B812
c3_at 0xa7f8, 5, call near 0x4a21e8 ; VA=0067B815
c3_at 0xa7fd, 3, lea esi, [byte ebp - 0x10] ; VA=0067B81A
c3_at 0xa800, 3, lea edi, [byte ebx + 0x10] ; VA=0067B81D
c3_at 0xa803, 1, db 0xa5 ; VA=0067B820 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xa804, 1, db 0xa5 ; VA=0067B821 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xa805, 1, db 0xa5 ; VA=0067B822 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xa806, 1, db 0xa5 ; VA=0067B823 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xa807, 3, push dword [byte ebp + 0x1c] ; VA=0067B824
c3_at 0xa80a, 3, push dword [byte ebp + 0x20] ; VA=0067B827
c3_at 0xa80d, 3, push dword [byte ebp + 0x24] ; VA=0067B82A
c3_at 0xa810, 3, push dword [byte ebp + 0x28] ; VA=0067B82D
c3_at 0xa813, 3, lea eax, [byte ebp - 0x10] ; VA=0067B830
c3_at 0xa816, 5, call near 0x4a21e8 ; VA=0067B833
c3_at 0xa81b, 3, lea esi, [byte ebp - 0x10] ; VA=0067B838
c3_at 0xa81e, 3, lea edi, [byte ebx + 0x20] ; VA=0067B83B
c3_at 0xa821, 1, db 0xa5 ; VA=0067B83E OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xa822, 1, db 0xa5 ; VA=0067B83F OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xa823, 1, db 0xa5 ; VA=0067B840 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xa824, 1, db 0xa5 ; VA=0067B841 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xa825, 1, pop edi ; VA=0067B842
c3_at 0xa826, 1, pop esi ; VA=0067B843
c3_at 0xa827, 1, pop ebx ; VA=0067B844
c3_at 0xa828, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0067B845
c3_at 0xa82a, 1, pop ebp ; VA=0067B847
c3_at 0xa82b, 3, ret 0x24 ; VA=0067B848
opaque 0xa82e, 0x27ac4b, 0x1
c3_at 0xa82f, 1, push ebp ; VA=0067B84C
c3_at 0xa830, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067B84D
c3_at 0xa832, 1, push ebx ; VA=0067B84F
c3_at 0xa833, 5, call near 0x705944 ; VA=0067B850
c3_at 0xa838, 3, mov edx, dword [byte ebp + 8] ; VA=0067B855
c3_at 0xa83b, 5, call near 0x706180 ; VA=0067B858
c3_at 0xa840, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067B85D
c3_at 0xa842, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067B85F
c3_at 0xa844, 2, je short 0x67b8ac ; VA=0067B861
c3_at 0xa846, 5, call near 0x705944 ; VA=0067B863
c3_at 0xa84b, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B868
c3_at 0xa84e, 5, call near 0x7101f0 ; VA=0067B86B
c3_at 0xa853, 6, mov eax, dword [dword eax + 0xe8] ; VA=0067B870
c3_at 0xa859, 6, mov eax, dword [dword eax + 0xb8] ; VA=0067B876
c3_at 0xa85f, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0067B87C
c3_at 0xa861, 5, call near 0x5d8fd8 ; VA=0067B87E
c3_at 0xa866, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067B883
c3_at 0xa868, 2, je short 0x67b8ac ; VA=0067B885
c3_at 0xa86a, 5, call near 0x705944 ; VA=0067B887
c3_at 0xa86f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B88C
c3_at 0xa872, 5, call near 0x7101f0 ; VA=0067B88F
c3_at 0xa877, 6, mov eax, dword [dword eax + 0xe8] ; VA=0067B894
c3_at 0xa87d, 6, mov eax, dword [dword eax + 0xb8] ; VA=0067B89A
c3_at 0xa883, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0067B8A0
c3_at 0xa885, 5, call near 0x5d8fd8 ; VA=0067B8A2
c3_at 0xa88a, 5, call near 0x404574 ; VA=0067B8A7
c3_at 0xa88f, 1, pop ebx ; VA=0067B8AC
c3_at 0xa890, 1, pop ebp ; VA=0067B8AD
c3_at 0xa891, 3, ret 4 ; VA=0067B8AE
opaque 0xa894, 0x27acb1, 0x3
c3_at 0xa897, 1, push ebp ; VA=0067B8B4
c3_at 0xa898, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067B8B5
c3_at 0xa89a, 1, push ebx ; VA=0067B8B7
c3_at 0xa89b, 5, call near 0x705944 ; VA=0067B8B8
c3_at 0xa8a0, 3, mov edx, dword [byte ebp + 8] ; VA=0067B8BD
c3_at 0xa8a3, 5, call near 0x706180 ; VA=0067B8C0
c3_at 0xa8a8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067B8C5
c3_at 0xa8aa, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067B8C7
c3_at 0xa8ac, 2, je short 0x67b8f2 ; VA=0067B8C9
c3_at 0xa8ae, 5, call near 0x705944 ; VA=0067B8CB
c3_at 0xa8b3, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B8D0
c3_at 0xa8b6, 5, call near 0x7101f0 ; VA=0067B8D3
c3_at 0xa8bb, 6, mov eax, dword [dword eax + 0xe8] ; VA=0067B8D8
c3_at 0xa8c1, 6, mov eax, dword [dword eax + 0xb8] ; VA=0067B8DE
c3_at 0xa8c7, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0067B8E4
c3_at 0xa8c9, 5, call near 0x5d8fd8 ; VA=0067B8E6
c3_at 0xa8ce, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067B8EB
c3_at 0xa8d0, 3, setne al ; VA=0067B8ED
c3_at 0xa8d3, 2, jmp short 0x67b8f4 ; VA=0067B8F0
c3_at 0xa8d5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067B8F2
c3_at 0xa8d7, 1, pop ebx ; VA=0067B8F4
c3_at 0xa8d8, 1, pop ebp ; VA=0067B8F5
c3_at 0xa8d9, 3, ret 4 ; VA=0067B8F6
opaque 0xa8dc, 0x27acf9, 0x3
c3_at 0xa8df, 5, call near 0x705944 ; VA=0067B8FC
c3_at 0xa8e4, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B901
c3_at 0xa8e7, 5, call near 0x7101f0 ; VA=0067B904
c3_at 0xa8ec, 6, mov eax, dword [dword eax + 0xe8] ; VA=0067B909
c3_at 0xa8f2, 6, mov eax, dword [dword eax + 0xb8] ; VA=0067B90F
c3_at 0xa8f8, 5, call near 0x425d38 ; VA=0067B915
c3_at 0xa8fd, 1, ret ; VA=0067B91A
opaque 0xa8fe, 0x27ad1b, 0x1
c3_at 0xa8ff, 5, call near 0x705944 ; VA=0067B91C
c3_at 0xa904, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B921
c3_at 0xa907, 5, call near 0x7101f0 ; VA=0067B924
c3_at 0xa90c, 6, mov eax, dword [dword eax + 0xe8] ; VA=0067B929
c3_at 0xa912, 6, mov eax, dword [dword eax + 0xb8] ; VA=0067B92F
c3_at 0xa918, 5, call near 0x5d957c ; VA=0067B935
c3_at 0xa91d, 1, ret ; VA=0067B93A
opaque 0xa91e, 0x27ad3b, 0x1
c3_at 0xa91f, 5, call near 0x705944 ; VA=0067B93C
c3_at 0xa924, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B941
c3_at 0xa927, 5, call near 0x7101f0 ; VA=0067B944
c3_at 0xa92c, 6, mov eax, dword [dword eax + 0xe8] ; VA=0067B949
c3_at 0xa932, 6, mov eax, dword [dword eax + 0xb8] ; VA=0067B94F
c3_at 0xa938, 5, call near 0x5d90bc ; VA=0067B955
c3_at 0xa93d, 5, call near 0x425a7c ; VA=0067B95A
c3_at 0xa942, 1, ret ; VA=0067B95F
c3_at 0xa943, 1, push ebp ; VA=0067B960
c3_at 0xa944, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067B961
c3_at 0xa946, 3, add esp, strict byte -0x10 ; VA=0067B963
c3_at 0xa949, 1, push ebx ; VA=0067B966
c3_at 0xa94a, 1, push esi ; VA=0067B967
c3_at 0xa94b, 1, push edi ; VA=0067B968
c3_at 0xa94c, 5, call near 0x705944 ; VA=0067B969
c3_at 0xa951, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B96E
c3_at 0xa954, 5, call near 0x7101f0 ; VA=0067B971
c3_at 0xa959, 6, mov eax, dword [dword eax + 0xe8] ; VA=0067B976
c3_at 0xa95f, 6, mov eax, dword [dword eax + 0xb8] ; VA=0067B97C
c3_at 0xa965, 5, call near 0x5d90bc ; VA=0067B982
c3_at 0xa96a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067B987
c3_at 0xa96c, 3, push dword [byte ebp + 8] ; VA=0067B989
c3_at 0xa96f, 3, push dword [byte ebp + 0xc] ; VA=0067B98C
c3_at 0xa972, 3, push dword [byte ebp + 0x10] ; VA=0067B98F
c3_at 0xa975, 3, push dword [byte ebp + 0x14] ; VA=0067B992
c3_at 0xa978, 3, lea eax, [byte ebp - 0x10] ; VA=0067B995
c3_at 0xa97b, 5, call near 0x4a21e8 ; VA=0067B998
c3_at 0xa980, 3, lea esi, [byte ebp - 0x10] ; VA=0067B99D
c3_at 0xa983, 3, lea edi, [byte ebx + 0x10] ; VA=0067B9A0
c3_at 0xa986, 1, db 0xa5 ; VA=0067B9A3 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xa987, 1, db 0xa5 ; VA=0067B9A4 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xa988, 1, db 0xa5 ; VA=0067B9A5 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xa989, 1, db 0xa5 ; VA=0067B9A6 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xa98a, 3, push dword [byte ebp + 0x18] ; VA=0067B9A7
c3_at 0xa98d, 3, push dword [byte ebp + 0x1c] ; VA=0067B9AA
c3_at 0xa990, 3, push dword [byte ebp + 0x20] ; VA=0067B9AD
c3_at 0xa993, 3, push dword [byte ebp + 0x24] ; VA=0067B9B0
c3_at 0xa996, 3, lea eax, [byte ebp - 0x10] ; VA=0067B9B3
c3_at 0xa999, 5, call near 0x4a21e8 ; VA=0067B9B6
c3_at 0xa99e, 3, lea esi, [byte ebp - 0x10] ; VA=0067B9BB
c3_at 0xa9a1, 3, lea edi, [byte ebx + 0x20] ; VA=0067B9BE
c3_at 0xa9a4, 1, db 0xa5 ; VA=0067B9C1 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xa9a5, 1, db 0xa5 ; VA=0067B9C2 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xa9a6, 1, db 0xa5 ; VA=0067B9C3 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xa9a7, 1, db 0xa5 ; VA=0067B9C4 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xa9a8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067B9C5
c3_at 0xa9aa, 5, call near 0x425a7c ; VA=0067B9C7
c3_at 0xa9af, 1, pop edi ; VA=0067B9CC
c3_at 0xa9b0, 1, pop esi ; VA=0067B9CD
c3_at 0xa9b1, 1, pop ebx ; VA=0067B9CE
c3_at 0xa9b2, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0067B9CF
c3_at 0xa9b4, 1, pop ebp ; VA=0067B9D1
c3_at 0xa9b5, 3, ret 0x20 ; VA=0067B9D2
opaque 0xa9b8, 0x27add5, 0x3
c3_at 0xa9bb, 1, push ebp ; VA=0067B9D8
c3_at 0xa9bc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067B9D9
c3_at 0xa9be, 3, add esp, strict byte -0x10 ; VA=0067B9DB
c3_at 0xa9c1, 1, push ebx ; VA=0067B9DE
c3_at 0xa9c2, 1, push esi ; VA=0067B9DF
c3_at 0xa9c3, 1, push edi ; VA=0067B9E0
c3_at 0xa9c4, 5, call near 0x705944 ; VA=0067B9E1
c3_at 0xa9c9, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067B9E6
c3_at 0xa9cc, 5, call near 0x7101f0 ; VA=0067B9E9
c3_at 0xa9d1, 6, mov eax, dword [dword eax + 0xe8] ; VA=0067B9EE
c3_at 0xa9d7, 6, mov eax, dword [dword eax + 0xb8] ; VA=0067B9F4
c3_at 0xa9dd, 3, mov edx, dword [byte ebp + 8] ; VA=0067B9FA
c3_at 0xa9e0, 5, call near 0x5d9008 ; VA=0067B9FD
c3_at 0xa9e5, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067BA02
c3_at 0xa9e7, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067BA04
c3_at 0xa9e9, 2, je short 0x67ba44 ; VA=0067BA06
c3_at 0xa9eb, 3, push dword [byte ebp + 0xc] ; VA=0067BA08
c3_at 0xa9ee, 3, push dword [byte ebp + 0x10] ; VA=0067BA0B
c3_at 0xa9f1, 3, push dword [byte ebp + 0x14] ; VA=0067BA0E
c3_at 0xa9f4, 3, push dword [byte ebp + 0x18] ; VA=0067BA11
c3_at 0xa9f7, 3, lea eax, [byte ebp - 0x10] ; VA=0067BA14
c3_at 0xa9fa, 5, call near 0x4a21e8 ; VA=0067BA17
c3_at 0xa9ff, 3, lea esi, [byte ebp - 0x10] ; VA=0067BA1C
c3_at 0xaa02, 3, lea edi, [byte ebx + 0x10] ; VA=0067BA1F
c3_at 0xaa05, 1, db 0xa5 ; VA=0067BA22 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xaa06, 1, db 0xa5 ; VA=0067BA23 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xaa07, 1, db 0xa5 ; VA=0067BA24 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xaa08, 1, db 0xa5 ; VA=0067BA25 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xaa09, 3, push dword [byte ebp + 0x1c] ; VA=0067BA26
c3_at 0xaa0c, 3, push dword [byte ebp + 0x20] ; VA=0067BA29
c3_at 0xaa0f, 3, push dword [byte ebp + 0x24] ; VA=0067BA2C
c3_at 0xaa12, 3, push dword [byte ebp + 0x28] ; VA=0067BA2F
c3_at 0xaa15, 3, lea eax, [byte ebp - 0x10] ; VA=0067BA32
c3_at 0xaa18, 5, call near 0x4a21e8 ; VA=0067BA35
c3_at 0xaa1d, 3, lea esi, [byte ebp - 0x10] ; VA=0067BA3A
c3_at 0xaa20, 3, lea edi, [byte ebx + 0x20] ; VA=0067BA3D
c3_at 0xaa23, 1, db 0xa5 ; VA=0067BA40 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xaa24, 1, db 0xa5 ; VA=0067BA41 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xaa25, 1, db 0xa5 ; VA=0067BA42 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xaa26, 1, db 0xa5 ; VA=0067BA43 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xaa27, 1, pop edi ; VA=0067BA44
c3_at 0xaa28, 1, pop esi ; VA=0067BA45
c3_at 0xaa29, 1, pop ebx ; VA=0067BA46
c3_at 0xaa2a, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0067BA47
c3_at 0xaa2c, 1, pop ebp ; VA=0067BA49
c3_at 0xaa2d, 3, ret 0x24 ; VA=0067BA4A
opaque 0xaa30, 0x27ae4d, 0x3
c3_at 0xaa33, 1, push ebp ; VA=0067BA50
c3_at 0xaa34, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BA51
c3_at 0xaa36, 3, add esp, strict byte -0x10 ; VA=0067BA53
c3_at 0xaa39, 1, push ebx ; VA=0067BA56
c3_at 0xaa3a, 1, push esi ; VA=0067BA57
c3_at 0xaa3b, 1, push edi ; VA=0067BA58
c3_at 0xaa3c, 5, call near 0x705944 ; VA=0067BA59
c3_at 0xaa41, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BA5E
c3_at 0xaa44, 5, call near 0x7101f0 ; VA=0067BA61
c3_at 0xaa49, 6, mov eax, dword [dword eax + 0xe8] ; VA=0067BA66
c3_at 0xaa4f, 6, mov eax, dword [dword eax + 0xb8] ; VA=0067BA6C
c3_at 0xaa55, 5, call near 0x5d90bc ; VA=0067BA72
c3_at 0xaa5a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067BA77
c3_at 0xaa5c, 3, mov eax, dword [byte ebp + 8] ; VA=0067BA79
c3_at 0xaa5f, 3, mov dword [byte ebx + 0x34], eax ; VA=0067BA7C
c3_at 0xaa62, 3, push dword [byte ebp + 0xc] ; VA=0067BA7F
c3_at 0xaa65, 3, push dword [byte ebp + 0x10] ; VA=0067BA82
c3_at 0xaa68, 3, push dword [byte ebp + 0x14] ; VA=0067BA85
c3_at 0xaa6b, 3, push dword [byte ebp + 0x18] ; VA=0067BA88
c3_at 0xaa6e, 3, lea eax, [byte ebp - 0x10] ; VA=0067BA8B
c3_at 0xaa71, 5, call near 0x4a21e8 ; VA=0067BA8E
c3_at 0xaa76, 3, lea esi, [byte ebp - 0x10] ; VA=0067BA93
c3_at 0xaa79, 3, lea edi, [byte ebx + 0x10] ; VA=0067BA96
c3_at 0xaa7c, 1, db 0xa5 ; VA=0067BA99 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xaa7d, 1, db 0xa5 ; VA=0067BA9A OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xaa7e, 1, db 0xa5 ; VA=0067BA9B OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xaa7f, 1, db 0xa5 ; VA=0067BA9C OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xaa80, 3, push dword [byte ebp + 0x1c] ; VA=0067BA9D
c3_at 0xaa83, 3, push dword [byte ebp + 0x20] ; VA=0067BAA0
c3_at 0xaa86, 3, push dword [byte ebp + 0x24] ; VA=0067BAA3
c3_at 0xaa89, 3, push dword [byte ebp + 0x28] ; VA=0067BAA6
c3_at 0xaa8c, 3, lea eax, [byte ebp - 0x10] ; VA=0067BAA9
c3_at 0xaa8f, 5, call near 0x4a21e8 ; VA=0067BAAC
c3_at 0xaa94, 3, lea esi, [byte ebp - 0x10] ; VA=0067BAB1
c3_at 0xaa97, 3, lea edi, [byte ebx + 0x20] ; VA=0067BAB4
c3_at 0xaa9a, 1, db 0xa5 ; VA=0067BAB7 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xaa9b, 1, db 0xa5 ; VA=0067BAB8 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xaa9c, 1, db 0xa5 ; VA=0067BAB9 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xaa9d, 1, db 0xa5 ; VA=0067BABA OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xaa9e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067BABB
c3_at 0xaaa0, 5, call near 0x425a7c ; VA=0067BABD
c3_at 0xaaa5, 1, pop edi ; VA=0067BAC2
c3_at 0xaaa6, 1, pop esi ; VA=0067BAC3
c3_at 0xaaa7, 1, pop ebx ; VA=0067BAC4
c3_at 0xaaa8, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0067BAC5
c3_at 0xaaaa, 1, pop ebp ; VA=0067BAC7
c3_at 0xaaab, 3, ret 0x24 ; VA=0067BAC8
opaque 0xaaae, 0x27aecb, 0x1
c3_at 0xaaaf, 1, push ebp ; VA=0067BACC
c3_at 0xaab0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BACD
c3_at 0xaab2, 3, add esp, strict byte -0x10 ; VA=0067BACF
c3_at 0xaab5, 1, push ebx ; VA=0067BAD2
c3_at 0xaab6, 1, push esi ; VA=0067BAD3
c3_at 0xaab7, 1, push edi ; VA=0067BAD4
c3_at 0xaab8, 5, call near 0x705944 ; VA=0067BAD5
c3_at 0xaabd, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BADA
c3_at 0xaac0, 5, call near 0x7101f0 ; VA=0067BADD
c3_at 0xaac5, 6, mov eax, dword [dword eax + 0xe8] ; VA=0067BAE2
c3_at 0xaacb, 6, mov eax, dword [dword eax + 0xb8] ; VA=0067BAE8
c3_at 0xaad1, 3, mov edx, dword [byte ebp + 8] ; VA=0067BAEE
c3_at 0xaad4, 5, call near 0x5d9008 ; VA=0067BAF1
c3_at 0xaad9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067BAF6
c3_at 0xaadb, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067BAF8
c3_at 0xaadd, 2, je short 0x67bb3e ; VA=0067BAFA
c3_at 0xaadf, 3, mov eax, dword [byte ebp + 0xc] ; VA=0067BAFC
c3_at 0xaae2, 3, mov dword [byte ebx + 0x34], eax ; VA=0067BAFF
c3_at 0xaae5, 3, push dword [byte ebp + 0x10] ; VA=0067BB02
c3_at 0xaae8, 3, push dword [byte ebp + 0x14] ; VA=0067BB05
c3_at 0xaaeb, 3, push dword [byte ebp + 0x18] ; VA=0067BB08
c3_at 0xaaee, 3, push dword [byte ebp + 0x1c] ; VA=0067BB0B
c3_at 0xaaf1, 3, lea eax, [byte ebp - 0x10] ; VA=0067BB0E
c3_at 0xaaf4, 5, call near 0x4a21e8 ; VA=0067BB11
c3_at 0xaaf9, 3, lea esi, [byte ebp - 0x10] ; VA=0067BB16
c3_at 0xaafc, 3, lea edi, [byte ebx + 0x10] ; VA=0067BB19
c3_at 0xaaff, 1, db 0xa5 ; VA=0067BB1C OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xab00, 1, db 0xa5 ; VA=0067BB1D OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xab01, 1, db 0xa5 ; VA=0067BB1E OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xab02, 1, db 0xa5 ; VA=0067BB1F OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xab03, 3, push dword [byte ebp + 0x20] ; VA=0067BB20
c3_at 0xab06, 3, push dword [byte ebp + 0x24] ; VA=0067BB23
c3_at 0xab09, 3, push dword [byte ebp + 0x28] ; VA=0067BB26
c3_at 0xab0c, 3, push dword [byte ebp + 0x2c] ; VA=0067BB29
c3_at 0xab0f, 3, lea eax, [byte ebp - 0x10] ; VA=0067BB2C
c3_at 0xab12, 5, call near 0x4a21e8 ; VA=0067BB2F
c3_at 0xab17, 3, lea esi, [byte ebp - 0x10] ; VA=0067BB34
c3_at 0xab1a, 3, lea edi, [byte ebx + 0x20] ; VA=0067BB37
c3_at 0xab1d, 1, db 0xa5 ; VA=0067BB3A OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xab1e, 1, db 0xa5 ; VA=0067BB3B OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xab1f, 1, db 0xa5 ; VA=0067BB3C OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xab20, 1, db 0xa5 ; VA=0067BB3D OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xab21, 1, pop edi ; VA=0067BB3E
c3_at 0xab22, 1, pop esi ; VA=0067BB3F
c3_at 0xab23, 1, pop ebx ; VA=0067BB40
c3_at 0xab24, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0067BB41
c3_at 0xab26, 1, pop ebp ; VA=0067BB43
c3_at 0xab27, 3, ret 0x28 ; VA=0067BB44
opaque 0xab2a, 0x27af47, 0x1
c3_at 0xab2b, 1, push ebp ; VA=0067BB48
c3_at 0xab2c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BB49
c3_at 0xab2e, 5, call near 0x705944 ; VA=0067BB4B
c3_at 0xab33, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BB50
c3_at 0xab36, 5, call near 0x7101f0 ; VA=0067BB53
c3_at 0xab3b, 6, mov eax, dword [dword eax + 0xe8] ; VA=0067BB58
c3_at 0xab41, 6, mov eax, dword [dword eax + 0xb8] ; VA=0067BB5E
c3_at 0xab47, 3, mov edx, dword [byte ebp + 8] ; VA=0067BB64
c3_at 0xab4a, 5, call near 0x5d9008 ; VA=0067BB67
c3_at 0xab4f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067BB6C
c3_at 0xab51, 2, je short 0x67bb75 ; VA=0067BB6E
c3_at 0xab53, 5, call near 0x404574 ; VA=0067BB70
c3_at 0xab58, 1, pop ebp ; VA=0067BB75
c3_at 0xab59, 3, ret 4 ; VA=0067BB76
opaque 0xab5c, 0x27af79, 0x3
c3_at 0xab5f, 5, call near 0x705944 ; VA=0067BB7C
c3_at 0xab64, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BB81
c3_at 0xab67, 5, call near 0x7101f0 ; VA=0067BB84
c3_at 0xab6c, 6, mov eax, dword [dword eax + 0xe8] ; VA=0067BB89
c3_at 0xab72, 6, mov eax, dword [dword eax + 0xb8] ; VA=0067BB8F
c3_at 0xab78, 5, call near 0x425ddc ; VA=0067BB95
c3_at 0xab7d, 1, ret ; VA=0067BB9A
opaque 0xab7e, 0x27af9b, 0x1
c3_at 0xab7f, 5, call near 0x705944 ; VA=0067BB9C
c3_at 0xab84, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BBA1
c3_at 0xab87, 5, call near 0x7101f0 ; VA=0067BBA4
c3_at 0xab8c, 6, mov eax, dword [dword eax + 0xe8] ; VA=0067BBA9
c3_at 0xab92, 6, mov eax, dword [dword eax + 0xb8] ; VA=0067BBAF
c3_at 0xab98, 5, call near 0x425d38 ; VA=0067BBB5
c3_at 0xab9d, 1, ret ; VA=0067BBBA
opaque 0xab9e, 0x27afbb, 0x1
c3_at 0xab9f, 1, push ebp ; VA=0067BBBC
c3_at 0xaba0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BBBD
c3_at 0xaba2, 5, call near 0x705944 ; VA=0067BBBF
c3_at 0xaba7, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BBC4
c3_at 0xabaa, 5, call near 0x7101f0 ; VA=0067BBC7
c3_at 0xabaf, 6, mov eax, dword [dword eax + 0xe8] ; VA=0067BBCC
c3_at 0xabb5, 6, mov eax, dword [dword eax + 0xb8] ; VA=0067BBD2
c3_at 0xabbb, 3, mov edx, dword [byte ebp + 8] ; VA=0067BBD8
c3_at 0xabbe, 5, call near 0x5d9008 ; VA=0067BBDB
c3_at 0xabc3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067BBE0
c3_at 0xabc5, 2, je short 0x67bbec ; VA=0067BBE2
c3_at 0xabc7, 3, mov eax, dword [byte eax + 0x30] ; VA=0067BBE4
c3_at 0xabca, 5, call near 0x4a96c4 ; VA=0067BBE7
c3_at 0xabcf, 1, pop ebp ; VA=0067BBEC
c3_at 0xabd0, 3, ret 4 ; VA=0067BBED
c3_at 0xabd3, 1, push ebp ; VA=0067BBF0
c3_at 0xabd4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BBF1
c3_at 0xabd6, 5, call near 0x705944 ; VA=0067BBF3
c3_at 0xabdb, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BBF8
c3_at 0xabde, 5, call near 0x7101f0 ; VA=0067BBFB
c3_at 0xabe3, 6, mov eax, dword [dword eax + 0xe8] ; VA=0067BC00
c3_at 0xabe9, 6, mov eax, dword [dword eax + 0xb8] ; VA=0067BC06
c3_at 0xabef, 3, mov edx, dword [byte ebp + 8] ; VA=0067BC0C
c3_at 0xabf2, 5, call near 0x5d9008 ; VA=0067BC0F
c3_at 0xabf7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067BC14
c3_at 0xabf9, 2, je short 0x67bc29 ; VA=0067BC16
c3_at 0xabfb, 3, push dword [byte ebp + 0xc] ; VA=0067BC18
c3_at 0xabfe, 3, push dword [byte ebp + 0x10] ; VA=0067BC1B
c3_at 0xac01, 3, push dword [byte ebp + 0x14] ; VA=0067BC1E
c3_at 0xac04, 3, mov eax, dword [byte eax + 0x30] ; VA=0067BC21
c3_at 0xac07, 5, call near 0x4a9d04 ; VA=0067BC24
c3_at 0xac0c, 1, pop ebp ; VA=0067BC29
c3_at 0xac0d, 3, ret 0x10 ; VA=0067BC2A
opaque 0xac10, 0x27b02d, 0x3
c3_at 0xac13, 1, push ebp ; VA=0067BC30
c3_at 0xac14, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BC31
c3_at 0xac16, 5, call near 0x705944 ; VA=0067BC33
c3_at 0xac1b, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BC38
c3_at 0xac1e, 5, call near 0x7101f0 ; VA=0067BC3B
c3_at 0xac23, 6, mov eax, dword [dword eax + 0xe8] ; VA=0067BC40
c3_at 0xac29, 6, mov eax, dword [dword eax + 0xb8] ; VA=0067BC46
c3_at 0xac2f, 3, mov dl, byte [byte ebp + 8] ; VA=0067BC4C
c3_at 0xac32, 3, mov byte [byte eax + 0x1c], dl ; VA=0067BC4F
c3_at 0xac35, 5, call near 0x705944 ; VA=0067BC52
c3_at 0xac3a, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BC57
c3_at 0xac3d, 5, call near 0x7101f0 ; VA=0067BC5A
c3_at 0xac42, 6, mov eax, dword [dword eax + 0xe8] ; VA=0067BC5F
c3_at 0xac48, 6, mov eax, dword [dword eax + 0xb8] ; VA=0067BC65
c3_at 0xac4e, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067BC6B
c3_at 0xac51, 3, mov dword [byte eax + 0x20], edx ; VA=0067BC6E
c3_at 0xac54, 5, call near 0x705944 ; VA=0067BC71
c3_at 0xac59, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BC76
c3_at 0xac5c, 5, call near 0x7101f0 ; VA=0067BC79
c3_at 0xac61, 6, mov eax, dword [dword eax + 0xe8] ; VA=0067BC7E
c3_at 0xac67, 6, mov eax, dword [dword eax + 0xb8] ; VA=0067BC84
c3_at 0xac6d, 3, mov edx, dword [byte ebp + 0x10] ; VA=0067BC8A
c3_at 0xac70, 3, mov dword [byte eax + 0x24], edx ; VA=0067BC8D
c3_at 0xac73, 5, call near 0x705944 ; VA=0067BC90
c3_at 0xac78, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BC95
c3_at 0xac7b, 5, call near 0x7101f0 ; VA=0067BC98
c3_at 0xac80, 6, mov eax, dword [dword eax + 0xe8] ; VA=0067BC9D
c3_at 0xac86, 6, mov eax, dword [dword eax + 0xb8] ; VA=0067BCA3
c3_at 0xac8c, 3, mov edx, dword [byte ebp + 0x14] ; VA=0067BCA9
c3_at 0xac8f, 3, mov dword [byte eax + 0x28], edx ; VA=0067BCAC
c3_at 0xac92, 1, pop ebp ; VA=0067BCAF
c3_at 0xac93, 3, ret 0x10 ; VA=0067BCB0
opaque 0xac96, 0x27b0b3, 0x1
c3_at 0xac97, 1, push ebp ; VA=0067BCB4
c3_at 0xac98, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BCB5
c3_at 0xac9a, 5, call near 0x705944 ; VA=0067BCB7
c3_at 0xac9f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BCBC
c3_at 0xaca2, 5, call near 0x710248 ; VA=0067BCBF
c3_at 0xaca7, 6, mov edx, dword [dword eax + 0x2c4] ; VA=0067BCC4
c3_at 0xacad, 3, mov eax, dword [byte ebp + 8] ; VA=0067BCCA
c3_at 0xacb0, 5, call near 0x405454 ; VA=0067BCCD
c3_at 0xacb5, 1, pop ebp ; VA=0067BCD2
c3_at 0xacb6, 3, ret 4 ; VA=0067BCD3
opaque 0xacb9, 0x27b0d6, 0x2
c3_at 0xacbb, 1, push ebp ; VA=0067BCD8
c3_at 0xacbc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BCD9
c3_at 0xacbe, 5, call near 0x705944 ; VA=0067BCDB
c3_at 0xacc3, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BCE0
c3_at 0xacc6, 5, call near 0x710248 ; VA=0067BCE3
c3_at 0xaccb, 6, mov edx, dword [dword eax + 0x2c8] ; VA=0067BCE8
c3_at 0xacd1, 3, mov eax, dword [byte ebp + 8] ; VA=0067BCEE
c3_at 0xacd4, 5, call near 0x405454 ; VA=0067BCF1
c3_at 0xacd9, 1, pop ebp ; VA=0067BCF6
c3_at 0xacda, 3, ret 4 ; VA=0067BCF7
opaque 0xacdd, 0x27b0fa, 0x2
c3_at 0xacdf, 1, push ebp ; VA=0067BCFC
c3_at 0xace0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BCFD
c3_at 0xace2, 5, call near 0x705944 ; VA=0067BCFF
c3_at 0xace7, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BD04
c3_at 0xacea, 5, call near 0x710248 ; VA=0067BD07
c3_at 0xacef, 6, mov edx, dword [dword eax + 0x2cc] ; VA=0067BD0C
c3_at 0xacf5, 3, mov eax, dword [byte ebp + 8] ; VA=0067BD12
c3_at 0xacf8, 5, call near 0x405454 ; VA=0067BD15
c3_at 0xacfd, 1, pop ebp ; VA=0067BD1A
c3_at 0xacfe, 3, ret 4 ; VA=0067BD1B
opaque 0xad01, 0x27b11e, 0x2
c3_at 0xad03, 1, push ebp ; VA=0067BD20
c3_at 0xad04, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BD21
c3_at 0xad06, 5, call near 0x705944 ; VA=0067BD23
c3_at 0xad0b, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BD28
c3_at 0xad0e, 5, call near 0x710248 ; VA=0067BD2B
c3_at 0xad13, 6, mov edx, dword [dword eax + 0x2d0] ; VA=0067BD30
c3_at 0xad19, 3, mov eax, dword [byte ebp + 8] ; VA=0067BD36
c3_at 0xad1c, 5, call near 0x405454 ; VA=0067BD39
c3_at 0xad21, 1, pop ebp ; VA=0067BD3E
c3_at 0xad22, 3, ret 4 ; VA=0067BD3F
opaque 0xad25, 0x27b142, 0x2
c3_at 0xad27, 1, push ebp ; VA=0067BD44
c3_at 0xad28, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BD45
c3_at 0xad2a, 5, call near 0x705944 ; VA=0067BD47
c3_at 0xad2f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BD4C
c3_at 0xad32, 5, call near 0x710248 ; VA=0067BD4F
c3_at 0xad37, 6, mov edx, dword [dword eax + 0x2d4] ; VA=0067BD54
c3_at 0xad3d, 3, mov eax, dword [byte ebp + 8] ; VA=0067BD5A
c3_at 0xad40, 5, call near 0x405454 ; VA=0067BD5D
c3_at 0xad45, 1, pop ebp ; VA=0067BD62
c3_at 0xad46, 3, ret 4 ; VA=0067BD63
opaque 0xad49, 0x27b166, 0x2
c3_at 0xad4b, 1, push ebp ; VA=0067BD68
c3_at 0xad4c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BD69
c3_at 0xad4e, 5, call near 0x705944 ; VA=0067BD6B
c3_at 0xad53, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BD70
c3_at 0xad56, 5, call near 0x710248 ; VA=0067BD73
c3_at 0xad5b, 6, mov edx, dword [dword eax + 0x2d8] ; VA=0067BD78
c3_at 0xad61, 3, mov eax, dword [byte ebp + 8] ; VA=0067BD7E
c3_at 0xad64, 5, call near 0x405454 ; VA=0067BD81
c3_at 0xad69, 1, pop ebp ; VA=0067BD86
c3_at 0xad6a, 3, ret 4 ; VA=0067BD87
opaque 0xad6d, 0x27b18a, 0x2
c3_at 0xad6f, 1, push ebp ; VA=0067BD8C
c3_at 0xad70, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BD8D
c3_at 0xad72, 5, call near 0x705944 ; VA=0067BD8F
c3_at 0xad77, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BD94
c3_at 0xad7a, 5, call near 0x710248 ; VA=0067BD97
c3_at 0xad7f, 6, mov edx, dword [dword eax + 0x2e8] ; VA=0067BD9C
c3_at 0xad85, 3, mov eax, dword [byte ebp + 8] ; VA=0067BDA2
c3_at 0xad88, 5, call near 0x405454 ; VA=0067BDA5
c3_at 0xad8d, 1, pop ebp ; VA=0067BDAA
c3_at 0xad8e, 3, ret 4 ; VA=0067BDAB
opaque 0xad91, 0x27b1ae, 0x2
c3_at 0xad93, 1, push ebp ; VA=0067BDB0
c3_at 0xad94, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BDB1
c3_at 0xad96, 5, call near 0x705944 ; VA=0067BDB3
c3_at 0xad9b, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BDB8
c3_at 0xad9e, 5, call near 0x710248 ; VA=0067BDBB
c3_at 0xada3, 6, mov edx, dword [dword eax + 0x2ec] ; VA=0067BDC0
c3_at 0xada9, 3, mov eax, dword [byte ebp + 8] ; VA=0067BDC6
c3_at 0xadac, 5, call near 0x405454 ; VA=0067BDC9
c3_at 0xadb1, 1, pop ebp ; VA=0067BDCE
c3_at 0xadb2, 3, ret 4 ; VA=0067BDCF
opaque 0xadb5, 0x27b1d2, 0x2
c3_at 0xadb7, 1, push ebp ; VA=0067BDD4
c3_at 0xadb8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BDD5
c3_at 0xadba, 5, call near 0x705944 ; VA=0067BDD7
c3_at 0xadbf, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BDDC
c3_at 0xadc2, 5, call near 0x710248 ; VA=0067BDDF
c3_at 0xadc7, 6, mov edx, dword [dword eax + 0x2f0] ; VA=0067BDE4
c3_at 0xadcd, 3, mov eax, dword [byte ebp + 8] ; VA=0067BDEA
c3_at 0xadd0, 5, call near 0x405454 ; VA=0067BDED
c3_at 0xadd5, 1, pop ebp ; VA=0067BDF2
c3_at 0xadd6, 3, ret 4 ; VA=0067BDF3
opaque 0xadd9, 0x27b1f6, 0x2
c3_at 0xaddb, 1, push ebp ; VA=0067BDF8
c3_at 0xaddc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BDF9
c3_at 0xadde, 5, call near 0x705944 ; VA=0067BDFB
c3_at 0xade3, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BE00
c3_at 0xade6, 5, call near 0x710248 ; VA=0067BE03
c3_at 0xadeb, 6, mov edx, dword [dword eax + 0x2f4] ; VA=0067BE08
c3_at 0xadf1, 3, mov eax, dword [byte ebp + 8] ; VA=0067BE0E
c3_at 0xadf4, 5, call near 0x405454 ; VA=0067BE11
c3_at 0xadf9, 1, pop ebp ; VA=0067BE16
c3_at 0xadfa, 3, ret 4 ; VA=0067BE17
opaque 0xadfd, 0x27b21a, 0x2
c3_at 0xadff, 1, push ebp ; VA=0067BE1C
c3_at 0xae00, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BE1D
c3_at 0xae02, 5, call near 0x705944 ; VA=0067BE1F
c3_at 0xae07, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BE24
c3_at 0xae0a, 5, call near 0x710248 ; VA=0067BE27
c3_at 0xae0f, 6, mov edx, dword [dword eax + 0x2f8] ; VA=0067BE2C
c3_at 0xae15, 3, mov eax, dword [byte ebp + 8] ; VA=0067BE32
c3_at 0xae18, 5, call near 0x405454 ; VA=0067BE35
c3_at 0xae1d, 1, pop ebp ; VA=0067BE3A
c3_at 0xae1e, 3, ret 4 ; VA=0067BE3B
opaque 0xae21, 0x27b23e, 0x2
c3_at 0xae23, 1, push ebp ; VA=0067BE40
c3_at 0xae24, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BE41
c3_at 0xae26, 5, call near 0x705944 ; VA=0067BE43
c3_at 0xae2b, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BE48
c3_at 0xae2e, 5, call near 0x710248 ; VA=0067BE4B
c3_at 0xae33, 6, mov edx, dword [dword eax + 0x2fc] ; VA=0067BE50
c3_at 0xae39, 3, mov eax, dword [byte ebp + 8] ; VA=0067BE56
c3_at 0xae3c, 5, call near 0x405454 ; VA=0067BE59
c3_at 0xae41, 1, pop ebp ; VA=0067BE5E
c3_at 0xae42, 3, ret 4 ; VA=0067BE5F
opaque 0xae45, 0x27b262, 0x2
c3_at 0xae47, 1, push ebp ; VA=0067BE64
c3_at 0xae48, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BE65
c3_at 0xae4a, 5, call near 0x705944 ; VA=0067BE67
c3_at 0xae4f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BE6C
c3_at 0xae52, 5, call near 0x710248 ; VA=0067BE6F
c3_at 0xae57, 6, mov edx, dword [dword eax + 0x304] ; VA=0067BE74
c3_at 0xae5d, 3, mov eax, dword [byte ebp + 8] ; VA=0067BE7A
c3_at 0xae60, 5, call near 0x405454 ; VA=0067BE7D
c3_at 0xae65, 1, pop ebp ; VA=0067BE82
c3_at 0xae66, 3, ret 4 ; VA=0067BE83
opaque 0xae69, 0x27b286, 0x2
c3_at 0xae6b, 1, push ebp ; VA=0067BE88
c3_at 0xae6c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BE89
c3_at 0xae6e, 5, call near 0x705944 ; VA=0067BE8B
c3_at 0xae73, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BE90
c3_at 0xae76, 5, call near 0x710248 ; VA=0067BE93
c3_at 0xae7b, 6, mov edx, dword [dword eax + 0x308] ; VA=0067BE98
c3_at 0xae81, 3, mov eax, dword [byte ebp + 8] ; VA=0067BE9E
c3_at 0xae84, 5, call near 0x405454 ; VA=0067BEA1
c3_at 0xae89, 1, pop ebp ; VA=0067BEA6
c3_at 0xae8a, 3, ret 4 ; VA=0067BEA7
opaque 0xae8d, 0x27b2aa, 0x2
c3_at 0xae8f, 1, push ebp ; VA=0067BEAC
c3_at 0xae90, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BEAD
c3_at 0xae92, 5, call near 0x705944 ; VA=0067BEAF
c3_at 0xae97, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BEB4
c3_at 0xae9a, 5, call near 0x710248 ; VA=0067BEB7
c3_at 0xae9f, 6, mov edx, dword [dword eax + 0x30c] ; VA=0067BEBC
c3_at 0xaea5, 3, mov eax, dword [byte ebp + 8] ; VA=0067BEC2
c3_at 0xaea8, 5, call near 0x405454 ; VA=0067BEC5
c3_at 0xaead, 1, pop ebp ; VA=0067BECA
c3_at 0xaeae, 3, ret 4 ; VA=0067BECB
opaque 0xaeb1, 0x27b2ce, 0x2
c3_at 0xaeb3, 1, push ebp ; VA=0067BED0
c3_at 0xaeb4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BED1
c3_at 0xaeb6, 5, call near 0x705944 ; VA=0067BED3
c3_at 0xaebb, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BED8
c3_at 0xaebe, 5, call near 0x710248 ; VA=0067BEDB
c3_at 0xaec3, 6, mov edx, dword [dword eax + 0x310] ; VA=0067BEE0
c3_at 0xaec9, 3, mov eax, dword [byte ebp + 8] ; VA=0067BEE6
c3_at 0xaecc, 5, call near 0x405454 ; VA=0067BEE9
c3_at 0xaed1, 1, pop ebp ; VA=0067BEEE
c3_at 0xaed2, 3, ret 4 ; VA=0067BEEF
opaque 0xaed5, 0x27b2f2, 0x2
c3_at 0xaed7, 1, push ebp ; VA=0067BEF4
c3_at 0xaed8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BEF5
c3_at 0xaeda, 5, call near 0x705944 ; VA=0067BEF7
c3_at 0xaedf, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BEFC
c3_at 0xaee2, 5, call near 0x710248 ; VA=0067BEFF
c3_at 0xaee7, 6, mov edx, dword [dword eax + 0x314] ; VA=0067BF04
c3_at 0xaeed, 3, mov eax, dword [byte ebp + 8] ; VA=0067BF0A
c3_at 0xaef0, 5, call near 0x405454 ; VA=0067BF0D
c3_at 0xaef5, 1, pop ebp ; VA=0067BF12
c3_at 0xaef6, 3, ret 4 ; VA=0067BF13
opaque 0xaef9, 0x27b316, 0x2
c3_at 0xaefb, 1, push ebp ; VA=0067BF18
c3_at 0xaefc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BF19
c3_at 0xaefe, 5, call near 0x705944 ; VA=0067BF1B
c3_at 0xaf03, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BF20
c3_at 0xaf06, 5, call near 0x710248 ; VA=0067BF23
c3_at 0xaf0b, 6, mov edx, dword [dword eax + 0x318] ; VA=0067BF28
c3_at 0xaf11, 3, mov eax, dword [byte ebp + 8] ; VA=0067BF2E
c3_at 0xaf14, 5, call near 0x405454 ; VA=0067BF31
c3_at 0xaf19, 1, pop ebp ; VA=0067BF36
c3_at 0xaf1a, 3, ret 4 ; VA=0067BF37
opaque 0xaf1d, 0x27b33a, 0x2
c3_at 0xaf1f, 1, push ebp ; VA=0067BF3C
c3_at 0xaf20, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BF3D
c3_at 0xaf22, 5, call near 0x705944 ; VA=0067BF3F
c3_at 0xaf27, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BF44
c3_at 0xaf2a, 5, call near 0x710248 ; VA=0067BF47
c3_at 0xaf2f, 6, mov edx, dword [dword eax + 0x31c] ; VA=0067BF4C
c3_at 0xaf35, 3, mov eax, dword [byte ebp + 8] ; VA=0067BF52
c3_at 0xaf38, 5, call near 0x405454 ; VA=0067BF55
c3_at 0xaf3d, 1, pop ebp ; VA=0067BF5A
c3_at 0xaf3e, 3, ret 4 ; VA=0067BF5B
opaque 0xaf41, 0x27b35e, 0x2
c3_at 0xaf43, 1, push ebp ; VA=0067BF60
c3_at 0xaf44, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BF61
c3_at 0xaf46, 5, call near 0x705944 ; VA=0067BF63
c3_at 0xaf4b, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BF68
c3_at 0xaf4e, 5, call near 0x710248 ; VA=0067BF6B
c3_at 0xaf53, 6, mov edx, dword [dword eax + 0x2dc] ; VA=0067BF70
c3_at 0xaf59, 3, mov eax, dword [byte ebp + 8] ; VA=0067BF76
c3_at 0xaf5c, 5, call near 0x405454 ; VA=0067BF79
c3_at 0xaf61, 1, pop ebp ; VA=0067BF7E
c3_at 0xaf62, 3, ret 4 ; VA=0067BF7F
opaque 0xaf65, 0x27b382, 0x2
c3_at 0xaf67, 1, push ebp ; VA=0067BF84
c3_at 0xaf68, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BF85
c3_at 0xaf6a, 5, call near 0x705944 ; VA=0067BF87
c3_at 0xaf6f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BF8C
c3_at 0xaf72, 5, call near 0x710248 ; VA=0067BF8F
c3_at 0xaf77, 6, mov edx, dword [dword eax + 0x2e0] ; VA=0067BF94
c3_at 0xaf7d, 3, mov eax, dword [byte ebp + 8] ; VA=0067BF9A
c3_at 0xaf80, 5, call near 0x405454 ; VA=0067BF9D
c3_at 0xaf85, 1, pop ebp ; VA=0067BFA2
c3_at 0xaf86, 3, ret 4 ; VA=0067BFA3
opaque 0xaf89, 0x27b3a6, 0x2
c3_at 0xaf8b, 1, push ebp ; VA=0067BFA8
c3_at 0xaf8c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BFA9
c3_at 0xaf8e, 5, call near 0x705944 ; VA=0067BFAB
c3_at 0xaf93, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BFB0
c3_at 0xaf96, 5, call near 0x710248 ; VA=0067BFB3
c3_at 0xaf9b, 6, mov edx, dword [dword eax + 0x2e4] ; VA=0067BFB8
c3_at 0xafa1, 3, mov eax, dword [byte ebp + 8] ; VA=0067BFBE
c3_at 0xafa4, 5, call near 0x405454 ; VA=0067BFC1
c3_at 0xafa9, 1, pop ebp ; VA=0067BFC6
c3_at 0xafaa, 3, ret 4 ; VA=0067BFC7
opaque 0xafad, 0x27b3ca, 0x2
c3_at 0xafaf, 1, push ebp ; VA=0067BFCC
c3_at 0xafb0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BFCD
c3_at 0xafb2, 5, call near 0x705944 ; VA=0067BFCF
c3_at 0xafb7, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BFD4
c3_at 0xafba, 5, call near 0x710248 ; VA=0067BFD7
c3_at 0xafbf, 6, mov edx, dword [dword eax + 0x324] ; VA=0067BFDC
c3_at 0xafc5, 3, mov eax, dword [byte ebp + 8] ; VA=0067BFE2
c3_at 0xafc8, 5, call near 0x405454 ; VA=0067BFE5
c3_at 0xafcd, 1, pop ebp ; VA=0067BFEA
c3_at 0xafce, 3, ret 4 ; VA=0067BFEB
opaque 0xafd1, 0x27b3ee, 0x2
c3_at 0xafd3, 1, push ebp ; VA=0067BFF0
c3_at 0xafd4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067BFF1
c3_at 0xafd6, 5, call near 0x705944 ; VA=0067BFF3
c3_at 0xafdb, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067BFF8
c3_at 0xafde, 5, call near 0x710248 ; VA=0067BFFB
c3_at 0xafe3, 6, mov edx, dword [dword eax + 0x328] ; VA=0067C000
c3_at 0xafe9, 3, mov eax, dword [byte ebp + 8] ; VA=0067C006
c3_at 0xafec, 5, call near 0x405454 ; VA=0067C009
c3_at 0xaff1, 1, pop ebp ; VA=0067C00E
c3_at 0xaff2, 3, ret 4 ; VA=0067C00F
opaque 0xaff5, 0x27b412, 0x2
c3_at 0xaff7, 1, push ebp ; VA=0067C014
c3_at 0xaff8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C015
c3_at 0xaffa, 5, call near 0x705944 ; VA=0067C017
c3_at 0xafff, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C01C
c3_at 0xb002, 5, call near 0x710248 ; VA=0067C01F
c3_at 0xb007, 6, mov edx, dword [dword eax + 0x32c] ; VA=0067C024
c3_at 0xb00d, 3, mov eax, dword [byte ebp + 8] ; VA=0067C02A
c3_at 0xb010, 5, call near 0x405454 ; VA=0067C02D
c3_at 0xb015, 1, pop ebp ; VA=0067C032
c3_at 0xb016, 3, ret 4 ; VA=0067C033
opaque 0xb019, 0x27b436, 0x2
c3_at 0xb01b, 1, push ebp ; VA=0067C038
c3_at 0xb01c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C039
c3_at 0xb01e, 5, call near 0x705944 ; VA=0067C03B
c3_at 0xb023, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C040
c3_at 0xb026, 5, call near 0x710248 ; VA=0067C043
c3_at 0xb02b, 6, mov edx, dword [dword eax + 0x330] ; VA=0067C048
c3_at 0xb031, 3, mov eax, dword [byte ebp + 8] ; VA=0067C04E
c3_at 0xb034, 5, call near 0x405454 ; VA=0067C051
c3_at 0xb039, 1, pop ebp ; VA=0067C056
c3_at 0xb03a, 3, ret 4 ; VA=0067C057
opaque 0xb03d, 0x27b45a, 0x2
c3_at 0xb03f, 1, push ebp ; VA=0067C05C
c3_at 0xb040, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C05D
c3_at 0xb042, 5, call near 0x705944 ; VA=0067C05F
c3_at 0xb047, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C064
c3_at 0xb04a, 5, call near 0x710248 ; VA=0067C067
c3_at 0xb04f, 6, mov edx, dword [dword eax + 0x334] ; VA=0067C06C
c3_at 0xb055, 3, mov eax, dword [byte ebp + 8] ; VA=0067C072
c3_at 0xb058, 5, call near 0x405454 ; VA=0067C075
c3_at 0xb05d, 1, pop ebp ; VA=0067C07A
c3_at 0xb05e, 3, ret 4 ; VA=0067C07B
opaque 0xb061, 0x27b47e, 0x2
c3_at 0xb063, 1, push ebp ; VA=0067C080
c3_at 0xb064, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C081
c3_at 0xb066, 5, call near 0x705944 ; VA=0067C083
c3_at 0xb06b, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C088
c3_at 0xb06e, 5, call near 0x710248 ; VA=0067C08B
c3_at 0xb073, 6, mov edx, dword [dword eax + 0x338] ; VA=0067C090
c3_at 0xb079, 3, mov eax, dword [byte ebp + 8] ; VA=0067C096
c3_at 0xb07c, 5, call near 0x405454 ; VA=0067C099
c3_at 0xb081, 1, pop ebp ; VA=0067C09E
c3_at 0xb082, 3, ret 4 ; VA=0067C09F
opaque 0xb085, 0x27b4a2, 0x2
c3_at 0xb087, 1, push ebp ; VA=0067C0A4
c3_at 0xb088, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C0A5
c3_at 0xb08a, 5, call near 0x705944 ; VA=0067C0A7
c3_at 0xb08f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C0AC
c3_at 0xb092, 5, call near 0x710248 ; VA=0067C0AF
c3_at 0xb097, 6, mov edx, dword [dword eax + 0x33c] ; VA=0067C0B4
c3_at 0xb09d, 3, mov eax, dword [byte ebp + 8] ; VA=0067C0BA
c3_at 0xb0a0, 5, call near 0x405454 ; VA=0067C0BD
c3_at 0xb0a5, 1, pop ebp ; VA=0067C0C2
c3_at 0xb0a6, 3, ret 4 ; VA=0067C0C3
opaque 0xb0a9, 0x27b4c6, 0x2
c3_at 0xb0ab, 1, push ebp ; VA=0067C0C8
c3_at 0xb0ac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C0C9
c3_at 0xb0ae, 5, call near 0x705944 ; VA=0067C0CB
c3_at 0xb0b3, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C0D0
c3_at 0xb0b6, 5, call near 0x710248 ; VA=0067C0D3
c3_at 0xb0bb, 6, mov edx, dword [dword eax + 0x340] ; VA=0067C0D8
c3_at 0xb0c1, 3, mov eax, dword [byte ebp + 8] ; VA=0067C0DE
c3_at 0xb0c4, 5, call near 0x405454 ; VA=0067C0E1
c3_at 0xb0c9, 1, pop ebp ; VA=0067C0E6
c3_at 0xb0ca, 3, ret 4 ; VA=0067C0E7
opaque 0xb0cd, 0x27b4ea, 0x2
c3_at 0xb0cf, 1, push ebp ; VA=0067C0EC
c3_at 0xb0d0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C0ED
c3_at 0xb0d2, 5, call near 0x705944 ; VA=0067C0EF
c3_at 0xb0d7, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C0F4
c3_at 0xb0da, 5, call near 0x710248 ; VA=0067C0F7
c3_at 0xb0df, 6, mov edx, dword [dword eax + 0x344] ; VA=0067C0FC
c3_at 0xb0e5, 3, mov eax, dword [byte ebp + 8] ; VA=0067C102
c3_at 0xb0e8, 5, call near 0x405454 ; VA=0067C105
c3_at 0xb0ed, 1, pop ebp ; VA=0067C10A
c3_at 0xb0ee, 3, ret 4 ; VA=0067C10B
opaque 0xb0f1, 0x27b50e, 0x2
c3_at 0xb0f3, 1, push ebp ; VA=0067C110
c3_at 0xb0f4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C111
c3_at 0xb0f6, 5, call near 0x705944 ; VA=0067C113
c3_at 0xb0fb, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C118
c3_at 0xb0fe, 5, call near 0x710248 ; VA=0067C11B
c3_at 0xb103, 5, add eax, strict dword 0x2c4 ; VA=0067C120
c3_at 0xb108, 3, mov edx, dword [byte ebp + 8] ; VA=0067C125
c3_at 0xb10b, 5, call near 0x405454 ; VA=0067C128
c3_at 0xb110, 1, pop ebp ; VA=0067C12D
c3_at 0xb111, 3, ret 4 ; VA=0067C12E
opaque 0xb114, 0x27b531, 0x3
c3_at 0xb117, 1, push ebp ; VA=0067C134
c3_at 0xb118, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C135
c3_at 0xb11a, 5, call near 0x705944 ; VA=0067C137
c3_at 0xb11f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C13C
c3_at 0xb122, 5, call near 0x710248 ; VA=0067C13F
c3_at 0xb127, 5, add eax, strict dword 0x2c8 ; VA=0067C144
c3_at 0xb12c, 3, mov edx, dword [byte ebp + 8] ; VA=0067C149
c3_at 0xb12f, 5, call near 0x405454 ; VA=0067C14C
c3_at 0xb134, 1, pop ebp ; VA=0067C151
c3_at 0xb135, 3, ret 4 ; VA=0067C152
opaque 0xb138, 0x27b555, 0x3
c3_at 0xb13b, 1, push ebp ; VA=0067C158
c3_at 0xb13c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C159
c3_at 0xb13e, 5, call near 0x705944 ; VA=0067C15B
c3_at 0xb143, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C160
c3_at 0xb146, 5, call near 0x710248 ; VA=0067C163
c3_at 0xb14b, 5, add eax, strict dword 0x2cc ; VA=0067C168
c3_at 0xb150, 3, mov edx, dword [byte ebp + 8] ; VA=0067C16D
c3_at 0xb153, 5, call near 0x405454 ; VA=0067C170
c3_at 0xb158, 1, pop ebp ; VA=0067C175
c3_at 0xb159, 3, ret 4 ; VA=0067C176
opaque 0xb15c, 0x27b579, 0x3
c3_at 0xb15f, 1, push ebp ; VA=0067C17C
c3_at 0xb160, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C17D
c3_at 0xb162, 5, call near 0x705944 ; VA=0067C17F
c3_at 0xb167, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C184
c3_at 0xb16a, 5, call near 0x710248 ; VA=0067C187
c3_at 0xb16f, 5, add eax, strict dword 0x2d0 ; VA=0067C18C
c3_at 0xb174, 3, mov edx, dword [byte ebp + 8] ; VA=0067C191
c3_at 0xb177, 5, call near 0x405454 ; VA=0067C194
c3_at 0xb17c, 1, pop ebp ; VA=0067C199
c3_at 0xb17d, 3, ret 4 ; VA=0067C19A
opaque 0xb180, 0x27b59d, 0x3
c3_at 0xb183, 1, push ebp ; VA=0067C1A0
c3_at 0xb184, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C1A1
c3_at 0xb186, 5, call near 0x705944 ; VA=0067C1A3
c3_at 0xb18b, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C1A8
c3_at 0xb18e, 5, call near 0x710248 ; VA=0067C1AB
c3_at 0xb193, 5, add eax, strict dword 0x2d4 ; VA=0067C1B0
c3_at 0xb198, 3, mov edx, dword [byte ebp + 8] ; VA=0067C1B5
c3_at 0xb19b, 5, call near 0x405454 ; VA=0067C1B8
c3_at 0xb1a0, 1, pop ebp ; VA=0067C1BD
c3_at 0xb1a1, 3, ret 4 ; VA=0067C1BE
opaque 0xb1a4, 0x27b5c1, 0x3
c3_at 0xb1a7, 1, push ebp ; VA=0067C1C4
c3_at 0xb1a8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C1C5
c3_at 0xb1aa, 5, call near 0x705944 ; VA=0067C1C7
c3_at 0xb1af, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C1CC
c3_at 0xb1b2, 5, call near 0x710248 ; VA=0067C1CF
c3_at 0xb1b7, 5, add eax, strict dword 0x2d8 ; VA=0067C1D4
c3_at 0xb1bc, 3, mov edx, dword [byte ebp + 8] ; VA=0067C1D9
c3_at 0xb1bf, 5, call near 0x405454 ; VA=0067C1DC
c3_at 0xb1c4, 1, pop ebp ; VA=0067C1E1
c3_at 0xb1c5, 3, ret 4 ; VA=0067C1E2
opaque 0xb1c8, 0x27b5e5, 0x3
c3_at 0xb1cb, 1, push ebp ; VA=0067C1E8
c3_at 0xb1cc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C1E9
c3_at 0xb1ce, 5, call near 0x705944 ; VA=0067C1EB
c3_at 0xb1d3, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C1F0
c3_at 0xb1d6, 5, call near 0x710248 ; VA=0067C1F3
c3_at 0xb1db, 5, add eax, strict dword 0x2e8 ; VA=0067C1F8
c3_at 0xb1e0, 3, mov edx, dword [byte ebp + 8] ; VA=0067C1FD
c3_at 0xb1e3, 5, call near 0x405454 ; VA=0067C200
c3_at 0xb1e8, 1, pop ebp ; VA=0067C205
c3_at 0xb1e9, 3, ret 4 ; VA=0067C206
opaque 0xb1ec, 0x27b609, 0x3
c3_at 0xb1ef, 1, push ebp ; VA=0067C20C
c3_at 0xb1f0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C20D
c3_at 0xb1f2, 5, call near 0x705944 ; VA=0067C20F
c3_at 0xb1f7, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C214
c3_at 0xb1fa, 5, call near 0x710248 ; VA=0067C217
c3_at 0xb1ff, 5, add eax, strict dword 0x2ec ; VA=0067C21C
c3_at 0xb204, 3, mov edx, dword [byte ebp + 8] ; VA=0067C221
c3_at 0xb207, 5, call near 0x405454 ; VA=0067C224
c3_at 0xb20c, 1, pop ebp ; VA=0067C229
c3_at 0xb20d, 3, ret 4 ; VA=0067C22A
opaque 0xb210, 0x27b62d, 0x3
c3_at 0xb213, 1, push ebp ; VA=0067C230
c3_at 0xb214, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C231
c3_at 0xb216, 5, call near 0x705944 ; VA=0067C233
c3_at 0xb21b, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C238
c3_at 0xb21e, 5, call near 0x710248 ; VA=0067C23B
c3_at 0xb223, 5, add eax, strict dword 0x2f0 ; VA=0067C240
c3_at 0xb228, 3, mov edx, dword [byte ebp + 8] ; VA=0067C245
c3_at 0xb22b, 5, call near 0x405454 ; VA=0067C248
c3_at 0xb230, 1, pop ebp ; VA=0067C24D
c3_at 0xb231, 3, ret 4 ; VA=0067C24E
opaque 0xb234, 0x27b651, 0x3
c3_at 0xb237, 1, push ebp ; VA=0067C254
c3_at 0xb238, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C255
c3_at 0xb23a, 5, call near 0x705944 ; VA=0067C257
c3_at 0xb23f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C25C
c3_at 0xb242, 5, call near 0x710248 ; VA=0067C25F
c3_at 0xb247, 5, add eax, strict dword 0x2f4 ; VA=0067C264
c3_at 0xb24c, 3, mov edx, dword [byte ebp + 8] ; VA=0067C269
c3_at 0xb24f, 5, call near 0x405454 ; VA=0067C26C
c3_at 0xb254, 1, pop ebp ; VA=0067C271
c3_at 0xb255, 3, ret 4 ; VA=0067C272
opaque 0xb258, 0x27b675, 0x3
c3_at 0xb25b, 1, push ebp ; VA=0067C278
c3_at 0xb25c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C279
c3_at 0xb25e, 5, call near 0x705944 ; VA=0067C27B
c3_at 0xb263, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C280
c3_at 0xb266, 5, call near 0x710248 ; VA=0067C283
c3_at 0xb26b, 5, add eax, strict dword 0x2f4 ; VA=0067C288
c3_at 0xb270, 3, mov edx, dword [byte ebp + 8] ; VA=0067C28D
c3_at 0xb273, 5, call near 0x405454 ; VA=0067C290
c3_at 0xb278, 1, pop ebp ; VA=0067C295
c3_at 0xb279, 3, ret 4 ; VA=0067C296
opaque 0xb27c, 0x27b699, 0x3
c3_at 0xb27f, 1, push ebp ; VA=0067C29C
c3_at 0xb280, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C29D
c3_at 0xb282, 5, call near 0x705944 ; VA=0067C29F
c3_at 0xb287, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C2A4
c3_at 0xb28a, 5, call near 0x710248 ; VA=0067C2A7
c3_at 0xb28f, 5, add eax, strict dword 0x2fc ; VA=0067C2AC
c3_at 0xb294, 3, mov edx, dword [byte ebp + 8] ; VA=0067C2B1
c3_at 0xb297, 5, call near 0x405454 ; VA=0067C2B4
c3_at 0xb29c, 1, pop ebp ; VA=0067C2B9
c3_at 0xb29d, 3, ret 4 ; VA=0067C2BA
opaque 0xb2a0, 0x27b6bd, 0x3
c3_at 0xb2a3, 1, push ebp ; VA=0067C2C0
c3_at 0xb2a4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C2C1
c3_at 0xb2a6, 5, call near 0x705944 ; VA=0067C2C3
c3_at 0xb2ab, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C2C8
c3_at 0xb2ae, 5, call near 0x710248 ; VA=0067C2CB
c3_at 0xb2b3, 5, add eax, strict dword 0x304 ; VA=0067C2D0
c3_at 0xb2b8, 3, mov edx, dword [byte ebp + 8] ; VA=0067C2D5
c3_at 0xb2bb, 5, call near 0x405454 ; VA=0067C2D8
c3_at 0xb2c0, 1, pop ebp ; VA=0067C2DD
c3_at 0xb2c1, 3, ret 4 ; VA=0067C2DE
opaque 0xb2c4, 0x27b6e1, 0x3
c3_at 0xb2c7, 1, push ebp ; VA=0067C2E4
c3_at 0xb2c8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C2E5
c3_at 0xb2ca, 5, call near 0x705944 ; VA=0067C2E7
c3_at 0xb2cf, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C2EC
c3_at 0xb2d2, 5, call near 0x710248 ; VA=0067C2EF
c3_at 0xb2d7, 5, add eax, strict dword 0x308 ; VA=0067C2F4
c3_at 0xb2dc, 3, mov edx, dword [byte ebp + 8] ; VA=0067C2F9
c3_at 0xb2df, 5, call near 0x405454 ; VA=0067C2FC
c3_at 0xb2e4, 1, pop ebp ; VA=0067C301
c3_at 0xb2e5, 3, ret 4 ; VA=0067C302
opaque 0xb2e8, 0x27b705, 0x3
c3_at 0xb2eb, 1, push ebp ; VA=0067C308
c3_at 0xb2ec, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C309
c3_at 0xb2ee, 5, call near 0x705944 ; VA=0067C30B
c3_at 0xb2f3, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C310
c3_at 0xb2f6, 5, call near 0x710248 ; VA=0067C313
c3_at 0xb2fb, 5, add eax, strict dword 0x30c ; VA=0067C318
c3_at 0xb300, 3, mov edx, dword [byte ebp + 8] ; VA=0067C31D
c3_at 0xb303, 5, call near 0x405454 ; VA=0067C320
c3_at 0xb308, 1, pop ebp ; VA=0067C325
c3_at 0xb309, 3, ret 4 ; VA=0067C326
opaque 0xb30c, 0x27b729, 0x3
c3_at 0xb30f, 1, push ebp ; VA=0067C32C
c3_at 0xb310, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C32D
c3_at 0xb312, 5, call near 0x705944 ; VA=0067C32F
c3_at 0xb317, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C334
c3_at 0xb31a, 5, call near 0x710248 ; VA=0067C337
c3_at 0xb31f, 5, add eax, strict dword 0x310 ; VA=0067C33C
c3_at 0xb324, 3, mov edx, dword [byte ebp + 8] ; VA=0067C341
c3_at 0xb327, 5, call near 0x405454 ; VA=0067C344
c3_at 0xb32c, 1, pop ebp ; VA=0067C349
c3_at 0xb32d, 3, ret 4 ; VA=0067C34A
opaque 0xb330, 0x27b74d, 0x3
c3_at 0xb333, 1, push ebp ; VA=0067C350
c3_at 0xb334, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C351
c3_at 0xb336, 5, call near 0x705944 ; VA=0067C353
c3_at 0xb33b, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C358
c3_at 0xb33e, 5, call near 0x710248 ; VA=0067C35B
c3_at 0xb343, 5, add eax, strict dword 0x314 ; VA=0067C360
c3_at 0xb348, 3, mov edx, dword [byte ebp + 8] ; VA=0067C365
c3_at 0xb34b, 5, call near 0x405454 ; VA=0067C368
c3_at 0xb350, 1, pop ebp ; VA=0067C36D
c3_at 0xb351, 3, ret 4 ; VA=0067C36E
opaque 0xb354, 0x27b771, 0x3
c3_at 0xb357, 1, push ebp ; VA=0067C374
c3_at 0xb358, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C375
c3_at 0xb35a, 5, call near 0x705944 ; VA=0067C377
c3_at 0xb35f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C37C
c3_at 0xb362, 5, call near 0x710248 ; VA=0067C37F
c3_at 0xb367, 5, add eax, strict dword 0x318 ; VA=0067C384
c3_at 0xb36c, 3, mov edx, dword [byte ebp + 8] ; VA=0067C389
c3_at 0xb36f, 5, call near 0x405454 ; VA=0067C38C
c3_at 0xb374, 1, pop ebp ; VA=0067C391
c3_at 0xb375, 3, ret 4 ; VA=0067C392
opaque 0xb378, 0x27b795, 0x3
c3_at 0xb37b, 1, push ebp ; VA=0067C398
c3_at 0xb37c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C399
c3_at 0xb37e, 5, call near 0x705944 ; VA=0067C39B
c3_at 0xb383, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C3A0
c3_at 0xb386, 5, call near 0x710248 ; VA=0067C3A3
c3_at 0xb38b, 5, add eax, strict dword 0x31c ; VA=0067C3A8
c3_at 0xb390, 3, mov edx, dword [byte ebp + 8] ; VA=0067C3AD
c3_at 0xb393, 5, call near 0x405454 ; VA=0067C3B0
c3_at 0xb398, 1, pop ebp ; VA=0067C3B5
c3_at 0xb399, 3, ret 4 ; VA=0067C3B6
opaque 0xb39c, 0x27b7b9, 0x3
c3_at 0xb39f, 1, push ebp ; VA=0067C3BC
c3_at 0xb3a0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C3BD
c3_at 0xb3a2, 5, call near 0x705944 ; VA=0067C3BF
c3_at 0xb3a7, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C3C4
c3_at 0xb3aa, 5, call near 0x710248 ; VA=0067C3C7
c3_at 0xb3af, 5, add eax, strict dword 0x2dc ; VA=0067C3CC
c3_at 0xb3b4, 3, mov edx, dword [byte ebp + 8] ; VA=0067C3D1
c3_at 0xb3b7, 5, call near 0x405454 ; VA=0067C3D4
c3_at 0xb3bc, 1, pop ebp ; VA=0067C3D9
c3_at 0xb3bd, 3, ret 4 ; VA=0067C3DA
opaque 0xb3c0, 0x27b7dd, 0x3
c3_at 0xb3c3, 1, push ebp ; VA=0067C3E0
c3_at 0xb3c4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C3E1
c3_at 0xb3c6, 5, call near 0x705944 ; VA=0067C3E3
c3_at 0xb3cb, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C3E8
c3_at 0xb3ce, 5, call near 0x710248 ; VA=0067C3EB
c3_at 0xb3d3, 5, add eax, strict dword 0x2e0 ; VA=0067C3F0
c3_at 0xb3d8, 3, mov edx, dword [byte ebp + 8] ; VA=0067C3F5
c3_at 0xb3db, 5, call near 0x405454 ; VA=0067C3F8
c3_at 0xb3e0, 1, pop ebp ; VA=0067C3FD
c3_at 0xb3e1, 3, ret 4 ; VA=0067C3FE
opaque 0xb3e4, 0x27b801, 0x3
c3_at 0xb3e7, 1, push ebp ; VA=0067C404
c3_at 0xb3e8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C405
c3_at 0xb3ea, 5, call near 0x705944 ; VA=0067C407
c3_at 0xb3ef, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C40C
c3_at 0xb3f2, 5, call near 0x710248 ; VA=0067C40F
c3_at 0xb3f7, 5, add eax, strict dword 0x2e4 ; VA=0067C414
c3_at 0xb3fc, 3, mov edx, dword [byte ebp + 8] ; VA=0067C419
c3_at 0xb3ff, 5, call near 0x405454 ; VA=0067C41C
c3_at 0xb404, 1, pop ebp ; VA=0067C421
c3_at 0xb405, 3, ret 4 ; VA=0067C422
opaque 0xb408, 0x27b825, 0x3
c3_at 0xb40b, 1, push ebp ; VA=0067C428
c3_at 0xb40c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C429
c3_at 0xb40e, 5, call near 0x705944 ; VA=0067C42B
c3_at 0xb413, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C430
c3_at 0xb416, 5, call near 0x710248 ; VA=0067C433
c3_at 0xb41b, 5, add eax, strict dword 0x324 ; VA=0067C438
c3_at 0xb420, 3, mov edx, dword [byte ebp + 8] ; VA=0067C43D
c3_at 0xb423, 5, call near 0x405454 ; VA=0067C440
c3_at 0xb428, 1, pop ebp ; VA=0067C445
c3_at 0xb429, 3, ret 4 ; VA=0067C446
opaque 0xb42c, 0x27b849, 0x3
c3_at 0xb42f, 1, push ebp ; VA=0067C44C
c3_at 0xb430, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C44D
c3_at 0xb432, 5, call near 0x705944 ; VA=0067C44F
c3_at 0xb437, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C454
c3_at 0xb43a, 5, call near 0x710248 ; VA=0067C457
c3_at 0xb43f, 5, add eax, strict dword 0x328 ; VA=0067C45C
c3_at 0xb444, 3, mov edx, dword [byte ebp + 8] ; VA=0067C461
c3_at 0xb447, 5, call near 0x405454 ; VA=0067C464
c3_at 0xb44c, 1, pop ebp ; VA=0067C469
c3_at 0xb44d, 3, ret 4 ; VA=0067C46A
opaque 0xb450, 0x27b86d, 0x3
c3_at 0xb453, 1, push ebp ; VA=0067C470
c3_at 0xb454, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C471
c3_at 0xb456, 5, call near 0x705944 ; VA=0067C473
c3_at 0xb45b, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C478
c3_at 0xb45e, 5, call near 0x710248 ; VA=0067C47B
c3_at 0xb463, 5, add eax, strict dword 0x32c ; VA=0067C480
c3_at 0xb468, 3, mov edx, dword [byte ebp + 8] ; VA=0067C485
c3_at 0xb46b, 5, call near 0x405454 ; VA=0067C488
c3_at 0xb470, 1, pop ebp ; VA=0067C48D
c3_at 0xb471, 3, ret 4 ; VA=0067C48E
opaque 0xb474, 0x27b891, 0x3
c3_at 0xb477, 1, push ebp ; VA=0067C494
c3_at 0xb478, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C495
c3_at 0xb47a, 5, call near 0x705944 ; VA=0067C497
c3_at 0xb47f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C49C
c3_at 0xb482, 5, call near 0x710248 ; VA=0067C49F
c3_at 0xb487, 5, add eax, strict dword 0x330 ; VA=0067C4A4
c3_at 0xb48c, 3, mov edx, dword [byte ebp + 8] ; VA=0067C4A9
c3_at 0xb48f, 5, call near 0x405454 ; VA=0067C4AC
c3_at 0xb494, 1, pop ebp ; VA=0067C4B1
c3_at 0xb495, 3, ret 4 ; VA=0067C4B2
opaque 0xb498, 0x27b8b5, 0x3
c3_at 0xb49b, 1, push ebp ; VA=0067C4B8
c3_at 0xb49c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C4B9
c3_at 0xb49e, 5, call near 0x705944 ; VA=0067C4BB
c3_at 0xb4a3, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C4C0
c3_at 0xb4a6, 5, call near 0x710248 ; VA=0067C4C3
c3_at 0xb4ab, 5, add eax, strict dword 0x334 ; VA=0067C4C8
c3_at 0xb4b0, 3, mov edx, dword [byte ebp + 8] ; VA=0067C4CD
c3_at 0xb4b3, 5, call near 0x405454 ; VA=0067C4D0
c3_at 0xb4b8, 1, pop ebp ; VA=0067C4D5
c3_at 0xb4b9, 3, ret 4 ; VA=0067C4D6
opaque 0xb4bc, 0x27b8d9, 0x3
c3_at 0xb4bf, 1, push ebp ; VA=0067C4DC
c3_at 0xb4c0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C4DD
c3_at 0xb4c2, 5, call near 0x705944 ; VA=0067C4DF
c3_at 0xb4c7, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C4E4
c3_at 0xb4ca, 5, call near 0x710248 ; VA=0067C4E7
c3_at 0xb4cf, 5, add eax, strict dword 0x338 ; VA=0067C4EC
c3_at 0xb4d4, 3, mov edx, dword [byte ebp + 8] ; VA=0067C4F1
c3_at 0xb4d7, 5, call near 0x405454 ; VA=0067C4F4
c3_at 0xb4dc, 1, pop ebp ; VA=0067C4F9
c3_at 0xb4dd, 3, ret 4 ; VA=0067C4FA
opaque 0xb4e0, 0x27b8fd, 0x3
c3_at 0xb4e3, 1, push ebp ; VA=0067C500
c3_at 0xb4e4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C501
c3_at 0xb4e6, 5, call near 0x705944 ; VA=0067C503
c3_at 0xb4eb, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C508
c3_at 0xb4ee, 5, call near 0x710248 ; VA=0067C50B
c3_at 0xb4f3, 5, add eax, strict dword 0x33c ; VA=0067C510
c3_at 0xb4f8, 3, mov edx, dword [byte ebp + 8] ; VA=0067C515
c3_at 0xb4fb, 5, call near 0x405454 ; VA=0067C518
c3_at 0xb500, 1, pop ebp ; VA=0067C51D
c3_at 0xb501, 3, ret 4 ; VA=0067C51E
opaque 0xb504, 0x27b921, 0x3
c3_at 0xb507, 1, push ebp ; VA=0067C524
c3_at 0xb508, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C525
c3_at 0xb50a, 5, call near 0x705944 ; VA=0067C527
c3_at 0xb50f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C52C
c3_at 0xb512, 5, call near 0x710248 ; VA=0067C52F
c3_at 0xb517, 5, add eax, strict dword 0x340 ; VA=0067C534
c3_at 0xb51c, 3, mov edx, dword [byte ebp + 8] ; VA=0067C539
c3_at 0xb51f, 5, call near 0x405454 ; VA=0067C53C
c3_at 0xb524, 1, pop ebp ; VA=0067C541
c3_at 0xb525, 3, ret 4 ; VA=0067C542
opaque 0xb528, 0x27b945, 0x3
c3_at 0xb52b, 1, push ebp ; VA=0067C548
c3_at 0xb52c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C549
c3_at 0xb52e, 5, call near 0x705944 ; VA=0067C54B
c3_at 0xb533, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C550
c3_at 0xb536, 5, call near 0x710248 ; VA=0067C553
c3_at 0xb53b, 5, add eax, strict dword 0x344 ; VA=0067C558
c3_at 0xb540, 3, mov edx, dword [byte ebp + 8] ; VA=0067C55D
c3_at 0xb543, 5, call near 0x405454 ; VA=0067C560
c3_at 0xb548, 1, pop ebp ; VA=0067C565
c3_at 0xb549, 3, ret 4 ; VA=0067C566
opaque 0xb54c, 0x27b969, 0x3
c3_at 0xb54f, 5, call near 0x4bfa1c ; VA=0067C56C
c3_at 0xb554, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067C571
c3_at 0xb556, 2, je short 0x67c58a ; VA=0067C573
c3_at 0xb558, 5, call near 0x705944 ; VA=0067C575
c3_at 0xb55d, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C57A
c3_at 0xb560, 5, call near 0x710248 ; VA=0067C57D
c3_at 0xb565, 2, mov edx, dword [eax] ; VA=0067C582
c3_at 0xb567, 6, call dword [dword edx + 0xe4] ; VA=0067C584
c3_at 0xb56d, 1, ret ; VA=0067C58A
opaque 0xb56e, 0x27b98b, 0x1
c3_at 0xb56f, 1, push ebp ; VA=0067C58C
c3_at 0xb570, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C58D
c3_at 0xb572, 5, call near 0x705944 ; VA=0067C58F
c3_at 0xb577, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C594
c3_at 0xb57a, 3, mov eax, dword [byte eax + 0x50] ; VA=0067C597
c3_at 0xb57d, 6, mov eax, dword [dword eax + 0xf0] ; VA=0067C59A
c3_at 0xb583, 3, mov edx, dword [byte ebp + 8] ; VA=0067C5A0
c3_at 0xb586, 5, call near 0x5a6908 ; VA=0067C5A3
c3_at 0xb58b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067C5A8
c3_at 0xb58d, 2, je short 0x67c5b1 ; VA=0067C5AA
c3_at 0xb58f, 3, mov eax, dword [byte eax + 0xc] ; VA=0067C5AC
c3_at 0xb592, 2, jmp short 0x67c5b4 ; VA=0067C5AF
c3_at 0xb594, 3, or eax, strict byte 0xffffffff ; VA=0067C5B1
c3_at 0xb597, 1, pop ebp ; VA=0067C5B4
c3_at 0xb598, 3, ret 4 ; VA=0067C5B5
c3_at 0xb59b, 1, push ebp ; VA=0067C5B8
c3_at 0xb59c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C5B9
c3_at 0xb59e, 5, call near 0x705944 ; VA=0067C5BB
c3_at 0xb5a3, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C5C0
c3_at 0xb5a6, 5, call near 0x710248 ; VA=0067C5C3
c3_at 0xb5ab, 3, mov edx, dword [byte ebp + 8] ; VA=0067C5C8
c3_at 0xb5ae, 6, mov dword [dword eax + 0x288], edx ; VA=0067C5CB
c3_at 0xb5b4, 1, pop ebp ; VA=0067C5D1
c3_at 0xb5b5, 3, ret 4 ; VA=0067C5D2
opaque 0xb5b8, 0x27b9d5, 0x3
c3_at 0xb5bb, 1, push ecx ; VA=0067C5D8
c3_at 0xb5bc, 5, call near 0x705944 ; VA=0067C5D9
c3_at 0xb5c1, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C5DE
c3_at 0xb5c4, 5, call near 0x710248 ; VA=0067C5E1
c3_at 0xb5c9, 6, mov eax, dword [dword eax + 0x288] ; VA=0067C5E6
c3_at 0xb5cf, 3, mov dword [esp], eax ; VA=0067C5EC
c3_at 0xb5d2, 3, fld dword [esp] ; VA=0067C5EF
c3_at 0xb5d5, 1, pop edx ; VA=0067C5F2
c3_at 0xb5d6, 1, ret ; VA=0067C5F3
c3_at 0xb5d7, 1, push ebp ; VA=0067C5F4
c3_at 0xb5d8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C5F5
c3_at 0xb5da, 5, call near 0x705944 ; VA=0067C5F7
c3_at 0xb5df, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C5FC
c3_at 0xb5e2, 5, call near 0x710248 ; VA=0067C5FF
c3_at 0xb5e7, 3, mov edx, dword [byte ebp + 8] ; VA=0067C604
c3_at 0xb5ea, 6, mov dword [dword eax + 0x28c], edx ; VA=0067C607
c3_at 0xb5f0, 1, pop ebp ; VA=0067C60D
c3_at 0xb5f1, 3, ret 4 ; VA=0067C60E
opaque 0xb5f4, 0x27ba11, 0x3
c3_at 0xb5f7, 1, push ecx ; VA=0067C614
c3_at 0xb5f8, 5, call near 0x705944 ; VA=0067C615
c3_at 0xb5fd, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C61A
c3_at 0xb600, 5, call near 0x710248 ; VA=0067C61D
c3_at 0xb605, 6, mov eax, dword [dword eax + 0x28c] ; VA=0067C622
c3_at 0xb60b, 3, mov dword [esp], eax ; VA=0067C628
c3_at 0xb60e, 3, fld dword [esp] ; VA=0067C62B
c3_at 0xb611, 1, pop edx ; VA=0067C62E
c3_at 0xb612, 1, ret ; VA=0067C62F
c3_at 0xb613, 1, push ebp ; VA=0067C630
c3_at 0xb614, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C631
c3_at 0xb616, 5, call near 0x705944 ; VA=0067C633
c3_at 0xb61b, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C638
c3_at 0xb61e, 5, call near 0x710248 ; VA=0067C63B
c3_at 0xb623, 3, mov edx, dword [byte ebp + 8] ; VA=0067C640
c3_at 0xb626, 6, mov dword [dword eax + 0x290], edx ; VA=0067C643
c3_at 0xb62c, 1, pop ebp ; VA=0067C649
c3_at 0xb62d, 3, ret 4 ; VA=0067C64A
opaque 0xb630, 0x27ba4d, 0x3
c3_at 0xb633, 1, push ecx ; VA=0067C650
c3_at 0xb634, 5, call near 0x705944 ; VA=0067C651
c3_at 0xb639, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C656
c3_at 0xb63c, 5, call near 0x710248 ; VA=0067C659
c3_at 0xb641, 6, mov eax, dword [dword eax + 0x290] ; VA=0067C65E
c3_at 0xb647, 3, mov dword [esp], eax ; VA=0067C664
c3_at 0xb64a, 3, fld dword [esp] ; VA=0067C667
c3_at 0xb64d, 1, pop edx ; VA=0067C66A
c3_at 0xb64e, 1, ret ; VA=0067C66B
c3_at 0xb64f, 5, call near 0x705944 ; VA=0067C66C
c3_at 0xb654, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C671
c3_at 0xb657, 5, call near 0x710248 ; VA=0067C674
c3_at 0xb65c, 6, mov eax, dword [dword eax + 0x348] ; VA=0067C679
c3_at 0xb662, 1, ret ; VA=0067C67F
c3_at 0xb663, 1, push ebp ; VA=0067C680
c3_at 0xb664, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C681
c3_at 0xb666, 5, call near 0x705944 ; VA=0067C683
c3_at 0xb66b, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C688
c3_at 0xb66e, 5, call near 0x710248 ; VA=0067C68B
c3_at 0xb673, 3, mov edx, dword [byte ebp + 8] ; VA=0067C690
c3_at 0xb676, 6, mov dword [dword eax + 0x348], edx ; VA=0067C693
c3_at 0xb67c, 1, pop ebp ; VA=0067C699
c3_at 0xb67d, 3, ret 4 ; VA=0067C69A
opaque 0xb680, 0x27ba9d, 0x3
c3_at 0xb683, 5, call near 0x705944 ; VA=0067C6A0
c3_at 0xb688, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C6A5
c3_at 0xb68b, 3, mov eax, dword [byte eax + 0x50] ; VA=0067C6A8
c3_at 0xb68e, 3, mov eax, dword [byte eax + 0x68] ; VA=0067C6AB
c3_at 0xb691, 3, mov eax, dword [byte eax + 0x1c] ; VA=0067C6AE
c3_at 0xb694, 5, call near 0x87105c ; VA=0067C6B1
c3_at 0xb699, 1, ret ; VA=0067C6B6
opaque 0xb69a, 0x27bab7, 0x1
c3_at 0xb69b, 5, call near 0x705944 ; VA=0067C6B8
c3_at 0xb6a0, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C6BD
c3_at 0xb6a3, 3, mov eax, dword [byte eax + 0x50] ; VA=0067C6C0
c3_at 0xb6a6, 3, mov eax, dword [byte eax + 0x68] ; VA=0067C6C3
c3_at 0xb6a9, 3, mov eax, dword [byte eax + 0x1c] ; VA=0067C6C6
c3_at 0xb6ac, 5, call near 0x8710c8 ; VA=0067C6C9
c3_at 0xb6b1, 1, ret ; VA=0067C6CE
opaque 0xb6b2, 0x27bacf, 0x1
c3_at 0xb6b3, 5, call near 0x705944 ; VA=0067C6D0
c3_at 0xb6b8, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C6D5
c3_at 0xb6bb, 3, mov eax, dword [byte eax + 0x50] ; VA=0067C6D8
c3_at 0xb6be, 3, mov eax, dword [byte eax + 0x68] ; VA=0067C6DB
c3_at 0xb6c1, 3, mov eax, dword [byte eax + 0x1c] ; VA=0067C6DE
c3_at 0xb6c4, 3, mov eax, dword [byte eax + 0x38] ; VA=0067C6E1
c3_at 0xb6c7, 5, call near 0x4f1a18 ; VA=0067C6E4
c3_at 0xb6cc, 1, ret ; VA=0067C6E9
opaque 0xb6cd, 0x27baea, 0x2
c3_at 0xb6cf, 5, call near 0x705944 ; VA=0067C6EC
c3_at 0xb6d4, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C6F1
c3_at 0xb6d7, 7, mov byte [dword eax + 0x17d], strict byte 1 ; VA=0067C6F4
c3_at 0xb6de, 1, ret ; VA=0067C6FB
c3_at 0xb6df, 1, push ebp ; VA=0067C6FC
c3_at 0xb6e0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C6FD
c3_at 0xb6e2, 3, add esp, strict byte -0x24 ; VA=0067C6FF
c3_at 0xb6e5, 1, push ebx ; VA=0067C702
c3_at 0xb6e6, 1, push esi ; VA=0067C703
c3_at 0xb6e7, 3, mov esi, dword [byte ebp + 0xc] ; VA=0067C704
c3_at 0xb6ea, 3, mov ebx, dword [byte ebp + 8] ; VA=0067C707
c3_at 0xb6ed, 3, lea ecx, [byte ebp - 0x10] ; VA=0067C70A
c3_at 0xb6f0, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0067C70D
c3_at 0xb6f2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067C70F
c3_at 0xb6f4, 5, call near 0x423680 ; VA=0067C711
c3_at 0xb6f9, 3, lea edx, [byte ebp - 0x10] ; VA=0067C716
c3_at 0xb6fc, 3, lea ecx, [byte ebp - 8] ; VA=0067C719
c3_at 0xb6ff, 5, mov eax, dword [dword 0x8fc6ac] ; VA=0067C71C
c3_at 0xb704, 2, mov eax, dword [eax] ; VA=0067C721
c3_at 0xb706, 3, mov eax, dword [byte eax + 0x44] ; VA=0067C723
c3_at 0xb709, 5, call near 0x48b64c ; VA=0067C726
c3_at 0xb70e, 3, mov eax, dword [byte ebp - 8] ; VA=0067C72B
c3_at 0xb711, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=0067C72E
c3_at 0xb713, 3, shl eax, strict byte 0x10 ; VA=0067C730
c3_at 0xb716, 2, c3rr 0x2b, eax, edx ; sub eax, edx ; VA=0067C733
c3_at 0xb718, 3, mov dword [byte ebp - 0x14], eax ; VA=0067C735
c3_at 0xb71b, 3, fild dword [byte ebp - 0x14] ; VA=0067C738
c3_at 0xb71e, 3, db 0xdb,0x7d,0xe0 ; VA=0067C73B OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb721, 1, wait ; VA=0067C73E
c3_at 0xb722, 5, mov eax, dword [dword 0x8fcd5c] ; VA=0067C73F
c3_at 0xb727, 2, mov eax, dword [eax] ; VA=0067C744
c3_at 0xb729, 5, call near 0x47a1d0 ; VA=0067C746
c3_at 0xb72e, 3, mov dword [byte ebp - 0x24], eax ; VA=0067C74B
c3_at 0xb731, 3, fild dword [byte ebp - 0x24] ; VA=0067C74E
c3_at 0xb734, 3, db 0xdb,0x6d,0xe0 ; VA=0067C751 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb737, 2, fdivrp st1 ; VA=0067C754
c3_at 0xb739, 3, add esp, strict byte -4 ; VA=0067C756
c3_at 0xb73c, 3, fstp dword [esp] ; VA=0067C759
c3_at 0xb73f, 1, wait ; VA=0067C75C
c3_at 0xb740, 5, call near 0x4a6a5c ; VA=0067C75D
c3_at 0xb745, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067C762
c3_at 0xb747, 3, lea ecx, [byte ebp - 0x10] ; VA=0067C764
c3_at 0xb74a, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0067C767
c3_at 0xb74c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067C769
c3_at 0xb74e, 5, call near 0x423680 ; VA=0067C76B
c3_at 0xb753, 3, lea edx, [byte ebp - 0x10] ; VA=0067C770
c3_at 0xb756, 3, lea ecx, [byte ebp - 8] ; VA=0067C773
c3_at 0xb759, 5, mov eax, dword [dword 0x8fc6ac] ; VA=0067C776
c3_at 0xb75e, 2, mov eax, dword [eax] ; VA=0067C77B
c3_at 0xb760, 3, mov eax, dword [byte eax + 0x44] ; VA=0067C77D
c3_at 0xb763, 5, call near 0x48b64c ; VA=0067C780
c3_at 0xb768, 3, mov eax, dword [byte ebp - 4] ; VA=0067C785
c3_at 0xb76b, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=0067C788
c3_at 0xb76d, 3, shl eax, strict byte 0x10 ; VA=0067C78A
c3_at 0xb770, 2, c3rr 0x2b, eax, edx ; sub eax, edx ; VA=0067C78D
c3_at 0xb772, 3, mov dword [byte ebp - 0x14], eax ; VA=0067C78F
c3_at 0xb775, 3, fild dword [byte ebp - 0x14] ; VA=0067C792
c3_at 0xb778, 3, db 0xdb,0x7d,0xe0 ; VA=0067C795 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb77b, 1, wait ; VA=0067C798
c3_at 0xb77c, 5, mov eax, dword [dword 0x8fcd5c] ; VA=0067C799
c3_at 0xb781, 2, mov eax, dword [eax] ; VA=0067C79E
c3_at 0xb783, 5, call near 0x47a1c4 ; VA=0067C7A0
c3_at 0xb788, 3, mov dword [byte ebp - 0x24], eax ; VA=0067C7A5
c3_at 0xb78b, 3, fild dword [byte ebp - 0x24] ; VA=0067C7A8
c3_at 0xb78e, 3, db 0xdb,0x6d,0xe0 ; VA=0067C7AB OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb791, 2, fdivrp st1 ; VA=0067C7AE
c3_at 0xb793, 3, add esp, strict byte -4 ; VA=0067C7B0
c3_at 0xb796, 3, fstp dword [esp] ; VA=0067C7B3
c3_at 0xb799, 1, wait ; VA=0067C7B6
c3_at 0xb79a, 5, call near 0x4a6a5c ; VA=0067C7B7
c3_at 0xb79f, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0067C7BC
c3_at 0xb7a1, 2, push strict byte 0 ; VA=0067C7BE
c3_at 0xb7a3, 2, push strict byte 0 ; VA=0067C7C0
c3_at 0xb7a5, 1, push esi ; VA=0067C7C2
c3_at 0xb7a6, 1, push ebx ; VA=0067C7C3
c3_at 0xb7a7, 5, push strict dword 0x8001 ; VA=0067C7C4
c3_at 0xb7ac, 5, call near 0x408efc ; VA=0067C7C9
c3_at 0xb7b1, 1, pop esi ; VA=0067C7CE
c3_at 0xb7b2, 1, pop ebx ; VA=0067C7CF
c3_at 0xb7b3, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0067C7D0
c3_at 0xb7b5, 1, pop ebp ; VA=0067C7D2
c3_at 0xb7b6, 3, ret 8 ; VA=0067C7D3
opaque 0xb7b9, 0x27bbd6, 0x2
c3_at 0xb7bb, 1, push ebp ; VA=0067C7D8
c3_at 0xb7bc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C7D9
c3_at 0xb7be, 1, push ebx ; VA=0067C7DB
c3_at 0xb7bf, 1, push esi ; VA=0067C7DC
c3_at 0xb7c0, 5, call near 0x705944 ; VA=0067C7DD
c3_at 0xb7c5, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C7E2
c3_at 0xb7c8, 3, mov eax, dword [byte eax + 0x50] ; VA=0067C7E5
c3_at 0xb7cb, 3, mov eax, dword [byte eax + 0x68] ; VA=0067C7E8
c3_at 0xb7ce, 3, mov eax, dword [byte eax + 0x1c] ; VA=0067C7EB
c3_at 0xb7d1, 3, mov eax, dword [byte eax + 0x38] ; VA=0067C7EE
c3_at 0xb7d4, 3, mov eax, dword [byte eax + 0x34] ; VA=0067C7F1
c3_at 0xb7d7, 3, mov edx, dword [byte ebp + 8] ; VA=0067C7F4
c3_at 0xb7da, 5, call near 0x4f0d48 ; VA=0067C7F7
c3_at 0xb7df, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067C7FC
c3_at 0xb7e1, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067C7FE
c3_at 0xb7e3, 6, je near 0x67c88c ; VA=0067C800
c3_at 0xb7e9, 3, mov eax, dword [byte ebx + 0x18] ; VA=0067C806
c3_at 0xb7ec, 5, call near 0x4ef158 ; VA=0067C809
c3_at 0xb7f1, 5, call near 0x4ed140 ; VA=0067C80E
c3_at 0xb7f6, 2, c3rr 0x84, al, al ; test al, al ; VA=0067C813
c3_at 0xb7f8, 2, jne short 0x67c86d ; VA=0067C815
c3_at 0xb7fa, 5, call near 0x4bfa1c ; VA=0067C817
c3_at 0xb7ff, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067C81C
c3_at 0xb801, 2, jne short 0x67c848 ; VA=0067C81E
c3_at 0xb803, 5, call near 0x705944 ; VA=0067C820
c3_at 0xb808, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C825
c3_at 0xb80b, 5, call near 0x710070 ; VA=0067C828
c3_at 0xb810, 4, cmp dword [byte eax + 0x50], strict byte 0 ; VA=0067C82D
c3_at 0xb814, 2, je short 0x67c848 ; VA=0067C831
c3_at 0xb816, 5, call near 0x705944 ; VA=0067C833
c3_at 0xb81b, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C838
c3_at 0xb81e, 5, call near 0x710070 ; VA=0067C83B
c3_at 0xb823, 3, mov eax, dword [byte eax + 0x50] ; VA=0067C840
c3_at 0xb826, 3, mov esi, dword [byte eax + 0x20] ; VA=0067C843
c3_at 0xb829, 2, jmp short 0x67c84a ; VA=0067C846
c3_at 0xb82b, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=0067C848
c3_at 0xb82d, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0067C84A
c3_at 0xb82f, 2, je short 0x67c855 ; VA=0067C84C
c3_at 0xb831, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067C84E
c3_at 0xb833, 5, call near 0x4c0464 ; VA=0067C850
c3_at 0xb838, 3, mov eax, dword [byte ebx + 0x18] ; VA=0067C855
c3_at 0xb83b, 5, call near 0x4ef158 ; VA=0067C858
c3_at 0xb840, 2, mov edx, dword [eax] ; VA=0067C85D
c3_at 0xb842, 3, call dword [byte edx + 0x14] ; VA=0067C85F
c3_at 0xb845, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0067C862
c3_at 0xb847, 2, je short 0x67c86d ; VA=0067C864
c3_at 0xb849, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067C866
c3_at 0xb84b, 5, call near 0x4c04c8 ; VA=0067C868
c3_at 0xb850, 3, mov eax, dword [byte ebx + 0x18] ; VA=0067C86D
c3_at 0xb853, 5, call near 0x4ef158 ; VA=0067C870
c3_at 0xb858, 3, fild dword [byte eax + 0x5c] ; VA=0067C875
c3_at 0xb85b, 3, mov eax, dword [byte ebx + 0x20] ; VA=0067C878
c3_at 0xb85e, 3, fmul dword [byte eax + 0x1c] ; VA=0067C87B
c3_at 0xb861, 3, add esp, strict byte -4 ; VA=0067C87E
c3_at 0xb864, 3, fstp dword [esp] ; VA=0067C881
c3_at 0xb867, 1, wait ; VA=0067C884
c3_at 0xb868, 5, call near 0x4a6a5c ; VA=0067C885
c3_at 0xb86d, 2, jmp short 0x67c88e ; VA=0067C88A
c3_at 0xb86f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067C88C
c3_at 0xb871, 1, pop esi ; VA=0067C88E
c3_at 0xb872, 1, pop ebx ; VA=0067C88F
c3_at 0xb873, 1, pop ebp ; VA=0067C890
c3_at 0xb874, 3, ret 4 ; VA=0067C891
c3_at 0xb877, 1, push ebp ; VA=0067C894
c3_at 0xb878, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C895
c3_at 0xb87a, 1, push ebx ; VA=0067C897
c3_at 0xb87b, 1, push esi ; VA=0067C898
c3_at 0xb87c, 5, call near 0x705944 ; VA=0067C899
c3_at 0xb881, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C89E
c3_at 0xb884, 3, mov eax, dword [byte eax + 0x50] ; VA=0067C8A1
c3_at 0xb887, 3, mov eax, dword [byte eax + 0x68] ; VA=0067C8A4
c3_at 0xb88a, 3, mov eax, dword [byte eax + 0x1c] ; VA=0067C8A7
c3_at 0xb88d, 3, mov eax, dword [byte eax + 0x38] ; VA=0067C8AA
c3_at 0xb890, 3, mov eax, dword [byte eax + 0x34] ; VA=0067C8AD
c3_at 0xb893, 3, mov edx, dword [byte ebp + 8] ; VA=0067C8B0
c3_at 0xb896, 5, call near 0x4f0d48 ; VA=0067C8B3
c3_at 0xb89b, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067C8B8
c3_at 0xb89d, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067C8BA
c3_at 0xb89f, 6, je near 0x67c948 ; VA=0067C8BC
c3_at 0xb8a5, 3, mov eax, dword [byte ebx + 0x18] ; VA=0067C8C2
c3_at 0xb8a8, 5, call near 0x4ef158 ; VA=0067C8C5
c3_at 0xb8ad, 5, call near 0x4ed140 ; VA=0067C8CA
c3_at 0xb8b2, 2, c3rr 0x84, al, al ; test al, al ; VA=0067C8CF
c3_at 0xb8b4, 2, jne short 0x67c929 ; VA=0067C8D1
c3_at 0xb8b6, 5, call near 0x4bfa1c ; VA=0067C8D3
c3_at 0xb8bb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067C8D8
c3_at 0xb8bd, 2, jne short 0x67c904 ; VA=0067C8DA
c3_at 0xb8bf, 5, call near 0x705944 ; VA=0067C8DC
c3_at 0xb8c4, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C8E1
c3_at 0xb8c7, 5, call near 0x710070 ; VA=0067C8E4
c3_at 0xb8cc, 4, cmp dword [byte eax + 0x50], strict byte 0 ; VA=0067C8E9
c3_at 0xb8d0, 2, je short 0x67c904 ; VA=0067C8ED
c3_at 0xb8d2, 5, call near 0x705944 ; VA=0067C8EF
c3_at 0xb8d7, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C8F4
c3_at 0xb8da, 5, call near 0x710070 ; VA=0067C8F7
c3_at 0xb8df, 3, mov eax, dword [byte eax + 0x50] ; VA=0067C8FC
c3_at 0xb8e2, 3, mov esi, dword [byte eax + 0x20] ; VA=0067C8FF
c3_at 0xb8e5, 2, jmp short 0x67c906 ; VA=0067C902
c3_at 0xb8e7, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=0067C904
c3_at 0xb8e9, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0067C906
c3_at 0xb8eb, 2, je short 0x67c911 ; VA=0067C908
c3_at 0xb8ed, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067C90A
c3_at 0xb8ef, 5, call near 0x4c0464 ; VA=0067C90C
c3_at 0xb8f4, 3, mov eax, dword [byte ebx + 0x18] ; VA=0067C911
c3_at 0xb8f7, 5, call near 0x4ef158 ; VA=0067C914
c3_at 0xb8fc, 2, mov edx, dword [eax] ; VA=0067C919
c3_at 0xb8fe, 3, call dword [byte edx + 0x14] ; VA=0067C91B
c3_at 0xb901, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0067C91E
c3_at 0xb903, 2, je short 0x67c929 ; VA=0067C920
c3_at 0xb905, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067C922
c3_at 0xb907, 5, call near 0x4c04c8 ; VA=0067C924
c3_at 0xb90c, 3, mov eax, dword [byte ebx + 0x18] ; VA=0067C929
c3_at 0xb90f, 5, call near 0x4ef158 ; VA=0067C92C
c3_at 0xb914, 3, fild dword [byte eax + 0x60] ; VA=0067C931
c3_at 0xb917, 3, mov eax, dword [byte ebx + 0x20] ; VA=0067C934
c3_at 0xb91a, 3, fmul dword [byte eax + 0x20] ; VA=0067C937
c3_at 0xb91d, 3, add esp, strict byte -4 ; VA=0067C93A
c3_at 0xb920, 3, fstp dword [esp] ; VA=0067C93D
c3_at 0xb923, 1, wait ; VA=0067C940
c3_at 0xb924, 5, call near 0x4a6a5c ; VA=0067C941
c3_at 0xb929, 2, jmp short 0x67c94a ; VA=0067C946
c3_at 0xb92b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067C948
c3_at 0xb92d, 1, pop esi ; VA=0067C94A
c3_at 0xb92e, 1, pop ebx ; VA=0067C94B
c3_at 0xb92f, 1, pop ebp ; VA=0067C94C
c3_at 0xb930, 3, ret 4 ; VA=0067C94D
c3_at 0xb933, 1, push ebp ; VA=0067C950
c3_at 0xb934, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C951
c3_at 0xb936, 3, push dword [byte ebp + 0xc] ; VA=0067C953
c3_at 0xb939, 5, call near 0x705944 ; VA=0067C956
c3_at 0xb93e, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C95B
c3_at 0xb941, 5, call near 0x710248 ; VA=0067C95E
c3_at 0xb946, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=0067C963
c3_at 0xb948, 3, mov edx, dword [byte ebp + 8] ; VA=0067C965
c3_at 0xb94b, 5, call near 0x770ff8 ; VA=0067C968
c3_at 0xb950, 1, pop ebp ; VA=0067C96D
c3_at 0xb951, 3, ret 8 ; VA=0067C96E
opaque 0xb954, 0x27bd71, 0x3
c3_at 0xb957, 1, push ebp ; VA=0067C974
c3_at 0xb958, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C975
c3_at 0xb95a, 5, call near 0x705944 ; VA=0067C977
c3_at 0xb95f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C97C
c3_at 0xb962, 5, call near 0x710248 ; VA=0067C97F
c3_at 0xb967, 3, mov edx, dword [byte ebp + 8] ; VA=0067C984
c3_at 0xb96a, 5, call near 0x7712ac ; VA=0067C987
c3_at 0xb96f, 1, pop ebp ; VA=0067C98C
c3_at 0xb970, 3, ret 4 ; VA=0067C98D
c3_at 0xb973, 1, push ecx ; VA=0067C990
c3_at 0xb974, 5, call near 0x705944 ; VA=0067C991
c3_at 0xb979, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C996
c3_at 0xb97c, 5, call near 0x710248 ; VA=0067C999
c3_at 0xb981, 5, call near 0x7712d4 ; VA=0067C99E
c3_at 0xb986, 3, fstp dword [esp] ; VA=0067C9A3
c3_at 0xb989, 1, wait ; VA=0067C9A6
c3_at 0xb98a, 3, fld dword [esp] ; VA=0067C9A7
c3_at 0xb98d, 1, pop edx ; VA=0067C9AA
c3_at 0xb98e, 1, ret ; VA=0067C9AB
c3_at 0xb98f, 1, push ebp ; VA=0067C9AC
c3_at 0xb990, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C9AD
c3_at 0xb992, 3, mov al, byte [byte ebp + 0x10] ; VA=0067C9AF
c3_at 0xb995, 1, push eax ; VA=0067C9B2
c3_at 0xb996, 5, call near 0x705944 ; VA=0067C9B3
c3_at 0xb99b, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C9B8
c3_at 0xb99e, 5, call near 0x710248 ; VA=0067C9BB
c3_at 0xb9a3, 3, mov cl, byte [byte ebp + 0xc] ; VA=0067C9C0
c3_at 0xb9a6, 3, mov edx, dword [byte ebp + 8] ; VA=0067C9C3
c3_at 0xb9a9, 5, call near 0x770d44 ; VA=0067C9C6
c3_at 0xb9ae, 1, pop ebp ; VA=0067C9CB
c3_at 0xb9af, 3, ret 0xc ; VA=0067C9CC
opaque 0xb9b2, 0x27bdcf, 0x1
c3_at 0xb9b3, 1, push ebp ; VA=0067C9D0
c3_at 0xb9b4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067C9D1
c3_at 0xb9b6, 5, call near 0x705944 ; VA=0067C9D3
c3_at 0xb9bb, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C9D8
c3_at 0xb9be, 5, call near 0x710248 ; VA=0067C9DB
c3_at 0xb9c3, 3, mov edx, dword [byte ebp + 8] ; VA=0067C9E0
c3_at 0xb9c6, 5, call near 0x770d94 ; VA=0067C9E3
c3_at 0xb9cb, 1, pop ebp ; VA=0067C9E8
c3_at 0xb9cc, 3, ret 4 ; VA=0067C9E9
c3_at 0xb9cf, 5, call near 0x705944 ; VA=0067C9EC
c3_at 0xb9d4, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067C9F1
c3_at 0xb9d7, 5, call near 0x710248 ; VA=0067C9F4
c3_at 0xb9dc, 5, call near 0x770dd0 ; VA=0067C9F9
c3_at 0xb9e1, 1, ret ; VA=0067C9FE
opaque 0xb9e2, 0x27bdff, 0x1
c3_at 0xb9e3, 5, call near 0x705944 ; VA=0067CA00
c3_at 0xb9e8, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067CA05
c3_at 0xb9eb, 5, call near 0x710248 ; VA=0067CA08
c3_at 0xb9f0, 5, call near 0x770ddc ; VA=0067CA0D
c3_at 0xb9f5, 1, ret ; VA=0067CA12
opaque 0xb9f6, 0x27be13, 0x1
c3_at 0xb9f7, 1, push ebp ; VA=0067CA14
c3_at 0xb9f8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067CA15
c3_at 0xb9fa, 5, call near 0x705944 ; VA=0067CA17
c3_at 0xb9ff, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067CA1C
c3_at 0xba02, 5, call near 0x710248 ; VA=0067CA1F
c3_at 0xba07, 3, mov edx, dword [byte ebp + 8] ; VA=0067CA24
c3_at 0xba0a, 5, call near 0x770de8 ; VA=0067CA27
c3_at 0xba0f, 1, pop ebp ; VA=0067CA2C
c3_at 0xba10, 3, ret 4 ; VA=0067CA2D
c3_at 0xba13, 5, call near 0x705944 ; VA=0067CA30
c3_at 0xba18, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067CA35
c3_at 0xba1b, 5, call near 0x710248 ; VA=0067CA38
c3_at 0xba20, 5, call near 0x770df4 ; VA=0067CA3D
c3_at 0xba25, 1, ret ; VA=0067CA42
opaque 0xba26, 0x27be43, 0x1
c3_at 0xba27, 1, push ebp ; VA=0067CA44
c3_at 0xba28, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067CA45
c3_at 0xba2a, 1, push ebx ; VA=0067CA47
c3_at 0xba2b, 5, call near 0x705944 ; VA=0067CA48
c3_at 0xba30, 3, mov edx, dword [byte ebp + 8] ; VA=0067CA4D
c3_at 0xba33, 5, call near 0x7061c8 ; VA=0067CA50
c3_at 0xba38, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067CA55
c3_at 0xba3a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067CA57
c3_at 0xba3c, 2, je short 0x67ca9b ; VA=0067CA59
c3_at 0xba3e, 5, call near 0x705944 ; VA=0067CA5B
c3_at 0xba43, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067CA60
c3_at 0xba46, 5, call near 0x710248 ; VA=0067CA63
c3_at 0xba4b, 6, mov eax, dword [dword eax + 0x368] ; VA=0067CA68
c3_at 0xba51, 1, push eax ; VA=0067CA6E
c3_at 0xba52, 5, call near 0x705944 ; VA=0067CA6F
c3_at 0xba57, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067CA74
c3_at 0xba5a, 5, call near 0x710248 ; VA=0067CA77
c3_at 0xba5f, 6, mov eax, dword [dword eax + 0x36c] ; VA=0067CA7C
c3_at 0xba65, 1, push eax ; VA=0067CA82
c3_at 0xba66, 5, call near 0x705944 ; VA=0067CA83
c3_at 0xba6b, 3, mov edx, dword [byte eax + 0x4c] ; VA=0067CA88
c3_at 0xba6e, 6, mov cl, byte [dword 0x67caa0] ; VA=0067CA8B
c3_at 0xba74, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067CA91
c3_at 0xba76, 2, mov ebx, dword [eax] ; VA=0067CA93
c3_at 0xba78, 6, call dword [dword ebx + 0x124] ; VA=0067CA95
c3_at 0xba7e, 1, pop ebx ; VA=0067CA9B
c3_at 0xba7f, 1, pop ebp ; VA=0067CA9C
c3_at 0xba80, 3, ret 4 ; VA=0067CA9D
    db 0x0, 0x0, 0x0, 0x0 ; trailer@0067caa0.GUIElementInternalMouseMove
c3_at 0xba87, 1, push ebp ; VA=0067CAA4
c3_at 0xba88, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067CAA5
c3_at 0xba8a, 1, push ebx ; VA=0067CAA7
c3_at 0xba8b, 5, call near 0x705944 ; VA=0067CAA8
c3_at 0xba90, 3, mov edx, dword [byte ebp + 8] ; VA=0067CAAD
c3_at 0xba93, 5, call near 0x7061c8 ; VA=0067CAB0
c3_at 0xba98, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067CAB5
c3_at 0xba9a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067CAB7
c3_at 0xba9c, 2, je short 0x67caef ; VA=0067CAB9
c3_at 0xba9e, 5, call near 0x705944 ; VA=0067CABB
c3_at 0xbaa3, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067CAC0
c3_at 0xbaa6, 5, call near 0x710248 ; VA=0067CAC3
c3_at 0xbaab, 6, mov eax, dword [dword eax + 0x36c] ; VA=0067CAC8
c3_at 0xbab1, 1, push eax ; VA=0067CACE
c3_at 0xbab2, 5, call near 0x705944 ; VA=0067CACF
c3_at 0xbab7, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067CAD4
c3_at 0xbaba, 5, call near 0x710248 ; VA=0067CAD7
c3_at 0xbabf, 6, mov ecx, dword [dword eax + 0x368] ; VA=0067CADC
c3_at 0xbac5, 6, mov dl, byte [dword 0x67caf4] ; VA=0067CAE2
c3_at 0xbacb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067CAE8
c3_at 0xbacd, 5, call near 0x86aa58 ; VA=0067CAEA
c3_at 0xbad2, 1, pop ebx ; VA=0067CAEF
c3_at 0xbad3, 1, pop ebp ; VA=0067CAF0
c3_at 0xbad4, 3, ret 4 ; VA=0067CAF1
    db 0x0, 0x0, 0x0, 0x0 ; trailer@0067caf4.GUIInternalMouseEnter
c3_at 0xbadb, 5, call near 0x705944 ; VA=0067CAF8
c3_at 0xbae0, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067CAFD
c3_at 0xbae3, 5, call near 0x710248 ; VA=0067CB00
c3_at 0xbae8, 5, call near 0x76fea0 ; VA=0067CB05
c3_at 0xbaed, 1, ret ; VA=0067CB0A
opaque 0xbaee, 0x27bf0b, 0x1
c3_at 0xbaef, 5, call near 0x705944 ; VA=0067CB0C
c3_at 0xbaf4, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067CB11
c3_at 0xbaf7, 5, call near 0x710248 ; VA=0067CB14
c3_at 0xbafc, 5, call near 0x76feb4 ; VA=0067CB19
c3_at 0xbb01, 1, ret ; VA=0067CB1E
opaque 0xbb02, 0x27bf1f, 0x1
c3_at 0xbb03, 1, push ebp ; VA=0067CB20
c3_at 0xbb04, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067CB21
c3_at 0xbb06, 3, add esp, strict byte -8 ; VA=0067CB23
c3_at 0xbb09, 1, push ebx ; VA=0067CB26
c3_at 0xbb0a, 1, push esi ; VA=0067CB27
c3_at 0xbb0b, 3, mov esi, dword [byte ebp + 0x10] ; VA=0067CB28
c3_at 0xbb0e, 3, mov ebx, dword [byte ebp + 8] ; VA=0067CB2B
c3_at 0xbb11, 5, call near 0x705944 ; VA=0067CB2E
c3_at 0xbb16, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067CB33
c3_at 0xbb19, 5, call near 0x710248 ; VA=0067CB36
c3_at 0xbb1e, 6, mov eax, dword [dword eax + 0x26c] ; VA=0067CB3B
c3_at 0xbb24, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0067CB41
c3_at 0xbb26, 5, call near 0x5a4734 ; VA=0067CB43
c3_at 0xbb2b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067CB48
c3_at 0xbb2d, 2, je short 0x67cb61 ; VA=0067CB4A
c3_at 0xbb2f, 3, mov edx, dword [byte ebp + 0x14] ; VA=0067CB4C
c3_at 0xbb32, 1, push edx ; VA=0067CB4F
c3_at 0xbb33, 2, push strict byte 1 ; VA=0067CB50
c3_at 0xbb35, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=0067CB52
c3_at 0xbb37, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067CB54
c3_at 0xbb3a, 3, mov eax, dword [byte eax + 0xc] ; VA=0067CB57
c3_at 0xbb3d, 5, call near 0x53c558 ; VA=0067CB5A
c3_at 0xbb42, 2, jmp short 0x67cbb9 ; VA=0067CB5F
c3_at 0xbb44, 5, call near 0x705944 ; VA=0067CB61
c3_at 0xbb49, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067CB66
c3_at 0xbb4c, 3, mov eax, dword [byte eax + 0x50] ; VA=0067CB69
c3_at 0xbb4f, 6, mov eax, dword [dword eax + 0x100] ; VA=0067CB6C
c3_at 0xbb55, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0067CB72
c3_at 0xbb57, 5, call near 0x5a566c ; VA=0067CB74
c3_at 0xbb5c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067CB79
c3_at 0xbb5e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067CB7B
c3_at 0xbb60, 2, je short 0x67cbae ; VA=0067CB7D
c3_at 0xbb62, 3, lea eax, [byte ebp - 8] ; VA=0067CB7F
c3_at 0xbb65, 1, push eax ; VA=0067CB82
c3_at 0xbb66, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067CB83
c3_at 0xbb68, 5, call near 0x5a4e78 ; VA=0067CB85
c3_at 0xbb6d, 3, lea ecx, [byte ebp - 4] ; VA=0067CB8A
c3_at 0xbb70, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067CB8D
c3_at 0xbb73, 5, call near 0x53f068 ; VA=0067CB90
c3_at 0xbb78, 3, push dword [byte ebp - 4] ; VA=0067CB95
c3_at 0xbb7b, 5, call near 0x4a6a5c ; VA=0067CB98
c3_at 0xbb80, 2, mov dword [esi], eax ; VA=0067CB9D
c3_at 0xbb82, 3, push dword [byte ebp - 8] ; VA=0067CB9F
c3_at 0xbb85, 5, call near 0x4a6a5c ; VA=0067CBA2
c3_at 0xbb8a, 3, mov edx, dword [byte ebp + 0x14] ; VA=0067CBA7
c3_at 0xbb8d, 2, mov dword [edx], eax ; VA=0067CBAA
c3_at 0xbb8f, 2, jmp short 0x67cbb9 ; VA=0067CBAC
c3_at 0xbb91, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067CBAE
c3_at 0xbb93, 2, mov dword [esi], eax ; VA=0067CBB0
c3_at 0xbb95, 3, mov eax, dword [byte ebp + 0x14] ; VA=0067CBB2
c3_at 0xbb98, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0067CBB5
c3_at 0xbb9a, 2, mov dword [eax], edx ; VA=0067CBB7
c3_at 0xbb9c, 1, pop esi ; VA=0067CBB9
c3_at 0xbb9d, 1, pop ebx ; VA=0067CBBA
c3_at 0xbb9e, 1, pop ecx ; VA=0067CBBB
c3_at 0xbb9f, 1, pop ecx ; VA=0067CBBC
c3_at 0xbba0, 1, pop ebp ; VA=0067CBBD
c3_at 0xbba1, 3, ret 0x10 ; VA=0067CBBE
opaque 0xbba4, 0x27bfc1, 0x3
c3_at 0xbba7, 1, push ebp ; VA=0067CBC4
c3_at 0xbba8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067CBC5
c3_at 0xbbaa, 3, add esp, strict byte -0xc ; VA=0067CBC7
c3_at 0xbbad, 1, push ebx ; VA=0067CBCA
c3_at 0xbbae, 1, push esi ; VA=0067CBCB
c3_at 0xbbaf, 1, push edi ; VA=0067CBCC
c3_at 0xbbb0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067CBCD
c3_at 0xbbb2, 3, mov dword [byte ebp - 0xc], eax ; VA=0067CBCF
c3_at 0xbbb5, 3, mov ebx, dword [byte ebp + 0xc] ; VA=0067CBD2
c3_at 0xbbb8, 3, mov edi, dword [byte ebp + 8] ; VA=0067CBD5
c3_at 0xbbbb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067CBD8
c3_at 0xbbbd, 1, push ebp ; VA=0067CBDA
c3_at 0xbbbe, 5, push strict dword 0x67ccb7 ; VA=0067CBDB
c3_at 0xbbc3, 3, push dword fs:[eax] ; VA=0067CBE0
c3_at 0xbbc6, 3, mov dword fs:[eax], esp ; VA=0067CBE3
c3_at 0xbbc9, 5, call near 0x705944 ; VA=0067CBE6
c3_at 0xbbce, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067CBEB
c3_at 0xbbd1, 5, call near 0x710248 ; VA=0067CBEE
c3_at 0xbbd6, 6, mov eax, dword [dword eax + 0x26c] ; VA=0067CBF3
c3_at 0xbbdc, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=0067CBF9
c3_at 0xbbde, 5, call near 0x5a4734 ; VA=0067CBFB
c3_at 0xbbe3, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0067CC00
c3_at 0xbbe5, 5, mov ecx, strict dword 0xff ; VA=0067CC02
c3_at 0xbbea, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0067CC07
c3_at 0xbbec, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067CC09
c3_at 0xbbee, 5, call near 0x4a6e54 ; VA=0067CC0B
c3_at 0xbbf3, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067CC10
c3_at 0xbbf5, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0067CC12
c3_at 0xbbf7, 2, je short 0x67cc3d ; VA=0067CC14
c3_at 0xbbf9, 3, mov eax, dword [byte ebp + 0x14] ; VA=0067CC16
c3_at 0xbbfc, 1, push eax ; VA=0067CC19
c3_at 0xbbfd, 2, push strict byte 1 ; VA=0067CC1A
c3_at 0xbbff, 3, lea eax, [byte ebp - 0xc] ; VA=0067CC1C
c3_at 0xbc02, 6, mov edx, dword [dword 0x8fc6d8] ; VA=0067CC1F
c3_at 0xbc08, 3, mov edx, dword [edx + ebx*4] ; VA=0067CC25
c3_at 0xbc0b, 5, call near 0x405688 ; VA=0067CC28
c3_at 0xbc10, 3, mov edx, dword [byte ebp - 0xc] ; VA=0067CC2D
c3_at 0xbc13, 3, mov ecx, dword [byte ebp + 0x10] ; VA=0067CC30
c3_at 0xbc16, 3, mov eax, dword [byte esi + 0xc] ; VA=0067CC33
c3_at 0xbc19, 5, call near 0x53c558 ; VA=0067CC36
c3_at 0xbc1e, 2, jmp short 0x67cca1 ; VA=0067CC3B
c3_at 0xbc20, 5, call near 0x705944 ; VA=0067CC3D
c3_at 0xbc25, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067CC42
c3_at 0xbc28, 3, mov eax, dword [byte eax + 0x50] ; VA=0067CC45
c3_at 0xbc2b, 6, mov eax, dword [dword eax + 0x100] ; VA=0067CC48
c3_at 0xbc31, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=0067CC4E
c3_at 0xbc33, 5, call near 0x5a566c ; VA=0067CC50
c3_at 0xbc38, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0067CC55
c3_at 0xbc3a, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0067CC57
c3_at 0xbc3c, 2, je short 0x67cc93 ; VA=0067CC59
c3_at 0xbc3e, 3, lea eax, [byte ebp - 8] ; VA=0067CC5B
c3_at 0xbc41, 1, push eax ; VA=0067CC5E
c3_at 0xbc42, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067CC5F
c3_at 0xbc44, 5, call near 0x5a4e78 ; VA=0067CC61
c3_at 0xbc49, 3, lea ecx, [byte ebp - 4] ; VA=0067CC66
c3_at 0xbc4c, 6, mov edx, dword [dword 0x8fc6d8] ; VA=0067CC69
c3_at 0xbc52, 3, mov edx, dword [edx + ebx*4] ; VA=0067CC6F
c3_at 0xbc55, 5, call near 0x53eedc ; VA=0067CC72
c3_at 0xbc5a, 3, push dword [byte ebp - 4] ; VA=0067CC77
c3_at 0xbc5d, 5, call near 0x4a6a5c ; VA=0067CC7A
c3_at 0xbc62, 3, mov edx, dword [byte ebp + 0x10] ; VA=0067CC7F
c3_at 0xbc65, 2, mov dword [edx], eax ; VA=0067CC82
c3_at 0xbc67, 3, push dword [byte ebp - 8] ; VA=0067CC84
c3_at 0xbc6a, 5, call near 0x4a6a5c ; VA=0067CC87
c3_at 0xbc6f, 3, mov edx, dword [byte ebp + 0x14] ; VA=0067CC8C
c3_at 0xbc72, 2, mov dword [edx], eax ; VA=0067CC8F
c3_at 0xbc74, 2, jmp short 0x67cca1 ; VA=0067CC91
c3_at 0xbc76, 3, mov eax, dword [byte ebp + 0x10] ; VA=0067CC93
c3_at 0xbc79, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0067CC96
c3_at 0xbc7b, 2, mov dword [eax], edx ; VA=0067CC98
c3_at 0xbc7d, 3, mov eax, dword [byte ebp + 0x14] ; VA=0067CC9A
c3_at 0xbc80, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0067CC9D
c3_at 0xbc82, 2, mov dword [eax], edx ; VA=0067CC9F
c3_at 0xbc84, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067CCA1
c3_at 0xbc86, 1, pop edx ; VA=0067CCA3
c3_at 0xbc87, 1, pop ecx ; VA=0067CCA4
c3_at 0xbc88, 1, pop ecx ; VA=0067CCA5
c3_at 0xbc89, 3, mov dword fs:[eax], edx ; VA=0067CCA6
c3_at 0xbc8c, 5, push strict dword 0x67ccbe ; VA=0067CCA9
c3_at 0xbc91, 3, lea eax, [byte ebp - 0xc] ; VA=0067CCAE
c3_at 0xbc94, 5, call near 0x405400 ; VA=0067CCB1
c3_at 0xbc99, 1, ret ; VA=0067CCB6
opaque 0xbc9a, 0x27c0b7, 0x11
c3_at 0xbcab, 1, push ebp ; VA=0067CCC8
c3_at 0xbcac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067CCC9
c3_at 0xbcae, 1, push ecx ; VA=0067CCCB
c3_at 0xbcaf, 1, push ebx ; VA=0067CCCC
c3_at 0xbcb0, 1, push esi ; VA=0067CCCD
c3_at 0xbcb1, 1, push edi ; VA=0067CCCE
c3_at 0xbcb2, 3, mov edi, dword [byte ebp + 0x14] ; VA=0067CCCF
c3_at 0xbcb5, 3, mov ebx, dword [byte ebp + 0x10] ; VA=0067CCD2
c3_at 0xbcb8, 3, mov eax, dword [byte ebp + 8] ; VA=0067CCD5
c3_at 0xbcbb, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0067CCD8
c3_at 0xbcbd, 5, call near 0x405454 ; VA=0067CCDA
c3_at 0xbcc2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067CCDF
c3_at 0xbcc4, 2, je short 0x67cd5d ; VA=0067CCE1
c3_at 0xbcc6, 3, cmp edi, strict byte 1 ; VA=0067CCE3
c3_at 0xbcc9, 2, jl short 0x67cd5d ; VA=0067CCE6
c3_at 0xbccb, 5, call near 0x705944 ; VA=0067CCE8
c3_at 0xbcd0, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067CCED
c3_at 0xbcd3, 5, call near 0x710248 ; VA=0067CCF0
c3_at 0xbcd8, 6, mov eax, dword [dword eax + 0x26c] ; VA=0067CCF5
c3_at 0xbcde, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067CCFB
c3_at 0xbce1, 5, call near 0x5a4734 ; VA=0067CCFE
c3_at 0xbce6, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0067CD03
c3_at 0xbce8, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0067CD05
c3_at 0xbcea, 2, je short 0x67cd1d ; VA=0067CD07
c3_at 0xbcec, 2, push strict byte 1 ; VA=0067CD09
c3_at 0xbcee, 3, mov eax, dword [byte ebp + 8] ; VA=0067CD0B
c3_at 0xbcf1, 1, push eax ; VA=0067CD0E
c3_at 0xbcf2, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=0067CD0F
c3_at 0xbcf4, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0067CD11
c3_at 0xbcf6, 3, mov eax, dword [byte esi + 0xc] ; VA=0067CD13
c3_at 0xbcf9, 5, call near 0x53cbac ; VA=0067CD16
c3_at 0xbcfe, 2, jmp short 0x67cd5d ; VA=0067CD1B
c3_at 0xbd00, 5, call near 0x705944 ; VA=0067CD1D
c3_at 0xbd05, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067CD22
c3_at 0xbd08, 3, mov eax, dword [byte eax + 0x50] ; VA=0067CD25
c3_at 0xbd0b, 6, mov eax, dword [dword eax + 0x100] ; VA=0067CD28
c3_at 0xbd11, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067CD2E
c3_at 0xbd14, 5, call near 0x5a566c ; VA=0067CD31
c3_at 0xbd19, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0067CD36
c3_at 0xbd1b, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0067CD38
c3_at 0xbd1d, 2, je short 0x67cd5d ; VA=0067CD3A
c3_at 0xbd1f, 3, mov dword [byte ebp - 4], edi ; VA=0067CD3C
c3_at 0xbd22, 3, fild dword [byte ebp - 4] ; VA=0067CD3F
c3_at 0xbd25, 3, add esp, strict byte -4 ; VA=0067CD42
c3_at 0xbd28, 3, fstp dword [esp] ; VA=0067CD45
c3_at 0xbd2b, 1, wait ; VA=0067CD48
c3_at 0xbd2c, 3, mov eax, dword [byte ebp + 8] ; VA=0067CD49
c3_at 0xbd2f, 1, push eax ; VA=0067CD4C
c3_at 0xbd30, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067CD4D
c3_at 0xbd32, 5, call near 0x5a4e78 ; VA=0067CD4F
c3_at 0xbd37, 2, mov cl, strict byte 0xd ; VA=0067CD54
c3_at 0xbd39, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0067CD56
c3_at 0xbd3b, 5, call near 0x53f200 ; VA=0067CD58
c3_at 0xbd40, 1, pop edi ; VA=0067CD5D
c3_at 0xbd41, 1, pop esi ; VA=0067CD5E
c3_at 0xbd42, 1, pop ebx ; VA=0067CD5F
c3_at 0xbd43, 1, pop ecx ; VA=0067CD60
c3_at 0xbd44, 1, pop ebp ; VA=0067CD61
c3_at 0xbd45, 3, ret 0x10 ; VA=0067CD62
opaque 0xbd48, 0x27c165, 0x3
c3_at 0xbd4b, 1, push ebp ; VA=0067CD68
c3_at 0xbd4c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067CD69
c3_at 0xbd4e, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=0067CD6B
c3_at 0xbd50, 1, push ecx ; VA=0067CD6D
c3_at 0xbd51, 1, push ecx ; VA=0067CD6E
c3_at 0xbd52, 1, push ecx ; VA=0067CD6F
c3_at 0xbd53, 1, push ecx ; VA=0067CD70
c3_at 0xbd54, 1, push ebx ; VA=0067CD71
c3_at 0xbd55, 1, push esi ; VA=0067CD72
c3_at 0xbd56, 1, push edi ; VA=0067CD73
c3_at 0xbd57, 3, mov edi, dword [byte ebp + 0x10] ; VA=0067CD74
c3_at 0xbd5a, 3, mov ebx, dword [byte ebp + 0xc] ; VA=0067CD77
c3_at 0xbd5d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067CD7A
c3_at 0xbd5f, 1, push ebp ; VA=0067CD7C
c3_at 0xbd60, 5, push strict dword 0x67ce74 ; VA=0067CD7D
c3_at 0xbd65, 3, push dword fs:[eax] ; VA=0067CD82
c3_at 0xbd68, 3, mov dword fs:[eax], esp ; VA=0067CD85
c3_at 0xbd6b, 5, mov ecx, strict dword 0xff ; VA=0067CD88
c3_at 0xbd70, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0067CD8D
c3_at 0xbd72, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067CD8F
c3_at 0xbd74, 5, call near 0x4a6e54 ; VA=0067CD91
c3_at 0xbd79, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067CD96
c3_at 0xbd7b, 3, cmp edi, strict byte 1 ; VA=0067CD98
c3_at 0xbd7e, 6, jl near 0x67ce51 ; VA=0067CD9B
c3_at 0xbd84, 5, call near 0x705944 ; VA=0067CDA1
c3_at 0xbd89, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067CDA6
c3_at 0xbd8c, 5, call near 0x710248 ; VA=0067CDA9
c3_at 0xbd91, 6, mov eax, dword [dword eax + 0x26c] ; VA=0067CDAE
c3_at 0xbd97, 3, mov edx, dword [byte ebp + 8] ; VA=0067CDB4
c3_at 0xbd9a, 5, call near 0x5a4734 ; VA=0067CDB7
c3_at 0xbd9f, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0067CDBC
c3_at 0xbda1, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0067CDBE
c3_at 0xbda3, 2, je short 0x67cdf8 ; VA=0067CDC0
c3_at 0xbda5, 2, push strict byte 1 ; VA=0067CDC2
c3_at 0xbda7, 3, lea eax, [byte ebp - 4] ; VA=0067CDC4
c3_at 0xbdaa, 1, push eax ; VA=0067CDC7
c3_at 0xbdab, 3, lea eax, [byte ebp - 8] ; VA=0067CDC8
c3_at 0xbdae, 6, mov edx, dword [dword 0x8fc6d8] ; VA=0067CDCB
c3_at 0xbdb4, 3, mov edx, dword [edx + ebx*4] ; VA=0067CDD1
c3_at 0xbdb7, 5, call near 0x405688 ; VA=0067CDD4
c3_at 0xbdbc, 3, mov edx, dword [byte ebp - 8] ; VA=0067CDD9
c3_at 0xbdbf, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=0067CDDC
c3_at 0xbdc1, 3, mov eax, dword [byte esi + 0xc] ; VA=0067CDDE
c3_at 0xbdc4, 5, call near 0x53cbac ; VA=0067CDE1
c3_at 0xbdc9, 3, mov edx, dword [byte ebp - 4] ; VA=0067CDE6
c3_at 0xbdcc, 5, mov eax, dword [dword 0x8fc6d8] ; VA=0067CDE9
c3_at 0xbdd1, 3, lea eax, [eax + ebx*4] ; VA=0067CDEE
c3_at 0xbdd4, 5, call near 0x405cf8 ; VA=0067CDF1
c3_at 0xbdd9, 2, jmp short 0x67ce51 ; VA=0067CDF6
c3_at 0xbddb, 5, call near 0x705944 ; VA=0067CDF8
c3_at 0xbde0, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067CDFD
c3_at 0xbde3, 3, mov eax, dword [byte eax + 0x50] ; VA=0067CE00
c3_at 0xbde6, 6, mov eax, dword [dword eax + 0x100] ; VA=0067CE03
c3_at 0xbdec, 3, mov edx, dword [byte ebp + 8] ; VA=0067CE09
c3_at 0xbdef, 5, call near 0x5a566c ; VA=0067CE0C
c3_at 0xbdf4, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0067CE11
c3_at 0xbdf6, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0067CE13
c3_at 0xbdf8, 2, je short 0x67ce51 ; VA=0067CE15
c3_at 0xbdfa, 3, mov dword [byte ebp - 0x10], edi ; VA=0067CE17
c3_at 0xbdfd, 3, fild dword [byte ebp - 0x10] ; VA=0067CE1A
c3_at 0xbe00, 3, add esp, strict byte -4 ; VA=0067CE1D
c3_at 0xbe03, 3, fstp dword [esp] ; VA=0067CE20
c3_at 0xbe06, 1, wait ; VA=0067CE23
c3_at 0xbe07, 3, lea eax, [byte ebp - 0xc] ; VA=0067CE24
c3_at 0xbe0a, 1, push eax ; VA=0067CE27
c3_at 0xbe0b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067CE28
c3_at 0xbe0d, 5, call near 0x5a4e78 ; VA=0067CE2A
c3_at 0xbe12, 6, mov edx, dword [dword 0x8fc6d8] ; VA=0067CE2F
c3_at 0xbe18, 3, mov edx, dword [edx + ebx*4] ; VA=0067CE35
c3_at 0xbe1b, 4, mov cx, strict word 0xd ; VA=0067CE38
c3_at 0xbe1f, 5, call near 0x53f3dc ; VA=0067CE3C
c3_at 0xbe24, 3, mov edx, dword [byte ebp - 0xc] ; VA=0067CE41
c3_at 0xbe27, 5, mov eax, dword [dword 0x8fc6d8] ; VA=0067CE44
c3_at 0xbe2c, 3, lea eax, [eax + ebx*4] ; VA=0067CE49
c3_at 0xbe2f, 5, call near 0x405b84 ; VA=0067CE4C
c3_at 0xbe34, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067CE51
c3_at 0xbe36, 1, pop edx ; VA=0067CE53
c3_at 0xbe37, 1, pop ecx ; VA=0067CE54
c3_at 0xbe38, 1, pop ecx ; VA=0067CE55
c3_at 0xbe39, 3, mov dword fs:[eax], edx ; VA=0067CE56
c3_at 0xbe3c, 5, push strict dword 0x67ce7b ; VA=0067CE59
c3_at 0xbe41, 3, lea eax, [byte ebp - 0xc] ; VA=0067CE5E
c3_at 0xbe44, 5, call near 0x405b48 ; VA=0067CE61
c3_at 0xbe49, 3, lea eax, [byte ebp - 8] ; VA=0067CE66
c3_at 0xbe4c, 5, mov edx, strict dword 2 ; VA=0067CE69
c3_at 0xbe51, 5, call near 0x405424 ; VA=0067CE6E
c3_at 0xbe56, 1, ret ; VA=0067CE73
opaque 0xbe57, 0x27c274, 0x10
c3_at 0xbe67, 1, push ebp ; VA=0067CE84
c3_at 0xbe68, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067CE85
c3_at 0xbe6a, 3, add esp, strict byte -0x10 ; VA=0067CE87
c3_at 0xbe6d, 1, push ebx ; VA=0067CE8A
c3_at 0xbe6e, 1, push esi ; VA=0067CE8B
c3_at 0xbe6f, 1, push edi ; VA=0067CE8C
c3_at 0xbe70, 5, call near 0x705944 ; VA=0067CE8D
c3_at 0xbe75, 3, mov edx, dword [byte ebp + 8] ; VA=0067CE92
c3_at 0xbe78, 5, call near 0x7061c8 ; VA=0067CE95
c3_at 0xbe7d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067CE9A
c3_at 0xbe7f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067CE9C
c3_at 0xbe81, 2, je short 0x67ced2 ; VA=0067CE9E
c3_at 0xbe83, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067CEA0
c3_at 0xbe85, 6, mov edx, dword [dword 0x867434] ; VA=0067CEA2
c3_at 0xbe8b, 5, call near 0x40470c ; VA=0067CEA8
c3_at 0xbe90, 2, c3rr 0x84, al, al ; test al, al ; VA=0067CEAD
c3_at 0xbe92, 2, je short 0x67ced2 ; VA=0067CEAF
c3_at 0xbe94, 3, push dword [byte ebp + 0xc] ; VA=0067CEB1
c3_at 0xbe97, 3, push dword [byte ebp + 0x10] ; VA=0067CEB4
c3_at 0xbe9a, 3, push dword [byte ebp + 0x14] ; VA=0067CEB7
c3_at 0xbe9d, 3, push dword [byte ebp + 0x18] ; VA=0067CEBA
c3_at 0xbea0, 3, lea eax, [byte ebp - 0x10] ; VA=0067CEBD
c3_at 0xbea3, 5, call near 0x4a21e8 ; VA=0067CEC0
c3_at 0xbea8, 3, lea esi, [byte ebp - 0x10] ; VA=0067CEC5
c3_at 0xbeab, 6, lea edi, [dword ebx + 0x1cc] ; VA=0067CEC8
c3_at 0xbeb1, 1, db 0xa5 ; VA=0067CECE OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xbeb2, 1, db 0xa5 ; VA=0067CECF OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xbeb3, 1, db 0xa5 ; VA=0067CED0 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xbeb4, 1, db 0xa5 ; VA=0067CED1 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xbeb5, 1, pop edi ; VA=0067CED2
c3_at 0xbeb6, 1, pop esi ; VA=0067CED3
c3_at 0xbeb7, 1, pop ebx ; VA=0067CED4
c3_at 0xbeb8, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0067CED5
c3_at 0xbeba, 1, pop ebp ; VA=0067CED7
c3_at 0xbebb, 3, ret 0x14 ; VA=0067CED8
opaque 0xbebe, 0x27c2db, 0x1
c3_at 0xbebf, 1, push ebp ; VA=0067CEDC
c3_at 0xbec0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067CEDD
c3_at 0xbec2, 3, add esp, strict byte -0x10 ; VA=0067CEDF
c3_at 0xbec5, 1, push ebx ; VA=0067CEE2
c3_at 0xbec6, 1, push esi ; VA=0067CEE3
c3_at 0xbec7, 1, push edi ; VA=0067CEE4
c3_at 0xbec8, 5, call near 0x705944 ; VA=0067CEE5
c3_at 0xbecd, 3, mov edx, dword [byte ebp + 8] ; VA=0067CEEA
c3_at 0xbed0, 5, call near 0x7061c8 ; VA=0067CEED
c3_at 0xbed5, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067CEF2
c3_at 0xbed7, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067CEF4
c3_at 0xbed9, 2, je short 0x67cf2a ; VA=0067CEF6
c3_at 0xbedb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067CEF8
c3_at 0xbedd, 6, mov edx, dword [dword 0x867434] ; VA=0067CEFA
c3_at 0xbee3, 5, call near 0x40470c ; VA=0067CF00
c3_at 0xbee8, 2, c3rr 0x84, al, al ; test al, al ; VA=0067CF05
c3_at 0xbeea, 2, je short 0x67cf2a ; VA=0067CF07
c3_at 0xbeec, 3, push dword [byte ebp + 0xc] ; VA=0067CF09
c3_at 0xbeef, 3, push dword [byte ebp + 0x10] ; VA=0067CF0C
c3_at 0xbef2, 3, push dword [byte ebp + 0x14] ; VA=0067CF0F
c3_at 0xbef5, 3, push dword [byte ebp + 0x18] ; VA=0067CF12
c3_at 0xbef8, 3, lea eax, [byte ebp - 0x10] ; VA=0067CF15
c3_at 0xbefb, 5, call near 0x4a21e8 ; VA=0067CF18
c3_at 0xbf00, 3, lea esi, [byte ebp - 0x10] ; VA=0067CF1D
c3_at 0xbf03, 6, lea edi, [dword ebx + 0x1dc] ; VA=0067CF20
c3_at 0xbf09, 1, db 0xa5 ; VA=0067CF26 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xbf0a, 1, db 0xa5 ; VA=0067CF27 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xbf0b, 1, db 0xa5 ; VA=0067CF28 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xbf0c, 1, db 0xa5 ; VA=0067CF29 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xbf0d, 1, pop edi ; VA=0067CF2A
c3_at 0xbf0e, 1, pop esi ; VA=0067CF2B
c3_at 0xbf0f, 1, pop ebx ; VA=0067CF2C
c3_at 0xbf10, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0067CF2D
c3_at 0xbf12, 1, pop ebp ; VA=0067CF2F
c3_at 0xbf13, 3, ret 0x14 ; VA=0067CF30
opaque 0xbf16, 0x27c333, 0x1
c3_at 0xbf17, 1, push ebp ; VA=0067CF34
c3_at 0xbf18, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067CF35
c3_at 0xbf1a, 3, add esp, strict byte -0x10 ; VA=0067CF37
c3_at 0xbf1d, 1, push ebx ; VA=0067CF3A
c3_at 0xbf1e, 1, push esi ; VA=0067CF3B
c3_at 0xbf1f, 1, push edi ; VA=0067CF3C
c3_at 0xbf20, 5, call near 0x705944 ; VA=0067CF3D
c3_at 0xbf25, 3, mov edx, dword [byte ebp + 8] ; VA=0067CF42
c3_at 0xbf28, 5, call near 0x7061c8 ; VA=0067CF45
c3_at 0xbf2d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067CF4A
c3_at 0xbf2f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067CF4C
c3_at 0xbf31, 2, je short 0x67cf82 ; VA=0067CF4E
c3_at 0xbf33, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067CF50
c3_at 0xbf35, 6, mov edx, dword [dword 0x867434] ; VA=0067CF52
c3_at 0xbf3b, 5, call near 0x40470c ; VA=0067CF58
c3_at 0xbf40, 2, c3rr 0x84, al, al ; test al, al ; VA=0067CF5D
c3_at 0xbf42, 2, je short 0x67cf82 ; VA=0067CF5F
c3_at 0xbf44, 3, push dword [byte ebp + 0xc] ; VA=0067CF61
c3_at 0xbf47, 3, push dword [byte ebp + 0x10] ; VA=0067CF64
c3_at 0xbf4a, 3, push dword [byte ebp + 0x14] ; VA=0067CF67
c3_at 0xbf4d, 3, push dword [byte ebp + 0x18] ; VA=0067CF6A
c3_at 0xbf50, 3, lea eax, [byte ebp - 0x10] ; VA=0067CF6D
c3_at 0xbf53, 5, call near 0x4a21e8 ; VA=0067CF70
c3_at 0xbf58, 3, lea esi, [byte ebp - 0x10] ; VA=0067CF75
c3_at 0xbf5b, 6, lea edi, [dword ebx + 0x1ec] ; VA=0067CF78
c3_at 0xbf61, 1, db 0xa5 ; VA=0067CF7E OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xbf62, 1, db 0xa5 ; VA=0067CF7F OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xbf63, 1, db 0xa5 ; VA=0067CF80 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xbf64, 1, db 0xa5 ; VA=0067CF81 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xbf65, 1, pop edi ; VA=0067CF82
c3_at 0xbf66, 1, pop esi ; VA=0067CF83
c3_at 0xbf67, 1, pop ebx ; VA=0067CF84
c3_at 0xbf68, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0067CF85
c3_at 0xbf6a, 1, pop ebp ; VA=0067CF87
c3_at 0xbf6b, 3, ret 0x14 ; VA=0067CF88
opaque 0xbf6e, 0x27c38b, 0x1
c3_at 0xbf6f, 1, push ebp ; VA=0067CF8C
c3_at 0xbf70, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067CF8D
c3_at 0xbf72, 3, add esp, strict byte -0x10 ; VA=0067CF8F
c3_at 0xbf75, 1, push ebx ; VA=0067CF92
c3_at 0xbf76, 1, push esi ; VA=0067CF93
c3_at 0xbf77, 1, push edi ; VA=0067CF94
c3_at 0xbf78, 5, call near 0x705944 ; VA=0067CF95
c3_at 0xbf7d, 3, mov edx, dword [byte ebp + 8] ; VA=0067CF9A
c3_at 0xbf80, 5, call near 0x7061c8 ; VA=0067CF9D
c3_at 0xbf85, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067CFA2
c3_at 0xbf87, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067CFA4
c3_at 0xbf89, 2, je short 0x67cfda ; VA=0067CFA6
c3_at 0xbf8b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067CFA8
c3_at 0xbf8d, 6, mov edx, dword [dword 0x867434] ; VA=0067CFAA
c3_at 0xbf93, 5, call near 0x40470c ; VA=0067CFB0
c3_at 0xbf98, 2, c3rr 0x84, al, al ; test al, al ; VA=0067CFB5
c3_at 0xbf9a, 2, je short 0x67cfda ; VA=0067CFB7
c3_at 0xbf9c, 3, push dword [byte ebp + 0xc] ; VA=0067CFB9
c3_at 0xbf9f, 3, push dword [byte ebp + 0x10] ; VA=0067CFBC
c3_at 0xbfa2, 3, push dword [byte ebp + 0x14] ; VA=0067CFBF
c3_at 0xbfa5, 3, push dword [byte ebp + 0x18] ; VA=0067CFC2
c3_at 0xbfa8, 3, lea eax, [byte ebp - 0x10] ; VA=0067CFC5
c3_at 0xbfab, 5, call near 0x4a21e8 ; VA=0067CFC8
c3_at 0xbfb0, 3, lea esi, [byte ebp - 0x10] ; VA=0067CFCD
c3_at 0xbfb3, 6, lea edi, [dword ebx + 0x1fc] ; VA=0067CFD0
c3_at 0xbfb9, 1, db 0xa5 ; VA=0067CFD6 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xbfba, 1, db 0xa5 ; VA=0067CFD7 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xbfbb, 1, db 0xa5 ; VA=0067CFD8 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xbfbc, 1, db 0xa5 ; VA=0067CFD9 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xbfbd, 1, pop edi ; VA=0067CFDA
c3_at 0xbfbe, 1, pop esi ; VA=0067CFDB
c3_at 0xbfbf, 1, pop ebx ; VA=0067CFDC
c3_at 0xbfc0, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0067CFDD
c3_at 0xbfc2, 1, pop ebp ; VA=0067CFDF
c3_at 0xbfc3, 3, ret 0x14 ; VA=0067CFE0
opaque 0xbfc6, 0x27c3e3, 0x1
c3_at 0xbfc7, 1, push ebp ; VA=0067CFE4
c3_at 0xbfc8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067CFE5
c3_at 0xbfca, 1, push ebx ; VA=0067CFE7
c3_at 0xbfcb, 5, call near 0x705944 ; VA=0067CFE8
c3_at 0xbfd0, 3, mov edx, dword [byte ebp + 8] ; VA=0067CFED
c3_at 0xbfd3, 5, call near 0x7061c8 ; VA=0067CFF0
c3_at 0xbfd8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067CFF5
c3_at 0xbfda, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067CFF7
c3_at 0xbfdc, 2, je short 0x67d03a ; VA=0067CFF9
c3_at 0xbfde, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067CFFB
c3_at 0xbfe0, 6, mov edx, dword [dword 0x867434] ; VA=0067CFFD
c3_at 0xbfe6, 5, call near 0x40470c ; VA=0067D003
c3_at 0xbfeb, 2, c3rr 0x84, al, al ; test al, al ; VA=0067D008
c3_at 0xbfed, 2, je short 0x67d03a ; VA=0067D00A
c3_at 0xbfef, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067D00C
c3_at 0xbff1, 6, mov edx, dword [dword eax + 0x1cc] ; VA=0067D00E
c3_at 0xbff7, 3, mov ecx, dword [byte ebp + 0xc] ; VA=0067D014
c3_at 0xbffa, 2, mov dword [ecx], edx ; VA=0067D017
c3_at 0xbffc, 6, mov edx, dword [dword eax + 0x1d0] ; VA=0067D019
c3_at 0xc002, 3, mov ecx, dword [byte ebp + 0x10] ; VA=0067D01F
c3_at 0xc005, 2, mov dword [ecx], edx ; VA=0067D022
c3_at 0xc007, 6, mov edx, dword [dword eax + 0x1d4] ; VA=0067D024
c3_at 0xc00d, 3, mov ecx, dword [byte ebp + 0x14] ; VA=0067D02A
c3_at 0xc010, 2, mov dword [ecx], edx ; VA=0067D02D
c3_at 0xc012, 6, mov eax, dword [dword eax + 0x1d8] ; VA=0067D02F
c3_at 0xc018, 3, mov edx, dword [byte ebp + 0x18] ; VA=0067D035
c3_at 0xc01b, 2, mov dword [edx], eax ; VA=0067D038
c3_at 0xc01d, 1, pop ebx ; VA=0067D03A
c3_at 0xc01e, 1, pop ebp ; VA=0067D03B
c3_at 0xc01f, 3, ret 0x14 ; VA=0067D03C
opaque 0xc022, 0x27c43f, 0x1
c3_at 0xc023, 1, push ebp ; VA=0067D040
c3_at 0xc024, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D041
c3_at 0xc026, 1, push ebx ; VA=0067D043
c3_at 0xc027, 5, call near 0x705944 ; VA=0067D044
c3_at 0xc02c, 3, mov edx, dword [byte ebp + 8] ; VA=0067D049
c3_at 0xc02f, 5, call near 0x7061c8 ; VA=0067D04C
c3_at 0xc034, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067D051
c3_at 0xc036, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067D053
c3_at 0xc038, 2, je short 0x67d096 ; VA=0067D055
c3_at 0xc03a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067D057
c3_at 0xc03c, 6, mov edx, dword [dword 0x867434] ; VA=0067D059
c3_at 0xc042, 5, call near 0x40470c ; VA=0067D05F
c3_at 0xc047, 2, c3rr 0x84, al, al ; test al, al ; VA=0067D064
c3_at 0xc049, 2, je short 0x67d096 ; VA=0067D066
c3_at 0xc04b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067D068
c3_at 0xc04d, 6, mov edx, dword [dword eax + 0x1dc] ; VA=0067D06A
c3_at 0xc053, 3, mov ecx, dword [byte ebp + 0xc] ; VA=0067D070
c3_at 0xc056, 2, mov dword [ecx], edx ; VA=0067D073
c3_at 0xc058, 6, mov edx, dword [dword eax + 0x1e0] ; VA=0067D075
c3_at 0xc05e, 3, mov ecx, dword [byte ebp + 0x10] ; VA=0067D07B
c3_at 0xc061, 2, mov dword [ecx], edx ; VA=0067D07E
c3_at 0xc063, 6, mov edx, dword [dword eax + 0x1e4] ; VA=0067D080
c3_at 0xc069, 3, mov ecx, dword [byte ebp + 0x14] ; VA=0067D086
c3_at 0xc06c, 2, mov dword [ecx], edx ; VA=0067D089
c3_at 0xc06e, 6, mov eax, dword [dword eax + 0x1e8] ; VA=0067D08B
c3_at 0xc074, 3, mov edx, dword [byte ebp + 0x18] ; VA=0067D091
c3_at 0xc077, 2, mov dword [edx], eax ; VA=0067D094
c3_at 0xc079, 1, pop ebx ; VA=0067D096
c3_at 0xc07a, 1, pop ebp ; VA=0067D097
c3_at 0xc07b, 3, ret 0x14 ; VA=0067D098
opaque 0xc07e, 0x27c49b, 0x1
c3_at 0xc07f, 1, push ebp ; VA=0067D09C
c3_at 0xc080, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D09D
c3_at 0xc082, 1, push ebx ; VA=0067D09F
c3_at 0xc083, 5, call near 0x705944 ; VA=0067D0A0
c3_at 0xc088, 3, mov edx, dword [byte ebp + 8] ; VA=0067D0A5
c3_at 0xc08b, 5, call near 0x7061c8 ; VA=0067D0A8
c3_at 0xc090, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067D0AD
c3_at 0xc092, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067D0AF
c3_at 0xc094, 2, je short 0x67d0f2 ; VA=0067D0B1
c3_at 0xc096, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067D0B3
c3_at 0xc098, 6, mov edx, dword [dword 0x867434] ; VA=0067D0B5
c3_at 0xc09e, 5, call near 0x40470c ; VA=0067D0BB
c3_at 0xc0a3, 2, c3rr 0x84, al, al ; test al, al ; VA=0067D0C0
c3_at 0xc0a5, 2, je short 0x67d0f2 ; VA=0067D0C2
c3_at 0xc0a7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067D0C4
c3_at 0xc0a9, 6, mov edx, dword [dword eax + 0x1ec] ; VA=0067D0C6
c3_at 0xc0af, 3, mov ecx, dword [byte ebp + 0xc] ; VA=0067D0CC
c3_at 0xc0b2, 2, mov dword [ecx], edx ; VA=0067D0CF
c3_at 0xc0b4, 6, mov edx, dword [dword eax + 0x1f0] ; VA=0067D0D1
c3_at 0xc0ba, 3, mov ecx, dword [byte ebp + 0x10] ; VA=0067D0D7
c3_at 0xc0bd, 2, mov dword [ecx], edx ; VA=0067D0DA
c3_at 0xc0bf, 6, mov edx, dword [dword eax + 0x1f4] ; VA=0067D0DC
c3_at 0xc0c5, 3, mov ecx, dword [byte ebp + 0x14] ; VA=0067D0E2
c3_at 0xc0c8, 2, mov dword [ecx], edx ; VA=0067D0E5
c3_at 0xc0ca, 6, mov eax, dword [dword eax + 0x1f8] ; VA=0067D0E7
c3_at 0xc0d0, 3, mov edx, dword [byte ebp + 0x18] ; VA=0067D0ED
c3_at 0xc0d3, 2, mov dword [edx], eax ; VA=0067D0F0
c3_at 0xc0d5, 1, pop ebx ; VA=0067D0F2
c3_at 0xc0d6, 1, pop ebp ; VA=0067D0F3
c3_at 0xc0d7, 3, ret 0x14 ; VA=0067D0F4
opaque 0xc0da, 0x27c4f7, 0x1
c3_at 0xc0db, 1, push ebp ; VA=0067D0F8
c3_at 0xc0dc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D0F9
c3_at 0xc0de, 1, push ebx ; VA=0067D0FB
c3_at 0xc0df, 5, call near 0x705944 ; VA=0067D0FC
c3_at 0xc0e4, 3, mov edx, dword [byte ebp + 8] ; VA=0067D101
c3_at 0xc0e7, 5, call near 0x7061c8 ; VA=0067D104
c3_at 0xc0ec, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067D109
c3_at 0xc0ee, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067D10B
c3_at 0xc0f0, 2, je short 0x67d14e ; VA=0067D10D
c3_at 0xc0f2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067D10F
c3_at 0xc0f4, 6, mov edx, dword [dword 0x867434] ; VA=0067D111
c3_at 0xc0fa, 5, call near 0x40470c ; VA=0067D117
c3_at 0xc0ff, 2, c3rr 0x84, al, al ; test al, al ; VA=0067D11C
c3_at 0xc101, 2, je short 0x67d14e ; VA=0067D11E
c3_at 0xc103, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067D120
c3_at 0xc105, 6, mov edx, dword [dword eax + 0x1fc] ; VA=0067D122
c3_at 0xc10b, 3, mov ecx, dword [byte ebp + 0xc] ; VA=0067D128
c3_at 0xc10e, 2, mov dword [ecx], edx ; VA=0067D12B
c3_at 0xc110, 6, mov edx, dword [dword eax + 0x200] ; VA=0067D12D
c3_at 0xc116, 3, mov ecx, dword [byte ebp + 0x10] ; VA=0067D133
c3_at 0xc119, 2, mov dword [ecx], edx ; VA=0067D136
c3_at 0xc11b, 6, mov edx, dword [dword eax + 0x204] ; VA=0067D138
c3_at 0xc121, 3, mov ecx, dword [byte ebp + 0x14] ; VA=0067D13E
c3_at 0xc124, 2, mov dword [ecx], edx ; VA=0067D141
c3_at 0xc126, 6, mov eax, dword [dword eax + 0x208] ; VA=0067D143
c3_at 0xc12c, 3, mov edx, dword [byte ebp + 0x18] ; VA=0067D149
c3_at 0xc12f, 2, mov dword [edx], eax ; VA=0067D14C
c3_at 0xc131, 1, pop ebx ; VA=0067D14E
c3_at 0xc132, 1, pop ebp ; VA=0067D14F
c3_at 0xc133, 3, ret 0x14 ; VA=0067D150
opaque 0xc136, 0x27c553, 0x1
c3_at 0xc137, 1, push ebp ; VA=0067D154
c3_at 0xc138, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D155
c3_at 0xc13a, 1, push ebx ; VA=0067D157
c3_at 0xc13b, 5, call near 0x705944 ; VA=0067D158
c3_at 0xc140, 3, mov edx, dword [byte ebp + 8] ; VA=0067D15D
c3_at 0xc143, 5, call near 0x7061c8 ; VA=0067D160
c3_at 0xc148, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067D165
c3_at 0xc14a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067D167
c3_at 0xc14c, 2, je short 0x67d1aa ; VA=0067D169
c3_at 0xc14e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067D16B
c3_at 0xc150, 6, mov edx, dword [dword 0x867434] ; VA=0067D16D
c3_at 0xc156, 5, call near 0x40470c ; VA=0067D173
c3_at 0xc15b, 2, c3rr 0x84, al, al ; test al, al ; VA=0067D178
c3_at 0xc15d, 2, je short 0x67d1aa ; VA=0067D17A
c3_at 0xc15f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067D17C
c3_at 0xc161, 6, mov edx, dword [dword eax + 0x19c] ; VA=0067D17E
c3_at 0xc167, 3, mov ecx, dword [byte ebp + 0xc] ; VA=0067D184
c3_at 0xc16a, 2, mov dword [ecx], edx ; VA=0067D187
c3_at 0xc16c, 6, mov edx, dword [dword eax + 0x1a0] ; VA=0067D189
c3_at 0xc172, 3, mov ecx, dword [byte ebp + 0x10] ; VA=0067D18F
c3_at 0xc175, 2, mov dword [ecx], edx ; VA=0067D192
c3_at 0xc177, 6, mov edx, dword [dword eax + 0x1a4] ; VA=0067D194
c3_at 0xc17d, 3, mov ecx, dword [byte ebp + 0x14] ; VA=0067D19A
c3_at 0xc180, 2, mov dword [ecx], edx ; VA=0067D19D
c3_at 0xc182, 6, mov eax, dword [dword eax + 0x1a8] ; VA=0067D19F
c3_at 0xc188, 3, mov edx, dword [byte ebp + 0x18] ; VA=0067D1A5
c3_at 0xc18b, 2, mov dword [edx], eax ; VA=0067D1A8
c3_at 0xc18d, 1, pop ebx ; VA=0067D1AA
c3_at 0xc18e, 1, pop ebp ; VA=0067D1AB
c3_at 0xc18f, 3, ret 0x14 ; VA=0067D1AC
opaque 0xc192, 0x27c5af, 0x1
c3_at 0xc193, 1, push ebp ; VA=0067D1B0
c3_at 0xc194, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D1B1
c3_at 0xc196, 1, push ebx ; VA=0067D1B3
c3_at 0xc197, 5, call near 0x705944 ; VA=0067D1B4
c3_at 0xc19c, 3, mov edx, dword [byte ebp + 8] ; VA=0067D1B9
c3_at 0xc19f, 5, call near 0x7061c8 ; VA=0067D1BC
c3_at 0xc1a4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067D1C1
c3_at 0xc1a6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067D1C3
c3_at 0xc1a8, 2, je short 0x67d1e1 ; VA=0067D1C5
c3_at 0xc1aa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067D1C7
c3_at 0xc1ac, 6, mov edx, dword [dword 0x867434] ; VA=0067D1C9
c3_at 0xc1b2, 5, call near 0x40470c ; VA=0067D1CF
c3_at 0xc1b7, 2, c3rr 0x84, al, al ; test al, al ; VA=0067D1D4
c3_at 0xc1b9, 2, je short 0x67d1e1 ; VA=0067D1D6
c3_at 0xc1bb, 3, mov al, byte [byte ebp + 0xc] ; VA=0067D1D8
c3_at 0xc1be, 6, mov byte [dword ebx + 0x1c9], al ; VA=0067D1DB
c3_at 0xc1c4, 1, pop ebx ; VA=0067D1E1
c3_at 0xc1c5, 1, pop ebp ; VA=0067D1E2
c3_at 0xc1c6, 3, ret 8 ; VA=0067D1E3
opaque 0xc1c9, 0x27c5e6, 0x2
c3_at 0xc1cb, 1, push ebp ; VA=0067D1E8
c3_at 0xc1cc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D1E9
c3_at 0xc1ce, 1, push ebx ; VA=0067D1EB
c3_at 0xc1cf, 5, call near 0x705944 ; VA=0067D1EC
c3_at 0xc1d4, 3, mov edx, dword [byte ebp + 8] ; VA=0067D1F1
c3_at 0xc1d7, 5, call near 0x7061c8 ; VA=0067D1F4
c3_at 0xc1dc, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067D1F9
c3_at 0xc1de, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067D1FB
c3_at 0xc1e0, 2, je short 0x67d218 ; VA=0067D1FD
c3_at 0xc1e2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067D1FF
c3_at 0xc1e4, 6, mov edx, dword [dword 0x867434] ; VA=0067D201
c3_at 0xc1ea, 5, call near 0x40470c ; VA=0067D207
c3_at 0xc1ef, 2, c3rr 0x84, al, al ; test al, al ; VA=0067D20C
c3_at 0xc1f1, 2, je short 0x67d218 ; VA=0067D20E
c3_at 0xc1f3, 6, mov al, byte [dword ebx + 0x1c9] ; VA=0067D210
c3_at 0xc1f9, 2, jmp short 0x67d21a ; VA=0067D216
c3_at 0xc1fb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067D218
c3_at 0xc1fd, 1, pop ebx ; VA=0067D21A
c3_at 0xc1fe, 1, pop ebp ; VA=0067D21B
c3_at 0xc1ff, 3, ret 4 ; VA=0067D21C
opaque 0xc202, 0x27c61f, 0x1
c3_at 0xc203, 1, push ebp ; VA=0067D220
c3_at 0xc204, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D221
c3_at 0xc206, 5, call near 0x705944 ; VA=0067D223
c3_at 0xc20b, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067D228
c3_at 0xc20e, 5, call near 0x710248 ; VA=0067D22B
c3_at 0xc213, 6, mov eax, dword [dword eax + 0x26c] ; VA=0067D230
c3_at 0xc219, 3, mov edx, dword [byte ebp + 8] ; VA=0067D236
c3_at 0xc21c, 5, call near 0x5a4734 ; VA=0067D239
c3_at 0xc221, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067D23E
c3_at 0xc223, 2, je short 0x67d24f ; VA=0067D240
c3_at 0xc225, 3, mov eax, dword [byte eax + 0xc] ; VA=0067D242
c3_at 0xc228, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067D245
c3_at 0xc22b, 5, call near 0x53c20c ; VA=0067D248
c3_at 0xc230, 2, jmp short 0x67d251 ; VA=0067D24D
c3_at 0xc232, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067D24F
c3_at 0xc234, 1, pop ebp ; VA=0067D251
c3_at 0xc235, 3, ret 4 ; VA=0067D252
opaque 0xc238, 0x27c655, 0x3
c3_at 0xc23b, 1, push ebp ; VA=0067D258
c3_at 0xc23c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D259
c3_at 0xc23e, 1, push ebx ; VA=0067D25B
c3_at 0xc23f, 1, push esi ; VA=0067D25C
c3_at 0xc240, 3, mov esi, dword [byte ebp + 8] ; VA=0067D25D
c3_at 0xc243, 5, call near 0x705944 ; VA=0067D260
c3_at 0xc248, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067D265
c3_at 0xc24b, 5, call near 0x710248 ; VA=0067D268
c3_at 0xc250, 6, mov eax, dword [dword eax + 0x26c] ; VA=0067D26D
c3_at 0xc256, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067D273
c3_at 0xc259, 5, call near 0x5a4734 ; VA=0067D276
c3_at 0xc25e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067D27B
c3_at 0xc260, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067D27D
c3_at 0xc262, 2, je short 0x67d290 ; VA=0067D27F
c3_at 0xc264, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=0067D281
c3_at 0xc266, 3, mov edx, dword [byte ebp + 0x10] ; VA=0067D283
c3_at 0xc269, 3, mov eax, dword [byte ebx + 0xc] ; VA=0067D286
c3_at 0xc26c, 5, call near 0x53cff8 ; VA=0067D289
c3_at 0xc271, 2, jmp short 0x67d297 ; VA=0067D28E
c3_at 0xc273, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067D290
c3_at 0xc275, 5, call near 0x405400 ; VA=0067D292
c3_at 0xc27a, 1, pop esi ; VA=0067D297
c3_at 0xc27b, 1, pop ebx ; VA=0067D298
c3_at 0xc27c, 1, pop ebp ; VA=0067D299
c3_at 0xc27d, 3, ret 0xc ; VA=0067D29A
opaque 0xc280, 0x27c69d, 0x3
c3_at 0xc283, 1, push ebp ; VA=0067D2A0
c3_at 0xc284, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D2A1
c3_at 0xc286, 1, push ebx ; VA=0067D2A3
c3_at 0xc287, 1, push esi ; VA=0067D2A4
c3_at 0xc288, 3, mov esi, dword [byte ebp + 8] ; VA=0067D2A5
c3_at 0xc28b, 5, call near 0x705944 ; VA=0067D2A8
c3_at 0xc290, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067D2AD
c3_at 0xc293, 5, call near 0x710248 ; VA=0067D2B0
c3_at 0xc298, 6, mov eax, dword [dword eax + 0x26c] ; VA=0067D2B5
c3_at 0xc29e, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067D2BB
c3_at 0xc2a1, 5, call near 0x5a4734 ; VA=0067D2BE
c3_at 0xc2a6, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067D2C3
c3_at 0xc2a8, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067D2C5
c3_at 0xc2aa, 2, je short 0x67d2d8 ; VA=0067D2C7
c3_at 0xc2ac, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=0067D2C9
c3_at 0xc2ae, 3, mov edx, dword [byte ebp + 0x10] ; VA=0067D2CB
c3_at 0xc2b1, 3, mov eax, dword [byte ebx + 0xc] ; VA=0067D2CE
c3_at 0xc2b4, 5, call near 0x53d040 ; VA=0067D2D1
c3_at 0xc2b9, 2, jmp short 0x67d2df ; VA=0067D2D6
c3_at 0xc2bb, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067D2D8
c3_at 0xc2bd, 5, call near 0x405400 ; VA=0067D2DA
c3_at 0xc2c2, 1, pop esi ; VA=0067D2DF
c3_at 0xc2c3, 1, pop ebx ; VA=0067D2E0
c3_at 0xc2c4, 1, pop ebp ; VA=0067D2E1
c3_at 0xc2c5, 3, ret 0xc ; VA=0067D2E2
opaque 0xc2c8, 0x27c6e5, 0x3
c3_at 0xc2cb, 1, push ebp ; VA=0067D2E8
c3_at 0xc2cc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D2E9
c3_at 0xc2ce, 5, call near 0x705944 ; VA=0067D2EB
c3_at 0xc2d3, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067D2F0
c3_at 0xc2d6, 5, call near 0x710248 ; VA=0067D2F3
c3_at 0xc2db, 6, mov eax, dword [dword eax + 0x26c] ; VA=0067D2F8
c3_at 0xc2e1, 3, mov edx, dword [byte ebp + 8] ; VA=0067D2FE
c3_at 0xc2e4, 5, call near 0x5a4734 ; VA=0067D301
c3_at 0xc2e9, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067D306
c3_at 0xc2eb, 2, je short 0x67d317 ; VA=0067D308
c3_at 0xc2ed, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067D30A
c3_at 0xc2f0, 3, mov eax, dword [byte eax + 0xc] ; VA=0067D30D
c3_at 0xc2f3, 5, call near 0x53d0f0 ; VA=0067D310
c3_at 0xc2f8, 2, jmp short 0x67d31a ; VA=0067D315
c3_at 0xc2fa, 3, or eax, strict byte 0xffffffff ; VA=0067D317
c3_at 0xc2fd, 1, pop ebp ; VA=0067D31A
c3_at 0xc2fe, 3, ret 8 ; VA=0067D31B
opaque 0xc301, 0x27c71e, 0x2
c3_at 0xc303, 1, push ebp ; VA=0067D320
c3_at 0xc304, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D321
c3_at 0xc306, 1, push ebx ; VA=0067D323
c3_at 0xc307, 1, push esi ; VA=0067D324
c3_at 0xc308, 3, mov esi, dword [byte ebp + 8] ; VA=0067D325
c3_at 0xc30b, 5, call near 0x705944 ; VA=0067D328
c3_at 0xc310, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067D32D
c3_at 0xc313, 5, call near 0x710248 ; VA=0067D330
c3_at 0xc318, 6, mov eax, dword [dword eax + 0x26c] ; VA=0067D335
c3_at 0xc31e, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067D33B
c3_at 0xc321, 5, call near 0x5a4734 ; VA=0067D33E
c3_at 0xc326, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067D343
c3_at 0xc328, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067D345
c3_at 0xc32a, 2, je short 0x67d358 ; VA=0067D347
c3_at 0xc32c, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=0067D349
c3_at 0xc32e, 3, mov edx, dword [byte ebp + 0x10] ; VA=0067D34B
c3_at 0xc331, 3, mov eax, dword [byte ebx + 0xc] ; VA=0067D34E
c3_at 0xc334, 5, call near 0x53d13c ; VA=0067D351
c3_at 0xc339, 2, jmp short 0x67d35f ; VA=0067D356
c3_at 0xc33b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067D358
c3_at 0xc33d, 5, call near 0x405400 ; VA=0067D35A
c3_at 0xc342, 1, pop esi ; VA=0067D35F
c3_at 0xc343, 1, pop ebx ; VA=0067D360
c3_at 0xc344, 1, pop ebp ; VA=0067D361
c3_at 0xc345, 3, ret 0xc ; VA=0067D362
opaque 0xc348, 0x27c765, 0x3
c3_at 0xc34b, 1, push ebp ; VA=0067D368
c3_at 0xc34c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D369
c3_at 0xc34e, 3, mov eax, dword [byte ebp + 8] ; VA=0067D36B
c3_at 0xc351, 5, call near 0x53b2c0 ; VA=0067D36E
c3_at 0xc356, 1, pop ebp ; VA=0067D373
c3_at 0xc357, 3, ret 4 ; VA=0067D374
opaque 0xc35a, 0x27c777, 0x1
c3_at 0xc35b, 1, push ebp ; VA=0067D378
c3_at 0xc35c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D379
c3_at 0xc35e, 3, mov eax, dword [byte ebp + 8] ; VA=0067D37B
c3_at 0xc361, 5, call near 0x53b2d4 ; VA=0067D37E
c3_at 0xc366, 1, pop ebp ; VA=0067D383
c3_at 0xc367, 3, ret 4 ; VA=0067D384
opaque 0xc36a, 0x27c787, 0x1
c3_at 0xc36b, 1, push ebp ; VA=0067D388
c3_at 0xc36c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D389
c3_at 0xc36e, 3, mov eax, dword [byte ebp + 8] ; VA=0067D38B
c3_at 0xc371, 5, call near 0x53b2e8 ; VA=0067D38E
c3_at 0xc376, 1, pop ebp ; VA=0067D393
c3_at 0xc377, 3, ret 4 ; VA=0067D394
opaque 0xc37a, 0x27c797, 0x1
c3_at 0xc37b, 1, push ebp ; VA=0067D398
c3_at 0xc37c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D399
c3_at 0xc37e, 3, mov eax, dword [byte ebp + 8] ; VA=0067D39B
c3_at 0xc381, 5, call near 0x53b2fc ; VA=0067D39E
c3_at 0xc386, 1, pop ebp ; VA=0067D3A3
c3_at 0xc387, 3, ret 4 ; VA=0067D3A4
opaque 0xc38a, 0x27c7a7, 0x1
c3_at 0xc38b, 1, push ebp ; VA=0067D3A8
c3_at 0xc38c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D3A9
c3_at 0xc38e, 3, mov eax, dword [byte ebp + 8] ; VA=0067D3AB
c3_at 0xc391, 5, call near 0x53b310 ; VA=0067D3AE
c3_at 0xc396, 1, pop ebp ; VA=0067D3B3
c3_at 0xc397, 3, ret 4 ; VA=0067D3B4
opaque 0xc39a, 0x27c7b7, 0x1
c3_at 0xc39b, 1, push ebp ; VA=0067D3B8
c3_at 0xc39c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D3B9
c3_at 0xc39e, 3, mov eax, dword [byte ebp + 8] ; VA=0067D3BB
c3_at 0xc3a1, 5, call near 0x53b324 ; VA=0067D3BE
c3_at 0xc3a6, 1, pop ebp ; VA=0067D3C3
c3_at 0xc3a7, 3, ret 4 ; VA=0067D3C4
opaque 0xc3aa, 0x27c7c7, 0x1
c3_at 0xc3ab, 1, push ebp ; VA=0067D3C8
c3_at 0xc3ac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D3C9
c3_at 0xc3ae, 3, mov eax, dword [byte ebp + 8] ; VA=0067D3CB
c3_at 0xc3b1, 5, call near 0x53b338 ; VA=0067D3CE
c3_at 0xc3b6, 1, pop ebp ; VA=0067D3D3
c3_at 0xc3b7, 3, ret 4 ; VA=0067D3D4
opaque 0xc3ba, 0x27c7d7, 0x1
c3_at 0xc3bb, 1, push ebp ; VA=0067D3D8
c3_at 0xc3bc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D3D9
c3_at 0xc3be, 3, mov eax, dword [byte ebp + 8] ; VA=0067D3DB
c3_at 0xc3c1, 5, call near 0x53b34c ; VA=0067D3DE
c3_at 0xc3c6, 1, pop ebp ; VA=0067D3E3
c3_at 0xc3c7, 3, ret 4 ; VA=0067D3E4
opaque 0xc3ca, 0x27c7e7, 0x1
c3_at 0xc3cb, 1, push ebp ; VA=0067D3E8
c3_at 0xc3cc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D3E9
c3_at 0xc3ce, 3, mov eax, dword [byte ebp + 8] ; VA=0067D3EB
c3_at 0xc3d1, 5, call near 0x53b360 ; VA=0067D3EE
c3_at 0xc3d6, 1, pop ebp ; VA=0067D3F3
c3_at 0xc3d7, 3, ret 4 ; VA=0067D3F4
opaque 0xc3da, 0x27c7f7, 0x1
c3_at 0xc3db, 1, push ebp ; VA=0067D3F8
c3_at 0xc3dc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D3F9
c3_at 0xc3de, 3, mov eax, dword [byte ebp + 8] ; VA=0067D3FB
c3_at 0xc3e1, 5, call near 0x53b374 ; VA=0067D3FE
c3_at 0xc3e6, 1, pop ebp ; VA=0067D403
c3_at 0xc3e7, 3, ret 4 ; VA=0067D404
opaque 0xc3ea, 0x27c807, 0x1
c3_at 0xc3eb, 1, push ebp ; VA=0067D408
c3_at 0xc3ec, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D409
c3_at 0xc3ee, 3, mov eax, dword [byte ebp + 8] ; VA=0067D40B
c3_at 0xc3f1, 5, call near 0x53b388 ; VA=0067D40E
c3_at 0xc3f6, 1, pop ebp ; VA=0067D413
c3_at 0xc3f7, 3, ret 4 ; VA=0067D414
opaque 0xc3fa, 0x27c817, 0x1
c3_at 0xc3fb, 1, push ebp ; VA=0067D418
c3_at 0xc3fc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D419
c3_at 0xc3fe, 3, mov eax, dword [byte ebp + 8] ; VA=0067D41B
c3_at 0xc401, 5, call near 0x53b39c ; VA=0067D41E
c3_at 0xc406, 1, pop ebp ; VA=0067D423
c3_at 0xc407, 3, ret 4 ; VA=0067D424
opaque 0xc40a, 0x27c827, 0x1
c3_at 0xc40b, 1, push ebp ; VA=0067D428
c3_at 0xc40c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D429
c3_at 0xc40e, 3, mov eax, dword [byte ebp + 8] ; VA=0067D42B
c3_at 0xc411, 5, call near 0x53b3b0 ; VA=0067D42E
c3_at 0xc416, 1, pop ebp ; VA=0067D433
c3_at 0xc417, 3, ret 4 ; VA=0067D434
opaque 0xc41a, 0x27c837, 0x1
c3_at 0xc41b, 1, push ebp ; VA=0067D438
c3_at 0xc41c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D439
c3_at 0xc41e, 3, mov eax, dword [byte ebp + 8] ; VA=0067D43B
c3_at 0xc421, 5, call near 0x53b3c4 ; VA=0067D43E
c3_at 0xc426, 1, pop ebp ; VA=0067D443
c3_at 0xc427, 3, ret 4 ; VA=0067D444
opaque 0xc42a, 0x27c847, 0x1
c3_at 0xc42b, 1, push ebp ; VA=0067D448
c3_at 0xc42c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D449
c3_at 0xc42e, 3, mov eax, dword [byte ebp + 8] ; VA=0067D44B
c3_at 0xc431, 5, call near 0x53b3d8 ; VA=0067D44E
c3_at 0xc436, 1, pop ebp ; VA=0067D453
c3_at 0xc437, 3, ret 4 ; VA=0067D454
opaque 0xc43a, 0x27c857, 0x1
c3_at 0xc43b, 1, push ebp ; VA=0067D458
c3_at 0xc43c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D459
c3_at 0xc43e, 3, mov eax, dword [byte ebp + 8] ; VA=0067D45B
c3_at 0xc441, 5, call near 0x53b3ec ; VA=0067D45E
c3_at 0xc446, 1, pop ebp ; VA=0067D463
c3_at 0xc447, 3, ret 4 ; VA=0067D464
opaque 0xc44a, 0x27c867, 0x1
c3_at 0xc44b, 1, push ebp ; VA=0067D468
c3_at 0xc44c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D469
c3_at 0xc44e, 3, mov eax, dword [byte ebp + 8] ; VA=0067D46B
c3_at 0xc451, 5, call near 0x53b400 ; VA=0067D46E
c3_at 0xc456, 1, pop ebp ; VA=0067D473
c3_at 0xc457, 3, ret 4 ; VA=0067D474
opaque 0xc45a, 0x27c877, 0x1
c3_at 0xc45b, 1, push ebp ; VA=0067D478
c3_at 0xc45c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D479
c3_at 0xc45e, 3, mov eax, dword [byte ebp + 8] ; VA=0067D47B
c3_at 0xc461, 5, call near 0x53b414 ; VA=0067D47E
c3_at 0xc466, 1, pop ebp ; VA=0067D483
c3_at 0xc467, 3, ret 4 ; VA=0067D484
opaque 0xc46a, 0x27c887, 0x1
c3_at 0xc46b, 1, push ebp ; VA=0067D488
c3_at 0xc46c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D489
c3_at 0xc46e, 3, mov eax, dword [byte ebp + 8] ; VA=0067D48B
c3_at 0xc471, 5, call near 0x53b428 ; VA=0067D48E
c3_at 0xc476, 1, pop ebp ; VA=0067D493
c3_at 0xc477, 3, ret 4 ; VA=0067D494
opaque 0xc47a, 0x27c897, 0x1
c3_at 0xc47b, 1, push ebp ; VA=0067D498
c3_at 0xc47c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D499
c3_at 0xc47e, 3, mov eax, dword [byte ebp + 8] ; VA=0067D49B
c3_at 0xc481, 5, call near 0x53b43c ; VA=0067D49E
c3_at 0xc486, 1, pop ebp ; VA=0067D4A3
c3_at 0xc487, 3, ret 4 ; VA=0067D4A4
opaque 0xc48a, 0x27c8a7, 0x1
c3_at 0xc48b, 1, push ebp ; VA=0067D4A8
c3_at 0xc48c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D4A9
c3_at 0xc48e, 3, mov eax, dword [byte ebp + 8] ; VA=0067D4AB
c3_at 0xc491, 5, call near 0x53b450 ; VA=0067D4AE
c3_at 0xc496, 1, pop ebp ; VA=0067D4B3
c3_at 0xc497, 3, ret 4 ; VA=0067D4B4
opaque 0xc49a, 0x27c8b7, 0x1
c3_at 0xc49b, 1, push ebp ; VA=0067D4B8
c3_at 0xc49c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D4B9
c3_at 0xc49e, 3, mov eax, dword [byte ebp + 8] ; VA=0067D4BB
c3_at 0xc4a1, 5, call near 0x53b464 ; VA=0067D4BE
c3_at 0xc4a6, 1, pop ebp ; VA=0067D4C3
c3_at 0xc4a7, 3, ret 4 ; VA=0067D4C4
opaque 0xc4aa, 0x27c8c7, 0x1
c3_at 0xc4ab, 1, push ebp ; VA=0067D4C8
c3_at 0xc4ac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D4C9
c3_at 0xc4ae, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067D4CB
c3_at 0xc4b1, 3, mov eax, dword [byte ebp + 8] ; VA=0067D4CE
c3_at 0xc4b4, 5, call near 0x53b478 ; VA=0067D4D1
c3_at 0xc4b9, 1, pop ebp ; VA=0067D4D6
c3_at 0xc4ba, 3, ret 8 ; VA=0067D4D7
opaque 0xc4bd, 0x27c8da, 0x2
c3_at 0xc4bf, 1, push ebp ; VA=0067D4DC
c3_at 0xc4c0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D4DD
c3_at 0xc4c2, 3, add esp, strict byte -0x18 ; VA=0067D4DF
c3_at 0xc4c5, 1, push ebx ; VA=0067D4E2
c3_at 0xc4c6, 1, push esi ; VA=0067D4E3
c3_at 0xc4c7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067D4E4
c3_at 0xc4c9, 3, mov dword [byte ebp - 0x18], eax ; VA=0067D4E6
c3_at 0xc4cc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067D4E9
c3_at 0xc4ce, 1, push ebp ; VA=0067D4EB
c3_at 0xc4cf, 5, push strict dword 0x67d5dd ; VA=0067D4EC
c3_at 0xc4d4, 3, push dword fs:[eax] ; VA=0067D4F1
c3_at 0xc4d7, 3, mov dword fs:[eax], esp ; VA=0067D4F4
c3_at 0xc4da, 5, call near 0x705944 ; VA=0067D4F7
c3_at 0xc4df, 3, mov edx, dword [byte ebp + 8] ; VA=0067D4FC
c3_at 0xc4e2, 5, call near 0x7061c8 ; VA=0067D4FF
c3_at 0xc4e7, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067D504
c3_at 0xc4e9, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067D506
c3_at 0xc4eb, 6, je near 0x67d5c7 ; VA=0067D508
c3_at 0xc4f1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067D50E
c3_at 0xc4f3, 6, mov edx, dword [dword 0x867434] ; VA=0067D510
c3_at 0xc4f9, 5, call near 0x40470c ; VA=0067D516
c3_at 0xc4fe, 2, c3rr 0x84, al, al ; test al, al ; VA=0067D51B
c3_at 0xc500, 6, je near 0x67d5c7 ; VA=0067D51D
c3_at 0xc506, 7, cmp dword [dword ebx + 0x194], strict byte 0 ; VA=0067D523
c3_at 0xc50d, 6, je near 0x67d5c7 ; VA=0067D52A
c3_at 0xc513, 2, push strict byte 1 ; VA=0067D530
c3_at 0xc515, 2, c3rr 0x8b, esi, ebx ; mov esi, ebx ; VA=0067D532
c3_at 0xc517, 6, lea eax, [dword esi + 0x19c] ; VA=0067D534
c3_at 0xc51d, 1, push eax ; VA=0067D53A
c3_at 0xc51e, 6, lea eax, [dword esi + 0x1cc] ; VA=0067D53B
c3_at 0xc524, 1, push eax ; VA=0067D541
c3_at 0xc525, 6, lea eax, [dword esi + 0x1dc] ; VA=0067D542
c3_at 0xc52b, 1, push eax ; VA=0067D548
c3_at 0xc52c, 6, lea eax, [dword esi + 0x1ec] ; VA=0067D549
c3_at 0xc532, 1, push eax ; VA=0067D54F
c3_at 0xc533, 6, lea eax, [dword esi + 0x1fc] ; VA=0067D550
c3_at 0xc539, 1, push eax ; VA=0067D556
c3_at 0xc53a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067D557
c3_at 0xc53c, 5, call near 0x86ac1c ; VA=0067D559
c3_at 0xc541, 1, push eax ; VA=0067D55E
c3_at 0xc542, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067D55F
c3_at 0xc544, 5, call near 0x86ac38 ; VA=0067D561
c3_at 0xc549, 1, push eax ; VA=0067D566
c3_at 0xc54a, 3, mov eax, dword [byte ebp + 0x10] ; VA=0067D567
c3_at 0xc54d, 1, push eax ; VA=0067D56A
c3_at 0xc54e, 3, mov eax, dword [byte ebp + 0x14] ; VA=0067D56B
c3_at 0xc551, 1, push eax ; VA=0067D56E
c3_at 0xc552, 3, lea eax, [byte ebp - 4] ; VA=0067D56F
c3_at 0xc555, 1, push eax ; VA=0067D572
c3_at 0xc556, 3, lea eax, [byte ebp - 0x14] ; VA=0067D573
c3_at 0xc559, 1, push eax ; VA=0067D576
c3_at 0xc55a, 6, mov ecx, dword [dword esi + 0x194] ; VA=0067D577
c3_at 0xc560, 6, mov eax, dword [dword esi + 0x1c0] ; VA=0067D57D
c3_at 0xc566, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067D583
c3_at 0xc569, 5, call near 0x53b524 ; VA=0067D586
c3_at 0xc56e, 3, mov eax, dword [byte ebp + 0x1c] ; VA=0067D58B
c3_at 0xc571, 3, mov edx, dword [byte ebp - 0x14] ; VA=0067D58E
c3_at 0xc574, 2, mov dword [eax], edx ; VA=0067D591
c3_at 0xc576, 3, mov eax, dword [byte ebp + 0x20] ; VA=0067D593
c3_at 0xc579, 3, mov edx, dword [byte ebp - 0x10] ; VA=0067D596
c3_at 0xc57c, 2, mov dword [eax], edx ; VA=0067D599
c3_at 0xc57e, 3, mov eax, dword [byte ebp + 0x24] ; VA=0067D59B
c3_at 0xc581, 3, mov edx, dword [byte ebp - 0xc] ; VA=0067D59E
c3_at 0xc584, 2, mov dword [eax], edx ; VA=0067D5A1
c3_at 0xc586, 3, mov eax, dword [byte ebp + 0x28] ; VA=0067D5A3
c3_at 0xc589, 3, mov edx, dword [byte ebp - 8] ; VA=0067D5A6
c3_at 0xc58c, 2, mov dword [eax], edx ; VA=0067D5A9
c3_at 0xc58e, 3, lea ecx, [byte ebp - 0x18] ; VA=0067D5AB
c3_at 0xc591, 6, mov eax, dword [dword esi + 0x194] ; VA=0067D5AE
c3_at 0xc597, 3, mov edx, dword [byte ebp - 4] ; VA=0067D5B4
c3_at 0xc59a, 5, call near 0x53d040 ; VA=0067D5B7
c3_at 0xc59f, 3, mov edx, dword [byte ebp - 0x18] ; VA=0067D5BC
c3_at 0xc5a2, 3, mov eax, dword [byte ebp + 0x18] ; VA=0067D5BF
c3_at 0xc5a5, 5, call near 0x405454 ; VA=0067D5C2
c3_at 0xc5aa, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067D5C7
c3_at 0xc5ac, 1, pop edx ; VA=0067D5C9
c3_at 0xc5ad, 1, pop ecx ; VA=0067D5CA
c3_at 0xc5ae, 1, pop ecx ; VA=0067D5CB
c3_at 0xc5af, 3, mov dword fs:[eax], edx ; VA=0067D5CC
c3_at 0xc5b2, 5, push strict dword 0x67d5e4 ; VA=0067D5CF
c3_at 0xc5b7, 3, lea eax, [byte ebp - 0x18] ; VA=0067D5D4
c3_at 0xc5ba, 5, call near 0x405400 ; VA=0067D5D7
c3_at 0xc5bf, 1, ret ; VA=0067D5DC
opaque 0xc5c0, 0x27c9dd, 0xf
c3_at 0xc5cf, 1, push ebp ; VA=0067D5EC
c3_at 0xc5d0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D5ED
c3_at 0xc5d2, 3, mov eax, dword [byte ebp + 8] ; VA=0067D5EF
c3_at 0xc5d5, 5, call near 0x53b598 ; VA=0067D5F2
c3_at 0xc5da, 1, pop ebp ; VA=0067D5F7
c3_at 0xc5db, 3, ret 4 ; VA=0067D5F8
opaque 0xc5de, 0x27c9fb, 0x1
c3_at 0xc5df, 1, push ebp ; VA=0067D5FC
c3_at 0xc5e0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D5FD
c3_at 0xc5e2, 3, mov eax, dword [byte ebp + 0x14] ; VA=0067D5FF
c3_at 0xc5e5, 1, push eax ; VA=0067D602
c3_at 0xc5e6, 3, mov eax, dword [byte ebp + 0x18] ; VA=0067D603
c3_at 0xc5e9, 1, push eax ; VA=0067D606
c3_at 0xc5ea, 3, mov ecx, dword [byte ebp + 0x10] ; VA=0067D607
c3_at 0xc5ed, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067D60A
c3_at 0xc5f0, 3, mov eax, dword [byte ebp + 8] ; VA=0067D60D
c3_at 0xc5f3, 5, call near 0x53b674 ; VA=0067D610
c3_at 0xc5f8, 1, pop ebp ; VA=0067D615
c3_at 0xc5f9, 3, ret 0x14 ; VA=0067D616
opaque 0xc5fc, 0x27ca19, 0x3
c3_at 0xc5ff, 1, push ebp ; VA=0067D61C
c3_at 0xc600, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D61D
c3_at 0xc602, 3, add esp, strict byte -0x18 ; VA=0067D61F
c3_at 0xc605, 1, push ebx ; VA=0067D622
c3_at 0xc606, 1, push esi ; VA=0067D623
c3_at 0xc607, 1, push edi ; VA=0067D624
c3_at 0xc608, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067D625
c3_at 0xc60a, 3, mov dword [byte ebp - 0x18], eax ; VA=0067D627
c3_at 0xc60d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067D62A
c3_at 0xc60f, 1, push ebp ; VA=0067D62C
c3_at 0xc610, 5, push strict dword 0x67d72e ; VA=0067D62D
c3_at 0xc615, 3, push dword fs:[eax] ; VA=0067D632
c3_at 0xc618, 3, mov dword fs:[eax], esp ; VA=0067D635
c3_at 0xc61b, 5, call near 0x705944 ; VA=0067D638
c3_at 0xc620, 3, mov edx, dword [byte ebp + 8] ; VA=0067D63D
c3_at 0xc623, 5, call near 0x7061c8 ; VA=0067D640
c3_at 0xc628, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=0067D645
c3_at 0xc62a, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=0067D647
c3_at 0xc62c, 6, je near 0x67d716 ; VA=0067D649
c3_at 0xc632, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=0067D64F
c3_at 0xc634, 6, mov edx, dword [dword 0x867434] ; VA=0067D651
c3_at 0xc63a, 5, call near 0x40470c ; VA=0067D657
c3_at 0xc63f, 2, c3rr 0x84, al, al ; test al, al ; VA=0067D65C
c3_at 0xc641, 6, je near 0x67d716 ; VA=0067D65E
c3_at 0xc647, 7, cmp dword [dword edi + 0x194], strict byte 0 ; VA=0067D664
c3_at 0xc64e, 6, je near 0x67d716 ; VA=0067D66B
c3_at 0xc654, 2, c3rr 0x8b, esi, edi ; mov esi, edi ; VA=0067D671
c3_at 0xc656, 6, lea eax, [dword esi + 0x19c] ; VA=0067D673
c3_at 0xc65c, 1, push eax ; VA=0067D679
c3_at 0xc65d, 6, lea eax, [dword esi + 0x1cc] ; VA=0067D67A
c3_at 0xc663, 1, push eax ; VA=0067D680
c3_at 0xc664, 6, lea eax, [dword esi + 0x1dc] ; VA=0067D681
c3_at 0xc66a, 1, push eax ; VA=0067D687
c3_at 0xc66b, 6, lea eax, [dword esi + 0x1ec] ; VA=0067D688
c3_at 0xc671, 1, push eax ; VA=0067D68E
c3_at 0xc672, 6, lea eax, [dword esi + 0x1fc] ; VA=0067D68F
c3_at 0xc678, 1, push eax ; VA=0067D695
c3_at 0xc679, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067D696
c3_at 0xc67b, 5, call near 0x86ac1c ; VA=0067D698
c3_at 0xc680, 1, push eax ; VA=0067D69D
c3_at 0xc681, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067D69E
c3_at 0xc683, 5, call near 0x86ac38 ; VA=0067D6A0
c3_at 0xc688, 1, push eax ; VA=0067D6A5
c3_at 0xc689, 3, mov eax, dword [byte ebp + 0x10] ; VA=0067D6A6
c3_at 0xc68c, 1, push eax ; VA=0067D6A9
c3_at 0xc68d, 3, mov eax, dword [byte ebp + 0x14] ; VA=0067D6AA
c3_at 0xc690, 1, push eax ; VA=0067D6AD
c3_at 0xc691, 3, mov eax, dword [byte ebp + 0x18] ; VA=0067D6AE
c3_at 0xc694, 1, push eax ; VA=0067D6B1
c3_at 0xc695, 3, mov eax, dword [byte ebp + 0x1c] ; VA=0067D6B2
c3_at 0xc698, 1, push eax ; VA=0067D6B5
c3_at 0xc699, 3, mov eax, dword [byte ebp + 0x20] ; VA=0067D6B6
c3_at 0xc69c, 1, push eax ; VA=0067D6B9
c3_at 0xc69d, 3, lea eax, [byte ebp - 4] ; VA=0067D6BA
c3_at 0xc6a0, 1, push eax ; VA=0067D6BD
c3_at 0xc6a1, 3, lea eax, [byte ebp - 0x14] ; VA=0067D6BE
c3_at 0xc6a4, 1, push eax ; VA=0067D6C1
c3_at 0xc6a5, 6, mov ecx, dword [dword esi + 0x194] ; VA=0067D6C2
c3_at 0xc6ab, 6, mov eax, dword [dword esi + 0x1c0] ; VA=0067D6C8
c3_at 0xc6b1, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067D6CE
c3_at 0xc6b4, 5, call near 0x53b7d8 ; VA=0067D6D1
c3_at 0xc6b9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067D6D6
c3_at 0xc6bb, 3, mov eax, dword [byte ebp + 0x28] ; VA=0067D6D8
c3_at 0xc6be, 3, mov edx, dword [byte ebp - 0x14] ; VA=0067D6DB
c3_at 0xc6c1, 2, mov dword [eax], edx ; VA=0067D6DE
c3_at 0xc6c3, 3, mov eax, dword [byte ebp + 0x2c] ; VA=0067D6E0
c3_at 0xc6c6, 3, mov edx, dword [byte ebp - 0x10] ; VA=0067D6E3
c3_at 0xc6c9, 2, mov dword [eax], edx ; VA=0067D6E6
c3_at 0xc6cb, 3, mov eax, dword [byte ebp + 0x30] ; VA=0067D6E8
c3_at 0xc6ce, 3, mov edx, dword [byte ebp - 0xc] ; VA=0067D6EB
c3_at 0xc6d1, 2, mov dword [eax], edx ; VA=0067D6EE
c3_at 0xc6d3, 3, mov eax, dword [byte ebp + 0x34] ; VA=0067D6F0
c3_at 0xc6d6, 3, mov edx, dword [byte ebp - 8] ; VA=0067D6F3
c3_at 0xc6d9, 2, mov dword [eax], edx ; VA=0067D6F6
c3_at 0xc6db, 3, lea ecx, [byte ebp - 0x18] ; VA=0067D6F8
c3_at 0xc6de, 6, mov eax, dword [dword esi + 0x194] ; VA=0067D6FB
c3_at 0xc6e4, 3, mov edx, dword [byte ebp - 4] ; VA=0067D701
c3_at 0xc6e7, 5, call near 0x53d040 ; VA=0067D704
c3_at 0xc6ec, 3, mov edx, dword [byte ebp - 0x18] ; VA=0067D709
c3_at 0xc6ef, 3, mov eax, dword [byte ebp + 0x24] ; VA=0067D70C
c3_at 0xc6f2, 5, call near 0x405454 ; VA=0067D70F
c3_at 0xc6f7, 2, jmp short 0x67d718 ; VA=0067D714
c3_at 0xc6f9, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=0067D716
c3_at 0xc6fb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067D718
c3_at 0xc6fd, 1, pop edx ; VA=0067D71A
c3_at 0xc6fe, 1, pop ecx ; VA=0067D71B
c3_at 0xc6ff, 1, pop ecx ; VA=0067D71C
c3_at 0xc700, 3, mov dword fs:[eax], edx ; VA=0067D71D
c3_at 0xc703, 5, push strict dword 0x67d735 ; VA=0067D720
c3_at 0xc708, 3, lea eax, [byte ebp - 0x18] ; VA=0067D725
c3_at 0xc70b, 5, call near 0x405400 ; VA=0067D728
c3_at 0xc710, 1, ret ; VA=0067D72D
opaque 0xc711, 0x27cb2e, 0x12
c3_at 0xc723, 1, push ebp ; VA=0067D740
c3_at 0xc724, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D741
c3_at 0xc726, 3, mov eax, dword [byte ebp + 0x14] ; VA=0067D743
c3_at 0xc729, 1, push eax ; VA=0067D746
c3_at 0xc72a, 3, mov eax, dword [byte ebp + 0x18] ; VA=0067D747
c3_at 0xc72d, 1, push eax ; VA=0067D74A
c3_at 0xc72e, 3, mov eax, dword [byte ebp + 0x1c] ; VA=0067D74B
c3_at 0xc731, 1, push eax ; VA=0067D74E
c3_at 0xc732, 3, mov ecx, dword [byte ebp + 0x10] ; VA=0067D74F
c3_at 0xc735, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067D752
c3_at 0xc738, 3, mov eax, dword [byte ebp + 8] ; VA=0067D755
c3_at 0xc73b, 5, call near 0x53b874 ; VA=0067D758
c3_at 0xc740, 1, pop ebp ; VA=0067D75D
c3_at 0xc741, 3, ret 0x18 ; VA=0067D75E
opaque 0xc744, 0x27cb61, 0x3
c3_at 0xc747, 1, push ebp ; VA=0067D764
c3_at 0xc748, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D765
c3_at 0xc74a, 3, add esp, strict byte -0x18 ; VA=0067D767
c3_at 0xc74d, 1, push ebx ; VA=0067D76A
c3_at 0xc74e, 1, push esi ; VA=0067D76B
c3_at 0xc74f, 1, push edi ; VA=0067D76C
c3_at 0xc750, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067D76D
c3_at 0xc752, 3, mov dword [byte ebp - 0x18], eax ; VA=0067D76F
c3_at 0xc755, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067D772
c3_at 0xc757, 1, push ebp ; VA=0067D774
c3_at 0xc758, 5, push strict dword 0x67d87a ; VA=0067D775
c3_at 0xc75d, 3, push dword fs:[eax] ; VA=0067D77A
c3_at 0xc760, 3, mov dword fs:[eax], esp ; VA=0067D77D
c3_at 0xc763, 5, call near 0x705944 ; VA=0067D780
c3_at 0xc768, 3, mov edx, dword [byte ebp + 8] ; VA=0067D785
c3_at 0xc76b, 5, call near 0x7061c8 ; VA=0067D788
c3_at 0xc770, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=0067D78D
c3_at 0xc772, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=0067D78F
c3_at 0xc774, 6, je near 0x67d862 ; VA=0067D791
c3_at 0xc77a, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=0067D797
c3_at 0xc77c, 6, mov edx, dword [dword 0x867434] ; VA=0067D799
c3_at 0xc782, 5, call near 0x40470c ; VA=0067D79F
c3_at 0xc787, 2, c3rr 0x84, al, al ; test al, al ; VA=0067D7A4
c3_at 0xc789, 6, je near 0x67d862 ; VA=0067D7A6
c3_at 0xc78f, 7, cmp dword [dword edi + 0x194], strict byte 0 ; VA=0067D7AC
c3_at 0xc796, 6, je near 0x67d862 ; VA=0067D7B3
c3_at 0xc79c, 2, c3rr 0x8b, esi, edi ; mov esi, edi ; VA=0067D7B9
c3_at 0xc79e, 6, lea eax, [dword esi + 0x19c] ; VA=0067D7BB
c3_at 0xc7a4, 1, push eax ; VA=0067D7C1
c3_at 0xc7a5, 6, lea eax, [dword esi + 0x1cc] ; VA=0067D7C2
c3_at 0xc7ab, 1, push eax ; VA=0067D7C8
c3_at 0xc7ac, 6, lea eax, [dword esi + 0x1dc] ; VA=0067D7C9
c3_at 0xc7b2, 1, push eax ; VA=0067D7CF
c3_at 0xc7b3, 6, lea eax, [dword esi + 0x1ec] ; VA=0067D7D0
c3_at 0xc7b9, 1, push eax ; VA=0067D7D6
c3_at 0xc7ba, 6, lea eax, [dword esi + 0x1fc] ; VA=0067D7D7
c3_at 0xc7c0, 1, push eax ; VA=0067D7DD
c3_at 0xc7c1, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067D7DE
c3_at 0xc7c3, 5, call near 0x86ac1c ; VA=0067D7E0
c3_at 0xc7c8, 1, push eax ; VA=0067D7E5
c3_at 0xc7c9, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067D7E6
c3_at 0xc7cb, 5, call near 0x86ac38 ; VA=0067D7E8
c3_at 0xc7d0, 1, push eax ; VA=0067D7ED
c3_at 0xc7d1, 3, mov eax, dword [byte ebp + 0x10] ; VA=0067D7EE
c3_at 0xc7d4, 1, push eax ; VA=0067D7F1
c3_at 0xc7d5, 3, mov eax, dword [byte ebp + 0x14] ; VA=0067D7F2
c3_at 0xc7d8, 1, push eax ; VA=0067D7F5
c3_at 0xc7d9, 3, mov eax, dword [byte ebp + 0x18] ; VA=0067D7F6
c3_at 0xc7dc, 1, push eax ; VA=0067D7F9
c3_at 0xc7dd, 3, mov eax, dword [byte ebp + 0x1c] ; VA=0067D7FA
c3_at 0xc7e0, 1, push eax ; VA=0067D7FD
c3_at 0xc7e1, 3, mov eax, dword [byte ebp + 0x20] ; VA=0067D7FE
c3_at 0xc7e4, 1, push eax ; VA=0067D801
c3_at 0xc7e5, 3, mov eax, dword [byte ebp + 0x24] ; VA=0067D802
c3_at 0xc7e8, 1, push eax ; VA=0067D805
c3_at 0xc7e9, 3, lea eax, [byte ebp - 4] ; VA=0067D806
c3_at 0xc7ec, 1, push eax ; VA=0067D809
c3_at 0xc7ed, 3, lea eax, [byte ebp - 0x14] ; VA=0067D80A
c3_at 0xc7f0, 1, push eax ; VA=0067D80D
c3_at 0xc7f1, 6, mov ecx, dword [dword esi + 0x194] ; VA=0067D80E
c3_at 0xc7f7, 6, mov eax, dword [dword esi + 0x1c0] ; VA=0067D814
c3_at 0xc7fd, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067D81A
c3_at 0xc800, 5, call near 0x53ba0c ; VA=0067D81D
c3_at 0xc805, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067D822
c3_at 0xc807, 3, mov eax, dword [byte ebp + 0x2c] ; VA=0067D824
c3_at 0xc80a, 3, mov edx, dword [byte ebp - 0x14] ; VA=0067D827
c3_at 0xc80d, 2, mov dword [eax], edx ; VA=0067D82A
c3_at 0xc80f, 3, mov eax, dword [byte ebp + 0x30] ; VA=0067D82C
c3_at 0xc812, 3, mov edx, dword [byte ebp - 0x10] ; VA=0067D82F
c3_at 0xc815, 2, mov dword [eax], edx ; VA=0067D832
c3_at 0xc817, 3, mov eax, dword [byte ebp + 0x34] ; VA=0067D834
c3_at 0xc81a, 3, mov edx, dword [byte ebp - 0xc] ; VA=0067D837
c3_at 0xc81d, 2, mov dword [eax], edx ; VA=0067D83A
c3_at 0xc81f, 3, mov eax, dword [byte ebp + 0x38] ; VA=0067D83C
c3_at 0xc822, 3, mov edx, dword [byte ebp - 8] ; VA=0067D83F
c3_at 0xc825, 2, mov dword [eax], edx ; VA=0067D842
c3_at 0xc827, 3, lea ecx, [byte ebp - 0x18] ; VA=0067D844
c3_at 0xc82a, 6, mov eax, dword [dword esi + 0x194] ; VA=0067D847
c3_at 0xc830, 3, mov edx, dword [byte ebp - 4] ; VA=0067D84D
c3_at 0xc833, 5, call near 0x53d040 ; VA=0067D850
c3_at 0xc838, 3, mov edx, dword [byte ebp - 0x18] ; VA=0067D855
c3_at 0xc83b, 3, mov eax, dword [byte ebp + 0x28] ; VA=0067D858
c3_at 0xc83e, 5, call near 0x405454 ; VA=0067D85B
c3_at 0xc843, 2, jmp short 0x67d864 ; VA=0067D860
c3_at 0xc845, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=0067D862
c3_at 0xc847, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067D864
c3_at 0xc849, 1, pop edx ; VA=0067D866
c3_at 0xc84a, 1, pop ecx ; VA=0067D867
c3_at 0xc84b, 1, pop ecx ; VA=0067D868
c3_at 0xc84c, 3, mov dword fs:[eax], edx ; VA=0067D869
c3_at 0xc84f, 5, push strict dword 0x67d881 ; VA=0067D86C
c3_at 0xc854, 3, lea eax, [byte ebp - 0x18] ; VA=0067D871
c3_at 0xc857, 5, call near 0x405400 ; VA=0067D874
c3_at 0xc85c, 1, ret ; VA=0067D879
opaque 0xc85d, 0x27cc7a, 0x12
c3_at 0xc86f, 1, push ebp ; VA=0067D88C
c3_at 0xc870, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D88D
c3_at 0xc872, 1, push ebx ; VA=0067D88F
c3_at 0xc873, 3, mov eax, dword [byte ebp + 0xc] ; VA=0067D890
c3_at 0xc876, 5, call near 0x4058b0 ; VA=0067D893
c3_at 0xc87b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067D898
c3_at 0xc87d, 1, push ebp ; VA=0067D89A
c3_at 0xc87e, 5, push strict dword 0x67d8c9 ; VA=0067D89B
c3_at 0xc883, 3, push dword fs:[eax] ; VA=0067D8A0
c3_at 0xc886, 3, mov dword fs:[eax], esp ; VA=0067D8A3
c3_at 0xc889, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067D8A6
c3_at 0xc88c, 3, mov eax, dword [byte ebp + 8] ; VA=0067D8A9
c3_at 0xc88f, 5, call near 0x53baac ; VA=0067D8AC
c3_at 0xc894, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067D8B1
c3_at 0xc896, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067D8B3
c3_at 0xc898, 1, pop edx ; VA=0067D8B5
c3_at 0xc899, 1, pop ecx ; VA=0067D8B6
c3_at 0xc89a, 1, pop ecx ; VA=0067D8B7
c3_at 0xc89b, 3, mov dword fs:[eax], edx ; VA=0067D8B8
c3_at 0xc89e, 5, push strict dword 0x67d8d0 ; VA=0067D8BB
c3_at 0xc8a3, 3, lea eax, [byte ebp + 0xc] ; VA=0067D8C0
c3_at 0xc8a6, 5, call near 0x405400 ; VA=0067D8C3
c3_at 0xc8ab, 1, ret ; VA=0067D8C8
opaque 0xc8ac, 0x27ccc9, 0xf
c3_at 0xc8bb, 1, push ebp ; VA=0067D8D8
c3_at 0xc8bc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D8D9
c3_at 0xc8be, 3, mov eax, dword [byte ebp + 0x14] ; VA=0067D8DB
c3_at 0xc8c1, 1, push eax ; VA=0067D8DE
c3_at 0xc8c2, 3, mov eax, dword [byte ebp + 0x18] ; VA=0067D8DF
c3_at 0xc8c5, 1, push eax ; VA=0067D8E2
c3_at 0xc8c6, 3, mov ecx, dword [byte ebp + 0x10] ; VA=0067D8E3
c3_at 0xc8c9, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067D8E6
c3_at 0xc8cc, 3, mov eax, dword [byte ebp + 8] ; VA=0067D8E9
c3_at 0xc8cf, 5, call near 0x53bba4 ; VA=0067D8EC
c3_at 0xc8d4, 1, pop ebp ; VA=0067D8F1
c3_at 0xc8d5, 3, ret 0x14 ; VA=0067D8F2
opaque 0xc8d8, 0x27ccf5, 0x3
c3_at 0xc8db, 1, push ebp ; VA=0067D8F8
c3_at 0xc8dc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D8F9
c3_at 0xc8de, 3, mov eax, dword [byte ebp + 8] ; VA=0067D8FB
c3_at 0xc8e1, 5, call near 0x53bd54 ; VA=0067D8FE
c3_at 0xc8e6, 1, pop ebp ; VA=0067D903
c3_at 0xc8e7, 3, ret 4 ; VA=0067D904
opaque 0xc8ea, 0x27cd07, 0x1
c3_at 0xc8eb, 1, push ebp ; VA=0067D908
c3_at 0xc8ec, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D909
c3_at 0xc8ee, 3, mov eax, dword [byte ebp + 8] ; VA=0067D90B
c3_at 0xc8f1, 5, call near 0x53bd60 ; VA=0067D90E
c3_at 0xc8f6, 1, pop ebp ; VA=0067D913
c3_at 0xc8f7, 3, ret 4 ; VA=0067D914
opaque 0xc8fa, 0x27cd17, 0x1
c3_at 0xc8fb, 1, push ebp ; VA=0067D918
c3_at 0xc8fc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D919
c3_at 0xc8fe, 3, mov eax, dword [byte ebp + 0x10] ; VA=0067D91B
c3_at 0xc901, 5, call near 0x4058b0 ; VA=0067D91E
c3_at 0xc906, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067D923
c3_at 0xc908, 1, push ebp ; VA=0067D925
c3_at 0xc909, 5, push strict dword 0x67d955 ; VA=0067D926
c3_at 0xc90e, 3, push dword fs:[eax] ; VA=0067D92B
c3_at 0xc911, 3, mov dword fs:[eax], esp ; VA=0067D92E
c3_at 0xc914, 3, mov ecx, dword [byte ebp + 8] ; VA=0067D931
c3_at 0xc917, 3, mov edx, dword [byte ebp + 0x10] ; VA=0067D934
c3_at 0xc91a, 3, mov eax, dword [byte ebp + 0xc] ; VA=0067D937
c3_at 0xc91d, 5, call near 0x53bd6c ; VA=0067D93A
c3_at 0xc922, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067D93F
c3_at 0xc924, 1, pop edx ; VA=0067D941
c3_at 0xc925, 1, pop ecx ; VA=0067D942
c3_at 0xc926, 1, pop ecx ; VA=0067D943
c3_at 0xc927, 3, mov dword fs:[eax], edx ; VA=0067D944
c3_at 0xc92a, 5, push strict dword 0x67d95c ; VA=0067D947
c3_at 0xc92f, 3, lea eax, [byte ebp + 0x10] ; VA=0067D94C
c3_at 0xc932, 5, call near 0x405400 ; VA=0067D94F
c3_at 0xc937, 1, ret ; VA=0067D954
c3_at 0xc938, 5, jmp near 0x404d1c ; VA=0067D955
c3_at 0xc93d, 2, jmp short 0x67d94c ; VA=0067D95A
c3_at 0xc93f, 1, pop ebp ; VA=0067D95C
c3_at 0xc940, 3, ret 0xc ; VA=0067D95D
c3_at 0xc943, 1, push ebp ; VA=0067D960
c3_at 0xc944, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D961
c3_at 0xc946, 1, push ebx ; VA=0067D963
c3_at 0xc947, 3, mov eax, dword [byte ebp + 8] ; VA=0067D964
c3_at 0xc94a, 5, call near 0x4058b0 ; VA=0067D967
c3_at 0xc94f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067D96C
c3_at 0xc951, 1, push ebp ; VA=0067D96E
c3_at 0xc952, 5, push strict dword 0x67d99a ; VA=0067D96F
c3_at 0xc957, 3, push dword fs:[eax] ; VA=0067D974
c3_at 0xc95a, 3, mov dword fs:[eax], esp ; VA=0067D977
c3_at 0xc95d, 3, mov eax, dword [byte ebp + 8] ; VA=0067D97A
c3_at 0xc960, 5, call near 0x89a8e8 ; VA=0067D97D
c3_at 0xc965, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067D982
c3_at 0xc967, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067D984
c3_at 0xc969, 1, pop edx ; VA=0067D986
c3_at 0xc96a, 1, pop ecx ; VA=0067D987
c3_at 0xc96b, 1, pop ecx ; VA=0067D988
c3_at 0xc96c, 3, mov dword fs:[eax], edx ; VA=0067D989
c3_at 0xc96f, 5, push strict dword 0x67d9a1 ; VA=0067D98C
c3_at 0xc974, 3, lea eax, [byte ebp + 8] ; VA=0067D991
c3_at 0xc977, 5, call near 0x405400 ; VA=0067D994
c3_at 0xc97c, 1, ret ; VA=0067D999
opaque 0xc97d, 0x27cd9a, 0xe
c3_at 0xc98b, 1, push ebp ; VA=0067D9A8
c3_at 0xc98c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D9A9
c3_at 0xc98e, 3, add esp, strict byte -0x10 ; VA=0067D9AB
c3_at 0xc991, 3, push dword [byte ebp + 0xc] ; VA=0067D9AE
c3_at 0xc994, 3, push dword [byte ebp + 0x10] ; VA=0067D9B1
c3_at 0xc997, 3, push dword [byte ebp + 0x14] ; VA=0067D9B4
c3_at 0xc99a, 2, push strict byte 0 ; VA=0067D9B7
c3_at 0xc99c, 3, lea eax, [byte ebp - 0x10] ; VA=0067D9B9
c3_at 0xc99f, 5, call near 0x4a21e8 ; VA=0067D9BC
c3_at 0xc9a4, 3, lea eax, [byte ebp - 0x10] ; VA=0067D9C1
c3_at 0xc9a7, 3, mov edx, dword [byte ebp + 8] ; VA=0067D9C4
c3_at 0xc9aa, 5, call near 0x89aa14 ; VA=0067D9C7
c3_at 0xc9af, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0067D9CC
c3_at 0xc9b1, 1, pop ebp ; VA=0067D9CE
c3_at 0xc9b2, 3, ret 0x10 ; VA=0067D9CF
opaque 0xc9b5, 0x27cdd2, 0x2
c3_at 0xc9b7, 1, push ebp ; VA=0067D9D4
c3_at 0xc9b8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067D9D5
c3_at 0xc9ba, 3, add esp, strict byte -0x10 ; VA=0067D9D7
c3_at 0xc9bd, 3, push dword [byte ebp + 0xc] ; VA=0067D9DA
c3_at 0xc9c0, 3, push dword [byte ebp + 0x10] ; VA=0067D9DD
c3_at 0xc9c3, 3, push dword [byte ebp + 0x14] ; VA=0067D9E0
c3_at 0xc9c6, 3, push dword [byte ebp + 0x18] ; VA=0067D9E3
c3_at 0xc9c9, 3, lea eax, [byte ebp - 0x10] ; VA=0067D9E6
c3_at 0xc9cc, 5, call near 0x4a21e8 ; VA=0067D9E9
c3_at 0xc9d1, 3, lea eax, [byte ebp - 0x10] ; VA=0067D9EE
c3_at 0xc9d4, 3, mov edx, dword [byte ebp + 8] ; VA=0067D9F1
c3_at 0xc9d7, 5, call near 0x89aa14 ; VA=0067D9F4
c3_at 0xc9dc, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0067D9F9
c3_at 0xc9de, 1, pop ebp ; VA=0067D9FB
c3_at 0xc9df, 3, ret 0x14 ; VA=0067D9FC
opaque 0xc9e2, 0x27cdff, 0x1
c3_at 0xc9e3, 1, push ebp ; VA=0067DA00
c3_at 0xc9e4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067DA01
c3_at 0xc9e6, 3, add esp, strict byte -0x18 ; VA=0067DA03
c3_at 0xc9e9, 1, push ebx ; VA=0067DA06
c3_at 0xc9ea, 1, push esi ; VA=0067DA07
c3_at 0xc9eb, 1, push edi ; VA=0067DA08
c3_at 0xc9ec, 3, mov edi, dword [byte ebp + 0x14] ; VA=0067DA09
c3_at 0xc9ef, 3, mov esi, dword [byte ebp + 0x10] ; VA=0067DA0C
c3_at 0xc9f2, 3, mov ebx, dword [byte ebp + 0xc] ; VA=0067DA0F
c3_at 0xc9f5, 3, mov eax, dword [byte ebp + 8] ; VA=0067DA12
c3_at 0xc9f8, 5, call near 0x4058b0 ; VA=0067DA15
c3_at 0xc9fd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067DA1A
c3_at 0xc9ff, 1, push ebp ; VA=0067DA1C
c3_at 0xca00, 5, push strict dword 0x67da69 ; VA=0067DA1D
c3_at 0xca05, 3, push dword fs:[eax] ; VA=0067DA22
c3_at 0xca08, 3, mov dword fs:[eax], esp ; VA=0067DA25
c3_at 0xca0b, 2, push dword [ebx] ; VA=0067DA28
c3_at 0xca0d, 2, push dword [esi] ; VA=0067DA2A
c3_at 0xca0f, 2, push dword [edi] ; VA=0067DA2C
c3_at 0xca11, 3, lea eax, [byte ebp - 0xc] ; VA=0067DA2E
c3_at 0xca14, 5, call near 0x4a2144 ; VA=0067DA31
c3_at 0xca19, 3, lea ecx, [byte ebp - 0x18] ; VA=0067DA36
c3_at 0xca1c, 3, lea edx, [byte ebp - 0xc] ; VA=0067DA39
c3_at 0xca1f, 3, mov eax, dword [byte ebp + 8] ; VA=0067DA3C
c3_at 0xca22, 5, call near 0x89ab14 ; VA=0067DA3F
c3_at 0xca27, 3, mov eax, dword [byte ebp - 0x18] ; VA=0067DA44
c3_at 0xca2a, 2, mov dword [ebx], eax ; VA=0067DA47
c3_at 0xca2c, 3, mov eax, dword [byte ebp - 0x14] ; VA=0067DA49
c3_at 0xca2f, 2, mov dword [esi], eax ; VA=0067DA4C
c3_at 0xca31, 3, mov eax, dword [byte ebp - 0x10] ; VA=0067DA4E
c3_at 0xca34, 2, mov dword [edi], eax ; VA=0067DA51
c3_at 0xca36, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067DA53
c3_at 0xca38, 1, pop edx ; VA=0067DA55
c3_at 0xca39, 1, pop ecx ; VA=0067DA56
c3_at 0xca3a, 1, pop ecx ; VA=0067DA57
c3_at 0xca3b, 3, mov dword fs:[eax], edx ; VA=0067DA58
c3_at 0xca3e, 5, push strict dword 0x67da70 ; VA=0067DA5B
c3_at 0xca43, 3, lea eax, [byte ebp + 8] ; VA=0067DA60
c3_at 0xca46, 5, call near 0x405400 ; VA=0067DA63
c3_at 0xca4b, 1, ret ; VA=0067DA68
opaque 0xca4c, 0x27ce69, 0x13
c3_at 0xca5f, 1, push ebp ; VA=0067DA7C
c3_at 0xca60, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067DA7D
c3_at 0xca62, 3, add esp, strict byte -0x20 ; VA=0067DA7F
c3_at 0xca65, 1, push ebx ; VA=0067DA82
c3_at 0xca66, 1, push esi ; VA=0067DA83
c3_at 0xca67, 1, push edi ; VA=0067DA84
c3_at 0xca68, 3, mov edi, dword [byte ebp + 0x14] ; VA=0067DA85
c3_at 0xca6b, 3, mov esi, dword [byte ebp + 0x10] ; VA=0067DA88
c3_at 0xca6e, 3, mov ebx, dword [byte ebp + 0xc] ; VA=0067DA8B
c3_at 0xca71, 3, mov eax, dword [byte ebp + 8] ; VA=0067DA8E
c3_at 0xca74, 5, call near 0x4058b0 ; VA=0067DA91
c3_at 0xca79, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067DA96
c3_at 0xca7b, 1, push ebp ; VA=0067DA98
c3_at 0xca7c, 5, push strict dword 0x67daf2 ; VA=0067DA99
c3_at 0xca81, 3, push dword fs:[eax] ; VA=0067DA9E
c3_at 0xca84, 3, mov dword fs:[eax], esp ; VA=0067DAA1
c3_at 0xca87, 2, push dword [ebx] ; VA=0067DAA4
c3_at 0xca89, 2, push dword [esi] ; VA=0067DAA6
c3_at 0xca8b, 2, push dword [edi] ; VA=0067DAA8
c3_at 0xca8d, 3, mov eax, dword [byte ebp + 0x18] ; VA=0067DAAA
c3_at 0xca90, 2, push dword [eax] ; VA=0067DAAD
c3_at 0xca92, 3, lea eax, [byte ebp - 0x10] ; VA=0067DAAF
c3_at 0xca95, 5, call near 0x4a21e8 ; VA=0067DAB2
c3_at 0xca9a, 3, lea ecx, [byte ebp - 0x20] ; VA=0067DAB7
c3_at 0xca9d, 3, lea edx, [byte ebp - 0x10] ; VA=0067DABA
c3_at 0xcaa0, 3, mov eax, dword [byte ebp + 8] ; VA=0067DABD
c3_at 0xcaa3, 5, call near 0x89acb0 ; VA=0067DAC0
c3_at 0xcaa8, 3, mov eax, dword [byte ebp - 0x20] ; VA=0067DAC5
c3_at 0xcaab, 2, mov dword [ebx], eax ; VA=0067DAC8
c3_at 0xcaad, 3, mov eax, dword [byte ebp - 0x1c] ; VA=0067DACA
c3_at 0xcab0, 2, mov dword [esi], eax ; VA=0067DACD
c3_at 0xcab2, 3, mov eax, dword [byte ebp - 0x18] ; VA=0067DACF
c3_at 0xcab5, 2, mov dword [edi], eax ; VA=0067DAD2
c3_at 0xcab7, 3, mov eax, dword [byte ebp + 0x18] ; VA=0067DAD4
c3_at 0xcaba, 3, mov edx, dword [byte ebp - 0x14] ; VA=0067DAD7
c3_at 0xcabd, 2, mov dword [eax], edx ; VA=0067DADA
c3_at 0xcabf, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067DADC
c3_at 0xcac1, 1, pop edx ; VA=0067DADE
c3_at 0xcac2, 1, pop ecx ; VA=0067DADF
c3_at 0xcac3, 1, pop ecx ; VA=0067DAE0
c3_at 0xcac4, 3, mov dword fs:[eax], edx ; VA=0067DAE1
c3_at 0xcac7, 5, push strict dword 0x67daf9 ; VA=0067DAE4
c3_at 0xcacc, 3, lea eax, [byte ebp + 8] ; VA=0067DAE9
c3_at 0xcacf, 5, call near 0x405400 ; VA=0067DAEC
c3_at 0xcad4, 1, ret ; VA=0067DAF1
opaque 0xcad5, 0x27cef2, 0x12
c3_at 0xcae7, 1, push ebp ; VA=0067DB04
c3_at 0xcae8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067DB05
c3_at 0xcaea, 1, push ebx ; VA=0067DB07
c3_at 0xcaeb, 5, call near 0x705944 ; VA=0067DB08
c3_at 0xcaf0, 3, mov edx, dword [byte ebp + 8] ; VA=0067DB0D
c3_at 0xcaf3, 5, call near 0x7061c8 ; VA=0067DB10
c3_at 0xcaf8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067DB15
c3_at 0xcafa, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067DB17
c3_at 0xcafc, 2, je short 0x67db32 ; VA=0067DB19
c3_at 0xcafe, 3, push dword [byte ebp + 0xc] ; VA=0067DB1B
c3_at 0xcb01, 5, call near 0x705944 ; VA=0067DB1E
c3_at 0xcb06, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067DB23
c3_at 0xcb09, 5, call near 0x710248 ; VA=0067DB26
c3_at 0xcb0e, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0067DB2B
c3_at 0xcb10, 5, call near 0x770c04 ; VA=0067DB2D
c3_at 0xcb15, 1, pop ebx ; VA=0067DB32
c3_at 0xcb16, 1, pop ebp ; VA=0067DB33
c3_at 0xcb17, 3, ret 8 ; VA=0067DB34
opaque 0xcb1a, 0x27cf37, 0x1
c3_at 0xcb1b, 1, push ebp ; VA=0067DB38
c3_at 0xcb1c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067DB39
c3_at 0xcb1e, 1, push ebx ; VA=0067DB3B
c3_at 0xcb1f, 1, push esi ; VA=0067DB3C
c3_at 0xcb20, 5, call near 0x705944 ; VA=0067DB3D
c3_at 0xcb25, 3, mov edx, dword [byte ebp + 8] ; VA=0067DB42
c3_at 0xcb28, 5, call near 0x7061c8 ; VA=0067DB45
c3_at 0xcb2d, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0067DB4A
c3_at 0xcb2f, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0067DB4C
c3_at 0xcb31, 2, je short 0x67db66 ; VA=0067DB4E
c3_at 0xcb33, 5, call near 0x705944 ; VA=0067DB50
c3_at 0xcb38, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067DB55
c3_at 0xcb3b, 5, call near 0x710248 ; VA=0067DB58
c3_at 0xcb40, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0067DB5D
c3_at 0xcb42, 5, call near 0x770cb4 ; VA=0067DB5F
c3_at 0xcb47, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067DB64
c3_at 0xcb49, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067DB66
c3_at 0xcb4b, 1, pop esi ; VA=0067DB68
c3_at 0xcb4c, 1, pop ebx ; VA=0067DB69
c3_at 0xcb4d, 1, pop ebp ; VA=0067DB6A
c3_at 0xcb4e, 3, ret 4 ; VA=0067DB6B
opaque 0xcb51, 0x27cf6e, 0x2
c3_at 0xcb53, 1, push ebp ; VA=0067DB70
c3_at 0xcb54, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067DB71
c3_at 0xcb56, 1, push ebx ; VA=0067DB73
c3_at 0xcb57, 5, call near 0x705944 ; VA=0067DB74
c3_at 0xcb5c, 3, mov edx, dword [byte ebp + 8] ; VA=0067DB79
c3_at 0xcb5f, 5, call near 0x7061c8 ; VA=0067DB7C
c3_at 0xcb64, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067DB81
c3_at 0xcb66, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067DB83
c3_at 0xcb68, 2, je short 0x67db9b ; VA=0067DB85
c3_at 0xcb6a, 5, call near 0x705944 ; VA=0067DB87
c3_at 0xcb6f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067DB8C
c3_at 0xcb72, 5, call near 0x710248 ; VA=0067DB8F
c3_at 0xcb77, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0067DB94
c3_at 0xcb79, 5, call near 0x770d00 ; VA=0067DB96
c3_at 0xcb7e, 1, pop ebx ; VA=0067DB9B
c3_at 0xcb7f, 1, pop ebp ; VA=0067DB9C
c3_at 0xcb80, 3, ret 4 ; VA=0067DB9D
c3_at 0xcb83, 1, push ebp ; VA=0067DBA0
c3_at 0xcb84, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067DBA1
c3_at 0xcb86, 1, push ebx ; VA=0067DBA3
c3_at 0xcb87, 5, call near 0x705944 ; VA=0067DBA4
c3_at 0xcb8c, 3, mov edx, dword [byte ebp + 8] ; VA=0067DBA9
c3_at 0xcb8f, 5, call near 0x7061c8 ; VA=0067DBAC
c3_at 0xcb94, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067DBB1
c3_at 0xcb96, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067DBB3
c3_at 0xcb98, 2, je short 0x67dbcd ; VA=0067DBB5
c3_at 0xcb9a, 5, call near 0x705944 ; VA=0067DBB7
c3_at 0xcb9f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067DBBC
c3_at 0xcba2, 5, call near 0x710248 ; VA=0067DBBF
c3_at 0xcba7, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0067DBC4
c3_at 0xcba9, 5, call near 0x770ed4 ; VA=0067DBC6
c3_at 0xcbae, 2, jmp short 0x67dbcf ; VA=0067DBCB
c3_at 0xcbb0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067DBCD
c3_at 0xcbb2, 1, pop ebx ; VA=0067DBCF
c3_at 0xcbb3, 1, pop ebp ; VA=0067DBD0
c3_at 0xcbb4, 3, ret 4 ; VA=0067DBD1
c3_at 0xcbb7, 1, push ebp ; VA=0067DBD4
c3_at 0xcbb8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067DBD5
c3_at 0xcbba, 1, push ebx ; VA=0067DBD7
c3_at 0xcbbb, 5, call near 0x705944 ; VA=0067DBD8
c3_at 0xcbc0, 3, mov edx, dword [byte ebp + 8] ; VA=0067DBDD
c3_at 0xcbc3, 5, call near 0x7061c8 ; VA=0067DBE0
c3_at 0xcbc8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067DBE5
c3_at 0xcbca, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067DBE7
c3_at 0xcbcc, 2, je short 0x67dc01 ; VA=0067DBE9
c3_at 0xcbce, 5, call near 0x705944 ; VA=0067DBEB
c3_at 0xcbd3, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067DBF0
c3_at 0xcbd6, 5, call near 0x710248 ; VA=0067DBF3
c3_at 0xcbdb, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0067DBF8
c3_at 0xcbdd, 5, call near 0x770f4c ; VA=0067DBFA
c3_at 0xcbe2, 2, jmp short 0x67dc03 ; VA=0067DBFF
c3_at 0xcbe4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067DC01
c3_at 0xcbe6, 1, pop ebx ; VA=0067DC03
c3_at 0xcbe7, 1, pop ebp ; VA=0067DC04
c3_at 0xcbe8, 3, ret 4 ; VA=0067DC05
c3_at 0xcbeb, 1, push ebp ; VA=0067DC08
c3_at 0xcbec, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067DC09
c3_at 0xcbee, 1, push ebx ; VA=0067DC0B
c3_at 0xcbef, 5, call near 0x705944 ; VA=0067DC0C
c3_at 0xcbf4, 3, mov edx, dword [byte ebp + 8] ; VA=0067DC11
c3_at 0xcbf7, 5, call near 0x7061c8 ; VA=0067DC14
c3_at 0xcbfc, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067DC19
c3_at 0xcbfe, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067DC1B
c3_at 0xcc00, 2, je short 0x67dc33 ; VA=0067DC1D
c3_at 0xcc02, 5, call near 0x705944 ; VA=0067DC1F
c3_at 0xcc07, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067DC24
c3_at 0xcc0a, 5, call near 0x710248 ; VA=0067DC27
c3_at 0xcc0f, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0067DC2C
c3_at 0xcc11, 5, call near 0x770ff0 ; VA=0067DC2E
c3_at 0xcc16, 1, pop ebx ; VA=0067DC33
c3_at 0xcc17, 1, pop ebp ; VA=0067DC34
c3_at 0xcc18, 3, ret 4 ; VA=0067DC35
c3_at 0xcc1b, 1, push ebp ; VA=0067DC38
c3_at 0xcc1c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067DC39
c3_at 0xcc1e, 1, push ebx ; VA=0067DC3B
c3_at 0xcc1f, 5, call near 0x705944 ; VA=0067DC3C
c3_at 0xcc24, 3, mov edx, dword [byte ebp + 8] ; VA=0067DC41
c3_at 0xcc27, 5, call near 0x7061c8 ; VA=0067DC44
c3_at 0xcc2c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067DC49
c3_at 0xcc2e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067DC4B
c3_at 0xcc30, 2, je short 0x67dc65 ; VA=0067DC4D
c3_at 0xcc32, 5, call near 0x705944 ; VA=0067DC4F
c3_at 0xcc37, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067DC54
c3_at 0xcc3a, 5, call near 0x710248 ; VA=0067DC57
c3_at 0xcc3f, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0067DC5C
c3_at 0xcc41, 5, call near 0x770fd4 ; VA=0067DC5E
c3_at 0xcc46, 2, jmp short 0x67dc67 ; VA=0067DC63
c3_at 0xcc48, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067DC65
c3_at 0xcc4a, 1, pop ebx ; VA=0067DC67
c3_at 0xcc4b, 1, pop ebp ; VA=0067DC68
c3_at 0xcc4c, 3, ret 4 ; VA=0067DC69
c3_at 0xcc4f, 1, push ebp ; VA=0067DC6C
c3_at 0xcc50, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067DC6D
c3_at 0xcc52, 5, call near 0x705944 ; VA=0067DC6F
c3_at 0xcc57, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067DC74
c3_at 0xcc5a, 5, call near 0x710248 ; VA=0067DC77
c3_at 0xcc5f, 7, movzx eax, byte [dword eax + 0x390] ; VA=0067DC7C
c3_at 0xcc66, 6, mov edx, dword [dword 0x8fbae0] ; VA=0067DC83
c3_at 0xcc6c, 3, mov edx, dword [edx + eax*4] ; VA=0067DC89
c3_at 0xcc6f, 3, mov eax, dword [byte ebp + 8] ; VA=0067DC8C
c3_at 0xcc72, 5, call near 0x405454 ; VA=0067DC8F
c3_at 0xcc77, 1, pop ebp ; VA=0067DC94
c3_at 0xcc78, 3, ret 4 ; VA=0067DC95
c3_at 0xcc7b, 5, call near 0x705944 ; VA=0067DC98
c3_at 0xcc80, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067DC9D
c3_at 0xcc83, 5, call near 0x710248 ; VA=0067DCA0
c3_at 0xcc88, 6, mov eax, dword [dword eax + 0x398] ; VA=0067DCA5
c3_at 0xcc8e, 1, ret ; VA=0067DCAB
c3_at 0xcc8f, 1, push ebp ; VA=0067DCAC
c3_at 0xcc90, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067DCAD
c3_at 0xcc92, 3, push dword [byte ebp + 0xc] ; VA=0067DCAF
c3_at 0xcc95, 5, call near 0x705944 ; VA=0067DCB2
c3_at 0xcc9a, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067DCB7
c3_at 0xcc9d, 5, call near 0x710248 ; VA=0067DCBA
c3_at 0xcca2, 3, mov cl, byte [byte ebp + 0x10] ; VA=0067DCBF
c3_at 0xcca5, 3, mov edx, dword [byte ebp + 8] ; VA=0067DCC2
c3_at 0xcca8, 5, call near 0x770ff8 ; VA=0067DCC5
c3_at 0xccad, 1, pop ebp ; VA=0067DCCA
c3_at 0xccae, 3, ret 0xc ; VA=0067DCCB
opaque 0xccb1, 0x27d0ce, 0x2
c3_at 0xccb3, 1, push ebp ; VA=0067DCD0
c3_at 0xccb4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067DCD1
c3_at 0xccb6, 5, call near 0x705944 ; VA=0067DCD3
c3_at 0xccbb, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067DCD8
c3_at 0xccbe, 5, call near 0x710248 ; VA=0067DCDB
c3_at 0xccc3, 3, mov cl, byte [byte ebp + 0xc] ; VA=0067DCE0
c3_at 0xccc6, 3, mov edx, dword [byte ebp + 8] ; VA=0067DCE3
c3_at 0xccc9, 5, call near 0x771064 ; VA=0067DCE6
c3_at 0xccce, 1, pop ebp ; VA=0067DCEB
c3_at 0xcccf, 3, ret 8 ; VA=0067DCEC
opaque 0xccd2, 0x27d0ef, 0x1
c3_at 0xccd3, 1, push ebp ; VA=0067DCF0
c3_at 0xccd4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067DCF1
c3_at 0xccd6, 5, call near 0x705944 ; VA=0067DCF3
c3_at 0xccdb, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067DCF8
c3_at 0xccde, 5, call near 0x710248 ; VA=0067DCFB
c3_at 0xcce3, 3, mov dl, byte [byte ebp + 8] ; VA=0067DD00
c3_at 0xcce6, 5, call near 0x771098 ; VA=0067DD03
c3_at 0xcceb, 1, pop ebp ; VA=0067DD08
c3_at 0xccec, 3, ret 4 ; VA=0067DD09
c3_at 0xccef, 5, call near 0x705944 ; VA=0067DD0C
c3_at 0xccf4, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067DD11
c3_at 0xccf7, 5, call near 0x710248 ; VA=0067DD14
c3_at 0xccfc, 5, call near 0x7710b4 ; VA=0067DD19
c3_at 0xcd01, 1, ret ; VA=0067DD1E
opaque 0xcd02, 0x27d11f, 0x1
c3_at 0xcd03, 1, push ebp ; VA=0067DD20
c3_at 0xcd04, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067DD21
c3_at 0xcd06, 5, call near 0x705944 ; VA=0067DD23
c3_at 0xcd0b, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067DD28
c3_at 0xcd0e, 5, call near 0x710248 ; VA=0067DD2B
c3_at 0xcd13, 3, mov edx, dword [byte ebp + 8] ; VA=0067DD30
c3_at 0xcd16, 5, call near 0x7710c0 ; VA=0067DD33
c3_at 0xcd1b, 1, pop ebp ; VA=0067DD38
c3_at 0xcd1c, 3, ret 4 ; VA=0067DD39
c3_at 0xcd1f, 1, push ebp ; VA=0067DD3C
c3_at 0xcd20, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067DD3D
c3_at 0xcd22, 5, call near 0x705944 ; VA=0067DD3F
c3_at 0xcd27, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067DD44
c3_at 0xcd2a, 5, call near 0x710248 ; VA=0067DD47
c3_at 0xcd2f, 3, mov edx, dword [byte ebp + 8] ; VA=0067DD4C
c3_at 0xcd32, 5, call near 0x77110c ; VA=0067DD4F
c3_at 0xcd37, 1, pop ebp ; VA=0067DD54
c3_at 0xcd38, 3, ret 4 ; VA=0067DD55
c3_at 0xcd3b, 5, call near 0x705944 ; VA=0067DD58
c3_at 0xcd40, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067DD5D
c3_at 0xcd43, 5, call near 0x710248 ; VA=0067DD60
c3_at 0xcd48, 5, call near 0x771258 ; VA=0067DD65
c3_at 0xcd4d, 1, ret ; VA=0067DD6A
opaque 0xcd4e, 0x27d16b, 0x1
c3_at 0xcd4f, 1, push ebp ; VA=0067DD6C
c3_at 0xcd50, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067DD6D
c3_at 0xcd52, 1, push ebx ; VA=0067DD6F
c3_at 0xcd53, 1, push esi ; VA=0067DD70
c3_at 0xcd54, 1, push edi ; VA=0067DD71
c3_at 0xcd55, 3, mov edi, dword [byte ebp + 0x10] ; VA=0067DD72
c3_at 0xcd58, 3, mov esi, dword [byte ebp + 0xc] ; VA=0067DD75
c3_at 0xcd5b, 5, call near 0x705944 ; VA=0067DD78
c3_at 0xcd60, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067DD7D
c3_at 0xcd63, 5, call near 0x710248 ; VA=0067DD80
c3_at 0xcd68, 3, mov edx, dword [byte ebp + 8] ; VA=0067DD85
c3_at 0xcd6b, 5, call near 0x7712f0 ; VA=0067DD88
c3_at 0xcd70, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067DD8D
c3_at 0xcd72, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0067DD8F
c3_at 0xcd74, 2, jne short 0x67dda0 ; VA=0067DD91
c3_at 0xcd76, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067DD93
c3_at 0xcd78, 5, call near 0x405400 ; VA=0067DD95
c3_at 0xcd7d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067DD9A
c3_at 0xcd7f, 2, mov dword [edi], eax ; VA=0067DD9C
c3_at 0xcd81, 2, jmp short 0x67ddaf ; VA=0067DD9E
c3_at 0xcd83, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0067DDA0
c3_at 0xcd85, 3, mov edx, dword [byte ebx + 8] ; VA=0067DDA2
c3_at 0xcd88, 5, call near 0x405454 ; VA=0067DDA5
c3_at 0xcd8d, 3, mov eax, dword [byte ebx + 4] ; VA=0067DDAA
c3_at 0xcd90, 2, mov dword [edi], eax ; VA=0067DDAD
c3_at 0xcd92, 1, pop edi ; VA=0067DDAF
c3_at 0xcd93, 1, pop esi ; VA=0067DDB0
c3_at 0xcd94, 1, pop ebx ; VA=0067DDB1
c3_at 0xcd95, 1, pop ebp ; VA=0067DDB2
c3_at 0xcd96, 3, ret 0xc ; VA=0067DDB3
opaque 0xcd99, 0x27d1b6, 0x2
c3_at 0xcd9b, 1, push ebp ; VA=0067DDB8
c3_at 0xcd9c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067DDB9
c3_at 0xcd9e, 5, call near 0x705944 ; VA=0067DDBB
c3_at 0xcda3, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067DDC0
c3_at 0xcda6, 5, call near 0x710248 ; VA=0067DDC3
c3_at 0xcdab, 6, mov edx, dword [dword eax + 0x3a0] ; VA=0067DDC8
c3_at 0xcdb1, 3, mov eax, dword [byte ebp + 8] ; VA=0067DDCE
c3_at 0xcdb4, 5, call near 0x405454 ; VA=0067DDD1
c3_at 0xcdb9, 1, pop ebp ; VA=0067DDD6
c3_at 0xcdba, 3, ret 4 ; VA=0067DDD7
opaque 0xcdbd, 0x27d1da, 0x2
c3_at 0xcdbf, 1, push ebp ; VA=0067DDDC
c3_at 0xcdc0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067DDDD
c3_at 0xcdc2, 5, call near 0x705944 ; VA=0067DDDF
c3_at 0xcdc7, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067DDE4
c3_at 0xcdca, 5, call near 0x710248 ; VA=0067DDE7
c3_at 0xcdcf, 5, add eax, strict dword 0x3a0 ; VA=0067DDEC
c3_at 0xcdd4, 3, mov edx, dword [byte ebp + 8] ; VA=0067DDF1
c3_at 0xcdd7, 5, call near 0x405454 ; VA=0067DDF4
c3_at 0xcddc, 1, pop ebp ; VA=0067DDF9
c3_at 0xcddd, 3, ret 4 ; VA=0067DDFA
opaque 0xcde0, 0x27d1fd, 0x3
c3_at 0xcde3, 5, call near 0x705944 ; VA=0067DE00
c3_at 0xcde8, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067DE05
c3_at 0xcdeb, 5, call near 0x710248 ; VA=0067DE08
c3_at 0xcdf0, 6, mov eax, dword [dword eax + 0x3a4] ; VA=0067DE0D
c3_at 0xcdf6, 1, ret ; VA=0067DE13
c3_at 0xcdf7, 1, push ebp ; VA=0067DE14
c3_at 0xcdf8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067DE15
c3_at 0xcdfa, 5, call near 0x705944 ; VA=0067DE17
c3_at 0xcdff, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067DE1C
c3_at 0xce02, 3, mov eax, dword [byte eax + 0x50] ; VA=0067DE1F
c3_at 0xce05, 6, mov edx, dword [dword eax + 0xfc] ; VA=0067DE22
c3_at 0xce0b, 3, mov eax, dword [byte ebp + 8] ; VA=0067DE28
c3_at 0xce0e, 5, call near 0x405454 ; VA=0067DE2B
c3_at 0xce13, 1, pop ebp ; VA=0067DE30
c3_at 0xce14, 3, ret 4 ; VA=0067DE31
c3_at 0xce17, 1, push ebp ; VA=0067DE34
c3_at 0xce18, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067DE35
c3_at 0xce1a, 5, call near 0x705944 ; VA=0067DE37
c3_at 0xce1f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067DE3C
c3_at 0xce22, 3, mov eax, dword [byte eax + 0x50] ; VA=0067DE3F
c3_at 0xce25, 3, mov edx, dword [byte ebp + 8] ; VA=0067DE42
c3_at 0xce28, 5, call near 0x753914 ; VA=0067DE45
c3_at 0xce2d, 1, pop ebp ; VA=0067DE4A
c3_at 0xce2e, 3, ret 4 ; VA=0067DE4B
opaque 0xce31, 0x27d24e, 0x2
c3_at 0xce33, 5, call near 0x705944 ; VA=0067DE50
c3_at 0xce38, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067DE55
c3_at 0xce3b, 5, call near 0x710248 ; VA=0067DE58
c3_at 0xce40, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0067DE5D
c3_at 0xce42, 5, call near 0x76c728 ; VA=0067DE5F
c3_at 0xce47, 1, ret ; VA=0067DE64
opaque 0xce48, 0x27d265, 0x3
c3_at 0xce4b, 1, push ebp ; VA=0067DE68
c3_at 0xce4c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067DE69
c3_at 0xce4e, 3, mov al, byte [byte ebp + 8] ; VA=0067DE6B
c3_at 0xce51, 5, call near 0x57a96c ; VA=0067DE6E
c3_at 0xce56, 1, pop ebp ; VA=0067DE73
c3_at 0xce57, 3, ret 4 ; VA=0067DE74
opaque 0xce5a, 0x27d277, 0x1
c3_at 0xce5b, 1, push ebp ; VA=0067DE78
c3_at 0xce5c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067DE79
c3_at 0xce5e, 3, mov edx, dword [byte ebp + 0xc] ; VA=0067DE7B
c3_at 0xce61, 3, mov eax, dword [byte ebp + 8] ; VA=0067DE7E
c3_at 0xce64, 5, call near 0x57a978 ; VA=0067DE81
c3_at 0xce69, 1, pop ebp ; VA=0067DE86
c3_at 0xce6a, 3, ret 8 ; VA=0067DE87
opaque 0xce6d, 0x27d28a, 0x2
c3_at 0xce6f, 1, push ebp ; VA=0067DE8C
c3_at 0xce70, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067DE8D
c3_at 0xce72, 3, add esp, strict byte -8 ; VA=0067DE8F
c3_at 0xce75, 3, lea eax, [byte ebp - 8] ; VA=0067DE92
c3_at 0xce78, 5, call near 0x57a980 ; VA=0067DE95
c3_at 0xce7d, 3, mov eax, dword [byte ebp + 8] ; VA=0067DE9A
c3_at 0xce80, 3, mov edx, dword [byte ebp - 8] ; VA=0067DE9D
c3_at 0xce83, 2, mov dword [eax], edx ; VA=0067DEA0
c3_at 0xce85, 3, mov eax, dword [byte ebp + 0xc] ; VA=0067DEA2
c3_at 0xce88, 3, mov edx, dword [byte ebp - 4] ; VA=0067DEA5
c3_at 0xce8b, 2, mov dword [eax], edx ; VA=0067DEA8
c3_at 0xce8d, 1, pop ecx ; VA=0067DEAA
c3_at 0xce8e, 1, pop ecx ; VA=0067DEAB
c3_at 0xce8f, 1, pop ebp ; VA=0067DEAC
c3_at 0xce90, 3, ret 8 ; VA=0067DEAD
c3_at 0xce93, 5, call near 0x57a988 ; VA=0067DEB0
c3_at 0xce98, 1, ret ; VA=0067DEB5
opaque 0xce99, 0x27d2b6, 0x2
c3_at 0xce9b, 5, call near 0x57a998 ; VA=0067DEB8
c3_at 0xcea0, 1, ret ; VA=0067DEBD
opaque 0xcea1, 0x27d2be, 0x2
c3_at 0xcea3, 5, call near 0x705944 ; VA=0067DEC0
c3_at 0xcea8, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067DEC5
c3_at 0xceab, 5, call near 0x710248 ; VA=0067DEC8
c3_at 0xceb0, 6, mov eax, dword [dword eax + 0x2bc] ; VA=0067DECD
c3_at 0xceb6, 6, mov eax, dword [dword eax + 0x23c] ; VA=0067DED3
c3_at 0xcebc, 2, mov edx, dword [eax] ; VA=0067DED9
c3_at 0xcebe, 3, call dword [byte edx + 0x44] ; VA=0067DEDB
c3_at 0xcec1, 1, ret ; VA=0067DEDE
opaque 0xcec2, 0x27d2df, 0x1
c3_at 0xcec3, 1, push ebp ; VA=0067DEE0
c3_at 0xcec4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067DEE1
c3_at 0xcec6, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=0067DEE3
c3_at 0xcec8, 1, push ecx ; VA=0067DEE5
c3_at 0xcec9, 1, push ecx ; VA=0067DEE6
c3_at 0xceca, 1, push ecx ; VA=0067DEE7
c3_at 0xcecb, 1, push ecx ; VA=0067DEE8
c3_at 0xcecc, 1, push ebx ; VA=0067DEE9
c3_at 0xcecd, 3, mov ebx, dword [byte ebp + 8] ; VA=0067DEEA
c3_at 0xced0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067DEED
c3_at 0xced2, 1, push ebp ; VA=0067DEEF
c3_at 0xced3, 5, push strict dword 0x67df89 ; VA=0067DEF0
c3_at 0xced8, 3, push dword fs:[eax] ; VA=0067DEF5
c3_at 0xcedb, 3, mov dword fs:[eax], esp ; VA=0067DEF8
c3_at 0xcede, 3, lea edx, [byte ebp - 8] ; VA=0067DEFB
c3_at 0xcee1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067DEFE
c3_at 0xcee3, 5, call near 0x40bd3c ; VA=0067DF00
c3_at 0xcee8, 3, mov eax, dword [byte ebp - 8] ; VA=0067DF05
c3_at 0xceeb, 3, lea edx, [byte ebp - 4] ; VA=0067DF08
c3_at 0xceee, 5, call near 0x40c138 ; VA=0067DF0B
c3_at 0xcef3, 3, mov eax, dword [byte ebp - 4] ; VA=0067DF10
c3_at 0xcef6, 1, push eax ; VA=0067DF13
c3_at 0xcef7, 5, call near 0x705944 ; VA=0067DF14
c3_at 0xcefc, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067DF19
c3_at 0xceff, 5, call near 0x710248 ; VA=0067DF1C
c3_at 0xcf04, 6, mov eax, dword [dword eax + 0x2bc] ; VA=0067DF21
c3_at 0xcf0a, 6, mov eax, dword [dword eax + 0x23c] ; VA=0067DF27
c3_at 0xcf10, 1, pop edx ; VA=0067DF2D
c3_at 0xcf11, 2, mov ecx, dword [eax] ; VA=0067DF2E
c3_at 0xcf13, 3, call dword [byte ecx + 0x54] ; VA=0067DF30
c3_at 0xcf16, 1, inc eax ; VA=0067DF33
c3_at 0xcf17, 2, jne short 0x67df6e ; VA=0067DF34
c3_at 0xcf19, 3, lea edx, [byte ebp - 0x10] ; VA=0067DF36
c3_at 0xcf1c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067DF39
c3_at 0xcf1e, 5, call near 0x40bd3c ; VA=0067DF3B
c3_at 0xcf23, 3, mov eax, dword [byte ebp - 0x10] ; VA=0067DF40
c3_at 0xcf26, 3, lea edx, [byte ebp - 0xc] ; VA=0067DF43
c3_at 0xcf29, 5, call near 0x40c138 ; VA=0067DF46
c3_at 0xcf2e, 3, mov eax, dword [byte ebp - 0xc] ; VA=0067DF4B
c3_at 0xcf31, 1, push eax ; VA=0067DF4E
c3_at 0xcf32, 5, call near 0x705944 ; VA=0067DF4F
c3_at 0xcf37, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067DF54
c3_at 0xcf3a, 5, call near 0x710248 ; VA=0067DF57
c3_at 0xcf3f, 6, mov eax, dword [dword eax + 0x2bc] ; VA=0067DF5C
c3_at 0xcf45, 6, mov eax, dword [dword eax + 0x23c] ; VA=0067DF62
c3_at 0xcf4b, 1, pop edx ; VA=0067DF68
c3_at 0xcf4c, 2, mov ecx, dword [eax] ; VA=0067DF69
c3_at 0xcf4e, 3, call dword [byte ecx + 0x38] ; VA=0067DF6B
c3_at 0xcf51, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067DF6E
c3_at 0xcf53, 1, pop edx ; VA=0067DF70
c3_at 0xcf54, 1, pop ecx ; VA=0067DF71
c3_at 0xcf55, 1, pop ecx ; VA=0067DF72
c3_at 0xcf56, 3, mov dword fs:[eax], edx ; VA=0067DF73
c3_at 0xcf59, 5, push strict dword 0x67df90 ; VA=0067DF76
c3_at 0xcf5e, 3, lea eax, [byte ebp - 0x10] ; VA=0067DF7B
c3_at 0xcf61, 5, mov edx, strict dword 4 ; VA=0067DF7E
c3_at 0xcf66, 5, call near 0x405424 ; VA=0067DF83
c3_at 0xcf6b, 1, ret ; VA=0067DF88
opaque 0xcf6c, 0x27d389, 0xf
c3_at 0xcf7b, 5, call near 0x705944 ; VA=0067DF98
c3_at 0xcf80, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067DF9D
c3_at 0xcf83, 5, call near 0x710248 ; VA=0067DFA0
c3_at 0xcf88, 6, mov eax, dword [dword eax + 0x2bc] ; VA=0067DFA5
c3_at 0xcf8e, 6, mov eax, dword [dword eax + 0x240] ; VA=0067DFAB
c3_at 0xcf94, 2, mov edx, dword [eax] ; VA=0067DFB1
c3_at 0xcf96, 3, call dword [byte edx + 0x44] ; VA=0067DFB3
c3_at 0xcf99, 1, ret ; VA=0067DFB6
opaque 0xcf9a, 0x27d3b7, 0x1
c3_at 0xcf9b, 1, push ebp ; VA=0067DFB8
c3_at 0xcf9c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067DFB9
c3_at 0xcf9e, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=0067DFBB
c3_at 0xcfa0, 1, push ecx ; VA=0067DFBD
c3_at 0xcfa1, 1, push ecx ; VA=0067DFBE
c3_at 0xcfa2, 1, push ecx ; VA=0067DFBF
c3_at 0xcfa3, 1, push ecx ; VA=0067DFC0
c3_at 0xcfa4, 1, push ebx ; VA=0067DFC1
c3_at 0xcfa5, 3, mov ebx, dword [byte ebp + 8] ; VA=0067DFC2
c3_at 0xcfa8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067DFC5
c3_at 0xcfaa, 1, push ebp ; VA=0067DFC7
c3_at 0xcfab, 5, push strict dword 0x67e061 ; VA=0067DFC8
c3_at 0xcfb0, 3, push dword fs:[eax] ; VA=0067DFCD
c3_at 0xcfb3, 3, mov dword fs:[eax], esp ; VA=0067DFD0
c3_at 0xcfb6, 3, lea edx, [byte ebp - 8] ; VA=0067DFD3
c3_at 0xcfb9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067DFD6
c3_at 0xcfbb, 5, call near 0x40bd3c ; VA=0067DFD8
c3_at 0xcfc0, 3, mov eax, dword [byte ebp - 8] ; VA=0067DFDD
c3_at 0xcfc3, 3, lea edx, [byte ebp - 4] ; VA=0067DFE0
c3_at 0xcfc6, 5, call near 0x40c138 ; VA=0067DFE3
c3_at 0xcfcb, 3, mov eax, dword [byte ebp - 4] ; VA=0067DFE8
c3_at 0xcfce, 1, push eax ; VA=0067DFEB
c3_at 0xcfcf, 5, call near 0x705944 ; VA=0067DFEC
c3_at 0xcfd4, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067DFF1
c3_at 0xcfd7, 5, call near 0x710248 ; VA=0067DFF4
c3_at 0xcfdc, 6, mov eax, dword [dword eax + 0x2bc] ; VA=0067DFF9
c3_at 0xcfe2, 6, mov eax, dword [dword eax + 0x240] ; VA=0067DFFF
c3_at 0xcfe8, 1, pop edx ; VA=0067E005
c3_at 0xcfe9, 2, mov ecx, dword [eax] ; VA=0067E006
c3_at 0xcfeb, 3, call dword [byte ecx + 0x54] ; VA=0067E008
c3_at 0xcfee, 1, inc eax ; VA=0067E00B
c3_at 0xcfef, 2, jne short 0x67e046 ; VA=0067E00C
c3_at 0xcff1, 3, lea edx, [byte ebp - 0x10] ; VA=0067E00E
c3_at 0xcff4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E011
c3_at 0xcff6, 5, call near 0x40bd3c ; VA=0067E013
c3_at 0xcffb, 3, mov eax, dword [byte ebp - 0x10] ; VA=0067E018
c3_at 0xcffe, 3, lea edx, [byte ebp - 0xc] ; VA=0067E01B
c3_at 0xd001, 5, call near 0x40c138 ; VA=0067E01E
c3_at 0xd006, 3, mov eax, dword [byte ebp - 0xc] ; VA=0067E023
c3_at 0xd009, 1, push eax ; VA=0067E026
c3_at 0xd00a, 5, call near 0x705944 ; VA=0067E027
c3_at 0xd00f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067E02C
c3_at 0xd012, 5, call near 0x710248 ; VA=0067E02F
c3_at 0xd017, 6, mov eax, dword [dword eax + 0x2bc] ; VA=0067E034
c3_at 0xd01d, 6, mov eax, dword [dword eax + 0x240] ; VA=0067E03A
c3_at 0xd023, 1, pop edx ; VA=0067E040
c3_at 0xd024, 2, mov ecx, dword [eax] ; VA=0067E041
c3_at 0xd026, 3, call dword [byte ecx + 0x38] ; VA=0067E043
c3_at 0xd029, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067E046
c3_at 0xd02b, 1, pop edx ; VA=0067E048
c3_at 0xd02c, 1, pop ecx ; VA=0067E049
c3_at 0xd02d, 1, pop ecx ; VA=0067E04A
c3_at 0xd02e, 3, mov dword fs:[eax], edx ; VA=0067E04B
c3_at 0xd031, 5, push strict dword 0x67e068 ; VA=0067E04E
c3_at 0xd036, 3, lea eax, [byte ebp - 0x10] ; VA=0067E053
c3_at 0xd039, 5, mov edx, strict dword 4 ; VA=0067E056
c3_at 0xd03e, 5, call near 0x405424 ; VA=0067E05B
c3_at 0xd043, 1, ret ; VA=0067E060
opaque 0xd044, 0x27d461, 0xf
c3_at 0xd053, 5, call near 0x705944 ; VA=0067E070
c3_at 0xd058, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067E075
c3_at 0xd05b, 5, call near 0x710248 ; VA=0067E078
c3_at 0xd060, 6, mov eax, dword [dword eax + 0x2bc] ; VA=0067E07D
c3_at 0xd066, 5, call near 0x4cb730 ; VA=0067E083
c3_at 0xd06b, 1, ret ; VA=0067E088
opaque 0xd06c, 0x27d489, 0x3
c3_at 0xd06f, 1, push ebp ; VA=0067E08C
c3_at 0xd070, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067E08D
c3_at 0xd072, 5, call near 0x705944 ; VA=0067E08F
c3_at 0xd077, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067E094
c3_at 0xd07a, 5, call near 0x710248 ; VA=0067E097
c3_at 0xd07f, 6, mov eax, dword [dword eax + 0x2bc] ; VA=0067E09C
c3_at 0xd085, 3, mov edx, dword [byte ebp + 8] ; VA=0067E0A2
c3_at 0xd088, 5, call near 0x4cb748 ; VA=0067E0A5
c3_at 0xd08d, 1, pop ebp ; VA=0067E0AA
c3_at 0xd08e, 3, ret 4 ; VA=0067E0AB
opaque 0xd091, 0x27d4ae, 0x2
c3_at 0xd093, 1, push ebp ; VA=0067E0B0
c3_at 0xd094, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067E0B1
c3_at 0xd096, 5, call near 0x4467d4 ; VA=0067E0B3
c3_at 0xd09b, 3, mov edx, dword [byte ebp + 8] ; VA=0067E0B8
c3_at 0xd09e, 5, call near 0x4462e8 ; VA=0067E0BB
c3_at 0xd0a3, 1, pop ebp ; VA=0067E0C0
c3_at 0xd0a4, 3, ret 4 ; VA=0067E0C1
c3_at 0xd0a7, 1, push ebp ; VA=0067E0C4
c3_at 0xd0a8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067E0C5
c3_at 0xd0aa, 5, call near 0x4467d4 ; VA=0067E0C7
c3_at 0xd0af, 3, mov edx, dword [byte ebp + 8] ; VA=0067E0CC
c3_at 0xd0b2, 5, call near 0x446368 ; VA=0067E0CF
c3_at 0xd0b7, 1, pop ebp ; VA=0067E0D4
c3_at 0xd0b8, 3, ret 4 ; VA=0067E0D5
c3_at 0xd0bb, 5, call near 0x705944 ; VA=0067E0D8
c3_at 0xd0c0, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067E0DD
c3_at 0xd0c3, 5, call near 0x710248 ; VA=0067E0E0
c3_at 0xd0c8, 5, call near 0x76b894 ; VA=0067E0E5
c3_at 0xd0cd, 1, ret ; VA=0067E0EA
opaque 0xd0ce, 0x27d4eb, 0x1
c3_at 0xd0cf, 1, push ebp ; VA=0067E0EC
c3_at 0xd0d0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067E0ED
c3_at 0xd0d2, 5, call near 0x705944 ; VA=0067E0EF
c3_at 0xd0d7, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067E0F4
c3_at 0xd0da, 5, call near 0x710248 ; VA=0067E0F7
c3_at 0xd0df, 3, mov dl, byte [byte ebp + 8] ; VA=0067E0FC
c3_at 0xd0e2, 5, call near 0x76b884 ; VA=0067E0FF
c3_at 0xd0e7, 1, pop ebp ; VA=0067E104
c3_at 0xd0e8, 3, ret 4 ; VA=0067E105
c3_at 0xd0eb, 5, call near 0x705944 ; VA=0067E108
c3_at 0xd0f0, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067E10D
c3_at 0xd0f3, 5, call near 0x710248 ; VA=0067E110
c3_at 0xd0f8, 5, call near 0x76b8a0 ; VA=0067E115
c3_at 0xd0fd, 3, and eax, strict byte 0x7f ; VA=0067E11A
c3_at 0xd100, 1, ret ; VA=0067E11D
opaque 0xd101, 0x27d51e, 0x2
c3_at 0xd103, 1, push ebp ; VA=0067E120
c3_at 0xd104, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067E121
c3_at 0xd106, 5, call near 0x705944 ; VA=0067E123
c3_at 0xd10b, 3, mov eax, dword [byte eax + 0x4c] ; VA=0067E128
c3_at 0xd10e, 5, call near 0x710248 ; VA=0067E12B
c3_at 0xd113, 3, mov dl, byte [byte ebp + 8] ; VA=0067E130
c3_at 0xd116, 5, call near 0x76b8b8 ; VA=0067E133
c3_at 0xd11b, 1, pop ebp ; VA=0067E138
c3_at 0xd11c, 3, ret 4 ; VA=0067E139
c3_at 0xd11f, 1, push ebp ; VA=0067E13C
c3_at 0xd120, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067E13D
c3_at 0xd122, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067E13F
c3_at 0xd124, 1, push ebp ; VA=0067E141
c3_at 0xd125, 5, push strict dword 0x67e16d ; VA=0067E142
c3_at 0xd12a, 3, push dword fs:[eax] ; VA=0067E147
c3_at 0xd12d, 3, mov dword fs:[eax], esp ; VA=0067E14A
c3_at 0xd130, 6, inc dword [dword 0x9048e8] ; VA=0067E14D
c3_at 0xd136, 2, jne short 0x67e15f ; VA=0067E153
c3_at 0xd138, 5, mov eax, strict dword 0x8fa3b0 ; VA=0067E155
c3_at 0xd13d, 5, call near 0x405400 ; VA=0067E15A
c3_at 0xd142, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067E15F
c3_at 0xd144, 1, pop edx ; VA=0067E161
c3_at 0xd145, 1, pop ecx ; VA=0067E162
c3_at 0xd146, 1, pop ecx ; VA=0067E163
c3_at 0xd147, 3, mov dword fs:[eax], edx ; VA=0067E164
c3_at 0xd14a, 5, push strict dword 0x67e174 ; VA=0067E167
c3_at 0xd14f, 1, ret ; VA=0067E16C
c3_at 0xd150, 5, jmp near 0x404d1c ; VA=0067E16D
c3_at 0xd155, 2, jmp short 0x67e16c ; VA=0067E172
c3_at 0xd157, 1, pop ebp ; VA=0067E174
c3_at 0xd158, 1, ret ; VA=0067E175
opaque 0xd159, 0x27d576, 0xa
c3_at 0xd163, 1, push ebp ; VA=0067E180
c3_at 0xd164, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067E181
c3_at 0xd166, 6, add esp, strict dword 0xfffffbc8 ; VA=0067E183
c3_at 0xd16c, 1, push ebx ; VA=0067E189
c3_at 0xd16d, 1, push esi ; VA=0067E18A
c3_at 0xd16e, 1, push edi ; VA=0067E18B
c3_at 0xd16f, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=0067E18C
c3_at 0xd171, 6, mov dword [dword ebp - 0x438], ebx ; VA=0067E18E
c3_at 0xd177, 3, mov dword [byte ebp - 0x30], ebx ; VA=0067E194
c3_at 0xd17a, 3, mov dword [byte ebp - 0xc], ecx ; VA=0067E197
c3_at 0xd17d, 3, mov dword [byte ebp - 8], edx ; VA=0067E19A
c3_at 0xd180, 3, mov dword [byte ebp - 4], eax ; VA=0067E19D
c3_at 0xd183, 3, mov esi, dword [byte ebp + 0xc] ; VA=0067E1A0
c3_at 0xd186, 3, lea edi, [byte ebp - 0x18] ; VA=0067E1A3
c3_at 0xd189, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067E1A6
c3_at 0xd18b, 1, push ebp ; VA=0067E1A8
c3_at 0xd18c, 5, push strict dword 0x67e3c2 ; VA=0067E1A9
c3_at 0xd191, 3, push dword fs:[eax] ; VA=0067E1AE
c3_at 0xd194, 3, mov dword fs:[eax], esp ; VA=0067E1B1
c3_at 0xd197, 3, mov eax, dword [byte ebp + 8] ; VA=0067E1B4
c3_at 0xd19a, 5, call near 0x405400 ; VA=0067E1B7
c3_at 0xd19f, 4, mov byte [byte ebp - 0x31], strict byte 0 ; VA=0067E1BC
c3_at 0xd1a3, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=0067E1C0
c3_at 0xd1a5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067E1C2
c3_at 0xd1a7, 3, mov dword [byte ebp - 0x10], eax ; VA=0067E1C4
c3_at 0xd1aa, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067E1C7
c3_at 0xd1ac, 3, mov dword [byte ebp - 0x14], eax ; VA=0067E1C9
c3_at 0xd1af, 3, lea eax, [byte ebp - 0x30] ; VA=0067E1CC
c3_at 0xd1b2, 5, mov edx, strict dword 0x67e3dc ; VA=0067E1CF
c3_at 0xd1b7, 5, call near 0x405498 ; VA=0067E1D4
c3_at 0xd1bc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067E1D9
c3_at 0xd1be, 1, push ebp ; VA=0067E1DB
c3_at 0xd1bf, 5, push strict dword 0x67e39a ; VA=0067E1DC
c3_at 0xd1c4, 3, push dword fs:[eax] ; VA=0067E1E1
c3_at 0xd1c7, 3, mov dword fs:[eax], esp ; VA=0067E1E4
c3_at 0xd1ca, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=0067E1E7
c3_at 0xd1cc, 2, mov dl, strict byte 1 ; VA=0067E1E9
c3_at 0xd1ce, 5, mov eax, dword [dword 0x422d78] ; VA=0067E1EB
c3_at 0xd1d3, 5, call near 0x42861c ; VA=0067E1F0
c3_at 0xd1d8, 3, mov dword [byte ebp - 0x2c], eax ; VA=0067E1F5
c3_at 0xd1db, 3, mov eax, dword [byte ebp - 8] ; VA=0067E1F8
c3_at 0xd1de, 3, mov dword [byte ebp - 0x20], eax ; VA=0067E1FB
c3_at 0xd1e1, 3, mov eax, dword [byte ebp + 0x10] ; VA=0067E1FE
c3_at 0xd1e4, 3, mov dword [byte ebp - 0x24], eax ; VA=0067E201
c3_at 0xd1e7, 3, mov eax, dword [byte ebp - 0xc] ; VA=0067E204
c3_at 0xd1ea, 3, mov dword [byte ebp - 0x28], eax ; VA=0067E207
c3_at 0xd1ed, 2, push strict byte 4 ; VA=0067E20A
c3_at 0xd1ef, 3, lea eax, [byte ebp - 0x20] ; VA=0067E20C
c3_at 0xd1f2, 1, push eax ; VA=0067E20F
c3_at 0xd1f3, 2, push strict byte 2 ; VA=0067E210
c3_at 0xd1f5, 2, push strict byte 0 ; VA=0067E212
c3_at 0xd1f7, 5, call near 0x43dcdc ; VA=0067E214
c3_at 0xd1fc, 2, push strict byte 4 ; VA=0067E219
c3_at 0xd1fe, 3, lea eax, [byte ebp - 0x24] ; VA=0067E21B
c3_at 0xd201, 1, push eax ; VA=0067E21E
c3_at 0xd202, 2, push strict byte 5 ; VA=0067E21F
c3_at 0xd204, 2, push strict byte 0 ; VA=0067E221
c3_at 0xd206, 5, call near 0x43dcdc ; VA=0067E223
c3_at 0xd20b, 2, push strict byte 4 ; VA=0067E228
c3_at 0xd20d, 3, lea eax, [byte ebp - 0x28] ; VA=0067E22A
c3_at 0xd210, 1, push eax ; VA=0067E22D
c3_at 0xd211, 2, push strict byte 6 ; VA=0067E22E
c3_at 0xd213, 2, push strict byte 0 ; VA=0067E230
c3_at 0xd215, 5, call near 0x43dcdc ; VA=0067E232
c3_at 0xd21a, 2, push strict byte 0 ; VA=0067E237
c3_at 0xd21c, 2, push strict byte 0 ; VA=0067E239
c3_at 0xd21e, 2, push strict byte 0 ; VA=0067E23B
c3_at 0xd220, 2, push strict byte 0 ; VA=0067E23D
c3_at 0xd222, 3, mov eax, dword [byte ebp - 0x30] ; VA=0067E23F
c3_at 0xd225, 5, call near 0x4058c0 ; VA=0067E242
c3_at 0xd22a, 1, push eax ; VA=0067E247
c3_at 0xd22b, 5, call near 0x43dcc4 ; VA=0067E248
c3_at 0xd230, 3, mov dword [byte ebp - 0x10], eax ; VA=0067E24D
c3_at 0xd233, 2, push strict byte 0 ; VA=0067E250
c3_at 0xd235, 5, push strict dword 0x80000000 ; VA=0067E252
c3_at 0xd23a, 2, push strict byte 0 ; VA=0067E257
c3_at 0xd23c, 2, push strict byte 0 ; VA=0067E259
c3_at 0xd23e, 3, mov eax, dword [byte ebp - 4] ; VA=0067E25B
c3_at 0xd241, 5, call near 0x4058c0 ; VA=0067E25E
c3_at 0xd246, 1, push eax ; VA=0067E263
c3_at 0xd247, 3, mov eax, dword [byte ebp - 0x10] ; VA=0067E264
c3_at 0xd24a, 1, push eax ; VA=0067E267
c3_at 0xd24b, 5, call near 0x43dccc ; VA=0067E268
c3_at 0xd250, 3, mov dword [byte ebp - 0x14], eax ; VA=0067E26D
c3_at 0xd253, 4, cmp dword [byte ebp - 0x14], strict byte 0 ; VA=0067E270
c3_at 0xd257, 2, jne short 0x67e284 ; VA=0067E274
c3_at 0xd259, 4, mov byte [byte ebp - 0x31], strict byte 1 ; VA=0067E276
c3_at 0xd25d, 5, call near 0x404e00 ; VA=0067E27A
c3_at 0xd262, 5, jmp near 0x67e3a1 ; VA=0067E27F
c3_at 0xd267, 6, mov dword [edi], strict dword 0x3ff ; VA=0067E284
c3_at 0xd26d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067E28A
c3_at 0xd26f, 3, mov dword [byte ebp - 0x1c], eax ; VA=0067E28C
c3_at 0xd272, 3, lea eax, [byte ebp - 0x1c] ; VA=0067E28F
c3_at 0xd275, 1, push eax ; VA=0067E292
c3_at 0xd276, 1, push edi ; VA=0067E293
c3_at 0xd277, 6, lea eax, [dword ebp - 0x432] ; VA=0067E294
c3_at 0xd27d, 1, push eax ; VA=0067E29A
c3_at 0xd27e, 2, push strict byte 5 ; VA=0067E29B
c3_at 0xd280, 3, mov eax, dword [byte ebp - 0x14] ; VA=0067E29D
c3_at 0xd283, 1, push eax ; VA=0067E2A0
c3_at 0xd284, 5, call near 0x43dcb4 ; VA=0067E2A1
c3_at 0xd289, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067E2A6
c3_at 0xd28b, 2, je short 0x67e2ca ; VA=0067E2A8
c3_at 0xd28d, 6, lea eax, [dword ebp - 0x438] ; VA=0067E2AA
c3_at 0xd293, 6, lea edx, [dword ebp - 0x432] ; VA=0067E2B0
c3_at 0xd299, 5, call near 0x4055f8 ; VA=0067E2B6
c3_at 0xd29e, 6, mov eax, dword [dword ebp - 0x438] ; VA=0067E2BB
c3_at 0xd2a4, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0067E2C1
c3_at 0xd2a6, 5, call near 0x40c9b4 ; VA=0067E2C3
c3_at 0xd2ab, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067E2C8
c3_at 0xd2ad, 3, cmp ebx, strict byte 1 ; VA=0067E2CA
c3_at 0xd2b0, 2, jl short 0x67e2d7 ; VA=0067E2CD
c3_at 0xd2b2, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0067E2CF
c3_at 0xd2b4, 2, je short 0x67e2e5 ; VA=0067E2D1
c3_at 0xd2b6, 2, c3rr 0x3b, esi, ebx ; cmp esi, ebx ; VA=0067E2D3
c3_at 0xd2b8, 2, jge short 0x67e2e5 ; VA=0067E2D5
c3_at 0xd2ba, 4, mov byte [byte ebp - 0x31], strict byte 1 ; VA=0067E2D7
c3_at 0xd2be, 5, call near 0x404e00 ; VA=0067E2DB
c3_at 0xd2c3, 5, jmp near 0x67e3a1 ; VA=0067E2E0
c3_at 0xd2c8, 2, push strict byte 4 ; VA=0067E2E5
c3_at 0xd2ca, 3, lea eax, [byte ebp - 0x20] ; VA=0067E2E7
c3_at 0xd2cd, 1, push eax ; VA=0067E2EA
c3_at 0xd2ce, 2, push strict byte 2 ; VA=0067E2EB
c3_at 0xd2d0, 3, mov eax, dword [byte ebp - 0x10] ; VA=0067E2ED
c3_at 0xd2d3, 1, push eax ; VA=0067E2F0
c3_at 0xd2d4, 5, call near 0x43dcdc ; VA=0067E2F1
c3_at 0xd2d9, 2, push strict byte 4 ; VA=0067E2F6
c3_at 0xd2db, 3, lea eax, [byte ebp - 0x24] ; VA=0067E2F8
c3_at 0xd2de, 1, push eax ; VA=0067E2FB
c3_at 0xd2df, 2, push strict byte 5 ; VA=0067E2FC
c3_at 0xd2e1, 3, mov eax, dword [byte ebp - 0x10] ; VA=0067E2FE
c3_at 0xd2e4, 1, push eax ; VA=0067E301
c3_at 0xd2e5, 5, call near 0x43dcdc ; VA=0067E302
c3_at 0xd2ea, 2, push strict byte 4 ; VA=0067E307
c3_at 0xd2ec, 3, lea eax, [byte ebp - 0x28] ; VA=0067E309
c3_at 0xd2ef, 1, push eax ; VA=0067E30C
c3_at 0xd2f0, 2, push strict byte 6 ; VA=0067E30D
c3_at 0xd2f2, 3, mov eax, dword [byte ebp - 0x10] ; VA=0067E30F
c3_at 0xd2f5, 1, push eax ; VA=0067E312
c3_at 0xd2f6, 5, call near 0x43dcdc ; VA=0067E313
c3_at 0xd2fb, 3, cmp dword [edi], strict byte 0 ; VA=0067E318
c3_at 0xd2fe, 2, jbe short 0x67e352 ; VA=0067E31B
c3_at 0xd300, 1, push edi ; VA=0067E31D
c3_at 0xd301, 5, push strict dword 0x3ff ; VA=0067E31E
c3_at 0xd306, 6, lea eax, [dword ebp - 0x432] ; VA=0067E323
c3_at 0xd30c, 1, push eax ; VA=0067E329
c3_at 0xd30d, 3, mov eax, dword [byte ebp - 0x14] ; VA=0067E32A
c3_at 0xd310, 1, push eax ; VA=0067E32D
c3_at 0xd311, 5, call near 0x43dcd4 ; VA=0067E32E
c3_at 0xd316, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0067E333
c3_at 0xd318, 2, jne short 0x67e33d ; VA=0067E335
c3_at 0xd31a, 4, mov byte [byte ebp - 0x31], strict byte 1 ; VA=0067E337
c3_at 0xd31e, 2, jmp short 0x67e352 ; VA=0067E33B
c3_at 0xd320, 6, lea edx, [dword ebp - 0x432] ; VA=0067E33D
c3_at 0xd326, 2, mov ecx, dword [edi] ; VA=0067E343
c3_at 0xd328, 3, mov eax, dword [byte ebp - 0x2c] ; VA=0067E345
c3_at 0xd32b, 5, call near 0x427ec8 ; VA=0067E348
c3_at 0xd330, 3, cmp dword [edi], strict byte 0 ; VA=0067E34D
c3_at 0xd333, 2, ja short 0x67e31d ; VA=0067E350
c3_at 0xd335, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067E352
c3_at 0xd337, 1, pop edx ; VA=0067E354
c3_at 0xd338, 1, pop ecx ; VA=0067E355
c3_at 0xd339, 1, pop ecx ; VA=0067E356
c3_at 0xd33a, 3, mov dword fs:[eax], edx ; VA=0067E357
c3_at 0xd33d, 5, push strict dword 0x67e3a1 ; VA=0067E35A
c3_at 0xd342, 4, cmp dword [byte ebp - 0x10], strict byte 0 ; VA=0067E35F
c3_at 0xd346, 2, je short 0x67e36e ; VA=0067E363
c3_at 0xd348, 3, mov eax, dword [byte ebp - 0x10] ; VA=0067E365
c3_at 0xd34b, 1, push eax ; VA=0067E368
c3_at 0xd34c, 5, call near 0x43dcbc ; VA=0067E369
c3_at 0xd351, 4, cmp dword [byte ebp - 0x14], strict byte 0 ; VA=0067E36E
c3_at 0xd355, 2, je short 0x67e37d ; VA=0067E372
c3_at 0xd357, 3, mov eax, dword [byte ebp - 0x14] ; VA=0067E374
c3_at 0xd35a, 1, push eax ; VA=0067E377
c3_at 0xd35b, 5, call near 0x43dcbc ; VA=0067E378
c3_at 0xd360, 4, cmp byte [byte ebp - 0x31], strict byte 0 ; VA=0067E37D
c3_at 0xd364, 2, jne short 0x67e391 ; VA=0067E381
c3_at 0xd366, 3, mov eax, dword [byte ebp + 8] ; VA=0067E383
c3_at 0xd369, 3, mov edx, dword [byte ebp - 0x2c] ; VA=0067E386
c3_at 0xd36c, 3, mov edx, dword [byte edx + 4] ; VA=0067E389
c3_at 0xd36f, 5, call near 0x405454 ; VA=0067E38C
c3_at 0xd374, 3, mov eax, dword [byte ebp - 0x2c] ; VA=0067E391
c3_at 0xd377, 5, call near 0x404574 ; VA=0067E394
c3_at 0xd37c, 1, ret ; VA=0067E399
opaque 0xd37d, 0x27d79a, 0x7
c3_at 0xd384, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067E3A1
c3_at 0xd386, 1, pop edx ; VA=0067E3A3
c3_at 0xd387, 1, pop ecx ; VA=0067E3A4
c3_at 0xd388, 1, pop ecx ; VA=0067E3A5
c3_at 0xd389, 3, mov dword fs:[eax], edx ; VA=0067E3A6
c3_at 0xd38c, 5, push strict dword 0x67e3c9 ; VA=0067E3A9
c3_at 0xd391, 6, lea eax, [dword ebp - 0x438] ; VA=0067E3AE
c3_at 0xd397, 5, call near 0x405400 ; VA=0067E3B4
c3_at 0xd39c, 3, lea eax, [byte ebp - 0x30] ; VA=0067E3B9
c3_at 0xd39f, 5, call near 0x405400 ; VA=0067E3BC
c3_at 0xd3a4, 1, ret ; VA=0067E3C1
opaque 0xd3a5, 0x27d7c2, 0x10
    dw C3AlignZero27 ; zero alignment before AnsiString passed to system.@LStrLAsg by 0x67e180 at 0x67e1d4 (typed-static-string-layout-20261126)
    dd -1 ; AnsiString passed to system.@LStrLAsg by 0x67e180 at 0x67e1d4
    dd 0x67e3e6 - 0x67e3dc ; payload extent ; AnsiString passed to system.@LStrLAsg by 0x67e180 at 0x67e1d4
    db 0x57, 0x69, 0x6e, 0x48, 0x54, 0x54, 0x50, 0x47, 0x65, 0x74 ; DirectLiterals[327].payload
    db 0 ; AnsiString passed to system.@LStrLAsg by 0x67e180 at 0x67e1d4
    db 0x0 ; head@0067e3e7.Finalization
opaque 0xd3cb, 0x27d7e8, 0x38
c3_at 0xd403, 1, push ebp ; VA=0067E420
c3_at 0xd404, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0067E421
c3_at 0xd406, 5, mov ecx, strict dword 0x35 ; VA=0067E423
c3_at 0xd40b, 2, push strict byte 0 ; VA=0067E428
c3_at 0xd40d, 2, push strict byte 0 ; VA=0067E42A
c3_at 0xd40f, 1, dec ecx ; VA=0067E42C
c3_at 0xd410, 2, jne short 0x67e428 ; VA=0067E42D
c3_at 0xd412, 1, push ebx ; VA=0067E42F
c3_at 0xd413, 1, push esi ; VA=0067E430
c3_at 0xd414, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0067E431
c3_at 0xd416, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067E433
c3_at 0xd418, 1, push ebp ; VA=0067E435
c3_at 0xd419, 5, push strict dword 0x67fdc1 ; VA=0067E436
c3_at 0xd41e, 3, push dword fs:[eax] ; VA=0067E43B
c3_at 0xd421, 3, mov dword fs:[eax], esp ; VA=0067E43E
c3_at 0xd424, 5, mov ecx, strict dword 0x684010 ; VA=0067E441
c3_at 0xd429, 5, mov edx, strict dword 0x67fdd8 ; VA=0067E446
c3_at 0xd42e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E44B
c3_at 0xd430, 2, mov esi, dword [eax] ; VA=0067E44D
c3_at 0xd432, 3, call dword [byte esi + 0x30] ; VA=0067E44F
c3_at 0xd435, 5, mov ecx, strict dword 0x684024 ; VA=0067E452
c3_at 0xd43a, 5, mov edx, strict dword 0x67fe00 ; VA=0067E457
c3_at 0xd43f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E45C
c3_at 0xd441, 2, mov esi, dword [eax] ; VA=0067E45E
c3_at 0xd443, 3, call dword [byte esi + 0x30] ; VA=0067E460
c3_at 0xd446, 5, mov ecx, strict dword 0x684054 ; VA=0067E463
c3_at 0xd44b, 5, mov edx, strict dword 0x67fe28 ; VA=0067E468
c3_at 0xd450, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E46D
c3_at 0xd452, 2, mov esi, dword [eax] ; VA=0067E46F
c3_at 0xd454, 3, call dword [byte esi + 0x30] ; VA=0067E471
c3_at 0xd457, 5, mov ecx, strict dword 0x684068 ; VA=0067E474
c3_at 0xd45c, 5, mov edx, strict dword 0x67fe48 ; VA=0067E479
c3_at 0xd461, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E47E
c3_at 0xd463, 2, mov esi, dword [eax] ; VA=0067E480
c3_at 0xd465, 3, call dword [byte esi + 0x30] ; VA=0067E482
c3_at 0xd468, 5, mov ecx, strict dword 0x68407c ; VA=0067E485
c3_at 0xd46d, 5, mov edx, strict dword 0x67fe6c ; VA=0067E48A
c3_at 0xd472, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E48F
c3_at 0xd474, 2, mov esi, dword [eax] ; VA=0067E491
c3_at 0xd476, 3, call dword [byte esi + 0x30] ; VA=0067E493
c3_at 0xd479, 5, mov ecx, strict dword 0x684090 ; VA=0067E496
c3_at 0xd47e, 5, mov edx, strict dword 0x67fe90 ; VA=0067E49B
c3_at 0xd483, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E4A0
c3_at 0xd485, 2, mov esi, dword [eax] ; VA=0067E4A2
c3_at 0xd487, 3, call dword [byte esi + 0x30] ; VA=0067E4A4
c3_at 0xd48a, 5, mov ecx, strict dword 0x6840a4 ; VA=0067E4A7
c3_at 0xd48f, 5, mov edx, strict dword 0x67feb0 ; VA=0067E4AC
c3_at 0xd494, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E4B1
c3_at 0xd496, 2, mov esi, dword [eax] ; VA=0067E4B3
c3_at 0xd498, 3, call dword [byte esi + 0x30] ; VA=0067E4B5
c3_at 0xd49b, 5, mov ecx, strict dword 0x6840b4 ; VA=0067E4B8
c3_at 0xd4a0, 5, mov edx, strict dword 0x67fed8 ; VA=0067E4BD
c3_at 0xd4a5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E4C2
c3_at 0xd4a7, 2, mov esi, dword [eax] ; VA=0067E4C4
c3_at 0xd4a9, 3, call dword [byte esi + 0x30] ; VA=0067E4C6
c3_at 0xd4ac, 5, mov ecx, strict dword 0x6840c8 ; VA=0067E4C9
c3_at 0xd4b1, 5, mov edx, strict dword 0x67ff08 ; VA=0067E4CE
c3_at 0xd4b6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E4D3
c3_at 0xd4b8, 2, mov esi, dword [eax] ; VA=0067E4D5
c3_at 0xd4ba, 3, call dword [byte esi + 0x30] ; VA=0067E4D7
c3_at 0xd4bd, 5, mov ecx, strict dword 0x6840e4 ; VA=0067E4DA
c3_at 0xd4c2, 5, mov edx, strict dword 0x67ff38 ; VA=0067E4DF
c3_at 0xd4c7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E4E4
c3_at 0xd4c9, 2, mov esi, dword [eax] ; VA=0067E4E6
c3_at 0xd4cb, 3, call dword [byte esi + 0x30] ; VA=0067E4E8
c3_at 0xd4ce, 5, mov ecx, strict dword 0x684100 ; VA=0067E4EB
c3_at 0xd4d3, 5, mov edx, strict dword 0x67ff68 ; VA=0067E4F0
c3_at 0xd4d8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E4F5
c3_at 0xd4da, 2, mov esi, dword [eax] ; VA=0067E4F7
c3_at 0xd4dc, 3, call dword [byte esi + 0x30] ; VA=0067E4F9
c3_at 0xd4df, 5, mov ecx, strict dword 0x684114 ; VA=0067E4FC
c3_at 0xd4e4, 5, mov edx, strict dword 0x67ff9c ; VA=0067E501
c3_at 0xd4e9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E506
c3_at 0xd4eb, 2, mov esi, dword [eax] ; VA=0067E508
c3_at 0xd4ed, 3, call dword [byte esi + 0x30] ; VA=0067E50A
c3_at 0xd4f0, 5, mov ecx, strict dword 0x684130 ; VA=0067E50D
c3_at 0xd4f5, 5, mov edx, strict dword 0x67ffd0 ; VA=0067E512
c3_at 0xd4fa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E517
c3_at 0xd4fc, 2, mov esi, dword [eax] ; VA=0067E519
c3_at 0xd4fe, 3, call dword [byte esi + 0x30] ; VA=0067E51B
c3_at 0xd501, 5, mov ecx, strict dword 0x684150 ; VA=0067E51E
c3_at 0xd506, 5, mov edx, strict dword 0x680008 ; VA=0067E523
c3_at 0xd50b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E528
c3_at 0xd50d, 2, mov esi, dword [eax] ; VA=0067E52A
c3_at 0xd50f, 3, call dword [byte esi + 0x30] ; VA=0067E52C
c3_at 0xd512, 5, mov ecx, strict dword 0x684170 ; VA=0067E52F
c3_at 0xd517, 5, mov edx, strict dword 0x68003c ; VA=0067E534
c3_at 0xd51c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E539
c3_at 0xd51e, 2, mov esi, dword [eax] ; VA=0067E53B
c3_at 0xd520, 3, call dword [byte esi + 0x30] ; VA=0067E53D
c3_at 0xd523, 5, mov ecx, strict dword 0x684190 ; VA=0067E540
c3_at 0xd528, 5, mov edx, strict dword 0x680078 ; VA=0067E545
c3_at 0xd52d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E54A
c3_at 0xd52f, 2, mov esi, dword [eax] ; VA=0067E54C
c3_at 0xd531, 3, call dword [byte esi + 0x30] ; VA=0067E54E
c3_at 0xd534, 5, mov ecx, strict dword 0x6841b0 ; VA=0067E551
c3_at 0xd539, 5, mov edx, strict dword 0x6800b4 ; VA=0067E556
c3_at 0xd53e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E55B
c3_at 0xd540, 2, mov esi, dword [eax] ; VA=0067E55D
c3_at 0xd542, 3, call dword [byte esi + 0x30] ; VA=0067E55F
c3_at 0xd545, 5, mov ecx, strict dword 0x6844ec ; VA=0067E562
c3_at 0xd54a, 5, mov edx, strict dword 0x6800ec ; VA=0067E567
c3_at 0xd54f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E56C
c3_at 0xd551, 2, mov esi, dword [eax] ; VA=0067E56E
c3_at 0xd553, 3, call dword [byte esi + 0x30] ; VA=0067E570
c3_at 0xd556, 5, mov ecx, strict dword 0x684500 ; VA=0067E573
c3_at 0xd55b, 5, mov edx, strict dword 0x680114 ; VA=0067E578
c3_at 0xd560, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E57D
c3_at 0xd562, 2, mov esi, dword [eax] ; VA=0067E57F
c3_at 0xd564, 3, call dword [byte esi + 0x30] ; VA=0067E581
c3_at 0xd567, 5, mov ecx, strict dword 0x684434 ; VA=0067E584
c3_at 0xd56c, 5, mov edx, strict dword 0x680140 ; VA=0067E589
c3_at 0xd571, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E58E
c3_at 0xd573, 2, mov esi, dword [eax] ; VA=0067E590
c3_at 0xd575, 3, call dword [byte esi + 0x30] ; VA=0067E592
c3_at 0xd578, 5, mov ecx, strict dword 0x684464 ; VA=0067E595
c3_at 0xd57d, 5, mov edx, strict dword 0x68018c ; VA=0067E59A
c3_at 0xd582, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E59F
c3_at 0xd584, 2, mov esi, dword [eax] ; VA=0067E5A1
c3_at 0xd586, 3, call dword [byte esi + 0x30] ; VA=0067E5A3
c3_at 0xd589, 5, mov ecx, strict dword 0x684478 ; VA=0067E5A6
c3_at 0xd58e, 5, mov edx, strict dword 0x6801b4 ; VA=0067E5AB
c3_at 0xd593, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E5B0
c3_at 0xd595, 2, mov esi, dword [eax] ; VA=0067E5B2
c3_at 0xd597, 3, call dword [byte esi + 0x30] ; VA=0067E5B4
c3_at 0xd59a, 5, mov ecx, strict dword 0x68448c ; VA=0067E5B7
c3_at 0xd59f, 5, mov edx, strict dword 0x6801e4 ; VA=0067E5BC
c3_at 0xd5a4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E5C1
c3_at 0xd5a6, 2, mov esi, dword [eax] ; VA=0067E5C3
c3_at 0xd5a8, 3, call dword [byte esi + 0x30] ; VA=0067E5C5
c3_at 0xd5ab, 5, mov ecx, strict dword 0x6844a0 ; VA=0067E5C8
c3_at 0xd5b0, 5, mov edx, strict dword 0x680218 ; VA=0067E5CD
c3_at 0xd5b5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E5D2
c3_at 0xd5b7, 2, mov esi, dword [eax] ; VA=0067E5D4
c3_at 0xd5b9, 3, call dword [byte esi + 0x30] ; VA=0067E5D6
c3_at 0xd5bc, 5, mov ecx, strict dword 0x6844bc ; VA=0067E5D9
c3_at 0xd5c1, 5, mov edx, strict dword 0x68025c ; VA=0067E5DE
c3_at 0xd5c6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E5E3
c3_at 0xd5c8, 2, mov esi, dword [eax] ; VA=0067E5E5
c3_at 0xd5ca, 3, call dword [byte esi + 0x30] ; VA=0067E5E7
c3_at 0xd5cd, 5, mov ecx, strict dword 0x6844d8 ; VA=0067E5EA
c3_at 0xd5d2, 5, mov edx, strict dword 0x6802a4 ; VA=0067E5EF
c3_at 0xd5d7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E5F4
c3_at 0xd5d9, 2, mov esi, dword [eax] ; VA=0067E5F6
c3_at 0xd5db, 3, call dword [byte esi + 0x30] ; VA=0067E5F8
c3_at 0xd5de, 5, mov ecx, strict dword 0x684514 ; VA=0067E5FB
c3_at 0xd5e3, 5, mov edx, strict dword 0x6802d8 ; VA=0067E600
c3_at 0xd5e8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E605
c3_at 0xd5ea, 2, mov esi, dword [eax] ; VA=0067E607
c3_at 0xd5ec, 3, call dword [byte esi + 0x30] ; VA=0067E609
c3_at 0xd5ef, 5, mov ecx, strict dword 0x6845e8 ; VA=0067E60C
c3_at 0xd5f4, 5, mov edx, strict dword 0x68031c ; VA=0067E611
c3_at 0xd5f9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E616
c3_at 0xd5fb, 2, mov esi, dword [eax] ; VA=0067E618
c3_at 0xd5fd, 3, call dword [byte esi + 0x30] ; VA=0067E61A
c3_at 0xd600, 5, mov ecx, strict dword 0x6846bc ; VA=0067E61D
c3_at 0xd605, 5, mov edx, strict dword 0x680360 ; VA=0067E622
c3_at 0xd60a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E627
c3_at 0xd60c, 2, mov esi, dword [eax] ; VA=0067E629
c3_at 0xd60e, 3, call dword [byte esi + 0x30] ; VA=0067E62B
c3_at 0xd611, 5, mov ecx, strict dword 0x6846dc ; VA=0067E62E
c3_at 0xd616, 5, mov edx, strict dword 0x6803b8 ; VA=0067E633
c3_at 0xd61b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E638
c3_at 0xd61d, 2, mov esi, dword [eax] ; VA=0067E63A
c3_at 0xd61f, 3, call dword [byte esi + 0x30] ; VA=0067E63C
c3_at 0xd622, 5, mov ecx, strict dword 0x6846fc ; VA=0067E63F
c3_at 0xd627, 5, mov edx, strict dword 0x680414 ; VA=0067E644
c3_at 0xd62c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E649
c3_at 0xd62e, 2, mov esi, dword [eax] ; VA=0067E64B
c3_at 0xd630, 3, call dword [byte esi + 0x30] ; VA=0067E64D
c3_at 0xd633, 5, mov ecx, strict dword 0x684730 ; VA=0067E650
c3_at 0xd638, 5, mov edx, strict dword 0x680474 ; VA=0067E655
c3_at 0xd63d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E65A
c3_at 0xd63f, 2, mov esi, dword [eax] ; VA=0067E65C
c3_at 0xd641, 3, call dword [byte esi + 0x30] ; VA=0067E65E
c3_at 0xd644, 5, mov ecx, strict dword 0x68474c ; VA=0067E661
c3_at 0xd649, 5, mov edx, strict dword 0x6804bc ; VA=0067E666
c3_at 0xd64e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E66B
c3_at 0xd650, 2, mov esi, dword [eax] ; VA=0067E66D
c3_at 0xd652, 3, call dword [byte esi + 0x30] ; VA=0067E66F
c3_at 0xd655, 5, mov ecx, strict dword 0x684760 ; VA=0067E672
c3_at 0xd65a, 5, mov edx, strict dword 0x6804f4 ; VA=0067E677
c3_at 0xd65f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E67C
c3_at 0xd661, 2, mov esi, dword [eax] ; VA=0067E67E
c3_at 0xd663, 3, call dword [byte esi + 0x30] ; VA=0067E680
c3_at 0xd666, 5, mov ecx, strict dword 0x68477c ; VA=0067E683
c3_at 0xd66b, 5, mov edx, strict dword 0x680538 ; VA=0067E688
c3_at 0xd670, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E68D
c3_at 0xd672, 2, mov esi, dword [eax] ; VA=0067E68F
c3_at 0xd674, 3, call dword [byte esi + 0x30] ; VA=0067E691
c3_at 0xd677, 5, mov ecx, strict dword 0x684790 ; VA=0067E694
c3_at 0xd67c, 5, mov edx, strict dword 0x680564 ; VA=0067E699
c3_at 0xd681, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E69E
c3_at 0xd683, 2, mov esi, dword [eax] ; VA=0067E6A0
c3_at 0xd685, 3, call dword [byte esi + 0x30] ; VA=0067E6A2
c3_at 0xd688, 5, mov ecx, strict dword 0x6847a4 ; VA=0067E6A5
c3_at 0xd68d, 5, mov edx, strict dword 0x68059c ; VA=0067E6AA
c3_at 0xd692, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E6AF
c3_at 0xd694, 2, mov esi, dword [eax] ; VA=0067E6B1
c3_at 0xd696, 3, call dword [byte esi + 0x30] ; VA=0067E6B3
c3_at 0xd699, 5, mov ecx, strict dword 0x6847b8 ; VA=0067E6B6
c3_at 0xd69e, 5, mov edx, strict dword 0x6805d4 ; VA=0067E6BB
c3_at 0xd6a3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E6C0
c3_at 0xd6a5, 2, mov esi, dword [eax] ; VA=0067E6C2
c3_at 0xd6a7, 3, call dword [byte esi + 0x30] ; VA=0067E6C4
c3_at 0xd6aa, 5, mov ecx, strict dword 0x6847d8 ; VA=0067E6C7
c3_at 0xd6af, 5, mov edx, strict dword 0x68060c ; VA=0067E6CC
c3_at 0xd6b4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E6D1
c3_at 0xd6b6, 2, mov esi, dword [eax] ; VA=0067E6D3
c3_at 0xd6b8, 3, call dword [byte esi + 0x30] ; VA=0067E6D5
c3_at 0xd6bb, 5, mov ecx, strict dword 0x684870 ; VA=0067E6D8
c3_at 0xd6c0, 5, mov edx, strict dword 0x680664 ; VA=0067E6DD
c3_at 0xd6c5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E6E2
c3_at 0xd6c7, 2, mov esi, dword [eax] ; VA=0067E6E4
c3_at 0xd6c9, 3, call dword [byte esi + 0x30] ; VA=0067E6E6
c3_at 0xd6cc, 5, mov ecx, strict dword 0x6848e8 ; VA=0067E6E9
c3_at 0xd6d1, 5, mov edx, strict dword 0x6806bc ; VA=0067E6EE
c3_at 0xd6d6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E6F3
c3_at 0xd6d8, 2, mov esi, dword [eax] ; VA=0067E6F5
c3_at 0xd6da, 3, call dword [byte esi + 0x30] ; VA=0067E6F7
c3_at 0xd6dd, 5, mov ecx, strict dword 0x684980 ; VA=0067E6FA
c3_at 0xd6e2, 5, mov edx, strict dword 0x680714 ; VA=0067E6FF
c3_at 0xd6e7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E704
c3_at 0xd6e9, 2, mov esi, dword [eax] ; VA=0067E706
c3_at 0xd6eb, 3, call dword [byte esi + 0x30] ; VA=0067E708
c3_at 0xd6ee, 5, mov ecx, strict dword 0x6849f8 ; VA=0067E70B
c3_at 0xd6f3, 5, mov edx, strict dword 0x68076c ; VA=0067E710
c3_at 0xd6f8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E715
c3_at 0xd6fa, 2, mov esi, dword [eax] ; VA=0067E717
c3_at 0xd6fc, 3, call dword [byte esi + 0x30] ; VA=0067E719
c3_at 0xd6ff, 5, mov ecx, strict dword 0x684a9c ; VA=0067E71C
c3_at 0xd704, 5, mov edx, strict dword 0x6807e0 ; VA=0067E721
c3_at 0xd709, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E726
c3_at 0xd70b, 2, mov esi, dword [eax] ; VA=0067E728
c3_at 0xd70d, 3, call dword [byte esi + 0x30] ; VA=0067E72A
c3_at 0xd710, 5, mov ecx, strict dword 0x684ab8 ; VA=0067E72D
c3_at 0xd715, 5, mov edx, strict dword 0x680854 ; VA=0067E732
c3_at 0xd71a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E737
c3_at 0xd71c, 2, mov esi, dword [eax] ; VA=0067E739
c3_at 0xd71e, 3, call dword [byte esi + 0x30] ; VA=0067E73B
c3_at 0xd721, 5, mov ecx, strict dword 0x684b38 ; VA=0067E73E
c3_at 0xd726, 5, mov edx, strict dword 0x6808ac ; VA=0067E743
c3_at 0xd72b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E748
c3_at 0xd72d, 2, mov esi, dword [eax] ; VA=0067E74A
c3_at 0xd72f, 3, call dword [byte esi + 0x30] ; VA=0067E74C
c3_at 0xd732, 5, mov ecx, strict dword 0x684b54 ; VA=0067E74F
c3_at 0xd737, 5, mov edx, strict dword 0x680904 ; VA=0067E754
c3_at 0xd73c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E759
c3_at 0xd73e, 2, mov esi, dword [eax] ; VA=0067E75B
c3_at 0xd740, 3, call dword [byte esi + 0x30] ; VA=0067E75D
c3_at 0xd743, 5, mov ecx, strict dword 0x684bd4 ; VA=0067E760
c3_at 0xd748, 5, mov edx, strict dword 0x68095c ; VA=0067E765
c3_at 0xd74d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E76A
c3_at 0xd74f, 2, mov esi, dword [eax] ; VA=0067E76C
c3_at 0xd751, 3, call dword [byte esi + 0x30] ; VA=0067E76E
c3_at 0xd754, 5, mov ecx, strict dword 0x684bf0 ; VA=0067E771
c3_at 0xd759, 5, mov edx, strict dword 0x6809b4 ; VA=0067E776
c3_at 0xd75e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E77B
c3_at 0xd760, 2, mov esi, dword [eax] ; VA=0067E77D
c3_at 0xd762, 3, call dword [byte esi + 0x30] ; VA=0067E77F
c3_at 0xd765, 5, mov ecx, strict dword 0x684c6c ; VA=0067E782
c3_at 0xd76a, 5, mov edx, strict dword 0x680a08 ; VA=0067E787
c3_at 0xd76f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E78C
c3_at 0xd771, 2, mov esi, dword [eax] ; VA=0067E78E
c3_at 0xd773, 3, call dword [byte esi + 0x30] ; VA=0067E790
c3_at 0xd776, 5, mov ecx, strict dword 0x684ce8 ; VA=0067E793
c3_at 0xd77b, 5, mov edx, strict dword 0x680a60 ; VA=0067E798
c3_at 0xd780, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E79D
c3_at 0xd782, 2, mov esi, dword [eax] ; VA=0067E79F
c3_at 0xd784, 3, call dword [byte esi + 0x30] ; VA=0067E7A1
c3_at 0xd787, 5, mov ecx, strict dword 0x684d00 ; VA=0067E7A4
c3_at 0xd78c, 5, mov edx, strict dword 0x680ab8 ; VA=0067E7A9
c3_at 0xd791, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E7AE
c3_at 0xd793, 2, mov esi, dword [eax] ; VA=0067E7B0
c3_at 0xd795, 3, call dword [byte esi + 0x30] ; VA=0067E7B2
c3_at 0xd798, 5, mov ecx, strict dword 0x684da8 ; VA=0067E7B5
c3_at 0xd79d, 5, mov edx, strict dword 0x680b38 ; VA=0067E7BA
c3_at 0xd7a2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E7BF
c3_at 0xd7a4, 2, mov esi, dword [eax] ; VA=0067E7C1
c3_at 0xd7a6, 3, call dword [byte esi + 0x30] ; VA=0067E7C3
c3_at 0xd7a9, 5, mov ecx, strict dword 0x684dd0 ; VA=0067E7C6
c3_at 0xd7ae, 5, mov edx, strict dword 0x680bb8 ; VA=0067E7CB
c3_at 0xd7b3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E7D0
c3_at 0xd7b5, 2, mov esi, dword [eax] ; VA=0067E7D2
c3_at 0xd7b7, 3, call dword [byte esi + 0x30] ; VA=0067E7D4
c3_at 0xd7ba, 5, mov ecx, strict dword 0x684e4c ; VA=0067E7D7
c3_at 0xd7bf, 5, mov edx, strict dword 0x680c18 ; VA=0067E7DC
c3_at 0xd7c4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E7E1
c3_at 0xd7c6, 2, mov esi, dword [eax] ; VA=0067E7E3
c3_at 0xd7c8, 3, call dword [byte esi + 0x30] ; VA=0067E7E5
c3_at 0xd7cb, 5, mov ecx, strict dword 0x684e64 ; VA=0067E7E8
c3_at 0xd7d0, 5, mov edx, strict dword 0x680c78 ; VA=0067E7ED
c3_at 0xd7d5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E7F2
c3_at 0xd7d7, 2, mov esi, dword [eax] ; VA=0067E7F4
c3_at 0xd7d9, 3, call dword [byte esi + 0x30] ; VA=0067E7F6
c3_at 0xd7dc, 5, mov ecx, strict dword 0x684ee0 ; VA=0067E7F9
c3_at 0xd7e1, 5, mov edx, strict dword 0x680cd4 ; VA=0067E7FE
c3_at 0xd7e6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E803
c3_at 0xd7e8, 2, mov esi, dword [eax] ; VA=0067E805
c3_at 0xd7ea, 3, call dword [byte esi + 0x30] ; VA=0067E807
c3_at 0xd7ed, 5, mov ecx, strict dword 0x684ef8 ; VA=0067E80A
c3_at 0xd7f2, 5, mov edx, strict dword 0x680d30 ; VA=0067E80F
c3_at 0xd7f7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E814
c3_at 0xd7f9, 2, mov esi, dword [eax] ; VA=0067E816
c3_at 0xd7fb, 3, call dword [byte esi + 0x30] ; VA=0067E818
c3_at 0xd7fe, 5, mov ecx, strict dword 0x684f7c ; VA=0067E81B
c3_at 0xd803, 5, mov edx, strict dword 0x680d90 ; VA=0067E820
c3_at 0xd808, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E825
c3_at 0xd80a, 2, mov esi, dword [eax] ; VA=0067E827
c3_at 0xd80c, 3, call dword [byte esi + 0x30] ; VA=0067E829
c3_at 0xd80f, 5, mov ecx, strict dword 0x684f98 ; VA=0067E82C
c3_at 0xd814, 5, mov edx, strict dword 0x680df0 ; VA=0067E831
c3_at 0xd819, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E836
c3_at 0xd81b, 2, mov esi, dword [eax] ; VA=0067E838
c3_at 0xd81d, 3, call dword [byte esi + 0x30] ; VA=0067E83A
c3_at 0xd820, 5, mov ecx, strict dword 0x685018 ; VA=0067E83D
c3_at 0xd825, 5, mov edx, strict dword 0x680e48 ; VA=0067E842
c3_at 0xd82a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E847
c3_at 0xd82c, 2, mov esi, dword [eax] ; VA=0067E849
c3_at 0xd82e, 3, call dword [byte esi + 0x30] ; VA=0067E84B
c3_at 0xd831, 5, mov ecx, strict dword 0x685034 ; VA=0067E84E
c3_at 0xd836, 5, mov edx, strict dword 0x680ea0 ; VA=0067E853
c3_at 0xd83b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E858
c3_at 0xd83d, 2, mov esi, dword [eax] ; VA=0067E85A
c3_at 0xd83f, 3, call dword [byte esi + 0x30] ; VA=0067E85C
c3_at 0xd842, 5, mov ecx, strict dword 0x6850c4 ; VA=0067E85F
c3_at 0xd847, 5, mov edx, strict dword 0x680efc ; VA=0067E864
c3_at 0xd84c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E869
c3_at 0xd84e, 2, mov esi, dword [eax] ; VA=0067E86B
c3_at 0xd850, 3, call dword [byte esi + 0x30] ; VA=0067E86D
c3_at 0xd853, 5, mov ecx, strict dword 0x6850dc ; VA=0067E870
c3_at 0xd858, 5, mov edx, strict dword 0x680f58 ; VA=0067E875
c3_at 0xd85d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E87A
c3_at 0xd85f, 2, mov esi, dword [eax] ; VA=0067E87C
c3_at 0xd861, 3, call dword [byte esi + 0x30] ; VA=0067E87E
c3_at 0xd864, 5, mov ecx, strict dword 0x685180 ; VA=0067E881
c3_at 0xd869, 5, mov edx, strict dword 0x680fcc ; VA=0067E886
c3_at 0xd86e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E88B
c3_at 0xd870, 2, mov esi, dword [eax] ; VA=0067E88D
c3_at 0xd872, 3, call dword [byte esi + 0x30] ; VA=0067E88F
c3_at 0xd875, 5, mov ecx, strict dword 0x685240 ; VA=0067E892
c3_at 0xd87a, 5, mov edx, strict dword 0x681040 ; VA=0067E897
c3_at 0xd87f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E89C
c3_at 0xd881, 2, mov esi, dword [eax] ; VA=0067E89E
c3_at 0xd883, 3, call dword [byte esi + 0x30] ; VA=0067E8A0
c3_at 0xd886, 5, mov ecx, strict dword 0x68526c ; VA=0067E8A3
c3_at 0xd88b, 5, mov edx, strict dword 0x68107c ; VA=0067E8A8
c3_at 0xd890, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E8AD
c3_at 0xd892, 2, mov esi, dword [eax] ; VA=0067E8AF
c3_at 0xd894, 3, call dword [byte esi + 0x30] ; VA=0067E8B1
c3_at 0xd897, 5, mov ecx, strict dword 0x685298 ; VA=0067E8B4
c3_at 0xd89c, 5, mov edx, strict dword 0x6810b8 ; VA=0067E8B9
c3_at 0xd8a1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E8BE
c3_at 0xd8a3, 2, mov esi, dword [eax] ; VA=0067E8C0
c3_at 0xd8a5, 3, call dword [byte esi + 0x30] ; VA=0067E8C2
c3_at 0xd8a8, 5, mov ecx, strict dword 0x6852d0 ; VA=0067E8C5
c3_at 0xd8ad, 5, mov edx, strict dword 0x681110 ; VA=0067E8CA
c3_at 0xd8b2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E8CF
c3_at 0xd8b4, 2, mov esi, dword [eax] ; VA=0067E8D1
c3_at 0xd8b6, 3, call dword [byte esi + 0x30] ; VA=0067E8D3
c3_at 0xd8b9, 5, mov ecx, strict dword 0x685308 ; VA=0067E8D6
c3_at 0xd8be, 5, mov edx, strict dword 0x68116c ; VA=0067E8DB
c3_at 0xd8c3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E8E0
c3_at 0xd8c5, 2, mov esi, dword [eax] ; VA=0067E8E2
c3_at 0xd8c7, 3, call dword [byte esi + 0x30] ; VA=0067E8E4
c3_at 0xd8ca, 5, mov ecx, strict dword 0x68519c ; VA=0067E8E7
c3_at 0xd8cf, 5, mov edx, strict dword 0x6811c4 ; VA=0067E8EC
c3_at 0xd8d4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E8F1
c3_at 0xd8d6, 2, mov esi, dword [eax] ; VA=0067E8F3
c3_at 0xd8d8, 3, call dword [byte esi + 0x30] ; VA=0067E8F5
c3_at 0xd8db, 5, mov ecx, strict dword 0x6851b0 ; VA=0067E8F8
c3_at 0xd8e0, 5, mov edx, strict dword 0x6811f8 ; VA=0067E8FD
c3_at 0xd8e5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E902
c3_at 0xd8e7, 2, mov esi, dword [eax] ; VA=0067E904
c3_at 0xd8e9, 3, call dword [byte esi + 0x30] ; VA=0067E906
c3_at 0xd8ec, 5, mov ecx, strict dword 0x6851d0 ; VA=0067E909
c3_at 0xd8f1, 5, mov edx, strict dword 0x681230 ; VA=0067E90E
c3_at 0xd8f6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E913
c3_at 0xd8f8, 2, mov esi, dword [eax] ; VA=0067E915
c3_at 0xd8fa, 3, call dword [byte esi + 0x30] ; VA=0067E917
c3_at 0xd8fd, 5, mov ecx, strict dword 0x6851e4 ; VA=0067E91A
c3_at 0xd902, 5, mov edx, strict dword 0x68126c ; VA=0067E91F
c3_at 0xd907, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E924
c3_at 0xd909, 2, mov esi, dword [eax] ; VA=0067E926
c3_at 0xd90b, 3, call dword [byte esi + 0x30] ; VA=0067E928
c3_at 0xd90e, 5, mov ecx, strict dword 0x6851f8 ; VA=0067E92B
c3_at 0xd913, 5, mov edx, strict dword 0x6812a4 ; VA=0067E930
c3_at 0xd918, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E935
c3_at 0xd91a, 2, mov esi, dword [eax] ; VA=0067E937
c3_at 0xd91c, 3, call dword [byte esi + 0x30] ; VA=0067E939
c3_at 0xd91f, 5, mov ecx, strict dword 0x685220 ; VA=0067E93C
c3_at 0xd924, 5, mov edx, strict dword 0x6812e0 ; VA=0067E941
c3_at 0xd929, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E946
c3_at 0xd92b, 2, mov esi, dword [eax] ; VA=0067E948
c3_at 0xd92d, 3, call dword [byte esi + 0x30] ; VA=0067E94A
c3_at 0xd930, 5, mov ecx, strict dword 0x685354 ; VA=0067E94D
c3_at 0xd935, 5, mov edx, strict dword 0x681314 ; VA=0067E952
c3_at 0xd93a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E957
c3_at 0xd93c, 2, mov esi, dword [eax] ; VA=0067E959
c3_at 0xd93e, 3, call dword [byte esi + 0x30] ; VA=0067E95B
c3_at 0xd941, 5, mov ecx, strict dword 0x685368 ; VA=0067E95E
c3_at 0xd946, 5, mov edx, strict dword 0x681338 ; VA=0067E963
c3_at 0xd94b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E968
c3_at 0xd94d, 2, mov esi, dword [eax] ; VA=0067E96A
c3_at 0xd94f, 3, call dword [byte esi + 0x30] ; VA=0067E96C
c3_at 0xd952, 5, mov ecx, strict dword 0x68425c ; VA=0067E96F
c3_at 0xd957, 5, mov edx, strict dword 0x681358 ; VA=0067E974
c3_at 0xd95c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E979
c3_at 0xd95e, 2, mov esi, dword [eax] ; VA=0067E97B
c3_at 0xd960, 3, call dword [byte esi + 0x30] ; VA=0067E97D
c3_at 0xd963, 5, mov ecx, strict dword 0x684278 ; VA=0067E980
c3_at 0xd968, 5, mov edx, strict dword 0x681390 ; VA=0067E985
c3_at 0xd96d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E98A
c3_at 0xd96f, 2, mov esi, dword [eax] ; VA=0067E98C
c3_at 0xd971, 3, call dword [byte esi + 0x30] ; VA=0067E98E
c3_at 0xd974, 5, mov ecx, strict dword 0x684294 ; VA=0067E991
c3_at 0xd979, 5, mov edx, strict dword 0x6813c8 ; VA=0067E996
c3_at 0xd97e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E99B
c3_at 0xd980, 2, mov esi, dword [eax] ; VA=0067E99D
c3_at 0xd982, 3, call dword [byte esi + 0x30] ; VA=0067E99F
c3_at 0xd985, 5, mov ecx, strict dword 0x6842b0 ; VA=0067E9A2
c3_at 0xd98a, 5, mov edx, strict dword 0x681408 ; VA=0067E9A7
c3_at 0xd98f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E9AC
c3_at 0xd991, 2, mov esi, dword [eax] ; VA=0067E9AE
c3_at 0xd993, 3, call dword [byte esi + 0x30] ; VA=0067E9B0
c3_at 0xd996, 5, mov ecx, strict dword 0x6842cc ; VA=0067E9B3
c3_at 0xd99b, 5, mov edx, strict dword 0x681448 ; VA=0067E9B8
c3_at 0xd9a0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E9BD
c3_at 0xd9a2, 2, mov esi, dword [eax] ; VA=0067E9BF
c3_at 0xd9a4, 3, call dword [byte esi + 0x30] ; VA=0067E9C1
c3_at 0xd9a7, 5, mov ecx, strict dword 0x6842ec ; VA=0067E9C4
c3_at 0xd9ac, 5, mov edx, strict dword 0x681494 ; VA=0067E9C9
c3_at 0xd9b1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E9CE
c3_at 0xd9b3, 2, mov esi, dword [eax] ; VA=0067E9D0
c3_at 0xd9b5, 3, call dword [byte esi + 0x30] ; VA=0067E9D2
c3_at 0xd9b8, 5, mov ecx, strict dword 0x684308 ; VA=0067E9D5
c3_at 0xd9bd, 5, mov edx, strict dword 0x6814cc ; VA=0067E9DA
c3_at 0xd9c2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E9DF
c3_at 0xd9c4, 2, mov esi, dword [eax] ; VA=0067E9E1
c3_at 0xd9c6, 3, call dword [byte esi + 0x30] ; VA=0067E9E3
c3_at 0xd9c9, 5, mov ecx, strict dword 0x6841d0 ; VA=0067E9E6
c3_at 0xd9ce, 5, mov edx, strict dword 0x681508 ; VA=0067E9EB
c3_at 0xd9d3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067E9F0
c3_at 0xd9d5, 2, mov esi, dword [eax] ; VA=0067E9F2
c3_at 0xd9d7, 3, call dword [byte esi + 0x30] ; VA=0067E9F4
c3_at 0xd9da, 5, mov ecx, strict dword 0x6841e4 ; VA=0067E9F7
c3_at 0xd9df, 5, mov edx, strict dword 0x681530 ; VA=0067E9FC
c3_at 0xd9e4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EA01
c3_at 0xd9e6, 2, mov esi, dword [eax] ; VA=0067EA03
c3_at 0xd9e8, 3, call dword [byte esi + 0x30] ; VA=0067EA05
c3_at 0xd9eb, 5, mov ecx, strict dword 0x684324 ; VA=0067EA08
c3_at 0xd9f0, 5, mov edx, strict dword 0x681574 ; VA=0067EA0D
c3_at 0xd9f5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EA12
c3_at 0xd9f7, 2, mov esi, dword [eax] ; VA=0067EA14
c3_at 0xd9f9, 3, call dword [byte esi + 0x30] ; VA=0067EA16
c3_at 0xd9fc, 5, mov ecx, strict dword 0x684398 ; VA=0067EA19
c3_at 0xda01, 5, mov edx, strict dword 0x6815f8 ; VA=0067EA1E
c3_at 0xda06, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EA23
c3_at 0xda08, 2, mov esi, dword [eax] ; VA=0067EA25
c3_at 0xda0a, 3, call dword [byte esi + 0x30] ; VA=0067EA27
c3_at 0xda0d, 5, mov ecx, strict dword 0x684410 ; VA=0067EA2A
c3_at 0xda12, 5, mov edx, strict dword 0x681688 ; VA=0067EA2F
c3_at 0xda17, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EA34
c3_at 0xda19, 2, mov esi, dword [eax] ; VA=0067EA36
c3_at 0xda1b, 3, call dword [byte esi + 0x30] ; VA=0067EA38
c3_at 0xda1e, 5, mov ecx, strict dword 0x685340 ; VA=0067EA3B
c3_at 0xda23, 5, mov edx, strict dword 0x6816e4 ; VA=0067EA40
c3_at 0xda28, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EA45
c3_at 0xda2a, 2, mov esi, dword [eax] ; VA=0067EA47
c3_at 0xda2c, 3, call dword [byte esi + 0x30] ; VA=0067EA49
c3_at 0xda2f, 5, mov ecx, strict dword 0x68537c ; VA=0067EA4C
c3_at 0xda34, 5, mov edx, strict dword 0x681704 ; VA=0067EA51
c3_at 0xda39, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EA56
c3_at 0xda3b, 2, mov esi, dword [eax] ; VA=0067EA58
c3_at 0xda3d, 3, call dword [byte esi + 0x30] ; VA=0067EA5A
c3_at 0xda40, 5, mov ecx, strict dword 0x68538c ; VA=0067EA5D
c3_at 0xda45, 5, mov edx, strict dword 0x68172c ; VA=0067EA62
c3_at 0xda4a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EA67
c3_at 0xda4c, 2, mov esi, dword [eax] ; VA=0067EA69
c3_at 0xda4e, 3, call dword [byte esi + 0x30] ; VA=0067EA6B
c3_at 0xda51, 5, mov ecx, strict dword 0x6853a0 ; VA=0067EA6E
c3_at 0xda56, 5, mov edx, strict dword 0x681754 ; VA=0067EA73
c3_at 0xda5b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EA78
c3_at 0xda5d, 2, mov esi, dword [eax] ; VA=0067EA7A
c3_at 0xda5f, 3, call dword [byte esi + 0x30] ; VA=0067EA7C
c3_at 0xda62, 5, mov ecx, strict dword 0x6853b4 ; VA=0067EA7F
c3_at 0xda67, 5, mov edx, strict dword 0x68177c ; VA=0067EA84
c3_at 0xda6c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EA89
c3_at 0xda6e, 2, mov esi, dword [eax] ; VA=0067EA8B
c3_at 0xda70, 3, call dword [byte esi + 0x30] ; VA=0067EA8D
c3_at 0xda73, 5, mov ecx, strict dword 0x6853e4 ; VA=0067EA90
c3_at 0xda78, 5, mov edx, strict dword 0x6817a8 ; VA=0067EA95
c3_at 0xda7d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EA9A
c3_at 0xda7f, 2, mov esi, dword [eax] ; VA=0067EA9C
c3_at 0xda81, 3, call dword [byte esi + 0x30] ; VA=0067EA9E
c3_at 0xda84, 5, mov ecx, strict dword 0x685404 ; VA=0067EAA1
c3_at 0xda89, 5, mov edx, strict dword 0x6817d0 ; VA=0067EAA6
c3_at 0xda8e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EAAB
c3_at 0xda90, 2, mov esi, dword [eax] ; VA=0067EAAD
c3_at 0xda92, 3, call dword [byte esi + 0x30] ; VA=0067EAAF
c3_at 0xda95, 5, mov ecx, strict dword 0x685428 ; VA=0067EAB2
c3_at 0xda9a, 5, mov edx, strict dword 0x6817fc ; VA=0067EAB7
c3_at 0xda9f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EABC
c3_at 0xdaa1, 2, mov esi, dword [eax] ; VA=0067EABE
c3_at 0xdaa3, 3, call dword [byte esi + 0x30] ; VA=0067EAC0
c3_at 0xdaa6, 5, mov ecx, strict dword 0x6854b8 ; VA=0067EAC3
c3_at 0xdaab, 5, mov edx, strict dword 0x681858 ; VA=0067EAC8
c3_at 0xdab0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EACD
c3_at 0xdab2, 2, mov esi, dword [eax] ; VA=0067EACF
c3_at 0xdab4, 3, call dword [byte esi + 0x30] ; VA=0067EAD1
c3_at 0xdab7, 5, mov ecx, strict dword 0x6854cc ; VA=0067EAD4
c3_at 0xdabc, 5, mov edx, strict dword 0x681890 ; VA=0067EAD9
c3_at 0xdac1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EADE
c3_at 0xdac3, 2, mov esi, dword [eax] ; VA=0067EAE0
c3_at 0xdac5, 3, call dword [byte esi + 0x30] ; VA=0067EAE2
c3_at 0xdac8, 5, mov ecx, strict dword 0x6854dc ; VA=0067EAE5
c3_at 0xdacd, 5, mov edx, strict dword 0x6818cc ; VA=0067EAEA
c3_at 0xdad2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EAEF
c3_at 0xdad4, 2, mov esi, dword [eax] ; VA=0067EAF1
c3_at 0xdad6, 3, call dword [byte esi + 0x30] ; VA=0067EAF3
c3_at 0xdad9, 5, mov ecx, strict dword 0x685504 ; VA=0067EAF6
c3_at 0xdade, 5, mov edx, strict dword 0x6818fc ; VA=0067EAFB
c3_at 0xdae3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EB00
c3_at 0xdae5, 2, mov esi, dword [eax] ; VA=0067EB02
c3_at 0xdae7, 3, call dword [byte esi + 0x30] ; VA=0067EB04
c3_at 0xdaea, 5, mov ecx, strict dword 0x685554 ; VA=0067EB07
c3_at 0xdaef, 5, mov edx, strict dword 0x681940 ; VA=0067EB0C
c3_at 0xdaf4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EB11
c3_at 0xdaf6, 2, mov esi, dword [eax] ; VA=0067EB13
c3_at 0xdaf8, 3, call dword [byte esi + 0x30] ; VA=0067EB15
c3_at 0xdafb, 5, mov ecx, strict dword 0x6855b4 ; VA=0067EB18
c3_at 0xdb00, 5, mov edx, strict dword 0x681984 ; VA=0067EB1D
c3_at 0xdb05, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EB22
c3_at 0xdb07, 2, mov esi, dword [eax] ; VA=0067EB24
c3_at 0xdb09, 3, call dword [byte esi + 0x30] ; VA=0067EB26
c3_at 0xdb0c, 5, mov ecx, strict dword 0x685614 ; VA=0067EB29
c3_at 0xdb11, 5, mov edx, strict dword 0x6819c8 ; VA=0067EB2E
c3_at 0xdb16, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EB33
c3_at 0xdb18, 2, mov esi, dword [eax] ; VA=0067EB35
c3_at 0xdb1a, 3, call dword [byte esi + 0x30] ; VA=0067EB37
c3_at 0xdb1d, 5, mov ecx, strict dword 0x685664 ; VA=0067EB3A
c3_at 0xdb22, 5, mov edx, strict dword 0x681a0c ; VA=0067EB3F
c3_at 0xdb27, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EB44
c3_at 0xdb29, 2, mov esi, dword [eax] ; VA=0067EB46
c3_at 0xdb2b, 3, call dword [byte esi + 0x30] ; VA=0067EB48
c3_at 0xdb2e, 5, mov ecx, strict dword 0x6856ac ; VA=0067EB4B
c3_at 0xdb33, 5, mov edx, strict dword 0x681a4c ; VA=0067EB50
c3_at 0xdb38, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EB55
c3_at 0xdb3a, 2, mov esi, dword [eax] ; VA=0067EB57
c3_at 0xdb3c, 3, call dword [byte esi + 0x30] ; VA=0067EB59
c3_at 0xdb3f, 5, mov ecx, strict dword 0x68570c ; VA=0067EB5C
c3_at 0xdb44, 5, mov edx, strict dword 0x681a98 ; VA=0067EB61
c3_at 0xdb49, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EB66
c3_at 0xdb4b, 2, mov esi, dword [eax] ; VA=0067EB68
c3_at 0xdb4d, 3, call dword [byte esi + 0x30] ; VA=0067EB6A
c3_at 0xdb50, 5, mov ecx, strict dword 0x685760 ; VA=0067EB6D
c3_at 0xdb55, 5, mov edx, strict dword 0x681af0 ; VA=0067EB72
c3_at 0xdb5a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EB77
c3_at 0xdb5c, 2, mov esi, dword [eax] ; VA=0067EB79
c3_at 0xdb5e, 3, call dword [byte esi + 0x30] ; VA=0067EB7B
c3_at 0xdb61, 5, mov ecx, strict dword 0x685794 ; VA=0067EB7E
c3_at 0xdb66, 5, mov edx, strict dword 0x681b44 ; VA=0067EB83
c3_at 0xdb6b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EB88
c3_at 0xdb6d, 2, mov esi, dword [eax] ; VA=0067EB8A
c3_at 0xdb6f, 3, call dword [byte esi + 0x30] ; VA=0067EB8C
c3_at 0xdb72, 5, mov ecx, strict dword 0x6857b8 ; VA=0067EB8F
c3_at 0xdb77, 5, mov edx, strict dword 0x681b70 ; VA=0067EB94
c3_at 0xdb7c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EB99
c3_at 0xdb7e, 2, mov esi, dword [eax] ; VA=0067EB9B
c3_at 0xdb80, 3, call dword [byte esi + 0x30] ; VA=0067EB9D
c3_at 0xdb83, 5, mov ecx, strict dword 0x6857c8 ; VA=0067EBA0
c3_at 0xdb88, 5, mov edx, strict dword 0x681b9c ; VA=0067EBA5
c3_at 0xdb8d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EBAA
c3_at 0xdb8f, 2, mov esi, dword [eax] ; VA=0067EBAC
c3_at 0xdb91, 3, call dword [byte esi + 0x30] ; VA=0067EBAE
c3_at 0xdb94, 5, mov ecx, strict dword 0x6857dc ; VA=0067EBB1
c3_at 0xdb99, 5, mov edx, strict dword 0x681bc8 ; VA=0067EBB6
c3_at 0xdb9e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EBBB
c3_at 0xdba0, 2, mov esi, dword [eax] ; VA=0067EBBD
c3_at 0xdba2, 3, call dword [byte esi + 0x30] ; VA=0067EBBF
c3_at 0xdba5, 5, mov ecx, strict dword 0x6857f8 ; VA=0067EBC2
c3_at 0xdbaa, 5, mov edx, strict dword 0x681c00 ; VA=0067EBC7
c3_at 0xdbaf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EBCC
c3_at 0xdbb1, 2, mov esi, dword [eax] ; VA=0067EBCE
c3_at 0xdbb3, 3, call dword [byte esi + 0x30] ; VA=0067EBD0
c3_at 0xdbb6, 5, mov ecx, strict dword 0x68580c ; VA=0067EBD3
c3_at 0xdbbb, 5, mov edx, strict dword 0x681c38 ; VA=0067EBD8
c3_at 0xdbc0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EBDD
c3_at 0xdbc2, 2, mov esi, dword [eax] ; VA=0067EBDF
c3_at 0xdbc4, 3, call dword [byte esi + 0x30] ; VA=0067EBE1
c3_at 0xdbc7, 5, mov ecx, strict dword 0x685828 ; VA=0067EBE4
c3_at 0xdbcc, 5, mov edx, strict dword 0x681c7c ; VA=0067EBE9
c3_at 0xdbd1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EBEE
c3_at 0xdbd3, 2, mov esi, dword [eax] ; VA=0067EBF0
c3_at 0xdbd5, 3, call dword [byte esi + 0x30] ; VA=0067EBF2
c3_at 0xdbd8, 5, mov ecx, strict dword 0x68583c ; VA=0067EBF5
c3_at 0xdbdd, 5, mov edx, strict dword 0x681cb0 ; VA=0067EBFA
c3_at 0xdbe2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EBFF
c3_at 0xdbe4, 2, mov esi, dword [eax] ; VA=0067EC01
c3_at 0xdbe6, 3, call dword [byte esi + 0x30] ; VA=0067EC03
c3_at 0xdbe9, 5, mov ecx, strict dword 0x685858 ; VA=0067EC06
c3_at 0xdbee, 5, mov edx, strict dword 0x681cec ; VA=0067EC0B
c3_at 0xdbf3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EC10
c3_at 0xdbf5, 2, mov esi, dword [eax] ; VA=0067EC12
c3_at 0xdbf7, 3, call dword [byte esi + 0x30] ; VA=0067EC14
c3_at 0xdbfa, 5, mov ecx, strict dword 0x685874 ; VA=0067EC17
c3_at 0xdbff, 5, mov edx, strict dword 0x681d14 ; VA=0067EC1C
c3_at 0xdc04, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EC21
c3_at 0xdc06, 2, mov esi, dword [eax] ; VA=0067EC23
c3_at 0xdc08, 3, call dword [byte esi + 0x30] ; VA=0067EC25
c3_at 0xdc0b, 5, mov ecx, strict dword 0x6858fc ; VA=0067EC28
c3_at 0xdc10, 5, mov edx, strict dword 0x681d50 ; VA=0067EC2D
c3_at 0xdc15, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EC32
c3_at 0xdc17, 2, mov esi, dword [eax] ; VA=0067EC34
c3_at 0xdc19, 3, call dword [byte esi + 0x30] ; VA=0067EC36
c3_at 0xdc1c, 5, mov ecx, strict dword 0x685924 ; VA=0067EC39
c3_at 0xdc21, 5, mov edx, strict dword 0x681d78 ; VA=0067EC3E
c3_at 0xdc26, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EC43
c3_at 0xdc28, 2, mov esi, dword [eax] ; VA=0067EC45
c3_at 0xdc2a, 3, call dword [byte esi + 0x30] ; VA=0067EC47
c3_at 0xdc2d, 5, mov ecx, strict dword 0x685948 ; VA=0067EC4A
c3_at 0xdc32, 5, mov edx, strict dword 0x681da0 ; VA=0067EC4F
c3_at 0xdc37, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EC54
c3_at 0xdc39, 2, mov esi, dword [eax] ; VA=0067EC56
c3_at 0xdc3b, 3, call dword [byte esi + 0x30] ; VA=0067EC58
c3_at 0xdc3e, 5, mov ecx, strict dword 0x68595c ; VA=0067EC5B
c3_at 0xdc43, 5, mov edx, strict dword 0x681dc4 ; VA=0067EC60
c3_at 0xdc48, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EC65
c3_at 0xdc4a, 2, mov esi, dword [eax] ; VA=0067EC67
c3_at 0xdc4c, 3, call dword [byte esi + 0x30] ; VA=0067EC69
c3_at 0xdc4f, 5, mov ecx, strict dword 0x68599c ; VA=0067EC6C
c3_at 0xdc54, 5, mov edx, strict dword 0x681dfc ; VA=0067EC71
c3_at 0xdc59, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EC76
c3_at 0xdc5b, 2, mov esi, dword [eax] ; VA=0067EC78
c3_at 0xdc5d, 3, call dword [byte esi + 0x30] ; VA=0067EC7A
c3_at 0xdc60, 5, mov ecx, strict dword 0x6859b8 ; VA=0067EC7D
c3_at 0xdc65, 5, mov edx, strict dword 0x681e3c ; VA=0067EC82
c3_at 0xdc6a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EC87
c3_at 0xdc6c, 2, mov esi, dword [eax] ; VA=0067EC89
c3_at 0xdc6e, 3, call dword [byte esi + 0x30] ; VA=0067EC8B
c3_at 0xdc71, 5, mov ecx, strict dword 0x6859d4 ; VA=0067EC8E
c3_at 0xdc76, 5, mov edx, strict dword 0x681e84 ; VA=0067EC93
c3_at 0xdc7b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EC98
c3_at 0xdc7d, 2, mov esi, dword [eax] ; VA=0067EC9A
c3_at 0xdc7f, 3, call dword [byte esi + 0x30] ; VA=0067EC9C
c3_at 0xdc82, 5, mov ecx, strict dword 0x6859f0 ; VA=0067EC9F
c3_at 0xdc87, 5, mov edx, strict dword 0x681ec4 ; VA=0067ECA4
c3_at 0xdc8c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067ECA9
c3_at 0xdc8e, 2, mov esi, dword [eax] ; VA=0067ECAB
c3_at 0xdc90, 3, call dword [byte esi + 0x30] ; VA=0067ECAD
c3_at 0xdc93, 5, mov ecx, strict dword 0x685a0c ; VA=0067ECB0
c3_at 0xdc98, 5, mov edx, strict dword 0x681f10 ; VA=0067ECB5
c3_at 0xdc9d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067ECBA
c3_at 0xdc9f, 2, mov esi, dword [eax] ; VA=0067ECBC
c3_at 0xdca1, 3, call dword [byte esi + 0x30] ; VA=0067ECBE
c3_at 0xdca4, 5, mov ecx, strict dword 0x685a28 ; VA=0067ECC1
c3_at 0xdca9, 5, mov edx, strict dword 0x681f50 ; VA=0067ECC6
c3_at 0xdcae, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067ECCB
c3_at 0xdcb0, 2, mov esi, dword [eax] ; VA=0067ECCD
c3_at 0xdcb2, 3, call dword [byte esi + 0x30] ; VA=0067ECCF
c3_at 0xdcb5, 5, mov ecx, strict dword 0x685a44 ; VA=0067ECD2
c3_at 0xdcba, 5, mov edx, strict dword 0x681f9c ; VA=0067ECD7
c3_at 0xdcbf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067ECDC
c3_at 0xdcc1, 2, mov esi, dword [eax] ; VA=0067ECDE
c3_at 0xdcc3, 3, call dword [byte esi + 0x30] ; VA=0067ECE0
c3_at 0xdcc6, 5, mov ecx, strict dword 0x685a78 ; VA=0067ECE3
c3_at 0xdccb, 5, mov edx, strict dword 0x681fdc ; VA=0067ECE8
c3_at 0xdcd0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067ECED
c3_at 0xdcd2, 2, mov esi, dword [eax] ; VA=0067ECEF
c3_at 0xdcd4, 3, call dword [byte esi + 0x30] ; VA=0067ECF1
c3_at 0xdcd7, 5, mov ecx, strict dword 0x685aac ; VA=0067ECF4
c3_at 0xdcdc, 5, mov edx, strict dword 0x682028 ; VA=0067ECF9
c3_at 0xdce1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067ECFE
c3_at 0xdce3, 2, mov esi, dword [eax] ; VA=0067ED00
c3_at 0xdce5, 3, call dword [byte esi + 0x30] ; VA=0067ED02
c3_at 0xdce8, 5, mov ecx, strict dword 0x685ae0 ; VA=0067ED05
c3_at 0xdced, 5, mov edx, strict dword 0x68206c ; VA=0067ED0A
c3_at 0xdcf2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067ED0F
c3_at 0xdcf4, 2, mov esi, dword [eax] ; VA=0067ED11
c3_at 0xdcf6, 3, call dword [byte esi + 0x30] ; VA=0067ED13
c3_at 0xdcf9, 5, mov ecx, strict dword 0x685b14 ; VA=0067ED16
c3_at 0xdcfe, 5, mov edx, strict dword 0x6820bc ; VA=0067ED1B
c3_at 0xdd03, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067ED20
c3_at 0xdd05, 2, mov esi, dword [eax] ; VA=0067ED22
c3_at 0xdd07, 3, call dword [byte esi + 0x30] ; VA=0067ED24
c3_at 0xdd0a, 5, mov ecx, strict dword 0x685b48 ; VA=0067ED27
c3_at 0xdd0f, 5, mov edx, strict dword 0x682100 ; VA=0067ED2C
c3_at 0xdd14, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067ED31
c3_at 0xdd16, 2, mov esi, dword [eax] ; VA=0067ED33
c3_at 0xdd18, 3, call dword [byte esi + 0x30] ; VA=0067ED35
c3_at 0xdd1b, 5, mov ecx, strict dword 0x685b7c ; VA=0067ED38
c3_at 0xdd20, 5, mov edx, strict dword 0x682150 ; VA=0067ED3D
c3_at 0xdd25, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067ED42
c3_at 0xdd27, 2, mov esi, dword [eax] ; VA=0067ED44
c3_at 0xdd29, 3, call dword [byte esi + 0x30] ; VA=0067ED46
c3_at 0xdd2c, 5, mov ecx, strict dword 0x685b98 ; VA=0067ED49
c3_at 0xdd31, 5, mov edx, strict dword 0x682190 ; VA=0067ED4E
c3_at 0xdd36, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067ED53
c3_at 0xdd38, 2, mov esi, dword [eax] ; VA=0067ED55
c3_at 0xdd3a, 3, call dword [byte esi + 0x30] ; VA=0067ED57
c3_at 0xdd3d, 5, mov ecx, strict dword 0x685bb4 ; VA=0067ED5A
c3_at 0xdd42, 5, mov edx, strict dword 0x6821d4 ; VA=0067ED5F
c3_at 0xdd47, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067ED64
c3_at 0xdd49, 2, mov esi, dword [eax] ; VA=0067ED66
c3_at 0xdd4b, 3, call dword [byte esi + 0x30] ; VA=0067ED68
c3_at 0xdd4e, 5, mov ecx, strict dword 0x685bd0 ; VA=0067ED6B
c3_at 0xdd53, 5, mov edx, strict dword 0x682218 ; VA=0067ED70
c3_at 0xdd58, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067ED75
c3_at 0xdd5a, 2, mov esi, dword [eax] ; VA=0067ED77
c3_at 0xdd5c, 3, call dword [byte esi + 0x30] ; VA=0067ED79
c3_at 0xdd5f, 5, mov ecx, strict dword 0x685be8 ; VA=0067ED7C
c3_at 0xdd64, 5, mov edx, strict dword 0x682250 ; VA=0067ED81
c3_at 0xdd69, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067ED86
c3_at 0xdd6b, 2, mov esi, dword [eax] ; VA=0067ED88
c3_at 0xdd6d, 3, call dword [byte esi + 0x30] ; VA=0067ED8A
c3_at 0xdd70, 5, mov ecx, strict dword 0x685c08 ; VA=0067ED8D
c3_at 0xdd75, 5, mov edx, strict dword 0x6822a4 ; VA=0067ED92
c3_at 0xdd7a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067ED97
c3_at 0xdd7c, 2, mov esi, dword [eax] ; VA=0067ED99
c3_at 0xdd7e, 3, call dword [byte esi + 0x30] ; VA=0067ED9B
c3_at 0xdd81, 5, mov ecx, strict dword 0x685c1c ; VA=0067ED9E
c3_at 0xdd86, 5, mov edx, strict dword 0x6822dc ; VA=0067EDA3
c3_at 0xdd8b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EDA8
c3_at 0xdd8d, 2, mov esi, dword [eax] ; VA=0067EDAA
c3_at 0xdd8f, 3, call dword [byte esi + 0x30] ; VA=0067EDAC
c3_at 0xdd92, 5, mov ecx, strict dword 0x685c38 ; VA=0067EDAF
c3_at 0xdd97, 5, mov edx, strict dword 0x68232c ; VA=0067EDB4
c3_at 0xdd9c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EDB9
c3_at 0xdd9e, 2, mov esi, dword [eax] ; VA=0067EDBB
c3_at 0xdda0, 3, call dword [byte esi + 0x30] ; VA=0067EDBD
c3_at 0xdda3, 5, mov ecx, strict dword 0x685c6c ; VA=0067EDC0
c3_at 0xdda8, 5, mov edx, strict dword 0x682370 ; VA=0067EDC5
c3_at 0xddad, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EDCA
c3_at 0xddaf, 2, mov esi, dword [eax] ; VA=0067EDCC
c3_at 0xddb1, 3, call dword [byte esi + 0x30] ; VA=0067EDCE
c3_at 0xddb4, 5, mov ecx, strict dword 0x685d34 ; VA=0067EDD1
c3_at 0xddb9, 5, mov edx, strict dword 0x6823d4 ; VA=0067EDD6
c3_at 0xddbe, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EDDB
c3_at 0xddc0, 2, mov esi, dword [eax] ; VA=0067EDDD
c3_at 0xddc2, 3, call dword [byte esi + 0x30] ; VA=0067EDDF
c3_at 0xddc5, 5, mov ecx, strict dword 0x685d74 ; VA=0067EDE2
c3_at 0xddca, 5, mov edx, strict dword 0x682438 ; VA=0067EDE7
c3_at 0xddcf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EDEC
c3_at 0xddd1, 2, mov esi, dword [eax] ; VA=0067EDEE
c3_at 0xddd3, 3, call dword [byte esi + 0x30] ; VA=0067EDF0
c3_at 0xddd6, 5, mov ecx, strict dword 0x685dc0 ; VA=0067EDF3
c3_at 0xdddb, 5, mov edx, strict dword 0x682480 ; VA=0067EDF8
c3_at 0xdde0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EDFD
c3_at 0xdde2, 2, mov esi, dword [eax] ; VA=0067EDFF
c3_at 0xdde4, 3, call dword [byte esi + 0x30] ; VA=0067EE01
c3_at 0xdde7, 5, mov ecx, strict dword 0x685e00 ; VA=0067EE04
c3_at 0xddec, 5, mov edx, strict dword 0x6824c8 ; VA=0067EE09
c3_at 0xddf1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EE0E
c3_at 0xddf3, 2, mov esi, dword [eax] ; VA=0067EE10
c3_at 0xddf5, 3, call dword [byte esi + 0x30] ; VA=0067EE12
c3_at 0xddf8, 5, mov ecx, strict dword 0x685e14 ; VA=0067EE15
c3_at 0xddfd, 5, mov edx, strict dword 0x6824ec ; VA=0067EE1A
c3_at 0xde02, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EE1F
c3_at 0xde04, 2, mov esi, dword [eax] ; VA=0067EE21
c3_at 0xde06, 3, call dword [byte esi + 0x30] ; VA=0067EE23
c3_at 0xde09, 5, mov ecx, strict dword 0x685e44 ; VA=0067EE26
c3_at 0xde0e, 5, mov edx, strict dword 0x682528 ; VA=0067EE2B
c3_at 0xde13, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EE30
c3_at 0xde15, 2, mov esi, dword [eax] ; VA=0067EE32
c3_at 0xde17, 3, call dword [byte esi + 0x30] ; VA=0067EE34
c3_at 0xde1a, 5, mov ecx, strict dword 0x685e7c ; VA=0067EE37
c3_at 0xde1f, 5, mov edx, strict dword 0x682570 ; VA=0067EE3C
c3_at 0xde24, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EE41
c3_at 0xde26, 2, mov esi, dword [eax] ; VA=0067EE43
c3_at 0xde28, 3, call dword [byte esi + 0x30] ; VA=0067EE45
c3_at 0xde2b, 5, mov ecx, strict dword 0x685eac ; VA=0067EE48
c3_at 0xde30, 5, mov edx, strict dword 0x6825ac ; VA=0067EE4D
c3_at 0xde35, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EE52
c3_at 0xde37, 2, mov esi, dword [eax] ; VA=0067EE54
c3_at 0xde39, 3, call dword [byte esi + 0x30] ; VA=0067EE56
c3_at 0xde3c, 5, mov ecx, strict dword 0x685ee4 ; VA=0067EE59
c3_at 0xde41, 5, mov edx, strict dword 0x6825f4 ; VA=0067EE5E
c3_at 0xde46, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EE63
c3_at 0xde48, 2, mov esi, dword [eax] ; VA=0067EE65
c3_at 0xde4a, 3, call dword [byte esi + 0x30] ; VA=0067EE67
c3_at 0xde4d, 5, mov ecx, strict dword 0x685f1c ; VA=0067EE6A
c3_at 0xde52, 5, mov edx, strict dword 0x682644 ; VA=0067EE6F
c3_at 0xde57, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EE74
c3_at 0xde59, 2, mov esi, dword [eax] ; VA=0067EE76
c3_at 0xde5b, 3, call dword [byte esi + 0x30] ; VA=0067EE78
c3_at 0xde5e, 5, mov ecx, strict dword 0x685f54 ; VA=0067EE7B
c3_at 0xde63, 5, mov edx, strict dword 0x682690 ; VA=0067EE80
c3_at 0xde68, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EE85
c3_at 0xde6a, 2, mov esi, dword [eax] ; VA=0067EE87
c3_at 0xde6c, 3, call dword [byte esi + 0x30] ; VA=0067EE89
c3_at 0xde6f, 5, mov ecx, strict dword 0x685f8c ; VA=0067EE8C
c3_at 0xde74, 5, mov edx, strict dword 0x6826d8 ; VA=0067EE91
c3_at 0xde79, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EE96
c3_at 0xde7b, 2, mov esi, dword [eax] ; VA=0067EE98
c3_at 0xde7d, 3, call dword [byte esi + 0x30] ; VA=0067EE9A
c3_at 0xde80, 5, mov ecx, strict dword 0x685fc8 ; VA=0067EE9D
c3_at 0xde85, 5, mov edx, strict dword 0x682724 ; VA=0067EEA2
c3_at 0xde8a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EEA7
c3_at 0xde8c, 2, mov esi, dword [eax] ; VA=0067EEA9
c3_at 0xde8e, 3, call dword [byte esi + 0x30] ; VA=0067EEAB
c3_at 0xde91, 5, mov ecx, strict dword 0x686004 ; VA=0067EEAE
c3_at 0xde96, 5, mov edx, strict dword 0x682768 ; VA=0067EEB3
c3_at 0xde9b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EEB8
c3_at 0xde9d, 2, mov esi, dword [eax] ; VA=0067EEBA
c3_at 0xde9f, 3, call dword [byte esi + 0x30] ; VA=0067EEBC
c3_at 0xdea2, 5, mov ecx, strict dword 0x68603c ; VA=0067EEBF
c3_at 0xdea7, 5, mov edx, strict dword 0x6827ac ; VA=0067EEC4
c3_at 0xdeac, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EEC9
c3_at 0xdeae, 2, mov esi, dword [eax] ; VA=0067EECB
c3_at 0xdeb0, 3, call dword [byte esi + 0x30] ; VA=0067EECD
c3_at 0xdeb3, 5, mov ecx, strict dword 0x686074 ; VA=0067EED0
c3_at 0xdeb8, 5, mov edx, strict dword 0x6827f8 ; VA=0067EED5
c3_at 0xdebd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EEDA
c3_at 0xdebf, 2, mov esi, dword [eax] ; VA=0067EEDC
c3_at 0xdec1, 3, call dword [byte esi + 0x30] ; VA=0067EEDE
c3_at 0xdec4, 5, mov ecx, strict dword 0x6860ac ; VA=0067EEE1
c3_at 0xdec9, 5, mov edx, strict dword 0x682840 ; VA=0067EEE6
c3_at 0xdece, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EEEB
c3_at 0xded0, 2, mov esi, dword [eax] ; VA=0067EEED
c3_at 0xded2, 3, call dword [byte esi + 0x30] ; VA=0067EEEF
c3_at 0xded5, 5, mov ecx, strict dword 0x6860ec ; VA=0067EEF2
c3_at 0xdeda, 5, mov edx, strict dword 0x6828a0 ; VA=0067EEF7
c3_at 0xdedf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EEFC
c3_at 0xdee1, 2, mov esi, dword [eax] ; VA=0067EEFE
c3_at 0xdee3, 3, call dword [byte esi + 0x30] ; VA=0067EF00
c3_at 0xdee6, 5, mov ecx, strict dword 0x686128 ; VA=0067EF03
c3_at 0xdeeb, 5, mov edx, strict dword 0x682900 ; VA=0067EF08
c3_at 0xdef0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EF0D
c3_at 0xdef2, 2, mov esi, dword [eax] ; VA=0067EF0F
c3_at 0xdef4, 3, call dword [byte esi + 0x30] ; VA=0067EF11
c3_at 0xdef7, 5, mov ecx, strict dword 0x686158 ; VA=0067EF14
c3_at 0xdefc, 5, mov edx, strict dword 0x68293c ; VA=0067EF19
c3_at 0xdf01, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EF1E
c3_at 0xdf03, 2, mov esi, dword [eax] ; VA=0067EF20
c3_at 0xdf05, 3, call dword [byte esi + 0x30] ; VA=0067EF22
c3_at 0xdf08, 5, mov ecx, strict dword 0x686188 ; VA=0067EF25
c3_at 0xdf0d, 5, mov edx, strict dword 0x68296c ; VA=0067EF2A
c3_at 0xdf12, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EF2F
c3_at 0xdf14, 2, mov esi, dword [eax] ; VA=0067EF31
c3_at 0xdf16, 3, call dword [byte esi + 0x30] ; VA=0067EF33
c3_at 0xdf19, 5, mov ecx, strict dword 0x6861b8 ; VA=0067EF36
c3_at 0xdf1e, 5, mov edx, strict dword 0x6829a4 ; VA=0067EF3B
c3_at 0xdf23, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EF40
c3_at 0xdf25, 2, mov esi, dword [eax] ; VA=0067EF42
c3_at 0xdf27, 3, call dword [byte esi + 0x30] ; VA=0067EF44
c3_at 0xdf2a, 5, mov ecx, strict dword 0x6861fc ; VA=0067EF47
c3_at 0xdf2f, 5, mov edx, strict dword 0x6829d8 ; VA=0067EF4C
c3_at 0xdf34, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EF51
c3_at 0xdf36, 2, mov esi, dword [eax] ; VA=0067EF53
c3_at 0xdf38, 3, call dword [byte esi + 0x30] ; VA=0067EF55
c3_at 0xdf3b, 5, mov ecx, strict dword 0x686240 ; VA=0067EF58
c3_at 0xdf40, 5, mov edx, strict dword 0x682a10 ; VA=0067EF5D
c3_at 0xdf45, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EF62
c3_at 0xdf47, 2, mov esi, dword [eax] ; VA=0067EF64
c3_at 0xdf49, 3, call dword [byte esi + 0x30] ; VA=0067EF66
c3_at 0xdf4c, 5, mov ecx, strict dword 0x686270 ; VA=0067EF69
c3_at 0xdf51, 5, mov edx, strict dword 0x682a44 ; VA=0067EF6E
c3_at 0xdf56, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EF73
c3_at 0xdf58, 2, mov esi, dword [eax] ; VA=0067EF75
c3_at 0xdf5a, 3, call dword [byte esi + 0x30] ; VA=0067EF77
c3_at 0xdf5d, 5, mov ecx, strict dword 0x6862a0 ; VA=0067EF7A
c3_at 0xdf62, 5, mov edx, strict dword 0x682a78 ; VA=0067EF7F
c3_at 0xdf67, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EF84
c3_at 0xdf69, 2, mov esi, dword [eax] ; VA=0067EF86
c3_at 0xdf6b, 3, call dword [byte esi + 0x30] ; VA=0067EF88
c3_at 0xdf6e, 5, mov ecx, strict dword 0x6862d0 ; VA=0067EF8B
c3_at 0xdf73, 5, mov edx, strict dword 0x682ab0 ; VA=0067EF90
c3_at 0xdf78, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EF95
c3_at 0xdf7a, 2, mov esi, dword [eax] ; VA=0067EF97
c3_at 0xdf7c, 3, call dword [byte esi + 0x30] ; VA=0067EF99
c3_at 0xdf7f, 5, mov ecx, strict dword 0x686300 ; VA=0067EF9C
c3_at 0xdf84, 5, mov edx, strict dword 0x682ae0 ; VA=0067EFA1
c3_at 0xdf89, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EFA6
c3_at 0xdf8b, 2, mov esi, dword [eax] ; VA=0067EFA8
c3_at 0xdf8d, 3, call dword [byte esi + 0x30] ; VA=0067EFAA
c3_at 0xdf90, 5, mov ecx, strict dword 0x686330 ; VA=0067EFAD
c3_at 0xdf95, 5, mov edx, strict dword 0x682b10 ; VA=0067EFB2
c3_at 0xdf9a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EFB7
c3_at 0xdf9c, 2, mov esi, dword [eax] ; VA=0067EFB9
c3_at 0xdf9e, 3, call dword [byte esi + 0x30] ; VA=0067EFBB
c3_at 0xdfa1, 5, mov ecx, strict dword 0x686360 ; VA=0067EFBE
c3_at 0xdfa6, 5, mov edx, strict dword 0x682b44 ; VA=0067EFC3
c3_at 0xdfab, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EFC8
c3_at 0xdfad, 2, mov esi, dword [eax] ; VA=0067EFCA
c3_at 0xdfaf, 3, call dword [byte esi + 0x30] ; VA=0067EFCC
c3_at 0xdfb2, 5, mov ecx, strict dword 0x68639c ; VA=0067EFCF
c3_at 0xdfb7, 5, mov edx, strict dword 0x682b74 ; VA=0067EFD4
c3_at 0xdfbc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EFD9
c3_at 0xdfbe, 2, mov esi, dword [eax] ; VA=0067EFDB
c3_at 0xdfc0, 3, call dword [byte esi + 0x30] ; VA=0067EFDD
c3_at 0xdfc3, 5, mov ecx, strict dword 0x6863e4 ; VA=0067EFE0
c3_at 0xdfc8, 5, mov edx, strict dword 0x682bcc ; VA=0067EFE5
c3_at 0xdfcd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EFEA
c3_at 0xdfcf, 2, mov esi, dword [eax] ; VA=0067EFEC
c3_at 0xdfd1, 3, call dword [byte esi + 0x30] ; VA=0067EFEE
c3_at 0xdfd4, 5, mov ecx, strict dword 0x686420 ; VA=0067EFF1
c3_at 0xdfd9, 5, mov edx, strict dword 0x682c2c ; VA=0067EFF6
c3_at 0xdfde, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067EFFB
c3_at 0xdfe0, 2, mov esi, dword [eax] ; VA=0067EFFD
c3_at 0xdfe2, 3, call dword [byte esi + 0x30] ; VA=0067EFFF
c3_at 0xdfe5, 5, mov ecx, strict dword 0x686450 ; VA=0067F002
c3_at 0xdfea, 5, mov edx, strict dword 0x682c68 ; VA=0067F007
c3_at 0xdfef, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F00C
c3_at 0xdff1, 2, mov esi, dword [eax] ; VA=0067F00E
c3_at 0xdff3, 3, call dword [byte esi + 0x30] ; VA=0067F010
c3_at 0xdff6, 5, mov ecx, strict dword 0x686480 ; VA=0067F013
c3_at 0xdffb, 5, mov edx, strict dword 0x682ca4 ; VA=0067F018
c3_at 0xe000, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F01D
c3_at 0xe002, 2, mov esi, dword [eax] ; VA=0067F01F
c3_at 0xe004, 3, call dword [byte esi + 0x30] ; VA=0067F021
c3_at 0xe007, 5, mov ecx, strict dword 0x68649c ; VA=0067F024
c3_at 0xe00c, 5, mov edx, strict dword 0x682cd8 ; VA=0067F029
c3_at 0xe011, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F02E
c3_at 0xe013, 2, mov esi, dword [eax] ; VA=0067F030
c3_at 0xe015, 3, call dword [byte esi + 0x30] ; VA=0067F032
c3_at 0xe018, 5, mov ecx, strict dword 0x6864b0 ; VA=0067F035
c3_at 0xe01d, 5, mov edx, strict dword 0x682d08 ; VA=0067F03A
c3_at 0xe022, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F03F
c3_at 0xe024, 2, mov esi, dword [eax] ; VA=0067F041
c3_at 0xe026, 3, call dword [byte esi + 0x30] ; VA=0067F043
c3_at 0xe029, 5, mov ecx, strict dword 0x6864cc ; VA=0067F046
c3_at 0xe02e, 5, mov edx, strict dword 0x682d40 ; VA=0067F04B
c3_at 0xe033, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F050
c3_at 0xe035, 2, mov esi, dword [eax] ; VA=0067F052
c3_at 0xe037, 3, call dword [byte esi + 0x30] ; VA=0067F054
c3_at 0xe03a, 5, mov ecx, strict dword 0x6864e0 ; VA=0067F057
c3_at 0xe03f, 5, mov edx, strict dword 0x682d70 ; VA=0067F05C
c3_at 0xe044, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F061
c3_at 0xe046, 2, mov esi, dword [eax] ; VA=0067F063
c3_at 0xe048, 3, call dword [byte esi + 0x30] ; VA=0067F065
c3_at 0xe04b, 5, mov ecx, strict dword 0x6864f4 ; VA=0067F068
c3_at 0xe050, 5, mov edx, strict dword 0x682da0 ; VA=0067F06D
c3_at 0xe055, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F072
c3_at 0xe057, 2, mov esi, dword [eax] ; VA=0067F074
c3_at 0xe059, 3, call dword [byte esi + 0x30] ; VA=0067F076
c3_at 0xe05c, 5, mov ecx, strict dword 0x686510 ; VA=0067F079
c3_at 0xe061, 5, mov edx, strict dword 0x682dd4 ; VA=0067F07E
c3_at 0xe066, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F083
c3_at 0xe068, 2, mov esi, dword [eax] ; VA=0067F085
c3_at 0xe06a, 3, call dword [byte esi + 0x30] ; VA=0067F087
c3_at 0xe06d, 5, mov ecx, strict dword 0x686524 ; VA=0067F08A
c3_at 0xe072, 5, mov edx, strict dword 0x682e04 ; VA=0067F08F
c3_at 0xe077, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F094
c3_at 0xe079, 2, mov esi, dword [eax] ; VA=0067F096
c3_at 0xe07b, 3, call dword [byte esi + 0x30] ; VA=0067F098
c3_at 0xe07e, 5, mov ecx, strict dword 0x686540 ; VA=0067F09B
c3_at 0xe083, 5, mov edx, strict dword 0x682e3c ; VA=0067F0A0
c3_at 0xe088, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F0A5
c3_at 0xe08a, 2, mov esi, dword [eax] ; VA=0067F0A7
c3_at 0xe08c, 3, call dword [byte esi + 0x30] ; VA=0067F0A9
c3_at 0xe08f, 5, mov ecx, strict dword 0x686554 ; VA=0067F0AC
c3_at 0xe094, 5, mov edx, strict dword 0x682e70 ; VA=0067F0B1
c3_at 0xe099, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F0B6
c3_at 0xe09b, 2, mov esi, dword [eax] ; VA=0067F0B8
c3_at 0xe09d, 3, call dword [byte esi + 0x30] ; VA=0067F0BA
c3_at 0xe0a0, 5, mov ecx, strict dword 0x686568 ; VA=0067F0BD
c3_at 0xe0a5, 5, mov edx, strict dword 0x682eac ; VA=0067F0C2
c3_at 0xe0aa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F0C7
c3_at 0xe0ac, 2, mov esi, dword [eax] ; VA=0067F0C9
c3_at 0xe0ae, 3, call dword [byte esi + 0x30] ; VA=0067F0CB
c3_at 0xe0b1, 5, mov ecx, strict dword 0x686570 ; VA=0067F0CE
c3_at 0xe0b6, 5, mov edx, strict dword 0x682ee4 ; VA=0067F0D3
c3_at 0xe0bb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F0D8
c3_at 0xe0bd, 2, mov esi, dword [eax] ; VA=0067F0DA
c3_at 0xe0bf, 3, call dword [byte esi + 0x30] ; VA=0067F0DC
c3_at 0xe0c2, 5, mov ecx, strict dword 0x6865a0 ; VA=0067F0DF
c3_at 0xe0c7, 5, mov edx, strict dword 0x682f24 ; VA=0067F0E4
c3_at 0xe0cc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F0E9
c3_at 0xe0ce, 2, mov esi, dword [eax] ; VA=0067F0EB
c3_at 0xe0d0, 3, call dword [byte esi + 0x30] ; VA=0067F0ED
c3_at 0xe0d3, 5, mov ecx, strict dword 0x6865d4 ; VA=0067F0F0
c3_at 0xe0d8, 5, mov edx, strict dword 0x682f68 ; VA=0067F0F5
c3_at 0xe0dd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F0FA
c3_at 0xe0df, 2, mov esi, dword [eax] ; VA=0067F0FC
c3_at 0xe0e1, 3, call dword [byte esi + 0x30] ; VA=0067F0FE
c3_at 0xe0e4, 5, mov ecx, strict dword 0x6865f0 ; VA=0067F101
c3_at 0xe0e9, 5, mov edx, strict dword 0x682fac ; VA=0067F106
c3_at 0xe0ee, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F10B
c3_at 0xe0f0, 2, mov esi, dword [eax] ; VA=0067F10D
c3_at 0xe0f2, 3, call dword [byte esi + 0x30] ; VA=0067F10F
c3_at 0xe0f5, 5, mov ecx, strict dword 0x686610 ; VA=0067F112
c3_at 0xe0fa, 5, mov edx, strict dword 0x682ff4 ; VA=0067F117
c3_at 0xe0ff, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F11C
c3_at 0xe101, 2, mov esi, dword [eax] ; VA=0067F11E
c3_at 0xe103, 3, call dword [byte esi + 0x30] ; VA=0067F120
c3_at 0xe106, 5, mov ecx, strict dword 0x686628 ; VA=0067F123
c3_at 0xe10b, 5, mov edx, strict dword 0x683024 ; VA=0067F128
c3_at 0xe110, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F12D
c3_at 0xe112, 2, mov esi, dword [eax] ; VA=0067F12F
c3_at 0xe114, 3, call dword [byte esi + 0x30] ; VA=0067F131
c3_at 0xe117, 5, mov ecx, strict dword 0x68663c ; VA=0067F134
c3_at 0xe11c, 5, mov edx, strict dword 0x683054 ; VA=0067F139
c3_at 0xe121, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F13E
c3_at 0xe123, 2, mov esi, dword [eax] ; VA=0067F140
c3_at 0xe125, 3, call dword [byte esi + 0x30] ; VA=0067F142
c3_at 0xe128, 5, mov ecx, strict dword 0x68667c ; VA=0067F145
c3_at 0xe12d, 5, mov edx, strict dword 0x683094 ; VA=0067F14A
c3_at 0xe132, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F14F
c3_at 0xe134, 2, mov esi, dword [eax] ; VA=0067F151
c3_at 0xe136, 3, call dword [byte esi + 0x30] ; VA=0067F153
c3_at 0xe139, 5, mov ecx, strict dword 0x686690 ; VA=0067F156
c3_at 0xe13e, 5, mov edx, strict dword 0x6830c8 ; VA=0067F15B
c3_at 0xe143, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F160
c3_at 0xe145, 2, mov esi, dword [eax] ; VA=0067F162
c3_at 0xe147, 3, call dword [byte esi + 0x30] ; VA=0067F164
c3_at 0xe14a, 5, mov ecx, strict dword 0x6866dc ; VA=0067F167
c3_at 0xe14f, 5, mov edx, strict dword 0x683144 ; VA=0067F16C
c3_at 0xe154, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F171
c3_at 0xe156, 2, mov esi, dword [eax] ; VA=0067F173
c3_at 0xe158, 3, call dword [byte esi + 0x30] ; VA=0067F175
c3_at 0xe15b, 5, mov ecx, strict dword 0x6867a4 ; VA=0067F178
c3_at 0xe160, 5, mov edx, strict dword 0x6831cc ; VA=0067F17D
c3_at 0xe165, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F182
c3_at 0xe167, 2, mov esi, dword [eax] ; VA=0067F184
c3_at 0xe169, 3, call dword [byte esi + 0x30] ; VA=0067F186
c3_at 0xe16c, 5, mov ecx, strict dword 0x6867c4 ; VA=0067F189
c3_at 0xe171, 5, mov edx, strict dword 0x683214 ; VA=0067F18E
c3_at 0xe176, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F193
c3_at 0xe178, 2, mov esi, dword [eax] ; VA=0067F195
c3_at 0xe17a, 3, call dword [byte esi + 0x30] ; VA=0067F197
c3_at 0xe17d, 5, mov ecx, strict dword 0x6867e4 ; VA=0067F19A
c3_at 0xe182, 5, mov edx, strict dword 0x68325c ; VA=0067F19F
c3_at 0xe187, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F1A4
c3_at 0xe189, 2, mov esi, dword [eax] ; VA=0067F1A6
c3_at 0xe18b, 3, call dword [byte esi + 0x30] ; VA=0067F1A8
c3_at 0xe18e, 5, mov ecx, strict dword 0x686800 ; VA=0067F1AB
c3_at 0xe193, 5, mov edx, strict dword 0x68329c ; VA=0067F1B0
c3_at 0xe198, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F1B5
c3_at 0xe19a, 2, mov esi, dword [eax] ; VA=0067F1B7
c3_at 0xe19c, 3, call dword [byte esi + 0x30] ; VA=0067F1B9
c3_at 0xe19f, 5, mov ecx, strict dword 0x686828 ; VA=0067F1BC
c3_at 0xe1a4, 5, mov edx, strict dword 0x6832f0 ; VA=0067F1C1
c3_at 0xe1a9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F1C6
c3_at 0xe1ab, 2, mov esi, dword [eax] ; VA=0067F1C8
c3_at 0xe1ad, 3, call dword [byte esi + 0x30] ; VA=0067F1CA
c3_at 0xe1b0, 5, mov ecx, strict dword 0x68687c ; VA=0067F1CD
c3_at 0xe1b5, 5, mov edx, strict dword 0x683344 ; VA=0067F1D2
c3_at 0xe1ba, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F1D7
c3_at 0xe1bc, 2, mov esi, dword [eax] ; VA=0067F1D9
c3_at 0xe1be, 3, call dword [byte esi + 0x30] ; VA=0067F1DB
c3_at 0xe1c1, 5, mov ecx, strict dword 0x68689c ; VA=0067F1DE
c3_at 0xe1c6, 5, mov edx, strict dword 0x683384 ; VA=0067F1E3
c3_at 0xe1cb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F1E8
c3_at 0xe1cd, 2, mov esi, dword [eax] ; VA=0067F1EA
c3_at 0xe1cf, 3, call dword [byte esi + 0x30] ; VA=0067F1EC
c3_at 0xe1d2, 5, mov ecx, strict dword 0x6868b8 ; VA=0067F1EF
c3_at 0xe1d7, 5, mov edx, strict dword 0x6833c0 ; VA=0067F1F4
c3_at 0xe1dc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F1F9
c3_at 0xe1de, 2, mov esi, dword [eax] ; VA=0067F1FB
c3_at 0xe1e0, 3, call dword [byte esi + 0x30] ; VA=0067F1FD
c3_at 0xe1e3, 5, mov ecx, strict dword 0x6868e0 ; VA=0067F200
c3_at 0xe1e8, 5, mov edx, strict dword 0x683410 ; VA=0067F205
c3_at 0xe1ed, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F20A
c3_at 0xe1ef, 2, mov esi, dword [eax] ; VA=0067F20C
c3_at 0xe1f1, 3, call dword [byte esi + 0x30] ; VA=0067F20E
c3_at 0xe1f4, 5, mov ecx, strict dword 0x686930 ; VA=0067F211
c3_at 0xe1f9, 5, mov edx, strict dword 0x683460 ; VA=0067F216
c3_at 0xe1fe, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F21B
c3_at 0xe200, 2, mov esi, dword [eax] ; VA=0067F21D
c3_at 0xe202, 3, call dword [byte esi + 0x30] ; VA=0067F21F
c3_at 0xe205, 5, mov ecx, strict dword 0x686984 ; VA=0067F222
c3_at 0xe20a, 5, mov edx, strict dword 0x6834b4 ; VA=0067F227
c3_at 0xe20f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F22C
c3_at 0xe211, 2, mov esi, dword [eax] ; VA=0067F22E
c3_at 0xe213, 3, call dword [byte esi + 0x30] ; VA=0067F230
c3_at 0xe216, 5, mov ecx, strict dword 0x6869a0 ; VA=0067F233
c3_at 0xe21b, 5, mov edx, strict dword 0x6834f0 ; VA=0067F238
c3_at 0xe220, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F23D
c3_at 0xe222, 2, mov esi, dword [eax] ; VA=0067F23F
c3_at 0xe224, 3, call dword [byte esi + 0x30] ; VA=0067F241
c3_at 0xe227, 5, mov ecx, strict dword 0x6869c8 ; VA=0067F244
c3_at 0xe22c, 5, mov edx, strict dword 0x683548 ; VA=0067F249
c3_at 0xe231, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F24E
c3_at 0xe233, 2, mov esi, dword [eax] ; VA=0067F250
c3_at 0xe235, 3, call dword [byte esi + 0x30] ; VA=0067F252
c3_at 0xe238, 5, mov ecx, strict dword 0x6869e8 ; VA=0067F255
c3_at 0xe23d, 5, mov edx, strict dword 0x683590 ; VA=0067F25A
c3_at 0xe242, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F25F
c3_at 0xe244, 2, mov esi, dword [eax] ; VA=0067F261
c3_at 0xe246, 3, call dword [byte esi + 0x30] ; VA=0067F263
c3_at 0xe249, 5, mov ecx, strict dword 0x686a08 ; VA=0067F266
c3_at 0xe24e, 5, mov edx, strict dword 0x6835d8 ; VA=0067F26B
c3_at 0xe253, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F270
c3_at 0xe255, 2, mov esi, dword [eax] ; VA=0067F272
c3_at 0xe257, 3, call dword [byte esi + 0x30] ; VA=0067F274
c3_at 0xe25a, 5, mov ecx, strict dword 0x686a1c ; VA=0067F277
c3_at 0xe25f, 5, mov edx, strict dword 0x683608 ; VA=0067F27C
c3_at 0xe264, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F281
c3_at 0xe266, 2, mov esi, dword [eax] ; VA=0067F283
c3_at 0xe268, 3, call dword [byte esi + 0x30] ; VA=0067F285
c3_at 0xe26b, 5, mov ecx, strict dword 0x686a3c ; VA=0067F288
c3_at 0xe270, 5, mov edx, strict dword 0x683650 ; VA=0067F28D
c3_at 0xe275, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F292
c3_at 0xe277, 2, mov esi, dword [eax] ; VA=0067F294
c3_at 0xe279, 3, call dword [byte esi + 0x30] ; VA=0067F296
c3_at 0xe27c, 5, mov ecx, strict dword 0x686a58 ; VA=0067F299
c3_at 0xe281, 5, mov edx, strict dword 0x683690 ; VA=0067F29E
c3_at 0xe286, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F2A3
c3_at 0xe288, 2, mov esi, dword [eax] ; VA=0067F2A5
c3_at 0xe28a, 3, call dword [byte esi + 0x30] ; VA=0067F2A7
c3_at 0xe28d, 5, mov ecx, strict dword 0x686a78 ; VA=0067F2AA
c3_at 0xe292, 5, mov edx, strict dword 0x6836d8 ; VA=0067F2AF
c3_at 0xe297, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F2B4
c3_at 0xe299, 2, mov esi, dword [eax] ; VA=0067F2B6
c3_at 0xe29b, 3, call dword [byte esi + 0x30] ; VA=0067F2B8
c3_at 0xe29e, 5, mov ecx, strict dword 0x686a8c ; VA=0067F2BB
c3_at 0xe2a3, 5, mov edx, strict dword 0x683708 ; VA=0067F2C0
c3_at 0xe2a8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F2C5
c3_at 0xe2aa, 2, mov esi, dword [eax] ; VA=0067F2C7
c3_at 0xe2ac, 3, call dword [byte esi + 0x30] ; VA=0067F2C9
c3_at 0xe2af, 5, mov ecx, strict dword 0x686b14 ; VA=0067F2CC
c3_at 0xe2b4, 5, mov edx, strict dword 0x683738 ; VA=0067F2D1
c3_at 0xe2b9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F2D6
c3_at 0xe2bb, 2, mov esi, dword [eax] ; VA=0067F2D8
c3_at 0xe2bd, 3, call dword [byte esi + 0x30] ; VA=0067F2DA
c3_at 0xe2c0, 5, mov ecx, strict dword 0x686b28 ; VA=0067F2DD
c3_at 0xe2c5, 5, mov edx, strict dword 0x683768 ; VA=0067F2E2
c3_at 0xe2ca, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F2E7
c3_at 0xe2cc, 2, mov esi, dword [eax] ; VA=0067F2E9
c3_at 0xe2ce, 3, call dword [byte esi + 0x30] ; VA=0067F2EB
c3_at 0xe2d1, 5, mov ecx, strict dword 0x686b3c ; VA=0067F2EE
c3_at 0xe2d6, 5, mov edx, strict dword 0x683798 ; VA=0067F2F3
c3_at 0xe2db, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F2F8
c3_at 0xe2dd, 2, mov esi, dword [eax] ; VA=0067F2FA
c3_at 0xe2df, 3, call dword [byte esi + 0x30] ; VA=0067F2FC
c3_at 0xe2e2, 5, mov ecx, strict dword 0x686b58 ; VA=0067F2FF
c3_at 0xe2e7, 5, mov edx, strict dword 0x6837dc ; VA=0067F304
c3_at 0xe2ec, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F309
c3_at 0xe2ee, 2, mov esi, dword [eax] ; VA=0067F30B
c3_at 0xe2f0, 3, call dword [byte esi + 0x30] ; VA=0067F30D
c3_at 0xe2f3, 5, mov ecx, strict dword 0x686b74 ; VA=0067F310
c3_at 0xe2f8, 5, mov edx, strict dword 0x683820 ; VA=0067F315
c3_at 0xe2fd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F31A
c3_at 0xe2ff, 2, mov esi, dword [eax] ; VA=0067F31C
c3_at 0xe301, 3, call dword [byte esi + 0x30] ; VA=0067F31E
c3_at 0xe304, 5, mov ecx, strict dword 0x686b88 ; VA=0067F321
c3_at 0xe309, 5, mov edx, strict dword 0x68385c ; VA=0067F326
c3_at 0xe30e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F32B
c3_at 0xe310, 2, mov esi, dword [eax] ; VA=0067F32D
c3_at 0xe312, 3, call dword [byte esi + 0x30] ; VA=0067F32F
c3_at 0xe315, 5, mov ecx, strict dword 0x686b9c ; VA=0067F332
c3_at 0xe31a, 5, mov edx, strict dword 0x683888 ; VA=0067F337
c3_at 0xe31f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F33C
c3_at 0xe321, 2, mov esi, dword [eax] ; VA=0067F33E
c3_at 0xe323, 3, call dword [byte esi + 0x30] ; VA=0067F340
c3_at 0xe326, 5, mov ecx, strict dword 0x686bb0 ; VA=0067F343
c3_at 0xe32b, 5, mov edx, strict dword 0x6838b8 ; VA=0067F348
c3_at 0xe330, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F34D
c3_at 0xe332, 2, mov esi, dword [eax] ; VA=0067F34F
c3_at 0xe334, 3, call dword [byte esi + 0x30] ; VA=0067F351
c3_at 0xe337, 5, mov ecx, strict dword 0x686bcc ; VA=0067F354
c3_at 0xe33c, 5, mov edx, strict dword 0x6838f8 ; VA=0067F359
c3_at 0xe341, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F35E
c3_at 0xe343, 2, mov esi, dword [eax] ; VA=0067F360
c3_at 0xe345, 3, call dword [byte esi + 0x30] ; VA=0067F362
c3_at 0xe348, 5, mov ecx, strict dword 0x686be8 ; VA=0067F365
c3_at 0xe34d, 5, mov edx, strict dword 0x683940 ; VA=0067F36A
c3_at 0xe352, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F36F
c3_at 0xe354, 2, mov esi, dword [eax] ; VA=0067F371
c3_at 0xe356, 3, call dword [byte esi + 0x30] ; VA=0067F373
c3_at 0xe359, 5, mov ecx, strict dword 0x686bfc ; VA=0067F376
c3_at 0xe35e, 5, mov edx, strict dword 0x683980 ; VA=0067F37B
c3_at 0xe363, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F380
c3_at 0xe365, 2, mov esi, dword [eax] ; VA=0067F382
c3_at 0xe367, 3, call dword [byte esi + 0x30] ; VA=0067F384
c3_at 0xe36a, 5, mov ecx, strict dword 0x686c18 ; VA=0067F387
c3_at 0xe36f, 5, mov edx, strict dword 0x6839c4 ; VA=0067F38C
c3_at 0xe374, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F391
c3_at 0xe376, 2, mov esi, dword [eax] ; VA=0067F393
c3_at 0xe378, 3, call dword [byte esi + 0x30] ; VA=0067F395
c3_at 0xe37b, 5, push strict dword 0x9048f0 ; VA=0067F398
c3_at 0xe380, 5, call near 0x51f560 ; VA=0067F39D
c3_at 0xe385, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=0067F3A2
c3_at 0xe387, 5, mov edx, strict dword 0x6839f4 ; VA=0067F3A4
c3_at 0xe38c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F3A9
c3_at 0xe38e, 2, mov esi, dword [eax] ; VA=0067F3AB
c3_at 0xe390, 3, call dword [byte esi + 0x48] ; VA=0067F3AD
c3_at 0xe393, 5, push strict dword 0x9048f4 ; VA=0067F3B0
c3_at 0xe398, 5, call near 0x51f560 ; VA=0067F3B5
c3_at 0xe39d, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=0067F3BA
c3_at 0xe39f, 5, mov edx, strict dword 0x683a08 ; VA=0067F3BC
c3_at 0xe3a4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F3C1
c3_at 0xe3a6, 2, mov esi, dword [eax] ; VA=0067F3C3
c3_at 0xe3a8, 3, call dword [byte esi + 0x48] ; VA=0067F3C5
c3_at 0xe3ab, 3, lea edx, [byte ebp - 8] ; VA=0067F3C8
c3_at 0xe3ae, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067F3CB
c3_at 0xe3b0, 5, call near 0x40c758 ; VA=0067F3CD
c3_at 0xe3b5, 3, mov ecx, dword [byte ebp - 8] ; VA=0067F3D2
c3_at 0xe3b8, 3, lea eax, [byte ebp - 4] ; VA=0067F3D5
c3_at 0xe3bb, 5, mov edx, strict dword 0x683a18 ; VA=0067F3D8
c3_at 0xe3c0, 5, call near 0x40570c ; VA=0067F3DD
c3_at 0xe3c5, 3, mov edx, dword [byte ebp - 4] ; VA=0067F3E2
c3_at 0xe3c8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F3E5
c3_at 0xe3ca, 2, mov ecx, dword [eax] ; VA=0067F3E7
c3_at 0xe3cc, 3, call dword [byte ecx + 0x34] ; VA=0067F3E9
c3_at 0xe3cf, 3, lea edx, [byte ebp - 0x10] ; VA=0067F3EC
c3_at 0xe3d2, 5, mov eax, strict dword 1 ; VA=0067F3EF
c3_at 0xe3d7, 5, call near 0x40c758 ; VA=0067F3F4
c3_at 0xe3dc, 3, mov ecx, dword [byte ebp - 0x10] ; VA=0067F3F9
c3_at 0xe3df, 3, lea eax, [byte ebp - 0xc] ; VA=0067F3FC
c3_at 0xe3e2, 5, mov edx, strict dword 0x683a2c ; VA=0067F3FF
c3_at 0xe3e7, 5, call near 0x40570c ; VA=0067F404
c3_at 0xe3ec, 3, mov edx, dword [byte ebp - 0xc] ; VA=0067F409
c3_at 0xe3ef, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F40C
c3_at 0xe3f1, 2, mov ecx, dword [eax] ; VA=0067F40E
c3_at 0xe3f3, 3, call dword [byte ecx + 0x34] ; VA=0067F410
c3_at 0xe3f6, 3, lea edx, [byte ebp - 0x18] ; VA=0067F413
c3_at 0xe3f9, 5, mov eax, strict dword 2 ; VA=0067F416
c3_at 0xe3fe, 5, call near 0x40c758 ; VA=0067F41B
c3_at 0xe403, 3, mov ecx, dword [byte ebp - 0x18] ; VA=0067F420
c3_at 0xe406, 3, lea eax, [byte ebp - 0x14] ; VA=0067F423
c3_at 0xe409, 5, mov edx, strict dword 0x683a40 ; VA=0067F426
c3_at 0xe40e, 5, call near 0x40570c ; VA=0067F42B
c3_at 0xe413, 3, mov edx, dword [byte ebp - 0x14] ; VA=0067F430
c3_at 0xe416, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F433
c3_at 0xe418, 2, mov ecx, dword [eax] ; VA=0067F435
c3_at 0xe41a, 3, call dword [byte ecx + 0x34] ; VA=0067F437
c3_at 0xe41d, 3, lea edx, [byte ebp - 0x20] ; VA=0067F43A
c3_at 0xe420, 5, mov eax, strict dword 3 ; VA=0067F43D
c3_at 0xe425, 5, call near 0x40c758 ; VA=0067F442
c3_at 0xe42a, 3, mov ecx, dword [byte ebp - 0x20] ; VA=0067F447
c3_at 0xe42d, 3, lea eax, [byte ebp - 0x1c] ; VA=0067F44A
c3_at 0xe430, 5, mov edx, strict dword 0x683a58 ; VA=0067F44D
c3_at 0xe435, 5, call near 0x40570c ; VA=0067F452
c3_at 0xe43a, 3, mov edx, dword [byte ebp - 0x1c] ; VA=0067F457
c3_at 0xe43d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F45A
c3_at 0xe43f, 2, mov ecx, dword [eax] ; VA=0067F45C
c3_at 0xe441, 3, call dword [byte ecx + 0x34] ; VA=0067F45E
c3_at 0xe444, 3, lea edx, [byte ebp - 0x28] ; VA=0067F461
c3_at 0xe447, 5, mov eax, strict dword 4 ; VA=0067F464
c3_at 0xe44c, 5, call near 0x40c758 ; VA=0067F469
c3_at 0xe451, 3, mov ecx, dword [byte ebp - 0x28] ; VA=0067F46E
c3_at 0xe454, 3, lea eax, [byte ebp - 0x24] ; VA=0067F471
c3_at 0xe457, 5, mov edx, strict dword 0x683a70 ; VA=0067F474
c3_at 0xe45c, 5, call near 0x40570c ; VA=0067F479
c3_at 0xe461, 3, mov edx, dword [byte ebp - 0x24] ; VA=0067F47E
c3_at 0xe464, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F481
c3_at 0xe466, 2, mov ecx, dword [eax] ; VA=0067F483
c3_at 0xe468, 3, call dword [byte ecx + 0x34] ; VA=0067F485
c3_at 0xe46b, 3, lea edx, [byte ebp - 0x30] ; VA=0067F488
c3_at 0xe46e, 5, mov eax, strict dword 5 ; VA=0067F48B
c3_at 0xe473, 5, call near 0x40c758 ; VA=0067F490
c3_at 0xe478, 3, mov ecx, dword [byte ebp - 0x30] ; VA=0067F495
c3_at 0xe47b, 3, lea eax, [byte ebp - 0x2c] ; VA=0067F498
c3_at 0xe47e, 5, mov edx, strict dword 0x683a88 ; VA=0067F49B
c3_at 0xe483, 5, call near 0x40570c ; VA=0067F4A0
c3_at 0xe488, 3, mov edx, dword [byte ebp - 0x2c] ; VA=0067F4A5
c3_at 0xe48b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F4A8
c3_at 0xe48d, 2, mov ecx, dword [eax] ; VA=0067F4AA
c3_at 0xe48f, 3, call dword [byte ecx + 0x34] ; VA=0067F4AC
c3_at 0xe492, 3, lea edx, [byte ebp - 0x38] ; VA=0067F4AF
c3_at 0xe495, 5, mov eax, strict dword 6 ; VA=0067F4B2
c3_at 0xe49a, 5, call near 0x40c758 ; VA=0067F4B7
c3_at 0xe49f, 3, mov ecx, dword [byte ebp - 0x38] ; VA=0067F4BC
c3_at 0xe4a2, 3, lea eax, [byte ebp - 0x34] ; VA=0067F4BF
c3_at 0xe4a5, 5, mov edx, strict dword 0x683a9c ; VA=0067F4C2
c3_at 0xe4aa, 5, call near 0x40570c ; VA=0067F4C7
c3_at 0xe4af, 3, mov edx, dword [byte ebp - 0x34] ; VA=0067F4CC
c3_at 0xe4b2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F4CF
c3_at 0xe4b4, 2, mov ecx, dword [eax] ; VA=0067F4D1
c3_at 0xe4b6, 3, call dword [byte ecx + 0x34] ; VA=0067F4D3
c3_at 0xe4b9, 3, lea edx, [byte ebp - 0x40] ; VA=0067F4D6
c3_at 0xe4bc, 5, mov eax, strict dword 7 ; VA=0067F4D9
c3_at 0xe4c1, 5, call near 0x40c758 ; VA=0067F4DE
c3_at 0xe4c6, 3, mov ecx, dword [byte ebp - 0x40] ; VA=0067F4E3
c3_at 0xe4c9, 3, lea eax, [byte ebp - 0x3c] ; VA=0067F4E6
c3_at 0xe4cc, 5, mov edx, strict dword 0x683ab0 ; VA=0067F4E9
c3_at 0xe4d1, 5, call near 0x40570c ; VA=0067F4EE
c3_at 0xe4d6, 3, mov edx, dword [byte ebp - 0x3c] ; VA=0067F4F3
c3_at 0xe4d9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F4F6
c3_at 0xe4db, 2, mov ecx, dword [eax] ; VA=0067F4F8
c3_at 0xe4dd, 3, call dword [byte ecx + 0x34] ; VA=0067F4FA
c3_at 0xe4e0, 3, lea edx, [byte ebp - 0x48] ; VA=0067F4FD
c3_at 0xe4e3, 5, mov eax, strict dword 8 ; VA=0067F500
c3_at 0xe4e8, 5, call near 0x40c758 ; VA=0067F505
c3_at 0xe4ed, 3, mov ecx, dword [byte ebp - 0x48] ; VA=0067F50A
c3_at 0xe4f0, 3, lea eax, [byte ebp - 0x44] ; VA=0067F50D
c3_at 0xe4f3, 5, mov edx, strict dword 0x683ac8 ; VA=0067F510
c3_at 0xe4f8, 5, call near 0x40570c ; VA=0067F515
c3_at 0xe4fd, 3, mov edx, dword [byte ebp - 0x44] ; VA=0067F51A
c3_at 0xe500, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F51D
c3_at 0xe502, 2, mov ecx, dword [eax] ; VA=0067F51F
c3_at 0xe504, 3, call dword [byte ecx + 0x34] ; VA=0067F521
c3_at 0xe507, 3, lea edx, [byte ebp - 0x50] ; VA=0067F524
c3_at 0xe50a, 5, mov eax, strict dword 9 ; VA=0067F527
c3_at 0xe50f, 5, call near 0x40c758 ; VA=0067F52C
c3_at 0xe514, 3, mov ecx, dword [byte ebp - 0x50] ; VA=0067F531
c3_at 0xe517, 3, lea eax, [byte ebp - 0x4c] ; VA=0067F534
c3_at 0xe51a, 5, mov edx, strict dword 0x683ae0 ; VA=0067F537
c3_at 0xe51f, 5, call near 0x40570c ; VA=0067F53C
c3_at 0xe524, 3, mov edx, dword [byte ebp - 0x4c] ; VA=0067F541
c3_at 0xe527, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F544
c3_at 0xe529, 2, mov ecx, dword [eax] ; VA=0067F546
c3_at 0xe52b, 3, call dword [byte ecx + 0x34] ; VA=0067F548
c3_at 0xe52e, 3, lea edx, [byte ebp - 0x58] ; VA=0067F54B
c3_at 0xe531, 5, mov eax, strict dword 0xa ; VA=0067F54E
c3_at 0xe536, 5, call near 0x40c758 ; VA=0067F553
c3_at 0xe53b, 3, mov ecx, dword [byte ebp - 0x58] ; VA=0067F558
c3_at 0xe53e, 3, lea eax, [byte ebp - 0x54] ; VA=0067F55B
c3_at 0xe541, 5, mov edx, strict dword 0x683afc ; VA=0067F55E
c3_at 0xe546, 5, call near 0x40570c ; VA=0067F563
c3_at 0xe54b, 3, mov edx, dword [byte ebp - 0x54] ; VA=0067F568
c3_at 0xe54e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F56B
c3_at 0xe550, 2, mov ecx, dword [eax] ; VA=0067F56D
c3_at 0xe552, 3, call dword [byte ecx + 0x34] ; VA=0067F56F
c3_at 0xe555, 3, lea edx, [byte ebp - 0x60] ; VA=0067F572
c3_at 0xe558, 5, mov eax, strict dword 0xb ; VA=0067F575
c3_at 0xe55d, 5, call near 0x40c758 ; VA=0067F57A
c3_at 0xe562, 3, mov ecx, dword [byte ebp - 0x60] ; VA=0067F57F
c3_at 0xe565, 3, lea eax, [byte ebp - 0x5c] ; VA=0067F582
c3_at 0xe568, 5, mov edx, strict dword 0x683b14 ; VA=0067F585
c3_at 0xe56d, 5, call near 0x40570c ; VA=0067F58A
c3_at 0xe572, 3, mov edx, dword [byte ebp - 0x5c] ; VA=0067F58F
c3_at 0xe575, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F592
c3_at 0xe577, 2, mov ecx, dword [eax] ; VA=0067F594
c3_at 0xe579, 3, call dword [byte ecx + 0x34] ; VA=0067F596
c3_at 0xe57c, 3, lea edx, [byte ebp - 0x68] ; VA=0067F599
c3_at 0xe57f, 5, mov eax, strict dword 0xc ; VA=0067F59C
c3_at 0xe584, 5, call near 0x40c758 ; VA=0067F5A1
c3_at 0xe589, 3, mov ecx, dword [byte ebp - 0x68] ; VA=0067F5A6
c3_at 0xe58c, 3, lea eax, [byte ebp - 0x64] ; VA=0067F5A9
c3_at 0xe58f, 5, mov edx, strict dword 0x683b30 ; VA=0067F5AC
c3_at 0xe594, 5, call near 0x40570c ; VA=0067F5B1
c3_at 0xe599, 3, mov edx, dword [byte ebp - 0x64] ; VA=0067F5B6
c3_at 0xe59c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F5B9
c3_at 0xe59e, 2, mov ecx, dword [eax] ; VA=0067F5BB
c3_at 0xe5a0, 3, call dword [byte ecx + 0x34] ; VA=0067F5BD
c3_at 0xe5a3, 3, lea edx, [byte ebp - 0x70] ; VA=0067F5C0
c3_at 0xe5a6, 5, mov eax, strict dword 0xd ; VA=0067F5C3
c3_at 0xe5ab, 5, call near 0x40c758 ; VA=0067F5C8
c3_at 0xe5b0, 3, mov ecx, dword [byte ebp - 0x70] ; VA=0067F5CD
c3_at 0xe5b3, 3, lea eax, [byte ebp - 0x6c] ; VA=0067F5D0
c3_at 0xe5b6, 5, mov edx, strict dword 0x683b50 ; VA=0067F5D3
c3_at 0xe5bb, 5, call near 0x40570c ; VA=0067F5D8
c3_at 0xe5c0, 3, mov edx, dword [byte ebp - 0x6c] ; VA=0067F5DD
c3_at 0xe5c3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F5E0
c3_at 0xe5c5, 2, mov ecx, dword [eax] ; VA=0067F5E2
c3_at 0xe5c7, 3, call dword [byte ecx + 0x34] ; VA=0067F5E4
c3_at 0xe5ca, 3, lea edx, [byte ebp - 0x78] ; VA=0067F5E7
c3_at 0xe5cd, 5, mov eax, strict dword 0xe ; VA=0067F5EA
c3_at 0xe5d2, 5, call near 0x40c758 ; VA=0067F5EF
c3_at 0xe5d7, 3, mov ecx, dword [byte ebp - 0x78] ; VA=0067F5F4
c3_at 0xe5da, 3, lea eax, [byte ebp - 0x74] ; VA=0067F5F7
c3_at 0xe5dd, 5, mov edx, strict dword 0x683b70 ; VA=0067F5FA
c3_at 0xe5e2, 5, call near 0x40570c ; VA=0067F5FF
c3_at 0xe5e7, 3, mov edx, dword [byte ebp - 0x74] ; VA=0067F604
c3_at 0xe5ea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F607
c3_at 0xe5ec, 2, mov ecx, dword [eax] ; VA=0067F609
c3_at 0xe5ee, 3, call dword [byte ecx + 0x34] ; VA=0067F60B
c3_at 0xe5f1, 3, lea edx, [byte ebp - 0x80] ; VA=0067F60E
c3_at 0xe5f4, 5, mov eax, strict dword 0xf ; VA=0067F611
c3_at 0xe5f9, 5, call near 0x40c758 ; VA=0067F616
c3_at 0xe5fe, 3, mov ecx, dword [byte ebp - 0x80] ; VA=0067F61B
c3_at 0xe601, 3, lea eax, [byte ebp - 0x7c] ; VA=0067F61E
c3_at 0xe604, 5, mov edx, strict dword 0x683b8c ; VA=0067F621
c3_at 0xe609, 5, call near 0x40570c ; VA=0067F626
c3_at 0xe60e, 3, mov edx, dword [byte ebp - 0x7c] ; VA=0067F62B
c3_at 0xe611, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F62E
c3_at 0xe613, 2, mov ecx, dword [eax] ; VA=0067F630
c3_at 0xe615, 3, call dword [byte ecx + 0x34] ; VA=0067F632
c3_at 0xe618, 6, lea edx, [dword ebp - 0x88] ; VA=0067F635
c3_at 0xe61e, 5, mov eax, strict dword 0x10 ; VA=0067F63B
c3_at 0xe623, 5, call near 0x40c758 ; VA=0067F640
c3_at 0xe628, 6, mov ecx, dword [dword ebp - 0x88] ; VA=0067F645
c3_at 0xe62e, 6, lea eax, [dword ebp - 0x84] ; VA=0067F64B
c3_at 0xe634, 5, mov edx, strict dword 0x683bb0 ; VA=0067F651
c3_at 0xe639, 5, call near 0x40570c ; VA=0067F656
c3_at 0xe63e, 6, mov edx, dword [dword ebp - 0x84] ; VA=0067F65B
c3_at 0xe644, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F661
c3_at 0xe646, 2, mov ecx, dword [eax] ; VA=0067F663
c3_at 0xe648, 3, call dword [byte ecx + 0x34] ; VA=0067F665
c3_at 0xe64b, 6, lea edx, [dword ebp - 0x90] ; VA=0067F668
c3_at 0xe651, 5, mov eax, strict dword 0x11 ; VA=0067F66E
c3_at 0xe656, 5, call near 0x40c758 ; VA=0067F673
c3_at 0xe65b, 6, mov ecx, dword [dword ebp - 0x90] ; VA=0067F678
c3_at 0xe661, 6, lea eax, [dword ebp - 0x8c] ; VA=0067F67E
c3_at 0xe667, 5, mov edx, strict dword 0x683bd4 ; VA=0067F684
c3_at 0xe66c, 5, call near 0x40570c ; VA=0067F689
c3_at 0xe671, 6, mov edx, dword [dword ebp - 0x8c] ; VA=0067F68E
c3_at 0xe677, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F694
c3_at 0xe679, 2, mov ecx, dword [eax] ; VA=0067F696
c3_at 0xe67b, 3, call dword [byte ecx + 0x34] ; VA=0067F698
c3_at 0xe67e, 6, lea edx, [dword ebp - 0x98] ; VA=0067F69B
c3_at 0xe684, 5, mov eax, strict dword 0x12 ; VA=0067F6A1
c3_at 0xe689, 5, call near 0x40c758 ; VA=0067F6A6
c3_at 0xe68e, 6, mov ecx, dword [dword ebp - 0x98] ; VA=0067F6AB
c3_at 0xe694, 6, lea eax, [dword ebp - 0x94] ; VA=0067F6B1
c3_at 0xe69a, 5, mov edx, strict dword 0x683bf8 ; VA=0067F6B7
c3_at 0xe69f, 5, call near 0x40570c ; VA=0067F6BC
c3_at 0xe6a4, 6, mov edx, dword [dword ebp - 0x94] ; VA=0067F6C1
c3_at 0xe6aa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F6C7
c3_at 0xe6ac, 2, mov ecx, dword [eax] ; VA=0067F6C9
c3_at 0xe6ae, 3, call dword [byte ecx + 0x34] ; VA=0067F6CB
c3_at 0xe6b1, 6, lea edx, [dword ebp - 0xa0] ; VA=0067F6CE
c3_at 0xe6b7, 5, mov eax, strict dword 0x13 ; VA=0067F6D4
c3_at 0xe6bc, 5, call near 0x40c758 ; VA=0067F6D9
c3_at 0xe6c1, 6, mov ecx, dword [dword ebp - 0xa0] ; VA=0067F6DE
c3_at 0xe6c7, 6, lea eax, [dword ebp - 0x9c] ; VA=0067F6E4
c3_at 0xe6cd, 5, mov edx, strict dword 0x683c1c ; VA=0067F6EA
c3_at 0xe6d2, 5, call near 0x40570c ; VA=0067F6EF
c3_at 0xe6d7, 6, mov edx, dword [dword ebp - 0x9c] ; VA=0067F6F4
c3_at 0xe6dd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F6FA
c3_at 0xe6df, 2, mov ecx, dword [eax] ; VA=0067F6FC
c3_at 0xe6e1, 3, call dword [byte ecx + 0x34] ; VA=0067F6FE
c3_at 0xe6e4, 6, lea edx, [dword ebp - 0xa8] ; VA=0067F701
c3_at 0xe6ea, 5, mov eax, strict dword 0x14 ; VA=0067F707
c3_at 0xe6ef, 5, call near 0x40c758 ; VA=0067F70C
c3_at 0xe6f4, 6, mov ecx, dword [dword ebp - 0xa8] ; VA=0067F711
c3_at 0xe6fa, 6, lea eax, [dword ebp - 0xa4] ; VA=0067F717
c3_at 0xe700, 5, mov edx, strict dword 0x683c40 ; VA=0067F71D
c3_at 0xe705, 5, call near 0x40570c ; VA=0067F722
c3_at 0xe70a, 6, mov edx, dword [dword ebp - 0xa4] ; VA=0067F727
c3_at 0xe710, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F72D
c3_at 0xe712, 2, mov ecx, dword [eax] ; VA=0067F72F
c3_at 0xe714, 3, call dword [byte ecx + 0x34] ; VA=0067F731
c3_at 0xe717, 6, lea edx, [dword ebp - 0xb0] ; VA=0067F734
c3_at 0xe71d, 5, mov eax, strict dword 0x15 ; VA=0067F73A
c3_at 0xe722, 5, call near 0x40c758 ; VA=0067F73F
c3_at 0xe727, 6, mov ecx, dword [dword ebp - 0xb0] ; VA=0067F744
c3_at 0xe72d, 6, lea eax, [dword ebp - 0xac] ; VA=0067F74A
c3_at 0xe733, 5, mov edx, strict dword 0x683c64 ; VA=0067F750
c3_at 0xe738, 5, call near 0x40570c ; VA=0067F755
c3_at 0xe73d, 6, mov edx, dword [dword ebp - 0xac] ; VA=0067F75A
c3_at 0xe743, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F760
c3_at 0xe745, 2, mov ecx, dword [eax] ; VA=0067F762
c3_at 0xe747, 3, call dword [byte ecx + 0x34] ; VA=0067F764
c3_at 0xe74a, 6, lea edx, [dword ebp - 0xb8] ; VA=0067F767
c3_at 0xe750, 5, mov eax, strict dword 0x16 ; VA=0067F76D
c3_at 0xe755, 5, call near 0x40c758 ; VA=0067F772
c3_at 0xe75a, 6, mov ecx, dword [dword ebp - 0xb8] ; VA=0067F777
c3_at 0xe760, 6, lea eax, [dword ebp - 0xb4] ; VA=0067F77D
c3_at 0xe766, 5, mov edx, strict dword 0x683c88 ; VA=0067F783
c3_at 0xe76b, 5, call near 0x40570c ; VA=0067F788
c3_at 0xe770, 6, mov edx, dword [dword ebp - 0xb4] ; VA=0067F78D
c3_at 0xe776, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F793
c3_at 0xe778, 2, mov ecx, dword [eax] ; VA=0067F795
c3_at 0xe77a, 3, call dword [byte ecx + 0x34] ; VA=0067F797
c3_at 0xe77d, 6, lea edx, [dword ebp - 0xc0] ; VA=0067F79A
c3_at 0xe783, 5, mov eax, strict dword 0x17 ; VA=0067F7A0
c3_at 0xe788, 5, call near 0x40c758 ; VA=0067F7A5
c3_at 0xe78d, 6, mov ecx, dword [dword ebp - 0xc0] ; VA=0067F7AA
c3_at 0xe793, 6, lea eax, [dword ebp - 0xbc] ; VA=0067F7B0
c3_at 0xe799, 5, mov edx, strict dword 0x683ca8 ; VA=0067F7B6
c3_at 0xe79e, 5, call near 0x40570c ; VA=0067F7BB
c3_at 0xe7a3, 6, mov edx, dword [dword ebp - 0xbc] ; VA=0067F7C0
c3_at 0xe7a9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F7C6
c3_at 0xe7ab, 2, mov ecx, dword [eax] ; VA=0067F7C8
c3_at 0xe7ad, 3, call dword [byte ecx + 0x34] ; VA=0067F7CA
c3_at 0xe7b0, 6, lea edx, [dword ebp - 0xc8] ; VA=0067F7CD
c3_at 0xe7b6, 5, mov eax, strict dword 0x18 ; VA=0067F7D3
c3_at 0xe7bb, 5, call near 0x40c758 ; VA=0067F7D8
c3_at 0xe7c0, 6, mov ecx, dword [dword ebp - 0xc8] ; VA=0067F7DD
c3_at 0xe7c6, 6, lea eax, [dword ebp - 0xc4] ; VA=0067F7E3
c3_at 0xe7cc, 5, mov edx, strict dword 0x683cc4 ; VA=0067F7E9
c3_at 0xe7d1, 5, call near 0x40570c ; VA=0067F7EE
c3_at 0xe7d6, 6, mov edx, dword [dword ebp - 0xc4] ; VA=0067F7F3
c3_at 0xe7dc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F7F9
c3_at 0xe7de, 2, mov ecx, dword [eax] ; VA=0067F7FB
c3_at 0xe7e0, 3, call dword [byte ecx + 0x34] ; VA=0067F7FD
c3_at 0xe7e3, 6, lea edx, [dword ebp - 0xd0] ; VA=0067F800
c3_at 0xe7e9, 5, mov eax, strict dword 0x19 ; VA=0067F806
c3_at 0xe7ee, 5, call near 0x40c758 ; VA=0067F80B
c3_at 0xe7f3, 6, mov ecx, dword [dword ebp - 0xd0] ; VA=0067F810
c3_at 0xe7f9, 6, lea eax, [dword ebp - 0xcc] ; VA=0067F816
c3_at 0xe7ff, 5, mov edx, strict dword 0x683ce8 ; VA=0067F81C
c3_at 0xe804, 5, call near 0x40570c ; VA=0067F821
c3_at 0xe809, 6, mov edx, dword [dword ebp - 0xcc] ; VA=0067F826
c3_at 0xe80f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F82C
c3_at 0xe811, 2, mov ecx, dword [eax] ; VA=0067F82E
c3_at 0xe813, 3, call dword [byte ecx + 0x34] ; VA=0067F830
c3_at 0xe816, 6, lea edx, [dword ebp - 0xd8] ; VA=0067F833
c3_at 0xe81c, 5, mov eax, strict dword 0x1a ; VA=0067F839
c3_at 0xe821, 5, call near 0x40c758 ; VA=0067F83E
c3_at 0xe826, 6, mov ecx, dword [dword ebp - 0xd8] ; VA=0067F843
c3_at 0xe82c, 6, lea eax, [dword ebp - 0xd4] ; VA=0067F849
c3_at 0xe832, 5, mov edx, strict dword 0x683d08 ; VA=0067F84F
c3_at 0xe837, 5, call near 0x40570c ; VA=0067F854
c3_at 0xe83c, 6, mov edx, dword [dword ebp - 0xd4] ; VA=0067F859
c3_at 0xe842, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F85F
c3_at 0xe844, 2, mov ecx, dword [eax] ; VA=0067F861
c3_at 0xe846, 3, call dword [byte ecx + 0x34] ; VA=0067F863
c3_at 0xe849, 6, lea edx, [dword ebp - 0xe0] ; VA=0067F866
c3_at 0xe84f, 5, mov eax, strict dword 0x1d ; VA=0067F86C
c3_at 0xe854, 5, call near 0x40c758 ; VA=0067F871
c3_at 0xe859, 6, mov ecx, dword [dword ebp - 0xe0] ; VA=0067F876
c3_at 0xe85f, 6, lea eax, [dword ebp - 0xdc] ; VA=0067F87C
c3_at 0xe865, 5, mov edx, strict dword 0x683d28 ; VA=0067F882
c3_at 0xe86a, 5, call near 0x40570c ; VA=0067F887
c3_at 0xe86f, 6, mov edx, dword [dword ebp - 0xdc] ; VA=0067F88C
c3_at 0xe875, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F892
c3_at 0xe877, 2, mov ecx, dword [eax] ; VA=0067F894
c3_at 0xe879, 3, call dword [byte ecx + 0x34] ; VA=0067F896
c3_at 0xe87c, 6, lea edx, [dword ebp - 0xe8] ; VA=0067F899
c3_at 0xe882, 5, mov eax, strict dword 0x1b ; VA=0067F89F
c3_at 0xe887, 5, call near 0x40c758 ; VA=0067F8A4
c3_at 0xe88c, 6, mov ecx, dword [dword ebp - 0xe8] ; VA=0067F8A9
c3_at 0xe892, 6, lea eax, [dword ebp - 0xe4] ; VA=0067F8AF
c3_at 0xe898, 5, mov edx, strict dword 0x683d48 ; VA=0067F8B5
c3_at 0xe89d, 5, call near 0x40570c ; VA=0067F8BA
c3_at 0xe8a2, 6, mov edx, dword [dword ebp - 0xe4] ; VA=0067F8BF
c3_at 0xe8a8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F8C5
c3_at 0xe8aa, 2, mov ecx, dword [eax] ; VA=0067F8C7
c3_at 0xe8ac, 3, call dword [byte ecx + 0x34] ; VA=0067F8C9
c3_at 0xe8af, 6, lea edx, [dword ebp - 0xf0] ; VA=0067F8CC
c3_at 0xe8b5, 5, mov eax, strict dword 0x1c ; VA=0067F8D2
c3_at 0xe8ba, 5, call near 0x40c758 ; VA=0067F8D7
c3_at 0xe8bf, 6, mov ecx, dword [dword ebp - 0xf0] ; VA=0067F8DC
c3_at 0xe8c5, 6, lea eax, [dword ebp - 0xec] ; VA=0067F8E2
c3_at 0xe8cb, 5, mov edx, strict dword 0x683d68 ; VA=0067F8E8
c3_at 0xe8d0, 5, call near 0x40570c ; VA=0067F8ED
c3_at 0xe8d5, 6, mov edx, dword [dword ebp - 0xec] ; VA=0067F8F2
c3_at 0xe8db, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F8F8
c3_at 0xe8dd, 2, mov ecx, dword [eax] ; VA=0067F8FA
c3_at 0xe8df, 3, call dword [byte ecx + 0x34] ; VA=0067F8FC
c3_at 0xe8e2, 6, lea edx, [dword ebp - 0xf8] ; VA=0067F8FF
c3_at 0xe8e8, 5, mov eax, strict dword 0x1f ; VA=0067F905
c3_at 0xe8ed, 5, call near 0x40c758 ; VA=0067F90A
c3_at 0xe8f2, 6, mov ecx, dword [dword ebp - 0xf8] ; VA=0067F90F
c3_at 0xe8f8, 6, lea eax, [dword ebp - 0xf4] ; VA=0067F915
c3_at 0xe8fe, 5, mov edx, strict dword 0x683d88 ; VA=0067F91B
c3_at 0xe903, 5, call near 0x40570c ; VA=0067F920
c3_at 0xe908, 6, mov edx, dword [dword ebp - 0xf4] ; VA=0067F925
c3_at 0xe90e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F92B
c3_at 0xe910, 2, mov ecx, dword [eax] ; VA=0067F92D
c3_at 0xe912, 3, call dword [byte ecx + 0x34] ; VA=0067F92F
c3_at 0xe915, 6, lea edx, [dword ebp - 0x100] ; VA=0067F932
c3_at 0xe91b, 5, mov eax, strict dword 0x1e ; VA=0067F938
c3_at 0xe920, 5, call near 0x40c758 ; VA=0067F93D
c3_at 0xe925, 6, mov ecx, dword [dword ebp - 0x100] ; VA=0067F942
c3_at 0xe92b, 6, lea eax, [dword ebp - 0xfc] ; VA=0067F948
c3_at 0xe931, 5, mov edx, strict dword 0x683da8 ; VA=0067F94E
c3_at 0xe936, 5, call near 0x40570c ; VA=0067F953
c3_at 0xe93b, 6, mov edx, dword [dword ebp - 0xfc] ; VA=0067F958
c3_at 0xe941, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F95E
c3_at 0xe943, 2, mov ecx, dword [eax] ; VA=0067F960
c3_at 0xe945, 3, call dword [byte ecx + 0x34] ; VA=0067F962
c3_at 0xe948, 6, lea edx, [dword ebp - 0x108] ; VA=0067F965
c3_at 0xe94e, 5, mov eax, strict dword 0x20 ; VA=0067F96B
c3_at 0xe953, 5, call near 0x40c758 ; VA=0067F970
c3_at 0xe958, 6, mov ecx, dword [dword ebp - 0x108] ; VA=0067F975
c3_at 0xe95e, 6, lea eax, [dword ebp - 0x104] ; VA=0067F97B
c3_at 0xe964, 5, mov edx, strict dword 0x683dc8 ; VA=0067F981
c3_at 0xe969, 5, call near 0x40570c ; VA=0067F986
c3_at 0xe96e, 6, mov edx, dword [dword ebp - 0x104] ; VA=0067F98B
c3_at 0xe974, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F991
c3_at 0xe976, 2, mov ecx, dword [eax] ; VA=0067F993
c3_at 0xe978, 3, call dword [byte ecx + 0x34] ; VA=0067F995
c3_at 0xe97b, 6, lea edx, [dword ebp - 0x110] ; VA=0067F998
c3_at 0xe981, 5, mov eax, strict dword 0x21 ; VA=0067F99E
c3_at 0xe986, 5, call near 0x40c758 ; VA=0067F9A3
c3_at 0xe98b, 6, mov ecx, dword [dword ebp - 0x110] ; VA=0067F9A8
c3_at 0xe991, 6, lea eax, [dword ebp - 0x10c] ; VA=0067F9AE
c3_at 0xe997, 5, mov edx, strict dword 0x683de8 ; VA=0067F9B4
c3_at 0xe99c, 5, call near 0x40570c ; VA=0067F9B9
c3_at 0xe9a1, 6, mov edx, dword [dword ebp - 0x10c] ; VA=0067F9BE
c3_at 0xe9a7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F9C4
c3_at 0xe9a9, 2, mov ecx, dword [eax] ; VA=0067F9C6
c3_at 0xe9ab, 3, call dword [byte ecx + 0x34] ; VA=0067F9C8
c3_at 0xe9ae, 6, lea edx, [dword ebp - 0x118] ; VA=0067F9CB
c3_at 0xe9b4, 5, mov eax, strict dword 0x22 ; VA=0067F9D1
c3_at 0xe9b9, 5, call near 0x40c758 ; VA=0067F9D6
c3_at 0xe9be, 6, mov ecx, dword [dword ebp - 0x118] ; VA=0067F9DB
c3_at 0xe9c4, 6, lea eax, [dword ebp - 0x114] ; VA=0067F9E1
c3_at 0xe9ca, 5, mov edx, strict dword 0x683e0c ; VA=0067F9E7
c3_at 0xe9cf, 5, call near 0x40570c ; VA=0067F9EC
c3_at 0xe9d4, 6, mov edx, dword [dword ebp - 0x114] ; VA=0067F9F1
c3_at 0xe9da, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067F9F7
c3_at 0xe9dc, 2, mov ecx, dword [eax] ; VA=0067F9F9
c3_at 0xe9de, 3, call dword [byte ecx + 0x34] ; VA=0067F9FB
c3_at 0xe9e1, 6, lea edx, [dword ebp - 0x120] ; VA=0067F9FE
c3_at 0xe9e7, 5, mov eax, strict dword 0x23 ; VA=0067FA04
c3_at 0xe9ec, 5, call near 0x40c758 ; VA=0067FA09
c3_at 0xe9f1, 6, mov ecx, dword [dword ebp - 0x120] ; VA=0067FA0E
c3_at 0xe9f7, 6, lea eax, [dword ebp - 0x11c] ; VA=0067FA14
c3_at 0xe9fd, 5, mov edx, strict dword 0x683e34 ; VA=0067FA1A
c3_at 0xea02, 5, call near 0x40570c ; VA=0067FA1F
c3_at 0xea07, 6, mov edx, dword [dword ebp - 0x11c] ; VA=0067FA24
c3_at 0xea0d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067FA2A
c3_at 0xea0f, 2, mov ecx, dword [eax] ; VA=0067FA2C
c3_at 0xea11, 3, call dword [byte ecx + 0x34] ; VA=0067FA2E
c3_at 0xea14, 6, lea edx, [dword ebp - 0x128] ; VA=0067FA31
c3_at 0xea1a, 5, mov eax, strict dword 0x24 ; VA=0067FA37
c3_at 0xea1f, 5, call near 0x40c758 ; VA=0067FA3C
c3_at 0xea24, 6, mov ecx, dword [dword ebp - 0x128] ; VA=0067FA41
c3_at 0xea2a, 6, lea eax, [dword ebp - 0x124] ; VA=0067FA47
c3_at 0xea30, 5, mov edx, strict dword 0x683e58 ; VA=0067FA4D
c3_at 0xea35, 5, call near 0x40570c ; VA=0067FA52
c3_at 0xea3a, 6, mov edx, dword [dword ebp - 0x124] ; VA=0067FA57
c3_at 0xea40, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067FA5D
c3_at 0xea42, 2, mov ecx, dword [eax] ; VA=0067FA5F
c3_at 0xea44, 3, call dword [byte ecx + 0x34] ; VA=0067FA61
c3_at 0xea47, 6, lea edx, [dword ebp - 0x130] ; VA=0067FA64
c3_at 0xea4d, 5, mov eax, strict dword 0x25 ; VA=0067FA6A
c3_at 0xea52, 5, call near 0x40c758 ; VA=0067FA6F
c3_at 0xea57, 6, mov ecx, dword [dword ebp - 0x130] ; VA=0067FA74
c3_at 0xea5d, 6, lea eax, [dword ebp - 0x12c] ; VA=0067FA7A
c3_at 0xea63, 5, mov edx, strict dword 0x683e78 ; VA=0067FA80
c3_at 0xea68, 5, call near 0x40570c ; VA=0067FA85
c3_at 0xea6d, 6, mov edx, dword [dword ebp - 0x12c] ; VA=0067FA8A
c3_at 0xea73, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067FA90
c3_at 0xea75, 2, mov ecx, dword [eax] ; VA=0067FA92
c3_at 0xea77, 3, call dword [byte ecx + 0x34] ; VA=0067FA94
c3_at 0xea7a, 6, lea edx, [dword ebp - 0x138] ; VA=0067FA97
c3_at 0xea80, 5, mov eax, strict dword 0x26 ; VA=0067FA9D
c3_at 0xea85, 5, call near 0x40c758 ; VA=0067FAA2
c3_at 0xea8a, 6, mov ecx, dword [dword ebp - 0x138] ; VA=0067FAA7
c3_at 0xea90, 6, lea eax, [dword ebp - 0x134] ; VA=0067FAAD
c3_at 0xea96, 5, mov edx, strict dword 0x683e94 ; VA=0067FAB3
c3_at 0xea9b, 5, call near 0x40570c ; VA=0067FAB8
c3_at 0xeaa0, 6, mov edx, dword [dword ebp - 0x134] ; VA=0067FABD
c3_at 0xeaa6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067FAC3
c3_at 0xeaa8, 2, mov ecx, dword [eax] ; VA=0067FAC5
c3_at 0xeaaa, 3, call dword [byte ecx + 0x34] ; VA=0067FAC7
c3_at 0xeaad, 6, lea edx, [dword ebp - 0x140] ; VA=0067FACA
c3_at 0xeab3, 5, mov eax, strict dword 0x27 ; VA=0067FAD0
c3_at 0xeab8, 5, call near 0x40c758 ; VA=0067FAD5
c3_at 0xeabd, 6, mov ecx, dword [dword ebp - 0x140] ; VA=0067FADA
c3_at 0xeac3, 6, lea eax, [dword ebp - 0x13c] ; VA=0067FAE0
c3_at 0xeac9, 5, mov edx, strict dword 0x683eb4 ; VA=0067FAE6
c3_at 0xeace, 5, call near 0x40570c ; VA=0067FAEB
c3_at 0xead3, 6, mov edx, dword [dword ebp - 0x13c] ; VA=0067FAF0
c3_at 0xead9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067FAF6
c3_at 0xeadb, 2, mov ecx, dword [eax] ; VA=0067FAF8
c3_at 0xeadd, 3, call dword [byte ecx + 0x34] ; VA=0067FAFA
c3_at 0xeae0, 6, lea edx, [dword ebp - 0x148] ; VA=0067FAFD
c3_at 0xeae6, 5, mov eax, strict dword 0x28 ; VA=0067FB03
c3_at 0xeaeb, 5, call near 0x40c758 ; VA=0067FB08
c3_at 0xeaf0, 6, mov ecx, dword [dword ebp - 0x148] ; VA=0067FB0D
c3_at 0xeaf6, 6, lea eax, [dword ebp - 0x144] ; VA=0067FB13
c3_at 0xeafc, 5, mov edx, strict dword 0x683ed0 ; VA=0067FB19
c3_at 0xeb01, 5, call near 0x40570c ; VA=0067FB1E
c3_at 0xeb06, 6, mov edx, dword [dword ebp - 0x144] ; VA=0067FB23
c3_at 0xeb0c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067FB29
c3_at 0xeb0e, 2, mov ecx, dword [eax] ; VA=0067FB2B
c3_at 0xeb10, 3, call dword [byte ecx + 0x34] ; VA=0067FB2D
c3_at 0xeb13, 6, lea edx, [dword ebp - 0x150] ; VA=0067FB30
c3_at 0xeb19, 5, mov eax, strict dword 0x29 ; VA=0067FB36
c3_at 0xeb1e, 5, call near 0x40c758 ; VA=0067FB3B
c3_at 0xeb23, 6, mov ecx, dword [dword ebp - 0x150] ; VA=0067FB40
c3_at 0xeb29, 6, lea eax, [dword ebp - 0x14c] ; VA=0067FB46
c3_at 0xeb2f, 5, mov edx, strict dword 0x683ee8 ; VA=0067FB4C
c3_at 0xeb34, 5, call near 0x40570c ; VA=0067FB51
c3_at 0xeb39, 6, mov edx, dword [dword ebp - 0x14c] ; VA=0067FB56
c3_at 0xeb3f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067FB5C
c3_at 0xeb41, 2, mov ecx, dword [eax] ; VA=0067FB5E
c3_at 0xeb43, 3, call dword [byte ecx + 0x34] ; VA=0067FB60
c3_at 0xeb46, 6, lea edx, [dword ebp - 0x158] ; VA=0067FB63
c3_at 0xeb4c, 5, mov eax, strict dword 0x2a ; VA=0067FB69
c3_at 0xeb51, 5, call near 0x40c758 ; VA=0067FB6E
c3_at 0xeb56, 6, mov ecx, dword [dword ebp - 0x158] ; VA=0067FB73
c3_at 0xeb5c, 6, lea eax, [dword ebp - 0x154] ; VA=0067FB79
c3_at 0xeb62, 5, mov edx, strict dword 0x683efc ; VA=0067FB7F
c3_at 0xeb67, 5, call near 0x40570c ; VA=0067FB84
c3_at 0xeb6c, 6, mov edx, dword [dword ebp - 0x154] ; VA=0067FB89
c3_at 0xeb72, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067FB8F
c3_at 0xeb74, 2, mov ecx, dword [eax] ; VA=0067FB91
c3_at 0xeb76, 3, call dword [byte ecx + 0x34] ; VA=0067FB93
c3_at 0xeb79, 6, lea edx, [dword ebp - 0x160] ; VA=0067FB96
c3_at 0xeb7f, 5, mov eax, strict dword 0x2b ; VA=0067FB9C
c3_at 0xeb84, 5, call near 0x40c758 ; VA=0067FBA1
c3_at 0xeb89, 6, mov ecx, dword [dword ebp - 0x160] ; VA=0067FBA6
c3_at 0xeb8f, 6, lea eax, [dword ebp - 0x15c] ; VA=0067FBAC
c3_at 0xeb95, 5, mov edx, strict dword 0x683f1c ; VA=0067FBB2
c3_at 0xeb9a, 5, call near 0x40570c ; VA=0067FBB7
c3_at 0xeb9f, 6, mov edx, dword [dword ebp - 0x15c] ; VA=0067FBBC
c3_at 0xeba5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067FBC2
c3_at 0xeba7, 2, mov ecx, dword [eax] ; VA=0067FBC4
c3_at 0xeba9, 3, call dword [byte ecx + 0x34] ; VA=0067FBC6
c3_at 0xebac, 6, lea edx, [dword ebp - 0x168] ; VA=0067FBC9
c3_at 0xebb2, 5, mov eax, strict dword 0x2c ; VA=0067FBCF
c3_at 0xebb7, 5, call near 0x40c758 ; VA=0067FBD4
c3_at 0xebbc, 6, mov ecx, dword [dword ebp - 0x168] ; VA=0067FBD9
c3_at 0xebc2, 6, lea eax, [dword ebp - 0x164] ; VA=0067FBDF
c3_at 0xebc8, 5, mov edx, strict dword 0x683f38 ; VA=0067FBE5
c3_at 0xebcd, 5, call near 0x40570c ; VA=0067FBEA
c3_at 0xebd2, 6, mov edx, dword [dword ebp - 0x164] ; VA=0067FBEF
c3_at 0xebd8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067FBF5
c3_at 0xebda, 2, mov ecx, dword [eax] ; VA=0067FBF7
c3_at 0xebdc, 3, call dword [byte ecx + 0x34] ; VA=0067FBF9
c3_at 0xebdf, 6, lea edx, [dword ebp - 0x170] ; VA=0067FBFC
c3_at 0xebe5, 5, mov eax, strict dword 0x2d ; VA=0067FC02
c3_at 0xebea, 5, call near 0x40c758 ; VA=0067FC07
c3_at 0xebef, 6, mov ecx, dword [dword ebp - 0x170] ; VA=0067FC0C
c3_at 0xebf5, 6, lea eax, [dword ebp - 0x16c] ; VA=0067FC12
c3_at 0xebfb, 5, mov edx, strict dword 0x683f4c ; VA=0067FC18
c3_at 0xec00, 5, call near 0x40570c ; VA=0067FC1D
c3_at 0xec05, 6, mov edx, dword [dword ebp - 0x16c] ; VA=0067FC22
c3_at 0xec0b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067FC28
c3_at 0xec0d, 2, mov ecx, dword [eax] ; VA=0067FC2A
c3_at 0xec0f, 3, call dword [byte ecx + 0x34] ; VA=0067FC2C
c3_at 0xec12, 6, lea edx, [dword ebp - 0x178] ; VA=0067FC2F
c3_at 0xec18, 5, mov eax, strict dword 0x2e ; VA=0067FC35
c3_at 0xec1d, 5, call near 0x40c758 ; VA=0067FC3A
c3_at 0xec22, 6, mov ecx, dword [dword ebp - 0x178] ; VA=0067FC3F
c3_at 0xec28, 6, lea eax, [dword ebp - 0x174] ; VA=0067FC45
c3_at 0xec2e, 5, mov edx, strict dword 0x683f68 ; VA=0067FC4B
c3_at 0xec33, 5, call near 0x40570c ; VA=0067FC50
c3_at 0xec38, 6, mov edx, dword [dword ebp - 0x174] ; VA=0067FC55
c3_at 0xec3e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067FC5B
c3_at 0xec40, 2, mov ecx, dword [eax] ; VA=0067FC5D
c3_at 0xec42, 3, call dword [byte ecx + 0x34] ; VA=0067FC5F
c3_at 0xec45, 6, lea edx, [dword ebp - 0x180] ; VA=0067FC62
c3_at 0xec4b, 5, mov eax, strict dword 0x2f ; VA=0067FC68
c3_at 0xec50, 5, call near 0x40c758 ; VA=0067FC6D
c3_at 0xec55, 6, mov ecx, dword [dword ebp - 0x180] ; VA=0067FC72
c3_at 0xec5b, 6, lea eax, [dword ebp - 0x17c] ; VA=0067FC78
c3_at 0xec61, 5, mov edx, strict dword 0x683f80 ; VA=0067FC7E
c3_at 0xec66, 5, call near 0x40570c ; VA=0067FC83
c3_at 0xec6b, 6, mov edx, dword [dword ebp - 0x17c] ; VA=0067FC88
c3_at 0xec71, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067FC8E
c3_at 0xec73, 2, mov ecx, dword [eax] ; VA=0067FC90
c3_at 0xec75, 3, call dword [byte ecx + 0x34] ; VA=0067FC92
c3_at 0xec78, 6, lea edx, [dword ebp - 0x188] ; VA=0067FC95
c3_at 0xec7e, 5, mov eax, strict dword 0x30 ; VA=0067FC9B
c3_at 0xec83, 5, call near 0x40c758 ; VA=0067FCA0
c3_at 0xec88, 6, mov ecx, dword [dword ebp - 0x188] ; VA=0067FCA5
c3_at 0xec8e, 6, lea eax, [dword ebp - 0x184] ; VA=0067FCAB
c3_at 0xec94, 5, mov edx, strict dword 0x683f98 ; VA=0067FCB1
c3_at 0xec99, 5, call near 0x40570c ; VA=0067FCB6
c3_at 0xec9e, 6, mov edx, dword [dword ebp - 0x184] ; VA=0067FCBB
c3_at 0xeca4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067FCC1
c3_at 0xeca6, 2, mov ecx, dword [eax] ; VA=0067FCC3
c3_at 0xeca8, 3, call dword [byte ecx + 0x34] ; VA=0067FCC5
c3_at 0xecab, 6, lea edx, [dword ebp - 0x190] ; VA=0067FCC8
c3_at 0xecb1, 5, mov eax, strict dword 0x31 ; VA=0067FCCE
c3_at 0xecb6, 5, call near 0x40c758 ; VA=0067FCD3
c3_at 0xecbb, 6, mov ecx, dword [dword ebp - 0x190] ; VA=0067FCD8
c3_at 0xecc1, 6, lea eax, [dword ebp - 0x18c] ; VA=0067FCDE
c3_at 0xecc7, 5, mov edx, strict dword 0x683fb4 ; VA=0067FCE4
c3_at 0xeccc, 5, call near 0x40570c ; VA=0067FCE9
c3_at 0xecd1, 6, mov edx, dword [dword ebp - 0x18c] ; VA=0067FCEE
c3_at 0xecd7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067FCF4
c3_at 0xecd9, 2, mov ecx, dword [eax] ; VA=0067FCF6
c3_at 0xecdb, 3, call dword [byte ecx + 0x34] ; VA=0067FCF8
c3_at 0xecde, 6, lea edx, [dword ebp - 0x198] ; VA=0067FCFB
c3_at 0xece4, 5, mov eax, strict dword 0x32 ; VA=0067FD01
c3_at 0xece9, 5, call near 0x40c758 ; VA=0067FD06
c3_at 0xecee, 6, mov ecx, dword [dword ebp - 0x198] ; VA=0067FD0B
c3_at 0xecf4, 6, lea eax, [dword ebp - 0x194] ; VA=0067FD11
c3_at 0xecfa, 5, mov edx, strict dword 0x683fcc ; VA=0067FD17
c3_at 0xecff, 5, call near 0x40570c ; VA=0067FD1C
c3_at 0xed04, 6, mov edx, dword [dword ebp - 0x194] ; VA=0067FD21
c3_at 0xed0a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067FD27
c3_at 0xed0c, 2, mov ecx, dword [eax] ; VA=0067FD29
c3_at 0xed0e, 3, call dword [byte ecx + 0x34] ; VA=0067FD2B
c3_at 0xed11, 6, lea edx, [dword ebp - 0x1a0] ; VA=0067FD2E
c3_at 0xed17, 5, mov eax, strict dword 0x33 ; VA=0067FD34
c3_at 0xed1c, 5, call near 0x40c758 ; VA=0067FD39
c3_at 0xed21, 6, mov ecx, dword [dword ebp - 0x1a0] ; VA=0067FD3E
c3_at 0xed27, 6, lea eax, [dword ebp - 0x19c] ; VA=0067FD44
c3_at 0xed2d, 5, mov edx, strict dword 0x683fe4 ; VA=0067FD4A
c3_at 0xed32, 5, call near 0x40570c ; VA=0067FD4F
c3_at 0xed37, 6, mov edx, dword [dword ebp - 0x19c] ; VA=0067FD54
c3_at 0xed3d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067FD5A
c3_at 0xed3f, 2, mov ecx, dword [eax] ; VA=0067FD5C
c3_at 0xed41, 3, call dword [byte ecx + 0x34] ; VA=0067FD5E
c3_at 0xed44, 6, lea edx, [dword ebp - 0x1a8] ; VA=0067FD61
c3_at 0xed4a, 5, mov eax, strict dword 0x34 ; VA=0067FD67
c3_at 0xed4f, 5, call near 0x40c758 ; VA=0067FD6C
c3_at 0xed54, 6, mov ecx, dword [dword ebp - 0x1a8] ; VA=0067FD71
c3_at 0xed5a, 6, lea eax, [dword ebp - 0x1a4] ; VA=0067FD77
c3_at 0xed60, 5, mov edx, strict dword 0x683ffc ; VA=0067FD7D
c3_at 0xed65, 5, call near 0x40570c ; VA=0067FD82
c3_at 0xed6a, 6, mov edx, dword [dword ebp - 0x1a4] ; VA=0067FD87
c3_at 0xed70, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0067FD8D
c3_at 0xed72, 2, mov ecx, dword [eax] ; VA=0067FD8F
c3_at 0xed74, 3, call dword [byte ecx + 0x34] ; VA=0067FD91
c3_at 0xed77, 2, mov bl, strict byte 1 ; VA=0067FD94
c3_at 0xed79, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0067FD96
c3_at 0xed7b, 1, pop edx ; VA=0067FD98
c3_at 0xed7c, 1, pop ecx ; VA=0067FD99
c3_at 0xed7d, 1, pop ecx ; VA=0067FD9A
c3_at 0xed7e, 3, mov dword fs:[eax], edx ; VA=0067FD9B
c3_at 0xed81, 5, push strict dword 0x67fdc8 ; VA=0067FD9E
c3_at 0xed86, 6, lea eax, [dword ebp - 0x1a8] ; VA=0067FDA3
c3_at 0xed8c, 5, mov edx, strict dword 0x64 ; VA=0067FDA9
c3_at 0xed91, 5, call near 0x405424 ; VA=0067FDAE
c3_at 0xed96, 3, lea eax, [byte ebp - 0x18] ; VA=0067FDB3
c3_at 0xed99, 5, mov edx, strict dword 6 ; VA=0067FDB6
c3_at 0xed9e, 5, call near 0x405424 ; VA=0067FDBB
c3_at 0xeda3, 1, ret ; VA=0067FDC0
opaque 0xeda4, 0x27f1c1, 0xf
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[0], VA 0067FDD0..0067FDF7
    dd -1, 30
    db ` function IsLanGame(): Boolean`
    db 0
opaque 0xedda, 0x27f1f7, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[1], VA 0067FDF8..0067FE20
    dd -1, 31
    db ` function IsLanReady(): Boolean`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[2], VA 0067FE20..0067FE3F
    dd -1, 22
    db `procedure LanDoReady()`
    db 0
opaque 0xee22, 0x27f23f, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[3], VA 0067FE40..0067FE63
    dd -1, 26
    db `procedure LanDoReadyDone()`
    db 0
opaque 0xee46, 0x27f263, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[4], VA 0067FE64..0067FE88
    dd -1, 27
    db `procedure LanDoReadyForce()`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[5], VA 0067FE88..0067FEA5
    dd -1, 20
    db `procedure LanDoStart`
    db 0
opaque 0xee88, 0x27f2a5, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[6], VA 0067FEA8..0067FED0
    dd -1, 31
    db ` function GetLanMode(): Integer`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[7], VA 0067FED0..0067FEFD
    dd -1, 36
    db ` function GetLanGameState(): Integer`
    db 0
opaque 0xeee0, 0x27f2fd, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[8], VA 0067FF00..0067FF30
    dd -1, 39
    db `procedure SetLanGameState(val: Integer)`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[9], VA 0067FF30..0067FF5E
    dd -1, 37
    db `procedure LanKillClient(aip: Integer)`
    db 0
opaque 0xef41, 0x27f35e, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[10], VA 0067FF60..0067FF94
    dd -1, 43
    db ` function GetRecordManagerGameMode: Integer`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[11], VA 0067FF94..0067FFC8
    dd -1, 43
    db `procedure LanSetMyNick(const anick: String)`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[12], VA 0067FFC8..0067FFFE
    dd -1, 45
    db `procedure LanSetMyEmail(const aemail: String)`
    db 0
opaque 0xefe1, 0x27f3fe, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[13], VA 00680000..00680034
    dd -1, 43
    db `procedure LanSetMyCDKey(const akey: String)`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[14], VA 00680034..0068006E
    dd -1, 49
    db `procedure LanSetMyCountry(const acountry: String)`
    db 0
opaque 0xf051, 0x27f46e, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[15], VA 00680070..006800AC
    dd -1, 51
    db `procedure LanSetMyPassword(const apassword: String)`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[16], VA 006800AC..006800E4
    dd -1, 47
    db `procedure LanSetMyProfInfo(const ainfo: String)`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[17], VA 006800E4..0068010B
    dd -1, 30
    db `procedure LanPublicServerLogin`
    db 0
opaque 0xf0ee, 0x27f50b, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[18], VA 0068010C..00680136
    dd -1, 33
    db `procedure LanPublicServerRegister`
    db 0
opaque 0xf119, 0x27f536, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[19], VA 00680138..00680184
    dd -1, 67
    db `procedure LanPublicServerEnter(const ahost: String; aport: Integer)`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[20], VA 00680184..006801AB
    dd -1, 30
    db `procedure LanPublicServerLeave`
    db 0
opaque 0xf18e, 0x27f5ab, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[21], VA 006801AC..006801DA
    dd -1, 37
    db `procedure LanPublicServerCloseSession`
    db 0
opaque 0xf1bd, 0x27f5da, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[22], VA 006801DC..0068020F
    dd -1, 42
    db `procedure LanPublicServerWrongCloseSession`
    db 0
opaque 0xf1f2, 0x27f60f, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[23], VA 00680210..00680251
    dd -1, 56
    db `procedure LanPublicServerUserExist(const semail: String)`
    db 0
opaque 0xf234, 0x27f651, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[24], VA 00680254..0068029A
    dd -1, 61
    db `procedure LanPublicServerForgotPassword(const semail: String)`
    db 0
opaque 0xf27d, 0x27f69a, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[25], VA 0068029C..006802CD
    dd -1, 40
    db ` function IsLanPublicServerMode: Boolean`
    db 0
opaque 0xf2b0, 0x27f6cd, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[26], VA 006802D0..00680313
    dd -1, 58
    db `procedure LanPublicServerClientsToParser(iparser: Integer)`
    db 0
opaque 0xf2f6, 0x27f713, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[27], VA 00680314..00680358
    dd -1, 59
    db `procedure LanPublicServerSessionsToParser(iparser: Integer)`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[28], VA 00680358..006803AD
    dd -1, 76
    db `procedure LanPublicServerSendMessage(idprivate: Integer; const smsg: String)`
    db 0
opaque 0xf390, 0x27f7ad, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[29], VA 006803B0..0068040C
    dd -1, 83
    db `procedure LanPublicServerSendSessionMessage(idprivate: Integer; const smsg: String)`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[30], VA 0068040C..0068046B
    dd -1, 86
    db `procedure LanPublicServerSendSessionParser(idprivate, idparser, parserhandle: Integer)`
    db 0
opaque 0xf44e, 0x27f86b, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[31], VA 0068046C..006804B1
    dd -1, 60
    db `procedure LanPublicServerUpdateClientInfo(idclient: Integer)`
    db 0
opaque 0xf494, 0x27f8b1, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[32], VA 006804B4..006804E9
    dd -1, 44
    db `procedure LanPublicServerUpdateMySessionInfo`
    db 0
opaque 0xf4cc, 0x27f8e9, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[33], VA 006804EC..0068052D
    dd -1, 56
    db `procedure LanPublicServerUpdateTopUsers(acount: Integer)`
    db 0
opaque 0xf510, 0x27f92d, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[34], VA 00680530..0068055C
    dd -1, 35
    db `procedure LanPublicServerUpdateInfo`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[35], VA 0068055C..00680593
    dd -1, 46
    db ` function LanPublicServerGetRegIDFrom: Integer`
    db 0
opaque 0xf576, 0x27f993, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[36], VA 00680594..006805C9
    dd -1, 44
    db ` function LanPublicServerGetRegIDTo: Integer`
    db 0
opaque 0xf5ac, 0x27f9c9, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[37], VA 006805CC..00680603
    dd -1, 46
    db ` function LanPublicServerGetRegMessage: String`
    db 0
opaque 0xf5e6, 0x27fa03, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[38], VA 00680604..0068065A
    dd -1, 77
    db ` function LanPublicServerGetClientTeamByIndex(aclientindex: Integer): Integer`
    db 0
opaque 0xf63d, 0x27fa5a, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[39], VA 0068065C..006806B2
    dd -1, 77
    db ` function LanPublicServerGetClientTeamByClientID(aclientid: Integer): Integer`
    db 0
opaque 0xf695, 0x27fab2, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[40], VA 006806B4..0068070A
    dd -1, 77
    db ` function LanPublicServerGetClientSpecByIndex(aclientindex: Integer): Boolean`
    db 0
opaque 0xf6ed, 0x27fb0a, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[41], VA 0068070C..00680762
    dd -1, 77
    db ` function LanPublicServerGetClientSpecByClientID(aclientid: Integer): Boolean`
    db 0
opaque 0xf745, 0x27fb62, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[42], VA 00680764..006807D5
    dd -1, 104
    db ` function LanPublicServerGetClientInfoToParserByIndex(aclientindex: Integer; aphandle: Integer): Boolean`
    db 0
opaque 0xf7b8, 0x27fbd5, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[43], VA 006807D8..00680849
    dd -1, 104
    db ` function LanPublicServerGetClientInfoToParserByClientID(aclientid: Integer; aphandle: Integer): Boolean`
    db 0
opaque 0xf82c, 0x27fc49, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[44], VA 0068084C..006808A1
    dd -1, 76
    db ` function LanPublicServerGetClientNickByIndex(aclientindex: Integer): String`
    db 0
opaque 0xf884, 0x27fca1, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[45], VA 006808A4..006808F9
    dd -1, 76
    db ` function LanPublicServerGetClientNickByClientID(aclientid: Integer): String`
    db 0
opaque 0xf8dc, 0x27fcf9, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[46], VA 006808FC..00680954
    dd -1, 79
    db ` function LanPublicServerGetClientCountryByIndex(aclientindex: Integer): String`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[47], VA 00680954..006809AC
    dd -1, 79
    db ` function LanPublicServerGetClientCountryByClientID(aclientid: Integer): String`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[48], VA 006809AC..00680A00
    dd -1, 75
    db ` function LanPublicServerGetClientIDByIndex(aclientindex: Integer): Integer`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[49], VA 00680A00..00680A57
    dd -1, 78
    db ` function LanPublicServerGetClientScoreByIndex(aclientindex: Integer): Integer`
    db 0
opaque 0xfa3a, 0x27fe57, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[50], VA 00680A58..00680AAF
    dd -1, 78
    db ` function LanPublicServerGetClientScoreByClientID(aclientid: Integer): Integer`
    db 0
opaque 0xfa92, 0x27feaf, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[51], VA 00680AB0..00680B2D
    dd -1, 116
    db `procedure LanPublicServerGetClientStatesByIndex(aclientindex: Integer; var online, session, master, played: boolean)`
    db 0
opaque 0xfb10, 0x27ff2d, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[52], VA 00680B30..00680BAD
    dd -1, 116
    db `procedure LanPublicServerGetClientStatesByClientID(aclientid: Integer; var online, session, master, played: boolean)`
    db 0
opaque 0xfb90, 0x27ffad, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[53], VA 00680BB0..00680C0D
    dd -1, 84
    db ` function LanPublicServerGetClientGamesPlayedByIndex(aclientindex: Integer): Integer`
    db 0
opaque 0xfbf0, 0x28000d, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[54], VA 00680C10..00680C6D
    dd -1, 84
    db ` function LanPublicServerGetClientGamesPlayedByClientID(aclientid: Integer): Integer`
    db 0
opaque 0xfc50, 0x28006d, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[55], VA 00680C70..00680CCA
    dd -1, 81
    db ` function LanPublicServerGetClientGamesWinByIndex(aclientindex: Integer): Integer`
    db 0
opaque 0xfcad, 0x2800ca, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[56], VA 00680CCC..00680D26
    dd -1, 81
    db ` function LanPublicServerGetClientGamesWinByClientID(aclientid: Integer): Integer`
    db 0
opaque 0xfd09, 0x280126, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[57], VA 00680D28..00680D87
    dd -1, 86
    db ` function LanPublicServerGetClientLastGamePlayedByIndex(aclientindex: Integer): String`
    db 0
opaque 0xfd6a, 0x280187, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[58], VA 00680D88..00680DE7
    dd -1, 86
    db ` function LanPublicServerGetClientLastGamePlayedByClientID(aclientid: Integer): String`
    db 0
opaque 0xfdca, 0x2801e7, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[59], VA 00680DE8..00680E3D
    dd -1, 76
    db ` function LanPublicServerGetClientInfoByIndex(aclientindex: Integer): String`
    db 0
opaque 0xfe20, 0x28023d, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[60], VA 00680E40..00680E95
    dd -1, 76
    db ` function LanPublicServerGetClientInfoByClientID(aclientid: Integer): String`
    db 0
opaque 0xfe78, 0x280295, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[61], VA 00680E98..00680EF2
    dd -1, 81
    db ` function LanPublicServerGetClientPingtimeByIndex(aclientindex: Integer): Integer`
    db 0
opaque 0xfed5, 0x2802f2, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[62], VA 00680EF4..00680F4E
    dd -1, 81
    db ` function LanPublicServerGetClientPingtimeByClientID(aclientid: Integer): Integer`
    db 0
opaque 0xff31, 0x28034e, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[63], VA 00680F50..00680FC3
    dd -1, 106
    db ` function LanPublicServerGetSessionInfoToParserByIndex(asessionindex: Integer; aphandle: Integer): Boolean`
    db 0
opaque 0xffa6, 0x2803c3, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[64], VA 00680FC4..0068101D
    dd -1, 105
    db ` function LanPublicServerGetSessionInfoToParserByClientID(aclientid: Integer; aph`
