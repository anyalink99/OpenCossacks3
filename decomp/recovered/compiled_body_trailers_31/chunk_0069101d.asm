C3AlignZero27 equ 0x0
; Delphi linker layout generated from accepted bounds and ordered import declarations.
%macro D7_linker_align 1
%if %1 == 1
 nop
%elif %1 == 2
 db 0x8b, 0xc0 ; mov eax, eax
%elif %1 == 3
 lea eax, [byte eax+0]
%else
 %error invalid Delphi alignment
%endif
%endmacro
; Generated fixed-address x86-32 source. Edit with --allow-changes.
bits 32
org 0x0069101d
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
; Script API declaration C3ScriptWorld.RegisterPlayers[162], VA 0069101D..0069106D
    db `ByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetPlayerArmyFrontCenterDirToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dirx: Float; var diry: Float; var a
    db C3AlignZero27 ; zero alignment before procedure GetPlayerArmyFrontCenterDirToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dirx: Float; var diry: Float; var a
; Script API declaration C3ScriptWorld.RegisterPlayers[163], VA 00691070..00691125
    dd -1, 172
    db `procedure GetPlayerArmyFrontCenterDirToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dirx: Float; var diry: Float; var angle: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetPlayerArmyDistAndDirToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dist: Float; var dirx: Float; var diry:
    db C3AlignZero27 ; zero alignment before procedure GetPlayerArmyDistAndDirToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dist: Float; var dirx: Float; var diry:
; Script API declaration C3ScriptWorld.RegisterPlayers[164], VA 00691128..006911D8
    dd -1, 167
    db `procedure GetPlayerArmyDistAndDirToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dist: Float; var dirx: Float; var diry: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[165], VA 006911D8..0069125F
    dd -1, 126
    db `procedure SetPlayerArmyStretchPosByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; posx: Float; posz: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GetPlayerArmyStretchPosByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var posx: Float; var posz: Float) (script-declaration-stora
; Script API declaration C3ScriptWorld.RegisterPlayers[166], VA 00691260..006912EF
    dd -1, 134
    db `procedure GetPlayerArmyStretchPosByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var posx: Float; var posz: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GetPlayerArmyStretchPosDistAndDirToArmy(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; dist: Float; dirx: Float; di
; Script API declaration C3ScriptWorld.RegisterPlayers[167], VA 006912F0..006913A3
    dd -1, 170
    db `procedure GetPlayerArmyStretchPosDistAndDirToArmy(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; dist: Float; dirx: Float; diry: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GetPlayerArmyStretchPosDistAndDirToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dist: Float; var dirx: Float; var dir
; Script API declaration C3ScriptWorld.RegisterPlayers[168], VA 006913A4..00691456
    dd -1, 169
    db `procedure GetPlayerArmyStretchPosDistAndDirToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dist: Float; var dirx: Float; var diry: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function PlayerArmyCheckLineToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[169], VA 00691458..006914D2
    dd -1, 113
    db ` function PlayerArmyCheckLineToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function PlayerArmyCheckLineToPoint(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x,y: Float): boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[170], VA 006914D4..00691551
    dd -1, 116
    db ` function PlayerArmyCheckLineToPoint(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x,y: Float): boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function PlayerArmyCheckLinePointToPoint(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x1,y1, x2,y2: Float): boolean (script-declaration-storage-20
    db C3AlignZero27 ; zero alignment before function PlayerArmyCheckLinePointToPoint(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x1,y1, x2,y2: Float): boolean (script-declaration-storage-20
; Script API declaration C3ScriptWorld.RegisterPlayers[171], VA 00691554..006915DF
    dd -1, 130
    db ` function PlayerArmyCheckLinePointToPoint(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x1,y1, x2,y2: Float): boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function PlayerArmyTestLineToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var resx, resy: Float): boolean (script-declaration-stora
; Script API declaration C3ScriptWorld.RegisterPlayers[172], VA 006915E0..00691670
    dd -1, 135
    db ` function PlayerArmyTestLineToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var resx, resy: Float): boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[173], VA 00691670..006916F0
    dd -1, 119
    db ` function PlayerArmyTestLineToPoint(plhandle: Integer; armyindex: Integer; x, y: Float; var resx, resy: Float): boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[174], VA 006916F0..00691778
    dd -1, 127
    db ` function PlayerArmyGroupSideLeftRight(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; groupindex: integer): integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[175], VA 00691778..006917B1
    dd -1, 48
    db ` function GetPlayersLogicPointMaxDistance: Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetPlayersLogicPointMaxDistance(amaxdistance: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetPlayersLogicPointMaxDistance(amaxdistance: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[176], VA 006917B4..006917FB
    dd -1, 62
    db `procedure SetPlayersLogicPointMaxDistance(amaxdistance: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetPlayersLogicPointMaxAngle: Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[177], VA 006917FC..00691832
    dd -1, 45
    db ` function GetPlayersLogicPointMaxAngle: Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetPlayersLogicPointMaxAngle(amaxangle: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[178], VA 00691834..00691875
    dd -1, 56
    db `procedure SetPlayersLogicPointMaxAngle(amaxangle: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure DeletePlayerByHandle(plhandle: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure DeletePlayerByHandle(plhandle: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[179], VA 00691878..006918B2
    dd -1, 49
    db `procedure DeletePlayerByHandle(plhandle: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure AddPlayerEnemyPlayerByHandle(plhandle, enemyplhandle: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[180], VA 006918B4..00691905
    dd -1, 72
    db `procedure AddPlayerEnemyPlayerByHandle(plhandle, enemyplhandle: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure AddPlayerFriendPlayerByHandle(plhandle, friendplhandle: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure AddPlayerFriendPlayerByHandle(plhandle, friendplhandle: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[181], VA 00691908..0069195B
    dd -1, 74
    db `procedure AddPlayerFriendPlayerByHandle(plhandle, friendplhandle: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure DeletePlayerEnemyPlayerByHandle(plhandle, enemyplhandle: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[182], VA 0069195C..006919B0
    dd -1, 75
    db `procedure DeletePlayerEnemyPlayerByHandle(plhandle, enemyplhandle: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[183], VA 006919B0..00691A06
    dd -1, 77
    db `procedure DeletePlayerFriendPlayerByHandle(plhandle, friendplhandle: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure ClearEnemyPlayersByHandle(plhandle: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[184], VA 00691A08..00691A47
    dd -1, 54
    db `procedure ClearEnemyPlayersByHandle(plhandle: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure ClearFriendPlayersByHandle(plhandle: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[185], VA 00691A48..00691A88
    dd -1, 55
    db `procedure ClearFriendPlayersByHandle(plhandle: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[186], VA 00691A88..00691ACF
    dd -1, 62
    db ` function GetPlayerRaceNameByHandle(plhandle: Integer): String`
    db 0
    db C3AlignZero27 ; zero alignment before function GetPlayerRaceTagByHandle(plhandle: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[187], VA 00691AD0..00691B17
    dd -1, 62
    db ` function GetPlayerRaceTagByHandle(plhandle: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function GetPlayerRaceIndexByHandle(plhnd: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[188], VA 00691B18..00691B5E
    dd -1, 61
    db ` function GetPlayerRaceIndexByHandle(plhnd: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetPlayerRaceNameByHandle(const plhnd: Integer; const racename: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[189], VA 00691B60..00691BBA
    dd -1, 81
    db `procedure SetPlayerRaceNameByHandle(const plhnd: Integer; const racename: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetPlayerRaceTagByHandle(const plhnd, racetag: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[190], VA 00691BBC..00691C06
    dd -1, 65
    db `procedure SetPlayerRaceTagByHandle(const plhnd, racetag: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetPlayerRaceIndexByHandle(const plhnd, raceindex: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[191], VA 00691C08..00691C56
    dd -1, 69
    db `procedure SetPlayerRaceIndexByHandle(const plhnd, raceindex: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetPlayersGlobalStateMachineEnabled(plhandle: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[192], VA 00691C58..00691CAA
    dd -1, 73
    db ` function GetPlayersGlobalStateMachineEnabled(plhandle: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetPlayersGlobalStateMachineEnabled(plhandle: Integer; enabled: boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[193], VA 00691CAC..00691D07
    dd -1, 82
    db `procedure SetPlayersGlobalStateMachineEnabled(plhandle: Integer; enabled: boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetPlayerStretchBrushRestrictMode(plhandle: Integer; value: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[194], VA 00691D08..00691D5F
    dd -1, 78
    db `procedure SetPlayerStretchBrushRestrictMode(plhandle: Integer; value: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetPlayerStretchBrushRestrictMode(plhandle: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[195], VA 00691D60..00691DB0
    dd -1, 71
    db ` function GetPlayerStretchBrushRestrictMode(plhandle: Integer): Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[196], VA 00691DB0..00691E15
    dd -1, 92
    db `procedure SetPlayerStretchBrushRestrictLTPoint(plhandle: Integer; ltpointx, ltpointy: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetPlayerStretchBrushRestrictRBPoint(plhandle: Integer; rbpointx, rbpointy: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetPlayerStretchBrushRestrictRBPoint(plhandle: Integer; rbpointx, rbpointy: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[197], VA 00691E18..00691E7D
    dd -1, 92
    db `procedure SetPlayerStretchBrushRestrictRBPoint(plhandle: Integer; rbpointx, rbpointy: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetPlayerStretchBrushRestrictLTPoint(plhandle: Integer; var ltpointx: Float; var ltpointy: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GetPlayerStretchBrushRestrictLTPoint(plhandle: Integer; var ltpointx: Float; var ltpointy: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[198], VA 00691E80..00691EF4
    dd -1, 107
    db `procedure GetPlayerStretchBrushRestrictLTPoint(plhandle: Integer; var ltpointx: Float; var ltpointy: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[199], VA 00691EF4..00691F68
    dd -1, 107
    db `procedure GetPlayerStretchBrushRestrictRBPoint(plhandle: Integer; var rbpointx: Float; var rbpointy: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[200], VA 00691F68..00691FDC
    dd -1, 107
    db ` function GetPlayerArmyDistanceToPointByHandle(plhandle: Integer; armyindex: Integer; px, pz: Float): Float`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[201], VA 00691FDC..00692055
    dd -1, 112
    db ` function GetPlayerEnemyArmyDistanceToPointByHandle(plhandle: Integer; armyindex: Integer; px, pz: Float): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure PlayerMoveToPlayerByHandle(plhandle, toplhandle: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure PlayerMoveToPlayerByHandle(plhandle, toplhandle: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[202], VA 00692058..006920A4
    dd -1, 67
    db `procedure PlayerMoveToPlayerByHandle(plhandle, toplhandle: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[203], VA 006920A4..0069212F
    dd -1, 130
    db ` function GetPlayerArmyValueIndExistedByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function GetPlayerArmyValueKeyExistedByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const key: String): Boolean (script-declaration-storage
; Script API declaration C3ScriptWorld.RegisterPlayers[204], VA 00692130..006921BE
    dd -1, 133
    db ` function GetPlayerArmyValueKeyExistedByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const key: String): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetPlayersSLogicFrmPoint(mindistance, maxdistance, maxangle: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[205], VA 006921C0..00692216
    dd -1, 77
    db `procedure SetPlayersSLogicFrmPoint(mindistance, maxdistance, maxangle: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetPlayersSLogicFrmPoint(var mindistance: Float; var maxdistance: Float; var maxangle: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[206], VA 00692218..00692288
    dd -1, 103
    db `procedure GetPlayersSLogicFrmPoint(var mindistance: Float; var maxdistance: Float; var maxangle: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[207], VA 00692288..00692302
    dd -1, 113
    db `procedure SetPlayerStretchBrushUseOffset(plhandle: Integer; useoffset: Boolean; offsetx, offsety, offsetz: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetPlayerStretchBrushUseOffset(plhandle: Integer; var useoffset: Boolean; var offsetx: Float; var offsety: Float; var offsetz: Float) (script-declarat
; Script API declaration C3ScriptWorld.RegisterPlayers[208], VA 00692304..0069239C
    dd -1, 143
    db `procedure GetPlayerStretchBrushUseOffset(plhandle: Integer; var useoffset: Boolean; var offsetx: Float; var offsety: Float; var offsetz: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[209], VA 0069239C..006923CA
    dd -1, 37
    db ` function GetSLogicFrmMaxWidth: Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetAllFormationLogicsMaxWidth(cmaxwidth: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[210], VA 006923CC..0069240E
    dd -1, 57
    db `procedure SetAllFormationLogicsMaxWidth(cmaxwidth: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetSLogicTestLineDistance(vstartx, vstartz, vdirx, vdirz: Float): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[211], VA 00692410..0069246A
    dd -1, 81
    db ` function GetSLogicTestLineDistance(vstartx, vstartz, vdirx, vdirz: Float): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetCastlePlayerBounds(plhandle: Integer; var minx, maxx, miny, maxy: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[212], VA 0069246C..006924CA
    dd -1, 85
    db `procedure GetCastlePlayerBounds(plhandle: Integer; var minx, maxx, miny, maxy: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetCastlePlayerOuterBarbakanHandle(plhandle: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[213], VA 006924CC..0069251D
    dd -1, 72
    db ` function GetCastlePlayerOuterBarbakanHandle(plhandle: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetPlayerStretchLogicLinesGO(plhandle: Integer): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetPlayerStretchLogicLinesGO(plhandle: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[214], VA 00692520..0069256B
    dd -1, 66
    db ` function GetPlayerStretchLogicLinesGO(plhandle: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetPlayerStretchLogicLinesGO(plhandle: Integer; gohandle: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[215], VA 0069256C..006925C1
    dd -1, 76
    db `procedure SetPlayerStretchLogicLinesGO(plhandle: Integer; gohandle: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetPlayersStretchLogicLinesWallMode: Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetPlayersStretchLogicLinesWallMode: Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[216], VA 006925C4..00692603
    dd -1, 54
    db ` function GetPlayersStretchLogicLinesWallMode: Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetPlayersStretchLogicLinesWallMode(awallmode: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[217], VA 00692604..0069264E
    dd -1, 65
    db `procedure SetPlayersStretchLogicLinesWallMode(awallmode: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetPlayersStretchTransferDist: Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[218], VA 00692650..00692687
    dd -1, 46
    db ` function GetPlayersStretchTransferDist: Float`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetPlayersStretchTransferDist(adist: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[219], VA 00692688..006926C6
    dd -1, 53
    db `procedure SetPlayersStretchTransferDist(adist: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function PlayerGetArmySegmentDistanceByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x1, z1, x2, z2: Float): Float (script-declaration-stora
; Script API declaration C3ScriptWorld.RegisterPlayers[220], VA 006926C8..00692758
    dd -1, 135
    db ` function PlayerGetArmySegmentDistanceByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x1, z1, x2, z2: Float): Float`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[221], VA 00692758..006927B2
    dd -1, 81
    db ` function SLogicFrmPointGetPath(const startx, starty, endx, endy: Float): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function SLogicGetTrackPointsCount: Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[222], VA 006927B4..006927E9
    dd -1, 44
    db ` function SLogicGetTrackPointsCount: Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SLogicGetTrackPointByIndex(const ind: Integer; var posx, posy: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SLogicGetTrackPointByIndex(const ind: Integer; var posx, posy: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[223], VA 006927EC..00692844
    dd -1, 79
    db `procedure SLogicGetTrackPointByIndex(const ind: Integer; var posx, posy: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[224], VA 00692844..0069287E
    dd -1, 49
    db ` function SLogicFrmRotateGetReactionRadius: Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SLogicFrmRotateSetReactionRadius(aradius: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[225], VA 00692880..006928C3
    dd -1, 58
    db `procedure SLogicFrmRotateSetReactionRadius(aradius: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before function SLogicFrmRotateGetStretchRadius: Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[226], VA 006928C4..006928FD
    dd -1, 48
    db ` function SLogicFrmRotateGetStretchRadius: Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SLogicFrmRotateSetStretchRadius(aradius: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SLogicFrmRotateSetStretchRadius(aradius: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[227], VA 00692900..00692942
    dd -1, 57
    db `procedure SLogicFrmRotateSetStretchRadius(aradius: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function SLogicFrmRotateGetUseStretchRadius: Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[228], VA 00692944..00692982
    dd -1, 53
    db ` function SLogicFrmRotateGetUseStretchRadius: Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SLogicFrmRotateSetUseStretchRadius(avalue: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[229], VA 00692984..006929CA
    dd -1, 61
    db `procedure SLogicFrmRotateSetUseStretchRadius(avalue: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function SLogicFrmRotateGetStretchResult: Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[230], VA 006929CC..00692A07
    dd -1, 50
    db ` function SLogicFrmRotateGetStretchResult: Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SLogicFrmRotateGetPosition(var posx: Float; var posy: Float; var posz: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[231], VA 00692A08..00692A68
    dd -1, 87
    db `procedure SLogicFrmRotateGetPosition(var posx: Float; var posy: Float; var posz: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[232], VA 00692A68..00692AA3
    dd -1, 50
    db ` function SLogicFrmRotateGetAlignPosition: Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SLogicFrmRotateSetAlignPosition(avalue: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[233], VA 00692AA4..00692AE7
    dd -1, 58
    db `procedure SLogicFrmRotateSetAlignPosition(avalue: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before function SLogicFrmRotateGetAlignDefDirection: Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[234], VA 00692AE8..00692B27
    dd -1, 54
    db ` function SLogicFrmRotateGetAlignDefDirection: Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SLogicFrmRotateSetAlignDefDirection(avalue: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[235], VA 00692B28..00692B6F
    dd -1, 62
    db `procedure SLogicFrmRotateSetAlignDefDirection(avalue: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before function SLogicFrmRotateGetBlockRadius: Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[236], VA 00692B70..00692BA7
    dd -1, 46
    db ` function SLogicFrmRotateGetBlockRadius: Float`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SLogicFrmRotateSetBlockRadius(aradius: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[237], VA 00692BA8..00692BE8
    dd -1, 55
    db `procedure SLogicFrmRotateSetBlockRadius(aradius: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[238], VA 00692BE8..00692C25
    dd -1, 52
    db ` function SLogicFrmRotateGetSamplingDirRadius: Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SLogicFrmRotateSetSamplingDirRadius(aradius: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SLogicFrmRotateSetSamplingDirRadius(aradius: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[239], VA 00692C28..00692C6E
    dd -1, 61
    db `procedure SLogicFrmRotateSetSamplingDirRadius(aradius: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function SLogicFrmRotateGetDeltaAngle: Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[240], VA 00692C70..00692CA6
    dd -1, 45
    db ` function SLogicFrmRotateGetDeltaAngle: Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SLogicFrmRotateSetDeltaAngle(angle: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[241], VA 00692CA8..00692CE5
    dd -1, 52
    db `procedure SLogicFrmRotateSetDeltaAngle(angle: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SLogicFrmRotateGetDirection(var dirx: Float; var diry: Float; var dirz: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SLogicFrmRotateGetDirection(var dirx: Float; var diry: Float; var dirz: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[242], VA 00692CE8..00692D49
    dd -1, 88
    db `procedure SLogicFrmRotateGetDirection(var dirx: Float; var diry: Float; var dirz: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function SLogicFrmRotateGetFindFreePosition: Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SLogicFrmRotateGetFindFreePosition: Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[243], VA 00692D4C..00692D8A
    dd -1, 53
    db ` function SLogicFrmRotateGetFindFreePosition: Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SLogicFrmRotateSetFindFreePosition(avalue: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[244], VA 00692D8C..00692DD2
    dd -1, 61
    db `procedure SLogicFrmRotateSetFindFreePosition(avalue: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function SLogicFrmRotateGetShift: Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[245], VA 00692DD4..00692E05
    dd -1, 40
    db ` function SLogicFrmRotateGetShift: Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SLogicFrmRotateSetShift(avalue: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SLogicFrmRotateSetShift(avalue: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[246], VA 00692E08..00692E41
    dd -1, 48
    db `procedure SLogicFrmRotateSetShift(avalue: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function SLogicFrmRotateGetRowShift: Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SLogicFrmRotateGetRowShift: Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[247], VA 00692E44..00692E78
    dd -1, 43
    db ` function SLogicFrmRotateGetRowShift: Float`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[248], VA 00692E78..00692EB4
    dd -1, 51
    db `procedure SLogicFrmRotateSetRowShift(avalue: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[249], VA 00692EB4..00692EE8
    dd -1, 43
    db ` function SLogicFrmRotateGetMaxWidth: Float`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[250], VA 00692EE8..00692F24
    dd -1, 51
    db `procedure SLogicFrmRotateSetMaxWidth(avalue: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[251], VA 00692F24..00692F5D
    dd -1, 48
    db ` function SLogicFrmRotateGetMaxGroupsDist: Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SLogicFrmRotateSetMaxGroupsDist(avalue: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SLogicFrmRotateSetMaxGroupsDist(avalue: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[252], VA 00692F60..00692FA1
    dd -1, 56
    db `procedure SLogicFrmRotateSetMaxGroupsDist(avalue: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function SLogicFrmRotateGetMaxGroupsAngle: Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SLogicFrmRotateGetMaxGroupsAngle: Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[253], VA 00692FA4..00692FDE
    dd -1, 49
    db ` function SLogicFrmRotateGetMaxGroupsAngle: Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SLogicFrmRotateSetMaxGroupsAngle(avalue: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[254], VA 00692FE0..00693022
    dd -1, 57
    db `procedure SLogicFrmRotateSetMaxGroupsAngle(avalue: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function SLogicFrmRotateGetUseReflect: Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[255], VA 00693024..0069305C
    dd -1, 47
    db ` function SLogicFrmRotateGetUseReflect: Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[256], VA 0069305C..0069309C
    dd -1, 55
    db `procedure SLogicFrmRotateSetUseReflect(avalue: Boolean)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[257], VA 0069309C..006930D3
    dd -1, 46
    db ` function SLogicFrmRotateGetStaticDir: Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SLogicFrmRotateSetStaticDir(avalue: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[258], VA 006930D4..00693113
    dd -1, 54
    db `procedure SLogicFrmRotateSetStaticDir(avalue: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before function SLogicFrmRotateGetUsePointFormation: Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[259], VA 00693114..00693153
    dd -1, 54
    db ` function SLogicFrmRotateGetUsePointFormation: Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SLogicFrmRotateSetUsePointFormation(avalue: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[260], VA 00693154..0069319B
    dd -1, 62
    db `procedure SLogicFrmRotateSetUsePointFormation(avalue: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before function SLogicFrmRotateGetUseLinesFormation: Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[261], VA 0069319C..006931DB
    dd -1, 54
    db ` function SLogicFrmRotateGetUseLinesFormation: Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SLogicFrmRotateSetUseLinesFormation(avalue: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[262], VA 006931DC..00693223
    dd -1, 62
    db `procedure SLogicFrmRotateSetUseLinesFormation(avalue: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure ClearPlayerGameObjectsByHandle(plhandle: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[263], VA 00693224..00693268
    dd -1, 59
    db `procedure ClearPlayerGameObjectsByHandle(plhandle: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[264], VA 00693268..006932B0
    dd -1, 63
    db ` function GetPlayerCountOfGroupsByName(plname: String): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[265], VA 006932B0..006932FD
    dd -1, 68
    db ` function GetPlayerCountOfGroupsByHandle(plhandle: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetPlayerArmyTagByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; ctag: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetPlayerArmyTagByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; ctag: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[266], VA 00693300..00693374
    dd -1, 107
    db `procedure SetPlayerArmyTagByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; ctag: String)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[267], VA 00693374..006933E2
    dd -1, 101
    db ` function GetPlayerArmyTagByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetPlayerArmyStackCountByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[268], VA 006933E4..0069345A
    dd -1, 109
    db ` function GetPlayerArmyStackCountByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetPlayerArmyStackKeyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; stackindex: Integer; var key: String; var value: String)
; Script API declaration C3ScriptWorld.RegisterPlayers[269], VA 0069345C..00693505
    dd -1, 160
    db `procedure GetPlayerArmyStackKeyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; stackindex: Integer; var key: String; var value: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure FastClearPlayers(const pathdatathreadsafeclean: Boolean) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure FastClearPlayers(const pathdatathreadsafeclean: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[270], VA 00693508..00693553
    dd -1, 66
    db `procedure FastClearPlayers(const pathdatathreadsafeclean: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before function IsExistsGameObjectProperty(const racename: String; const basename: String): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[271], VA 00693554..006935BA
    dd -1, 93
    db ` function IsExistsGameObjectProperty(const racename: String; const basename: String): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetPlayerProgressOnLanByHandle(plhnd: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[272], VA 006935BC..00693606
    dd -1, 65
    db ` function GetPlayerProgressOnLanByHandle(plhnd: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetPlayerProgressOnLanByHandle(plhnd: Integer; val: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[273], VA 00693608..00693657
    dd -1, 70
    db `procedure SetPlayerProgressOnLanByHandle(plhnd: Integer; val: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetPlayerProgressOnEditByHandle(plhnd: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[274], VA 00693658..006936A3
    dd -1, 66
    db ` function GetPlayerProgressOnEditByHandle(plhnd: Integer): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetPlayerProgressOnEditByHandle(plhnd: Integer; val: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[275], VA 006936A4..006936F4
    dd -1, 71
    db `procedure SetPlayerProgressOnEditByHandle(plhnd: Integer; val: Boolean)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[276], VA 006936F4..0069373D
    dd -1, 64
    db ` function GetPlayerProgressOnceByHandle(plhnd: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetPlayerProgressOnceByHandle(plhnd: Integer; val: Boolean) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetPlayerProgressOnceByHandle(plhnd: Integer; val: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[277], VA 00693740..0069378E
    dd -1, 69
    db `procedure SetPlayerProgressOnceByHandle(plhnd: Integer; val: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetPlayerGlobalBeforeSaveStateName(plhnd: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[278], VA 00693790..006937DD
    dd -1, 68
    db ` function GetPlayerGlobalBeforeSaveStateName(plhnd: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetPlayerGlobalBeforeSaveStateName(plhnd: Integer; state: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetPlayerGlobalBeforeSaveStateName(plhnd: Integer; state: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[279], VA 006937E0..00693834
    dd -1, 75
    db `procedure SetPlayerGlobalBeforeSaveStateName(plhnd: Integer; state: String)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[280], VA 00693834..00693880
    dd -1, 67
    db ` function GetPlayerGlobalAfterLoadStateName(plhnd: Integer): String`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[281], VA 00693880..006938D3
    dd -1, 74
    db `procedure SetPlayerGlobalAfterLoadStateName(plhnd: Integer; state: String)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetPlayerGroupsBeforeSaveStateName(plhnd: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[282], VA 006938D4..00693921
    dd -1, 68
    db ` function GetPlayerGroupsBeforeSaveStateName(plhnd: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetPlayerGroupsBeforeSaveStateName(plhnd: Integer; state: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetPlayerGroupsBeforeSaveStateName(plhnd: Integer; state: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[283], VA 00693924..00693978
    dd -1, 75
    db `procedure SetPlayerGroupsBeforeSaveStateName(plhnd: Integer; state: String)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[284], VA 00693978..006939C4
    dd -1, 67
    db ` function GetPlayerGroupsAfterLoadStateName(plhnd: Integer): String`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[285], VA 006939C4..00693A17
    dd -1, 74
    db `procedure SetPlayerGroupsAfterLoadStateName(plhnd: Integer; state: String)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetPlayerProgressSectionMax: Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[286], VA 00693A18..00693A4F
    dd -1, 46
    db ` function GetPlayerProgressSectionMax: Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetPlayerProgressSectionMax(val: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[287], VA 00693A50..00693A8C
    dd -1, 51
    db `procedure SetPlayerProgressSectionMax(val: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[288], VA 00693A8C..00693ADB
    dd -1, 70
    db ` function GetPlayerProgressSectionMaxByHandle(plhnd: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetPlayerProgressSectionMaxByHandle(plhnd: Integer; val: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[289], VA 00693ADC..00693B30
    dd -1, 75
    db `procedure SetPlayerProgressSectionMaxByHandle(plhnd: Integer; val: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[290], VA 00693B30..00693B7D
    dd -1, 68
    db ` function GetPlayerProgressSectionAutoClear(plhnd: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetPlayerProgressSectionAutoClear(plhnd: Integer; val: Boolean) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetPlayerProgressSectionAutoClear(plhnd: Integer; val: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[291], VA 00693B80..00693BD2
    dd -1, 73
    db `procedure SetPlayerProgressSectionAutoClear(plhnd: Integer; val: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetPlayerProgressSectionAutoClearInterval(plhnd: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[292], VA 00693BD4..00693C29
    dd -1, 76
    db ` function GetPlayerProgressSectionAutoClearInterval(plhnd: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetPlayerProgressSectionAutoClearInterval(plhnd, val: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetPlayerProgressSectionAutoClearInterval(plhnd, val: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[293], VA 00693C2C..00693C7D
    dd -1, 72
    db `procedure SetPlayerProgressSectionAutoClearInterval(plhnd, val: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetPlayerProgressSectionCount(plhnd: Integer): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetPlayerProgressSectionCount(plhnd: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[294], VA 00693C80..00693CC9
    dd -1, 64
    db ` function GetPlayerProgressSectionCount(plhnd: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetPlayerProgressSectionIntervalByIndex(plhnd, psindex: Integer): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetPlayerProgressSectionIntervalByIndex(plhnd, psindex: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[295], VA 00693CCC..00693D28
    dd -1, 83
    db ` function GetPlayerProgressSectionIntervalByIndex(plhnd, psindex: Integer): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[296], VA 00693D28..00693D83
    dd -1, 82
    db ` function GetPlayerProgressSectionCountGOByIndex(plhnd, psindex: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function GetPlayerProgressSectionIndexByInterval(plhnd, psinterval: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[297], VA 00693D84..00693DE3
    dd -1, 86
    db ` function GetPlayerProgressSectionIndexByInterval(plhnd, psinterval: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function GetOrAddPlayerProgressSectionByInterval(plhnd, psinterval: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[298], VA 00693DE4..00693E43
    dd -1, 86
    db ` function GetOrAddPlayerProgressSectionByInterval(plhnd, psinterval: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetPlayerProgressSectionOnReachedFuncByIndex(plhnd, psindex: Integer; psfunc: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[299], VA 00693E44..00693EAC
    dd -1, 95
    db `procedure SetPlayerProgressSectionOnReachedFuncByIndex(plhnd, psindex: Integer; psfunc: String)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[300], VA 00693EAC..00693F0C
    dd -1, 87
    db ` function GetPlayerProgressSectionOnReachedFuncByIndex(plhnd, psindex: Integer): String`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[301], VA 00693F0C..00693F71
    dd -1, 92
    db ` function GetPlayerProgressSectionGOHandleByIndex(plhnd, psindex, goindex: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetProgressPlayersThread: Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetProgressPlayersThread: Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[302], VA 00693F74..00693FA8
    dd -1, 43
    db ` function GetProgressPlayersThread: Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[303], VA 00693FA8..00693FE5
    dd -1, 52
    db `procedure SetProgressPlayersThread(const v: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetProgressPlayersPriority: Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetProgressPlayersPriority: Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[304], VA 00693FE8..0069401E
    dd -1, 45
    db ` function GetProgressPlayersPriority: Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetProgressPlayersPriority(const v: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[305], VA 00694020..0069405F
    dd -1, 54
    db `procedure SetProgressPlayersPriority(const v: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetProgressPlayersPerformance: Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[306], VA 00694060..00694097
    dd -1, 46
    db ` function GetProgressPlayersPerformance: Float`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetProgressMaxDisabled(const v: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[307], VA 00694098..006940D3
    dd -1, 50
    db `procedure SetProgressMaxDisabled(const v: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetProgressMaxDisabled: Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterPlayers[308], VA 006940D4..00694106
    dd -1, 41
    db ` function GetProgressMaxDisabled: Boolean`
    db 0
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 0068B7D8 before GetPlayerEnabled
c3_at 0x30eb, 1, push ebp ; VA=00694108
c3_at 0x30ec, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694109
c3_at 0x30ee, 5, call near 0x705944 ; VA=0069410B
c3_at 0x30f3, 5, call near 0x705dbc ; VA=00694110
c3_at 0x30f8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694115
c3_at 0x30fa, 2, je short 0x69412d ; VA=00694117
c3_at 0x30fc, 5, call near 0x705944 ; VA=00694119
c3_at 0x3101, 5, call near 0x705dbc ; VA=0069411E
c3_at 0x3106, 3, mov edx, dword [byte ebp + 8] ; VA=00694123
c3_at 0x3109, 5, call near 0x78f90c ; VA=00694126
c3_at 0x310e, 2, jmp short 0x69412f ; VA=0069412B
c3_at 0x3110, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069412D
c3_at 0x3112, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069412F
c3_at 0x3114, 2, je short 0x69413a ; VA=00694131
c3_at 0x3116, 5, call near 0x78e2f8 ; VA=00694133
c3_at 0x311b, 2, jmp short 0x69413c ; VA=00694138
c3_at 0x311d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069413A
c3_at 0x311f, 1, pop ebp ; VA=0069413C
c3_at 0x3120, 3, ret 4 ; VA=0069413D
c3_at 0x3123, 1, push ebp ; VA=00694140
c3_at 0x3124, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694141
c3_at 0x3126, 5, call near 0x705944 ; VA=00694143
c3_at 0x312b, 5, call near 0x705dbc ; VA=00694148
c3_at 0x3130, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069414D
c3_at 0x3132, 2, je short 0x694165 ; VA=0069414F
c3_at 0x3134, 5, call near 0x705944 ; VA=00694151
c3_at 0x3139, 5, call near 0x705dbc ; VA=00694156
c3_at 0x313e, 3, mov edx, dword [byte ebp + 8] ; VA=0069415B
c3_at 0x3141, 5, call near 0x78f90c ; VA=0069415E
c3_at 0x3146, 2, jmp short 0x694167 ; VA=00694163
c3_at 0x3148, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00694165
c3_at 0x314a, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694167
c3_at 0x314c, 2, je short 0x694171 ; VA=00694169
c3_at 0x314e, 3, mov dl, byte [byte ebp + 0xc] ; VA=0069416B
c3_at 0x3151, 3, mov byte [byte eax + 0x44], dl ; VA=0069416E
c3_at 0x3154, 1, pop ebp ; VA=00694171
c3_at 0x3155, 3, ret 8 ; VA=00694172
    D7_linker_align 3
c3_at 0x315b, 1, push ebp ; VA=00694178
c3_at 0x315c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694179
c3_at 0x315e, 5, call near 0x705944 ; VA=0069417B
c3_at 0x3163, 5, call near 0x705dbc ; VA=00694180
c3_at 0x3168, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694185
c3_at 0x316a, 2, je short 0x69419d ; VA=00694187
c3_at 0x316c, 5, call near 0x705944 ; VA=00694189
c3_at 0x3171, 5, call near 0x705dbc ; VA=0069418E
c3_at 0x3176, 3, mov edx, dword [byte ebp + 8] ; VA=00694193
c3_at 0x3179, 5, call near 0x78f90c ; VA=00694196
c3_at 0x317e, 2, jmp short 0x69419f ; VA=0069419B
c3_at 0x3180, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069419D
c3_at 0x3182, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069419F
c3_at 0x3184, 2, je short 0x6941a8 ; VA=006941A1
c3_at 0x3186, 3, mov al, byte [byte eax + 0x7c] ; VA=006941A3
c3_at 0x3189, 2, jmp short 0x6941aa ; VA=006941A6
c3_at 0x318b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006941A8
c3_at 0x318d, 1, pop ebp ; VA=006941AA
c3_at 0x318e, 3, ret 4 ; VA=006941AB
    D7_linker_align 2
c3_at 0x3193, 1, push ebp ; VA=006941B0
c3_at 0x3194, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006941B1
c3_at 0x3196, 5, call near 0x705944 ; VA=006941B3
c3_at 0x319b, 5, call near 0x705dbc ; VA=006941B8
c3_at 0x31a0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006941BD
c3_at 0x31a2, 2, je short 0x6941d5 ; VA=006941BF
c3_at 0x31a4, 5, call near 0x705944 ; VA=006941C1
c3_at 0x31a9, 5, call near 0x705dbc ; VA=006941C6
c3_at 0x31ae, 3, mov edx, dword [byte ebp + 8] ; VA=006941CB
c3_at 0x31b1, 5, call near 0x78f90c ; VA=006941CE
c3_at 0x31b6, 2, jmp short 0x6941d7 ; VA=006941D3
c3_at 0x31b8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006941D5
c3_at 0x31ba, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006941D7
c3_at 0x31bc, 2, je short 0x6941e1 ; VA=006941D9
c3_at 0x31be, 3, mov dl, byte [byte ebp + 0xc] ; VA=006941DB
c3_at 0x31c1, 3, mov byte [byte eax + 0x7c], dl ; VA=006941DE
c3_at 0x31c4, 1, pop ebp ; VA=006941E1
c3_at 0x31c5, 3, ret 8 ; VA=006941E2
    D7_linker_align 3
c3_at 0x31cb, 1, push ebp ; VA=006941E8
c3_at 0x31cc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006941E9
c3_at 0x31ce, 5, call near 0x705944 ; VA=006941EB
c3_at 0x31d3, 3, mov edx, dword [byte ebp + 8] ; VA=006941F0
c3_at 0x31d6, 5, call near 0x706180 ; VA=006941F3
c3_at 0x31db, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006941F8
c3_at 0x31dd, 2, je short 0x69420a ; VA=006941FA
c3_at 0x31df, 3, mov ecx, dword [byte ebp + 0x10] ; VA=006941FC
c3_at 0x31e2, 3, mov edx, dword [byte ebp + 0xc] ; VA=006941FF
c3_at 0x31e5, 3, mov eax, dword [byte eax + 0x24] ; VA=00694202
c3_at 0x31e8, 5, call near 0x863fd0 ; VA=00694205
c3_at 0x31ed, 1, pop ebp ; VA=0069420A
c3_at 0x31ee, 3, ret 0xc ; VA=0069420B
    D7_linker_align 2
c3_at 0x31f3, 1, push ebp ; VA=00694210
c3_at 0x31f4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694211
c3_at 0x31f6, 1, push ebx ; VA=00694213
c3_at 0x31f7, 1, push esi ; VA=00694214
c3_at 0x31f8, 3, mov esi, dword [byte ebp + 8] ; VA=00694215
c3_at 0x31fb, 5, call near 0x705944 ; VA=00694218
c3_at 0x3200, 3, mov edx, dword [byte ebp + 0xc] ; VA=0069421D
c3_at 0x3203, 5, call near 0x706180 ; VA=00694220
c3_at 0x3208, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00694225
c3_at 0x320a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00694227
c3_at 0x320c, 5, call near 0x405400 ; VA=00694229
c3_at 0x3211, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069422E
c3_at 0x3213, 2, je short 0x69423f ; VA=00694230
c3_at 0x3215, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=00694232
c3_at 0x3217, 3, mov edx, dword [byte ebp + 0x10] ; VA=00694234
c3_at 0x321a, 3, mov eax, dword [byte ebx + 0x24] ; VA=00694237
c3_at 0x321d, 5, call near 0x863fb4 ; VA=0069423A
c3_at 0x3222, 1, pop esi ; VA=0069423F
c3_at 0x3223, 1, pop ebx ; VA=00694240
c3_at 0x3224, 1, pop ebp ; VA=00694241
c3_at 0x3225, 3, ret 0xc ; VA=00694242
    D7_linker_align 3
c3_at 0x322b, 1, push ebp ; VA=00694248
c3_at 0x322c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694249
c3_at 0x322e, 5, call near 0x705944 ; VA=0069424B
c3_at 0x3233, 3, mov edx, dword [byte ebp + 8] ; VA=00694250
c3_at 0x3236, 5, call near 0x706180 ; VA=00694253
c3_at 0x323b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694258
c3_at 0x323d, 2, je short 0x69426a ; VA=0069425A
c3_at 0x323f, 3, mov ecx, dword [byte ebp + 0x10] ; VA=0069425C
c3_at 0x3242, 3, mov edx, dword [byte ebp + 0xc] ; VA=0069425F
c3_at 0x3245, 3, mov eax, dword [byte eax + 0x24] ; VA=00694262
c3_at 0x3248, 5, call near 0x8640f4 ; VA=00694265
c3_at 0x324d, 1, pop ebp ; VA=0069426A
c3_at 0x324e, 3, ret 0xc ; VA=0069426B
    D7_linker_align 2
c3_at 0x3253, 1, push ebp ; VA=00694270
c3_at 0x3254, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694271
c3_at 0x3256, 5, call near 0x705944 ; VA=00694273
c3_at 0x325b, 3, mov edx, dword [byte ebp + 8] ; VA=00694278
c3_at 0x325e, 5, call near 0x706180 ; VA=0069427B
c3_at 0x3263, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694280
c3_at 0x3265, 2, je short 0x694291 ; VA=00694282
c3_at 0x3267, 3, mov edx, dword [byte ebp + 0xc] ; VA=00694284
c3_at 0x326a, 3, mov eax, dword [byte eax + 0x24] ; VA=00694287
c3_at 0x326d, 5, call near 0x86409c ; VA=0069428A
c3_at 0x3272, 2, jmp short 0x694293 ; VA=0069428F
c3_at 0x3274, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00694291
c3_at 0x3276, 1, pop ebp ; VA=00694293
c3_at 0x3277, 3, ret 8 ; VA=00694294
    D7_linker_align 1
c3_at 0x327b, 1, push ebp ; VA=00694298
c3_at 0x327c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694299
c3_at 0x327e, 5, call near 0x705944 ; VA=0069429B
c3_at 0x3283, 3, mov edx, dword [byte ebp + 8] ; VA=006942A0
c3_at 0x3286, 5, call near 0x706180 ; VA=006942A3
c3_at 0x328b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006942A8
c3_at 0x328d, 2, je short 0x6942ba ; VA=006942AA
c3_at 0x328f, 3, push dword [byte ebp + 0x10] ; VA=006942AC
c3_at 0x3292, 3, mov edx, dword [byte ebp + 0xc] ; VA=006942AF
c3_at 0x3295, 3, mov eax, dword [byte eax + 0x24] ; VA=006942B2
c3_at 0x3298, 5, call near 0x864040 ; VA=006942B5
c3_at 0x329d, 1, pop ebp ; VA=006942BA
c3_at 0x329e, 3, ret 0xc ; VA=006942BB
    D7_linker_align 2
c3_at 0x32a3, 1, push ebp ; VA=006942C0
c3_at 0x32a4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006942C1
c3_at 0x32a6, 1, push ecx ; VA=006942C3
c3_at 0x32a7, 5, call near 0x705944 ; VA=006942C4
c3_at 0x32ac, 3, mov edx, dword [byte ebp + 8] ; VA=006942C9
c3_at 0x32af, 5, call near 0x706180 ; VA=006942CC
c3_at 0x32b4, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006942D1
c3_at 0x32b6, 3, mov dword [byte ebp - 4], edx ; VA=006942D3
c3_at 0x32b9, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006942D6
c3_at 0x32bb, 2, je short 0x6942e9 ; VA=006942D8
c3_at 0x32bd, 3, mov edx, dword [byte ebp + 0xc] ; VA=006942DA
c3_at 0x32c0, 3, mov eax, dword [byte eax + 0x24] ; VA=006942DD
c3_at 0x32c3, 5, call near 0x863fdc ; VA=006942E0
c3_at 0x32c8, 3, fstp dword [byte ebp - 4] ; VA=006942E5
c3_at 0x32cb, 1, wait ; VA=006942E8
c3_at 0x32cc, 3, fld dword [byte ebp - 4] ; VA=006942E9
c3_at 0x32cf, 1, pop ecx ; VA=006942EC
c3_at 0x32d0, 1, pop ebp ; VA=006942ED
c3_at 0x32d1, 3, ret 8 ; VA=006942EE
    D7_linker_align 3
c3_at 0x32d7, 1, push ebp ; VA=006942F4
c3_at 0x32d8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006942F5
c3_at 0x32da, 5, call near 0x705944 ; VA=006942F7
c3_at 0x32df, 3, mov edx, dword [byte ebp + 8] ; VA=006942FC
c3_at 0x32e2, 5, call near 0x706180 ; VA=006942FF
c3_at 0x32e7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694304
c3_at 0x32e9, 2, je short 0x694315 ; VA=00694306
c3_at 0x32eb, 3, mov edx, dword [byte ebp + 0xc] ; VA=00694308
c3_at 0x32ee, 3, mov eax, dword [byte eax + 0x24] ; VA=0069430B
c3_at 0x32f1, 5, call near 0x86414c ; VA=0069430E
c3_at 0x32f6, 2, jmp short 0x694317 ; VA=00694313
c3_at 0x32f8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00694315
c3_at 0x32fa, 1, pop ebp ; VA=00694317
c3_at 0x32fb, 3, ret 8 ; VA=00694318
    D7_linker_align 1
c3_at 0x32ff, 1, push ebp ; VA=0069431C
c3_at 0x3300, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069431D
c3_at 0x3302, 5, call near 0x705944 ; VA=0069431F
c3_at 0x3307, 3, mov edx, dword [byte ebp + 8] ; VA=00694324
c3_at 0x330a, 5, call near 0x706180 ; VA=00694327
c3_at 0x330f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069432C
c3_at 0x3311, 2, je short 0x69433e ; VA=0069432E
c3_at 0x3313, 3, mov cl, byte [byte ebp + 0x10] ; VA=00694330
c3_at 0x3316, 3, mov edx, dword [byte ebp + 0xc] ; VA=00694333
c3_at 0x3319, 3, mov eax, dword [byte eax + 0x24] ; VA=00694336
c3_at 0x331c, 5, call near 0x8641d8 ; VA=00694339
c3_at 0x3321, 1, pop ebp ; VA=0069433E
c3_at 0x3322, 3, ret 0xc ; VA=0069433F
    D7_linker_align 2
c3_at 0x3327, 1, push ebp ; VA=00694344
c3_at 0x3328, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694345
c3_at 0x332a, 5, call near 0x705944 ; VA=00694347
c3_at 0x332f, 3, mov edx, dword [byte ebp + 8] ; VA=0069434C
c3_at 0x3332, 5, call near 0x706180 ; VA=0069434F
c3_at 0x3337, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694354
c3_at 0x3339, 2, je short 0x694366 ; VA=00694356
c3_at 0x333b, 3, mov ecx, dword [byte ebp + 0x10] ; VA=00694358
c3_at 0x333e, 3, mov edx, dword [byte ebp + 0xc] ; VA=0069435B
c3_at 0x3341, 3, mov eax, dword [byte eax + 0x24] ; VA=0069435E
c3_at 0x3344, 5, call near 0x86422c ; VA=00694361
c3_at 0x3349, 1, pop ebp ; VA=00694366
c3_at 0x334a, 3, ret 0xc ; VA=00694367
    D7_linker_align 2
c3_at 0x334f, 1, push ebp ; VA=0069436C
c3_at 0x3350, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069436D
c3_at 0x3352, 1, push ebx ; VA=0069436F
c3_at 0x3353, 1, push esi ; VA=00694370
c3_at 0x3354, 3, mov esi, dword [byte ebp + 8] ; VA=00694371
c3_at 0x3357, 5, call near 0x705944 ; VA=00694374
c3_at 0x335c, 3, mov edx, dword [byte ebp + 0xc] ; VA=00694379
c3_at 0x335f, 5, call near 0x706180 ; VA=0069437C
c3_at 0x3364, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00694381
c3_at 0x3366, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00694383
c3_at 0x3368, 2, je short 0x694396 ; VA=00694385
c3_at 0x336a, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=00694387
c3_at 0x336c, 3, mov edx, dword [byte ebp + 0x10] ; VA=00694389
c3_at 0x336f, 3, mov eax, dword [byte ebx + 0x24] ; VA=0069438C
c3_at 0x3372, 5, call near 0x864210 ; VA=0069438F
c3_at 0x3377, 2, jmp short 0x69439d ; VA=00694394
c3_at 0x3379, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00694396
c3_at 0x337b, 5, call near 0x405400 ; VA=00694398
c3_at 0x3380, 1, pop esi ; VA=0069439D
c3_at 0x3381, 1, pop ebx ; VA=0069439E
c3_at 0x3382, 1, pop ebp ; VA=0069439F
c3_at 0x3383, 3, ret 0xc ; VA=006943A0
    D7_linker_align 1
c3_at 0x3387, 1, push ebp ; VA=006943A4
c3_at 0x3388, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006943A5
c3_at 0x338a, 5, call near 0x705944 ; VA=006943A7
c3_at 0x338f, 3, mov edx, dword [byte ebp + 8] ; VA=006943AC
c3_at 0x3392, 5, call near 0x706180 ; VA=006943AF
c3_at 0x3397, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006943B4
c3_at 0x3399, 2, je short 0x6943c5 ; VA=006943B6
c3_at 0x339b, 3, mov edx, dword [byte ebp + 0xc] ; VA=006943B8
c3_at 0x339e, 3, mov eax, dword [byte eax + 0x24] ; VA=006943BB
c3_at 0x33a1, 5, call near 0x8642f8 ; VA=006943BE
c3_at 0x33a6, 2, jmp short 0x6943c7 ; VA=006943C3
c3_at 0x33a8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006943C5
c3_at 0x33aa, 1, pop ebp ; VA=006943C7
c3_at 0x33ab, 3, ret 8 ; VA=006943C8
    D7_linker_align 1
c3_at 0x33af, 1, push ebp ; VA=006943CC
c3_at 0x33b0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006943CD
c3_at 0x33b2, 5, call near 0x705944 ; VA=006943CF
c3_at 0x33b7, 3, mov edx, dword [byte ebp + 8] ; VA=006943D4
c3_at 0x33ba, 5, call near 0x706180 ; VA=006943D7
c3_at 0x33bf, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006943DC
c3_at 0x33c1, 2, je short 0x6943ee ; VA=006943DE
c3_at 0x33c3, 3, mov ecx, dword [byte ebp + 0x10] ; VA=006943E0
c3_at 0x33c6, 3, mov edx, dword [byte ebp + 0xc] ; VA=006943E3
c3_at 0x33c9, 3, mov eax, dword [byte eax + 0x24] ; VA=006943E6
c3_at 0x33cc, 5, call near 0x864350 ; VA=006943E9
c3_at 0x33d1, 1, pop ebp ; VA=006943EE
c3_at 0x33d2, 3, ret 0xc ; VA=006943EF
    D7_linker_align 2
c3_at 0x33d7, 1, push ebp ; VA=006943F4
c3_at 0x33d8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006943F5
c3_at 0x33da, 1, push ecx ; VA=006943F7
c3_at 0x33db, 5, call near 0x705944 ; VA=006943F8
c3_at 0x33e0, 3, mov edx, dword [byte ebp + 8] ; VA=006943FD
c3_at 0x33e3, 5, call near 0x706180 ; VA=00694400
c3_at 0x33e8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694405
c3_at 0x33ea, 2, je short 0x69441a ; VA=00694407
c3_at 0x33ec, 3, mov edx, dword [byte ebp + 0xc] ; VA=00694409
c3_at 0x33ef, 3, mov eax, dword [byte eax + 0x24] ; VA=0069440C
c3_at 0x33f2, 5, call near 0x864238 ; VA=0069440F
c3_at 0x33f7, 3, fstp dword [byte ebp - 4] ; VA=00694414
c3_at 0x33fa, 1, wait ; VA=00694417
c3_at 0x33fb, 2, jmp short 0x69441f ; VA=00694418
c3_at 0x33fd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069441A
c3_at 0x33ff, 3, mov dword [byte ebp - 4], eax ; VA=0069441C
c3_at 0x3402, 3, fld dword [byte ebp - 4] ; VA=0069441F
c3_at 0x3405, 1, pop ecx ; VA=00694422
c3_at 0x3406, 1, pop ebp ; VA=00694423
c3_at 0x3407, 3, ret 8 ; VA=00694424
    D7_linker_align 1
c3_at 0x340b, 1, push ebp ; VA=00694428
c3_at 0x340c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694429
c3_at 0x340e, 5, call near 0x705944 ; VA=0069442B
c3_at 0x3413, 3, mov edx, dword [byte ebp + 8] ; VA=00694430
c3_at 0x3416, 5, call near 0x706180 ; VA=00694433
c3_at 0x341b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694438
c3_at 0x341d, 2, je short 0x69444a ; VA=0069443A
c3_at 0x341f, 3, push dword [byte ebp + 0x10] ; VA=0069443C
c3_at 0x3422, 3, mov edx, dword [byte ebp + 0xc] ; VA=0069443F
c3_at 0x3425, 3, mov eax, dword [byte eax + 0x24] ; VA=00694442
c3_at 0x3428, 5, call near 0x86429c ; VA=00694445
c3_at 0x342d, 1, pop ebp ; VA=0069444A
c3_at 0x342e, 3, ret 0xc ; VA=0069444B
    D7_linker_align 2
c3_at 0x3433, 1, push ebp ; VA=00694450
c3_at 0x3434, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694451
c3_at 0x3436, 5, call near 0x705944 ; VA=00694453
c3_at 0x343b, 3, mov edx, dword [byte ebp + 8] ; VA=00694458
c3_at 0x343e, 5, call near 0x706180 ; VA=0069445B
c3_at 0x3443, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694460
c3_at 0x3445, 2, je short 0x694471 ; VA=00694462
c3_at 0x3447, 3, mov edx, dword [byte ebp + 0xc] ; VA=00694464
c3_at 0x344a, 3, mov eax, dword [byte eax + 0x24] ; VA=00694467
c3_at 0x344d, 5, call near 0x8643a8 ; VA=0069446A
c3_at 0x3452, 2, jmp short 0x694473 ; VA=0069446F
c3_at 0x3454, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00694471
c3_at 0x3456, 1, pop ebp ; VA=00694473
c3_at 0x3457, 3, ret 8 ; VA=00694474
    D7_linker_align 1
c3_at 0x345b, 1, push ebp ; VA=00694478
c3_at 0x345c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694479
c3_at 0x345e, 5, call near 0x705944 ; VA=0069447B
c3_at 0x3463, 3, mov edx, dword [byte ebp + 8] ; VA=00694480
c3_at 0x3466, 5, call near 0x706180 ; VA=00694483
c3_at 0x346b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694488
c3_at 0x346d, 2, je short 0x69449a ; VA=0069448A
c3_at 0x346f, 3, mov cl, byte [byte ebp + 0x10] ; VA=0069448C
c3_at 0x3472, 3, mov edx, dword [byte ebp + 0xc] ; VA=0069448F
c3_at 0x3475, 3, mov eax, dword [byte eax + 0x24] ; VA=00694492
c3_at 0x3478, 5, call near 0x86444c ; VA=00694495
c3_at 0x347d, 1, pop ebp ; VA=0069449A
c3_at 0x347e, 3, ret 0xc ; VA=0069449B
    D7_linker_align 2
c3_at 0x3483, 1, push ebp ; VA=006944A0
c3_at 0x3484, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006944A1
c3_at 0x3486, 2, push strict byte 0 ; VA=006944A3
c3_at 0x3488, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006944A5
c3_at 0x348a, 1, push ebp ; VA=006944A7
c3_at 0x348b, 5, push strict dword 0x6944f0 ; VA=006944A8
c3_at 0x3490, 3, push dword fs:[eax] ; VA=006944AD
c3_at 0x3493, 3, mov dword fs:[eax], esp ; VA=006944B0
c3_at 0x3496, 3, lea eax, [byte ebp - 4] ; VA=006944B3
c3_at 0x3499, 3, mov edx, dword [byte ebp + 0xc] ; VA=006944B6
c3_at 0x349c, 5, call near 0x405498 ; VA=006944B9
c3_at 0x34a1, 5, call near 0x705944 ; VA=006944BE
c3_at 0x34a6, 3, mov edx, dword [byte ebp + 8] ; VA=006944C3
c3_at 0x34a9, 5, call near 0x706180 ; VA=006944C6
c3_at 0x34ae, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006944CB
c3_at 0x34b0, 2, je short 0x6944da ; VA=006944CD
c3_at 0x34b2, 3, mov edx, dword [byte ebp - 4] ; VA=006944CF
c3_at 0x34b5, 3, mov eax, dword [byte eax + 0x24] ; VA=006944D2
c3_at 0x34b8, 5, call near 0x8638e0 ; VA=006944D5
c3_at 0x34bd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006944DA
c3_at 0x34bf, 1, pop edx ; VA=006944DC
c3_at 0x34c0, 1, pop ecx ; VA=006944DD
c3_at 0x34c1, 1, pop ecx ; VA=006944DE
c3_at 0x34c2, 3, mov dword fs:[eax], edx ; VA=006944DF
c3_at 0x34c5, 5, push strict dword 0x6944f7 ; VA=006944E2
c3_at 0x34ca, 3, lea eax, [byte ebp - 4] ; VA=006944E7
c3_at 0x34cd, 5, call near 0x405400 ; VA=006944EA
c3_at 0x34d2, 1, ret ; VA=006944EF
c3_at 0x34d3, 5, jmp near 0x404d1c ; VA=006944F0
c3_at 0x34d8, 2, jmp short 0x6944e7 ; VA=006944F5
c3_at 0x34da, 1, pop ecx ; VA=006944F7
c3_at 0x34db, 1, pop ebp ; VA=006944F8
c3_at 0x34dc, 3, ret 8 ; VA=006944F9
c3_at 0x34df, 1, push ebp ; VA=006944FC
c3_at 0x34e0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006944FD
c3_at 0x34e2, 1, push ebx ; VA=006944FF
c3_at 0x34e3, 1, push esi ; VA=00694500
c3_at 0x34e4, 3, mov esi, dword [byte ebp + 8] ; VA=00694501
c3_at 0x34e7, 5, call near 0x705944 ; VA=00694504
c3_at 0x34ec, 5, call near 0x705dbc ; VA=00694509
c3_at 0x34f1, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069450E
c3_at 0x34f3, 2, je short 0x694528 ; VA=00694510
c3_at 0x34f5, 5, call near 0x705944 ; VA=00694512
c3_at 0x34fa, 5, call near 0x705dbc ; VA=00694517
c3_at 0x34ff, 3, mov edx, dword [byte ebp + 0xc] ; VA=0069451C
c3_at 0x3502, 5, call near 0x78f90c ; VA=0069451F
c3_at 0x3507, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00694524
c3_at 0x3509, 2, jmp short 0x69452a ; VA=00694526
c3_at 0x350b, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00694528
c3_at 0x350d, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069452A
c3_at 0x350f, 2, je short 0x69453a ; VA=0069452C
c3_at 0x3511, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0069452E
c3_at 0x3513, 3, mov al, byte [byte ebx + 0x1c] ; VA=00694530
c3_at 0x3516, 5, call near 0x846dc4 ; VA=00694533
c3_at 0x351b, 2, jmp short 0x694543 ; VA=00694538
c3_at 0x351d, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0069453A
c3_at 0x351f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069453C
c3_at 0x3521, 5, call near 0x846dc4 ; VA=0069453E
c3_at 0x3526, 1, pop esi ; VA=00694543
c3_at 0x3527, 1, pop ebx ; VA=00694544
c3_at 0x3528, 1, pop ebp ; VA=00694545
c3_at 0x3529, 3, ret 8 ; VA=00694546
    D7_linker_align 3
c3_at 0x352f, 1, push ebp ; VA=0069454C
c3_at 0x3530, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069454D
c3_at 0x3532, 1, push ebx ; VA=0069454F
c3_at 0x3533, 5, call near 0x705944 ; VA=00694550
c3_at 0x3538, 5, call near 0x705dbc ; VA=00694555
c3_at 0x353d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069455A
c3_at 0x353f, 2, je short 0x694574 ; VA=0069455C
c3_at 0x3541, 5, call near 0x705944 ; VA=0069455E
c3_at 0x3546, 5, call near 0x705dbc ; VA=00694563
c3_at 0x354b, 3, mov edx, dword [byte ebp + 8] ; VA=00694568
c3_at 0x354e, 5, call near 0x78f90c ; VA=0069456B
c3_at 0x3553, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00694570
c3_at 0x3555, 2, jmp short 0x694576 ; VA=00694572
c3_at 0x3557, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00694574
c3_at 0x3559, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00694576
c3_at 0x355b, 2, je short 0x69458b ; VA=00694578
c3_at 0x355d, 3, mov eax, dword [byte ebp + 0xc] ; VA=0069457A
c3_at 0x3560, 5, call near 0x846de4 ; VA=0069457D
c3_at 0x3565, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00694582
c3_at 0x3567, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00694584
c3_at 0x3569, 5, call near 0x78e444 ; VA=00694586
c3_at 0x356e, 1, pop ebx ; VA=0069458B
c3_at 0x356f, 1, pop ebp ; VA=0069458C
c3_at 0x3570, 3, ret 8 ; VA=0069458D
c3_at 0x3573, 1, push ebp ; VA=00694590
c3_at 0x3574, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694591
c3_at 0x3576, 1, push ebx ; VA=00694593
c3_at 0x3577, 1, push esi ; VA=00694594
c3_at 0x3578, 3, mov esi, dword [byte ebp + 8] ; VA=00694595
c3_at 0x357b, 5, call near 0x705944 ; VA=00694598
c3_at 0x3580, 3, mov edx, dword [byte ebp + 0xc] ; VA=0069459D
c3_at 0x3583, 5, call near 0x706180 ; VA=006945A0
c3_at 0x3588, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006945A5
c3_at 0x358a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006945A7
c3_at 0x358c, 2, je short 0x6945b7 ; VA=006945A9
c3_at 0x358e, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006945AB
c3_at 0x3590, 3, mov al, byte [byte ebx + 0x1c] ; VA=006945AD
c3_at 0x3593, 5, call near 0x846dc4 ; VA=006945B0
c3_at 0x3598, 2, jmp short 0x6945c0 ; VA=006945B5
c3_at 0x359a, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006945B7
c3_at 0x359c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006945B9
c3_at 0x359e, 5, call near 0x846dc4 ; VA=006945BB
c3_at 0x35a3, 1, pop esi ; VA=006945C0
c3_at 0x35a4, 1, pop ebx ; VA=006945C1
c3_at 0x35a5, 1, pop ebp ; VA=006945C2
c3_at 0x35a6, 3, ret 8 ; VA=006945C3
    D7_linker_align 2
c3_at 0x35ab, 1, push ebp ; VA=006945C8
c3_at 0x35ac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006945C9
c3_at 0x35ae, 1, push ebx ; VA=006945CB
c3_at 0x35af, 5, call near 0x705944 ; VA=006945CC
c3_at 0x35b4, 3, mov edx, dword [byte ebp + 8] ; VA=006945D1
c3_at 0x35b7, 5, call near 0x706180 ; VA=006945D4
c3_at 0x35bc, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006945D9
c3_at 0x35be, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006945DB
c3_at 0x35c0, 2, je short 0x6945f0 ; VA=006945DD
c3_at 0x35c2, 3, mov eax, dword [byte ebp + 0xc] ; VA=006945DF
c3_at 0x35c5, 5, call near 0x846de4 ; VA=006945E2
c3_at 0x35ca, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006945E7
c3_at 0x35cc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006945E9
c3_at 0x35ce, 5, call near 0x78e444 ; VA=006945EB
c3_at 0x35d3, 1, pop ebx ; VA=006945F0
c3_at 0x35d4, 1, pop ebp ; VA=006945F1
c3_at 0x35d5, 3, ret 8 ; VA=006945F2
    D7_linker_align 3
c3_at 0x35db, 1, push ebp ; VA=006945F8
c3_at 0x35dc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006945F9
c3_at 0x35de, 5, call near 0x705944 ; VA=006945FB
c3_at 0x35e3, 3, mov edx, dword [byte ebp + 8] ; VA=00694600
c3_at 0x35e6, 5, call near 0x706180 ; VA=00694603
c3_at 0x35eb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694608
c3_at 0x35ed, 2, je short 0x694612 ; VA=0069460A
c3_at 0x35ef, 4, movzx eax, byte [byte eax + 0x1c] ; VA=0069460C
c3_at 0x35f3, 2, jmp short 0x694614 ; VA=00694610
c3_at 0x35f5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00694612
c3_at 0x35f7, 1, pop ebp ; VA=00694614
c3_at 0x35f8, 3, ret 4 ; VA=00694615
c3_at 0x35fb, 1, push ebp ; VA=00694618
c3_at 0x35fc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694619
c3_at 0x35fe, 5, call near 0x705944 ; VA=0069461B
c3_at 0x3603, 3, mov edx, dword [byte ebp + 8] ; VA=00694620
c3_at 0x3606, 5, call near 0x706180 ; VA=00694623
c3_at 0x360b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694628
c3_at 0x360d, 2, je short 0x694634 ; VA=0069462A
c3_at 0x360f, 3, mov dl, byte [byte ebp + 0xc] ; VA=0069462C
c3_at 0x3612, 5, call near 0x78e444 ; VA=0069462F
c3_at 0x3617, 1, pop ebp ; VA=00694634
c3_at 0x3618, 3, ret 8 ; VA=00694635
c3_at 0x361b, 1, push ebp ; VA=00694638
c3_at 0x361c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694639
c3_at 0x361e, 1, push ebx ; VA=0069463B
c3_at 0x361f, 1, push esi ; VA=0069463C
c3_at 0x3620, 1, push edi ; VA=0069463D
c3_at 0x3621, 5, call near 0x705944 ; VA=0069463E
c3_at 0x3626, 5, call near 0x705dbc ; VA=00694643
c3_at 0x362b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694648
c3_at 0x362d, 2, je short 0x694662 ; VA=0069464A
c3_at 0x362f, 5, call near 0x705944 ; VA=0069464C
c3_at 0x3634, 5, call near 0x705dbc ; VA=00694651
c3_at 0x3639, 3, mov edx, dword [byte ebp + 8] ; VA=00694656
c3_at 0x363c, 5, call near 0x78f90c ; VA=00694659
c3_at 0x3641, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0069465E
c3_at 0x3643, 2, jmp short 0x694664 ; VA=00694660
c3_at 0x3645, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=00694662
c3_at 0x3647, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00694664
c3_at 0x3649, 2, je short 0x69468e ; VA=00694666
c3_at 0x364b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00694668
c3_at 0x364d, 5, call near 0x78edec ; VA=0069466A
c3_at 0x3652, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069466F
c3_at 0x3654, 1, dec ebx ; VA=00694671
c3_at 0x3655, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00694672
c3_at 0x3657, 2, jl short 0x69468e ; VA=00694674
c3_at 0x3659, 1, inc ebx ; VA=00694676
c3_at 0x365a, 2, c3rr 0x33, edi, edi ; xor edi, edi ; VA=00694677
c3_at 0x365c, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00694679
c3_at 0x365e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0069467B
c3_at 0x3660, 5, call near 0x78e3e8 ; VA=0069467D
c3_at 0x3665, 3, mov edx, dword [byte ebp + 0xc] ; VA=00694682
c3_at 0x3668, 5, call near 0x7ca2fc ; VA=00694685
c3_at 0x366d, 1, inc edi ; VA=0069468A
c3_at 0x366e, 1, dec ebx ; VA=0069468B
c3_at 0x366f, 2, jne short 0x694679 ; VA=0069468C
c3_at 0x3671, 1, pop edi ; VA=0069468E
c3_at 0x3672, 1, pop esi ; VA=0069468F
c3_at 0x3673, 1, pop ebx ; VA=00694690
c3_at 0x3674, 1, pop ebp ; VA=00694691
c3_at 0x3675, 3, ret 8 ; VA=00694692
    D7_linker_align 3
c3_at 0x367b, 1, push ebp ; VA=00694698
c3_at 0x367c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694699
c3_at 0x367e, 2, push strict byte 0 ; VA=0069469B
c3_at 0x3680, 2, push strict byte 0 ; VA=0069469D
c3_at 0x3682, 1, push ebx ; VA=0069469F
c3_at 0x3683, 1, push esi ; VA=006946A0
c3_at 0x3684, 1, push edi ; VA=006946A1
c3_at 0x3685, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006946A2
c3_at 0x3687, 1, push ebp ; VA=006946A4
c3_at 0x3688, 5, push strict dword 0x694746 ; VA=006946A5
c3_at 0x368d, 3, push dword fs:[eax] ; VA=006946AA
c3_at 0x3690, 3, mov dword fs:[eax], esp ; VA=006946AD
c3_at 0x3693, 3, lea eax, [byte ebp - 4] ; VA=006946B0
c3_at 0x3696, 3, mov edx, dword [byte ebp + 0x10] ; VA=006946B3
c3_at 0x3699, 5, call near 0x405498 ; VA=006946B6
c3_at 0x369e, 5, call near 0x705944 ; VA=006946BB
c3_at 0x36a3, 5, call near 0x705dbc ; VA=006946C0
c3_at 0x36a8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006946C5
c3_at 0x36aa, 2, je short 0x6946df ; VA=006946C7
c3_at 0x36ac, 5, call near 0x705944 ; VA=006946C9
c3_at 0x36b1, 5, call near 0x705dbc ; VA=006946CE
c3_at 0x36b6, 3, mov edx, dword [byte ebp + 8] ; VA=006946D3
c3_at 0x36b9, 5, call near 0x78f90c ; VA=006946D6
c3_at 0x36be, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006946DB
c3_at 0x36c0, 2, jmp short 0x6946e1 ; VA=006946DD
c3_at 0x36c2, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006946DF
c3_at 0x36c4, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006946E1
c3_at 0x36c6, 2, je short 0x69472b ; VA=006946E3
c3_at 0x36c8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006946E5
c3_at 0x36ca, 5, call near 0x78edec ; VA=006946E7
c3_at 0x36cf, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=006946EC
c3_at 0x36d1, 1, dec edi ; VA=006946EE
c3_at 0x36d2, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=006946EF
c3_at 0x36d4, 2, jl short 0x69472b ; VA=006946F1
c3_at 0x36d6, 1, inc edi ; VA=006946F3
c3_at 0x36d7, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=006946F4
c3_at 0x36d9, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006946F6
c3_at 0x36db, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006946F8
c3_at 0x36dd, 5, call near 0x78e3e8 ; VA=006946FA
c3_at 0x36e2, 3, lea edx, [byte ebp - 8] ; VA=006946FF
c3_at 0x36e5, 5, call near 0x7c7db8 ; VA=00694702
c3_at 0x36ea, 3, mov eax, dword [byte ebp - 8] ; VA=00694707
c3_at 0x36ed, 3, mov edx, dword [byte ebp - 4] ; VA=0069470A
c3_at 0x36f0, 5, call near 0x40be30 ; VA=0069470D
c3_at 0x36f5, 2, c3rr 0x84, al, al ; test al, al ; VA=00694712
c3_at 0x36f7, 2, je short 0x694727 ; VA=00694714
c3_at 0x36f9, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00694716
c3_at 0x36fb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00694718
c3_at 0x36fd, 5, call near 0x78e3e8 ; VA=0069471A
c3_at 0x3702, 3, mov edx, dword [byte ebp + 0x10] ; VA=0069471F
c3_at 0x3705, 5, call near 0x7ca2fc ; VA=00694722
c3_at 0x370a, 1, inc esi ; VA=00694727
c3_at 0x370b, 1, dec edi ; VA=00694728
c3_at 0x370c, 2, jne short 0x6946f6 ; VA=00694729
c3_at 0x370e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069472B
c3_at 0x3710, 1, pop edx ; VA=0069472D
c3_at 0x3711, 1, pop ecx ; VA=0069472E
c3_at 0x3712, 1, pop ecx ; VA=0069472F
c3_at 0x3713, 3, mov dword fs:[eax], edx ; VA=00694730
c3_at 0x3716, 5, push strict dword 0x69474d ; VA=00694733
c3_at 0x371b, 3, lea eax, [byte ebp - 8] ; VA=00694738
c3_at 0x371e, 5, mov edx, strict dword 2 ; VA=0069473B
c3_at 0x3723, 5, call near 0x405424 ; VA=00694740
c3_at 0x3728, 1, ret ; VA=00694745
c3_at 0x3729, 5, jmp near 0x404d1c ; VA=00694746
c3_at 0x372e, 2, jmp short 0x694738 ; VA=0069474B
c3_at 0x3730, 1, pop edi ; VA=0069474D
c3_at 0x3731, 1, pop esi ; VA=0069474E
c3_at 0x3732, 1, pop ebx ; VA=0069474F
c3_at 0x3733, 1, pop ecx ; VA=00694750
c3_at 0x3734, 1, pop ecx ; VA=00694751
c3_at 0x3735, 1, pop ebp ; VA=00694752
c3_at 0x3736, 3, ret 0xc ; VA=00694753
    D7_linker_align 2
c3_at 0x373b, 1, push ebp ; VA=00694758
c3_at 0x373c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694759
c3_at 0x373e, 5, call near 0x705944 ; VA=0069475B
c3_at 0x3743, 5, call near 0x705dbc ; VA=00694760
c3_at 0x3748, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694765
c3_at 0x374a, 2, je short 0x69477d ; VA=00694767
c3_at 0x374c, 5, call near 0x705944 ; VA=00694769
c3_at 0x3751, 5, call near 0x705dbc ; VA=0069476E
c3_at 0x3756, 3, mov edx, dword [byte ebp + 8] ; VA=00694773
c3_at 0x3759, 5, call near 0x78f90c ; VA=00694776
c3_at 0x375e, 2, jmp short 0x69477f ; VA=0069477B
c3_at 0x3760, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069477D
c3_at 0x3762, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069477F
c3_at 0x3764, 2, je short 0x69478a ; VA=00694781
c3_at 0x3766, 5, call near 0x78edec ; VA=00694783
c3_at 0x376b, 2, jmp short 0x69478c ; VA=00694788
c3_at 0x376d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069478A
c3_at 0x376f, 1, pop ebp ; VA=0069478C
c3_at 0x3770, 3, ret 4 ; VA=0069478D
c3_at 0x3773, 1, push ebp ; VA=00694790
c3_at 0x3774, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694791
c3_at 0x3776, 3, add esp, strict byte -0xc ; VA=00694793
c3_at 0x3779, 1, push ebx ; VA=00694796
c3_at 0x377a, 1, push esi ; VA=00694797
c3_at 0x377b, 3, mov esi, dword [byte ebp + 8] ; VA=00694798
c3_at 0x377e, 5, call near 0x705944 ; VA=0069479B
c3_at 0x3783, 5, call near 0x705dbc ; VA=006947A0
c3_at 0x3788, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006947A5
c3_at 0x378a, 2, je short 0x6947bf ; VA=006947A7
c3_at 0x378c, 5, call near 0x705944 ; VA=006947A9
c3_at 0x3791, 5, call near 0x705dbc ; VA=006947AE
c3_at 0x3796, 3, mov edx, dword [byte ebp + 0xc] ; VA=006947B3
c3_at 0x3799, 5, call near 0x78f90c ; VA=006947B6
c3_at 0x379e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006947BB
c3_at 0x37a0, 2, jmp short 0x6947c1 ; VA=006947BD
c3_at 0x37a2, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006947BF
c3_at 0x37a4, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006947C1
c3_at 0x37a6, 5, call near 0x405400 ; VA=006947C3
c3_at 0x37ab, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006947C8
c3_at 0x37ad, 2, je short 0x69480c ; VA=006947CA
c3_at 0x37af, 3, mov eax, dword [byte ebp + 0x18] ; VA=006947CC
c3_at 0x37b2, 3, mov dword [byte ebp - 0xc], eax ; VA=006947CF
c3_at 0x37b5, 3, mov eax, dword [byte ebp + 0x1c] ; VA=006947D2
c3_at 0x37b8, 3, mov dword [byte ebp - 8], eax ; VA=006947D5
c3_at 0x37bb, 3, mov eax, dword [byte ebp + 0x20] ; VA=006947D8
c3_at 0x37be, 3, mov dword [byte ebp - 4], eax ; VA=006947DB
c3_at 0x37c1, 3, lea eax, [byte ebp - 0xc] ; VA=006947DE
c3_at 0x37c4, 1, push eax ; VA=006947E1
c3_at 0x37c5, 2, push strict byte 0 ; VA=006947E2
c3_at 0x37c7, 2, push strict byte 0 ; VA=006947E4
c3_at 0x37c9, 2, push strict byte 0 ; VA=006947E6
c3_at 0x37cb, 2, push strict byte 0 ; VA=006947E8
c3_at 0x37cd, 2, push strict byte 0 ; VA=006947EA
c3_at 0x37cf, 2, push strict byte 0 ; VA=006947EC
c3_at 0x37d1, 2, push strict byte 0 ; VA=006947EE
c3_at 0x37d3, 3, mov ecx, dword [byte ebp + 0x14] ; VA=006947F0
c3_at 0x37d6, 3, mov edx, dword [byte ebp + 0x10] ; VA=006947F3
c3_at 0x37d9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006947F6
c3_at 0x37db, 5, call near 0x78ec3c ; VA=006947F8
c3_at 0x37e0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006947FD
c3_at 0x37e2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006947FF
c3_at 0x37e4, 2, je short 0x69480c ; VA=00694801
c3_at 0x37e6, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00694803
c3_at 0x37e8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00694805
c3_at 0x37ea, 5, call near 0x7c7d48 ; VA=00694807
c3_at 0x37ef, 1, pop esi ; VA=0069480C
c3_at 0x37f0, 1, pop ebx ; VA=0069480D
c3_at 0x37f1, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0069480E
c3_at 0x37f3, 1, pop ebp ; VA=00694810
c3_at 0x37f4, 3, ret 0x1c ; VA=00694811
c3_at 0x37f7, 1, push ebp ; VA=00694814
c3_at 0x37f8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694815
c3_at 0x37fa, 1, push ebx ; VA=00694817
c3_at 0x37fb, 1, push esi ; VA=00694818
c3_at 0x37fc, 3, mov esi, dword [byte ebp + 8] ; VA=00694819
c3_at 0x37ff, 5, call near 0x705944 ; VA=0069481C
c3_at 0x3804, 5, call near 0x705dbc ; VA=00694821
c3_at 0x3809, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694826
c3_at 0x380b, 2, je short 0x694840 ; VA=00694828
c3_at 0x380d, 5, call near 0x705944 ; VA=0069482A
c3_at 0x3812, 5, call near 0x705dbc ; VA=0069482F
c3_at 0x3817, 3, mov edx, dword [byte ebp + 0xc] ; VA=00694834
c3_at 0x381a, 5, call near 0x78f8e4 ; VA=00694837
c3_at 0x381f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069483C
c3_at 0x3821, 2, jmp short 0x694842 ; VA=0069483E
c3_at 0x3823, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00694840
c3_at 0x3825, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00694842
c3_at 0x3827, 2, je short 0x694852 ; VA=00694844
c3_at 0x3829, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00694846
c3_at 0x382b, 3, mov edx, dword [byte ebx + 0xc] ; VA=00694848
c3_at 0x382e, 5, call near 0x405454 ; VA=0069484B
c3_at 0x3833, 2, jmp short 0x694859 ; VA=00694850
c3_at 0x3835, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00694852
c3_at 0x3837, 5, call near 0x405400 ; VA=00694854
c3_at 0x383c, 1, pop esi ; VA=00694859
c3_at 0x383d, 1, pop ebx ; VA=0069485A
c3_at 0x383e, 1, pop ebp ; VA=0069485B
c3_at 0x383f, 3, ret 8 ; VA=0069485C
    D7_linker_align 1
c3_at 0x3843, 1, push ebp ; VA=00694860
c3_at 0x3844, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694861
c3_at 0x3846, 1, push ebx ; VA=00694863
c3_at 0x3847, 5, call near 0x705944 ; VA=00694864
c3_at 0x384c, 5, call near 0x705dbc ; VA=00694869
c3_at 0x3851, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069486E
c3_at 0x3853, 2, je short 0x694888 ; VA=00694870
c3_at 0x3855, 5, call near 0x705944 ; VA=00694872
c3_at 0x385a, 5, call near 0x705dbc ; VA=00694877
c3_at 0x385f, 3, mov edx, dword [byte ebp + 8] ; VA=0069487C
c3_at 0x3862, 5, call near 0x78f8e4 ; VA=0069487F
c3_at 0x3867, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00694884
c3_at 0x3869, 2, jmp short 0x69488a ; VA=00694886
c3_at 0x386b, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00694888
c3_at 0x386d, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069488A
c3_at 0x386f, 2, je short 0x694899 ; VA=0069488C
c3_at 0x3871, 3, lea eax, [byte ebx + 0xc] ; VA=0069488E
c3_at 0x3874, 3, mov edx, dword [byte ebp + 0xc] ; VA=00694891
c3_at 0x3877, 5, call near 0x405454 ; VA=00694894
c3_at 0x387c, 1, pop ebx ; VA=00694899
c3_at 0x387d, 1, pop ebp ; VA=0069489A
c3_at 0x387e, 3, ret 8 ; VA=0069489B
    D7_linker_align 2
c3_at 0x3883, 1, push ebp ; VA=006948A0
c3_at 0x3884, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006948A1
c3_at 0x3886, 5, call near 0x705944 ; VA=006948A3
c3_at 0x388b, 5, call near 0x705dbc ; VA=006948A8
c3_at 0x3890, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006948AD
c3_at 0x3892, 2, je short 0x6948c5 ; VA=006948AF
c3_at 0x3894, 5, call near 0x705944 ; VA=006948B1
c3_at 0x3899, 5, call near 0x705dbc ; VA=006948B6
c3_at 0x389e, 3, mov edx, dword [byte ebp + 8] ; VA=006948BB
c3_at 0x38a1, 5, call near 0x78f8e4 ; VA=006948BE
c3_at 0x38a6, 2, jmp short 0x6948c7 ; VA=006948C3
c3_at 0x38a8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006948C5
c3_at 0x38aa, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006948C7
c3_at 0x38ac, 2, jne short 0x6948cd ; VA=006948C9
c3_at 0x38ae, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006948CB
c3_at 0x38b0, 1, pop ebp ; VA=006948CD
c3_at 0x38b1, 3, ret 4 ; VA=006948CE
    D7_linker_align 3
c3_at 0x38b7, 1, push ebp ; VA=006948D4
c3_at 0x38b8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006948D5
c3_at 0x38ba, 1, push ebx ; VA=006948D7
c3_at 0x38bb, 1, push esi ; VA=006948D8
c3_at 0x38bc, 3, mov esi, dword [byte ebp + 8] ; VA=006948D9
c3_at 0x38bf, 5, call near 0x705944 ; VA=006948DC
c3_at 0x38c4, 5, call near 0x705dbc ; VA=006948E1
c3_at 0x38c9, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006948E6
c3_at 0x38cb, 2, je short 0x694900 ; VA=006948E8
c3_at 0x38cd, 5, call near 0x705944 ; VA=006948EA
c3_at 0x38d2, 5, call near 0x705dbc ; VA=006948EF
c3_at 0x38d7, 3, mov edx, dword [byte ebp + 0xc] ; VA=006948F4
c3_at 0x38da, 5, call near 0x78f8e4 ; VA=006948F7
c3_at 0x38df, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006948FC
c3_at 0x38e1, 2, jmp short 0x694902 ; VA=006948FE
c3_at 0x38e3, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00694900
c3_at 0x38e5, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00694902
c3_at 0x38e7, 2, je short 0x694912 ; VA=00694904
c3_at 0x38e9, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00694906
c3_at 0x38eb, 3, mov al, byte [byte ebx + 0x1c] ; VA=00694908
c3_at 0x38ee, 5, call near 0x846dc4 ; VA=0069490B
c3_at 0x38f3, 2, jmp short 0x694919 ; VA=00694910
c3_at 0x38f5, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00694912
c3_at 0x38f7, 5, call near 0x405400 ; VA=00694914
c3_at 0x38fc, 1, pop esi ; VA=00694919
c3_at 0x38fd, 1, pop ebx ; VA=0069491A
c3_at 0x38fe, 1, pop ebp ; VA=0069491B
c3_at 0x38ff, 3, ret 8 ; VA=0069491C
    D7_linker_align 1
c3_at 0x3903, 5, call near 0x705944 ; VA=00694920
c3_at 0x3908, 5, call near 0x705dbc ; VA=00694925
c3_at 0x390d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069492A
c3_at 0x390f, 2, je short 0x69493e ; VA=0069492C
c3_at 0x3911, 5, call near 0x705944 ; VA=0069492E
c3_at 0x3916, 5, call near 0x705dbc ; VA=00694933
c3_at 0x391b, 5, call near 0x78fff4 ; VA=00694938
c3_at 0x3920, 1, ret ; VA=0069493D
c3_at 0x3921, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069493E
c3_at 0x3923, 1, ret ; VA=00694940
    D7_linker_align 3
c3_at 0x3927, 1, push ebp ; VA=00694944
c3_at 0x3928, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694945
c3_at 0x392a, 1, push ebx ; VA=00694947
c3_at 0x392b, 1, push esi ; VA=00694948
c3_at 0x392c, 1, push edi ; VA=00694949
c3_at 0x392d, 3, mov eax, dword [byte ebp + 8] ; VA=0069494A
c3_at 0x3930, 5, call near 0x405400 ; VA=0069494D
c3_at 0x3935, 3, mov eax, dword [byte ebp + 0xc] ; VA=00694952
c3_at 0x3938, 5, call near 0x846de4 ; VA=00694955
c3_at 0x393d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069495A
c3_at 0x393f, 5, call near 0x705944 ; VA=0069495C
c3_at 0x3944, 5, call near 0x705dbc ; VA=00694961
c3_at 0x3949, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694966
c3_at 0x394b, 2, je short 0x6949bb ; VA=00694968
c3_at 0x394d, 5, call near 0x705944 ; VA=0069496A
c3_at 0x3952, 5, call near 0x705dbc ; VA=0069496F
c3_at 0x3957, 5, call near 0x78fff4 ; VA=00694974
c3_at 0x395c, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00694979
c3_at 0x395e, 1, dec esi ; VA=0069497B
c3_at 0x395f, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0069497C
c3_at 0x3961, 2, jl short 0x6949bb ; VA=0069497E
c3_at 0x3963, 1, inc esi ; VA=00694980
c3_at 0x3964, 2, c3rr 0x33, edi, edi ; xor edi, edi ; VA=00694981
c3_at 0x3966, 5, call near 0x705944 ; VA=00694983
c3_at 0x396b, 5, call near 0x705dbc ; VA=00694988
c3_at 0x3970, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=0069498D
c3_at 0x3972, 5, call near 0x78f8e4 ; VA=0069498F
c3_at 0x3977, 3, cmp bl, byte [byte eax + 0x1c] ; VA=00694994
c3_at 0x397a, 2, jne short 0x6949b7 ; VA=00694997
c3_at 0x397c, 5, call near 0x705944 ; VA=00694999
c3_at 0x3981, 5, call near 0x705dbc ; VA=0069499E
c3_at 0x3986, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006949A3
c3_at 0x3988, 5, call near 0x78f8e4 ; VA=006949A5
c3_at 0x398d, 3, mov edx, dword [byte eax + 0xc] ; VA=006949AA
c3_at 0x3990, 3, mov eax, dword [byte ebp + 8] ; VA=006949AD
c3_at 0x3993, 5, call near 0x405454 ; VA=006949B0
c3_at 0x3998, 2, jmp short 0x6949bb ; VA=006949B5
c3_at 0x399a, 1, inc edi ; VA=006949B7
c3_at 0x399b, 1, dec esi ; VA=006949B8
c3_at 0x399c, 2, jne short 0x694983 ; VA=006949B9
c3_at 0x399e, 1, pop edi ; VA=006949BB
c3_at 0x399f, 1, pop esi ; VA=006949BC
c3_at 0x39a0, 1, pop ebx ; VA=006949BD
c3_at 0x39a1, 1, pop ebp ; VA=006949BE
c3_at 0x39a2, 3, ret 8 ; VA=006949BF
    D7_linker_align 2
c3_at 0x39a7, 1, push ebp ; VA=006949C4
c3_at 0x39a8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006949C5
c3_at 0x39aa, 1, push ebx ; VA=006949C7
c3_at 0x39ab, 3, mov ebx, dword [byte ebp + 8] ; VA=006949C8
c3_at 0x39ae, 5, call near 0x705944 ; VA=006949CB
c3_at 0x39b3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006949D0
c3_at 0x39b6, 3, mov eax, dword [byte eax + 0x68] ; VA=006949D3
c3_at 0x39b9, 7, cmp dword [dword eax + 0x108], strict byte 0 ; VA=006949D6
c3_at 0x39c0, 2, je short 0x6949fc ; VA=006949DD
c3_at 0x39c2, 5, call near 0x705944 ; VA=006949DF
c3_at 0x39c7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006949E4
c3_at 0x39ca, 3, mov eax, dword [byte eax + 0x68] ; VA=006949E7
c3_at 0x39cd, 6, mov eax, dword [dword eax + 0x108] ; VA=006949EA
c3_at 0x39d3, 3, mov edx, dword [byte eax + 0xc] ; VA=006949F0
c3_at 0x39d6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006949F3
c3_at 0x39d8, 5, call near 0x405454 ; VA=006949F5
c3_at 0x39dd, 2, jmp short 0x694a03 ; VA=006949FA
c3_at 0x39df, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006949FC
c3_at 0x39e1, 5, call near 0x405400 ; VA=006949FE
c3_at 0x39e6, 1, pop ebx ; VA=00694A03
c3_at 0x39e7, 1, pop ebp ; VA=00694A04
c3_at 0x39e8, 3, ret 4 ; VA=00694A05
c3_at 0x39eb, 5, call near 0x705944 ; VA=00694A08
c3_at 0x39f0, 3, mov eax, dword [byte eax + 0x4c] ; VA=00694A0D
c3_at 0x39f3, 4, cmp dword [byte eax + 0x68], strict byte 0 ; VA=00694A10
c3_at 0x39f7, 2, je short 0x694a28 ; VA=00694A14
c3_at 0x39f9, 5, call near 0x705944 ; VA=00694A16
c3_at 0x39fe, 3, mov eax, dword [byte eax + 0x4c] ; VA=00694A1B
c3_at 0x3a01, 3, mov eax, dword [byte eax + 0x68] ; VA=00694A1E
c3_at 0x3a04, 6, mov eax, dword [dword eax + 0x108] ; VA=00694A21
c3_at 0x3a0a, 1, ret ; VA=00694A27
c3_at 0x3a0b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00694A28
c3_at 0x3a0d, 1, ret ; VA=00694A2A
    D7_linker_align 1
c3_at 0x3a0f, 5, call near 0x705944 ; VA=00694A2C
c3_at 0x3a14, 3, mov eax, dword [byte eax + 0x4c] ; VA=00694A31
c3_at 0x3a17, 4, cmp dword [byte eax + 0x68], strict byte 0 ; VA=00694A34
c3_at 0x3a1b, 2, je short 0x694a51 ; VA=00694A38
c3_at 0x3a1d, 5, call near 0x705944 ; VA=00694A3A
c3_at 0x3a22, 3, mov eax, dword [byte eax + 0x4c] ; VA=00694A3F
c3_at 0x3a25, 3, mov eax, dword [byte eax + 0x68] ; VA=00694A42
c3_at 0x3a28, 6, mov eax, dword [dword eax + 0x108] ; VA=00694A45
c3_at 0x3a2e, 5, call near 0x78e2b0 ; VA=00694A4B
c3_at 0x3a33, 1, ret ; VA=00694A50
c3_at 0x3a34, 3, or eax, strict byte 0xffffffff ; VA=00694A51
c3_at 0x3a37, 1, ret ; VA=00694A54
    D7_linker_align 3
c3_at 0x3a3b, 1, push ebp ; VA=00694A58
c3_at 0x3a3c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694A59
c3_at 0x3a3e, 1, push ebx ; VA=00694A5B
c3_at 0x3a3f, 5, call near 0x705944 ; VA=00694A5C
c3_at 0x3a44, 3, mov edx, dword [byte ebp + 8] ; VA=00694A61
c3_at 0x3a47, 5, call near 0x706180 ; VA=00694A64
c3_at 0x3a4c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00694A69
c3_at 0x3a4e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00694A6B
c3_at 0x3a50, 2, je short 0x694a81 ; VA=00694A6D
c3_at 0x3a52, 5, call near 0x705944 ; VA=00694A6F
c3_at 0x3a57, 3, mov eax, dword [byte eax + 0x4c] ; VA=00694A74
c3_at 0x3a5a, 3, mov eax, dword [byte eax + 0x68] ; VA=00694A77
c3_at 0x3a5d, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00694A7A
c3_at 0x3a5f, 5, call near 0x7408e4 ; VA=00694A7C
c3_at 0x3a64, 1, pop ebx ; VA=00694A81
c3_at 0x3a65, 1, pop ebp ; VA=00694A82
c3_at 0x3a66, 3, ret 4 ; VA=00694A83
    D7_linker_align 2
c3_at 0x3a6b, 1, push ebp ; VA=00694A88
c3_at 0x3a6c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694A89
c3_at 0x3a6e, 1, push ebx ; VA=00694A8B
c3_at 0x3a6f, 5, call near 0x705944 ; VA=00694A8C
c3_at 0x3a74, 3, mov eax, dword [byte eax + 0x4c] ; VA=00694A91
c3_at 0x3a77, 3, mov eax, dword [byte eax + 0x60] ; VA=00694A94
c3_at 0x3a7a, 5, call near 0x78fe38 ; VA=00694A97
c3_at 0x3a7f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00694A9C
c3_at 0x3a81, 5, call near 0x705944 ; VA=00694A9E
c3_at 0x3a86, 3, mov eax, dword [byte eax + 0x4c] ; VA=00694AA3
c3_at 0x3a89, 5, call near 0x710068 ; VA=00694AA6
c3_at 0x3a8e, 3, mov edx, dword [byte ebp + 0xc] ; VA=00694AAB
c3_at 0x3a91, 5, call near 0x572df0 ; VA=00694AAE
c3_at 0x3a96, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00694AB3
c3_at 0x3a98, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00694AB5
c3_at 0x3a9a, 5, call near 0x78e320 ; VA=00694AB7
c3_at 0x3a9f, 3, lea eax, [byte ebx + 0xc] ; VA=00694ABC
c3_at 0x3aa2, 3, mov edx, dword [byte ebp + 8] ; VA=00694ABF
c3_at 0x3aa5, 5, call near 0x405454 ; VA=00694AC2
c3_at 0x3aaa, 3, mov eax, dword [byte ebp + 0x10] ; VA=00694AC7
c3_at 0x3aad, 5, call near 0x846de4 ; VA=00694ACA
c3_at 0x3ab2, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00694ACF
c3_at 0x3ab4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00694AD1
c3_at 0x3ab6, 5, call near 0x78e444 ; VA=00694AD3
c3_at 0x3abb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00694AD8
c3_at 0x3abd, 1, pop ebx ; VA=00694ADA
c3_at 0x3abe, 1, pop ebp ; VA=00694ADB
c3_at 0x3abf, 3, ret 0xc ; VA=00694ADC
    D7_linker_align 1
c3_at 0x3ac3, 1, push ebp ; VA=00694AE0
c3_at 0x3ac4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694AE1
c3_at 0x3ac6, 1, push ebx ; VA=00694AE3
c3_at 0x3ac7, 5, call near 0x705944 ; VA=00694AE4
c3_at 0x3acc, 3, mov eax, dword [byte eax + 0x4c] ; VA=00694AE9
c3_at 0x3acf, 3, mov eax, dword [byte eax + 0x60] ; VA=00694AEC
c3_at 0x3ad2, 5, call near 0x78fe5c ; VA=00694AEF
c3_at 0x3ad7, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00694AF4
c3_at 0x3ad9, 5, call near 0x705944 ; VA=00694AF6
c3_at 0x3ade, 3, mov eax, dword [byte eax + 0x4c] ; VA=00694AFB
c3_at 0x3ae1, 5, call near 0x710068 ; VA=00694AFE
c3_at 0x3ae6, 3, mov edx, dword [byte ebp + 0xc] ; VA=00694B03
c3_at 0x3ae9, 5, call near 0x572df0 ; VA=00694B06
c3_at 0x3aee, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00694B0B
c3_at 0x3af0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00694B0D
c3_at 0x3af2, 5, call near 0x78e320 ; VA=00694B0F
c3_at 0x3af7, 3, lea eax, [byte ebx + 0xc] ; VA=00694B14
c3_at 0x3afa, 3, mov edx, dword [byte ebp + 8] ; VA=00694B17
c3_at 0x3afd, 5, call near 0x405454 ; VA=00694B1A
c3_at 0x3b02, 3, mov eax, dword [byte ebp + 0x10] ; VA=00694B1F
c3_at 0x3b05, 5, call near 0x846de4 ; VA=00694B22
c3_at 0x3b0a, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00694B27
c3_at 0x3b0c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00694B29
c3_at 0x3b0e, 5, call near 0x78e444 ; VA=00694B2B
c3_at 0x3b13, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00694B30
c3_at 0x3b15, 1, pop ebx ; VA=00694B32
c3_at 0x3b16, 1, pop ebp ; VA=00694B33
c3_at 0x3b17, 3, ret 0xc ; VA=00694B34
    D7_linker_align 1
c3_at 0x3b1b, 1, push ebp ; VA=00694B38
c3_at 0x3b1c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694B39
c3_at 0x3b1e, 1, push ebx ; VA=00694B3B
c3_at 0x3b1f, 5, call near 0x705944 ; VA=00694B3C
c3_at 0x3b24, 3, mov eax, dword [byte eax + 0x4c] ; VA=00694B41
c3_at 0x3b27, 3, mov eax, dword [byte eax + 0x60] ; VA=00694B44
c3_at 0x3b2a, 3, mov edx, dword [byte ebp + 0x14] ; VA=00694B47
c3_at 0x3b2d, 5, call near 0x78fe84 ; VA=00694B4A
c3_at 0x3b32, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00694B4F
c3_at 0x3b34, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00694B51
c3_at 0x3b36, 2, je short 0x694b8f ; VA=00694B53
c3_at 0x3b38, 5, call near 0x705944 ; VA=00694B55
c3_at 0x3b3d, 3, mov eax, dword [byte eax + 0x4c] ; VA=00694B5A
c3_at 0x3b40, 5, call near 0x710068 ; VA=00694B5D
c3_at 0x3b45, 3, mov edx, dword [byte ebp + 0xc] ; VA=00694B62
c3_at 0x3b48, 5, call near 0x572df0 ; VA=00694B65
c3_at 0x3b4d, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00694B6A
c3_at 0x3b4f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00694B6C
c3_at 0x3b51, 5, call near 0x78e320 ; VA=00694B6E
c3_at 0x3b56, 3, lea eax, [byte ebx + 0xc] ; VA=00694B73
c3_at 0x3b59, 3, mov edx, dword [byte ebp + 8] ; VA=00694B76
c3_at 0x3b5c, 5, call near 0x405454 ; VA=00694B79
c3_at 0x3b61, 3, mov eax, dword [byte ebp + 0x10] ; VA=00694B7E
c3_at 0x3b64, 5, call near 0x846de4 ; VA=00694B81
c3_at 0x3b69, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00694B86
c3_at 0x3b6b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00694B88
c3_at 0x3b6d, 5, call near 0x78e444 ; VA=00694B8A
c3_at 0x3b72, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00694B8F
c3_at 0x3b74, 1, pop ebx ; VA=00694B91
c3_at 0x3b75, 1, pop ebp ; VA=00694B92
c3_at 0x3b76, 3, ret 0x10 ; VA=00694B93
    D7_linker_align 2
c3_at 0x3b7b, 1, push ebp ; VA=00694B98
c3_at 0x3b7c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694B99
c3_at 0x3b7e, 5, call near 0x705944 ; VA=00694B9B
c3_at 0x3b83, 3, mov eax, dword [byte eax + 0x4c] ; VA=00694BA0
c3_at 0x3b86, 3, mov eax, dword [byte eax + 0x60] ; VA=00694BA3
c3_at 0x3b89, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00694BA6
c3_at 0x3b8c, 3, mov edx, dword [byte ebp + 8] ; VA=00694BA9
c3_at 0x3b8f, 5, call near 0x78fe14 ; VA=00694BAC
c3_at 0x3b94, 1, pop ebp ; VA=00694BB1
c3_at 0x3b95, 3, ret 8 ; VA=00694BB2
    D7_linker_align 3
c3_at 0x3b9b, 1, push ebp ; VA=00694BB8
c3_at 0x3b9c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694BB9
c3_at 0x3b9e, 3, add esp, strict byte -0xc ; VA=00694BBB
c3_at 0x3ba1, 1, push ebx ; VA=00694BBE
c3_at 0x3ba2, 1, push esi ; VA=00694BBF
c3_at 0x3ba3, 3, mov esi, dword [byte ebp + 8] ; VA=00694BC0
c3_at 0x3ba6, 5, call near 0x705944 ; VA=00694BC3
c3_at 0x3bab, 5, call near 0x705dbc ; VA=00694BC8
c3_at 0x3bb0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694BCD
c3_at 0x3bb2, 2, je short 0x694be7 ; VA=00694BCF
c3_at 0x3bb4, 5, call near 0x705944 ; VA=00694BD1
c3_at 0x3bb9, 5, call near 0x705dbc ; VA=00694BD6
c3_at 0x3bbe, 3, mov edx, dword [byte ebp + 0xc] ; VA=00694BDB
c3_at 0x3bc1, 5, call near 0x78f90c ; VA=00694BDE
c3_at 0x3bc6, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00694BE3
c3_at 0x3bc8, 2, jmp short 0x694be9 ; VA=00694BE5
c3_at 0x3bca, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00694BE7
c3_at 0x3bcc, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00694BE9
c3_at 0x3bce, 5, call near 0x405400 ; VA=00694BEB
c3_at 0x3bd3, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00694BF0
c3_at 0x3bd5, 2, je short 0x694c48 ; VA=00694BF2
c3_at 0x3bd7, 3, mov eax, dword [byte ebp + 0x20] ; VA=00694BF4
c3_at 0x3bda, 3, mov dword [byte ebp - 0xc], eax ; VA=00694BF7
c3_at 0x3bdd, 3, mov eax, dword [byte ebp + 0x24] ; VA=00694BFA
c3_at 0x3be0, 3, mov dword [byte ebp - 8], eax ; VA=00694BFD
c3_at 0x3be3, 3, mov eax, dword [byte ebp + 0x28] ; VA=00694C00
c3_at 0x3be6, 3, mov dword [byte ebp - 4], eax ; VA=00694C03
c3_at 0x3be9, 3, lea eax, [byte ebp - 0xc] ; VA=00694C06
c3_at 0x3bec, 1, push eax ; VA=00694C09
c3_at 0x3bed, 2, push strict byte 0 ; VA=00694C0A
c3_at 0x3bef, 2, push strict byte 0 ; VA=00694C0C
c3_at 0x3bf1, 2, push strict byte 0 ; VA=00694C0E
c3_at 0x3bf3, 2, push strict byte 0 ; VA=00694C10
c3_at 0x3bf5, 2, push strict byte 0 ; VA=00694C12
c3_at 0x3bf7, 2, push strict byte 0 ; VA=00694C14
c3_at 0x3bf9, 2, push strict byte 0 ; VA=00694C16
c3_at 0x3bfb, 3, mov ecx, dword [byte ebp + 0x14] ; VA=00694C18
c3_at 0x3bfe, 3, mov edx, dword [byte ebp + 0x10] ; VA=00694C1B
c3_at 0x3c01, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00694C1E
c3_at 0x3c03, 5, call near 0x78ec3c ; VA=00694C20
c3_at 0x3c08, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00694C25
c3_at 0x3c0a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00694C27
c3_at 0x3c0c, 2, je short 0x694c48 ; VA=00694C29
c3_at 0x3c0e, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00694C2B
c3_at 0x3c10, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00694C2D
c3_at 0x3c12, 5, call near 0x7c7d48 ; VA=00694C2F
c3_at 0x3c17, 3, mov edx, dword [byte ebp + 0x18] ; VA=00694C34
c3_at 0x3c1a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00694C37
c3_at 0x3c1c, 5, call near 0x7c7470 ; VA=00694C39
c3_at 0x3c21, 3, mov edx, dword [byte ebp + 0x1c] ; VA=00694C3E
c3_at 0x3c24, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00694C41
c3_at 0x3c26, 5, call near 0x7c7cbc ; VA=00694C43
c3_at 0x3c2b, 1, pop esi ; VA=00694C48
c3_at 0x3c2c, 1, pop ebx ; VA=00694C49
c3_at 0x3c2d, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00694C4A
c3_at 0x3c2f, 1, pop ebp ; VA=00694C4C
c3_at 0x3c30, 3, ret 0x24 ; VA=00694C4D
c3_at 0x3c33, 5, call near 0x705944 ; VA=00694C50
c3_at 0x3c38, 3, mov eax, dword [byte eax + 0x4c] ; VA=00694C55
c3_at 0x3c3b, 3, mov eax, dword [byte eax + 0x60] ; VA=00694C58
c3_at 0x3c3e, 5, call near 0x78ffb0 ; VA=00694C5B
c3_at 0x3c43, 1, ret ; VA=00694C60
    D7_linker_align 3
c3_at 0x3c47, 1, push ebp ; VA=00694C64
c3_at 0x3c48, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694C65
c3_at 0x3c4a, 1, push ebx ; VA=00694C67
c3_at 0x3c4b, 1, push esi ; VA=00694C68
c3_at 0x3c4c, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00694C69
c3_at 0x3c4e, 5, call near 0x705944 ; VA=00694C6B
c3_at 0x3c53, 5, call near 0x705dbc ; VA=00694C70
c3_at 0x3c58, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694C75
c3_at 0x3c5a, 2, je short 0x694cae ; VA=00694C77
c3_at 0x3c5c, 5, call near 0x705944 ; VA=00694C79
c3_at 0x3c61, 5, call near 0x705dbc ; VA=00694C7E
c3_at 0x3c66, 3, mov edx, dword [byte ebp + 8] ; VA=00694C83
c3_at 0x3c69, 5, call near 0x78f90c ; VA=00694C86
c3_at 0x3c6e, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00694C8B
c3_at 0x3c70, 5, call near 0x705944 ; VA=00694C8D
c3_at 0x3c75, 5, call near 0x705dbc ; VA=00694C92
c3_at 0x3c7a, 3, mov edx, dword [byte ebp + 0xc] ; VA=00694C97
c3_at 0x3c7d, 5, call near 0x78f90c ; VA=00694C9A
c3_at 0x3c82, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00694C9F
c3_at 0x3c84, 2, je short 0x694cae ; VA=00694CA1
c3_at 0x3c86, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00694CA3
c3_at 0x3c88, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00694CA5
c3_at 0x3c8a, 5, call near 0x78ebd8 ; VA=00694CA7
c3_at 0x3c8f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00694CAC
c3_at 0x3c91, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00694CAE
c3_at 0x3c93, 1, pop esi ; VA=00694CB0
c3_at 0x3c94, 1, pop ebx ; VA=00694CB1
c3_at 0x3c95, 1, pop ebp ; VA=00694CB2
c3_at 0x3c96, 3, ret 8 ; VA=00694CB3
    D7_linker_align 2
c3_at 0x3c9b, 1, push ebp ; VA=00694CB8
c3_at 0x3c9c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694CB9
c3_at 0x3c9e, 1, push ebx ; VA=00694CBB
c3_at 0x3c9f, 1, push esi ; VA=00694CBC
c3_at 0x3ca0, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00694CBD
c3_at 0x3ca2, 5, call near 0x705944 ; VA=00694CBF
c3_at 0x3ca7, 5, call near 0x705dbc ; VA=00694CC4
c3_at 0x3cac, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694CC9
c3_at 0x3cae, 2, je short 0x694d02 ; VA=00694CCB
c3_at 0x3cb0, 5, call near 0x705944 ; VA=00694CCD
c3_at 0x3cb5, 5, call near 0x705dbc ; VA=00694CD2
c3_at 0x3cba, 3, mov edx, dword [byte ebp + 8] ; VA=00694CD7
c3_at 0x3cbd, 5, call near 0x78f90c ; VA=00694CDA
c3_at 0x3cc2, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00694CDF
c3_at 0x3cc4, 5, call near 0x705944 ; VA=00694CE1
c3_at 0x3cc9, 5, call near 0x705dbc ; VA=00694CE6
c3_at 0x3cce, 3, mov edx, dword [byte ebp + 0xc] ; VA=00694CEB
c3_at 0x3cd1, 5, call near 0x78f90c ; VA=00694CEE
c3_at 0x3cd6, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00694CF3
c3_at 0x3cd8, 2, je short 0x694d02 ; VA=00694CF5
c3_at 0x3cda, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00694CF7
c3_at 0x3cdc, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00694CF9
c3_at 0x3cde, 5, call near 0x78eb78 ; VA=00694CFB
c3_at 0x3ce3, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00694D00
c3_at 0x3ce5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00694D02
c3_at 0x3ce7, 1, pop esi ; VA=00694D04
c3_at 0x3ce8, 1, pop ebx ; VA=00694D05
c3_at 0x3ce9, 1, pop ebp ; VA=00694D06
c3_at 0x3cea, 3, ret 8 ; VA=00694D07
    D7_linker_align 2
c3_at 0x3cef, 1, push ebp ; VA=00694D0C
c3_at 0x3cf0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694D0D
c3_at 0x3cf2, 1, push ebx ; VA=00694D0F
c3_at 0x3cf3, 1, push esi ; VA=00694D10
c3_at 0x3cf4, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00694D11
c3_at 0x3cf6, 5, call near 0x705944 ; VA=00694D13
c3_at 0x3cfb, 5, call near 0x705dbc ; VA=00694D18
c3_at 0x3d00, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694D1D
c3_at 0x3d02, 2, je short 0x694d4c ; VA=00694D1F
c3_at 0x3d04, 5, call near 0x705944 ; VA=00694D21
c3_at 0x3d09, 3, mov edx, dword [byte ebp + 8] ; VA=00694D26
c3_at 0x3d0c, 5, call near 0x706180 ; VA=00694D29
c3_at 0x3d11, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00694D2E
c3_at 0x3d13, 5, call near 0x705944 ; VA=00694D30
c3_at 0x3d18, 3, mov edx, dword [byte ebp + 0xc] ; VA=00694D35
c3_at 0x3d1b, 5, call near 0x706180 ; VA=00694D38
c3_at 0x3d20, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00694D3D
c3_at 0x3d22, 2, je short 0x694d4c ; VA=00694D3F
c3_at 0x3d24, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00694D41
c3_at 0x3d26, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00694D43
c3_at 0x3d28, 5, call near 0x78eb78 ; VA=00694D45
c3_at 0x3d2d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00694D4A
c3_at 0x3d2f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00694D4C
c3_at 0x3d31, 1, pop esi ; VA=00694D4E
c3_at 0x3d32, 1, pop ebx ; VA=00694D4F
c3_at 0x3d33, 1, pop ebp ; VA=00694D50
c3_at 0x3d34, 3, ret 8 ; VA=00694D51
c3_at 0x3d37, 1, push ebp ; VA=00694D54
c3_at 0x3d38, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694D55
c3_at 0x3d3a, 1, push ebx ; VA=00694D57
c3_at 0x3d3b, 1, push esi ; VA=00694D58
c3_at 0x3d3c, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00694D59
c3_at 0x3d3e, 5, call near 0x705944 ; VA=00694D5B
c3_at 0x3d43, 5, call near 0x705dbc ; VA=00694D60
c3_at 0x3d48, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694D65
c3_at 0x3d4a, 2, je short 0x694d94 ; VA=00694D67
c3_at 0x3d4c, 5, call near 0x705944 ; VA=00694D69
c3_at 0x3d51, 3, mov edx, dword [byte ebp + 8] ; VA=00694D6E
c3_at 0x3d54, 5, call near 0x706180 ; VA=00694D71
c3_at 0x3d59, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00694D76
c3_at 0x3d5b, 5, call near 0x705944 ; VA=00694D78
c3_at 0x3d60, 3, mov edx, dword [byte ebp + 0xc] ; VA=00694D7D
c3_at 0x3d63, 5, call near 0x706180 ; VA=00694D80
c3_at 0x3d68, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00694D85
c3_at 0x3d6a, 2, je short 0x694d94 ; VA=00694D87
c3_at 0x3d6c, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00694D89
c3_at 0x3d6e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00694D8B
c3_at 0x3d70, 5, call near 0x78ebd8 ; VA=00694D8D
c3_at 0x3d75, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00694D92
c3_at 0x3d77, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00694D94
c3_at 0x3d79, 1, pop esi ; VA=00694D96
c3_at 0x3d7a, 1, pop ebx ; VA=00694D97
c3_at 0x3d7b, 1, pop ebp ; VA=00694D98
c3_at 0x3d7c, 3, ret 8 ; VA=00694D99
c3_at 0x3d7f, 1, push ebp ; VA=00694D9C
c3_at 0x3d80, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694D9D
c3_at 0x3d82, 3, add esp, strict byte -0xc ; VA=00694D9F
c3_at 0x3d85, 5, call near 0x705944 ; VA=00694DA2
c3_at 0x3d8a, 5, call near 0x705dbc ; VA=00694DA7
c3_at 0x3d8f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694DAC
c3_at 0x3d91, 2, je short 0x694dc4 ; VA=00694DAE
c3_at 0x3d93, 5, call near 0x705944 ; VA=00694DB0
c3_at 0x3d98, 5, call near 0x705dbc ; VA=00694DB5
c3_at 0x3d9d, 3, mov edx, dword [byte ebp + 8] ; VA=00694DBA
c3_at 0x3da0, 5, call near 0x78f90c ; VA=00694DBD
c3_at 0x3da5, 2, jmp short 0x694dc6 ; VA=00694DC2
c3_at 0x3da7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00694DC4
c3_at 0x3da9, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00694DC6
c3_at 0x3dab, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694DC8
c3_at 0x3dad, 2, je short 0x694e05 ; VA=00694DCA
c3_at 0x3daf, 3, mov edx, dword [byte ebp + 0x14] ; VA=00694DCC
c3_at 0x3db2, 3, mov dword [byte ebp - 0xc], edx ; VA=00694DCF
c3_at 0x3db5, 3, mov edx, dword [byte ebp + 0x18] ; VA=00694DD2
c3_at 0x3db8, 3, mov dword [byte ebp - 8], edx ; VA=00694DD5
c3_at 0x3dbb, 3, mov edx, dword [byte ebp + 0x1c] ; VA=00694DD8
c3_at 0x3dbe, 3, mov dword [byte ebp - 4], edx ; VA=00694DDB
c3_at 0x3dc1, 3, lea edx, [byte ebp - 0xc] ; VA=00694DDE
c3_at 0x3dc4, 1, push edx ; VA=00694DE1
c3_at 0x3dc5, 2, push strict byte 0 ; VA=00694DE2
c3_at 0x3dc7, 2, push strict byte 0 ; VA=00694DE4
c3_at 0x3dc9, 2, push strict byte 0 ; VA=00694DE6
c3_at 0x3dcb, 2, push strict byte 0 ; VA=00694DE8
c3_at 0x3dcd, 2, push strict byte 0 ; VA=00694DEA
c3_at 0x3dcf, 2, push strict byte 0 ; VA=00694DEC
c3_at 0x3dd1, 2, push strict byte 0 ; VA=00694DEE
c3_at 0x3dd3, 3, mov ecx, dword [byte ebp + 0x10] ; VA=00694DF0
c3_at 0x3dd6, 3, mov edx, dword [byte ebp + 0xc] ; VA=00694DF3
c3_at 0x3dd9, 5, call near 0x78ec3c ; VA=00694DF6
c3_at 0x3dde, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694DFB
c3_at 0x3de0, 2, je short 0x694e03 ; VA=00694DFD
c3_at 0x3de2, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00694DFF
c3_at 0x3de4, 2, jmp short 0x694e05 ; VA=00694E01
c3_at 0x3de6, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00694E03
c3_at 0x3de8, 2, c3rr 0x8b, eax, edx ; mov eax, edx ; VA=00694E05
c3_at 0x3dea, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00694E07
c3_at 0x3dec, 1, pop ebp ; VA=00694E09
c3_at 0x3ded, 3, ret 0x18 ; VA=00694E0A
    D7_linker_align 3
c3_at 0x3df3, 1, push ebp ; VA=00694E10
c3_at 0x3df4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694E11
c3_at 0x3df6, 3, add esp, strict byte -0xc ; VA=00694E13
c3_at 0x3df9, 1, push ebx ; VA=00694E16
c3_at 0x3dfa, 5, call near 0x705944 ; VA=00694E17
c3_at 0x3dff, 3, mov edx, dword [byte ebp + 8] ; VA=00694E1C
c3_at 0x3e02, 5, call near 0x706180 ; VA=00694E1F
c3_at 0x3e07, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00694E24
c3_at 0x3e09, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694E26
c3_at 0x3e0b, 2, je short 0x694e5f ; VA=00694E28
c3_at 0x3e0d, 3, mov edx, dword [byte ebp + 0x14] ; VA=00694E2A
c3_at 0x3e10, 3, mov dword [byte ebp - 0xc], edx ; VA=00694E2D
c3_at 0x3e13, 3, mov edx, dword [byte ebp + 0x18] ; VA=00694E30
c3_at 0x3e16, 3, mov dword [byte ebp - 8], edx ; VA=00694E33
c3_at 0x3e19, 3, mov edx, dword [byte ebp + 0x1c] ; VA=00694E36
c3_at 0x3e1c, 3, mov dword [byte ebp - 4], edx ; VA=00694E39
c3_at 0x3e1f, 3, lea edx, [byte ebp - 0xc] ; VA=00694E3C
c3_at 0x3e22, 1, push edx ; VA=00694E3F
c3_at 0x3e23, 2, push strict byte 0 ; VA=00694E40
c3_at 0x3e25, 2, push strict byte 0 ; VA=00694E42
c3_at 0x3e27, 2, push strict byte 0 ; VA=00694E44
c3_at 0x3e29, 2, push strict byte 0 ; VA=00694E46
c3_at 0x3e2b, 2, push strict byte 0 ; VA=00694E48
c3_at 0x3e2d, 2, push strict byte 0 ; VA=00694E4A
c3_at 0x3e2f, 2, push strict byte 0 ; VA=00694E4C
c3_at 0x3e31, 3, mov ecx, dword [byte ebp + 0x10] ; VA=00694E4E
c3_at 0x3e34, 3, mov edx, dword [byte ebp + 0xc] ; VA=00694E51
c3_at 0x3e37, 5, call near 0x78ec3c ; VA=00694E54
c3_at 0x3e3c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694E59
c3_at 0x3e3e, 2, je short 0x694e5f ; VA=00694E5B
c3_at 0x3e40, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00694E5D
c3_at 0x3e42, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00694E5F
c3_at 0x3e44, 1, pop ebx ; VA=00694E61
c3_at 0x3e45, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00694E62
c3_at 0x3e47, 1, pop ebp ; VA=00694E64
c3_at 0x3e48, 3, ret 0x18 ; VA=00694E65
c3_at 0x3e4b, 1, push ebp ; VA=00694E68
c3_at 0x3e4c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694E69
c3_at 0x3e4e, 1, push ebx ; VA=00694E6B
c3_at 0x3e4f, 3, mov ebx, dword [byte ebp + 8] ; VA=00694E6C
c3_at 0x3e52, 5, call near 0x705944 ; VA=00694E6F
c3_at 0x3e57, 5, call near 0x705d90 ; VA=00694E74
c3_at 0x3e5c, 2, c3rr 0x84, al, al ; test al, al ; VA=00694E79
c3_at 0x3e5e, 2, je short 0x694e93 ; VA=00694E7B
c3_at 0x3e60, 5, call near 0x705944 ; VA=00694E7D
c3_at 0x3e65, 5, call near 0x705d38 ; VA=00694E82
c3_at 0x3e6a, 3, mov edx, dword [byte eax + 0xc] ; VA=00694E87
c3_at 0x3e6d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00694E8A
c3_at 0x3e6f, 5, call near 0x405454 ; VA=00694E8C
c3_at 0x3e74, 2, jmp short 0x694e9a ; VA=00694E91
c3_at 0x3e76, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00694E93
c3_at 0x3e78, 5, call near 0x405400 ; VA=00694E95
c3_at 0x3e7d, 1, pop ebx ; VA=00694E9A
c3_at 0x3e7e, 1, pop ebp ; VA=00694E9B
c3_at 0x3e7f, 3, ret 4 ; VA=00694E9C
    D7_linker_align 1
c3_at 0x3e83, 1, push ebp ; VA=00694EA0
c3_at 0x3e84, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694EA1
c3_at 0x3e86, 5, call near 0x705944 ; VA=00694EA3
c3_at 0x3e8b, 5, call near 0x705dbc ; VA=00694EA8
c3_at 0x3e90, 3, mov edx, dword [byte ebp + 8] ; VA=00694EAD
c3_at 0x3e93, 5, call near 0x78f90c ; VA=00694EB0
c3_at 0x3e98, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694EB5
c3_at 0x3e9a, 2, je short 0x694ec0 ; VA=00694EB7
c3_at 0x3e9c, 5, call near 0x78ebd0 ; VA=00694EB9
c3_at 0x3ea1, 2, jmp short 0x694ec2 ; VA=00694EBE
c3_at 0x3ea3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00694EC0
c3_at 0x3ea5, 1, pop ebp ; VA=00694EC2
c3_at 0x3ea6, 3, ret 4 ; VA=00694EC3
    D7_linker_align 2
c3_at 0x3eab, 1, push ebp ; VA=00694EC8
c3_at 0x3eac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694EC9
c3_at 0x3eae, 1, push ebx ; VA=00694ECB
c3_at 0x3eaf, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00694ECC
c3_at 0x3eb1, 5, call near 0x705944 ; VA=00694ECE
c3_at 0x3eb6, 5, call near 0x705dbc ; VA=00694ED3
c3_at 0x3ebb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694ED8
c3_at 0x3ebd, 2, je short 0x694ef4 ; VA=00694EDA
c3_at 0x3ebf, 5, call near 0x705944 ; VA=00694EDC
c3_at 0x3ec4, 3, mov edx, dword [byte ebp + 8] ; VA=00694EE1
c3_at 0x3ec7, 5, call near 0x706180 ; VA=00694EE4
c3_at 0x3ecc, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694EE9
c3_at 0x3ece, 2, je short 0x694ef4 ; VA=00694EEB
c3_at 0x3ed0, 5, call near 0x78ebd0 ; VA=00694EED
c3_at 0x3ed5, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00694EF2
c3_at 0x3ed7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00694EF4
c3_at 0x3ed9, 1, pop ebx ; VA=00694EF6
c3_at 0x3eda, 1, pop ebp ; VA=00694EF7
c3_at 0x3edb, 3, ret 4 ; VA=00694EF8
    D7_linker_align 1
c3_at 0x3edf, 1, push ebp ; VA=00694EFC
c3_at 0x3ee0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694EFD
c3_at 0x3ee2, 1, push ebx ; VA=00694EFF
c3_at 0x3ee3, 1, push esi ; VA=00694F00
c3_at 0x3ee4, 1, push edi ; VA=00694F01
c3_at 0x3ee5, 3, mov edi, dword [byte ebp + 8] ; VA=00694F02
c3_at 0x3ee8, 5, call near 0x705944 ; VA=00694F05
c3_at 0x3eed, 5, call near 0x705dbc ; VA=00694F0A
c3_at 0x3ef2, 3, mov edx, dword [byte ebp + 0xc] ; VA=00694F0F
c3_at 0x3ef5, 5, call near 0x78f90c ; VA=00694F12
c3_at 0x3efa, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00694F17
c3_at 0x3efc, 3, mov esi, dword [byte ebp + 0x10] ; VA=00694F19
c3_at 0x3eff, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00694F1C
c3_at 0x3f01, 5, call near 0x405400 ; VA=00694F1E
c3_at 0x3f06, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00694F23
c3_at 0x3f08, 2, je short 0x694f49 ; VA=00694F25
c3_at 0x3f0a, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00694F27
c3_at 0x3f0c, 2, jl short 0x694f49 ; VA=00694F29
c3_at 0x3f0e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00694F2B
c3_at 0x3f10, 5, call near 0x78ebd0 ; VA=00694F2D
c3_at 0x3f15, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=00694F32
c3_at 0x3f17, 2, jge short 0x694f49 ; VA=00694F34
c3_at 0x3f19, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00694F36
c3_at 0x3f1b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00694F38
c3_at 0x3f1d, 5, call near 0x78e3a8 ; VA=00694F3A
c3_at 0x3f22, 3, mov edx, dword [byte eax + 0xc] ; VA=00694F3F
c3_at 0x3f25, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00694F42
c3_at 0x3f27, 5, call near 0x405454 ; VA=00694F44
c3_at 0x3f2c, 1, pop edi ; VA=00694F49
c3_at 0x3f2d, 1, pop esi ; VA=00694F4A
c3_at 0x3f2e, 1, pop ebx ; VA=00694F4B
c3_at 0x3f2f, 1, pop ebp ; VA=00694F4C
c3_at 0x3f30, 3, ret 0xc ; VA=00694F4D
c3_at 0x3f33, 1, push ebp ; VA=00694F50
c3_at 0x3f34, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694F51
c3_at 0x3f36, 1, push ebx ; VA=00694F53
c3_at 0x3f37, 1, push esi ; VA=00694F54
c3_at 0x3f38, 1, push edi ; VA=00694F55
c3_at 0x3f39, 2, c3rr 0x33, edi, edi ; xor edi, edi ; VA=00694F56
c3_at 0x3f3b, 5, call near 0x705944 ; VA=00694F58
c3_at 0x3f40, 5, call near 0x705dbc ; VA=00694F5D
c3_at 0x3f45, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694F62
c3_at 0x3f47, 2, je short 0x694faa ; VA=00694F64
c3_at 0x3f49, 5, call near 0x705944 ; VA=00694F66
c3_at 0x3f4e, 3, mov edx, dword [byte ebp + 8] ; VA=00694F6B
c3_at 0x3f51, 5, call near 0x706180 ; VA=00694F6E
c3_at 0x3f56, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00694F73
c3_at 0x3f58, 3, mov esi, dword [byte ebp + 0xc] ; VA=00694F75
c3_at 0x3f5b, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00694F78
c3_at 0x3f5d, 2, je short 0x694faa ; VA=00694F7A
c3_at 0x3f5f, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00694F7C
c3_at 0x3f61, 2, jl short 0x694faa ; VA=00694F7E
c3_at 0x3f63, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00694F80
c3_at 0x3f65, 5, call near 0x78ebd0 ; VA=00694F82
c3_at 0x3f6a, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=00694F87
c3_at 0x3f6c, 2, jge short 0x694faa ; VA=00694F89
c3_at 0x3f6e, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00694F8B
c3_at 0x3f70, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00694F8D
c3_at 0x3f72, 5, call near 0x78e3a8 ; VA=00694F8F
c3_at 0x3f77, 3, mov eax, dword [byte eax + 0xc] ; VA=00694F94
c3_at 0x3f7a, 1, push eax ; VA=00694F97
c3_at 0x3f7b, 5, call near 0x705944 ; VA=00694F98
c3_at 0x3f80, 5, call near 0x705dbc ; VA=00694F9D
c3_at 0x3f85, 1, pop edx ; VA=00694FA2
c3_at 0x3f86, 5, call near 0x78f90c ; VA=00694FA3
c3_at 0x3f8b, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00694FA8
c3_at 0x3f8d, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00694FAA
c3_at 0x3f8f, 1, pop edi ; VA=00694FAC
c3_at 0x3f90, 1, pop esi ; VA=00694FAD
c3_at 0x3f91, 1, pop ebx ; VA=00694FAE
c3_at 0x3f92, 1, pop ebp ; VA=00694FAF
c3_at 0x3f93, 3, ret 8 ; VA=00694FB0
    D7_linker_align 1
c3_at 0x3f97, 1, push ebp ; VA=00694FB4
c3_at 0x3f98, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694FB5
c3_at 0x3f9a, 5, call near 0x705944 ; VA=00694FB7
c3_at 0x3f9f, 3, mov edx, dword [byte ebp + 8] ; VA=00694FBC
c3_at 0x3fa2, 5, call near 0x706180 ; VA=00694FBF
c3_at 0x3fa7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694FC4
c3_at 0x3fa9, 2, je short 0x694fcf ; VA=00694FC6
c3_at 0x3fab, 5, call near 0x78eb70 ; VA=00694FC8
c3_at 0x3fb0, 2, jmp short 0x694fd1 ; VA=00694FCD
c3_at 0x3fb2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00694FCF
c3_at 0x3fb4, 1, pop ebp ; VA=00694FD1
c3_at 0x3fb5, 3, ret 4 ; VA=00694FD2
    D7_linker_align 3
c3_at 0x3fbb, 1, push ebp ; VA=00694FD8
c3_at 0x3fbc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00694FD9
c3_at 0x3fbe, 1, push ebx ; VA=00694FDB
c3_at 0x3fbf, 1, push esi ; VA=00694FDC
c3_at 0x3fc0, 1, push edi ; VA=00694FDD
c3_at 0x3fc1, 2, c3rr 0x33, edi, edi ; xor edi, edi ; VA=00694FDE
c3_at 0x3fc3, 5, call near 0x705944 ; VA=00694FE0
c3_at 0x3fc8, 5, call near 0x705dbc ; VA=00694FE5
c3_at 0x3fcd, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00694FEA
c3_at 0x3fcf, 2, je short 0x695032 ; VA=00694FEC
c3_at 0x3fd1, 5, call near 0x705944 ; VA=00694FEE
c3_at 0x3fd6, 3, mov edx, dword [byte ebp + 8] ; VA=00694FF3
c3_at 0x3fd9, 5, call near 0x706180 ; VA=00694FF6
c3_at 0x3fde, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00694FFB
c3_at 0x3fe0, 3, mov esi, dword [byte ebp + 0xc] ; VA=00694FFD
c3_at 0x3fe3, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00695000
c3_at 0x3fe5, 2, je short 0x695032 ; VA=00695002
c3_at 0x3fe7, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00695004
c3_at 0x3fe9, 2, jl short 0x695032 ; VA=00695006
c3_at 0x3feb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00695008
c3_at 0x3fed, 5, call near 0x78eb70 ; VA=0069500A
c3_at 0x3ff2, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=0069500F
c3_at 0x3ff4, 2, jge short 0x695032 ; VA=00695011
c3_at 0x3ff6, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00695013
c3_at 0x3ff8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00695015
c3_at 0x3ffa, 5, call near 0x78e380 ; VA=00695017
c3_at 0x3fff, 3, mov eax, dword [byte eax + 0xc] ; VA=0069501C
c3_at 0x4002, 1, push eax ; VA=0069501F
c3_at 0x4003, 5, call near 0x705944 ; VA=00695020
c3_at 0x4008, 5, call near 0x705dbc ; VA=00695025
c3_at 0x400d, 1, pop edx ; VA=0069502A
c3_at 0x400e, 5, call near 0x78f90c ; VA=0069502B
c3_at 0x4013, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00695030
c3_at 0x4015, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00695032
c3_at 0x4017, 1, pop edi ; VA=00695034
c3_at 0x4018, 1, pop esi ; VA=00695035
c3_at 0x4019, 1, pop ebx ; VA=00695036
c3_at 0x401a, 1, pop ebp ; VA=00695037
c3_at 0x401b, 3, ret 8 ; VA=00695038
    D7_linker_align 1
c3_at 0x401f, 1, push ebp ; VA=0069503C
c3_at 0x4020, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069503D
c3_at 0x4022, 5, call near 0x705944 ; VA=0069503F
c3_at 0x4027, 5, call near 0x705dbc ; VA=00695044
c3_at 0x402c, 3, mov edx, dword [byte ebp + 8] ; VA=00695049
c3_at 0x402f, 5, call near 0x78f90c ; VA=0069504C
c3_at 0x4034, 1, pop ebp ; VA=00695051
c3_at 0x4035, 3, ret 4 ; VA=00695052
    D7_linker_align 3
c3_at 0x403b, 1, push ebp ; VA=00695058
c3_at 0x403c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00695059
c3_at 0x403e, 5, call near 0x705944 ; VA=0069505B
c3_at 0x4043, 3, mov edx, dword [byte ebp + 8] ; VA=00695060
c3_at 0x4046, 5, call near 0x706180 ; VA=00695063
c3_at 0x404b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00695068
c3_at 0x404d, 2, je short 0x695077 ; VA=0069506A
c3_at 0x404f, 3, mov edx, dword [byte ebp + 0xc] ; VA=0069506C
c3_at 0x4052, 3, mov eax, dword [byte eax + 0x48] ; VA=0069506F
c3_at 0x4055, 5, call near 0x79afbc ; VA=00695072
c3_at 0x405a, 1, pop ebp ; VA=00695077
c3_at 0x405b, 3, ret 8 ; VA=00695078
    D7_linker_align 1
c3_at 0x405f, 1, push ebp ; VA=0069507C
c3_at 0x4060, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069507D
c3_at 0x4062, 5, call near 0x705944 ; VA=0069507F
c3_at 0x4067, 3, mov edx, dword [byte ebp + 8] ; VA=00695084
c3_at 0x406a, 5, call near 0x706180 ; VA=00695087
c3_at 0x406f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069508C
c3_at 0x4071, 2, je short 0x69509a ; VA=0069508E
c3_at 0x4073, 3, mov eax, dword [byte eax + 0x48] ; VA=00695090
c3_at 0x4076, 5, call near 0x79afac ; VA=00695093
c3_at 0x407b, 2, jmp short 0x69509c ; VA=00695098
c3_at 0x407d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069509A
c3_at 0x407f, 1, pop ebp ; VA=0069509C
c3_at 0x4080, 3, ret 4 ; VA=0069509D
c3_at 0x4083, 1, push ebp ; VA=006950A0
c3_at 0x4084, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006950A1
c3_at 0x4086, 5, call near 0x705944 ; VA=006950A3
c3_at 0x408b, 3, mov edx, dword [byte ebp + 8] ; VA=006950A8
c3_at 0x408e, 5, call near 0x706180 ; VA=006950AB
c3_at 0x4093, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006950B0
c3_at 0x4095, 2, je short 0x6950c2 ; VA=006950B2
c3_at 0x4097, 3, mov ecx, dword [byte ebp + 0x10] ; VA=006950B4
c3_at 0x409a, 3, mov edx, dword [byte ebp + 0xc] ; VA=006950B7
c3_at 0x409d, 3, mov eax, dword [byte eax + 0x48] ; VA=006950BA
c3_at 0x40a0, 5, call near 0x79aff4 ; VA=006950BD
c3_at 0x40a5, 1, pop ebp ; VA=006950C2
c3_at 0x40a6, 3, ret 0xc ; VA=006950C3
    D7_linker_align 2
c3_at 0x40ab, 1, push ebp ; VA=006950C8
c3_at 0x40ac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006950C9
c3_at 0x40ae, 1, push ebx ; VA=006950CB
c3_at 0x40af, 5, call near 0x705944 ; VA=006950CC
c3_at 0x40b4, 3, mov edx, dword [byte ebp + 8] ; VA=006950D1
c3_at 0x40b7, 5, call near 0x7060d8 ; VA=006950D4
c3_at 0x40bc, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006950D9
c3_at 0x40be, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006950DB
c3_at 0x40c0, 2, je short 0x695105 ; VA=006950DD
c3_at 0x40c2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006950DF
c3_at 0x40c4, 5, call near 0x7b049c ; VA=006950E1
c3_at 0x40c9, 3, mov eax, dword [byte eax + 0x48] ; VA=006950E6
c3_at 0x40cc, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006950E9
c3_at 0x40ce, 5, call near 0x79b014 ; VA=006950EB
c3_at 0x40d3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006950F0
c3_at 0x40d5, 2, jge short 0x695105 ; VA=006950F2
c3_at 0x40d7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006950F4
c3_at 0x40d9, 5, call near 0x7b049c ; VA=006950F6
c3_at 0x40de, 3, mov eax, dword [byte eax + 0x48] ; VA=006950FB
c3_at 0x40e1, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006950FE
c3_at 0x40e3, 2, mov ecx, dword [eax] ; VA=00695100
c3_at 0x40e5, 3, call dword [byte ecx + 8] ; VA=00695102
c3_at 0x40e8, 1, pop ebx ; VA=00695105
c3_at 0x40e9, 1, pop ebp ; VA=00695106
c3_at 0x40ea, 3, ret 4 ; VA=00695107
    D7_linker_align 2
c3_at 0x40ef, 1, push ebp ; VA=0069510C
c3_at 0x40f0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069510D
c3_at 0x40f2, 1, push ebx ; VA=0069510F
c3_at 0x40f3, 5, call near 0x705944 ; VA=00695110
c3_at 0x40f8, 3, mov edx, dword [byte ebp + 8] ; VA=00695115
c3_at 0x40fb, 5, call near 0x7060d8 ; VA=00695118
c3_at 0x4100, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069511D
c3_at 0x4102, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069511F
c3_at 0x4104, 2, je short 0x695143 ; VA=00695121
c3_at 0x4106, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00695123
c3_at 0x4108, 5, call near 0x7b049c ; VA=00695125
c3_at 0x410d, 3, mov eax, dword [byte eax + 0x48] ; VA=0069512A
c3_at 0x4110, 2, mov edx, dword [eax] ; VA=0069512D
c3_at 0x4112, 3, call dword [byte edx + 0x14] ; VA=0069512F
c3_at 0x4115, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00695132
c3_at 0x4117, 5, call near 0x7b049c ; VA=00695134
c3_at 0x411c, 3, mov eax, dword [byte eax + 0x48] ; VA=00695139
c3_at 0x411f, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0069513C
c3_at 0x4121, 2, mov ecx, dword [eax] ; VA=0069513E
c3_at 0x4123, 3, call dword [byte ecx + 8] ; VA=00695140
c3_at 0x4126, 1, pop ebx ; VA=00695143
c3_at 0x4127, 1, pop ebp ; VA=00695144
c3_at 0x4128, 3, ret 4 ; VA=00695145
c3_at 0x412b, 1, push ebp ; VA=00695148
c3_at 0x412c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00695149
c3_at 0x412e, 5, call near 0x705944 ; VA=0069514B
c3_at 0x4133, 3, mov edx, dword [byte ebp + 8] ; VA=00695150
c3_at 0x4136, 5, call near 0x706180 ; VA=00695153
c3_at 0x413b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00695158
c3_at 0x413d, 2, je short 0x695164 ; VA=0069515A
c3_at 0x413f, 3, mov eax, dword [byte eax + 0x48] ; VA=0069515C
c3_at 0x4142, 2, mov edx, dword [eax] ; VA=0069515F
c3_at 0x4144, 3, call dword [byte edx + 0x14] ; VA=00695161
c3_at 0x4147, 1, pop ebp ; VA=00695164
c3_at 0x4148, 3, ret 4 ; VA=00695165
c3_at 0x414b, 1, push ebp ; VA=00695168
c3_at 0x414c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00695169
c3_at 0x414e, 1, push ebx ; VA=0069516B
c3_at 0x414f, 1, push esi ; VA=0069516C
c3_at 0x4150, 5, call near 0x705944 ; VA=0069516D
c3_at 0x4155, 3, mov edx, dword [byte ebp + 8] ; VA=00695172
c3_at 0x4158, 5, call near 0x706180 ; VA=00695175
c3_at 0x415d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069517A
c3_at 0x415f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069517C
c3_at 0x4161, 2, je short 0x6951ad ; VA=0069517E
c3_at 0x4163, 3, mov esi, dword [byte ebx + 0x48] ; VA=00695180
c3_at 0x4166, 4, cmp byte [byte esi + 8], strict byte 0 ; VA=00695183
c3_at 0x416a, 2, je short 0x6951ad ; VA=00695187
c3_at 0x416c, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00695189
c3_at 0x416e, 5, call near 0x79af6c ; VA=0069518B
c3_at 0x4173, 1, dec eax ; VA=00695190
c3_at 0x4174, 3, cmp eax, strict byte 0 ; VA=00695191
c3_at 0x4177, 2, jl short 0x6951ad ; VA=00695194
c3_at 0x4179, 2, c3rr 0x89, eax, esi ; mov esi, eax ; VA=00695196
c3_at 0x417b, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00695198
c3_at 0x417d, 3, mov eax, dword [byte ebx + 0x48] ; VA=0069519A
c3_at 0x4180, 5, call near 0x79af38 ; VA=0069519D
c3_at 0x4185, 5, call near 0x7b50b8 ; VA=006951A2
c3_at 0x418a, 1, dec esi ; VA=006951A7
c3_at 0x418b, 3, cmp esi, strict byte -1 ; VA=006951A8
c3_at 0x418e, 2, jne short 0x695198 ; VA=006951AB
c3_at 0x4190, 1, pop esi ; VA=006951AD
c3_at 0x4191, 1, pop ebx ; VA=006951AE
c3_at 0x4192, 1, pop ebp ; VA=006951AF
c3_at 0x4193, 3, ret 4 ; VA=006951B0
    db 0x90 ; Delphi code fill between installed routines before ApplyGroupStretchBrush
c3_at 0x4197, 1, push ebp ; VA=006951B4
c3_at 0x4198, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006951B5
c3_at 0x419a, 5, call near 0x705944 ; VA=006951B7
c3_at 0x419f, 3, mov edx, dword [byte ebp + 8] ; VA=006951BC
c3_at 0x41a2, 5, call near 0x7060d8 ; VA=006951BF
c3_at 0x41a7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006951C4
c3_at 0x41a9, 2, je short 0x6951cd ; VA=006951C6
c3_at 0x41ab, 5, call near 0x7b50b8 ; VA=006951C8
c3_at 0x41b0, 1, pop ebp ; VA=006951CD
c3_at 0x41b1, 3, ret 4 ; VA=006951CE
    D7_linker_align 3
c3_at 0x41b7, 1, push ebp ; VA=006951D4
c3_at 0x41b8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006951D5
c3_at 0x41ba, 5, call near 0x705944 ; VA=006951D7
c3_at 0x41bf, 3, mov edx, dword [byte ebp + 8] ; VA=006951DC
c3_at 0x41c2, 5, call near 0x706180 ; VA=006951DF
c3_at 0x41c7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006951E4
c3_at 0x41c9, 2, je short 0x6951f1 ; VA=006951E6
c3_at 0x41cb, 3, mov eax, dword [byte eax + 0x48] ; VA=006951E8
c3_at 0x41ce, 3, mov dl, byte [byte ebp + 0xc] ; VA=006951EB
c3_at 0x41d1, 3, mov byte [byte eax + 8], dl ; VA=006951EE
c3_at 0x41d4, 1, pop ebp ; VA=006951F1
c3_at 0x41d5, 3, ret 8 ; VA=006951F2
    D7_linker_align 3
c3_at 0x41db, 1, push ebp ; VA=006951F8
c3_at 0x41dc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006951F9
c3_at 0x41de, 1, push ebx ; VA=006951FB
c3_at 0x41df, 5, call near 0x705944 ; VA=006951FC
c3_at 0x41e4, 3, mov edx, dword [byte ebp + 8] ; VA=00695201
c3_at 0x41e7, 5, call near 0x706180 ; VA=00695204
c3_at 0x41ec, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00695209
c3_at 0x41ee, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069520B
c3_at 0x41f0, 2, je short 0x695222 ; VA=0069520D
c3_at 0x41f2, 5, call near 0x705944 ; VA=0069520F
c3_at 0x41f7, 3, mov eax, dword [byte eax + 0x4c] ; VA=00695214
c3_at 0x41fa, 3, mov eax, dword [byte eax + 0x68] ; VA=00695217
c3_at 0x41fd, 3, mov edx, dword [byte ebx + 0x48] ; VA=0069521A
c3_at 0x4200, 5, call near 0x73fc60 ; VA=0069521D
c3_at 0x4205, 1, pop ebx ; VA=00695222
c3_at 0x4206, 1, pop ebp ; VA=00695223
c3_at 0x4207, 3, ret 4 ; VA=00695224
    D7_linker_align 1
c3_at 0x420b, 1, push ebp ; VA=00695228
c3_at 0x420c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00695229
c3_at 0x420e, 1, push ebx ; VA=0069522B
c3_at 0x420f, 1, push esi ; VA=0069522C
c3_at 0x4210, 5, call near 0x705944 ; VA=0069522D
c3_at 0x4215, 3, mov edx, dword [byte ebp + 8] ; VA=00695232
c3_at 0x4218, 5, call near 0x706180 ; VA=00695235
c3_at 0x421d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069523A
c3_at 0x421f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069523C
c3_at 0x4221, 2, je short 0x695268 ; VA=0069523E
c3_at 0x4223, 3, mov esi, dword [byte ebp + 0xc] ; VA=00695240
c3_at 0x4226, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00695243
c3_at 0x4228, 2, jl short 0x695264 ; VA=00695245
c3_at 0x422a, 3, mov eax, dword [byte ebx + 0x48] ; VA=00695247
c3_at 0x422d, 5, call near 0x79af6c ; VA=0069524A
c3_at 0x4232, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=0069524F
c3_at 0x4234, 2, jge short 0x695264 ; VA=00695251
c3_at 0x4236, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00695253
c3_at 0x4238, 3, mov eax, dword [byte ebx + 0x48] ; VA=00695255
c3_at 0x423b, 5, call near 0x79af38 ; VA=00695258
c3_at 0x4240, 5, call near 0x7b03c0 ; VA=0069525D
c3_at 0x4245, 2, jmp short 0x69526a ; VA=00695262
c3_at 0x4247, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00695264
c3_at 0x4249, 2, jmp short 0x69526a ; VA=00695266
c3_at 0x424b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00695268
c3_at 0x424d, 1, pop esi ; VA=0069526A
c3_at 0x424e, 1, pop ebx ; VA=0069526B
c3_at 0x424f, 1, pop ebp ; VA=0069526C
c3_at 0x4250, 3, ret 8 ; VA=0069526D
c3_at 0x4253, 1, push ebp ; VA=00695270
c3_at 0x4254, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00695271
c3_at 0x4256, 5, call near 0x705944 ; VA=00695273
c3_at 0x425b, 3, mov edx, dword [byte ebp + 8] ; VA=00695278
c3_at 0x425e, 5, call near 0x706180 ; VA=0069527B
c3_at 0x4263, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00695280
c3_at 0x4265, 2, je short 0x69528c ; VA=00695282
c3_at 0x4267, 3, mov eax, dword [byte eax + 0x48] ; VA=00695284
c3_at 0x426a, 3, mov al, byte [byte eax + 8] ; VA=00695287
c3_at 0x426d, 2, jmp short 0x69528e ; VA=0069528A
c3_at 0x426f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069528C
c3_at 0x4271, 1, pop ebp ; VA=0069528E
c3_at 0x4272, 3, ret 4 ; VA=0069528F
    D7_linker_align 2
c3_at 0x4277, 1, push ebp ; VA=00695294
c3_at 0x4278, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00695295
c3_at 0x427a, 5, call near 0x705944 ; VA=00695297
c3_at 0x427f, 3, mov edx, dword [byte ebp + 8] ; VA=0069529C
c3_at 0x4282, 5, call near 0x706180 ; VA=0069529F
c3_at 0x4287, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006952A4
c3_at 0x4289, 2, je short 0x6952b2 ; VA=006952A6
c3_at 0x428b, 3, mov eax, dword [byte eax + 0x48] ; VA=006952A8
c3_at 0x428e, 5, call near 0x79af6c ; VA=006952AB
c3_at 0x4293, 2, jmp short 0x6952b4 ; VA=006952B0
c3_at 0x4295, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006952B2
c3_at 0x4297, 1, pop ebp ; VA=006952B4
c3_at 0x4298, 3, ret 4 ; VA=006952B5
c3_at 0x429b, 1, push ebp ; VA=006952B8
c3_at 0x429c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006952B9
c3_at 0x429e, 5, call near 0x705944 ; VA=006952BB
c3_at 0x42a3, 3, mov edx, dword [byte ebp + 8] ; VA=006952C0
c3_at 0x42a6, 5, call near 0x7060d8 ; VA=006952C3
c3_at 0x42ab, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006952C8
c3_at 0x42ad, 2, je short 0x6952d4 ; VA=006952CA
c3_at 0x42af, 6, mov eax, dword [dword eax + 0xe4] ; VA=006952CC
c3_at 0x42b5, 2, jmp short 0x6952d9 ; VA=006952D2
c3_at 0x42b7, 5, mov eax, strict dword 1 ; VA=006952D4
c3_at 0x42bc, 1, pop ebp ; VA=006952D9
c3_at 0x42bd, 3, ret 4 ; VA=006952DA
    D7_linker_align 3
c3_at 0x42c3, 1, push ebp ; VA=006952E0
c3_at 0x42c4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006952E1
c3_at 0x42c6, 5, call near 0x705944 ; VA=006952E3
c3_at 0x42cb, 3, mov edx, dword [byte ebp + 8] ; VA=006952E8
c3_at 0x42ce, 5, call near 0x7060d8 ; VA=006952EB
c3_at 0x42d3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006952F0
c3_at 0x42d5, 2, je short 0x6952fb ; VA=006952F2
c3_at 0x42d7, 5, call near 0x7b4f2c ; VA=006952F4
c3_at 0x42dc, 2, jmp short 0x695300 ; VA=006952F9
c3_at 0x42de, 5, mov eax, strict dword 1 ; VA=006952FB
c3_at 0x42e3, 1, pop ebp ; VA=00695300
c3_at 0x42e4, 3, ret 4 ; VA=00695301
c3_at 0x42e7, 1, push ebp ; VA=00695304
c3_at 0x42e8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00695305
c3_at 0x42ea, 1, push ecx ; VA=00695307
c3_at 0x42eb, 5, call near 0x705944 ; VA=00695308
c3_at 0x42f0, 3, mov edx, dword [byte ebp + 8] ; VA=0069530D
c3_at 0x42f3, 5, call near 0x7060d8 ; VA=00695310
c3_at 0x42f8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00695315
c3_at 0x42fa, 2, je short 0x695324 ; VA=00695317
c3_at 0x42fc, 6, mov eax, dword [dword eax + 0xf4] ; VA=00695319
c3_at 0x4302, 3, mov dword [byte ebp - 4], eax ; VA=0069531F
c3_at 0x4305, 2, jmp short 0x695329 ; VA=00695322
c3_at 0x4307, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00695324
c3_at 0x4309, 3, mov dword [byte ebp - 4], eax ; VA=00695326
c3_at 0x430c, 3, fld dword [byte ebp - 4] ; VA=00695329
c3_at 0x430f, 1, pop ecx ; VA=0069532C
c3_at 0x4310, 1, pop ebp ; VA=0069532D
c3_at 0x4311, 3, ret 4 ; VA=0069532E
    D7_linker_align 3
c3_at 0x4317, 1, push ebp ; VA=00695334
c3_at 0x4318, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00695335
c3_at 0x431a, 1, push ecx ; VA=00695337
c3_at 0x431b, 5, call near 0x705944 ; VA=00695338
c3_at 0x4320, 3, mov edx, dword [byte ebp + 8] ; VA=0069533D
c3_at 0x4323, 5, call near 0x7060d8 ; VA=00695340
c3_at 0x4328, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00695345
c3_at 0x432a, 2, je short 0x695354 ; VA=00695347
c3_at 0x432c, 6, mov eax, dword [dword eax + 0xe8] ; VA=00695349
c3_at 0x4332, 3, mov dword [byte ebp - 4], eax ; VA=0069534F
c3_at 0x4335, 2, jmp short 0x69535b ; VA=00695352
c3_at 0x4337, 7, mov dword [byte ebp - 4], strict dword 0x3f800000 ; VA=00695354
c3_at 0x433e, 3, fld dword [byte ebp - 4] ; VA=0069535B
c3_at 0x4341, 1, pop ecx ; VA=0069535E
c3_at 0x4342, 1, pop ebp ; VA=0069535F
c3_at 0x4343, 3, ret 4 ; VA=00695360
    D7_linker_align 1
c3_at 0x4347, 1, push ebp ; VA=00695364
c3_at 0x4348, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00695365
c3_at 0x434a, 1, push ecx ; VA=00695367
c3_at 0x434b, 5, call near 0x705944 ; VA=00695368
c3_at 0x4350, 3, mov edx, dword [byte ebp + 8] ; VA=0069536D
c3_at 0x4353, 5, call near 0x7060d8 ; VA=00695370
c3_at 0x4358, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00695375
c3_at 0x435a, 2, je short 0x695384 ; VA=00695377
c3_at 0x435c, 6, mov eax, dword [dword eax + 0xf0] ; VA=00695379
c3_at 0x4362, 3, mov dword [byte ebp - 4], eax ; VA=0069537F
c3_at 0x4365, 2, jmp short 0x69538b ; VA=00695382
c3_at 0x4367, 7, mov dword [byte ebp - 4], strict dword 0x3f800000 ; VA=00695384
c3_at 0x436e, 3, fld dword [byte ebp - 4] ; VA=0069538B
c3_at 0x4371, 1, pop ecx ; VA=0069538E
c3_at 0x4372, 1, pop ebp ; VA=0069538F
c3_at 0x4373, 3, ret 4 ; VA=00695390
    D7_linker_align 1
c3_at 0x4377, 1, push ebp ; VA=00695394
c3_at 0x4378, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00695395
c3_at 0x437a, 5, call near 0x705944 ; VA=00695397
c3_at 0x437f, 3, mov edx, dword [byte ebp + 8] ; VA=0069539C
c3_at 0x4382, 5, call near 0x7060d8 ; VA=0069539F
c3_at 0x4387, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006953A4
c3_at 0x4389, 2, je short 0x6953b1 ; VA=006953A6
c3_at 0x438b, 3, mov edx, dword [byte ebp + 0xc] ; VA=006953A8
c3_at 0x438e, 6, mov dword [dword eax + 0xe4], edx ; VA=006953AB
c3_at 0x4394, 1, pop ebp ; VA=006953B1
c3_at 0x4395, 3, ret 8 ; VA=006953B2
    db 0x8d, 0x40, 0x00 ; Delphi code fill between installed routines before sub_006953B8
c3_at 0x439b, 1, push ebp ; VA=006953B8
c3_at 0x439c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006953B9
c3_at 0x439e, 3, add esp, strict byte -0xc ; VA=006953BB
c3_at 0x43a1, 1, push ebx ; VA=006953BE
c3_at 0x43a2, 5, call near 0x705944 ; VA=006953BF
c3_at 0x43a7, 3, mov edx, dword [byte ebp + 8] ; VA=006953C4
c3_at 0x43aa, 5, call near 0x7060d8 ; VA=006953C7
c3_at 0x43af, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006953CC
c3_at 0x43b1, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006953CE
c3_at 0x43b3, 2, je short 0x695411 ; VA=006953D0
c3_at 0x43b5, 3, mov eax, dword [byte ebp + 0xc] ; VA=006953D2
c3_at 0x43b8, 6, mov dword [dword ebx + 0xf4], eax ; VA=006953D5
c3_at 0x43be, 6, fld dword [dword ebx + 0xf4] ; VA=006953DB
c3_at 0x43c4, 6, fsub dword [dword 0x695418] ; VA=006953E1
c3_at 0x43ca, 3, add esp, strict byte -4 ; VA=006953E7
c3_at 0x43cd, 3, fstp dword [esp] ; VA=006953EA
c3_at 0x43d0, 1, wait ; VA=006953ED
c3_at 0x43d1, 3, lea eax, [byte ebp - 0xc] ; VA=006953EE
c3_at 0x43d4, 5, call near 0x510464 ; VA=006953F1
c3_at 0x43d9, 3, mov eax, dword [byte ebp - 0xc] ; VA=006953F6
c3_at 0x43dc, 6, mov dword [dword ebx + 0xf8], eax ; VA=006953F9
c3_at 0x43e2, 3, mov eax, dword [byte ebp - 8] ; VA=006953FF
c3_at 0x43e5, 6, mov dword [dword ebx + 0xfc], eax ; VA=00695402
c3_at 0x43eb, 3, mov eax, dword [byte ebp - 4] ; VA=00695408
c3_at 0x43ee, 6, mov dword [dword ebx + 0x100], eax ; VA=0069540B
c3_at 0x43f4, 1, pop ebx ; VA=00695411
c3_at 0x43f5, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00695412
c3_at 0x43f7, 1, pop ebp ; VA=00695414
c3_at 0x43f8, 3, ret 8 ; VA=00695415
    db 0x0, 0x0, 0xb4, 0x42 ; literal@00695418.sub_006953B8
c3_at 0x43ff, 1, push ebp ; VA=0069541C
c3_at 0x4400, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069541D
c3_at 0x4402, 3, add esp, strict byte -0xc ; VA=0069541F
c3_at 0x4405, 1, push ebx ; VA=00695422
c3_at 0x4406, 5, call near 0x705944 ; VA=00695423
c3_at 0x440b, 3, mov edx, dword [byte ebp + 8] ; VA=00695428
c3_at 0x440e, 5, call near 0x7060d8 ; VA=0069542B
c3_at 0x4413, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00695430
c3_at 0x4415, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00695432
c3_at 0x4417, 2, je short 0x695461 ; VA=00695434
c3_at 0x4419, 3, push dword [byte ebp + 0xc] ; VA=00695436
c3_at 0x441c, 2, push strict byte 0 ; VA=00695439
c3_at 0x441e, 3, push dword [byte ebp + 0x10] ; VA=0069543B
c3_at 0x4421, 3, lea eax, [byte ebp - 0xc] ; VA=0069543E
c3_at 0x4424, 5, call near 0x4a2144 ; VA=00695441
c3_at 0x4429, 3, mov eax, dword [byte ebp - 0xc] ; VA=00695446
c3_at 0x442c, 6, mov dword [dword ebx + 0xe8], eax ; VA=00695449
c3_at 0x4432, 3, mov eax, dword [byte ebp - 8] ; VA=0069544F
c3_at 0x4435, 6, mov dword [dword ebx + 0xec], eax ; VA=00695452
c3_at 0x443b, 3, mov eax, dword [byte ebp - 4] ; VA=00695458
c3_at 0x443e, 6, mov dword [dword ebx + 0xf0], eax ; VA=0069545B
c3_at 0x4444, 1, pop ebx ; VA=00695461
c3_at 0x4445, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00695462
c3_at 0x4447, 1, pop ebp ; VA=00695464
c3_at 0x4448, 3, ret 0xc ; VA=00695465
c3_at 0x444b, 1, push ebp ; VA=00695468
c3_at 0x444c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00695469
c3_at 0x444e, 5, call near 0x705944 ; VA=0069546B
c3_at 0x4453, 3, mov edx, dword [byte ebp + 8] ; VA=00695470
c3_at 0x4456, 5, call near 0x7060d8 ; VA=00695473
c3_at 0x445b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00695478
c3_at 0x445d, 2, je short 0x695485 ; VA=0069547A
c3_at 0x445f, 3, mov dl, byte [byte ebp + 0xc] ; VA=0069547C
c3_at 0x4462, 6, mov byte [dword eax + 0x1a0], dl ; VA=0069547F
c3_at 0x4468, 1, pop ebp ; VA=00695485
c3_at 0x4469, 3, ret 8 ; VA=00695486
    D7_linker_align 3
c3_at 0x446f, 1, push ebp ; VA=0069548C
c3_at 0x4470, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069548D
c3_at 0x4472, 5, call near 0x705944 ; VA=0069548F
c3_at 0x4477, 3, mov edx, dword [byte ebp + 8] ; VA=00695494
c3_at 0x447a, 5, call near 0x7060d8 ; VA=00695497
c3_at 0x447f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069549C
c3_at 0x4481, 2, je short 0x6954a8 ; VA=0069549E
c3_at 0x4483, 6, mov al, byte [dword eax + 0x1a0] ; VA=006954A0
c3_at 0x4489, 2, jmp short 0x6954aa ; VA=006954A6
c3_at 0x448b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006954A8
c3_at 0x448d, 1, pop ebp ; VA=006954AA
c3_at 0x448e, 3, ret 4 ; VA=006954AB
    D7_linker_align 2
c3_at 0x4493, 1, push ebp ; VA=006954B0
c3_at 0x4494, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006954B1
c3_at 0x4496, 5, call near 0x705944 ; VA=006954B3
c3_at 0x449b, 3, mov edx, dword [byte ebp + 8] ; VA=006954B8
c3_at 0x449e, 5, call near 0x706180 ; VA=006954BB
c3_at 0x44a3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006954C0
c3_at 0x44a5, 2, je short 0x6954cd ; VA=006954C2
c3_at 0x44a7, 3, mov eax, dword [byte eax + 0x48] ; VA=006954C4
c3_at 0x44aa, 3, mov dl, byte [byte ebp + 0xc] ; VA=006954C7
c3_at 0x44ad, 3, mov byte [byte eax + 0x14], dl ; VA=006954CA
c3_at 0x44b0, 1, pop ebp ; VA=006954CD
c3_at 0x44b1, 3, ret 8 ; VA=006954CE
    D7_linker_align 3
c3_at 0x44b7, 1, push ebp ; VA=006954D4
c3_at 0x44b8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006954D5
c3_at 0x44ba, 5, call near 0x705944 ; VA=006954D7
c3_at 0x44bf, 3, mov edx, dword [byte ebp + 8] ; VA=006954DC
c3_at 0x44c2, 5, call near 0x706180 ; VA=006954DF
c3_at 0x44c7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006954E4
c3_at 0x44c9, 2, je short 0x6954f0 ; VA=006954E6
c3_at 0x44cb, 3, mov eax, dword [byte eax + 0x48] ; VA=006954E8
c3_at 0x44ce, 3, mov al, byte [byte eax + 0x14] ; VA=006954EB
c3_at 0x44d1, 2, jmp short 0x6954f2 ; VA=006954EE
c3_at 0x44d3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006954F0
c3_at 0x44d5, 1, pop ebp ; VA=006954F2
c3_at 0x44d6, 3, ret 4 ; VA=006954F3
    D7_linker_align 2
c3_at 0x44db, 1, push ebp ; VA=006954F8
c3_at 0x44dc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006954F9
c3_at 0x44de, 3, add esp, strict byte -0xc ; VA=006954FB
c3_at 0x44e1, 1, push ebx ; VA=006954FE
c3_at 0x44e2, 1, push esi ; VA=006954FF
c3_at 0x44e3, 5, call near 0x705944 ; VA=00695500
c3_at 0x44e8, 3, mov edx, dword [byte ebp + 8] ; VA=00695505
c3_at 0x44eb, 5, call near 0x706180 ; VA=00695508
c3_at 0x44f0, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0069550D
c3_at 0x44f2, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0069550F
c3_at 0x44f4, 6, je near 0x6955e3 ; VA=00695511
c3_at 0x44fa, 3, push dword [byte ebp + 0xc] ; VA=00695517
c3_at 0x44fd, 3, mov eax, dword [byte esi + 0x48] ; VA=0069551A
c3_at 0x4500, 5, call near 0x79b1e0 ; VA=0069551D
c3_at 0x4505, 3, fstp dword [byte ebp + 0xc] ; VA=00695522
c3_at 0x4508, 1, wait ; VA=00695525
c3_at 0x4509, 3, push dword [byte ebp + 0x10] ; VA=00695526
c3_at 0x450c, 3, mov eax, dword [byte esi + 0x48] ; VA=00695529
c3_at 0x450f, 5, call near 0x79b24c ; VA=0069552C
c3_at 0x4514, 3, fstp dword [byte ebp + 0x10] ; VA=00695531
c3_at 0x4517, 1, wait ; VA=00695534
c3_at 0x4518, 3, push dword [byte ebp + 0xc] ; VA=00695535
c3_at 0x451b, 2, push strict byte 0 ; VA=00695538
c3_at 0x451d, 3, push dword [byte ebp + 0x10] ; VA=0069553A
c3_at 0x4520, 3, lea eax, [byte ebp - 0xc] ; VA=0069553D
c3_at 0x4523, 5, call near 0x4a2144 ; VA=00695540
c3_at 0x4528, 5, call near 0x705944 ; VA=00695545
c3_at 0x452d, 5, call near 0x705dbc ; VA=0069554A
c3_at 0x4532, 3, mov eax, dword [byte eax + 0x4c] ; VA=0069554F
c3_at 0x4535, 3, mov edx, dword [byte ebp - 0xc] ; VA=00695552
c3_at 0x4538, 3, mov dword [byte eax + 0x28], edx ; VA=00695555
c3_at 0x453b, 3, mov edx, dword [byte ebp - 8] ; VA=00695558
c3_at 0x453e, 3, mov dword [byte eax + 0x2c], edx ; VA=0069555B
c3_at 0x4541, 3, mov edx, dword [byte ebp - 4] ; VA=0069555E
c3_at 0x4544, 3, mov dword [byte eax + 0x30], edx ; VA=00695561
c3_at 0x4547, 3, push dword [byte ebp + 0x18] ; VA=00695564
c3_at 0x454a, 2, push strict byte 0 ; VA=00695567
c3_at 0x454c, 3, push dword [byte ebp + 0x1c] ; VA=00695569
c3_at 0x454f, 3, lea eax, [byte ebp - 0xc] ; VA=0069556C
c3_at 0x4552, 5, call near 0x4a2144 ; VA=0069556F
c3_at 0x4557, 5, call near 0x705944 ; VA=00695574
c3_at 0x455c, 5, call near 0x705dbc ; VA=00695579
c3_at 0x4561, 3, mov eax, dword [byte eax + 0x4c] ; VA=0069557E
c3_at 0x4564, 3, mov edx, dword [byte ebp - 0xc] ; VA=00695581
c3_at 0x4567, 3, mov dword [byte eax + 0x10], edx ; VA=00695584
c3_at 0x456a, 3, mov edx, dword [byte ebp - 8] ; VA=00695587
c3_at 0x456d, 3, mov dword [byte eax + 0x14], edx ; VA=0069558A
c3_at 0x4570, 3, mov edx, dword [byte ebp - 4] ; VA=0069558D
c3_at 0x4573, 3, mov dword [byte eax + 0x18], edx ; VA=00695590
c3_at 0x4576, 5, call near 0x705944 ; VA=00695593
c3_at 0x457b, 5, call near 0x705dbc ; VA=00695598
c3_at 0x4580, 3, mov eax, dword [byte eax + 0x4c] ; VA=0069559D
c3_at 0x4583, 3, mov bl, byte [byte eax + 0x1c] ; VA=006955A0
c3_at 0x4586, 5, call near 0x705944 ; VA=006955A3
c3_at 0x458b, 5, call near 0x705dbc ; VA=006955A8
c3_at 0x4590, 3, mov eax, dword [byte eax + 0x4c] ; VA=006955AD
c3_at 0x4593, 3, mov dl, byte [byte ebp + 0x14] ; VA=006955B0
c3_at 0x4596, 3, mov byte [byte eax + 0x1c], dl ; VA=006955B3
c3_at 0x4599, 5, call near 0x705944 ; VA=006955B6
c3_at 0x459e, 5, call near 0x705dbc ; VA=006955BB
c3_at 0x45a3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006955C0
c3_at 0x45a6, 3, mov edx, dword [byte esi + 0x48] ; VA=006955C3
c3_at 0x45a9, 2, mov ecx, dword [eax] ; VA=006955C6
c3_at 0x45ab, 3, call dword [byte ecx + 4] ; VA=006955C8
c3_at 0x45ae, 5, call near 0x705944 ; VA=006955CB
c3_at 0x45b3, 5, call near 0x705dbc ; VA=006955D0
c3_at 0x45b8, 3, mov eax, dword [byte eax + 0x4c] ; VA=006955D5
c3_at 0x45bb, 3, mov byte [byte eax + 0x1c], bl ; VA=006955D8
c3_at 0x45be, 3, mov eax, dword [byte esi + 0x48] ; VA=006955DB
c3_at 0x45c1, 3, mov al, byte [byte eax + 8] ; VA=006955DE
c3_at 0x45c4, 2, jmp short 0x6955e5 ; VA=006955E1
c3_at 0x45c6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006955E3
c3_at 0x45c8, 1, pop esi ; VA=006955E5
c3_at 0x45c9, 1, pop ebx ; VA=006955E6
c3_at 0x45ca, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006955E7
c3_at 0x45cc, 1, pop ebp ; VA=006955E9
c3_at 0x45cd, 3, ret 0x18 ; VA=006955EA
    D7_linker_align 3
c3_at 0x45d3, 1, push ebp ; VA=006955F0
c3_at 0x45d4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006955F1
c3_at 0x45d6, 3, add esp, strict byte -0xc ; VA=006955F3
c3_at 0x45d9, 1, push ebx ; VA=006955F6
c3_at 0x45da, 1, push esi ; VA=006955F7
c3_at 0x45db, 5, call near 0x705944 ; VA=006955F8
c3_at 0x45e0, 3, mov edx, dword [byte ebp + 8] ; VA=006955FD
c3_at 0x45e3, 5, call near 0x706180 ; VA=00695600
c3_at 0x45e8, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00695605
c3_at 0x45ea, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00695607
c3_at 0x45ec, 6, je near 0x6956db ; VA=00695609
c3_at 0x45f2, 3, push dword [byte ebp + 0xc] ; VA=0069560F
c3_at 0x45f5, 3, mov eax, dword [byte esi + 0x48] ; VA=00695612
c3_at 0x45f8, 5, call near 0x79b1e0 ; VA=00695615
c3_at 0x45fd, 3, fstp dword [byte ebp + 0xc] ; VA=0069561A
c3_at 0x4600, 1, wait ; VA=0069561D
c3_at 0x4601, 3, push dword [byte ebp + 0x10] ; VA=0069561E
c3_at 0x4604, 3, mov eax, dword [byte esi + 0x48] ; VA=00695621
c3_at 0x4607, 5, call near 0x79b24c ; VA=00695624
c3_at 0x460c, 3, fstp dword [byte ebp + 0x10] ; VA=00695629
c3_at 0x460f, 1, wait ; VA=0069562C
c3_at 0x4610, 3, push dword [byte ebp + 0xc] ; VA=0069562D
c3_at 0x4613, 2, push strict byte 0 ; VA=00695630
c3_at 0x4615, 3, push dword [byte ebp + 0x10] ; VA=00695632
c3_at 0x4618, 3, lea eax, [byte ebp - 0xc] ; VA=00695635
c3_at 0x461b, 5, call near 0x4a2144 ; VA=00695638
c3_at 0x4620, 5, call near 0x705944 ; VA=0069563D
c3_at 0x4625, 5, call near 0x705dbc ; VA=00695642
c3_at 0x462a, 3, mov eax, dword [byte eax + 0x50] ; VA=00695647
c3_at 0x462d, 3, mov edx, dword [byte ebp - 0xc] ; VA=0069564A
c3_at 0x4630, 3, mov dword [byte eax + 0x28], edx ; VA=0069564D
c3_at 0x4633, 3, mov edx, dword [byte ebp - 8] ; VA=00695650
c3_at 0x4636, 3, mov dword [byte eax + 0x2c], edx ; VA=00695653
c3_at 0x4639, 3, mov edx, dword [byte ebp - 4] ; VA=00695656
c3_at 0x463c, 3, mov dword [byte eax + 0x30], edx ; VA=00695659
c3_at 0x463f, 3, push dword [byte ebp + 0x18] ; VA=0069565C
c3_at 0x4642, 2, push strict byte 0 ; VA=0069565F
c3_at 0x4644, 3, push dword [byte ebp + 0x1c] ; VA=00695661
c3_at 0x4647, 3, lea eax, [byte ebp - 0xc] ; VA=00695664
c3_at 0x464a, 5, call near 0x4a2144 ; VA=00695667
c3_at 0x464f, 5, call near 0x705944 ; VA=0069566C
c3_at 0x4654, 5, call near 0x705dbc ; VA=00695671
c3_at 0x4659, 3, mov eax, dword [byte eax + 0x50] ; VA=00695676
c3_at 0x465c, 3, mov edx, dword [byte ebp - 0xc] ; VA=00695679
c3_at 0x465f, 3, mov dword [byte eax + 0x10], edx ; VA=0069567C
c3_at 0x4662, 3, mov edx, dword [byte ebp - 8] ; VA=0069567F
c3_at 0x4665, 3, mov dword [byte eax + 0x14], edx ; VA=00695682
c3_at 0x4668, 3, mov edx, dword [byte ebp - 4] ; VA=00695685
c3_at 0x466b, 3, mov dword [byte eax + 0x18], edx ; VA=00695688
c3_at 0x466e, 5, call near 0x705944 ; VA=0069568B
c3_at 0x4673, 5, call near 0x705dbc ; VA=00695690
c3_at 0x4678, 3, mov eax, dword [byte eax + 0x50] ; VA=00695695
c3_at 0x467b, 3, mov bl, byte [byte eax + 0x1c] ; VA=00695698
c3_at 0x467e, 5, call near 0x705944 ; VA=0069569B
c3_at 0x4683, 5, call near 0x705dbc ; VA=006956A0
c3_at 0x4688, 3, mov eax, dword [byte eax + 0x50] ; VA=006956A5
c3_at 0x468b, 3, mov dl, byte [byte ebp + 0x14] ; VA=006956A8
c3_at 0x468e, 3, mov byte [byte eax + 0x1c], dl ; VA=006956AB
c3_at 0x4691, 5, call near 0x705944 ; VA=006956AE
c3_at 0x4696, 5, call near 0x705dbc ; VA=006956B3
c3_at 0x469b, 3, mov eax, dword [byte eax + 0x50] ; VA=006956B8
c3_at 0x469e, 3, mov edx, dword [byte esi + 0x48] ; VA=006956BB
c3_at 0x46a1, 2, mov ecx, dword [eax] ; VA=006956BE
c3_at 0x46a3, 3, call dword [byte ecx + 4] ; VA=006956C0
c3_at 0x46a6, 5, call near 0x705944 ; VA=006956C3
c3_at 0x46ab, 5, call near 0x705dbc ; VA=006956C8
c3_at 0x46b0, 3, mov eax, dword [byte eax + 0x50] ; VA=006956CD
c3_at 0x46b3, 3, mov byte [byte eax + 0x1c], bl ; VA=006956D0
c3_at 0x46b6, 3, mov eax, dword [byte esi + 0x48] ; VA=006956D3
c3_at 0x46b9, 3, mov al, byte [byte eax + 8] ; VA=006956D6
c3_at 0x46bc, 2, jmp short 0x6956dd ; VA=006956D9
c3_at 0x46be, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006956DB
c3_at 0x46c0, 1, pop esi ; VA=006956DD
c3_at 0x46c1, 1, pop ebx ; VA=006956DE
c3_at 0x46c2, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006956DF
c3_at 0x46c4, 1, pop ebp ; VA=006956E1
c3_at 0x46c5, 3, ret 0x18 ; VA=006956E2
    D7_linker_align 3
c3_at 0x46cb, 1, push ebp ; VA=006956E8
c3_at 0x46cc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006956E9
c3_at 0x46ce, 3, add esp, strict byte -0xc ; VA=006956EB
c3_at 0x46d1, 1, push ebx ; VA=006956EE
c3_at 0x46d2, 1, push esi ; VA=006956EF
c3_at 0x46d3, 5, call near 0x705944 ; VA=006956F0
c3_at 0x46d8, 3, mov edx, dword [byte ebp + 8] ; VA=006956F5
c3_at 0x46db, 5, call near 0x706180 ; VA=006956F8
c3_at 0x46e0, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006956FD
c3_at 0x46e2, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006956FF
c3_at 0x46e4, 6, je near 0x6957d3 ; VA=00695701
c3_at 0x46ea, 3, push dword [byte ebp + 0xc] ; VA=00695707
c3_at 0x46ed, 3, mov eax, dword [byte esi + 0x48] ; VA=0069570A
c3_at 0x46f0, 5, call near 0x79b1e0 ; VA=0069570D
c3_at 0x46f5, 3, fstp dword [byte ebp + 0xc] ; VA=00695712
c3_at 0x46f8, 1, wait ; VA=00695715
c3_at 0x46f9, 3, push dword [byte ebp + 0x10] ; VA=00695716
c3_at 0x46fc, 3, mov eax, dword [byte esi + 0x48] ; VA=00695719
c3_at 0x46ff, 5, call near 0x79b24c ; VA=0069571C
c3_at 0x4704, 3, fstp dword [byte ebp + 0x10] ; VA=00695721
c3_at 0x4707, 1, wait ; VA=00695724
c3_at 0x4708, 3, push dword [byte ebp + 0xc] ; VA=00695725
c3_at 0x470b, 2, push strict byte 0 ; VA=00695728
c3_at 0x470d, 3, push dword [byte ebp + 0x10] ; VA=0069572A
c3_at 0x4710, 3, lea eax, [byte ebp - 0xc] ; VA=0069572D
c3_at 0x4713, 5, call near 0x4a2144 ; VA=00695730
c3_at 0x4718, 5, call near 0x705944 ; VA=00695735
c3_at 0x471d, 5, call near 0x705dbc ; VA=0069573A
c3_at 0x4722, 3, mov eax, dword [byte eax + 0x54] ; VA=0069573F
c3_at 0x4725, 3, mov edx, dword [byte ebp - 0xc] ; VA=00695742
c3_at 0x4728, 3, mov dword [byte eax + 0x28], edx ; VA=00695745
c3_at 0x472b, 3, mov edx, dword [byte ebp - 8] ; VA=00695748
c3_at 0x472e, 3, mov dword [byte eax + 0x2c], edx ; VA=0069574B
c3_at 0x4731, 3, mov edx, dword [byte ebp - 4] ; VA=0069574E
c3_at 0x4734, 3, mov dword [byte eax + 0x30], edx ; VA=00695751
c3_at 0x4737, 3, push dword [byte ebp + 0x18] ; VA=00695754
c3_at 0x473a, 2, push strict byte 0 ; VA=00695757
c3_at 0x473c, 3, push dword [byte ebp + 0x1c] ; VA=00695759
c3_at 0x473f, 3, lea eax, [byte ebp - 0xc] ; VA=0069575C
c3_at 0x4742, 5, call near 0x4a2144 ; VA=0069575F
c3_at 0x4747, 5, call near 0x705944 ; VA=00695764
c3_at 0x474c, 5, call near 0x705dbc ; VA=00695769
c3_at 0x4751, 3, mov eax, dword [byte eax + 0x54] ; VA=0069576E
c3_at 0x4754, 3, mov edx, dword [byte ebp - 0xc] ; VA=00695771
c3_at 0x4757, 3, mov dword [byte eax + 0x10], edx ; VA=00695774
c3_at 0x475a, 3, mov edx, dword [byte ebp - 8] ; VA=00695777
c3_at 0x475d, 3, mov dword [byte eax + 0x14], edx ; VA=0069577A
c3_at 0x4760, 3, mov edx, dword [byte ebp - 4] ; VA=0069577D
c3_at 0x4763, 3, mov dword [byte eax + 0x18], edx ; VA=00695780
c3_at 0x4766, 5, call near 0x705944 ; VA=00695783
c3_at 0x476b, 5, call near 0x705dbc ; VA=00695788
c3_at 0x4770, 3, mov eax, dword [byte eax + 0x54] ; VA=0069578D
c3_at 0x4773, 3, mov bl, byte [byte eax + 0x1c] ; VA=00695790
c3_at 0x4776, 5, call near 0x705944 ; VA=00695793
c3_at 0x477b, 5, call near 0x705dbc ; VA=00695798
c3_at 0x4780, 3, mov eax, dword [byte eax + 0x54] ; VA=0069579D
c3_at 0x4783, 3, mov dl, byte [byte ebp + 0x14] ; VA=006957A0
c3_at 0x4786, 3, mov byte [byte eax + 0x1c], dl ; VA=006957A3
c3_at 0x4789, 5, call near 0x705944 ; VA=006957A6
c3_at 0x478e, 5, call near 0x705dbc ; VA=006957AB
c3_at 0x4793, 3, mov eax, dword [byte eax + 0x54] ; VA=006957B0
c3_at 0x4796, 3, mov edx, dword [byte esi + 0x48] ; VA=006957B3
c3_at 0x4799, 2, mov ecx, dword [eax] ; VA=006957B6
c3_at 0x479b, 3, call dword [byte ecx + 4] ; VA=006957B8
c3_at 0x479e, 5, call near 0x705944 ; VA=006957BB
c3_at 0x47a3, 5, call near 0x705dbc ; VA=006957C0
c3_at 0x47a8, 3, mov eax, dword [byte eax + 0x54] ; VA=006957C5
c3_at 0x47ab, 3, mov byte [byte eax + 0x1c], bl ; VA=006957C8
c3_at 0x47ae, 3, mov eax, dword [byte esi + 0x48] ; VA=006957CB
c3_at 0x47b1, 3, mov al, byte [byte eax + 8] ; VA=006957CE
c3_at 0x47b4, 2, jmp short 0x6957d5 ; VA=006957D1
c3_at 0x47b6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006957D3
c3_at 0x47b8, 1, pop esi ; VA=006957D5
c3_at 0x47b9, 1, pop ebx ; VA=006957D6
c3_at 0x47ba, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006957D7
c3_at 0x47bc, 1, pop ebp ; VA=006957D9
c3_at 0x47bd, 3, ret 0x18 ; VA=006957DA
    D7_linker_align 3
c3_at 0x47c3, 1, push ebp ; VA=006957E0
c3_at 0x47c4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006957E1
c3_at 0x47c6, 3, add esp, strict byte -0xc ; VA=006957E3
c3_at 0x47c9, 1, push ebx ; VA=006957E6
c3_at 0x47ca, 1, push esi ; VA=006957E7
c3_at 0x47cb, 5, call near 0x705944 ; VA=006957E8
c3_at 0x47d0, 3, mov edx, dword [byte ebp + 8] ; VA=006957ED
c3_at 0x47d3, 5, call near 0x706180 ; VA=006957F0
c3_at 0x47d8, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006957F5
c3_at 0x47da, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006957F7
c3_at 0x47dc, 6, je near 0x6958cb ; VA=006957F9
c3_at 0x47e2, 3, push dword [byte ebp + 0xc] ; VA=006957FF
c3_at 0x47e5, 3, mov eax, dword [byte esi + 0x48] ; VA=00695802
c3_at 0x47e8, 5, call near 0x79b1e0 ; VA=00695805
c3_at 0x47ed, 3, fstp dword [byte ebp + 0xc] ; VA=0069580A
c3_at 0x47f0, 1, wait ; VA=0069580D
c3_at 0x47f1, 3, push dword [byte ebp + 0x10] ; VA=0069580E
c3_at 0x47f4, 3, mov eax, dword [byte esi + 0x48] ; VA=00695811
c3_at 0x47f7, 5, call near 0x79b24c ; VA=00695814
c3_at 0x47fc, 3, fstp dword [byte ebp + 0x10] ; VA=00695819
c3_at 0x47ff, 1, wait ; VA=0069581C
c3_at 0x4800, 3, push dword [byte ebp + 0xc] ; VA=0069581D
c3_at 0x4803, 2, push strict byte 0 ; VA=00695820
c3_at 0x4805, 3, push dword [byte ebp + 0x10] ; VA=00695822
c3_at 0x4808, 3, lea eax, [byte ebp - 0xc] ; VA=00695825
c3_at 0x480b, 5, call near 0x4a2144 ; VA=00695828
c3_at 0x4810, 5, call near 0x705944 ; VA=0069582D
c3_at 0x4815, 5, call near 0x705dbc ; VA=00695832
c3_at 0x481a, 3, mov eax, dword [byte eax + 0x58] ; VA=00695837
c3_at 0x481d, 3, mov edx, dword [byte ebp - 0xc] ; VA=0069583A
c3_at 0x4820, 3, mov dword [byte eax + 0x28], edx ; VA=0069583D
c3_at 0x4823, 3, mov edx, dword [byte ebp - 8] ; VA=00695840
c3_at 0x4826, 3, mov dword [byte eax + 0x2c], edx ; VA=00695843
c3_at 0x4829, 3, mov edx, dword [byte ebp - 4] ; VA=00695846
c3_at 0x482c, 3, mov dword [byte eax + 0x30], edx ; VA=00695849
c3_at 0x482f, 3, push dword [byte ebp + 0x18] ; VA=0069584C
c3_at 0x4832, 2, push strict byte 0 ; VA=0069584F
c3_at 0x4834, 3, push dword [byte ebp + 0x1c] ; VA=00695851
c3_at 0x4837, 3, lea eax, [byte ebp - 0xc] ; VA=00695854
c3_at 0x483a, 5, call near 0x4a2144 ; VA=00695857
c3_at 0x483f, 5, call near 0x705944 ; VA=0069585C
c3_at 0x4844, 5, call near 0x705dbc ; VA=00695861
c3_at 0x4849, 3, mov eax, dword [byte eax + 0x58] ; VA=00695866
c3_at 0x484c, 3, mov edx, dword [byte ebp - 0xc] ; VA=00695869
c3_at 0x484f, 3, mov dword [byte eax + 0x10], edx ; VA=0069586C
c3_at 0x4852, 3, mov edx, dword [byte ebp - 8] ; VA=0069586F
c3_at 0x4855, 3, mov dword [byte eax + 0x14], edx ; VA=00695872
c3_at 0x4858, 3, mov edx, dword [byte ebp - 4] ; VA=00695875
c3_at 0x485b, 3, mov dword [byte eax + 0x18], edx ; VA=00695878
c3_at 0x485e, 5, call near 0x705944 ; VA=0069587B
c3_at 0x4863, 5, call near 0x705dbc ; VA=00695880
c3_at 0x4868, 3, mov eax, dword [byte eax + 0x58] ; VA=00695885
c3_at 0x486b, 3, mov bl, byte [byte eax + 0x1c] ; VA=00695888
c3_at 0x486e, 5, call near 0x705944 ; VA=0069588B
c3_at 0x4873, 5, call near 0x705dbc ; VA=00695890
c3_at 0x4878, 3, mov eax, dword [byte eax + 0x58] ; VA=00695895
c3_at 0x487b, 3, mov dl, byte [byte ebp + 0x14] ; VA=00695898
c3_at 0x487e, 3, mov byte [byte eax + 0x1c], dl ; VA=0069589B
c3_at 0x4881, 5, call near 0x705944 ; VA=0069589E
c3_at 0x4886, 5, call near 0x705dbc ; VA=006958A3
c3_at 0x488b, 3, mov eax, dword [byte eax + 0x58] ; VA=006958A8
c3_at 0x488e, 3, mov edx, dword [byte esi + 0x48] ; VA=006958AB
c3_at 0x4891, 2, mov ecx, dword [eax] ; VA=006958AE
c3_at 0x4893, 3, call dword [byte ecx + 4] ; VA=006958B0
c3_at 0x4896, 5, call near 0x705944 ; VA=006958B3
c3_at 0x489b, 5, call near 0x705dbc ; VA=006958B8
c3_at 0x48a0, 3, mov eax, dword [byte eax + 0x58] ; VA=006958BD
c3_at 0x48a3, 3, mov byte [byte eax + 0x1c], bl ; VA=006958C0
c3_at 0x48a6, 3, mov eax, dword [byte esi + 0x48] ; VA=006958C3
c3_at 0x48a9, 3, mov al, byte [byte eax + 8] ; VA=006958C6
c3_at 0x48ac, 2, jmp short 0x6958cd ; VA=006958C9
c3_at 0x48ae, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006958CB
c3_at 0x48b0, 1, pop esi ; VA=006958CD
c3_at 0x48b1, 1, pop ebx ; VA=006958CE
c3_at 0x48b2, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006958CF
c3_at 0x48b4, 1, pop ebp ; VA=006958D1
c3_at 0x48b5, 3, ret 0x18 ; VA=006958D2
    D7_linker_align 3
c3_at 0x48bb, 1, push ebp ; VA=006958D8
c3_at 0x48bc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006958D9
c3_at 0x48be, 3, add esp, strict byte -0xc ; VA=006958DB
c3_at 0x48c1, 1, push ebx ; VA=006958DE
c3_at 0x48c2, 1, push esi ; VA=006958DF
c3_at 0x48c3, 5, call near 0x705944 ; VA=006958E0
c3_at 0x48c8, 3, mov edx, dword [byte ebp + 8] ; VA=006958E5
c3_at 0x48cb, 5, call near 0x706180 ; VA=006958E8
c3_at 0x48d0, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006958ED
c3_at 0x48d2, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006958EF
c3_at 0x48d4, 6, je near 0x6959c3 ; VA=006958F1
c3_at 0x48da, 3, push dword [byte ebp + 0xc] ; VA=006958F7
c3_at 0x48dd, 3, mov eax, dword [byte esi + 0x48] ; VA=006958FA
c3_at 0x48e0, 5, call near 0x79b1e0 ; VA=006958FD
c3_at 0x48e5, 3, fstp dword [byte ebp + 0xc] ; VA=00695902
c3_at 0x48e8, 1, wait ; VA=00695905
c3_at 0x48e9, 3, push dword [byte ebp + 0x10] ; VA=00695906
c3_at 0x48ec, 3, mov eax, dword [byte esi + 0x48] ; VA=00695909
c3_at 0x48ef, 5, call near 0x79b24c ; VA=0069590C
c3_at 0x48f4, 3, fstp dword [byte ebp + 0x10] ; VA=00695911
c3_at 0x48f7, 1, wait ; VA=00695914
c3_at 0x48f8, 3, push dword [byte ebp + 0xc] ; VA=00695915
c3_at 0x48fb, 2, push strict byte 0 ; VA=00695918
c3_at 0x48fd, 3, push dword [byte ebp + 0x10] ; VA=0069591A
c3_at 0x4900, 3, lea eax, [byte ebp - 0xc] ; VA=0069591D
c3_at 0x4903, 5, call near 0x4a2144 ; VA=00695920
c3_at 0x4908, 5, call near 0x705944 ; VA=00695925
c3_at 0x490d, 5, call near 0x705dbc ; VA=0069592A
c3_at 0x4912, 3, mov eax, dword [byte eax + 0x5c] ; VA=0069592F
c3_at 0x4915, 3, mov edx, dword [byte ebp - 0xc] ; VA=00695932
c3_at 0x4918, 3, mov dword [byte eax + 0x28], edx ; VA=00695935
c3_at 0x491b, 3, mov edx, dword [byte ebp - 8] ; VA=00695938
c3_at 0x491e, 3, mov dword [byte eax + 0x2c], edx ; VA=0069593B
c3_at 0x4921, 3, mov edx, dword [byte ebp - 4] ; VA=0069593E
c3_at 0x4924, 3, mov dword [byte eax + 0x30], edx ; VA=00695941
c3_at 0x4927, 3, push dword [byte ebp + 0x18] ; VA=00695944
c3_at 0x492a, 2, push strict byte 0 ; VA=00695947
c3_at 0x492c, 3, push dword [byte ebp + 0x1c] ; VA=00695949
c3_at 0x492f, 3, lea eax, [byte ebp - 0xc] ; VA=0069594C
c3_at 0x4932, 5, call near 0x4a2144 ; VA=0069594F
c3_at 0x4937, 5, call near 0x705944 ; VA=00695954
c3_at 0x493c, 5, call near 0x705dbc ; VA=00695959
c3_at 0x4941, 3, mov eax, dword [byte eax + 0x5c] ; VA=0069595E
c3_at 0x4944, 3, mov edx, dword [byte ebp - 0xc] ; VA=00695961
c3_at 0x4947, 3, mov dword [byte eax + 0x10], edx ; VA=00695964
c3_at 0x494a, 3, mov edx, dword [byte ebp - 8] ; VA=00695967
c3_at 0x494d, 3, mov dword [byte eax + 0x14], edx ; VA=0069596A
c3_at 0x4950, 3, mov edx, dword [byte ebp - 4] ; VA=0069596D
c3_at 0x4953, 3, mov dword [byte eax + 0x18], edx ; VA=00695970
c3_at 0x4956, 5, call near 0x705944 ; VA=00695973
c3_at 0x495b, 5, call near 0x705dbc ; VA=00695978
c3_at 0x4960, 3, mov eax, dword [byte eax + 0x5c] ; VA=0069597D
c3_at 0x4963, 3, mov bl, byte [byte eax + 0x1c] ; VA=00695980
c3_at 0x4966, 5, call near 0x705944 ; VA=00695983
c3_at 0x496b, 5, call near 0x705dbc ; VA=00695988
c3_at 0x4970, 3, mov eax, dword [byte eax + 0x5c] ; VA=0069598D
c3_at 0x4973, 3, mov dl, byte [byte ebp + 0x14] ; VA=00695990
c3_at 0x4976, 3, mov byte [byte eax + 0x1c], dl ; VA=00695993
c3_at 0x4979, 5, call near 0x705944 ; VA=00695996
c3_at 0x497e, 5, call near 0x705dbc ; VA=0069599B
c3_at 0x4983, 3, mov eax, dword [byte eax + 0x5c] ; VA=006959A0
c3_at 0x4986, 3, mov edx, dword [byte esi + 0x48] ; VA=006959A3
c3_at 0x4989, 2, mov ecx, dword [eax] ; VA=006959A6
c3_at 0x498b, 3, call dword [byte ecx + 4] ; VA=006959A8
c3_at 0x498e, 5, call near 0x705944 ; VA=006959AB
c3_at 0x4993, 5, call near 0x705dbc ; VA=006959B0
c3_at 0x4998, 3, mov eax, dword [byte eax + 0x5c] ; VA=006959B5
c3_at 0x499b, 3, mov byte [byte eax + 0x1c], bl ; VA=006959B8
c3_at 0x499e, 3, mov eax, dword [byte esi + 0x48] ; VA=006959BB
c3_at 0x49a1, 3, mov al, byte [byte eax + 8] ; VA=006959BE
c3_at 0x49a4, 2, jmp short 0x6959c5 ; VA=006959C1
c3_at 0x49a6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006959C3
c3_at 0x49a8, 1, pop esi ; VA=006959C5
c3_at 0x49a9, 1, pop ebx ; VA=006959C6
c3_at 0x49aa, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006959C7
c3_at 0x49ac, 1, pop ebp ; VA=006959C9
c3_at 0x49ad, 3, ret 0x18 ; VA=006959CA
    D7_linker_align 3
c3_at 0x49b3, 1, push ebp ; VA=006959D0
c3_at 0x49b4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006959D1
c3_at 0x49b6, 3, add esp, strict byte -0xc ; VA=006959D3
c3_at 0x49b9, 1, push ebx ; VA=006959D6
c3_at 0x49ba, 1, push esi ; VA=006959D7
c3_at 0x49bb, 5, call near 0x705944 ; VA=006959D8
c3_at 0x49c0, 3, mov edx, dword [byte ebp + 8] ; VA=006959DD
c3_at 0x49c3, 5, call near 0x706180 ; VA=006959E0
c3_at 0x49c8, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006959E5
c3_at 0x49ca, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006959E7
c3_at 0x49cc, 6, je near 0x695abb ; VA=006959E9
c3_at 0x49d2, 3, push dword [byte ebp + 0xc] ; VA=006959EF
c3_at 0x49d5, 3, mov eax, dword [byte esi + 0x48] ; VA=006959F2
c3_at 0x49d8, 5, call near 0x79b1e0 ; VA=006959F5
c3_at 0x49dd, 3, fstp dword [byte ebp + 0xc] ; VA=006959FA
c3_at 0x49e0, 1, wait ; VA=006959FD
c3_at 0x49e1, 3, push dword [byte ebp + 0x10] ; VA=006959FE
c3_at 0x49e4, 3, mov eax, dword [byte esi + 0x48] ; VA=00695A01
c3_at 0x49e7, 5, call near 0x79b24c ; VA=00695A04
c3_at 0x49ec, 3, fstp dword [byte ebp + 0x10] ; VA=00695A09
c3_at 0x49ef, 1, wait ; VA=00695A0C
c3_at 0x49f0, 3, push dword [byte ebp + 0xc] ; VA=00695A0D
c3_at 0x49f3, 2, push strict byte 0 ; VA=00695A10
c3_at 0x49f5, 3, push dword [byte ebp + 0x10] ; VA=00695A12
c3_at 0x49f8, 3, lea eax, [byte ebp - 0xc] ; VA=00695A15
c3_at 0x49fb, 5, call near 0x4a2144 ; VA=00695A18
c3_at 0x4a00, 5, call near 0x705944 ; VA=00695A1D
c3_at 0x4a05, 5, call near 0x705dbc ; VA=00695A22
c3_at 0x4a0a, 3, mov eax, dword [byte eax + 0x60] ; VA=00695A27
c3_at 0x4a0d, 3, mov edx, dword [byte ebp - 0xc] ; VA=00695A2A
c3_at 0x4a10, 3, mov dword [byte eax + 0x28], edx ; VA=00695A2D
c3_at 0x4a13, 3, mov edx, dword [byte ebp - 8] ; VA=00695A30
c3_at 0x4a16, 3, mov dword [byte eax + 0x2c], edx ; VA=00695A33
c3_at 0x4a19, 3, mov edx, dword [byte ebp - 4] ; VA=00695A36
c3_at 0x4a1c, 3, mov dword [byte eax + 0x30], edx ; VA=00695A39
c3_at 0x4a1f, 3, push dword [byte ebp + 0x18] ; VA=00695A3C
c3_at 0x4a22, 2, push strict byte 0 ; VA=00695A3F
c3_at 0x4a24, 3, push dword [byte ebp + 0x1c] ; VA=00695A41
c3_at 0x4a27, 3, lea eax, [byte ebp - 0xc] ; VA=00695A44
c3_at 0x4a2a, 5, call near 0x4a2144 ; VA=00695A47
c3_at 0x4a2f, 5, call near 0x705944 ; VA=00695A4C
c3_at 0x4a34, 5, call near 0x705dbc ; VA=00695A51
c3_at 0x4a39, 3, mov eax, dword [byte eax + 0x60] ; VA=00695A56
c3_at 0x4a3c, 3, mov edx, dword [byte ebp - 0xc] ; VA=00695A59
c3_at 0x4a3f, 3, mov dword [byte eax + 0x10], edx ; VA=00695A5C
c3_at 0x4a42, 3, mov edx, dword [byte ebp - 8] ; VA=00695A5F
c3_at 0x4a45, 3, mov dword [byte eax + 0x14], edx ; VA=00695A62
c3_at 0x4a48, 3, mov edx, dword [byte ebp - 4] ; VA=00695A65
c3_at 0x4a4b, 3, mov dword [byte eax + 0x18], edx ; VA=00695A68
c3_at 0x4a4e, 5, call near 0x705944 ; VA=00695A6B
c3_at 0x4a53, 5, call near 0x705dbc ; VA=00695A70
c3_at 0x4a58, 3, mov eax, dword [byte eax + 0x60] ; VA=00695A75
c3_at 0x4a5b, 3, mov bl, byte [byte eax + 0x1c] ; VA=00695A78
c3_at 0x4a5e, 5, call near 0x705944 ; VA=00695A7B
c3_at 0x4a63, 5, call near 0x705dbc ; VA=00695A80
c3_at 0x4a68, 3, mov eax, dword [byte eax + 0x60] ; VA=00695A85
c3_at 0x4a6b, 3, mov dl, byte [byte ebp + 0x14] ; VA=00695A88
c3_at 0x4a6e, 3, mov byte [byte eax + 0x1c], dl ; VA=00695A8B
c3_at 0x4a71, 5, call near 0x705944 ; VA=00695A8E
c3_at 0x4a76, 5, call near 0x705dbc ; VA=00695A93
c3_at 0x4a7b, 3, mov eax, dword [byte eax + 0x60] ; VA=00695A98
c3_at 0x4a7e, 3, mov edx, dword [byte esi + 0x48] ; VA=00695A9B
c3_at 0x4a81, 2, mov ecx, dword [eax] ; VA=00695A9E
c3_at 0x4a83, 3, call dword [byte ecx + 4] ; VA=00695AA0
c3_at 0x4a86, 5, call near 0x705944 ; VA=00695AA3
c3_at 0x4a8b, 5, call near 0x705dbc ; VA=00695AA8
c3_at 0x4a90, 3, mov eax, dword [byte eax + 0x60] ; VA=00695AAD
c3_at 0x4a93, 3, mov byte [byte eax + 0x1c], bl ; VA=00695AB0
c3_at 0x4a96, 3, mov eax, dword [byte esi + 0x48] ; VA=00695AB3
c3_at 0x4a99, 3, mov al, byte [byte eax + 8] ; VA=00695AB6
c3_at 0x4a9c, 2, jmp short 0x695abd ; VA=00695AB9
c3_at 0x4a9e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00695ABB
c3_at 0x4aa0, 1, pop esi ; VA=00695ABD
c3_at 0x4aa1, 1, pop ebx ; VA=00695ABE
c3_at 0x4aa2, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00695ABF
c3_at 0x4aa4, 1, pop ebp ; VA=00695AC1
c3_at 0x4aa5, 3, ret 0x18 ; VA=00695AC2
    D7_linker_align 3
c3_at 0x4aab, 1, push ebp ; VA=00695AC8
c3_at 0x4aac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00695AC9
c3_at 0x4aae, 3, add esp, strict byte -0xc ; VA=00695ACB
c3_at 0x4ab1, 1, push ebx ; VA=00695ACE
c3_at 0x4ab2, 1, push esi ; VA=00695ACF
c3_at 0x4ab3, 5, call near 0x705944 ; VA=00695AD0
c3_at 0x4ab8, 3, mov edx, dword [byte ebp + 8] ; VA=00695AD5
c3_at 0x4abb, 5, call near 0x706180 ; VA=00695AD8
c3_at 0x4ac0, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00695ADD
c3_at 0x4ac2, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00695ADF
c3_at 0x4ac4, 6, je near 0x695bb3 ; VA=00695AE1
c3_at 0x4aca, 3, push dword [byte ebp + 0xc] ; VA=00695AE7
c3_at 0x4acd, 3, mov eax, dword [byte esi + 0x48] ; VA=00695AEA
c3_at 0x4ad0, 5, call near 0x79b1e0 ; VA=00695AED
c3_at 0x4ad5, 3, fstp dword [byte ebp + 0xc] ; VA=00695AF2
c3_at 0x4ad8, 1, wait ; VA=00695AF5
c3_at 0x4ad9, 3, push dword [byte ebp + 0x10] ; VA=00695AF6
c3_at 0x4adc, 3, mov eax, dword [byte esi + 0x48] ; VA=00695AF9
c3_at 0x4adf, 5, call near 0x79b24c ; VA=00695AFC
c3_at 0x4ae4, 3, fstp dword [byte ebp + 0x10] ; VA=00695B01
c3_at 0x4ae7, 1, wait ; VA=00695B04
c3_at 0x4ae8, 3, push dword [byte ebp + 0xc] ; VA=00695B05
c3_at 0x4aeb, 2, push strict byte 0 ; VA=00695B08
c3_at 0x4aed, 3, push dword [byte ebp + 0x10] ; VA=00695B0A
c3_at 0x4af0, 3, lea eax, [byte ebp - 0xc] ; VA=00695B0D
c3_at 0x4af3, 5, call near 0x4a2144 ; VA=00695B10
c3_at 0x4af8, 5, call near 0x705944 ; VA=00695B15
c3_at 0x4afd, 5, call near 0x705dbc ; VA=00695B1A
c3_at 0x4b02, 3, mov eax, dword [byte eax + 0x64] ; VA=00695B1F
c3_at 0x4b05, 3, mov edx, dword [byte ebp - 0xc] ; VA=00695B22
c3_at 0x4b08, 3, mov dword [byte eax + 0x28], edx ; VA=00695B25
c3_at 0x4b0b, 3, mov edx, dword [byte ebp - 8] ; VA=00695B28
c3_at 0x4b0e, 3, mov dword [byte eax + 0x2c], edx ; VA=00695B2B
c3_at 0x4b11, 3, mov edx, dword [byte ebp - 4] ; VA=00695B2E
c3_at 0x4b14, 3, mov dword [byte eax + 0x30], edx ; VA=00695B31
c3_at 0x4b17, 3, push dword [byte ebp + 0x18] ; VA=00695B34
c3_at 0x4b1a, 2, push strict byte 0 ; VA=00695B37
c3_at 0x4b1c, 3, push dword [byte ebp + 0x1c] ; VA=00695B39
c3_at 0x4b1f, 3, lea eax, [byte ebp - 0xc] ; VA=00695B3C
c3_at 0x4b22, 5, call near 0x4a2144 ; VA=00695B3F
c3_at 0x4b27, 5, call near 0x705944 ; VA=00695B44
c3_at 0x4b2c, 5, call near 0x705dbc ; VA=00695B49
c3_at 0x4b31, 3, mov eax, dword [byte eax + 0x64] ; VA=00695B4E
c3_at 0x4b34, 3, mov edx, dword [byte ebp - 0xc] ; VA=00695B51
c3_at 0x4b37, 3, mov dword [byte eax + 0x10], edx ; VA=00695B54
c3_at 0x4b3a, 3, mov edx, dword [byte ebp - 8] ; VA=00695B57
c3_at 0x4b3d, 3, mov dword [byte eax + 0x14], edx ; VA=00695B5A
c3_at 0x4b40, 3, mov edx, dword [byte ebp - 4] ; VA=00695B5D
c3_at 0x4b43, 3, mov dword [byte eax + 0x18], edx ; VA=00695B60
c3_at 0x4b46, 5, call near 0x705944 ; VA=00695B63
c3_at 0x4b4b, 5, call near 0x705dbc ; VA=00695B68
c3_at 0x4b50, 3, mov eax, dword [byte eax + 0x64] ; VA=00695B6D
c3_at 0x4b53, 3, mov bl, byte [byte eax + 0x1c] ; VA=00695B70
c3_at 0x4b56, 5, call near 0x705944 ; VA=00695B73
c3_at 0x4b5b, 5, call near 0x705dbc ; VA=00695B78
c3_at 0x4b60, 3, mov eax, dword [byte eax + 0x64] ; VA=00695B7D
c3_at 0x4b63, 3, mov dl, byte [byte ebp + 0x14] ; VA=00695B80
c3_at 0x4b66, 3, mov byte [byte eax + 0x1c], dl ; VA=00695B83
c3_at 0x4b69, 5, call near 0x705944 ; VA=00695B86
c3_at 0x4b6e, 5, call near 0x705dbc ; VA=00695B8B
c3_at 0x4b73, 3, mov eax, dword [byte eax + 0x64] ; VA=00695B90
c3_at 0x4b76, 3, mov edx, dword [byte esi + 0x48] ; VA=00695B93
c3_at 0x4b79, 2, mov ecx, dword [eax] ; VA=00695B96
c3_at 0x4b7b, 3, call dword [byte ecx + 4] ; VA=00695B98
c3_at 0x4b7e, 5, call near 0x705944 ; VA=00695B9B
c3_at 0x4b83, 5, call near 0x705dbc ; VA=00695BA0
c3_at 0x4b88, 3, mov eax, dword [byte eax + 0x64] ; VA=00695BA5
c3_at 0x4b8b, 3, mov byte [byte eax + 0x1c], bl ; VA=00695BA8
c3_at 0x4b8e, 3, mov eax, dword [byte esi + 0x48] ; VA=00695BAB
c3_at 0x4b91, 3, mov al, byte [byte eax + 8] ; VA=00695BAE
c3_at 0x4b94, 2, jmp short 0x695bb5 ; VA=00695BB1
c3_at 0x4b96, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00695BB3
c3_at 0x4b98, 1, pop esi ; VA=00695BB5
c3_at 0x4b99, 1, pop ebx ; VA=00695BB6
c3_at 0x4b9a, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00695BB7
c3_at 0x4b9c, 1, pop ebp ; VA=00695BB9
c3_at 0x4b9d, 3, ret 0x18 ; VA=00695BBA
    D7_linker_align 3
c3_at 0x4ba3, 1, push ebp ; VA=00695BC0
c3_at 0x4ba4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00695BC1
c3_at 0x4ba6, 3, add esp, strict byte -0xc ; VA=00695BC3
c3_at 0x4ba9, 1, push ebx ; VA=00695BC6
c3_at 0x4baa, 1, push esi ; VA=00695BC7
c3_at 0x4bab, 5, call near 0x705944 ; VA=00695BC8
c3_at 0x4bb0, 3, mov edx, dword [byte ebp + 8] ; VA=00695BCD
c3_at 0x4bb3, 5, call near 0x706180 ; VA=00695BD0
c3_at 0x4bb8, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00695BD5
c3_at 0x4bba, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00695BD7
c3_at 0x4bbc, 6, je near 0x695cab ; VA=00695BD9
c3_at 0x4bc2, 3, push dword [byte ebp + 0xc] ; VA=00695BDF
c3_at 0x4bc5, 3, mov eax, dword [byte esi + 0x48] ; VA=00695BE2
c3_at 0x4bc8, 5, call near 0x79b1e0 ; VA=00695BE5
c3_at 0x4bcd, 3, fstp dword [byte ebp + 0xc] ; VA=00695BEA
c3_at 0x4bd0, 1, wait ; VA=00695BED
c3_at 0x4bd1, 3, push dword [byte ebp + 0x10] ; VA=00695BEE
c3_at 0x4bd4, 3, mov eax, dword [byte esi + 0x48] ; VA=00695BF1
c3_at 0x4bd7, 5, call near 0x79b24c ; VA=00695BF4
c3_at 0x4bdc, 3, fstp dword [byte ebp + 0x10] ; VA=00695BF9
c3_at 0x4bdf, 1, wait ; VA=00695BFC
c3_at 0x4be0, 3, push dword [byte ebp + 0xc] ; VA=00695BFD
c3_at 0x4be3, 2, push strict byte 0 ; VA=00695C00
c3_at 0x4be5, 3, push dword [byte ebp + 0x10] ; VA=00695C02
c3_at 0x4be8, 3, lea eax, [byte ebp - 0xc] ; VA=00695C05
c3_at 0x4beb, 5, call near 0x4a2144 ; VA=00695C08
c3_at 0x4bf0, 5, call near 0x705944 ; VA=00695C0D
c3_at 0x4bf5, 5, call near 0x705dbc ; VA=00695C12
c3_at 0x4bfa, 3, mov eax, dword [byte eax + 0x68] ; VA=00695C17
c3_at 0x4bfd, 3, mov edx, dword [byte ebp - 0xc] ; VA=00695C1A
c3_at 0x4c00, 3, mov dword [byte eax + 0x28], edx ; VA=00695C1D
c3_at 0x4c03, 3, mov edx, dword [byte ebp - 8] ; VA=00695C20
c3_at 0x4c06, 3, mov dword [byte eax + 0x2c], edx ; VA=00695C23
c3_at 0x4c09, 3, mov edx, dword [byte ebp - 4] ; VA=00695C26
c3_at 0x4c0c, 3, mov dword [byte eax + 0x30], edx ; VA=00695C29
c3_at 0x4c0f, 3, push dword [byte ebp + 0x18] ; VA=00695C2C
c3_at 0x4c12, 2, push strict byte 0 ; VA=00695C2F
c3_at 0x4c14, 3, push dword [byte ebp + 0x1c] ; VA=00695C31
c3_at 0x4c17, 3, lea eax, [byte ebp - 0xc] ; VA=00695C34
c3_at 0x4c1a, 5, call near 0x4a2144 ; VA=00695C37
c3_at 0x4c1f, 5, call near 0x705944 ; VA=00695C3C
c3_at 0x4c24, 5, call near 0x705dbc ; VA=00695C41
c3_at 0x4c29, 3, mov eax, dword [byte eax + 0x68] ; VA=00695C46
c3_at 0x4c2c, 3, mov edx, dword [byte ebp - 0xc] ; VA=00695C49
c3_at 0x4c2f, 3, mov dword [byte eax + 0x10], edx ; VA=00695C4C
c3_at 0x4c32, 3, mov edx, dword [byte ebp - 8] ; VA=00695C4F
c3_at 0x4c35, 3, mov dword [byte eax + 0x14], edx ; VA=00695C52
c3_at 0x4c38, 3, mov edx, dword [byte ebp - 4] ; VA=00695C55
c3_at 0x4c3b, 3, mov dword [byte eax + 0x18], edx ; VA=00695C58
c3_at 0x4c3e, 5, call near 0x705944 ; VA=00695C5B
c3_at 0x4c43, 5, call near 0x705dbc ; VA=00695C60
c3_at 0x4c48, 3, mov eax, dword [byte eax + 0x68] ; VA=00695C65
c3_at 0x4c4b, 3, mov bl, byte [byte eax + 0x1c] ; VA=00695C68
c3_at 0x4c4e, 5, call near 0x705944 ; VA=00695C6B
c3_at 0x4c53, 5, call near 0x705dbc ; VA=00695C70
c3_at 0x4c58, 3, mov eax, dword [byte eax + 0x68] ; VA=00695C75
c3_at 0x4c5b, 3, mov dl, byte [byte ebp + 0x14] ; VA=00695C78
c3_at 0x4c5e, 3, mov byte [byte eax + 0x1c], dl ; VA=00695C7B
c3_at 0x4c61, 5, call near 0x705944 ; VA=00695C7E
c3_at 0x4c66, 5, call near 0x705dbc ; VA=00695C83
c3_at 0x4c6b, 3, mov eax, dword [byte eax + 0x68] ; VA=00695C88
c3_at 0x4c6e, 3, mov edx, dword [byte esi + 0x48] ; VA=00695C8B
c3_at 0x4c71, 2, mov ecx, dword [eax] ; VA=00695C8E
c3_at 0x4c73, 3, call dword [byte ecx + 4] ; VA=00695C90
c3_at 0x4c76, 5, call near 0x705944 ; VA=00695C93
c3_at 0x4c7b, 5, call near 0x705dbc ; VA=00695C98
c3_at 0x4c80, 3, mov eax, dword [byte eax + 0x68] ; VA=00695C9D
c3_at 0x4c83, 3, mov byte [byte eax + 0x1c], bl ; VA=00695CA0
c3_at 0x4c86, 3, mov eax, dword [byte esi + 0x48] ; VA=00695CA3
c3_at 0x4c89, 3, mov al, byte [byte eax + 8] ; VA=00695CA6
c3_at 0x4c8c, 2, jmp short 0x695cad ; VA=00695CA9
c3_at 0x4c8e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00695CAB
c3_at 0x4c90, 1, pop esi ; VA=00695CAD
c3_at 0x4c91, 1, pop ebx ; VA=00695CAE
c3_at 0x4c92, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00695CAF
c3_at 0x4c94, 1, pop ebp ; VA=00695CB1
c3_at 0x4c95, 3, ret 0x18 ; VA=00695CB2
    D7_linker_align 3
c3_at 0x4c9b, 1, push ebp ; VA=00695CB8
c3_at 0x4c9c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00695CB9
c3_at 0x4c9e, 3, add esp, strict byte -0xc ; VA=00695CBB
c3_at 0x4ca1, 1, push ebx ; VA=00695CBE
c3_at 0x4ca2, 1, push esi ; VA=00695CBF
c3_at 0x4ca3, 5, call near 0x705944 ; VA=00695CC0
c3_at 0x4ca8, 3, mov edx, dword [byte ebp + 8] ; VA=00695CC5
c3_at 0x4cab, 5, call near 0x706180 ; VA=00695CC8
c3_at 0x4cb0, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00695CCD
c3_at 0x4cb2, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00695CCF
c3_at 0x4cb4, 6, je near 0x695da3 ; VA=00695CD1
c3_at 0x4cba, 3, push dword [byte ebp + 0xc] ; VA=00695CD7
c3_at 0x4cbd, 3, mov eax, dword [byte esi + 0x48] ; VA=00695CDA
c3_at 0x4cc0, 5, call near 0x79b1e0 ; VA=00695CDD
c3_at 0x4cc5, 3, fstp dword [byte ebp + 0xc] ; VA=00695CE2
c3_at 0x4cc8, 1, wait ; VA=00695CE5
c3_at 0x4cc9, 3, push dword [byte ebp + 0x10] ; VA=00695CE6
c3_at 0x4ccc, 3, mov eax, dword [byte esi + 0x48] ; VA=00695CE9
c3_at 0x4ccf, 5, call near 0x79b24c ; VA=00695CEC
c3_at 0x4cd4, 3, fstp dword [byte ebp + 0x10] ; VA=00695CF1
c3_at 0x4cd7, 1, wait ; VA=00695CF4
c3_at 0x4cd8, 3, push dword [byte ebp + 0xc] ; VA=00695CF5
c3_at 0x4cdb, 2, push strict byte 0 ; VA=00695CF8
c3_at 0x4cdd, 3, push dword [byte ebp + 0x10] ; VA=00695CFA
c3_at 0x4ce0, 3, lea eax, [byte ebp - 0xc] ; VA=00695CFD
c3_at 0x4ce3, 5, call near 0x4a2144 ; VA=00695D00
c3_at 0x4ce8, 5, call near 0x705944 ; VA=00695D05
c3_at 0x4ced, 5, call near 0x705dbc ; VA=00695D0A
c3_at 0x4cf2, 3, mov eax, dword [byte eax + 0x70] ; VA=00695D0F
c3_at 0x4cf5, 3, mov edx, dword [byte ebp - 0xc] ; VA=00695D12
c3_at 0x4cf8, 3, mov dword [byte eax + 0x28], edx ; VA=00695D15
c3_at 0x4cfb, 3, mov edx, dword [byte ebp - 8] ; VA=00695D18
c3_at 0x4cfe, 3, mov dword [byte eax + 0x2c], edx ; VA=00695D1B
c3_at 0x4d01, 3, mov edx, dword [byte ebp - 4] ; VA=00695D1E
c3_at 0x4d04, 3, mov dword [byte eax + 0x30], edx ; VA=00695D21
c3_at 0x4d07, 3, push dword [byte ebp + 0x18] ; VA=00695D24
c3_at 0x4d0a, 2, push strict byte 0 ; VA=00695D27
c3_at 0x4d0c, 3, push dword [byte ebp + 0x1c] ; VA=00695D29
c3_at 0x4d0f, 3, lea eax, [byte ebp - 0xc] ; VA=00695D2C
c3_at 0x4d12, 5, call near 0x4a2144 ; VA=00695D2F
c3_at 0x4d17, 5, call near 0x705944 ; VA=00695D34
c3_at 0x4d1c, 5, call near 0x705dbc ; VA=00695D39
c3_at 0x4d21, 3, mov eax, dword [byte eax + 0x70] ; VA=00695D3E
c3_at 0x4d24, 3, mov edx, dword [byte ebp - 0xc] ; VA=00695D41
c3_at 0x4d27, 3, mov dword [byte eax + 0x10], edx ; VA=00695D44
c3_at 0x4d2a, 3, mov edx, dword [byte ebp - 8] ; VA=00695D47
c3_at 0x4d2d, 3, mov dword [byte eax + 0x14], edx ; VA=00695D4A
c3_at 0x4d30, 3, mov edx, dword [byte ebp - 4] ; VA=00695D4D
c3_at 0x4d33, 3, mov dword [byte eax + 0x18], edx ; VA=00695D50
c3_at 0x4d36, 5, call near 0x705944 ; VA=00695D53
c3_at 0x4d3b, 5, call near 0x705dbc ; VA=00695D58
c3_at 0x4d40, 3, mov eax, dword [byte eax + 0x70] ; VA=00695D5D
c3_at 0x4d43, 3, mov bl, byte [byte eax + 0x1c] ; VA=00695D60
c3_at 0x4d46, 5, call near 0x705944 ; VA=00695D63
c3_at 0x4d4b, 5, call near 0x705dbc ; VA=00695D68
c3_at 0x4d50, 3, mov eax, dword [byte eax + 0x70] ; VA=00695D6D
c3_at 0x4d53, 3, mov dl, byte [byte ebp + 0x14] ; VA=00695D70
c3_at 0x4d56, 3, mov byte [byte eax + 0x1c], dl ; VA=00695D73
c3_at 0x4d59, 5, call near 0x705944 ; VA=00695D76
c3_at 0x4d5e, 5, call near 0x705dbc ; VA=00695D7B
c3_at 0x4d63, 3, mov eax, dword [byte eax + 0x70] ; VA=00695D80
c3_at 0x4d66, 3, mov edx, dword [byte esi + 0x48] ; VA=00695D83
c3_at 0x4d69, 2, mov ecx, dword [eax] ; VA=00695D86
c3_at 0x4d6b, 3, call dword [byte ecx + 4] ; VA=00695D88
c3_at 0x4d6e, 5, call near 0x705944 ; VA=00695D8B
c3_at 0x4d73, 5, call near 0x705dbc ; VA=00695D90
c3_at 0x4d78, 3, mov eax, dword [byte eax + 0x70] ; VA=00695D95
c3_at 0x4d7b, 3, mov byte [byte eax + 0x1c], bl ; VA=00695D98
c3_at 0x4d7e, 3, mov eax, dword [byte esi + 0x48] ; VA=00695D9B
c3_at 0x4d81, 3, mov al, byte [byte eax + 8] ; VA=00695D9E
c3_at 0x4d84, 2, jmp short 0x695da5 ; VA=00695DA1
c3_at 0x4d86, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00695DA3
c3_at 0x4d88, 1, pop esi ; VA=00695DA5
c3_at 0x4d89, 1, pop ebx ; VA=00695DA6
c3_at 0x4d8a, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00695DA7
c3_at 0x4d8c, 1, pop ebp ; VA=00695DA9
c3_at 0x4d8d, 3, ret 0x18 ; VA=00695DAA
    D7_linker_align 3
c3_at 0x4d93, 1, push ebp ; VA=00695DB0
c3_at 0x4d94, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00695DB1
c3_at 0x4d96, 3, add esp, strict byte -0xc ; VA=00695DB3
c3_at 0x4d99, 1, push ebx ; VA=00695DB6
c3_at 0x4d9a, 1, push esi ; VA=00695DB7
c3_at 0x4d9b, 5, call near 0x705944 ; VA=00695DB8
c3_at 0x4da0, 3, mov edx, dword [byte ebp + 8] ; VA=00695DBD
c3_at 0x4da3, 5, call near 0x706180 ; VA=00695DC0
c3_at 0x4da8, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00695DC5
c3_at 0x4daa, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00695DC7
c3_at 0x4dac, 6, je near 0x695e9b ; VA=00695DC9
c3_at 0x4db2, 3, push dword [byte ebp + 0xc] ; VA=00695DCF
c3_at 0x4db5, 3, mov eax, dword [byte esi + 0x48] ; VA=00695DD2
c3_at 0x4db8, 5, call near 0x79b1e0 ; VA=00695DD5
c3_at 0x4dbd, 3, fstp dword [byte ebp + 0xc] ; VA=00695DDA
c3_at 0x4dc0, 1, wait ; VA=00695DDD
c3_at 0x4dc1, 3, push dword [byte ebp + 0x10] ; VA=00695DDE
c3_at 0x4dc4, 3, mov eax, dword [byte esi + 0x48] ; VA=00695DE1
c3_at 0x4dc7, 5, call near 0x79b24c ; VA=00695DE4
c3_at 0x4dcc, 3, fstp dword [byte ebp + 0x10] ; VA=00695DE9
c3_at 0x4dcf, 1, wait ; VA=00695DEC
c3_at 0x4dd0, 3, push dword [byte ebp + 0xc] ; VA=00695DED
c3_at 0x4dd3, 2, push strict byte 0 ; VA=00695DF0
c3_at 0x4dd5, 3, push dword [byte ebp + 0x10] ; VA=00695DF2
c3_at 0x4dd8, 3, lea eax, [byte ebp - 0xc] ; VA=00695DF5
c3_at 0x4ddb, 5, call near 0x4a2144 ; VA=00695DF8
c3_at 0x4de0, 5, call near 0x705944 ; VA=00695DFD
c3_at 0x4de5, 5, call near 0x705dbc ; VA=00695E02
c3_at 0x4dea, 3, mov eax, dword [byte eax + 0x74] ; VA=00695E07
c3_at 0x4ded, 3, mov edx, dword [byte ebp - 0xc] ; VA=00695E0A
c3_at 0x4df0, 3, mov dword [byte eax + 0x28], edx ; VA=00695E0D
c3_at 0x4df3, 3, mov edx, dword [byte ebp - 8] ; VA=00695E10
c3_at 0x4df6, 3, mov dword [byte eax + 0x2c], edx ; VA=00695E13
c3_at 0x4df9, 3, mov edx, dword [byte ebp - 4] ; VA=00695E16
c3_at 0x4dfc, 3, mov dword [byte eax + 0x30], edx ; VA=00695E19
c3_at 0x4dff, 3, push dword [byte ebp + 0x18] ; VA=00695E1C
c3_at 0x4e02, 2, push strict byte 0 ; VA=00695E1F
c3_at 0x4e04, 3, push dword [byte ebp + 0x1c] ; VA=00695E21
c3_at 0x4e07, 3, lea eax, [byte ebp - 0xc] ; VA=00695E24
c3_at 0x4e0a, 5, call near 0x4a2144 ; VA=00695E27
c3_at 0x4e0f, 5, call near 0x705944 ; VA=00695E2C
c3_at 0x4e14, 5, call near 0x705dbc ; VA=00695E31
c3_at 0x4e19, 3, mov eax, dword [byte eax + 0x74] ; VA=00695E36
c3_at 0x4e1c, 3, mov edx, dword [byte ebp - 0xc] ; VA=00695E39
c3_at 0x4e1f, 3, mov dword [byte eax + 0x10], edx ; VA=00695E3C
c3_at 0x4e22, 3, mov edx, dword [byte ebp - 8] ; VA=00695E3F
c3_at 0x4e25, 3, mov dword [byte eax + 0x14], edx ; VA=00695E42
c3_at 0x4e28, 3, mov edx, dword [byte ebp - 4] ; VA=00695E45
c3_at 0x4e2b, 3, mov dword [byte eax + 0x18], edx ; VA=00695E48
c3_at 0x4e2e, 5, call near 0x705944 ; VA=00695E4B
c3_at 0x4e33, 5, call near 0x705dbc ; VA=00695E50
c3_at 0x4e38, 3, mov eax, dword [byte eax + 0x74] ; VA=00695E55
c3_at 0x4e3b, 3, mov bl, byte [byte eax + 0x1c] ; VA=00695E58
c3_at 0x4e3e, 5, call near 0x705944 ; VA=00695E5B
c3_at 0x4e43, 5, call near 0x705dbc ; VA=00695E60
c3_at 0x4e48, 3, mov eax, dword [byte eax + 0x74] ; VA=00695E65
c3_at 0x4e4b, 3, mov dl, byte [byte ebp + 0x14] ; VA=00695E68
c3_at 0x4e4e, 3, mov byte [byte eax + 0x1c], dl ; VA=00695E6B
c3_at 0x4e51, 5, call near 0x705944 ; VA=00695E6E
c3_at 0x4e56, 5, call near 0x705dbc ; VA=00695E73
c3_at 0x4e5b, 3, mov eax, dword [byte eax + 0x74] ; VA=00695E78
c3_at 0x4e5e, 3, mov edx, dword [byte esi + 0x48] ; VA=00695E7B
c3_at 0x4e61, 2, mov ecx, dword [eax] ; VA=00695E7E
c3_at 0x4e63, 3, call dword [byte ecx + 4] ; VA=00695E80
c3_at 0x4e66, 5, call near 0x705944 ; VA=00695E83
c3_at 0x4e6b, 5, call near 0x705dbc ; VA=00695E88
c3_at 0x4e70, 3, mov eax, dword [byte eax + 0x74] ; VA=00695E8D
c3_at 0x4e73, 3, mov byte [byte eax + 0x1c], bl ; VA=00695E90
c3_at 0x4e76, 3, mov eax, dword [byte esi + 0x48] ; VA=00695E93
c3_at 0x4e79, 3, mov al, byte [byte eax + 8] ; VA=00695E96
c3_at 0x4e7c, 2, jmp short 0x695e9d ; VA=00695E99
c3_at 0x4e7e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00695E9B
c3_at 0x4e80, 1, pop esi ; VA=00695E9D
c3_at 0x4e81, 1, pop ebx ; VA=00695E9E
c3_at 0x4e82, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00695E9F
c3_at 0x4e84, 1, pop ebp ; VA=00695EA1
c3_at 0x4e85, 3, ret 0x18 ; VA=00695EA2
    D7_linker_align 3
c3_at 0x4e8b, 1, push ebp ; VA=00695EA8
c3_at 0x4e8c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00695EA9
c3_at 0x4e8e, 3, add esp, strict byte -0xc ; VA=00695EAB
c3_at 0x4e91, 1, push ebx ; VA=00695EAE
c3_at 0x4e92, 5, call near 0x705944 ; VA=00695EAF
c3_at 0x4e97, 3, mov edx, dword [byte ebp + 8] ; VA=00695EB4
c3_at 0x4e9a, 5, call near 0x706180 ; VA=00695EB7
c3_at 0x4e9f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00695EBC
c3_at 0x4ea1, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00695EBE
c3_at 0x4ea3, 2, je short 0x695f2c ; VA=00695EC0
c3_at 0x4ea5, 3, push dword [byte ebp + 0xc] ; VA=00695EC2
c3_at 0x4ea8, 3, mov eax, dword [byte ebx + 0x48] ; VA=00695EC5
c3_at 0x4eab, 5, call near 0x79b1e0 ; VA=00695EC8
c3_at 0x4eb0, 3, fstp dword [byte ebp + 0xc] ; VA=00695ECD
c3_at 0x4eb3, 1, wait ; VA=00695ED0
c3_at 0x4eb4, 3, push dword [byte ebp + 0x10] ; VA=00695ED1
c3_at 0x4eb7, 3, mov eax, dword [byte ebx + 0x48] ; VA=00695ED4
c3_at 0x4eba, 5, call near 0x79b24c ; VA=00695ED7
c3_at 0x4ebf, 3, fstp dword [byte ebp + 0x10] ; VA=00695EDC
c3_at 0x4ec2, 1, wait ; VA=00695EDF
c3_at 0x4ec3, 3, push dword [byte ebp + 0xc] ; VA=00695EE0
c3_at 0x4ec6, 2, push strict byte 0 ; VA=00695EE3
c3_at 0x4ec8, 3, push dword [byte ebp + 0x10] ; VA=00695EE5
c3_at 0x4ecb, 3, lea eax, [byte ebp - 0xc] ; VA=00695EE8
c3_at 0x4ece, 5, call near 0x4a2144 ; VA=00695EEB
c3_at 0x4ed3, 5, call near 0x705944 ; VA=00695EF0
c3_at 0x4ed8, 5, call near 0x705dbc ; VA=00695EF5
c3_at 0x4edd, 3, mov eax, dword [byte eax + 0x78] ; VA=00695EFA
c3_at 0x4ee0, 3, mov edx, dword [byte ebp - 0xc] ; VA=00695EFD
c3_at 0x4ee3, 3, mov dword [byte eax + 0x28], edx ; VA=00695F00
c3_at 0x4ee6, 3, mov edx, dword [byte ebp - 8] ; VA=00695F03
c3_at 0x4ee9, 3, mov dword [byte eax + 0x2c], edx ; VA=00695F06
c3_at 0x4eec, 3, mov edx, dword [byte ebp - 4] ; VA=00695F09
c3_at 0x4eef, 3, mov dword [byte eax + 0x30], edx ; VA=00695F0C
c3_at 0x4ef2, 5, call near 0x705944 ; VA=00695F0F
c3_at 0x4ef7, 5, call near 0x705dbc ; VA=00695F14
c3_at 0x4efc, 3, mov eax, dword [byte eax + 0x78] ; VA=00695F19
c3_at 0x4eff, 3, mov edx, dword [byte ebx + 0x48] ; VA=00695F1C
c3_at 0x4f02, 2, mov ecx, dword [eax] ; VA=00695F1F
c3_at 0x4f04, 3, call dword [byte ecx + 4] ; VA=00695F21
c3_at 0x4f07, 3, mov eax, dword [byte ebx + 0x48] ; VA=00695F24
c3_at 0x4f0a, 3, mov al, byte [byte eax + 8] ; VA=00695F27
c3_at 0x4f0d, 2, jmp short 0x695f2e ; VA=00695F2A
c3_at 0x4f0f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00695F2C
c3_at 0x4f11, 1, pop ebx ; VA=00695F2E
c3_at 0x4f12, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00695F2F
c3_at 0x4f14, 1, pop ebp ; VA=00695F31
c3_at 0x4f15, 3, ret 0xc ; VA=00695F32
    D7_linker_align 3
c3_at 0x4f1b, 1, push ebp ; VA=00695F38
c3_at 0x4f1c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00695F39
c3_at 0x4f1e, 1, push ebx ; VA=00695F3B
c3_at 0x4f1f, 5, call near 0x705944 ; VA=00695F3C
c3_at 0x4f24, 3, mov edx, dword [byte ebp + 8] ; VA=00695F41
c3_at 0x4f27, 5, call near 0x706180 ; VA=00695F44
c3_at 0x4f2c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00695F49
c3_at 0x4f2e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00695F4B
c3_at 0x4f30, 2, je short 0x695f6c ; VA=00695F4D
c3_at 0x4f32, 5, call near 0x705944 ; VA=00695F4F
c3_at 0x4f37, 5, call near 0x705dbc ; VA=00695F54
c3_at 0x4f3c, 3, mov eax, dword [byte eax + 0x6c] ; VA=00695F59
c3_at 0x4f3f, 3, mov edx, dword [byte ebx + 0x48] ; VA=00695F5C
c3_at 0x4f42, 2, mov ecx, dword [eax] ; VA=00695F5F
c3_at 0x4f44, 3, call dword [byte ecx + 4] ; VA=00695F61
c3_at 0x4f47, 3, mov eax, dword [byte ebx + 0x48] ; VA=00695F64
c3_at 0x4f4a, 3, mov al, byte [byte eax + 8] ; VA=00695F67
c3_at 0x4f4d, 2, jmp short 0x695f6e ; VA=00695F6A
c3_at 0x4f4f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00695F6C
c3_at 0x4f51, 1, pop ebx ; VA=00695F6E
c3_at 0x4f52, 1, pop ebp ; VA=00695F6F
c3_at 0x4f53, 3, ret 4 ; VA=00695F70
    D7_linker_align 1
c3_at 0x4f57, 1, push ebp ; VA=00695F74
c3_at 0x4f58, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00695F75
c3_at 0x4f5a, 3, add esp, strict byte -0xc ; VA=00695F77
c3_at 0x4f5d, 1, push ebx ; VA=00695F7A
c3_at 0x4f5e, 1, push esi ; VA=00695F7B
c3_at 0x4f5f, 5, call near 0x705944 ; VA=00695F7C
c3_at 0x4f64, 3, mov edx, dword [byte ebp + 8] ; VA=00695F81
c3_at 0x4f67, 5, call near 0x706180 ; VA=00695F84
c3_at 0x4f6c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00695F89
c3_at 0x4f6e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00695F8B
c3_at 0x4f70, 6, je near 0x696032 ; VA=00695F8D
c3_at 0x4f76, 5, call near 0x705944 ; VA=00695F93
c3_at 0x4f7b, 5, call near 0x705dbc ; VA=00695F98
c3_at 0x4f80, 3, mov esi, dword [byte eax + 0x48] ; VA=00695F9D
c3_at 0x4f83, 3, push dword [byte ebp + 0xc] ; VA=00695FA0
c3_at 0x4f86, 3, mov eax, dword [byte ebx + 0x48] ; VA=00695FA3
c3_at 0x4f89, 5, call near 0x79b1e0 ; VA=00695FA6
c3_at 0x4f8e, 3, fstp dword [byte ebp + 0xc] ; VA=00695FAB
c3_at 0x4f91, 1, wait ; VA=00695FAE
c3_at 0x4f92, 3, push dword [byte ebp + 0x10] ; VA=00695FAF
c3_at 0x4f95, 3, mov eax, dword [byte ebx + 0x48] ; VA=00695FB2
c3_at 0x4f98, 5, call near 0x79b24c ; VA=00695FB5
c3_at 0x4f9d, 3, fstp dword [byte ebp + 0x10] ; VA=00695FBA
c3_at 0x4fa0, 1, wait ; VA=00695FBD
c3_at 0x4fa1, 3, push dword [byte ebp + 0x14] ; VA=00695FBE
c3_at 0x4fa4, 3, mov eax, dword [byte ebx + 0x48] ; VA=00695FC1
c3_at 0x4fa7, 5, call near 0x79b1e0 ; VA=00695FC4
c3_at 0x4fac, 3, fstp dword [byte ebp + 0x14] ; VA=00695FC9
c3_at 0x4faf, 1, wait ; VA=00695FCC
c3_at 0x4fb0, 3, push dword [byte ebp + 0x18] ; VA=00695FCD
c3_at 0x4fb3, 3, mov eax, dword [byte ebx + 0x48] ; VA=00695FD0
c3_at 0x4fb6, 5, call near 0x79b24c ; VA=00695FD3
c3_at 0x4fbb, 3, fstp dword [byte ebp + 0x18] ; VA=00695FD8
c3_at 0x4fbe, 1, wait ; VA=00695FDB
c3_at 0x4fbf, 3, push dword [byte ebp + 0xc] ; VA=00695FDC
c3_at 0x4fc2, 2, push strict byte 0 ; VA=00695FDF
c3_at 0x4fc4, 3, push dword [byte ebp + 0x10] ; VA=00695FE1
c3_at 0x4fc7, 3, lea eax, [byte ebp - 0xc] ; VA=00695FE4
c3_at 0x4fca, 5, call near 0x4a2144 ; VA=00695FE7
c3_at 0x4fcf, 3, mov eax, dword [byte ebp - 0xc] ; VA=00695FEC
c3_at 0x4fd2, 3, mov dword [byte esi + 0x20], eax ; VA=00695FEF
c3_at 0x4fd5, 3, mov eax, dword [byte ebp - 8] ; VA=00695FF2
c3_at 0x4fd8, 3, mov dword [byte esi + 0x24], eax ; VA=00695FF5
c3_at 0x4fdb, 3, mov eax, dword [byte ebp - 4] ; VA=00695FF8
c3_at 0x4fde, 3, mov dword [byte esi + 0x28], eax ; VA=00695FFB
c3_at 0x4fe1, 3, push dword [byte ebp + 0x14] ; VA=00695FFE
c3_at 0x4fe4, 2, push strict byte 0 ; VA=00696001
c3_at 0x4fe6, 3, push dword [byte ebp + 0x18] ; VA=00696003
c3_at 0x4fe9, 3, lea eax, [byte ebp - 0xc] ; VA=00696006
c3_at 0x4fec, 5, call near 0x4a2144 ; VA=00696009
c3_at 0x4ff1, 3, mov eax, dword [byte ebp - 0xc] ; VA=0069600E
c3_at 0x4ff4, 3, mov dword [byte esi + 0x2c], eax ; VA=00696011
c3_at 0x4ff7, 3, mov eax, dword [byte ebp - 8] ; VA=00696014
c3_at 0x4ffa, 3, mov dword [byte esi + 0x30], eax ; VA=00696017
c3_at 0x4ffd, 3, mov eax, dword [byte ebp - 4] ; VA=0069601A
c3_at 0x5000, 3, mov dword [byte esi + 0x34], eax ; VA=0069601D
c3_at 0x5003, 3, mov edx, dword [byte ebx + 0x48] ; VA=00696020
c3_at 0x5006, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00696023
c3_at 0x5008, 2, mov ecx, dword [eax] ; VA=00696025
c3_at 0x500a, 3, call dword [byte ecx + 4] ; VA=00696027
c3_at 0x500d, 3, mov eax, dword [byte ebx + 0x48] ; VA=0069602A
c3_at 0x5010, 3, mov al, byte [byte eax + 8] ; VA=0069602D
c3_at 0x5013, 2, jmp short 0x696034 ; VA=00696030
c3_at 0x5015, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00696032
c3_at 0x5017, 1, pop esi ; VA=00696034
c3_at 0x5018, 1, pop ebx ; VA=00696035
c3_at 0x5019, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00696036
c3_at 0x501b, 1, pop ebp ; VA=00696038
c3_at 0x501c, 3, ret 0x14 ; VA=00696039
c3_at 0x501f, 1, push ebp ; VA=0069603C
c3_at 0x5020, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069603D
c3_at 0x5022, 3, add esp, strict byte -0xc ; VA=0069603F
c3_at 0x5025, 1, push ebx ; VA=00696042
c3_at 0x5026, 1, push esi ; VA=00696043
c3_at 0x5027, 5, call near 0x705944 ; VA=00696044
c3_at 0x502c, 3, mov edx, dword [byte ebp + 8] ; VA=00696049
c3_at 0x502f, 5, call near 0x706180 ; VA=0069604C
c3_at 0x5034, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00696051
c3_at 0x5036, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00696053
c3_at 0x5038, 2, je short 0x6960b5 ; VA=00696055
c3_at 0x503a, 5, call near 0x705944 ; VA=00696057
c3_at 0x503f, 5, call near 0x705dbc ; VA=0069605C
c3_at 0x5044, 3, mov esi, dword [byte eax + 0x7c] ; VA=00696061
c3_at 0x5047, 3, push dword [byte ebp + 0xc] ; VA=00696064
c3_at 0x504a, 2, push strict byte 0 ; VA=00696067
c3_at 0x504c, 3, push dword [byte ebp + 0x10] ; VA=00696069
c3_at 0x504f, 3, lea eax, [byte ebp - 0xc] ; VA=0069606C
c3_at 0x5052, 5, call near 0x4a2144 ; VA=0069606F
c3_at 0x5057, 3, mov eax, dword [byte ebp - 0xc] ; VA=00696074
c3_at 0x505a, 3, mov dword [byte esi + 0x28], eax ; VA=00696077
c3_at 0x505d, 3, mov eax, dword [byte ebp - 8] ; VA=0069607A
c3_at 0x5060, 3, mov dword [byte esi + 0x2c], eax ; VA=0069607D
c3_at 0x5063, 3, mov eax, dword [byte ebp - 4] ; VA=00696080
c3_at 0x5066, 3, mov dword [byte esi + 0x30], eax ; VA=00696083
c3_at 0x5069, 3, push dword [byte ebp + 0x14] ; VA=00696086
c3_at 0x506c, 2, push strict byte 0 ; VA=00696089
c3_at 0x506e, 3, push dword [byte ebp + 0x18] ; VA=0069608B
c3_at 0x5071, 3, lea eax, [byte ebp - 0xc] ; VA=0069608E
c3_at 0x5074, 5, call near 0x4a2144 ; VA=00696091
c3_at 0x5079, 3, mov eax, dword [byte ebp - 0xc] ; VA=00696096
c3_at 0x507c, 3, mov dword [byte esi + 0x10], eax ; VA=00696099
c3_at 0x507f, 3, mov eax, dword [byte ebp - 8] ; VA=0069609C
c3_at 0x5082, 3, mov dword [byte esi + 0x14], eax ; VA=0069609F
c3_at 0x5085, 3, mov eax, dword [byte ebp - 4] ; VA=006960A2
c3_at 0x5088, 3, mov dword [byte esi + 0x18], eax ; VA=006960A5
c3_at 0x508b, 3, mov cl, byte [byte ebp + 0x1c] ; VA=006960A8
c3_at 0x508e, 3, mov edx, dword [byte ebx + 0x48] ; VA=006960AB
c3_at 0x5091, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006960AE
c3_at 0x5093, 5, call near 0x7a1bb0 ; VA=006960B0
c3_at 0x5098, 1, pop esi ; VA=006960B5
c3_at 0x5099, 1, pop ebx ; VA=006960B6
c3_at 0x509a, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006960B7
c3_at 0x509c, 1, pop ebp ; VA=006960B9
c3_at 0x509d, 3, ret 0x18 ; VA=006960BA
    D7_linker_align 3
c3_at 0x50a3, 1, push ebp ; VA=006960C0
c3_at 0x50a4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006960C1
c3_at 0x50a6, 5, call near 0x705944 ; VA=006960C3
c3_at 0x50ab, 3, mov eax, dword [byte eax + 0x4c] ; VA=006960C8
c3_at 0x50ae, 3, mov eax, dword [byte eax + 0x60] ; VA=006960CB
c3_at 0x50b1, 3, mov eax, dword [byte eax + 0x48] ; VA=006960CE
c3_at 0x50b4, 3, mov edx, dword [byte ebp + 8] ; VA=006960D1
c3_at 0x50b7, 3, mov dword [byte eax + 4], edx ; VA=006960D4
c3_at 0x50ba, 5, call near 0x705944 ; VA=006960D7
c3_at 0x50bf, 3, mov eax, dword [byte eax + 0x4c] ; VA=006960DC
c3_at 0x50c2, 3, mov eax, dword [byte eax + 0x60] ; VA=006960DF
c3_at 0x50c5, 3, mov eax, dword [byte eax + 0x4c] ; VA=006960E2
c3_at 0x50c8, 3, mov edx, dword [byte ebp + 8] ; VA=006960E5
c3_at 0x50cb, 3, mov dword [byte eax + 4], edx ; VA=006960E8
c3_at 0x50ce, 5, call near 0x705944 ; VA=006960EB
c3_at 0x50d3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006960F0
c3_at 0x50d6, 3, mov eax, dword [byte eax + 0x60] ; VA=006960F3
c3_at 0x50d9, 3, mov eax, dword [byte eax + 0x50] ; VA=006960F6
c3_at 0x50dc, 3, mov edx, dword [byte ebp + 8] ; VA=006960F9
c3_at 0x50df, 3, mov dword [byte eax + 4], edx ; VA=006960FC
c3_at 0x50e2, 5, call near 0x705944 ; VA=006960FF
c3_at 0x50e7, 3, mov eax, dword [byte eax + 0x4c] ; VA=00696104
c3_at 0x50ea, 3, mov eax, dword [byte eax + 0x60] ; VA=00696107
c3_at 0x50ed, 3, mov eax, dword [byte eax + 0x54] ; VA=0069610A
c3_at 0x50f0, 3, mov edx, dword [byte ebp + 8] ; VA=0069610D
c3_at 0x50f3, 3, mov dword [byte eax + 4], edx ; VA=00696110
c3_at 0x50f6, 5, call near 0x705944 ; VA=00696113
c3_at 0x50fb, 3, mov eax, dword [byte eax + 0x4c] ; VA=00696118
c3_at 0x50fe, 3, mov eax, dword [byte eax + 0x60] ; VA=0069611B
c3_at 0x5101, 3, mov eax, dword [byte eax + 0x58] ; VA=0069611E
c3_at 0x5104, 3, mov edx, dword [byte ebp + 8] ; VA=00696121
c3_at 0x5107, 3, mov dword [byte eax + 4], edx ; VA=00696124
c3_at 0x510a, 5, call near 0x705944 ; VA=00696127
c3_at 0x510f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0069612C
c3_at 0x5112, 3, mov eax, dword [byte eax + 0x60] ; VA=0069612F
c3_at 0x5115, 3, mov eax, dword [byte eax + 0x5c] ; VA=00696132
c3_at 0x5118, 3, mov edx, dword [byte ebp + 8] ; VA=00696135
c3_at 0x511b, 3, mov dword [byte eax + 4], edx ; VA=00696138
c3_at 0x511e, 5, call near 0x705944 ; VA=0069613B
c3_at 0x5123, 3, mov eax, dword [byte eax + 0x4c] ; VA=00696140
c3_at 0x5126, 3, mov eax, dword [byte eax + 0x60] ; VA=00696143
c3_at 0x5129, 3, mov eax, dword [byte eax + 0x60] ; VA=00696146
c3_at 0x512c, 3, mov edx, dword [byte ebp + 8] ; VA=00696149
c3_at 0x512f, 3, mov dword [byte eax + 4], edx ; VA=0069614C
c3_at 0x5132, 5, call near 0x705944 ; VA=0069614F
c3_at 0x5137, 3, mov eax, dword [byte eax + 0x4c] ; VA=00696154
c3_at 0x513a, 3, mov eax, dword [byte eax + 0x60] ; VA=00696157
c3_at 0x513d, 3, mov eax, dword [byte eax + 0x64] ; VA=0069615A
c3_at 0x5140, 3, mov edx, dword [byte ebp + 8] ; VA=0069615D
c3_at 0x5143, 3, mov dword [byte eax + 4], edx ; VA=00696160
c3_at 0x5146, 5, call near 0x705944 ; VA=00696163
c3_at 0x514b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00696168
c3_at 0x514e, 3, mov eax, dword [byte eax + 0x60] ; VA=0069616B
c3_at 0x5151, 3, mov eax, dword [byte eax + 0x68] ; VA=0069616E
c3_at 0x5154, 3, mov edx, dword [byte ebp + 8] ; VA=00696171
c3_at 0x5157, 3, mov dword [byte eax + 4], edx ; VA=00696174
c3_at 0x515a, 5, call near 0x705944 ; VA=00696177
c3_at 0x515f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0069617C
c3_at 0x5162, 3, mov eax, dword [byte eax + 0x60] ; VA=0069617F
c3_at 0x5165, 3, mov eax, dword [byte eax + 0x6c] ; VA=00696182
c3_at 0x5168, 3, mov edx, dword [byte ebp + 8] ; VA=00696185
c3_at 0x516b, 3, mov dword [byte eax + 4], edx ; VA=00696188
c3_at 0x516e, 5, call near 0x705944 ; VA=0069618B
c3_at 0x5173, 3, mov eax, dword [byte eax + 0x4c] ; VA=00696190
c3_at 0x5176, 3, mov eax, dword [byte eax + 0x60] ; VA=00696193
c3_at 0x5179, 3, mov eax, dword [byte eax + 0x70] ; VA=00696196
c3_at 0x517c, 3, mov edx, dword [byte ebp + 8] ; VA=00696199
c3_at 0x517f, 3, mov dword [byte eax + 4], edx ; VA=0069619C
c3_at 0x5182, 5, call near 0x705944 ; VA=0069619F
c3_at 0x5187, 3, mov eax, dword [byte eax + 0x4c] ; VA=006961A4
c3_at 0x518a, 3, mov eax, dword [byte eax + 0x60] ; VA=006961A7
c3_at 0x518d, 3, mov eax, dword [byte eax + 0x74] ; VA=006961AA
c3_at 0x5190, 3, mov edx, dword [byte ebp + 8] ; VA=006961AD
c3_at 0x5193, 3, mov dword [byte eax + 0x4c], edx ; VA=006961B0
c3_at 0x5196, 5, call near 0x705944 ; VA=006961B3
c3_at 0x519b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006961B8
c3_at 0x519e, 3, mov eax, dword [byte eax + 0x60] ; VA=006961BB
c3_at 0x51a1, 3, mov eax, dword [byte eax + 0x78] ; VA=006961BE
c3_at 0x51a4, 3, mov edx, dword [byte ebp + 8] ; VA=006961C1
c3_at 0x51a7, 3, mov dword [byte eax + 4], edx ; VA=006961C4
c3_at 0x51aa, 1, pop ebp ; VA=006961C7
c3_at 0x51ab, 3, ret 4 ; VA=006961C8
    D7_linker_align 1
c3_at 0x51af, 1, push ebp ; VA=006961CC
c3_at 0x51b0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006961CD
c3_at 0x51b2, 5, call near 0x705944 ; VA=006961CF
c3_at 0x51b7, 5, call near 0x705dbc ; VA=006961D4
c3_at 0x51bc, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006961D9
c3_at 0x51be, 2, je short 0x6961f3 ; VA=006961DB
c3_at 0x51c0, 5, call near 0x705944 ; VA=006961DD
c3_at 0x51c5, 3, mov edx, dword [byte ebp + 8] ; VA=006961E2
c3_at 0x51c8, 5, call near 0x706180 ; VA=006961E5
c3_at 0x51cd, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006961EA
c3_at 0x51cf, 2, je short 0x6961f3 ; VA=006961EC
c3_at 0x51d1, 5, call near 0x78ee74 ; VA=006961EE
c3_at 0x51d6, 1, pop ebp ; VA=006961F3
c3_at 0x51d7, 3, ret 4 ; VA=006961F4
    D7_linker_align 1
c3_at 0x51db, 1, push ebp ; VA=006961F8
c3_at 0x51dc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006961F9
c3_at 0x51de, 1, push ebx ; VA=006961FB
c3_at 0x51df, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006961FC
c3_at 0x51e1, 5, call near 0x705944 ; VA=006961FE
c3_at 0x51e6, 5, call near 0x705dbc ; VA=00696203
c3_at 0x51eb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00696208
c3_at 0x51ed, 2, je short 0x696220 ; VA=0069620A
c3_at 0x51ef, 5, call near 0x705944 ; VA=0069620C
c3_at 0x51f4, 3, mov edx, dword [byte ebp + 8] ; VA=00696211
c3_at 0x51f7, 5, call near 0x706180 ; VA=00696214
c3_at 0x51fc, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00696219
c3_at 0x51fe, 2, je short 0x696220 ; VA=0069621B
c3_at 0x5200, 3, mov ebx, dword [byte eax + 0x50] ; VA=0069621D
c3_at 0x5203, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00696220
c3_at 0x5205, 1, pop ebx ; VA=00696222
c3_at 0x5206, 1, pop ebp ; VA=00696223
c3_at 0x5207, 3, ret 4 ; VA=00696224
    D7_linker_align 1
c3_at 0x520b, 1, push ebp ; VA=00696228
c3_at 0x520c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00696229
c3_at 0x520e, 1, push ebx ; VA=0069622B
c3_at 0x520f, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=0069622C
c3_at 0x5211, 5, call near 0x705944 ; VA=0069622E
c3_at 0x5216, 5, call near 0x705dbc ; VA=00696233
c3_at 0x521b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00696238
c3_at 0x521d, 2, je short 0x696250 ; VA=0069623A
c3_at 0x521f, 5, call near 0x705944 ; VA=0069623C
c3_at 0x5224, 3, mov edx, dword [byte ebp + 8] ; VA=00696241
c3_at 0x5227, 5, call near 0x706180 ; VA=00696244
c3_at 0x522c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00696249
c3_at 0x522e, 2, je short 0x696250 ; VA=0069624B
c3_at 0x5230, 3, mov ebx, dword [byte eax + 0x54] ; VA=0069624D
c3_at 0x5233, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00696250
c3_at 0x5235, 1, pop ebx ; VA=00696252
c3_at 0x5236, 1, pop ebp ; VA=00696253
c3_at 0x5237, 3, ret 4 ; VA=00696254
    D7_linker_align 1
c3_at 0x523b, 1, push ebp ; VA=00696258
c3_at 0x523c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00696259
c3_at 0x523e, 1, push ecx ; VA=0069625B
c3_at 0x523f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069625C
c3_at 0x5241, 3, mov dword [byte ebp - 4], eax ; VA=0069625E
c3_at 0x5244, 5, call near 0x705944 ; VA=00696261
c3_at 0x5249, 5, call near 0x705dbc ; VA=00696266
c3_at 0x524e, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069626B
c3_at 0x5250, 2, je short 0x696289 ; VA=0069626D
c3_at 0x5252, 5, call near 0x705944 ; VA=0069626F
c3_at 0x5257, 3, mov edx, dword [byte ebp + 8] ; VA=00696274
c3_at 0x525a, 5, call near 0x706180 ; VA=00696277
c3_at 0x525f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069627C
c3_at 0x5261, 2, je short 0x696289 ; VA=0069627E
c3_at 0x5263, 5, call near 0x78e2bc ; VA=00696280
c3_at 0x5268, 3, fstp dword [byte ebp - 4] ; VA=00696285
c3_at 0x526b, 1, wait ; VA=00696288
c3_at 0x526c, 3, fld dword [byte ebp - 4] ; VA=00696289
c3_at 0x526f, 1, pop ecx ; VA=0069628C
c3_at 0x5270, 1, pop ebp ; VA=0069628D
c3_at 0x5271, 3, ret 4 ; VA=0069628E
    D7_linker_align 3
c3_at 0x5277, 1, push ebp ; VA=00696294
c3_at 0x5278, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00696295
c3_at 0x527a, 1, push ebx ; VA=00696297
c3_at 0x527b, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00696298
c3_at 0x527d, 5, call near 0x705944 ; VA=0069629A
c3_at 0x5282, 5, call near 0x705dbc ; VA=0069629F
c3_at 0x5287, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006962A4
c3_at 0x5289, 2, je short 0x6962c0 ; VA=006962A6
c3_at 0x528b, 5, call near 0x705944 ; VA=006962A8
c3_at 0x5290, 3, mov edx, dword [byte ebp + 8] ; VA=006962AD
c3_at 0x5293, 5, call near 0x706180 ; VA=006962B0
c3_at 0x5298, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006962B5
c3_at 0x529a, 2, je short 0x6962c0 ; VA=006962B7
c3_at 0x529c, 5, call near 0x78edec ; VA=006962B9
c3_at 0x52a1, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006962BE
c3_at 0x52a3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006962C0
c3_at 0x52a5, 1, pop ebx ; VA=006962C2
c3_at 0x52a6, 1, pop ebp ; VA=006962C3
c3_at 0x52a7, 3, ret 4 ; VA=006962C4
    D7_linker_align 1
c3_at 0x52ab, 1, push ebp ; VA=006962C8
c3_at 0x52ac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006962C9
c3_at 0x52ae, 1, push ebx ; VA=006962CB
c3_at 0x52af, 1, push esi ; VA=006962CC
c3_at 0x52b0, 3, mov esi, dword [byte ebp + 8] ; VA=006962CD
c3_at 0x52b3, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006962D0
c3_at 0x52b5, 5, call near 0x405400 ; VA=006962D2
c3_at 0x52ba, 5, call near 0x705944 ; VA=006962D7
c3_at 0x52bf, 3, mov edx, dword [byte ebp + 0xc] ; VA=006962DC
c3_at 0x52c2, 5, call near 0x706180 ; VA=006962DF
c3_at 0x52c7, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006962E4
c3_at 0x52c9, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006962E6
c3_at 0x52cb, 2, je short 0x6962f4 ; VA=006962E8
c3_at 0x52cd, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006962EA
c3_at 0x52cf, 3, mov edx, dword [byte ebx + 0xc] ; VA=006962EC
c3_at 0x52d2, 5, call near 0x405454 ; VA=006962EF
c3_at 0x52d7, 1, pop esi ; VA=006962F4
c3_at 0x52d8, 1, pop ebx ; VA=006962F5
c3_at 0x52d9, 1, pop ebp ; VA=006962F6
c3_at 0x52da, 3, ret 8 ; VA=006962F7
    D7_linker_align 2
c3_at 0x52df, 1, push ebp ; VA=006962FC
c3_at 0x52e0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006962FD
c3_at 0x52e2, 1, push ebx ; VA=006962FF
c3_at 0x52e3, 3, or ebx, strict byte 0xffffffff ; VA=00696300
c3_at 0x52e6, 5, call near 0x705944 ; VA=00696303
c3_at 0x52eb, 3, mov edx, dword [byte ebp + 8] ; VA=00696308
c3_at 0x52ee, 5, call near 0x706180 ; VA=0069630B
c3_at 0x52f3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00696310
c3_at 0x52f5, 2, je short 0x69631b ; VA=00696312
c3_at 0x52f7, 5, call near 0x78e2b0 ; VA=00696314
c3_at 0x52fc, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00696319
c3_at 0x52fe, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069631B
c3_at 0x5300, 1, pop ebx ; VA=0069631D
c3_at 0x5301, 1, pop ebp ; VA=0069631E
c3_at 0x5302, 3, ret 4 ; VA=0069631F
    D7_linker_align 2
c3_at 0x5307, 1, push ebp ; VA=00696324
c3_at 0x5308, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00696325
c3_at 0x530a, 5, call near 0x705944 ; VA=00696327
c3_at 0x530f, 3, mov edx, dword [byte ebp + 8] ; VA=0069632C
c3_at 0x5312, 5, call near 0x706180 ; VA=0069632F
c3_at 0x5317, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00696334
c3_at 0x5319, 2, je short 0x696350 ; VA=00696336
c3_at 0x531b, 4, cmp byte [byte ebp + 0xc], strict byte 0 ; VA=00696338
c3_at 0x531f, 2, jne short 0x696348 ; VA=0069633C
c3_at 0x5321, 3, mov eax, dword [byte eax + 0x68] ; VA=0069633E
c3_at 0x5324, 5, call near 0x78a43c ; VA=00696341
c3_at 0x5329, 2, jmp short 0x696350 ; VA=00696346
c3_at 0x532b, 3, mov eax, dword [byte eax + 0x6c] ; VA=00696348
c3_at 0x532e, 5, call near 0x78ac34 ; VA=0069634B
c3_at 0x5333, 1, pop ebp ; VA=00696350
c3_at 0x5334, 3, ret 8 ; VA=00696351
c3_at 0x5337, 1, push ebp ; VA=00696354
c3_at 0x5338, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00696355
c3_at 0x533a, 5, call near 0x705944 ; VA=00696357
c3_at 0x533f, 3, mov edx, dword [byte ebp + 8] ; VA=0069635C
c3_at 0x5342, 5, call near 0x706180 ; VA=0069635F
c3_at 0x5347, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00696364
c3_at 0x5349, 2, je short 0x696384 ; VA=00696366
c3_at 0x534b, 4, cmp byte [byte ebp + 0xc], strict byte 0 ; VA=00696368
c3_at 0x534f, 2, jne short 0x69637a ; VA=0069636C
c3_at 0x5351, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0069636E
c3_at 0x5353, 3, mov eax, dword [byte eax + 0x68] ; VA=00696370
c3_at 0x5356, 5, call near 0x78ac04 ; VA=00696373
c3_at 0x535b, 2, jmp short 0x696384 ; VA=00696378
c3_at 0x535d, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0069637A
c3_at 0x535f, 3, mov eax, dword [byte eax + 0x6c] ; VA=0069637C
c3_at 0x5362, 5, call near 0x78ac04 ; VA=0069637F
c3_at 0x5367, 1, pop ebp ; VA=00696384
c3_at 0x5368, 3, ret 8 ; VA=00696385
c3_at 0x536b, 1, push ebp ; VA=00696388
c3_at 0x536c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00696389
c3_at 0x536e, 5, call near 0x705944 ; VA=0069638B
c3_at 0x5373, 3, mov edx, dword [byte ebp + 8] ; VA=00696390
c3_at 0x5376, 5, call near 0x706180 ; VA=00696393
c3_at 0x537b, 3, mov edx, dword [byte ebp + 0xc] ; VA=00696398
c3_at 0x537e, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069639B
c3_at 0x5380, 2, je short 0x6963bb ; VA=0069639D
c3_at 0x5382, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=0069639F
c3_at 0x5386, 2, jne short 0x6963b1 ; VA=006963A3
c3_at 0x5388, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006963A5
c3_at 0x538a, 3, mov eax, dword [byte eax + 0x68] ; VA=006963A7
c3_at 0x538d, 5, call near 0x78b8a8 ; VA=006963AA
c3_at 0x5392, 2, jmp short 0x6963bb ; VA=006963AF
c3_at 0x5394, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006963B1
c3_at 0x5396, 3, mov eax, dword [byte eax + 0x6c] ; VA=006963B3
c3_at 0x5399, 5, call near 0x78b8a8 ; VA=006963B6
c3_at 0x539e, 1, pop ebp ; VA=006963BB
c3_at 0x539f, 3, ret 0xc ; VA=006963BC
    D7_linker_align 1
c3_at 0x53a3, 1, push ebp ; VA=006963C0
c3_at 0x53a4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006963C1
c3_at 0x53a6, 5, call near 0x705944 ; VA=006963C3
c3_at 0x53ab, 3, mov edx, dword [byte ebp + 8] ; VA=006963C8
c3_at 0x53ae, 5, call near 0x706180 ; VA=006963CB
c3_at 0x53b3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006963D0
c3_at 0x53b5, 2, je short 0x6963f2 ; VA=006963D2
c3_at 0x53b7, 4, cmp byte [byte ebp + 0xc], strict byte 0 ; VA=006963D4
c3_at 0x53bb, 2, jne short 0x6963e7 ; VA=006963D8
c3_at 0x53bd, 3, mov dl, byte [byte ebp + 0x10] ; VA=006963DA
c3_at 0x53c0, 3, mov eax, dword [byte eax + 0x68] ; VA=006963DD
c3_at 0x53c3, 5, call near 0x78ac04 ; VA=006963E0
c3_at 0x53c8, 2, jmp short 0x6963f2 ; VA=006963E5
c3_at 0x53ca, 3, mov dl, byte [byte ebp + 0x10] ; VA=006963E7
c3_at 0x53cd, 3, mov eax, dword [byte eax + 0x6c] ; VA=006963EA
c3_at 0x53d0, 5, call near 0x78ac04 ; VA=006963ED
c3_at 0x53d5, 1, pop ebp ; VA=006963F2
c3_at 0x53d6, 3, ret 0xc ; VA=006963F3
    D7_linker_align 2
c3_at 0x53db, 1, push ebp ; VA=006963F8
c3_at 0x53dc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006963F9
c3_at 0x53de, 5, call near 0x705944 ; VA=006963FB
c3_at 0x53e3, 3, mov edx, dword [byte ebp + 8] ; VA=00696400
c3_at 0x53e6, 5, call near 0x706180 ; VA=00696403
c3_at 0x53eb, 3, mov edx, dword [byte ebp + 0xc] ; VA=00696408
c3_at 0x53ee, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069640B
c3_at 0x53f0, 2, je short 0x69642d ; VA=0069640D
c3_at 0x53f2, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=0069640F
c3_at 0x53f6, 2, jne short 0x696422 ; VA=00696413
c3_at 0x53f8, 3, mov cl, byte [byte ebp + 0x14] ; VA=00696415
c3_at 0x53fb, 3, mov eax, dword [byte eax + 0x68] ; VA=00696418
c3_at 0x53fe, 5, call near 0x78b8a8 ; VA=0069641B
c3_at 0x5403, 2, jmp short 0x69642d ; VA=00696420
c3_at 0x5405, 3, mov cl, byte [byte ebp + 0x14] ; VA=00696422
c3_at 0x5408, 3, mov eax, dword [byte eax + 0x6c] ; VA=00696425
c3_at 0x540b, 5, call near 0x78b8a8 ; VA=00696428
c3_at 0x5410, 1, pop ebp ; VA=0069642D
c3_at 0x5411, 3, ret 0x10 ; VA=0069642E
    D7_linker_align 3
c3_at 0x5417, 1, push ebp ; VA=00696434
c3_at 0x5418, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00696435
c3_at 0x541a, 1, push ecx ; VA=00696437
c3_at 0x541b, 1, push ebx ; VA=00696438
c3_at 0x541c, 1, push esi ; VA=00696439
c3_at 0x541d, 5, call near 0x705944 ; VA=0069643A
c3_at 0x5422, 3, mov edx, dword [byte ebp + 8] ; VA=0069643F
c3_at 0x5425, 5, call near 0x706180 ; VA=00696442
c3_at 0x542a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00696447
c3_at 0x542c, 3, mov esi, dword [byte ebp + 0xc] ; VA=00696449
c3_at 0x542f, 5, call near 0x705944 ; VA=0069644C
c3_at 0x5434, 3, mov edx, dword [byte ebp + 0x10] ; VA=00696451
c3_at 0x5437, 5, call near 0x706180 ; VA=00696454
c3_at 0x543c, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00696459
c3_at 0x543e, 2, je short 0x696477 ; VA=0069645B
c3_at 0x5440, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069645D
c3_at 0x5442, 2, je short 0x696477 ; VA=0069645F
c3_at 0x5444, 3, mov edx, dword [byte ebp + 0x14] ; VA=00696461
c3_at 0x5447, 1, push edx ; VA=00696464
c3_at 0x5448, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=00696465
c3_at 0x544a, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00696467
c3_at 0x544c, 3, mov eax, dword [byte ebx + 0x68] ; VA=00696469
c3_at 0x544f, 5, call near 0x78c578 ; VA=0069646C
c3_at 0x5454, 3, fstp dword [byte ebp - 4] ; VA=00696471
c3_at 0x5457, 1, wait ; VA=00696474
c3_at 0x5458, 2, jmp short 0x69647c ; VA=00696475
c3_at 0x545a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00696477
c3_at 0x545c, 3, mov dword [byte ebp - 4], eax ; VA=00696479
c3_at 0x545f, 3, fld dword [byte ebp - 4] ; VA=0069647C
c3_at 0x5462, 1, pop esi ; VA=0069647F
c3_at 0x5463, 1, pop ebx ; VA=00696480
c3_at 0x5464, 1, pop ecx ; VA=00696481
c3_at 0x5465, 1, pop ebp ; VA=00696482
c3_at 0x5466, 3, ret 0x10 ; VA=00696483
    D7_linker_align 2
c3_at 0x546b, 1, push ebp ; VA=00696488
c3_at 0x546c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00696489
c3_at 0x546e, 1, push ebx ; VA=0069648B
c3_at 0x546f, 1, push esi ; VA=0069648C
c3_at 0x5470, 1, push edi ; VA=0069648D
c3_at 0x5471, 5, call near 0x705944 ; VA=0069648E
c3_at 0x5476, 3, mov edx, dword [byte ebp + 8] ; VA=00696493
c3_at 0x5479, 5, call near 0x706180 ; VA=00696496
c3_at 0x547e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069649B
c3_at 0x5480, 3, mov edi, dword [byte ebp + 0xc] ; VA=0069649D
c3_at 0x5483, 5, call near 0x705944 ; VA=006964A0
c3_at 0x5488, 3, mov edx, dword [byte ebp + 0x10] ; VA=006964A5
c3_at 0x548b, 5, call near 0x706180 ; VA=006964A8
c3_at 0x5490, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006964AD
c3_at 0x5492, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006964AF
c3_at 0x5494, 2, je short 0x6964cf ; VA=006964B1
c3_at 0x5496, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006964B3
c3_at 0x5498, 2, je short 0x6964cf ; VA=006964B5
c3_at 0x549a, 3, mov eax, dword [byte ebp + 0x14] ; VA=006964B7
c3_at 0x549d, 1, push eax ; VA=006964BA
c3_at 0x549e, 3, push dword [byte ebp + 0x18] ; VA=006964BB
c3_at 0x54a1, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=006964BE
c3_at 0x54a3, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006964C0
c3_at 0x54a5, 3, mov eax, dword [byte ebx + 0x68] ; VA=006964C2
c3_at 0x54a8, 5, call near 0x78cf48 ; VA=006964C5
c3_at 0x54ad, 3, and eax, strict byte 0x7f ; VA=006964CA
c3_at 0x54b0, 2, jmp short 0x6964d1 ; VA=006964CD
c3_at 0x54b2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006964CF
c3_at 0x54b4, 1, pop edi ; VA=006964D1
c3_at 0x54b5, 1, pop esi ; VA=006964D2
c3_at 0x54b6, 1, pop ebx ; VA=006964D3
c3_at 0x54b7, 1, pop ebp ; VA=006964D4
c3_at 0x54b8, 3, ret 0x14 ; VA=006964D5
c3_at 0x54bb, 1, push ebp ; VA=006964D8
c3_at 0x54bc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006964D9
c3_at 0x54be, 1, push ebx ; VA=006964DB
c3_at 0x54bf, 1, push esi ; VA=006964DC
c3_at 0x54c0, 1, push edi ; VA=006964DD
c3_at 0x54c1, 5, call near 0x705944 ; VA=006964DE
c3_at 0x54c6, 3, mov edx, dword [byte ebp + 8] ; VA=006964E3
c3_at 0x54c9, 5, call near 0x706180 ; VA=006964E6
c3_at 0x54ce, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006964EB
c3_at 0x54d0, 3, mov edi, dword [byte ebp + 0xc] ; VA=006964ED
c3_at 0x54d3, 5, call near 0x705944 ; VA=006964F0
c3_at 0x54d8, 3, mov edx, dword [byte ebp + 0x10] ; VA=006964F5
c3_at 0x54db, 5, call near 0x7060d8 ; VA=006964F8
c3_at 0x54e0, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006964FD
c3_at 0x54e2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006964FF
c3_at 0x54e4, 2, je short 0x696535 ; VA=00696501
c3_at 0x54e6, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00696503
c3_at 0x54e8, 2, je short 0x696535 ; VA=00696505
c3_at 0x54ea, 4, cmp byte [byte ebp + 0x18], strict byte 0 ; VA=00696507
c3_at 0x54ee, 2, jne short 0x696521 ; VA=0069650B
c3_at 0x54f0, 3, push dword [byte ebp + 0x14] ; VA=0069650D
c3_at 0x54f3, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=00696510
c3_at 0x54f5, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00696512
c3_at 0x54f7, 3, mov eax, dword [byte ebx + 0x68] ; VA=00696514
c3_at 0x54fa, 5, call near 0x78d138 ; VA=00696517
c3_at 0x54ff, 3, and eax, strict byte 0x7f ; VA=0069651C
c3_at 0x5502, 2, jmp short 0x696537 ; VA=0069651F
c3_at 0x5504, 3, push dword [byte ebp + 0x14] ; VA=00696521
c3_at 0x5507, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=00696524
c3_at 0x5509, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00696526
c3_at 0x550b, 3, mov eax, dword [byte ebx + 0x6c] ; VA=00696528
c3_at 0x550e, 5, call near 0x78d138 ; VA=0069652B
c3_at 0x5513, 3, and eax, strict byte 0x7f ; VA=00696530
c3_at 0x5516, 2, jmp short 0x696537 ; VA=00696533
c3_at 0x5518, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00696535
c3_at 0x551a, 1, pop edi ; VA=00696537
c3_at 0x551b, 1, pop esi ; VA=00696538
c3_at 0x551c, 1, pop ebx ; VA=00696539
c3_at 0x551d, 1, pop ebp ; VA=0069653A
c3_at 0x551e, 3, ret 0x14 ; VA=0069653B
    D7_linker_align 2
c3_at 0x5523, 1, push ebp ; VA=00696540
c3_at 0x5524, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00696541
c3_at 0x5526, 2, push strict byte 0 ; VA=00696543
c3_at 0x5528, 1, push ebx ; VA=00696545
c3_at 0x5529, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00696546
c3_at 0x552b, 1, push ebp ; VA=00696548
c3_at 0x552c, 5, push strict dword 0x6965af ; VA=00696549
c3_at 0x5531, 3, push dword fs:[eax] ; VA=0069654E
c3_at 0x5534, 3, mov dword fs:[eax], esp ; VA=00696551
c3_at 0x5537, 5, call near 0x705944 ; VA=00696554
c3_at 0x553c, 3, mov edx, dword [byte ebp + 8] ; VA=00696559
c3_at 0x553f, 5, call near 0x706180 ; VA=0069655C
c3_at 0x5544, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00696561
c3_at 0x5546, 3, lea eax, [byte ebp - 4] ; VA=00696563
c3_at 0x5549, 3, mov edx, dword [byte ebp + 0xc] ; VA=00696566
c3_at 0x554c, 5, call near 0x405498 ; VA=00696569
c3_at 0x5551, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069656E
c3_at 0x5553, 2, je short 0x696596 ; VA=00696570
c3_at 0x5555, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=00696572
c3_at 0x5559, 2, jne short 0x696587 ; VA=00696576
c3_at 0x555b, 3, mov edx, dword [byte ebp - 4] ; VA=00696578
c3_at 0x555e, 3, mov eax, dword [byte ebx + 0x68] ; VA=0069657B
c3_at 0x5561, 5, call near 0x78a37c ; VA=0069657E
c3_at 0x5566, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00696583
c3_at 0x5568, 2, jmp short 0x696599 ; VA=00696585
c3_at 0x556a, 3, mov edx, dword [byte ebp - 4] ; VA=00696587
c3_at 0x556d, 3, mov eax, dword [byte ebx + 0x6c] ; VA=0069658A
c3_at 0x5570, 5, call near 0x78a37c ; VA=0069658D
c3_at 0x5575, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00696592
c3_at 0x5577, 2, jmp short 0x696599 ; VA=00696594
c3_at 0x5579, 3, or ebx, strict byte 0xffffffff ; VA=00696596
c3_at 0x557c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00696599
c3_at 0x557e, 1, pop edx ; VA=0069659B
c3_at 0x557f, 1, pop ecx ; VA=0069659C
c3_at 0x5580, 1, pop ecx ; VA=0069659D
c3_at 0x5581, 3, mov dword fs:[eax], edx ; VA=0069659E
c3_at 0x5584, 5, push strict dword 0x6965b6 ; VA=006965A1
c3_at 0x5589, 3, lea eax, [byte ebp - 4] ; VA=006965A6
c3_at 0x558c, 5, call near 0x405400 ; VA=006965A9
c3_at 0x5591, 1, ret ; VA=006965AE
opaque 0x5592, 0x2959af, 0xf
    D7_linker_align 2
c3_at 0x55a3, 1, push ebp ; VA=006965C0
c3_at 0x55a4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006965C1
c3_at 0x55a6, 1, push ebx ; VA=006965C3
c3_at 0x55a7, 1, push esi ; VA=006965C4
c3_at 0x55a8, 3, mov esi, dword [byte ebp + 8] ; VA=006965C5
c3_at 0x55ab, 3, mov ebx, dword [byte ebp + 0x10] ; VA=006965C8
c3_at 0x55ae, 5, call near 0x705944 ; VA=006965CB
c3_at 0x55b3, 3, mov edx, dword [byte ebp + 0xc] ; VA=006965D0
c3_at 0x55b6, 5, call near 0x706180 ; VA=006965D3
c3_at 0x55bb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006965D8
c3_at 0x55bd, 2, je short 0x696615 ; VA=006965DA
c3_at 0x55bf, 4, cmp byte [byte ebp + 0x14], strict byte 0 ; VA=006965DC
c3_at 0x55c3, 2, jne short 0x6965f0 ; VA=006965E0
c3_at 0x55c5, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006965E2
c3_at 0x55c7, 3, mov eax, dword [byte eax + 0x68] ; VA=006965E4
c3_at 0x55ca, 5, call near 0x78a03c ; VA=006965E7
c3_at 0x55cf, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006965EC
c3_at 0x55d1, 2, jmp short 0x6965fc ; VA=006965EE
c3_at 0x55d3, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006965F0
c3_at 0x55d5, 3, mov eax, dword [byte eax + 0x6c] ; VA=006965F2
c3_at 0x55d8, 5, call near 0x78a03c ; VA=006965F5
c3_at 0x55dd, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006965FA
c3_at 0x55df, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006965FC
c3_at 0x55e1, 2, je short 0x69660c ; VA=006965FE
c3_at 0x55e3, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00696600
c3_at 0x55e5, 3, mov edx, dword [byte ebx + 4] ; VA=00696602
c3_at 0x55e8, 5, call near 0x405454 ; VA=00696605
c3_at 0x55ed, 2, jmp short 0x69661c ; VA=0069660A
c3_at 0x55ef, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0069660C
c3_at 0x55f1, 5, call near 0x405400 ; VA=0069660E
c3_at 0x55f6, 2, jmp short 0x69661c ; VA=00696613
c3_at 0x55f8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00696615
c3_at 0x55fa, 5, call near 0x405400 ; VA=00696617
c3_at 0x55ff, 1, pop esi ; VA=0069661C
c3_at 0x5600, 1, pop ebx ; VA=0069661D
c3_at 0x5601, 1, pop ebp ; VA=0069661E
c3_at 0x5602, 3, ret 0x10 ; VA=0069661F
    D7_linker_align 2
c3_at 0x5607, 1, push ebp ; VA=00696624
c3_at 0x5608, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00696625
c3_at 0x560a, 5, call near 0x705944 ; VA=00696627
c3_at 0x560f, 3, mov edx, dword [byte ebp + 8] ; VA=0069662C
c3_at 0x5612, 5, call near 0x706180 ; VA=0069662F
c3_at 0x5617, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00696634
c3_at 0x5619, 2, je short 0x696652 ; VA=00696636
c3_at 0x561b, 4, cmp byte [byte ebp + 0xc], strict byte 0 ; VA=00696638
c3_at 0x561f, 2, jne short 0x696648 ; VA=0069663C
c3_at 0x5621, 3, mov eax, dword [byte eax + 0x68] ; VA=0069663E
c3_at 0x5624, 5, call near 0x78a374 ; VA=00696641
c3_at 0x5629, 2, jmp short 0x696654 ; VA=00696646
c3_at 0x562b, 3, mov eax, dword [byte eax + 0x6c] ; VA=00696648
c3_at 0x562e, 5, call near 0x78a374 ; VA=0069664B
c3_at 0x5633, 2, jmp short 0x696654 ; VA=00696650
c3_at 0x5635, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00696652
c3_at 0x5637, 1, pop ebp ; VA=00696654
c3_at 0x5638, 3, ret 8 ; VA=00696655
c3_at 0x563b, 1, push ebp ; VA=00696658
c3_at 0x563c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00696659
c3_at 0x563e, 5, call near 0x705944 ; VA=0069665B
c3_at 0x5643, 3, mov edx, dword [byte ebp + 8] ; VA=00696660
c3_at 0x5646, 5, call near 0x706180 ; VA=00696663
c3_at 0x564b, 3, mov edx, dword [byte ebp + 0xc] ; VA=00696668
c3_at 0x564e, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069666B
c3_at 0x5650, 2, je short 0x696689 ; VA=0069666D
c3_at 0x5652, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=0069666F
c3_at 0x5656, 2, jne short 0x69667f ; VA=00696673
c3_at 0x5658, 3, mov eax, dword [byte eax + 0x68] ; VA=00696675
c3_at 0x565b, 5, call near 0x78a3c8 ; VA=00696678
c3_at 0x5660, 2, jmp short 0x69668b ; VA=0069667D
c3_at 0x5662, 3, mov eax, dword [byte eax + 0x6c] ; VA=0069667F
c3_at 0x5665, 5, call near 0x78a3c8 ; VA=00696682
c3_at 0x566a, 2, jmp short 0x69668b ; VA=00696687
c3_at 0x566c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00696689
c3_at 0x566e, 1, pop ebp ; VA=0069668B
c3_at 0x566f, 3, ret 0xc ; VA=0069668C
    D7_linker_align 1
c3_at 0x5673, 1, push ebp ; VA=00696690
c3_at 0x5674, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00696691
c3_at 0x5676, 1, push ebx ; VA=00696693
c3_at 0x5677, 1, push esi ; VA=00696694
c3_at 0x5678, 1, push edi ; VA=00696695
c3_at 0x5679, 5, call near 0x705944 ; VA=00696696
c3_at 0x567e, 3, mov edx, dword [byte ebp + 8] ; VA=0069669B
c3_at 0x5681, 5, call near 0x706180 ; VA=0069669E
c3_at 0x5686, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006966A3
c3_at 0x5688, 3, mov esi, dword [byte ebp + 0xc] ; VA=006966A5
c3_at 0x568b, 3, mov edi, dword [byte ebp + 0x10] ; VA=006966A8
c3_at 0x568e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006966AB
c3_at 0x5690, 2, je short 0x6966db ; VA=006966AD
c3_at 0x5692, 4, cmp byte [byte ebp + 0x14], strict byte 0 ; VA=006966AF
c3_at 0x5696, 2, jne short 0x6966c8 ; VA=006966B3
c3_at 0x5698, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=006966B5
c3_at 0x569a, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006966B7
c3_at 0x569c, 3, mov eax, dword [byte ebx + 0x68] ; VA=006966B9
c3_at 0x569f, 5, call near 0x78a3f4 ; VA=006966BC
c3_at 0x56a4, 5, call near 0x7b03c0 ; VA=006966C1
c3_at 0x56a9, 2, jmp short 0x6966dd ; VA=006966C6
c3_at 0x56ab, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=006966C8
c3_at 0x56ad, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006966CA
c3_at 0x56af, 3, mov eax, dword [byte ebx + 0x6c] ; VA=006966CC
c3_at 0x56b2, 5, call near 0x78a3f4 ; VA=006966CF
c3_at 0x56b7, 5, call near 0x7b03c0 ; VA=006966D4
c3_at 0x56bc, 2, jmp short 0x6966dd ; VA=006966D9
c3_at 0x56be, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006966DB
c3_at 0x56c0, 1, pop edi ; VA=006966DD
c3_at 0x56c1, 1, pop esi ; VA=006966DE
c3_at 0x56c2, 1, pop ebx ; VA=006966DF
c3_at 0x56c3, 1, pop ebp ; VA=006966E0
c3_at 0x56c4, 3, ret 0x10 ; VA=006966E1
c3_at 0x56c7, 1, push ebp ; VA=006966E4
c3_at 0x56c8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006966E5
c3_at 0x56ca, 1, push ebx ; VA=006966E7
c3_at 0x56cb, 1, push esi ; VA=006966E8
c3_at 0x56cc, 1, push edi ; VA=006966E9
c3_at 0x56cd, 5, call near 0x705944 ; VA=006966EA
c3_at 0x56d2, 3, mov edx, dword [byte ebp + 8] ; VA=006966EF
c3_at 0x56d5, 5, call near 0x706180 ; VA=006966F2
c3_at 0x56da, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006966F7
c3_at 0x56dc, 3, mov esi, dword [byte ebp + 0xc] ; VA=006966F9
c3_at 0x56df, 3, mov edi, dword [byte ebp + 0x10] ; VA=006966FC
c3_at 0x56e2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006966FF
c3_at 0x56e4, 2, je short 0x696733 ; VA=00696701
c3_at 0x56e6, 4, cmp byte [byte ebp + 0x14], strict byte 0 ; VA=00696703
c3_at 0x56ea, 2, jne short 0x69671f ; VA=00696707
c3_at 0x56ec, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00696709
c3_at 0x56ee, 3, mov eax, dword [byte ebx + 0x68] ; VA=0069670B
c3_at 0x56f1, 5, call near 0x78a03c ; VA=0069670E
c3_at 0x56f6, 3, mov eax, dword [byte eax + 8] ; VA=00696713
c3_at 0x56f9, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00696716
c3_at 0x56fb, 5, call near 0x89de54 ; VA=00696718
c3_at 0x5700, 2, jmp short 0x696733 ; VA=0069671D
c3_at 0x5702, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0069671F
c3_at 0x5704, 3, mov eax, dword [byte ebx + 0x6c] ; VA=00696721
c3_at 0x5707, 5, call near 0x78a03c ; VA=00696724
c3_at 0x570c, 3, mov eax, dword [byte eax + 8] ; VA=00696729
c3_at 0x570f, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=0069672C
c3_at 0x5711, 5, call near 0x89de54 ; VA=0069672E
c3_at 0x5716, 1, pop edi ; VA=00696733
c3_at 0x5717, 1, pop esi ; VA=00696734
c3_at 0x5718, 1, pop ebx ; VA=00696735
c3_at 0x5719, 1, pop ebp ; VA=00696736
c3_at 0x571a, 3, ret 0x10 ; VA=00696737
    D7_linker_align 2
c3_at 0x571f, 1, push ebp ; VA=0069673C
c3_at 0x5720, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069673D
c3_at 0x5722, 3, add esp, strict byte -0x28 ; VA=0069673F
c3_at 0x5725, 1, push ebx ; VA=00696742
c3_at 0x5726, 1, push esi ; VA=00696743
c3_at 0x5727, 1, push edi ; VA=00696744
c3_at 0x5728, 3, mov edi, dword [byte ebp + 0x18] ; VA=00696745
c3_at 0x572b, 5, call near 0x705944 ; VA=00696748
c3_at 0x5730, 3, mov edx, dword [byte ebp + 8] ; VA=0069674D
c3_at 0x5733, 5, call near 0x706180 ; VA=00696750
c3_at 0x5738, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00696755
c3_at 0x573a, 3, mov eax, dword [byte ebp + 0xc] ; VA=00696757
c3_at 0x573d, 3, mov dword [byte ebp - 4], eax ; VA=0069675A
c3_at 0x5740, 5, call near 0x705944 ; VA=0069675D
c3_at 0x5745, 3, mov edx, dword [byte ebp + 0x10] ; VA=00696762
c3_at 0x5748, 5, call near 0x706180 ; VA=00696765
c3_at 0x574d, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0069676A
c3_at 0x574f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069676C
c3_at 0x5751, 2, mov dword [edi], eax ; VA=0069676E
c3_at 0x5753, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00696770
c3_at 0x5756, 6, mov dword [eax], strict dword 0x3f800000 ; VA=00696773
c3_at 0x575c, 3, mov eax, dword [byte ebp + 0x20] ; VA=00696779
c3_at 0x575f, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0069677C
c3_at 0x5761, 2, mov dword [eax], edx ; VA=0069677E
c3_at 0x5763, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00696780
c3_at 0x5765, 6, je near 0x696851 ; VA=00696782
c3_at 0x576b, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00696788
c3_at 0x576d, 6, je near 0x696851 ; VA=0069678A
c3_at 0x5773, 3, mov edx, dword [byte ebp - 4] ; VA=00696790
c3_at 0x5776, 3, mov eax, dword [byte ebx + 0x68] ; VA=00696793
c3_at 0x5779, 5, call near 0x78a03c ; VA=00696796
c3_at 0x577e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069679B
c3_at 0x5780, 3, mov edx, dword [byte ebp + 0x14] ; VA=0069679D
c3_at 0x5783, 3, mov eax, dword [byte esi + 0x68] ; VA=006967A0
c3_at 0x5786, 5, call near 0x78a03c ; VA=006967A3
c3_at 0x578b, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006967A8
c3_at 0x578d, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006967AA
c3_at 0x578f, 6, je near 0x696851 ; VA=006967AC
c3_at 0x5795, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006967B2
c3_at 0x5797, 6, je near 0x696851 ; VA=006967B4
c3_at 0x579d, 3, lea edx, [byte ebp - 0x1c] ; VA=006967BA
c3_at 0x57a0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006967BD
c3_at 0x57a2, 5, call near 0x789cdc ; VA=006967BF
c3_at 0x57a7, 3, lea eax, [byte ebp - 0x1c] ; VA=006967C4
c3_at 0x57aa, 1, push eax ; VA=006967C7
c3_at 0x57ab, 3, lea edx, [byte ebp - 0x28] ; VA=006967C8
c3_at 0x57ae, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006967CB
c3_at 0x57b0, 5, call near 0x789cdc ; VA=006967CD
c3_at 0x57b5, 3, lea eax, [byte ebp - 0x28] ; VA=006967D2
c3_at 0x57b8, 3, lea ecx, [byte ebp - 0x10] ; VA=006967D5
c3_at 0x57bb, 1, pop edx ; VA=006967D8
c3_at 0x57bc, 5, call near 0x4a2504 ; VA=006967D9
c3_at 0x57c1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006967DE
c3_at 0x57c3, 3, mov dword [byte ebp - 0xc], eax ; VA=006967E0
c3_at 0x57c6, 3, lea eax, [byte ebp - 0x10] ; VA=006967E3
c3_at 0x57c9, 5, call near 0x4a31fc ; VA=006967E6
c3_at 0x57ce, 6, db 0xdb,0x2d,0x5c,0x68,0x69,0x00 ; VA=006967EB OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x57d4, 2, fcompp ; VA=006967F1
c3_at 0x57d6, 2, fnstsw ax ; VA=006967F3
c3_at 0x57d8, 1, sahf ; VA=006967F5
c3_at 0x57d9, 2, jae short 0x696802 ; VA=006967F6
c3_at 0x57db, 3, lea eax, [byte ebp - 0x10] ; VA=006967F8
c3_at 0x57de, 5, call near 0x4a328c ; VA=006967FB
c3_at 0x57e3, 2, jmp short 0x696818 ; VA=00696800
c3_at 0x57e5, 5, mov eax, dword [dword 0x8fc834] ; VA=00696802
c3_at 0x57ea, 2, mov edx, dword [eax] ; VA=00696807
c3_at 0x57ec, 3, mov dword [byte ebp - 0x10], edx ; VA=00696809
c3_at 0x57ef, 3, mov edx, dword [byte eax + 4] ; VA=0069680C
c3_at 0x57f2, 3, mov dword [byte ebp - 0xc], edx ; VA=0069680F
c3_at 0x57f5, 3, mov edx, dword [byte eax + 8] ; VA=00696812
c3_at 0x57f8, 3, mov dword [byte ebp - 8], edx ; VA=00696815
c3_at 0x57fb, 3, mov eax, dword [byte ebp - 0x10] ; VA=00696818
c3_at 0x57fe, 2, mov dword [edi], eax ; VA=0069681B
c3_at 0x5800, 3, mov eax, dword [byte ebp + 0x1c] ; VA=0069681D
c3_at 0x5803, 3, mov edx, dword [byte ebp - 8] ; VA=00696820
c3_at 0x5806, 2, mov dword [eax], edx ; VA=00696823
c3_at 0x5808, 2, mov eax, dword [edi] ; VA=00696825
c3_at 0x580a, 2, mov dword [edi], eax ; VA=00696827
c3_at 0x580c, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00696829
c3_at 0x580f, 2, mov eax, dword [eax] ; VA=0069682C
c3_at 0x5811, 3, mov edx, dword [byte ebp + 0x1c] ; VA=0069682E
c3_at 0x5814, 2, mov dword [edx], eax ; VA=00696831
c3_at 0x5816, 2, push dword [edi] ; VA=00696833
c3_at 0x5818, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00696835
c3_at 0x581b, 2, push dword [eax] ; VA=00696838
c3_at 0x581d, 5, call near 0x50dbf0 ; VA=0069683A
c3_at 0x5822, 3, add esp, strict byte -4 ; VA=0069683F
c3_at 0x5825, 3, fstp dword [esp] ; VA=00696842
c3_at 0x5828, 1, wait ; VA=00696845
c3_at 0x5829, 5, call near 0x4a6520 ; VA=00696846
c3_at 0x582e, 3, mov eax, dword [byte ebp + 0x20] ; VA=0069684B
c3_at 0x5831, 2, fstp dword [eax] ; VA=0069684E
c3_at 0x5833, 1, wait ; VA=00696850
c3_at 0x5834, 1, pop edi ; VA=00696851
c3_at 0x5835, 1, pop esi ; VA=00696852
c3_at 0x5836, 1, pop ebx ; VA=00696853
c3_at 0x5837, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00696854
c3_at 0x5839, 1, pop ebp ; VA=00696856
c3_at 0x583a, 3, ret 0x1c ; VA=00696857
    db 0x0, 0x0 ; trailer@0069685a.GetPlayerArmyDirectionToArmyByHandle
    db 0xb6, 0x69, 0x6c, 0xaf, 0x5, 0xbd, 0x37, 0x86, 0xeb, 0x3f ; literal@0069685c.GetPlayerArmyDirectionToArmyByHandle
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 0069673C before sub_00696868
c3_at 0x584b, 1, push ebp ; VA=00696868
c3_at 0x584c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00696869
c3_at 0x584e, 3, add esp, strict byte -0x3c ; VA=0069686B
c3_at 0x5851, 1, push ebx ; VA=0069686E
c3_at 0x5852, 1, push esi ; VA=0069686F
c3_at 0x5853, 1, push edi ; VA=00696870
c3_at 0x5854, 5, call near 0x705944 ; VA=00696871
c3_at 0x5859, 3, mov edx, dword [byte ebp + 8] ; VA=00696876
c3_at 0x585c, 5, call near 0x706180 ; VA=00696879
c3_at 0x5861, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069687E
c3_at 0x5863, 3, mov esi, dword [byte ebp + 0xc] ; VA=00696880
c3_at 0x5866, 5, call near 0x705944 ; VA=00696883
c3_at 0x586b, 3, mov edx, dword [byte ebp + 0x10] ; VA=00696888
c3_at 0x586e, 5, call near 0x7060d8 ; VA=0069688B
c3_at 0x5873, 3, mov dword [byte ebp - 8], eax ; VA=00696890
c3_at 0x5876, 3, mov eax, dword [byte ebp + 0x18] ; VA=00696893
c3_at 0x5879, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00696896
c3_at 0x587b, 2, mov dword [eax], edx ; VA=00696898
c3_at 0x587d, 3, mov eax, dword [byte ebp + 0x1c] ; VA=0069689A
c3_at 0x5880, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0069689D
c3_at 0x5882, 2, mov dword [eax], edx ; VA=0069689F
c3_at 0x5884, 3, mov eax, dword [byte ebp + 0x20] ; VA=006968A1
c3_at 0x5887, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006968A4
c3_at 0x5889, 2, mov dword [eax], edx ; VA=006968A6
c3_at 0x588b, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006968A8
c3_at 0x588d, 6, je near 0x6969c3 ; VA=006968AA
c3_at 0x5893, 4, cmp dword [byte ebp - 8], strict byte 0 ; VA=006968B0
c3_at 0x5897, 6, je near 0x6969c3 ; VA=006968B4
c3_at 0x589d, 4, cmp byte [byte ebp + 0x14], strict byte 0 ; VA=006968BA
c3_at 0x58a1, 2, jne short 0x6968ce ; VA=006968BE
c3_at 0x58a3, 3, mov eax, dword [byte ebx + 0x68] ; VA=006968C0
c3_at 0x58a6, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006968C3
c3_at 0x58a8, 5, call near 0x78a03c ; VA=006968C5
c3_at 0x58ad, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006968CA
c3_at 0x58af, 2, jmp short 0x6968da ; VA=006968CC
c3_at 0x58b1, 3, mov eax, dword [byte ebx + 0x6c] ; VA=006968CE
c3_at 0x58b4, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006968D1
c3_at 0x58b6, 5, call near 0x78a03c ; VA=006968D3
c3_at 0x58bb, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006968D8
c3_at 0x58bd, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006968DA
c3_at 0x58bf, 6, je near 0x6969c3 ; VA=006968DC
c3_at 0x58c5, 3, mov eax, dword [byte ebp - 8] ; VA=006968E2
c3_at 0x58c8, 5, call near 0x7b3c28 ; VA=006968E5
c3_at 0x58cd, 5, mov eax, dword [dword 0x8fc308] ; VA=006968EA
c3_at 0x58d2, 2, mov edx, dword [eax] ; VA=006968EF
c3_at 0x58d4, 3, mov dword [byte ebp - 0x14], edx ; VA=006968F1
c3_at 0x58d7, 3, mov edx, dword [byte eax + 4] ; VA=006968F4
c3_at 0x58da, 3, mov dword [byte ebp - 0x10], edx ; VA=006968F7
c3_at 0x58dd, 3, mov edx, dword [byte eax + 8] ; VA=006968FA
c3_at 0x58e0, 3, mov dword [byte ebp - 0xc], edx ; VA=006968FD
c3_at 0x58e3, 3, mov eax, dword [byte esi + 8] ; VA=00696900
c3_at 0x58e6, 3, mov edi, dword [byte eax + 0xc] ; VA=00696903
c3_at 0x58e9, 1, dec edi ; VA=00696906
c3_at 0x58ea, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=00696907
c3_at 0x58ec, 2, jl short 0x696942 ; VA=00696909
c3_at 0x58ee, 1, inc edi ; VA=0069690B
c3_at 0x58ef, 7, mov dword [byte ebp - 4], strict dword 0 ; VA=0069690C
c3_at 0x58f6, 3, mov edx, dword [byte ebp - 4] ; VA=00696913
c3_at 0x58f9, 3, mov eax, dword [byte esi + 8] ; VA=00696916
c3_at 0x58fc, 5, call near 0x89df30 ; VA=00696919
c3_at 0x5901, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069691E
c3_at 0x5903, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00696920
c3_at 0x5905, 5, call near 0x7b3c28 ; VA=00696922
c3_at 0x590a, 3, lea edx, [byte ebp - 0x38] ; VA=00696927
c3_at 0x590d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069692A
c3_at 0x590f, 5, call near 0x7b40c4 ; VA=0069692C
c3_at 0x5914, 3, lea edx, [byte ebp - 0x38] ; VA=00696931
c3_at 0x5917, 3, lea eax, [byte ebp - 0x14] ; VA=00696934
c3_at 0x591a, 5, call near 0x4a23f8 ; VA=00696937
c3_at 0x591f, 3, inc dword [byte ebp - 4] ; VA=0069693C
c3_at 0x5922, 1, dec edi ; VA=0069693F
c3_at 0x5923, 2, jne short 0x696913 ; VA=00696940
c3_at 0x5925, 3, mov eax, dword [byte esi + 8] ; VA=00696942
c3_at 0x5928, 3, mov eax, dword [byte eax + 0xc] ; VA=00696945
c3_at 0x592b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00696948
c3_at 0x592d, 2, jle short 0x696967 ; VA=0069694A
c3_at 0x592f, 3, mov dword [byte ebp - 0x3c], eax ; VA=0069694C
c3_at 0x5932, 3, fild dword [byte ebp - 0x3c] ; VA=0069694F
c3_at 0x5935, 6, fdivr dword [dword 0x6969cc] ; VA=00696952
c3_at 0x593b, 3, add esp, strict byte -4 ; VA=00696958
c3_at 0x593e, 3, fstp dword [esp] ; VA=0069695B
c3_at 0x5941, 1, wait ; VA=0069695E
c3_at 0x5942, 3, lea eax, [byte ebp - 0x14] ; VA=0069695F
c3_at 0x5945, 5, call near 0x4a35d4 ; VA=00696962
c3_at 0x594a, 3, mov eax, dword [byte ebp - 8] ; VA=00696967
c3_at 0x594d, 3, mov edx, dword [byte eax + 0x48] ; VA=0069696A
c3_at 0x5950, 3, mov dword [byte ebp - 0x20], edx ; VA=0069696D
c3_at 0x5953, 3, mov edx, dword [byte eax + 0x4c] ; VA=00696970
c3_at 0x5956, 3, mov dword [byte ebp - 0x1c], edx ; VA=00696973
c3_at 0x5959, 3, mov edx, dword [byte eax + 0x50] ; VA=00696976
c3_at 0x595c, 3, mov dword [byte ebp - 0x18], edx ; VA=00696979
c3_at 0x595f, 3, lea ecx, [byte ebp - 0x2c] ; VA=0069697C
c3_at 0x5962, 3, lea edx, [byte ebp - 0x14] ; VA=0069697F
c3_at 0x5965, 3, lea eax, [byte ebp - 0x20] ; VA=00696982
c3_at 0x5968, 5, call near 0x4a2504 ; VA=00696985
c3_at 0x596d, 3, lea eax, [byte ebp - 0x2c] ; VA=0069698A
c3_at 0x5970, 5, call near 0x4a328c ; VA=0069698D
c3_at 0x5975, 3, mov eax, dword [byte ebp + 0x18] ; VA=00696992
c3_at 0x5978, 3, mov edx, dword [byte ebp - 0x2c] ; VA=00696995
c3_at 0x597b, 2, mov dword [eax], edx ; VA=00696998
c3_at 0x597d, 3, mov eax, dword [byte ebp + 0x1c] ; VA=0069699A
c3_at 0x5980, 3, mov edx, dword [byte ebp - 0x24] ; VA=0069699D
c3_at 0x5983, 2, mov dword [eax], edx ; VA=006969A0
c3_at 0x5985, 3, mov eax, dword [byte ebp + 0x18] ; VA=006969A2
c3_at 0x5988, 2, push dword [eax] ; VA=006969A5
c3_at 0x598a, 3, mov eax, dword [byte ebp + 0x1c] ; VA=006969A7
c3_at 0x598d, 2, push dword [eax] ; VA=006969AA
c3_at 0x598f, 5, call near 0x50dbf0 ; VA=006969AC
c3_at 0x5994, 3, add esp, strict byte -4 ; VA=006969B1
c3_at 0x5997, 3, fstp dword [esp] ; VA=006969B4
c3_at 0x599a, 1, wait ; VA=006969B7
c3_at 0x599b, 5, call near 0x4a6520 ; VA=006969B8
c3_at 0x59a0, 3, mov eax, dword [byte ebp + 0x20] ; VA=006969BD
c3_at 0x59a3, 2, fstp dword [eax] ; VA=006969C0
c3_at 0x59a5, 1, wait ; VA=006969C2
c3_at 0x59a6, 1, pop edi ; VA=006969C3
c3_at 0x59a7, 1, pop esi ; VA=006969C4
c3_at 0x59a8, 1, pop ebx ; VA=006969C5
c3_at 0x59a9, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006969C6
c3_at 0x59ab, 1, pop ebp ; VA=006969C8
c3_at 0x59ac, 3, ret 0x1c ; VA=006969C9
    db 0x0, 0x0, 0x80, 0x3f ; literal@006969cc.sub_00696868
c3_at 0x59b3, 1, push ebp ; VA=006969D0
c3_at 0x59b4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006969D1
c3_at 0x59b6, 3, add esp, strict byte -0xc ; VA=006969D3
c3_at 0x59b9, 1, push ebx ; VA=006969D6
c3_at 0x59ba, 1, push esi ; VA=006969D7
c3_at 0x59bb, 3, mov esi, dword [byte ebp + 0x14] ; VA=006969D8
c3_at 0x59be, 5, call near 0x705944 ; VA=006969DB
c3_at 0x59c3, 3, mov edx, dword [byte ebp + 8] ; VA=006969E0
c3_at 0x59c6, 5, call near 0x706180 ; VA=006969E3
c3_at 0x59cb, 3, mov edx, dword [byte ebp + 0xc] ; VA=006969E8
c3_at 0x59ce, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006969EB
c3_at 0x59d0, 2, mov dword [esi], ecx ; VA=006969ED
c3_at 0x59d2, 3, mov ecx, dword [byte ebp + 0x18] ; VA=006969EF
c3_at 0x59d5, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006969F2
c3_at 0x59d7, 2, mov dword [ecx], ebx ; VA=006969F4
c3_at 0x59d9, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006969F6
c3_at 0x59db, 2, je short 0x696a31 ; VA=006969F8
c3_at 0x59dd, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=006969FA
c3_at 0x59e1, 2, jne short 0x696a0c ; VA=006969FE
c3_at 0x59e3, 3, mov eax, dword [byte eax + 0x68] ; VA=00696A00
c3_at 0x59e6, 5, call near 0x78a03c ; VA=00696A03
c3_at 0x59eb, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00696A08
c3_at 0x59ed, 2, jmp short 0x696a16 ; VA=00696A0A
c3_at 0x59ef, 3, mov eax, dword [byte eax + 0x6c] ; VA=00696A0C
c3_at 0x59f2, 5, call near 0x78a03c ; VA=00696A0F
c3_at 0x59f7, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00696A14
c3_at 0x59f9, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00696A16
c3_at 0x59fb, 2, je short 0x696a31 ; VA=00696A18
c3_at 0x59fd, 3, lea edx, [byte ebp - 0xc] ; VA=00696A1A
c3_at 0x5a00, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00696A1D
c3_at 0x5a02, 5, call near 0x789cdc ; VA=00696A1F
c3_at 0x5a07, 3, mov eax, dword [byte ebp - 0xc] ; VA=00696A24
c3_at 0x5a0a, 2, mov dword [esi], eax ; VA=00696A27
c3_at 0x5a0c, 3, mov eax, dword [byte ebp + 0x18] ; VA=00696A29
c3_at 0x5a0f, 3, mov edx, dword [byte ebp - 4] ; VA=00696A2C
c3_at 0x5a12, 2, mov dword [eax], edx ; VA=00696A2F
c3_at 0x5a14, 1, pop esi ; VA=00696A31
c3_at 0x5a15, 1, pop ebx ; VA=00696A32
c3_at 0x5a16, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00696A33
c3_at 0x5a18, 1, pop ebp ; VA=00696A35
c3_at 0x5a19, 3, ret 0x14 ; VA=00696A36
    D7_linker_align 3
c3_at 0x5a1f, 1, push ebp ; VA=00696A3C
c3_at 0x5a20, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00696A3D
c3_at 0x5a22, 3, add esp, strict byte -0x10 ; VA=00696A3F
c3_at 0x5a25, 1, push ebx ; VA=00696A42
c3_at 0x5a26, 5, call near 0x705944 ; VA=00696A43
c3_at 0x5a2b, 3, mov edx, dword [byte ebp + 8] ; VA=00696A48
c3_at 0x5a2e, 5, call near 0x706180 ; VA=00696A4B
c3_at 0x5a33, 3, mov edx, dword [byte ebp + 0xc] ; VA=00696A50
c3_at 0x5a36, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00696A53
c3_at 0x5a38, 2, je short 0x696a9a ; VA=00696A55
c3_at 0x5a3a, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=00696A57
c3_at 0x5a3e, 2, jne short 0x696a69 ; VA=00696A5B
c3_at 0x5a40, 3, mov eax, dword [byte eax + 0x68] ; VA=00696A5D
c3_at 0x5a43, 5, call near 0x78a03c ; VA=00696A60
c3_at 0x5a48, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00696A65
c3_at 0x5a4a, 2, jmp short 0x696a73 ; VA=00696A67
c3_at 0x5a4c, 3, mov eax, dword [byte eax + 0x6c] ; VA=00696A69
c3_at 0x5a4f, 5, call near 0x78a03c ; VA=00696A6C
c3_at 0x5a54, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00696A71
c3_at 0x5a56, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00696A73
c3_at 0x5a58, 2, je short 0x696a93 ; VA=00696A75
c3_at 0x5a5a, 3, lea ecx, [byte ebp - 0x10] ; VA=00696A77
c3_at 0x5a5d, 3, lea edx, [byte ebx + 0x18] ; VA=00696A7A
c3_at 0x5a60, 3, lea eax, [byte ebx + 0xc] ; VA=00696A7D
c3_at 0x5a63, 5, call near 0x4a2504 ; VA=00696A80
c3_at 0x5a68, 3, lea eax, [byte ebp - 0x10] ; VA=00696A85
c3_at 0x5a6b, 5, call near 0x4a31fc ; VA=00696A88
c3_at 0x5a70, 3, fstp dword [byte ebp - 4] ; VA=00696A8D
c3_at 0x5a73, 1, wait ; VA=00696A90
c3_at 0x5a74, 2, jmp short 0x696a9f ; VA=00696A91
c3_at 0x5a76, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00696A93
c3_at 0x5a78, 3, mov dword [byte ebp - 4], eax ; VA=00696A95
c3_at 0x5a7b, 2, jmp short 0x696a9f ; VA=00696A98
c3_at 0x5a7d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00696A9A
c3_at 0x5a7f, 3, mov dword [byte ebp - 4], eax ; VA=00696A9C
c3_at 0x5a82, 3, fld dword [byte ebp - 4] ; VA=00696A9F
c3_at 0x5a85, 1, pop ebx ; VA=00696AA2
c3_at 0x5a86, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00696AA3
c3_at 0x5a88, 1, pop ebp ; VA=00696AA5
c3_at 0x5a89, 3, ret 0xc ; VA=00696AA6
    D7_linker_align 3
c3_at 0x5a8f, 1, push ebp ; VA=00696AAC
c3_at 0x5a90, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00696AAD
c3_at 0x5a92, 3, add esp, strict byte -0x10 ; VA=00696AAF
c3_at 0x5a95, 1, push ebx ; VA=00696AB2
c3_at 0x5a96, 5, call near 0x705944 ; VA=00696AB3
c3_at 0x5a9b, 3, mov edx, dword [byte ebp + 8] ; VA=00696AB8
c3_at 0x5a9e, 5, call near 0x706180 ; VA=00696ABB
c3_at 0x5aa3, 3, mov edx, dword [byte ebp + 0xc] ; VA=00696AC0
c3_at 0x5aa6, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00696AC3
c3_at 0x5aa8, 2, je short 0x696b0a ; VA=00696AC5
c3_at 0x5aaa, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=00696AC7
c3_at 0x5aae, 2, jne short 0x696ad9 ; VA=00696ACB
c3_at 0x5ab0, 3, mov eax, dword [byte eax + 0x68] ; VA=00696ACD
c3_at 0x5ab3, 5, call near 0x78a03c ; VA=00696AD0
c3_at 0x5ab8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00696AD5
c3_at 0x5aba, 2, jmp short 0x696ae3 ; VA=00696AD7
c3_at 0x5abc, 3, mov eax, dword [byte eax + 0x6c] ; VA=00696AD9
c3_at 0x5abf, 5, call near 0x78a03c ; VA=00696ADC
c3_at 0x5ac4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00696AE1
c3_at 0x5ac6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00696AE3
c3_at 0x5ac8, 2, je short 0x696b03 ; VA=00696AE5
c3_at 0x5aca, 3, lea ecx, [byte ebp - 0x10] ; VA=00696AE7
c3_at 0x5acd, 3, lea edx, [byte ebx + 0x24] ; VA=00696AEA
c3_at 0x5ad0, 3, lea eax, [byte ebx + 0x18] ; VA=00696AED
c3_at 0x5ad3, 5, call near 0x4a2504 ; VA=00696AF0
c3_at 0x5ad8, 3, lea eax, [byte ebp - 0x10] ; VA=00696AF5
c3_at 0x5adb, 5, call near 0x4a31fc ; VA=00696AF8
c3_at 0x5ae0, 3, fstp dword [byte ebp - 4] ; VA=00696AFD
c3_at 0x5ae3, 1, wait ; VA=00696B00
c3_at 0x5ae4, 2, jmp short 0x696b0f ; VA=00696B01
c3_at 0x5ae6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00696B03
c3_at 0x5ae8, 3, mov dword [byte ebp - 4], eax ; VA=00696B05
c3_at 0x5aeb, 2, jmp short 0x696b0f ; VA=00696B08
c3_at 0x5aed, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00696B0A
c3_at 0x5aef, 3, mov dword [byte ebp - 4], eax ; VA=00696B0C
c3_at 0x5af2, 3, fld dword [byte ebp - 4] ; VA=00696B0F
c3_at 0x5af5, 1, pop ebx ; VA=00696B12
c3_at 0x5af6, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00696B13
c3_at 0x5af8, 1, pop ebp ; VA=00696B15
c3_at 0x5af9, 3, ret 0xc ; VA=00696B16
    D7_linker_align 3
c3_at 0x5aff, 1, push ebp ; VA=00696B1C
c3_at 0x5b00, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00696B1D
c3_at 0x5b02, 1, push ebx ; VA=00696B1F
c3_at 0x5b03, 1, push esi ; VA=00696B20
c3_at 0x5b04, 3, mov esi, dword [byte ebp + 0x18] ; VA=00696B21
c3_at 0x5b07, 3, mov ebx, dword [byte ebp + 0x14] ; VA=00696B24
c3_at 0x5b0a, 5, call near 0x705944 ; VA=00696B27
c3_at 0x5b0f, 3, mov edx, dword [byte ebp + 8] ; VA=00696B2C
c3_at 0x5b12, 5, call near 0x706180 ; VA=00696B2F
c3_at 0x5b17, 3, mov edx, dword [byte ebp + 0xc] ; VA=00696B34
c3_at 0x5b1a, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=00696B37
c3_at 0x5b1c, 2, mov dword [ebx], ecx ; VA=00696B39
c3_at 0x5b1e, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=00696B3B
c3_at 0x5b20, 2, mov dword [esi], ecx ; VA=00696B3D
c3_at 0x5b22, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00696B3F
c3_at 0x5b24, 2, je short 0x696b69 ; VA=00696B41
c3_at 0x5b26, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=00696B43
c3_at 0x5b2a, 2, jne short 0x696b53 ; VA=00696B47
c3_at 0x5b2c, 3, mov eax, dword [byte eax + 0x68] ; VA=00696B49
c3_at 0x5b2f, 5, call near 0x78a03c ; VA=00696B4C
c3_at 0x5b34, 2, jmp short 0x696b5b ; VA=00696B51
c3_at 0x5b36, 3, mov eax, dword [byte eax + 0x6c] ; VA=00696B53
c3_at 0x5b39, 5, call near 0x78a03c ; VA=00696B56
c3_at 0x5b3e, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00696B5B
c3_at 0x5b40, 2, je short 0x696b69 ; VA=00696B5D
c3_at 0x5b42, 3, mov edx, dword [byte eax + 0x6c] ; VA=00696B5F
c3_at 0x5b45, 2, mov dword [ebx], edx ; VA=00696B62
c3_at 0x5b47, 3, mov eax, dword [byte eax + 0x74] ; VA=00696B64
c3_at 0x5b4a, 2, mov dword [esi], eax ; VA=00696B67
c3_at 0x5b4c, 1, pop esi ; VA=00696B69
c3_at 0x5b4d, 1, pop ebx ; VA=00696B6A
c3_at 0x5b4e, 1, pop ebp ; VA=00696B6B
c3_at 0x5b4f, 3, ret 0x14 ; VA=00696B6C
    D7_linker_align 1
c3_at 0x5b53, 1, push ebp ; VA=00696B70
c3_at 0x5b54, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00696B71
c3_at 0x5b56, 2, push strict byte 0 ; VA=00696B73
c3_at 0x5b58, 1, push ebx ; VA=00696B75
c3_at 0x5b59, 1, push esi ; VA=00696B76
c3_at 0x5b5a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00696B77
c3_at 0x5b5c, 1, push ebp ; VA=00696B79
c3_at 0x5b5d, 5, push strict dword 0x696bfb ; VA=00696B7A
c3_at 0x5b62, 3, push dword fs:[eax] ; VA=00696B7F
c3_at 0x5b65, 3, mov dword fs:[eax], esp ; VA=00696B82
c3_at 0x5b68, 5, call near 0x705944 ; VA=00696B85
c3_at 0x5b6d, 3, mov edx, dword [byte ebp + 0xc] ; VA=00696B8A
c3_at 0x5b70, 5, call near 0x706180 ; VA=00696B8D
c3_at 0x5b75, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00696B92
c3_at 0x5b77, 3, mov eax, dword [byte ebp + 0x10] ; VA=00696B94
c3_at 0x5b7a, 4, cmp byte [byte ebp + 0x14], strict byte 0 ; VA=00696B97
c3_at 0x5b7e, 2, jne short 0x696bab ; VA=00696B9B
c3_at 0x5b80, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00696B9D
c3_at 0x5b82, 3, mov eax, dword [byte ebx + 0x68] ; VA=00696B9F
c3_at 0x5b85, 5, call near 0x78a03c ; VA=00696BA2
c3_at 0x5b8a, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00696BA7
c3_at 0x5b8c, 2, jmp short 0x696bb7 ; VA=00696BA9
c3_at 0x5b8e, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00696BAB
c3_at 0x5b90, 3, mov eax, dword [byte ebx + 0x6c] ; VA=00696BAD
c3_at 0x5b93, 5, call near 0x78a03c ; VA=00696BB0
c3_at 0x5b98, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00696BB5
c3_at 0x5b9a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00696BB7
c3_at 0x5b9c, 2, je short 0x696bdd ; VA=00696BB9
c3_at 0x5b9e, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00696BBB
c3_at 0x5ba0, 2, je short 0x696bdd ; VA=00696BBD
c3_at 0x5ba2, 3, lea eax, [byte ebp - 4] ; VA=00696BBF
c3_at 0x5ba5, 3, mov edx, dword [byte ebp + 0x18] ; VA=00696BC2
c3_at 0x5ba8, 5, call near 0x405498 ; VA=00696BC5
c3_at 0x5bad, 3, mov ecx, dword [byte ebp + 8] ; VA=00696BCA
c3_at 0x5bb0, 3, mov edx, dword [byte ebp - 4] ; VA=00696BCD
c3_at 0x5bb3, 6, mov eax, dword [dword esi + 0x9c] ; VA=00696BD0
c3_at 0x5bb9, 5, call near 0x8653e4 ; VA=00696BD6
c3_at 0x5bbe, 2, jmp short 0x696be5 ; VA=00696BDB
c3_at 0x5bc0, 3, mov eax, dword [byte ebp + 8] ; VA=00696BDD
c3_at 0x5bc3, 5, call near 0x405400 ; VA=00696BE0
c3_at 0x5bc8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00696BE5
c3_at 0x5bca, 1, pop edx ; VA=00696BE7
c3_at 0x5bcb, 1, pop ecx ; VA=00696BE8
c3_at 0x5bcc, 1, pop ecx ; VA=00696BE9
c3_at 0x5bcd, 3, mov dword fs:[eax], edx ; VA=00696BEA
c3_at 0x5bd0, 5, push strict dword 0x696c02 ; VA=00696BED
c3_at 0x5bd5, 3, lea eax, [byte ebp - 4] ; VA=00696BF2
c3_at 0x5bd8, 5, call near 0x405400 ; VA=00696BF5
c3_at 0x5bdd, 1, ret ; VA=00696BFA
c3_at 0x5bde, 5, jmp near 0x404d1c ; VA=00696BFB
c3_at 0x5be3, 2, jmp short 0x696bf2 ; VA=00696C00
c3_at 0x5be5, 1, pop esi ; VA=00696C02
c3_at 0x5be6, 1, pop ebx ; VA=00696C03
c3_at 0x5be7, 1, pop ecx ; VA=00696C04
c3_at 0x5be8, 1, pop ebp ; VA=00696C05
c3_at 0x5be9, 3, ret 0x14 ; VA=00696C06
    D7_linker_align 3
c3_at 0x5bef, 1, push ebp ; VA=00696C0C
c3_at 0x5bf0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00696C0D
c3_at 0x5bf2, 2, push strict byte 0 ; VA=00696C0F
c3_at 0x5bf4, 2, push strict byte 0 ; VA=00696C11
c3_at 0x5bf6, 1, push ebx ; VA=00696C13
c3_at 0x5bf7, 1, push esi ; VA=00696C14
c3_at 0x5bf8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00696C15
c3_at 0x5bfa, 1, push ebp ; VA=00696C17
c3_at 0x5bfb, 5, push strict dword 0x696c9f ; VA=00696C18
c3_at 0x5c00, 3, push dword fs:[eax] ; VA=00696C1D
c3_at 0x5c03, 3, mov dword fs:[eax], esp ; VA=00696C20
c3_at 0x5c06, 5, call near 0x705944 ; VA=00696C23
c3_at 0x5c0b, 3, mov edx, dword [byte ebp + 8] ; VA=00696C28
c3_at 0x5c0e, 5, call near 0x706180 ; VA=00696C2B
c3_at 0x5c13, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00696C30
c3_at 0x5c15, 3, mov eax, dword [byte ebp + 0xc] ; VA=00696C32
c3_at 0x5c18, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=00696C35
c3_at 0x5c1c, 2, jne short 0x696c49 ; VA=00696C39
c3_at 0x5c1e, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00696C3B
c3_at 0x5c20, 3, mov eax, dword [byte ebx + 0x68] ; VA=00696C3D
c3_at 0x5c23, 5, call near 0x78a03c ; VA=00696C40
c3_at 0x5c28, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00696C45
c3_at 0x5c2a, 2, jmp short 0x696c55 ; VA=00696C47
c3_at 0x5c2c, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00696C49
c3_at 0x5c2e, 3, mov eax, dword [byte ebx + 0x6c] ; VA=00696C4B
c3_at 0x5c31, 5, call near 0x78a03c ; VA=00696C4E
c3_at 0x5c36, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00696C53
c3_at 0x5c38, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00696C55
c3_at 0x5c3a, 2, je short 0x696c84 ; VA=00696C57
c3_at 0x5c3c, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00696C59
c3_at 0x5c3e, 2, je short 0x696c84 ; VA=00696C5B
c3_at 0x5c40, 3, lea eax, [byte ebp - 4] ; VA=00696C5D
c3_at 0x5c43, 3, mov edx, dword [byte ebp + 0x14] ; VA=00696C60
c3_at 0x5c46, 5, call near 0x405498 ; VA=00696C63
c3_at 0x5c4b, 3, lea eax, [byte ebp - 8] ; VA=00696C68
c3_at 0x5c4e, 3, mov edx, dword [byte ebp + 0x18] ; VA=00696C6B
c3_at 0x5c51, 5, call near 0x405498 ; VA=00696C6E
c3_at 0x5c56, 3, mov ecx, dword [byte ebp - 8] ; VA=00696C73
c3_at 0x5c59, 3, mov edx, dword [byte ebp - 4] ; VA=00696C76
c3_at 0x5c5c, 6, mov eax, dword [dword esi + 0x9c] ; VA=00696C79
c3_at 0x5c62, 5, call near 0x865458 ; VA=00696C7F
c3_at 0x5c67, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00696C84
c3_at 0x5c69, 1, pop edx ; VA=00696C86
c3_at 0x5c6a, 1, pop ecx ; VA=00696C87
c3_at 0x5c6b, 1, pop ecx ; VA=00696C88
c3_at 0x5c6c, 3, mov dword fs:[eax], edx ; VA=00696C89
c3_at 0x5c6f, 5, push strict dword 0x696ca6 ; VA=00696C8C
c3_at 0x5c74, 3, lea eax, [byte ebp - 8] ; VA=00696C91
c3_at 0x5c77, 5, mov edx, strict dword 2 ; VA=00696C94
c3_at 0x5c7c, 5, call near 0x405424 ; VA=00696C99
c3_at 0x5c81, 1, ret ; VA=00696C9E
c3_at 0x5c82, 5, jmp near 0x404d1c ; VA=00696C9F
c3_at 0x5c87, 2, jmp short 0x696c91 ; VA=00696CA4
c3_at 0x5c89, 1, pop esi ; VA=00696CA6
c3_at 0x5c8a, 1, pop ebx ; VA=00696CA7
c3_at 0x5c8b, 1, pop ecx ; VA=00696CA8
c3_at 0x5c8c, 1, pop ecx ; VA=00696CA9
c3_at 0x5c8d, 1, pop ebp ; VA=00696CAA
c3_at 0x5c8e, 3, ret 0x14 ; VA=00696CAB
    D7_linker_align 2
c3_at 0x5c93, 1, push ebp ; VA=00696CB0
c3_at 0x5c94, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00696CB1
c3_at 0x5c96, 2, push strict byte 0 ; VA=00696CB3
c3_at 0x5c98, 2, push strict byte 0 ; VA=00696CB5
c3_at 0x5c9a, 1, push ebx ; VA=00696CB7
c3_at 0x5c9b, 1, push esi ; VA=00696CB8
c3_at 0x5c9c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00696CB9
c3_at 0x5c9e, 1, push ebp ; VA=00696CBB
c3_at 0x5c9f, 5, push strict dword 0x696d48 ; VA=00696CBC
c3_at 0x5ca4, 3, push dword fs:[eax] ; VA=00696CC1
c3_at 0x5ca7, 3, mov dword fs:[eax], esp ; VA=00696CC4
c3_at 0x5caa, 5, call near 0x705944 ; VA=00696CC7
c3_at 0x5caf, 3, mov edx, dword [byte ebp + 8] ; VA=00696CCC
c3_at 0x5cb2, 5, call near 0x706180 ; VA=00696CCF
c3_at 0x5cb7, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00696CD4
c3_at 0x5cb9, 3, mov eax, dword [byte ebp + 0xc] ; VA=00696CD6
c3_at 0x5cbc, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=00696CD9
c3_at 0x5cc0, 2, jne short 0x696ced ; VA=00696CDD
c3_at 0x5cc2, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00696CDF
c3_at 0x5cc4, 3, mov eax, dword [byte ebx + 0x68] ; VA=00696CE1
c3_at 0x5cc7, 5, call near 0x78a03c ; VA=00696CE4
c3_at 0x5ccc, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00696CE9
c3_at 0x5cce, 2, jmp short 0x696cf9 ; VA=00696CEB
c3_at 0x5cd0, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00696CED
c3_at 0x5cd2, 3, mov eax, dword [byte ebx + 0x6c] ; VA=00696CEF
c3_at 0x5cd5, 5, call near 0x78a03c ; VA=00696CF2
c3_at 0x5cda, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00696CF7
c3_at 0x5cdc, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00696CF9
c3_at 0x5cde, 2, je short 0x696d2b ; VA=00696CFB
c3_at 0x5ce0, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00696CFD
c3_at 0x5ce2, 2, je short 0x696d2b ; VA=00696CFF
c3_at 0x5ce4, 3, lea eax, [byte ebp - 4] ; VA=00696D01
c3_at 0x5ce7, 3, mov edx, dword [byte ebp + 0x14] ; VA=00696D04
c3_at 0x5cea, 5, call near 0x405498 ; VA=00696D07
c3_at 0x5cef, 3, lea ecx, [byte ebp - 8] ; VA=00696D0C
c3_at 0x5cf2, 3, mov edx, dword [byte ebp - 4] ; VA=00696D0F
c3_at 0x5cf5, 6, mov eax, dword [dword esi + 0x9c] ; VA=00696D12
c3_at 0x5cfb, 5, call near 0x8653e4 ; VA=00696D18
c3_at 0x5d00, 3, mov eax, dword [byte ebp - 8] ; VA=00696D1D
c3_at 0x5d03, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00696D20
c3_at 0x5d05, 5, call near 0x40c9b4 ; VA=00696D22
c3_at 0x5d0a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00696D27
c3_at 0x5d0c, 2, jmp short 0x696d2d ; VA=00696D29
c3_at 0x5d0e, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00696D2B
c3_at 0x5d10, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00696D2D
c3_at 0x5d12, 1, pop edx ; VA=00696D2F
c3_at 0x5d13, 1, pop ecx ; VA=00696D30
c3_at 0x5d14, 1, pop ecx ; VA=00696D31
c3_at 0x5d15, 3, mov dword fs:[eax], edx ; VA=00696D32
c3_at 0x5d18, 5, push strict dword 0x696d4f ; VA=00696D35
c3_at 0x5d1d, 3, lea eax, [byte ebp - 8] ; VA=00696D3A
c3_at 0x5d20, 5, mov edx, strict dword 2 ; VA=00696D3D
c3_at 0x5d25, 5, call near 0x405424 ; VA=00696D42
c3_at 0x5d2a, 1, ret ; VA=00696D47
opaque 0x5d2b, 0x296148, 0x11
    D7_linker_align 3
c3_at 0x5d3f, 1, push ebp ; VA=00696D5C
c3_at 0x5d40, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00696D5D
c3_at 0x5d42, 2, push strict byte 0 ; VA=00696D5F
c3_at 0x5d44, 2, push strict byte 0 ; VA=00696D61
c3_at 0x5d46, 1, push ebx ; VA=00696D63
c3_at 0x5d47, 1, push esi ; VA=00696D64
c3_at 0x5d48, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00696D65
c3_at 0x5d4a, 1, push ebp ; VA=00696D67
c3_at 0x5d4b, 5, push strict dword 0x696df1 ; VA=00696D68
c3_at 0x5d50, 3, push dword fs:[eax] ; VA=00696D6D
c3_at 0x5d53, 3, mov dword fs:[eax], esp ; VA=00696D70
c3_at 0x5d56, 5, call near 0x705944 ; VA=00696D73
c3_at 0x5d5b, 3, mov edx, dword [byte ebp + 8] ; VA=00696D78
c3_at 0x5d5e, 5, call near 0x706180 ; VA=00696D7B
c3_at 0x5d63, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00696D80
c3_at 0x5d65, 3, mov eax, dword [byte ebp + 0xc] ; VA=00696D82
c3_at 0x5d68, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=00696D85
c3_at 0x5d6c, 2, jne short 0x696d99 ; VA=00696D89
c3_at 0x5d6e, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00696D8B
c3_at 0x5d70, 3, mov eax, dword [byte ebx + 0x68] ; VA=00696D8D
c3_at 0x5d73, 5, call near 0x78a03c ; VA=00696D90
c3_at 0x5d78, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00696D95
c3_at 0x5d7a, 2, jmp short 0x696da5 ; VA=00696D97
c3_at 0x5d7c, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00696D99
c3_at 0x5d7e, 3, mov eax, dword [byte ebx + 0x6c] ; VA=00696D9B
c3_at 0x5d81, 5, call near 0x78a03c ; VA=00696D9E
c3_at 0x5d86, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00696DA3
c3_at 0x5d88, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00696DA5
c3_at 0x5d8a, 2, je short 0x696dd6 ; VA=00696DA7
c3_at 0x5d8c, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00696DA9
c3_at 0x5d8e, 2, je short 0x696dd6 ; VA=00696DAB
c3_at 0x5d90, 3, lea eax, [byte ebp - 4] ; VA=00696DAD
c3_at 0x5d93, 3, mov edx, dword [byte ebp + 0x14] ; VA=00696DB0
c3_at 0x5d96, 5, call near 0x405498 ; VA=00696DB3
c3_at 0x5d9b, 3, mov ebx, dword [byte ebp + 0x18] ; VA=00696DB8
c3_at 0x5d9e, 3, lea edx, [byte ebp - 8] ; VA=00696DBB
c3_at 0x5da1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00696DBE
c3_at 0x5da3, 5, call near 0x40c758 ; VA=00696DC0
c3_at 0x5da8, 3, mov ecx, dword [byte ebp - 8] ; VA=00696DC5
c3_at 0x5dab, 3, mov edx, dword [byte ebp - 4] ; VA=00696DC8
c3_at 0x5dae, 6, mov eax, dword [dword esi + 0x9c] ; VA=00696DCB
c3_at 0x5db4, 5, call near 0x865458 ; VA=00696DD1
c3_at 0x5db9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00696DD6
c3_at 0x5dbb, 1, pop edx ; VA=00696DD8
c3_at 0x5dbc, 1, pop ecx ; VA=00696DD9
c3_at 0x5dbd, 1, pop ecx ; VA=00696DDA
c3_at 0x5dbe, 3, mov dword fs:[eax], edx ; VA=00696DDB
c3_at 0x5dc1, 5, push strict dword 0x696df8 ; VA=00696DDE
c3_at 0x5dc6, 3, lea eax, [byte ebp - 8] ; VA=00696DE3
c3_at 0x5dc9, 5, mov edx, strict dword 2 ; VA=00696DE6
c3_at 0x5dce, 5, call near 0x405424 ; VA=00696DEB
c3_at 0x5dd3, 1, ret ; VA=00696DF0
c3_at 0x5dd4, 5, jmp near 0x404d1c ; VA=00696DF1
c3_at 0x5dd9, 2, jmp short 0x696de3 ; VA=00696DF6
c3_at 0x5ddb, 1, pop esi ; VA=00696DF8
c3_at 0x5ddc, 1, pop ebx ; VA=00696DF9
c3_at 0x5ddd, 1, pop ecx ; VA=00696DFA
c3_at 0x5dde, 1, pop ecx ; VA=00696DFB
c3_at 0x5ddf, 1, pop ebp ; VA=00696DFC
c3_at 0x5de0, 3, ret 0x14 ; VA=00696DFD
c3_at 0x5de3, 1, push ebp ; VA=00696E00
c3_at 0x5de4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00696E01
c3_at 0x5de6, 2, push strict byte 0 ; VA=00696E03
c3_at 0x5de8, 2, push strict byte 0 ; VA=00696E05
c3_at 0x5dea, 2, push strict byte 0 ; VA=00696E07
c3_at 0x5dec, 1, push ebx ; VA=00696E09
c3_at 0x5ded, 1, push esi ; VA=00696E0A
c3_at 0x5dee, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00696E0B
c3_at 0x5df0, 1, push ebp ; VA=00696E0D
c3_at 0x5df1, 5, push strict dword 0x696ea3 ; VA=00696E0E
c3_at 0x5df6, 3, push dword fs:[eax] ; VA=00696E13
c3_at 0x5df9, 3, mov dword fs:[eax], esp ; VA=00696E16
c3_at 0x5dfc, 5, call near 0x705944 ; VA=00696E19
c3_at 0x5e01, 3, mov edx, dword [byte ebp + 8] ; VA=00696E1E
c3_at 0x5e04, 5, call near 0x706180 ; VA=00696E21
c3_at 0x5e09, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00696E26
c3_at 0x5e0b, 3, mov eax, dword [byte ebp + 0xc] ; VA=00696E28
c3_at 0x5e0e, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=00696E2B
c3_at 0x5e12, 2, jne short 0x696e3f ; VA=00696E2F
c3_at 0x5e14, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00696E31
c3_at 0x5e16, 3, mov eax, dword [byte ebx + 0x68] ; VA=00696E33
c3_at 0x5e19, 5, call near 0x78a03c ; VA=00696E36
c3_at 0x5e1e, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00696E3B
c3_at 0x5e20, 2, jmp short 0x696e4b ; VA=00696E3D
c3_at 0x5e22, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00696E3F
c3_at 0x5e24, 3, mov eax, dword [byte ebx + 0x6c] ; VA=00696E41
c3_at 0x5e27, 5, call near 0x78a03c ; VA=00696E44
c3_at 0x5e2c, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00696E49
c3_at 0x5e2e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00696E4B
c3_at 0x5e30, 2, je short 0x696e83 ; VA=00696E4D
c3_at 0x5e32, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00696E4F
c3_at 0x5e34, 2, je short 0x696e83 ; VA=00696E51
c3_at 0x5e36, 3, lea eax, [byte ebp - 8] ; VA=00696E53
c3_at 0x5e39, 3, mov edx, dword [byte ebp + 0x14] ; VA=00696E56
c3_at 0x5e3c, 5, call near 0x405498 ; VA=00696E59
c3_at 0x5e41, 2, push strict byte 0 ; VA=00696E5E
c3_at 0x5e43, 2, push strict byte 0 ; VA=00696E60
c3_at 0x5e45, 2, push strict byte 0 ; VA=00696E62
c3_at 0x5e47, 3, lea ecx, [byte ebp - 0xc] ; VA=00696E64
c3_at 0x5e4a, 3, mov edx, dword [byte ebp - 8] ; VA=00696E67
c3_at 0x5e4d, 6, mov eax, dword [dword esi + 0x9c] ; VA=00696E6A
c3_at 0x5e53, 5, call near 0x8653e4 ; VA=00696E70
c3_at 0x5e58, 3, mov eax, dword [byte ebp - 0xc] ; VA=00696E75
c3_at 0x5e5b, 5, call near 0x89a5d4 ; VA=00696E78
c3_at 0x5e60, 3, fstp dword [byte ebp - 4] ; VA=00696E7D
c3_at 0x5e63, 1, wait ; VA=00696E80
c3_at 0x5e64, 2, jmp short 0x696e88 ; VA=00696E81
c3_at 0x5e66, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00696E83
c3_at 0x5e68, 3, mov dword [byte ebp - 4], eax ; VA=00696E85
c3_at 0x5e6b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00696E88
c3_at 0x5e6d, 1, pop edx ; VA=00696E8A
c3_at 0x5e6e, 1, pop ecx ; VA=00696E8B
c3_at 0x5e6f, 1, pop ecx ; VA=00696E8C
c3_at 0x5e70, 3, mov dword fs:[eax], edx ; VA=00696E8D
c3_at 0x5e73, 5, push strict dword 0x696eaa ; VA=00696E90
c3_at 0x5e78, 3, lea eax, [byte ebp - 0xc] ; VA=00696E95
c3_at 0x5e7b, 5, mov edx, strict dword 2 ; VA=00696E98
c3_at 0x5e80, 5, call near 0x405424 ; VA=00696E9D
c3_at 0x5e85, 1, ret ; VA=00696EA2
opaque 0x5e86, 0x2962a3, 0x12
    D7_linker_align 3
c3_at 0x5e9b, 1, push ebp ; VA=00696EB8
c3_at 0x5e9c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00696EB9
c3_at 0x5e9e, 2, push strict byte 0 ; VA=00696EBB
c3_at 0x5ea0, 2, push strict byte 0 ; VA=00696EBD
c3_at 0x5ea2, 2, push strict byte 0 ; VA=00696EBF
c3_at 0x5ea4, 1, push ebx ; VA=00696EC1
c3_at 0x5ea5, 1, push esi ; VA=00696EC2
c3_at 0x5ea6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00696EC3
c3_at 0x5ea8, 1, push ebp ; VA=00696EC5
c3_at 0x5ea9, 5, push strict dword 0x696f5d ; VA=00696EC6
c3_at 0x5eae, 3, push dword fs:[eax] ; VA=00696ECB
c3_at 0x5eb1, 3, mov dword fs:[eax], esp ; VA=00696ECE
c3_at 0x5eb4, 5, call near 0x705944 ; VA=00696ED1
c3_at 0x5eb9, 3, mov edx, dword [byte ebp + 8] ; VA=00696ED6
c3_at 0x5ebc, 5, call near 0x706180 ; VA=00696ED9
c3_at 0x5ec1, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00696EDE
c3_at 0x5ec3, 3, mov eax, dword [byte ebp + 0xc] ; VA=00696EE0
c3_at 0x5ec6, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=00696EE3
c3_at 0x5eca, 2, jne short 0x696ef7 ; VA=00696EE7
c3_at 0x5ecc, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00696EE9
c3_at 0x5ece, 3, mov eax, dword [byte ebx + 0x68] ; VA=00696EEB
c3_at 0x5ed1, 5, call near 0x78a03c ; VA=00696EEE
c3_at 0x5ed6, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00696EF3
c3_at 0x5ed8, 2, jmp short 0x696f03 ; VA=00696EF5
c3_at 0x5eda, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00696EF7
c3_at 0x5edc, 3, mov eax, dword [byte ebx + 0x6c] ; VA=00696EF9
c3_at 0x5edf, 5, call near 0x78a03c ; VA=00696EFC
c3_at 0x5ee4, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00696F01
c3_at 0x5ee6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00696F03
c3_at 0x5ee8, 2, je short 0x696f3f ; VA=00696F05
c3_at 0x5eea, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00696F07
c3_at 0x5eec, 2, je short 0x696f3f ; VA=00696F09
c3_at 0x5eee, 3, lea eax, [byte ebp - 4] ; VA=00696F0B
c3_at 0x5ef1, 3, mov edx, dword [byte ebp + 0x14] ; VA=00696F0E
c3_at 0x5ef4, 5, call near 0x405498 ; VA=00696F11
c3_at 0x5ef9, 3, mov eax, dword [byte ebp + 0x18] ; VA=00696F16
c3_at 0x5efc, 3, mov dword [byte ebp - 8], eax ; VA=00696F19
c3_at 0x5eff, 3, fld dword [byte ebp - 8] ; VA=00696F1C
c3_at 0x5f02, 3, add esp, strict byte -0xc ; VA=00696F1F
c3_at 0x5f05, 3, db 0xdb,0x3c,0x24 ; VA=00696F22 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x5f08, 1, wait ; VA=00696F25
c3_at 0x5f09, 3, lea eax, [byte ebp - 0xc] ; VA=00696F26
c3_at 0x5f0c, 5, call near 0x89a60c ; VA=00696F29
c3_at 0x5f11, 3, mov ecx, dword [byte ebp - 0xc] ; VA=00696F2E
c3_at 0x5f14, 3, mov edx, dword [byte ebp - 4] ; VA=00696F31
c3_at 0x5f17, 6, mov eax, dword [dword esi + 0x9c] ; VA=00696F34
c3_at 0x5f1d, 5, call near 0x865458 ; VA=00696F3A
c3_at 0x5f22, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00696F3F
c3_at 0x5f24, 1, pop edx ; VA=00696F41
c3_at 0x5f25, 1, pop ecx ; VA=00696F42
c3_at 0x5f26, 1, pop ecx ; VA=00696F43
c3_at 0x5f27, 3, mov dword fs:[eax], edx ; VA=00696F44
c3_at 0x5f2a, 5, push strict dword 0x696f64 ; VA=00696F47
c3_at 0x5f2f, 3, lea eax, [byte ebp - 0xc] ; VA=00696F4C
c3_at 0x5f32, 5, call near 0x405400 ; VA=00696F4F
c3_at 0x5f37, 3, lea eax, [byte ebp - 4] ; VA=00696F54
c3_at 0x5f3a, 5, call near 0x405400 ; VA=00696F57
c3_at 0x5f3f, 1, ret ; VA=00696F5C
opaque 0x5f40, 0x29635d, 0xf
c3_at 0x5f4f, 1, push ebp ; VA=00696F6C
c3_at 0x5f50, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00696F6D
c3_at 0x5f52, 2, push strict byte 0 ; VA=00696F6F
c3_at 0x5f54, 1, push ebx ; VA=00696F71
c3_at 0x5f55, 1, push esi ; VA=00696F72
c3_at 0x5f56, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00696F73
c3_at 0x5f58, 1, push ebp ; VA=00696F75
c3_at 0x5f59, 5, push strict dword 0x696fef ; VA=00696F76
c3_at 0x5f5e, 3, push dword fs:[eax] ; VA=00696F7B
c3_at 0x5f61, 3, mov dword fs:[eax], esp ; VA=00696F7E
c3_at 0x5f64, 5, call near 0x705944 ; VA=00696F81
c3_at 0x5f69, 3, mov edx, dword [byte ebp + 8] ; VA=00696F86
c3_at 0x5f6c, 5, call near 0x706180 ; VA=00696F89
c3_at 0x5f71, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00696F8E
c3_at 0x5f73, 3, mov eax, dword [byte ebp + 0xc] ; VA=00696F90
c3_at 0x5f76, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=00696F93
c3_at 0x5f7a, 2, jne short 0x696fa7 ; VA=00696F97
c3_at 0x5f7c, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00696F99
c3_at 0x5f7e, 3, mov eax, dword [byte ebx + 0x68] ; VA=00696F9B
c3_at 0x5f81, 5, call near 0x78a03c ; VA=00696F9E
c3_at 0x5f86, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00696FA3
c3_at 0x5f88, 2, jmp short 0x696fb3 ; VA=00696FA5
c3_at 0x5f8a, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00696FA7
c3_at 0x5f8c, 3, mov eax, dword [byte ebx + 0x6c] ; VA=00696FA9
c3_at 0x5f8f, 5, call near 0x78a03c ; VA=00696FAC
c3_at 0x5f94, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00696FB1
c3_at 0x5f96, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00696FB3
c3_at 0x5f98, 2, je short 0x696fd9 ; VA=00696FB5
c3_at 0x5f9a, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00696FB7
c3_at 0x5f9c, 2, je short 0x696fd9 ; VA=00696FB9
c3_at 0x5f9e, 3, mov ebx, dword [byte ebp + 0x14] ; VA=00696FBB
c3_at 0x5fa1, 3, lea eax, [byte ebp - 4] ; VA=00696FBE
c3_at 0x5fa4, 3, mov edx, dword [byte ebp + 0x18] ; VA=00696FC1
c3_at 0x5fa7, 5, call near 0x405498 ; VA=00696FC4
c3_at 0x5fac, 3, mov ecx, dword [byte ebp - 4] ; VA=00696FC9
c3_at 0x5faf, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00696FCC
c3_at 0x5fb1, 6, mov eax, dword [dword esi + 0x9c] ; VA=00696FCE
c3_at 0x5fb7, 5, call near 0x865418 ; VA=00696FD4
c3_at 0x5fbc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00696FD9
c3_at 0x5fbe, 1, pop edx ; VA=00696FDB
c3_at 0x5fbf, 1, pop ecx ; VA=00696FDC
c3_at 0x5fc0, 1, pop ecx ; VA=00696FDD
c3_at 0x5fc1, 3, mov dword fs:[eax], edx ; VA=00696FDE
c3_at 0x5fc4, 5, push strict dword 0x696ff6 ; VA=00696FE1
c3_at 0x5fc9, 3, lea eax, [byte ebp - 4] ; VA=00696FE6
c3_at 0x5fcc, 5, call near 0x405400 ; VA=00696FE9
c3_at 0x5fd1, 1, ret ; VA=00696FEE
c3_at 0x5fd2, 5, jmp near 0x404d1c ; VA=00696FEF
c3_at 0x5fd7, 2, jmp short 0x696fe6 ; VA=00696FF4
c3_at 0x5fd9, 1, pop esi ; VA=00696FF6
c3_at 0x5fda, 1, pop ebx ; VA=00696FF7
c3_at 0x5fdb, 1, pop ecx ; VA=00696FF8
c3_at 0x5fdc, 1, pop ebp ; VA=00696FF9
c3_at 0x5fdd, 3, ret 0x14 ; VA=00696FFA
    D7_linker_align 3
c3_at 0x5fe3, 1, push ebp ; VA=00697000
c3_at 0x5fe4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00697001
c3_at 0x5fe6, 1, push ebx ; VA=00697003
c3_at 0x5fe7, 1, push esi ; VA=00697004
c3_at 0x5fe8, 5, call near 0x705944 ; VA=00697005
c3_at 0x5fed, 3, mov edx, dword [byte ebp + 0xc] ; VA=0069700A
c3_at 0x5ff0, 5, call near 0x706180 ; VA=0069700D
c3_at 0x5ff5, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00697012
c3_at 0x5ff7, 3, mov eax, dword [byte ebp + 0x10] ; VA=00697014
c3_at 0x5ffa, 4, cmp byte [byte ebp + 0x14], strict byte 0 ; VA=00697017
c3_at 0x5ffe, 2, jne short 0x69702b ; VA=0069701B
c3_at 0x6000, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=0069701D
c3_at 0x6002, 3, mov eax, dword [byte ebx + 0x68] ; VA=0069701F
c3_at 0x6005, 5, call near 0x78a03c ; VA=00697022
c3_at 0x600a, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00697027
c3_at 0x600c, 2, jmp short 0x697037 ; VA=00697029
c3_at 0x600e, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=0069702B
c3_at 0x6010, 3, mov eax, dword [byte ebx + 0x6c] ; VA=0069702D
c3_at 0x6013, 5, call near 0x78a03c ; VA=00697030
c3_at 0x6018, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00697035
c3_at 0x601a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00697037
c3_at 0x601c, 2, je short 0x697054 ; VA=00697039
c3_at 0x601e, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0069703B
c3_at 0x6020, 2, je short 0x697054 ; VA=0069703D
c3_at 0x6022, 3, mov ebx, dword [byte ebp + 0x18] ; VA=0069703F
c3_at 0x6025, 3, mov ecx, dword [byte ebp + 8] ; VA=00697042
c3_at 0x6028, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00697045
c3_at 0x602a, 6, mov eax, dword [dword esi + 0x9c] ; VA=00697047
c3_at 0x6030, 5, call near 0x8653ac ; VA=0069704D
c3_at 0x6035, 2, jmp short 0x69705c ; VA=00697052
c3_at 0x6037, 3, mov eax, dword [byte ebp + 8] ; VA=00697054
c3_at 0x603a, 5, call near 0x405400 ; VA=00697057
c3_at 0x603f, 1, pop esi ; VA=0069705C
c3_at 0x6040, 1, pop ebx ; VA=0069705D
c3_at 0x6041, 1, pop ebp ; VA=0069705E
c3_at 0x6042, 3, ret 0x14 ; VA=0069705F
    db 0x8b, 0xc0 ; Delphi code fill between installed routines before sub_00697064
c3_at 0x6047, 1, push ebp ; VA=00697064
c3_at 0x6048, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00697065
c3_at 0x604a, 2, push strict byte 0 ; VA=00697067
c3_at 0x604c, 1, push ebx ; VA=00697069
c3_at 0x604d, 1, push esi ; VA=0069706A
c3_at 0x604e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069706B
c3_at 0x6050, 1, push ebp ; VA=0069706D
c3_at 0x6051, 5, push strict dword 0x6970ec ; VA=0069706E
c3_at 0x6056, 3, push dword fs:[eax] ; VA=00697073
c3_at 0x6059, 3, mov dword fs:[eax], esp ; VA=00697076
c3_at 0x605c, 5, call near 0x705944 ; VA=00697079
c3_at 0x6061, 3, mov edx, dword [byte ebp + 8] ; VA=0069707E
c3_at 0x6064, 5, call near 0x706180 ; VA=00697081
c3_at 0x6069, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00697086
c3_at 0x606b, 3, mov eax, dword [byte ebp + 0xc] ; VA=00697088
c3_at 0x606e, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=0069708B
c3_at 0x6072, 2, jne short 0x69709f ; VA=0069708F
c3_at 0x6074, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00697091
c3_at 0x6076, 3, mov eax, dword [byte ebx + 0x68] ; VA=00697093
c3_at 0x6079, 5, call near 0x78a03c ; VA=00697096
c3_at 0x607e, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0069709B
c3_at 0x6080, 2, jmp short 0x6970ab ; VA=0069709D
c3_at 0x6082, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=0069709F
c3_at 0x6084, 3, mov eax, dword [byte ebx + 0x6c] ; VA=006970A1
c3_at 0x6087, 5, call near 0x78a03c ; VA=006970A4
c3_at 0x608c, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006970A9
c3_at 0x608e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006970AB
c3_at 0x6090, 2, je short 0x6970d4 ; VA=006970AD
c3_at 0x6092, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006970AF
c3_at 0x6094, 2, je short 0x6970d4 ; VA=006970B1
c3_at 0x6096, 3, mov ebx, dword [byte ebp + 0x14] ; VA=006970B3
c3_at 0x6099, 3, lea ecx, [byte ebp - 4] ; VA=006970B6
c3_at 0x609c, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006970B9
c3_at 0x609e, 6, mov eax, dword [dword esi + 0x9c] ; VA=006970BB
c3_at 0x60a4, 5, call near 0x8653ac ; VA=006970C1
c3_at 0x60a9, 3, mov eax, dword [byte ebp - 4] ; VA=006970C6
c3_at 0x60ac, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006970C9
c3_at 0x60ae, 5, call near 0x40c9b4 ; VA=006970CB
c3_at 0x60b3, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006970D0
c3_at 0x60b5, 2, jmp short 0x6970d6 ; VA=006970D2
c3_at 0x60b7, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006970D4
c3_at 0x60b9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006970D6
c3_at 0x60bb, 1, pop edx ; VA=006970D8
c3_at 0x60bc, 1, pop ecx ; VA=006970D9
c3_at 0x60bd, 1, pop ecx ; VA=006970DA
c3_at 0x60be, 3, mov dword fs:[eax], edx ; VA=006970DB
c3_at 0x60c1, 5, push strict dword 0x6970f3 ; VA=006970DE
c3_at 0x60c6, 3, lea eax, [byte ebp - 4] ; VA=006970E3
c3_at 0x60c9, 5, call near 0x405400 ; VA=006970E6
c3_at 0x60ce, 1, ret ; VA=006970EB
opaque 0x60cf, 0x2964ec, 0x10
c3_at 0x60df, 1, push ebp ; VA=006970FC
c3_at 0x60e0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006970FD
c3_at 0x60e2, 2, push strict byte 0 ; VA=006970FF
c3_at 0x60e4, 1, push ebx ; VA=00697101
c3_at 0x60e5, 1, push esi ; VA=00697102
c3_at 0x60e6, 1, push edi ; VA=00697103
c3_at 0x60e7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00697104
c3_at 0x60e9, 1, push ebp ; VA=00697106
c3_at 0x60ea, 5, push strict dword 0x697182 ; VA=00697107
c3_at 0x60ef, 3, push dword fs:[eax] ; VA=0069710C
c3_at 0x60f2, 3, mov dword fs:[eax], esp ; VA=0069710F
c3_at 0x60f5, 5, call near 0x705944 ; VA=00697112
c3_at 0x60fa, 3, mov edx, dword [byte ebp + 8] ; VA=00697117
c3_at 0x60fd, 5, call near 0x706180 ; VA=0069711A
c3_at 0x6102, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069711F
c3_at 0x6104, 3, mov eax, dword [byte ebp + 0xc] ; VA=00697121
c3_at 0x6107, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=00697124
c3_at 0x610b, 2, jne short 0x697138 ; VA=00697128
c3_at 0x610d, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=0069712A
c3_at 0x610f, 3, mov eax, dword [byte ebx + 0x68] ; VA=0069712C
c3_at 0x6112, 5, call near 0x78a03c ; VA=0069712F
c3_at 0x6117, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00697134
c3_at 0x6119, 2, jmp short 0x697144 ; VA=00697136
c3_at 0x611b, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00697138
c3_at 0x611d, 3, mov eax, dword [byte ebx + 0x6c] ; VA=0069713A
c3_at 0x6120, 5, call near 0x78a03c ; VA=0069713D
c3_at 0x6125, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00697142
c3_at 0x6127, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00697144
c3_at 0x6129, 2, je short 0x69716c ; VA=00697146
c3_at 0x612b, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00697148
c3_at 0x612d, 2, je short 0x69716c ; VA=0069714A
c3_at 0x612f, 3, mov ebx, dword [byte ebp + 0x14] ; VA=0069714C
c3_at 0x6132, 3, mov edi, dword [byte ebp + 0x18] ; VA=0069714F
c3_at 0x6135, 3, lea edx, [byte ebp - 4] ; VA=00697152
c3_at 0x6138, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00697155
c3_at 0x613a, 5, call near 0x40c758 ; VA=00697157
c3_at 0x613f, 3, mov ecx, dword [byte ebp - 4] ; VA=0069715C
c3_at 0x6142, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0069715F
c3_at 0x6144, 6, mov eax, dword [dword esi + 0x9c] ; VA=00697161
c3_at 0x614a, 5, call near 0x865418 ; VA=00697167
c3_at 0x614f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069716C
c3_at 0x6151, 1, pop edx ; VA=0069716E
c3_at 0x6152, 1, pop ecx ; VA=0069716F
c3_at 0x6153, 1, pop ecx ; VA=00697170
c3_at 0x6154, 3, mov dword fs:[eax], edx ; VA=00697171
c3_at 0x6157, 5, push strict dword 0x697189 ; VA=00697174
c3_at 0x615c, 3, lea eax, [byte ebp - 4] ; VA=00697179
c3_at 0x615f, 5, call near 0x405400 ; VA=0069717C
c3_at 0x6164, 1, ret ; VA=00697181
c3_at 0x6165, 5, jmp near 0x404d1c ; VA=00697182
c3_at 0x616a, 2, jmp short 0x697179 ; VA=00697187
c3_at 0x616c, 1, pop edi ; VA=00697189
c3_at 0x616d, 1, pop esi ; VA=0069718A
c3_at 0x616e, 1, pop ebx ; VA=0069718B
c3_at 0x616f, 1, pop ecx ; VA=0069718C
c3_at 0x6170, 1, pop ebp ; VA=0069718D
c3_at 0x6171, 3, ret 0x14 ; VA=0069718E
    db 0x8d, 0x40, 0x00 ; Delphi code fill between installed routines before sub_00697194
c3_at 0x6177, 1, push ebp ; VA=00697194
c3_at 0x6178, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00697195
c3_at 0x617a, 3, add esp, strict byte -8 ; VA=00697197
c3_at 0x617d, 1, push ebx ; VA=0069719A
c3_at 0x617e, 1, push esi ; VA=0069719B
c3_at 0x617f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069719C
c3_at 0x6181, 3, mov dword [byte ebp - 8], eax ; VA=0069719E
c3_at 0x6184, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006971A1
c3_at 0x6186, 1, push ebp ; VA=006971A3
c3_at 0x6187, 5, push strict dword 0x69722b ; VA=006971A4
c3_at 0x618c, 3, push dword fs:[eax] ; VA=006971A9
c3_at 0x618f, 3, mov dword fs:[eax], esp ; VA=006971AC
c3_at 0x6192, 5, call near 0x705944 ; VA=006971AF
c3_at 0x6197, 3, mov edx, dword [byte ebp + 8] ; VA=006971B4
c3_at 0x619a, 5, call near 0x706180 ; VA=006971B7
c3_at 0x619f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006971BC
c3_at 0x61a1, 3, mov eax, dword [byte ebp + 0xc] ; VA=006971BE
c3_at 0x61a4, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=006971C1
c3_at 0x61a8, 2, jne short 0x6971d5 ; VA=006971C5
c3_at 0x61aa, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006971C7
c3_at 0x61ac, 3, mov eax, dword [byte ebx + 0x68] ; VA=006971C9
c3_at 0x61af, 5, call near 0x78a03c ; VA=006971CC
c3_at 0x61b4, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006971D1
c3_at 0x61b6, 2, jmp short 0x6971e1 ; VA=006971D3
c3_at 0x61b8, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006971D5
c3_at 0x61ba, 3, mov eax, dword [byte ebx + 0x6c] ; VA=006971D7
c3_at 0x61bd, 5, call near 0x78a03c ; VA=006971DA
c3_at 0x61c2, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006971DF
c3_at 0x61c4, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006971E1
c3_at 0x61c6, 2, je short 0x697210 ; VA=006971E3
c3_at 0x61c8, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006971E5
c3_at 0x61ca, 2, je short 0x697210 ; VA=006971E7
c3_at 0x61cc, 3, mov ebx, dword [byte ebp + 0x14] ; VA=006971E9
c3_at 0x61cf, 2, push strict byte 0 ; VA=006971EC
c3_at 0x61d1, 2, push strict byte 0 ; VA=006971EE
c3_at 0x61d3, 2, push strict byte 0 ; VA=006971F0
c3_at 0x61d5, 3, lea ecx, [byte ebp - 8] ; VA=006971F2
c3_at 0x61d8, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006971F5
c3_at 0x61da, 6, mov eax, dword [dword esi + 0x9c] ; VA=006971F7
c3_at 0x61e0, 5, call near 0x8653ac ; VA=006971FD
c3_at 0x61e5, 3, mov eax, dword [byte ebp - 8] ; VA=00697202
c3_at 0x61e8, 5, call near 0x89a5d4 ; VA=00697205
c3_at 0x61ed, 3, fstp dword [byte ebp - 4] ; VA=0069720A
c3_at 0x61f0, 1, wait ; VA=0069720D
c3_at 0x61f1, 2, jmp short 0x697215 ; VA=0069720E
c3_at 0x61f3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00697210
c3_at 0x61f5, 3, mov dword [byte ebp - 4], eax ; VA=00697212
c3_at 0x61f8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00697215
c3_at 0x61fa, 1, pop edx ; VA=00697217
c3_at 0x61fb, 1, pop ecx ; VA=00697218
c3_at 0x61fc, 1, pop ecx ; VA=00697219
c3_at 0x61fd, 3, mov dword fs:[eax], edx ; VA=0069721A
c3_at 0x6200, 5, push strict dword 0x697232 ; VA=0069721D
c3_at 0x6205, 3, lea eax, [byte ebp - 8] ; VA=00697222
c3_at 0x6208, 5, call near 0x405400 ; VA=00697225
c3_at 0x620d, 1, ret ; VA=0069722A
opaque 0x620e, 0x29662b, 0x12
    db 0x8d, 0x40, 0x00 ; Delphi code fill between installed routines before sub_00697240
c3_at 0x6223, 1, push ebp ; VA=00697240
c3_at 0x6224, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00697241
c3_at 0x6226, 3, add esp, strict byte -8 ; VA=00697243
c3_at 0x6229, 1, push ebx ; VA=00697246
c3_at 0x622a, 1, push esi ; VA=00697247
c3_at 0x622b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00697248
c3_at 0x622d, 3, mov dword [byte ebp - 8], eax ; VA=0069724A
c3_at 0x6230, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069724D
c3_at 0x6232, 1, push ebp ; VA=0069724F
c3_at 0x6233, 5, push strict dword 0x6972d6 ; VA=00697250
c3_at 0x6238, 3, push dword fs:[eax] ; VA=00697255
c3_at 0x623b, 3, mov dword fs:[eax], esp ; VA=00697258
c3_at 0x623e, 5, call near 0x705944 ; VA=0069725B
c3_at 0x6243, 3, mov edx, dword [byte ebp + 8] ; VA=00697260
c3_at 0x6246, 5, call near 0x706180 ; VA=00697263
c3_at 0x624b, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00697268
c3_at 0x624d, 3, mov eax, dword [byte ebp + 0xc] ; VA=0069726A
c3_at 0x6250, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=0069726D
c3_at 0x6254, 2, jne short 0x697281 ; VA=00697271
c3_at 0x6256, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00697273
c3_at 0x6258, 3, mov eax, dword [byte ebx + 0x68] ; VA=00697275
c3_at 0x625b, 5, call near 0x78a03c ; VA=00697278
c3_at 0x6260, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0069727D
c3_at 0x6262, 2, jmp short 0x69728d ; VA=0069727F
c3_at 0x6264, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00697281
c3_at 0x6266, 3, mov eax, dword [byte ebx + 0x6c] ; VA=00697283
c3_at 0x6269, 5, call near 0x78a03c ; VA=00697286
c3_at 0x626e, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0069728B
c3_at 0x6270, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069728D
c3_at 0x6272, 2, je short 0x6972c0 ; VA=0069728F
c3_at 0x6274, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00697291
c3_at 0x6276, 2, je short 0x6972c0 ; VA=00697293
c3_at 0x6278, 3, mov ebx, dword [byte ebp + 0x14] ; VA=00697295
c3_at 0x627b, 3, mov eax, dword [byte ebp + 0x18] ; VA=00697298
c3_at 0x627e, 3, mov dword [byte ebp - 4], eax ; VA=0069729B
c3_at 0x6281, 3, fld dword [byte ebp - 4] ; VA=0069729E
c3_at 0x6284, 3, add esp, strict byte -0xc ; VA=006972A1
c3_at 0x6287, 3, db 0xdb,0x3c,0x24 ; VA=006972A4 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x628a, 1, wait ; VA=006972A7
c3_at 0x628b, 3, lea eax, [byte ebp - 8] ; VA=006972A8
c3_at 0x628e, 5, call near 0x89a60c ; VA=006972AB
c3_at 0x6293, 3, mov ecx, dword [byte ebp - 8] ; VA=006972B0
c3_at 0x6296, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006972B3
c3_at 0x6298, 6, mov eax, dword [dword esi + 0x9c] ; VA=006972B5
c3_at 0x629e, 5, call near 0x865418 ; VA=006972BB
c3_at 0x62a3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006972C0
c3_at 0x62a5, 1, pop edx ; VA=006972C2
c3_at 0x62a6, 1, pop ecx ; VA=006972C3
c3_at 0x62a7, 1, pop ecx ; VA=006972C4
c3_at 0x62a8, 3, mov dword fs:[eax], edx ; VA=006972C5
c3_at 0x62ab, 5, push strict dword 0x6972dd ; VA=006972C8
c3_at 0x62b0, 3, lea eax, [byte ebp - 8] ; VA=006972CD
c3_at 0x62b3, 5, call near 0x405400 ; VA=006972D0
c3_at 0x62b8, 1, ret ; VA=006972D5
c3_at 0x62b9, 5, jmp near 0x404d1c ; VA=006972D6
c3_at 0x62be, 2, jmp short 0x6972cd ; VA=006972DB
c3_at 0x62c0, 1, pop esi ; VA=006972DD
c3_at 0x62c1, 1, pop ebx ; VA=006972DE
c3_at 0x62c2, 1, pop ecx ; VA=006972DF
c3_at 0x62c3, 1, pop ecx ; VA=006972E0
c3_at 0x62c4, 1, pop ebp ; VA=006972E1
c3_at 0x62c5, 3, ret 0x14 ; VA=006972E2
    db 0x8d, 0x40, 0x00 ; Delphi code fill between installed routines before GetPlayerArmyDirectPathToArmy
c3_at 0x62cb, 1, push ebp ; VA=006972E8
c3_at 0x62cc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006972E9
c3_at 0x62ce, 1, push ebx ; VA=006972EB
c3_at 0x62cf, 1, push esi ; VA=006972EC
c3_at 0x62d0, 5, call near 0x705944 ; VA=006972ED
c3_at 0x62d5, 3, mov edx, dword [byte ebp + 8] ; VA=006972F2
c3_at 0x62d8, 5, call near 0x706180 ; VA=006972F5
c3_at 0x62dd, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006972FA
c3_at 0x62df, 3, mov esi, dword [byte ebp + 0xc] ; VA=006972FC
c3_at 0x62e2, 5, call near 0x705944 ; VA=006972FF
c3_at 0x62e7, 3, mov edx, dword [byte ebp + 0x10] ; VA=00697304
c3_at 0x62ea, 5, call near 0x706180 ; VA=00697307
c3_at 0x62ef, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069730C
c3_at 0x62f1, 2, je short 0x697326 ; VA=0069730E
c3_at 0x62f3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00697310
c3_at 0x62f5, 2, je short 0x697326 ; VA=00697312
c3_at 0x62f7, 3, mov edx, dword [byte ebp + 0x14] ; VA=00697314
c3_at 0x62fa, 1, push edx ; VA=00697317
c3_at 0x62fb, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=00697318
c3_at 0x62fd, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0069731A
c3_at 0x62ff, 3, mov eax, dword [byte ebx + 0x68] ; VA=0069731C
c3_at 0x6302, 5, call near 0x78d494 ; VA=0069731F
c3_at 0x6307, 2, jmp short 0x697328 ; VA=00697324
c3_at 0x6309, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00697326
c3_at 0x630b, 1, pop esi ; VA=00697328
c3_at 0x630c, 1, pop ebx ; VA=00697329
c3_at 0x630d, 1, pop ebp ; VA=0069732A
c3_at 0x630e, 3, ret 0x10 ; VA=0069732B
    D7_linker_align 2
c3_at 0x6313, 5, call near 0x705944 ; VA=00697330
c3_at 0x6318, 5, call near 0x705d90 ; VA=00697335
c3_at 0x631d, 2, c3rr 0x84, al, al ; test al, al ; VA=0069733A
c3_at 0x631f, 2, je short 0x697349 ; VA=0069733C
c3_at 0x6321, 5, call near 0x705944 ; VA=0069733E
c3_at 0x6326, 5, call near 0x705d38 ; VA=00697343
c3_at 0x632b, 1, ret ; VA=00697348
c3_at 0x632c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00697349
c3_at 0x632e, 1, ret ; VA=0069734B
c3_at 0x632f, 1, push ecx ; VA=0069734C
c3_at 0x6330, 5, call near 0x705944 ; VA=0069734D
c3_at 0x6335, 5, call near 0x705dbc ; VA=00697352
c3_at 0x633a, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00697357
c3_at 0x633c, 2, je short 0x697366 ; VA=00697359
c3_at 0x633e, 6, mov eax, dword [dword eax + 0x80] ; VA=0069735B
c3_at 0x6344, 3, mov dword [esp], eax ; VA=00697361
c3_at 0x6347, 2, jmp short 0x69736b ; VA=00697364
c3_at 0x6349, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00697366
c3_at 0x634b, 3, mov dword [esp], eax ; VA=00697368
c3_at 0x634e, 3, fld dword [esp] ; VA=0069736B
c3_at 0x6351, 1, pop edx ; VA=0069736E
c3_at 0x6352, 1, ret ; VA=0069736F
c3_at 0x6353, 1, push ebp ; VA=00697370
c3_at 0x6354, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00697371
c3_at 0x6356, 5, call near 0x705944 ; VA=00697373
c3_at 0x635b, 5, call near 0x705dbc ; VA=00697378
c3_at 0x6360, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069737D
c3_at 0x6362, 2, je short 0x69738a ; VA=0069737F
c3_at 0x6364, 3, mov edx, dword [byte ebp + 8] ; VA=00697381
c3_at 0x6367, 6, mov dword [dword eax + 0x80], edx ; VA=00697384
c3_at 0x636d, 1, pop ebp ; VA=0069738A
c3_at 0x636e, 3, ret 4 ; VA=0069738B
    D7_linker_align 2
c3_at 0x6373, 1, push ecx ; VA=00697390
c3_at 0x6374, 5, call near 0x705944 ; VA=00697391
c3_at 0x6379, 5, call near 0x705dbc ; VA=00697396
c3_at 0x637e, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069739B
c3_at 0x6380, 2, je short 0x6973aa ; VA=0069739D
c3_at 0x6382, 6, mov eax, dword [dword eax + 0x84] ; VA=0069739F
c3_at 0x6388, 3, mov dword [esp], eax ; VA=006973A5
c3_at 0x638b, 2, jmp short 0x6973af ; VA=006973A8
c3_at 0x638d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006973AA
c3_at 0x638f, 3, mov dword [esp], eax ; VA=006973AC
c3_at 0x6392, 3, fld dword [esp] ; VA=006973AF
c3_at 0x6395, 1, pop edx ; VA=006973B2
c3_at 0x6396, 1, ret ; VA=006973B3
c3_at 0x6397, 1, push ebp ; VA=006973B4
c3_at 0x6398, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006973B5
c3_at 0x639a, 5, call near 0x705944 ; VA=006973B7
c3_at 0x639f, 5, call near 0x705dbc ; VA=006973BC
c3_at 0x63a4, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006973C1
c3_at 0x63a6, 2, je short 0x6973ce ; VA=006973C3
c3_at 0x63a8, 3, mov edx, dword [byte ebp + 8] ; VA=006973C5
c3_at 0x63ab, 6, mov dword [dword eax + 0x84], edx ; VA=006973C8
c3_at 0x63b1, 1, pop ebp ; VA=006973CE
c3_at 0x63b2, 3, ret 4 ; VA=006973CF
    D7_linker_align 2
c3_at 0x63b7, 1, push ebp ; VA=006973D4
c3_at 0x63b8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006973D5
c3_at 0x63ba, 5, call near 0x705944 ; VA=006973D7
c3_at 0x63bf, 3, mov ecx, dword [byte ebp + 0xc] ; VA=006973DC
c3_at 0x63c2, 3, mov edx, dword [byte ebp + 8] ; VA=006973DF
c3_at 0x63c5, 5, call near 0x705ea4 ; VA=006973E2
c3_at 0x63ca, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006973E7
c3_at 0x63cc, 2, je short 0x6973f2 ; VA=006973E9
c3_at 0x63ce, 5, call near 0x7b03c0 ; VA=006973EB
c3_at 0x63d3, 2, jmp short 0x6973f4 ; VA=006973F0
c3_at 0x63d5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006973F2
c3_at 0x63d7, 1, pop ebp ; VA=006973F4
c3_at 0x63d8, 3, ret 8 ; VA=006973F5
c3_at 0x63db, 1, push ebp ; VA=006973F8
c3_at 0x63dc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006973F9
c3_at 0x63de, 1, push ebx ; VA=006973FB
c3_at 0x63df, 5, call near 0x705944 ; VA=006973FC
c3_at 0x63e4, 3, mov edx, dword [byte ebp + 8] ; VA=00697401
c3_at 0x63e7, 5, call near 0x706180 ; VA=00697404
c3_at 0x63ec, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00697409
c3_at 0x63ee, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069740B
c3_at 0x63f0, 2, jne short 0x697413 ; VA=0069740D
c3_at 0x63f2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069740F
c3_at 0x63f4, 2, jmp short 0x697423 ; VA=00697411
c3_at 0x63f6, 3, mov edx, dword [byte ebp + 0xc] ; VA=00697413
c3_at 0x63f9, 3, mov eax, dword [byte ebx + 0x30] ; VA=00697416
c3_at 0x63fc, 5, call near 0x7c0104 ; VA=00697419
c3_at 0x6401, 5, call near 0x7b03c0 ; VA=0069741E
c3_at 0x6406, 1, pop ebx ; VA=00697423
c3_at 0x6407, 1, pop ebp ; VA=00697424
c3_at 0x6408, 3, ret 8 ; VA=00697425
c3_at 0x640b, 1, push ebp ; VA=00697428
c3_at 0x640c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00697429
c3_at 0x640e, 5, call near 0x705944 ; VA=0069742B
c3_at 0x6413, 3, mov edx, dword [byte ebp + 8] ; VA=00697430
c3_at 0x6416, 5, call near 0x706180 ; VA=00697433
c3_at 0x641b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00697438
c3_at 0x641d, 2, je short 0x697454 ; VA=0069743A
c3_at 0x641f, 4, cmp byte [byte ebp + 0xc], strict byte 0 ; VA=0069743C
c3_at 0x6423, 2, jne short 0x69744c ; VA=00697440
c3_at 0x6425, 3, mov eax, dword [byte eax + 0x68] ; VA=00697442
c3_at 0x6428, 5, call near 0x78d5c8 ; VA=00697445
c3_at 0x642d, 2, jmp short 0x697454 ; VA=0069744A
c3_at 0x642f, 3, mov eax, dword [byte eax + 0x6c] ; VA=0069744C
c3_at 0x6432, 5, call near 0x78d5c8 ; VA=0069744F
c3_at 0x6437, 1, pop ebp ; VA=00697454
c3_at 0x6438, 3, ret 8 ; VA=00697455
c3_at 0x643b, 1, push ebp ; VA=00697458
c3_at 0x643c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00697459
c3_at 0x643e, 5, call near 0x705944 ; VA=0069745B
c3_at 0x6443, 3, mov edx, dword [byte ebp + 8] ; VA=00697460
c3_at 0x6446, 5, call near 0x706180 ; VA=00697463
c3_at 0x644b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00697468
c3_at 0x644d, 2, je short 0x697486 ; VA=0069746A
c3_at 0x644f, 4, cmp byte [byte ebp + 0xc], strict byte 0 ; VA=0069746C
c3_at 0x6453, 2, jne short 0x69747c ; VA=00697470
c3_at 0x6455, 3, mov eax, dword [byte eax + 0x68] ; VA=00697472
c3_at 0x6458, 5, call near 0x78d808 ; VA=00697475
c3_at 0x645d, 2, jmp short 0x697488 ; VA=0069747A
c3_at 0x645f, 3, mov eax, dword [byte eax + 0x6c] ; VA=0069747C
c3_at 0x6462, 5, call near 0x78d808 ; VA=0069747F
c3_at 0x6467, 2, jmp short 0x697488 ; VA=00697484
c3_at 0x6469, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00697486
c3_at 0x646b, 1, pop ebp ; VA=00697488
c3_at 0x646c, 3, ret 8 ; VA=00697489
c3_at 0x646f, 1, push ebp ; VA=0069748C
c3_at 0x6470, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069748D
c3_at 0x6472, 1, push ecx ; VA=0069748F
c3_at 0x6473, 1, push ebx ; VA=00697490
c3_at 0x6474, 1, push esi ; VA=00697491
c3_at 0x6475, 5, call near 0x705944 ; VA=00697492
c3_at 0x647a, 3, mov edx, dword [byte ebp + 8] ; VA=00697497
c3_at 0x647d, 5, call near 0x706180 ; VA=0069749A
c3_at 0x6482, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069749F
c3_at 0x6484, 3, mov esi, dword [byte ebp + 0xc] ; VA=006974A1
c3_at 0x6487, 5, call near 0x705944 ; VA=006974A4
c3_at 0x648c, 3, mov edx, dword [byte ebp + 0x10] ; VA=006974A9
c3_at 0x648f, 5, call near 0x706180 ; VA=006974AC
c3_at 0x6494, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006974B1
c3_at 0x6496, 2, je short 0x6974cf ; VA=006974B3
c3_at 0x6498, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006974B5
c3_at 0x649a, 2, je short 0x6974cf ; VA=006974B7
c3_at 0x649c, 3, mov edx, dword [byte ebp + 0x14] ; VA=006974B9
c3_at 0x649f, 1, push edx ; VA=006974BC
c3_at 0x64a0, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=006974BD
c3_at 0x64a2, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006974BF
c3_at 0x64a4, 3, mov eax, dword [byte ebx + 0x68] ; VA=006974C1
c3_at 0x64a7, 5, call near 0x78ce5c ; VA=006974C4
c3_at 0x64ac, 3, fstp dword [byte ebp - 4] ; VA=006974C9
c3_at 0x64af, 1, wait ; VA=006974CC
c3_at 0x64b0, 2, jmp short 0x6974d4 ; VA=006974CD
c3_at 0x64b2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006974CF
c3_at 0x64b4, 3, mov dword [byte ebp - 4], eax ; VA=006974D1
c3_at 0x64b7, 3, fld dword [byte ebp - 4] ; VA=006974D4
c3_at 0x64ba, 1, pop esi ; VA=006974D7
c3_at 0x64bb, 1, pop ebx ; VA=006974D8
c3_at 0x64bc, 1, pop ecx ; VA=006974D9
c3_at 0x64bd, 1, pop ebp ; VA=006974DA
c3_at 0x64be, 3, ret 0x10 ; VA=006974DB
    D7_linker_align 2
c3_at 0x64c3, 1, push ebp ; VA=006974E0
c3_at 0x64c4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006974E1
c3_at 0x64c6, 1, push ebx ; VA=006974E3
c3_at 0x64c7, 1, push esi ; VA=006974E4
c3_at 0x64c8, 3, mov esi, dword [byte ebp + 0x18] ; VA=006974E5
c3_at 0x64cb, 3, mov ebx, dword [byte ebp + 0x14] ; VA=006974E8
c3_at 0x64ce, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006974EB
c3_at 0x64d0, 2, mov dword [ebx], eax ; VA=006974ED
c3_at 0x64d2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006974EF
c3_at 0x64d4, 2, mov dword [esi], eax ; VA=006974F1
c3_at 0x64d6, 5, call near 0x705944 ; VA=006974F3
c3_at 0x64db, 3, mov edx, dword [byte ebp + 8] ; VA=006974F8
c3_at 0x64de, 5, call near 0x706180 ; VA=006974FB
c3_at 0x64e3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00697500
c3_at 0x64e5, 2, je short 0x697536 ; VA=00697502
c3_at 0x64e7, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=00697504
c3_at 0x64eb, 2, jne short 0x697517 ; VA=00697508
c3_at 0x64ed, 3, mov edx, dword [byte ebp + 0xc] ; VA=0069750A
c3_at 0x64f0, 3, mov eax, dword [byte eax + 0x68] ; VA=0069750D
c3_at 0x64f3, 5, call near 0x78a03c ; VA=00697510
c3_at 0x64f8, 2, jmp short 0x697522 ; VA=00697515
c3_at 0x64fa, 3, mov edx, dword [byte ebp + 0xc] ; VA=00697517
c3_at 0x64fd, 3, mov eax, dword [byte eax + 0x6c] ; VA=0069751A
c3_at 0x6500, 5, call near 0x78a03c ; VA=0069751D
c3_at 0x6505, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00697522
c3_at 0x6507, 2, je short 0x697536 ; VA=00697524
c3_at 0x6509, 6, mov edx, dword [dword eax + 0x84] ; VA=00697526
c3_at 0x650f, 2, mov dword [ebx], edx ; VA=0069752C
c3_at 0x6511, 6, mov eax, dword [dword eax + 0x8c] ; VA=0069752E
c3_at 0x6517, 2, mov dword [esi], eax ; VA=00697534
c3_at 0x6519, 1, pop esi ; VA=00697536
c3_at 0x651a, 1, pop ebx ; VA=00697537
c3_at 0x651b, 1, pop ebp ; VA=00697538
c3_at 0x651c, 3, ret 0x14 ; VA=00697539
c3_at 0x651f, 1, push ebp ; VA=0069753C
c3_at 0x6520, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069753D
c3_at 0x6522, 3, add esp, strict byte -0x1c ; VA=0069753F
c3_at 0x6525, 1, push ebx ; VA=00697542
c3_at 0x6526, 1, push esi ; VA=00697543
c3_at 0x6527, 1, push edi ; VA=00697544
c3_at 0x6528, 3, mov edi, dword [byte ebp + 0x18] ; VA=00697545
c3_at 0x652b, 5, call near 0x705944 ; VA=00697548
c3_at 0x6530, 3, mov edx, dword [byte ebp + 8] ; VA=0069754D
c3_at 0x6533, 5, call near 0x706180 ; VA=00697550
c3_at 0x6538, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00697555
c3_at 0x653a, 3, mov eax, dword [byte ebp + 0xc] ; VA=00697557
c3_at 0x653d, 3, mov dword [byte ebp - 4], eax ; VA=0069755A
c3_at 0x6540, 5, call near 0x705944 ; VA=0069755D
c3_at 0x6545, 3, mov edx, dword [byte ebp + 0x10] ; VA=00697562
c3_at 0x6548, 5, call near 0x706180 ; VA=00697565
c3_at 0x654d, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0069756A
c3_at 0x654f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069756C
c3_at 0x6551, 2, mov dword [edi], eax ; VA=0069756E
c3_at 0x6553, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00697570
c3_at 0x6556, 6, mov dword [eax], strict dword 0x3f800000 ; VA=00697573
c3_at 0x655c, 3, mov eax, dword [byte ebp + 0x20] ; VA=00697579
c3_at 0x655f, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0069757C
c3_at 0x6561, 2, mov dword [eax], edx ; VA=0069757E
c3_at 0x6563, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00697580
c3_at 0x6565, 6, je near 0x697648 ; VA=00697582
c3_at 0x656b, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00697588
c3_at 0x656d, 6, je near 0x697648 ; VA=0069758A
c3_at 0x6573, 3, mov edx, dword [byte ebp - 4] ; VA=00697590
c3_at 0x6576, 3, mov eax, dword [byte ebx + 0x68] ; VA=00697593
c3_at 0x6579, 5, call near 0x78a03c ; VA=00697596
c3_at 0x657e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069759B
c3_at 0x6580, 3, mov edx, dword [byte ebp + 0x14] ; VA=0069759D
c3_at 0x6583, 3, mov eax, dword [byte esi + 0x68] ; VA=006975A0
c3_at 0x6586, 5, call near 0x78a03c ; VA=006975A3
c3_at 0x658b, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006975A8
c3_at 0x658d, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006975AA
c3_at 0x658f, 6, je near 0x697648 ; VA=006975AC
c3_at 0x6595, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006975B2
c3_at 0x6597, 6, je near 0x697648 ; VA=006975B4
c3_at 0x659d, 3, lea edx, [byte ebp - 0x1c] ; VA=006975BA
c3_at 0x65a0, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006975BD
c3_at 0x65a2, 5, call near 0x789cdc ; VA=006975BF
c3_at 0x65a7, 3, lea edx, [byte ebp - 0x1c] ; VA=006975C4
c3_at 0x65aa, 3, lea ecx, [byte ebp - 0x10] ; VA=006975C7
c3_at 0x65ad, 6, lea eax, [dword ebx + 0x84] ; VA=006975CA
c3_at 0x65b3, 5, call near 0x4a2504 ; VA=006975D0
c3_at 0x65b8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006975D5
c3_at 0x65ba, 3, mov dword [byte ebp - 0xc], eax ; VA=006975D7
c3_at 0x65bd, 3, lea eax, [byte ebp - 0x10] ; VA=006975DA
c3_at 0x65c0, 5, call near 0x4a31fc ; VA=006975DD
c3_at 0x65c5, 6, db 0xdb,0x2d,0x54,0x76,0x69,0x00 ; VA=006975E2 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x65cb, 2, fcompp ; VA=006975E8
c3_at 0x65cd, 2, fnstsw ax ; VA=006975EA
c3_at 0x65cf, 1, sahf ; VA=006975EC
c3_at 0x65d0, 2, jae short 0x6975f9 ; VA=006975ED
c3_at 0x65d2, 3, lea eax, [byte ebp - 0x10] ; VA=006975EF
c3_at 0x65d5, 5, call near 0x4a328c ; VA=006975F2
c3_at 0x65da, 2, jmp short 0x69760f ; VA=006975F7
c3_at 0x65dc, 5, mov eax, dword [dword 0x8fc834] ; VA=006975F9
c3_at 0x65e1, 2, mov edx, dword [eax] ; VA=006975FE
c3_at 0x65e3, 3, mov dword [byte ebp - 0x10], edx ; VA=00697600
c3_at 0x65e6, 3, mov edx, dword [byte eax + 4] ; VA=00697603
c3_at 0x65e9, 3, mov dword [byte ebp - 0xc], edx ; VA=00697606
c3_at 0x65ec, 3, mov edx, dword [byte eax + 8] ; VA=00697609
c3_at 0x65ef, 3, mov dword [byte ebp - 8], edx ; VA=0069760C
c3_at 0x65f2, 3, mov eax, dword [byte ebp - 0x10] ; VA=0069760F
c3_at 0x65f5, 2, mov dword [edi], eax ; VA=00697612
c3_at 0x65f7, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00697614
c3_at 0x65fa, 3, mov edx, dword [byte ebp - 8] ; VA=00697617
c3_at 0x65fd, 2, mov dword [eax], edx ; VA=0069761A
c3_at 0x65ff, 2, mov eax, dword [edi] ; VA=0069761C
c3_at 0x6601, 2, mov dword [edi], eax ; VA=0069761E
c3_at 0x6603, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00697620
c3_at 0x6606, 2, mov eax, dword [eax] ; VA=00697623
c3_at 0x6608, 3, mov edx, dword [byte ebp + 0x1c] ; VA=00697625
c3_at 0x660b, 2, mov dword [edx], eax ; VA=00697628
c3_at 0x660d, 2, push dword [edi] ; VA=0069762A
c3_at 0x660f, 3, mov eax, dword [byte ebp + 0x1c] ; VA=0069762C
c3_at 0x6612, 2, push dword [eax] ; VA=0069762F
c3_at 0x6614, 5, call near 0x50dbf0 ; VA=00697631
c3_at 0x6619, 3, add esp, strict byte -4 ; VA=00697636
c3_at 0x661c, 3, fstp dword [esp] ; VA=00697639
c3_at 0x661f, 1, wait ; VA=0069763C
c3_at 0x6620, 5, call near 0x4a6520 ; VA=0069763D
c3_at 0x6625, 3, mov eax, dword [byte ebp + 0x20] ; VA=00697642
c3_at 0x6628, 2, fstp dword [eax] ; VA=00697645
c3_at 0x662a, 1, wait ; VA=00697647
c3_at 0x662b, 1, pop edi ; VA=00697648
c3_at 0x662c, 1, pop esi ; VA=00697649
c3_at 0x662d, 1, pop ebx ; VA=0069764A
c3_at 0x662e, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0069764B
c3_at 0x6630, 1, pop ebp ; VA=0069764D
c3_at 0x6631, 3, ret 0x1c ; VA=0069764E
    db 0x0, 0x0, 0x0 ; trailer@00697651.GetPlayerArmyFrontCenterDirToArmyByHandle
    db 0xb6, 0x69, 0x6c, 0xaf, 0x5, 0xbd, 0x37, 0x86, 0xeb, 0x3f ; literal@00697654.GetPlayerArmyFrontCenterDirToArmyByHandle
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 0069753C before sub_00697660
c3_at 0x6643, 1, push ebp ; VA=00697660
c3_at 0x6644, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00697661
c3_at 0x6646, 1, push ebx ; VA=00697663
c3_at 0x6647, 5, call near 0x705944 ; VA=00697664
c3_at 0x664c, 3, mov edx, dword [byte ebp + 8] ; VA=00697669
c3_at 0x664f, 5, call near 0x706180 ; VA=0069766C
c3_at 0x6654, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00697671
c3_at 0x6656, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00697673
c3_at 0x6658, 2, je short 0x6976a2 ; VA=00697675
c3_at 0x665a, 3, mov eax, dword [byte ebx + 0x68] ; VA=00697677
c3_at 0x665d, 5, call near 0x78a374 ; VA=0069767A
c3_at 0x6662, 3, cmp eax, dword [byte ebp + 0xc] ; VA=0069767F
c3_at 0x6665, 2, jle short 0x6976a2 ; VA=00697682
c3_at 0x6667, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=00697684
c3_at 0x666b, 2, jne short 0x697697 ; VA=00697688
c3_at 0x666d, 3, mov edx, dword [byte ebp + 0xc] ; VA=0069768A
c3_at 0x6670, 3, mov eax, dword [byte ebx + 0x68] ; VA=0069768D
c3_at 0x6673, 5, call near 0x78a304 ; VA=00697690
c3_at 0x6678, 2, jmp short 0x6976a2 ; VA=00697695
c3_at 0x667a, 3, mov edx, dword [byte ebp + 0xc] ; VA=00697697
c3_at 0x667d, 3, mov eax, dword [byte ebx + 0x6c] ; VA=0069769A
c3_at 0x6680, 5, call near 0x78a304 ; VA=0069769D
c3_at 0x6685, 1, pop ebx ; VA=006976A2
c3_at 0x6686, 1, pop ebp ; VA=006976A3
c3_at 0x6687, 3, ret 0xc ; VA=006976A4
    db 0x90 ; Delphi code fill between installed routines before PlayerAddArmyByHandle
c3_at 0x668b, 1, push ebp ; VA=006976A8
c3_at 0x668c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006976A9
c3_at 0x668e, 1, push ebx ; VA=006976AB
c3_at 0x668f, 1, push esi ; VA=006976AC
c3_at 0x6690, 5, call near 0x705944 ; VA=006976AD
c3_at 0x6695, 3, mov edx, dword [byte ebp + 8] ; VA=006976B2
c3_at 0x6698, 5, call near 0x706180 ; VA=006976B5
c3_at 0x669d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006976BA
c3_at 0x669f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006976BC
c3_at 0x66a1, 2, je short 0x6976ee ; VA=006976BE
c3_at 0x66a3, 4, cmp byte [byte ebp + 0xc], strict byte 0 ; VA=006976C0
c3_at 0x66a7, 2, je short 0x6976db ; VA=006976C4
c3_at 0x66a9, 3, mov eax, dword [byte ebx + 0x6c] ; VA=006976C6
c3_at 0x66ac, 5, call near 0x78a27c ; VA=006976C9
c3_at 0x66b1, 3, mov eax, dword [byte ebx + 0x6c] ; VA=006976CE
c3_at 0x66b4, 5, call near 0x78a374 ; VA=006976D1
c3_at 0x66b9, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006976D6
c3_at 0x66bb, 1, dec esi ; VA=006976D8
c3_at 0x66bc, 2, jmp short 0x6976ee ; VA=006976D9
c3_at 0x66be, 3, mov eax, dword [byte ebx + 0x68] ; VA=006976DB
c3_at 0x66c1, 5, call near 0x78a27c ; VA=006976DE
c3_at 0x66c6, 3, mov eax, dword [byte ebx + 0x68] ; VA=006976E3
c3_at 0x66c9, 5, call near 0x78a374 ; VA=006976E6
c3_at 0x66ce, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006976EB
c3_at 0x66d0, 1, dec esi ; VA=006976ED
c3_at 0x66d1, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006976EE
c3_at 0x66d3, 1, pop esi ; VA=006976F0
c3_at 0x66d4, 1, pop ebx ; VA=006976F1
c3_at 0x66d5, 1, pop ebp ; VA=006976F2
c3_at 0x66d6, 3, ret 8 ; VA=006976F3
    D7_linker_align 2
c3_at 0x66db, 1, push ebp ; VA=006976F8
c3_at 0x66dc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006976F9
c3_at 0x66de, 1, push ebx ; VA=006976FB
c3_at 0x66df, 1, push esi ; VA=006976FC
c3_at 0x66e0, 1, push edi ; VA=006976FD
c3_at 0x66e1, 5, call near 0x705944 ; VA=006976FE
c3_at 0x66e6, 3, mov edx, dword [byte ebp + 8] ; VA=00697703
c3_at 0x66e9, 5, call near 0x706180 ; VA=00697706
c3_at 0x66ee, 3, or esi, strict byte 0xffffffff ; VA=0069770B
c3_at 0x66f1, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069770E
c3_at 0x66f3, 2, je short 0x69777d ; VA=00697710
c3_at 0x66f5, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=00697712
c3_at 0x66f9, 2, je short 0x697727 ; VA=00697716
c3_at 0x66fb, 3, mov edx, dword [byte ebp + 0xc] ; VA=00697718
c3_at 0x66fe, 3, mov eax, dword [byte eax + 0x6c] ; VA=0069771B
c3_at 0x6701, 5, call near 0x78a03c ; VA=0069771E
c3_at 0x6706, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00697723
c3_at 0x6708, 2, jmp short 0x697734 ; VA=00697725
c3_at 0x670a, 3, mov edx, dword [byte ebp + 0xc] ; VA=00697727
c3_at 0x670d, 3, mov eax, dword [byte eax + 0x68] ; VA=0069772A
c3_at 0x6710, 5, call near 0x78a03c ; VA=0069772D
c3_at 0x6715, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00697732
c3_at 0x6717, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00697734
c3_at 0x6719, 2, je short 0x69777d ; VA=00697736
c3_at 0x671b, 5, call near 0x705944 ; VA=00697738
c3_at 0x6720, 3, mov edx, dword [byte ebp + 0x14] ; VA=0069773D
c3_at 0x6723, 5, call near 0x7060d8 ; VA=00697740
c3_at 0x6728, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00697745
c3_at 0x672a, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=00697747
c3_at 0x672c, 2, je short 0x69777d ; VA=00697749
c3_at 0x672e, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=0069774B
c3_at 0x6730, 3, mov eax, dword [byte ebx + 8] ; VA=0069774D
c3_at 0x6733, 5, call near 0x89df38 ; VA=00697750
c3_at 0x6738, 1, inc eax ; VA=00697755
c3_at 0x6739, 2, jne short 0x697762 ; VA=00697756
c3_at 0x673b, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00697758
c3_at 0x673d, 3, mov eax, dword [byte ebx + 8] ; VA=0069775A
c3_at 0x6740, 5, call near 0x89dd90 ; VA=0069775D
c3_at 0x6745, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=00697762
c3_at 0x6749, 2, jne short 0x697771 ; VA=00697766
c3_at 0x674b, 3, mov eax, dword [byte ebp + 0xc] ; VA=00697768
c3_at 0x674e, 6, mov dword [dword edi + 0x154], eax ; VA=0069776B
c3_at 0x6754, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00697771
c3_at 0x6756, 3, mov eax, dword [byte ebx + 8] ; VA=00697773
c3_at 0x6759, 5, call near 0x89df38 ; VA=00697776
c3_at 0x675e, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0069777B
c3_at 0x6760, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0069777D
c3_at 0x6762, 1, pop edi ; VA=0069777F
c3_at 0x6763, 1, pop esi ; VA=00697780
c3_at 0x6764, 1, pop ebx ; VA=00697781
c3_at 0x6765, 1, pop ebp ; VA=00697782
c3_at 0x6766, 3, ret 0x10 ; VA=00697783
    D7_linker_align 2
c3_at 0x676b, 1, push ebp ; VA=00697788
c3_at 0x676c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00697789
c3_at 0x676e, 1, push ebx ; VA=0069778B
c3_at 0x676f, 3, mov eax, dword [byte ebp + 0x14] ; VA=0069778C
c3_at 0x6772, 5, call near 0x4058b0 ; VA=0069778F
c3_at 0x6777, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00697794
c3_at 0x6779, 1, push ebp ; VA=00697796
c3_at 0x677a, 5, push strict dword 0x6977fa ; VA=00697797
c3_at 0x677f, 3, push dword fs:[eax] ; VA=0069779C
c3_at 0x6782, 3, mov dword fs:[eax], esp ; VA=0069779F
c3_at 0x6785, 5, call near 0x705944 ; VA=006977A2
c3_at 0x678a, 3, mov edx, dword [byte ebp + 8] ; VA=006977A7
c3_at 0x678d, 5, call near 0x706180 ; VA=006977AA
c3_at 0x6792, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006977AF
c3_at 0x6794, 2, je short 0x6977e4 ; VA=006977B1
c3_at 0x6796, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=006977B3
c3_at 0x679a, 2, je short 0x6977c8 ; VA=006977B7
c3_at 0x679c, 3, mov edx, dword [byte ebp + 0xc] ; VA=006977B9
c3_at 0x679f, 3, mov eax, dword [byte eax + 0x6c] ; VA=006977BC
c3_at 0x67a2, 5, call near 0x78a03c ; VA=006977BF
c3_at 0x67a7, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006977C4
c3_at 0x67a9, 2, jmp short 0x6977d5 ; VA=006977C6
c3_at 0x67ab, 3, mov edx, dword [byte ebp + 0xc] ; VA=006977C8
c3_at 0x67ae, 3, mov eax, dword [byte eax + 0x68] ; VA=006977CB
c3_at 0x67b1, 5, call near 0x78a03c ; VA=006977CE
c3_at 0x67b6, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006977D3
c3_at 0x67b8, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006977D5
c3_at 0x67ba, 2, je short 0x6977e4 ; VA=006977D7
c3_at 0x67bc, 3, lea eax, [byte ebx + 4] ; VA=006977D9
c3_at 0x67bf, 3, mov edx, dword [byte ebp + 0x14] ; VA=006977DC
c3_at 0x67c2, 5, call near 0x405454 ; VA=006977DF
c3_at 0x67c7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006977E4
c3_at 0x67c9, 1, pop edx ; VA=006977E6
c3_at 0x67ca, 1, pop ecx ; VA=006977E7
c3_at 0x67cb, 1, pop ecx ; VA=006977E8
c3_at 0x67cc, 3, mov dword fs:[eax], edx ; VA=006977E9
c3_at 0x67cf, 5, push strict dword 0x697801 ; VA=006977EC
c3_at 0x67d4, 3, lea eax, [byte ebp + 0x14] ; VA=006977F1
c3_at 0x67d7, 5, call near 0x405400 ; VA=006977F4
c3_at 0x67dc, 1, ret ; VA=006977F9
c3_at 0x67dd, 5, jmp near 0x404d1c ; VA=006977FA
c3_at 0x67e2, 2, jmp short 0x6977f1 ; VA=006977FF
c3_at 0x67e4, 1, pop ebx ; VA=00697801
c3_at 0x67e5, 1, pop ebp ; VA=00697802
c3_at 0x67e6, 3, ret 0x10 ; VA=00697803
    D7_linker_align 2
c3_at 0x67eb, 1, push ebp ; VA=00697808
c3_at 0x67ec, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00697809
c3_at 0x67ee, 3, add esp, strict byte -0xc ; VA=0069780B
c3_at 0x67f1, 1, push ebx ; VA=0069780E
c3_at 0x67f2, 1, push esi ; VA=0069780F
c3_at 0x67f3, 3, mov esi, dword [byte ebp + 0x18] ; VA=00697810
c3_at 0x67f6, 5, call near 0x705944 ; VA=00697813
c3_at 0x67fb, 3, mov edx, dword [byte ebp + 8] ; VA=00697818
c3_at 0x67fe, 5, call near 0x706180 ; VA=0069781B
c3_at 0x6803, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00697820
c3_at 0x6805, 5, call near 0x705944 ; VA=00697822
c3_at 0x680a, 3, mov edx, dword [byte ebp + 0x10] ; VA=00697827
c3_at 0x680d, 5, call near 0x706180 ; VA=0069782A
c3_at 0x6812, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069782F
c3_at 0x6814, 2, je short 0x69785f ; VA=00697831
c3_at 0x6816, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00697833
c3_at 0x6818, 2, je short 0x69785f ; VA=00697835
c3_at 0x681a, 3, mov edx, dword [byte ebp + 0x14] ; VA=00697837
c3_at 0x681d, 1, push edx ; VA=0069783A
c3_at 0x681e, 1, push esi ; VA=0069783B
c3_at 0x681f, 3, lea edx, [byte ebp - 0xc] ; VA=0069783C
c3_at 0x6822, 1, push edx ; VA=0069783F
c3_at 0x6823, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=00697840
c3_at 0x6825, 3, mov edx, dword [byte ebp + 0xc] ; VA=00697842
c3_at 0x6828, 3, mov eax, dword [byte ebx + 0x68] ; VA=00697845
c3_at 0x682b, 5, call near 0x78c694 ; VA=00697848
c3_at 0x6830, 3, mov eax, dword [byte ebp + 0x1c] ; VA=0069784D
c3_at 0x6833, 3, mov edx, dword [byte ebp - 0xc] ; VA=00697850
c3_at 0x6836, 2, mov dword [eax], edx ; VA=00697853
c3_at 0x6838, 3, mov eax, dword [byte ebp + 0x20] ; VA=00697855
c3_at 0x683b, 3, mov edx, dword [byte ebp - 4] ; VA=00697858
c3_at 0x683e, 2, mov dword [eax], edx ; VA=0069785B
c3_at 0x6840, 2, jmp short 0x697873 ; VA=0069785D
c3_at 0x6842, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069785F
c3_at 0x6844, 2, mov dword [esi], eax ; VA=00697861
c3_at 0x6846, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00697863
c3_at 0x6849, 6, mov dword [eax], strict dword 0x3f800000 ; VA=00697866
c3_at 0x684f, 3, mov eax, dword [byte ebp + 0x20] ; VA=0069786C
c3_at 0x6852, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0069786F
c3_at 0x6854, 2, mov dword [eax], edx ; VA=00697871
c3_at 0x6856, 1, pop esi ; VA=00697873
c3_at 0x6857, 1, pop ebx ; VA=00697874
c3_at 0x6858, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00697875
c3_at 0x685a, 1, pop ebp ; VA=00697877
c3_at 0x685b, 3, ret 0x1c ; VA=00697878
    D7_linker_align 1
c3_at 0x685f, 1, push ebp ; VA=0069787C
c3_at 0x6860, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069787D
c3_at 0x6862, 1, push ecx ; VA=0069787F
c3_at 0x6863, 1, push ebx ; VA=00697880
c3_at 0x6864, 1, push esi ; VA=00697881
c3_at 0x6865, 5, call near 0x705944 ; VA=00697882
c3_at 0x686a, 3, mov edx, dword [byte ebp + 8] ; VA=00697887
c3_at 0x686d, 5, call near 0x706180 ; VA=0069788A
c3_at 0x6872, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069788F
c3_at 0x6874, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00697891
c3_at 0x6876, 2, je short 0x6978d0 ; VA=00697893
c3_at 0x6878, 3, mov edx, dword [byte ebp + 0xc] ; VA=00697895
c3_at 0x687b, 3, mov eax, dword [byte ebx + 0x68] ; VA=00697898
c3_at 0x687e, 5, call near 0x78a03c ; VA=0069789B
c3_at 0x6883, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006978A0
c3_at 0x6885, 3, mov edx, dword [byte ebp + 0x10] ; VA=006978A2
c3_at 0x6888, 3, mov eax, dword [byte ebx + 0x6c] ; VA=006978A5
c3_at 0x688b, 5, call near 0x78a03c ; VA=006978A8
c3_at 0x6890, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006978AD
c3_at 0x6892, 2, je short 0x6978c9 ; VA=006978AF
c3_at 0x6894, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006978B1
c3_at 0x6896, 2, je short 0x6978c9 ; VA=006978B3
c3_at 0x6898, 3, mov ecx, dword [byte ebp + 0x10] ; VA=006978B5
c3_at 0x689b, 3, mov edx, dword [byte ebp + 0xc] ; VA=006978B8
c3_at 0x689e, 3, mov eax, dword [byte ebx + 0x68] ; VA=006978BB
c3_at 0x68a1, 5, call near 0x78c60c ; VA=006978BE
c3_at 0x68a6, 3, fstp dword [byte ebp - 4] ; VA=006978C3
c3_at 0x68a9, 1, wait ; VA=006978C6
c3_at 0x68aa, 2, jmp short 0x6978d5 ; VA=006978C7
c3_at 0x68ac, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006978C9
c3_at 0x68ae, 3, mov dword [byte ebp - 4], eax ; VA=006978CB
c3_at 0x68b1, 2, jmp short 0x6978d5 ; VA=006978CE
c3_at 0x68b3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006978D0
c3_at 0x68b5, 3, mov dword [byte ebp - 4], eax ; VA=006978D2
c3_at 0x68b8, 3, fld dword [byte ebp - 4] ; VA=006978D5
c3_at 0x68bb, 1, pop esi ; VA=006978D8
c3_at 0x68bc, 1, pop ebx ; VA=006978D9
c3_at 0x68bd, 1, pop ecx ; VA=006978DA
c3_at 0x68be, 1, pop ebp ; VA=006978DB
c3_at 0x68bf, 3, ret 0xc ; VA=006978DC
    D7_linker_align 1
c3_at 0x68c3, 1, push ebp ; VA=006978E0
c3_at 0x68c4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006978E1
c3_at 0x68c6, 1, push ebx ; VA=006978E3
c3_at 0x68c7, 5, call near 0x705944 ; VA=006978E4
c3_at 0x68cc, 3, mov edx, dword [byte ebp + 8] ; VA=006978E9
c3_at 0x68cf, 5, call near 0x706180 ; VA=006978EC
c3_at 0x68d4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006978F1
c3_at 0x68d6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006978F3
c3_at 0x68d8, 2, je short 0x69790d ; VA=006978F5
c3_at 0x68da, 3, push dword [byte ebp + 0x14] ; VA=006978F7
c3_at 0x68dd, 3, mov ecx, dword [byte ebp + 0x10] ; VA=006978FA
c3_at 0x68e0, 3, mov edx, dword [byte ebp + 0xc] ; VA=006978FD
c3_at 0x68e3, 3, mov eax, dword [byte ebx + 0x68] ; VA=00697900
c3_at 0x68e6, 5, call near 0x78d2a4 ; VA=00697903
c3_at 0x68eb, 3, and eax, strict byte 0x7f ; VA=00697908
c3_at 0x68ee, 2, jmp short 0x69790f ; VA=0069790B
c3_at 0x68f0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069790D
c3_at 0x68f2, 1, pop ebx ; VA=0069790F
c3_at 0x68f3, 1, pop ebp ; VA=00697910
c3_at 0x68f4, 3, ret 0x10 ; VA=00697911
c3_at 0x68f7, 1, push ebp ; VA=00697914
c3_at 0x68f8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00697915
c3_at 0x68fa, 3, add esp, strict byte -0x24 ; VA=00697917
c3_at 0x68fd, 1, push ebx ; VA=0069791A
c3_at 0x68fe, 1, push esi ; VA=0069791B
c3_at 0x68ff, 1, push edi ; VA=0069791C
c3_at 0x6900, 3, mov edi, dword [byte ebp + 0x14] ; VA=0069791D
c3_at 0x6903, 5, call near 0x705944 ; VA=00697920
c3_at 0x6908, 3, mov edx, dword [byte ebp + 8] ; VA=00697925
c3_at 0x690b, 5, call near 0x706180 ; VA=00697928
c3_at 0x6910, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069792D
c3_at 0x6912, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069792F
c3_at 0x6914, 2, mov dword [edi], eax ; VA=00697931
c3_at 0x6916, 3, mov eax, dword [byte ebp + 0x18] ; VA=00697933
c3_at 0x6919, 6, mov dword [eax], strict dword 0x3f800000 ; VA=00697936
c3_at 0x691f, 3, mov eax, dword [byte ebp + 0x1c] ; VA=0069793C
c3_at 0x6922, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0069793F
c3_at 0x6924, 2, mov dword [eax], edx ; VA=00697941
c3_at 0x6926, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00697943
c3_at 0x6928, 6, je near 0x6979fd ; VA=00697945
c3_at 0x692e, 3, mov edx, dword [byte ebp + 0xc] ; VA=0069794B
c3_at 0x6931, 3, mov eax, dword [byte ebx + 0x68] ; VA=0069794E
c3_at 0x6934, 5, call near 0x78a03c ; VA=00697951
c3_at 0x6939, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00697956
c3_at 0x693b, 3, mov edx, dword [byte ebp + 0x10] ; VA=00697958
c3_at 0x693e, 3, mov eax, dword [byte ebx + 0x6c] ; VA=0069795B
c3_at 0x6941, 5, call near 0x78a03c ; VA=0069795E
c3_at 0x6946, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00697963
c3_at 0x6948, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00697965
c3_at 0x694a, 6, je near 0x6979fd ; VA=00697967
c3_at 0x6950, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069796D
c3_at 0x6952, 6, je near 0x6979fd ; VA=0069796F
c3_at 0x6958, 3, lea edx, [byte ebp - 0x18] ; VA=00697975
c3_at 0x695b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00697978
c3_at 0x695d, 5, call near 0x789cdc ; VA=0069797A
c3_at 0x6962, 3, lea eax, [byte ebp - 0x18] ; VA=0069797F
c3_at 0x6965, 1, push eax ; VA=00697982
c3_at 0x6966, 3, lea edx, [byte ebp - 0x24] ; VA=00697983
c3_at 0x6969, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00697986
c3_at 0x696b, 5, call near 0x789cdc ; VA=00697988
c3_at 0x6970, 3, lea eax, [byte ebp - 0x24] ; VA=0069798D
c3_at 0x6973, 3, lea ecx, [byte ebp - 0xc] ; VA=00697990
c3_at 0x6976, 1, pop edx ; VA=00697993
c3_at 0x6977, 5, call near 0x4a2504 ; VA=00697994
c3_at 0x697c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00697999
c3_at 0x697e, 3, mov dword [byte ebp - 8], eax ; VA=0069799B
c3_at 0x6981, 3, lea eax, [byte ebp - 0xc] ; VA=0069799E
c3_at 0x6984, 5, call near 0x4a31fc ; VA=006979A1
c3_at 0x6989, 6, db 0xdb,0x2d,0x08,0x7a,0x69,0x00 ; VA=006979A6 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x698f, 2, fcompp ; VA=006979AC
c3_at 0x6991, 2, fnstsw ax ; VA=006979AE
c3_at 0x6993, 1, sahf ; VA=006979B0
c3_at 0x6994, 2, jae short 0x6979bd ; VA=006979B1
c3_at 0x6996, 3, lea eax, [byte ebp - 0xc] ; VA=006979B3
c3_at 0x6999, 5, call near 0x4a328c ; VA=006979B6
c3_at 0x699e, 2, jmp short 0x6979d3 ; VA=006979BB
c3_at 0x69a0, 5, mov eax, dword [dword 0x8fc834] ; VA=006979BD
c3_at 0x69a5, 2, mov edx, dword [eax] ; VA=006979C2
c3_at 0x69a7, 3, mov dword [byte ebp - 0xc], edx ; VA=006979C4
c3_at 0x69aa, 3, mov edx, dword [byte eax + 4] ; VA=006979C7
c3_at 0x69ad, 3, mov dword [byte ebp - 8], edx ; VA=006979CA
c3_at 0x69b0, 3, mov edx, dword [byte eax + 8] ; VA=006979CD
c3_at 0x69b3, 3, mov dword [byte ebp - 4], edx ; VA=006979D0
c3_at 0x69b6, 3, mov eax, dword [byte ebp - 0xc] ; VA=006979D3
c3_at 0x69b9, 2, mov dword [edi], eax ; VA=006979D6
c3_at 0x69bb, 3, mov eax, dword [byte ebp + 0x18] ; VA=006979D8
c3_at 0x69be, 3, mov edx, dword [byte ebp - 4] ; VA=006979DB
c3_at 0x69c1, 2, mov dword [eax], edx ; VA=006979DE
c3_at 0x69c3, 3, push dword [byte ebp - 0xc] ; VA=006979E0
c3_at 0x69c6, 3, push dword [byte ebp - 4] ; VA=006979E3
c3_at 0x69c9, 5, call near 0x50dbf0 ; VA=006979E6
c3_at 0x69ce, 3, add esp, strict byte -4 ; VA=006979EB
c3_at 0x69d1, 3, fstp dword [esp] ; VA=006979EE
c3_at 0x69d4, 1, wait ; VA=006979F1
c3_at 0x69d5, 5, call near 0x4a6520 ; VA=006979F2
c3_at 0x69da, 3, mov eax, dword [byte ebp + 0x1c] ; VA=006979F7
c3_at 0x69dd, 2, fstp dword [eax] ; VA=006979FA
c3_at 0x69df, 1, wait ; VA=006979FC
c3_at 0x69e0, 1, pop edi ; VA=006979FD
c3_at 0x69e1, 1, pop esi ; VA=006979FE
c3_at 0x69e2, 1, pop ebx ; VA=006979FF
c3_at 0x69e3, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00697A00
c3_at 0x69e5, 1, pop ebp ; VA=00697A02
c3_at 0x69e6, 3, ret 0x18 ; VA=00697A03
    db 0x0, 0x0 ; trailer@00697a06.GetPlayerArmyDirectionToEnemyArmyByHandle
    db 0xb6, 0x69, 0x6c, 0xaf, 0x5, 0xbd, 0x37, 0x86, 0xeb, 0x3f ; literal@00697a08.GetPlayerArmyDirectionToEnemyArmyByHandle
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00697914 before GetPlayerArmyDirectPathToEnemyArmy
c3_at 0x69f7, 1, push ebp ; VA=00697A14
c3_at 0x69f8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00697A15
c3_at 0x69fa, 5, call near 0x705944 ; VA=00697A17
c3_at 0x69ff, 3, mov edx, dword [byte ebp + 8] ; VA=00697A1C
c3_at 0x6a02, 5, call near 0x706180 ; VA=00697A1F
c3_at 0x6a07, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00697A24
c3_at 0x6a09, 2, je short 0x697a38 ; VA=00697A26
c3_at 0x6a0b, 3, mov ecx, dword [byte ebp + 0x10] ; VA=00697A28
c3_at 0x6a0e, 3, mov edx, dword [byte ebp + 0xc] ; VA=00697A2B
c3_at 0x6a11, 3, mov eax, dword [byte eax + 0x68] ; VA=00697A2E
c3_at 0x6a14, 5, call near 0x78d52c ; VA=00697A31
c3_at 0x6a19, 2, jmp short 0x697a3a ; VA=00697A36
c3_at 0x6a1b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00697A38
c3_at 0x6a1d, 1, pop ebp ; VA=00697A3A
c3_at 0x6a1e, 3, ret 0xc ; VA=00697A3B
    D7_linker_align 2
c3_at 0x6a23, 1, push ebp ; VA=00697A40
c3_at 0x6a24, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00697A41
c3_at 0x6a26, 1, push ecx ; VA=00697A43
c3_at 0x6a27, 5, call near 0x705944 ; VA=00697A44
c3_at 0x6a2c, 3, mov edx, dword [byte ebp + 8] ; VA=00697A49
c3_at 0x6a2f, 5, call near 0x706180 ; VA=00697A4C
c3_at 0x6a34, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00697A51
c3_at 0x6a36, 2, je short 0x697a69 ; VA=00697A53
c3_at 0x6a38, 3, mov ecx, dword [byte ebp + 0x10] ; VA=00697A55
c3_at 0x6a3b, 3, mov edx, dword [byte ebp + 0xc] ; VA=00697A58
c3_at 0x6a3e, 3, mov eax, dword [byte eax + 0x68] ; VA=00697A5B
c3_at 0x6a41, 5, call near 0x78ced4 ; VA=00697A5E
c3_at 0x6a46, 3, fstp dword [byte ebp - 4] ; VA=00697A63
c3_at 0x6a49, 1, wait ; VA=00697A66
c3_at 0x6a4a, 2, jmp short 0x697a6e ; VA=00697A67
c3_at 0x6a4c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00697A69
c3_at 0x6a4e, 3, mov dword [byte ebp - 4], eax ; VA=00697A6B
c3_at 0x6a51, 3, fld dword [byte ebp - 4] ; VA=00697A6E
c3_at 0x6a54, 1, pop ecx ; VA=00697A71
c3_at 0x6a55, 1, pop ebp ; VA=00697A72
c3_at 0x6a56, 3, ret 0xc ; VA=00697A73
    D7_linker_align 2
c3_at 0x6a5b, 1, push ebp ; VA=00697A78
c3_at 0x6a5c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00697A79
c3_at 0x6a5e, 3, add esp, strict byte -0x18 ; VA=00697A7B
c3_at 0x6a61, 1, push ebx ; VA=00697A7E
c3_at 0x6a62, 1, push esi ; VA=00697A7F
c3_at 0x6a63, 1, push edi ; VA=00697A80
c3_at 0x6a64, 3, mov edi, dword [byte ebp + 0x14] ; VA=00697A81
c3_at 0x6a67, 5, call near 0x705944 ; VA=00697A84
c3_at 0x6a6c, 3, mov edx, dword [byte ebp + 8] ; VA=00697A89
c3_at 0x6a6f, 5, call near 0x706180 ; VA=00697A8C
c3_at 0x6a74, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00697A91
c3_at 0x6a76, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00697A93
c3_at 0x6a78, 2, mov dword [edi], eax ; VA=00697A95
c3_at 0x6a7a, 3, mov eax, dword [byte ebp + 0x18] ; VA=00697A97
c3_at 0x6a7d, 6, mov dword [eax], strict dword 0x3f800000 ; VA=00697A9A
c3_at 0x6a83, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00697AA0
c3_at 0x6a86, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00697AA3
c3_at 0x6a88, 2, mov dword [eax], edx ; VA=00697AA5
c3_at 0x6a8a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00697AA7
c3_at 0x6a8c, 6, je near 0x697b54 ; VA=00697AA9
c3_at 0x6a92, 3, mov edx, dword [byte ebp + 0xc] ; VA=00697AAF
c3_at 0x6a95, 3, mov eax, dword [byte ebx + 0x68] ; VA=00697AB2
c3_at 0x6a98, 5, call near 0x78a03c ; VA=00697AB5
c3_at 0x6a9d, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00697ABA
c3_at 0x6a9f, 3, mov edx, dword [byte ebp + 0x10] ; VA=00697ABC
c3_at 0x6aa2, 3, mov eax, dword [byte ebx + 0x6c] ; VA=00697ABF
c3_at 0x6aa5, 5, call near 0x78a03c ; VA=00697AC2
c3_at 0x6aaa, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00697AC7
c3_at 0x6aac, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00697AC9
c3_at 0x6aae, 6, je near 0x697b54 ; VA=00697ACB
c3_at 0x6ab4, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00697AD1
c3_at 0x6ab6, 2, je short 0x697b54 ; VA=00697AD3
c3_at 0x6ab8, 3, lea edx, [byte ebp - 0x18] ; VA=00697AD5
c3_at 0x6abb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00697AD8
c3_at 0x6abd, 5, call near 0x789cdc ; VA=00697ADA
c3_at 0x6ac2, 3, lea edx, [byte ebp - 0x18] ; VA=00697ADF
c3_at 0x6ac5, 3, lea ecx, [byte ebp - 0xc] ; VA=00697AE2
c3_at 0x6ac8, 6, lea eax, [dword esi + 0x84] ; VA=00697AE5
c3_at 0x6ace, 5, call near 0x4a2504 ; VA=00697AEB
c3_at 0x6ad3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00697AF0
c3_at 0x6ad5, 3, mov dword [byte ebp - 8], eax ; VA=00697AF2
c3_at 0x6ad8, 3, lea eax, [byte ebp - 0xc] ; VA=00697AF5
c3_at 0x6adb, 5, call near 0x4a31fc ; VA=00697AF8
c3_at 0x6ae0, 6, db 0xdb,0x2d,0x60,0x7b,0x69,0x00 ; VA=00697AFD OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x6ae6, 2, fcompp ; VA=00697B03
c3_at 0x6ae8, 2, fnstsw ax ; VA=00697B05
c3_at 0x6aea, 1, sahf ; VA=00697B07
c3_at 0x6aeb, 2, jae short 0x697b14 ; VA=00697B08
c3_at 0x6aed, 3, lea eax, [byte ebp - 0xc] ; VA=00697B0A
c3_at 0x6af0, 5, call near 0x4a328c ; VA=00697B0D
c3_at 0x6af5, 2, jmp short 0x697b2a ; VA=00697B12
c3_at 0x6af7, 5, mov eax, dword [dword 0x8fc834] ; VA=00697B14
c3_at 0x6afc, 2, mov edx, dword [eax] ; VA=00697B19
c3_at 0x6afe, 3, mov dword [byte ebp - 0xc], edx ; VA=00697B1B
c3_at 0x6b01, 3, mov edx, dword [byte eax + 4] ; VA=00697B1E
c3_at 0x6b04, 3, mov dword [byte ebp - 8], edx ; VA=00697B21
c3_at 0x6b07, 3, mov edx, dword [byte eax + 8] ; VA=00697B24
c3_at 0x6b0a, 3, mov dword [byte ebp - 4], edx ; VA=00697B27
c3_at 0x6b0d, 3, mov eax, dword [byte ebp - 0xc] ; VA=00697B2A
c3_at 0x6b10, 2, mov dword [edi], eax ; VA=00697B2D
c3_at 0x6b12, 3, mov eax, dword [byte ebp + 0x18] ; VA=00697B2F
c3_at 0x6b15, 3, mov edx, dword [byte ebp - 4] ; VA=00697B32
c3_at 0x6b18, 2, mov dword [eax], edx ; VA=00697B35
c3_at 0x6b1a, 3, push dword [byte ebp - 0xc] ; VA=00697B37
c3_at 0x6b1d, 3, push dword [byte ebp - 4] ; VA=00697B3A
c3_at 0x6b20, 5, call near 0x50dbf0 ; VA=00697B3D
c3_at 0x6b25, 3, add esp, strict byte -4 ; VA=00697B42
c3_at 0x6b28, 3, fstp dword [esp] ; VA=00697B45
c3_at 0x6b2b, 1, wait ; VA=00697B48
c3_at 0x6b2c, 5, call near 0x4a6520 ; VA=00697B49
c3_at 0x6b31, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00697B4E
c3_at 0x6b34, 2, fstp dword [eax] ; VA=00697B51
c3_at 0x6b36, 1, wait ; VA=00697B53
c3_at 0x6b37, 1, pop edi ; VA=00697B54
c3_at 0x6b38, 1, pop esi ; VA=00697B55
c3_at 0x6b39, 1, pop ebx ; VA=00697B56
c3_at 0x6b3a, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00697B57
c3_at 0x6b3c, 1, pop ebp ; VA=00697B59
c3_at 0x6b3d, 3, ret 0x18 ; VA=00697B5A
    db 0x0, 0x0, 0x0 ; trailer@00697b5d.GetPlayerArmyFrontCenterDirToEnemyArmyByHandle
    db 0xb6, 0x69, 0x6c, 0xaf, 0x5, 0xbd, 0x37, 0x86, 0xeb, 0x3f ; literal@00697b60.GetPlayerArmyFrontCenterDirToEnemyArmyByHandle
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00697A78 before GetPlayerArmyDistAndDirToEnemyArmyByHandle
c3_at 0x6b4f, 1, push ebp ; VA=00697B6C
c3_at 0x6b50, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00697B6D
c3_at 0x6b52, 3, add esp, strict byte -0xc ; VA=00697B6F
c3_at 0x6b55, 1, push ebx ; VA=00697B72
c3_at 0x6b56, 1, push esi ; VA=00697B73
c3_at 0x6b57, 3, mov esi, dword [byte ebp + 0x18] ; VA=00697B74
c3_at 0x6b5a, 3, mov ebx, dword [byte ebp + 0x14] ; VA=00697B77
c3_at 0x6b5d, 5, call near 0x705944 ; VA=00697B7A
c3_at 0x6b62, 3, mov edx, dword [byte ebp + 8] ; VA=00697B7F
c3_at 0x6b65, 5, call near 0x706180 ; VA=00697B82
c3_at 0x6b6a, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00697B87
c3_at 0x6b6c, 2, je short 0x697bad ; VA=00697B89
c3_at 0x6b6e, 1, push ebx ; VA=00697B8B
c3_at 0x6b6f, 3, lea edx, [byte ebp - 0xc] ; VA=00697B8C
c3_at 0x6b72, 1, push edx ; VA=00697B8F
c3_at 0x6b73, 3, mov ecx, dword [byte ebp + 0x10] ; VA=00697B90
c3_at 0x6b76, 3, mov edx, dword [byte ebp + 0xc] ; VA=00697B93
c3_at 0x6b79, 3, mov eax, dword [byte eax + 0x68] ; VA=00697B96
c3_at 0x6b7c, 5, call near 0x78c888 ; VA=00697B99
c3_at 0x6b81, 3, mov eax, dword [byte ebp - 0xc] ; VA=00697B9E
c3_at 0x6b84, 2, mov dword [esi], eax ; VA=00697BA1
c3_at 0x6b86, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00697BA3
c3_at 0x6b89, 3, mov edx, dword [byte ebp - 4] ; VA=00697BA6
c3_at 0x6b8c, 2, mov dword [eax], edx ; VA=00697BA9
c3_at 0x6b8e, 2, jmp short 0x697bbe ; VA=00697BAB
c3_at 0x6b90, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00697BAD
c3_at 0x6b92, 2, mov dword [ebx], eax ; VA=00697BAF
c3_at 0x6b94, 6, mov dword [esi], strict dword 0x3f800000 ; VA=00697BB1
c3_at 0x6b9a, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00697BB7
c3_at 0x6b9d, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00697BBA
c3_at 0x6b9f, 2, mov dword [eax], edx ; VA=00697BBC
c3_at 0x6ba1, 1, pop esi ; VA=00697BBE
c3_at 0x6ba2, 1, pop ebx ; VA=00697BBF
c3_at 0x6ba3, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00697BC0
c3_at 0x6ba5, 1, pop ebp ; VA=00697BC2
c3_at 0x6ba6, 3, ret 0x18 ; VA=00697BC3
    D7_linker_align 2
c3_at 0x6bab, 1, push ebp ; VA=00697BC8
c3_at 0x6bac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00697BC9
c3_at 0x6bae, 3, add esp, strict byte -0xc ; VA=00697BCB
c3_at 0x6bb1, 5, call near 0x705944 ; VA=00697BCE
c3_at 0x6bb6, 3, mov edx, dword [byte ebp + 8] ; VA=00697BD3
c3_at 0x6bb9, 5, call near 0x706180 ; VA=00697BD6
c3_at 0x6bbe, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00697BDB
c3_at 0x6bc0, 2, je short 0x697c2d ; VA=00697BDD
c3_at 0x6bc2, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=00697BDF
c3_at 0x6bc6, 2, jne short 0x697bf2 ; VA=00697BE3
c3_at 0x6bc8, 3, mov edx, dword [byte ebp + 0xc] ; VA=00697BE5
c3_at 0x6bcb, 3, mov eax, dword [byte eax + 0x68] ; VA=00697BE8
c3_at 0x6bce, 5, call near 0x78a03c ; VA=00697BEB
c3_at 0x6bd3, 2, jmp short 0x697bfd ; VA=00697BF0
c3_at 0x6bd5, 3, mov edx, dword [byte ebp + 0xc] ; VA=00697BF2
c3_at 0x6bd8, 3, mov eax, dword [byte eax + 0x6c] ; VA=00697BF5
c3_at 0x6bdb, 5, call near 0x78a03c ; VA=00697BF8
c3_at 0x6be0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00697BFD
c3_at 0x6be2, 2, je short 0x697c2d ; VA=00697BFF
c3_at 0x6be4, 3, mov edx, dword [byte ebp + 0x14] ; VA=00697C01
c3_at 0x6be7, 3, mov dword [byte ebp - 0xc], edx ; VA=00697C04
c3_at 0x6bea, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00697C07
c3_at 0x6bec, 3, mov dword [byte ebp - 8], edx ; VA=00697C09
c3_at 0x6bef, 3, mov edx, dword [byte ebp + 0x18] ; VA=00697C0C
c3_at 0x6bf2, 3, mov dword [byte ebp - 4], edx ; VA=00697C0F
c3_at 0x6bf5, 3, mov edx, dword [byte ebp - 0xc] ; VA=00697C12
c3_at 0x6bf8, 6, mov dword [dword eax + 0x90], edx ; VA=00697C15
c3_at 0x6bfe, 3, mov edx, dword [byte ebp - 8] ; VA=00697C1B
c3_at 0x6c01, 6, mov dword [dword eax + 0x94], edx ; VA=00697C1E
c3_at 0x6c07, 3, mov edx, dword [byte ebp - 4] ; VA=00697C24
c3_at 0x6c0a, 6, mov dword [dword eax + 0x98], edx ; VA=00697C27
c3_at 0x6c10, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00697C2D
c3_at 0x6c12, 1, pop ebp ; VA=00697C2F
c3_at 0x6c13, 3, ret 0x14 ; VA=00697C30
    D7_linker_align 1
c3_at 0x6c17, 1, push ebp ; VA=00697C34
c3_at 0x6c18, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00697C35
c3_at 0x6c1a, 3, add esp, strict byte -0xc ; VA=00697C37
c3_at 0x6c1d, 5, call near 0x705944 ; VA=00697C3A
c3_at 0x6c22, 3, mov edx, dword [byte ebp + 8] ; VA=00697C3F
c3_at 0x6c25, 5, call near 0x706180 ; VA=00697C42
c3_at 0x6c2a, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00697C47
c3_at 0x6c2c, 2, je short 0x697c98 ; VA=00697C49
c3_at 0x6c2e, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=00697C4B
c3_at 0x6c32, 2, jne short 0x697c5e ; VA=00697C4F
c3_at 0x6c34, 3, mov edx, dword [byte ebp + 0xc] ; VA=00697C51
c3_at 0x6c37, 3, mov eax, dword [byte eax + 0x68] ; VA=00697C54
c3_at 0x6c3a, 5, call near 0x78a03c ; VA=00697C57
c3_at 0x6c3f, 2, jmp short 0x697c69 ; VA=00697C5C
c3_at 0x6c41, 3, mov edx, dword [byte ebp + 0xc] ; VA=00697C5E
c3_at 0x6c44, 3, mov eax, dword [byte eax + 0x6c] ; VA=00697C61
c3_at 0x6c47, 5, call near 0x78a03c ; VA=00697C64
c3_at 0x6c4c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00697C69
c3_at 0x6c4e, 2, je short 0x697c98 ; VA=00697C6B
c3_at 0x6c50, 6, mov edx, dword [dword eax + 0x90] ; VA=00697C6D
c3_at 0x6c56, 3, mov dword [byte ebp - 0xc], edx ; VA=00697C73
c3_at 0x6c59, 6, mov edx, dword [dword eax + 0x94] ; VA=00697C76
c3_at 0x6c5f, 3, mov dword [byte ebp - 8], edx ; VA=00697C7C
c3_at 0x6c62, 6, mov edx, dword [dword eax + 0x98] ; VA=00697C7F
c3_at 0x6c68, 3, mov dword [byte ebp - 4], edx ; VA=00697C85
c3_at 0x6c6b, 3, mov eax, dword [byte ebp + 0x14] ; VA=00697C88
c3_at 0x6c6e, 3, mov edx, dword [byte ebp - 0xc] ; VA=00697C8B
c3_at 0x6c71, 2, mov dword [eax], edx ; VA=00697C8E
c3_at 0x6c73, 3, mov eax, dword [byte ebp + 0x18] ; VA=00697C90
c3_at 0x6c76, 3, mov edx, dword [byte ebp - 4] ; VA=00697C93
c3_at 0x6c79, 2, mov dword [eax], edx ; VA=00697C96
c3_at 0x6c7b, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00697C98
c3_at 0x6c7d, 1, pop ebp ; VA=00697C9A
c3_at 0x6c7e, 3, ret 0x14 ; VA=00697C9B
    D7_linker_align 2
c3_at 0x6c83, 1, push ebp ; VA=00697CA0
c3_at 0x6c84, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00697CA1
c3_at 0x6c86, 3, add esp, strict byte -0xc ; VA=00697CA3
c3_at 0x6c89, 1, push ebx ; VA=00697CA6
c3_at 0x6c8a, 5, call near 0x705944 ; VA=00697CA7
c3_at 0x6c8f, 3, mov edx, dword [byte ebp + 8] ; VA=00697CAC
c3_at 0x6c92, 5, call near 0x706180 ; VA=00697CAF
c3_at 0x6c97, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00697CB4
c3_at 0x6c99, 5, call near 0x705944 ; VA=00697CB6
c3_at 0x6c9e, 3, mov edx, dword [byte ebp + 0x10] ; VA=00697CBB
c3_at 0x6ca1, 5, call near 0x706180 ; VA=00697CBE
c3_at 0x6ca6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00697CC3
c3_at 0x6ca8, 2, je short 0x697ce6 ; VA=00697CC5
c3_at 0x6caa, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00697CC7
c3_at 0x6cac, 2, je short 0x697ce6 ; VA=00697CC9
c3_at 0x6cae, 3, mov edx, dword [byte ebp + 0x14] ; VA=00697CCB
c3_at 0x6cb1, 1, push edx ; VA=00697CCE
c3_at 0x6cb2, 3, lea edx, [byte ebp + 0x18] ; VA=00697CCF
c3_at 0x6cb5, 1, push edx ; VA=00697CD2
c3_at 0x6cb6, 3, lea edx, [byte ebp - 0xc] ; VA=00697CD3
c3_at 0x6cb9, 1, push edx ; VA=00697CD6
c3_at 0x6cba, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=00697CD7
c3_at 0x6cbc, 3, mov edx, dword [byte ebp + 0xc] ; VA=00697CD9
c3_at 0x6cbf, 3, mov eax, dword [byte ebx + 0x68] ; VA=00697CDC
c3_at 0x6cc2, 5, call near 0x78ca78 ; VA=00697CDF
c3_at 0x6cc7, 2, jmp short 0x697ceb ; VA=00697CE4
c3_at 0x6cc9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00697CE6
c3_at 0x6ccb, 3, mov dword [byte ebp + 0x18], eax ; VA=00697CE8
c3_at 0x6cce, 1, pop ebx ; VA=00697CEB
c3_at 0x6ccf, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00697CEC
c3_at 0x6cd1, 1, pop ebp ; VA=00697CEE
c3_at 0x6cd2, 3, ret 0x1c ; VA=00697CEF
    D7_linker_align 2
c3_at 0x6cd7, 1, push ebp ; VA=00697CF4
c3_at 0x6cd8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00697CF5
c3_at 0x6cda, 3, add esp, strict byte -0xc ; VA=00697CF7
c3_at 0x6cdd, 1, push ebx ; VA=00697CFA
c3_at 0x6cde, 1, push esi ; VA=00697CFB
c3_at 0x6cdf, 3, mov esi, dword [byte ebp + 0x18] ; VA=00697CFC
c3_at 0x6ce2, 3, mov ebx, dword [byte ebp + 0x14] ; VA=00697CFF
c3_at 0x6ce5, 5, call near 0x705944 ; VA=00697D02
c3_at 0x6cea, 3, mov edx, dword [byte ebp + 8] ; VA=00697D07
c3_at 0x6ced, 5, call near 0x706180 ; VA=00697D0A
c3_at 0x6cf2, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00697D0F
c3_at 0x6cf4, 2, je short 0x697d35 ; VA=00697D11
c3_at 0x6cf6, 1, push ebx ; VA=00697D13
c3_at 0x6cf7, 3, lea edx, [byte ebp - 0xc] ; VA=00697D14
c3_at 0x6cfa, 1, push edx ; VA=00697D17
c3_at 0x6cfb, 3, mov ecx, dword [byte ebp + 0x10] ; VA=00697D18
c3_at 0x6cfe, 3, mov edx, dword [byte ebp + 0xc] ; VA=00697D1B
c3_at 0x6d01, 3, mov eax, dword [byte eax + 0x68] ; VA=00697D1E
c3_at 0x6d04, 5, call near 0x78cc6c ; VA=00697D21
c3_at 0x6d09, 3, mov eax, dword [byte ebp - 0xc] ; VA=00697D26
c3_at 0x6d0c, 2, mov dword [esi], eax ; VA=00697D29
c3_at 0x6d0e, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00697D2B
c3_at 0x6d11, 3, mov edx, dword [byte ebp - 4] ; VA=00697D2E
c3_at 0x6d14, 2, mov dword [eax], edx ; VA=00697D31
c3_at 0x6d16, 2, jmp short 0x697d46 ; VA=00697D33
c3_at 0x6d18, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00697D35
c3_at 0x6d1a, 2, mov dword [ebx], eax ; VA=00697D37
c3_at 0x6d1c, 6, mov dword [esi], strict dword 0x3f800000 ; VA=00697D39
c3_at 0x6d22, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00697D3F
c3_at 0x6d25, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00697D42
c3_at 0x6d27, 2, mov dword [eax], edx ; VA=00697D44
c3_at 0x6d29, 1, pop esi ; VA=00697D46
c3_at 0x6d2a, 1, pop ebx ; VA=00697D47
c3_at 0x6d2b, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00697D48
c3_at 0x6d2d, 1, pop ebp ; VA=00697D4A
c3_at 0x6d2e, 3, ret 0x18 ; VA=00697D4B
    D7_linker_align 2
c3_at 0x6d33, 1, push ecx ; VA=00697D50
c3_at 0x6d34, 5, call near 0x705944 ; VA=00697D51
c3_at 0x6d39, 5, call near 0x705dbc ; VA=00697D56
c3_at 0x6d3e, 3, mov eax, dword [byte eax + 0x74] ; VA=00697D5B
c3_at 0x6d41, 3, mov eax, dword [byte eax + 0x48] ; VA=00697D5E
c3_at 0x6d44, 3, mov dword [esp], eax ; VA=00697D61
c3_at 0x6d47, 3, fld dword [esp] ; VA=00697D64
c3_at 0x6d4a, 1, pop edx ; VA=00697D67
c3_at 0x6d4b, 1, ret ; VA=00697D68
    D7_linker_align 3
c3_at 0x6d4f, 1, push ebp ; VA=00697D6C
c3_at 0x6d50, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00697D6D
c3_at 0x6d52, 3, add esp, strict byte -0x1c ; VA=00697D6F
c3_at 0x6d55, 1, push ebx ; VA=00697D72
c3_at 0x6d56, 1, push esi ; VA=00697D73
c3_at 0x6d57, 5, call near 0x705944 ; VA=00697D74
c3_at 0x6d5c, 3, mov edx, dword [byte ebp + 8] ; VA=00697D79
c3_at 0x6d5f, 5, call near 0x706180 ; VA=00697D7C
c3_at 0x6d64, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00697D81
c3_at 0x6d66, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00697D83
c3_at 0x6d68, 2, je short 0x697dfc ; VA=00697D85
c3_at 0x6d6a, 3, mov edx, dword [byte ebp + 0xc] ; VA=00697D87
c3_at 0x6d6d, 3, mov eax, dword [byte ebx + 0x68] ; VA=00697D8A
c3_at 0x6d70, 5, call near 0x78a03c ; VA=00697D8D
c3_at 0x6d75, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00697D92
c3_at 0x6d77, 3, mov edx, dword [byte ebp + 0x10] ; VA=00697D94
c3_at 0x6d7a, 3, mov eax, dword [byte ebx + 0x6c] ; VA=00697D97
c3_at 0x6d7d, 5, call near 0x78a03c ; VA=00697D9A
c3_at 0x6d82, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00697D9F
c3_at 0x6d84, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00697DA1
c3_at 0x6d86, 2, je short 0x697e00 ; VA=00697DA3
c3_at 0x6d88, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00697DA5
c3_at 0x6d8a, 2, je short 0x697e00 ; VA=00697DA7
c3_at 0x6d8c, 3, mov eax, dword [byte esi + 8] ; VA=00697DA9
c3_at 0x6d8f, 4, cmp dword [byte eax + 0xc], strict byte 0 ; VA=00697DAC
c3_at 0x6d93, 2, jle short 0x697df6 ; VA=00697DB0
c3_at 0x6d95, 6, mov eax, dword [dword esi + 0x84] ; VA=00697DB2
c3_at 0x6d9b, 3, mov dword [byte ebp - 0x10], eax ; VA=00697DB8
c3_at 0x6d9e, 6, mov eax, dword [dword esi + 0x88] ; VA=00697DBB
c3_at 0x6da4, 3, mov dword [byte ebp - 0xc], eax ; VA=00697DC1
c3_at 0x6da7, 6, mov eax, dword [dword esi + 0x8c] ; VA=00697DC4
c3_at 0x6dad, 3, mov dword [byte ebp - 8], eax ; VA=00697DCA
c3_at 0x6db0, 3, lea edx, [byte ebp - 0x1c] ; VA=00697DCD
c3_at 0x6db3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00697DD0
c3_at 0x6db5, 5, call near 0x789cdc ; VA=00697DD2
c3_at 0x6dba, 5, push strict dword 0x3f000000 ; VA=00697DD7
c3_at 0x6dbf, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00697DDC
c3_at 0x6dc1, 3, mov eax, dword [byte esi + 8] ; VA=00697DDE
c3_at 0x6dc4, 5, call near 0x89df30 ; VA=00697DE1
c3_at 0x6dc9, 3, lea ecx, [byte ebp - 0x1c] ; VA=00697DE6
c3_at 0x6dcc, 3, lea edx, [byte ebp - 0x10] ; VA=00697DE9
c3_at 0x6dcf, 5, call near 0x7b55d0 ; VA=00697DEC
c3_at 0x6dd4, 3, mov byte [byte ebp - 1], al ; VA=00697DF1
c3_at 0x6dd7, 2, jmp short 0x697e00 ; VA=00697DF4
c3_at 0x6dd9, 4, mov byte [byte ebp - 1], strict byte 1 ; VA=00697DF6
c3_at 0x6ddd, 2, jmp short 0x697e00 ; VA=00697DFA
c3_at 0x6ddf, 4, mov byte [byte ebp - 1], strict byte 1 ; VA=00697DFC
c3_at 0x6de3, 3, mov al, byte [byte ebp - 1] ; VA=00697E00
c3_at 0x6de6, 1, pop esi ; VA=00697E03
c3_at 0x6de7, 1, pop ebx ; VA=00697E04
c3_at 0x6de8, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00697E05
c3_at 0x6dea, 1, pop ebp ; VA=00697E07
c3_at 0x6deb, 3, ret 0xc ; VA=00697E08
    D7_linker_align 1
c3_at 0x6def, 1, push ebp ; VA=00697E0C
c3_at 0x6df0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00697E0D
c3_at 0x6df2, 3, add esp, strict byte -0x18 ; VA=00697E0F
c3_at 0x6df5, 1, push ebx ; VA=00697E12
c3_at 0x6df6, 1, push esi ; VA=00697E13
c3_at 0x6df7, 5, call near 0x705944 ; VA=00697E14
c3_at 0x6dfc, 3, mov edx, dword [byte ebp + 8] ; VA=00697E19
c3_at 0x6dff, 5, call near 0x706180 ; VA=00697E1C
c3_at 0x6e04, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00697E21
c3_at 0x6e06, 2, je short 0x697e7c ; VA=00697E23
c3_at 0x6e08, 3, mov edx, dword [byte ebp + 0xc] ; VA=00697E25
c3_at 0x6e0b, 3, mov eax, dword [byte eax + 0x68] ; VA=00697E28
c3_at 0x6e0e, 5, call near 0x78a03c ; VA=00697E2B
c3_at 0x6e13, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00697E30
c3_at 0x6e15, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00697E32
c3_at 0x6e17, 2, je short 0x697e7e ; VA=00697E34
c3_at 0x6e19, 3, mov eax, dword [byte esi + 8] ; VA=00697E36
c3_at 0x6e1c, 4, cmp dword [byte eax + 0xc], strict byte 0 ; VA=00697E39
c3_at 0x6e20, 2, jle short 0x697e78 ; VA=00697E3D
c3_at 0x6e22, 3, lea edx, [byte ebp - 0xc] ; VA=00697E3F
c3_at 0x6e25, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00697E42
c3_at 0x6e27, 5, call near 0x789cdc ; VA=00697E44
c3_at 0x6e2c, 3, mov eax, dword [byte ebp + 0x14] ; VA=00697E49
c3_at 0x6e2f, 3, mov dword [byte ebp - 0x18], eax ; VA=00697E4C
c3_at 0x6e32, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00697E4F
c3_at 0x6e34, 3, mov dword [byte ebp - 0x14], eax ; VA=00697E51
c3_at 0x6e37, 3, mov eax, dword [byte ebp + 0x18] ; VA=00697E54
c3_at 0x6e3a, 3, mov dword [byte ebp - 0x10], eax ; VA=00697E57
c3_at 0x6e3d, 5, push strict dword 0x3f000000 ; VA=00697E5A
c3_at 0x6e42, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00697E5F
c3_at 0x6e44, 3, mov eax, dword [byte esi + 8] ; VA=00697E61
c3_at 0x6e47, 5, call near 0x89df30 ; VA=00697E64
c3_at 0x6e4c, 3, lea ecx, [byte ebp - 0x18] ; VA=00697E69
c3_at 0x6e4f, 3, lea edx, [byte ebp - 0xc] ; VA=00697E6C
c3_at 0x6e52, 5, call near 0x7b55d0 ; VA=00697E6F
c3_at 0x6e57, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00697E74
c3_at 0x6e59, 2, jmp short 0x697e7e ; VA=00697E76
c3_at 0x6e5b, 2, mov bl, strict byte 1 ; VA=00697E78
c3_at 0x6e5d, 2, jmp short 0x697e7e ; VA=00697E7A
c3_at 0x6e5f, 2, mov bl, strict byte 1 ; VA=00697E7C
c3_at 0x6e61, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00697E7E
c3_at 0x6e63, 1, pop esi ; VA=00697E80
c3_at 0x6e64, 1, pop ebx ; VA=00697E81
c3_at 0x6e65, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00697E82
c3_at 0x6e67, 1, pop ebp ; VA=00697E84
c3_at 0x6e68, 3, ret 0x14 ; VA=00697E85
c3_at 0x6e6b, 1, push ebp ; VA=00697E88
c3_at 0x6e6c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00697E89
c3_at 0x6e6e, 3, add esp, strict byte -0x18 ; VA=00697E8B
c3_at 0x6e71, 1, push ebx ; VA=00697E8E
c3_at 0x6e72, 1, push esi ; VA=00697E8F
c3_at 0x6e73, 5, call near 0x705944 ; VA=00697E90
c3_at 0x6e78, 3, mov edx, dword [byte ebp + 8] ; VA=00697E95
c3_at 0x6e7b, 5, call near 0x706180 ; VA=00697E98
c3_at 0x6e80, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00697E9D
c3_at 0x6e82, 2, je short 0x697efe ; VA=00697E9F
c3_at 0x6e84, 3, mov edx, dword [byte ebp + 0xc] ; VA=00697EA1
c3_at 0x6e87, 3, mov eax, dword [byte eax + 0x68] ; VA=00697EA4
c3_at 0x6e8a, 5, call near 0x78a03c ; VA=00697EA7
c3_at 0x6e8f, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00697EAC
c3_at 0x6e91, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00697EAE
c3_at 0x6e93, 2, je short 0x697f00 ; VA=00697EB0
c3_at 0x6e95, 3, mov ebx, dword [byte esi + 8] ; VA=00697EB2
c3_at 0x6e98, 4, cmp dword [byte ebx + 0xc], strict byte 0 ; VA=00697EB5
c3_at 0x6e9c, 2, jle short 0x697efa ; VA=00697EB9
c3_at 0x6e9e, 3, mov eax, dword [byte ebp + 0x14] ; VA=00697EBB
c3_at 0x6ea1, 3, mov dword [byte ebp - 0xc], eax ; VA=00697EBE
c3_at 0x6ea4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00697EC1
c3_at 0x6ea6, 3, mov dword [byte ebp - 8], eax ; VA=00697EC3
c3_at 0x6ea9, 3, mov eax, dword [byte ebp + 0x18] ; VA=00697EC6
c3_at 0x6eac, 3, mov dword [byte ebp - 4], eax ; VA=00697EC9
c3_at 0x6eaf, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00697ECC
c3_at 0x6eb2, 3, mov dword [byte ebp - 0x18], eax ; VA=00697ECF
c3_at 0x6eb5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00697ED2
c3_at 0x6eb7, 3, mov dword [byte ebp - 0x14], eax ; VA=00697ED4
c3_at 0x6eba, 3, mov eax, dword [byte ebp + 0x20] ; VA=00697ED7
c3_at 0x6ebd, 3, mov dword [byte ebp - 0x10], eax ; VA=00697EDA
c3_at 0x6ec0, 5, push strict dword 0x3f000000 ; VA=00697EDD
c3_at 0x6ec5, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00697EE2
c3_at 0x6ec7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00697EE4
c3_at 0x6ec9, 5, call near 0x89df30 ; VA=00697EE6
c3_at 0x6ece, 3, lea ecx, [byte ebp - 0x18] ; VA=00697EEB
c3_at 0x6ed1, 3, lea edx, [byte ebp - 0xc] ; VA=00697EEE
c3_at 0x6ed4, 5, call near 0x7b55d0 ; VA=00697EF1
c3_at 0x6ed9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00697EF6
c3_at 0x6edb, 2, jmp short 0x697f00 ; VA=00697EF8
c3_at 0x6edd, 2, mov bl, strict byte 1 ; VA=00697EFA
c3_at 0x6edf, 2, jmp short 0x697f00 ; VA=00697EFC
c3_at 0x6ee1, 2, mov bl, strict byte 1 ; VA=00697EFE
c3_at 0x6ee3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00697F00
c3_at 0x6ee5, 1, pop esi ; VA=00697F02
c3_at 0x6ee6, 1, pop ebx ; VA=00697F03
c3_at 0x6ee7, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00697F04
c3_at 0x6ee9, 1, pop ebp ; VA=00697F06
c3_at 0x6eea, 3, ret 0x1c ; VA=00697F07
    db 0x8b, 0xc0 ; Delphi code fill between installed routines before PlayerArmyTestLineToEnemyArmy
c3_at 0x6eef, 1, push ebp ; VA=00697F0C
c3_at 0x6ef0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00697F0D
c3_at 0x6ef2, 3, add esp, strict byte -0x28 ; VA=00697F0F
c3_at 0x6ef5, 1, push ebx ; VA=00697F12
c3_at 0x6ef6, 1, push esi ; VA=00697F13
c3_at 0x6ef7, 5, call near 0x705944 ; VA=00697F14
c3_at 0x6efc, 3, mov edx, dword [byte ebp + 8] ; VA=00697F19
c3_at 0x6eff, 5, call near 0x706180 ; VA=00697F1C
c3_at 0x6f04, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00697F21
c3_at 0x6f06, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00697F23
c3_at 0x6f08, 6, je near 0x697fb4 ; VA=00697F25
c3_at 0x6f0e, 3, mov edx, dword [byte ebp + 0xc] ; VA=00697F2B
c3_at 0x6f11, 3, mov eax, dword [byte ebx + 0x68] ; VA=00697F2E
c3_at 0x6f14, 5, call near 0x78a03c ; VA=00697F31
c3_at 0x6f19, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00697F36
c3_at 0x6f1b, 3, mov edx, dword [byte ebp + 0x10] ; VA=00697F38
c3_at 0x6f1e, 3, mov eax, dword [byte ebx + 0x6c] ; VA=00697F3B
c3_at 0x6f21, 5, call near 0x78a03c ; VA=00697F3E
c3_at 0x6f26, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00697F43
c3_at 0x6f28, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00697F45
c3_at 0x6f2a, 2, je short 0x697fb8 ; VA=00697F47
c3_at 0x6f2c, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00697F49
c3_at 0x6f2e, 2, je short 0x697fb8 ; VA=00697F4B
c3_at 0x6f30, 3, mov eax, dword [byte esi + 8] ; VA=00697F4D
c3_at 0x6f33, 4, cmp dword [byte eax + 0xc], strict byte 0 ; VA=00697F50
c3_at 0x6f37, 2, jle short 0x697fae ; VA=00697F54
c3_at 0x6f39, 6, mov eax, dword [dword esi + 0x84] ; VA=00697F56
c3_at 0x6f3f, 3, mov dword [byte ebp - 0x10], eax ; VA=00697F5C
c3_at 0x6f42, 6, mov eax, dword [dword esi + 0x88] ; VA=00697F5F
c3_at 0x6f48, 3, mov dword [byte ebp - 0xc], eax ; VA=00697F65
c3_at 0x6f4b, 6, mov eax, dword [dword esi + 0x8c] ; VA=00697F68
c3_at 0x6f51, 3, mov dword [byte ebp - 8], eax ; VA=00697F6E
c3_at 0x6f54, 3, lea edx, [byte ebp - 0x1c] ; VA=00697F71
c3_at 0x6f57, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00697F74
c3_at 0x6f59, 5, call near 0x789cdc ; VA=00697F76
c3_at 0x6f5e, 3, lea eax, [byte ebp - 0x28] ; VA=00697F7B
c3_at 0x6f61, 1, push eax ; VA=00697F7E
c3_at 0x6f62, 5, push strict dword 0x3f000000 ; VA=00697F7F
c3_at 0x6f67, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00697F84
c3_at 0x6f69, 3, mov eax, dword [byte esi + 8] ; VA=00697F86
c3_at 0x6f6c, 5, call near 0x89df30 ; VA=00697F89
c3_at 0x6f71, 3, lea ecx, [byte ebp - 0x1c] ; VA=00697F8E
c3_at 0x6f74, 3, lea edx, [byte ebp - 0x10] ; VA=00697F91
c3_at 0x6f77, 5, call near 0x7b59f8 ; VA=00697F94
c3_at 0x6f7c, 3, mov byte [byte ebp - 1], al ; VA=00697F99
c3_at 0x6f7f, 3, mov eax, dword [byte ebp + 0x14] ; VA=00697F9C
c3_at 0x6f82, 3, mov edx, dword [byte ebp - 0x28] ; VA=00697F9F
c3_at 0x6f85, 2, mov dword [eax], edx ; VA=00697FA2
c3_at 0x6f87, 3, mov eax, dword [byte ebp + 0x18] ; VA=00697FA4
c3_at 0x6f8a, 3, mov edx, dword [byte ebp - 0x20] ; VA=00697FA7
c3_at 0x6f8d, 2, mov dword [eax], edx ; VA=00697FAA
c3_at 0x6f8f, 2, jmp short 0x697fb8 ; VA=00697FAC
c3_at 0x6f91, 4, mov byte [byte ebp - 1], strict byte 1 ; VA=00697FAE
c3_at 0x6f95, 2, jmp short 0x697fb8 ; VA=00697FB2
c3_at 0x6f97, 4, mov byte [byte ebp - 1], strict byte 1 ; VA=00697FB4
c3_at 0x6f9b, 3, mov al, byte [byte ebp - 1] ; VA=00697FB8
c3_at 0x6f9e, 1, pop esi ; VA=00697FBB
c3_at 0x6f9f, 1, pop ebx ; VA=00697FBC
c3_at 0x6fa0, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00697FBD
c3_at 0x6fa2, 1, pop ebp ; VA=00697FBF
c3_at 0x6fa3, 3, ret 0x14 ; VA=00697FC0
    D7_linker_align 1
c3_at 0x6fa7, 1, push ebp ; VA=00697FC4
c3_at 0x6fa8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00697FC5
c3_at 0x6faa, 3, add esp, strict byte -0x24 ; VA=00697FC7
c3_at 0x6fad, 1, push ebx ; VA=00697FCA
c3_at 0x6fae, 5, call near 0x705944 ; VA=00697FCB
c3_at 0x6fb3, 3, mov edx, dword [byte ebp + 8] ; VA=00697FD0
c3_at 0x6fb6, 5, call near 0x706180 ; VA=00697FD3
c3_at 0x6fbb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00697FD8
c3_at 0x6fbd, 2, je short 0x698055 ; VA=00697FDA
c3_at 0x6fbf, 3, mov edx, dword [byte ebp + 0xc] ; VA=00697FDC
c3_at 0x6fc2, 3, mov eax, dword [byte eax + 0x68] ; VA=00697FDF
c3_at 0x6fc5, 5, call near 0x78a03c ; VA=00697FE2
c3_at 0x6fca, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00697FE7
c3_at 0x6fcc, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00697FE9
c3_at 0x6fce, 2, je short 0x698051 ; VA=00697FEB
c3_at 0x6fd0, 3, mov eax, dword [byte ebx + 8] ; VA=00697FED
c3_at 0x6fd3, 4, cmp dword [byte eax + 0xc], strict byte 0 ; VA=00697FF0
c3_at 0x6fd7, 2, jle short 0x698051 ; VA=00697FF4
c3_at 0x6fd9, 6, mov eax, dword [dword ebx + 0x84] ; VA=00697FF6
c3_at 0x6fdf, 3, mov dword [byte ebp - 0xc], eax ; VA=00697FFC
c3_at 0x6fe2, 6, mov eax, dword [dword ebx + 0x88] ; VA=00697FFF
c3_at 0x6fe8, 3, mov dword [byte ebp - 8], eax ; VA=00698005
c3_at 0x6feb, 6, mov eax, dword [dword ebx + 0x8c] ; VA=00698008
c3_at 0x6ff1, 3, mov dword [byte ebp - 4], eax ; VA=0069800E
c3_at 0x6ff4, 3, push dword [byte ebp + 0x10] ; VA=00698011
c3_at 0x6ff7, 2, push strict byte 0 ; VA=00698014
c3_at 0x6ff9, 3, push dword [byte ebp + 0x14] ; VA=00698016
c3_at 0x6ffc, 3, lea eax, [byte ebp - 0x18] ; VA=00698019
c3_at 0x6fff, 5, call near 0x4a2188 ; VA=0069801C
c3_at 0x7004, 3, lea eax, [byte ebp - 0x24] ; VA=00698021
c3_at 0x7007, 1, push eax ; VA=00698024
c3_at 0x7008, 5, push strict dword 0x3f000000 ; VA=00698025
c3_at 0x700d, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0069802A
c3_at 0x700f, 3, mov eax, dword [byte ebx + 8] ; VA=0069802C
c3_at 0x7012, 5, call near 0x89df30 ; VA=0069802F
c3_at 0x7017, 3, lea ecx, [byte ebp - 0x18] ; VA=00698034
c3_at 0x701a, 3, lea edx, [byte ebp - 0xc] ; VA=00698037
c3_at 0x701d, 5, call near 0x7b59f8 ; VA=0069803A
c3_at 0x7022, 3, mov edx, dword [byte ebp + 0x18] ; VA=0069803F
c3_at 0x7025, 3, mov ecx, dword [byte ebp - 0x24] ; VA=00698042
c3_at 0x7028, 2, mov dword [edx], ecx ; VA=00698045
c3_at 0x702a, 3, mov edx, dword [byte ebp + 0x1c] ; VA=00698047
c3_at 0x702d, 3, mov ecx, dword [byte ebp - 0x1c] ; VA=0069804A
c3_at 0x7030, 2, mov dword [edx], ecx ; VA=0069804D
c3_at 0x7032, 2, jmp short 0x698057 ; VA=0069804F
c3_at 0x7034, 2, mov al, strict byte 1 ; VA=00698051
c3_at 0x7036, 2, jmp short 0x698057 ; VA=00698053
c3_at 0x7038, 2, mov al, strict byte 1 ; VA=00698055
c3_at 0x703a, 1, pop ebx ; VA=00698057
c3_at 0x703b, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00698058
c3_at 0x703d, 1, pop ebp ; VA=0069805A
c3_at 0x703e, 3, ret 0x18 ; VA=0069805B
    D7_linker_align 2
c3_at 0x7043, 1, push ebp ; VA=00698060
c3_at 0x7044, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00698061
c3_at 0x7046, 3, add esp, strict byte -0x3c ; VA=00698063
c3_at 0x7049, 1, push ebx ; VA=00698066
c3_at 0x704a, 1, push esi ; VA=00698067
c3_at 0x704b, 1, push edi ; VA=00698068
c3_at 0x704c, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=00698069
c3_at 0x704e, 5, call near 0x705944 ; VA=0069806B
c3_at 0x7053, 3, mov edx, dword [byte ebp + 8] ; VA=00698070
c3_at 0x7056, 5, call near 0x706180 ; VA=00698073
c3_at 0x705b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00698078
c3_at 0x705d, 6, je near 0x698124 ; VA=0069807A
c3_at 0x7063, 3, mov edx, dword [byte ebp + 0xc] ; VA=00698080
c3_at 0x7066, 3, mov eax, dword [byte eax + 0x68] ; VA=00698083
c3_at 0x7069, 5, call near 0x78a03c ; VA=00698086
c3_at 0x706e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069808B
c3_at 0x7070, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069808D
c3_at 0x7072, 6, je near 0x698124 ; VA=0069808F
c3_at 0x7078, 3, mov edx, dword [byte ebp + 0x14] ; VA=00698095
c3_at 0x707b, 3, mov eax, dword [byte ebx + 8] ; VA=00698098
c3_at 0x707e, 5, call near 0x89df30 ; VA=0069809B
c3_at 0x7083, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=006980A0
c3_at 0x7085, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=006980A2
c3_at 0x7087, 2, je short 0x698124 ; VA=006980A4
c3_at 0x7089, 3, lea edx, [byte ebp - 0xc] ; VA=006980A6
c3_at 0x708c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006980A9
c3_at 0x708e, 5, call near 0x789cdc ; VA=006980AB
c3_at 0x7093, 3, mov eax, dword [byte edi + 0x48] ; VA=006980B0
c3_at 0x7096, 3, mov dword [byte ebp - 0x24], eax ; VA=006980B3
c3_at 0x7099, 3, mov eax, dword [byte edi + 0x4c] ; VA=006980B6
c3_at 0x709c, 3, mov dword [byte ebp - 0x20], eax ; VA=006980B9
c3_at 0x709f, 3, mov eax, dword [byte edi + 0x50] ; VA=006980BC
c3_at 0x70a2, 3, mov dword [byte ebp - 0x1c], eax ; VA=006980BF
c3_at 0x70a5, 3, mov eax, dword [byte ebx + 0x6c] ; VA=006980C2
c3_at 0x70a8, 3, mov dword [byte ebp - 0x18], eax ; VA=006980C5
c3_at 0x70ab, 3, mov eax, dword [byte ebx + 0x70] ; VA=006980C8
c3_at 0x70ae, 3, mov dword [byte ebp - 0x14], eax ; VA=006980CB
c3_at 0x70b1, 3, mov eax, dword [byte ebx + 0x74] ; VA=006980CE
c3_at 0x70b4, 3, mov dword [byte ebp - 0x10], eax ; VA=006980D1
c3_at 0x70b7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006980D4
c3_at 0x70b9, 3, mov dword [byte ebp - 0x14], eax ; VA=006980D6
c3_at 0x70bc, 3, lea eax, [byte ebp - 0x18] ; VA=006980D9
c3_at 0x70bf, 5, call near 0x4a328c ; VA=006980DC
c3_at 0x70c4, 3, lea ecx, [byte ebp - 0x30] ; VA=006980E1
c3_at 0x70c7, 3, lea edx, [byte ebp - 0xc] ; VA=006980E4
c3_at 0x70ca, 3, lea eax, [byte ebp - 0x24] ; VA=006980E7
c3_at 0x70cd, 5, call near 0x4a2504 ; VA=006980EA
c3_at 0x70d2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006980EF
c3_at 0x70d4, 3, mov dword [byte ebp - 0x2c], eax ; VA=006980F1
c3_at 0x70d7, 3, lea eax, [byte ebp - 0x30] ; VA=006980F4
c3_at 0x70da, 5, call near 0x4a328c ; VA=006980F7
c3_at 0x70df, 3, lea ecx, [byte ebp - 0x3c] ; VA=006980FC
c3_at 0x70e2, 3, lea edx, [byte ebp - 0x30] ; VA=006980FF
c3_at 0x70e5, 3, lea eax, [byte ebp - 0x18] ; VA=00698102
c3_at 0x70e8, 5, call near 0x4a2a60 ; VA=00698105
c3_at 0x70ed, 3, fld dword [byte ebp - 0x38] ; VA=0069810A
c3_at 0x70f0, 6, fcomp dword [dword 0x698130] ; VA=0069810D
c3_at 0x70f6, 2, fnstsw ax ; VA=00698113
c3_at 0x70f8, 1, sahf ; VA=00698115
c3_at 0x70f9, 2, jae short 0x69811f ; VA=00698116
c3_at 0x70fb, 5, mov esi, strict dword 1 ; VA=00698118
c3_at 0x7100, 2, jmp short 0x698124 ; VA=0069811D
c3_at 0x7102, 5, mov esi, strict dword 2 ; VA=0069811F
c3_at 0x7107, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00698124
c3_at 0x7109, 1, pop edi ; VA=00698126
c3_at 0x710a, 1, pop esi ; VA=00698127
c3_at 0x710b, 1, pop ebx ; VA=00698128
c3_at 0x710c, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00698129
c3_at 0x710e, 1, pop ebp ; VA=0069812B
c3_at 0x710f, 3, ret 0x10 ; VA=0069812C
    db 0x0 ; trailer@0069812f.PlayerArmyGroupSideLeftRight
    db 0x0, 0x0, 0x0, 0x0 ; literal@00698130.PlayerArmyGroupSideLeftRight
c3_at 0x7117, 1, push ebp ; VA=00698134
c3_at 0x7118, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00698135
c3_at 0x711a, 5, call near 0x705944 ; VA=00698137
c3_at 0x711f, 5, call near 0x705dbc ; VA=0069813C
c3_at 0x7124, 3, mov eax, dword [byte eax + 0x74] ; VA=00698141
c3_at 0x7127, 3, mov edx, dword [byte ebp + 8] ; VA=00698144
c3_at 0x712a, 3, mov dword [byte eax + 0x48], edx ; VA=00698147
c3_at 0x712d, 1, pop ebp ; VA=0069814A
c3_at 0x712e, 3, ret 4 ; VA=0069814B
    D7_linker_align 2
c3_at 0x7133, 1, push ecx ; VA=00698150
c3_at 0x7134, 5, call near 0x705944 ; VA=00698151
c3_at 0x7139, 5, call near 0x705dbc ; VA=00698156
c3_at 0x713e, 3, mov eax, dword [byte eax + 0x74] ; VA=0069815B
c3_at 0x7141, 3, mov eax, dword [byte eax + 0x50] ; VA=0069815E
c3_at 0x7144, 3, mov dword [esp], eax ; VA=00698161
c3_at 0x7147, 3, fld dword [esp] ; VA=00698164
c3_at 0x714a, 1, pop edx ; VA=00698167
c3_at 0x714b, 1, ret ; VA=00698168
    D7_linker_align 3
c3_at 0x714f, 1, push ebp ; VA=0069816C
c3_at 0x7150, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069816D
c3_at 0x7152, 5, call near 0x705944 ; VA=0069816F
c3_at 0x7157, 5, call near 0x705dbc ; VA=00698174
c3_at 0x715c, 3, mov eax, dword [byte eax + 0x74] ; VA=00698179
c3_at 0x715f, 3, mov edx, dword [byte ebp + 8] ; VA=0069817C
c3_at 0x7162, 3, mov dword [byte eax + 0x50], edx ; VA=0069817F
c3_at 0x7165, 1, pop ebp ; VA=00698182
c3_at 0x7166, 3, ret 4 ; VA=00698183
    D7_linker_align 2
c3_at 0x716b, 1, push ebp ; VA=00698188
c3_at 0x716c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00698189
c3_at 0x716e, 1, push ebx ; VA=0069818B
c3_at 0x716f, 5, call near 0x705944 ; VA=0069818C
c3_at 0x7174, 3, mov edx, dword [byte ebp + 8] ; VA=00698191
c3_at 0x7177, 5, call near 0x706180 ; VA=00698194
c3_at 0x717c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00698199
c3_at 0x717e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069819B
c3_at 0x7180, 2, je short 0x6981c9 ; VA=0069819D
c3_at 0x7182, 5, call near 0x705944 ; VA=0069819F
c3_at 0x7187, 3, mov eax, dword [byte eax + 0x4c] ; VA=006981A4
c3_at 0x718a, 5, call near 0x7101f0 ; VA=006981A7
c3_at 0x718f, 6, mov eax, dword [dword eax + 0xe8] ; VA=006981AC
c3_at 0x7195, 5, call near 0x5d8460 ; VA=006981B2
c3_at 0x719a, 5, call near 0x705944 ; VA=006981B7
c3_at 0x719f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006981BC
c3_at 0x71a2, 3, mov eax, dword [byte eax + 0x60] ; VA=006981BF
c3_at 0x71a5, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006981C2
c3_at 0x71a7, 5, call near 0x78ff98 ; VA=006981C4
c3_at 0x71ac, 1, pop ebx ; VA=006981C9
c3_at 0x71ad, 1, pop ebp ; VA=006981CA
c3_at 0x71ae, 3, ret 4 ; VA=006981CB
    D7_linker_align 2
c3_at 0x71b3, 1, push ebp ; VA=006981D0
c3_at 0x71b4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006981D1
c3_at 0x71b6, 1, push ebx ; VA=006981D3
c3_at 0x71b7, 5, call near 0x705944 ; VA=006981D4
c3_at 0x71bc, 3, mov edx, dword [byte ebp + 8] ; VA=006981D9
c3_at 0x71bf, 5, call near 0x706180 ; VA=006981DC
c3_at 0x71c4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006981E1
c3_at 0x71c6, 5, call near 0x705944 ; VA=006981E3
c3_at 0x71cb, 3, mov edx, dword [byte ebp + 0xc] ; VA=006981E8
c3_at 0x71ce, 5, call near 0x706180 ; VA=006981EB
c3_at 0x71d3, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006981F0
c3_at 0x71d5, 2, je short 0x698201 ; VA=006981F2
c3_at 0x71d7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006981F4
c3_at 0x71d9, 2, je short 0x698201 ; VA=006981F6
c3_at 0x71db, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006981F8
c3_at 0x71dd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006981FA
c3_at 0x71df, 5, call near 0x78eba4 ; VA=006981FC
c3_at 0x71e4, 1, pop ebx ; VA=00698201
c3_at 0x71e5, 1, pop ebp ; VA=00698202
c3_at 0x71e6, 3, ret 8 ; VA=00698203
    D7_linker_align 2
c3_at 0x71eb, 1, push ebp ; VA=00698208
c3_at 0x71ec, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00698209
c3_at 0x71ee, 1, push ebx ; VA=0069820B
c3_at 0x71ef, 5, call near 0x705944 ; VA=0069820C
c3_at 0x71f4, 3, mov edx, dword [byte ebp + 8] ; VA=00698211
c3_at 0x71f7, 5, call near 0x706180 ; VA=00698214
c3_at 0x71fc, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00698219
c3_at 0x71fe, 5, call near 0x705944 ; VA=0069821B
c3_at 0x7203, 3, mov edx, dword [byte ebp + 0xc] ; VA=00698220
c3_at 0x7206, 5, call near 0x706180 ; VA=00698223
c3_at 0x720b, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00698228
c3_at 0x720d, 2, je short 0x698239 ; VA=0069822A
c3_at 0x720f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069822C
c3_at 0x7211, 2, je short 0x698239 ; VA=0069822E
c3_at 0x7213, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00698230
c3_at 0x7215, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00698232
c3_at 0x7217, 5, call near 0x78eb44 ; VA=00698234
c3_at 0x721c, 1, pop ebx ; VA=00698239
c3_at 0x721d, 1, pop ebp ; VA=0069823A
c3_at 0x721e, 3, ret 8 ; VA=0069823B
    D7_linker_align 2
c3_at 0x7223, 1, push ebp ; VA=00698240
c3_at 0x7224, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00698241
c3_at 0x7226, 1, push ebx ; VA=00698243
c3_at 0x7227, 5, call near 0x705944 ; VA=00698244
c3_at 0x722c, 3, mov edx, dword [byte ebp + 8] ; VA=00698249
c3_at 0x722f, 5, call near 0x706180 ; VA=0069824C
c3_at 0x7234, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00698251
c3_at 0x7236, 5, call near 0x705944 ; VA=00698253
c3_at 0x723b, 3, mov edx, dword [byte ebp + 0xc] ; VA=00698258
c3_at 0x723e, 5, call near 0x706180 ; VA=0069825B
c3_at 0x7243, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00698260
c3_at 0x7245, 2, je short 0x698271 ; VA=00698262
c3_at 0x7247, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00698264
c3_at 0x7249, 2, je short 0x698271 ; VA=00698266
c3_at 0x724b, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00698268
c3_at 0x724d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069826A
c3_at 0x724f, 5, call near 0x78ebc4 ; VA=0069826C
c3_at 0x7254, 1, pop ebx ; VA=00698271
c3_at 0x7255, 1, pop ebp ; VA=00698272
c3_at 0x7256, 3, ret 8 ; VA=00698273
    D7_linker_align 2
c3_at 0x725b, 1, push ebp ; VA=00698278
c3_at 0x725c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00698279
c3_at 0x725e, 1, push ebx ; VA=0069827B
c3_at 0x725f, 5, call near 0x705944 ; VA=0069827C
c3_at 0x7264, 3, mov edx, dword [byte ebp + 8] ; VA=00698281
c3_at 0x7267, 5, call near 0x706180 ; VA=00698284
c3_at 0x726c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00698289
c3_at 0x726e, 5, call near 0x705944 ; VA=0069828B
c3_at 0x7273, 3, mov edx, dword [byte ebp + 0xc] ; VA=00698290
c3_at 0x7276, 5, call near 0x706180 ; VA=00698293
c3_at 0x727b, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00698298
c3_at 0x727d, 2, je short 0x6982a9 ; VA=0069829A
c3_at 0x727f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069829C
c3_at 0x7281, 2, je short 0x6982a9 ; VA=0069829E
c3_at 0x7283, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006982A0
c3_at 0x7285, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006982A2
c3_at 0x7287, 5, call near 0x78eb64 ; VA=006982A4
c3_at 0x728c, 1, pop ebx ; VA=006982A9
c3_at 0x728d, 1, pop ebp ; VA=006982AA
c3_at 0x728e, 3, ret 8 ; VA=006982AB
    D7_linker_align 2
c3_at 0x7293, 1, push ebp ; VA=006982B0
c3_at 0x7294, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006982B1
c3_at 0x7296, 5, call near 0x705944 ; VA=006982B3
c3_at 0x729b, 3, mov edx, dword [byte ebp + 8] ; VA=006982B8
c3_at 0x729e, 5, call near 0x706180 ; VA=006982BB
c3_at 0x72a3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006982C0
c3_at 0x72a5, 2, je short 0x6982c9 ; VA=006982C2
c3_at 0x72a7, 5, call near 0x78eb98 ; VA=006982C4
c3_at 0x72ac, 1, pop ebp ; VA=006982C9
c3_at 0x72ad, 3, ret 4 ; VA=006982CA
    D7_linker_align 3
c3_at 0x72b3, 1, push ebp ; VA=006982D0
c3_at 0x72b4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006982D1
c3_at 0x72b6, 5, call near 0x705944 ; VA=006982D3
c3_at 0x72bb, 3, mov edx, dword [byte ebp + 8] ; VA=006982D8
c3_at 0x72be, 5, call near 0x706180 ; VA=006982DB
c3_at 0x72c3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006982E0
c3_at 0x72c5, 2, je short 0x6982e9 ; VA=006982E2
c3_at 0x72c7, 5, call near 0x78eb38 ; VA=006982E4
c3_at 0x72cc, 1, pop ebp ; VA=006982E9
c3_at 0x72cd, 3, ret 4 ; VA=006982EA
    D7_linker_align 3
c3_at 0x72d3, 1, push ebp ; VA=006982F0
c3_at 0x72d4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006982F1
c3_at 0x72d6, 1, push ebx ; VA=006982F3
c3_at 0x72d7, 1, push esi ; VA=006982F4
c3_at 0x72d8, 3, mov esi, dword [byte ebp + 8] ; VA=006982F5
c3_at 0x72db, 5, call near 0x705944 ; VA=006982F8
c3_at 0x72e0, 3, mov edx, dword [byte ebp + 0xc] ; VA=006982FD
c3_at 0x72e3, 5, call near 0x706180 ; VA=00698300
c3_at 0x72e8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00698305
c3_at 0x72ea, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00698307
c3_at 0x72ec, 2, je short 0x69831a ; VA=00698309
c3_at 0x72ee, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0069830B
c3_at 0x72f0, 3, mov edx, dword [byte ebx + 8] ; VA=0069830D
c3_at 0x72f3, 3, mov edx, dword [byte edx + 0x10] ; VA=00698310
c3_at 0x72f6, 5, call near 0x405454 ; VA=00698313
c3_at 0x72fb, 2, jmp short 0x698321 ; VA=00698318
c3_at 0x72fd, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0069831A
c3_at 0x72ff, 5, call near 0x405400 ; VA=0069831C
c3_at 0x7304, 1, pop esi ; VA=00698321
c3_at 0x7305, 1, pop ebx ; VA=00698322
c3_at 0x7306, 1, pop ebp ; VA=00698323
c3_at 0x7307, 3, ret 8 ; VA=00698324
    D7_linker_align 1
c3_at 0x730b, 1, push ebp ; VA=00698328
c3_at 0x730c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00698329
c3_at 0x730e, 5, call near 0x705944 ; VA=0069832B
c3_at 0x7313, 3, mov edx, dword [byte ebp + 8] ; VA=00698330
c3_at 0x7316, 5, call near 0x706180 ; VA=00698333
c3_at 0x731b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00698338
c3_at 0x731d, 2, je short 0x698344 ; VA=0069833A
c3_at 0x731f, 3, mov eax, dword [byte eax + 8] ; VA=0069833C
c3_at 0x7322, 3, mov eax, dword [byte eax + 0xc] ; VA=0069833F
c3_at 0x7325, 2, jmp short 0x698346 ; VA=00698342
c3_at 0x7327, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00698344
c3_at 0x7329, 1, pop ebp ; VA=00698346
c3_at 0x732a, 3, ret 4 ; VA=00698347
    D7_linker_align 2
c3_at 0x732f, 1, push ebp ; VA=0069834C
c3_at 0x7330, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069834D
c3_at 0x7332, 5, call near 0x705944 ; VA=0069834F
c3_at 0x7337, 3, mov edx, dword [byte ebp + 8] ; VA=00698354
c3_at 0x733a, 5, call near 0x706180 ; VA=00698357
c3_at 0x733f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069835C
c3_at 0x7341, 2, je short 0x69836a ; VA=0069835E
c3_at 0x7343, 3, mov eax, dword [byte eax + 8] ; VA=00698360
c3_at 0x7346, 5, call near 0x425a7c ; VA=00698363
c3_at 0x734b, 2, jmp short 0x69836c ; VA=00698368
c3_at 0x734d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069836A
c3_at 0x734f, 1, pop ebp ; VA=0069836C
c3_at 0x7350, 3, ret 4 ; VA=0069836D
c3_at 0x7353, 1, push ebp ; VA=00698370
c3_at 0x7354, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00698371
c3_at 0x7356, 1, push ebx ; VA=00698373
c3_at 0x7357, 5, call near 0x705944 ; VA=00698374
c3_at 0x735c, 3, mov edx, dword [byte ebp + 8] ; VA=00698379
c3_at 0x735f, 5, call near 0x706180 ; VA=0069837C
c3_at 0x7364, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00698381
c3_at 0x7366, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00698383
c3_at 0x7368, 2, je short 0x6983ae ; VA=00698385
c3_at 0x736a, 5, call near 0x705944 ; VA=00698387
c3_at 0x736f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0069838C
c3_at 0x7372, 5, call near 0x710068 ; VA=0069838F
c3_at 0x7377, 3, mov edx, dword [byte ebp + 0xc] ; VA=00698394
c3_at 0x737a, 5, call near 0x572df0 ; VA=00698397
c3_at 0x737f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069839C
c3_at 0x7381, 2, je short 0x6983ae ; VA=0069839E
c3_at 0x7383, 3, cmp eax, dword [byte ebx + 8] ; VA=006983A0
c3_at 0x7386, 2, je short 0x6983ae ; VA=006983A3
c3_at 0x7388, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006983A5
c3_at 0x738a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006983A7
c3_at 0x738c, 5, call near 0x78e320 ; VA=006983A9
c3_at 0x7391, 1, pop ebx ; VA=006983AE
c3_at 0x7392, 1, pop ebp ; VA=006983AF
c3_at 0x7393, 3, ret 8 ; VA=006983B0
    D7_linker_align 1
c3_at 0x7397, 1, push ebp ; VA=006983B4
c3_at 0x7398, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006983B5
c3_at 0x739a, 1, push ebx ; VA=006983B7
c3_at 0x739b, 5, call near 0x705944 ; VA=006983B8
c3_at 0x73a0, 3, mov edx, dword [byte ebp + 8] ; VA=006983BD
c3_at 0x73a3, 5, call near 0x706180 ; VA=006983C0
c3_at 0x73a8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006983C5
c3_at 0x73aa, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006983C7
c3_at 0x73ac, 2, je short 0x6983f2 ; VA=006983C9
c3_at 0x73ae, 5, call near 0x705944 ; VA=006983CB
c3_at 0x73b3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006983D0
c3_at 0x73b6, 5, call near 0x710068 ; VA=006983D3
c3_at 0x73bb, 3, mov edx, dword [byte ebp + 0xc] ; VA=006983D8
c3_at 0x73be, 5, call near 0x572dd4 ; VA=006983DB
c3_at 0x73c3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006983E0
c3_at 0x73c5, 2, je short 0x6983f2 ; VA=006983E2
c3_at 0x73c7, 3, cmp eax, dword [byte ebx + 8] ; VA=006983E4
c3_at 0x73ca, 2, je short 0x6983f2 ; VA=006983E7
c3_at 0x73cc, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006983E9
c3_at 0x73ce, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006983EB
c3_at 0x73d0, 5, call near 0x78e320 ; VA=006983ED
c3_at 0x73d5, 1, pop ebx ; VA=006983F2
c3_at 0x73d6, 1, pop ebp ; VA=006983F3
c3_at 0x73d7, 3, ret 8 ; VA=006983F4
    D7_linker_align 1
c3_at 0x73db, 1, push ebp ; VA=006983F8
c3_at 0x73dc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006983F9
c3_at 0x73de, 1, push ebx ; VA=006983FB
c3_at 0x73df, 1, push esi ; VA=006983FC
c3_at 0x73e0, 3, mov esi, dword [byte ebp + 0xc] ; VA=006983FD
c3_at 0x73e3, 5, call near 0x705944 ; VA=00698400
c3_at 0x73e8, 3, mov edx, dword [byte ebp + 8] ; VA=00698405
c3_at 0x73eb, 5, call near 0x706180 ; VA=00698408
c3_at 0x73f0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069840D
c3_at 0x73f2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069840F
c3_at 0x73f4, 2, je short 0x698457 ; VA=00698411
c3_at 0x73f6, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00698413
c3_at 0x73f8, 2, jl short 0x698443 ; VA=00698415
c3_at 0x73fa, 5, call near 0x705944 ; VA=00698417
c3_at 0x73ff, 3, mov eax, dword [byte eax + 0x4c] ; VA=0069841C
c3_at 0x7402, 5, call near 0x710068 ; VA=0069841F
c3_at 0x7407, 5, call near 0x425ddc ; VA=00698424
c3_at 0x740c, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=00698429
c3_at 0x740e, 2, jge short 0x698443 ; VA=0069842B
c3_at 0x7410, 5, call near 0x705944 ; VA=0069842D
c3_at 0x7415, 3, mov eax, dword [byte eax + 0x4c] ; VA=00698432
c3_at 0x7418, 5, call near 0x710068 ; VA=00698435
c3_at 0x741d, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0069843A
c3_at 0x741f, 5, call near 0x572ddc ; VA=0069843C
c3_at 0x7424, 2, jmp short 0x698445 ; VA=00698441
c3_at 0x7426, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00698443
c3_at 0x7428, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00698445
c3_at 0x742a, 2, je short 0x698457 ; VA=00698447
c3_at 0x742c, 3, cmp eax, dword [byte ebx + 8] ; VA=00698449
c3_at 0x742f, 2, je short 0x698457 ; VA=0069844C
c3_at 0x7431, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=0069844E
c3_at 0x7433, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00698450
c3_at 0x7435, 5, call near 0x78e320 ; VA=00698452
c3_at 0x743a, 1, pop esi ; VA=00698457
c3_at 0x743b, 1, pop ebx ; VA=00698458
c3_at 0x743c, 1, pop ebp ; VA=00698459
c3_at 0x743d, 3, ret 8 ; VA=0069845A
    D7_linker_align 3
c3_at 0x7443, 1, push ebp ; VA=00698460
c3_at 0x7444, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00698461
c3_at 0x7446, 5, call near 0x705944 ; VA=00698463
c3_at 0x744b, 3, mov edx, dword [byte ebp + 8] ; VA=00698468
c3_at 0x744e, 5, call near 0x706180 ; VA=0069846B
c3_at 0x7453, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00698470
c3_at 0x7455, 2, je short 0x698479 ; VA=00698472
c3_at 0x7457, 3, mov al, byte [byte eax + 0x2c] ; VA=00698474
c3_at 0x745a, 2, jmp short 0x69847b ; VA=00698477
c3_at 0x745c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00698479
c3_at 0x745e, 1, pop ebp ; VA=0069847B
c3_at 0x745f, 3, ret 4 ; VA=0069847C
    D7_linker_align 1
c3_at 0x7463, 1, push ebp ; VA=00698480
c3_at 0x7464, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00698481
c3_at 0x7466, 5, call near 0x705944 ; VA=00698483
c3_at 0x746b, 3, mov edx, dword [byte ebp + 8] ; VA=00698488
c3_at 0x746e, 5, call near 0x706180 ; VA=0069848B
c3_at 0x7473, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00698490
c3_at 0x7475, 2, je short 0x69849a ; VA=00698492
c3_at 0x7477, 3, mov dl, byte [byte ebp + 0xc] ; VA=00698494
c3_at 0x747a, 3, mov byte [byte eax + 0x2c], dl ; VA=00698497
c3_at 0x747d, 1, pop ebp ; VA=0069849A
c3_at 0x747e, 3, ret 8 ; VA=0069849B
    D7_linker_align 2
c3_at 0x7483, 1, push ebp ; VA=006984A0
c3_at 0x7484, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006984A1
c3_at 0x7486, 5, call near 0x705944 ; VA=006984A3
c3_at 0x748b, 3, mov edx, dword [byte ebp + 8] ; VA=006984A8
c3_at 0x748e, 5, call near 0x706180 ; VA=006984AB
c3_at 0x7493, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006984B0
c3_at 0x7495, 2, je short 0x6984bd ; VA=006984B2
c3_at 0x7497, 3, mov eax, dword [byte eax + 0x48] ; VA=006984B4
c3_at 0x749a, 3, mov dl, byte [byte ebp + 0xc] ; VA=006984B7
c3_at 0x749d, 3, mov byte [byte eax + 0x15], dl ; VA=006984BA
c3_at 0x74a0, 1, pop ebp ; VA=006984BD
c3_at 0x74a1, 3, ret 8 ; VA=006984BE
    D7_linker_align 3
c3_at 0x74a7, 1, push ebp ; VA=006984C4
c3_at 0x74a8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006984C5
c3_at 0x74aa, 5, call near 0x705944 ; VA=006984C7
c3_at 0x74af, 3, mov edx, dword [byte ebp + 8] ; VA=006984CC
c3_at 0x74b2, 5, call near 0x706180 ; VA=006984CF
c3_at 0x74b7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006984D4
c3_at 0x74b9, 2, je short 0x6984e0 ; VA=006984D6
c3_at 0x74bb, 3, mov eax, dword [byte eax + 0x48] ; VA=006984D8
c3_at 0x74be, 3, mov al, byte [byte eax + 0x15] ; VA=006984DB
c3_at 0x74c1, 2, jmp short 0x6984e2 ; VA=006984DE
c3_at 0x74c3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006984E0
c3_at 0x74c5, 1, pop ebp ; VA=006984E2
c3_at 0x74c6, 3, ret 4 ; VA=006984E3
    D7_linker_align 2
c3_at 0x74cb, 1, push ebp ; VA=006984E8
c3_at 0x74cc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006984E9
c3_at 0x74ce, 3, add esp, strict byte -0xc ; VA=006984EB
c3_at 0x74d1, 1, push ebx ; VA=006984EE
c3_at 0x74d2, 5, call near 0x705944 ; VA=006984EF
c3_at 0x74d7, 3, mov edx, dword [byte ebp + 8] ; VA=006984F4
c3_at 0x74da, 5, call near 0x706180 ; VA=006984F7
c3_at 0x74df, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006984FC
c3_at 0x74e1, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006984FE
c3_at 0x74e3, 2, je short 0x698527 ; VA=00698500
c3_at 0x74e5, 3, push dword [byte ebp + 0xc] ; VA=00698502
c3_at 0x74e8, 2, push strict byte 0 ; VA=00698505
c3_at 0x74ea, 3, push dword [byte ebp + 0x10] ; VA=00698507
c3_at 0x74ed, 3, lea eax, [byte ebp - 0xc] ; VA=0069850A
c3_at 0x74f0, 5, call near 0x4a2188 ; VA=0069850D
c3_at 0x74f5, 3, mov eax, dword [byte ebx + 0x48] ; VA=00698512
c3_at 0x74f8, 3, mov edx, dword [byte ebp - 0xc] ; VA=00698515
c3_at 0x74fb, 3, mov dword [byte eax + 0x18], edx ; VA=00698518
c3_at 0x74fe, 3, mov edx, dword [byte ebp - 8] ; VA=0069851B
c3_at 0x7501, 3, mov dword [byte eax + 0x1c], edx ; VA=0069851E
c3_at 0x7504, 3, mov edx, dword [byte ebp - 4] ; VA=00698521
c3_at 0x7507, 3, mov dword [byte eax + 0x20], edx ; VA=00698524
c3_at 0x750a, 1, pop ebx ; VA=00698527
c3_at 0x750b, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00698528
c3_at 0x750d, 1, pop ebp ; VA=0069852A
c3_at 0x750e, 3, ret 0xc ; VA=0069852B
    D7_linker_align 2
c3_at 0x7513, 1, push ebp ; VA=00698530
c3_at 0x7514, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00698531
c3_at 0x7516, 3, add esp, strict byte -0xc ; VA=00698533
c3_at 0x7519, 1, push ebx ; VA=00698536
c3_at 0x751a, 5, call near 0x705944 ; VA=00698537
c3_at 0x751f, 3, mov edx, dword [byte ebp + 8] ; VA=0069853C
c3_at 0x7522, 5, call near 0x706180 ; VA=0069853F
c3_at 0x7527, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00698544
c3_at 0x7529, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00698546
c3_at 0x752b, 2, je short 0x69856f ; VA=00698548
c3_at 0x752d, 3, push dword [byte ebp + 0xc] ; VA=0069854A
c3_at 0x7530, 2, push strict byte 0 ; VA=0069854D
c3_at 0x7532, 3, push dword [byte ebp + 0x10] ; VA=0069854F
c3_at 0x7535, 3, lea eax, [byte ebp - 0xc] ; VA=00698552
c3_at 0x7538, 5, call near 0x4a2188 ; VA=00698555
c3_at 0x753d, 3, mov eax, dword [byte ebx + 0x48] ; VA=0069855A
c3_at 0x7540, 3, mov edx, dword [byte ebp - 0xc] ; VA=0069855D
c3_at 0x7543, 3, mov dword [byte eax + 0x24], edx ; VA=00698560
c3_at 0x7546, 3, mov edx, dword [byte ebp - 8] ; VA=00698563
c3_at 0x7549, 3, mov dword [byte eax + 0x28], edx ; VA=00698566
c3_at 0x754c, 3, mov edx, dword [byte ebp - 4] ; VA=00698569
c3_at 0x754f, 3, mov dword [byte eax + 0x2c], edx ; VA=0069856C
c3_at 0x7552, 1, pop ebx ; VA=0069856F
c3_at 0x7553, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00698570
c3_at 0x7555, 1, pop ebp ; VA=00698572
c3_at 0x7556, 3, ret 0xc ; VA=00698573
    D7_linker_align 2
c3_at 0x755b, 1, push ebp ; VA=00698578
c3_at 0x755c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00698579
c3_at 0x755e, 1, push ebx ; VA=0069857B
c3_at 0x755f, 1, push esi ; VA=0069857C
c3_at 0x7560, 3, mov esi, dword [byte ebp + 0x10] ; VA=0069857D
c3_at 0x7563, 3, mov ebx, dword [byte ebp + 0xc] ; VA=00698580
c3_at 0x7566, 5, call near 0x705944 ; VA=00698583
c3_at 0x756b, 3, mov edx, dword [byte ebp + 8] ; VA=00698588
c3_at 0x756e, 5, call near 0x706180 ; VA=0069858B
c3_at 0x7573, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00698590
c3_at 0x7575, 2, je short 0x6985a6 ; VA=00698592
c3_at 0x7577, 3, mov edx, dword [byte eax + 0x48] ; VA=00698594
c3_at 0x757a, 3, mov edx, dword [byte edx + 0x18] ; VA=00698597
c3_at 0x757d, 2, mov dword [ebx], edx ; VA=0069859A
c3_at 0x757f, 3, mov eax, dword [byte eax + 0x48] ; VA=0069859C
c3_at 0x7582, 3, mov eax, dword [byte eax + 0x20] ; VA=0069859F
c3_at 0x7585, 2, mov dword [esi], eax ; VA=006985A2
c3_at 0x7587, 2, jmp short 0x6985ae ; VA=006985A4
c3_at 0x7589, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006985A6
c3_at 0x758b, 2, mov dword [ebx], eax ; VA=006985A8
c3_at 0x758d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006985AA
c3_at 0x758f, 2, mov dword [esi], eax ; VA=006985AC
c3_at 0x7591, 1, pop esi ; VA=006985AE
c3_at 0x7592, 1, pop ebx ; VA=006985AF
c3_at 0x7593, 1, pop ebp ; VA=006985B0
c3_at 0x7594, 3, ret 0xc ; VA=006985B1
c3_at 0x7597, 1, push ebp ; VA=006985B4
c3_at 0x7598, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006985B5
c3_at 0x759a, 1, push ebx ; VA=006985B7
c3_at 0x759b, 1, push esi ; VA=006985B8
c3_at 0x759c, 3, mov esi, dword [byte ebp + 0x10] ; VA=006985B9
c3_at 0x759f, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006985BC
c3_at 0x75a2, 5, call near 0x705944 ; VA=006985BF
c3_at 0x75a7, 3, mov edx, dword [byte ebp + 8] ; VA=006985C4
c3_at 0x75aa, 5, call near 0x706180 ; VA=006985C7
c3_at 0x75af, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006985CC
c3_at 0x75b1, 2, je short 0x6985e2 ; VA=006985CE
c3_at 0x75b3, 3, mov edx, dword [byte eax + 0x48] ; VA=006985D0
c3_at 0x75b6, 3, mov edx, dword [byte edx + 0x24] ; VA=006985D3
c3_at 0x75b9, 2, mov dword [ebx], edx ; VA=006985D6
c3_at 0x75bb, 3, mov eax, dword [byte eax + 0x48] ; VA=006985D8
c3_at 0x75be, 3, mov eax, dword [byte eax + 0x2c] ; VA=006985DB
c3_at 0x75c1, 2, mov dword [esi], eax ; VA=006985DE
c3_at 0x75c3, 2, jmp short 0x6985ea ; VA=006985E0
c3_at 0x75c5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006985E2
c3_at 0x75c7, 2, mov dword [ebx], eax ; VA=006985E4
c3_at 0x75c9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006985E6
c3_at 0x75cb, 2, mov dword [esi], eax ; VA=006985E8
c3_at 0x75cd, 1, pop esi ; VA=006985EA
c3_at 0x75ce, 1, pop ebx ; VA=006985EB
c3_at 0x75cf, 1, pop ebp ; VA=006985EC
c3_at 0x75d0, 3, ret 0xc ; VA=006985ED
c3_at 0x75d3, 1, push ebp ; VA=006985F0
c3_at 0x75d4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006985F1
c3_at 0x75d6, 1, push ecx ; VA=006985F3
c3_at 0x75d7, 5, call near 0x705944 ; VA=006985F4
c3_at 0x75dc, 3, mov edx, dword [byte ebp + 8] ; VA=006985F9
c3_at 0x75df, 5, call near 0x706180 ; VA=006985FC
c3_at 0x75e4, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00698601
c3_at 0x75e6, 2, je short 0x69861c ; VA=00698603
c3_at 0x75e8, 3, push dword [byte ebp + 0x10] ; VA=00698605
c3_at 0x75eb, 3, push dword [byte ebp + 0x14] ; VA=00698608
c3_at 0x75ee, 3, mov edx, dword [byte ebp + 0xc] ; VA=0069860B
c3_at 0x75f1, 3, mov eax, dword [byte eax + 0x68] ; VA=0069860E
c3_at 0x75f4, 5, call near 0x78c510 ; VA=00698611
c3_at 0x75f9, 3, fstp dword [byte ebp - 4] ; VA=00698616
c3_at 0x75fc, 1, wait ; VA=00698619
c3_at 0x75fd, 2, jmp short 0x698621 ; VA=0069861A
c3_at 0x75ff, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069861C
c3_at 0x7601, 3, mov dword [byte ebp - 4], eax ; VA=0069861E
c3_at 0x7604, 3, fld dword [byte ebp - 4] ; VA=00698621
c3_at 0x7607, 1, pop ecx ; VA=00698624
c3_at 0x7608, 1, pop ebp ; VA=00698625
c3_at 0x7609, 3, ret 0x10 ; VA=00698626
    D7_linker_align 3
c3_at 0x760f, 1, push ebp ; VA=0069862C
c3_at 0x7610, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069862D
c3_at 0x7612, 1, push ecx ; VA=0069862F
c3_at 0x7613, 5, call near 0x705944 ; VA=00698630
c3_at 0x7618, 3, mov edx, dword [byte ebp + 8] ; VA=00698635
c3_at 0x761b, 5, call near 0x706180 ; VA=00698638
c3_at 0x7620, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069863D
c3_at 0x7622, 2, je short 0x698658 ; VA=0069863F
c3_at 0x7624, 3, push dword [byte ebp + 0x10] ; VA=00698641
c3_at 0x7627, 3, push dword [byte ebp + 0x14] ; VA=00698644
c3_at 0x762a, 3, mov edx, dword [byte ebp + 0xc] ; VA=00698647
c3_at 0x762d, 3, mov eax, dword [byte eax + 0x6c] ; VA=0069864A
c3_at 0x7630, 5, call near 0x78c510 ; VA=0069864D
c3_at 0x7635, 3, fstp dword [byte ebp - 4] ; VA=00698652
c3_at 0x7638, 1, wait ; VA=00698655
c3_at 0x7639, 2, jmp short 0x69865d ; VA=00698656
c3_at 0x763b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00698658
c3_at 0x763d, 3, mov dword [byte ebp - 4], eax ; VA=0069865A
c3_at 0x7640, 3, fld dword [byte ebp - 4] ; VA=0069865D
c3_at 0x7643, 1, pop ecx ; VA=00698660
c3_at 0x7644, 1, pop ebp ; VA=00698661
c3_at 0x7645, 3, ret 0x10 ; VA=00698662
    db 0x8d, 0x40, 0x00 ; Delphi code fill between installed routines before sub_00698668
c3_at 0x764b, 1, push ebp ; VA=00698668
c3_at 0x764c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00698669
c3_at 0x764e, 1, push ecx ; VA=0069866B
c3_at 0x764f, 1, push ebx ; VA=0069866C
c3_at 0x7650, 1, push esi ; VA=0069866D
c3_at 0x7651, 1, push edi ; VA=0069866E
c3_at 0x7652, 5, call near 0x705944 ; VA=0069866F
c3_at 0x7657, 3, mov edx, dword [byte ebp + 8] ; VA=00698674
c3_at 0x765a, 5, call near 0x706180 ; VA=00698677
c3_at 0x765f, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0069867C
c3_at 0x7661, 5, call near 0x705944 ; VA=0069867E
c3_at 0x7666, 3, mov edx, dword [byte ebp + 0xc] ; VA=00698683
c3_at 0x7669, 5, call near 0x706180 ; VA=00698686
c3_at 0x766e, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=0069868B
c3_at 0x7670, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0069868D
c3_at 0x7672, 6, je near 0x69875b ; VA=0069868F
c3_at 0x7678, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=00698695
c3_at 0x767a, 6, je near 0x69875b ; VA=00698697
c3_at 0x7680, 2, c3rr 0x3b, edi, esi ; cmp edi, esi ; VA=0069869D
c3_at 0x7682, 6, je near 0x69875b ; VA=0069869F
c3_at 0x7688, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006986A5
c3_at 0x768a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006986A7
c3_at 0x768c, 5, call near 0x78f770 ; VA=006986A9
c3_at 0x7691, 5, call near 0x705944 ; VA=006986AE
c3_at 0x7696, 5, call near 0x705dbc ; VA=006986B3
c3_at 0x769b, 5, call near 0x78fff4 ; VA=006986B8
c3_at 0x76a0, 1, dec eax ; VA=006986BD
c3_at 0x76a1, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006986BE
c3_at 0x76a3, 6, jl near 0x69875b ; VA=006986C0
c3_at 0x76a9, 1, inc eax ; VA=006986C6
c3_at 0x76aa, 3, mov dword [byte ebp - 4], eax ; VA=006986C7
c3_at 0x76ad, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006986CA
c3_at 0x76af, 5, call near 0x705944 ; VA=006986CC
c3_at 0x76b4, 5, call near 0x705dbc ; VA=006986D1
c3_at 0x76b9, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006986D6
c3_at 0x76bb, 5, call near 0x78f8e4 ; VA=006986D8
c3_at 0x76c0, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006986DD
c3_at 0x76c2, 5, call near 0x78ebd8 ; VA=006986DF
c3_at 0x76c7, 2, c3rr 0x84, al, al ; test al, al ; VA=006986E4
c3_at 0x76c9, 2, jne short 0x698704 ; VA=006986E6
c3_at 0x76cb, 5, call near 0x705944 ; VA=006986E8
c3_at 0x76d0, 5, call near 0x705dbc ; VA=006986ED
c3_at 0x76d5, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006986F2
c3_at 0x76d7, 5, call near 0x78f8e4 ; VA=006986F4
c3_at 0x76dc, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006986F9
c3_at 0x76de, 5, call near 0x78ebd8 ; VA=006986FB
c3_at 0x76e3, 2, c3rr 0x84, al, al ; test al, al ; VA=00698700
c3_at 0x76e5, 2, je short 0x698751 ; VA=00698702
c3_at 0x76e7, 5, call near 0x705944 ; VA=00698704
c3_at 0x76ec, 5, call near 0x705dbc ; VA=00698709
c3_at 0x76f1, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0069870E
c3_at 0x76f3, 5, call near 0x78f8e4 ; VA=00698710
c3_at 0x76f8, 3, mov eax, dword [byte eax + 0x6c] ; VA=00698715
c3_at 0x76fb, 5, call near 0x78ac34 ; VA=00698718
c3_at 0x7700, 5, call near 0x705944 ; VA=0069871D
c3_at 0x7705, 5, call near 0x705dbc ; VA=00698722
c3_at 0x770a, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00698727
c3_at 0x770c, 5, call near 0x78f8e4 ; VA=00698729
c3_at 0x7711, 3, mov eax, dword [byte eax + 0x6c] ; VA=0069872E
c3_at 0x7714, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00698731
c3_at 0x7716, 5, call near 0x78ac04 ; VA=00698733
c3_at 0x771b, 5, call near 0x705944 ; VA=00698738
c3_at 0x7720, 5, call near 0x705dbc ; VA=0069873D
c3_at 0x7725, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00698742
c3_at 0x7727, 5, call near 0x78f8e4 ; VA=00698744
c3_at 0x772c, 3, mov eax, dword [byte eax + 0x6c] ; VA=00698749
c3_at 0x772f, 5, call near 0x78d5c8 ; VA=0069874C
c3_at 0x7734, 1, inc ebx ; VA=00698751
c3_at 0x7735, 3, dec dword [byte ebp - 4] ; VA=00698752
c3_at 0x7738, 6, jne near 0x6986cc ; VA=00698755
c3_at 0x773e, 1, pop edi ; VA=0069875B
c3_at 0x773f, 1, pop esi ; VA=0069875C
c3_at 0x7740, 1, pop ebx ; VA=0069875D
c3_at 0x7741, 1, pop ecx ; VA=0069875E
c3_at 0x7742, 1, pop ebp ; VA=0069875F
c3_at 0x7743, 3, ret 8 ; VA=00698760
    db 0x90 ; Delphi code fill between installed routines before GetPlayerArmyValueIndExistedByHandle
c3_at 0x7747, 1, push ebp ; VA=00698764
c3_at 0x7748, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00698765
c3_at 0x774a, 1, push ebx ; VA=00698767
c3_at 0x774b, 1, push esi ; VA=00698768
c3_at 0x774c, 3, mov esi, dword [byte ebp + 0xc] ; VA=00698769
c3_at 0x774f, 5, call near 0x705944 ; VA=0069876C
c3_at 0x7754, 3, mov edx, dword [byte ebp + 8] ; VA=00698771
c3_at 0x7757, 5, call near 0x706180 ; VA=00698774
c3_at 0x775c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00698779
c3_at 0x775e, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=0069877B
c3_at 0x7762, 2, jne short 0x69878d ; VA=0069877F
c3_at 0x7764, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00698781
c3_at 0x7766, 3, mov eax, dword [byte ebx + 0x68] ; VA=00698783
c3_at 0x7769, 5, call near 0x78a03c ; VA=00698786
c3_at 0x776e, 2, jmp short 0x698797 ; VA=0069878B
c3_at 0x7770, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0069878D
c3_at 0x7772, 3, mov eax, dword [byte ebx + 0x6c] ; VA=0069878F
c3_at 0x7775, 5, call near 0x78a03c ; VA=00698792
c3_at 0x777a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00698797
c3_at 0x777c, 2, je short 0x6987af ; VA=00698799
c3_at 0x777e, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069879B
c3_at 0x7780, 2, je short 0x6987af ; VA=0069879D
c3_at 0x7782, 3, mov edx, dword [byte ebp + 0x14] ; VA=0069879F
c3_at 0x7785, 6, mov eax, dword [dword eax + 0x9c] ; VA=006987A2
c3_at 0x778b, 5, call near 0x866100 ; VA=006987A8
c3_at 0x7790, 2, jmp short 0x6987b1 ; VA=006987AD
c3_at 0x7792, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006987AF
c3_at 0x7794, 1, pop esi ; VA=006987B1
c3_at 0x7795, 1, pop ebx ; VA=006987B2
c3_at 0x7796, 1, pop ebp ; VA=006987B3
c3_at 0x7797, 3, ret 0x10 ; VA=006987B4
    D7_linker_align 1
c3_at 0x779b, 1, push ebp ; VA=006987B8
c3_at 0x779c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006987B9
c3_at 0x779e, 1, push ebx ; VA=006987BB
c3_at 0x779f, 1, push esi ; VA=006987BC
c3_at 0x77a0, 3, mov esi, dword [byte ebp + 0xc] ; VA=006987BD
c3_at 0x77a3, 5, call near 0x705944 ; VA=006987C0
c3_at 0x77a8, 3, mov edx, dword [byte ebp + 8] ; VA=006987C5
c3_at 0x77ab, 5, call near 0x706180 ; VA=006987C8
c3_at 0x77b0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006987CD
c3_at 0x77b2, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=006987CF
c3_at 0x77b6, 2, jne short 0x6987e1 ; VA=006987D3
c3_at 0x77b8, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006987D5
c3_at 0x77ba, 3, mov eax, dword [byte ebx + 0x68] ; VA=006987D7
c3_at 0x77bd, 5, call near 0x78a03c ; VA=006987DA
c3_at 0x77c2, 2, jmp short 0x6987eb ; VA=006987DF
c3_at 0x77c4, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006987E1
c3_at 0x77c6, 3, mov eax, dword [byte ebx + 0x6c] ; VA=006987E3
c3_at 0x77c9, 5, call near 0x78a03c ; VA=006987E6
c3_at 0x77ce, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006987EB
c3_at 0x77d0, 2, je short 0x698803 ; VA=006987ED
c3_at 0x77d2, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006987EF
c3_at 0x77d4, 2, je short 0x698803 ; VA=006987F1
c3_at 0x77d6, 3, mov edx, dword [byte ebp + 0x14] ; VA=006987F3
c3_at 0x77d9, 6, mov eax, dword [dword eax + 0x9c] ; VA=006987F6
c3_at 0x77df, 5, call near 0x8660e8 ; VA=006987FC
c3_at 0x77e4, 2, jmp short 0x698805 ; VA=00698801
c3_at 0x77e6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00698803
c3_at 0x77e8, 1, pop esi ; VA=00698805
c3_at 0x77e9, 1, pop ebx ; VA=00698806
c3_at 0x77ea, 1, pop ebp ; VA=00698807
c3_at 0x77eb, 3, ret 0x10 ; VA=00698808
    D7_linker_align 1
c3_at 0x77ef, 1, push ebp ; VA=0069880C
c3_at 0x77f0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069880D
c3_at 0x77f2, 5, call near 0x705944 ; VA=0069880F
c3_at 0x77f7, 5, call near 0x705dbc ; VA=00698814
c3_at 0x77fc, 3, mov eax, dword [byte eax + 0x74] ; VA=00698819
c3_at 0x77ff, 3, mov edx, dword [byte ebp + 8] ; VA=0069881C
c3_at 0x7802, 3, mov dword [byte eax + 0x4c], edx ; VA=0069881F
c3_at 0x7805, 5, call near 0x705944 ; VA=00698822
c3_at 0x780a, 5, call near 0x705dbc ; VA=00698827
c3_at 0x780f, 3, mov eax, dword [byte eax + 0x74] ; VA=0069882C
c3_at 0x7812, 3, mov edx, dword [byte ebp + 0xc] ; VA=0069882F
c3_at 0x7815, 3, mov dword [byte eax + 0x48], edx ; VA=00698832
c3_at 0x7818, 5, call near 0x705944 ; VA=00698835
c3_at 0x781d, 5, call near 0x705dbc ; VA=0069883A
c3_at 0x7822, 3, mov eax, dword [byte eax + 0x74] ; VA=0069883F
c3_at 0x7825, 3, mov edx, dword [byte ebp + 0x10] ; VA=00698842
c3_at 0x7828, 3, mov dword [byte eax + 0x50], edx ; VA=00698845
c3_at 0x782b, 1, pop ebp ; VA=00698848
c3_at 0x782c, 3, ret 0xc ; VA=00698849
c3_at 0x782f, 1, push ebp ; VA=0069884C
c3_at 0x7830, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069884D
c3_at 0x7832, 5, call near 0x705944 ; VA=0069884F
c3_at 0x7837, 5, call near 0x705dbc ; VA=00698854
c3_at 0x783c, 3, mov eax, dword [byte eax + 0x74] ; VA=00698859
c3_at 0x783f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0069885C
c3_at 0x7842, 3, mov edx, dword [byte ebp + 8] ; VA=0069885F
c3_at 0x7845, 2, mov dword [edx], eax ; VA=00698862
c3_at 0x7847, 5, call near 0x705944 ; VA=00698864
c3_at 0x784c, 5, call near 0x705dbc ; VA=00698869
c3_at 0x7851, 3, mov eax, dword [byte eax + 0x74] ; VA=0069886E
c3_at 0x7854, 3, mov eax, dword [byte eax + 0x48] ; VA=00698871
c3_at 0x7857, 3, mov edx, dword [byte ebp + 0xc] ; VA=00698874
c3_at 0x785a, 2, mov dword [edx], eax ; VA=00698877
c3_at 0x785c, 5, call near 0x705944 ; VA=00698879
c3_at 0x7861, 5, call near 0x705dbc ; VA=0069887E
c3_at 0x7866, 3, mov eax, dword [byte eax + 0x74] ; VA=00698883
c3_at 0x7869, 3, mov eax, dword [byte eax + 0x50] ; VA=00698886
c3_at 0x786c, 3, mov edx, dword [byte ebp + 0x10] ; VA=00698889
c3_at 0x786f, 2, mov dword [edx], eax ; VA=0069888C
c3_at 0x7871, 1, pop ebp ; VA=0069888E
c3_at 0x7872, 3, ret 0xc ; VA=0069888F
    D7_linker_align 2
c3_at 0x7877, 1, push ebp ; VA=00698894
c3_at 0x7878, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00698895
c3_at 0x787a, 5, call near 0x705944 ; VA=00698897
c3_at 0x787f, 3, mov edx, dword [byte ebp + 8] ; VA=0069889C
c3_at 0x7882, 5, call near 0x706180 ; VA=0069889F
c3_at 0x7887, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006988A4
c3_at 0x7889, 2, je short 0x6988c3 ; VA=006988A6
c3_at 0x788b, 3, mov edx, dword [byte eax + 0x48] ; VA=006988A8
c3_at 0x788e, 3, mov cl, byte [byte ebp + 0xc] ; VA=006988AB
c3_at 0x7891, 3, mov byte [byte edx + 0x30], cl ; VA=006988AE
c3_at 0x7894, 3, mov ecx, dword [byte ebp + 0x10] ; VA=006988B1
c3_at 0x7897, 3, mov dword [byte edx + 0x34], ecx ; VA=006988B4
c3_at 0x789a, 3, mov ecx, dword [byte ebp + 0x14] ; VA=006988B7
c3_at 0x789d, 3, mov dword [byte edx + 0x38], ecx ; VA=006988BA
c3_at 0x78a0, 3, mov eax, dword [byte ebp + 0x18] ; VA=006988BD
c3_at 0x78a3, 3, mov dword [byte edx + 0x3c], eax ; VA=006988C0
c3_at 0x78a6, 1, pop ebp ; VA=006988C3
c3_at 0x78a7, 3, ret 0x14 ; VA=006988C4
    D7_linker_align 1
c3_at 0x78ab, 1, push ebp ; VA=006988C8
c3_at 0x78ac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006988C9
c3_at 0x78ae, 1, push ebx ; VA=006988CB
c3_at 0x78af, 5, call near 0x705944 ; VA=006988CC
c3_at 0x78b4, 3, mov edx, dword [byte ebp + 8] ; VA=006988D1
c3_at 0x78b7, 5, call near 0x706180 ; VA=006988D4
c3_at 0x78bc, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006988D9
c3_at 0x78be, 2, je short 0x698900 ; VA=006988DB
c3_at 0x78c0, 3, mov edx, dword [byte eax + 0x48] ; VA=006988DD
c3_at 0x78c3, 3, mov cl, byte [byte edx + 0x30] ; VA=006988E0
c3_at 0x78c6, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006988E3
c3_at 0x78c9, 2, mov byte [ebx], cl ; VA=006988E6
c3_at 0x78cb, 3, mov ecx, dword [byte edx + 0x34] ; VA=006988E8
c3_at 0x78ce, 3, mov ebx, dword [byte ebp + 0x10] ; VA=006988EB
c3_at 0x78d1, 2, mov dword [ebx], ecx ; VA=006988EE
c3_at 0x78d3, 3, mov ecx, dword [byte edx + 0x38] ; VA=006988F0
c3_at 0x78d6, 3, mov ebx, dword [byte ebp + 0x14] ; VA=006988F3
c3_at 0x78d9, 2, mov dword [ebx], ecx ; VA=006988F6
c3_at 0x78db, 3, mov eax, dword [byte edx + 0x3c] ; VA=006988F8
c3_at 0x78de, 3, mov edx, dword [byte ebp + 0x18] ; VA=006988FB
c3_at 0x78e1, 2, mov dword [edx], eax ; VA=006988FE
c3_at 0x78e3, 1, pop ebx ; VA=00698900
c3_at 0x78e4, 1, pop ebp ; VA=00698901
c3_at 0x78e5, 3, ret 0x14 ; VA=00698902
    D7_linker_align 3
c3_at 0x78eb, 1, push ecx ; VA=00698908
c3_at 0x78ec, 5, call near 0x705944 ; VA=00698909
c3_at 0x78f1, 5, call near 0x705dbc ; VA=0069890E
c3_at 0x78f6, 3, mov eax, dword [byte eax + 0x4c] ; VA=00698913
c3_at 0x78f9, 3, mov eax, dword [byte eax + 0x3c] ; VA=00698916
c3_at 0x78fc, 3, mov dword [esp], eax ; VA=00698919
c3_at 0x78ff, 3, fld dword [esp] ; VA=0069891C
c3_at 0x7902, 1, pop edx ; VA=0069891F
c3_at 0x7903, 1, ret ; VA=00698920
    D7_linker_align 3
c3_at 0x7907, 1, push ebp ; VA=00698924
c3_at 0x7908, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00698925
c3_at 0x790a, 5, call near 0x705944 ; VA=00698927
c3_at 0x790f, 5, call near 0x705dbc ; VA=0069892C
c3_at 0x7914, 3, mov eax, dword [byte eax + 0x4c] ; VA=00698931
c3_at 0x7917, 3, mov edx, dword [byte ebp + 8] ; VA=00698934
c3_at 0x791a, 3, mov dword [byte eax + 0x3c], edx ; VA=00698937
c3_at 0x791d, 5, call near 0x705944 ; VA=0069893A
c3_at 0x7922, 5, call near 0x705dbc ; VA=0069893F
c3_at 0x7927, 3, mov eax, dword [byte eax + 0x50] ; VA=00698944
c3_at 0x792a, 3, mov edx, dword [byte ebp + 8] ; VA=00698947
c3_at 0x792d, 3, mov dword [byte eax + 0x3c], edx ; VA=0069894A
c3_at 0x7930, 5, call near 0x705944 ; VA=0069894D
c3_at 0x7935, 5, call near 0x705dbc ; VA=00698952
c3_at 0x793a, 3, mov eax, dword [byte eax + 0x54] ; VA=00698957
c3_at 0x793d, 3, mov edx, dword [byte ebp + 8] ; VA=0069895A
c3_at 0x7940, 3, mov dword [byte eax + 0x3c], edx ; VA=0069895D
c3_at 0x7943, 5, call near 0x705944 ; VA=00698960
c3_at 0x7948, 5, call near 0x705dbc ; VA=00698965
c3_at 0x794d, 3, mov eax, dword [byte eax + 0x58] ; VA=0069896A
c3_at 0x7950, 3, mov edx, dword [byte ebp + 8] ; VA=0069896D
c3_at 0x7953, 3, mov dword [byte eax + 0x3c], edx ; VA=00698970
c3_at 0x7956, 5, call near 0x705944 ; VA=00698973
c3_at 0x795b, 5, call near 0x705dbc ; VA=00698978
c3_at 0x7960, 3, mov eax, dword [byte eax + 0x5c] ; VA=0069897D
c3_at 0x7963, 3, mov edx, dword [byte ebp + 8] ; VA=00698980
c3_at 0x7966, 3, mov dword [byte eax + 0x3c], edx ; VA=00698983
c3_at 0x7969, 5, call near 0x705944 ; VA=00698986
c3_at 0x796e, 5, call near 0x705dbc ; VA=0069898B
c3_at 0x7973, 3, mov eax, dword [byte eax + 0x60] ; VA=00698990
c3_at 0x7976, 3, mov edx, dword [byte ebp + 8] ; VA=00698993
c3_at 0x7979, 3, mov dword [byte eax + 0x3c], edx ; VA=00698996
c3_at 0x797c, 5, call near 0x705944 ; VA=00698999
c3_at 0x7981, 5, call near 0x705dbc ; VA=0069899E
c3_at 0x7986, 3, mov eax, dword [byte eax + 0x64] ; VA=006989A3
c3_at 0x7989, 3, mov edx, dword [byte ebp + 8] ; VA=006989A6
c3_at 0x798c, 3, mov dword [byte eax + 0x3c], edx ; VA=006989A9
c3_at 0x798f, 5, call near 0x705944 ; VA=006989AC
c3_at 0x7994, 5, call near 0x705dbc ; VA=006989B1
c3_at 0x7999, 3, mov eax, dword [byte eax + 0x68] ; VA=006989B6
c3_at 0x799c, 3, mov edx, dword [byte ebp + 8] ; VA=006989B9
c3_at 0x799f, 3, mov dword [byte eax + 0x3c], edx ; VA=006989BC
c3_at 0x79a2, 1, pop ebp ; VA=006989BF
c3_at 0x79a3, 3, ret 4 ; VA=006989C0
    D7_linker_align 1
c3_at 0x79a7, 1, push ebp ; VA=006989C4
c3_at 0x79a8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006989C5
c3_at 0x79aa, 3, add esp, strict byte -0x80 ; VA=006989C7
c3_at 0x79ad, 1, push ebx ; VA=006989CA
c3_at 0x79ae, 1, push esi ; VA=006989CB
c3_at 0x79af, 5, call near 0x705944 ; VA=006989CC
c3_at 0x79b4, 5, call near 0x705dbc ; VA=006989D1
c3_at 0x79b9, 3, mov eax, dword [byte eax + 0x50] ; VA=006989D6
c3_at 0x79bc, 3, mov ebx, dword [byte eax + 0x38] ; VA=006989D9
c3_at 0x79bf, 4, cmp dword [byte ebx + 4], strict byte 0 ; VA=006989DC
c3_at 0x79c3, 2, jne short 0x698a15 ; VA=006989E0
c3_at 0x79c5, 5, call near 0x705944 ; VA=006989E2
c3_at 0x79ca, 3, mov eax, dword [byte eax + 0x4c] ; VA=006989E7
c3_at 0x79cd, 3, mov eax, dword [byte eax + 0x5c] ; VA=006989EA
c3_at 0x79d0, 3, mov edx, dword [byte eax + 4] ; VA=006989ED
c3_at 0x79d3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006989F0
c3_at 0x79d5, 5, call near 0x84dbf4 ; VA=006989F2
c3_at 0x79da, 3, mov edx, dword [byte ebx + 4] ; VA=006989F7
c3_at 0x79dd, 3, mov eax, dword [byte edx + 4] ; VA=006989FA
c3_at 0x79e0, 3, mov edx, dword [byte edx + 8] ; VA=006989FD
c3_at 0x79e3, 1, push edx ; VA=00698A00
c3_at 0x79e4, 1, push eax ; VA=00698A01
c3_at 0x79e5, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=00698A02
c3_at 0x79e7, 3, mov eax, dword [byte ebx + 0xc] ; VA=00698A04
c3_at 0x79ea, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00698A07
c3_at 0x79ec, 5, call near 0x85c838 ; VA=00698A09
c3_at 0x79f1, 3, mov eax, dword [byte ebx + 4] ; VA=00698A0E
c3_at 0x79f4, 4, mov byte [byte eax + 0x50], strict byte 0 ; VA=00698A11
c3_at 0x79f8, 5, call near 0x705944 ; VA=00698A15
c3_at 0x79fd, 3, mov eax, dword [byte eax + 0x4c] ; VA=00698A1A
c3_at 0x7a00, 3, mov esi, dword [byte eax + 0x5c] ; VA=00698A1D
c3_at 0x7a03, 3, fild dword [byte esi + 8] ; VA=00698A20
c3_at 0x7a06, 3, add esp, strict byte -4 ; VA=00698A23
c3_at 0x7a09, 3, fstp dword [esp] ; VA=00698A26
c3_at 0x7a0c, 1, wait ; VA=00698A29
c3_at 0x7a0d, 3, fild dword [byte esi + 0xc] ; VA=00698A2A
c3_at 0x7a10, 3, add esp, strict byte -4 ; VA=00698A2D
c3_at 0x7a13, 3, fstp dword [esp] ; VA=00698A30
c3_at 0x7a16, 1, wait ; VA=00698A33
c3_at 0x7a17, 5, call near 0x4a6bec ; VA=00698A34
c3_at 0x7a1c, 6, fmul dword [dword 0x698b88] ; VA=00698A39
c3_at 0x7a22, 3, fstp dword [byte ebp - 0x10] ; VA=00698A3F
c3_at 0x7a25, 1, wait ; VA=00698A42
c3_at 0x7a26, 3, push dword [byte ebp + 8] ; VA=00698A43
c3_at 0x7a29, 2, push strict byte 0 ; VA=00698A46
c3_at 0x7a2b, 3, push dword [byte ebp + 0xc] ; VA=00698A48
c3_at 0x7a2e, 3, lea eax, [byte ebp - 0x1c] ; VA=00698A4B
c3_at 0x7a31, 5, call near 0x4a2144 ; VA=00698A4E
c3_at 0x7a36, 3, push dword [byte ebp + 0x10] ; VA=00698A53
c3_at 0x7a39, 2, push strict byte 0 ; VA=00698A56
c3_at 0x7a3b, 3, push dword [byte ebp + 0x14] ; VA=00698A58
c3_at 0x7a3e, 3, lea eax, [byte ebp - 0x28] ; VA=00698A5B
c3_at 0x7a41, 5, call near 0x4a2144 ; VA=00698A5E
c3_at 0x7a46, 3, lea eax, [byte ebp - 0x28] ; VA=00698A63
c3_at 0x7a49, 5, call near 0x4a328c ; VA=00698A66
c3_at 0x7a4e, 3, push dword [byte ebp - 0x10] ; VA=00698A6B
c3_at 0x7a51, 3, lea eax, [byte ebp - 0x34] ; VA=00698A6E
c3_at 0x7a54, 1, push eax ; VA=00698A71
c3_at 0x7a55, 3, lea eax, [byte ebp - 0x40] ; VA=00698A72
c3_at 0x7a58, 1, push eax ; VA=00698A75
c3_at 0x7a59, 3, lea ecx, [byte ebp - 0x28] ; VA=00698A76
c3_at 0x7a5c, 3, lea edx, [byte ebp - 0x1c] ; VA=00698A79
c3_at 0x7a5f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00698A7C
c3_at 0x7a61, 5, call near 0x84b10c ; VA=00698A7E
c3_at 0x7a66, 3, lea eax, [byte ebp - 0x28] ; VA=00698A83
c3_at 0x7a69, 5, call near 0x4a359c ; VA=00698A86
c3_at 0x7a6e, 3, push dword [byte ebp - 0x10] ; VA=00698A8B
c3_at 0x7a71, 3, lea eax, [byte ebp - 0x4c] ; VA=00698A8E
c3_at 0x7a74, 1, push eax ; VA=00698A91
c3_at 0x7a75, 3, lea eax, [byte ebp - 0x58] ; VA=00698A92
c3_at 0x7a78, 1, push eax ; VA=00698A95
c3_at 0x7a79, 3, lea ecx, [byte ebp - 0x28] ; VA=00698A96
c3_at 0x7a7c, 3, lea edx, [byte ebp - 0x1c] ; VA=00698A99
c3_at 0x7a7f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00698A9C
c3_at 0x7a81, 5, call near 0x84b10c ; VA=00698A9E
c3_at 0x7a86, 3, lea ecx, [byte ebp - 0xc] ; VA=00698AA3
c3_at 0x7a89, 3, lea edx, [byte ebp - 0x1c] ; VA=00698AA6
c3_at 0x7a8c, 3, mov eax, dword [byte ebx + 4] ; VA=00698AA9
c3_at 0x7a8f, 5, call near 0x7d9374 ; VA=00698AAC
c3_at 0x7a94, 3, mov ecx, dword [byte ebp - 8] ; VA=00698AB1
c3_at 0x7a97, 3, mov edx, dword [byte ebp - 0xc] ; VA=00698AB4
c3_at 0x7a9a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00698AB7
c3_at 0x7a9c, 5, call near 0x84a958 ; VA=00698AB9
c3_at 0x7aa1, 2, c3rr 0x84, al, al ; test al, al ; VA=00698ABE
c3_at 0x7aa3, 2, je short 0x698ad6 ; VA=00698AC0
c3_at 0x7aa5, 3, lea edx, [byte ebp - 0x4c] ; VA=00698AC2
c3_at 0x7aa8, 3, lea eax, [byte ebp - 0x34] ; VA=00698AC5
c3_at 0x7aab, 5, call near 0x5103e0 ; VA=00698AC8
c3_at 0x7ab0, 3, fstp dword [byte ebp - 4] ; VA=00698ACD
c3_at 0x7ab3, 1, wait ; VA=00698AD0
c3_at 0x7ab4, 5, jmp near 0x698b7d ; VA=00698AD1
c3_at 0x7ab9, 3, lea edx, [byte ebp - 0x58] ; VA=00698AD6
c3_at 0x7abc, 3, lea eax, [byte ebp - 0x1c] ; VA=00698AD9
c3_at 0x7abf, 5, call near 0x5103e0 ; VA=00698ADC
c3_at 0x7ac4, 3, fstp dword [byte ebp - 0x68] ; VA=00698AE1
c3_at 0x7ac7, 1, wait ; VA=00698AE4
c3_at 0x7ac8, 3, lea edx, [byte ebp - 0x40] ; VA=00698AE5
c3_at 0x7acb, 3, lea eax, [byte ebp - 0x1c] ; VA=00698AE8
c3_at 0x7ace, 5, call near 0x5103e0 ; VA=00698AEB
c3_at 0x7ad3, 3, fcomp dword [byte ebp - 0x68] ; VA=00698AF0
c3_at 0x7ad6, 2, fnstsw ax ; VA=00698AF3
c3_at 0x7ad8, 1, sahf ; VA=00698AF5
c3_at 0x7ad9, 2, jbe short 0x698b0c ; VA=00698AF6
c3_at 0x7adb, 3, mov eax, dword [byte ebp - 0x58] ; VA=00698AF8
c3_at 0x7ade, 3, mov dword [byte ebp - 0x64], eax ; VA=00698AFB
c3_at 0x7ae1, 3, mov eax, dword [byte ebp - 0x54] ; VA=00698AFE
c3_at 0x7ae4, 3, mov dword [byte ebp - 0x60], eax ; VA=00698B01
c3_at 0x7ae7, 3, mov eax, dword [byte ebp - 0x50] ; VA=00698B04
c3_at 0x7aea, 3, mov dword [byte ebp - 0x5c], eax ; VA=00698B07
c3_at 0x7aed, 2, jmp short 0x698b26 ; VA=00698B0A
c3_at 0x7aef, 3, mov eax, dword [byte ebp - 0x40] ; VA=00698B0C
c3_at 0x7af2, 3, mov dword [byte ebp - 0x64], eax ; VA=00698B0F
c3_at 0x7af5, 3, mov eax, dword [byte ebp - 0x3c] ; VA=00698B12
c3_at 0x7af8, 3, mov dword [byte ebp - 0x60], eax ; VA=00698B15
c3_at 0x7afb, 3, mov eax, dword [byte ebp - 0x38] ; VA=00698B18
c3_at 0x7afe, 3, mov dword [byte ebp - 0x5c], eax ; VA=00698B1B
c3_at 0x7b01, 3, lea eax, [byte ebp - 0x28] ; VA=00698B1E
c3_at 0x7b04, 5, call near 0x4a359c ; VA=00698B21
c3_at 0x7b09, 5, push strict dword 0x358637bd ; VA=00698B26
c3_at 0x7b0e, 3, lea edx, [byte ebp - 0x80] ; VA=00698B2B
c3_at 0x7b11, 3, lea eax, [byte ebp - 0x28] ; VA=00698B2E
c3_at 0x7b14, 5, call near 0x4a368c ; VA=00698B31
c3_at 0x7b19, 3, lea edx, [byte ebp - 0x80] ; VA=00698B36
c3_at 0x7b1c, 3, lea ecx, [byte ebp - 0x74] ; VA=00698B39
c3_at 0x7b1f, 3, lea eax, [byte ebp - 0x64] ; VA=00698B3C
c3_at 0x7b22, 5, call near 0x4a2338 ; VA=00698B3F
c3_at 0x7b27, 3, mov eax, dword [byte ebp - 0x74] ; VA=00698B44
c3_at 0x7b2a, 3, mov dword [byte ebp - 0x64], eax ; VA=00698B47
c3_at 0x7b2d, 3, mov eax, dword [byte ebp - 0x70] ; VA=00698B4A
c3_at 0x7b30, 3, mov dword [byte ebp - 0x60], eax ; VA=00698B4D
c3_at 0x7b33, 3, mov eax, dword [byte ebp - 0x6c] ; VA=00698B50
c3_at 0x7b36, 3, mov dword [byte ebp - 0x5c], eax ; VA=00698B53
c3_at 0x7b39, 3, push dword [byte ebp - 0x10] ; VA=00698B56
c3_at 0x7b3c, 3, lea eax, [byte ebp - 0x34] ; VA=00698B59
c3_at 0x7b3f, 1, push eax ; VA=00698B5C
c3_at 0x7b40, 3, lea eax, [byte ebp - 0x40] ; VA=00698B5D
c3_at 0x7b43, 1, push eax ; VA=00698B60
c3_at 0x7b44, 3, lea ecx, [byte ebp - 0x28] ; VA=00698B61
c3_at 0x7b47, 3, lea edx, [byte ebp - 0x64] ; VA=00698B64
c3_at 0x7b4a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00698B67
c3_at 0x7b4c, 5, call near 0x84b10c ; VA=00698B69
c3_at 0x7b51, 3, lea edx, [byte ebp - 0x34] ; VA=00698B6E
c3_at 0x7b54, 3, lea eax, [byte ebp - 0x64] ; VA=00698B71
c3_at 0x7b57, 5, call near 0x5103e0 ; VA=00698B74
c3_at 0x7b5c, 3, fstp dword [byte ebp - 4] ; VA=00698B79
c3_at 0x7b5f, 1, wait ; VA=00698B7C
c3_at 0x7b60, 3, fld dword [byte ebp - 4] ; VA=00698B7D
c3_at 0x7b63, 1, pop esi ; VA=00698B80
c3_at 0x7b64, 1, pop ebx ; VA=00698B81
c3_at 0x7b65, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00698B82
c3_at 0x7b67, 1, pop ebp ; VA=00698B84
c3_at 0x7b68, 3, ret 0x10 ; VA=00698B85
    db 0x0, 0x0, 0x0, 0x40 ; literal@00698b88.GetSLogicTestLineDistance
c3_at 0x7b6f, 1, push ebp ; VA=00698B8C
c3_at 0x7b70, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00698B8D
c3_at 0x7b72, 3, add esp, strict byte -0x14 ; VA=00698B8F
c3_at 0x7b75, 1, push ebx ; VA=00698B92
c3_at 0x7b76, 1, push esi ; VA=00698B93
c3_at 0x7b77, 1, push edi ; VA=00698B94
c3_at 0x7b78, 5, call near 0x705944 ; VA=00698B95
c3_at 0x7b7d, 3, mov edx, dword [byte ebp + 8] ; VA=00698B9A
c3_at 0x7b80, 5, call near 0x706180 ; VA=00698B9D
c3_at 0x7b85, 3, mov dword [byte ebp - 4], eax ; VA=00698BA2
c3_at 0x7b88, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00698BA5
c3_at 0x7b8a, 4, cmp dword [byte ebp - 4], strict byte 0 ; VA=00698BA7
c3_at 0x7b8e, 6, je near 0x698d76 ; VA=00698BAB
c3_at 0x7b94, 3, mov eax, dword [byte ebp + 0xc] ; VA=00698BB1
c3_at 0x7b97, 6, mov dword [eax], strict dword 0x7f7fc99e ; VA=00698BB4
c3_at 0x7b9d, 3, mov eax, dword [byte ebp + 0x10] ; VA=00698BBA
c3_at 0x7ba0, 6, mov dword [eax], strict dword 0xff7fc99e ; VA=00698BBD
c3_at 0x7ba6, 3, mov eax, dword [byte ebp + 0x14] ; VA=00698BC3
c3_at 0x7ba9, 6, mov dword [eax], strict dword 0x7f7fc99e ; VA=00698BC6
c3_at 0x7baf, 3, mov eax, dword [byte ebp + 0x18] ; VA=00698BCC
c3_at 0x7bb2, 6, mov dword [eax], strict dword 0xff7fc99e ; VA=00698BCF
c3_at 0x7bb8, 5, call near 0x705944 ; VA=00698BD5
c3_at 0x7bbd, 3, mov eax, dword [byte eax + 0x4c] ; VA=00698BDA
c3_at 0x7bc0, 6, mov eax, dword [dword eax + 0x168] ; VA=00698BDD
c3_at 0x7bc6, 3, mov eax, dword [byte eax + 0x30] ; VA=00698BE3
c3_at 0x7bc9, 5, call near 0x425ddc ; VA=00698BE6
c3_at 0x7bce, 1, dec eax ; VA=00698BEB
c3_at 0x7bcf, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00698BEC
c3_at 0x7bd1, 6, jl near 0x698d76 ; VA=00698BEE
c3_at 0x7bd7, 1, inc eax ; VA=00698BF4
c3_at 0x7bd8, 3, mov dword [byte ebp - 0x10], eax ; VA=00698BF5
c3_at 0x7bdb, 7, mov dword [byte ebp - 8], strict dword 0 ; VA=00698BF8
c3_at 0x7be2, 5, call near 0x705944 ; VA=00698BFF
c3_at 0x7be7, 3, mov eax, dword [byte eax + 0x4c] ; VA=00698C04
c3_at 0x7bea, 6, mov eax, dword [dword eax + 0x168] ; VA=00698C07
c3_at 0x7bf0, 3, mov eax, dword [byte eax + 0x30] ; VA=00698C0D
c3_at 0x7bf3, 3, mov edx, dword [byte ebp - 8] ; VA=00698C10
c3_at 0x7bf6, 5, call near 0x74a2b8 ; VA=00698C13
c3_at 0x7bfb, 3, mov eax, dword [byte eax + 0x14] ; VA=00698C18
c3_at 0x7bfe, 3, mov edx, dword [byte ebp - 4] ; VA=00698C1B
c3_at 0x7c01, 3, mov edx, dword [byte edx + 0xc] ; VA=00698C1E
c3_at 0x7c04, 5, call near 0x40580c ; VA=00698C21
c3_at 0x7c09, 6, jne near 0x698d6a ; VA=00698C26
c3_at 0x7c0f, 5, call near 0x705944 ; VA=00698C2C
c3_at 0x7c14, 3, mov eax, dword [byte eax + 0x4c] ; VA=00698C31
c3_at 0x7c17, 6, mov eax, dword [dword eax + 0x168] ; VA=00698C34
c3_at 0x7c1d, 3, mov eax, dword [byte eax + 0x30] ; VA=00698C3A
c3_at 0x7c20, 3, mov edx, dword [byte ebp - 8] ; VA=00698C3D
c3_at 0x7c23, 5, call near 0x74a2b8 ; VA=00698C40
c3_at 0x7c28, 3, mov esi, dword [byte eax + 0x1c] ; VA=00698C45
c3_at 0x7c2b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00698C48
c3_at 0x7c2d, 5, call near 0x425ddc ; VA=00698C4A
c3_at 0x7c32, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00698C4F
c3_at 0x7c34, 2, jle short 0x698c72 ; VA=00698C51
c3_at 0x7c36, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00698C53
c3_at 0x7c38, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00698C55
c3_at 0x7c3a, 5, call near 0x749cec ; VA=00698C57
c3_at 0x7c3f, 3, mov edx, dword [byte eax + 0x2c] ; VA=00698C5C
c3_at 0x7c42, 3, mov eax, dword [byte ebp - 4] ; VA=00698C5F
c3_at 0x7c45, 5, call near 0x78e3f4 ; VA=00698C62
c3_at 0x7c4a, 5, call near 0x4ca7dc ; VA=00698C67
c3_at 0x7c4f, 3, fstp dword [byte ebp - 0xc] ; VA=00698C6C
c3_at 0x7c52, 1, wait ; VA=00698C6F
c3_at 0x7c53, 2, jmp short 0x698c77 ; VA=00698C70
c3_at 0x7c55, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00698C72
c3_at 0x7c57, 3, mov dword [byte ebp - 0xc], eax ; VA=00698C74
c3_at 0x7c5a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00698C77
c3_at 0x7c5c, 5, call near 0x425ddc ; VA=00698C79
c3_at 0x7c61, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00698C7E
c3_at 0x7c63, 1, dec edi ; VA=00698C80
c3_at 0x7c64, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=00698C81
c3_at 0x7c66, 6, jl near 0x698d30 ; VA=00698C83
c3_at 0x7c6c, 1, inc edi ; VA=00698C89
c3_at 0x7c6d, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00698C8A
c3_at 0x7c6f, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00698C8C
c3_at 0x7c71, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00698C8E
c3_at 0x7c73, 5, call near 0x749cec ; VA=00698C90
c3_at 0x7c78, 3, fld dword [byte eax + 0x54] ; VA=00698C95
c3_at 0x7c7b, 3, mov eax, dword [byte ebp + 0xc] ; VA=00698C98
c3_at 0x7c7e, 2, fcomp dword [eax] ; VA=00698C9B
c3_at 0x7c80, 2, fnstsw ax ; VA=00698C9D
c3_at 0x7c82, 1, sahf ; VA=00698C9F
c3_at 0x7c83, 2, jae short 0x698cb3 ; VA=00698CA0
c3_at 0x7c85, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00698CA2
c3_at 0x7c87, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00698CA4
c3_at 0x7c89, 5, call near 0x749cec ; VA=00698CA6
c3_at 0x7c8e, 3, mov eax, dword [byte eax + 0x54] ; VA=00698CAB
c3_at 0x7c91, 3, mov edx, dword [byte ebp + 0xc] ; VA=00698CAE
c3_at 0x7c94, 2, mov dword [edx], eax ; VA=00698CB1
c3_at 0x7c96, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00698CB3
c3_at 0x7c98, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00698CB5
c3_at 0x7c9a, 5, call near 0x749cec ; VA=00698CB7
c3_at 0x7c9f, 3, fld dword [byte eax + 0x54] ; VA=00698CBC
c3_at 0x7ca2, 3, mov eax, dword [byte ebp + 0x10] ; VA=00698CBF
c3_at 0x7ca5, 2, fcomp dword [eax] ; VA=00698CC2
c3_at 0x7ca7, 2, fnstsw ax ; VA=00698CC4
c3_at 0x7ca9, 1, sahf ; VA=00698CC6
c3_at 0x7caa, 2, jbe short 0x698cda ; VA=00698CC7
c3_at 0x7cac, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00698CC9
c3_at 0x7cae, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00698CCB
c3_at 0x7cb0, 5, call near 0x749cec ; VA=00698CCD
c3_at 0x7cb5, 3, mov eax, dword [byte eax + 0x54] ; VA=00698CD2
c3_at 0x7cb8, 3, mov edx, dword [byte ebp + 0x10] ; VA=00698CD5
c3_at 0x7cbb, 2, mov dword [edx], eax ; VA=00698CD8
c3_at 0x7cbd, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00698CDA
c3_at 0x7cbf, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00698CDC
c3_at 0x7cc1, 5, call near 0x749cec ; VA=00698CDE
c3_at 0x7cc6, 3, fld dword [byte eax + 0x5c] ; VA=00698CE3
c3_at 0x7cc9, 3, mov eax, dword [byte ebp + 0x14] ; VA=00698CE6
c3_at 0x7ccc, 2, fcomp dword [eax] ; VA=00698CE9
c3_at 0x7cce, 2, fnstsw ax ; VA=00698CEB
c3_at 0x7cd0, 1, sahf ; VA=00698CED
c3_at 0x7cd1, 2, jae short 0x698d01 ; VA=00698CEE
c3_at 0x7cd3, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00698CF0
c3_at 0x7cd5, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00698CF2
c3_at 0x7cd7, 5, call near 0x749cec ; VA=00698CF4
c3_at 0x7cdc, 3, mov eax, dword [byte eax + 0x5c] ; VA=00698CF9
c3_at 0x7cdf, 3, mov edx, dword [byte ebp + 0x14] ; VA=00698CFC
c3_at 0x7ce2, 2, mov dword [edx], eax ; VA=00698CFF
c3_at 0x7ce4, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00698D01
c3_at 0x7ce6, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00698D03
c3_at 0x7ce8, 5, call near 0x749cec ; VA=00698D05
c3_at 0x7ced, 3, fld dword [byte eax + 0x5c] ; VA=00698D0A
c3_at 0x7cf0, 3, mov eax, dword [byte ebp + 0x18] ; VA=00698D0D
c3_at 0x7cf3, 2, fcomp dword [eax] ; VA=00698D10
c3_at 0x7cf5, 2, fnstsw ax ; VA=00698D12
c3_at 0x7cf7, 1, sahf ; VA=00698D14
c3_at 0x7cf8, 2, jbe short 0x698d28 ; VA=00698D15
c3_at 0x7cfa, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00698D17
c3_at 0x7cfc, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00698D19
c3_at 0x7cfe, 5, call near 0x749cec ; VA=00698D1B
c3_at 0x7d03, 3, mov eax, dword [byte eax + 0x5c] ; VA=00698D20
c3_at 0x7d06, 3, mov edx, dword [byte ebp + 0x18] ; VA=00698D23
c3_at 0x7d09, 2, mov dword [edx], eax ; VA=00698D26
c3_at 0x7d0b, 1, inc ebx ; VA=00698D28
c3_at 0x7d0c, 1, dec edi ; VA=00698D29
c3_at 0x7d0d, 6, jne near 0x698c8c ; VA=00698D2A
c3_at 0x7d13, 3, mov eax, dword [byte ebp + 0xc] ; VA=00698D30
c3_at 0x7d16, 2, fld dword [eax] ; VA=00698D33
c3_at 0x7d18, 3, fsub dword [byte ebp - 0xc] ; VA=00698D35
c3_at 0x7d1b, 3, mov eax, dword [byte ebp + 0xc] ; VA=00698D38
c3_at 0x7d1e, 2, fstp dword [eax] ; VA=00698D3B
c3_at 0x7d20, 1, wait ; VA=00698D3D
c3_at 0x7d21, 3, mov eax, dword [byte ebp + 0x10] ; VA=00698D3E
c3_at 0x7d24, 2, fld dword [eax] ; VA=00698D41
c3_at 0x7d26, 3, fadd dword [byte ebp - 0xc] ; VA=00698D43
c3_at 0x7d29, 3, mov eax, dword [byte ebp + 0x10] ; VA=00698D46
c3_at 0x7d2c, 2, fstp dword [eax] ; VA=00698D49
c3_at 0x7d2e, 1, wait ; VA=00698D4B
c3_at 0x7d2f, 3, mov eax, dword [byte ebp + 0x14] ; VA=00698D4C
c3_at 0x7d32, 2, fld dword [eax] ; VA=00698D4F
c3_at 0x7d34, 3, fsub dword [byte ebp - 0xc] ; VA=00698D51
c3_at 0x7d37, 3, mov eax, dword [byte ebp + 0x14] ; VA=00698D54
c3_at 0x7d3a, 2, fstp dword [eax] ; VA=00698D57
c3_at 0x7d3c, 1, wait ; VA=00698D59
c3_at 0x7d3d, 3, mov eax, dword [byte ebp + 0x18] ; VA=00698D5A
c3_at 0x7d40, 2, fld dword [eax] ; VA=00698D5D
c3_at 0x7d42, 3, fadd dword [byte ebp - 0xc] ; VA=00698D5F
c3_at 0x7d45, 3, mov eax, dword [byte ebp + 0x18] ; VA=00698D62
c3_at 0x7d48, 2, fstp dword [eax] ; VA=00698D65
c3_at 0x7d4a, 1, wait ; VA=00698D67
c3_at 0x7d4b, 2, mov bl, strict byte 1 ; VA=00698D68
c3_at 0x7d4d, 3, inc dword [byte ebp - 8] ; VA=00698D6A
c3_at 0x7d50, 3, dec dword [byte ebp - 0x10] ; VA=00698D6D
c3_at 0x7d53, 6, jne near 0x698bff ; VA=00698D70
c3_at 0x7d59, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=00698D76
c3_at 0x7d5b, 2, jne short 0x698ddb ; VA=00698D78
c3_at 0x7d5d, 5, call near 0x705944 ; VA=00698D7A
c3_at 0x7d62, 3, mov eax, dword [byte eax + 0x4c] ; VA=00698D7F
c3_at 0x7d65, 3, mov eax, dword [byte eax + 0x5c] ; VA=00698D82
c3_at 0x7d68, 3, mov edx, dword [byte eax + 8] ; VA=00698D85
c3_at 0x7d6b, 2, c3rr 0x8b, ecx, edx ; mov ecx, edx ; VA=00698D88
c3_at 0x7d6d, 2, neg ecx ; VA=00698D8A
c3_at 0x7d6f, 3, mov dword [byte ebp - 0x14], ecx ; VA=00698D8C
c3_at 0x7d72, 3, fild dword [byte ebp - 0x14] ; VA=00698D8F
c3_at 0x7d75, 6, fdiv dword [dword 0x698de4] ; VA=00698D92
c3_at 0x7d7b, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00698D98
c3_at 0x7d7e, 2, fstp dword [ecx] ; VA=00698D9B
c3_at 0x7d80, 1, wait ; VA=00698D9D
c3_at 0x7d81, 3, mov dword [byte ebp - 0x14], edx ; VA=00698D9E
c3_at 0x7d84, 3, fild dword [byte ebp - 0x14] ; VA=00698DA1
c3_at 0x7d87, 6, fdiv dword [dword 0x698de4] ; VA=00698DA4
c3_at 0x7d8d, 3, mov edx, dword [byte ebp + 0x10] ; VA=00698DAA
c3_at 0x7d90, 2, fstp dword [edx] ; VA=00698DAD
c3_at 0x7d92, 1, wait ; VA=00698DAF
c3_at 0x7d93, 3, mov edx, dword [byte eax + 0xc] ; VA=00698DB0
c3_at 0x7d96, 2, c3rr 0x8b, ecx, edx ; mov ecx, edx ; VA=00698DB3
c3_at 0x7d98, 2, neg ecx ; VA=00698DB5
c3_at 0x7d9a, 3, mov dword [byte ebp - 0x14], ecx ; VA=00698DB7
c3_at 0x7d9d, 3, fild dword [byte ebp - 0x14] ; VA=00698DBA
c3_at 0x7da0, 6, fdiv dword [dword 0x698de4] ; VA=00698DBD
c3_at 0x7da6, 3, mov ecx, dword [byte ebp + 0x14] ; VA=00698DC3
c3_at 0x7da9, 2, fstp dword [ecx] ; VA=00698DC6
c3_at 0x7dab, 1, wait ; VA=00698DC8
c3_at 0x7dac, 3, mov dword [byte ebp - 0x14], edx ; VA=00698DC9
c3_at 0x7daf, 3, fild dword [byte ebp - 0x14] ; VA=00698DCC
c3_at 0x7db2, 6, fdiv dword [dword 0x698de4] ; VA=00698DCF
c3_at 0x7db8, 3, mov eax, dword [byte ebp + 0x18] ; VA=00698DD5
c3_at 0x7dbb, 2, fstp dword [eax] ; VA=00698DD8
c3_at 0x7dbd, 1, wait ; VA=00698DDA
c3_at 0x7dbe, 1, pop edi ; VA=00698DDB
c3_at 0x7dbf, 1, pop esi ; VA=00698DDC
c3_at 0x7dc0, 1, pop ebx ; VA=00698DDD
c3_at 0x7dc1, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00698DDE
c3_at 0x7dc3, 1, pop ebp ; VA=00698DE0
c3_at 0x7dc4, 3, ret 0x14 ; VA=00698DE1
    db 0x0, 0x0, 0x0, 0x40 ; literal@00698de4.GetCastlePlayerBounds
c3_at 0x7dcb, 1, push ebp ; VA=00698DE8
c3_at 0x7dcc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00698DE9
c3_at 0x7dce, 6, add esp, strict dword 0xffffff30 ; VA=00698DEB
c3_at 0x7dd4, 1, push ebx ; VA=00698DF1
c3_at 0x7dd5, 1, push esi ; VA=00698DF2
c3_at 0x7dd6, 1, push edi ; VA=00698DF3
c3_at 0x7dd7, 5, call near 0x705944 ; VA=00698DF4
c3_at 0x7ddc, 3, mov edx, dword [byte ebp + 8] ; VA=00698DF9
c3_at 0x7ddf, 5, call near 0x706180 ; VA=00698DFC
c3_at 0x7de4, 3, mov dword [byte ebp - 8], eax ; VA=00698E01
c3_at 0x7de7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00698E04
c3_at 0x7de9, 3, mov dword [byte ebp - 4], eax ; VA=00698E06
c3_at 0x7dec, 4, cmp dword [byte ebp - 8], strict byte 0 ; VA=00698E09
c3_at 0x7df0, 6, je near 0x69928b ; VA=00698E0D
c3_at 0x7df6, 5, call near 0x705944 ; VA=00698E13
c3_at 0x7dfb, 3, mov eax, dword [byte eax + 0x4c] ; VA=00698E18
c3_at 0x7dfe, 3, mov ebx, dword [byte eax + 0x5c] ; VA=00698E1B
c3_at 0x7e01, 3, mov eax, dword [byte ebx + 8] ; VA=00698E1E
c3_at 0x7e04, 2, neg eax ; VA=00698E21
c3_at 0x7e06, 6, mov dword [dword ebp - 0xa4], eax ; VA=00698E23
c3_at 0x7e0c, 6, fild dword [dword ebp - 0xa4] ; VA=00698E29
c3_at 0x7e12, 6, fdiv dword [dword 0x699298] ; VA=00698E2F
c3_at 0x7e18, 3, add esp, strict byte -4 ; VA=00698E35
c3_at 0x7e1b, 3, fstp dword [esp] ; VA=00698E38
c3_at 0x7e1e, 1, wait ; VA=00698E3B
c3_at 0x7e1f, 2, push strict byte 0 ; VA=00698E3C
c3_at 0x7e21, 3, mov eax, dword [byte ebx + 0xc] ; VA=00698E3E
c3_at 0x7e24, 2, neg eax ; VA=00698E41
c3_at 0x7e26, 6, mov dword [dword ebp - 0xa8], eax ; VA=00698E43
c3_at 0x7e2c, 6, fild dword [dword ebp - 0xa8] ; VA=00698E49
c3_at 0x7e32, 6, fdiv dword [dword 0x699298] ; VA=00698E4F
c3_at 0x7e38, 3, add esp, strict byte -4 ; VA=00698E55
c3_at 0x7e3b, 3, fstp dword [esp] ; VA=00698E58
c3_at 0x7e3e, 1, wait ; VA=00698E5B
c3_at 0x7e3f, 6, lea eax, [dword ebp - 0xa0] ; VA=00698E5C
c3_at 0x7e45, 5, call near 0x4a2188 ; VA=00698E62
c3_at 0x7e4a, 3, mov eax, dword [byte ebx + 8] ; VA=00698E67
c3_at 0x7e4d, 2, neg eax ; VA=00698E6A
c3_at 0x7e4f, 6, mov dword [dword ebp - 0xa4], eax ; VA=00698E6C
c3_at 0x7e55, 6, fild dword [dword ebp - 0xa4] ; VA=00698E72
c3_at 0x7e5b, 6, fdiv dword [dword 0x699298] ; VA=00698E78
c3_at 0x7e61, 3, add esp, strict byte -4 ; VA=00698E7E
c3_at 0x7e64, 3, fstp dword [esp] ; VA=00698E81
c3_at 0x7e67, 1, wait ; VA=00698E84
c3_at 0x7e68, 2, push strict byte 0 ; VA=00698E85
c3_at 0x7e6a, 3, fild dword [byte ebx + 0xc] ; VA=00698E87
c3_at 0x7e6d, 6, fdiv dword [dword 0x699298] ; VA=00698E8A
c3_at 0x7e73, 3, add esp, strict byte -4 ; VA=00698E90
c3_at 0x7e76, 3, fstp dword [esp] ; VA=00698E93
c3_at 0x7e79, 1, wait ; VA=00698E96
c3_at 0x7e7a, 6, lea eax, [dword ebp - 0x94] ; VA=00698E97
c3_at 0x7e80, 5, call near 0x4a2188 ; VA=00698E9D
c3_at 0x7e85, 3, fild dword [byte ebx + 8] ; VA=00698EA2
c3_at 0x7e88, 6, fdiv dword [dword 0x699298] ; VA=00698EA5
c3_at 0x7e8e, 3, add esp, strict byte -4 ; VA=00698EAB
c3_at 0x7e91, 3, fstp dword [esp] ; VA=00698EAE
c3_at 0x7e94, 1, wait ; VA=00698EB1
c3_at 0x7e95, 2, push strict byte 0 ; VA=00698EB2
c3_at 0x7e97, 3, fild dword [byte ebx + 0xc] ; VA=00698EB4
c3_at 0x7e9a, 6, fdiv dword [dword 0x699298] ; VA=00698EB7
c3_at 0x7ea0, 3, add esp, strict byte -4 ; VA=00698EBD
c3_at 0x7ea3, 3, fstp dword [esp] ; VA=00698EC0
c3_at 0x7ea6, 1, wait ; VA=00698EC3
c3_at 0x7ea7, 6, lea eax, [dword ebp - 0x88] ; VA=00698EC4
c3_at 0x7ead, 5, call near 0x4a2188 ; VA=00698ECA
c3_at 0x7eb2, 3, fild dword [byte ebx + 8] ; VA=00698ECF
c3_at 0x7eb5, 6, fdiv dword [dword 0x699298] ; VA=00698ED2
c3_at 0x7ebb, 3, add esp, strict byte -4 ; VA=00698ED8
c3_at 0x7ebe, 3, fstp dword [esp] ; VA=00698EDB
c3_at 0x7ec1, 1, wait ; VA=00698EDE
c3_at 0x7ec2, 2, push strict byte 0 ; VA=00698EDF
c3_at 0x7ec4, 3, mov eax, dword [byte ebx + 0xc] ; VA=00698EE1
c3_at 0x7ec7, 2, neg eax ; VA=00698EE4
c3_at 0x7ec9, 6, mov dword [dword ebp - 0xa4], eax ; VA=00698EE6
c3_at 0x7ecf, 6, fild dword [dword ebp - 0xa4] ; VA=00698EEC
c3_at 0x7ed5, 6, fdiv dword [dword 0x699298] ; VA=00698EF2
c3_at 0x7edb, 3, add esp, strict byte -4 ; VA=00698EF8
c3_at 0x7ede, 3, fstp dword [esp] ; VA=00698EFB
c3_at 0x7ee1, 1, wait ; VA=00698EFE
c3_at 0x7ee2, 3, lea eax, [byte ebp - 0x7c] ; VA=00698EFF
c3_at 0x7ee5, 5, call near 0x4a2188 ; VA=00698F02
c3_at 0x7eea, 7, mov dword [byte ebp - 0x20], strict dword 0xbf800000 ; VA=00698F07
c3_at 0x7ef1, 5, call near 0x705944 ; VA=00698F0E
c3_at 0x7ef6, 3, mov eax, dword [byte eax + 0x4c] ; VA=00698F13
c3_at 0x7ef9, 6, mov eax, dword [dword eax + 0x168] ; VA=00698F16
c3_at 0x7eff, 3, mov eax, dword [byte eax + 0x30] ; VA=00698F1C
c3_at 0x7f02, 5, call near 0x425ddc ; VA=00698F1F
c3_at 0x7f07, 1, dec eax ; VA=00698F24
c3_at 0x7f08, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00698F25
c3_at 0x7f0a, 6, jl near 0x69928b ; VA=00698F27
c3_at 0x7f10, 1, inc eax ; VA=00698F2D
c3_at 0x7f11, 3, mov dword [byte ebp - 0x28], eax ; VA=00698F2E
c3_at 0x7f14, 7, mov dword [byte ebp - 0xc], strict dword 0 ; VA=00698F31
c3_at 0x7f1b, 5, call near 0x705944 ; VA=00698F38
c3_at 0x7f20, 3, mov eax, dword [byte eax + 0x4c] ; VA=00698F3D
c3_at 0x7f23, 6, mov eax, dword [dword eax + 0x168] ; VA=00698F40
c3_at 0x7f29, 3, mov eax, dword [byte eax + 0x30] ; VA=00698F46
c3_at 0x7f2c, 3, mov edx, dword [byte ebp - 0xc] ; VA=00698F49
c3_at 0x7f2f, 5, call near 0x74a2b8 ; VA=00698F4C
c3_at 0x7f34, 3, mov eax, dword [byte eax + 0x14] ; VA=00698F51
c3_at 0x7f37, 3, mov edx, dword [byte ebp - 8] ; VA=00698F54
c3_at 0x7f3a, 3, mov edx, dword [byte edx + 0xc] ; VA=00698F57
c3_at 0x7f3d, 5, call near 0x40580c ; VA=00698F5A
c3_at 0x7f42, 6, jne near 0x69927f ; VA=00698F5F
c3_at 0x7f48, 5, call near 0x705944 ; VA=00698F65
c3_at 0x7f4d, 3, mov eax, dword [byte eax + 0x4c] ; VA=00698F6A
c3_at 0x7f50, 6, mov eax, dword [dword eax + 0x168] ; VA=00698F6D
c3_at 0x7f56, 3, mov eax, dword [byte eax + 0x30] ; VA=00698F73
c3_at 0x7f59, 3, mov edx, dword [byte ebp - 0xc] ; VA=00698F76
c3_at 0x7f5c, 5, call near 0x74a2b8 ; VA=00698F79
c3_at 0x7f61, 3, mov eax, dword [byte eax + 0x1c] ; VA=00698F7E
c3_at 0x7f64, 3, mov dword [byte ebp - 0x2c], eax ; VA=00698F81
c3_at 0x7f67, 3, mov eax, dword [byte ebp - 0x2c] ; VA=00698F84
c3_at 0x7f6a, 5, call near 0x425ddc ; VA=00698F87
c3_at 0x7f6f, 1, dec eax ; VA=00698F8C
c3_at 0x7f70, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00698F8D
c3_at 0x7f72, 6, jl near 0x69927f ; VA=00698F8F
c3_at 0x7f78, 1, inc eax ; VA=00698F95
c3_at 0x7f79, 3, mov dword [byte ebp - 0x30], eax ; VA=00698F96
c3_at 0x7f7c, 7, mov dword [byte ebp - 0x10], strict dword 0 ; VA=00698F99
c3_at 0x7f83, 3, mov edx, dword [byte ebp - 0x10] ; VA=00698FA0
c3_at 0x7f86, 3, mov eax, dword [byte ebp - 0x2c] ; VA=00698FA3
c3_at 0x7f89, 5, call near 0x749cec ; VA=00698FA6
c3_at 0x7f8e, 4, cmp byte [byte eax + 0x30], strict byte 2 ; VA=00698FAB
c3_at 0x7f92, 6, jne near 0x699273 ; VA=00698FAF
c3_at 0x7f98, 4, mov byte [byte ebp - 0x21], strict byte 0 ; VA=00698FB5
c3_at 0x7f9c, 3, mov edx, dword [byte ebp - 0x10] ; VA=00698FB9
c3_at 0x7f9f, 3, mov eax, dword [byte ebp - 0x2c] ; VA=00698FBC
c3_at 0x7fa2, 5, call near 0x749cec ; VA=00698FBF
c3_at 0x7fa7, 3, mov edx, dword [byte eax + 0x2c] ; VA=00698FC4
c3_at 0x7faa, 3, mov eax, dword [byte ebp - 8] ; VA=00698FC7
c3_at 0x7fad, 5, call near 0x78e3f4 ; VA=00698FCA
c3_at 0x7fb2, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00698FCF
c3_at 0x7fb4, 5, call near 0x705944 ; VA=00698FD1
c3_at 0x7fb9, 3, mov eax, dword [byte eax + 0x4c] ; VA=00698FD6
c3_at 0x7fbc, 6, mov eax, dword [dword eax + 0x168] ; VA=00698FD9
c3_at 0x7fc2, 3, mov eax, dword [byte eax + 0x7c] ; VA=00698FDF
c3_at 0x7fc5, 3, mov eax, dword [byte eax + 0xc] ; VA=00698FE2
c3_at 0x7fc8, 1, dec eax ; VA=00698FE5
c3_at 0x7fc9, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00698FE6
c3_at 0x7fcb, 6, jl near 0x6991ac ; VA=00698FE8
c3_at 0x7fd1, 1, inc eax ; VA=00698FEE
c3_at 0x7fd2, 3, mov dword [byte ebp - 0x34], eax ; VA=00698FEF
c3_at 0x7fd5, 2, c3rr 0x33, edi, edi ; xor edi, edi ; VA=00698FF2
c3_at 0x7fd7, 5, call near 0x705944 ; VA=00698FF4
c3_at 0x7fdc, 3, mov eax, dword [byte eax + 0x4c] ; VA=00698FF9
c3_at 0x7fdf, 6, mov eax, dword [dword eax + 0x168] ; VA=00698FFC
c3_at 0x7fe5, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699002
c3_at 0x7fe8, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00699005
c3_at 0x7fea, 5, call near 0x89df30 ; VA=00699007
c3_at 0x7fef, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0069900C
c3_at 0x7ff1, 6, lea edx, [dword ebp - 0xb4] ; VA=0069900E
c3_at 0x7ff7, 3, mov eax, dword [byte ebx + 0x44] ; VA=00699014
c3_at 0x7ffa, 5, call near 0x890d28 ; VA=00699017
c3_at 0x7fff, 6, lea edx, [dword ebp - 0xb4] ; VA=0069901C
c3_at 0x8005, 3, lea eax, [byte esi + 0x14] ; VA=00699022
c3_at 0x8008, 5, call near 0x5103e0 ; VA=00699025
c3_at 0x800d, 6, fstp dword [dword ebp - 0xa4] ; VA=0069902A
c3_at 0x8013, 1, wait ; VA=00699030
c3_at 0x8014, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00699031
c3_at 0x8016, 5, call near 0x4ca7dc ; VA=00699033
c3_at 0x801b, 6, fcomp dword [dword ebp - 0xa4] ; VA=00699038
c3_at 0x8021, 2, fnstsw ax ; VA=0069903E
c3_at 0x8023, 1, sahf ; VA=00699040
c3_at 0x8024, 6, ja near 0x6991a2 ; VA=00699041
c3_at 0x802a, 6, lea edx, [dword ebp - 0xb4] ; VA=00699047
c3_at 0x8030, 3, mov eax, dword [byte ebx + 0x44] ; VA=0069904D
c3_at 0x8033, 5, call near 0x890d28 ; VA=00699050
c3_at 0x8038, 6, lea edx, [dword ebp - 0xb4] ; VA=00699055
c3_at 0x803e, 3, lea eax, [byte esi + 0x20] ; VA=0069905B
c3_at 0x8041, 5, call near 0x5103e0 ; VA=0069905E
c3_at 0x8046, 6, fstp dword [dword ebp - 0xa8] ; VA=00699063
c3_at 0x804c, 1, wait ; VA=00699069
c3_at 0x804d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069906A
c3_at 0x804f, 5, call near 0x4ca7dc ; VA=0069906C
c3_at 0x8054, 6, fcomp dword [dword ebp - 0xa8] ; VA=00699071
c3_at 0x805a, 2, fnstsw ax ; VA=00699077
c3_at 0x805c, 1, sahf ; VA=00699079
c3_at 0x805d, 6, ja near 0x6991a2 ; VA=0069907A
c3_at 0x8063, 3, lea ecx, [byte ebp - 0x40] ; VA=00699080
c3_at 0x8066, 3, lea edx, [byte esi + 0x20] ; VA=00699083
c3_at 0x8069, 3, lea eax, [byte esi + 0x14] ; VA=00699086
c3_at 0x806c, 5, call near 0x4a2504 ; VA=00699089
c3_at 0x8071, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069908E
c3_at 0x8073, 3, mov dword [byte ebp - 0x3c], eax ; VA=00699090
c3_at 0x8076, 3, lea eax, [byte ebp - 0x40] ; VA=00699093
c3_at 0x8079, 5, call near 0x4a328c ; VA=00699096
c3_at 0x807e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069909B
c3_at 0x8080, 5, call near 0x4ca7dc ; VA=0069909D
c3_at 0x8085, 3, add esp, strict byte -4 ; VA=006990A2
c3_at 0x8088, 3, fstp dword [esp] ; VA=006990A5
c3_at 0x808b, 1, wait ; VA=006990A8
c3_at 0x808c, 6, lea edx, [dword ebp - 0xb4] ; VA=006990A9
c3_at 0x8092, 3, lea eax, [byte ebp - 0x40] ; VA=006990AF
c3_at 0x8095, 5, call near 0x4a368c ; VA=006990B2
c3_at 0x809a, 6, lea edx, [dword ebp - 0xb4] ; VA=006990B7
c3_at 0x80a0, 3, lea ecx, [byte ebp - 0x4c] ; VA=006990BD
c3_at 0x80a3, 3, lea eax, [byte esi + 0x14] ; VA=006990C0
c3_at 0x80a6, 5, call near 0x4a2338 ; VA=006990C3
c3_at 0x80ab, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006990C8
c3_at 0x80ad, 5, call near 0x4ca7dc ; VA=006990CA
c3_at 0x80b2, 2, fchs ; VA=006990CF
c3_at 0x80b4, 3, add esp, strict byte -4 ; VA=006990D1
c3_at 0x80b7, 3, fstp dword [esp] ; VA=006990D4
c3_at 0x80ba, 1, wait ; VA=006990D7
c3_at 0x80bb, 6, lea edx, [dword ebp - 0xb4] ; VA=006990D8
c3_at 0x80c1, 3, lea eax, [byte ebp - 0x40] ; VA=006990DE
c3_at 0x80c4, 5, call near 0x4a368c ; VA=006990E1
c3_at 0x80c9, 6, lea edx, [dword ebp - 0xb4] ; VA=006990E6
c3_at 0x80cf, 3, lea ecx, [byte ebp - 0x58] ; VA=006990EC
c3_at 0x80d2, 3, lea eax, [byte esi + 0x20] ; VA=006990EF
c3_at 0x80d5, 5, call near 0x4a2338 ; VA=006990F2
c3_at 0x80da, 3, lea edx, [byte ebp - 0x64] ; VA=006990F7
c3_at 0x80dd, 3, mov eax, dword [byte ebx + 0x44] ; VA=006990FA
c3_at 0x80e0, 5, call near 0x890d28 ; VA=006990FD
c3_at 0x80e5, 6, lea edx, [dword ebp - 0xc4] ; VA=00699102
c3_at 0x80eb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00699108
c3_at 0x80ed, 5, call near 0x4ca3b8 ; VA=0069910A
c3_at 0x80f2, 6, lea eax, [dword ebp - 0xc4] ; VA=0069910F
c3_at 0x80f8, 3, lea edx, [byte ebp - 0x40] ; VA=00699115
c3_at 0x80fb, 5, call near 0x4a215c ; VA=00699118
c3_at 0x8100, 3, lea eax, [byte ebp - 0x40] ; VA=0069911D
c3_at 0x8103, 5, call near 0x4a359c ; VA=00699120
c3_at 0x8108, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699125
c3_at 0x810a, 3, mov dword [byte ebp - 0x3c], eax ; VA=00699127
c3_at 0x810d, 3, lea eax, [byte ebp - 0x40] ; VA=0069912A
c3_at 0x8110, 5, call near 0x4a328c ; VA=0069912D
c3_at 0x8115, 5, call near 0x705944 ; VA=00699132
c3_at 0x811a, 3, mov eax, dword [byte eax + 0x4c] ; VA=00699137
c3_at 0x811d, 3, mov esi, dword [byte eax + 0x5c] ; VA=0069913A
c3_at 0x8120, 3, mov eax, dword [byte esi + 8] ; VA=0069913D
c3_at 0x8123, 3, add eax, dword [byte esi + 0xc] ; VA=00699140
c3_at 0x8126, 6, mov dword [dword ebp - 0xa4], eax ; VA=00699143
c3_at 0x812c, 6, fild dword [dword ebp - 0xa4] ; VA=00699149
c3_at 0x8132, 3, add esp, strict byte -4 ; VA=0069914F
c3_at 0x8135, 3, fstp dword [esp] ; VA=00699152
c3_at 0x8138, 1, wait ; VA=00699155
c3_at 0x8139, 6, lea edx, [dword ebp - 0xb4] ; VA=00699156
c3_at 0x813f, 3, lea eax, [byte ebp - 0x40] ; VA=0069915C
c3_at 0x8142, 5, call near 0x4a368c ; VA=0069915F
c3_at 0x8147, 6, lea edx, [dword ebp - 0xb4] ; VA=00699164
c3_at 0x814d, 3, lea ecx, [byte ebp - 0x70] ; VA=0069916A
c3_at 0x8150, 3, lea eax, [byte ebp - 0x64] ; VA=0069916D
c3_at 0x8153, 5, call near 0x4a2338 ; VA=00699170
c3_at 0x8158, 3, push dword [byte ebp - 0x4c] ; VA=00699175
c3_at 0x815b, 3, push dword [byte ebp - 0x44] ; VA=00699178
c3_at 0x815e, 3, push dword [byte ebp - 0x58] ; VA=0069917B
c3_at 0x8161, 3, push dword [byte ebp - 0x50] ; VA=0069917E
c3_at 0x8164, 3, push dword [byte ebp - 0x64] ; VA=00699181
c3_at 0x8167, 3, push dword [byte ebp - 0x5c] ; VA=00699184
c3_at 0x816a, 3, push dword [byte ebp - 0x70] ; VA=00699187
c3_at 0x816d, 3, push dword [byte ebp - 0x68] ; VA=0069918A
c3_at 0x8170, 3, lea edx, [byte ebp - 0x18] ; VA=0069918D
c3_at 0x8173, 3, lea eax, [byte ebp - 0x14] ; VA=00699190
c3_at 0x8176, 5, call near 0x50dff8 ; VA=00699193
c3_at 0x817b, 2, c3rr 0x84, al, al ; test al, al ; VA=00699198
c3_at 0x817d, 2, je short 0x6991a2 ; VA=0069919A
c3_at 0x817f, 4, mov byte [byte ebp - 0x21], strict byte 1 ; VA=0069919C
c3_at 0x8183, 2, jmp short 0x6991ac ; VA=006991A0
c3_at 0x8185, 1, inc edi ; VA=006991A2
c3_at 0x8186, 3, dec dword [byte ebp - 0x34] ; VA=006991A3
c3_at 0x8189, 6, jne near 0x698ff4 ; VA=006991A6
c3_at 0x818f, 4, cmp byte [byte ebp - 0x21], strict byte 0 ; VA=006991AC
c3_at 0x8193, 6, jne near 0x699273 ; VA=006991B0
c3_at 0x8199, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006991B6
c3_at 0x819b, 3, mov dword [byte ebp - 0x1c], eax ; VA=006991B8
c3_at 0x819e, 2, c3rr 0x33, edi, edi ; xor edi, edi ; VA=006991BB
c3_at 0x81a0, 6, lea esi, [dword ebp - 0xa0] ; VA=006991BD
c3_at 0x81a6, 2, mov eax, dword [esi] ; VA=006991C3
c3_at 0x81a8, 3, mov dword [byte ebp - 0x4c], eax ; VA=006991C5
c3_at 0x81ab, 3, mov eax, dword [byte esi + 4] ; VA=006991C8
c3_at 0x81ae, 3, mov dword [byte ebp - 0x48], eax ; VA=006991CB
c3_at 0x81b1, 3, mov eax, dword [byte esi + 8] ; VA=006991CE
c3_at 0x81b4, 3, mov dword [byte ebp - 0x44], eax ; VA=006991D1
c3_at 0x81b7, 3, lea eax, [byte edi + 1] ; VA=006991D4
c3_at 0x81ba, 5, and eax, strict dword 0x80000003 ; VA=006991D7
c3_at 0x81bf, 2, jns short 0x6991e3 ; VA=006991DC
c3_at 0x81c1, 1, dec eax ; VA=006991DE
c3_at 0x81c2, 3, or eax, strict byte 0xfffffffc ; VA=006991DF
c3_at 0x81c5, 1, inc eax ; VA=006991E2
c3_at 0x81c6, 3, lea eax, [eax + eax*2] ; VA=006991E3
c3_at 0x81c9, 7, mov edx, dword [dword ebp + eax*4 - 0xa0] ; VA=006991E6
c3_at 0x81d0, 3, mov dword [byte ebp - 0x58], edx ; VA=006991ED
c3_at 0x81d3, 7, mov edx, dword [dword ebp + eax*4 - 0x9c] ; VA=006991F0
c3_at 0x81da, 3, mov dword [byte ebp - 0x54], edx ; VA=006991F7
c3_at 0x81dd, 7, mov edx, dword [dword ebp + eax*4 - 0x98] ; VA=006991FA
c3_at 0x81e4, 3, mov dword [byte ebp - 0x50], edx ; VA=00699201
c3_at 0x81e7, 3, push dword [byte ebp - 0x4c] ; VA=00699204
c3_at 0x81ea, 3, push dword [byte ebp - 0x44] ; VA=00699207
c3_at 0x81ed, 3, push dword [byte ebp - 0x58] ; VA=0069920A
c3_at 0x81f0, 3, push dword [byte ebp - 0x50] ; VA=0069920D
c3_at 0x81f3, 3, push dword [byte ebp - 0x64] ; VA=00699210
c3_at 0x81f6, 3, push dword [byte ebp - 0x5c] ; VA=00699213
c3_at 0x81f9, 3, push dword [byte ebp - 0x70] ; VA=00699216
c3_at 0x81fc, 3, push dword [byte ebp - 0x68] ; VA=00699219
c3_at 0x81ff, 3, lea edx, [byte ebp - 0x18] ; VA=0069921C
c3_at 0x8202, 3, lea eax, [byte ebp - 0x14] ; VA=0069921F
c3_at 0x8205, 5, call near 0x50dff8 ; VA=00699222
c3_at 0x820a, 2, c3rr 0x84, al, al ; test al, al ; VA=00699227
c3_at 0x820c, 2, je short 0x699252 ; VA=00699229
c3_at 0x820e, 3, fld dword [byte ebp - 0x14] ; VA=0069922B
c3_at 0x8211, 3, fsub dword [byte ebp - 0x64] ; VA=0069922E
c3_at 0x8214, 2, fmul st0 ; VA=00699231
c3_at 0x8216, 6, db 0xdb,0xbd,0x30,0xff,0xff,0xff ; VA=00699233 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x821c, 1, wait ; VA=00699239
c3_at 0x821d, 3, fld dword [byte ebp - 0x18] ; VA=0069923A
c3_at 0x8220, 3, fsub dword [byte ebp - 0x5c] ; VA=0069923D
c3_at 0x8223, 2, fmul st0 ; VA=00699240
c3_at 0x8225, 6, db 0xdb,0xad,0x30,0xff,0xff,0xff ; VA=00699242 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x822b, 2, faddp st1 ; VA=00699248
c3_at 0x822d, 2, fsqrt ; VA=0069924A
c3_at 0x822f, 3, fstp dword [byte ebp - 0x1c] ; VA=0069924C
c3_at 0x8232, 1, wait ; VA=0069924F
c3_at 0x8233, 2, jmp short 0x69925f ; VA=00699250
c3_at 0x8235, 1, inc edi ; VA=00699252
c3_at 0x8236, 3, add esi, strict byte 0xc ; VA=00699253
c3_at 0x8239, 3, cmp edi, strict byte 4 ; VA=00699256
c3_at 0x823c, 6, jne near 0x6991c3 ; VA=00699259
c3_at 0x8242, 3, fld dword [byte ebp - 0x1c] ; VA=0069925F
c3_at 0x8245, 3, fcomp dword [byte ebp - 0x20] ; VA=00699262
c3_at 0x8248, 2, fnstsw ax ; VA=00699265
c3_at 0x824a, 1, sahf ; VA=00699267
c3_at 0x824b, 2, jbe short 0x699273 ; VA=00699268
c3_at 0x824d, 3, mov dword [byte ebp - 4], ebx ; VA=0069926A
c3_at 0x8250, 3, mov eax, dword [byte ebp - 0x1c] ; VA=0069926D
c3_at 0x8253, 3, mov dword [byte ebp - 0x20], eax ; VA=00699270
c3_at 0x8256, 3, inc dword [byte ebp - 0x10] ; VA=00699273
c3_at 0x8259, 3, dec dword [byte ebp - 0x30] ; VA=00699276
c3_at 0x825c, 6, jne near 0x698fa0 ; VA=00699279
c3_at 0x8262, 3, inc dword [byte ebp - 0xc] ; VA=0069927F
c3_at 0x8265, 3, dec dword [byte ebp - 0x28] ; VA=00699282
c3_at 0x8268, 6, jne near 0x698f38 ; VA=00699285
c3_at 0x826e, 3, mov eax, dword [byte ebp - 4] ; VA=0069928B
c3_at 0x8271, 1, pop edi ; VA=0069928E
c3_at 0x8272, 1, pop esi ; VA=0069928F
c3_at 0x8273, 1, pop ebx ; VA=00699290
c3_at 0x8274, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00699291
c3_at 0x8276, 1, pop ebp ; VA=00699293
c3_at 0x8277, 3, ret 4 ; VA=00699294
    db 0x0 ; trailer@00699297.sub_00698DE8
    db 0x0, 0x0, 0x0, 0x40 ; literal@00699298.sub_00698DE8
c3_at 0x827f, 1, push ebp ; VA=0069929C
c3_at 0x8280, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069929D
c3_at 0x8282, 5, call near 0x705944 ; VA=0069929F
c3_at 0x8287, 3, mov edx, dword [byte ebp + 8] ; VA=006992A4
c3_at 0x828a, 5, call near 0x706180 ; VA=006992A7
c3_at 0x828f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006992AC
c3_at 0x8291, 2, je short 0x6992c2 ; VA=006992AE
c3_at 0x8293, 5, call near 0x705944 ; VA=006992B0
c3_at 0x8298, 5, call near 0x705dbc ; VA=006992B5
c3_at 0x829d, 3, mov eax, dword [byte eax + 0x48] ; VA=006992BA
c3_at 0x82a0, 3, mov eax, dword [byte eax + 0x4c] ; VA=006992BD
c3_at 0x82a3, 2, jmp short 0x6992c4 ; VA=006992C0
c3_at 0x82a5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006992C2
c3_at 0x82a7, 1, pop ebp ; VA=006992C4
c3_at 0x82a8, 3, ret 4 ; VA=006992C5
c3_at 0x82ab, 1, push ebp ; VA=006992C8
c3_at 0x82ac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006992C9
c3_at 0x82ae, 1, push ebx ; VA=006992CB
c3_at 0x82af, 5, call near 0x705944 ; VA=006992CC
c3_at 0x82b4, 3, mov edx, dword [byte ebp + 8] ; VA=006992D1
c3_at 0x82b7, 5, call near 0x706180 ; VA=006992D4
c3_at 0x82bc, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006992D9
c3_at 0x82be, 2, je short 0x6992fc ; VA=006992DB
c3_at 0x82c0, 5, call near 0x705944 ; VA=006992DD
c3_at 0x82c5, 3, mov edx, dword [byte ebp + 0xc] ; VA=006992E2
c3_at 0x82c8, 5, call near 0x706090 ; VA=006992E5
c3_at 0x82cd, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006992EA
c3_at 0x82cf, 5, call near 0x705944 ; VA=006992EC
c3_at 0x82d4, 5, call near 0x705dbc ; VA=006992F1
c3_at 0x82d9, 3, mov eax, dword [byte eax + 0x48] ; VA=006992F6
c3_at 0x82dc, 3, mov dword [byte eax + 0x4c], ebx ; VA=006992F9
c3_at 0x82df, 1, pop ebx ; VA=006992FC
c3_at 0x82e0, 1, pop ebp ; VA=006992FD
c3_at 0x82e1, 3, ret 8 ; VA=006992FE
    D7_linker_align 3
c3_at 0x82e7, 5, call near 0x705944 ; VA=00699304
c3_at 0x82ec, 5, call near 0x705dbc ; VA=00699309
c3_at 0x82f1, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069930E
c3_at 0x82f3, 2, je short 0x699323 ; VA=00699310
c3_at 0x82f5, 5, call near 0x705944 ; VA=00699312
c3_at 0x82fa, 5, call near 0x705dbc ; VA=00699317
c3_at 0x82ff, 3, mov eax, dword [byte eax + 0x48] ; VA=0069931C
c3_at 0x8302, 3, mov al, byte [byte eax + 0x48] ; VA=0069931F
c3_at 0x8305, 1, ret ; VA=00699322
c3_at 0x8306, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699323
c3_at 0x8308, 1, ret ; VA=00699325
    D7_linker_align 2
c3_at 0x830b, 1, push ebp ; VA=00699328
c3_at 0x830c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00699329
c3_at 0x830e, 5, call near 0x705944 ; VA=0069932B
c3_at 0x8313, 5, call near 0x705dbc ; VA=00699330
c3_at 0x8318, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699335
c3_at 0x831a, 2, je short 0x69934c ; VA=00699337
c3_at 0x831c, 5, call near 0x705944 ; VA=00699339
c3_at 0x8321, 5, call near 0x705dbc ; VA=0069933E
c3_at 0x8326, 3, mov eax, dword [byte eax + 0x48] ; VA=00699343
c3_at 0x8329, 3, mov dl, byte [byte ebp + 8] ; VA=00699346
c3_at 0x832c, 3, mov byte [byte eax + 0x48], dl ; VA=00699349
c3_at 0x832f, 1, pop ebp ; VA=0069934C
c3_at 0x8330, 3, ret 4 ; VA=0069934D
c3_at 0x8333, 1, push ecx ; VA=00699350
c3_at 0x8334, 5, call near 0x705944 ; VA=00699351
c3_at 0x8339, 5, call near 0x705dbc ; VA=00699356
c3_at 0x833e, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069935B
c3_at 0x8340, 2, je short 0x699375 ; VA=0069935D
c3_at 0x8342, 5, call near 0x705944 ; VA=0069935F
c3_at 0x8347, 5, call near 0x705dbc ; VA=00699364
c3_at 0x834c, 3, mov eax, dword [byte eax + 0x48] ; VA=00699369
c3_at 0x834f, 5, call near 0x79abd4 ; VA=0069936C
c3_at 0x8354, 3, fstp dword [esp] ; VA=00699371
c3_at 0x8357, 1, wait ; VA=00699374
c3_at 0x8358, 3, fld dword [esp] ; VA=00699375
c3_at 0x835b, 1, pop edx ; VA=00699378
c3_at 0x835c, 1, ret ; VA=00699379
    D7_linker_align 2
c3_at 0x835f, 1, push ebp ; VA=0069937C
c3_at 0x8360, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069937D
c3_at 0x8362, 5, call near 0x705944 ; VA=0069937F
c3_at 0x8367, 5, call near 0x705dbc ; VA=00699384
c3_at 0x836c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699389
c3_at 0x836e, 2, je short 0x6993a2 ; VA=0069938B
c3_at 0x8370, 3, push dword [byte ebp + 8] ; VA=0069938D
c3_at 0x8373, 5, call near 0x705944 ; VA=00699390
c3_at 0x8378, 5, call near 0x705dbc ; VA=00699395
c3_at 0x837d, 3, mov eax, dword [byte eax + 0x48] ; VA=0069939A
c3_at 0x8380, 5, call near 0x79abe4 ; VA=0069939D
c3_at 0x8385, 1, pop ebp ; VA=006993A2
c3_at 0x8386, 3, ret 4 ; VA=006993A3
    D7_linker_align 2
c3_at 0x838b, 1, push ebp ; VA=006993A8
c3_at 0x838c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006993A9
c3_at 0x838e, 3, add esp, strict byte -0x20 ; VA=006993AB
c3_at 0x8391, 1, push ebx ; VA=006993AE
c3_at 0x8392, 7, mov dword [byte ebp - 4], strict dword 0xbf800000 ; VA=006993AF
c3_at 0x8399, 5, call near 0x705944 ; VA=006993B6
c3_at 0x839e, 3, mov edx, dword [byte ebp + 8] ; VA=006993BB
c3_at 0x83a1, 5, call near 0x706180 ; VA=006993BE
c3_at 0x83a6, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006993C3
c3_at 0x83a8, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006993C5
c3_at 0x83aa, 2, je short 0x699431 ; VA=006993C7
c3_at 0x83ac, 3, fild dword [byte ebp + 0xc] ; VA=006993C9
c3_at 0x83af, 3, add esp, strict byte -4 ; VA=006993CC
c3_at 0x83b2, 3, fstp dword [esp] ; VA=006993CF
c3_at 0x83b5, 1, wait ; VA=006993D2
c3_at 0x83b6, 2, push strict byte 0 ; VA=006993D3
c3_at 0x83b8, 3, mov eax, dword [byte ebx + 0x68] ; VA=006993D5
c3_at 0x83bb, 5, call near 0x78a374 ; VA=006993D8
c3_at 0x83c0, 1, dec eax ; VA=006993DD
c3_at 0x83c1, 3, mov dword [byte ebp - 0x20], eax ; VA=006993DE
c3_at 0x83c4, 3, fild dword [byte ebp - 0x20] ; VA=006993E1
c3_at 0x83c7, 3, add esp, strict byte -4 ; VA=006993E4
c3_at 0x83ca, 3, fstp dword [esp] ; VA=006993E7
c3_at 0x83cd, 1, wait ; VA=006993EA
c3_at 0x83ce, 5, call near 0x4a6b30 ; VA=006993EB
c3_at 0x83d3, 2, c3rr 0x84, al, al ; test al, al ; VA=006993F0
c3_at 0x83d5, 2, je short 0x699431 ; VA=006993F2
c3_at 0x83d7, 3, push dword [byte ebp + 0x14] ; VA=006993F4
c3_at 0x83da, 2, push strict byte 0 ; VA=006993F7
c3_at 0x83dc, 3, push dword [byte ebp + 0x18] ; VA=006993F9
c3_at 0x83df, 3, lea eax, [byte ebp - 0x10] ; VA=006993FC
c3_at 0x83e2, 5, call near 0x4a2144 ; VA=006993FF
c3_at 0x83e7, 3, push dword [byte ebp + 0x1c] ; VA=00699404
c3_at 0x83ea, 2, push strict byte 0 ; VA=00699407
c3_at 0x83ec, 3, push dword [byte ebp + 0x20] ; VA=00699409
c3_at 0x83ef, 3, lea eax, [byte ebp - 0x1c] ; VA=0069940C
c3_at 0x83f2, 5, call near 0x4a2144 ; VA=0069940F
c3_at 0x83f7, 3, mov edx, dword [byte ebp + 0xc] ; VA=00699414
c3_at 0x83fa, 3, mov eax, dword [byte ebx + 0x68] ; VA=00699417
c3_at 0x83fd, 5, call near 0x78a03c ; VA=0069941A
c3_at 0x8402, 3, add eax, strict byte 0xc ; VA=0069941F
c3_at 0x8405, 3, lea ecx, [byte ebp - 0x1c] ; VA=00699422
c3_at 0x8408, 3, lea edx, [byte ebp - 0x10] ; VA=00699425
c3_at 0x840b, 5, call near 0x510324 ; VA=00699428
c3_at 0x8410, 3, fstp dword [byte ebp - 4] ; VA=0069942D
c3_at 0x8413, 1, wait ; VA=00699430
c3_at 0x8414, 3, fld dword [byte ebp - 4] ; VA=00699431
c3_at 0x8417, 1, pop ebx ; VA=00699434
c3_at 0x8418, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00699435
c3_at 0x841a, 1, pop ebp ; VA=00699437
c3_at 0x841b, 3, ret 0x1c ; VA=00699438
    db 0x90 ; Delphi code fill between installed routines before sub_0069943C
c3_at 0x841f, 1, push ebp ; VA=0069943C
c3_at 0x8420, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069943D
c3_at 0x8422, 3, add esp, strict byte -0x1c ; VA=0069943F
c3_at 0x8425, 1, push ebx ; VA=00699442
c3_at 0x8426, 1, push esi ; VA=00699443
c3_at 0x8427, 5, call near 0x705944 ; VA=00699444
c3_at 0x842c, 5, call near 0x705dbc ; VA=00699449
c3_at 0x8431, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069944E
c3_at 0x8433, 6, je near 0x69952a ; VA=00699450
c3_at 0x8439, 5, call near 0x705944 ; VA=00699456
c3_at 0x843e, 5, call near 0x705dbc ; VA=0069945B
c3_at 0x8443, 3, mov eax, dword [byte eax + 0x74] ; VA=00699460
c3_at 0x8446, 3, mov eax, dword [byte eax + 0x38] ; VA=00699463
c3_at 0x8449, 3, mov esi, dword [byte eax + 0xc] ; VA=00699466
c3_at 0x844c, 3, push dword [byte ebp + 8] ; VA=00699469
c3_at 0x844f, 2, push strict byte 0 ; VA=0069946C
c3_at 0x8451, 3, push dword [byte ebp + 0xc] ; VA=0069946E
c3_at 0x8454, 3, lea eax, [byte ebp - 0x1c] ; VA=00699471
c3_at 0x8457, 5, call near 0x4a2144 ; VA=00699474
c3_at 0x845c, 3, lea eax, [byte ebp - 0x1c] ; VA=00699479
c3_at 0x845f, 1, push eax ; VA=0069947C
c3_at 0x8460, 5, call near 0x705944 ; VA=0069947D
c3_at 0x8465, 3, mov eax, dword [byte eax + 0x4c] ; VA=00699482
c3_at 0x8468, 3, mov eax, dword [byte eax + 0x5c] ; VA=00699485
c3_at 0x846b, 3, mov eax, dword [byte eax + 4] ; VA=00699488
c3_at 0x846e, 3, lea ecx, [byte ebp - 0x10] ; VA=0069948B
c3_at 0x8471, 1, pop edx ; VA=0069948E
c3_at 0x8472, 5, call near 0x7d9374 ; VA=0069948F
c3_at 0x8477, 2, push strict byte 0xa ; VA=00699494
c3_at 0x8479, 3, lea eax, [byte ebp - 4] ; VA=00699496
c3_at 0x847c, 1, push eax ; VA=00699499
c3_at 0x847d, 3, lea eax, [byte ebp - 8] ; VA=0069949A
c3_at 0x8480, 1, push eax ; VA=0069949D
c3_at 0x8481, 3, mov ecx, dword [byte ebp - 0x10] ; VA=0069949E
c3_at 0x8484, 3, mov edx, dword [byte ebp - 0xc] ; VA=006994A1
c3_at 0x8487, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006994A4
c3_at 0x8489, 5, call near 0x85d154 ; VA=006994A6
c3_at 0x848e, 3, mov eax, dword [byte ebp - 8] ; VA=006994AB
c3_at 0x8491, 3, mov dword [byte esi + 0x10], eax ; VA=006994AE
c3_at 0x8494, 3, mov eax, dword [byte ebp - 4] ; VA=006994B1
c3_at 0x8497, 3, mov dword [byte esi + 0x14], eax ; VA=006994B4
c3_at 0x849a, 3, push dword [byte ebp + 0x10] ; VA=006994B7
c3_at 0x849d, 2, push strict byte 0 ; VA=006994BA
c3_at 0x849f, 3, push dword [byte ebp + 0x14] ; VA=006994BC
c3_at 0x84a2, 3, lea eax, [byte ebp - 0x1c] ; VA=006994BF
c3_at 0x84a5, 5, call near 0x4a2144 ; VA=006994C2
c3_at 0x84aa, 3, lea eax, [byte ebp - 0x1c] ; VA=006994C7
c3_at 0x84ad, 1, push eax ; VA=006994CA
c3_at 0x84ae, 5, call near 0x705944 ; VA=006994CB
c3_at 0x84b3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006994D0
c3_at 0x84b6, 3, mov eax, dword [byte eax + 0x5c] ; VA=006994D3
c3_at 0x84b9, 3, mov eax, dword [byte eax + 4] ; VA=006994D6
c3_at 0x84bc, 3, lea ecx, [byte ebp - 0x10] ; VA=006994D9
c3_at 0x84bf, 1, pop edx ; VA=006994DC
c3_at 0x84c0, 5, call near 0x7d9374 ; VA=006994DD
c3_at 0x84c5, 2, push strict byte 0xa ; VA=006994E2
c3_at 0x84c7, 3, lea eax, [byte ebp - 4] ; VA=006994E4
c3_at 0x84ca, 1, push eax ; VA=006994E7
c3_at 0x84cb, 3, lea eax, [byte ebp - 8] ; VA=006994E8
c3_at 0x84ce, 1, push eax ; VA=006994EB
c3_at 0x84cf, 3, mov ecx, dword [byte ebp - 0x10] ; VA=006994EC
c3_at 0x84d2, 3, mov edx, dword [byte ebp - 0xc] ; VA=006994EF
c3_at 0x84d5, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006994F2
c3_at 0x84d7, 5, call near 0x85d154 ; VA=006994F4
c3_at 0x84dc, 3, mov eax, dword [byte ebp - 8] ; VA=006994F9
c3_at 0x84df, 3, mov dword [byte esi + 0x18], eax ; VA=006994FC
c3_at 0x84e2, 3, mov eax, dword [byte ebp - 4] ; VA=006994FF
c3_at 0x84e5, 3, mov dword [byte esi + 0x1c], eax ; VA=00699502
c3_at 0x84e8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00699505
c3_at 0x84ea, 5, call near 0x85ddf0 ; VA=00699507
c3_at 0x84ef, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069950C
c3_at 0x84f1, 5, call near 0x705944 ; VA=0069950E
c3_at 0x84f6, 3, mov eax, dword [byte eax + 0x4c] ; VA=00699513
c3_at 0x84f9, 3, mov eax, dword [byte eax + 0x5c] ; VA=00699516
c3_at 0x84fc, 3, mov eax, dword [byte eax + 4] ; VA=00699519
c3_at 0x84ff, 3, mov eax, dword [byte eax + 0x24] ; VA=0069951C
c3_at 0x8502, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=0069951F
c3_at 0x8504, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00699521
c3_at 0x8506, 5, call near 0x85f800 ; VA=00699523
c3_at 0x850b, 2, jmp short 0x69952c ; VA=00699528
c3_at 0x850d, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=0069952A
c3_at 0x850f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069952C
c3_at 0x8511, 1, pop esi ; VA=0069952E
c3_at 0x8512, 1, pop ebx ; VA=0069952F
c3_at 0x8513, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00699530
c3_at 0x8515, 1, pop ebp ; VA=00699532
c3_at 0x8516, 3, ret 0x10 ; VA=00699533
    db 0x8b, 0xc0 ; Delphi code fill between installed routines before SLogicGetTrackPointsCount
c3_at 0x851b, 5, call near 0x705944 ; VA=00699538
c3_at 0x8520, 5, call near 0x705dbc ; VA=0069953D
c3_at 0x8525, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699542
c3_at 0x8527, 2, je short 0x69955b ; VA=00699544
c3_at 0x8529, 5, call near 0x705944 ; VA=00699546
c3_at 0x852e, 3, mov eax, dword [byte eax + 0x4c] ; VA=0069954B
c3_at 0x8531, 3, mov eax, dword [byte eax + 0x5c] ; VA=0069954E
c3_at 0x8534, 3, mov eax, dword [byte eax + 4] ; VA=00699551
c3_at 0x8537, 3, mov eax, dword [byte eax + 0x24] ; VA=00699554
c3_at 0x853a, 3, mov eax, dword [byte eax + 8] ; VA=00699557
c3_at 0x853d, 1, ret ; VA=0069955A
c3_at 0x853e, 3, or eax, strict byte 0xffffffff ; VA=0069955B
c3_at 0x8541, 1, ret ; VA=0069955E
    D7_linker_align 1
c3_at 0x8543, 1, push ebp ; VA=00699560
c3_at 0x8544, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00699561
c3_at 0x8546, 3, add esp, strict byte -0x10 ; VA=00699563
c3_at 0x8549, 5, call near 0x705944 ; VA=00699566
c3_at 0x854e, 5, call near 0x705dbc ; VA=0069956B
c3_at 0x8553, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699570
c3_at 0x8555, 2, je short 0x6995e1 ; VA=00699572
c3_at 0x8557, 5, call near 0x705944 ; VA=00699574
c3_at 0x855c, 5, call near 0x705dbc ; VA=00699579
c3_at 0x8561, 3, fild dword [byte ebp + 8] ; VA=0069957E
c3_at 0x8564, 3, add esp, strict byte -4 ; VA=00699581
c3_at 0x8567, 3, fstp dword [esp] ; VA=00699584
c3_at 0x856a, 1, wait ; VA=00699587
c3_at 0x856b, 2, push strict byte 0 ; VA=00699588
c3_at 0x856d, 5, call near 0x705944 ; VA=0069958A
c3_at 0x8572, 3, mov eax, dword [byte eax + 0x4c] ; VA=0069958F
c3_at 0x8575, 3, mov eax, dword [byte eax + 0x5c] ; VA=00699592
c3_at 0x8578, 3, mov eax, dword [byte eax + 4] ; VA=00699595
c3_at 0x857b, 3, mov eax, dword [byte eax + 0x24] ; VA=00699598
c3_at 0x857e, 3, mov eax, dword [byte eax + 8] ; VA=0069959B
c3_at 0x8581, 1, dec eax ; VA=0069959E
c3_at 0x8582, 3, mov dword [byte ebp - 0x10], eax ; VA=0069959F
c3_at 0x8585, 3, fild dword [byte ebp - 0x10] ; VA=006995A2
c3_at 0x8588, 3, add esp, strict byte -4 ; VA=006995A5
c3_at 0x858b, 3, fstp dword [esp] ; VA=006995A8
c3_at 0x858e, 1, wait ; VA=006995AB
c3_at 0x858f, 5, call near 0x4a6b30 ; VA=006995AC
c3_at 0x8594, 2, c3rr 0x84, al, al ; test al, al ; VA=006995B1
c3_at 0x8596, 2, je short 0x6995e1 ; VA=006995B3
c3_at 0x8598, 5, call near 0x705944 ; VA=006995B5
c3_at 0x859d, 3, mov eax, dword [byte eax + 0x4c] ; VA=006995BA
c3_at 0x85a0, 3, mov eax, dword [byte eax + 0x5c] ; VA=006995BD
c3_at 0x85a3, 3, mov eax, dword [byte eax + 4] ; VA=006995C0
c3_at 0x85a6, 3, mov eax, dword [byte eax + 0x24] ; VA=006995C3
c3_at 0x85a9, 3, lea ecx, [byte ebp - 0xc] ; VA=006995C6
c3_at 0x85ac, 3, mov edx, dword [byte ebp + 8] ; VA=006995C9
c3_at 0x85af, 5, call near 0x4a9d98 ; VA=006995CC
c3_at 0x85b4, 3, mov eax, dword [byte ebp + 0xc] ; VA=006995D1
c3_at 0x85b7, 3, mov edx, dword [byte ebp - 0xc] ; VA=006995D4
c3_at 0x85ba, 2, mov dword [eax], edx ; VA=006995D7
c3_at 0x85bc, 3, mov eax, dword [byte ebp + 0x10] ; VA=006995D9
c3_at 0x85bf, 3, mov edx, dword [byte ebp - 4] ; VA=006995DC
c3_at 0x85c2, 2, mov dword [eax], edx ; VA=006995DF
c3_at 0x85c4, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006995E1
c3_at 0x85c6, 1, pop ebp ; VA=006995E3
c3_at 0x85c7, 3, ret 0xc ; VA=006995E4
    D7_linker_align 1
c3_at 0x85cb, 1, push ecx ; VA=006995E8
c3_at 0x85cc, 5, call near 0x705944 ; VA=006995E9
c3_at 0x85d1, 5, call near 0x705dbc ; VA=006995EE
c3_at 0x85d6, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006995F3
c3_at 0x85d8, 2, je short 0x69960c ; VA=006995F5
c3_at 0x85da, 5, call near 0x705944 ; VA=006995F7
c3_at 0x85df, 5, call near 0x705dbc ; VA=006995FC
c3_at 0x85e4, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699601
c3_at 0x85e7, 3, mov eax, dword [byte eax + 0x48] ; VA=00699604
c3_at 0x85ea, 3, mov dword [esp], eax ; VA=00699607
c3_at 0x85ed, 2, jmp short 0x699611 ; VA=0069960A
c3_at 0x85ef, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069960C
c3_at 0x85f1, 3, mov dword [esp], eax ; VA=0069960E
c3_at 0x85f4, 3, fld dword [esp] ; VA=00699611
c3_at 0x85f7, 1, pop edx ; VA=00699614
c3_at 0x85f8, 1, ret ; VA=00699615
    D7_linker_align 2
c3_at 0x85fb, 1, push ebp ; VA=00699618
c3_at 0x85fc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00699619
c3_at 0x85fe, 5, call near 0x705944 ; VA=0069961B
c3_at 0x8603, 5, call near 0x705dbc ; VA=00699620
c3_at 0x8608, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699625
c3_at 0x860a, 2, je short 0x69963c ; VA=00699627
c3_at 0x860c, 5, call near 0x705944 ; VA=00699629
c3_at 0x8611, 5, call near 0x705dbc ; VA=0069962E
c3_at 0x8616, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699633
c3_at 0x8619, 3, mov edx, dword [byte ebp + 8] ; VA=00699636
c3_at 0x861c, 3, mov dword [byte eax + 0x48], edx ; VA=00699639
c3_at 0x861f, 1, pop ebp ; VA=0069963C
c3_at 0x8620, 3, ret 4 ; VA=0069963D
c3_at 0x8623, 1, push ecx ; VA=00699640
c3_at 0x8624, 5, call near 0x705944 ; VA=00699641
c3_at 0x8629, 5, call near 0x705dbc ; VA=00699646
c3_at 0x862e, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069964B
c3_at 0x8630, 2, je short 0x699664 ; VA=0069964D
c3_at 0x8632, 5, call near 0x705944 ; VA=0069964F
c3_at 0x8637, 5, call near 0x705dbc ; VA=00699654
c3_at 0x863c, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699659
c3_at 0x863f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0069965C
c3_at 0x8642, 3, mov dword [esp], eax ; VA=0069965F
c3_at 0x8645, 2, jmp short 0x699669 ; VA=00699662
c3_at 0x8647, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699664
c3_at 0x8649, 3, mov dword [esp], eax ; VA=00699666
c3_at 0x864c, 3, fld dword [esp] ; VA=00699669
c3_at 0x864f, 1, pop edx ; VA=0069966C
c3_at 0x8650, 1, ret ; VA=0069966D
    D7_linker_align 2
c3_at 0x8653, 1, push ebp ; VA=00699670
c3_at 0x8654, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00699671
c3_at 0x8656, 5, call near 0x705944 ; VA=00699673
c3_at 0x865b, 5, call near 0x705dbc ; VA=00699678
c3_at 0x8660, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069967D
c3_at 0x8662, 2, je short 0x699694 ; VA=0069967F
c3_at 0x8664, 5, call near 0x705944 ; VA=00699681
c3_at 0x8669, 5, call near 0x705dbc ; VA=00699686
c3_at 0x866e, 3, mov eax, dword [byte eax + 0x7c] ; VA=0069968B
c3_at 0x8671, 3, mov edx, dword [byte ebp + 8] ; VA=0069968E
c3_at 0x8674, 3, mov dword [byte eax + 0x4c], edx ; VA=00699691
c3_at 0x8677, 1, pop ebp ; VA=00699694
c3_at 0x8678, 3, ret 4 ; VA=00699695
c3_at 0x867b, 5, call near 0x705944 ; VA=00699698
c3_at 0x8680, 5, call near 0x705dbc ; VA=0069969D
c3_at 0x8685, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006996A2
c3_at 0x8687, 2, je short 0x6996b7 ; VA=006996A4
c3_at 0x8689, 5, call near 0x705944 ; VA=006996A6
c3_at 0x868e, 5, call near 0x705dbc ; VA=006996AB
c3_at 0x8693, 3, mov eax, dword [byte eax + 0x7c] ; VA=006996B0
c3_at 0x8696, 3, mov al, byte [byte eax + 0x50] ; VA=006996B3
c3_at 0x8699, 1, ret ; VA=006996B6
c3_at 0x869a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006996B7
c3_at 0x869c, 1, ret ; VA=006996B9
    D7_linker_align 2
c3_at 0x869f, 1, push ebp ; VA=006996BC
c3_at 0x86a0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006996BD
c3_at 0x86a2, 5, call near 0x705944 ; VA=006996BF
c3_at 0x86a7, 5, call near 0x705dbc ; VA=006996C4
c3_at 0x86ac, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006996C9
c3_at 0x86ae, 2, je short 0x6996e0 ; VA=006996CB
c3_at 0x86b0, 5, call near 0x705944 ; VA=006996CD
c3_at 0x86b5, 5, call near 0x705dbc ; VA=006996D2
c3_at 0x86ba, 3, mov eax, dword [byte eax + 0x7c] ; VA=006996D7
c3_at 0x86bd, 3, mov dl, byte [byte ebp + 8] ; VA=006996DA
c3_at 0x86c0, 3, mov byte [byte eax + 0x50], dl ; VA=006996DD
c3_at 0x86c3, 1, pop ebp ; VA=006996E0
c3_at 0x86c4, 3, ret 4 ; VA=006996E1
c3_at 0x86c7, 5, call near 0x705944 ; VA=006996E4
c3_at 0x86cc, 5, call near 0x705dbc ; VA=006996E9
c3_at 0x86d1, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006996EE
c3_at 0x86d3, 2, je short 0x699703 ; VA=006996F0
c3_at 0x86d5, 5, call near 0x705944 ; VA=006996F2
c3_at 0x86da, 5, call near 0x705dbc ; VA=006996F7
c3_at 0x86df, 3, mov eax, dword [byte eax + 0x7c] ; VA=006996FC
c3_at 0x86e2, 3, mov eax, dword [byte eax + 0x54] ; VA=006996FF
c3_at 0x86e5, 1, ret ; VA=00699702
c3_at 0x86e6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699703
c3_at 0x86e8, 1, ret ; VA=00699705
    D7_linker_align 2
c3_at 0x86eb, 1, push ebp ; VA=00699708
c3_at 0x86ec, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00699709
c3_at 0x86ee, 1, push ebx ; VA=0069970B
c3_at 0x86ef, 1, push esi ; VA=0069970C
c3_at 0x86f0, 1, push edi ; VA=0069970D
c3_at 0x86f1, 3, mov edi, dword [byte ebp + 0x10] ; VA=0069970E
c3_at 0x86f4, 3, mov esi, dword [byte ebp + 0xc] ; VA=00699711
c3_at 0x86f7, 3, mov ebx, dword [byte ebp + 8] ; VA=00699714
c3_at 0x86fa, 5, call near 0x705944 ; VA=00699717
c3_at 0x86ff, 5, call near 0x705dbc ; VA=0069971C
c3_at 0x8704, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699721
c3_at 0x8706, 2, je short 0x69975d ; VA=00699723
c3_at 0x8708, 5, call near 0x705944 ; VA=00699725
c3_at 0x870d, 5, call near 0x705dbc ; VA=0069972A
c3_at 0x8712, 3, mov eax, dword [byte eax + 0x7c] ; VA=0069972F
c3_at 0x8715, 3, mov eax, dword [byte eax + 0x28] ; VA=00699732
c3_at 0x8718, 2, mov dword [ebx], eax ; VA=00699735
c3_at 0x871a, 5, call near 0x705944 ; VA=00699737
c3_at 0x871f, 5, call near 0x705dbc ; VA=0069973C
c3_at 0x8724, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699741
c3_at 0x8727, 3, mov eax, dword [byte eax + 0x2c] ; VA=00699744
c3_at 0x872a, 2, mov dword [esi], eax ; VA=00699747
c3_at 0x872c, 5, call near 0x705944 ; VA=00699749
c3_at 0x8731, 5, call near 0x705dbc ; VA=0069974E
c3_at 0x8736, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699753
c3_at 0x8739, 3, mov eax, dword [byte eax + 0x30] ; VA=00699756
c3_at 0x873c, 2, mov dword [edi], eax ; VA=00699759
c3_at 0x873e, 2, jmp short 0x699769 ; VA=0069975B
c3_at 0x8740, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069975D
c3_at 0x8742, 2, mov dword [ebx], eax ; VA=0069975F
c3_at 0x8744, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699761
c3_at 0x8746, 2, mov dword [esi], eax ; VA=00699763
c3_at 0x8748, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699765
c3_at 0x874a, 2, mov dword [edi], eax ; VA=00699767
c3_at 0x874c, 1, pop edi ; VA=00699769
c3_at 0x874d, 1, pop esi ; VA=0069976A
c3_at 0x874e, 1, pop ebx ; VA=0069976B
c3_at 0x874f, 1, pop ebp ; VA=0069976C
c3_at 0x8750, 3, ret 0xc ; VA=0069976D
c3_at 0x8753, 5, call near 0x705944 ; VA=00699770
c3_at 0x8758, 5, call near 0x705dbc ; VA=00699775
c3_at 0x875d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069977A
c3_at 0x875f, 2, je short 0x69978f ; VA=0069977C
c3_at 0x8761, 5, call near 0x705944 ; VA=0069977E
c3_at 0x8766, 5, call near 0x705dbc ; VA=00699783
c3_at 0x876b, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699788
c3_at 0x876e, 3, mov al, byte [byte eax + 0x58] ; VA=0069978B
c3_at 0x8771, 1, ret ; VA=0069978E
c3_at 0x8772, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069978F
c3_at 0x8774, 1, ret ; VA=00699791
    D7_linker_align 2
c3_at 0x8777, 1, push ebp ; VA=00699794
c3_at 0x8778, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00699795
c3_at 0x877a, 5, call near 0x705944 ; VA=00699797
c3_at 0x877f, 5, call near 0x705dbc ; VA=0069979C
c3_at 0x8784, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006997A1
c3_at 0x8786, 2, je short 0x6997b8 ; VA=006997A3
c3_at 0x8788, 5, call near 0x705944 ; VA=006997A5
c3_at 0x878d, 5, call near 0x705dbc ; VA=006997AA
c3_at 0x8792, 3, mov eax, dword [byte eax + 0x7c] ; VA=006997AF
c3_at 0x8795, 3, mov dl, byte [byte ebp + 8] ; VA=006997B2
c3_at 0x8798, 3, mov byte [byte eax + 0x58], dl ; VA=006997B5
c3_at 0x879b, 1, pop ebp ; VA=006997B8
c3_at 0x879c, 3, ret 4 ; VA=006997B9
c3_at 0x879f, 5, call near 0x705944 ; VA=006997BC
c3_at 0x87a4, 5, call near 0x705dbc ; VA=006997C1
c3_at 0x87a9, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006997C6
c3_at 0x87ab, 2, je short 0x6997db ; VA=006997C8
c3_at 0x87ad, 5, call near 0x705944 ; VA=006997CA
c3_at 0x87b2, 5, call near 0x705dbc ; VA=006997CF
c3_at 0x87b7, 3, mov eax, dword [byte eax + 0x7c] ; VA=006997D4
c3_at 0x87ba, 3, mov al, byte [byte eax + 0x59] ; VA=006997D7
c3_at 0x87bd, 1, ret ; VA=006997DA
c3_at 0x87be, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006997DB
c3_at 0x87c0, 1, ret ; VA=006997DD
    D7_linker_align 2
c3_at 0x87c3, 1, push ebp ; VA=006997E0
c3_at 0x87c4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006997E1
c3_at 0x87c6, 5, call near 0x705944 ; VA=006997E3
c3_at 0x87cb, 5, call near 0x705dbc ; VA=006997E8
c3_at 0x87d0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006997ED
c3_at 0x87d2, 2, je short 0x699804 ; VA=006997EF
c3_at 0x87d4, 5, call near 0x705944 ; VA=006997F1
c3_at 0x87d9, 5, call near 0x705dbc ; VA=006997F6
c3_at 0x87de, 3, mov eax, dword [byte eax + 0x7c] ; VA=006997FB
c3_at 0x87e1, 3, mov dl, byte [byte ebp + 8] ; VA=006997FE
c3_at 0x87e4, 3, mov byte [byte eax + 0x59], dl ; VA=00699801
c3_at 0x87e7, 1, pop ebp ; VA=00699804
c3_at 0x87e8, 3, ret 4 ; VA=00699805
c3_at 0x87eb, 1, push ecx ; VA=00699808
c3_at 0x87ec, 5, call near 0x705944 ; VA=00699809
c3_at 0x87f1, 5, call near 0x705dbc ; VA=0069980E
c3_at 0x87f6, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699813
c3_at 0x87f8, 2, je short 0x69982c ; VA=00699815
c3_at 0x87fa, 5, call near 0x705944 ; VA=00699817
c3_at 0x87ff, 5, call near 0x705dbc ; VA=0069981C
c3_at 0x8804, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699821
c3_at 0x8807, 3, mov eax, dword [byte eax + 0x5c] ; VA=00699824
c3_at 0x880a, 3, mov dword [esp], eax ; VA=00699827
c3_at 0x880d, 2, jmp short 0x699831 ; VA=0069982A
c3_at 0x880f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069982C
c3_at 0x8811, 3, mov dword [esp], eax ; VA=0069982E
c3_at 0x8814, 3, fld dword [esp] ; VA=00699831
c3_at 0x8817, 1, pop edx ; VA=00699834
c3_at 0x8818, 1, ret ; VA=00699835
    D7_linker_align 2
c3_at 0x881b, 1, push ebp ; VA=00699838
c3_at 0x881c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00699839
c3_at 0x881e, 5, call near 0x705944 ; VA=0069983B
c3_at 0x8823, 5, call near 0x705dbc ; VA=00699840
c3_at 0x8828, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699845
c3_at 0x882a, 2, je short 0x69985c ; VA=00699847
c3_at 0x882c, 5, call near 0x705944 ; VA=00699849
c3_at 0x8831, 5, call near 0x705dbc ; VA=0069984E
c3_at 0x8836, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699853
c3_at 0x8839, 3, mov edx, dword [byte ebp + 8] ; VA=00699856
c3_at 0x883c, 3, mov dword [byte eax + 0x5c], edx ; VA=00699859
c3_at 0x883f, 1, pop ebp ; VA=0069985C
c3_at 0x8840, 3, ret 4 ; VA=0069985D
c3_at 0x8843, 1, push ecx ; VA=00699860
c3_at 0x8844, 5, call near 0x705944 ; VA=00699861
c3_at 0x8849, 5, call near 0x705dbc ; VA=00699866
c3_at 0x884e, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069986B
c3_at 0x8850, 2, je short 0x699884 ; VA=0069986D
c3_at 0x8852, 5, call near 0x705944 ; VA=0069986F
c3_at 0x8857, 5, call near 0x705dbc ; VA=00699874
c3_at 0x885c, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699879
c3_at 0x885f, 3, mov eax, dword [byte eax + 0x6c] ; VA=0069987C
c3_at 0x8862, 3, mov dword [esp], eax ; VA=0069987F
c3_at 0x8865, 2, jmp short 0x699889 ; VA=00699882
c3_at 0x8867, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699884
c3_at 0x8869, 3, mov dword [esp], eax ; VA=00699886
c3_at 0x886c, 3, fld dword [esp] ; VA=00699889
c3_at 0x886f, 1, pop edx ; VA=0069988C
c3_at 0x8870, 1, ret ; VA=0069988D
    D7_linker_align 2
c3_at 0x8873, 1, push ebp ; VA=00699890
c3_at 0x8874, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00699891
c3_at 0x8876, 5, call near 0x705944 ; VA=00699893
c3_at 0x887b, 5, call near 0x705dbc ; VA=00699898
c3_at 0x8880, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069989D
c3_at 0x8882, 2, je short 0x6998b4 ; VA=0069989F
c3_at 0x8884, 5, call near 0x705944 ; VA=006998A1
c3_at 0x8889, 5, call near 0x705dbc ; VA=006998A6
c3_at 0x888e, 3, mov eax, dword [byte eax + 0x7c] ; VA=006998AB
c3_at 0x8891, 3, mov edx, dword [byte ebp + 8] ; VA=006998AE
c3_at 0x8894, 3, mov dword [byte eax + 0x6c], edx ; VA=006998B1
c3_at 0x8897, 1, pop ebp ; VA=006998B4
c3_at 0x8898, 3, ret 4 ; VA=006998B5
c3_at 0x889b, 1, push ecx ; VA=006998B8
c3_at 0x889c, 5, call near 0x705944 ; VA=006998B9
c3_at 0x88a1, 5, call near 0x705dbc ; VA=006998BE
c3_at 0x88a6, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006998C3
c3_at 0x88a8, 2, je short 0x6998dc ; VA=006998C5
c3_at 0x88aa, 5, call near 0x705944 ; VA=006998C7
c3_at 0x88af, 5, call near 0x705dbc ; VA=006998CC
c3_at 0x88b4, 3, mov eax, dword [byte eax + 0x7c] ; VA=006998D1
c3_at 0x88b7, 3, mov eax, dword [byte eax + 0x70] ; VA=006998D4
c3_at 0x88ba, 3, mov dword [esp], eax ; VA=006998D7
c3_at 0x88bd, 2, jmp short 0x6998e1 ; VA=006998DA
c3_at 0x88bf, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006998DC
c3_at 0x88c1, 3, mov dword [esp], eax ; VA=006998DE
c3_at 0x88c4, 3, fld dword [esp] ; VA=006998E1
c3_at 0x88c7, 1, pop edx ; VA=006998E4
c3_at 0x88c8, 1, ret ; VA=006998E5
    D7_linker_align 2
c3_at 0x88cb, 1, push ebp ; VA=006998E8
c3_at 0x88cc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006998E9
c3_at 0x88ce, 5, call near 0x705944 ; VA=006998EB
c3_at 0x88d3, 5, call near 0x705dbc ; VA=006998F0
c3_at 0x88d8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006998F5
c3_at 0x88da, 2, je short 0x69990c ; VA=006998F7
c3_at 0x88dc, 5, call near 0x705944 ; VA=006998F9
c3_at 0x88e1, 5, call near 0x705dbc ; VA=006998FE
c3_at 0x88e6, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699903
c3_at 0x88e9, 3, mov edx, dword [byte ebp + 8] ; VA=00699906
c3_at 0x88ec, 3, mov dword [byte eax + 0x70], edx ; VA=00699909
c3_at 0x88ef, 1, pop ebp ; VA=0069990C
c3_at 0x88f0, 3, ret 4 ; VA=0069990D
c3_at 0x88f3, 1, push ebp ; VA=00699910
c3_at 0x88f4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00699911
c3_at 0x88f6, 1, push ebx ; VA=00699913
c3_at 0x88f7, 1, push esi ; VA=00699914
c3_at 0x88f8, 1, push edi ; VA=00699915
c3_at 0x88f9, 3, mov edi, dword [byte ebp + 0x10] ; VA=00699916
c3_at 0x88fc, 3, mov esi, dword [byte ebp + 0xc] ; VA=00699919
c3_at 0x88ff, 3, mov ebx, dword [byte ebp + 8] ; VA=0069991C
c3_at 0x8902, 5, call near 0x705944 ; VA=0069991F
c3_at 0x8907, 5, call near 0x705dbc ; VA=00699924
c3_at 0x890c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699929
c3_at 0x890e, 2, je short 0x699965 ; VA=0069992B
c3_at 0x8910, 5, call near 0x705944 ; VA=0069992D
c3_at 0x8915, 5, call near 0x705dbc ; VA=00699932
c3_at 0x891a, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699937
c3_at 0x891d, 3, mov eax, dword [byte eax + 0x10] ; VA=0069993A
c3_at 0x8920, 2, mov dword [ebx], eax ; VA=0069993D
c3_at 0x8922, 5, call near 0x705944 ; VA=0069993F
c3_at 0x8927, 5, call near 0x705dbc ; VA=00699944
c3_at 0x892c, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699949
c3_at 0x892f, 3, mov eax, dword [byte eax + 0x14] ; VA=0069994C
c3_at 0x8932, 2, mov dword [esi], eax ; VA=0069994F
c3_at 0x8934, 5, call near 0x705944 ; VA=00699951
c3_at 0x8939, 5, call near 0x705dbc ; VA=00699956
c3_at 0x893e, 3, mov eax, dword [byte eax + 0x7c] ; VA=0069995B
c3_at 0x8941, 3, mov eax, dword [byte eax + 0x18] ; VA=0069995E
c3_at 0x8944, 2, mov dword [edi], eax ; VA=00699961
c3_at 0x8946, 2, jmp short 0x699971 ; VA=00699963
c3_at 0x8948, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699965
c3_at 0x894a, 2, mov dword [ebx], eax ; VA=00699967
c3_at 0x894c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699969
c3_at 0x894e, 2, mov dword [esi], eax ; VA=0069996B
c3_at 0x8950, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069996D
c3_at 0x8952, 2, mov dword [edi], eax ; VA=0069996F
c3_at 0x8954, 1, pop edi ; VA=00699971
c3_at 0x8955, 1, pop esi ; VA=00699972
c3_at 0x8956, 1, pop ebx ; VA=00699973
c3_at 0x8957, 1, pop ebp ; VA=00699974
c3_at 0x8958, 3, ret 0xc ; VA=00699975
c3_at 0x895b, 5, call near 0x705944 ; VA=00699978
c3_at 0x8960, 5, call near 0x705dbc ; VA=0069997D
c3_at 0x8965, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699982
c3_at 0x8967, 2, je short 0x699997 ; VA=00699984
c3_at 0x8969, 5, call near 0x705944 ; VA=00699986
c3_at 0x896e, 5, call near 0x705dbc ; VA=0069998B
c3_at 0x8973, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699990
c3_at 0x8976, 3, mov al, byte [byte eax + 0x74] ; VA=00699993
c3_at 0x8979, 1, ret ; VA=00699996
c3_at 0x897a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699997
c3_at 0x897c, 1, ret ; VA=00699999
    D7_linker_align 2
c3_at 0x897f, 1, push ebp ; VA=0069999C
c3_at 0x8980, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069999D
c3_at 0x8982, 5, call near 0x705944 ; VA=0069999F
c3_at 0x8987, 5, call near 0x705dbc ; VA=006999A4
c3_at 0x898c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006999A9
c3_at 0x898e, 2, je short 0x6999c0 ; VA=006999AB
c3_at 0x8990, 5, call near 0x705944 ; VA=006999AD
c3_at 0x8995, 5, call near 0x705dbc ; VA=006999B2
c3_at 0x899a, 3, mov eax, dword [byte eax + 0x7c] ; VA=006999B7
c3_at 0x899d, 3, mov dl, byte [byte ebp + 8] ; VA=006999BA
c3_at 0x89a0, 3, mov byte [byte eax + 0x74], dl ; VA=006999BD
c3_at 0x89a3, 1, pop ebp ; VA=006999C0
c3_at 0x89a4, 3, ret 4 ; VA=006999C1
c3_at 0x89a7, 1, push ecx ; VA=006999C4
c3_at 0x89a8, 5, call near 0x705944 ; VA=006999C5
c3_at 0x89ad, 5, call near 0x705dbc ; VA=006999CA
c3_at 0x89b2, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006999CF
c3_at 0x89b4, 2, je short 0x6999e8 ; VA=006999D1
c3_at 0x89b6, 5, call near 0x705944 ; VA=006999D3
c3_at 0x89bb, 5, call near 0x705dbc ; VA=006999D8
c3_at 0x89c0, 3, mov eax, dword [byte eax + 0x7c] ; VA=006999DD
c3_at 0x89c3, 3, mov eax, dword [byte eax + 0x78] ; VA=006999E0
c3_at 0x89c6, 3, mov dword [esp], eax ; VA=006999E3
c3_at 0x89c9, 2, jmp short 0x6999ed ; VA=006999E6
c3_at 0x89cb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006999E8
c3_at 0x89cd, 3, mov dword [esp], eax ; VA=006999EA
c3_at 0x89d0, 3, fld dword [esp] ; VA=006999ED
c3_at 0x89d3, 1, pop edx ; VA=006999F0
c3_at 0x89d4, 1, ret ; VA=006999F1
    D7_linker_align 2
c3_at 0x89d7, 1, push ebp ; VA=006999F4
c3_at 0x89d8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006999F5
c3_at 0x89da, 5, call near 0x705944 ; VA=006999F7
c3_at 0x89df, 5, call near 0x705dbc ; VA=006999FC
c3_at 0x89e4, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699A01
c3_at 0x89e6, 2, je short 0x699a18 ; VA=00699A03
c3_at 0x89e8, 5, call near 0x705944 ; VA=00699A05
c3_at 0x89ed, 5, call near 0x705dbc ; VA=00699A0A
c3_at 0x89f2, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699A0F
c3_at 0x89f5, 3, mov edx, dword [byte ebp + 8] ; VA=00699A12
c3_at 0x89f8, 3, mov dword [byte eax + 0x78], edx ; VA=00699A15
c3_at 0x89fb, 1, pop ebp ; VA=00699A18
c3_at 0x89fc, 3, ret 4 ; VA=00699A19
c3_at 0x89ff, 1, push ecx ; VA=00699A1C
c3_at 0x8a00, 5, call near 0x705944 ; VA=00699A1D
c3_at 0x8a05, 5, call near 0x705dbc ; VA=00699A22
c3_at 0x8a0a, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699A27
c3_at 0x8a0c, 2, je short 0x699a40 ; VA=00699A29
c3_at 0x8a0e, 5, call near 0x705944 ; VA=00699A2B
c3_at 0x8a13, 5, call near 0x705dbc ; VA=00699A30
c3_at 0x8a18, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699A35
c3_at 0x8a1b, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699A38
c3_at 0x8a1e, 3, mov dword [esp], eax ; VA=00699A3B
c3_at 0x8a21, 2, jmp short 0x699a45 ; VA=00699A3E
c3_at 0x8a23, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699A40
c3_at 0x8a25, 3, mov dword [esp], eax ; VA=00699A42
c3_at 0x8a28, 3, fld dword [esp] ; VA=00699A45
c3_at 0x8a2b, 1, pop edx ; VA=00699A48
c3_at 0x8a2c, 1, ret ; VA=00699A49
    D7_linker_align 2
c3_at 0x8a2f, 1, push ebp ; VA=00699A4C
c3_at 0x8a30, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00699A4D
c3_at 0x8a32, 5, call near 0x705944 ; VA=00699A4F
c3_at 0x8a37, 5, call near 0x705dbc ; VA=00699A54
c3_at 0x8a3c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699A59
c3_at 0x8a3e, 2, je short 0x699a70 ; VA=00699A5B
c3_at 0x8a40, 5, call near 0x705944 ; VA=00699A5D
c3_at 0x8a45, 5, call near 0x705dbc ; VA=00699A62
c3_at 0x8a4a, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699A67
c3_at 0x8a4d, 3, mov edx, dword [byte ebp + 8] ; VA=00699A6A
c3_at 0x8a50, 3, mov dword [byte eax + 0x7c], edx ; VA=00699A6D
c3_at 0x8a53, 1, pop ebp ; VA=00699A70
c3_at 0x8a54, 3, ret 4 ; VA=00699A71
c3_at 0x8a57, 1, push ecx ; VA=00699A74
c3_at 0x8a58, 5, call near 0x705944 ; VA=00699A75
c3_at 0x8a5d, 5, call near 0x705dbc ; VA=00699A7A
c3_at 0x8a62, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699A7F
c3_at 0x8a64, 2, je short 0x699a98 ; VA=00699A81
c3_at 0x8a66, 5, call near 0x705944 ; VA=00699A83
c3_at 0x8a6b, 5, call near 0x705dbc ; VA=00699A88
c3_at 0x8a70, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699A8D
c3_at 0x8a73, 3, mov eax, dword [byte eax + 0x3c] ; VA=00699A90
c3_at 0x8a76, 3, mov dword [esp], eax ; VA=00699A93
c3_at 0x8a79, 2, jmp short 0x699a9d ; VA=00699A96
c3_at 0x8a7b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699A98
c3_at 0x8a7d, 3, mov dword [esp], eax ; VA=00699A9A
c3_at 0x8a80, 3, fld dword [esp] ; VA=00699A9D
c3_at 0x8a83, 1, pop edx ; VA=00699AA0
c3_at 0x8a84, 1, ret ; VA=00699AA1
    D7_linker_align 2
c3_at 0x8a87, 1, push ebp ; VA=00699AA4
c3_at 0x8a88, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00699AA5
c3_at 0x8a8a, 5, call near 0x705944 ; VA=00699AA7
c3_at 0x8a8f, 5, call near 0x705dbc ; VA=00699AAC
c3_at 0x8a94, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699AB1
c3_at 0x8a96, 2, je short 0x699ac8 ; VA=00699AB3
c3_at 0x8a98, 5, call near 0x705944 ; VA=00699AB5
c3_at 0x8a9d, 5, call near 0x705dbc ; VA=00699ABA
c3_at 0x8aa2, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699ABF
c3_at 0x8aa5, 3, mov edx, dword [byte ebp + 8] ; VA=00699AC2
c3_at 0x8aa8, 3, mov dword [byte eax + 0x3c], edx ; VA=00699AC5
c3_at 0x8aab, 1, pop ebp ; VA=00699AC8
c3_at 0x8aac, 3, ret 4 ; VA=00699AC9
c3_at 0x8aaf, 1, push ecx ; VA=00699ACC
c3_at 0x8ab0, 5, call near 0x705944 ; VA=00699ACD
c3_at 0x8ab5, 5, call near 0x705dbc ; VA=00699AD2
c3_at 0x8aba, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699AD7
c3_at 0x8abc, 2, je short 0x699af3 ; VA=00699AD9
c3_at 0x8abe, 5, call near 0x705944 ; VA=00699ADB
c3_at 0x8ac3, 5, call near 0x705dbc ; VA=00699AE0
c3_at 0x8ac8, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699AE5
c3_at 0x8acb, 6, mov eax, dword [dword eax + 0x84] ; VA=00699AE8
c3_at 0x8ad1, 3, mov dword [esp], eax ; VA=00699AEE
c3_at 0x8ad4, 2, jmp short 0x699af8 ; VA=00699AF1
c3_at 0x8ad6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699AF3
c3_at 0x8ad8, 3, mov dword [esp], eax ; VA=00699AF5
c3_at 0x8adb, 3, fld dword [esp] ; VA=00699AF8
c3_at 0x8ade, 1, pop edx ; VA=00699AFB
c3_at 0x8adf, 1, ret ; VA=00699AFC
    D7_linker_align 3
c3_at 0x8ae3, 1, push ebp ; VA=00699B00
c3_at 0x8ae4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00699B01
c3_at 0x8ae6, 5, call near 0x705944 ; VA=00699B03
c3_at 0x8aeb, 5, call near 0x705dbc ; VA=00699B08
c3_at 0x8af0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699B0D
c3_at 0x8af2, 2, je short 0x699b27 ; VA=00699B0F
c3_at 0x8af4, 5, call near 0x705944 ; VA=00699B11
c3_at 0x8af9, 5, call near 0x705dbc ; VA=00699B16
c3_at 0x8afe, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699B1B
c3_at 0x8b01, 3, mov edx, dword [byte ebp + 8] ; VA=00699B1E
c3_at 0x8b04, 6, mov dword [dword eax + 0x84], edx ; VA=00699B21
c3_at 0x8b0a, 1, pop ebp ; VA=00699B27
c3_at 0x8b0b, 3, ret 4 ; VA=00699B28
    D7_linker_align 1
c3_at 0x8b0f, 1, push ecx ; VA=00699B2C
c3_at 0x8b10, 5, call near 0x705944 ; VA=00699B2D
c3_at 0x8b15, 5, call near 0x705dbc ; VA=00699B32
c3_at 0x8b1a, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699B37
c3_at 0x8b1c, 2, je short 0x699b53 ; VA=00699B39
c3_at 0x8b1e, 5, call near 0x705944 ; VA=00699B3B
c3_at 0x8b23, 5, call near 0x705dbc ; VA=00699B40
c3_at 0x8b28, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699B45
c3_at 0x8b2b, 6, mov eax, dword [dword eax + 0x88] ; VA=00699B48
c3_at 0x8b31, 3, mov dword [esp], eax ; VA=00699B4E
c3_at 0x8b34, 2, jmp short 0x699b58 ; VA=00699B51
c3_at 0x8b36, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699B53
c3_at 0x8b38, 3, mov dword [esp], eax ; VA=00699B55
c3_at 0x8b3b, 3, fld dword [esp] ; VA=00699B58
c3_at 0x8b3e, 1, pop edx ; VA=00699B5B
c3_at 0x8b3f, 1, ret ; VA=00699B5C
    D7_linker_align 3
c3_at 0x8b43, 1, push ebp ; VA=00699B60
c3_at 0x8b44, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00699B61
c3_at 0x8b46, 5, call near 0x705944 ; VA=00699B63
c3_at 0x8b4b, 5, call near 0x705dbc ; VA=00699B68
c3_at 0x8b50, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699B6D
c3_at 0x8b52, 2, je short 0x699b87 ; VA=00699B6F
c3_at 0x8b54, 5, call near 0x705944 ; VA=00699B71
c3_at 0x8b59, 5, call near 0x705dbc ; VA=00699B76
c3_at 0x8b5e, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699B7B
c3_at 0x8b61, 3, mov edx, dword [byte ebp + 8] ; VA=00699B7E
c3_at 0x8b64, 6, mov dword [dword eax + 0x88], edx ; VA=00699B81
c3_at 0x8b6a, 1, pop ebp ; VA=00699B87
c3_at 0x8b6b, 3, ret 4 ; VA=00699B88
    D7_linker_align 1
c3_at 0x8b6f, 5, call near 0x705944 ; VA=00699B8C
c3_at 0x8b74, 5, call near 0x705dbc ; VA=00699B91
c3_at 0x8b79, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699B96
c3_at 0x8b7b, 2, je short 0x699bae ; VA=00699B98
c3_at 0x8b7d, 5, call near 0x705944 ; VA=00699B9A
c3_at 0x8b82, 5, call near 0x705dbc ; VA=00699B9F
c3_at 0x8b87, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699BA4
c3_at 0x8b8a, 6, mov al, byte [dword eax + 0x8c] ; VA=00699BA7
c3_at 0x8b90, 1, ret ; VA=00699BAD
c3_at 0x8b91, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699BAE
c3_at 0x8b93, 1, ret ; VA=00699BB0
    D7_linker_align 3
c3_at 0x8b97, 1, push ebp ; VA=00699BB4
c3_at 0x8b98, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00699BB5
c3_at 0x8b9a, 5, call near 0x705944 ; VA=00699BB7
c3_at 0x8b9f, 5, call near 0x705dbc ; VA=00699BBC
c3_at 0x8ba4, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699BC1
c3_at 0x8ba6, 2, je short 0x699bdb ; VA=00699BC3
c3_at 0x8ba8, 5, call near 0x705944 ; VA=00699BC5
c3_at 0x8bad, 5, call near 0x705dbc ; VA=00699BCA
c3_at 0x8bb2, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699BCF
c3_at 0x8bb5, 3, mov dl, byte [byte ebp + 8] ; VA=00699BD2
c3_at 0x8bb8, 6, mov byte [dword eax + 0x8c], dl ; VA=00699BD5
c3_at 0x8bbe, 1, pop ebp ; VA=00699BDB
c3_at 0x8bbf, 3, ret 4 ; VA=00699BDC
    D7_linker_align 1
c3_at 0x8bc3, 5, call near 0x705944 ; VA=00699BE0
c3_at 0x8bc8, 5, call near 0x705dbc ; VA=00699BE5
c3_at 0x8bcd, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699BEA
c3_at 0x8bcf, 2, je short 0x699c02 ; VA=00699BEC
c3_at 0x8bd1, 5, call near 0x705944 ; VA=00699BEE
c3_at 0x8bd6, 5, call near 0x705dbc ; VA=00699BF3
c3_at 0x8bdb, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699BF8
c3_at 0x8bde, 6, mov al, byte [dword eax + 0x8d] ; VA=00699BFB
c3_at 0x8be4, 1, ret ; VA=00699C01
c3_at 0x8be5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699C02
c3_at 0x8be7, 1, ret ; VA=00699C04
    D7_linker_align 3
c3_at 0x8beb, 1, push ebp ; VA=00699C08
c3_at 0x8bec, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00699C09
c3_at 0x8bee, 5, call near 0x705944 ; VA=00699C0B
c3_at 0x8bf3, 5, call near 0x705dbc ; VA=00699C10
c3_at 0x8bf8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699C15
c3_at 0x8bfa, 2, je short 0x699c2f ; VA=00699C17
c3_at 0x8bfc, 5, call near 0x705944 ; VA=00699C19
c3_at 0x8c01, 5, call near 0x705dbc ; VA=00699C1E
c3_at 0x8c06, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699C23
c3_at 0x8c09, 3, mov dl, byte [byte ebp + 8] ; VA=00699C26
c3_at 0x8c0c, 6, mov byte [dword eax + 0x8d], dl ; VA=00699C29
c3_at 0x8c12, 1, pop ebp ; VA=00699C2F
c3_at 0x8c13, 3, ret 4 ; VA=00699C30
    D7_linker_align 1
c3_at 0x8c17, 5, call near 0x705944 ; VA=00699C34
c3_at 0x8c1c, 5, call near 0x705dbc ; VA=00699C39
c3_at 0x8c21, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699C3E
c3_at 0x8c23, 2, je short 0x699c53 ; VA=00699C40
c3_at 0x8c25, 5, call near 0x705944 ; VA=00699C42
c3_at 0x8c2a, 5, call near 0x705dbc ; VA=00699C47
c3_at 0x8c2f, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699C4C
c3_at 0x8c32, 3, mov al, byte [byte eax + 0x75] ; VA=00699C4F
c3_at 0x8c35, 1, ret ; VA=00699C52
c3_at 0x8c36, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699C53
c3_at 0x8c38, 1, ret ; VA=00699C55
    D7_linker_align 2
c3_at 0x8c3b, 1, push ebp ; VA=00699C58
c3_at 0x8c3c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00699C59
c3_at 0x8c3e, 5, call near 0x705944 ; VA=00699C5B
c3_at 0x8c43, 5, call near 0x705dbc ; VA=00699C60
c3_at 0x8c48, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699C65
c3_at 0x8c4a, 2, je short 0x699c7c ; VA=00699C67
c3_at 0x8c4c, 5, call near 0x705944 ; VA=00699C69
c3_at 0x8c51, 5, call near 0x705dbc ; VA=00699C6E
c3_at 0x8c56, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699C73
c3_at 0x8c59, 3, mov dl, byte [byte ebp + 8] ; VA=00699C76
c3_at 0x8c5c, 3, mov byte [byte eax + 0x75], dl ; VA=00699C79
c3_at 0x8c5f, 1, pop ebp ; VA=00699C7C
c3_at 0x8c60, 3, ret 4 ; VA=00699C7D
c3_at 0x8c63, 5, call near 0x705944 ; VA=00699C80
c3_at 0x8c68, 5, call near 0x705dbc ; VA=00699C85
c3_at 0x8c6d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699C8A
c3_at 0x8c6f, 2, je short 0x699c9f ; VA=00699C8C
c3_at 0x8c71, 5, call near 0x705944 ; VA=00699C8E
c3_at 0x8c76, 5, call near 0x705dbc ; VA=00699C93
c3_at 0x8c7b, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699C98
c3_at 0x8c7e, 3, mov al, byte [byte eax + 0x76] ; VA=00699C9B
c3_at 0x8c81, 1, ret ; VA=00699C9E
c3_at 0x8c82, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699C9F
c3_at 0x8c84, 1, ret ; VA=00699CA1
    D7_linker_align 2
c3_at 0x8c87, 1, push ebp ; VA=00699CA4
c3_at 0x8c88, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00699CA5
c3_at 0x8c8a, 5, call near 0x705944 ; VA=00699CA7
c3_at 0x8c8f, 5, call near 0x705dbc ; VA=00699CAC
c3_at 0x8c94, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699CB1
c3_at 0x8c96, 2, je short 0x699cc8 ; VA=00699CB3
c3_at 0x8c98, 5, call near 0x705944 ; VA=00699CB5
c3_at 0x8c9d, 5, call near 0x705dbc ; VA=00699CBA
c3_at 0x8ca2, 3, mov eax, dword [byte eax + 0x7c] ; VA=00699CBF
c3_at 0x8ca5, 3, mov dl, byte [byte ebp + 8] ; VA=00699CC2
c3_at 0x8ca8, 3, mov byte [byte eax + 0x76], dl ; VA=00699CC5
c3_at 0x8cab, 1, pop ebp ; VA=00699CC8
c3_at 0x8cac, 3, ret 4 ; VA=00699CC9
c3_at 0x8caf, 1, push ebp ; VA=00699CCC
c3_at 0x8cb0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00699CCD
c3_at 0x8cb2, 5, call near 0x705944 ; VA=00699CCF
c3_at 0x8cb7, 3, mov edx, dword [byte ebp + 8] ; VA=00699CD4
c3_at 0x8cba, 5, call near 0x706180 ; VA=00699CD7
c3_at 0x8cbf, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699CDC
c3_at 0x8cc1, 2, je short 0x699ce5 ; VA=00699CDE
c3_at 0x8cc3, 5, call near 0x78edbc ; VA=00699CE0
c3_at 0x8cc8, 1, pop ebp ; VA=00699CE5
c3_at 0x8cc9, 3, ret 4 ; VA=00699CE6
    D7_linker_align 3
c3_at 0x8ccf, 1, push ebp ; VA=00699CEC
c3_at 0x8cd0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00699CED
c3_at 0x8cd2, 1, push ebx ; VA=00699CEF
c3_at 0x8cd3, 3, mov eax, dword [byte ebp + 8] ; VA=00699CF0
c3_at 0x8cd6, 5, call near 0x4058b0 ; VA=00699CF3
c3_at 0x8cdb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699CF8
c3_at 0x8cdd, 1, push ebp ; VA=00699CFA
c3_at 0x8cde, 5, push strict dword 0x699d52 ; VA=00699CFB
c3_at 0x8ce3, 3, push dword fs:[eax] ; VA=00699D00
c3_at 0x8ce6, 3, mov dword fs:[eax], esp ; VA=00699D03
c3_at 0x8ce9, 5, call near 0x705944 ; VA=00699D06
c3_at 0x8cee, 5, call near 0x705dbc ; VA=00699D0B
c3_at 0x8cf3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699D10
c3_at 0x8cf5, 2, je short 0x699d3a ; VA=00699D12
c3_at 0x8cf7, 5, call near 0x705944 ; VA=00699D14
c3_at 0x8cfc, 5, call near 0x705dbc ; VA=00699D19
c3_at 0x8d01, 3, mov edx, dword [byte ebp + 8] ; VA=00699D1E
c3_at 0x8d04, 5, call near 0x78f90c ; VA=00699D21
c3_at 0x8d09, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699D26
c3_at 0x8d0b, 2, je short 0x699d36 ; VA=00699D28
c3_at 0x8d0d, 3, mov eax, dword [byte eax + 0x30] ; VA=00699D2A
c3_at 0x8d10, 5, call near 0x425ddc ; VA=00699D2D
c3_at 0x8d15, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00699D32
c3_at 0x8d17, 2, jmp short 0x699d3c ; VA=00699D34
c3_at 0x8d19, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00699D36
c3_at 0x8d1b, 2, jmp short 0x699d3c ; VA=00699D38
c3_at 0x8d1d, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00699D3A
c3_at 0x8d1f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699D3C
c3_at 0x8d21, 1, pop edx ; VA=00699D3E
c3_at 0x8d22, 1, pop ecx ; VA=00699D3F
c3_at 0x8d23, 1, pop ecx ; VA=00699D40
c3_at 0x8d24, 3, mov dword fs:[eax], edx ; VA=00699D41
c3_at 0x8d27, 5, push strict dword 0x699d59 ; VA=00699D44
c3_at 0x8d2c, 3, lea eax, [byte ebp + 8] ; VA=00699D49
c3_at 0x8d2f, 5, call near 0x405400 ; VA=00699D4C
c3_at 0x8d34, 1, ret ; VA=00699D51
opaque 0x8d35, 0x299152, 0xe
c3_at 0x8d43, 1, push ebp ; VA=00699D60
c3_at 0x8d44, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00699D61
c3_at 0x8d46, 5, call near 0x705944 ; VA=00699D63
c3_at 0x8d4b, 5, call near 0x705dbc ; VA=00699D68
c3_at 0x8d50, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699D6D
c3_at 0x8d52, 2, je short 0x699d90 ; VA=00699D6F
c3_at 0x8d54, 5, call near 0x705944 ; VA=00699D71
c3_at 0x8d59, 3, mov edx, dword [byte ebp + 8] ; VA=00699D76
c3_at 0x8d5c, 5, call near 0x706180 ; VA=00699D79
c3_at 0x8d61, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699D7E
c3_at 0x8d63, 2, je short 0x699d8c ; VA=00699D80
c3_at 0x8d65, 3, mov eax, dword [byte eax + 0x30] ; VA=00699D82
c3_at 0x8d68, 5, call near 0x425ddc ; VA=00699D85
c3_at 0x8d6d, 2, jmp short 0x699d92 ; VA=00699D8A
c3_at 0x8d6f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699D8C
c3_at 0x8d71, 2, jmp short 0x699d92 ; VA=00699D8E
c3_at 0x8d73, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699D90
c3_at 0x8d75, 1, pop ebp ; VA=00699D92
c3_at 0x8d76, 3, ret 4 ; VA=00699D93
    D7_linker_align 2
c3_at 0x8d7b, 1, push ebp ; VA=00699D98
c3_at 0x8d7c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00699D99
c3_at 0x8d7e, 1, push ebx ; VA=00699D9B
c3_at 0x8d7f, 3, mov eax, dword [byte ebp + 0x14] ; VA=00699D9C
c3_at 0x8d82, 5, call near 0x4058b0 ; VA=00699D9F
c3_at 0x8d87, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699DA4
c3_at 0x8d89, 1, push ebp ; VA=00699DA6
c3_at 0x8d8a, 5, push strict dword 0x699e09 ; VA=00699DA7
c3_at 0x8d8f, 3, push dword fs:[eax] ; VA=00699DAC
c3_at 0x8d92, 3, mov dword fs:[eax], esp ; VA=00699DAF
c3_at 0x8d95, 5, call near 0x705944 ; VA=00699DB2
c3_at 0x8d9a, 3, mov edx, dword [byte ebp + 8] ; VA=00699DB7
c3_at 0x8d9d, 5, call near 0x706180 ; VA=00699DBA
c3_at 0x8da2, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699DBF
c3_at 0x8da4, 2, je short 0x699df3 ; VA=00699DC1
c3_at 0x8da6, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=00699DC3
c3_at 0x8daa, 2, jne short 0x699dd8 ; VA=00699DC7
c3_at 0x8dac, 3, mov edx, dword [byte ebp + 0xc] ; VA=00699DC9
c3_at 0x8daf, 3, mov eax, dword [byte eax + 0x68] ; VA=00699DCC
c3_at 0x8db2, 5, call near 0x78a03c ; VA=00699DCF
c3_at 0x8db7, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00699DD4
c3_at 0x8db9, 2, jmp short 0x699de5 ; VA=00699DD6
c3_at 0x8dbb, 3, mov edx, dword [byte ebp + 0xc] ; VA=00699DD8
c3_at 0x8dbe, 3, mov eax, dword [byte eax + 0x6c] ; VA=00699DDB
c3_at 0x8dc1, 5, call near 0x78a03c ; VA=00699DDE
c3_at 0x8dc6, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00699DE3
c3_at 0x8dc8, 6, lea eax, [dword ebx + 0xa4] ; VA=00699DE5
c3_at 0x8dce, 3, mov edx, dword [byte ebp + 0x14] ; VA=00699DEB
c3_at 0x8dd1, 5, call near 0x405454 ; VA=00699DEE
c3_at 0x8dd6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699DF3
c3_at 0x8dd8, 1, pop edx ; VA=00699DF5
c3_at 0x8dd9, 1, pop ecx ; VA=00699DF6
c3_at 0x8dda, 1, pop ecx ; VA=00699DF7
c3_at 0x8ddb, 3, mov dword fs:[eax], edx ; VA=00699DF8
c3_at 0x8dde, 5, push strict dword 0x699e10 ; VA=00699DFB
c3_at 0x8de3, 3, lea eax, [byte ebp + 0x14] ; VA=00699E00
c3_at 0x8de6, 5, call near 0x405400 ; VA=00699E03
c3_at 0x8deb, 1, ret ; VA=00699E08
c3_at 0x8dec, 5, jmp near 0x404d1c ; VA=00699E09
c3_at 0x8df1, 2, jmp short 0x699e00 ; VA=00699E0E
c3_at 0x8df3, 1, pop ebx ; VA=00699E10
c3_at 0x8df4, 1, pop ebp ; VA=00699E11
c3_at 0x8df5, 3, ret 0x10 ; VA=00699E12
    D7_linker_align 3
c3_at 0x8dfb, 1, push ebp ; VA=00699E18
c3_at 0x8dfc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00699E19
c3_at 0x8dfe, 1, push ebx ; VA=00699E1B
c3_at 0x8dff, 1, push esi ; VA=00699E1C
c3_at 0x8e00, 3, mov esi, dword [byte ebp + 8] ; VA=00699E1D
c3_at 0x8e03, 5, call near 0x705944 ; VA=00699E20
c3_at 0x8e08, 3, mov edx, dword [byte ebp + 0xc] ; VA=00699E25
c3_at 0x8e0b, 5, call near 0x706180 ; VA=00699E28
c3_at 0x8e10, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699E2D
c3_at 0x8e12, 2, je short 0x699e6f ; VA=00699E2F
c3_at 0x8e14, 4, cmp byte [byte ebp + 0x14], strict byte 0 ; VA=00699E31
c3_at 0x8e18, 2, jne short 0x699e46 ; VA=00699E35
c3_at 0x8e1a, 3, mov edx, dword [byte ebp + 0x10] ; VA=00699E37
c3_at 0x8e1d, 3, mov eax, dword [byte eax + 0x68] ; VA=00699E3A
c3_at 0x8e20, 5, call near 0x78a03c ; VA=00699E3D
c3_at 0x8e25, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00699E42
c3_at 0x8e27, 2, jmp short 0x699e53 ; VA=00699E44
c3_at 0x8e29, 3, mov edx, dword [byte ebp + 0x10] ; VA=00699E46
c3_at 0x8e2c, 3, mov eax, dword [byte eax + 0x6c] ; VA=00699E49
c3_at 0x8e2f, 5, call near 0x78a03c ; VA=00699E4C
c3_at 0x8e34, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00699E51
c3_at 0x8e36, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00699E53
c3_at 0x8e38, 2, je short 0x699e66 ; VA=00699E55
c3_at 0x8e3a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00699E57
c3_at 0x8e3c, 6, mov edx, dword [dword ebx + 0xa4] ; VA=00699E59
c3_at 0x8e42, 5, call near 0x405454 ; VA=00699E5F
c3_at 0x8e47, 2, jmp short 0x699e76 ; VA=00699E64
c3_at 0x8e49, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00699E66
c3_at 0x8e4b, 5, call near 0x405400 ; VA=00699E68
c3_at 0x8e50, 2, jmp short 0x699e76 ; VA=00699E6D
c3_at 0x8e52, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00699E6F
c3_at 0x8e54, 5, call near 0x405400 ; VA=00699E71
c3_at 0x8e59, 1, pop esi ; VA=00699E76
c3_at 0x8e5a, 1, pop ebx ; VA=00699E77
c3_at 0x8e5b, 1, pop ebp ; VA=00699E78
c3_at 0x8e5c, 3, ret 0x10 ; VA=00699E79
c3_at 0x8e5f, 1, push ebp ; VA=00699E7C
c3_at 0x8e60, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00699E7D
c3_at 0x8e62, 5, call near 0x705944 ; VA=00699E7F
c3_at 0x8e67, 3, mov edx, dword [byte ebp + 8] ; VA=00699E84
c3_at 0x8e6a, 5, call near 0x706180 ; VA=00699E87
c3_at 0x8e6f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699E8C
c3_at 0x8e71, 2, je short 0x699ec3 ; VA=00699E8E
c3_at 0x8e73, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=00699E90
c3_at 0x8e77, 2, jne short 0x699ea3 ; VA=00699E94
c3_at 0x8e79, 3, mov edx, dword [byte ebp + 0xc] ; VA=00699E96
c3_at 0x8e7c, 3, mov eax, dword [byte eax + 0x68] ; VA=00699E99
c3_at 0x8e7f, 5, call near 0x78a03c ; VA=00699E9C
c3_at 0x8e84, 2, jmp short 0x699eae ; VA=00699EA1
c3_at 0x8e86, 3, mov edx, dword [byte ebp + 0xc] ; VA=00699EA3
c3_at 0x8e89, 3, mov eax, dword [byte eax + 0x6c] ; VA=00699EA6
c3_at 0x8e8c, 5, call near 0x78a03c ; VA=00699EA9
c3_at 0x8e91, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699EAE
c3_at 0x8e93, 2, je short 0x699ebf ; VA=00699EB0
c3_at 0x8e95, 6, mov eax, dword [dword eax + 0x9c] ; VA=00699EB2
c3_at 0x8e9b, 5, call near 0x865328 ; VA=00699EB8
c3_at 0x8ea0, 2, jmp short 0x699ec5 ; VA=00699EBD
c3_at 0x8ea2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699EBF
c3_at 0x8ea4, 2, jmp short 0x699ec5 ; VA=00699EC1
c3_at 0x8ea6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699EC3
c3_at 0x8ea8, 1, pop ebp ; VA=00699EC5
c3_at 0x8ea9, 3, ret 0xc ; VA=00699EC6
    db 0x8d, 0x40, 0x00 ; Delphi code fill between installed routines before sub_00699ECC
c3_at 0x8eaf, 1, push ebp ; VA=00699ECC
c3_at 0x8eb0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00699ECD
c3_at 0x8eb2, 2, push strict byte 0 ; VA=00699ECF
c3_at 0x8eb4, 2, push strict byte 0 ; VA=00699ED1
c3_at 0x8eb6, 1, push ebx ; VA=00699ED3
c3_at 0x8eb7, 1, push esi ; VA=00699ED4
c3_at 0x8eb8, 3, mov esi, dword [byte ebp + 0x14] ; VA=00699ED5
c3_at 0x8ebb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699ED8
c3_at 0x8ebd, 1, push ebp ; VA=00699EDA
c3_at 0x8ebe, 5, push strict dword 0x699f7f ; VA=00699EDB
c3_at 0x8ec3, 3, push dword fs:[eax] ; VA=00699EE0
c3_at 0x8ec6, 3, mov dword fs:[eax], esp ; VA=00699EE3
c3_at 0x8ec9, 5, call near 0x705944 ; VA=00699EE6
c3_at 0x8ece, 3, mov edx, dword [byte ebp + 8] ; VA=00699EEB
c3_at 0x8ed1, 5, call near 0x706180 ; VA=00699EEE
c3_at 0x8ed6, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699EF3
c3_at 0x8ed8, 2, je short 0x699f64 ; VA=00699EF5
c3_at 0x8eda, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=00699EF7
c3_at 0x8ede, 2, jne short 0x699f0c ; VA=00699EFB
c3_at 0x8ee0, 3, mov edx, dword [byte ebp + 0xc] ; VA=00699EFD
c3_at 0x8ee3, 3, mov eax, dword [byte eax + 0x68] ; VA=00699F00
c3_at 0x8ee6, 5, call near 0x78a03c ; VA=00699F03
c3_at 0x8eeb, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00699F08
c3_at 0x8eed, 2, jmp short 0x699f19 ; VA=00699F0A
c3_at 0x8eef, 3, mov edx, dword [byte ebp + 0xc] ; VA=00699F0C
c3_at 0x8ef2, 3, mov eax, dword [byte eax + 0x6c] ; VA=00699F0F
c3_at 0x8ef5, 5, call near 0x78a03c ; VA=00699F12
c3_at 0x8efa, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00699F17
c3_at 0x8efc, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00699F19
c3_at 0x8efe, 2, je short 0x699f64 ; VA=00699F1B
c3_at 0x8f00, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00699F1D
c3_at 0x8f02, 6, mov eax, dword [dword ebx + 0x9c] ; VA=00699F1F
c3_at 0x8f08, 5, call near 0x866100 ; VA=00699F25
c3_at 0x8f0d, 2, c3rr 0x84, al, al ; test al, al ; VA=00699F2A
c3_at 0x8f0f, 2, je short 0x699f64 ; VA=00699F2C
c3_at 0x8f11, 3, lea ecx, [byte ebp - 4] ; VA=00699F2E
c3_at 0x8f14, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00699F31
c3_at 0x8f16, 6, mov eax, dword [dword ebx + 0x9c] ; VA=00699F33
c3_at 0x8f1c, 5, call near 0x865374 ; VA=00699F39
c3_at 0x8f21, 3, mov edx, dword [byte ebp - 4] ; VA=00699F3E
c3_at 0x8f24, 3, mov eax, dword [byte ebp + 0x18] ; VA=00699F41
c3_at 0x8f27, 5, call near 0x405454 ; VA=00699F44
c3_at 0x8f2c, 3, lea ecx, [byte ebp - 8] ; VA=00699F49
c3_at 0x8f2f, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00699F4C
c3_at 0x8f31, 6, mov eax, dword [dword ebx + 0x9c] ; VA=00699F4E
c3_at 0x8f37, 5, call near 0x8653ac ; VA=00699F54
c3_at 0x8f3c, 3, mov edx, dword [byte ebp - 8] ; VA=00699F59
c3_at 0x8f3f, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00699F5C
c3_at 0x8f42, 5, call near 0x405454 ; VA=00699F5F
c3_at 0x8f47, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699F64
c3_at 0x8f49, 1, pop edx ; VA=00699F66
c3_at 0x8f4a, 1, pop ecx ; VA=00699F67
c3_at 0x8f4b, 1, pop ecx ; VA=00699F68
c3_at 0x8f4c, 3, mov dword fs:[eax], edx ; VA=00699F69
c3_at 0x8f4f, 5, push strict dword 0x699f86 ; VA=00699F6C
c3_at 0x8f54, 3, lea eax, [byte ebp - 8] ; VA=00699F71
c3_at 0x8f57, 5, mov edx, strict dword 2 ; VA=00699F74
c3_at 0x8f5c, 5, call near 0x405424 ; VA=00699F79
c3_at 0x8f61, 1, ret ; VA=00699F7E
c3_at 0x8f62, 5, jmp near 0x404d1c ; VA=00699F7F
c3_at 0x8f67, 2, jmp short 0x699f71 ; VA=00699F84
c3_at 0x8f69, 1, pop esi ; VA=00699F86
c3_at 0x8f6a, 1, pop ebx ; VA=00699F87
c3_at 0x8f6b, 1, pop ecx ; VA=00699F88
c3_at 0x8f6c, 1, pop ecx ; VA=00699F89
c3_at 0x8f6d, 1, pop ebp ; VA=00699F8A
c3_at 0x8f6e, 3, ret 0x18 ; VA=00699F8B
    db 0x8b, 0xc0 ; Delphi code fill between installed routines before FastClearPlayers
c3_at 0x8f73, 1, push ebp ; VA=00699F90
c3_at 0x8f74, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00699F91
c3_at 0x8f76, 4, cmp byte [byte ebp + 8], strict byte 0 ; VA=00699F93
c3_at 0x8f7a, 2, je short 0x699fac ; VA=00699F97
c3_at 0x8f7c, 5, call near 0x705944 ; VA=00699F99
c3_at 0x8f81, 3, mov eax, dword [byte eax + 0x4c] ; VA=00699F9E
c3_at 0x8f84, 3, mov eax, dword [byte eax + 0x5c] ; VA=00699FA1
c3_at 0x8f87, 3, mov eax, dword [byte eax + 4] ; VA=00699FA4
c3_at 0x8f8a, 5, call near 0x7d75b8 ; VA=00699FA7
c3_at 0x8f8f, 1, pop ebp ; VA=00699FAC
c3_at 0x8f90, 3, ret 4 ; VA=00699FAD
c3_at 0x8f93, 1, push ebp ; VA=00699FB0
c3_at 0x8f94, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00699FB1
c3_at 0x8f96, 5, call near 0x705944 ; VA=00699FB3
c3_at 0x8f9b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00699FB8
c3_at 0x8f9e, 5, call near 0x710068 ; VA=00699FBB
c3_at 0x8fa3, 3, mov edx, dword [byte ebp + 8] ; VA=00699FC0
c3_at 0x8fa6, 5, call near 0x572df0 ; VA=00699FC3
c3_at 0x8fab, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699FC8
c3_at 0x8fad, 2, je short 0x699fd1 ; VA=00699FCA
c3_at 0x8faf, 3, mov eax, dword [byte eax + 0x34] ; VA=00699FCC
c3_at 0x8fb2, 2, jmp short 0x699fd3 ; VA=00699FCF
c3_at 0x8fb4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699FD1
c3_at 0x8fb6, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699FD3
c3_at 0x8fb8, 2, je short 0x699fe1 ; VA=00699FD5
c3_at 0x8fba, 3, mov edx, dword [byte ebp + 0xc] ; VA=00699FD7
c3_at 0x8fbd, 5, call near 0x573f58 ; VA=00699FDA
c3_at 0x8fc2, 2, jmp short 0x699fe3 ; VA=00699FDF
c3_at 0x8fc4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699FE1
c3_at 0x8fc6, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00699FE3
c3_at 0x8fc8, 2, je short 0x699feb ; VA=00699FE5
c3_at 0x8fca, 2, mov al, strict byte 1 ; VA=00699FE7
c3_at 0x8fcc, 2, jmp short 0x699fed ; VA=00699FE9
c3_at 0x8fce, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00699FEB
c3_at 0x8fd0, 1, pop ebp ; VA=00699FED
c3_at 0x8fd1, 3, ret 8 ; VA=00699FEE
    D7_linker_align 3
c3_at 0x8fd7, 1, push ebp ; VA=00699FF4
c3_at 0x8fd8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00699FF5
c3_at 0x8fda, 5, call near 0x705944 ; VA=00699FF7
c3_at 0x8fdf, 3, mov edx, dword [byte ebp + 8] ; VA=00699FFC
c3_at 0x8fe2, 5, call near 0x706180 ; VA=00699FFF
c3_at 0x8fe7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069A004
c3_at 0x8fe9, 2, je short 0x69a00d ; VA=0069A006
c3_at 0x8feb, 3, mov al, byte [byte eax + 0x7d] ; VA=0069A008
c3_at 0x8fee, 2, jmp short 0x69a00f ; VA=0069A00B
c3_at 0x8ff0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069A00D
c3_at 0x8ff2, 1, pop ebp ; VA=0069A00F
c3_at 0x8ff3, 3, ret 4 ; VA=0069A010
    D7_linker_align 1
c3_at 0x8ff7, 1, push ebp ; VA=0069A014
c3_at 0x8ff8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A015
c3_at 0x8ffa, 5, call near 0x705944 ; VA=0069A017
c3_at 0x8fff, 3, mov edx, dword [byte ebp + 8] ; VA=0069A01C
c3_at 0x9002, 5, call near 0x706180 ; VA=0069A01F
c3_at 0x9007, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069A024
c3_at 0x9009, 2, je short 0x69a02e ; VA=0069A026
c3_at 0x900b, 3, mov dl, byte [byte ebp + 0xc] ; VA=0069A028
c3_at 0x900e, 3, mov byte [byte eax + 0x7d], dl ; VA=0069A02B
c3_at 0x9011, 1, pop ebp ; VA=0069A02E
c3_at 0x9012, 3, ret 8 ; VA=0069A02F
    D7_linker_align 2
c3_at 0x9017, 1, push ebp ; VA=0069A034
c3_at 0x9018, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A035
c3_at 0x901a, 5, call near 0x705944 ; VA=0069A037
c3_at 0x901f, 3, mov edx, dword [byte ebp + 8] ; VA=0069A03C
c3_at 0x9022, 5, call near 0x706180 ; VA=0069A03F
c3_at 0x9027, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069A044
c3_at 0x9029, 2, je short 0x69a04d ; VA=0069A046
c3_at 0x902b, 3, mov al, byte [byte eax + 0x7e] ; VA=0069A048
c3_at 0x902e, 2, jmp short 0x69a04f ; VA=0069A04B
c3_at 0x9030, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069A04D
c3_at 0x9032, 1, pop ebp ; VA=0069A04F
c3_at 0x9033, 3, ret 4 ; VA=0069A050
    D7_linker_align 1
c3_at 0x9037, 1, push ebp ; VA=0069A054
c3_at 0x9038, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A055
c3_at 0x903a, 5, call near 0x705944 ; VA=0069A057
c3_at 0x903f, 3, mov edx, dword [byte ebp + 8] ; VA=0069A05C
c3_at 0x9042, 5, call near 0x706180 ; VA=0069A05F
c3_at 0x9047, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069A064
c3_at 0x9049, 2, je short 0x69a06e ; VA=0069A066
c3_at 0x904b, 3, mov dl, byte [byte ebp + 0xc] ; VA=0069A068
c3_at 0x904e, 3, mov byte [byte eax + 0x7e], dl ; VA=0069A06B
c3_at 0x9051, 1, pop ebp ; VA=0069A06E
c3_at 0x9052, 3, ret 8 ; VA=0069A06F
    D7_linker_align 2
c3_at 0x9057, 1, push ebp ; VA=0069A074
c3_at 0x9058, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A075
c3_at 0x905a, 5, call near 0x705944 ; VA=0069A077
c3_at 0x905f, 3, mov edx, dword [byte ebp + 8] ; VA=0069A07C
c3_at 0x9062, 5, call near 0x706180 ; VA=0069A07F
c3_at 0x9067, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069A084
c3_at 0x9069, 2, je short 0x69a08d ; VA=0069A086
c3_at 0x906b, 3, mov al, byte [byte eax + 0x7f] ; VA=0069A088
c3_at 0x906e, 2, jmp short 0x69a08f ; VA=0069A08B
c3_at 0x9070, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069A08D
c3_at 0x9072, 1, pop ebp ; VA=0069A08F
c3_at 0x9073, 3, ret 4 ; VA=0069A090
    D7_linker_align 1
c3_at 0x9077, 1, push ebp ; VA=0069A094
c3_at 0x9078, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A095
c3_at 0x907a, 5, call near 0x705944 ; VA=0069A097
c3_at 0x907f, 3, mov edx, dword [byte ebp + 8] ; VA=0069A09C
c3_at 0x9082, 5, call near 0x706180 ; VA=0069A09F
c3_at 0x9087, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069A0A4
c3_at 0x9089, 2, je short 0x69a0ae ; VA=0069A0A6
c3_at 0x908b, 3, mov dl, byte [byte ebp + 0xc] ; VA=0069A0A8
c3_at 0x908e, 3, mov byte [byte eax + 0x7f], dl ; VA=0069A0AB
c3_at 0x9091, 1, pop ebp ; VA=0069A0AE
c3_at 0x9092, 3, ret 8 ; VA=0069A0AF
    D7_linker_align 2
c3_at 0x9097, 1, push ebp ; VA=0069A0B4
c3_at 0x9098, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A0B5
c3_at 0x909a, 1, push ebx ; VA=0069A0B7
c3_at 0x909b, 1, push esi ; VA=0069A0B8
c3_at 0x909c, 3, mov esi, dword [byte ebp + 8] ; VA=0069A0B9
c3_at 0x909f, 5, call near 0x705944 ; VA=0069A0BC
c3_at 0x90a4, 3, mov edx, dword [byte ebp + 0xc] ; VA=0069A0C1
c3_at 0x90a7, 5, call near 0x706180 ; VA=0069A0C4
c3_at 0x90ac, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069A0C9
c3_at 0x90ae, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069A0CB
c3_at 0x90b0, 2, je short 0x69a0db ; VA=0069A0CD
c3_at 0x90b2, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0069A0CF
c3_at 0x90b4, 3, mov edx, dword [byte ebx + 0x58] ; VA=0069A0D1
c3_at 0x90b7, 5, call near 0x405454 ; VA=0069A0D4
c3_at 0x90bc, 2, jmp short 0x69a0e2 ; VA=0069A0D9
c3_at 0x90be, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0069A0DB
c3_at 0x90c0, 5, call near 0x405400 ; VA=0069A0DD
c3_at 0x90c5, 1, pop esi ; VA=0069A0E2
c3_at 0x90c6, 1, pop ebx ; VA=0069A0E3
c3_at 0x90c7, 1, pop ebp ; VA=0069A0E4
c3_at 0x90c8, 3, ret 8 ; VA=0069A0E5
c3_at 0x90cb, 1, push ebp ; VA=0069A0E8
c3_at 0x90cc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A0E9
c3_at 0x90ce, 1, push ebx ; VA=0069A0EB
c3_at 0x90cf, 3, mov eax, dword [byte ebp + 0xc] ; VA=0069A0EC
c3_at 0x90d2, 5, call near 0x4058b0 ; VA=0069A0EF
c3_at 0x90d7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069A0F4
c3_at 0x90d9, 1, push ebp ; VA=0069A0F6
c3_at 0x90da, 5, push strict dword 0x69a136 ; VA=0069A0F7
c3_at 0x90df, 3, push dword fs:[eax] ; VA=0069A0FC
c3_at 0x90e2, 3, mov dword fs:[eax], esp ; VA=0069A0FF
c3_at 0x90e5, 5, call near 0x705944 ; VA=0069A102
c3_at 0x90ea, 3, mov edx, dword [byte ebp + 8] ; VA=0069A107
c3_at 0x90ed, 5, call near 0x706180 ; VA=0069A10A
c3_at 0x90f2, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069A10F
c3_at 0x90f4, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069A111
c3_at 0x90f6, 2, je short 0x69a120 ; VA=0069A113
c3_at 0x90f8, 3, lea eax, [byte ebx + 0x58] ; VA=0069A115
c3_at 0x90fb, 3, mov edx, dword [byte ebp + 0xc] ; VA=0069A118
c3_at 0x90fe, 5, call near 0x405454 ; VA=0069A11B
c3_at 0x9103, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069A120
c3_at 0x9105, 1, pop edx ; VA=0069A122
c3_at 0x9106, 1, pop ecx ; VA=0069A123
c3_at 0x9107, 1, pop ecx ; VA=0069A124
c3_at 0x9108, 3, mov dword fs:[eax], edx ; VA=0069A125
c3_at 0x910b, 5, push strict dword 0x69a13d ; VA=0069A128
c3_at 0x9110, 3, lea eax, [byte ebp + 0xc] ; VA=0069A12D
c3_at 0x9113, 5, call near 0x405400 ; VA=0069A130
c3_at 0x9118, 1, ret ; VA=0069A135
c3_at 0x9119, 5, jmp near 0x404d1c ; VA=0069A136
c3_at 0x911e, 2, jmp short 0x69a12d ; VA=0069A13B
c3_at 0x9120, 1, pop ebx ; VA=0069A13D
c3_at 0x9121, 1, pop ebp ; VA=0069A13E
c3_at 0x9122, 3, ret 8 ; VA=0069A13F
    D7_linker_align 2
c3_at 0x9127, 1, push ebp ; VA=0069A144
c3_at 0x9128, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A145
c3_at 0x912a, 1, push ebx ; VA=0069A147
c3_at 0x912b, 1, push esi ; VA=0069A148
c3_at 0x912c, 3, mov esi, dword [byte ebp + 8] ; VA=0069A149
c3_at 0x912f, 5, call near 0x705944 ; VA=0069A14C
c3_at 0x9134, 3, mov edx, dword [byte ebp + 0xc] ; VA=0069A151
c3_at 0x9137, 5, call near 0x706180 ; VA=0069A154
c3_at 0x913c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069A159
c3_at 0x913e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069A15B
c3_at 0x9140, 2, je short 0x69a16b ; VA=0069A15D
c3_at 0x9142, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0069A15F
c3_at 0x9144, 3, mov edx, dword [byte ebx + 0x5c] ; VA=0069A161
c3_at 0x9147, 5, call near 0x405454 ; VA=0069A164
c3_at 0x914c, 2, jmp short 0x69a172 ; VA=0069A169
c3_at 0x914e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0069A16B
c3_at 0x9150, 5, call near 0x405400 ; VA=0069A16D
c3_at 0x9155, 1, pop esi ; VA=0069A172
c3_at 0x9156, 1, pop ebx ; VA=0069A173
c3_at 0x9157, 1, pop ebp ; VA=0069A174
c3_at 0x9158, 3, ret 8 ; VA=0069A175
c3_at 0x915b, 1, push ebp ; VA=0069A178
c3_at 0x915c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A179
c3_at 0x915e, 1, push ebx ; VA=0069A17B
c3_at 0x915f, 3, mov eax, dword [byte ebp + 0xc] ; VA=0069A17C
c3_at 0x9162, 5, call near 0x4058b0 ; VA=0069A17F
c3_at 0x9167, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069A184
c3_at 0x9169, 1, push ebp ; VA=0069A186
c3_at 0x916a, 5, push strict dword 0x69a1c6 ; VA=0069A187
c3_at 0x916f, 3, push dword fs:[eax] ; VA=0069A18C
c3_at 0x9172, 3, mov dword fs:[eax], esp ; VA=0069A18F
c3_at 0x9175, 5, call near 0x705944 ; VA=0069A192
c3_at 0x917a, 3, mov edx, dword [byte ebp + 8] ; VA=0069A197
c3_at 0x917d, 5, call near 0x706180 ; VA=0069A19A
c3_at 0x9182, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069A19F
c3_at 0x9184, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069A1A1
c3_at 0x9186, 2, je short 0x69a1b0 ; VA=0069A1A3
c3_at 0x9188, 3, lea eax, [byte ebx + 0x5c] ; VA=0069A1A5
c3_at 0x918b, 3, mov edx, dword [byte ebp + 0xc] ; VA=0069A1A8
c3_at 0x918e, 5, call near 0x405454 ; VA=0069A1AB
c3_at 0x9193, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069A1B0
c3_at 0x9195, 1, pop edx ; VA=0069A1B2
c3_at 0x9196, 1, pop ecx ; VA=0069A1B3
c3_at 0x9197, 1, pop ecx ; VA=0069A1B4
c3_at 0x9198, 3, mov dword fs:[eax], edx ; VA=0069A1B5
c3_at 0x919b, 5, push strict dword 0x69a1cd ; VA=0069A1B8
c3_at 0x91a0, 3, lea eax, [byte ebp + 0xc] ; VA=0069A1BD
c3_at 0x91a3, 5, call near 0x405400 ; VA=0069A1C0
c3_at 0x91a8, 1, ret ; VA=0069A1C5
c3_at 0x91a9, 5, jmp near 0x404d1c ; VA=0069A1C6
c3_at 0x91ae, 2, jmp short 0x69a1bd ; VA=0069A1CB
c3_at 0x91b0, 1, pop ebx ; VA=0069A1CD
c3_at 0x91b1, 1, pop ebp ; VA=0069A1CE
c3_at 0x91b2, 3, ret 8 ; VA=0069A1CF
    D7_linker_align 2
c3_at 0x91b7, 1, push ebp ; VA=0069A1D4
c3_at 0x91b8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A1D5
c3_at 0x91ba, 1, push ebx ; VA=0069A1D7
c3_at 0x91bb, 1, push esi ; VA=0069A1D8
c3_at 0x91bc, 3, mov esi, dword [byte ebp + 8] ; VA=0069A1D9
c3_at 0x91bf, 5, call near 0x705944 ; VA=0069A1DC
c3_at 0x91c4, 3, mov edx, dword [byte ebp + 0xc] ; VA=0069A1E1
c3_at 0x91c7, 5, call near 0x706180 ; VA=0069A1E4
c3_at 0x91cc, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069A1E9
c3_at 0x91ce, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069A1EB
c3_at 0x91d0, 2, je short 0x69a1fb ; VA=0069A1ED
c3_at 0x91d2, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0069A1EF
c3_at 0x91d4, 3, mov edx, dword [byte ebx + 0x60] ; VA=0069A1F1
c3_at 0x91d7, 5, call near 0x405454 ; VA=0069A1F4
c3_at 0x91dc, 2, jmp short 0x69a202 ; VA=0069A1F9
c3_at 0x91de, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0069A1FB
c3_at 0x91e0, 5, call near 0x405400 ; VA=0069A1FD
c3_at 0x91e5, 1, pop esi ; VA=0069A202
c3_at 0x91e6, 1, pop ebx ; VA=0069A203
c3_at 0x91e7, 1, pop ebp ; VA=0069A204
c3_at 0x91e8, 3, ret 8 ; VA=0069A205
c3_at 0x91eb, 1, push ebp ; VA=0069A208
c3_at 0x91ec, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A209
c3_at 0x91ee, 1, push ebx ; VA=0069A20B
c3_at 0x91ef, 3, mov eax, dword [byte ebp + 0xc] ; VA=0069A20C
c3_at 0x91f2, 5, call near 0x4058b0 ; VA=0069A20F
c3_at 0x91f7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069A214
c3_at 0x91f9, 1, push ebp ; VA=0069A216
c3_at 0x91fa, 5, push strict dword 0x69a256 ; VA=0069A217
c3_at 0x91ff, 3, push dword fs:[eax] ; VA=0069A21C
c3_at 0x9202, 3, mov dword fs:[eax], esp ; VA=0069A21F
c3_at 0x9205, 5, call near 0x705944 ; VA=0069A222
c3_at 0x920a, 3, mov edx, dword [byte ebp + 8] ; VA=0069A227
c3_at 0x920d, 5, call near 0x706180 ; VA=0069A22A
c3_at 0x9212, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069A22F
c3_at 0x9214, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069A231
c3_at 0x9216, 2, je short 0x69a240 ; VA=0069A233
c3_at 0x9218, 3, lea eax, [byte ebx + 0x60] ; VA=0069A235
c3_at 0x921b, 3, mov edx, dword [byte ebp + 0xc] ; VA=0069A238
c3_at 0x921e, 5, call near 0x405454 ; VA=0069A23B
c3_at 0x9223, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069A240
c3_at 0x9225, 1, pop edx ; VA=0069A242
c3_at 0x9226, 1, pop ecx ; VA=0069A243
c3_at 0x9227, 1, pop ecx ; VA=0069A244
c3_at 0x9228, 3, mov dword fs:[eax], edx ; VA=0069A245
c3_at 0x922b, 5, push strict dword 0x69a25d ; VA=0069A248
c3_at 0x9230, 3, lea eax, [byte ebp + 0xc] ; VA=0069A24D
c3_at 0x9233, 5, call near 0x405400 ; VA=0069A250
c3_at 0x9238, 1, ret ; VA=0069A255
c3_at 0x9239, 5, jmp near 0x404d1c ; VA=0069A256
c3_at 0x923e, 2, jmp short 0x69a24d ; VA=0069A25B
c3_at 0x9240, 1, pop ebx ; VA=0069A25D
c3_at 0x9241, 1, pop ebp ; VA=0069A25E
c3_at 0x9242, 3, ret 8 ; VA=0069A25F
    D7_linker_align 2
c3_at 0x9247, 1, push ebp ; VA=0069A264
c3_at 0x9248, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A265
c3_at 0x924a, 1, push ebx ; VA=0069A267
c3_at 0x924b, 1, push esi ; VA=0069A268
c3_at 0x924c, 3, mov esi, dword [byte ebp + 8] ; VA=0069A269
c3_at 0x924f, 5, call near 0x705944 ; VA=0069A26C
c3_at 0x9254, 3, mov edx, dword [byte ebp + 0xc] ; VA=0069A271
c3_at 0x9257, 5, call near 0x706180 ; VA=0069A274
c3_at 0x925c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069A279
c3_at 0x925e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069A27B
c3_at 0x9260, 2, je short 0x69a28b ; VA=0069A27D
c3_at 0x9262, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0069A27F
c3_at 0x9264, 3, mov edx, dword [byte ebx + 0x64] ; VA=0069A281
c3_at 0x9267, 5, call near 0x405454 ; VA=0069A284
c3_at 0x926c, 2, jmp short 0x69a292 ; VA=0069A289
c3_at 0x926e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0069A28B
c3_at 0x9270, 5, call near 0x405400 ; VA=0069A28D
c3_at 0x9275, 1, pop esi ; VA=0069A292
c3_at 0x9276, 1, pop ebx ; VA=0069A293
c3_at 0x9277, 1, pop ebp ; VA=0069A294
c3_at 0x9278, 3, ret 8 ; VA=0069A295
c3_at 0x927b, 1, push ebp ; VA=0069A298
c3_at 0x927c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A299
c3_at 0x927e, 1, push ebx ; VA=0069A29B
c3_at 0x927f, 3, mov eax, dword [byte ebp + 0xc] ; VA=0069A29C
c3_at 0x9282, 5, call near 0x4058b0 ; VA=0069A29F
c3_at 0x9287, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069A2A4
c3_at 0x9289, 1, push ebp ; VA=0069A2A6
c3_at 0x928a, 5, push strict dword 0x69a2e6 ; VA=0069A2A7
c3_at 0x928f, 3, push dword fs:[eax] ; VA=0069A2AC
c3_at 0x9292, 3, mov dword fs:[eax], esp ; VA=0069A2AF
c3_at 0x9295, 5, call near 0x705944 ; VA=0069A2B2
c3_at 0x929a, 3, mov edx, dword [byte ebp + 8] ; VA=0069A2B7
c3_at 0x929d, 5, call near 0x706180 ; VA=0069A2BA
c3_at 0x92a2, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069A2BF
c3_at 0x92a4, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069A2C1
c3_at 0x92a6, 2, je short 0x69a2d0 ; VA=0069A2C3
c3_at 0x92a8, 3, lea eax, [byte ebx + 0x64] ; VA=0069A2C5
c3_at 0x92ab, 3, mov edx, dword [byte ebp + 0xc] ; VA=0069A2C8
c3_at 0x92ae, 5, call near 0x405454 ; VA=0069A2CB
c3_at 0x92b3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069A2D0
c3_at 0x92b5, 1, pop edx ; VA=0069A2D2
c3_at 0x92b6, 1, pop ecx ; VA=0069A2D3
c3_at 0x92b7, 1, pop ecx ; VA=0069A2D4
c3_at 0x92b8, 3, mov dword fs:[eax], edx ; VA=0069A2D5
c3_at 0x92bb, 5, push strict dword 0x69a2ed ; VA=0069A2D8
c3_at 0x92c0, 3, lea eax, [byte ebp + 0xc] ; VA=0069A2DD
c3_at 0x92c3, 5, call near 0x405400 ; VA=0069A2E0
c3_at 0x92c8, 1, ret ; VA=0069A2E5
c3_at 0x92c9, 5, jmp near 0x404d1c ; VA=0069A2E6
c3_at 0x92ce, 2, jmp short 0x69a2dd ; VA=0069A2EB
c3_at 0x92d0, 1, pop ebx ; VA=0069A2ED
c3_at 0x92d1, 1, pop ebp ; VA=0069A2EE
c3_at 0x92d2, 3, ret 8 ; VA=0069A2EF
    D7_linker_align 2
c3_at 0x92d7, 5, mov eax, dword [dword 0x8fc5ec] ; VA=0069A2F4
c3_at 0x92dc, 2, mov eax, dword [eax] ; VA=0069A2F9
c3_at 0x92de, 1, ret ; VA=0069A2FB
c3_at 0x92df, 1, push ebp ; VA=0069A2FC
c3_at 0x92e0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A2FD
c3_at 0x92e2, 1, push ebx ; VA=0069A2FF
c3_at 0x92e3, 1, push esi ; VA=0069A300
c3_at 0x92e4, 1, push edi ; VA=0069A301
c3_at 0x92e5, 3, mov edi, dword [byte ebp + 8] ; VA=0069A302
c3_at 0x92e8, 5, call near 0x705944 ; VA=0069A305
c3_at 0x92ed, 5, call near 0x705dbc ; VA=0069A30A
c3_at 0x92f2, 5, call near 0x78fff4 ; VA=0069A30F
c3_at 0x92f7, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069A314
c3_at 0x92f9, 1, dec ebx ; VA=0069A316
c3_at 0x92fa, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069A317
c3_at 0x92fc, 2, jl short 0x69a339 ; VA=0069A319
c3_at 0x92fe, 1, inc ebx ; VA=0069A31B
c3_at 0x92ff, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=0069A31C
c3_at 0x9301, 5, call near 0x705944 ; VA=0069A31E
c3_at 0x9306, 5, call near 0x705dbc ; VA=0069A323
c3_at 0x930b, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0069A328
c3_at 0x930d, 5, call near 0x78f8e4 ; VA=0069A32A
c3_at 0x9312, 3, mov eax, dword [byte eax + 0x18] ; VA=0069A32F
c3_at 0x9315, 3, mov dword [byte eax + 0x20], edi ; VA=0069A332
c3_at 0x9318, 1, inc esi ; VA=0069A335
c3_at 0x9319, 1, dec ebx ; VA=0069A336
c3_at 0x931a, 2, jne short 0x69a31e ; VA=0069A337
c3_at 0x931c, 5, mov eax, dword [dword 0x8fc5ec] ; VA=0069A339
c3_at 0x9321, 2, mov dword [eax], edi ; VA=0069A33E
c3_at 0x9323, 1, pop edi ; VA=0069A340
c3_at 0x9324, 1, pop esi ; VA=0069A341
c3_at 0x9325, 1, pop ebx ; VA=0069A342
c3_at 0x9326, 1, pop ebp ; VA=0069A343
c3_at 0x9327, 3, ret 4 ; VA=0069A344
    D7_linker_align 1
c3_at 0x932b, 1, push ebp ; VA=0069A348
c3_at 0x932c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A349
c3_at 0x932e, 5, call near 0x705944 ; VA=0069A34B
c3_at 0x9333, 3, mov edx, dword [byte ebp + 8] ; VA=0069A350
c3_at 0x9336, 5, call near 0x706180 ; VA=0069A353
c3_at 0x933b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069A358
c3_at 0x933d, 2, je short 0x69a364 ; VA=0069A35A
c3_at 0x933f, 3, mov eax, dword [byte eax + 0x18] ; VA=0069A35C
c3_at 0x9342, 3, mov eax, dword [byte eax + 0x20] ; VA=0069A35F
c3_at 0x9345, 2, jmp short 0x69a36b ; VA=0069A362
c3_at 0x9347, 5, mov eax, dword [dword 0x8fc5ec] ; VA=0069A364
c3_at 0x934c, 2, mov eax, dword [eax] ; VA=0069A369
c3_at 0x934e, 1, pop ebp ; VA=0069A36B
c3_at 0x934f, 3, ret 4 ; VA=0069A36C
    D7_linker_align 1
c3_at 0x9353, 1, push ebp ; VA=0069A370
c3_at 0x9354, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A371
c3_at 0x9356, 5, call near 0x705944 ; VA=0069A373
c3_at 0x935b, 3, mov edx, dword [byte ebp + 8] ; VA=0069A378
c3_at 0x935e, 5, call near 0x706180 ; VA=0069A37B
c3_at 0x9363, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069A380
c3_at 0x9365, 2, je short 0x69a38d ; VA=0069A382
c3_at 0x9367, 3, mov eax, dword [byte eax + 0x18] ; VA=0069A384
c3_at 0x936a, 3, mov edx, dword [byte ebp + 0xc] ; VA=0069A387
c3_at 0x936d, 3, mov dword [byte eax + 0x20], edx ; VA=0069A38A
c3_at 0x9370, 1, pop ebp ; VA=0069A38D
c3_at 0x9371, 3, ret 8 ; VA=0069A38E
    D7_linker_align 3
c3_at 0x9377, 1, push ebp ; VA=0069A394
c3_at 0x9378, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A395
c3_at 0x937a, 1, push ebx ; VA=0069A397
c3_at 0x937b, 5, call near 0x705944 ; VA=0069A398
c3_at 0x9380, 3, mov edx, dword [byte ebp + 8] ; VA=0069A39D
c3_at 0x9383, 5, call near 0x706180 ; VA=0069A3A0
c3_at 0x9388, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069A3A5
c3_at 0x938a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069A3A7
c3_at 0x938c, 2, je short 0x69a3b6 ; VA=0069A3A9
c3_at 0x938e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A3AB
c3_at 0x9390, 5, call near 0x78e460 ; VA=0069A3AD
c3_at 0x9395, 2, c3rr 0x84, al, al ; test al, al ; VA=0069A3B2
c3_at 0x9397, 2, jne short 0x69a3ba ; VA=0069A3B4
c3_at 0x9399, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069A3B6
c3_at 0x939b, 2, jmp short 0x69a3bc ; VA=0069A3B8
c3_at 0x939d, 2, mov al, strict byte 1 ; VA=0069A3BA
c3_at 0x939f, 1, pop ebx ; VA=0069A3BC
c3_at 0x93a0, 1, pop ebp ; VA=0069A3BD
c3_at 0x93a1, 3, ret 4 ; VA=0069A3BE
    D7_linker_align 3
c3_at 0x93a7, 1, push ebp ; VA=0069A3C4
c3_at 0x93a8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A3C5
c3_at 0x93aa, 5, call near 0x705944 ; VA=0069A3C7
c3_at 0x93af, 3, mov edx, dword [byte ebp + 8] ; VA=0069A3CC
c3_at 0x93b2, 5, call near 0x706180 ; VA=0069A3CF
c3_at 0x93b7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069A3D4
c3_at 0x93b9, 2, je short 0x69a3e0 ; VA=0069A3D6
c3_at 0x93bb, 3, mov dl, byte [byte ebp + 0xc] ; VA=0069A3D8
c3_at 0x93be, 5, call near 0x78e450 ; VA=0069A3DB
c3_at 0x93c3, 1, pop ebp ; VA=0069A3E0
c3_at 0x93c4, 3, ret 8 ; VA=0069A3E1
c3_at 0x93c7, 1, push ebp ; VA=0069A3E4
c3_at 0x93c8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A3E5
c3_at 0x93ca, 5, call near 0x705944 ; VA=0069A3E7
c3_at 0x93cf, 3, mov edx, dword [byte ebp + 8] ; VA=0069A3EC
c3_at 0x93d2, 5, call near 0x706180 ; VA=0069A3EF
c3_at 0x93d7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069A3F4
c3_at 0x93d9, 2, je short 0x69a3ff ; VA=0069A3F6
c3_at 0x93db, 5, call near 0x78e468 ; VA=0069A3F8
c3_at 0x93e0, 2, jmp short 0x69a401 ; VA=0069A3FD
c3_at 0x93e2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069A3FF
c3_at 0x93e4, 1, pop ebp ; VA=0069A401
c3_at 0x93e5, 3, ret 4 ; VA=0069A402
    D7_linker_align 3
c3_at 0x93eb, 1, push ebp ; VA=0069A408
c3_at 0x93ec, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A409
c3_at 0x93ee, 5, call near 0x705944 ; VA=0069A40B
c3_at 0x93f3, 3, mov edx, dword [byte ebp + 8] ; VA=0069A410
c3_at 0x93f6, 5, call near 0x706180 ; VA=0069A413
c3_at 0x93fb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069A418
c3_at 0x93fd, 2, je short 0x69a424 ; VA=0069A41A
c3_at 0x93ff, 3, mov edx, dword [byte ebp + 0xc] ; VA=0069A41C
c3_at 0x9402, 5, call near 0x78e458 ; VA=0069A41F
c3_at 0x9407, 1, pop ebp ; VA=0069A424
c3_at 0x9408, 3, ret 8 ; VA=0069A425
c3_at 0x940b, 1, push ebp ; VA=0069A428
c3_at 0x940c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A429
c3_at 0x940e, 5, call near 0x705944 ; VA=0069A42B
c3_at 0x9413, 3, mov edx, dword [byte ebp + 8] ; VA=0069A430
c3_at 0x9416, 5, call near 0x706180 ; VA=0069A433
c3_at 0x941b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069A438
c3_at 0x941d, 2, je short 0x69a446 ; VA=0069A43A
c3_at 0x941f, 3, mov eax, dword [byte eax + 0x18] ; VA=0069A43C
c3_at 0x9422, 5, call near 0x78def8 ; VA=0069A43F
c3_at 0x9427, 2, jmp short 0x69a448 ; VA=0069A444
c3_at 0x9429, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069A446
c3_at 0x942b, 1, pop ebp ; VA=0069A448
c3_at 0x942c, 3, ret 4 ; VA=0069A449
c3_at 0x942f, 1, push ebp ; VA=0069A44C
c3_at 0x9430, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A44D
c3_at 0x9432, 1, push ebx ; VA=0069A44F
c3_at 0x9433, 1, push esi ; VA=0069A450
c3_at 0x9434, 3, mov esi, dword [byte ebp + 0xc] ; VA=0069A451
c3_at 0x9437, 5, call near 0x705944 ; VA=0069A454
c3_at 0x943c, 3, mov edx, dword [byte ebp + 8] ; VA=0069A459
c3_at 0x943f, 5, call near 0x706180 ; VA=0069A45C
c3_at 0x9444, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069A461
c3_at 0x9446, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069A463
c3_at 0x9448, 2, je short 0x69a484 ; VA=0069A465
c3_at 0x944a, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0069A467
c3_at 0x944c, 3, mov eax, dword [byte ebx + 0x18] ; VA=0069A469
c3_at 0x944f, 5, call near 0x78ddfc ; VA=0069A46C
c3_at 0x9454, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069A471
c3_at 0x9456, 2, je short 0x69a484 ; VA=0069A473
c3_at 0x9458, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0069A475
c3_at 0x945a, 3, mov eax, dword [byte ebx + 0x18] ; VA=0069A477
c3_at 0x945d, 5, call near 0x78ddfc ; VA=0069A47A
c3_at 0x9462, 3, mov eax, dword [byte eax + 4] ; VA=0069A47F
c3_at 0x9465, 2, jmp short 0x69a486 ; VA=0069A482
c3_at 0x9467, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069A484
c3_at 0x9469, 1, pop esi ; VA=0069A486
c3_at 0x946a, 1, pop ebx ; VA=0069A487
c3_at 0x946b, 1, pop ebp ; VA=0069A488
c3_at 0x946c, 3, ret 8 ; VA=0069A489
c3_at 0x946f, 1, push ebp ; VA=0069A48C
c3_at 0x9470, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A48D
c3_at 0x9472, 1, push ebx ; VA=0069A48F
c3_at 0x9473, 1, push esi ; VA=0069A490
c3_at 0x9474, 3, mov esi, dword [byte ebp + 0xc] ; VA=0069A491
c3_at 0x9477, 5, call near 0x705944 ; VA=0069A494
c3_at 0x947c, 3, mov edx, dword [byte ebp + 8] ; VA=0069A499
c3_at 0x947f, 5, call near 0x706180 ; VA=0069A49C
c3_at 0x9484, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069A4A1
c3_at 0x9486, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069A4A3
c3_at 0x9488, 2, je short 0x69a4c6 ; VA=0069A4A5
c3_at 0x948a, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0069A4A7
c3_at 0x948c, 3, mov eax, dword [byte ebx + 0x18] ; VA=0069A4A9
c3_at 0x948f, 5, call near 0x78ddfc ; VA=0069A4AC
c3_at 0x9494, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069A4B1
c3_at 0x9496, 2, je short 0x69a4c6 ; VA=0069A4B3
c3_at 0x9498, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0069A4B5
c3_at 0x949a, 3, mov eax, dword [byte ebx + 0x18] ; VA=0069A4B7
c3_at 0x949d, 5, call near 0x78ddfc ; VA=0069A4BA
c3_at 0x94a2, 5, call near 0x78dbd4 ; VA=0069A4BF
c3_at 0x94a7, 2, jmp short 0x69a4c8 ; VA=0069A4C4
c3_at 0x94a9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069A4C6
c3_at 0x94ab, 1, pop esi ; VA=0069A4C8
c3_at 0x94ac, 1, pop ebx ; VA=0069A4C9
c3_at 0x94ad, 1, pop ebp ; VA=0069A4CA
c3_at 0x94ae, 3, ret 8 ; VA=0069A4CB
    D7_linker_align 2
c3_at 0x94b3, 1, push ebp ; VA=0069A4D0
c3_at 0x94b4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A4D1
c3_at 0x94b6, 5, call near 0x705944 ; VA=0069A4D3
c3_at 0x94bb, 3, mov edx, dword [byte ebp + 8] ; VA=0069A4D8
c3_at 0x94be, 5, call near 0x706180 ; VA=0069A4DB
c3_at 0x94c3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069A4E0
c3_at 0x94c5, 2, je short 0x69a4f1 ; VA=0069A4E2
c3_at 0x94c7, 3, mov edx, dword [byte ebp + 0xc] ; VA=0069A4E4
c3_at 0x94ca, 3, mov eax, dword [byte eax + 0x18] ; VA=0069A4E7
c3_at 0x94cd, 5, call near 0x78de6c ; VA=0069A4EA
c3_at 0x94d2, 2, jmp short 0x69a4f4 ; VA=0069A4EF
c3_at 0x94d4, 3, or eax, strict byte 0xffffffff ; VA=0069A4F1
c3_at 0x94d7, 1, pop ebp ; VA=0069A4F4
c3_at 0x94d8, 3, ret 8 ; VA=0069A4F5
c3_at 0x94db, 1, push ebp ; VA=0069A4F8
c3_at 0x94dc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A4F9
c3_at 0x94de, 5, call near 0x705944 ; VA=0069A4FB
c3_at 0x94e3, 3, mov edx, dword [byte ebp + 8] ; VA=0069A500
c3_at 0x94e6, 5, call near 0x706180 ; VA=0069A503
c3_at 0x94eb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069A508
c3_at 0x94ed, 2, je short 0x69a519 ; VA=0069A50A
c3_at 0x94ef, 3, mov edx, dword [byte ebp + 0xc] ; VA=0069A50C
c3_at 0x94f2, 3, mov eax, dword [byte eax + 0x18] ; VA=0069A50F
c3_at 0x94f5, 5, call near 0x78dd40 ; VA=0069A512
c3_at 0x94fa, 2, jmp short 0x69a51c ; VA=0069A517
c3_at 0x94fc, 3, or eax, strict byte 0xffffffff ; VA=0069A519
c3_at 0x94ff, 1, pop ebp ; VA=0069A51C
c3_at 0x9500, 3, ret 8 ; VA=0069A51D
c3_at 0x9503, 1, push ebp ; VA=0069A520
c3_at 0x9504, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A521
c3_at 0x9506, 1, push ebx ; VA=0069A523
c3_at 0x9507, 1, push esi ; VA=0069A524
c3_at 0x9508, 3, mov esi, dword [byte ebp + 0xc] ; VA=0069A525
c3_at 0x950b, 3, mov eax, dword [byte ebp + 0x10] ; VA=0069A528
c3_at 0x950e, 5, call near 0x4058b0 ; VA=0069A52B
c3_at 0x9513, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069A530
c3_at 0x9515, 1, push ebp ; VA=0069A532
c3_at 0x9516, 5, push strict dword 0x69a587 ; VA=0069A533
c3_at 0x951b, 3, push dword fs:[eax] ; VA=0069A538
c3_at 0x951e, 3, mov dword fs:[eax], esp ; VA=0069A53B
c3_at 0x9521, 5, call near 0x705944 ; VA=0069A53E
c3_at 0x9526, 3, mov edx, dword [byte ebp + 8] ; VA=0069A543
c3_at 0x9529, 5, call near 0x706180 ; VA=0069A546
c3_at 0x952e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069A54B
c3_at 0x9530, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069A54D
c3_at 0x9532, 2, je short 0x69a571 ; VA=0069A54F
c3_at 0x9534, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0069A551
c3_at 0x9536, 3, mov eax, dword [byte ebx + 0x18] ; VA=0069A553
c3_at 0x9539, 5, call near 0x78ddfc ; VA=0069A556
c3_at 0x953e, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069A55B
c3_at 0x9540, 2, je short 0x69a571 ; VA=0069A55D
c3_at 0x9542, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0069A55F
c3_at 0x9544, 3, mov eax, dword [byte ebx + 0x18] ; VA=0069A561
c3_at 0x9547, 5, call near 0x78ddfc ; VA=0069A564
c3_at 0x954c, 3, mov edx, dword [byte ebp + 0x10] ; VA=0069A569
c3_at 0x954f, 5, call near 0x78d890 ; VA=0069A56C
c3_at 0x9554, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069A571
c3_at 0x9556, 1, pop edx ; VA=0069A573
c3_at 0x9557, 1, pop ecx ; VA=0069A574
c3_at 0x9558, 1, pop ecx ; VA=0069A575
c3_at 0x9559, 3, mov dword fs:[eax], edx ; VA=0069A576
c3_at 0x955c, 5, push strict dword 0x69a58e ; VA=0069A579
c3_at 0x9561, 3, lea eax, [byte ebp + 0x10] ; VA=0069A57E
c3_at 0x9564, 5, call near 0x405400 ; VA=0069A581
c3_at 0x9569, 1, ret ; VA=0069A586
c3_at 0x956a, 5, jmp near 0x404d1c ; VA=0069A587
c3_at 0x956f, 2, jmp short 0x69a57e ; VA=0069A58C
c3_at 0x9571, 1, pop esi ; VA=0069A58E
c3_at 0x9572, 1, pop ebx ; VA=0069A58F
c3_at 0x9573, 1, pop ebp ; VA=0069A590
c3_at 0x9574, 3, ret 0xc ; VA=0069A591
c3_at 0x9577, 1, push ebp ; VA=0069A594
c3_at 0x9578, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A595
c3_at 0x957a, 1, push ebx ; VA=0069A597
c3_at 0x957b, 1, push esi ; VA=0069A598
c3_at 0x957c, 1, push edi ; VA=0069A599
c3_at 0x957d, 3, mov edi, dword [byte ebp + 8] ; VA=0069A59A
c3_at 0x9580, 3, mov esi, dword [byte ebp + 0x10] ; VA=0069A59D
c3_at 0x9583, 5, call near 0x705944 ; VA=0069A5A0
c3_at 0x9588, 3, mov edx, dword [byte ebp + 0xc] ; VA=0069A5A5
c3_at 0x958b, 5, call near 0x706180 ; VA=0069A5A8
c3_at 0x9590, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069A5AD
c3_at 0x9592, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069A5AF
c3_at 0x9594, 2, je short 0x69a5d4 ; VA=0069A5B1
c3_at 0x9596, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0069A5B3
c3_at 0x9598, 3, mov eax, dword [byte ebx + 0x18] ; VA=0069A5B5
c3_at 0x959b, 5, call near 0x78ddfc ; VA=0069A5B8
c3_at 0x95a0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069A5BD
c3_at 0x95a2, 2, je short 0x69a5d4 ; VA=0069A5BF
c3_at 0x95a4, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0069A5C1
c3_at 0x95a6, 3, mov eax, dword [byte ebx + 0x18] ; VA=0069A5C3
c3_at 0x95a9, 5, call near 0x78ddfc ; VA=0069A5C6
c3_at 0x95ae, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=0069A5CB
c3_at 0x95b0, 5, call near 0x78d868 ; VA=0069A5CD
c3_at 0x95b5, 2, jmp short 0x69a5db ; VA=0069A5D2
c3_at 0x95b7, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=0069A5D4
c3_at 0x95b9, 5, call near 0x405400 ; VA=0069A5D6
c3_at 0x95be, 1, pop edi ; VA=0069A5DB
c3_at 0x95bf, 1, pop esi ; VA=0069A5DC
c3_at 0x95c0, 1, pop ebx ; VA=0069A5DD
c3_at 0x95c1, 1, pop ebp ; VA=0069A5DE
c3_at 0x95c2, 3, ret 0xc ; VA=0069A5DF
    D7_linker_align 2
c3_at 0x95c7, 1, push ebp ; VA=0069A5E4
c3_at 0x95c8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A5E5
c3_at 0x95ca, 1, push ebx ; VA=0069A5E7
c3_at 0x95cb, 1, push esi ; VA=0069A5E8
c3_at 0x95cc, 3, mov esi, dword [byte ebp + 0xc] ; VA=0069A5E9
c3_at 0x95cf, 5, call near 0x705944 ; VA=0069A5EC
c3_at 0x95d4, 3, mov edx, dword [byte ebp + 8] ; VA=0069A5F1
c3_at 0x95d7, 5, call near 0x706180 ; VA=0069A5F4
c3_at 0x95dc, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069A5F9
c3_at 0x95de, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0069A5FB
c3_at 0x95e0, 2, je short 0x69a621 ; VA=0069A5FD
c3_at 0x95e2, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0069A5FF
c3_at 0x95e4, 3, mov eax, dword [byte ebx + 0x18] ; VA=0069A601
c3_at 0x95e7, 5, call near 0x78ddfc ; VA=0069A604
c3_at 0x95ec, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0069A609
c3_at 0x95ee, 2, je short 0x69a621 ; VA=0069A60B
c3_at 0x95f0, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0069A60D
c3_at 0x95f2, 3, mov eax, dword [byte ebx + 0x18] ; VA=0069A60F
c3_at 0x95f5, 5, call near 0x78ddfc ; VA=0069A612
c3_at 0x95fa, 3, mov edx, dword [byte ebp + 0x10] ; VA=0069A617
c3_at 0x95fd, 5, call near 0x78d830 ; VA=0069A61A
c3_at 0x9602, 2, jmp short 0x69a623 ; VA=0069A61F
c3_at 0x9604, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0069A621
c3_at 0x9606, 1, pop esi ; VA=0069A623
c3_at 0x9607, 1, pop ebx ; VA=0069A624
c3_at 0x9608, 1, pop ebp ; VA=0069A625
c3_at 0x9609, 3, ret 0xc ; VA=0069A626
    D7_linker_align 3
c3_at 0x960f, 5, call near 0x705944 ; VA=0069A62C
c3_at 0x9614, 5, call near 0x705dbc ; VA=0069A631
c3_at 0x9619, 5, call near 0x78fac8 ; VA=0069A636
c3_at 0x961e, 1, ret ; VA=0069A63B
c3_at 0x961f, 1, push ebp ; VA=0069A63C
c3_at 0x9620, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A63D
c3_at 0x9622, 5, call near 0x705944 ; VA=0069A63F
c3_at 0x9627, 5, call near 0x705dbc ; VA=0069A644
c3_at 0x962c, 3, mov dl, byte [byte ebp + 8] ; VA=0069A649
c3_at 0x962f, 5, call near 0x78fab8 ; VA=0069A64C
c3_at 0x9634, 1, pop ebp ; VA=0069A651
c3_at 0x9635, 3, ret 4 ; VA=0069A652
    D7_linker_align 3
c3_at 0x963b, 5, call near 0x705944 ; VA=0069A658
c3_at 0x9640, 5, call near 0x705dbc ; VA=0069A65D
c3_at 0x9645, 5, call near 0x78fad4 ; VA=0069A662
c3_at 0x964a, 3, and eax, strict byte 0x7f ; VA=0069A667
c3_at 0x964d, 1, ret ; VA=0069A66A
    D7_linker_align 1
c3_at 0x964f, 1, push ebp ; VA=0069A66C
c3_at 0x9650, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A66D
c3_at 0x9652, 5, call near 0x705944 ; VA=0069A66F
c3_at 0x9657, 5, call near 0x705dbc ; VA=0069A674
c3_at 0x965c, 3, mov dl, byte [byte ebp + 8] ; VA=0069A679
c3_at 0x965f, 5, call near 0x78faec ; VA=0069A67C
c3_at 0x9664, 1, pop ebp ; VA=0069A681
c3_at 0x9665, 3, ret 4 ; VA=0069A682
    D7_linker_align 3
c3_at 0x966b, 1, push ecx ; VA=0069A688
c3_at 0x966c, 5, call near 0x705944 ; VA=0069A689
c3_at 0x9671, 5, call near 0x705dbc ; VA=0069A68E
c3_at 0x9676, 6, fld qword [dword eax + 0x90] ; VA=0069A693
c3_at 0x967c, 3, fstp dword [esp] ; VA=0069A699
c3_at 0x967f, 1, wait ; VA=0069A69C
c3_at 0x9680, 3, fld dword [esp] ; VA=0069A69D
c3_at 0x9683, 1, pop edx ; VA=0069A6A0
c3_at 0x9684, 1, ret ; VA=0069A6A1
    D7_linker_align 2
c3_at 0x9687, 1, push ebp ; VA=0069A6A4
c3_at 0x9688, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0069A6A5
c3_at 0x968a, 5, call near 0x705944 ; VA=0069A6A7
c3_at 0x968f, 5, call near 0x705dbc ; VA=0069A6AC
c3_at 0x9694, 3, mov dl, byte [byte ebp + 8] ; VA=0069A6B1
c3_at 0x9697, 6, mov byte [dword eax + 0xac], dl ; VA=0069A6B4
c3_at 0x969d, 1, pop ebp ; VA=0069A6BA
c3_at 0x969e, 3, ret 4 ; VA=0069A6BB
    D7_linker_align 2
c3_at 0x96a3, 5, call near 0x705944 ; VA=0069A6C0
c3_at 0x96a8, 5, call near 0x705dbc ; VA=0069A6C5
c3_at 0x96ad, 6, mov al, byte [dword eax + 0xac] ; VA=0069A6CA
c3_at 0x96b3, 1, ret ; VA=0069A6D0
    D7_linker_align 3
opaque 0x96b7, 0x299ad4, 0x2e
    D7_linker_align 2
opaque 0x96e7, 0x299b04, 0x8
c3_at 0x96ef, 1, push ebx ; VA=0069A70C
c3_at 0x96f0, 1, push esi ; VA=0069A70D
c3_at 0x96f1, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0069A70E
c3_at 0x96f3, 5, mov ecx, strict dword 0x6a903c ; VA=0069A710
c3_at 0x96f8, 5, mov edx, strict dword 0x69d18c ; VA=0069A715
c3_at 0x96fd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A71A
c3_at 0x96ff, 2, mov esi, dword [eax] ; VA=0069A71C
c3_at 0x9701, 3, call dword [byte esi + 0x30] ; VA=0069A71E
c3_at 0x9704, 5, mov ecx, strict dword 0x6a9060 ; VA=0069A721
c3_at 0x9709, 5, mov edx, strict dword 0x69d1b4 ; VA=0069A726
c3_at 0x970e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A72B
c3_at 0x9710, 2, mov esi, dword [eax] ; VA=0069A72D
c3_at 0x9712, 3, call dword [byte esi + 0x30] ; VA=0069A72F
c3_at 0x9715, 5, mov ecx, strict dword 0x6a9088 ; VA=0069A732
c3_at 0x971a, 5, mov edx, strict dword 0x69d1e0 ; VA=0069A737
c3_at 0x971f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A73C
c3_at 0x9721, 2, mov esi, dword [eax] ; VA=0069A73E
c3_at 0x9723, 3, call dword [byte esi + 0x30] ; VA=0069A740
c3_at 0x9726, 5, mov ecx, strict dword 0x6a90ac ; VA=0069A743
c3_at 0x972b, 5, mov edx, strict dword 0x69d208 ; VA=0069A748
c3_at 0x9730, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A74D
c3_at 0x9732, 2, mov esi, dword [eax] ; VA=0069A74F
c3_at 0x9734, 3, call dword [byte esi + 0x30] ; VA=0069A751
c3_at 0x9737, 5, mov ecx, strict dword 0x6a90d4 ; VA=0069A754
c3_at 0x973c, 5, mov edx, strict dword 0x69d234 ; VA=0069A759
c3_at 0x9741, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A75E
c3_at 0x9743, 2, mov esi, dword [eax] ; VA=0069A760
c3_at 0x9745, 3, call dword [byte esi + 0x30] ; VA=0069A762
c3_at 0x9748, 5, mov ecx, strict dword 0x6a90f8 ; VA=0069A765
c3_at 0x974d, 5, mov edx, strict dword 0x69d258 ; VA=0069A76A
c3_at 0x9752, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A76F
c3_at 0x9754, 2, mov esi, dword [eax] ; VA=0069A771
c3_at 0x9756, 3, call dword [byte esi + 0x30] ; VA=0069A773
c3_at 0x9759, 5, mov ecx, strict dword 0x6a9120 ; VA=0069A776
c3_at 0x975e, 5, mov edx, strict dword 0x69d280 ; VA=0069A77B
c3_at 0x9763, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A780
c3_at 0x9765, 2, mov esi, dword [eax] ; VA=0069A782
c3_at 0x9767, 3, call dword [byte esi + 0x30] ; VA=0069A784
c3_at 0x976a, 5, mov ecx, strict dword 0x6a9144 ; VA=0069A787
c3_at 0x976f, 5, mov edx, strict dword 0x69d2a8 ; VA=0069A78C
c3_at 0x9774, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A791
c3_at 0x9776, 2, mov esi, dword [eax] ; VA=0069A793
c3_at 0x9778, 3, call dword [byte esi + 0x30] ; VA=0069A795
c3_at 0x977b, 5, mov ecx, strict dword 0x6a916c ; VA=0069A798
c3_at 0x9780, 5, mov edx, strict dword 0x69d2d4 ; VA=0069A79D
c3_at 0x9785, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A7A2
c3_at 0x9787, 2, mov esi, dword [eax] ; VA=0069A7A4
c3_at 0x9789, 3, call dword [byte esi + 0x30] ; VA=0069A7A6
c3_at 0x978c, 5, mov ecx, strict dword 0x6a9190 ; VA=0069A7A9
c3_at 0x9791, 5, mov edx, strict dword 0x69d2fc ; VA=0069A7AE
c3_at 0x9796, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A7B3
c3_at 0x9798, 2, mov esi, dword [eax] ; VA=0069A7B5
c3_at 0x979a, 3, call dword [byte esi + 0x30] ; VA=0069A7B7
c3_at 0x979d, 5, mov ecx, strict dword 0x6a91b8 ; VA=0069A7BA
c3_at 0x97a2, 5, mov edx, strict dword 0x69d32c ; VA=0069A7BF
c3_at 0x97a7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A7C4
c3_at 0x97a9, 2, mov esi, dword [eax] ; VA=0069A7C6
c3_at 0x97ab, 3, call dword [byte esi + 0x30] ; VA=0069A7C8
c3_at 0x97ae, 5, mov ecx, strict dword 0x6a91dc ; VA=0069A7CB
c3_at 0x97b3, 5, mov edx, strict dword 0x69d354 ; VA=0069A7D0
c3_at 0x97b8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A7D5
c3_at 0x97ba, 2, mov esi, dword [eax] ; VA=0069A7D7
c3_at 0x97bc, 3, call dword [byte esi + 0x30] ; VA=0069A7D9
c3_at 0x97bf, 5, mov ecx, strict dword 0x6a9204 ; VA=0069A7DC
c3_at 0x97c4, 5, mov edx, strict dword 0x69d384 ; VA=0069A7E1
c3_at 0x97c9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A7E6
c3_at 0x97cb, 2, mov esi, dword [eax] ; VA=0069A7E8
c3_at 0x97cd, 3, call dword [byte esi + 0x30] ; VA=0069A7EA
c3_at 0x97d0, 5, mov ecx, strict dword 0x6a9228 ; VA=0069A7ED
c3_at 0x97d5, 5, mov edx, strict dword 0x69d3b8 ; VA=0069A7F2
c3_at 0x97da, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A7F7
c3_at 0x97dc, 2, mov esi, dword [eax] ; VA=0069A7F9
c3_at 0x97de, 3, call dword [byte esi + 0x30] ; VA=0069A7FB
c3_at 0x97e1, 5, mov ecx, strict dword 0x6a9248 ; VA=0069A7FE
c3_at 0x97e6, 5, mov edx, strict dword 0x69d3e4 ; VA=0069A803
c3_at 0x97eb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A808
c3_at 0x97ed, 2, mov esi, dword [eax] ; VA=0069A80A
c3_at 0x97ef, 3, call dword [byte esi + 0x30] ; VA=0069A80C
c3_at 0x97f2, 5, mov ecx, strict dword 0x6a9268 ; VA=0069A80F
c3_at 0x97f7, 5, mov edx, strict dword 0x69d410 ; VA=0069A814
c3_at 0x97fc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A819
c3_at 0x97fe, 2, mov esi, dword [eax] ; VA=0069A81B
c3_at 0x9800, 3, call dword [byte esi + 0x30] ; VA=0069A81D
c3_at 0x9803, 5, mov ecx, strict dword 0x6a9288 ; VA=0069A820
c3_at 0x9808, 5, mov edx, strict dword 0x69d448 ; VA=0069A825
c3_at 0x980d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A82A
c3_at 0x980f, 2, mov esi, dword [eax] ; VA=0069A82C
c3_at 0x9811, 3, call dword [byte esi + 0x30] ; VA=0069A82E
c3_at 0x9814, 5, mov ecx, strict dword 0x6a92b0 ; VA=0069A831
c3_at 0x9819, 5, mov edx, strict dword 0x69d480 ; VA=0069A836
c3_at 0x981e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A83B
c3_at 0x9820, 2, mov esi, dword [eax] ; VA=0069A83D
c3_at 0x9822, 3, call dword [byte esi + 0x30] ; VA=0069A83F
c3_at 0x9825, 5, mov ecx, strict dword 0x6a92ec ; VA=0069A842
c3_at 0x982a, 5, mov edx, strict dword 0x69d4b0 ; VA=0069A847
c3_at 0x982f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A84C
c3_at 0x9831, 2, mov esi, dword [eax] ; VA=0069A84E
c3_at 0x9833, 3, call dword [byte esi + 0x30] ; VA=0069A850
c3_at 0x9836, 5, mov ecx, strict dword 0x6a9744 ; VA=0069A853
c3_at 0x983b, 5, mov edx, strict dword 0x69d4ec ; VA=0069A858
c3_at 0x9840, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A85D
c3_at 0x9842, 2, mov esi, dword [eax] ; VA=0069A85F
c3_at 0x9844, 3, call dword [byte esi + 0x30] ; VA=0069A861
c3_at 0x9847, 5, mov ecx, strict dword 0x6a9d60 ; VA=0069A864
c3_at 0x984c, 5, mov edx, strict dword 0x69d53c ; VA=0069A869
c3_at 0x9851, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A86E
c3_at 0x9853, 2, mov esi, dword [eax] ; VA=0069A870
c3_at 0x9855, 3, call dword [byte esi + 0x30] ; VA=0069A872
c3_at 0x9858, 5, mov ecx, strict dword 0x6a9d84 ; VA=0069A875
c3_at 0x985d, 5, mov edx, strict dword 0x69d56c ; VA=0069A87A
c3_at 0x9862, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A87F
c3_at 0x9864, 2, mov esi, dword [eax] ; VA=0069A881
c3_at 0x9866, 3, call dword [byte esi + 0x30] ; VA=0069A883
c3_at 0x9869, 5, mov ecx, strict dword 0x6a9dd4 ; VA=0069A886
c3_at 0x986e, 5, mov edx, strict dword 0x69d5b0 ; VA=0069A88B
c3_at 0x9873, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A890
c3_at 0x9875, 2, mov esi, dword [eax] ; VA=0069A892
c3_at 0x9877, 3, call dword [byte esi + 0x30] ; VA=0069A894
c3_at 0x987a, 5, mov ecx, strict dword 0x6a9e10 ; VA=0069A897
c3_at 0x987f, 5, mov edx, strict dword 0x69d5f4 ; VA=0069A89C
c3_at 0x9884, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A8A1
c3_at 0x9886, 2, mov esi, dword [eax] ; VA=0069A8A3
c3_at 0x9888, 3, call dword [byte esi + 0x30] ; VA=0069A8A5
c3_at 0x988b, 5, mov ecx, strict dword 0x6a9e48 ; VA=0069A8A8
c3_at 0x9890, 5, mov edx, strict dword 0x69d640 ; VA=0069A8AD
c3_at 0x9895, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A8B2
c3_at 0x9897, 2, mov esi, dword [eax] ; VA=0069A8B4
c3_at 0x9899, 3, call dword [byte esi + 0x30] ; VA=0069A8B6
c3_at 0x989c, 5, mov ecx, strict dword 0x6a9e84 ; VA=0069A8B9
c3_at 0x98a1, 5, mov edx, strict dword 0x69d690 ; VA=0069A8BE
c3_at 0x98a6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A8C3
c3_at 0x98a8, 2, mov esi, dword [eax] ; VA=0069A8C5
c3_at 0x98aa, 3, call dword [byte esi + 0x30] ; VA=0069A8C7
c3_at 0x98ad, 5, mov ecx, strict dword 0x6a9ee4 ; VA=0069A8CA
c3_at 0x98b2, 5, mov edx, strict dword 0x69d6ec ; VA=0069A8CF
c3_at 0x98b7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A8D4
c3_at 0x98b9, 2, mov esi, dword [eax] ; VA=0069A8D6
c3_at 0x98bb, 3, call dword [byte esi + 0x30] ; VA=0069A8D8
c3_at 0x98be, 5, mov ecx, strict dword 0x6a9f44 ; VA=0069A8DB
c3_at 0x98c3, 5, mov edx, strict dword 0x69d748 ; VA=0069A8E0
c3_at 0x98c8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A8E5
c3_at 0x98ca, 2, mov esi, dword [eax] ; VA=0069A8E7
c3_at 0x98cc, 3, call dword [byte esi + 0x30] ; VA=0069A8E9
c3_at 0x98cf, 5, mov ecx, strict dword 0x6a9f90 ; VA=0069A8EC
c3_at 0x98d4, 5, mov edx, strict dword 0x69d790 ; VA=0069A8F1
c3_at 0x98d9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A8F6
c3_at 0x98db, 2, mov esi, dword [eax] ; VA=0069A8F8
c3_at 0x98dd, 3, call dword [byte esi + 0x30] ; VA=0069A8FA
c3_at 0x98e0, 5, mov ecx, strict dword 0x6a9fc8 ; VA=0069A8FD
c3_at 0x98e5, 5, mov edx, strict dword 0x69d7d0 ; VA=0069A902
c3_at 0x98ea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A907
c3_at 0x98ec, 2, mov esi, dword [eax] ; VA=0069A909
c3_at 0x98ee, 3, call dword [byte esi + 0x30] ; VA=0069A90B
c3_at 0x98f1, 5, mov ecx, strict dword 0x6aa014 ; VA=0069A90E
c3_at 0x98f6, 5, mov edx, strict dword 0x69d88c ; VA=0069A913
c3_at 0x98fb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A918
c3_at 0x98fd, 2, mov esi, dword [eax] ; VA=0069A91A
c3_at 0x98ff, 3, call dword [byte esi + 0x30] ; VA=0069A91C
c3_at 0x9902, 5, mov ecx, strict dword 0x6aa050 ; VA=0069A91F
c3_at 0x9907, 5, mov edx, strict dword 0x69d8d4 ; VA=0069A924
c3_at 0x990c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A929
c3_at 0x990e, 2, mov esi, dword [eax] ; VA=0069A92B
c3_at 0x9910, 3, call dword [byte esi + 0x30] ; VA=0069A92D
c3_at 0x9913, 5, mov ecx, strict dword 0x6aa0b0 ; VA=0069A930
c3_at 0x9918, 5, mov edx, strict dword 0x69d93c ; VA=0069A935
c3_at 0x991d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A93A
c3_at 0x991f, 2, mov esi, dword [eax] ; VA=0069A93C
c3_at 0x9921, 3, call dword [byte esi + 0x30] ; VA=0069A93E
c3_at 0x9924, 5, mov ecx, strict dword 0x6aa110 ; VA=0069A941
c3_at 0x9929, 5, mov edx, strict dword 0x69d9a0 ; VA=0069A946
c3_at 0x992e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A94B
c3_at 0x9930, 2, mov esi, dword [eax] ; VA=0069A94D
c3_at 0x9932, 3, call dword [byte esi + 0x30] ; VA=0069A94F
c3_at 0x9935, 5, mov ecx, strict dword 0x6aa15c ; VA=0069A952
c3_at 0x993a, 5, mov edx, strict dword 0x69da04 ; VA=0069A957
c3_at 0x993f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A95C
c3_at 0x9941, 2, mov esi, dword [eax] ; VA=0069A95E
c3_at 0x9943, 3, call dword [byte esi + 0x30] ; VA=0069A960
c3_at 0x9946, 5, mov ecx, strict dword 0x6aa19c ; VA=0069A963
c3_at 0x994b, 5, mov edx, strict dword 0x69da68 ; VA=0069A968
c3_at 0x9950, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A96D
c3_at 0x9952, 2, mov esi, dword [eax] ; VA=0069A96F
c3_at 0x9954, 3, call dword [byte esi + 0x30] ; VA=0069A971
c3_at 0x9957, 5, mov ecx, strict dword 0x6aa1e0 ; VA=0069A974
c3_at 0x995c, 5, mov edx, strict dword 0x69dae4 ; VA=0069A979
c3_at 0x9961, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A97E
c3_at 0x9963, 2, mov esi, dword [eax] ; VA=0069A980
c3_at 0x9965, 3, call dword [byte esi + 0x30] ; VA=0069A982
c3_at 0x9968, 5, mov ecx, strict dword 0x6aa224 ; VA=0069A985
c3_at 0x996d, 5, mov edx, strict dword 0x69db5c ; VA=0069A98A
c3_at 0x9972, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A98F
c3_at 0x9974, 2, mov esi, dword [eax] ; VA=0069A991
c3_at 0x9976, 3, call dword [byte esi + 0x30] ; VA=0069A993
c3_at 0x9979, 5, mov ecx, strict dword 0x6aa264 ; VA=0069A996
c3_at 0x997e, 5, mov edx, strict dword 0x69dbbc ; VA=0069A99B
c3_at 0x9983, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A9A0
c3_at 0x9985, 2, mov esi, dword [eax] ; VA=0069A9A2
c3_at 0x9987, 3, call dword [byte esi + 0x30] ; VA=0069A9A4
c3_at 0x998a, 5, mov ecx, strict dword 0x6aa2a8 ; VA=0069A9A7
c3_at 0x998f, 5, mov edx, strict dword 0x69dc38 ; VA=0069A9AC
c3_at 0x9994, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A9B1
c3_at 0x9996, 2, mov esi, dword [eax] ; VA=0069A9B3
c3_at 0x9998, 3, call dword [byte esi + 0x30] ; VA=0069A9B5
c3_at 0x999b, 5, mov ecx, strict dword 0x6aa2ec ; VA=0069A9B8
c3_at 0x99a0, 5, mov edx, strict dword 0x69dcb0 ; VA=0069A9BD
c3_at 0x99a5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A9C2
c3_at 0x99a7, 2, mov esi, dword [eax] ; VA=0069A9C4
c3_at 0x99a9, 3, call dword [byte esi + 0x30] ; VA=0069A9C6
c3_at 0x99ac, 5, mov ecx, strict dword 0x6aa33c ; VA=0069A9C9
c3_at 0x99b1, 5, mov edx, strict dword 0x69dcf8 ; VA=0069A9CE
c3_at 0x99b6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A9D3
c3_at 0x99b8, 2, mov esi, dword [eax] ; VA=0069A9D5
c3_at 0x99ba, 3, call dword [byte esi + 0x30] ; VA=0069A9D7
c3_at 0x99bd, 5, mov ecx, strict dword 0x6aa3ac ; VA=0069A9DA
c3_at 0x99c2, 5, mov edx, strict dword 0x69dd54 ; VA=0069A9DF
c3_at 0x99c7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A9E4
c3_at 0x99c9, 2, mov esi, dword [eax] ; VA=0069A9E6
c3_at 0x99cb, 3, call dword [byte esi + 0x30] ; VA=0069A9E8
c3_at 0x99ce, 5, mov ecx, strict dword 0x6aa3cc ; VA=0069A9EB
c3_at 0x99d3, 5, mov edx, strict dword 0x69dd80 ; VA=0069A9F0
c3_at 0x99d8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069A9F5
c3_at 0x99da, 2, mov esi, dword [eax] ; VA=0069A9F7
c3_at 0x99dc, 3, call dword [byte esi + 0x30] ; VA=0069A9F9
c3_at 0x99df, 5, mov ecx, strict dword 0x6aa3ec ; VA=0069A9FC
c3_at 0x99e4, 5, mov edx, strict dword 0x69ddb0 ; VA=0069AA01
c3_at 0x99e9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AA06
c3_at 0x99eb, 2, mov esi, dword [eax] ; VA=0069AA08
c3_at 0x99ed, 3, call dword [byte esi + 0x30] ; VA=0069AA0A
c3_at 0x99f0, 5, mov ecx, strict dword 0x6aa420 ; VA=0069AA0D
c3_at 0x99f5, 5, mov edx, strict dword 0x69dddc ; VA=0069AA12
c3_at 0x99fa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AA17
c3_at 0x99fc, 2, mov esi, dword [eax] ; VA=0069AA19
c3_at 0x99fe, 3, call dword [byte esi + 0x30] ; VA=0069AA1B
c3_at 0x9a01, 5, mov ecx, strict dword 0x6aa43c ; VA=0069AA1E
c3_at 0x9a06, 5, mov edx, strict dword 0x69de0c ; VA=0069AA23
c3_at 0x9a0b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AA28
c3_at 0x9a0d, 2, mov esi, dword [eax] ; VA=0069AA2A
c3_at 0x9a0f, 3, call dword [byte esi + 0x30] ; VA=0069AA2C
c3_at 0x9a12, 5, mov ecx, strict dword 0x6aa528 ; VA=0069AA2F
c3_at 0x9a17, 5, mov edx, strict dword 0x69de44 ; VA=0069AA34
c3_at 0x9a1c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AA39
c3_at 0x9a1e, 2, mov esi, dword [eax] ; VA=0069AA3B
c3_at 0x9a20, 3, call dword [byte esi + 0x30] ; VA=0069AA3D
c3_at 0x9a23, 5, mov ecx, strict dword 0x6aa5cc ; VA=0069AA40
c3_at 0x9a28, 5, mov edx, strict dword 0x69de80 ; VA=0069AA45
c3_at 0x9a2d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AA4A
c3_at 0x9a2f, 2, mov esi, dword [eax] ; VA=0069AA4C
c3_at 0x9a31, 3, call dword [byte esi + 0x30] ; VA=0069AA4E
c3_at 0x9a34, 5, mov ecx, strict dword 0x6aa600 ; VA=0069AA51
c3_at 0x9a39, 5, mov edx, strict dword 0x69ded0 ; VA=0069AA56
c3_at 0x9a3e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AA5B
c3_at 0x9a40, 2, mov esi, dword [eax] ; VA=0069AA5D
c3_at 0x9a42, 3, call dword [byte esi + 0x30] ; VA=0069AA5F
c3_at 0x9a45, 5, mov ecx, strict dword 0x6aa624 ; VA=0069AA62
c3_at 0x9a4a, 5, mov edx, strict dword 0x69df00 ; VA=0069AA67
c3_at 0x9a4f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AA6C
c3_at 0x9a51, 2, mov esi, dword [eax] ; VA=0069AA6E
c3_at 0x9a53, 3, call dword [byte esi + 0x30] ; VA=0069AA70
c3_at 0x9a56, 5, mov ecx, strict dword 0x6aa660 ; VA=0069AA73
c3_at 0x9a5b, 5, mov edx, strict dword 0x69df40 ; VA=0069AA78
c3_at 0x9a60, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AA7D
c3_at 0x9a62, 2, mov esi, dword [eax] ; VA=0069AA7F
c3_at 0x9a64, 3, call dword [byte esi + 0x30] ; VA=0069AA81
c3_at 0x9a67, 5, mov ecx, strict dword 0x6aa68c ; VA=0069AA84
c3_at 0x9a6c, 5, mov edx, strict dword 0x69df90 ; VA=0069AA89
c3_at 0x9a71, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AA8E
c3_at 0x9a73, 2, mov esi, dword [eax] ; VA=0069AA90
c3_at 0x9a75, 3, call dword [byte esi + 0x30] ; VA=0069AA92
c3_at 0x9a78, 5, mov ecx, strict dword 0x6aa6cc ; VA=0069AA95
c3_at 0x9a7d, 5, mov edx, strict dword 0x69dff0 ; VA=0069AA9A
c3_at 0x9a82, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AA9F
c3_at 0x9a84, 2, mov esi, dword [eax] ; VA=0069AAA1
c3_at 0x9a86, 3, call dword [byte esi + 0x30] ; VA=0069AAA3
c3_at 0x9a89, 5, mov ecx, strict dword 0x6aa7bc ; VA=0069AAA6
c3_at 0x9a8e, 5, mov edx, strict dword 0x69e050 ; VA=0069AAAB
c3_at 0x9a93, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AAB0
c3_at 0x9a95, 2, mov esi, dword [eax] ; VA=0069AAB2
c3_at 0x9a97, 3, call dword [byte esi + 0x30] ; VA=0069AAB4
c3_at 0x9a9a, 5, mov ecx, strict dword 0x6aa814 ; VA=0069AAB7
c3_at 0x9a9f, 5, mov edx, strict dword 0x69e0b4 ; VA=0069AABC
c3_at 0x9aa4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AAC1
c3_at 0x9aa6, 2, mov esi, dword [eax] ; VA=0069AAC3
c3_at 0x9aa8, 3, call dword [byte esi + 0x30] ; VA=0069AAC5
c3_at 0x9aab, 5, mov ecx, strict dword 0x6aa844 ; VA=0069AAC8
c3_at 0x9ab0, 5, mov edx, strict dword 0x69e11c ; VA=0069AACD
c3_at 0x9ab5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AAD2
c3_at 0x9ab7, 2, mov esi, dword [eax] ; VA=0069AAD4
c3_at 0x9ab9, 3, call dword [byte esi + 0x30] ; VA=0069AAD6
c3_at 0x9abc, 5, mov ecx, strict dword 0x6aa8b4 ; VA=0069AAD9
c3_at 0x9ac1, 5, mov edx, strict dword 0x69e190 ; VA=0069AADE
c3_at 0x9ac6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AAE3
c3_at 0x9ac8, 2, mov esi, dword [eax] ; VA=0069AAE5
c3_at 0x9aca, 3, call dword [byte esi + 0x30] ; VA=0069AAE7
c3_at 0x9acd, 5, mov ecx, strict dword 0x6aa914 ; VA=0069AAEA
c3_at 0x9ad2, 5, mov edx, strict dword 0x69e208 ; VA=0069AAEF
c3_at 0x9ad7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AAF4
c3_at 0x9ad9, 2, mov esi, dword [eax] ; VA=0069AAF6
c3_at 0x9adb, 3, call dword [byte esi + 0x30] ; VA=0069AAF8
c3_at 0x9ade, 5, mov ecx, strict dword 0x6aa994 ; VA=0069AAFB
c3_at 0x9ae3, 5, mov edx, strict dword 0x69e288 ; VA=0069AB00
c3_at 0x9ae8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AB05
c3_at 0x9aea, 2, mov esi, dword [eax] ; VA=0069AB07
c3_at 0x9aec, 3, call dword [byte esi + 0x30] ; VA=0069AB09
c3_at 0x9aef, 5, mov ecx, strict dword 0x6aaa48 ; VA=0069AB0C
c3_at 0x9af4, 5, mov edx, strict dword 0x69e31c ; VA=0069AB11
c3_at 0x9af9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AB16
c3_at 0x9afb, 2, mov esi, dword [eax] ; VA=0069AB18
c3_at 0x9afd, 3, call dword [byte esi + 0x30] ; VA=0069AB1A
c3_at 0x9b00, 5, mov ecx, strict dword 0x6aaaa8 ; VA=0069AB1D
c3_at 0x9b05, 5, mov edx, strict dword 0x69e388 ; VA=0069AB22
c3_at 0x9b0a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AB27
c3_at 0x9b0c, 2, mov esi, dword [eax] ; VA=0069AB29
c3_at 0x9b0e, 3, call dword [byte esi + 0x30] ; VA=0069AB2B
c3_at 0x9b11, 5, mov ecx, strict dword 0x6aaaec ; VA=0069AB2E
c3_at 0x9b16, 5, mov edx, strict dword 0x69e3cc ; VA=0069AB33
c3_at 0x9b1b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AB38
c3_at 0x9b1d, 2, mov esi, dword [eax] ; VA=0069AB3A
c3_at 0x9b1f, 3, call dword [byte esi + 0x30] ; VA=0069AB3C
c3_at 0x9b22, 5, mov ecx, strict dword 0x6aab30 ; VA=0069AB3F
c3_at 0x9b27, 5, mov edx, strict dword 0x69e418 ; VA=0069AB44
c3_at 0x9b2c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AB49
c3_at 0x9b2e, 2, mov esi, dword [eax] ; VA=0069AB4B
c3_at 0x9b30, 3, call dword [byte esi + 0x30] ; VA=0069AB4D
c3_at 0x9b33, 5, mov ecx, strict dword 0x6aabd4 ; VA=0069AB50
c3_at 0x9b38, 5, mov edx, strict dword 0x69e450 ; VA=0069AB55
c3_at 0x9b3d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AB5A
c3_at 0x9b3f, 2, mov esi, dword [eax] ; VA=0069AB5C
c3_at 0x9b41, 3, call dword [byte esi + 0x30] ; VA=0069AB5E
c3_at 0x9b44, 5, mov ecx, strict dword 0x6aad2c ; VA=0069AB61
c3_at 0x9b49, 5, mov edx, strict dword 0x69e4b4 ; VA=0069AB66
c3_at 0x9b4e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AB6B
c3_at 0x9b50, 2, mov esi, dword [eax] ; VA=0069AB6D
c3_at 0x9b52, 3, call dword [byte esi + 0x30] ; VA=0069AB6F
c3_at 0x9b55, 5, mov ecx, strict dword 0x6aad74 ; VA=0069AB72
c3_at 0x9b5a, 5, mov edx, strict dword 0x69e4e0 ; VA=0069AB77
c3_at 0x9b5f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AB7C
c3_at 0x9b61, 2, mov esi, dword [eax] ; VA=0069AB7E
c3_at 0x9b63, 3, call dword [byte esi + 0x30] ; VA=0069AB80
c3_at 0x9b66, 5, mov ecx, strict dword 0x6aada4 ; VA=0069AB83
c3_at 0x9b6b, 5, mov edx, strict dword 0x69e528 ; VA=0069AB88
c3_at 0x9b70, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AB8D
c3_at 0x9b72, 2, mov esi, dword [eax] ; VA=0069AB8F
c3_at 0x9b74, 3, call dword [byte esi + 0x30] ; VA=0069AB91
c3_at 0x9b77, 5, mov ecx, strict dword 0x6aadb0 ; VA=0069AB94
c3_at 0x9b7c, 5, mov edx, strict dword 0x69e560 ; VA=0069AB99
c3_at 0x9b81, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AB9E
c3_at 0x9b83, 2, mov esi, dword [eax] ; VA=0069ABA0
c3_at 0x9b85, 3, call dword [byte esi + 0x30] ; VA=0069ABA2
c3_at 0x9b88, 5, mov ecx, strict dword 0x6aadd4 ; VA=0069ABA5
c3_at 0x9b8d, 5, mov edx, strict dword 0x69e594 ; VA=0069ABAA
c3_at 0x9b92, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069ABAF
c3_at 0x9b94, 2, mov esi, dword [eax] ; VA=0069ABB1
c3_at 0x9b96, 3, call dword [byte esi + 0x30] ; VA=0069ABB3
c3_at 0x9b99, 5, mov ecx, strict dword 0x6aaed8 ; VA=0069ABB6
c3_at 0x9b9e, 5, mov edx, strict dword 0x69e5dc ; VA=0069ABBB
c3_at 0x9ba3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069ABC0
c3_at 0x9ba5, 2, mov esi, dword [eax] ; VA=0069ABC2
c3_at 0x9ba7, 3, call dword [byte esi + 0x30] ; VA=0069ABC4
c3_at 0x9baa, 5, mov ecx, strict dword 0x6aaf80 ; VA=0069ABC7
c3_at 0x9baf, 5, mov edx, strict dword 0x69e674 ; VA=0069ABCC
c3_at 0x9bb4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069ABD1
c3_at 0x9bb6, 2, mov esi, dword [eax] ; VA=0069ABD3
c3_at 0x9bb8, 3, call dword [byte esi + 0x30] ; VA=0069ABD5
c3_at 0x9bbb, 5, mov ecx, strict dword 0x6aafac ; VA=0069ABD8
c3_at 0x9bc0, 5, mov edx, strict dword 0x69e6a4 ; VA=0069ABDD
c3_at 0x9bc5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069ABE2
c3_at 0x9bc7, 2, mov esi, dword [eax] ; VA=0069ABE4
c3_at 0x9bc9, 3, call dword [byte esi + 0x30] ; VA=0069ABE6
c3_at 0x9bcc, 5, mov ecx, strict dword 0x6aaff8 ; VA=0069ABE9
c3_at 0x9bd1, 5, mov edx, strict dword 0x69e6f0 ; VA=0069ABEE
c3_at 0x9bd6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069ABF3
c3_at 0x9bd8, 2, mov esi, dword [eax] ; VA=0069ABF5
c3_at 0x9bda, 3, call dword [byte esi + 0x30] ; VA=0069ABF7
c3_at 0x9bdd, 5, mov ecx, strict dword 0x6ab010 ; VA=0069ABFA
c3_at 0x9be2, 5, mov edx, strict dword 0x69e724 ; VA=0069ABFF
c3_at 0x9be7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AC04
c3_at 0x9be9, 2, mov esi, dword [eax] ; VA=0069AC06
c3_at 0x9beb, 3, call dword [byte esi + 0x30] ; VA=0069AC08
c3_at 0x9bee, 5, mov ecx, strict dword 0x6ab030 ; VA=0069AC0B
c3_at 0x9bf3, 5, mov edx, strict dword 0x69e75c ; VA=0069AC10
c3_at 0x9bf8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AC15
c3_at 0x9bfa, 2, mov esi, dword [eax] ; VA=0069AC17
c3_at 0x9bfc, 3, call dword [byte esi + 0x30] ; VA=0069AC19
c3_at 0x9bff, 5, mov ecx, strict dword 0x6ab050 ; VA=0069AC1C
c3_at 0x9c04, 5, mov edx, strict dword 0x69e790 ; VA=0069AC21
c3_at 0x9c09, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AC26
c3_at 0x9c0b, 2, mov esi, dword [eax] ; VA=0069AC28
c3_at 0x9c0d, 3, call dword [byte esi + 0x30] ; VA=0069AC2A
c3_at 0x9c10, 5, mov ecx, strict dword 0x6ab070 ; VA=0069AC2D
c3_at 0x9c15, 5, mov edx, strict dword 0x69e7c8 ; VA=0069AC32
c3_at 0x9c1a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AC37
c3_at 0x9c1c, 2, mov esi, dword [eax] ; VA=0069AC39
c3_at 0x9c1e, 3, call dword [byte esi + 0x30] ; VA=0069AC3B
c3_at 0x9c21, 5, mov ecx, strict dword 0x6ab090 ; VA=0069AC3E
c3_at 0x9c26, 5, mov edx, strict dword 0x69e800 ; VA=0069AC43
c3_at 0x9c2b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AC48
c3_at 0x9c2d, 2, mov esi, dword [eax] ; VA=0069AC4A
c3_at 0x9c2f, 3, call dword [byte esi + 0x30] ; VA=0069AC4C
c3_at 0x9c32, 5, mov ecx, strict dword 0x6ab0b0 ; VA=0069AC4F
c3_at 0x9c37, 5, mov edx, strict dword 0x69e83c ; VA=0069AC54
c3_at 0x9c3c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AC59
c3_at 0x9c3e, 2, mov esi, dword [eax] ; VA=0069AC5B
c3_at 0x9c40, 3, call dword [byte esi + 0x30] ; VA=0069AC5D
c3_at 0x9c43, 5, mov ecx, strict dword 0x6ab0c8 ; VA=0069AC60
c3_at 0x9c48, 5, mov edx, strict dword 0x69e870 ; VA=0069AC65
c3_at 0x9c4d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AC6A
c3_at 0x9c4f, 2, mov esi, dword [eax] ; VA=0069AC6C
c3_at 0x9c51, 3, call dword [byte esi + 0x30] ; VA=0069AC6E
c3_at 0x9c54, 5, mov ecx, strict dword 0x6ab0e8 ; VA=0069AC71
c3_at 0x9c59, 5, mov edx, strict dword 0x69e8ac ; VA=0069AC76
c3_at 0x9c5e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AC7B
c3_at 0x9c60, 2, mov esi, dword [eax] ; VA=0069AC7D
c3_at 0x9c62, 3, call dword [byte esi + 0x30] ; VA=0069AC7F
c3_at 0x9c65, 5, mov ecx, strict dword 0x6ab12c ; VA=0069AC82
c3_at 0x9c6a, 5, mov edx, strict dword 0x69e90c ; VA=0069AC87
c3_at 0x9c6f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AC8C
c3_at 0x9c71, 2, mov esi, dword [eax] ; VA=0069AC8E
c3_at 0x9c73, 3, call dword [byte esi + 0x30] ; VA=0069AC90
c3_at 0x9c76, 5, mov ecx, strict dword 0x6ab184 ; VA=0069AC93
c3_at 0x9c7b, 5, mov edx, strict dword 0x69e954 ; VA=0069AC98
c3_at 0x9c80, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AC9D
c3_at 0x9c82, 2, mov esi, dword [eax] ; VA=0069AC9F
c3_at 0x9c84, 3, call dword [byte esi + 0x30] ; VA=0069ACA1
c3_at 0x9c87, 5, mov ecx, strict dword 0x6ab1e0 ; VA=0069ACA4
c3_at 0x9c8c, 5, mov edx, strict dword 0x69e9b0 ; VA=0069ACA9
c3_at 0x9c91, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069ACAE
c3_at 0x9c93, 2, mov esi, dword [eax] ; VA=0069ACB0
c3_at 0x9c95, 3, call dword [byte esi + 0x30] ; VA=0069ACB2
c3_at 0x9c98, 5, mov ecx, strict dword 0x6ab210 ; VA=0069ACB5
c3_at 0x9c9d, 5, mov edx, strict dword 0x69e9ec ; VA=0069ACBA
c3_at 0x9ca2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069ACBF
c3_at 0x9ca4, 2, mov esi, dword [eax] ; VA=0069ACC1
c3_at 0x9ca6, 3, call dword [byte esi + 0x30] ; VA=0069ACC3
c3_at 0x9ca9, 5, mov ecx, strict dword 0x6ab248 ; VA=0069ACC6
c3_at 0x9cae, 5, mov edx, strict dword 0x69ea30 ; VA=0069ACCB
c3_at 0x9cb3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069ACD0
c3_at 0x9cb5, 2, mov esi, dword [eax] ; VA=0069ACD2
c3_at 0x9cb7, 3, call dword [byte esi + 0x30] ; VA=0069ACD4
c3_at 0x9cba, 5, mov ecx, strict dword 0x6ab2a0 ; VA=0069ACD7
c3_at 0x9cbf, 5, mov edx, strict dword 0x69ea6c ; VA=0069ACDC
c3_at 0x9cc4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069ACE1
c3_at 0x9cc6, 2, mov esi, dword [eax] ; VA=0069ACE3
c3_at 0x9cc8, 3, call dword [byte esi + 0x30] ; VA=0069ACE5
c3_at 0x9ccb, 5, mov ecx, strict dword 0x6ab320 ; VA=0069ACE8
c3_at 0x9cd0, 5, mov edx, strict dword 0x69eab0 ; VA=0069ACED
c3_at 0x9cd5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069ACF2
c3_at 0x9cd7, 2, mov esi, dword [eax] ; VA=0069ACF4
c3_at 0x9cd9, 3, call dword [byte esi + 0x30] ; VA=0069ACF6
c3_at 0x9cdc, 5, mov ecx, strict dword 0x6ab3fc ; VA=0069ACF9
c3_at 0x9ce1, 5, mov edx, strict dword 0x69eb0c ; VA=0069ACFE
c3_at 0x9ce6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AD03
c3_at 0x9ce8, 2, mov esi, dword [eax] ; VA=0069AD05
c3_at 0x9cea, 3, call dword [byte esi + 0x30] ; VA=0069AD07
c3_at 0x9ced, 5, mov ecx, strict dword 0x6ab5e4 ; VA=0069AD0A
c3_at 0x9cf2, 5, mov edx, strict dword 0x69eb6c ; VA=0069AD0F
c3_at 0x9cf7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AD14
c3_at 0x9cf9, 2, mov esi, dword [eax] ; VA=0069AD16
c3_at 0x9cfb, 3, call dword [byte esi + 0x30] ; VA=0069AD18
c3_at 0x9cfe, 5, mov ecx, strict dword 0x6ab5fc ; VA=0069AD1B
c3_at 0x9d03, 5, mov edx, strict dword 0x69eba0 ; VA=0069AD20
c3_at 0x9d08, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AD25
c3_at 0x9d0a, 2, mov esi, dword [eax] ; VA=0069AD27
c3_at 0x9d0c, 3, call dword [byte esi + 0x30] ; VA=0069AD29
c3_at 0x9d0f, 5, mov ecx, strict dword 0x6ab650 ; VA=0069AD2C
c3_at 0x9d14, 5, mov edx, strict dword 0x69ebe8 ; VA=0069AD31
c3_at 0x9d19, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AD36
c3_at 0x9d1b, 2, mov esi, dword [eax] ; VA=0069AD38
c3_at 0x9d1d, 3, call dword [byte esi + 0x30] ; VA=0069AD3A
c3_at 0x9d20, 5, mov ecx, strict dword 0x6ab69c ; VA=0069AD3D
c3_at 0x9d25, 5, mov edx, strict dword 0x69ec3c ; VA=0069AD42
c3_at 0x9d2a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AD47
c3_at 0x9d2c, 2, mov esi, dword [eax] ; VA=0069AD49
c3_at 0x9d2e, 3, call dword [byte esi + 0x30] ; VA=0069AD4B
c3_at 0x9d31, 5, mov ecx, strict dword 0x6ab734 ; VA=0069AD4E
c3_at 0x9d36, 5, mov edx, strict dword 0x69ec90 ; VA=0069AD53
c3_at 0x9d3b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AD58
c3_at 0x9d3d, 2, mov esi, dword [eax] ; VA=0069AD5A
c3_at 0x9d3f, 3, call dword [byte esi + 0x30] ; VA=0069AD5C
c3_at 0x9d42, 5, mov ecx, strict dword 0x6ab7b0 ; VA=0069AD5F
c3_at 0x9d47, 5, mov edx, strict dword 0x69ecdc ; VA=0069AD64
c3_at 0x9d4c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AD69
c3_at 0x9d4e, 2, mov esi, dword [eax] ; VA=0069AD6B
c3_at 0x9d50, 3, call dword [byte esi + 0x30] ; VA=0069AD6D
c3_at 0x9d53, 5, mov ecx, strict dword 0x6ab4cc ; VA=0069AD70
c3_at 0x9d58, 5, mov edx, strict dword 0x69ed14 ; VA=0069AD75
c3_at 0x9d5d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AD7A
c3_at 0x9d5f, 2, mov esi, dword [eax] ; VA=0069AD7C
c3_at 0x9d61, 3, call dword [byte esi + 0x30] ; VA=0069AD7E
c3_at 0x9d64, 5, mov ecx, strict dword 0x6ab4e0 ; VA=0069AD81
c3_at 0x9d69, 5, mov edx, strict dword 0x69ed48 ; VA=0069AD86
c3_at 0x9d6e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AD8B
c3_at 0x9d70, 2, mov esi, dword [eax] ; VA=0069AD8D
c3_at 0x9d72, 3, call dword [byte esi + 0x30] ; VA=0069AD8F
c3_at 0x9d75, 5, mov ecx, strict dword 0x6ab4fc ; VA=0069AD92
c3_at 0x9d7a, 5, mov edx, strict dword 0x69ed80 ; VA=0069AD97
c3_at 0x9d7f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AD9C
c3_at 0x9d81, 2, mov esi, dword [eax] ; VA=0069AD9E
c3_at 0x9d83, 3, call dword [byte esi + 0x30] ; VA=0069ADA0
c3_at 0x9d86, 5, mov ecx, strict dword 0x6ab540 ; VA=0069ADA3
c3_at 0x9d8b, 5, mov edx, strict dword 0x69edcc ; VA=0069ADA8
c3_at 0x9d90, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069ADAD
c3_at 0x9d92, 2, mov esi, dword [eax] ; VA=0069ADAF
c3_at 0x9d94, 3, call dword [byte esi + 0x30] ; VA=0069ADB1
c3_at 0x9d97, 5, mov ecx, strict dword 0x6ab584 ; VA=0069ADB4
c3_at 0x9d9c, 5, mov edx, strict dword 0x69ee10 ; VA=0069ADB9
c3_at 0x9da1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069ADBE
c3_at 0x9da3, 2, mov esi, dword [eax] ; VA=0069ADC0
c3_at 0x9da5, 3, call dword [byte esi + 0x30] ; VA=0069ADC2
c3_at 0x9da8, 5, mov ecx, strict dword 0x6ab5a0 ; VA=0069ADC5
c3_at 0x9dad, 5, mov edx, strict dword 0x69ee4c ; VA=0069ADCA
c3_at 0x9db2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069ADCF
c3_at 0x9db4, 2, mov esi, dword [eax] ; VA=0069ADD1
c3_at 0x9db6, 3, call dword [byte esi + 0x30] ; VA=0069ADD3
c3_at 0x9db9, 5, mov ecx, strict dword 0x6ab7c8 ; VA=0069ADD6
c3_at 0x9dbe, 5, mov edx, strict dword 0x69ee98 ; VA=0069ADDB
c3_at 0x9dc3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069ADE0
c3_at 0x9dc5, 2, mov esi, dword [eax] ; VA=0069ADE2
c3_at 0x9dc7, 3, call dword [byte esi + 0x30] ; VA=0069ADE4
c3_at 0x9dca, 5, mov ecx, strict dword 0x6ab810 ; VA=0069ADE7
c3_at 0x9dcf, 5, mov edx, strict dword 0x69eee8 ; VA=0069ADEC
c3_at 0x9dd4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069ADF1
c3_at 0x9dd6, 2, mov esi, dword [eax] ; VA=0069ADF3
c3_at 0x9dd8, 3, call dword [byte esi + 0x30] ; VA=0069ADF5
c3_at 0x9ddb, 5, mov ecx, strict dword 0x6ab83c ; VA=0069ADF8
c3_at 0x9de0, 5, mov edx, strict dword 0x69ef20 ; VA=0069ADFD
c3_at 0x9de5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AE02
c3_at 0x9de7, 2, mov esi, dword [eax] ; VA=0069AE04
c3_at 0x9de9, 3, call dword [byte esi + 0x30] ; VA=0069AE06
c3_at 0x9dec, 5, mov ecx, strict dword 0x6aba18 ; VA=0069AE09
c3_at 0x9df1, 5, mov edx, strict dword 0x69f018 ; VA=0069AE0E
c3_at 0x9df6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AE13
c3_at 0x9df8, 2, mov esi, dword [eax] ; VA=0069AE15
c3_at 0x9dfa, 3, call dword [byte esi + 0x30] ; VA=0069AE17
c3_at 0x9dfd, 5, mov ecx, strict dword 0x6abbe8 ; VA=0069AE1A
c3_at 0x9e02, 5, mov edx, strict dword 0x69f120 ; VA=0069AE1F
c3_at 0x9e07, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AE24
c3_at 0x9e09, 2, mov esi, dword [eax] ; VA=0069AE26
c3_at 0x9e0b, 3, call dword [byte esi + 0x30] ; VA=0069AE28
c3_at 0x9e0e, 5, mov ecx, strict dword 0x6abdbc ; VA=0069AE2B
c3_at 0x9e13, 5, mov edx, strict dword 0x69f228 ; VA=0069AE30
c3_at 0x9e18, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AE35
c3_at 0x9e1a, 2, mov esi, dword [eax] ; VA=0069AE37
c3_at 0x9e1c, 3, call dword [byte esi + 0x30] ; VA=0069AE39
c3_at 0x9e1f, 5, mov ecx, strict dword 0x6abfb0 ; VA=0069AE3C
c3_at 0x9e24, 5, mov edx, strict dword 0x69f32c ; VA=0069AE41
c3_at 0x9e29, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AE46
c3_at 0x9e2b, 2, mov esi, dword [eax] ; VA=0069AE48
c3_at 0x9e2d, 3, call dword [byte esi + 0x30] ; VA=0069AE4A
c3_at 0x9e30, 5, mov ecx, strict dword 0x6ac234 ; VA=0069AE4D
c3_at 0x9e35, 5, mov edx, strict dword 0x69f420 ; VA=0069AE52
c3_at 0x9e3a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AE57
c3_at 0x9e3c, 2, mov esi, dword [eax] ; VA=0069AE59
c3_at 0x9e3e, 3, call dword [byte esi + 0x30] ; VA=0069AE5B
c3_at 0x9e41, 5, mov ecx, strict dword 0x6ac244 ; VA=0069AE5E
c3_at 0x9e46, 5, mov edx, strict dword 0x69f448 ; VA=0069AE63
c3_at 0x9e4b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AE68
c3_at 0x9e4d, 2, mov esi, dword [eax] ; VA=0069AE6A
c3_at 0x9e4f, 3, call dword [byte esi + 0x30] ; VA=0069AE6C
c3_at 0x9e52, 5, mov ecx, strict dword 0x6ac264 ; VA=0069AE6F
c3_at 0x9e57, 5, mov edx, strict dword 0x69f49c ; VA=0069AE74
c3_at 0x9e5c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AE79
c3_at 0x9e5e, 2, mov esi, dword [eax] ; VA=0069AE7B
c3_at 0x9e60, 3, call dword [byte esi + 0x30] ; VA=0069AE7D
c3_at 0x9e63, 5, mov ecx, strict dword 0x6ac28c ; VA=0069AE80
c3_at 0x9e68, 5, mov edx, strict dword 0x69f4f8 ; VA=0069AE85
c3_at 0x9e6d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AE8A
c3_at 0x9e6f, 2, mov esi, dword [eax] ; VA=0069AE8C
c3_at 0x9e71, 3, call dword [byte esi + 0x30] ; VA=0069AE8E
c3_at 0x9e74, 5, mov ecx, strict dword 0x6ac2b4 ; VA=0069AE91
c3_at 0x9e79, 5, mov edx, strict dword 0x69f548 ; VA=0069AE96
c3_at 0x9e7e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AE9B
c3_at 0x9e80, 2, mov esi, dword [eax] ; VA=0069AE9D
c3_at 0x9e82, 3, call dword [byte esi + 0x30] ; VA=0069AE9F
c3_at 0x9e85, 5, mov ecx, strict dword 0x6ac2e0 ; VA=0069AEA2
c3_at 0x9e8a, 5, mov edx, strict dword 0x69f5a8 ; VA=0069AEA7
c3_at 0x9e8f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AEAC
c3_at 0x9e91, 2, mov esi, dword [eax] ; VA=0069AEAE
c3_at 0x9e93, 3, call dword [byte esi + 0x30] ; VA=0069AEB0
c3_at 0x9e96, 5, mov ecx, strict dword 0x6ac310 ; VA=0069AEB3
c3_at 0x9e9b, 5, mov edx, strict dword 0x69f5fc ; VA=0069AEB8
c3_at 0x9ea0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AEBD
c3_at 0x9ea2, 2, mov esi, dword [eax] ; VA=0069AEBF
c3_at 0x9ea4, 3, call dword [byte esi + 0x30] ; VA=0069AEC1
c3_at 0x9ea7, 5, mov ecx, strict dword 0x6ac320 ; VA=0069AEC4
c3_at 0x9eac, 5, mov edx, strict dword 0x69f61c ; VA=0069AEC9
c3_at 0x9eb1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AECE
c3_at 0x9eb3, 2, mov esi, dword [eax] ; VA=0069AED0
c3_at 0x9eb5, 3, call dword [byte esi + 0x30] ; VA=0069AED2
c3_at 0x9eb8, 5, mov ecx, strict dword 0x6ac360 ; VA=0069AED5
c3_at 0x9ebd, 5, mov edx, strict dword 0x69f66c ; VA=0069AEDA
c3_at 0x9ec2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AEDF
c3_at 0x9ec4, 2, mov esi, dword [eax] ; VA=0069AEE1
c3_at 0x9ec6, 3, call dword [byte esi + 0x30] ; VA=0069AEE3
c3_at 0x9ec9, 5, mov ecx, strict dword 0x6ac378 ; VA=0069AEE6
c3_at 0x9ece, 5, mov edx, strict dword 0x69f694 ; VA=0069AEEB
c3_at 0x9ed3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AEF0
c3_at 0x9ed5, 2, mov esi, dword [eax] ; VA=0069AEF2
c3_at 0x9ed7, 3, call dword [byte esi + 0x30] ; VA=0069AEF4
c3_at 0x9eda, 5, mov ecx, strict dword 0x6ac3a4 ; VA=0069AEF7
c3_at 0x9edf, 5, mov edx, strict dword 0x69f6d4 ; VA=0069AEFC
c3_at 0x9ee4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AF01
c3_at 0x9ee6, 2, mov esi, dword [eax] ; VA=0069AF03
c3_at 0x9ee8, 3, call dword [byte esi + 0x30] ; VA=0069AF05
c3_at 0x9eeb, 5, mov ecx, strict dword 0x6ac400 ; VA=0069AF08
c3_at 0x9ef0, 5, mov edx, strict dword 0x69f708 ; VA=0069AF0D
c3_at 0x9ef5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AF12
c3_at 0x9ef7, 2, mov esi, dword [eax] ; VA=0069AF14
c3_at 0x9ef9, 3, call dword [byte esi + 0x30] ; VA=0069AF16
c3_at 0x9efc, 5, mov ecx, strict dword 0x6ac424 ; VA=0069AF19
c3_at 0x9f01, 5, mov edx, strict dword 0x69f738 ; VA=0069AF1E
c3_at 0x9f06, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AF23
c3_at 0x9f08, 2, mov esi, dword [eax] ; VA=0069AF25
c3_at 0x9f0a, 3, call dword [byte esi + 0x30] ; VA=0069AF27
c3_at 0x9f0d, 5, mov ecx, strict dword 0x6ac44c ; VA=0069AF2A
c3_at 0x9f12, 5, mov edx, strict dword 0x69f770 ; VA=0069AF2F
c3_at 0x9f17, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AF34
c3_at 0x9f19, 2, mov esi, dword [eax] ; VA=0069AF36
c3_at 0x9f1b, 3, call dword [byte esi + 0x30] ; VA=0069AF38
c3_at 0x9f1e, 5, mov ecx, strict dword 0x6ac468 ; VA=0069AF3B
c3_at 0x9f23, 5, mov edx, strict dword 0x69f7a0 ; VA=0069AF40
c3_at 0x9f28, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AF45
c3_at 0x9f2a, 2, mov esi, dword [eax] ; VA=0069AF47
c3_at 0x9f2c, 3, call dword [byte esi + 0x30] ; VA=0069AF49
c3_at 0x9f2f, 5, mov ecx, strict dword 0x6ac4a8 ; VA=0069AF4C
c3_at 0x9f34, 5, mov edx, strict dword 0x69f7d4 ; VA=0069AF51
c3_at 0x9f39, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AF56
c3_at 0x9f3b, 2, mov esi, dword [eax] ; VA=0069AF58
c3_at 0x9f3d, 3, call dword [byte esi + 0x30] ; VA=0069AF5A
c3_at 0x9f40, 5, mov ecx, strict dword 0x6ac4cc ; VA=0069AF5D
c3_at 0x9f45, 5, mov edx, strict dword 0x69f808 ; VA=0069AF62
c3_at 0x9f4a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AF67
c3_at 0x9f4c, 2, mov esi, dword [eax] ; VA=0069AF69
c3_at 0x9f4e, 3, call dword [byte esi + 0x30] ; VA=0069AF6B
c3_at 0x9f51, 5, mov ecx, strict dword 0x6ac4f0 ; VA=0069AF6E
c3_at 0x9f56, 5, mov edx, strict dword 0x69f840 ; VA=0069AF73
c3_at 0x9f5b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AF78
c3_at 0x9f5d, 2, mov esi, dword [eax] ; VA=0069AF7A
c3_at 0x9f5f, 3, call dword [byte esi + 0x30] ; VA=0069AF7C
c3_at 0x9f62, 5, mov ecx, strict dword 0x6ac514 ; VA=0069AF7F
c3_at 0x9f67, 5, mov edx, strict dword 0x69f874 ; VA=0069AF84
c3_at 0x9f6c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AF89
c3_at 0x9f6e, 2, mov esi, dword [eax] ; VA=0069AF8B
c3_at 0x9f70, 3, call dword [byte esi + 0x30] ; VA=0069AF8D
c3_at 0x9f73, 5, mov ecx, strict dword 0x6ac538 ; VA=0069AF90
c3_at 0x9f78, 5, mov edx, strict dword 0x69f8a8 ; VA=0069AF95
c3_at 0x9f7d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AF9A
c3_at 0x9f7f, 2, mov esi, dword [eax] ; VA=0069AF9C
c3_at 0x9f81, 3, call dword [byte esi + 0x30] ; VA=0069AF9E
c3_at 0x9f84, 5, mov ecx, strict dword 0x6ac55c ; VA=0069AFA1
c3_at 0x9f89, 5, mov edx, strict dword 0x69f8dc ; VA=0069AFA6
c3_at 0x9f8e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AFAB
c3_at 0x9f90, 2, mov esi, dword [eax] ; VA=0069AFAD
c3_at 0x9f92, 3, call dword [byte esi + 0x30] ; VA=0069AFAF
c3_at 0x9f95, 5, mov ecx, strict dword 0x6ac580 ; VA=0069AFB2
c3_at 0x9f9a, 5, mov edx, strict dword 0x69f914 ; VA=0069AFB7
c3_at 0x9f9f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AFBC
c3_at 0x9fa1, 2, mov esi, dword [eax] ; VA=0069AFBE
c3_at 0x9fa3, 3, call dword [byte esi + 0x30] ; VA=0069AFC0
c3_at 0x9fa6, 5, mov ecx, strict dword 0x6ac5c4 ; VA=0069AFC3
c3_at 0x9fab, 5, mov edx, strict dword 0x69f958 ; VA=0069AFC8
c3_at 0x9fb0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AFCD
c3_at 0x9fb2, 2, mov esi, dword [eax] ; VA=0069AFCF
c3_at 0x9fb4, 3, call dword [byte esi + 0x30] ; VA=0069AFD1
c3_at 0x9fb7, 5, mov ecx, strict dword 0x6ac604 ; VA=0069AFD4
c3_at 0x9fbc, 5, mov edx, strict dword 0x69f998 ; VA=0069AFD9
c3_at 0x9fc1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AFDE
c3_at 0x9fc3, 2, mov esi, dword [eax] ; VA=0069AFE0
c3_at 0x9fc5, 3, call dword [byte esi + 0x30] ; VA=0069AFE2
c3_at 0x9fc8, 5, mov ecx, strict dword 0x6ac638 ; VA=0069AFE5
c3_at 0x9fcd, 5, mov edx, strict dword 0x69f9cc ; VA=0069AFEA
c3_at 0x9fd2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069AFEF
c3_at 0x9fd4, 2, mov esi, dword [eax] ; VA=0069AFF1
c3_at 0x9fd6, 3, call dword [byte esi + 0x30] ; VA=0069AFF3
c3_at 0x9fd9, 5, mov ecx, strict dword 0x6ac65c ; VA=0069AFF6
c3_at 0x9fde, 5, mov edx, strict dword 0x69f9fc ; VA=0069AFFB
c3_at 0x9fe3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B000
c3_at 0x9fe5, 2, mov esi, dword [eax] ; VA=0069B002
c3_at 0x9fe7, 3, call dword [byte esi + 0x30] ; VA=0069B004
c3_at 0x9fea, 5, mov ecx, strict dword 0x6ac6a0 ; VA=0069B007
c3_at 0x9fef, 5, mov edx, strict dword 0x69fa48 ; VA=0069B00C
c3_at 0x9ff4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B011
c3_at 0x9ff6, 2, mov esi, dword [eax] ; VA=0069B013
c3_at 0x9ff8, 3, call dword [byte esi + 0x30] ; VA=0069B015
c3_at 0x9ffb, 5, mov ecx, strict dword 0x6ac754 ; VA=0069B018
c3_at 0xa000, 5, mov edx, strict dword 0x69fa98 ; VA=0069B01D
c3_at 0xa005, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B022
c3_at 0xa007, 2, mov esi, dword [eax] ; VA=0069B024
c3_at 0xa009, 3, call dword [byte esi + 0x30] ; VA=0069B026
c3_at 0xa00c, 5, mov ecx, strict dword 0x6ac778 ; VA=0069B029
c3_at 0xa011, 5, mov edx, strict dword 0x69fac4 ; VA=0069B02E
c3_at 0xa016, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B033
c3_at 0xa018, 2, mov esi, dword [eax] ; VA=0069B035
c3_at 0xa01a, 3, call dword [byte esi + 0x30] ; VA=0069B037
c3_at 0xa01d, 5, mov ecx, strict dword 0x6ac7f4 ; VA=0069B03A
c3_at 0xa022, 5, mov edx, strict dword 0x69faec ; VA=0069B03F
c3_at 0xa027, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B044
c3_at 0xa029, 2, mov esi, dword [eax] ; VA=0069B046
c3_at 0xa02b, 3, call dword [byte esi + 0x30] ; VA=0069B048
c3_at 0xa02e, 5, mov ecx, strict dword 0x6ac830 ; VA=0069B04B
c3_at 0xa033, 5, mov edx, strict dword 0x69fb14 ; VA=0069B050
c3_at 0xa038, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B055
c3_at 0xa03a, 2, mov esi, dword [eax] ; VA=0069B057
c3_at 0xa03c, 3, call dword [byte esi + 0x30] ; VA=0069B059
c3_at 0xa03f, 5, mov ecx, strict dword 0x6ac864 ; VA=0069B05C
c3_at 0xa044, 5, mov edx, strict dword 0x69fb40 ; VA=0069B061
c3_at 0xa049, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B066
c3_at 0xa04b, 2, mov esi, dword [eax] ; VA=0069B068
c3_at 0xa04d, 3, call dword [byte esi + 0x30] ; VA=0069B06A
c3_at 0xa050, 5, mov ecx, strict dword 0x6ac874 ; VA=0069B06D
c3_at 0xa055, 5, mov edx, strict dword 0x69fb68 ; VA=0069B072
c3_at 0xa05a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B077
c3_at 0xa05c, 2, mov esi, dword [eax] ; VA=0069B079
c3_at 0xa05e, 3, call dword [byte esi + 0x30] ; VA=0069B07B
c3_at 0xa061, 5, mov ecx, strict dword 0x6ac89c ; VA=0069B07E
c3_at 0xa066, 5, mov edx, strict dword 0x69fb94 ; VA=0069B083
c3_at 0xa06b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B088
c3_at 0xa06d, 2, mov esi, dword [eax] ; VA=0069B08A
c3_at 0xa06f, 3, call dword [byte esi + 0x30] ; VA=0069B08C
c3_at 0xa072, 5, mov ecx, strict dword 0x6ac904 ; VA=0069B08F
c3_at 0xa077, 5, mov edx, strict dword 0x69fbc4 ; VA=0069B094
c3_at 0xa07c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B099
c3_at 0xa07e, 2, mov esi, dword [eax] ; VA=0069B09B
c3_at 0xa080, 3, call dword [byte esi + 0x30] ; VA=0069B09D
c3_at 0xa083, 5, mov ecx, strict dword 0x6ac924 ; VA=0069B0A0
c3_at 0xa088, 5, mov edx, strict dword 0x69fc18 ; VA=0069B0A5
c3_at 0xa08d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B0AA
c3_at 0xa08f, 2, mov esi, dword [eax] ; VA=0069B0AC
c3_at 0xa091, 3, call dword [byte esi + 0x30] ; VA=0069B0AE
c3_at 0xa094, 5, mov ecx, strict dword 0x6ac950 ; VA=0069B0B1
c3_at 0xa099, 5, mov edx, strict dword 0x69fc5c ; VA=0069B0B6
c3_at 0xa09e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B0BB
c3_at 0xa0a0, 2, mov esi, dword [eax] ; VA=0069B0BD
c3_at 0xa0a2, 3, call dword [byte esi + 0x30] ; VA=0069B0BF
c3_at 0xa0a5, 5, mov ecx, strict dword 0x6aca88 ; VA=0069B0C2
c3_at 0xa0aa, 5, mov edx, strict dword 0x69fcac ; VA=0069B0C7
c3_at 0xa0af, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B0CC
c3_at 0xa0b1, 2, mov esi, dword [eax] ; VA=0069B0CE
c3_at 0xa0b3, 3, call dword [byte esi + 0x30] ; VA=0069B0D0
c3_at 0xa0b6, 5, mov ecx, strict dword 0x6acab4 ; VA=0069B0D3
c3_at 0xa0bb, 5, mov edx, strict dword 0x69fcf0 ; VA=0069B0D8
c3_at 0xa0c0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B0DD
c3_at 0xa0c2, 2, mov esi, dword [eax] ; VA=0069B0DF
c3_at 0xa0c4, 3, call dword [byte esi + 0x30] ; VA=0069B0E1
c3_at 0xa0c7, 5, mov ecx, strict dword 0x6acb34 ; VA=0069B0E4
c3_at 0xa0cc, 5, mov edx, strict dword 0x69fd30 ; VA=0069B0E9
c3_at 0xa0d1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B0EE
c3_at 0xa0d3, 2, mov esi, dword [eax] ; VA=0069B0F0
c3_at 0xa0d5, 3, call dword [byte esi + 0x30] ; VA=0069B0F2
c3_at 0xa0d8, 5, mov ecx, strict dword 0x6acb60 ; VA=0069B0F5
c3_at 0xa0dd, 5, mov edx, strict dword 0x69fd70 ; VA=0069B0FA
c3_at 0xa0e2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B0FF
c3_at 0xa0e4, 2, mov esi, dword [eax] ; VA=0069B101
c3_at 0xa0e6, 3, call dword [byte esi + 0x30] ; VA=0069B103
c3_at 0xa0e9, 5, mov ecx, strict dword 0x6acb8c ; VA=0069B106
c3_at 0xa0ee, 5, mov edx, strict dword 0x69fdac ; VA=0069B10B
c3_at 0xa0f3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B110
c3_at 0xa0f5, 2, mov esi, dword [eax] ; VA=0069B112
c3_at 0xa0f7, 3, call dword [byte esi + 0x30] ; VA=0069B114
c3_at 0xa0fa, 5, mov ecx, strict dword 0x6acbc8 ; VA=0069B117
c3_at 0xa0ff, 5, mov edx, strict dword 0x69fddc ; VA=0069B11C
c3_at 0xa104, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B121
c3_at 0xa106, 2, mov esi, dword [eax] ; VA=0069B123
c3_at 0xa108, 3, call dword [byte esi + 0x30] ; VA=0069B125
c3_at 0xa10b, 5, mov ecx, strict dword 0x6acc04 ; VA=0069B128
c3_at 0xa110, 5, mov edx, strict dword 0x69fe0c ; VA=0069B12D
c3_at 0xa115, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B132
c3_at 0xa117, 2, mov esi, dword [eax] ; VA=0069B134
c3_at 0xa119, 3, call dword [byte esi + 0x30] ; VA=0069B136
c3_at 0xa11c, 5, mov ecx, strict dword 0x6acc54 ; VA=0069B139
c3_at 0xa121, 5, mov edx, strict dword 0x69fe40 ; VA=0069B13E
c3_at 0xa126, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B143
c3_at 0xa128, 2, mov esi, dword [eax] ; VA=0069B145
c3_at 0xa12a, 3, call dword [byte esi + 0x30] ; VA=0069B147
c3_at 0xa12d, 5, mov ecx, strict dword 0x6acc60 ; VA=0069B14A
c3_at 0xa132, 5, mov edx, strict dword 0x69fe84 ; VA=0069B14F
c3_at 0xa137, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B154
c3_at 0xa139, 2, mov esi, dword [eax] ; VA=0069B156
c3_at 0xa13b, 3, call dword [byte esi + 0x30] ; VA=0069B158
c3_at 0xa13e, 5, mov ecx, strict dword 0x6acc78 ; VA=0069B15B
c3_at 0xa143, 5, mov edx, strict dword 0x69feb8 ; VA=0069B160
c3_at 0xa148, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B165
c3_at 0xa14a, 2, mov esi, dword [eax] ; VA=0069B167
c3_at 0xa14c, 3, call dword [byte esi + 0x30] ; VA=0069B169
c3_at 0xa14f, 5, mov ecx, strict dword 0x6acc90 ; VA=0069B16C
c3_at 0xa154, 5, mov edx, strict dword 0x69feec ; VA=0069B171
c3_at 0xa159, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B176
c3_at 0xa15b, 2, mov esi, dword [eax] ; VA=0069B178
c3_at 0xa15d, 3, call dword [byte esi + 0x30] ; VA=0069B17A
c3_at 0xa160, 5, mov ecx, strict dword 0x6acca8 ; VA=0069B17D
c3_at 0xa165, 5, mov edx, strict dword 0x69ff28 ; VA=0069B182
c3_at 0xa16a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B187
c3_at 0xa16c, 2, mov esi, dword [eax] ; VA=0069B189
c3_at 0xa16e, 3, call dword [byte esi + 0x30] ; VA=0069B18B
c3_at 0xa171, 5, mov ecx, strict dword 0x6acecc ; VA=0069B18E
c3_at 0xa176, 5, mov edx, strict dword 0x69ff5c ; VA=0069B193
c3_at 0xa17b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B198
c3_at 0xa17d, 2, mov esi, dword [eax] ; VA=0069B19A
c3_at 0xa17f, 3, call dword [byte esi + 0x30] ; VA=0069B19C
c3_at 0xa182, 5, mov ecx, strict dword 0x6accb8 ; VA=0069B19F
c3_at 0xa187, 5, mov edx, strict dword 0x69ffc0 ; VA=0069B1A4
c3_at 0xa18c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B1A9
c3_at 0xa18e, 2, mov esi, dword [eax] ; VA=0069B1AB
c3_at 0xa190, 3, call dword [byte esi + 0x30] ; VA=0069B1AD
c3_at 0xa193, 5, mov ecx, strict dword 0x6acd0c ; VA=0069B1B0
c3_at 0xa198, 5, mov edx, strict dword 0x6a0024 ; VA=0069B1B5
c3_at 0xa19d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B1BA
c3_at 0xa19f, 2, mov esi, dword [eax] ; VA=0069B1BC
c3_at 0xa1a1, 3, call dword [byte esi + 0x30] ; VA=0069B1BE
c3_at 0xa1a4, 5, mov ecx, strict dword 0x6acd64 ; VA=0069B1C1
c3_at 0xa1a9, 5, mov edx, strict dword 0x6a0088 ; VA=0069B1C6
c3_at 0xa1ae, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B1CB
c3_at 0xa1b0, 2, mov esi, dword [eax] ; VA=0069B1CD
c3_at 0xa1b2, 3, call dword [byte esi + 0x30] ; VA=0069B1CF
c3_at 0xa1b5, 5, mov ecx, strict dword 0x6ada80 ; VA=0069B1D2
c3_at 0xa1ba, 5, mov edx, strict dword 0x6a00e8 ; VA=0069B1D7
c3_at 0xa1bf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B1DC
c3_at 0xa1c1, 2, mov esi, dword [eax] ; VA=0069B1DE
c3_at 0xa1c3, 3, call dword [byte esi + 0x30] ; VA=0069B1E0
c3_at 0xa1c6, 5, mov ecx, strict dword 0x6acdc0 ; VA=0069B1E3
c3_at 0xa1cb, 5, mov edx, strict dword 0x6a0134 ; VA=0069B1E8
c3_at 0xa1d0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B1ED
c3_at 0xa1d2, 2, mov esi, dword [eax] ; VA=0069B1EF
c3_at 0xa1d4, 3, call dword [byte esi + 0x30] ; VA=0069B1F1
c3_at 0xa1d7, 5, mov ecx, strict dword 0x6ace14 ; VA=0069B1F4
c3_at 0xa1dc, 5, mov edx, strict dword 0x6a0180 ; VA=0069B1F9
c3_at 0xa1e1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B1FE
c3_at 0xa1e3, 2, mov esi, dword [eax] ; VA=0069B200
c3_at 0xa1e5, 3, call dword [byte esi + 0x30] ; VA=0069B202
c3_at 0xa1e8, 5, mov ecx, strict dword 0x6ace68 ; VA=0069B205
c3_at 0xa1ed, 5, mov edx, strict dword 0x6a01cc ; VA=0069B20A
c3_at 0xa1f2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B20F
c3_at 0xa1f4, 2, mov esi, dword [eax] ; VA=0069B211
c3_at 0xa1f6, 3, call dword [byte esi + 0x30] ; VA=0069B213
c3_at 0xa1f9, 5, mov ecx, strict dword 0x6ae450 ; VA=0069B216
c3_at 0xa1fe, 5, mov edx, strict dword 0x6a0214 ; VA=0069B21B
c3_at 0xa203, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B220
c3_at 0xa205, 2, mov esi, dword [eax] ; VA=0069B222
c3_at 0xa207, 3, call dword [byte esi + 0x30] ; VA=0069B224
c3_at 0xa20a, 5, mov ecx, strict dword 0x6ae4f8 ; VA=0069B227
c3_at 0xa20f, 5, mov edx, strict dword 0x6a023c ; VA=0069B22C
c3_at 0xa214, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B231
c3_at 0xa216, 2, mov esi, dword [eax] ; VA=0069B233
c3_at 0xa218, 3, call dword [byte esi + 0x30] ; VA=0069B235
c3_at 0xa21b, 5, mov ecx, strict dword 0x6ae51c ; VA=0069B238
c3_at 0xa220, 5, mov edx, strict dword 0x6a0264 ; VA=0069B23D
c3_at 0xa225, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B242
c3_at 0xa227, 2, mov esi, dword [eax] ; VA=0069B244
c3_at 0xa229, 3, call dword [byte esi + 0x30] ; VA=0069B246
c3_at 0xa22c, 5, mov ecx, strict dword 0x6ae460 ; VA=0069B249
c3_at 0xa231, 5, mov edx, strict dword 0x6a02ac ; VA=0069B24E
c3_at 0xa236, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B253
c3_at 0xa238, 2, mov esi, dword [eax] ; VA=0069B255
c3_at 0xa23a, 3, call dword [byte esi + 0x30] ; VA=0069B257
c3_at 0xa23d, 5, mov ecx, strict dword 0x6ae4c4 ; VA=0069B25A
c3_at 0xa242, 5, mov edx, strict dword 0x6a02d8 ; VA=0069B25F
c3_at 0xa247, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B264
c3_at 0xa249, 2, mov esi, dword [eax] ; VA=0069B266
c3_at 0xa24b, 3, call dword [byte esi + 0x30] ; VA=0069B268
c3_at 0xa24e, 5, mov ecx, strict dword 0x6ae494 ; VA=0069B26B
c3_at 0xa253, 5, mov edx, strict dword 0x6a030c ; VA=0069B270
c3_at 0xa258, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B275
c3_at 0xa25a, 2, mov esi, dword [eax] ; VA=0069B277
c3_at 0xa25c, 3, call dword [byte esi + 0x30] ; VA=0069B279
c3_at 0xa25f, 5, mov ecx, strict dword 0x6ae538 ; VA=0069B27C
c3_at 0xa264, 5, mov edx, strict dword 0x6a0344 ; VA=0069B281
c3_at 0xa269, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B286
c3_at 0xa26b, 2, mov esi, dword [eax] ; VA=0069B288
c3_at 0xa26d, 3, call dword [byte esi + 0x30] ; VA=0069B28A
c3_at 0xa270, 5, mov ecx, strict dword 0x6ae55c ; VA=0069B28D
c3_at 0xa275, 5, mov edx, strict dword 0x6a0388 ; VA=0069B292
c3_at 0xa27a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B297
c3_at 0xa27c, 2, mov esi, dword [eax] ; VA=0069B299
c3_at 0xa27e, 3, call dword [byte esi + 0x30] ; VA=0069B29B
c3_at 0xa281, 5, mov ecx, strict dword 0x6ae570 ; VA=0069B29E
c3_at 0xa286, 5, mov edx, strict dword 0x6a03b8 ; VA=0069B2A3
c3_at 0xa28b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B2A8
c3_at 0xa28d, 2, mov esi, dword [eax] ; VA=0069B2AA
c3_at 0xa28f, 3, call dword [byte esi + 0x30] ; VA=0069B2AC
c3_at 0xa292, 5, mov ecx, strict dword 0x6ae584 ; VA=0069B2AF
c3_at 0xa297, 5, mov edx, strict dword 0x6a03f0 ; VA=0069B2B4
c3_at 0xa29c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B2B9
c3_at 0xa29e, 2, mov esi, dword [eax] ; VA=0069B2BB
c3_at 0xa2a0, 3, call dword [byte esi + 0x30] ; VA=0069B2BD
c3_at 0xa2a3, 5, mov ecx, strict dword 0x6ae598 ; VA=0069B2C0
c3_at 0xa2a8, 5, mov edx, strict dword 0x6a041c ; VA=0069B2C5
c3_at 0xa2ad, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B2CA
c3_at 0xa2af, 2, mov esi, dword [eax] ; VA=0069B2CC
c3_at 0xa2b1, 3, call dword [byte esi + 0x30] ; VA=0069B2CE
c3_at 0xa2b4, 5, mov ecx, strict dword 0x6ae5ac ; VA=0069B2D1
c3_at 0xa2b9, 5, mov edx, strict dword 0x6a0448 ; VA=0069B2D6
c3_at 0xa2be, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B2DB
c3_at 0xa2c0, 2, mov esi, dword [eax] ; VA=0069B2DD
c3_at 0xa2c2, 3, call dword [byte esi + 0x30] ; VA=0069B2DF
c3_at 0xa2c5, 5, mov ecx, strict dword 0x6ae5cc ; VA=0069B2E2
c3_at 0xa2ca, 5, mov edx, strict dword 0x6a047c ; VA=0069B2E7
c3_at 0xa2cf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B2EC
c3_at 0xa2d1, 2, mov esi, dword [eax] ; VA=0069B2EE
c3_at 0xa2d3, 3, call dword [byte esi + 0x30] ; VA=0069B2F0
c3_at 0xa2d6, 5, mov ecx, strict dword 0x6ae5e0 ; VA=0069B2F3
c3_at 0xa2db, 5, mov edx, strict dword 0x6a04bc ; VA=0069B2F8
c3_at 0xa2e0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B2FD
c3_at 0xa2e2, 2, mov esi, dword [eax] ; VA=0069B2FF
c3_at 0xa2e4, 3, call dword [byte esi + 0x30] ; VA=0069B301
c3_at 0xa2e7, 5, mov ecx, strict dword 0x6ae5fc ; VA=0069B304
c3_at 0xa2ec, 5, mov edx, strict dword 0x6a0500 ; VA=0069B309
c3_at 0xa2f1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B30E
c3_at 0xa2f3, 2, mov esi, dword [eax] ; VA=0069B310
c3_at 0xa2f5, 3, call dword [byte esi + 0x30] ; VA=0069B312
c3_at 0xa2f8, 5, mov ecx, strict dword 0x6ae618 ; VA=0069B315
c3_at 0xa2fd, 5, mov edx, strict dword 0x6a053c ; VA=0069B31A
c3_at 0xa302, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B31F
c3_at 0xa304, 2, mov esi, dword [eax] ; VA=0069B321
c3_at 0xa306, 3, call dword [byte esi + 0x30] ; VA=0069B323
c3_at 0xa309, 5, mov ecx, strict dword 0x6ae63c ; VA=0069B326
c3_at 0xa30e, 5, mov edx, strict dword 0x6a0580 ; VA=0069B32B
c3_at 0xa313, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B330
c3_at 0xa315, 2, mov esi, dword [eax] ; VA=0069B332
c3_at 0xa317, 3, call dword [byte esi + 0x30] ; VA=0069B334
c3_at 0xa31a, 5, mov ecx, strict dword 0x6ae658 ; VA=0069B337
c3_at 0xa31f, 5, mov edx, strict dword 0x6a05b4 ; VA=0069B33C
c3_at 0xa324, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B341
c3_at 0xa326, 2, mov esi, dword [eax] ; VA=0069B343
c3_at 0xa328, 3, call dword [byte esi + 0x30] ; VA=0069B345
c3_at 0xa32b, 5, mov ecx, strict dword 0x6ae674 ; VA=0069B348
c3_at 0xa330, 5, mov edx, strict dword 0x6a05f0 ; VA=0069B34D
c3_at 0xa335, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B352
c3_at 0xa337, 2, mov esi, dword [eax] ; VA=0069B354
c3_at 0xa339, 3, call dword [byte esi + 0x30] ; VA=0069B356
c3_at 0xa33c, 5, mov ecx, strict dword 0x6ae690 ; VA=0069B359
c3_at 0xa341, 5, mov edx, strict dword 0x6a0628 ; VA=0069B35E
c3_at 0xa346, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B363
c3_at 0xa348, 2, mov esi, dword [eax] ; VA=0069B365
c3_at 0xa34a, 3, call dword [byte esi + 0x30] ; VA=0069B367
c3_at 0xa34d, 5, mov ecx, strict dword 0x6ae6ac ; VA=0069B36A
c3_at 0xa352, 5, mov edx, strict dword 0x6a0668 ; VA=0069B36F
c3_at 0xa357, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B374
c3_at 0xa359, 2, mov esi, dword [eax] ; VA=0069B376
c3_at 0xa35b, 3, call dword [byte esi + 0x30] ; VA=0069B378
c3_at 0xa35e, 5, mov ecx, strict dword 0x6ae6d0 ; VA=0069B37B
c3_at 0xa363, 5, mov edx, strict dword 0x6a06ac ; VA=0069B380
c3_at 0xa368, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B385
c3_at 0xa36a, 2, mov esi, dword [eax] ; VA=0069B387
c3_at 0xa36c, 3, call dword [byte esi + 0x30] ; VA=0069B389
c3_at 0xa36f, 5, mov ecx, strict dword 0x6ae70c ; VA=0069B38C
c3_at 0xa374, 5, mov edx, strict dword 0x6a070c ; VA=0069B391
c3_at 0xa379, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B396
c3_at 0xa37b, 2, mov esi, dword [eax] ; VA=0069B398
c3_at 0xa37d, 3, call dword [byte esi + 0x30] ; VA=0069B39A
c3_at 0xa380, 5, mov ecx, strict dword 0x6ae748 ; VA=0069B39D
c3_at 0xa385, 5, mov edx, strict dword 0x6a075c ; VA=0069B3A2
c3_at 0xa38a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B3A7
c3_at 0xa38c, 2, mov esi, dword [eax] ; VA=0069B3A9
c3_at 0xa38e, 3, call dword [byte esi + 0x30] ; VA=0069B3AB
c3_at 0xa391, 5, mov ecx, strict dword 0x6ae760 ; VA=0069B3AE
c3_at 0xa396, 5, mov edx, strict dword 0x6a0794 ; VA=0069B3B3
c3_at 0xa39b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B3B8
c3_at 0xa39d, 2, mov esi, dword [eax] ; VA=0069B3BA
c3_at 0xa39f, 3, call dword [byte esi + 0x30] ; VA=0069B3BC
c3_at 0xa3a2, 5, mov ecx, strict dword 0x6ae780 ; VA=0069B3BF
c3_at 0xa3a7, 5, mov edx, strict dword 0x6a07d4 ; VA=0069B3C4
c3_at 0xa3ac, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B3C9
c3_at 0xa3ae, 2, mov esi, dword [eax] ; VA=0069B3CB
c3_at 0xa3b0, 3, call dword [byte esi + 0x30] ; VA=0069B3CD
c3_at 0xa3b3, 5, mov ecx, strict dword 0x6ae798 ; VA=0069B3D0
c3_at 0xa3b8, 5, mov edx, strict dword 0x6a0804 ; VA=0069B3D5
c3_at 0xa3bd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B3DA
c3_at 0xa3bf, 2, mov esi, dword [eax] ; VA=0069B3DC
c3_at 0xa3c1, 3, call dword [byte esi + 0x30] ; VA=0069B3DE
c3_at 0xa3c4, 5, mov ecx, strict dword 0x6ae7d8 ; VA=0069B3E1
c3_at 0xa3c9, 5, mov edx, strict dword 0x6a0850 ; VA=0069B3E6
c3_at 0xa3ce, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B3EB
c3_at 0xa3d0, 2, mov esi, dword [eax] ; VA=0069B3ED
c3_at 0xa3d2, 3, call dword [byte esi + 0x30] ; VA=0069B3EF
c3_at 0xa3d5, 5, mov ecx, strict dword 0x6ae81c ; VA=0069B3F2
c3_at 0xa3da, 5, mov edx, strict dword 0x6a088c ; VA=0069B3F7
c3_at 0xa3df, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B3FC
c3_at 0xa3e1, 2, mov esi, dword [eax] ; VA=0069B3FE
c3_at 0xa3e3, 3, call dword [byte esi + 0x30] ; VA=0069B400
c3_at 0xa3e6, 5, mov ecx, strict dword 0x6ae83c ; VA=0069B403
c3_at 0xa3eb, 5, mov edx, strict dword 0x6a08d0 ; VA=0069B408
c3_at 0xa3f0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B40D
c3_at 0xa3f2, 2, mov esi, dword [eax] ; VA=0069B40F
c3_at 0xa3f4, 3, call dword [byte esi + 0x30] ; VA=0069B411
c3_at 0xa3f7, 5, mov ecx, strict dword 0x6ae85c ; VA=0069B414
c3_at 0xa3fc, 5, mov edx, strict dword 0x6a0920 ; VA=0069B419
c3_at 0xa401, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B41E
c3_at 0xa403, 2, mov esi, dword [eax] ; VA=0069B420
c3_at 0xa405, 3, call dword [byte esi + 0x30] ; VA=0069B422
c3_at 0xa408, 5, mov ecx, strict dword 0x6ae9bc ; VA=0069B425
c3_at 0xa40d, 5, mov edx, strict dword 0x6a0974 ; VA=0069B42A
c3_at 0xa412, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B42F
c3_at 0xa414, 2, mov esi, dword [eax] ; VA=0069B431
c3_at 0xa416, 3, call dword [byte esi + 0x30] ; VA=0069B433
c3_at 0xa419, 5, mov ecx, strict dword 0x6ae9cc ; VA=0069B436
c3_at 0xa41e, 5, mov edx, strict dword 0x6a09a8 ; VA=0069B43B
c3_at 0xa423, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B440
c3_at 0xa425, 2, mov esi, dword [eax] ; VA=0069B442
c3_at 0xa427, 3, call dword [byte esi + 0x30] ; VA=0069B444
c3_at 0xa42a, 5, mov ecx, strict dword 0x6ae9e4 ; VA=0069B447
c3_at 0xa42f, 5, mov edx, strict dword 0x6a09e4 ; VA=0069B44C
c3_at 0xa434, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B451
c3_at 0xa436, 2, mov esi, dword [eax] ; VA=0069B453
c3_at 0xa438, 3, call dword [byte esi + 0x30] ; VA=0069B455
c3_at 0xa43b, 5, mov ecx, strict dword 0x6aea38 ; VA=0069B458
c3_at 0xa440, 5, mov edx, strict dword 0x6a0a28 ; VA=0069B45D
c3_at 0xa445, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B462
c3_at 0xa447, 2, mov esi, dword [eax] ; VA=0069B464
c3_at 0xa449, 3, call dword [byte esi + 0x30] ; VA=0069B466
c3_at 0xa44c, 5, mov ecx, strict dword 0x6aeac0 ; VA=0069B469
c3_at 0xa451, 5, mov edx, strict dword 0x6a0a6c ; VA=0069B46E
c3_at 0xa456, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B473
c3_at 0xa458, 2, mov esi, dword [eax] ; VA=0069B475
c3_at 0xa45a, 3, call dword [byte esi + 0x30] ; VA=0069B477
c3_at 0xa45d, 5, mov ecx, strict dword 0x6aedc4 ; VA=0069B47A
c3_at 0xa462, 5, mov edx, strict dword 0x6a0ae0 ; VA=0069B47F
c3_at 0xa467, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B484
c3_at 0xa469, 2, mov esi, dword [eax] ; VA=0069B486
c3_at 0xa46b, 3, call dword [byte esi + 0x30] ; VA=0069B488
c3_at 0xa46e, 5, mov ecx, strict dword 0x6aede4 ; VA=0069B48B
c3_at 0xa473, 5, mov edx, strict dword 0x6a0b1c ; VA=0069B490
c3_at 0xa478, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B495
c3_at 0xa47a, 2, mov esi, dword [eax] ; VA=0069B497
c3_at 0xa47c, 3, call dword [byte esi + 0x30] ; VA=0069B499
c3_at 0xa47f, 5, mov ecx, strict dword 0x6aedfc ; VA=0069B49C
c3_at 0xa484, 5, mov edx, strict dword 0x6a0b50 ; VA=0069B4A1
c3_at 0xa489, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B4A6
c3_at 0xa48b, 2, mov esi, dword [eax] ; VA=0069B4A8
c3_at 0xa48d, 3, call dword [byte esi + 0x30] ; VA=0069B4AA
c3_at 0xa490, 5, mov ecx, strict dword 0x6aee3c ; VA=0069B4AD
c3_at 0xa495, 5, mov edx, strict dword 0x6a0b88 ; VA=0069B4B2
c3_at 0xa49a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B4B7
c3_at 0xa49c, 2, mov esi, dword [eax] ; VA=0069B4B9
c3_at 0xa49e, 3, call dword [byte esi + 0x30] ; VA=0069B4BB
c3_at 0xa4a1, 5, mov ecx, strict dword 0x6aee68 ; VA=0069B4BE
c3_at 0xa4a6, 5, mov edx, strict dword 0x6a0bb4 ; VA=0069B4C3
c3_at 0xa4ab, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B4C8
c3_at 0xa4ad, 2, mov esi, dword [eax] ; VA=0069B4CA
c3_at 0xa4af, 3, call dword [byte esi + 0x30] ; VA=0069B4CC
c3_at 0xa4b2, 5, mov ecx, strict dword 0x6aee7c ; VA=0069B4CF
c3_at 0xa4b7, 5, mov edx, strict dword 0x6a0bdc ; VA=0069B4D4
c3_at 0xa4bc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B4D9
c3_at 0xa4be, 2, mov esi, dword [eax] ; VA=0069B4DB
c3_at 0xa4c0, 3, call dword [byte esi + 0x30] ; VA=0069B4DD
c3_at 0xa4c3, 5, mov ecx, strict dword 0x6aee94 ; VA=0069B4E0
c3_at 0xa4c8, 5, mov edx, strict dword 0x6a0c04 ; VA=0069B4E5
c3_at 0xa4cd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B4EA
c3_at 0xa4cf, 2, mov esi, dword [eax] ; VA=0069B4EC
c3_at 0xa4d1, 3, call dword [byte esi + 0x30] ; VA=0069B4EE
c3_at 0xa4d4, 5, mov ecx, strict dword 0x6aeeb0 ; VA=0069B4F1
c3_at 0xa4d9, 5, mov edx, strict dword 0x6a0c4c ; VA=0069B4F6
c3_at 0xa4de, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B4FB
c3_at 0xa4e0, 2, mov esi, dword [eax] ; VA=0069B4FD
c3_at 0xa4e2, 3, call dword [byte esi + 0x30] ; VA=0069B4FF
c3_at 0xa4e5, 5, mov ecx, strict dword 0x6aeed8 ; VA=0069B502
c3_at 0xa4ea, 5, mov edx, strict dword 0x6a0c94 ; VA=0069B507
c3_at 0xa4ef, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B50C
c3_at 0xa4f1, 2, mov esi, dword [eax] ; VA=0069B50E
c3_at 0xa4f3, 3, call dword [byte esi + 0x30] ; VA=0069B510
c3_at 0xa4f6, 5, mov ecx, strict dword 0x6aef04 ; VA=0069B513
c3_at 0xa4fb, 5, mov edx, strict dword 0x6a0ccc ; VA=0069B518
c3_at 0xa500, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B51D
c3_at 0xa502, 2, mov esi, dword [eax] ; VA=0069B51F
c3_at 0xa504, 3, call dword [byte esi + 0x30] ; VA=0069B521
c3_at 0xa507, 5, mov ecx, strict dword 0x6aef28 ; VA=0069B524
c3_at 0xa50c, 5, mov edx, strict dword 0x6a0d08 ; VA=0069B529
c3_at 0xa511, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B52E
c3_at 0xa513, 2, mov esi, dword [eax] ; VA=0069B530
c3_at 0xa515, 3, call dword [byte esi + 0x30] ; VA=0069B532
c3_at 0xa518, 5, mov ecx, strict dword 0x6aef4c ; VA=0069B535
c3_at 0xa51d, 5, mov edx, strict dword 0x6a0d3c ; VA=0069B53A
c3_at 0xa522, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B53F
c3_at 0xa524, 2, mov esi, dword [eax] ; VA=0069B541
c3_at 0xa526, 3, call dword [byte esi + 0x30] ; VA=0069B543
c3_at 0xa529, 5, mov ecx, strict dword 0x6aefa8 ; VA=0069B546
c3_at 0xa52e, 5, mov edx, strict dword 0x6a0d8c ; VA=0069B54B
c3_at 0xa533, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B550
c3_at 0xa535, 2, mov esi, dword [eax] ; VA=0069B552
c3_at 0xa537, 3, call dword [byte esi + 0x30] ; VA=0069B554
c3_at 0xa53a, 5, mov ecx, strict dword 0x6aefdc ; VA=0069B557
c3_at 0xa53f, 5, mov edx, strict dword 0x6a0dd8 ; VA=0069B55C
c3_at 0xa544, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B561
c3_at 0xa546, 2, mov esi, dword [eax] ; VA=0069B563
c3_at 0xa548, 3, call dword [byte esi + 0x30] ; VA=0069B565
c3_at 0xa54b, 5, mov ecx, strict dword 0x6aeff8 ; VA=0069B568
c3_at 0xa550, 5, mov edx, strict dword 0x6a0e20 ; VA=0069B56D
c3_at 0xa555, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B572
c3_at 0xa557, 2, mov esi, dword [eax] ; VA=0069B574
c3_at 0xa559, 3, call dword [byte esi + 0x30] ; VA=0069B576
c3_at 0xa55c, 5, mov ecx, strict dword 0x6af014 ; VA=0069B579
c3_at 0xa561, 5, mov edx, strict dword 0x6a0e6c ; VA=0069B57E
c3_at 0xa566, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B583
c3_at 0xa568, 2, mov esi, dword [eax] ; VA=0069B585
c3_at 0xa56a, 3, call dword [byte esi + 0x30] ; VA=0069B587
c3_at 0xa56d, 5, mov ecx, strict dword 0x6af038 ; VA=0069B58A
c3_at 0xa572, 5, mov edx, strict dword 0x6a0eb8 ; VA=0069B58F
c3_at 0xa577, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B594
c3_at 0xa579, 2, mov esi, dword [eax] ; VA=0069B596
c3_at 0xa57b, 3, call dword [byte esi + 0x30] ; VA=0069B598
c3_at 0xa57e, 5, mov ecx, strict dword 0x6af064 ; VA=0069B59B
c3_at 0xa583, 5, mov edx, strict dword 0x6a0ef8 ; VA=0069B5A0
c3_at 0xa588, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B5A5
c3_at 0xa58a, 2, mov esi, dword [eax] ; VA=0069B5A7
c3_at 0xa58c, 3, call dword [byte esi + 0x30] ; VA=0069B5A9
c3_at 0xa58f, 5, mov ecx, strict dword 0x6af084 ; VA=0069B5AC
c3_at 0xa594, 5, mov edx, strict dword 0x6a0f48 ; VA=0069B5B1
c3_at 0xa599, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B5B6
c3_at 0xa59b, 2, mov esi, dword [eax] ; VA=0069B5B8
c3_at 0xa59d, 3, call dword [byte esi + 0x30] ; VA=0069B5BA
c3_at 0xa5a0, 5, mov ecx, strict dword 0x6af0a4 ; VA=0069B5BD
c3_at 0xa5a5, 5, mov edx, strict dword 0x6a0fa0 ; VA=0069B5C2
c3_at 0xa5aa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B5C7
c3_at 0xa5ac, 2, mov esi, dword [eax] ; VA=0069B5C9
c3_at 0xa5ae, 3, call dword [byte esi + 0x30] ; VA=0069B5CB
c3_at 0xa5b1, 5, mov ecx, strict dword 0x6af0c8 ; VA=0069B5CE
c3_at 0xa5b6, 5, mov edx, strict dword 0x6a0ff4 ; VA=0069B5D3
c3_at 0xa5bb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B5D8
c3_at 0xa5bd, 2, mov esi, dword [eax] ; VA=0069B5DA
c3_at 0xa5bf, 3, call dword [byte esi + 0x30] ; VA=0069B5DC
c3_at 0xa5c2, 5, mov ecx, strict dword 0x6af0fc ; VA=0069B5DF
c3_at 0xa5c7, 5, mov edx, strict dword 0x6a1064 ; VA=0069B5E4
c3_at 0xa5cc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B5E9
c3_at 0xa5ce, 2, mov esi, dword [eax] ; VA=0069B5EB
c3_at 0xa5d0, 3, call dword [byte esi + 0x30] ; VA=0069B5ED
c3_at 0xa5d3, 5, mov ecx, strict dword 0x6af120 ; VA=0069B5F0
c3_at 0xa5d8, 5, mov edx, strict dword 0x6a10bc ; VA=0069B5F5
c3_at 0xa5dd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B5FA
c3_at 0xa5df, 2, mov esi, dword [eax] ; VA=0069B5FC
c3_at 0xa5e1, 3, call dword [byte esi + 0x30] ; VA=0069B5FE
c3_at 0xa5e4, 5, mov ecx, strict dword 0x6af14c ; VA=0069B601
c3_at 0xa5e9, 5, mov edx, strict dword 0x6a111c ; VA=0069B606
c3_at 0xa5ee, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B60B
c3_at 0xa5f0, 2, mov esi, dword [eax] ; VA=0069B60D
c3_at 0xa5f2, 3, call dword [byte esi + 0x30] ; VA=0069B60F
c3_at 0xa5f5, 5, mov ecx, strict dword 0x6af180 ; VA=0069B612
c3_at 0xa5fa, 5, mov edx, strict dword 0x6a116c ; VA=0069B617
c3_at 0xa5ff, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B61C
c3_at 0xa601, 2, mov esi, dword [eax] ; VA=0069B61E
c3_at 0xa603, 3, call dword [byte esi + 0x30] ; VA=0069B620
c3_at 0xa606, 5, mov ecx, strict dword 0x6af1b4 ; VA=0069B623
c3_at 0xa60b, 5, mov edx, strict dword 0x6a11e0 ; VA=0069B628
c3_at 0xa610, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B62D
c3_at 0xa612, 2, mov esi, dword [eax] ; VA=0069B62F
c3_at 0xa614, 3, call dword [byte esi + 0x30] ; VA=0069B631
c3_at 0xa617, 5, mov ecx, strict dword 0x6af200 ; VA=0069B634
c3_at 0xa61c, 5, mov edx, strict dword 0x6a1240 ; VA=0069B639
c3_at 0xa621, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B63E
c3_at 0xa623, 2, mov esi, dword [eax] ; VA=0069B640
c3_at 0xa625, 3, call dword [byte esi + 0x30] ; VA=0069B642
c3_at 0xa628, 5, mov ecx, strict dword 0x6af220 ; VA=0069B645
c3_at 0xa62d, 5, mov edx, strict dword 0x6a1288 ; VA=0069B64A
c3_at 0xa632, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B64F
c3_at 0xa634, 2, mov esi, dword [eax] ; VA=0069B651
c3_at 0xa636, 3, call dword [byte esi + 0x30] ; VA=0069B653
c3_at 0xa639, 5, mov ecx, strict dword 0x6af254 ; VA=0069B656
c3_at 0xa63e, 5, mov edx, strict dword 0x6a12dc ; VA=0069B65B
c3_at 0xa643, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B660
c3_at 0xa645, 2, mov esi, dword [eax] ; VA=0069B662
c3_at 0xa647, 3, call dword [byte esi + 0x30] ; VA=0069B664
c3_at 0xa64a, 5, mov ecx, strict dword 0x6af2b0 ; VA=0069B667
c3_at 0xa64f, 5, mov edx, strict dword 0x6a1338 ; VA=0069B66C
c3_at 0xa654, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B671
c3_at 0xa656, 2, mov esi, dword [eax] ; VA=0069B673
c3_at 0xa658, 3, call dword [byte esi + 0x30] ; VA=0069B675
c3_at 0xa65b, 5, mov ecx, strict dword 0x6af304 ; VA=0069B678
c3_at 0xa660, 5, mov edx, strict dword 0x6a13a0 ; VA=0069B67D
c3_at 0xa665, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B682
c3_at 0xa667, 2, mov esi, dword [eax] ; VA=0069B684
c3_at 0xa669, 3, call dword [byte esi + 0x30] ; VA=0069B686
c3_at 0xa66c, 5, mov ecx, strict dword 0x6af348 ; VA=0069B689
c3_at 0xa671, 5, mov edx, strict dword 0x6a1404 ; VA=0069B68E
c3_at 0xa676, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B693
c3_at 0xa678, 2, mov esi, dword [eax] ; VA=0069B695
c3_at 0xa67a, 3, call dword [byte esi + 0x30] ; VA=0069B697
c3_at 0xa67d, 5, mov ecx, strict dword 0x6af380 ; VA=0069B69A
c3_at 0xa682, 5, mov edx, strict dword 0x6a1444 ; VA=0069B69F
c3_at 0xa687, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B6A4
c3_at 0xa689, 2, mov esi, dword [eax] ; VA=0069B6A6
c3_at 0xa68b, 3, call dword [byte esi + 0x30] ; VA=0069B6A8
c3_at 0xa68e, 5, mov ecx, strict dword 0x6af39c ; VA=0069B6AB
c3_at 0xa693, 5, mov edx, strict dword 0x6a1488 ; VA=0069B6B0
c3_at 0xa698, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B6B5
c3_at 0xa69a, 2, mov esi, dword [eax] ; VA=0069B6B7
c3_at 0xa69c, 3, call dword [byte esi + 0x30] ; VA=0069B6B9
c3_at 0xa69f, 5, mov ecx, strict dword 0x6af3b8 ; VA=0069B6BC
c3_at 0xa6a4, 5, mov edx, strict dword 0x6a14cc ; VA=0069B6C1
c3_at 0xa6a9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B6C6
c3_at 0xa6ab, 2, mov esi, dword [eax] ; VA=0069B6C8
c3_at 0xa6ad, 3, call dword [byte esi + 0x30] ; VA=0069B6CA
c3_at 0xa6b0, 5, mov ecx, strict dword 0x6af3d4 ; VA=0069B6CD
c3_at 0xa6b5, 5, mov edx, strict dword 0x6a1510 ; VA=0069B6D2
c3_at 0xa6ba, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B6D7
c3_at 0xa6bc, 2, mov esi, dword [eax] ; VA=0069B6D9
c3_at 0xa6be, 3, call dword [byte esi + 0x30] ; VA=0069B6DB
c3_at 0xa6c1, 5, mov ecx, strict dword 0x6af3f0 ; VA=0069B6DE
c3_at 0xa6c6, 5, mov edx, strict dword 0x6a1554 ; VA=0069B6E3
c3_at 0xa6cb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B6E8
c3_at 0xa6cd, 2, mov esi, dword [eax] ; VA=0069B6EA
c3_at 0xa6cf, 3, call dword [byte esi + 0x30] ; VA=0069B6EC
c3_at 0xa6d2, 5, mov ecx, strict dword 0x6af40c ; VA=0069B6EF
c3_at 0xa6d7, 5, mov edx, strict dword 0x6a1594 ; VA=0069B6F4
c3_at 0xa6dc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B6F9
c3_at 0xa6de, 2, mov esi, dword [eax] ; VA=0069B6FB
c3_at 0xa6e0, 3, call dword [byte esi + 0x30] ; VA=0069B6FD
c3_at 0xa6e3, 5, mov ecx, strict dword 0x6af42c ; VA=0069B700
c3_at 0xa6e8, 5, mov edx, strict dword 0x6a15e4 ; VA=0069B705
c3_at 0xa6ed, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B70A
c3_at 0xa6ef, 2, mov esi, dword [eax] ; VA=0069B70C
c3_at 0xa6f1, 3, call dword [byte esi + 0x30] ; VA=0069B70E
c3_at 0xa6f4, 5, mov ecx, strict dword 0x6af454 ; VA=0069B711
c3_at 0xa6f9, 5, mov edx, strict dword 0x6a163c ; VA=0069B716
c3_at 0xa6fe, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B71B
c3_at 0xa700, 2, mov esi, dword [eax] ; VA=0069B71D
c3_at 0xa702, 3, call dword [byte esi + 0x30] ; VA=0069B71F
c3_at 0xa705, 5, mov ecx, strict dword 0x6af474 ; VA=0069B722
c3_at 0xa70a, 5, mov edx, strict dword 0x6a1690 ; VA=0069B727
c3_at 0xa70f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B72C
c3_at 0xa711, 2, mov esi, dword [eax] ; VA=0069B72E
c3_at 0xa713, 3, call dword [byte esi + 0x30] ; VA=0069B730
c3_at 0xa716, 5, mov ecx, strict dword 0x6af494 ; VA=0069B733
c3_at 0xa71b, 5, mov edx, strict dword 0x6a16f0 ; VA=0069B738
c3_at 0xa720, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B73D
c3_at 0xa722, 2, mov esi, dword [eax] ; VA=0069B73F
c3_at 0xa724, 3, call dword [byte esi + 0x30] ; VA=0069B741
c3_at 0xa727, 5, mov ecx, strict dword 0x6af4c8 ; VA=0069B744
c3_at 0xa72c, 5, mov edx, strict dword 0x6a1740 ; VA=0069B749
c3_at 0xa731, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B74E
c3_at 0xa733, 2, mov esi, dword [eax] ; VA=0069B750
c3_at 0xa735, 3, call dword [byte esi + 0x30] ; VA=0069B752
c3_at 0xa738, 5, mov ecx, strict dword 0x6af4e8 ; VA=0069B755
c3_at 0xa73d, 5, mov edx, strict dword 0x6a17a4 ; VA=0069B75A
c3_at 0xa742, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B75F
c3_at 0xa744, 2, mov esi, dword [eax] ; VA=0069B761
c3_at 0xa746, 3, call dword [byte esi + 0x30] ; VA=0069B763
c3_at 0xa749, 5, mov ecx, strict dword 0x6af508 ; VA=0069B766
c3_at 0xa74e, 5, mov edx, strict dword 0x6a17f4 ; VA=0069B76B
c3_at 0xa753, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B770
c3_at 0xa755, 2, mov esi, dword [eax] ; VA=0069B772
c3_at 0xa757, 3, call dword [byte esi + 0x30] ; VA=0069B774
c3_at 0xa75a, 5, mov ecx, strict dword 0x6af528 ; VA=0069B777
c3_at 0xa75f, 5, mov edx, strict dword 0x6a1844 ; VA=0069B77C
c3_at 0xa764, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B781
c3_at 0xa766, 2, mov esi, dword [eax] ; VA=0069B783
c3_at 0xa768, 3, call dword [byte esi + 0x30] ; VA=0069B785
c3_at 0xa76b, 5, mov ecx, strict dword 0x6af548 ; VA=0069B788
c3_at 0xa770, 5, mov edx, strict dword 0x6a1894 ; VA=0069B78D
c3_at 0xa775, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B792
c3_at 0xa777, 2, mov esi, dword [eax] ; VA=0069B794
c3_at 0xa779, 3, call dword [byte esi + 0x30] ; VA=0069B796
c3_at 0xa77c, 5, mov ecx, strict dword 0x6af57c ; VA=0069B799
c3_at 0xa781, 5, mov edx, strict dword 0x6a18e4 ; VA=0069B79E
c3_at 0xa786, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B7A3
c3_at 0xa788, 2, mov esi, dword [eax] ; VA=0069B7A5
c3_at 0xa78a, 3, call dword [byte esi + 0x30] ; VA=0069B7A7
c3_at 0xa78d, 5, mov ecx, strict dword 0x6af59c ; VA=0069B7AA
c3_at 0xa792, 5, mov edx, strict dword 0x6a1934 ; VA=0069B7AF
c3_at 0xa797, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B7B4
c3_at 0xa799, 2, mov esi, dword [eax] ; VA=0069B7B6
c3_at 0xa79b, 3, call dword [byte esi + 0x30] ; VA=0069B7B8
c3_at 0xa79e, 5, mov ecx, strict dword 0x6af5bc ; VA=0069B7BB
c3_at 0xa7a3, 5, mov edx, strict dword 0x6a1984 ; VA=0069B7C0
c3_at 0xa7a8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B7C5
c3_at 0xa7aa, 2, mov esi, dword [eax] ; VA=0069B7C7
c3_at 0xa7ac, 3, call dword [byte esi + 0x30] ; VA=0069B7C9
c3_at 0xa7af, 5, mov ecx, strict dword 0x6af5f0 ; VA=0069B7CC
c3_at 0xa7b4, 5, mov edx, strict dword 0x6a19d4 ; VA=0069B7D1
c3_at 0xa7b9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B7D6
c3_at 0xa7bb, 2, mov esi, dword [eax] ; VA=0069B7D8
c3_at 0xa7bd, 3, call dword [byte esi + 0x30] ; VA=0069B7DA
c3_at 0xa7c0, 5, mov ecx, strict dword 0x6af610 ; VA=0069B7DD
c3_at 0xa7c5, 5, mov edx, strict dword 0x6a1a34 ; VA=0069B7E2
c3_at 0xa7ca, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B7E7
c3_at 0xa7cc, 2, mov esi, dword [eax] ; VA=0069B7E9
c3_at 0xa7ce, 3, call dword [byte esi + 0x30] ; VA=0069B7EB
c3_at 0xa7d1, 5, mov ecx, strict dword 0x6af644 ; VA=0069B7EE
c3_at 0xa7d6, 5, mov edx, strict dword 0x6a1a84 ; VA=0069B7F3
c3_at 0xa7db, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B7F8
c3_at 0xa7dd, 2, mov esi, dword [eax] ; VA=0069B7FA
c3_at 0xa7df, 3, call dword [byte esi + 0x30] ; VA=0069B7FC
c3_at 0xa7e2, 5, mov ecx, strict dword 0x6af664 ; VA=0069B7FF
c3_at 0xa7e7, 5, mov edx, strict dword 0x6a1ae4 ; VA=0069B804
c3_at 0xa7ec, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B809
c3_at 0xa7ee, 2, mov esi, dword [eax] ; VA=0069B80B
c3_at 0xa7f0, 3, call dword [byte esi + 0x30] ; VA=0069B80D
c3_at 0xa7f3, 5, mov ecx, strict dword 0x6af698 ; VA=0069B810
c3_at 0xa7f8, 5, mov edx, strict dword 0x6a1b34 ; VA=0069B815
c3_at 0xa7fd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B81A
c3_at 0xa7ff, 2, mov esi, dword [eax] ; VA=0069B81C
c3_at 0xa801, 3, call dword [byte esi + 0x30] ; VA=0069B81E
c3_at 0xa804, 5, mov ecx, strict dword 0x6af6c0 ; VA=0069B821
c3_at 0xa809, 5, mov edx, strict dword 0x6a1b94 ; VA=0069B826
c3_at 0xa80e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B82B
c3_at 0xa810, 2, mov esi, dword [eax] ; VA=0069B82D
c3_at 0xa812, 3, call dword [byte esi + 0x30] ; VA=0069B82F
c3_at 0xa815, 5, mov ecx, strict dword 0x6af6e0 ; VA=0069B832
c3_at 0xa81a, 5, mov edx, strict dword 0x6a1be8 ; VA=0069B837
c3_at 0xa81f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B83C
c3_at 0xa821, 2, mov esi, dword [eax] ; VA=0069B83E
c3_at 0xa823, 3, call dword [byte esi + 0x30] ; VA=0069B840
c3_at 0xa826, 5, mov ecx, strict dword 0x6af700 ; VA=0069B843
c3_at 0xa82b, 5, mov edx, strict dword 0x6a1c50 ; VA=0069B848
c3_at 0xa830, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B84D
c3_at 0xa832, 2, mov esi, dword [eax] ; VA=0069B84F
c3_at 0xa834, 3, call dword [byte esi + 0x30] ; VA=0069B851
c3_at 0xa837, 5, mov ecx, strict dword 0x6af720 ; VA=0069B854
c3_at 0xa83c, 5, mov edx, strict dword 0x6a1ca4 ; VA=0069B859
c3_at 0xa841, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B85E
c3_at 0xa843, 2, mov esi, dword [eax] ; VA=0069B860
c3_at 0xa845, 3, call dword [byte esi + 0x30] ; VA=0069B862
c3_at 0xa848, 5, mov ecx, strict dword 0x6af740 ; VA=0069B865
c3_at 0xa84d, 5, mov edx, strict dword 0x6a1d04 ; VA=0069B86A
c3_at 0xa852, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B86F
c3_at 0xa854, 2, mov esi, dword [eax] ; VA=0069B871
c3_at 0xa856, 3, call dword [byte esi + 0x30] ; VA=0069B873
c3_at 0xa859, 5, mov ecx, strict dword 0x6af760 ; VA=0069B876
c3_at 0xa85e, 5, mov edx, strict dword 0x6a1d58 ; VA=0069B87B
c3_at 0xa863, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B880
c3_at 0xa865, 2, mov esi, dword [eax] ; VA=0069B882
c3_at 0xa867, 3, call dword [byte esi + 0x30] ; VA=0069B884
c3_at 0xa86a, 5, mov ecx, strict dword 0x6af780 ; VA=0069B887
c3_at 0xa86f, 5, mov edx, strict dword 0x6a1db8 ; VA=0069B88C
c3_at 0xa874, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B891
c3_at 0xa876, 2, mov esi, dword [eax] ; VA=0069B893
c3_at 0xa878, 3, call dword [byte esi + 0x30] ; VA=0069B895
c3_at 0xa87b, 5, mov ecx, strict dword 0x6af7a0 ; VA=0069B898
c3_at 0xa880, 5, mov edx, strict dword 0x6a1e0c ; VA=0069B89D
c3_at 0xa885, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B8A2
c3_at 0xa887, 2, mov esi, dword [eax] ; VA=0069B8A4
c3_at 0xa889, 3, call dword [byte esi + 0x30] ; VA=0069B8A6
c3_at 0xa88c, 5, mov ecx, strict dword 0x6af7c0 ; VA=0069B8A9
c3_at 0xa891, 5, mov edx, strict dword 0x6a1e6c ; VA=0069B8AE
c3_at 0xa896, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B8B3
c3_at 0xa898, 2, mov esi, dword [eax] ; VA=0069B8B5
c3_at 0xa89a, 3, call dword [byte esi + 0x30] ; VA=0069B8B7
c3_at 0xa89d, 5, mov ecx, strict dword 0x6af7e0 ; VA=0069B8BA
c3_at 0xa8a2, 5, mov edx, strict dword 0x6a1ec0 ; VA=0069B8BF
c3_at 0xa8a7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B8C4
c3_at 0xa8a9, 2, mov esi, dword [eax] ; VA=0069B8C6
c3_at 0xa8ab, 3, call dword [byte esi + 0x30] ; VA=0069B8C8
c3_at 0xa8ae, 5, mov ecx, strict dword 0x6af800 ; VA=0069B8CB
c3_at 0xa8b3, 5, mov edx, strict dword 0x6a1f20 ; VA=0069B8D0
c3_at 0xa8b8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B8D5
c3_at 0xa8ba, 2, mov esi, dword [eax] ; VA=0069B8D7
c3_at 0xa8bc, 3, call dword [byte esi + 0x30] ; VA=0069B8D9
c3_at 0xa8bf, 5, mov ecx, strict dword 0x6af820 ; VA=0069B8DC
c3_at 0xa8c4, 5, mov edx, strict dword 0x6a1f70 ; VA=0069B8E1
c3_at 0xa8c9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B8E6
c3_at 0xa8cb, 2, mov esi, dword [eax] ; VA=0069B8E8
c3_at 0xa8cd, 3, call dword [byte esi + 0x30] ; VA=0069B8EA
c3_at 0xa8d0, 5, mov ecx, strict dword 0x6af840 ; VA=0069B8ED
c3_at 0xa8d5, 5, mov edx, strict dword 0x6a1fcc ; VA=0069B8F2
c3_at 0xa8da, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B8F7
c3_at 0xa8dc, 2, mov esi, dword [eax] ; VA=0069B8F9
c3_at 0xa8de, 3, call dword [byte esi + 0x30] ; VA=0069B8FB
c3_at 0xa8e1, 5, mov ecx, strict dword 0x6af864 ; VA=0069B8FE
c3_at 0xa8e6, 5, mov edx, strict dword 0x6a2004 ; VA=0069B903
c3_at 0xa8eb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B908
c3_at 0xa8ed, 2, mov esi, dword [eax] ; VA=0069B90A
c3_at 0xa8ef, 3, call dword [byte esi + 0x30] ; VA=0069B90C
c3_at 0xa8f2, 5, mov ecx, strict dword 0x6af888 ; VA=0069B90F
c3_at 0xa8f7, 5, mov edx, strict dword 0x6a2034 ; VA=0069B914
c3_at 0xa8fc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B919
c3_at 0xa8fe, 2, mov esi, dword [eax] ; VA=0069B91B
c3_at 0xa900, 3, call dword [byte esi + 0x30] ; VA=0069B91D
c3_at 0xa903, 5, mov ecx, strict dword 0x6af8bc ; VA=0069B920
c3_at 0xa908, 5, mov edx, strict dword 0x6a205c ; VA=0069B925
c3_at 0xa90d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B92A
c3_at 0xa90f, 2, mov esi, dword [eax] ; VA=0069B92C
c3_at 0xa911, 3, call dword [byte esi + 0x30] ; VA=0069B92E
c3_at 0xa914, 5, mov ecx, strict dword 0x6af8d8 ; VA=0069B931
c3_at 0xa919, 5, mov edx, strict dword 0x6a2088 ; VA=0069B936
c3_at 0xa91e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B93B
c3_at 0xa920, 2, mov esi, dword [eax] ; VA=0069B93D
c3_at 0xa922, 3, call dword [byte esi + 0x30] ; VA=0069B93F
c3_at 0xa925, 5, mov ecx, strict dword 0x6af8fc ; VA=0069B942
c3_at 0xa92a, 5, mov edx, strict dword 0x6a20c8 ; VA=0069B947
c3_at 0xa92f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B94C
c3_at 0xa931, 2, mov esi, dword [eax] ; VA=0069B94E
c3_at 0xa933, 3, call dword [byte esi + 0x30] ; VA=0069B950
c3_at 0xa936, 5, mov ecx, strict dword 0x6af918 ; VA=0069B953
c3_at 0xa93b, 5, mov edx, strict dword 0x6a20fc ; VA=0069B958
c3_at 0xa940, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B95D
c3_at 0xa942, 2, mov esi, dword [eax] ; VA=0069B95F
c3_at 0xa944, 3, call dword [byte esi + 0x30] ; VA=0069B961
c3_at 0xa947, 5, mov ecx, strict dword 0x6af940 ; VA=0069B964
c3_at 0xa94c, 5, mov edx, strict dword 0x6a2134 ; VA=0069B969
c3_at 0xa951, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B96E
c3_at 0xa953, 2, mov esi, dword [eax] ; VA=0069B970
c3_at 0xa955, 3, call dword [byte esi + 0x30] ; VA=0069B972
c3_at 0xa958, 5, mov ecx, strict dword 0x6af95c ; VA=0069B975
c3_at 0xa95d, 5, mov edx, strict dword 0x6a2164 ; VA=0069B97A
c3_at 0xa962, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B97F
c3_at 0xa964, 2, mov esi, dword [eax] ; VA=0069B981
c3_at 0xa966, 3, call dword [byte esi + 0x30] ; VA=0069B983
c3_at 0xa969, 5, mov ecx, strict dword 0x6af984 ; VA=0069B986
c3_at 0xa96e, 5, mov edx, strict dword 0x6a21a0 ; VA=0069B98B
c3_at 0xa973, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B990
c3_at 0xa975, 2, mov esi, dword [eax] ; VA=0069B992
c3_at 0xa977, 3, call dword [byte esi + 0x30] ; VA=0069B994
c3_at 0xa97a, 5, mov ecx, strict dword 0x6af9a0 ; VA=0069B997
c3_at 0xa97f, 5, mov edx, strict dword 0x6a21d0 ; VA=0069B99C
c3_at 0xa984, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B9A1
c3_at 0xa986, 2, mov esi, dword [eax] ; VA=0069B9A3
c3_at 0xa988, 3, call dword [byte esi + 0x30] ; VA=0069B9A5
c3_at 0xa98b, 5, mov ecx, strict dword 0x6af9b4 ; VA=0069B9A8
c3_at 0xa990, 5, mov edx, strict dword 0x6a2210 ; VA=0069B9AD
c3_at 0xa995, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B9B2
c3_at 0xa997, 2, mov esi, dword [eax] ; VA=0069B9B4
c3_at 0xa999, 3, call dword [byte esi + 0x30] ; VA=0069B9B6
c3_at 0xa99c, 5, mov ecx, strict dword 0x6af9c0 ; VA=0069B9B9
c3_at 0xa9a1, 5, mov edx, strict dword 0x6a2248 ; VA=0069B9BE
c3_at 0xa9a6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B9C3
c3_at 0xa9a8, 2, mov esi, dword [eax] ; VA=0069B9C5
c3_at 0xa9aa, 3, call dword [byte esi + 0x30] ; VA=0069B9C7
c3_at 0xa9ad, 5, mov ecx, strict dword 0x6afa1c ; VA=0069B9CA
c3_at 0xa9b2, 5, mov edx, strict dword 0x6a2290 ; VA=0069B9CF
c3_at 0xa9b7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B9D4
c3_at 0xa9b9, 2, mov esi, dword [eax] ; VA=0069B9D6
c3_at 0xa9bb, 3, call dword [byte esi + 0x30] ; VA=0069B9D8
c3_at 0xa9be, 5, mov ecx, strict dword 0x6afa78 ; VA=0069B9DB
c3_at 0xa9c3, 5, mov edx, strict dword 0x6a22c8 ; VA=0069B9E0
c3_at 0xa9c8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B9E5
c3_at 0xa9ca, 2, mov esi, dword [eax] ; VA=0069B9E7
c3_at 0xa9cc, 3, call dword [byte esi + 0x30] ; VA=0069B9E9
c3_at 0xa9cf, 5, mov ecx, strict dword 0x6afabc ; VA=0069B9EC
c3_at 0xa9d4, 5, mov edx, strict dword 0x6a2314 ; VA=0069B9F1
c3_at 0xa9d9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069B9F6
c3_at 0xa9db, 2, mov esi, dword [eax] ; VA=0069B9F8
c3_at 0xa9dd, 3, call dword [byte esi + 0x30] ; VA=0069B9FA
c3_at 0xa9e0, 5, mov ecx, strict dword 0x6afafc ; VA=0069B9FD
c3_at 0xa9e5, 5, mov edx, strict dword 0x6a2350 ; VA=0069BA02
c3_at 0xa9ea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BA07
c3_at 0xa9ec, 2, mov esi, dword [eax] ; VA=0069BA09
c3_at 0xa9ee, 3, call dword [byte esi + 0x30] ; VA=0069BA0B
c3_at 0xa9f1, 5, mov ecx, strict dword 0x6afb20 ; VA=0069BA0E
c3_at 0xa9f6, 5, mov edx, strict dword 0x6a237c ; VA=0069BA13
c3_at 0xa9fb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BA18
c3_at 0xa9fd, 2, mov esi, dword [eax] ; VA=0069BA1A
c3_at 0xa9ff, 3, call dword [byte esi + 0x30] ; VA=0069BA1C
c3_at 0xaa02, 5, mov ecx, strict dword 0x6afb48 ; VA=0069BA1F
c3_at 0xaa07, 5, mov edx, strict dword 0x6a23b0 ; VA=0069BA24
c3_at 0xaa0c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BA29
c3_at 0xaa0e, 2, mov esi, dword [eax] ; VA=0069BA2B
c3_at 0xaa10, 3, call dword [byte esi + 0x30] ; VA=0069BA2D
c3_at 0xaa13, 5, mov ecx, strict dword 0x6afb6c ; VA=0069BA30
c3_at 0xaa18, 5, mov edx, strict dword 0x6a23dc ; VA=0069BA35
c3_at 0xaa1d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BA3A
c3_at 0xaa1f, 2, mov esi, dword [eax] ; VA=0069BA3C
c3_at 0xaa21, 3, call dword [byte esi + 0x30] ; VA=0069BA3E
c3_at 0xaa24, 5, mov ecx, strict dword 0x6afb94 ; VA=0069BA41
c3_at 0xaa29, 5, mov edx, strict dword 0x6a2410 ; VA=0069BA46
c3_at 0xaa2e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BA4B
c3_at 0xaa30, 2, mov esi, dword [eax] ; VA=0069BA4D
c3_at 0xaa32, 3, call dword [byte esi + 0x30] ; VA=0069BA4F
c3_at 0xaa35, 5, mov ecx, strict dword 0x6afbb8 ; VA=0069BA52
c3_at 0xaa3a, 5, mov edx, strict dword 0x6a243c ; VA=0069BA57
c3_at 0xaa3f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BA5C
c3_at 0xaa41, 2, mov esi, dword [eax] ; VA=0069BA5E
c3_at 0xaa43, 3, call dword [byte esi + 0x30] ; VA=0069BA60
c3_at 0xaa46, 5, mov ecx, strict dword 0x6afbe0 ; VA=0069BA63
c3_at 0xaa4b, 5, mov edx, strict dword 0x6a2470 ; VA=0069BA68
c3_at 0xaa50, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BA6D
c3_at 0xaa52, 2, mov esi, dword [eax] ; VA=0069BA6F
c3_at 0xaa54, 3, call dword [byte esi + 0x30] ; VA=0069BA71
c3_at 0xaa57, 5, mov ecx, strict dword 0x6afc54 ; VA=0069BA74
c3_at 0xaa5c, 5, mov edx, strict dword 0x6a24b0 ; VA=0069BA79
c3_at 0xaa61, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BA7E
c3_at 0xaa63, 2, mov esi, dword [eax] ; VA=0069BA80
c3_at 0xaa65, 3, call dword [byte esi + 0x30] ; VA=0069BA82
c3_at 0xaa68, 5, mov ecx, strict dword 0x6afc8c ; VA=0069BA85
c3_at 0xaa6d, 5, mov edx, strict dword 0x6a24e8 ; VA=0069BA8A
c3_at 0xaa72, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BA8F
c3_at 0xaa74, 2, mov esi, dword [eax] ; VA=0069BA91
c3_at 0xaa76, 3, call dword [byte esi + 0x30] ; VA=0069BA93
c3_at 0xaa79, 5, mov ecx, strict dword 0x6afcd8 ; VA=0069BA96
c3_at 0xaa7e, 5, mov edx, strict dword 0x6a2520 ; VA=0069BA9B
c3_at 0xaa83, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BAA0
c3_at 0xaa85, 2, mov esi, dword [eax] ; VA=0069BAA2
c3_at 0xaa87, 3, call dword [byte esi + 0x30] ; VA=0069BAA4
c3_at 0xaa8a, 5, mov ecx, strict dword 0x6afd20 ; VA=0069BAA7
c3_at 0xaa8f, 5, mov edx, strict dword 0x6a254c ; VA=0069BAAC
c3_at 0xaa94, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BAB1
c3_at 0xaa96, 2, mov esi, dword [eax] ; VA=0069BAB3
c3_at 0xaa98, 3, call dword [byte esi + 0x30] ; VA=0069BAB5
c3_at 0xaa9b, 5, mov ecx, strict dword 0x6afd58 ; VA=0069BAB8
c3_at 0xaaa0, 5, mov edx, strict dword 0x6a2580 ; VA=0069BABD
c3_at 0xaaa5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BAC2
c3_at 0xaaa7, 2, mov esi, dword [eax] ; VA=0069BAC4
c3_at 0xaaa9, 3, call dword [byte esi + 0x30] ; VA=0069BAC6
c3_at 0xaaac, 5, mov ecx, strict dword 0x6afda4 ; VA=0069BAC9
c3_at 0xaab1, 5, mov edx, strict dword 0x6a25a8 ; VA=0069BACE
c3_at 0xaab6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BAD3
c3_at 0xaab8, 2, mov esi, dword [eax] ; VA=0069BAD5
c3_at 0xaaba, 3, call dword [byte esi + 0x30] ; VA=0069BAD7
c3_at 0xaabd, 5, mov ecx, strict dword 0x6afdc8 ; VA=0069BADA
c3_at 0xaac2, 5, mov edx, strict dword 0x6a25dc ; VA=0069BADF
c3_at 0xaac7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BAE4
c3_at 0xaac9, 2, mov esi, dword [eax] ; VA=0069BAE6
c3_at 0xaacb, 3, call dword [byte esi + 0x30] ; VA=0069BAE8
c3_at 0xaace, 5, mov ecx, strict dword 0x6afe80 ; VA=0069BAEB
c3_at 0xaad3, 5, mov edx, strict dword 0x6a2644 ; VA=0069BAF0
c3_at 0xaad8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BAF5
c3_at 0xaada, 2, mov esi, dword [eax] ; VA=0069BAF7
c3_at 0xaadc, 3, call dword [byte esi + 0x30] ; VA=0069BAF9
c3_at 0xaadf, 5, mov ecx, strict dword 0x6afef4 ; VA=0069BAFC
c3_at 0xaae4, 5, mov edx, strict dword 0x6a2688 ; VA=0069BB01
c3_at 0xaae9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BB06
c3_at 0xaaeb, 2, mov esi, dword [eax] ; VA=0069BB08
c3_at 0xaaed, 3, call dword [byte esi + 0x30] ; VA=0069BB0A
c3_at 0xaaf0, 5, mov ecx, strict dword 0x6b0268 ; VA=0069BB0D
c3_at 0xaaf5, 5, mov edx, strict dword 0x6a26e0 ; VA=0069BB12
c3_at 0xaafa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BB17
c3_at 0xaafc, 2, mov esi, dword [eax] ; VA=0069BB19
c3_at 0xaafe, 3, call dword [byte esi + 0x30] ; VA=0069BB1B
c3_at 0xab01, 5, mov ecx, strict dword 0x6b04cc ; VA=0069BB1E
c3_at 0xab06, 5, mov edx, strict dword 0x6a2734 ; VA=0069BB23
c3_at 0xab0b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BB28
c3_at 0xab0d, 2, mov esi, dword [eax] ; VA=0069BB2A
c3_at 0xab0f, 3, call dword [byte esi + 0x30] ; VA=0069BB2C
c3_at 0xab12, 5, mov ecx, strict dword 0x6b0738 ; VA=0069BB2F
c3_at 0xab17, 5, mov edx, strict dword 0x6a2784 ; VA=0069BB34
c3_at 0xab1c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BB39
c3_at 0xab1e, 2, mov esi, dword [eax] ; VA=0069BB3B
c3_at 0xab20, 3, call dword [byte esi + 0x30] ; VA=0069BB3D
c3_at 0xab23, 5, mov ecx, strict dword 0x6b09a4 ; VA=0069BB40
c3_at 0xab28, 5, mov edx, strict dword 0x6a27d4 ; VA=0069BB45
c3_at 0xab2d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BB4A
c3_at 0xab2f, 2, mov esi, dword [eax] ; VA=0069BB4C
c3_at 0xab31, 3, call dword [byte esi + 0x30] ; VA=0069BB4E
c3_at 0xab34, 5, mov ecx, strict dword 0x6b0c6c ; VA=0069BB51
c3_at 0xab39, 5, mov edx, strict dword 0x6a2838 ; VA=0069BB56
c3_at 0xab3e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BB5B
c3_at 0xab40, 2, mov esi, dword [eax] ; VA=0069BB5D
c3_at 0xab42, 3, call dword [byte esi + 0x30] ; VA=0069BB5F
c3_at 0xab45, 5, mov ecx, strict dword 0x6b10ac ; VA=0069BB62
c3_at 0xab4a, 5, mov edx, strict dword 0x6a288c ; VA=0069BB67
c3_at 0xab4f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BB6C
c3_at 0xab51, 2, mov esi, dword [eax] ; VA=0069BB6E
c3_at 0xab53, 3, call dword [byte esi + 0x30] ; VA=0069BB70
c3_at 0xab56, 5, mov ecx, strict dword 0x6b1254 ; VA=0069BB73
c3_at 0xab5b, 5, mov edx, strict dword 0x6a28e4 ; VA=0069BB78
c3_at 0xab60, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BB7D
c3_at 0xab62, 2, mov esi, dword [eax] ; VA=0069BB7F
c3_at 0xab64, 3, call dword [byte esi + 0x30] ; VA=0069BB81
c3_at 0xab67, 5, mov ecx, strict dword 0x6b1434 ; VA=0069BB84
c3_at 0xab6c, 5, mov edx, strict dword 0x6a2938 ; VA=0069BB89
c3_at 0xab71, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BB8E
c3_at 0xab73, 2, mov esi, dword [eax] ; VA=0069BB90
c3_at 0xab75, 3, call dword [byte esi + 0x30] ; VA=0069BB92
c3_at 0xab78, 5, mov ecx, strict dword 0x6b1614 ; VA=0069BB95
c3_at 0xab7d, 5, mov edx, strict dword 0x6a298c ; VA=0069BB9A
c3_at 0xab82, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BB9F
c3_at 0xab84, 2, mov esi, dword [eax] ; VA=0069BBA1
c3_at 0xab86, 3, call dword [byte esi + 0x30] ; VA=0069BBA3
c3_at 0xab89, 5, mov ecx, strict dword 0x6b189c ; VA=0069BBA6
c3_at 0xab8e, 5, mov edx, strict dword 0x6a29f4 ; VA=0069BBAB
c3_at 0xab93, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BBB0
c3_at 0xab95, 2, mov esi, dword [eax] ; VA=0069BBB2
c3_at 0xab97, 3, call dword [byte esi + 0x30] ; VA=0069BBB4
c3_at 0xab9a, 5, mov ecx, strict dword 0x6b18cc ; VA=0069BBB7
c3_at 0xab9f, 5, mov edx, strict dword 0x6a2a44 ; VA=0069BBBC
c3_at 0xaba4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BBC1
c3_at 0xaba6, 2, mov esi, dword [eax] ; VA=0069BBC3
c3_at 0xaba8, 3, call dword [byte esi + 0x30] ; VA=0069BBC5
c3_at 0xabab, 5, mov ecx, strict dword 0x6b1980 ; VA=0069BBC8
c3_at 0xabb0, 5, mov edx, strict dword 0x6a2aa8 ; VA=0069BBCD
c3_at 0xabb5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BBD2
c3_at 0xabb7, 2, mov esi, dword [eax] ; VA=0069BBD4
c3_at 0xabb9, 3, call dword [byte esi + 0x30] ; VA=0069BBD6
c3_at 0xabbc, 5, mov ecx, strict dword 0x6b1a0c ; VA=0069BBD9
c3_at 0xabc1, 5, mov edx, strict dword 0x6a2b10 ; VA=0069BBDE
c3_at 0xabc6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BBE3
c3_at 0xabc8, 2, mov esi, dword [eax] ; VA=0069BBE5
c3_at 0xabca, 3, call dword [byte esi + 0x30] ; VA=0069BBE7
c3_at 0xabcd, 5, mov ecx, strict dword 0x6b1a60 ; VA=0069BBEA
c3_at 0xabd2, 5, mov edx, strict dword 0x6a2b68 ; VA=0069BBEF
c3_at 0xabd7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BBF4
c3_at 0xabd9, 2, mov esi, dword [eax] ; VA=0069BBF6
c3_at 0xabdb, 3, call dword [byte esi + 0x30] ; VA=0069BBF8
c3_at 0xabde, 5, mov ecx, strict dword 0x6b1ae0 ; VA=0069BBFB
c3_at 0xabe3, 5, mov edx, strict dword 0x6a2c58 ; VA=0069BC00
c3_at 0xabe8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BC05
c3_at 0xabea, 2, mov esi, dword [eax] ; VA=0069BC07
c3_at 0xabec, 3, call dword [byte esi + 0x30] ; VA=0069BC09
c3_at 0xabef, 5, mov ecx, strict dword 0x6b1b10 ; VA=0069BC0C
c3_at 0xabf4, 5, mov edx, strict dword 0x6a2c9c ; VA=0069BC11
c3_at 0xabf9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BC16
c3_at 0xabfb, 2, mov esi, dword [eax] ; VA=0069BC18
c3_at 0xabfd, 3, call dword [byte esi + 0x30] ; VA=0069BC1A
c3_at 0xac00, 5, mov ecx, strict dword 0x6b1b1c ; VA=0069BC1D
c3_at 0xac05, 5, mov edx, strict dword 0x6a2cd0 ; VA=0069BC22
c3_at 0xac0a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BC27
c3_at 0xac0c, 2, mov esi, dword [eax] ; VA=0069BC29
c3_at 0xac0e, 3, call dword [byte esi + 0x30] ; VA=0069BC2B
c3_at 0xac11, 5, mov ecx, strict dword 0x6b1bec ; VA=0069BC2E
c3_at 0xac16, 5, mov edx, strict dword 0x6a2d1c ; VA=0069BC33
c3_at 0xac1b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BC38
c3_at 0xac1d, 2, mov esi, dword [eax] ; VA=0069BC3A
c3_at 0xac1f, 3, call dword [byte esi + 0x30] ; VA=0069BC3C
c3_at 0xac22, 5, mov ecx, strict dword 0x6b1c48 ; VA=0069BC3F
c3_at 0xac27, 5, mov edx, strict dword 0x6a2d94 ; VA=0069BC44
c3_at 0xac2c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BC49
c3_at 0xac2e, 2, mov esi, dword [eax] ; VA=0069BC4B
c3_at 0xac30, 3, call dword [byte esi + 0x30] ; VA=0069BC4D
c3_at 0xac33, 5, mov ecx, strict dword 0x6b1c8c ; VA=0069BC50
c3_at 0xac38, 5, mov edx, strict dword 0x6a2e04 ; VA=0069BC55
c3_at 0xac3d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BC5A
c3_at 0xac3f, 2, mov esi, dword [eax] ; VA=0069BC5C
c3_at 0xac41, 3, call dword [byte esi + 0x30] ; VA=0069BC5E
c3_at 0xac44, 5, mov ecx, strict dword 0x6b1cd4 ; VA=0069BC61
c3_at 0xac49, 5, mov edx, strict dword 0x6a2e78 ; VA=0069BC66
c3_at 0xac4e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BC6B
c3_at 0xac50, 2, mov esi, dword [eax] ; VA=0069BC6D
c3_at 0xac52, 3, call dword [byte esi + 0x30] ; VA=0069BC6F
c3_at 0xac55, 5, mov ecx, strict dword 0x6b1d0c ; VA=0069BC72
c3_at 0xac5a, 5, mov edx, strict dword 0x6a2ec8 ; VA=0069BC77
c3_at 0xac5f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BC7C
c3_at 0xac61, 2, mov esi, dword [eax] ; VA=0069BC7E
c3_at 0xac63, 3, call dword [byte esi + 0x30] ; VA=0069BC80
c3_at 0xac66, 5, mov ecx, strict dword 0x6b1d50 ; VA=0069BC83
c3_at 0xac6b, 5, mov edx, strict dword 0x6a2f08 ; VA=0069BC88
c3_at 0xac70, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BC8D
c3_at 0xac72, 2, mov esi, dword [eax] ; VA=0069BC8F
c3_at 0xac74, 3, call dword [byte esi + 0x30] ; VA=0069BC91
c3_at 0xac77, 5, mov ecx, strict dword 0x6b1d84 ; VA=0069BC94
c3_at 0xac7c, 5, mov edx, strict dword 0x6a2f44 ; VA=0069BC99
c3_at 0xac81, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BC9E
c3_at 0xac83, 2, mov esi, dword [eax] ; VA=0069BCA0
c3_at 0xac85, 3, call dword [byte esi + 0x30] ; VA=0069BCA2
c3_at 0xac88, 5, mov ecx, strict dword 0x6b1df8 ; VA=0069BCA5
c3_at 0xac8d, 5, mov edx, strict dword 0x6a2f80 ; VA=0069BCAA
c3_at 0xac92, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BCAF
c3_at 0xac94, 2, mov esi, dword [eax] ; VA=0069BCB1
c3_at 0xac96, 3, call dword [byte esi + 0x30] ; VA=0069BCB3
c3_at 0xac99, 5, mov ecx, strict dword 0x6b2048 ; VA=0069BCB6
c3_at 0xac9e, 5, mov edx, strict dword 0x6a2fbc ; VA=0069BCBB
c3_at 0xaca3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BCC0
c3_at 0xaca5, 2, mov esi, dword [eax] ; VA=0069BCC2
c3_at 0xaca7, 3, call dword [byte esi + 0x30] ; VA=0069BCC4
c3_at 0xacaa, 5, mov ecx, strict dword 0x6b2284 ; VA=0069BCC7
c3_at 0xacaf, 5, mov edx, strict dword 0x6a300c ; VA=0069BCCC
c3_at 0xacb4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BCD1
c3_at 0xacb6, 2, mov esi, dword [eax] ; VA=0069BCD3
c3_at 0xacb8, 3, call dword [byte esi + 0x30] ; VA=0069BCD5
c3_at 0xacbb, 5, mov ecx, strict dword 0x6b22f0 ; VA=0069BCD8
c3_at 0xacc0, 5, mov edx, strict dword 0x6a3050 ; VA=0069BCDD
c3_at 0xacc5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BCE2
c3_at 0xacc7, 2, mov esi, dword [eax] ; VA=0069BCE4
c3_at 0xacc9, 3, call dword [byte esi + 0x30] ; VA=0069BCE6
c3_at 0xaccc, 5, mov ecx, strict dword 0x6b23ec ; VA=0069BCE9
c3_at 0xacd1, 5, mov edx, strict dword 0x6a30ac ; VA=0069BCEE
c3_at 0xacd6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BCF3
c3_at 0xacd8, 2, mov esi, dword [eax] ; VA=0069BCF5
c3_at 0xacda, 3, call dword [byte esi + 0x30] ; VA=0069BCF7
c3_at 0xacdd, 5, mov ecx, strict dword 0x6b2464 ; VA=0069BCFA
c3_at 0xace2, 5, mov edx, strict dword 0x6a30ec ; VA=0069BCFF
c3_at 0xace7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BD04
c3_at 0xace9, 2, mov esi, dword [eax] ; VA=0069BD06
c3_at 0xaceb, 3, call dword [byte esi + 0x30] ; VA=0069BD08
c3_at 0xacee, 5, mov ecx, strict dword 0x6b2484 ; VA=0069BD0B
c3_at 0xacf3, 5, mov edx, strict dword 0x6a3114 ; VA=0069BD10
c3_at 0xacf8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BD15
c3_at 0xacfa, 2, mov esi, dword [eax] ; VA=0069BD17
c3_at 0xacfc, 3, call dword [byte esi + 0x30] ; VA=0069BD19
c3_at 0xacff, 5, mov ecx, strict dword 0x6b24a8 ; VA=0069BD1C
c3_at 0xad04, 5, mov edx, strict dword 0x6a313c ; VA=0069BD21
c3_at 0xad09, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BD26
c3_at 0xad0b, 2, mov esi, dword [eax] ; VA=0069BD28
c3_at 0xad0d, 3, call dword [byte esi + 0x30] ; VA=0069BD2A
c3_at 0xad10, 5, mov ecx, strict dword 0x6b2574 ; VA=0069BD2D
c3_at 0xad15, 5, mov edx, strict dword 0x6a31ac ; VA=0069BD32
c3_at 0xad1a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BD37
c3_at 0xad1c, 2, mov esi, dword [eax] ; VA=0069BD39
c3_at 0xad1e, 3, call dword [byte esi + 0x30] ; VA=0069BD3B
c3_at 0xad21, 5, mov ecx, strict dword 0x6b25e0 ; VA=0069BD3E
c3_at 0xad26, 5, mov edx, strict dword 0x6a3214 ; VA=0069BD43
c3_at 0xad2b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BD48
c3_at 0xad2d, 2, mov esi, dword [eax] ; VA=0069BD4A
c3_at 0xad2f, 3, call dword [byte esi + 0x30] ; VA=0069BD4C
c3_at 0xad32, 5, mov ecx, strict dword 0x6b26b8 ; VA=0069BD4F
c3_at 0xad37, 5, mov edx, strict dword 0x6a326c ; VA=0069BD54
c3_at 0xad3c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BD59
c3_at 0xad3e, 2, mov esi, dword [eax] ; VA=0069BD5B
c3_at 0xad40, 3, call dword [byte esi + 0x30] ; VA=0069BD5D
c3_at 0xad43, 5, mov ecx, strict dword 0x6b27a0 ; VA=0069BD60
c3_at 0xad48, 5, mov edx, strict dword 0x6a32e0 ; VA=0069BD65
c3_at 0xad4d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BD6A
c3_at 0xad4f, 2, mov esi, dword [eax] ; VA=0069BD6C
c3_at 0xad51, 3, call dword [byte esi + 0x30] ; VA=0069BD6E
c3_at 0xad54, 5, mov ecx, strict dword 0x6b27e4 ; VA=0069BD71
c3_at 0xad59, 5, mov edx, strict dword 0x6a3328 ; VA=0069BD76
c3_at 0xad5e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BD7B
c3_at 0xad60, 2, mov esi, dword [eax] ; VA=0069BD7D
c3_at 0xad62, 3, call dword [byte esi + 0x30] ; VA=0069BD7F
c3_at 0xad65, 5, mov ecx, strict dword 0x6b2814 ; VA=0069BD82
c3_at 0xad6a, 5, mov edx, strict dword 0x6a3368 ; VA=0069BD87
c3_at 0xad6f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BD8C
c3_at 0xad71, 2, mov esi, dword [eax] ; VA=0069BD8E
c3_at 0xad73, 3, call dword [byte esi + 0x30] ; VA=0069BD90
c3_at 0xad76, 5, mov ecx, strict dword 0x6b2844 ; VA=0069BD93
c3_at 0xad7b, 5, mov edx, strict dword 0x6a33b0 ; VA=0069BD98
c3_at 0xad80, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BD9D
c3_at 0xad82, 2, mov esi, dword [eax] ; VA=0069BD9F
c3_at 0xad84, 3, call dword [byte esi + 0x30] ; VA=0069BDA1
c3_at 0xad87, 5, mov ecx, strict dword 0x6b2878 ; VA=0069BDA4
c3_at 0xad8c, 5, mov edx, strict dword 0x6a33dc ; VA=0069BDA9
c3_at 0xad91, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BDAE
c3_at 0xad93, 2, mov esi, dword [eax] ; VA=0069BDB0
c3_at 0xad95, 3, call dword [byte esi + 0x30] ; VA=0069BDB2
c3_at 0xad98, 5, mov ecx, strict dword 0x6b28d8 ; VA=0069BDB5
c3_at 0xad9d, 5, mov edx, strict dword 0x6a3474 ; VA=0069BDBA
c3_at 0xada2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BDBF
c3_at 0xada4, 2, mov esi, dword [eax] ; VA=0069BDC1
c3_at 0xada6, 3, call dword [byte esi + 0x30] ; VA=0069BDC3
c3_at 0xada9, 5, mov ecx, strict dword 0x6b2930 ; VA=0069BDC6
c3_at 0xadae, 5, mov edx, strict dword 0x6a34f0 ; VA=0069BDCB
c3_at 0xadb3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BDD0
c3_at 0xadb5, 2, mov esi, dword [eax] ; VA=0069BDD2
c3_at 0xadb7, 3, call dword [byte esi + 0x30] ; VA=0069BDD4
c3_at 0xadba, 5, mov ecx, strict dword 0x6b2b60 ; VA=0069BDD7
c3_at 0xadbf, 5, mov edx, strict dword 0x6a35bc ; VA=0069BDDC
c3_at 0xadc4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BDE1
c3_at 0xadc6, 2, mov esi, dword [eax] ; VA=0069BDE3
c3_at 0xadc8, 3, call dword [byte esi + 0x30] ; VA=0069BDE5
c3_at 0xadcb, 5, mov ecx, strict dword 0x6b2d98 ; VA=0069BDE8
c3_at 0xadd0, 5, mov edx, strict dword 0x6a36a8 ; VA=0069BDED
c3_at 0xadd5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BDF2
c3_at 0xadd7, 2, mov esi, dword [eax] ; VA=0069BDF4
c3_at 0xadd9, 3, call dword [byte esi + 0x30] ; VA=0069BDF6
c3_at 0xaddc, 5, mov ecx, strict dword 0x6b2dd4 ; VA=0069BDF9
c3_at 0xade1, 5, mov edx, strict dword 0x6a36f4 ; VA=0069BDFE
c3_at 0xade6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BE03
c3_at 0xade8, 2, mov esi, dword [eax] ; VA=0069BE05
c3_at 0xadea, 3, call dword [byte esi + 0x30] ; VA=0069BE07
c3_at 0xaded, 5, mov ecx, strict dword 0x6b2e10 ; VA=0069BE0A
c3_at 0xadf2, 5, mov edx, strict dword 0x6a3740 ; VA=0069BE0F
c3_at 0xadf7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BE14
c3_at 0xadf9, 2, mov esi, dword [eax] ; VA=0069BE16
c3_at 0xadfb, 3, call dword [byte esi + 0x30] ; VA=0069BE18
c3_at 0xadfe, 5, mov ecx, strict dword 0x6b2e54 ; VA=0069BE1B
c3_at 0xae03, 5, mov edx, strict dword 0x6a379c ; VA=0069BE20
c3_at 0xae08, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BE25
c3_at 0xae0a, 2, mov esi, dword [eax] ; VA=0069BE27
c3_at 0xae0c, 3, call dword [byte esi + 0x30] ; VA=0069BE29
c3_at 0xae0f, 5, mov ecx, strict dword 0x6b2e9c ; VA=0069BE2C
c3_at 0xae14, 5, mov edx, strict dword 0x6a37e4 ; VA=0069BE31
c3_at 0xae19, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BE36
c3_at 0xae1b, 2, mov esi, dword [eax] ; VA=0069BE38
c3_at 0xae1d, 3, call dword [byte esi + 0x30] ; VA=0069BE3A
c3_at 0xae20, 5, mov ecx, strict dword 0x6b2ee4 ; VA=0069BE3D
c3_at 0xae25, 5, mov edx, strict dword 0x6a382c ; VA=0069BE42
c3_at 0xae2a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BE47
c3_at 0xae2c, 2, mov esi, dword [eax] ; VA=0069BE49
c3_at 0xae2e, 3, call dword [byte esi + 0x30] ; VA=0069BE4B
c3_at 0xae31, 5, mov ecx, strict dword 0x6b2f24 ; VA=0069BE4E
c3_at 0xae36, 5, mov edx, strict dword 0x6a3878 ; VA=0069BE53
c3_at 0xae3b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BE58
c3_at 0xae3d, 2, mov esi, dword [eax] ; VA=0069BE5A
c3_at 0xae3f, 3, call dword [byte esi + 0x30] ; VA=0069BE5C
c3_at 0xae42, 5, mov ecx, strict dword 0x6b2f64 ; VA=0069BE5F
c3_at 0xae47, 5, mov edx, strict dword 0x6a38c8 ; VA=0069BE64
c3_at 0xae4c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BE69
c3_at 0xae4e, 2, mov esi, dword [eax] ; VA=0069BE6B
c3_at 0xae50, 3, call dword [byte esi + 0x30] ; VA=0069BE6D
c3_at 0xae53, 5, mov ecx, strict dword 0x6b2f9c ; VA=0069BE70
c3_at 0xae58, 5, mov edx, strict dword 0x6a390c ; VA=0069BE75
c3_at 0xae5d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BE7A
c3_at 0xae5f, 2, mov esi, dword [eax] ; VA=0069BE7C
c3_at 0xae61, 3, call dword [byte esi + 0x30] ; VA=0069BE7E
c3_at 0xae64, 5, mov ecx, strict dword 0x6b3010 ; VA=0069BE81
c3_at 0xae69, 5, mov edx, strict dword 0x6a3944 ; VA=0069BE86
c3_at 0xae6e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BE8B
c3_at 0xae70, 2, mov esi, dword [eax] ; VA=0069BE8D
c3_at 0xae72, 3, call dword [byte esi + 0x30] ; VA=0069BE8F
c3_at 0xae75, 5, mov ecx, strict dword 0x6b3044 ; VA=0069BE92
c3_at 0xae7a, 5, mov edx, strict dword 0x6a39a4 ; VA=0069BE97
c3_at 0xae7f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BE9C
c3_at 0xae81, 2, mov esi, dword [eax] ; VA=0069BE9E
c3_at 0xae83, 3, call dword [byte esi + 0x30] ; VA=0069BEA0
c3_at 0xae86, 5, mov ecx, strict dword 0x6b307c ; VA=0069BEA3
c3_at 0xae8b, 5, mov edx, strict dword 0x6a3a18 ; VA=0069BEA8
c3_at 0xae90, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BEAD
c3_at 0xae92, 2, mov esi, dword [eax] ; VA=0069BEAF
c3_at 0xae94, 3, call dword [byte esi + 0x30] ; VA=0069BEB1
c3_at 0xae97, 5, mov ecx, strict dword 0x6b30b4 ; VA=0069BEB4
c3_at 0xae9c, 5, mov edx, strict dword 0x6a3a8c ; VA=0069BEB9
c3_at 0xaea1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BEBE
c3_at 0xaea3, 2, mov esi, dword [eax] ; VA=0069BEC0
c3_at 0xaea5, 3, call dword [byte esi + 0x30] ; VA=0069BEC2
c3_at 0xaea8, 5, mov ecx, strict dword 0x6b30ec ; VA=0069BEC5
c3_at 0xaead, 5, mov edx, strict dword 0x6a3b08 ; VA=0069BECA
c3_at 0xaeb2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BECF
c3_at 0xaeb4, 2, mov esi, dword [eax] ; VA=0069BED1
c3_at 0xaeb6, 3, call dword [byte esi + 0x30] ; VA=0069BED3
c3_at 0xaeb9, 5, mov ecx, strict dword 0x6b3120 ; VA=0069BED6
c3_at 0xaebe, 5, mov edx, strict dword 0x6a3b68 ; VA=0069BEDB
c3_at 0xaec3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BEE0
c3_at 0xaec5, 2, mov esi, dword [eax] ; VA=0069BEE2
c3_at 0xaec7, 3, call dword [byte esi + 0x30] ; VA=0069BEE4
c3_at 0xaeca, 5, mov ecx, strict dword 0x6b3158 ; VA=0069BEE7
c3_at 0xaecf, 5, mov edx, strict dword 0x6a3be0 ; VA=0069BEEC
c3_at 0xaed4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BEF1
c3_at 0xaed6, 2, mov esi, dword [eax] ; VA=0069BEF3
c3_at 0xaed8, 3, call dword [byte esi + 0x30] ; VA=0069BEF5
c3_at 0xaedb, 5, mov ecx, strict dword 0x6b31c4 ; VA=0069BEF8
c3_at 0xaee0, 5, mov edx, strict dword 0x6a3ca4 ; VA=0069BEFD
c3_at 0xaee5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BF02
c3_at 0xaee7, 2, mov esi, dword [eax] ; VA=0069BF04
c3_at 0xaee9, 3, call dword [byte esi + 0x30] ; VA=0069BF06
c3_at 0xaeec, 5, mov ecx, strict dword 0x6b3300 ; VA=0069BF09
c3_at 0xaef1, 5, mov edx, strict dword 0x6a3ce0 ; VA=0069BF0E
c3_at 0xaef6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BF13
c3_at 0xaef8, 2, mov esi, dword [eax] ; VA=0069BF15
c3_at 0xaefa, 3, call dword [byte esi + 0x30] ; VA=0069BF17
c3_at 0xaefd, 5, mov ecx, strict dword 0x6b3428 ; VA=0069BF1A
c3_at 0xaf02, 5, mov edx, strict dword 0x6a3d30 ; VA=0069BF1F
c3_at 0xaf07, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BF24
c3_at 0xaf09, 2, mov esi, dword [eax] ; VA=0069BF26
c3_at 0xaf0b, 3, call dword [byte esi + 0x30] ; VA=0069BF28
c3_at 0xaf0e, 5, mov ecx, strict dword 0x6b3454 ; VA=0069BF2B
c3_at 0xaf13, 5, mov edx, strict dword 0x6a3d60 ; VA=0069BF30
c3_at 0xaf18, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BF35
c3_at 0xaf1a, 2, mov esi, dword [eax] ; VA=0069BF37
c3_at 0xaf1c, 3, call dword [byte esi + 0x30] ; VA=0069BF39
c3_at 0xaf1f, 5, mov ecx, strict dword 0x6b3484 ; VA=0069BF3C
c3_at 0xaf24, 5, mov edx, strict dword 0x6a3d9c ; VA=0069BF41
c3_at 0xaf29, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BF46
c3_at 0xaf2b, 2, mov esi, dword [eax] ; VA=0069BF48
c3_at 0xaf2d, 3, call dword [byte esi + 0x30] ; VA=0069BF4A
c3_at 0xaf30, 5, mov ecx, strict dword 0x6b35d8 ; VA=0069BF4D
c3_at 0xaf35, 5, mov edx, strict dword 0x6a3e10 ; VA=0069BF52
c3_at 0xaf3a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BF57
c3_at 0xaf3c, 2, mov esi, dword [eax] ; VA=0069BF59
c3_at 0xaf3e, 3, call dword [byte esi + 0x30] ; VA=0069BF5B
c3_at 0xaf41, 5, mov ecx, strict dword 0x6b3720 ; VA=0069BF5E
c3_at 0xaf46, 5, mov edx, strict dword 0x6a3e64 ; VA=0069BF63
c3_at 0xaf4b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BF68
c3_at 0xaf4d, 2, mov esi, dword [eax] ; VA=0069BF6A
c3_at 0xaf4f, 3, call dword [byte esi + 0x30] ; VA=0069BF6C
c3_at 0xaf52, 5, mov ecx, strict dword 0x6b37ac ; VA=0069BF6F
c3_at 0xaf57, 5, mov edx, strict dword 0x6a3eb4 ; VA=0069BF74
c3_at 0xaf5c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BF79
c3_at 0xaf5e, 2, mov esi, dword [eax] ; VA=0069BF7B
c3_at 0xaf60, 3, call dword [byte esi + 0x30] ; VA=0069BF7D
c3_at 0xaf63, 5, mov ecx, strict dword 0x6b37c8 ; VA=0069BF80
c3_at 0xaf68, 5, mov edx, strict dword 0x6a3efc ; VA=0069BF85
c3_at 0xaf6d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BF8A
c3_at 0xaf6f, 2, mov esi, dword [eax] ; VA=0069BF8C
c3_at 0xaf71, 3, call dword [byte esi + 0x30] ; VA=0069BF8E
c3_at 0xaf74, 5, mov ecx, strict dword 0x6b37e4 ; VA=0069BF91
c3_at 0xaf79, 5, mov edx, strict dword 0x6a3f44 ; VA=0069BF96
c3_at 0xaf7e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BF9B
c3_at 0xaf80, 2, mov esi, dword [eax] ; VA=0069BF9D
c3_at 0xaf82, 3, call dword [byte esi + 0x30] ; VA=0069BF9F
c3_at 0xaf85, 5, mov ecx, strict dword 0x6b382c ; VA=0069BFA2
c3_at 0xaf8a, 5, mov edx, strict dword 0x6a3f9c ; VA=0069BFA7
c3_at 0xaf8f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BFAC
c3_at 0xaf91, 2, mov esi, dword [eax] ; VA=0069BFAE
c3_at 0xaf93, 3, call dword [byte esi + 0x30] ; VA=0069BFB0
c3_at 0xaf96, 5, mov ecx, strict dword 0x6b384c ; VA=0069BFB3
c3_at 0xaf9b, 5, mov edx, strict dword 0x6a3fdc ; VA=0069BFB8
c3_at 0xafa0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BFBD
c3_at 0xafa2, 2, mov esi, dword [eax] ; VA=0069BFBF
c3_at 0xafa4, 3, call dword [byte esi + 0x30] ; VA=0069BFC1
c3_at 0xafa7, 5, mov ecx, strict dword 0x6b3884 ; VA=0069BFC4
c3_at 0xafac, 5, mov edx, strict dword 0x6a4018 ; VA=0069BFC9
c3_at 0xafb1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BFCE
c3_at 0xafb3, 2, mov esi, dword [eax] ; VA=0069BFD0
c3_at 0xafb5, 3, call dword [byte esi + 0x30] ; VA=0069BFD2
c3_at 0xafb8, 5, mov ecx, strict dword 0x6b389c ; VA=0069BFD5
c3_at 0xafbd, 5, mov edx, strict dword 0x6a4048 ; VA=0069BFDA
c3_at 0xafc2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BFDF
c3_at 0xafc4, 2, mov esi, dword [eax] ; VA=0069BFE1
c3_at 0xafc6, 3, call dword [byte esi + 0x30] ; VA=0069BFE3
c3_at 0xafc9, 5, mov ecx, strict dword 0x6b38d4 ; VA=0069BFE6
c3_at 0xafce, 5, mov edx, strict dword 0x6a4090 ; VA=0069BFEB
c3_at 0xafd3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069BFF0
c3_at 0xafd5, 2, mov esi, dword [eax] ; VA=0069BFF2
c3_at 0xafd7, 3, call dword [byte esi + 0x30] ; VA=0069BFF4
c3_at 0xafda, 5, mov ecx, strict dword 0x6b38ec ; VA=0069BFF7
c3_at 0xafdf, 5, mov edx, strict dword 0x6a40cc ; VA=0069BFFC
c3_at 0xafe4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C001
c3_at 0xafe6, 2, mov esi, dword [eax] ; VA=0069C003
c3_at 0xafe8, 3, call dword [byte esi + 0x30] ; VA=0069C005
c3_at 0xafeb, 5, mov ecx, strict dword 0x6b3910 ; VA=0069C008
c3_at 0xaff0, 5, mov edx, strict dword 0x6a410c ; VA=0069C00D
c3_at 0xaff5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C012
c3_at 0xaff7, 2, mov esi, dword [eax] ; VA=0069C014
c3_at 0xaff9, 3, call dword [byte esi + 0x30] ; VA=0069C016
c3_at 0xaffc, 5, mov ecx, strict dword 0x6b3928 ; VA=0069C019
c3_at 0xb001, 5, mov edx, strict dword 0x6a4140 ; VA=0069C01E
c3_at 0xb006, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C023
c3_at 0xb008, 2, mov esi, dword [eax] ; VA=0069C025
c3_at 0xb00a, 3, call dword [byte esi + 0x30] ; VA=0069C027
c3_at 0xb00d, 5, mov ecx, strict dword 0x6b39bc ; VA=0069C02A
c3_at 0xb012, 5, mov edx, strict dword 0x6a4178 ; VA=0069C02F
c3_at 0xb017, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C034
c3_at 0xb019, 2, mov esi, dword [eax] ; VA=0069C036
c3_at 0xb01b, 3, call dword [byte esi + 0x30] ; VA=0069C038
c3_at 0xb01e, 5, mov ecx, strict dword 0x6b39d4 ; VA=0069C03B
c3_at 0xb023, 5, mov edx, strict dword 0x6a41a8 ; VA=0069C040
c3_at 0xb028, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C045
c3_at 0xb02a, 2, mov esi, dword [eax] ; VA=0069C047
c3_at 0xb02c, 3, call dword [byte esi + 0x30] ; VA=0069C049
c3_at 0xb02f, 5, mov ecx, strict dword 0x6b39f4 ; VA=0069C04C
c3_at 0xb034, 5, mov edx, strict dword 0x6a41e8 ; VA=0069C051
c3_at 0xb039, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C056
c3_at 0xb03b, 2, mov esi, dword [eax] ; VA=0069C058
c3_at 0xb03d, 3, call dword [byte esi + 0x30] ; VA=0069C05A
c3_at 0xb040, 5, mov ecx, strict dword 0x6b3a10 ; VA=0069C05D
c3_at 0xb045, 5, mov edx, strict dword 0x6a421c ; VA=0069C062
c3_at 0xb04a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C067
c3_at 0xb04c, 2, mov esi, dword [eax] ; VA=0069C069
c3_at 0xb04e, 3, call dword [byte esi + 0x30] ; VA=0069C06B
c3_at 0xb051, 5, mov ecx, strict dword 0x6b3a68 ; VA=0069C06E
c3_at 0xb056, 5, mov edx, strict dword 0x6a4244 ; VA=0069C073
c3_at 0xb05b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C078
c3_at 0xb05d, 2, mov esi, dword [eax] ; VA=0069C07A
c3_at 0xb05f, 3, call dword [byte esi + 0x30] ; VA=0069C07C
c3_at 0xb062, 5, mov ecx, strict dword 0x6b3ac0 ; VA=0069C07F
c3_at 0xb067, 5, mov edx, strict dword 0x6a4270 ; VA=0069C084
c3_at 0xb06c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C089
c3_at 0xb06e, 2, mov esi, dword [eax] ; VA=0069C08B
c3_at 0xb070, 3, call dword [byte esi + 0x30] ; VA=0069C08D
c3_at 0xb073, 5, mov ecx, strict dword 0x6b3b18 ; VA=0069C090
c3_at 0xb078, 5, mov edx, strict dword 0x6a4298 ; VA=0069C095
c3_at 0xb07d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C09A
c3_at 0xb07f, 2, mov esi, dword [eax] ; VA=0069C09C
c3_at 0xb081, 3, call dword [byte esi + 0x30] ; VA=0069C09E
c3_at 0xb084, 5, mov ecx, strict dword 0x6b3b70 ; VA=0069C0A1
c3_at 0xb089, 5, mov edx, strict dword 0x6a42c4 ; VA=0069C0A6
c3_at 0xb08e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C0AB
c3_at 0xb090, 2, mov esi, dword [eax] ; VA=0069C0AD
c3_at 0xb092, 3, call dword [byte esi + 0x30] ; VA=0069C0AF
c3_at 0xb095, 5, mov ecx, strict dword 0x6b3bc8 ; VA=0069C0B2
c3_at 0xb09a, 5, mov edx, strict dword 0x6a42e4 ; VA=0069C0B7
c3_at 0xb09f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C0BC
c3_at 0xb0a1, 2, mov esi, dword [eax] ; VA=0069C0BE
c3_at 0xb0a3, 3, call dword [byte esi + 0x30] ; VA=0069C0C0
c3_at 0xb0a6, 5, mov ecx, strict dword 0x6b3c20 ; VA=0069C0C3
c3_at 0xb0ab, 5, mov edx, strict dword 0x6a4308 ; VA=0069C0C8
c3_at 0xb0b0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C0CD
c3_at 0xb0b2, 2, mov esi, dword [eax] ; VA=0069C0CF
c3_at 0xb0b4, 3, call dword [byte esi + 0x30] ; VA=0069C0D1
c3_at 0xb0b7, 5, mov ecx, strict dword 0x6b3c40 ; VA=0069C0D4
c3_at 0xb0bc, 5, mov edx, strict dword 0x6a433c ; VA=0069C0D9
c3_at 0xb0c1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C0DE
c3_at 0xb0c3, 2, mov esi, dword [eax] ; VA=0069C0E0
c3_at 0xb0c5, 3, call dword [byte esi + 0x30] ; VA=0069C0E2
c3_at 0xb0c8, 5, mov ecx, strict dword 0x6b3c64 ; VA=0069C0E5
c3_at 0xb0cd, 5, mov edx, strict dword 0x6a4374 ; VA=0069C0EA
c3_at 0xb0d2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C0EF
c3_at 0xb0d4, 2, mov esi, dword [eax] ; VA=0069C0F1
c3_at 0xb0d6, 3, call dword [byte esi + 0x30] ; VA=0069C0F3
c3_at 0xb0d9, 5, mov ecx, strict dword 0x6b3c90 ; VA=0069C0F6
c3_at 0xb0de, 5, mov edx, strict dword 0x6a43a8 ; VA=0069C0FB
c3_at 0xb0e3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C100
c3_at 0xb0e5, 2, mov esi, dword [eax] ; VA=0069C102
c3_at 0xb0e7, 3, call dword [byte esi + 0x30] ; VA=0069C104
c3_at 0xb0ea, 5, mov ecx, strict dword 0x6b3cbc ; VA=0069C107
c3_at 0xb0ef, 5, mov edx, strict dword 0x6a43e0 ; VA=0069C10C
c3_at 0xb0f4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C111
c3_at 0xb0f6, 2, mov esi, dword [eax] ; VA=0069C113
c3_at 0xb0f8, 3, call dword [byte esi + 0x30] ; VA=0069C115
c3_at 0xb0fb, 5, mov ecx, strict dword 0x6b3ce0 ; VA=0069C118
c3_at 0xb100, 5, mov edx, strict dword 0x6a440c ; VA=0069C11D
c3_at 0xb105, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C122
c3_at 0xb107, 2, mov esi, dword [eax] ; VA=0069C124
c3_at 0xb109, 3, call dword [byte esi + 0x30] ; VA=0069C126
c3_at 0xb10c, 5, mov ecx, strict dword 0x6b3d08 ; VA=0069C129
c3_at 0xb111, 5, mov edx, strict dword 0x6a443c ; VA=0069C12E
c3_at 0xb116, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C133
c3_at 0xb118, 2, mov esi, dword [eax] ; VA=0069C135
c3_at 0xb11a, 3, call dword [byte esi + 0x30] ; VA=0069C137
c3_at 0xb11d, 5, mov ecx, strict dword 0x6b3d24 ; VA=0069C13A
c3_at 0xb122, 5, mov edx, strict dword 0x6a4460 ; VA=0069C13F
c3_at 0xb127, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C144
c3_at 0xb129, 2, mov esi, dword [eax] ; VA=0069C146
c3_at 0xb12b, 3, call dword [byte esi + 0x30] ; VA=0069C148
c3_at 0xb12e, 5, mov ecx, strict dword 0x6b3d2c ; VA=0069C14B
c3_at 0xb133, 5, mov edx, strict dword 0x6a4490 ; VA=0069C150
c3_at 0xb138, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C155
c3_at 0xb13a, 2, mov esi, dword [eax] ; VA=0069C157
c3_at 0xb13c, 3, call dword [byte esi + 0x30] ; VA=0069C159
c3_at 0xb13f, 5, mov ecx, strict dword 0x6b3d48 ; VA=0069C15C
c3_at 0xb144, 5, mov edx, strict dword 0x6a44b4 ; VA=0069C161
c3_at 0xb149, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C166
c3_at 0xb14b, 2, mov esi, dword [eax] ; VA=0069C168
c3_at 0xb14d, 3, call dword [byte esi + 0x30] ; VA=0069C16A
c3_at 0xb150, 5, mov ecx, strict dword 0x6b3d74 ; VA=0069C16D
c3_at 0xb155, 5, mov edx, strict dword 0x6a44e0 ; VA=0069C172
c3_at 0xb15a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C177
c3_at 0xb15c, 2, mov esi, dword [eax] ; VA=0069C179
c3_at 0xb15e, 3, call dword [byte esi + 0x30] ; VA=0069C17B
c3_at 0xb161, 5, mov ecx, strict dword 0x6b3dac ; VA=0069C17E
c3_at 0xb166, 5, mov edx, strict dword 0x6a4524 ; VA=0069C183
c3_at 0xb16b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C188
c3_at 0xb16d, 2, mov esi, dword [eax] ; VA=0069C18A
c3_at 0xb16f, 3, call dword [byte esi + 0x30] ; VA=0069C18C
c3_at 0xb172, 5, mov ecx, strict dword 0x6b3e20 ; VA=0069C18F
c3_at 0xb177, 5, mov edx, strict dword 0x6a4588 ; VA=0069C194
c3_at 0xb17c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C199
c3_at 0xb17e, 2, mov esi, dword [eax] ; VA=0069C19B
c3_at 0xb180, 3, call dword [byte esi + 0x30] ; VA=0069C19D
c3_at 0xb183, 5, mov ecx, strict dword 0x6b3e48 ; VA=0069C1A0
c3_at 0xb188, 5, mov edx, strict dword 0x6a45e8 ; VA=0069C1A5
c3_at 0xb18d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C1AA
c3_at 0xb18f, 2, mov esi, dword [eax] ; VA=0069C1AC
c3_at 0xb191, 3, call dword [byte esi + 0x30] ; VA=0069C1AE
c3_at 0xb194, 5, mov ecx, strict dword 0x6b3efc ; VA=0069C1B1
c3_at 0xb199, 5, mov edx, strict dword 0x6a4680 ; VA=0069C1B6
c3_at 0xb19e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C1BB
c3_at 0xb1a0, 2, mov esi, dword [eax] ; VA=0069C1BD
c3_at 0xb1a2, 3, call dword [byte esi + 0x30] ; VA=0069C1BF
c3_at 0xb1a5, 5, mov ecx, strict dword 0x6b3fc0 ; VA=0069C1C2
c3_at 0xb1aa, 5, mov edx, strict dword 0x6a4724 ; VA=0069C1C7
c3_at 0xb1af, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C1CC
c3_at 0xb1b1, 2, mov esi, dword [eax] ; VA=0069C1CE
c3_at 0xb1b3, 3, call dword [byte esi + 0x30] ; VA=0069C1D0
c3_at 0xb1b6, 5, mov ecx, strict dword 0x6b406c ; VA=0069C1D3
c3_at 0xb1bb, 5, mov edx, strict dword 0x6a47b8 ; VA=0069C1D8
c3_at 0xb1c0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C1DD
c3_at 0xb1c2, 2, mov esi, dword [eax] ; VA=0069C1DF
c3_at 0xb1c4, 3, call dword [byte esi + 0x30] ; VA=0069C1E1
c3_at 0xb1c7, 5, mov ecx, strict dword 0x6b415c ; VA=0069C1E4
c3_at 0xb1cc, 5, mov edx, strict dword 0x6a489c ; VA=0069C1E9
c3_at 0xb1d1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C1EE
c3_at 0xb1d3, 2, mov esi, dword [eax] ; VA=0069C1F0
c3_at 0xb1d5, 3, call dword [byte esi + 0x30] ; VA=0069C1F2
c3_at 0xb1d8, 5, mov ecx, strict dword 0x6b42c4 ; VA=0069C1F5
c3_at 0xb1dd, 5, mov edx, strict dword 0x6a4974 ; VA=0069C1FA
c3_at 0xb1e2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C1FF
c3_at 0xb1e4, 2, mov esi, dword [eax] ; VA=0069C201
c3_at 0xb1e6, 3, call dword [byte esi + 0x30] ; VA=0069C203
c3_at 0xb1e9, 5, mov ecx, strict dword 0x6b42fc ; VA=0069C206
c3_at 0xb1ee, 5, mov edx, strict dword 0x6a49b4 ; VA=0069C20B
c3_at 0xb1f3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C210
c3_at 0xb1f5, 2, mov esi, dword [eax] ; VA=0069C212
c3_at 0xb1f7, 3, call dword [byte esi + 0x30] ; VA=0069C214
c3_at 0xb1fa, 5, mov ecx, strict dword 0x6b435c ; VA=0069C217
c3_at 0xb1ff, 5, mov edx, strict dword 0x6a4a00 ; VA=0069C21C
c3_at 0xb204, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C221
c3_at 0xb206, 2, mov esi, dword [eax] ; VA=0069C223
c3_at 0xb208, 3, call dword [byte esi + 0x30] ; VA=0069C225
c3_at 0xb20b, 5, mov ecx, strict dword 0x6b438c ; VA=0069C228
c3_at 0xb210, 5, mov edx, strict dword 0x6a4a50 ; VA=0069C22D
c3_at 0xb215, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C232
c3_at 0xb217, 2, mov esi, dword [eax] ; VA=0069C234
c3_at 0xb219, 3, call dword [byte esi + 0x30] ; VA=0069C236
c3_at 0xb21c, 5, mov ecx, strict dword 0x6b43d0 ; VA=0069C239
c3_at 0xb221, 5, mov edx, strict dword 0x6a4a9c ; VA=0069C23E
c3_at 0xb226, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C243
c3_at 0xb228, 2, mov esi, dword [eax] ; VA=0069C245
c3_at 0xb22a, 3, call dword [byte esi + 0x30] ; VA=0069C247
c3_at 0xb22d, 5, mov ecx, strict dword 0x6b4400 ; VA=0069C24A
c3_at 0xb232, 5, mov edx, strict dword 0x6a4ae4 ; VA=0069C24F
c3_at 0xb237, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C254
c3_at 0xb239, 2, mov esi, dword [eax] ; VA=0069C256
c3_at 0xb23b, 3, call dword [byte esi + 0x30] ; VA=0069C258
c3_at 0xb23e, 5, mov ecx, strict dword 0x6b4420 ; VA=0069C25B
c3_at 0xb243, 5, mov edx, strict dword 0x6a4b3c ; VA=0069C260
c3_at 0xb248, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C265
c3_at 0xb24a, 2, mov esi, dword [eax] ; VA=0069C267
c3_at 0xb24c, 3, call dword [byte esi + 0x30] ; VA=0069C269
c3_at 0xb24f, 5, mov ecx, strict dword 0x6b4444 ; VA=0069C26C
c3_at 0xb254, 5, mov edx, strict dword 0x6a4b88 ; VA=0069C271
c3_at 0xb259, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C276
c3_at 0xb25b, 2, mov esi, dword [eax] ; VA=0069C278
c3_at 0xb25d, 3, call dword [byte esi + 0x30] ; VA=0069C27A
c3_at 0xb260, 5, mov ecx, strict dword 0x6b4468 ; VA=0069C27D
c3_at 0xb265, 5, mov edx, strict dword 0x6a4be8 ; VA=0069C282
c3_at 0xb26a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C287
c3_at 0xb26c, 2, mov esi, dword [eax] ; VA=0069C289
c3_at 0xb26e, 3, call dword [byte esi + 0x30] ; VA=0069C28B
c3_at 0xb271, 5, mov ecx, strict dword 0x6b4488 ; VA=0069C28E
c3_at 0xb276, 5, mov edx, strict dword 0x6a4c30 ; VA=0069C293
c3_at 0xb27b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C298
c3_at 0xb27d, 2, mov esi, dword [eax] ; VA=0069C29A
c3_at 0xb27f, 3, call dword [byte esi + 0x30] ; VA=0069C29C
c3_at 0xb282, 5, mov ecx, strict dword 0x6b44e0 ; VA=0069C29F
c3_at 0xb287, 5, mov edx, strict dword 0x6a4c78 ; VA=0069C2A4
c3_at 0xb28c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C2A9
c3_at 0xb28e, 2, mov esi, dword [eax] ; VA=0069C2AB
c3_at 0xb290, 3, call dword [byte esi + 0x30] ; VA=0069C2AD
c3_at 0xb293, 5, mov ecx, strict dword 0x6b4504 ; VA=0069C2B0
c3_at 0xb298, 5, mov edx, strict dword 0x6a4cbc ; VA=0069C2B5
c3_at 0xb29d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C2BA
c3_at 0xb29f, 2, mov esi, dword [eax] ; VA=0069C2BC
c3_at 0xb2a1, 3, call dword [byte esi + 0x30] ; VA=0069C2BE
c3_at 0xb2a4, 5, mov ecx, strict dword 0x6b4524 ; VA=0069C2C1
c3_at 0xb2a9, 5, mov edx, strict dword 0x6a4cfc ; VA=0069C2C6
c3_at 0xb2ae, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C2CB
c3_at 0xb2b0, 2, mov esi, dword [eax] ; VA=0069C2CD
c3_at 0xb2b2, 3, call dword [byte esi + 0x30] ; VA=0069C2CF
c3_at 0xb2b5, 5, mov ecx, strict dword 0x6b455c ; VA=0069C2D2
c3_at 0xb2ba, 5, mov edx, strict dword 0x6a4d4c ; VA=0069C2D7
c3_at 0xb2bf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C2DC
c3_at 0xb2c1, 2, mov esi, dword [eax] ; VA=0069C2DE
c3_at 0xb2c3, 3, call dword [byte esi + 0x30] ; VA=0069C2E0
c3_at 0xb2c6, 5, mov ecx, strict dword 0x6b45b4 ; VA=0069C2E3
c3_at 0xb2cb, 5, mov edx, strict dword 0x6a4d9c ; VA=0069C2E8
c3_at 0xb2d0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C2ED
c3_at 0xb2d2, 2, mov esi, dword [eax] ; VA=0069C2EF
c3_at 0xb2d4, 3, call dword [byte esi + 0x30] ; VA=0069C2F1
c3_at 0xb2d7, 5, mov ecx, strict dword 0x6b461c ; VA=0069C2F4
c3_at 0xb2dc, 5, mov edx, strict dword 0x6a4df8 ; VA=0069C2F9
c3_at 0xb2e1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C2FE
c3_at 0xb2e3, 2, mov esi, dword [eax] ; VA=0069C300
c3_at 0xb2e5, 3, call dword [byte esi + 0x30] ; VA=0069C302
c3_at 0xb2e8, 5, mov ecx, strict dword 0x6b4638 ; VA=0069C305
c3_at 0xb2ed, 5, mov edx, strict dword 0x6a4e48 ; VA=0069C30A
c3_at 0xb2f2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C30F
c3_at 0xb2f4, 2, mov esi, dword [eax] ; VA=0069C311
c3_at 0xb2f6, 3, call dword [byte esi + 0x30] ; VA=0069C313
c3_at 0xb2f9, 5, mov ecx, strict dword 0x6b464c ; VA=0069C316
c3_at 0xb2fe, 5, mov edx, strict dword 0x6a4e80 ; VA=0069C31B
c3_at 0xb303, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C320
c3_at 0xb305, 2, mov esi, dword [eax] ; VA=0069C322
c3_at 0xb307, 3, call dword [byte esi + 0x30] ; VA=0069C324
c3_at 0xb30a, 5, mov ecx, strict dword 0x6b4660 ; VA=0069C327
c3_at 0xb30f, 5, mov edx, strict dword 0x6a4ea4 ; VA=0069C32C
c3_at 0xb314, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C331
c3_at 0xb316, 2, mov esi, dword [eax] ; VA=0069C333
c3_at 0xb318, 3, call dword [byte esi + 0x30] ; VA=0069C335
c3_at 0xb31b, 5, mov ecx, strict dword 0x6b467c ; VA=0069C338
c3_at 0xb320, 5, mov edx, strict dword 0x6a4ee0 ; VA=0069C33D
c3_at 0xb325, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C342
c3_at 0xb327, 2, mov esi, dword [eax] ; VA=0069C344
c3_at 0xb329, 3, call dword [byte esi + 0x30] ; VA=0069C346
c3_at 0xb32c, 5, mov ecx, strict dword 0x6b4680 ; VA=0069C349
c3_at 0xb331, 5, mov edx, strict dword 0x6a4f04 ; VA=0069C34E
c3_at 0xb336, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C353
c3_at 0xb338, 2, mov esi, dword [eax] ; VA=0069C355
c3_at 0xb33a, 3, call dword [byte esi + 0x30] ; VA=0069C357
c3_at 0xb33d, 5, mov ecx, strict dword 0x6b4684 ; VA=0069C35A
c3_at 0xb342, 5, mov edx, strict dword 0x6a4f28 ; VA=0069C35F
c3_at 0xb347, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C364
c3_at 0xb349, 2, mov esi, dword [eax] ; VA=0069C366
c3_at 0xb34b, 3, call dword [byte esi + 0x30] ; VA=0069C368
c3_at 0xb34e, 5, mov ecx, strict dword 0x6b4688 ; VA=0069C36B
c3_at 0xb353, 5, mov edx, strict dword 0x6a4f50 ; VA=0069C370
c3_at 0xb358, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C375
c3_at 0xb35a, 2, mov esi, dword [eax] ; VA=0069C377
c3_at 0xb35c, 3, call dword [byte esi + 0x30] ; VA=0069C379
c3_at 0xb35f, 5, mov ecx, strict dword 0x6b46e0 ; VA=0069C37C
c3_at 0xb364, 5, mov edx, strict dword 0x6a4fa0 ; VA=0069C381
c3_at 0xb369, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C386
c3_at 0xb36b, 2, mov esi, dword [eax] ; VA=0069C388
c3_at 0xb36d, 3, call dword [byte esi + 0x30] ; VA=0069C38A
c3_at 0xb370, 5, mov ecx, strict dword 0x6b46f0 ; VA=0069C38D
c3_at 0xb375, 5, mov edx, strict dword 0x6a4fd0 ; VA=0069C392
c3_at 0xb37a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C397
c3_at 0xb37c, 2, mov esi, dword [eax] ; VA=0069C399
c3_at 0xb37e, 3, call dword [byte esi + 0x30] ; VA=0069C39B
c3_at 0xb381, 5, mov ecx, strict dword 0x6b4704 ; VA=0069C39E
c3_at 0xb386, 5, mov edx, strict dword 0x6a4ff8 ; VA=0069C3A3
c3_at 0xb38b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C3A8
c3_at 0xb38d, 2, mov esi, dword [eax] ; VA=0069C3AA
c3_at 0xb38f, 3, call dword [byte esi + 0x30] ; VA=0069C3AC
c3_at 0xb392, 5, mov ecx, strict dword 0x6b4720 ; VA=0069C3AF
c3_at 0xb397, 5, mov edx, strict dword 0x6a5020 ; VA=0069C3B4
c3_at 0xb39c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C3B9
c3_at 0xb39e, 2, mov esi, dword [eax] ; VA=0069C3BB
c3_at 0xb3a0, 3, call dword [byte esi + 0x30] ; VA=0069C3BD
c3_at 0xb3a3, 5, mov ecx, strict dword 0x6b4734 ; VA=0069C3C0
c3_at 0xb3a8, 5, mov edx, strict dword 0x6a504c ; VA=0069C3C5
c3_at 0xb3ad, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C3CA
c3_at 0xb3af, 2, mov esi, dword [eax] ; VA=0069C3CC
c3_at 0xb3b1, 3, call dword [byte esi + 0x30] ; VA=0069C3CE
c3_at 0xb3b4, 5, mov ecx, strict dword 0x6b4744 ; VA=0069C3D1
c3_at 0xb3b9, 5, mov edx, strict dword 0x6a5080 ; VA=0069C3D6
c3_at 0xb3be, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C3DB
c3_at 0xb3c0, 2, mov esi, dword [eax] ; VA=0069C3DD
c3_at 0xb3c2, 3, call dword [byte esi + 0x30] ; VA=0069C3DF
c3_at 0xb3c5, 5, mov ecx, strict dword 0x6b475c ; VA=0069C3E2
c3_at 0xb3ca, 5, mov edx, strict dword 0x6a50a8 ; VA=0069C3E7
c3_at 0xb3cf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C3EC
c3_at 0xb3d1, 2, mov esi, dword [eax] ; VA=0069C3EE
c3_at 0xb3d3, 3, call dword [byte esi + 0x30] ; VA=0069C3F0
c3_at 0xb3d6, 5, mov ecx, strict dword 0x6b477c ; VA=0069C3F3
c3_at 0xb3db, 5, mov edx, strict dword 0x6a50dc ; VA=0069C3F8
c3_at 0xb3e0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C3FD
c3_at 0xb3e2, 2, mov esi, dword [eax] ; VA=0069C3FF
c3_at 0xb3e4, 3, call dword [byte esi + 0x30] ; VA=0069C401
c3_at 0xb3e7, 5, mov ecx, strict dword 0x6b4804 ; VA=0069C404
c3_at 0xb3ec, 5, mov edx, strict dword 0x6a5118 ; VA=0069C409
c3_at 0xb3f1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C40E
c3_at 0xb3f3, 2, mov esi, dword [eax] ; VA=0069C410
c3_at 0xb3f5, 3, call dword [byte esi + 0x30] ; VA=0069C412
c3_at 0xb3f8, 5, mov ecx, strict dword 0x6b4950 ; VA=0069C415
c3_at 0xb3fd, 5, mov edx, strict dword 0x6a514c ; VA=0069C41A
c3_at 0xb402, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C41F
c3_at 0xb404, 2, mov esi, dword [eax] ; VA=0069C421
c3_at 0xb406, 3, call dword [byte esi + 0x30] ; VA=0069C423
c3_at 0xb409, 5, mov ecx, strict dword 0x6b4968 ; VA=0069C426
c3_at 0xb40e, 5, mov edx, strict dword 0x6a518c ; VA=0069C42B
c3_at 0xb413, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C430
c3_at 0xb415, 2, mov esi, dword [eax] ; VA=0069C432
c3_at 0xb417, 3, call dword [byte esi + 0x30] ; VA=0069C434
c3_at 0xb41a, 5, mov ecx, strict dword 0x6b4980 ; VA=0069C437
c3_at 0xb41f, 5, mov edx, strict dword 0x6a51c8 ; VA=0069C43C
c3_at 0xb424, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C441
c3_at 0xb426, 2, mov esi, dword [eax] ; VA=0069C443
c3_at 0xb428, 3, call dword [byte esi + 0x30] ; VA=0069C445
c3_at 0xb42b, 5, mov ecx, strict dword 0x6b49c0 ; VA=0069C448
c3_at 0xb430, 5, mov edx, strict dword 0x6a5220 ; VA=0069C44D
c3_at 0xb435, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C452
c3_at 0xb437, 2, mov esi, dword [eax] ; VA=0069C454
c3_at 0xb439, 3, call dword [byte esi + 0x30] ; VA=0069C456
c3_at 0xb43c, 5, mov ecx, strict dword 0x6b49ec ; VA=0069C459
c3_at 0xb441, 5, mov edx, strict dword 0x6a527c ; VA=0069C45E
c3_at 0xb446, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C463
c3_at 0xb448, 2, mov esi, dword [eax] ; VA=0069C465
c3_at 0xb44a, 3, call dword [byte esi + 0x30] ; VA=0069C467
c3_at 0xb44d, 5, mov ecx, strict dword 0x6b4a00 ; VA=0069C46A
c3_at 0xb452, 5, mov edx, strict dword 0x6a52a8 ; VA=0069C46F
c3_at 0xb457, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C474
c3_at 0xb459, 2, mov esi, dword [eax] ; VA=0069C476
c3_at 0xb45b, 3, call dword [byte esi + 0x30] ; VA=0069C478
c3_at 0xb45e, 5, mov ecx, strict dword 0x6b4aec ; VA=0069C47B
c3_at 0xb463, 5, mov edx, strict dword 0x6a534c ; VA=0069C480
c3_at 0xb468, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C485
c3_at 0xb46a, 2, mov esi, dword [eax] ; VA=0069C487
c3_at 0xb46c, 3, call dword [byte esi + 0x30] ; VA=0069C489
c3_at 0xb46f, 5, mov ecx, strict dword 0x6b4be4 ; VA=0069C48C
c3_at 0xb474, 5, mov edx, strict dword 0x6a53e4 ; VA=0069C491
c3_at 0xb479, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C496
c3_at 0xb47b, 2, mov esi, dword [eax] ; VA=0069C498
c3_at 0xb47d, 3, call dword [byte esi + 0x30] ; VA=0069C49A
c3_at 0xb480, 5, mov ecx, strict dword 0x6b4bf4 ; VA=0069C49D
c3_at 0xb485, 5, mov edx, strict dword 0x6a5414 ; VA=0069C4A2
c3_at 0xb48a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C4A7
c3_at 0xb48c, 2, mov esi, dword [eax] ; VA=0069C4A9
c3_at 0xb48e, 3, call dword [byte esi + 0x30] ; VA=0069C4AB
c3_at 0xb491, 5, mov ecx, strict dword 0x6b4c08 ; VA=0069C4AE
c3_at 0xb496, 5, mov edx, strict dword 0x6a5448 ; VA=0069C4B3
c3_at 0xb49b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C4B8
c3_at 0xb49d, 2, mov esi, dword [eax] ; VA=0069C4BA
c3_at 0xb49f, 3, call dword [byte esi + 0x30] ; VA=0069C4BC
c3_at 0xb4a2, 5, mov ecx, strict dword 0x6b4c6c ; VA=0069C4BF
c3_at 0xb4a7, 5, mov edx, strict dword 0x6a549c ; VA=0069C4C4
c3_at 0xb4ac, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C4C9
c3_at 0xb4ae, 2, mov esi, dword [eax] ; VA=0069C4CB
c3_at 0xb4b0, 3, call dword [byte esi + 0x30] ; VA=0069C4CD
c3_at 0xb4b3, 5, mov ecx, strict dword 0x6b4d84 ; VA=0069C4D0
c3_at 0xb4b8, 5, mov edx, strict dword 0x6a54e0 ; VA=0069C4D5
c3_at 0xb4bd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C4DA
c3_at 0xb4bf, 2, mov esi, dword [eax] ; VA=0069C4DC
c3_at 0xb4c1, 3, call dword [byte esi + 0x30] ; VA=0069C4DE
c3_at 0xb4c4, 5, mov ecx, strict dword 0x6b4e80 ; VA=0069C4E1
c3_at 0xb4c9, 5, mov edx, strict dword 0x6a5528 ; VA=0069C4E6
c3_at 0xb4ce, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C4EB
c3_at 0xb4d0, 2, mov esi, dword [eax] ; VA=0069C4ED
c3_at 0xb4d2, 3, call dword [byte esi + 0x30] ; VA=0069C4EF
c3_at 0xb4d5, 5, mov ecx, strict dword 0x6b4fdc ; VA=0069C4F2
c3_at 0xb4da, 5, mov edx, strict dword 0x6a557c ; VA=0069C4F7
c3_at 0xb4df, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C4FC
c3_at 0xb4e1, 2, mov esi, dword [eax] ; VA=0069C4FE
c3_at 0xb4e3, 3, call dword [byte esi + 0x30] ; VA=0069C500
c3_at 0xb4e6, 5, mov ecx, strict dword 0x6b5034 ; VA=0069C503
c3_at 0xb4eb, 5, mov edx, strict dword 0x6a55d0 ; VA=0069C508
c3_at 0xb4f0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C50D
c3_at 0xb4f2, 2, mov esi, dword [eax] ; VA=0069C50F
c3_at 0xb4f4, 3, call dword [byte esi + 0x30] ; VA=0069C511
c3_at 0xb4f7, 5, mov ecx, strict dword 0x6b5054 ; VA=0069C514
c3_at 0xb4fc, 5, mov edx, strict dword 0x6a5620 ; VA=0069C519
c3_at 0xb501, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C51E
c3_at 0xb503, 2, mov esi, dword [eax] ; VA=0069C520
c3_at 0xb505, 3, call dword [byte esi + 0x30] ; VA=0069C522
c3_at 0xb508, 5, mov ecx, strict dword 0x6b5074 ; VA=0069C525
c3_at 0xb50d, 5, mov edx, strict dword 0x6a5670 ; VA=0069C52A
c3_at 0xb512, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C52F
c3_at 0xb514, 2, mov esi, dword [eax] ; VA=0069C531
c3_at 0xb516, 3, call dword [byte esi + 0x30] ; VA=0069C533
c3_at 0xb519, 5, mov ecx, strict dword 0x6b5094 ; VA=0069C536
c3_at 0xb51e, 5, mov edx, strict dword 0x6a56c4 ; VA=0069C53B
c3_at 0xb523, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C540
c3_at 0xb525, 2, mov esi, dword [eax] ; VA=0069C542
c3_at 0xb527, 3, call dword [byte esi + 0x30] ; VA=0069C544
c3_at 0xb52a, 5, mov ecx, strict dword 0x6b50b8 ; VA=0069C547
c3_at 0xb52f, 5, mov edx, strict dword 0x6a573c ; VA=0069C54C
c3_at 0xb534, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C551
c3_at 0xb536, 2, mov esi, dword [eax] ; VA=0069C553
c3_at 0xb538, 3, call dword [byte esi + 0x30] ; VA=0069C555
c3_at 0xb53b, 5, mov ecx, strict dword 0x6b50e8 ; VA=0069C558
c3_at 0xb540, 5, mov edx, strict dword 0x6a5790 ; VA=0069C55D
c3_at 0xb545, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C562
c3_at 0xb547, 2, mov esi, dword [eax] ; VA=0069C564
c3_at 0xb549, 3, call dword [byte esi + 0x30] ; VA=0069C566
c3_at 0xb54c, 5, mov ecx, strict dword 0x6b5108 ; VA=0069C569
c3_at 0xb551, 5, mov edx, strict dword 0x6a57ec ; VA=0069C56E
c3_at 0xb556, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C573
c3_at 0xb558, 2, mov esi, dword [eax] ; VA=0069C575
c3_at 0xb55a, 3, call dword [byte esi + 0x30] ; VA=0069C577
c3_at 0xb55d, 5, mov ecx, strict dword 0x6b515c ; VA=0069C57A
c3_at 0xb562, 5, mov edx, strict dword 0x6a58b4 ; VA=0069C57F
c3_at 0xb567, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C584
c3_at 0xb569, 2, mov esi, dword [eax] ; VA=0069C586
c3_at 0xb56b, 3, call dword [byte esi + 0x30] ; VA=0069C588
c3_at 0xb56e, 5, mov ecx, strict dword 0x6b5290 ; VA=0069C58B
c3_at 0xb573, 5, mov edx, strict dword 0x6a595c ; VA=0069C590
c3_at 0xb578, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C595
c3_at 0xb57a, 2, mov esi, dword [eax] ; VA=0069C597
c3_at 0xb57c, 3, call dword [byte esi + 0x30] ; VA=0069C599
c3_at 0xb57f, 5, mov ecx, strict dword 0x6b52cc ; VA=0069C59C
c3_at 0xb584, 5, mov edx, strict dword 0x6a59f8 ; VA=0069C5A1
c3_at 0xb589, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C5A6
c3_at 0xb58b, 2, mov esi, dword [eax] ; VA=0069C5A8
c3_at 0xb58d, 3, call dword [byte esi + 0x30] ; VA=0069C5AA
c3_at 0xb590, 5, mov ecx, strict dword 0x6b53e4 ; VA=0069C5AD
c3_at 0xb595, 5, mov edx, strict dword 0x6a5a88 ; VA=0069C5B2
c3_at 0xb59a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C5B7
c3_at 0xb59c, 2, mov esi, dword [eax] ; VA=0069C5B9
c3_at 0xb59e, 3, call dword [byte esi + 0x30] ; VA=0069C5BB
c3_at 0xb5a1, 5, mov ecx, strict dword 0x6b5408 ; VA=0069C5BE
c3_at 0xb5a6, 5, mov edx, strict dword 0x6a5ad8 ; VA=0069C5C3
c3_at 0xb5ab, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C5C8
c3_at 0xb5ad, 2, mov esi, dword [eax] ; VA=0069C5CA
c3_at 0xb5af, 3, call dword [byte esi + 0x30] ; VA=0069C5CC
c3_at 0xb5b2, 5, mov ecx, strict dword 0x6b5440 ; VA=0069C5CF
c3_at 0xb5b7, 5, mov edx, strict dword 0x6a5b30 ; VA=0069C5D4
c3_at 0xb5bc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C5D9
c3_at 0xb5be, 2, mov esi, dword [eax] ; VA=0069C5DB
c3_at 0xb5c0, 3, call dword [byte esi + 0x30] ; VA=0069C5DD
c3_at 0xb5c3, 5, mov ecx, strict dword 0x6b5468 ; VA=0069C5E0
c3_at 0xb5c8, 5, mov edx, strict dword 0x6a5b8c ; VA=0069C5E5
c3_at 0xb5cd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C5EA
c3_at 0xb5cf, 2, mov esi, dword [eax] ; VA=0069C5EC
c3_at 0xb5d1, 3, call dword [byte esi + 0x30] ; VA=0069C5EE
c3_at 0xb5d4, 5, mov ecx, strict dword 0x6b54f4 ; VA=0069C5F1
c3_at 0xb5d9, 5, mov edx, strict dword 0x6a5c88 ; VA=0069C5F6
c3_at 0xb5de, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C5FB
c3_at 0xb5e0, 2, mov esi, dword [eax] ; VA=0069C5FD
c3_at 0xb5e2, 3, call dword [byte esi + 0x30] ; VA=0069C5FF
c3_at 0xb5e5, 5, mov ecx, strict dword 0x6b569c ; VA=0069C602
c3_at 0xb5ea, 5, mov edx, strict dword 0x6a5d84 ; VA=0069C607
c3_at 0xb5ef, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C60C
c3_at 0xb5f1, 2, mov esi, dword [eax] ; VA=0069C60E
c3_at 0xb5f3, 3, call dword [byte esi + 0x30] ; VA=0069C610
c3_at 0xb5f6, 5, mov ecx, strict dword 0x6b56c8 ; VA=0069C613
c3_at 0xb5fb, 5, mov edx, strict dword 0x6a5dd4 ; VA=0069C618
c3_at 0xb600, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C61D
c3_at 0xb602, 2, mov esi, dword [eax] ; VA=0069C61F
c3_at 0xb604, 3, call dword [byte esi + 0x30] ; VA=0069C621
c3_at 0xb607, 5, mov ecx, strict dword 0x6b570c ; VA=0069C624
c3_at 0xb60c, 5, mov edx, strict dword 0x6a5e2c ; VA=0069C629
c3_at 0xb611, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C62E
c3_at 0xb613, 2, mov esi, dword [eax] ; VA=0069C630
c3_at 0xb615, 3, call dword [byte esi + 0x30] ; VA=0069C632
c3_at 0xb618, 5, mov ecx, strict dword 0x6b573c ; VA=0069C635
c3_at 0xb61d, 5, mov edx, strict dword 0x6a5e88 ; VA=0069C63A
c3_at 0xb622, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C63F
c3_at 0xb624, 2, mov esi, dword [eax] ; VA=0069C641
c3_at 0xb626, 3, call dword [byte esi + 0x30] ; VA=0069C643
c3_at 0xb629, 5, mov ecx, strict dword 0x6b5820 ; VA=0069C646
c3_at 0xb62e, 5, mov edx, strict dword 0x6a5f68 ; VA=0069C64B
c3_at 0xb633, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C650
c3_at 0xb635, 2, mov esi, dword [eax] ; VA=0069C652
c3_at 0xb637, 3, call dword [byte esi + 0x30] ; VA=0069C654
c3_at 0xb63a, 5, mov ecx, strict dword 0x6b58e4 ; VA=0069C657
c3_at 0xb63f, 5, mov edx, strict dword 0x6a6040 ; VA=0069C65C
c3_at 0xb644, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C661
c3_at 0xb646, 2, mov esi, dword [eax] ; VA=0069C663
c3_at 0xb648, 3, call dword [byte esi + 0x30] ; VA=0069C665
c3_at 0xb64b, 5, mov ecx, strict dword 0x6b5908 ; VA=0069C668
c3_at 0xb650, 5, mov edx, strict dword 0x6a60a0 ; VA=0069C66D
c3_at 0xb655, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C672
c3_at 0xb657, 2, mov esi, dword [eax] ; VA=0069C674
c3_at 0xb659, 3, call dword [byte esi + 0x30] ; VA=0069C676
c3_at 0xb65c, 5, mov ecx, strict dword 0x6b5948 ; VA=0069C679
c3_at 0xb661, 5, mov edx, strict dword 0x6a6124 ; VA=0069C67E
c3_at 0xb666, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C683
c3_at 0xb668, 2, mov esi, dword [eax] ; VA=0069C685
c3_at 0xb66a, 3, call dword [byte esi + 0x30] ; VA=0069C687
c3_at 0xb66d, 5, mov ecx, strict dword 0x6b5a70 ; VA=0069C68A
c3_at 0xb672, 5, mov edx, strict dword 0x6a61b4 ; VA=0069C68F
c3_at 0xb677, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C694
c3_at 0xb679, 2, mov esi, dword [eax] ; VA=0069C696
c3_at 0xb67b, 3, call dword [byte esi + 0x30] ; VA=0069C698
c3_at 0xb67e, 5, mov ecx, strict dword 0x6b5bac ; VA=0069C69B
c3_at 0xb683, 5, mov edx, strict dword 0x6a62b0 ; VA=0069C6A0
c3_at 0xb688, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C6A5
c3_at 0xb68a, 2, mov esi, dword [eax] ; VA=0069C6A7
c3_at 0xb68c, 3, call dword [byte esi + 0x30] ; VA=0069C6A9
c3_at 0xb68f, 5, mov ecx, strict dword 0x6b5efc ; VA=0069C6AC
c3_at 0xb694, 5, mov edx, strict dword 0x6a63a0 ; VA=0069C6B1
c3_at 0xb699, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C6B6
c3_at 0xb69b, 2, mov esi, dword [eax] ; VA=0069C6B8
c3_at 0xb69d, 3, call dword [byte esi + 0x30] ; VA=0069C6BA
c3_at 0xb6a0, 5, mov ecx, strict dword 0x6b5f64 ; VA=0069C6BD
c3_at 0xb6a5, 5, mov edx, strict dword 0x6a6418 ; VA=0069C6C2
c3_at 0xb6aa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C6C7
c3_at 0xb6ac, 2, mov esi, dword [eax] ; VA=0069C6C9
c3_at 0xb6ae, 3, call dword [byte esi + 0x30] ; VA=0069C6CB
c3_at 0xb6b1, 5, mov ecx, strict dword 0x6b5fbc ; VA=0069C6CE
c3_at 0xb6b6, 5, mov edx, strict dword 0x6a6490 ; VA=0069C6D3
c3_at 0xb6bb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C6D8
c3_at 0xb6bd, 2, mov esi, dword [eax] ; VA=0069C6DA
c3_at 0xb6bf, 3, call dword [byte esi + 0x30] ; VA=0069C6DC
c3_at 0xb6c2, 5, mov ecx, strict dword 0x6b6048 ; VA=0069C6DF
c3_at 0xb6c7, 5, mov edx, strict dword 0x6a6538 ; VA=0069C6E4
c3_at 0xb6cc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C6E9
c3_at 0xb6ce, 2, mov esi, dword [eax] ; VA=0069C6EB
c3_at 0xb6d0, 3, call dword [byte esi + 0x30] ; VA=0069C6ED
c3_at 0xb6d3, 5, mov ecx, strict dword 0x6b60d4 ; VA=0069C6F0
c3_at 0xb6d8, 5, mov edx, strict dword 0x6a65d8 ; VA=0069C6F5
c3_at 0xb6dd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C6FA
c3_at 0xb6df, 2, mov esi, dword [eax] ; VA=0069C6FC
c3_at 0xb6e1, 3, call dword [byte esi + 0x30] ; VA=0069C6FE
c3_at 0xb6e4, 5, mov ecx, strict dword 0x6b6138 ; VA=0069C701
c3_at 0xb6e9, 5, mov edx, strict dword 0x6a6668 ; VA=0069C706
c3_at 0xb6ee, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C70B
c3_at 0xb6f0, 2, mov esi, dword [eax] ; VA=0069C70D
c3_at 0xb6f2, 3, call dword [byte esi + 0x30] ; VA=0069C70F
c3_at 0xb6f5, 5, mov ecx, strict dword 0x6b6198 ; VA=0069C712
c3_at 0xb6fa, 5, mov edx, strict dword 0x6a670c ; VA=0069C717
c3_at 0xb6ff, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C71C
c3_at 0xb701, 2, mov esi, dword [eax] ; VA=0069C71E
c3_at 0xb703, 3, call dword [byte esi + 0x30] ; VA=0069C720
c3_at 0xb706, 5, mov ecx, strict dword 0x6b61f8 ; VA=0069C723
c3_at 0xb70b, 5, mov edx, strict dword 0x6a67b4 ; VA=0069C728
c3_at 0xb710, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C72D
c3_at 0xb712, 2, mov esi, dword [eax] ; VA=0069C72F
c3_at 0xb714, 3, call dword [byte esi + 0x30] ; VA=0069C731
c3_at 0xb717, 5, mov ecx, strict dword 0x6b623c ; VA=0069C734
c3_at 0xb71c, 5, mov edx, strict dword 0x6a6838 ; VA=0069C739
c3_at 0xb721, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C73E
c3_at 0xb723, 2, mov esi, dword [eax] ; VA=0069C740
c3_at 0xb725, 3, call dword [byte esi + 0x30] ; VA=0069C742
c3_at 0xb728, 5, mov ecx, strict dword 0x6b62b0 ; VA=0069C745
c3_at 0xb72d, 5, mov edx, strict dword 0x6a68c8 ; VA=0069C74A
c3_at 0xb732, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C74F
c3_at 0xb734, 2, mov esi, dword [eax] ; VA=0069C751
c3_at 0xb736, 3, call dword [byte esi + 0x30] ; VA=0069C753
c3_at 0xb739, 5, mov ecx, strict dword 0x6b6324 ; VA=0069C756
c3_at 0xb73e, 5, mov edx, strict dword 0x6a6958 ; VA=0069C75B
c3_at 0xb743, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C760
c3_at 0xb745, 2, mov esi, dword [eax] ; VA=0069C762
c3_at 0xb747, 3, call dword [byte esi + 0x30] ; VA=0069C764
c3_at 0xb74a, 5, mov ecx, strict dword 0x6b6398 ; VA=0069C767
c3_at 0xb74f, 5, mov edx, strict dword 0x6a69f4 ; VA=0069C76C
c3_at 0xb754, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C771
c3_at 0xb756, 2, mov esi, dword [eax] ; VA=0069C773
c3_at 0xb758, 3, call dword [byte esi + 0x30] ; VA=0069C775
c3_at 0xb75b, 5, mov ecx, strict dword 0x6b63b8 ; VA=0069C778
c3_at 0xb760, 5, mov edx, strict dword 0x6a6a38 ; VA=0069C77D
c3_at 0xb765, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C782
c3_at 0xb767, 2, mov esi, dword [eax] ; VA=0069C784
c3_at 0xb769, 3, call dword [byte esi + 0x30] ; VA=0069C786
c3_at 0xb76c, 5, mov ecx, strict dword 0x6b63d8 ; VA=0069C789
c3_at 0xb771, 5, mov edx, strict dword 0x6a6a88 ; VA=0069C78E
c3_at 0xb776, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C793
c3_at 0xb778, 2, mov esi, dword [eax] ; VA=0069C795
c3_at 0xb77a, 3, call dword [byte esi + 0x30] ; VA=0069C797
c3_at 0xb77d, 5, mov ecx, strict dword 0x6b63f4 ; VA=0069C79A
c3_at 0xb782, 5, mov edx, strict dword 0x6a6ac0 ; VA=0069C79F
c3_at 0xb787, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C7A4
c3_at 0xb789, 2, mov esi, dword [eax] ; VA=0069C7A6
c3_at 0xb78b, 3, call dword [byte esi + 0x30] ; VA=0069C7A8
c3_at 0xb78e, 5, mov ecx, strict dword 0x6b6410 ; VA=0069C7AB
c3_at 0xb793, 5, mov edx, strict dword 0x6a6b00 ; VA=0069C7B0
c3_at 0xb798, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C7B5
c3_at 0xb79a, 2, mov esi, dword [eax] ; VA=0069C7B7
c3_at 0xb79c, 3, call dword [byte esi + 0x30] ; VA=0069C7B9
c3_at 0xb79f, 5, mov ecx, strict dword 0x6b6420 ; VA=0069C7BC
c3_at 0xb7a4, 5, mov edx, strict dword 0x6a6b28 ; VA=0069C7C1
c3_at 0xb7a9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C7C6
c3_at 0xb7ab, 2, mov esi, dword [eax] ; VA=0069C7C8
c3_at 0xb7ad, 3, call dword [byte esi + 0x30] ; VA=0069C7CA
c3_at 0xb7b0, 5, mov ecx, strict dword 0x6b6438 ; VA=0069C7CD
c3_at 0xb7b5, 5, mov edx, strict dword 0x6a6b54 ; VA=0069C7D2
c3_at 0xb7ba, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C7D7
c3_at 0xb7bc, 2, mov esi, dword [eax] ; VA=0069C7D9
c3_at 0xb7be, 3, call dword [byte esi + 0x30] ; VA=0069C7DB
c3_at 0xb7c1, 5, mov ecx, strict dword 0x6b6448 ; VA=0069C7DE
c3_at 0xb7c6, 5, mov edx, strict dword 0x6a6b7c ; VA=0069C7E3
c3_at 0xb7cb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C7E8
c3_at 0xb7cd, 2, mov esi, dword [eax] ; VA=0069C7EA
c3_at 0xb7cf, 3, call dword [byte esi + 0x30] ; VA=0069C7EC
c3_at 0xb7d2, 5, mov ecx, strict dword 0x6b6460 ; VA=0069C7EF
c3_at 0xb7d7, 5, mov edx, strict dword 0x6a6bac ; VA=0069C7F4
c3_at 0xb7dc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C7F9
c3_at 0xb7de, 2, mov esi, dword [eax] ; VA=0069C7FB
c3_at 0xb7e0, 3, call dword [byte esi + 0x30] ; VA=0069C7FD
c3_at 0xb7e3, 5, mov ecx, strict dword 0x6b64a8 ; VA=0069C800
c3_at 0xb7e8, 5, mov edx, strict dword 0x6a6bd0 ; VA=0069C805
c3_at 0xb7ed, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C80A
c3_at 0xb7ef, 2, mov esi, dword [eax] ; VA=0069C80C
c3_at 0xb7f1, 3, call dword [byte esi + 0x30] ; VA=0069C80E
c3_at 0xb7f4, 5, mov ecx, strict dword 0x6b64c0 ; VA=0069C811
c3_at 0xb7f9, 5, mov edx, strict dword 0x6a6bfc ; VA=0069C816
c3_at 0xb7fe, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C81B
c3_at 0xb800, 2, mov esi, dword [eax] ; VA=0069C81D
c3_at 0xb802, 3, call dword [byte esi + 0x30] ; VA=0069C81F
c3_at 0xb805, 5, mov ecx, strict dword 0x6b6508 ; VA=0069C822
c3_at 0xb80a, 5, mov edx, strict dword 0x6a6c44 ; VA=0069C827
c3_at 0xb80f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C82C
c3_at 0xb811, 2, mov esi, dword [eax] ; VA=0069C82E
c3_at 0xb813, 3, call dword [byte esi + 0x30] ; VA=0069C830
c3_at 0xb816, 5, mov ecx, strict dword 0x6b6534 ; VA=0069C833
c3_at 0xb81b, 5, mov edx, strict dword 0x6a6c74 ; VA=0069C838
c3_at 0xb820, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C83D
c3_at 0xb822, 2, mov esi, dword [eax] ; VA=0069C83F
c3_at 0xb824, 3, call dword [byte esi + 0x30] ; VA=0069C841
c3_at 0xb827, 5, mov ecx, strict dword 0x6b657c ; VA=0069C844
c3_at 0xb82c, 5, mov edx, strict dword 0x6a6cb8 ; VA=0069C849
c3_at 0xb831, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C84E
c3_at 0xb833, 2, mov esi, dword [eax] ; VA=0069C850
c3_at 0xb835, 3, call dword [byte esi + 0x30] ; VA=0069C852
c3_at 0xb838, 5, mov ecx, strict dword 0x6b65a8 ; VA=0069C855
c3_at 0xb83d, 5, mov edx, strict dword 0x6a6ce4 ; VA=0069C85A
c3_at 0xb842, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C85F
c3_at 0xb844, 2, mov esi, dword [eax] ; VA=0069C861
c3_at 0xb846, 3, call dword [byte esi + 0x30] ; VA=0069C863
c3_at 0xb849, 5, mov ecx, strict dword 0x6b65d4 ; VA=0069C866
c3_at 0xb84e, 5, mov edx, strict dword 0x6a6d08 ; VA=0069C86B
c3_at 0xb853, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C870
c3_at 0xb855, 2, mov esi, dword [eax] ; VA=0069C872
c3_at 0xb857, 3, call dword [byte esi + 0x30] ; VA=0069C874
c3_at 0xb85a, 5, mov ecx, strict dword 0x6b6670 ; VA=0069C877
c3_at 0xb85f, 5, mov edx, strict dword 0x6a6d54 ; VA=0069C87C
c3_at 0xb864, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C881
c3_at 0xb866, 2, mov esi, dword [eax] ; VA=0069C883
c3_at 0xb868, 3, call dword [byte esi + 0x30] ; VA=0069C885
c3_at 0xb86b, 5, mov ecx, strict dword 0x6b669c ; VA=0069C888
c3_at 0xb870, 5, mov edx, strict dword 0x6a6d74 ; VA=0069C88D
c3_at 0xb875, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C892
c3_at 0xb877, 2, mov esi, dword [eax] ; VA=0069C894
c3_at 0xb879, 3, call dword [byte esi + 0x30] ; VA=0069C896
c3_at 0xb87c, 5, mov ecx, strict dword 0x6b66d4 ; VA=0069C899
c3_at 0xb881, 5, mov edx, strict dword 0x6a6da4 ; VA=0069C89E
c3_at 0xb886, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C8A3
c3_at 0xb888, 2, mov esi, dword [eax] ; VA=0069C8A5
c3_at 0xb88a, 3, call dword [byte esi + 0x30] ; VA=0069C8A7
c3_at 0xb88d, 5, mov ecx, strict dword 0x6b67b8 ; VA=0069C8AA
c3_at 0xb892, 5, mov edx, strict dword 0x6a6de4 ; VA=0069C8AF
c3_at 0xb897, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C8B4
c3_at 0xb899, 2, mov esi, dword [eax] ; VA=0069C8B6
c3_at 0xb89b, 3, call dword [byte esi + 0x30] ; VA=0069C8B8
c3_at 0xb89e, 5, mov ecx, strict dword 0x6b67e4 ; VA=0069C8BB
c3_at 0xb8a3, 5, mov edx, strict dword 0x6a6e14 ; VA=0069C8C0
c3_at 0xb8a8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C8C5
c3_at 0xb8aa, 2, mov esi, dword [eax] ; VA=0069C8C7
c3_at 0xb8ac, 3, call dword [byte esi + 0x30] ; VA=0069C8C9
c3_at 0xb8af, 5, mov ecx, strict dword 0x6b6818 ; VA=0069C8CC
c3_at 0xb8b4, 5, mov edx, strict dword 0x6a6e48 ; VA=0069C8D1
c3_at 0xb8b9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C8D6
c3_at 0xb8bb, 2, mov esi, dword [eax] ; VA=0069C8D8
c3_at 0xb8bd, 3, call dword [byte esi + 0x30] ; VA=0069C8DA
c3_at 0xb8c0, 5, mov ecx, strict dword 0x6b6844 ; VA=0069C8DD
c3_at 0xb8c5, 5, mov edx, strict dword 0x6a6e7c ; VA=0069C8E2
c3_at 0xb8ca, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C8E7
c3_at 0xb8cc, 2, mov esi, dword [eax] ; VA=0069C8E9
c3_at 0xb8ce, 3, call dword [byte esi + 0x30] ; VA=0069C8EB
c3_at 0xb8d1, 5, mov ecx, strict dword 0x6b6878 ; VA=0069C8EE
c3_at 0xb8d6, 5, mov edx, strict dword 0x6a6eb4 ; VA=0069C8F3
c3_at 0xb8db, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C8F8
c3_at 0xb8dd, 2, mov esi, dword [eax] ; VA=0069C8FA
c3_at 0xb8df, 3, call dword [byte esi + 0x30] ; VA=0069C8FC
c3_at 0xb8e2, 5, mov ecx, strict dword 0x6b68a8 ; VA=0069C8FF
c3_at 0xb8e7, 5, mov edx, strict dword 0x6a6eec ; VA=0069C904
c3_at 0xb8ec, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C909
c3_at 0xb8ee, 2, mov esi, dword [eax] ; VA=0069C90B
c3_at 0xb8f0, 3, call dword [byte esi + 0x30] ; VA=0069C90D
c3_at 0xb8f3, 5, mov ecx, strict dword 0x6b68dc ; VA=0069C910
c3_at 0xb8f8, 5, mov edx, strict dword 0x6a6f28 ; VA=0069C915
c3_at 0xb8fd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C91A
c3_at 0xb8ff, 2, mov esi, dword [eax] ; VA=0069C91C
c3_at 0xb901, 3, call dword [byte esi + 0x30] ; VA=0069C91E
c3_at 0xb904, 5, mov ecx, strict dword 0x6b690c ; VA=0069C921
c3_at 0xb909, 5, mov edx, strict dword 0x6a6f5c ; VA=0069C926
c3_at 0xb90e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C92B
c3_at 0xb910, 2, mov esi, dword [eax] ; VA=0069C92D
c3_at 0xb912, 3, call dword [byte esi + 0x30] ; VA=0069C92F
c3_at 0xb915, 5, mov ecx, strict dword 0x6b6940 ; VA=0069C932
c3_at 0xb91a, 5, mov edx, strict dword 0x6a6f94 ; VA=0069C937
c3_at 0xb91f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C93C
c3_at 0xb921, 2, mov esi, dword [eax] ; VA=0069C93E
c3_at 0xb923, 3, call dword [byte esi + 0x30] ; VA=0069C940
c3_at 0xb926, 5, mov ecx, strict dword 0x6b696c ; VA=0069C943
c3_at 0xb92b, 5, mov edx, strict dword 0x6a6fcc ; VA=0069C948
c3_at 0xb930, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C94D
c3_at 0xb932, 2, mov esi, dword [eax] ; VA=0069C94F
c3_at 0xb934, 3, call dword [byte esi + 0x30] ; VA=0069C951
c3_at 0xb937, 5, mov ecx, strict dword 0x6b69a0 ; VA=0069C954
c3_at 0xb93c, 5, mov edx, strict dword 0x6a7008 ; VA=0069C959
c3_at 0xb941, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C95E
c3_at 0xb943, 2, mov esi, dword [eax] ; VA=0069C960
c3_at 0xb945, 3, call dword [byte esi + 0x30] ; VA=0069C962
c3_at 0xb948, 5, mov ecx, strict dword 0x6b69d0 ; VA=0069C965
c3_at 0xb94d, 5, mov edx, strict dword 0x6a703c ; VA=0069C96A
c3_at 0xb952, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C96F
c3_at 0xb954, 2, mov esi, dword [eax] ; VA=0069C971
c3_at 0xb956, 3, call dword [byte esi + 0x30] ; VA=0069C973
c3_at 0xb959, 5, mov ecx, strict dword 0x6b6a04 ; VA=0069C976
c3_at 0xb95e, 5, mov edx, strict dword 0x6a7074 ; VA=0069C97B
c3_at 0xb963, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C980
c3_at 0xb965, 2, mov esi, dword [eax] ; VA=0069C982
c3_at 0xb967, 3, call dword [byte esi + 0x30] ; VA=0069C984
c3_at 0xb96a, 5, mov ecx, strict dword 0x6b6a34 ; VA=0069C987
c3_at 0xb96f, 5, mov edx, strict dword 0x6a70ac ; VA=0069C98C
c3_at 0xb974, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C991
c3_at 0xb976, 2, mov esi, dword [eax] ; VA=0069C993
c3_at 0xb978, 3, call dword [byte esi + 0x30] ; VA=0069C995
c3_at 0xb97b, 5, mov ecx, strict dword 0x6b6a68 ; VA=0069C998
c3_at 0xb980, 5, mov edx, strict dword 0x6a70e8 ; VA=0069C99D
c3_at 0xb985, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C9A2
c3_at 0xb987, 2, mov esi, dword [eax] ; VA=0069C9A4
c3_at 0xb989, 3, call dword [byte esi + 0x30] ; VA=0069C9A6
c3_at 0xb98c, 5, mov ecx, strict dword 0x6b6ae0 ; VA=0069C9A9
c3_at 0xb991, 5, mov edx, strict dword 0x6a7138 ; VA=0069C9AE
c3_at 0xb996, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C9B3
c3_at 0xb998, 2, mov esi, dword [eax] ; VA=0069C9B5
c3_at 0xb99a, 3, call dword [byte esi + 0x30] ; VA=0069C9B7
c3_at 0xb99d, 5, mov ecx, strict dword 0x6b6b34 ; VA=0069C9BA
c3_at 0xb9a2, 5, mov edx, strict dword 0x6a719c ; VA=0069C9BF
c3_at 0xb9a7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C9C4
c3_at 0xb9a9, 2, mov esi, dword [eax] ; VA=0069C9C6
c3_at 0xb9ab, 3, call dword [byte esi + 0x30] ; VA=0069C9C8
c3_at 0xb9ae, 5, mov ecx, strict dword 0x6b6b60 ; VA=0069C9CB
c3_at 0xb9b3, 5, mov edx, strict dword 0x6a71d0 ; VA=0069C9D0
c3_at 0xb9b8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C9D5
c3_at 0xb9ba, 2, mov esi, dword [eax] ; VA=0069C9D7
c3_at 0xb9bc, 3, call dword [byte esi + 0x30] ; VA=0069C9D9
c3_at 0xb9bf, 5, mov ecx, strict dword 0x6b6b94 ; VA=0069C9DC
c3_at 0xb9c4, 5, mov edx, strict dword 0x6a7208 ; VA=0069C9E1
c3_at 0xb9c9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C9E6
c3_at 0xb9cb, 2, mov esi, dword [eax] ; VA=0069C9E8
c3_at 0xb9cd, 3, call dword [byte esi + 0x30] ; VA=0069C9EA
c3_at 0xb9d0, 5, mov ecx, strict dword 0x6b6bc0 ; VA=0069C9ED
c3_at 0xb9d5, 5, mov edx, strict dword 0x6a7240 ; VA=0069C9F2
c3_at 0xb9da, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069C9F7
c3_at 0xb9dc, 2, mov esi, dword [eax] ; VA=0069C9F9
c3_at 0xb9de, 3, call dword [byte esi + 0x30] ; VA=0069C9FB
c3_at 0xb9e1, 5, mov ecx, strict dword 0x6b6bf4 ; VA=0069C9FE
c3_at 0xb9e6, 5, mov edx, strict dword 0x6a727c ; VA=0069CA03
c3_at 0xb9eb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CA08
c3_at 0xb9ed, 2, mov esi, dword [eax] ; VA=0069CA0A
c3_at 0xb9ef, 3, call dword [byte esi + 0x30] ; VA=0069CA0C
c3_at 0xb9f2, 5, mov ecx, strict dword 0x6b6c88 ; VA=0069CA0F
c3_at 0xb9f7, 5, mov edx, strict dword 0x6a72bc ; VA=0069CA14
c3_at 0xb9fc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CA19
c3_at 0xb9fe, 2, mov esi, dword [eax] ; VA=0069CA1B
c3_at 0xba00, 3, call dword [byte esi + 0x30] ; VA=0069CA1D
c3_at 0xba03, 5, mov ecx, strict dword 0x6b6ce4 ; VA=0069CA20
c3_at 0xba08, 5, mov edx, strict dword 0x6a730c ; VA=0069CA25
c3_at 0xba0d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CA2A
c3_at 0xba0f, 2, mov esi, dword [eax] ; VA=0069CA2C
c3_at 0xba11, 3, call dword [byte esi + 0x30] ; VA=0069CA2E
c3_at 0xba14, 5, mov ecx, strict dword 0x6b6d18 ; VA=0069CA31
c3_at 0xba19, 5, mov edx, strict dword 0x6a7340 ; VA=0069CA36
c3_at 0xba1e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CA3B
c3_at 0xba20, 2, mov esi, dword [eax] ; VA=0069CA3D
c3_at 0xba22, 3, call dword [byte esi + 0x30] ; VA=0069CA3F
c3_at 0xba25, 5, mov ecx, strict dword 0x6b6dc8 ; VA=0069CA42
c3_at 0xba2a, 5, mov edx, strict dword 0x6a7390 ; VA=0069CA47
c3_at 0xba2f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CA4C
c3_at 0xba31, 2, mov esi, dword [eax] ; VA=0069CA4E
c3_at 0xba33, 3, call dword [byte esi + 0x30] ; VA=0069CA50
c3_at 0xba36, 5, mov ecx, strict dword 0x6b6e50 ; VA=0069CA53
c3_at 0xba3b, 5, mov edx, strict dword 0x6a73e0 ; VA=0069CA58
c3_at 0xba40, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CA5D
c3_at 0xba42, 2, mov esi, dword [eax] ; VA=0069CA5F
c3_at 0xba44, 3, call dword [byte esi + 0x30] ; VA=0069CA61
c3_at 0xba47, 5, mov ecx, strict dword 0x6b6f3c ; VA=0069CA64
c3_at 0xba4c, 5, mov edx, strict dword 0x6a7444 ; VA=0069CA69
c3_at 0xba51, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CA6E
c3_at 0xba53, 2, mov esi, dword [eax] ; VA=0069CA70
c3_at 0xba55, 3, call dword [byte esi + 0x30] ; VA=0069CA72
c3_at 0xba58, 5, mov ecx, strict dword 0x6b6fc8 ; VA=0069CA75
c3_at 0xba5d, 5, mov edx, strict dword 0x6a7488 ; VA=0069CA7A
c3_at 0xba62, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CA7F
c3_at 0xba64, 2, mov esi, dword [eax] ; VA=0069CA81
c3_at 0xba66, 3, call dword [byte esi + 0x30] ; VA=0069CA83
c3_at 0xba69, 5, mov ecx, strict dword 0x6b7048 ; VA=0069CA86
c3_at 0xba6e, 5, mov edx, strict dword 0x6a74d4 ; VA=0069CA8B
c3_at 0xba73, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CA90
c3_at 0xba75, 2, mov esi, dword [eax] ; VA=0069CA92
c3_at 0xba77, 3, call dword [byte esi + 0x30] ; VA=0069CA94
c3_at 0xba7a, 5, mov ecx, strict dword 0x6b70cc ; VA=0069CA97
c3_at 0xba7f, 5, mov edx, strict dword 0x6a751c ; VA=0069CA9C
c3_at 0xba84, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CAA1
c3_at 0xba86, 2, mov esi, dword [eax] ; VA=0069CAA3
c3_at 0xba88, 3, call dword [byte esi + 0x30] ; VA=0069CAA5
c3_at 0xba8b, 5, mov ecx, strict dword 0x6b7154 ; VA=0069CAA8
c3_at 0xba90, 5, mov edx, strict dword 0x6a7570 ; VA=0069CAAD
c3_at 0xba95, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CAB2
c3_at 0xba97, 2, mov esi, dword [eax] ; VA=0069CAB4
c3_at 0xba99, 3, call dword [byte esi + 0x30] ; VA=0069CAB6
c3_at 0xba9c, 5, mov ecx, strict dword 0x6b7228 ; VA=0069CAB9
c3_at 0xbaa1, 5, mov edx, strict dword 0x6a75c0 ; VA=0069CABE
c3_at 0xbaa6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CAC3
c3_at 0xbaa8, 2, mov esi, dword [eax] ; VA=0069CAC5
c3_at 0xbaaa, 3, call dword [byte esi + 0x30] ; VA=0069CAC7
c3_at 0xbaad, 5, mov ecx, strict dword 0x6b72fc ; VA=0069CACA
c3_at 0xbab2, 5, mov edx, strict dword 0x6a7614 ; VA=0069CACF
c3_at 0xbab7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CAD4
c3_at 0xbab9, 2, mov esi, dword [eax] ; VA=0069CAD6
c3_at 0xbabb, 3, call dword [byte esi + 0x30] ; VA=0069CAD8
c3_at 0xbabe, 5, mov ecx, strict dword 0x6b7384 ; VA=0069CADB
c3_at 0xbac3, 5, mov edx, strict dword 0x6a7664 ; VA=0069CAE0
c3_at 0xbac8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CAE5
c3_at 0xbaca, 2, mov esi, dword [eax] ; VA=0069CAE7
c3_at 0xbacc, 3, call dword [byte esi + 0x30] ; VA=0069CAE9
c3_at 0xbacf, 5, mov ecx, strict dword 0x6b7460 ; VA=0069CAEC
c3_at 0xbad4, 5, mov edx, strict dword 0x6a76b4 ; VA=0069CAF1
c3_at 0xbad9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CAF6
c3_at 0xbadb, 2, mov esi, dword [eax] ; VA=0069CAF8
c3_at 0xbadd, 3, call dword [byte esi + 0x30] ; VA=0069CAFA
c3_at 0xbae0, 5, mov ecx, strict dword 0x6b74e4 ; VA=0069CAFD
c3_at 0xbae5, 5, mov edx, strict dword 0x6a7700 ; VA=0069CB02
c3_at 0xbaea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CB07
c3_at 0xbaec, 2, mov esi, dword [eax] ; VA=0069CB09
c3_at 0xbaee, 3, call dword [byte esi + 0x30] ; VA=0069CB0B
c3_at 0xbaf1, 5, mov ecx, strict dword 0x6b7564 ; VA=0069CB0E
c3_at 0xbaf6, 5, mov edx, strict dword 0x6a7754 ; VA=0069CB13
c3_at 0xbafb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CB18
c3_at 0xbafd, 2, mov esi, dword [eax] ; VA=0069CB1A
c3_at 0xbaff, 3, call dword [byte esi + 0x30] ; VA=0069CB1C
c3_at 0xbb02, 5, mov ecx, strict dword 0x6b7624 ; VA=0069CB1F
c3_at 0xbb07, 5, mov edx, strict dword 0x6a77b4 ; VA=0069CB24
c3_at 0xbb0c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CB29
c3_at 0xbb0e, 2, mov esi, dword [eax] ; VA=0069CB2B
c3_at 0xbb10, 3, call dword [byte esi + 0x30] ; VA=0069CB2D
c3_at 0xbb13, 5, mov ecx, strict dword 0x6b76a8 ; VA=0069CB30
c3_at 0xbb18, 5, mov edx, strict dword 0x6a77fc ; VA=0069CB35
c3_at 0xbb1d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CB3A
c3_at 0xbb1f, 2, mov esi, dword [eax] ; VA=0069CB3C
c3_at 0xbb21, 3, call dword [byte esi + 0x30] ; VA=0069CB3E
c3_at 0xbb24, 5, mov ecx, strict dword 0x6b7728 ; VA=0069CB41
c3_at 0xbb29, 5, mov edx, strict dword 0x6a7848 ; VA=0069CB46
c3_at 0xbb2e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CB4B
c3_at 0xbb30, 2, mov esi, dword [eax] ; VA=0069CB4D
c3_at 0xbb32, 3, call dword [byte esi + 0x30] ; VA=0069CB4F
c3_at 0xbb35, 5, mov ecx, strict dword 0x6b77ac ; VA=0069CB52
c3_at 0xbb3a, 5, mov edx, strict dword 0x6a7890 ; VA=0069CB57
c3_at 0xbb3f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CB5C
c3_at 0xbb41, 2, mov esi, dword [eax] ; VA=0069CB5E
c3_at 0xbb43, 3, call dword [byte esi + 0x30] ; VA=0069CB60
c3_at 0xbb46, 5, mov ecx, strict dword 0x6b782c ; VA=0069CB63
c3_at 0xbb4b, 5, mov edx, strict dword 0x6a78dc ; VA=0069CB68
c3_at 0xbb50, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CB6D
c3_at 0xbb52, 2, mov esi, dword [eax] ; VA=0069CB6F
c3_at 0xbb54, 3, call dword [byte esi + 0x30] ; VA=0069CB71
c3_at 0xbb57, 5, mov ecx, strict dword 0x6b7884 ; VA=0069CB74
c3_at 0xbb5c, 5, mov edx, strict dword 0x6a7954 ; VA=0069CB79
c3_at 0xbb61, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CB7E
c3_at 0xbb63, 2, mov esi, dword [eax] ; VA=0069CB80
c3_at 0xbb65, 3, call dword [byte esi + 0x30] ; VA=0069CB82
c3_at 0xbb68, 5, mov ecx, strict dword 0x6b791c ; VA=0069CB85
c3_at 0xbb6d, 5, mov edx, strict dword 0x6a7994 ; VA=0069CB8A
c3_at 0xbb72, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CB8F
c3_at 0xbb74, 2, mov esi, dword [eax] ; VA=0069CB91
c3_at 0xbb76, 3, call dword [byte esi + 0x30] ; VA=0069CB93
c3_at 0xbb79, 5, mov ecx, strict dword 0x6b79fc ; VA=0069CB96
c3_at 0xbb7e, 5, mov edx, strict dword 0x6a79dc ; VA=0069CB9B
c3_at 0xbb83, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CBA0
c3_at 0xbb85, 2, mov esi, dword [eax] ; VA=0069CBA2
c3_at 0xbb87, 3, call dword [byte esi + 0x30] ; VA=0069CBA4
c3_at 0xbb8a, 5, mov ecx, strict dword 0x6b7a7c ; VA=0069CBA7
c3_at 0xbb8f, 5, mov edx, strict dword 0x6a7a14 ; VA=0069CBAC
c3_at 0xbb94, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CBB1
c3_at 0xbb96, 2, mov esi, dword [eax] ; VA=0069CBB3
c3_at 0xbb98, 3, call dword [byte esi + 0x30] ; VA=0069CBB5
c3_at 0xbb9b, 5, mov ecx, strict dword 0x6b7b10 ; VA=0069CBB8
c3_at 0xbba0, 5, mov edx, strict dword 0x6a7a64 ; VA=0069CBBD
c3_at 0xbba5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CBC2
c3_at 0xbba7, 2, mov esi, dword [eax] ; VA=0069CBC4
c3_at 0xbba9, 3, call dword [byte esi + 0x30] ; VA=0069CBC6
c3_at 0xbbac, 5, mov ecx, strict dword 0x6b7b78 ; VA=0069CBC9
c3_at 0xbbb1, 5, mov edx, strict dword 0x6a7ac4 ; VA=0069CBCE
c3_at 0xbbb6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CBD3
c3_at 0xbbb8, 2, mov esi, dword [eax] ; VA=0069CBD5
c3_at 0xbbba, 3, call dword [byte esi + 0x30] ; VA=0069CBD7
c3_at 0xbbbd, 5, mov ecx, strict dword 0x6b7bb8 ; VA=0069CBDA
c3_at 0xbbc2, 5, mov edx, strict dword 0x6a7b1c ; VA=0069CBDF
c3_at 0xbbc7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CBE4
c3_at 0xbbc9, 2, mov esi, dword [eax] ; VA=0069CBE6
c3_at 0xbbcb, 3, call dword [byte esi + 0x30] ; VA=0069CBE8
c3_at 0xbbce, 5, mov ecx, strict dword 0x6b7c48 ; VA=0069CBEB
c3_at 0xbbd3, 5, mov edx, strict dword 0x6a7b70 ; VA=0069CBF0
c3_at 0xbbd8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CBF5
c3_at 0xbbda, 2, mov esi, dword [eax] ; VA=0069CBF7
c3_at 0xbbdc, 3, call dword [byte esi + 0x30] ; VA=0069CBF9
c3_at 0xbbdf, 5, mov ecx, strict dword 0x6b7c7c ; VA=0069CBFC
c3_at 0xbbe4, 5, mov edx, strict dword 0x6a7bb0 ; VA=0069CC01
c3_at 0xbbe9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CC06
c3_at 0xbbeb, 2, mov esi, dword [eax] ; VA=0069CC08
c3_at 0xbbed, 3, call dword [byte esi + 0x30] ; VA=0069CC0A
c3_at 0xbbf0, 5, mov ecx, strict dword 0x6b7cb0 ; VA=0069CC0D
c3_at 0xbbf5, 5, mov edx, strict dword 0x6a7bf0 ; VA=0069CC12
c3_at 0xbbfa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CC17
c3_at 0xbbfc, 2, mov esi, dword [eax] ; VA=0069CC19
c3_at 0xbbfe, 3, call dword [byte esi + 0x30] ; VA=0069CC1B
c3_at 0xbc01, 5, mov ecx, strict dword 0x6b7d3c ; VA=0069CC1E
c3_at 0xbc06, 5, mov edx, strict dword 0x6a7c3c ; VA=0069CC23
c3_at 0xbc0b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CC28
c3_at 0xbc0d, 2, mov esi, dword [eax] ; VA=0069CC2A
c3_at 0xbc0f, 3, call dword [byte esi + 0x30] ; VA=0069CC2C
c3_at 0xbc12, 5, mov ecx, strict dword 0x6b7d54 ; VA=0069CC2F
c3_at 0xbc17, 5, mov edx, strict dword 0x6a7c7c ; VA=0069CC34
c3_at 0xbc1c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CC39
c3_at 0xbc1e, 2, mov esi, dword [eax] ; VA=0069CC3B
c3_at 0xbc20, 3, call dword [byte esi + 0x30] ; VA=0069CC3D
c3_at 0xbc23, 5, mov ecx, strict dword 0x6b7ddc ; VA=0069CC40
c3_at 0xbc28, 5, mov edx, strict dword 0x6a7cd0 ; VA=0069CC45
c3_at 0xbc2d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CC4A
c3_at 0xbc2f, 2, mov esi, dword [eax] ; VA=0069CC4C
c3_at 0xbc31, 3, call dword [byte esi + 0x30] ; VA=0069CC4E
c3_at 0xbc34, 5, mov ecx, strict dword 0x6b7df4 ; VA=0069CC51
c3_at 0xbc39, 5, mov edx, strict dword 0x6a7d10 ; VA=0069CC56
c3_at 0xbc3e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CC5B
c3_at 0xbc40, 2, mov esi, dword [eax] ; VA=0069CC5D
c3_at 0xbc42, 3, call dword [byte esi + 0x30] ; VA=0069CC5F
c3_at 0xbc45, 5, mov ecx, strict dword 0x6b7e7c ; VA=0069CC62
c3_at 0xbc4a, 5, mov edx, strict dword 0x6a7d64 ; VA=0069CC67
c3_at 0xbc4f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CC6C
c3_at 0xbc51, 2, mov esi, dword [eax] ; VA=0069CC6E
c3_at 0xbc53, 3, call dword [byte esi + 0x30] ; VA=0069CC70
c3_at 0xbc56, 5, mov ecx, strict dword 0x6b7edc ; VA=0069CC73
c3_at 0xbc5b, 5, mov edx, strict dword 0x6a7dec ; VA=0069CC78
c3_at 0xbc60, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CC7D
c3_at 0xbc62, 2, mov esi, dword [eax] ; VA=0069CC7F
c3_at 0xbc64, 3, call dword [byte esi + 0x30] ; VA=0069CC81
c3_at 0xbc67, 5, mov ecx, strict dword 0x6b7f44 ; VA=0069CC84
c3_at 0xbc6c, 5, mov edx, strict dword 0x6a7e70 ; VA=0069CC89
c3_at 0xbc71, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CC8E
c3_at 0xbc73, 2, mov esi, dword [eax] ; VA=0069CC90
c3_at 0xbc75, 3, call dword [byte esi + 0x30] ; VA=0069CC92
c3_at 0xbc78, 5, mov ecx, strict dword 0x6b7f60 ; VA=0069CC95
c3_at 0xbc7d, 5, mov edx, strict dword 0x6a7ec4 ; VA=0069CC9A
c3_at 0xbc82, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CC9F
c3_at 0xbc84, 2, mov esi, dword [eax] ; VA=0069CCA1
c3_at 0xbc86, 3, call dword [byte esi + 0x30] ; VA=0069CCA3
c3_at 0xbc89, 5, mov ecx, strict dword 0x6b7f74 ; VA=0069CCA6
c3_at 0xbc8e, 5, mov edx, strict dword 0x6a7f0c ; VA=0069CCAB
c3_at 0xbc93, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CCB0
c3_at 0xbc95, 2, mov esi, dword [eax] ; VA=0069CCB2
c3_at 0xbc97, 3, call dword [byte esi + 0x30] ; VA=0069CCB4
c3_at 0xbc9a, 5, mov ecx, strict dword 0x6b7f88 ; VA=0069CCB7
c3_at 0xbc9f, 5, mov edx, strict dword 0x6a7f44 ; VA=0069CCBC
c3_at 0xbca4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CCC1
c3_at 0xbca6, 2, mov esi, dword [eax] ; VA=0069CCC3
c3_at 0xbca8, 3, call dword [byte esi + 0x30] ; VA=0069CCC5
c3_at 0xbcab, 5, mov ecx, strict dword 0x6b8010 ; VA=0069CCC8
c3_at 0xbcb0, 5, mov edx, strict dword 0x6a7fa8 ; VA=0069CCCD
c3_at 0xbcb5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CCD2
c3_at 0xbcb7, 2, mov esi, dword [eax] ; VA=0069CCD4
c3_at 0xbcb9, 3, call dword [byte esi + 0x30] ; VA=0069CCD6
c3_at 0xbcbc, 5, mov ecx, strict dword 0x6b80dc ; VA=0069CCD9
c3_at 0xbcc1, 5, mov edx, strict dword 0x6a8040 ; VA=0069CCDE
c3_at 0xbcc6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CCE3
c3_at 0xbcc8, 2, mov esi, dword [eax] ; VA=0069CCE5
c3_at 0xbcca, 3, call dword [byte esi + 0x30] ; VA=0069CCE7
c3_at 0xbccd, 5, mov ecx, strict dword 0x6b8110 ; VA=0069CCEA
c3_at 0xbcd2, 5, mov edx, strict dword 0x6a8070 ; VA=0069CCEF
c3_at 0xbcd7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CCF4
c3_at 0xbcd9, 2, mov esi, dword [eax] ; VA=0069CCF6
c3_at 0xbcdb, 3, call dword [byte esi + 0x30] ; VA=0069CCF8
c3_at 0xbcde, 5, mov ecx, strict dword 0x6b8168 ; VA=0069CCFB
c3_at 0xbce3, 5, mov edx, strict dword 0x6a80a8 ; VA=0069CD00
c3_at 0xbce8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CD05
c3_at 0xbcea, 2, mov esi, dword [eax] ; VA=0069CD07
c3_at 0xbcec, 3, call dword [byte esi + 0x30] ; VA=0069CD09
c3_at 0xbcef, 5, mov ecx, strict dword 0x6b817c ; VA=0069CD0C
c3_at 0xbcf4, 5, mov edx, strict dword 0x6a80d0 ; VA=0069CD11
c3_at 0xbcf9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CD16
c3_at 0xbcfb, 2, mov esi, dword [eax] ; VA=0069CD18
c3_at 0xbcfd, 3, call dword [byte esi + 0x30] ; VA=0069CD1A
c3_at 0xbd00, 5, mov ecx, strict dword 0x6b8198 ; VA=0069CD1D
c3_at 0xbd05, 5, mov edx, strict dword 0x6a8100 ; VA=0069CD22
c3_at 0xbd0a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CD27
c3_at 0xbd0c, 2, mov esi, dword [eax] ; VA=0069CD29
c3_at 0xbd0e, 3, call dword [byte esi + 0x30] ; VA=0069CD2B
c3_at 0xbd11, 5, mov ecx, strict dword 0x6b81bc ; VA=0069CD2E
c3_at 0xbd16, 5, mov edx, strict dword 0x6a812c ; VA=0069CD33
c3_at 0xbd1b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CD38
c3_at 0xbd1d, 2, mov esi, dword [eax] ; VA=0069CD3A
c3_at 0xbd1f, 3, call dword [byte esi + 0x30] ; VA=0069CD3C
c3_at 0xbd22, 5, mov ecx, strict dword 0x6b81e0 ; VA=0069CD3F
c3_at 0xbd27, 5, mov edx, strict dword 0x6a815c ; VA=0069CD44
c3_at 0xbd2c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CD49
c3_at 0xbd2e, 2, mov esi, dword [eax] ; VA=0069CD4B
c3_at 0xbd30, 3, call dword [byte esi + 0x30] ; VA=0069CD4D
c3_at 0xbd33, 5, mov ecx, strict dword 0x6b8204 ; VA=0069CD50
c3_at 0xbd38, 5, mov edx, strict dword 0x6a8188 ; VA=0069CD55
c3_at 0xbd3d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CD5A
c3_at 0xbd3f, 2, mov esi, dword [eax] ; VA=0069CD5C
c3_at 0xbd41, 3, call dword [byte esi + 0x30] ; VA=0069CD5E
c3_at 0xbd44, 5, mov ecx, strict dword 0x6b8228 ; VA=0069CD61
c3_at 0xbd49, 5, mov edx, strict dword 0x6a81b8 ; VA=0069CD66
c3_at 0xbd4e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CD6B
c3_at 0xbd50, 2, mov esi, dword [eax] ; VA=0069CD6D
c3_at 0xbd52, 3, call dword [byte esi + 0x30] ; VA=0069CD6F
c3_at 0xbd55, 5, mov ecx, strict dword 0x6b8244 ; VA=0069CD72
c3_at 0xbd5a, 5, mov edx, strict dword 0x6a81e4 ; VA=0069CD77
c3_at 0xbd5f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CD7C
c3_at 0xbd61, 2, mov esi, dword [eax] ; VA=0069CD7E
c3_at 0xbd63, 3, call dword [byte esi + 0x30] ; VA=0069CD80
c3_at 0xbd66, 5, mov ecx, strict dword 0x6b8268 ; VA=0069CD83
c3_at 0xbd6b, 5, mov edx, strict dword 0x6a8214 ; VA=0069CD88
c3_at 0xbd70, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CD8D
c3_at 0xbd72, 2, mov esi, dword [eax] ; VA=0069CD8F
c3_at 0xbd74, 3, call dword [byte esi + 0x30] ; VA=0069CD91
c3_at 0xbd77, 5, mov ecx, strict dword 0x6b82c4 ; VA=0069CD94
c3_at 0xbd7c, 5, mov edx, strict dword 0x6a8244 ; VA=0069CD99
c3_at 0xbd81, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CD9E
c3_at 0xbd83, 2, mov esi, dword [eax] ; VA=0069CDA0
c3_at 0xbd85, 3, call dword [byte esi + 0x30] ; VA=0069CDA2
c3_at 0xbd88, 5, mov ecx, strict dword 0x6b82e8 ; VA=0069CDA5
c3_at 0xbd8d, 5, mov edx, strict dword 0x6a8268 ; VA=0069CDAA
c3_at 0xbd92, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CDAF
c3_at 0xbd94, 2, mov esi, dword [eax] ; VA=0069CDB1
c3_at 0xbd96, 3, call dword [byte esi + 0x30] ; VA=0069CDB3
c3_at 0xbd99, 5, mov ecx, strict dword 0x6b8344 ; VA=0069CDB6
c3_at 0xbd9e, 5, mov edx, strict dword 0x6a8298 ; VA=0069CDBB
c3_at 0xbda3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CDC0
c3_at 0xbda5, 2, mov esi, dword [eax] ; VA=0069CDC2
c3_at 0xbda7, 3, call dword [byte esi + 0x30] ; VA=0069CDC4
c3_at 0xbdaa, 5, mov ecx, strict dword 0x6b8370 ; VA=0069CDC7
c3_at 0xbdaf, 5, mov edx, strict dword 0x6a82c8 ; VA=0069CDCC
c3_at 0xbdb4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CDD1
c3_at 0xbdb6, 2, mov esi, dword [eax] ; VA=0069CDD3
c3_at 0xbdb8, 3, call dword [byte esi + 0x30] ; VA=0069CDD5
c3_at 0xbdbb, 5, mov ecx, strict dword 0x6b8394 ; VA=0069CDD8
c3_at 0xbdc0, 5, mov edx, strict dword 0x6a82ec ; VA=0069CDDD
c3_at 0xbdc5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CDE2
c3_at 0xbdc7, 2, mov esi, dword [eax] ; VA=0069CDE4
c3_at 0xbdc9, 3, call dword [byte esi + 0x30] ; VA=0069CDE6
c3_at 0xbdcc, 5, mov ecx, strict dword 0x6b83bc ; VA=0069CDE9
c3_at 0xbdd1, 5, mov edx, strict dword 0x6a8314 ; VA=0069CDEE
c3_at 0xbdd6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CDF3
c3_at 0xbdd8, 2, mov esi, dword [eax] ; VA=0069CDF5
c3_at 0xbdda, 3, call dword [byte esi + 0x30] ; VA=0069CDF7
c3_at 0xbddd, 5, mov ecx, strict dword 0x6b8418 ; VA=0069CDFA
c3_at 0xbde2, 5, mov edx, strict dword 0x6a8344 ; VA=0069CDFF
c3_at 0xbde7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CE04
c3_at 0xbde9, 2, mov esi, dword [eax] ; VA=0069CE06
c3_at 0xbdeb, 3, call dword [byte esi + 0x30] ; VA=0069CE08
c3_at 0xbdee, 5, mov ecx, strict dword 0x6b8438 ; VA=0069CE0B
c3_at 0xbdf3, 5, mov edx, strict dword 0x6a836c ; VA=0069CE10
c3_at 0xbdf8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CE15
c3_at 0xbdfa, 2, mov esi, dword [eax] ; VA=0069CE17
c3_at 0xbdfc, 3, call dword [byte esi + 0x30] ; VA=0069CE19
c3_at 0xbdff, 5, mov ecx, strict dword 0x6b8460 ; VA=0069CE1C
c3_at 0xbe04, 5, mov edx, strict dword 0x6a839c ; VA=0069CE21
c3_at 0xbe09, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CE26
c3_at 0xbe0b, 2, mov esi, dword [eax] ; VA=0069CE28
c3_at 0xbe0d, 3, call dword [byte esi + 0x30] ; VA=0069CE2A
c3_at 0xbe10, 5, mov ecx, strict dword 0x6b84e0 ; VA=0069CE2D
c3_at 0xbe15, 5, mov edx, strict dword 0x6a83d4 ; VA=0069CE32
c3_at 0xbe1a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CE37
c3_at 0xbe1c, 2, mov esi, dword [eax] ; VA=0069CE39
c3_at 0xbe1e, 3, call dword [byte esi + 0x30] ; VA=0069CE3B
c3_at 0xbe21, 5, mov ecx, strict dword 0x6b8524 ; VA=0069CE3E
c3_at 0xbe26, 5, mov edx, strict dword 0x6a8408 ; VA=0069CE43
c3_at 0xbe2b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CE48
c3_at 0xbe2d, 2, mov esi, dword [eax] ; VA=0069CE4A
c3_at 0xbe2f, 3, call dword [byte esi + 0x30] ; VA=0069CE4C
c3_at 0xbe32, 5, mov ecx, strict dword 0x6b855c ; VA=0069CE4F
c3_at 0xbe37, 5, mov edx, strict dword 0x6a8440 ; VA=0069CE54
c3_at 0xbe3c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CE59
c3_at 0xbe3e, 2, mov esi, dword [eax] ; VA=0069CE5B
c3_at 0xbe40, 3, call dword [byte esi + 0x30] ; VA=0069CE5D
c3_at 0xbe43, 5, mov ecx, strict dword 0x6b8584 ; VA=0069CE60
c3_at 0xbe48, 5, mov edx, strict dword 0x6a8474 ; VA=0069CE65
c3_at 0xbe4d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CE6A
c3_at 0xbe4f, 2, mov esi, dword [eax] ; VA=0069CE6C
c3_at 0xbe51, 3, call dword [byte esi + 0x30] ; VA=0069CE6E
c3_at 0xbe54, 5, mov ecx, strict dword 0x6b85a4 ; VA=0069CE71
c3_at 0xbe59, 5, mov edx, strict dword 0x6a84a0 ; VA=0069CE76
c3_at 0xbe5e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CE7B
c3_at 0xbe60, 2, mov esi, dword [eax] ; VA=0069CE7D
c3_at 0xbe62, 3, call dword [byte esi + 0x30] ; VA=0069CE7F
c3_at 0xbe65, 5, mov ecx, strict dword 0x6b85c0 ; VA=0069CE82
c3_at 0xbe6a, 5, mov edx, strict dword 0x6a84cc ; VA=0069CE87
c3_at 0xbe6f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CE8C
c3_at 0xbe71, 2, mov esi, dword [eax] ; VA=0069CE8E
c3_at 0xbe73, 3, call dword [byte esi + 0x30] ; VA=0069CE90
c3_at 0xbe76, 5, mov ecx, strict dword 0x6b85e4 ; VA=0069CE93
c3_at 0xbe7b, 5, mov edx, strict dword 0x6a84fc ; VA=0069CE98
c3_at 0xbe80, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CE9D
c3_at 0xbe82, 2, mov esi, dword [eax] ; VA=0069CE9F
c3_at 0xbe84, 3, call dword [byte esi + 0x30] ; VA=0069CEA1
c3_at 0xbe87, 5, mov ecx, strict dword 0x6b8600 ; VA=0069CEA4
c3_at 0xbe8c, 5, mov edx, strict dword 0x6a851c ; VA=0069CEA9
c3_at 0xbe91, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CEAE
c3_at 0xbe93, 2, mov esi, dword [eax] ; VA=0069CEB0
c3_at 0xbe95, 3, call dword [byte esi + 0x30] ; VA=0069CEB2
c3_at 0xbe98, 5, mov ecx, strict dword 0x6b8680 ; VA=0069CEB5
c3_at 0xbe9d, 5, mov edx, strict dword 0x6a8598 ; VA=0069CEBA
c3_at 0xbea2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CEBF
c3_at 0xbea4, 2, mov esi, dword [eax] ; VA=0069CEC1
c3_at 0xbea6, 3, call dword [byte esi + 0x30] ; VA=0069CEC3
c3_at 0xbea9, 5, mov ecx, strict dword 0x6b86f8 ; VA=0069CEC6
c3_at 0xbeae, 5, mov edx, strict dword 0x6a8604 ; VA=0069CECB
c3_at 0xbeb3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CED0
c3_at 0xbeb5, 2, mov esi, dword [eax] ; VA=0069CED2
c3_at 0xbeb7, 3, call dword [byte esi + 0x30] ; VA=0069CED4
c3_at 0xbeba, 5, mov ecx, strict dword 0x6b8700 ; VA=0069CED7
c3_at 0xbebf, 5, mov edx, strict dword 0x6a863c ; VA=0069CEDC
c3_at 0xbec4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CEE1
c3_at 0xbec6, 2, mov esi, dword [eax] ; VA=0069CEE3
c3_at 0xbec8, 3, call dword [byte esi + 0x30] ; VA=0069CEE5
c3_at 0xbecb, 5, mov ecx, strict dword 0x6b8710 ; VA=0069CEE8
c3_at 0xbed0, 5, mov edx, strict dword 0x6a8680 ; VA=0069CEED
c3_at 0xbed5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CEF2
c3_at 0xbed7, 2, mov esi, dword [eax] ; VA=0069CEF4
c3_at 0xbed9, 3, call dword [byte esi + 0x30] ; VA=0069CEF6
c3_at 0xbedc, 5, mov ecx, strict dword 0x6b8718 ; VA=0069CEF9
c3_at 0xbee1, 5, mov edx, strict dword 0x6a86b8 ; VA=0069CEFE
c3_at 0xbee6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CF03
c3_at 0xbee8, 2, mov esi, dword [eax] ; VA=0069CF05
c3_at 0xbeea, 3, call dword [byte esi + 0x30] ; VA=0069CF07
c3_at 0xbeed, 5, mov ecx, strict dword 0x6b8728 ; VA=0069CF0A
c3_at 0xbef2, 5, mov edx, strict dword 0x6a86fc ; VA=0069CF0F
c3_at 0xbef7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CF14
c3_at 0xbef9, 2, mov esi, dword [eax] ; VA=0069CF16
c3_at 0xbefb, 3, call dword [byte esi + 0x30] ; VA=0069CF18
c3_at 0xbefe, 5, mov ecx, strict dword 0x6b8730 ; VA=0069CF1B
c3_at 0xbf03, 5, mov edx, strict dword 0x6a8728 ; VA=0069CF20
c3_at 0xbf08, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CF25
c3_at 0xbf0a, 2, mov esi, dword [eax] ; VA=0069CF27
c3_at 0xbf0c, 3, call dword [byte esi + 0x30] ; VA=0069CF29
c3_at 0xbf0f, 5, mov ecx, strict dword 0x6b8788 ; VA=0069CF2C
c3_at 0xbf14, 5, mov edx, strict dword 0x6a8770 ; VA=0069CF31
c3_at 0xbf19, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CF36
c3_at 0xbf1b, 2, mov esi, dword [eax] ; VA=0069CF38
c3_at 0xbf1d, 3, call dword [byte esi + 0x30] ; VA=0069CF3A
c3_at 0xbf20, 5, mov ecx, strict dword 0x6b87ac ; VA=0069CF3D
c3_at 0xbf25, 5, mov edx, strict dword 0x6a87b8 ; VA=0069CF42
c3_at 0xbf2a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CF47
c3_at 0xbf2c, 2, mov esi, dword [eax] ; VA=0069CF49
c3_at 0xbf2e, 3, call dword [byte esi + 0x30] ; VA=0069CF4B
c3_at 0xbf31, 5, mov ecx, strict dword 0x6b8804 ; VA=0069CF4E
c3_at 0xbf36, 5, mov edx, strict dword 0x6a87f4 ; VA=0069CF53
c3_at 0xbf3b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CF58
c3_at 0xbf3d, 2, mov esi, dword [eax] ; VA=0069CF5A
c3_at 0xbf3f, 3, call dword [byte esi + 0x30] ; VA=0069CF5C
c3_at 0xbf42, 5, mov ecx, strict dword 0x6b881c ; VA=0069CF5F
c3_at 0xbf47, 5, mov edx, strict dword 0x6a8828 ; VA=0069CF64
c3_at 0xbf4c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CF69
c3_at 0xbf4e, 2, mov esi, dword [eax] ; VA=0069CF6B
c3_at 0xbf50, 3, call dword [byte esi + 0x30] ; VA=0069CF6D
c3_at 0xbf53, 5, mov ecx, strict dword 0x6b882c ; VA=0069CF70
c3_at 0xbf58, 5, mov edx, strict dword 0x6a8854 ; VA=0069CF75
c3_at 0xbf5d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CF7A
c3_at 0xbf5f, 2, mov esi, dword [eax] ; VA=0069CF7C
c3_at 0xbf61, 3, call dword [byte esi + 0x30] ; VA=0069CF7E
c3_at 0xbf64, 5, mov ecx, strict dword 0x6b8888 ; VA=0069CF81
c3_at 0xbf69, 5, mov edx, strict dword 0x6a8884 ; VA=0069CF86
c3_at 0xbf6e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CF8B
c3_at 0xbf70, 2, mov esi, dword [eax] ; VA=0069CF8D
c3_at 0xbf72, 3, call dword [byte esi + 0x30] ; VA=0069CF8F
c3_at 0xbf75, 5, mov ecx, strict dword 0x6b88a0 ; VA=0069CF92
c3_at 0xbf7a, 5, mov edx, strict dword 0x6a88c8 ; VA=0069CF97
c3_at 0xbf7f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CF9C
c3_at 0xbf81, 2, mov esi, dword [eax] ; VA=0069CF9E
c3_at 0xbf83, 3, call dword [byte esi + 0x30] ; VA=0069CFA0
c3_at 0xbf86, 5, mov ecx, strict dword 0x6b88b0 ; VA=0069CFA3
c3_at 0xbf8b, 5, mov edx, strict dword 0x6a8900 ; VA=0069CFA8
c3_at 0xbf90, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CFAD
c3_at 0xbf92, 2, mov esi, dword [eax] ; VA=0069CFAF
c3_at 0xbf94, 3, call dword [byte esi + 0x30] ; VA=0069CFB1
c3_at 0xbf97, 5, mov ecx, strict dword 0x6b88c8 ; VA=0069CFB4
c3_at 0xbf9c, 5, mov edx, strict dword 0x6a8944 ; VA=0069CFB9
c3_at 0xbfa1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CFBE
c3_at 0xbfa3, 2, mov esi, dword [eax] ; VA=0069CFC0
c3_at 0xbfa5, 3, call dword [byte esi + 0x30] ; VA=0069CFC2
c3_at 0xbfa8, 5, mov ecx, strict dword 0x6b88d8 ; VA=0069CFC5
c3_at 0xbfad, 5, mov edx, strict dword 0x6a897c ; VA=0069CFCA
c3_at 0xbfb2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CFCF
c3_at 0xbfb4, 2, mov esi, dword [eax] ; VA=0069CFD1
c3_at 0xbfb6, 3, call dword [byte esi + 0x30] ; VA=0069CFD3
c3_at 0xbfb9, 5, mov ecx, strict dword 0x6b88f0 ; VA=0069CFD6
c3_at 0xbfbe, 5, mov edx, strict dword 0x6a89bc ; VA=0069CFDB
c3_at 0xbfc3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CFE0
c3_at 0xbfc5, 2, mov esi, dword [eax] ; VA=0069CFE2
c3_at 0xbfc7, 3, call dword [byte esi + 0x30] ; VA=0069CFE4
c3_at 0xbfca, 5, mov ecx, strict dword 0x6b8900 ; VA=0069CFE7
c3_at 0xbfcf, 5, mov edx, strict dword 0x6a89f0 ; VA=0069CFEC
c3_at 0xbfd4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069CFF1
c3_at 0xbfd6, 2, mov esi, dword [eax] ; VA=0069CFF3
c3_at 0xbfd8, 3, call dword [byte esi + 0x30] ; VA=0069CFF5
c3_at 0xbfdb, 5, mov ecx, strict dword 0x6b892c ; VA=0069CFF8
c3_at 0xbfe0, 5, mov edx, strict dword 0x6a8a28 ; VA=0069CFFD
c3_at 0xbfe5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069D002
c3_at 0xbfe7, 2, mov esi, dword [eax] ; VA=0069D004
c3_at 0xbfe9, 3, call dword [byte esi + 0x30] ; VA=0069D006
c3_at 0xbfec, 5, mov ecx, strict dword 0x6b8958 ; VA=0069D009
c3_at 0xbff1, 5, mov edx, strict dword 0x6a8a60 ; VA=0069D00E
c3_at 0xbff6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069D013
c3_at 0xbff8, 2, mov esi, dword [eax] ; VA=0069D015
c3_at 0xbffa, 3, call dword [byte esi + 0x30] ; VA=0069D017
c3_at 0xbffd, 5, mov ecx, strict dword 0x6b8984 ; VA=0069D01A
c3_at 0xc002, 5, mov edx, strict dword 0x6a8a9c ; VA=0069D01F
c3_at 0xc007, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069D024
c3_at 0xc009, 2, mov esi, dword [eax] ; VA=0069D026
c3_at 0xc00b, 3, call dword [byte esi + 0x30] ; VA=0069D028
c3_at 0xc00e, 5, mov ecx, strict dword 0x6b89b0 ; VA=0069D02B
c3_at 0xc013, 5, mov edx, strict dword 0x6a8ad4 ; VA=0069D030
c3_at 0xc018, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069D035
c3_at 0xc01a, 2, mov esi, dword [eax] ; VA=0069D037
c3_at 0xc01c, 3, call dword [byte esi + 0x30] ; VA=0069D039
c3_at 0xc01f, 5, mov ecx, strict dword 0x6b89dc ; VA=0069D03C
c3_at 0xc024, 5, mov edx, strict dword 0x6a8b0c ; VA=0069D041
c3_at 0xc029, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069D046
c3_at 0xc02b, 2, mov esi, dword [eax] ; VA=0069D048
c3_at 0xc02d, 3, call dword [byte esi + 0x30] ; VA=0069D04A
c3_at 0xc030, 5, mov ecx, strict dword 0x6b89f8 ; VA=0069D04D
c3_at 0xc035, 5, mov edx, strict dword 0x6a8b58 ; VA=0069D052
c3_at 0xc03a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069D057
c3_at 0xc03c, 2, mov esi, dword [eax] ; VA=0069D059
c3_at 0xc03e, 3, call dword [byte esi + 0x30] ; VA=0069D05B
c3_at 0xc041, 5, mov ecx, strict dword 0x6b8a18 ; VA=0069D05E
c3_at 0xc046, 5, mov edx, strict dword 0x6a8b88 ; VA=0069D063
c3_at 0xc04b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069D068
c3_at 0xc04d, 2, mov esi, dword [eax] ; VA=0069D06A
c3_at 0xc04f, 3, call dword [byte esi + 0x30] ; VA=0069D06C
c3_at 0xc052, 5, mov ecx, strict dword 0x6b8a38 ; VA=0069D06F
c3_at 0xc057, 5, mov edx, strict dword 0x6a8bb8 ; VA=0069D074
c3_at 0xc05c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069D079
c3_at 0xc05e, 2, mov esi, dword [eax] ; VA=0069D07B
c3_at 0xc060, 3, call dword [byte esi + 0x30] ; VA=0069D07D
c3_at 0xc063, 5, mov ecx, strict dword 0x6b8a58 ; VA=0069D080
c3_at 0xc068, 5, mov edx, strict dword 0x6a8be8 ; VA=0069D085
c3_at 0xc06d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069D08A
c3_at 0xc06f, 2, mov esi, dword [eax] ; VA=0069D08C
c3_at 0xc071, 3, call dword [byte esi + 0x30] ; VA=0069D08E
c3_at 0xc074, 5, mov ecx, strict dword 0x6b8a68 ; VA=0069D091
c3_at 0xc079, 5, mov edx, strict dword 0x6a8c20 ; VA=0069D096
c3_at 0xc07e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069D09B
c3_at 0xc080, 2, mov esi, dword [eax] ; VA=0069D09D
c3_at 0xc082, 3, call dword [byte esi + 0x30] ; VA=0069D09F
c3_at 0xc085, 5, mov ecx, strict dword 0x6b8a84 ; VA=0069D0A2
c3_at 0xc08a, 5, mov edx, strict dword 0x6a8c64 ; VA=0069D0A7
c3_at 0xc08f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069D0AC
c3_at 0xc091, 2, mov esi, dword [eax] ; VA=0069D0AE
c3_at 0xc093, 3, call dword [byte esi + 0x30] ; VA=0069D0B0
c3_at 0xc096, 5, mov ecx, strict dword 0x6b8a94 ; VA=0069D0B3
c3_at 0xc09b, 5, mov edx, strict dword 0x6a8c94 ; VA=0069D0B8
c3_at 0xc0a0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069D0BD
c3_at 0xc0a2, 2, mov esi, dword [eax] ; VA=0069D0BF
c3_at 0xc0a4, 3, call dword [byte esi + 0x30] ; VA=0069D0C1
c3_at 0xc0a7, 5, mov ecx, strict dword 0x6b8bf8 ; VA=0069D0C4
c3_at 0xc0ac, 5, mov edx, strict dword 0x6a8d44 ; VA=0069D0C9
c3_at 0xc0b1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069D0CE
c3_at 0xc0b3, 2, mov esi, dword [eax] ; VA=0069D0D0
c3_at 0xc0b5, 3, call dword [byte esi + 0x30] ; VA=0069D0D2
c3_at 0xc0b8, 5, mov ecx, strict dword 0x6b8c24 ; VA=0069D0D5
c3_at 0xc0bd, 5, mov edx, strict dword 0x6a8d94 ; VA=0069D0DA
c3_at 0xc0c2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069D0DF
c3_at 0xc0c4, 2, mov esi, dword [eax] ; VA=0069D0E1
c3_at 0xc0c6, 3, call dword [byte esi + 0x30] ; VA=0069D0E3
c3_at 0xc0c9, 5, mov ecx, strict dword 0x6b8c40 ; VA=0069D0E6
c3_at 0xc0ce, 5, mov edx, strict dword 0x6a8de0 ; VA=0069D0EB
c3_at 0xc0d3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069D0F0
c3_at 0xc0d5, 2, mov esi, dword [eax] ; VA=0069D0F2
c3_at 0xc0d7, 3, call dword [byte esi + 0x30] ; VA=0069D0F4
c3_at 0xc0da, 5, mov ecx, strict dword 0x6b8c60 ; VA=0069D0F7
c3_at 0xc0df, 5, mov edx, strict dword 0x6a8e10 ; VA=0069D0FC
c3_at 0xc0e4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069D101
c3_at 0xc0e6, 2, mov esi, dword [eax] ; VA=0069D103
c3_at 0xc0e8, 3, call dword [byte esi + 0x30] ; VA=0069D105
c3_at 0xc0eb, 5, mov ecx, strict dword 0x6b8c80 ; VA=0069D108
c3_at 0xc0f0, 5, mov edx, strict dword 0x6a8e40 ; VA=0069D10D
c3_at 0xc0f5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069D112
c3_at 0xc0f7, 2, mov esi, dword [eax] ; VA=0069D114
c3_at 0xc0f9, 3, call dword [byte esi + 0x30] ; VA=0069D116
c3_at 0xc0fc, 5, mov ecx, strict dword 0x6b8ca0 ; VA=0069D119
c3_at 0xc101, 5, mov edx, strict dword 0x6a8e70 ; VA=0069D11E
c3_at 0xc106, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069D123
c3_at 0xc108, 2, mov esi, dword [eax] ; VA=0069D125
c3_at 0xc10a, 3, call dword [byte esi + 0x30] ; VA=0069D127
c3_at 0xc10d, 5, mov ecx, strict dword 0x6b8cb0 ; VA=0069D12A
c3_at 0xc112, 5, mov edx, strict dword 0x6a8ea8 ; VA=0069D12F
c3_at 0xc117, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069D134
c3_at 0xc119, 2, mov esi, dword [eax] ; VA=0069D136
c3_at 0xc11b, 3, call dword [byte esi + 0x30] ; VA=0069D138
c3_at 0xc11e, 5, mov ecx, strict dword 0x6b8ccc ; VA=0069D13B
c3_at 0xc123, 5, mov edx, strict dword 0x6a8eec ; VA=0069D140
c3_at 0xc128, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069D145
c3_at 0xc12a, 2, mov esi, dword [eax] ; VA=0069D147
c3_at 0xc12c, 3, call dword [byte esi + 0x30] ; VA=0069D149
c3_at 0xc12f, 5, mov ecx, strict dword 0x6b8cdc ; VA=0069D14C
c3_at 0xc134, 5, mov edx, strict dword 0x6a8f1c ; VA=0069D151
c3_at 0xc139, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069D156
c3_at 0xc13b, 2, mov esi, dword [eax] ; VA=0069D158
c3_at 0xc13d, 3, call dword [byte esi + 0x30] ; VA=0069D15A
c3_at 0xc140, 5, mov ecx, strict dword 0x6b8e40 ; VA=0069D15D
c3_at 0xc145, 5, mov edx, strict dword 0x6a8fcc ; VA=0069D162
c3_at 0xc14a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069D167
c3_at 0xc14c, 2, mov esi, dword [eax] ; VA=0069D169
c3_at 0xc14e, 3, call dword [byte esi + 0x30] ; VA=0069D16B
c3_at 0xc151, 5, mov ecx, strict dword 0x6b8e6c ; VA=0069D16E
c3_at 0xc156, 5, mov edx, strict dword 0x6a901c ; VA=0069D173
c3_at 0xc15b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0069D178
c3_at 0xc15d, 2, mov ebx, dword [eax] ; VA=0069D17A
c3_at 0xc15f, 3, call dword [byte ebx + 0x30] ; VA=0069D17C
c3_at 0xc162, 2, mov al, strict byte 1 ; VA=0069D17F
c3_at 0xc164, 1, pop esi ; VA=0069D181
c3_at 0xc165, 1, pop ebx ; VA=0069D182
c3_at 0xc166, 1, ret ; VA=0069D183
; Script API declaration C3ScriptWorld.RegisterCalendar[0], VA 0069D184..0069D1A9
    dd -1, 28
    db ` function GetYear(): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetYear(year: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetYear(year: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[1], VA 0069D1AC..0069D1D5
    dd -1, 32
    db `procedure SetYear(year: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetMonth(): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetMonth(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[2], VA 0069D1D8..0069D1FE
    dd -1, 29
    db ` function GetMonth(): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetMonth(month: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[3], VA 0069D200..0069D22B
    dd -1, 34
    db `procedure SetMonth(month: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetDay(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[4], VA 0069D22C..0069D250
    dd -1, 27
    db ` function GetDay(): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[5], VA 0069D250..0069D277
    dd -1, 30
    db `procedure SetDay(day: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetHour(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[6], VA 0069D278..0069D29D
    dd -1, 28
    db ` function GetHour(): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetHour(hour: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetHour(hour: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[7], VA 0069D2A0..0069D2C9
    dd -1, 32
    db `procedure SetHour(hour: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetMinute(): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetMinute(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[8], VA 0069D2CC..0069D2F3
    dd -1, 30
    db ` function GetMinute(): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetMinute(minute: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[9], VA 0069D2F4..0069D321
    dd -1, 36
    db `procedure SetMinute(minute: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetSecond(): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetSecond(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[10], VA 0069D324..0069D34B
    dd -1, 30
    db ` function GetSecond(): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetSecond(second: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[11], VA 0069D34C..0069D379
    dd -1, 36
    db `procedure SetSecond(second: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure ClearEditManagerPickedObjects() (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure ClearEditManagerPickedObjects() (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[12], VA 0069D37C..0069D3AE
    dd -1, 41
    db `procedure ClearEditManagerPickedObjects()`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetMapWidth(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[13], VA 0069D3B0..0069D3D9
    dd -1, 32
    db ` function GetMapWidth(): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetMapHeight(): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetMapHeight(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[14], VA 0069D3DC..0069D406
    dd -1, 33
    db ` function GetMapHeight(): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetAIRegionManagerEnabled(): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[15], VA 0069D408..0069D43F
    dd -1, 46
    db ` function GetAIRegionManagerEnabled(): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetAIRegionManager(enabled: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[16], VA 0069D440..0069D477
    dd -1, 46
    db `procedure SetAIRegionManager(enabled: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetCurrentAIRegionName:String (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[17], VA 0069D478..0069D4A8
    dd -1, 39
    db ` function GetCurrentAIRegionName:String`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[18], VA 0069D4A8..0069D4E1
    dd -1, 48
    db ` function GetCurrentAIRegionIncludeEvent:Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function AutoScanAIRegionEvadePortal(const sonnotify: String): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function AutoScanAIRegionEvadePortal(const sonnotify: String): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[19], VA 0069D4E4..0069D534
    dd -1, 71
    db ` function AutoScanAIRegionEvadePortal(const sonnotify: String): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[20], VA 0069D534..0069D562
    dd -1, 37
    db ` function CountOfAIRegions(): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetAIRegionNameByIndex(index: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[21], VA 0069D564..0069D5A5
    dd -1, 56
    db ` function GetAIRegionNameByIndex(index: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetAIRegionEnabled(const name: String): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetAIRegionEnabled(const name: String): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[22], VA 0069D5A8..0069D5EA
    dd -1, 57
    db ` function GetAIRegionEnabled(const name: String): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetAIRegionEnabled(const name: String; enabled: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[23], VA 0069D5EC..0069D637
    dd -1, 66
    db `procedure SetAIRegionEnabled(const name: String; enabled: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetAIRegionCountOfGameObjects(const name: String): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[24], VA 0069D638..0069D685
    dd -1, 68
    db ` function GetAIRegionCountOfGameObjects(const name: String): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetAIRegionPlayerNameByIndex(const name: String; index: Integer): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetAIRegionPlayerNameByIndex(const name: String; index: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[25], VA 0069D688..0069D6E3
    dd -1, 82
    db ` function GetAIRegionPlayerNameByIndex(const name: String; index: Integer): String`
    db 0
    db C3AlignZero27 ; zero alignment before function GetAIRegionCustomNameByIndex(const name: String; index: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[26], VA 0069D6E4..0069D73F
    dd -1, 82
    db ` function GetAIRegionCustomNameByIndex(const name: String; index: Integer): String`
    db 0
    db C3AlignZero27 ; zero alignment before function AIRegionDoScanObjects(const name: String): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[27], VA 0069D740..0069D785
    dd -1, 60
    db ` function AIRegionDoScanObjects(const name: String): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure AIRegionDoClearObjects(const name: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure AIRegionDoClearObjects(const name: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[28], VA 0069D788..0069D7C5
    dd -1, 52
    db `procedure AIRegionDoClearObjects(const name: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetArrowAngle(startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordsx: Float; targetcoordsy: Float; targetcoordsz: Float; sp
    db C3AlignZero27 ; zero alignment before function GetArrowAngle(startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordsx: Float; targetcoordsy: Float; targetcoordsz: Float; sp
; Script API declaration C3ScriptWorld.RegisterCalendar[29], VA 0069D7C8..0069D884
    dd -1, 179
    db ` function GetArrowAngle(startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordsx: Float; targetcoordsy: Float; targetcoordsz: Float; speed: Float): Float`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[30], VA 0069D884..0069D8CC
    dd -1, 63
    db ` function GetAIRegionCountOfGroups(const name: String): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[31], VA 0069D8CC..0069D931
    dd -1, 92
    db ` function GetAIRegionPlayerNameByGroupIndex(const name: String; groupindex: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetAIRegionGroupNameByGroupIndex(const name: String; groupindex: Integer): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetAIRegionGroupNameByGroupIndex(const name: String; groupindex: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[32], VA 0069D934..0069D998
    dd -1, 91
    db ` function GetAIRegionGroupNameByGroupIndex(const name: String; groupindex: Integer): String`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[33], VA 0069D998..0069D9FC
    dd -1, 91
    db ` function GetAIRegionGRHandleByGroupIndex(const name: String; groupindex: Integer): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[34], VA 0069D9FC..0069DA5D
    dd -1, 88
    db ` function GetAIRegionObjectExists(const name: String; const playername: String): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetAIRegionObjectExists2(const name: String; const playername: String; const basename: String): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetAIRegionObjectExists2(const name: String; const playername: String; const basename: String): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[35], VA 0069DA60..0069DADA
    dd -1, 113
    db ` function GetAIRegionObjectExists2(const name: String; const playername: String; const basename: String): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetAIRegionObjectIndex(const name: String; const playername: String; const basename: String): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[36], VA 0069DADC..0069DB54
    dd -1, 111
    db ` function GetAIRegionObjectIndex(const name: String; const playername: String; const basename: String): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[37], VA 0069DB54..0069DBB4
    dd -1, 87
    db ` function GetAIRegionGroupExists(const name: String; const playername: String): Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[38], VA 0069DBB4..0069DC2E
    dd -1, 113
    db ` function GetAIRegionGroupExists2(const name: String; const playername: String; const groupname: String): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetAIRegionGroupIndex(const name: String; const playername: String; const groupname: String): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[39], VA 0069DC30..0069DCA8
    dd -1, 111
    db ` function GetAIRegionGroupIndex(const name: String; const playername: String; const groupname: String): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[40], VA 0069DCA8..0069DCF0
    dd -1, 63
    db ` function GetAIRegionNotifyStateName(const name: String):String`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[41], VA 0069DCF0..0069DD4C
    dd -1, 83
    db `procedure GetAIRegionExtends(const name: String; var minx, miny, maxx, maxy: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[42], VA 0069DD4C..0069DD78
    dd -1, 35
    db ` function GetViewerWidth(): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[43], VA 0069DD78..0069DDA5
    dd -1, 36
    db ` function GetViewerHeight(): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetProjectMode(): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetProjectMode(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[44], VA 0069DDA8..0069DDD3
    dd -1, 34
    db ` function GetProjectMode(): String`
    db 0
    db C3AlignZero27 ; zero alignment before function GetProjectModeInt(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[45], VA 0069DDD4..0069DE03
    dd -1, 38
    db ` function GetProjectModeInt(): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetProjectMode(const mode: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[46], VA 0069DE04..0069DE39
    dd -1, 44
    db `procedure SetProjectMode(const mode: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetProjectModeInt(const mode: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetProjectModeInt(const mode: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[47], VA 0069DE3C..0069DE75
    dd -1, 48
    db `procedure SetProjectModeInt(const mode: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure MapWorldUpdateTerrainData(tag: Integer; deltaheight: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure MapWorldUpdateTerrainData(tag: Integer; deltaheight: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[48], VA 0069DE78..0069DEC6
    dd -1, 69
    db `procedure MapWorldUpdateTerrainData(tag: Integer; deltaheight: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetCountOfRaces(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[49], VA 0069DEC8..0069DEF5
    dd -1, 36
    db ` function GetCountOfRaces(): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetRaceNameByIndex(index: Integer): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetRaceNameByIndex(index: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[50], VA 0069DEF8..0069DF35
    dd -1, 52
    db ` function GetRaceNameByIndex(index: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetCountOfObjectsByRaceName(const racename: String): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetCountOfObjectsByRaceName(const racename: String): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[51], VA 0069DF38..0069DF87
    dd -1, 70
    db ` function GetCountOfObjectsByRaceName(const racename: String): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function GetBaseNameOfObjectByIndex(const racename: String; index: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[52], VA 0069DF88..0069DFE5
    dd -1, 84
    db ` function GetBaseNameOfObjectByIndex(const racename: String; index: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetRadiusBoxOfObjectByIndex(const racename: String; index: Integer): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetRadiusBoxOfObjectByIndex(const racename: String; index: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[53], VA 0069DFE8..0069E045
    dd -1, 84
    db ` function GetRadiusBoxOfObjectByIndex(const racename: String; index: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetCountMeshesOfObjectByIndex(const racename: String; index: Integer): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetCountMeshesOfObjectByIndex(const racename: String; index: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[54], VA 0069E048..0069E0A9
    dd -1, 88
    db ` function GetCountMeshesOfObjectByIndex(const racename: String; index: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetIndexOfObjectByBaseName(const racename: String; const basename: String): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetIndexOfObjectByBaseName(const racename: String; const basename: String): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[55], VA 0069E0AC..0069E112
    dd -1, 93
    db ` function GetIndexOfObjectByBaseName(const racename: String; const basename: String): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetMeshNameOfObjectByIndex(const racename: String; index: Integer; indexmesh: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[56], VA 0069E114..0069E185
    dd -1, 104
    db ` function GetMeshNameOfObjectByIndex(const racename: String; index: Integer; indexmesh: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetMeshUseableOfObjectByIndex(const racename: String; index: Integer; indexmesh: Integer): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetMeshUseableOfObjectByIndex(const racename: String; index: Integer; indexmesh: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[57], VA 0069E188..0069E1FD
    dd -1, 108
    db ` function GetMeshUseableOfObjectByIndex(const racename: String; index: Integer; indexmesh: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetCountUseableMaterialsOfObjectByIndex(const racename: String; index: Integer; indexmesh: Integer): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetCountUseableMaterialsOfObjectByIndex(const racename: String; index: Integer; indexmesh: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[58], VA 0069E200..0069E27F
    dd -1, 118
    db ` function GetCountUseableMaterialsOfObjectByIndex(const racename: String; index: Integer; indexmesh: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function GetUseableMaterialNameOfObjectByIndex(const racename: String; index: Integer; indexmesh: Integer; indexmaterial: Integer): String (script-declaration-s
; Script API declaration C3ScriptWorld.RegisterCalendar[59], VA 0069E280..0069E314
    dd -1, 139
    db ` function GetUseableMaterialNameOfObjectByIndex(const racename: String; index: Integer; indexmesh: Integer; indexmaterial: Integer): String`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[60], VA 0069E314..0069E37D
    dd -1, 96
    db ` function GetVisibleAtDesignTimeOfObjectByIndex(const racename: String; index: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GameObjectRayCast(x: Float; z: Float): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GameObjectRayCast(x: Float; z: Float): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[61], VA 0069E380..0069E3C1
    dd -1, 56
    db ` function GameObjectRayCast(x: Float; z: Float): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GameObjectRayCastByRadius(x, y, radius: Float): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GameObjectRayCastByRadius(x, y, radius: Float): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[62], VA 0069E3C4..0069E40E
    dd -1, 65
    db ` function GameObjectRayCastByRadius(x, y, radius: Float): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GameObjectRayCastMouseRay: Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[63], VA 0069E410..0069E445
    dd -1, 44
    db ` function GameObjectRayCastMouseRay: Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure ScreenToWorldRayCast(ascreenx, ascreeny: Integer; var arayx, arayy, arayz: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure ScreenToWorldRayCast(ascreenx, ascreeny: Integer; var arayx, arayy, arayz: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[64], VA 0069E448..0069E4AC
    dd -1, 91
    db `procedure ScreenToWorldRayCast(ascreenx, ascreeny: Integer; var arayx, arayy, arayz: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[65], VA 0069E4AC..0069E4D8
    dd -1, 35
    db `procedure GameObjectSortRayCastList`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[66], VA 0069E4D8..0069E51F
    dd -1, 62
    db ` function GetGameObjectRayCastByIndex(index: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectRayCastCount(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[67], VA 0069E520..0069E557
    dd -1, 46
    db ` function GetGameObjectRayCastCount(): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure ClearGameManagerPickedObjects() (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[68], VA 0069E558..0069E58A
    dd -1, 41
    db `procedure ClearGameManagerPickedObjects()`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetRayCastIntersectGameObjectFromMouseRay(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[69], VA 0069E58C..0069E5D2
    dd -1, 61
    db `function GetRayCastIntersectGameObjectFromMouseRay(): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetRayCastIntersectGameObject(start_x, start_y, start_z: Float; end_x, end_y, end_z: Float; var int_x, int_y, int_z: Float): Integer (script-declaratio
; Script API declaration C3ScriptWorld.RegisterCalendar[70], VA 0069E5D4..0069E66A
    dd -1, 141
    db `function GetRayCastIntersectGameObject(start_x, start_y, start_z: Float; end_x, end_y, end_z: Float; var int_x, int_y, int_z: Float): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetStretchGameObject: Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[71], VA 0069E66C..0069E69B
    dd -1, 38
    db `function GetStretchGameObject: Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GetStretchCoord(var x: Float; var y: Float; var z: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[72], VA 0069E69C..0069E6E8
    dd -1, 67
    db `procedure GetStretchCoord(var x: Float; var y: Float; var z: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[73], VA 0069E6E8..0069E71B
    dd -1, 42
    db ` function GetStretchBrushFadeIn(): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetStretchBrushFadeIn(value: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[74], VA 0069E71C..0069E754
    dd -1, 47
    db `procedure SetStretchBrushFadeIn(value: Boolean)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[75], VA 0069E754..0069E787
    dd -1, 42
    db ` function GetStretchBrushFadeTime(): Float`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetStretchBrushFadeTime(value: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[76], VA 0069E788..0069E7C0
    dd -1, 47
    db `procedure SetStretchBrushFadeTime(value: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[77], VA 0069E7C0..0069E7F5
    dd -1, 44
    db ` function GetStretchBrushFadeInTime(): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetStretchBrushFadeInTime(value: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetStretchBrushFadeInTime(value: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[78], VA 0069E7F8..0069E832
    dd -1, 49
    db `procedure SetStretchBrushFadeInTime(value: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetStretchBrushUseGrid(): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[79], VA 0069E834..0069E868
    dd -1, 43
    db ` function GetStretchBrushUseGrid(): Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[80], VA 0069E868..0069E8A1
    dd -1, 48
    db `procedure SetStretchBrushUseGrid(value: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetStretchBrushDirection(var dirx: Float; var diry: Float; var dirz: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GetStretchBrushDirection(var dirx: Float; var diry: Float; var dirz: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[81], VA 0069E8A4..0069E902
    dd -1, 85
    db `procedure GetStretchBrushDirection(var dirx: Float; var diry: Float; var dirz: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetStretchBrushAngleByDir(dirx, diry: Float): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[82], VA 0069E904..0069E94A
    dd -1, 61
    db ` function GetStretchBrushAngleByDir(dirx, diry: Float): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetStretchBrushDirByAngle(angle: Float; var dirx: Float; var diry: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[83], VA 0069E94C..0069E9A8
    dd -1, 83
    db `procedure GetStretchBrushDirByAngle(angle: Float; var dirx: Float; var diry: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[84], VA 0069E9A8..0069E9E4
    dd -1, 51
    db ` function GetStretchBrushCollisionPriority: Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[85], VA 0069E9E4..0069EA25
    dd -1, 56
    db `procedure SetStretchBrushCollisionPriority(val: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetStretchBrushTestPriorityOption: String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetStretchBrushTestPriorityOption: String (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[86], VA 0069EA28..0069EA64
    dd -1, 51
    db ` function GetStretchBrushTestPriorityOption: String`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[87], VA 0069EA64..0069EAA5
    dd -1, 56
    db `procedure SetStretchBrushTestPriorityOption(val: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetStretchGridValueByGroupHandle(grhandle, row, col: Integer): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetStretchGridValueByGroupHandle(grhandle, row, col: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[88], VA 0069EAA8..0069EB01
    dd -1, 80
    db ` function GetStretchGridValueByGroupHandle(grhandle, row, col: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetStretchGridValueByGroupHandle(grhandle, row, col: Integer; val: Boolean) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetStretchGridValueByGroupHandle(grhandle, row, col: Integer; val: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[89], VA 0069EB04..0069EB62
    dd -1, 85
    db `procedure SetStretchGridValueByGroupHandle(grhandle, row, col: Integer; val: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetUserStretchGroupsCount: Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[90], VA 0069EB64..0069EB98
    dd -1, 43
    db `function GetUserStretchGroupsCount: Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[91], VA 0069EB98..0069EBDD
    dd -1, 60
    db `function GetUserStretchGroupByIndex(index: integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetUserStretchIntGameObjectHandleByIndex(index: integer): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetUserStretchIntGameObjectHandleByIndex(index: integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[92], VA 0069EBE0..0069EC33
    dd -1, 74
    db `function GetUserStretchIntGameObjectHandleByIndex(index: integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GetUserStretchIntCoordByIndex(index: integer; var x,y,z: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[93], VA 0069EC34..0069EC86
    dd -1, 73
    db `procedure GetUserStretchIntCoordByIndex(index: integer; var x,y,z: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure DeleteUserStretchGroupByGroupHandle(grhandle: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[94], VA 0069EC88..0069ECD1
    dd -1, 64
    db `procedure DeleteUserStretchGroupByGroupHandle(grhandle: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure UserStretchGroupsCopyToTemporary() (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure UserStretchGroupsCopyToTemporary() (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[95], VA 0069ECD4..0069ED09
    dd -1, 44
    db `procedure UserStretchGroupsCopyToTemporary()`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetStretchBrushLocked(): boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetStretchBrushLocked(): boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[96], VA 0069ED0C..0069ED3E
    dd -1, 41
    db `function GetStretchBrushLocked(): boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetStretchBrushLocked(value: boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[97], VA 0069ED40..0069ED78
    dd -1, 47
    db `procedure SetStretchBrushLocked(value: boolean)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[98], VA 0069ED78..0069EDC4
    dd -1, 67
    db `procedure SetStretchBrushLockedStart(startx, starty, startz: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[99], VA 0069EDC4..0069EE08
    dd -1, 59
    db `procedure SetStretchBrushLockedEnd(endx, endy, endz: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[100], VA 0069EE08..0069EE44
    dd -1, 51
    db `procedure SetStretchBrushLockedOffset(value: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[101], VA 0069EE44..0069EE8E
    dd -1, 65
    db `procedure SetStretchBrushLockedOffsetDir(dirx, diry, dirz: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetPickedObjectsTargetPosition(x: Float; y: Float; z: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[102], VA 0069EE90..0069EEDF
    dd -1, 70
    db `procedure SetPickedObjectsTargetPosition(x: Float; y: Float; z: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure LoadMapNeeded(const filename: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[103], VA 0069EEE0..0069EF18
    dd -1, 47
    db `procedure LoadMapNeeded(const filename: String)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[104], VA 0069EF18..0069F010
    dd -1, 239
    db `procedure GenerateMapNeeded(const filename, zonename, presetname: String; const w, h, c, k0, k1, seasind, watind: Integer; const mapinffile, trigfile, sndvolfile, ambsndfile, inimachfile, inimachstate, guifile, guistate, lightname: String)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[105], VA 0069F010..0069F116
    dd -1, 253
    db `procedure GenerateMapNeededExt(const filename, zonename, presetname: String; const w,h,c,k0,k1,setind,seasind,watind: Integer; const mapinffile, trigfile, sndvolfile, ambsndfile, inimachfile, inimachstate, guifile, guistate, lightname, casttype: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GenerateMapNeededExtBorder(filename,zonename,presetname:String;w,h,c,k0,k1,setind,seasind,watind:Integer;mapinffile,trigfile,sndvolfile,ambsndfile,ini
; Script API declaration C3ScriptWorld.RegisterCalendar[106], VA 0069F118..0069F21D
    dd -1, 252
    db `procedure GenerateMapNeededExtBorder(filename,zonename,presetname:String;w,h,c,k0,k1,setind,seasind,watind:Integer;mapinffile,trigfile,sndvolfile,ambsndfile,inimachfile,inimachstate,guifile,guistate,lightname,casttype,poststate:String; border: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetMapNeeded(var filen,zonen,presetn:String;var w,h,c,k0,k1,setind,seasind,watind:Integer;var mapinffile,trigfile,sndvolfile,ambsndfile,inimachfile,in
    db C3AlignZero27 ; zero alignment before procedure GetMapNeeded(var filen,zonen,presetn:String;var w,h,c,k0,k1,setind,seasind,watind:Integer;var mapinffile,trigfile,sndvolfile,ambsndfile,inimachfile,in
; Script API declaration C3ScriptWorld.RegisterCalendar[107], VA 0069F220..0069F323
    dd -1, 250
    db `procedure GetMapNeeded(var filen,zonen,presetn:String;var w,h,c,k0,k1,setind,seasind,watind:Integer;var mapinffile,trigfile,sndvolfile,ambsndfile,inimachfile,inimachstate,guifile,guistate,lightname,casttype,poststate:String;var border,needed:Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetMapNeeded(filen,zonen,presetn:String;w,h,c,k0,k1,setind,seasind,watind:Integer;mapinffile,trigfile,sndvolfile,ambsndfile,inimachfile,inimachstate,g
; Script API declaration C3ScriptWorld.RegisterCalendar[108], VA 0069F324..0069F417
    dd -1, 234
    db `procedure SetMapNeeded(filen,zonen,presetn:String;w,h,c,k0,k1,setind,seasind,watind:Integer;mapinffile,trigfile,sndvolfile,ambsndfile,inimachfile,inimachstate,guifile,guistate,lightname,casttype,poststate:String;border,needed:Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure RegenerateMapNeeded() (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[109], VA 0069F418..0069F440
    dd -1, 31
    db `procedure RegenerateMapNeeded()`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[110], VA 0069F440..0069F493
    dd -1, 74
    db `procedure GenerateMapRandKey(var randkey0: Integer; var randkey1: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GetMapGeneratorRandomKey(var randkey0: Integer; var randkey1: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[111], VA 0069F494..0069F4ED
    dd -1, 80
    db `procedure GetMapGeneratorRandomKey(var randkey0: Integer; var randkey1: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetMapGeneratorRandomKey(const randkey0, randkey1: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetMapGeneratorRandomKey(const randkey0, randkey1: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[112], VA 0069F4F0..0069F53E
    dd -1, 69
    db `procedure SetMapGeneratorRandomKey(const randkey0, randkey1: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetGlobalMapGeneratorRandomKey(var randkey0: Integer; var randkey1: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[113], VA 0069F540..0069F59F
    dd -1, 86
    db `procedure GetGlobalMapGeneratorRandomKey(var randkey0: Integer; var randkey1: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGlobalMapGeneratorRandomKey(const randkey0, randkey1: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[114], VA 0069F5A0..0069F5F4
    dd -1, 75
    db `procedure SetGlobalMapGeneratorRandomKey(const randkey0, randkey1: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[115], VA 0069F5F4..0069F613
    dd -1, 22
    db `procedure CloseQuery()`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SwitchApplication(const app: String; const params: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[116], VA 0069F614..0069F661
    dd -1, 68
    db `procedure SwitchApplication(const app: String; const params: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure RestartApplication (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure RestartApplication (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[117], VA 0069F664..0069F689
    dd -1, 28
    db `procedure RestartApplication`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure RestartApplicationParam(const param: string) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure RestartApplicationParam(const param: string) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[118], VA 0069F68C..0069F6CB
    dd -1, 54
    db `procedure RestartApplicationParam(const param: string)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetCurrentMapFileName(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[119], VA 0069F6CC..0069F6FE
    dd -1, 41
    db ` function GetCurrentMapFileName(): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetShadowEnabled(): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[120], VA 0069F700..0069F72E
    dd -1, 37
    db ` function GetShadowEnabled(): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetShadowEnabled(enabled: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[121], VA 0069F730..0069F765
    dd -1, 44
    db `procedure SetShadowEnabled(enabled: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetShadowMapSize(): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetShadowMapSize(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[122], VA 0069F768..0069F796
    dd -1, 37
    db ` function GetShadowMapSize(): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetShadowMapSize(size: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[123], VA 0069F798..0069F7CA
    dd -1, 41
    db `procedure SetShadowMapSize(size: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetShadowMapScaleHeight(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[124], VA 0069F7CC..0069F7FF
    dd -1, 42
    db ` function GetShadowMapScaleHeight(): Float`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetShadowMapScaleHeight(val: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[125], VA 0069F800..0069F836
    dd -1, 45
    db `procedure SetShadowMapScaleHeight(val: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetShadowMapAddHeight(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[126], VA 0069F838..0069F869
    dd -1, 40
    db ` function GetShadowMapAddHeight(): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetShadowMapAddHeight(val: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetShadowMapAddHeight(val: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[127], VA 0069F86C..0069F8A0
    dd -1, 43
    db `procedure SetShadowMapAddHeight(val: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[128], VA 0069F8A0..0069F8D2
    dd -1, 41
    db ` function GetShadowMapLightDepth(): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetShadowMapLightDepth(val: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[129], VA 0069F8D4..0069F909
    dd -1, 44
    db `procedure SetShadowMapLightDepth(val: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetShadowMapPolygonOffset(var scale, bias: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GetShadowMapPolygonOffset(var scale, bias: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[130], VA 0069F90C..0069F950
    dd -1, 59
    db `procedure GetShadowMapPolygonOffset(var scale, bias: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[131], VA 0069F950..0069F990
    dd -1, 55
    db `procedure SetShadowMapPolygonOffset(scale, bias: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[132], VA 0069F990..0069F9C4
    dd -1, 43
    db `procedure SetTimeSpeedFactor(factor: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[133], VA 0069F9C4..0069F9F2
    dd -1, 37
    db ` function GetTimeSpeedFactor(): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetPickPosition(var x: Float; var y: Float; var z: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[134], VA 0069F9F4..0069FA40
    dd -1, 67
    db `procedure GetPickPosition(var x: Float; var y: Float; var z: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[135], VA 0069FA40..0069FA8E
    dd -1, 69
    db ` function IsPositionInMapWorld(x: Float; y: Float; z: Float): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetCurrentTime(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[136], VA 0069FA90..0069FABA
    dd -1, 33
    db ` function GetCurrentTime(): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetTotalTime(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[137], VA 0069FABC..0069FAE4
    dd -1, 31
    db ` function GetTotalTime(): Float`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[138], VA 0069FAE4..0069FB0B
    dd -1, 30
    db ` function GetGameTime(): Float`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameTime(val: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[139], VA 0069FB0C..0069FB36
    dd -1, 33
    db `procedure SetGameTime(val: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetRealTime(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[140], VA 0069FB38..0069FB5F
    dd -1, 30
    db ` function GetRealTime(): Float`
    db 0
    db C3AlignZero27 ; zero alignment before function GetSeasonType(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[141], VA 0069FB60..0069FB8B
    dd -1, 34
    db ` function GetSeasonType(): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetSeasonType(index: integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[142], VA 0069FB8C..0069FBBC
    dd -1, 39
    db `procedure SetSeasonType(index: integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[143], VA 0069FBBC..0069FC0D
    dd -1, 72
    db `procedure PlayerSwitchToByHandle(plhandle: Integer; const state: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure ProjectLoadLodActor(const lodactorname: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure ProjectLoadLodActor(const lodactorname: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[144], VA 0069FC10..0069FC52
    dd -1, 57
    db `procedure ProjectLoadLodActor(const lodactorname: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure ProjectLoadLodActorsAndMaterials(const race, base: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[145], VA 0069FC54..0069FCA1
    dd -1, 68
    db `procedure ProjectLoadLodActorsAndMaterials(const race, base: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure ProjectLoadDecalMaterial(const libmat: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure ProjectLoadDecalMaterial(const libmat: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[146], VA 0069FCA4..0069FCE5
    dd -1, 56
    db `procedure ProjectLoadDecalMaterial(const libmat: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure ProjectLoadPFXMaterial(const libmat: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure ProjectLoadPFXMaterial(const libmat: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[147], VA 0069FCE8..0069FD27
    dd -1, 54
    db `procedure ProjectLoadPFXMaterial(const libmat: String)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetCurrentScenarioName(const name: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[148], VA 0069FD28..0069FD65
    dd -1, 52
    db `procedure SetCurrentScenarioName(const name: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetCurrentScenarioIndex(index: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetCurrentScenarioIndex(index: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[149], VA 0069FD68..0069FDA2
    dd -1, 49
    db `procedure SetCurrentScenarioIndex(index: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure BeginPlayingCurrentScenario() (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[150], VA 0069FDA4..0069FDD4
    dd -1, 39
    db `procedure BeginPlayingCurrentScenario()`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[151], VA 0069FDD4..0069FE02
    dd -1, 37
    db `procedure EndPlayingCurrentScenario()`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure PlayCurrentScenarioImmediately() (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[152], VA 0069FE04..0069FE37
    dd -1, 42
    db `procedure PlayCurrentScenarioImmediately()`
    db 0
    db C3AlignZero27 ; zero alignment before function IsPlayingCurrentScenarioImmediately(): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[153], VA 0069FE38..0069FE79
    dd -1, 56
    db ` function IsPlayingCurrentScenarioImmediately(): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure DestroyEditManagerPickedObjects() (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure DestroyEditManagerPickedObjects() (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[154], VA 0069FE7C..0069FEB0
    dd -1, 43
    db `procedure DestroyEditManagerPickedObjects()`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[155], VA 0069FEB0..0069FEE4
    dd -1, 43
    db `procedure DestroyGameManagerPickedObjects()`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[156], VA 0069FEE4..0069FF1E
    dd -1, 49
    db `procedure SetProgressingPauseMode(value: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetProgressingPauseMode:Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[157], VA 0069FF20..0069FF52
    dd -1, 41
    db ` function GetProgressingPauseMode:Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function SetProjectOptionAsString(const aoption: String; const avalue: String): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[158], VA 0069FF54..0069FFB5
    dd -1, 88
    db ` function SetProjectOptionAsString(const aoption: String; const avalue: String): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function SetProjectOptionAsInteger(const aoption: String; const avalue: Integer): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SetProjectOptionAsInteger(const aoption: String; const avalue: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[159], VA 0069FFB8..006A001B
    dd -1, 90
    db ` function SetProjectOptionAsInteger(const aoption: String; const avalue: Integer): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function SetProjectOptionAsBoolean(const aoption: String; const avalue: Boolean): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[160], VA 006A001C..006A007F
    dd -1, 90
    db ` function SetProjectOptionAsBoolean(const aoption: String; const avalue: Boolean): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function SetProjectOptionAsFloat(const aoption: String; const avalue: Float): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[161], VA 006A0080..006A00DF
    dd -1, 86
    db ` function SetProjectOptionAsFloat(const aoption: String; const avalue: Float): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function GetProjectOptionAsString(const aoption: String):String (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[162], VA 006A00E0..006A0129
    dd -1, 64
    db ` function GetProjectOptionAsString(const aoption: String):String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetProjectOptionAsInteger(const aoption: String):Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetProjectOptionAsInteger(const aoption: String):Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[163], VA 006A012C..006A0177
    dd -1, 66
    db ` function GetProjectOptionAsInteger(const aoption: String):Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function GetProjectOptionAsBoolean(const aoption: String):Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[164], VA 006A0178..006A01C3
    dd -1, 66
    db ` function GetProjectOptionAsBoolean(const aoption: String):Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function GetProjectOptionAsFloat(const aoption: String):Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[165], VA 006A01C4..006A020B
    dd -1, 62
    db ` function GetProjectOptionAsFloat(const aoption: String):Float`
    db 0
    db C3AlignZero27 ; zero alignment before procedure ProjectSaveOptions (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[166], VA 006A020C..006A0231
    dd -1, 28
    db `procedure ProjectSaveOptions`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameManagerStartBrush (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GameManagerStartBrush (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[167], VA 006A0234..006A025C
    dd -1, 31
    db `procedure GameManagerStartBrush`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[168], VA 006A025C..006A02A4
    dd -1, 63
    db `procedure SetGameManagerStretchTargetMode(btargetmode: Boolean)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[169], VA 006A02A4..006A02CD
    dd -1, 32
    db `procedure GameManagerCancelBrush`
    db 0
    dw C3AlignZero27 ; zero alignment before function GameManagerIsBrushMode:Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GameManagerIsBrushMode:Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[170], VA 006A02D0..006A0301
    dd -1, 40
    db ` function GameManagerIsBrushMode:Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GameManagerIsStretchBrushMode:Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GameManagerIsStretchBrushMode:Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[171], VA 006A0304..006A033C
    dd -1, 47
    db ` function GameManagerIsStretchBrushMode:Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[172], VA 006A033C..006A037D
    dd -1, 56
    db `procedure GameManagerStartSelection(const smode: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameManagerCancelSelection (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GameManagerCancelSelection (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[173], VA 006A0380..006A03AD
    dd -1, 36
    db `procedure GameManagerCancelSelection`
    db 0
    dw C3AlignZero27 ; zero alignment before function GameManagerIsSelectionMode:Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GameManagerIsSelectionMode:Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[174], VA 006A03B0..006A03E5
    dd -1, 44
    db ` function GameManagerIsSelectionMode:Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameManagerBeginSelection (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GameManagerBeginSelection (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[175], VA 006A03E8..006A0414
    dd -1, 35
    db `procedure GameManagerBeginSelection`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[176], VA 006A0414..006A043E
    dd -1, 33
    db `procedure GameManagerEndSelection`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameManagerPickingMode: String (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[177], VA 006A0440..006A0474
    dd -1, 43
    db ` function GetGameManagerPickingMode: String`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[178], VA 006A0474..006A04B1
    dd -1, 52
    db ` function GetGameManagerRestrictSelection(): boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameManagerRestrictSelection(value: boolean) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameManagerRestrictSelection(value: boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[179], VA 006A04B4..006A04F6
    dd -1, 57
    db `procedure SetGameManagerRestrictSelection(value: boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameManagerSelectionUseStep(): boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[180], VA 006A04F8..006A0534
    dd -1, 51
    db ` function GetGameManagerSelectionUseStep(): boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[181], VA 006A0534..006A0575
    dd -1, 56
    db `procedure SetGameManagerSelectionUseStep(value: boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetLocaleTableFileName: String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetLocaleTableFileName: String (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[182], VA 006A0578..006A05A9
    dd -1, 40
    db ` function GetLocaleTableFileName: String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetLocaleTableFileName(const val: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetLocaleTableFileName(const val: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[183], VA 006A05AC..006A05E8
    dd -1, 51
    db `procedure SetLocaleTableFileName(const val: String)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[184], VA 006A05E8..006A061D
    dd -1, 44
    db ` function GetLocaleTableListFileName: String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetLocaleTableListFileName(const val: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetLocaleTableListFileName(const val: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[185], VA 006A0620..006A0660
    dd -1, 55
    db `procedure SetLocaleTableListFileName(const val: String)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[186], VA 006A0660..006A06A1
    dd -1, 56
    db ` function GetLocaleTableItem(const skey: String): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetLocaleTableListItemByIndex(const ind: Integer; const skey: String): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetLocaleTableListItemByIndex(const ind: Integer; const skey: String): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[187], VA 006A06A4..006A0704
    dd -1, 87
    db ` function GetLocaleTableListItemByIndex(const ind: Integer; const skey: String): String`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[188], VA 006A0704..006A0752
    dd -1, 69
    db ` function GetLocaleTableListItemByID(const sid, skey: String): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetLocaleTableListUseTags: Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[189], VA 006A0754..006A0789
    dd -1, 44
    db ` function GetLocaleTableListUseTags: Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetLocaleTableListUseTags(const val: Boolean) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetLocaleTableListUseTags(const val: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[190], VA 006A078C..006A07CC
    dd -1, 55
    db `procedure SetLocaleTableListUseTags(const val: Boolean)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[191], VA 006A07CC..006A07FC
    dd -1, 39
    db ` function CountLocaleTableList: Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[192], VA 006A07FC..006A0846
    dd -1, 65
    db ` function AddLocaleTableList(const id, filename: String): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure DeleteLocaleTableList(const ind: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[193], VA 006A0848..006A0884
    dd -1, 51
    db `procedure DeleteLocaleTableList(const ind: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[194], VA 006A0884..006A08C8
    dd -1, 59
    db ` function IndexOfLocaleTableList(const id: String): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[195], VA 006A08C8..006A0918
    dd -1, 71
    db ` function IndexOfLocaleTableListByFile(const filename: String): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[196], VA 006A0918..006A096A
    dd -1, 73
    db `procedure SaveLocaleTableList(const ind: Integer; const filename: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetCurrentGameMapType: Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[197], VA 006A096C..006A099D
    dd -1, 40
    db ` function GetCurrentGameMapType: Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetCurrentGameMapType(const val: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetCurrentGameMapType(const val: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[198], VA 006A09A0..006A09DC
    dd -1, 51
    db `procedure SetCurrentGameMapType(const val: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[199], VA 006A09DC..006A0A1E
    dd -1, 57
    db `procedure ImportSnapShotToCurrentMap(const sfile: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure ExprotSnapShotFromCurrentMap(const sfile: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[200], VA 006A0A20..006A0A64
    dd -1, 59
    db `procedure ExprotSnapShotFromCurrentMap(const sfile: String)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[201], VA 006A0A64..006A0AD5
    dd -1, 104
    db ` function GetAvailableResolutionsToActiveParser(awide: Boolean; aminwidth, aminheight: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetFullScreenMode(const amode: integer); (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetFullScreenMode(const amode: integer); (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[202], VA 006A0AD8..006A0B14
    dd -1, 51
    db ` procedure SetFullScreenMode(const amode: integer);`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[203], VA 006A0B14..006A0B48
    dd -1, 43
    db ` function GetCurrentResolutionMode: Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[204], VA 006A0B48..006A0B7D
    dd -1, 44
    db `procedure SetDisplayMode(const mode: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetDisplayMode: String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetDisplayMode: String (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[205], VA 006A0B80..006A0BA9
    dd -1, 32
    db ` function GetDisplayMode: String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure CleanRecordManager (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure CleanRecordManager (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[206], VA 006A0BAC..006A0BD2
    dd -1, 29
    db ` procedure CleanRecordManager`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure ClearRecordManager (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[207], VA 006A0BD4..006A0BFA
    dd -1, 29
    db ` procedure ClearRecordManager`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure EnvironmentLoadLensFlareFromFile(const afile: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[208], VA 006A0BFC..006A0C44
    dd -1, 63
    db `procedure EnvironmentLoadLensFlareFromFile(const afile: String)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[209], VA 006A0C44..006A0C8C
    dd -1, 63
    db `procedure EnvironmentSetSkyDomeMaterial(const amatname: String)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[210], VA 006A0C8C..006A0CC4
    dd -1, 47
    db `function  EnvironmentGetSkyDomeMaterial: String`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[211], VA 006A0CC4..006A0CFE
    dd -1, 49
    db `procedure EnvironmentSetFogDensity(avalue: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetCurrentAIRegionHandle: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[212], VA 006A0D00..006A0D34
    dd -1, 43
    db `function GetCurrentAIRegionHandle: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[213], VA 006A0D34..006A0D83
    dd -1, 70
    db `procedure SetAIRegionNameByHandle(const reghnd: Integer; name: String)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetAIRegionNameByHandle(const reghnd: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[214], VA 006A0D84..006A0DCD
    dd -1, 64
    db ` function GetAIRegionNameByHandle(const reghnd: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetAIRegionHandleByName(const name: String): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetAIRegionHandleByName(const name: String): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[215], VA 006A0DD0..006A0E17
    dd -1, 62
    db ` function GetAIRegionHandleByName(const name: String): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function GetAIRegionHandleByIndex(const index: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[216], VA 006A0E18..006A0E62
    dd -1, 65
    db ` function GetAIRegionHandleByIndex(const index: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetAIRegionIndexByHandle(const reghnd: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[217], VA 006A0E64..006A0EAF
    dd -1, 66
    db ` function GetAIRegionIndexByHandle(const reghnd: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function CreateAIRegion(const name: String): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[218], VA 006A0EB0..006A0EEE
    dd -1, 53
    db ` function CreateAIRegion(const name: String): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetAIRegionEnabledByHandle(const reghnd: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[219], VA 006A0EF0..006A0F3D
    dd -1, 68
    db ` function GetAIRegionEnabledByHandle(const reghnd: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetAIRegionEnabledByHandle(const reghnd: Integer; enabled: Boolean) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetAIRegionEnabledByHandle(const reghnd: Integer; enabled: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[220], VA 006A0F40..006A0F96
    dd -1, 77
    db `procedure SetAIRegionEnabledByHandle(const reghnd: Integer; enabled: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetAIRegionCountOfGroupsByHandle(const reghnd: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[221], VA 006A0F98..006A0FEB
    dd -1, 74
    db ` function GetAIRegionCountOfGroupsByHandle(const reghnd: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function GetAIRegionGRHandleByGroupIndexByHandle(const reghnd: Integer; groupindex: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptWorld.RegisterCalendar[222], VA 006A0FEC..006A101D
    dd -1, 102
    db ` function GetAIRegionGRHandleByGroupIndex`
