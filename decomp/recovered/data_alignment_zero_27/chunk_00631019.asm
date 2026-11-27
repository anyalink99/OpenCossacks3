C3AlignZero27 equ 0x0
; Generated fixed-address x86-32 source. Edit with --allow-changes.
bits 32
org 0x00631019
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
; Script API declaration C3ScriptObjects.RegisterObjectCore[146], VA 00631019..0063108E
    db `horFXCoreBlendingMode(const gohnd: Integer; const managername, key: String; const coreblendingmode: String): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GameObjectThorFXGlowBlendingMode(const gohnd: Integer; const managername, key: String; const glowblendingmode: String): Integer (script-declaration-sto
; Script API declaration C3ScriptObjects.RegisterObjectCore[147], VA 00631090..00631122
    dd -1, 137
    db ` function GameObjectThorFXGlowBlendingMode(const gohnd: Integer; const managername, key: String; const glowblendingmode: String): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectRayCastIntersectEnabledByHandle(const gohnd: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[148], VA 00631124..00631182
    dd -1, 85
    db ` function GetGameObjectRayCastIntersectEnabledByHandle(const gohnd: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectRayCastIntersectEnabledByHandle(const gohnd: Integer; val: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[149], VA 00631184..006311E7
    dd -1, 90
    db `procedure SetGameObjectRayCastIntersectEnabledByHandle(const gohnd: Integer; val: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectBoundingModeByHandle(const gohnd: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[150], VA 006311E8..0063123B
    dd -1, 74
    db ` function GetGameObjectBoundingModeByHandle(const gohnd: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectBoundingModeByHandle(const gohnd: Integer; val: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[151], VA 0063123C..00631294
    dd -1, 79
    db `procedure SetGameObjectBoundingModeByHandle(const gohnd: Integer; val: Integer)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[152], VA 00631294..006312E7
    dd -1, 74
    db ` function GetGameObjectBoundingDataByHandle(const gohnd: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectBoundingDataByHandle(const gohnd: Integer; val: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[153], VA 006312E8..00631340
    dd -1, 79
    db `procedure SetGameObjectBoundingDataByHandle(const gohnd: Integer; val: Integer)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[154], VA 00631340..00631394
    dd -1, 75
    db ` function GetGameObjectBoundingSpaceByHandle(const gohnd: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[155], VA 00631394..006313ED
    dd -1, 80
    db `procedure SetGameObjectBoundingSpaceByHandle(const gohnd: Integer; val: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetGameObjectCustomBoundingAABBByHandle(const gohnd: Integer; var minx: Float; var miny: Float; var minz: Float; var maxx: Float; var maxy: Float; var
    db C3AlignZero27 ; zero alignment before procedure GetGameObjectCustomBoundingAABBByHandle(const gohnd: Integer; var minx: Float; var miny: Float; var minz: Float; var maxx: Float; var maxy: Float; var
; Script API declaration C3ScriptObjects.RegisterObjectCore[156], VA 006313F0..006314A6
    dd -1, 173
    db `procedure GetGameObjectCustomBoundingAABBByHandle(const gohnd: Integer; var minx: Float; var miny: Float; var minz: Float; var maxx: Float; var maxy: Float; var maxz: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectCustomBoundingAABBByHandle(const gohnd: Integer; const minx, miny, minz, maxx, maxy, maxz: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[157], VA 006314A8..00631529
    dd -1, 120
    db `procedure SetGameObjectCustomBoundingAABBByHandle(const gohnd: Integer; const minx, miny, minz, maxx, maxy, maxz: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectRayCastAABBByHandle(const gohnd: Integer; x1, y1, z1, x2, y2, z2: Float): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectRayCastAABBByHandle(const gohnd: Integer; x1, y1, z1, x2, y2, z2: Float): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[158], VA 0063152C..0063159D
    dd -1, 104
    db ` function GetGameObjectRayCastAABBByHandle(const gohnd: Integer; x1, y1, z1, x2, y2, z2: Float): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectRayCastCustAABBByHandle(const hnd: Integer; x1, y1, z1, x2, y2, z2, minx, miny, minz, maxx, maxy, maxz: Float): Boolean (script-declaratio
    db C3AlignZero27 ; zero alignment before function GetGameObjectRayCastCustAABBByHandle(const hnd: Integer; x1, y1, z1, x2, y2, z2, minx, miny, minz, maxx, maxy, maxz: Float): Boolean (script-declaratio
; Script API declaration C3ScriptObjects.RegisterObjectCore[159], VA 006315A0..00631637
    dd -1, 142
    db ` function GetGameObjectRayCastCustAABBByHandle(const hnd: Integer; x1, y1, z1, x2, y2, z2, minx, miny, minz, maxx, maxy, maxz: Float): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectCustomBoundingSphereByHandle(const gohnd: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[160], VA 00631638..00631691
    dd -1, 80
    db ` function GetGameObjectCustomBoundingSphereByHandle(const gohnd: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectCustomBoundingSphereByHandle(const gohnd: Integer; val: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectCustomBoundingSphereByHandle(const gohnd: Integer; val: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[161], VA 00631694..006316F2
    dd -1, 85
    db `procedure SetGameObjectCustomBoundingSphereByHandle(const gohnd: Integer; val: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectUseCustAABBinSPByHandle(const gohnd: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[162], VA 006316F4..0063174A
    dd -1, 77
    db ` function GetGameObjectUseCustAABBinSPByHandle(const gohnd: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectUseCustAABBinSPByHandle(const gohnd: Integer; val: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[163], VA 0063174C..006317A7
    dd -1, 82
    db `procedure SetGameObjectUseCustAABBinSPByHandle(const gohnd: Integer; val: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectUseCameraCollisionByHandle(const gohnd: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[164], VA 006317A8..00631801
    dd -1, 80
    db ` function GetGameObjectUseCameraCollisionByHandle(const gohnd: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectUseCameraCollisionByHandle(const gohnd: Integer; val: Boolean) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectUseCameraCollisionByHandle(const gohnd: Integer; val: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[165], VA 00631804..00631862
    dd -1, 85
    db `procedure SetGameObjectUseCameraCollisionByHandle(const gohnd: Integer; val: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectUseNoSPCullByHandle(const gohnd: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[166], VA 00631864..006318B6
    dd -1, 73
    db ` function GetGameObjectUseNoSPCullByHandle(const gohnd: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectUseNoSPCullByHandle(const gohnd: Integer; val: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[167], VA 006318B8..0063190F
    dd -1, 78
    db `procedure SetGameObjectUseNoSPCullByHandle(const gohnd: Integer; val: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectUseCustTransformedByHandle(const gohnd: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[168], VA 00631910..00631969
    dd -1, 80
    db ` function GetGameObjectUseCustTransformedByHandle(const gohnd: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectUseCustTransformedByHandle(const gohnd: Integer; val: Boolean) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectUseCustTransformedByHandle(const gohnd: Integer; val: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[169], VA 0063196C..006319CA
    dd -1, 85
    db `procedure SetGameObjectUseCustTransformedByHandle(const gohnd: Integer; val: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectUncollideDeltaByHandle(const gohnd: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[170], VA 006319CC..00631A1F
    dd -1, 74
    db ` function GetGameObjectUncollideDeltaByHandle(const gohnd: Integer): Float`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectUncollideDeltaByHandle(const gohnd: Integer; val: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[171], VA 00631A20..00631A78
    dd -1, 79
    db `procedure SetGameObjectUncollideDeltaByHandle(const gohnd: Integer; val: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[172], VA 00631A78..00631ACE
    dd -1, 77
    db ` function GetGameObjectRayCastUsingTLFByHandle(const gohnd: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectRayCastUsingTLFByHandle(const gohnd: Integer; val: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[173], VA 00631AD0..00631B2B
    dd -1, 82
    db `procedure SetGameObjectRayCastUsingTLFByHandle(const gohnd: Integer; val: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectRayCastNotifyStateByHandle(const gohnd: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[174], VA 00631B2C..00631B84
    dd -1, 79
    db ` function GetGameObjectRayCastNotifyStateByHandle(const gohnd: Integer): String`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[175], VA 00631B84..00631BE1
    dd -1, 84
    db `procedure SetGameObjectRayCastNotifyStateByHandle(const gohnd: Integer; val: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectCIMaxDistKoefByHandle(const gohnd: Integer): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectCIMaxDistKoefByHandle(const gohnd: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[176], VA 00631BE4..00631C36
    dd -1, 73
    db ` function GetGameObjectCIMaxDistKoefByHandle(const gohnd: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectCIMaxDistKoefByHandle(const gohnd: Integer; val: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[177], VA 00631C38..00631C8F
    dd -1, 78
    db `procedure SetGameObjectCIMaxDistKoefByHandle(const gohnd: Integer; val: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectCIDeltaStepByHandle(const gohnd: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[178], VA 00631C90..00631CE0
    dd -1, 71
    db ` function GetGameObjectCIDeltaStepByHandle(const gohnd: Integer): Float`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[179], VA 00631CE0..00631D35
    dd -1, 76
    db `procedure SetGameObjectCIDeltaStepByHandle(const gohnd: Integer; val: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectCIRotationSpeedByHandle(const gohnd: Integer): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectCIRotationSpeedByHandle(const gohnd: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[180], VA 00631D38..00631D8C
    dd -1, 75
    db ` function GetGameObjectCIRotationSpeedByHandle(const gohnd: Integer): Float`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[181], VA 00631D8C..00631DE5
    dd -1, 80
    db `procedure SetGameObjectCIRotationSpeedByHandle(const gohnd: Integer; val: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectCIStuckAngleByHandle(const gohnd: Integer): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectCIStuckAngleByHandle(const gohnd: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[182], VA 00631DE8..00631E39
    dd -1, 72
    db ` function GetGameObjectCIStuckAngleByHandle(const gohnd: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectCIStuckAngleByHandle(const gohnd: Integer; val: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectCIStuckAngleByHandle(const gohnd: Integer; val: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[183], VA 00631E3C..00631E92
    dd -1, 77
    db `procedure SetGameObjectCIStuckAngleByHandle(const gohnd: Integer; val: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectCIEpsilonAngleByHandle(const gohnd: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[184], VA 00631E94..00631EE7
    dd -1, 74
    db ` function GetGameObjectCIEpsilonAngleByHandle(const gohnd: Integer): Float`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectCIEpsilonAngleByHandle(const gohnd: Integer; val: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[185], VA 00631EE8..00631F40
    dd -1, 79
    db `procedure SetGameObjectCIEpsilonAngleByHandle(const gohnd: Integer; val: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[186], VA 00631F40..00631F93
    dd -1, 74
    db ` function GetGameObjectCIEpsilonShiftByHandle(const gohnd: Integer): Float`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectCIEpsilonShiftByHandle(const gohnd: Integer; val: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[187], VA 00631F94..00631FEC
    dd -1, 79
    db `procedure SetGameObjectCIEpsilonShiftByHandle(const gohnd: Integer; val: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[188], VA 00631FEC..0063203E
    dd -1, 73
    db ` function GetGameObjectCIEpsilonMoveByHandle(const gohnd: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectCIEpsilonMoveByHandle(const gohnd: Integer; val: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[189], VA 00632040..00632097
    dd -1, 78
    db `procedure SetGameObjectCIEpsilonMoveByHandle(const gohnd: Integer; val: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectCIDistExtPointEpsilonByHandle(const gohnd: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[190], VA 00632098..006320F2
    dd -1, 81
    db ` function GetGameObjectCIDistExtPointEpsilonByHandle(const gohnd: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectCIDistExtPointEpsilonByHandle(const gohnd: Integer; val: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[191], VA 006320F4..00632153
    dd -1, 86
    db `procedure SetGameObjectCIDistExtPointEpsilonByHandle(const gohnd: Integer; val: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectAnimationCyclesListByHandle(const gohnd: Integer; const animcycleslibname: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[192], VA 00632154..006321C6
    dd -1, 105
    db `procedure SetGameObjectAnimationCyclesListByHandle(const gohnd: Integer; const animcycleslibname: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectAnimationCyclesListByHandle(const gohnd: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[193], VA 006321C8..00632221
    dd -1, 80
    db ` function GetGameObjectAnimationCyclesListByHandle(const gohnd: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectDecalHandleByHandle(const gohnd: Integer): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectDecalHandleByHandle(const gohnd: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[194], VA 00632224..00632276
    dd -1, 73
    db ` function GetGameObjectDecalHandleByHandle(const gohnd: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectDecalHandleByHandle(const gohnd, dechnd: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[195], VA 00632278..006322C9
    dd -1, 72
    db `procedure SetGameObjectDecalHandleByHandle(const gohnd, dechnd: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectDestroyDecalByHandle(const gohnd: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GameObjectDestroyDecalByHandle(const gohnd: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[196], VA 006322CC..00632313
    dd -1, 62
    db `procedure GameObjectDestroyDecalByHandle(const gohnd: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GameObjectDeattachDecalByHandle(const gohnd: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[197], VA 00632314..0063235C
    dd -1, 63
    db `procedure GameObjectDeattachDecalByHandle(const gohnd: Integer)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[198], VA 0063235C..006323D4
    dd -1, 111
    db `procedure GetGameObjectAbsolutePositionByHandle(const gohnd: Integer; var x: Float; var y: Float; var z: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[199], VA 006323D4..00632438
    dd -1, 91
    db `procedure SetGameObjectAbsolutePositionByHandle(const gohnd: Integer; const x, y, z: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[200], VA 00632438..006324AD
    dd -1, 108
    db `procedure GetGameObjectAbsoluteScaleByHandle(const gohnd: Integer; var x: Float; var y: Float; var z: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectTryRootUseNoChildrenRecTransformationByHandle(const gohnd: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GameObjectTryRootUseNoChildrenRecTransformationByHandle(const gohnd: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[201], VA 006324B0..00632510
    dd -1, 87
    db `procedure GameObjectTryRootUseNoChildrenRecTransformationByHandle(const gohnd: Integer)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[202], VA 00632510..00632572
    dd -1, 89
    db ` function GameObjectSetupIdentityRecTransformationByHandle(const gohnd: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GameObjectRootSetupIdentityRecTransformationByHandle(const gohnd: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[203], VA 00632574..006325DA
    dd -1, 93
    db ` function GameObjectRootSetupIdentityRecTransformationByHandle(const gohnd: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectD2ToCamByHandle(const hnd: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[204], VA 006325DC..00632626
    dd -1, 65
    db ` function GetGameObjectD2ToCamByHandle(const hnd: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectProgressLastTimeByHandle(const hnd: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[205], VA 00632628..0063267B
    dd -1, 74
    db ` function GetGameObjectProgressLastTimeByHandle(const hnd: Integer): Float`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GameObjectResetProgressLastTimeByHandle(const gohnd: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[206], VA 0063267C..006326CC
    dd -1, 71
    db `procedure GameObjectResetProgressLastTimeByHandle(const gohnd: Integer)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[207], VA 006326CC..00632711
    dd -1, 60
    db `procedure GameObjectDoProgressByHandle(const gohnd: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectDoProgressDeltaByHandle(const gohnd: Integer; delta: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GameObjectDoProgressDeltaByHandle(const gohnd: Integer; delta: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[208], VA 00632714..0063276C
    dd -1, 79
    db `procedure GameObjectDoProgressDeltaByHandle(const gohnd: Integer; delta: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[209], VA 0063276C..006327BA
    dd -1, 69
    db `procedure GameObjectChangeUniqIdByHandle(const gohnd, newid: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectCollisionMaskWidthByHandle(const gohnd: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[210], VA 006327BC..00632815
    dd -1, 80
    db ` function GetGameObjectCollisionMaskWidthByHandle(const gohnd: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectCollisionMaskHeightByHandle(const gohnd: Integer): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectCollisionMaskHeightByHandle(const gohnd: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[211], VA 00632818..00632872
    dd -1, 81
    db ` function GetGameObjectCollisionMaskHeightByHandle(const gohnd: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectCollisionMaskValueByHandle(const gohnd, row, col: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[212], VA 00632874..006328D7
    dd -1, 90
    db ` function GetGameObjectCollisionMaskValueByHandle(const gohnd, row, col: Integer): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectCollisionMaskReflectByHandle(const gohnd: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[213], VA 006328D8..00632933
    dd -1, 82
    db ` function GetGameObjectCollisionMaskReflectByHandle(const gohnd: Integer): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectCollisionMaskReflectByHandle(const gohnd: Integer; val: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[214], VA 00632934..00632994
    dd -1, 87
    db `procedure SetGameObjectCollisionMaskReflectByHandle(const gohnd: Integer; val: Boolean)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[215], VA 00632994..006329EC
    dd -1, 79
    db ` function GetGameObjectTrackPointVisibleByHandle(const gohnd: Integer): Boolean`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[216], VA 006329EC..00632A4F
    dd -1, 90
    db `procedure SetGameObjectTrackPointVisibleByHandle(const gohnd: Integer; const val: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyTrackPointSkipPoints: Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[217], VA 00632A50..00632A8F
    dd -1, 54
    db ` function GetGameObjectMyTrackPointSkipPoints: Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyTrackPointSkipPoints(const val: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[218], VA 00632A90..00632ADA
    dd -1, 65
    db `procedure SetGameObjectMyTrackPointSkipPoints(const val: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectTrackPointSkipPointsByHandle(const gohnd: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[219], VA 00632ADC..00632B37
    dd -1, 82
    db ` function GetGameObjectTrackPointSkipPointsByHandle(const gohnd: Integer): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectTrackPointSkipPointsByHandle(const gohnd: Integer; const val: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[220], VA 00632B38..00632B9E
    dd -1, 93
    db `procedure SetGameObjectTrackPointSkipPointsByHandle(const gohnd: Integer; const val: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyTrackPointSkipFactor: Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[221], VA 00632BA0..00632BDD
    dd -1, 52
    db ` function GetGameObjectMyTrackPointSkipFactor: Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyTrackPointSkipFactor(const val: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyTrackPointSkipFactor(const val: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[222], VA 00632BE0..00632C28
    dd -1, 63
    db `procedure SetGameObjectMyTrackPointSkipFactor(const val: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[223], VA 00632C28..00632C81
    dd -1, 80
    db ` function GetGameObjectTrackPointSkipFactorByHandle(const gohnd: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectTrackPointSkipFactorByHandle(const gohnd: Integer; const val: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectTrackPointSkipFactorByHandle(const gohnd: Integer; const val: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[224], VA 00632C84..00632CE8
    dd -1, 91
    db `procedure SetGameObjectTrackPointSkipFactorByHandle(const gohnd: Integer; const val: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[225], VA 00632CE8..00632D26
    dd -1, 53
    db ` function GetGameObjectMyTrackPointSkipEpsilon: Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyTrackPointSkipEpsilon(const val: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[226], VA 00632D28..00632D71
    dd -1, 64
    db `procedure SetGameObjectMyTrackPointSkipEpsilon(const val: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectTrackPointSkipEpsilonByHandle(const gohnd: Integer): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectTrackPointSkipEpsilonByHandle(const gohnd: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[227], VA 00632D74..00632DCE
    dd -1, 81
    db ` function GetGameObjectTrackPointSkipEpsilonByHandle(const gohnd: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectTrackPointSkipEpsilonByHandle(const gohnd: Integer; const val: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[228], VA 00632DD0..00632E35
    dd -1, 92
    db `procedure SetGameObjectTrackPointSkipEpsilonByHandle(const gohnd: Integer; const val: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyTrackPointSkipQuadTree: Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyTrackPointSkipQuadTree: Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[229], VA 00632E38..00632E79
    dd -1, 56
    db ` function GetGameObjectMyTrackPointSkipQuadTree: Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyTrackPointSkipQuadTree(const val: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyTrackPointSkipQuadTree(const val: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[230], VA 00632E7C..00632EC8
    dd -1, 67
    db `procedure SetGameObjectMyTrackPointSkipQuadTree(const val: Integer)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[231], VA 00632EC8..00632F25
    dd -1, 84
    db ` function GetGameObjectTrackPointSkipQuadTreeByHandle(const gohnd: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectTrackPointSkipQuadTreeByHandle(const gohnd: Integer; const val: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectTrackPointSkipQuadTreeByHandle(const gohnd: Integer; const val: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[232], VA 00632F28..00632F90
    dd -1, 95
    db `procedure SetGameObjectTrackPointSkipQuadTreeByHandle(const gohnd: Integer; const val: Integer)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[233], VA 00632F90..00632FEF
    dd -1, 86
    db ` function GetGameObjectTrackPointTagByIndexByHandle(const gohnd, index: Integer): Byte`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectTrackPointTagByIndexByHandle(const gohnd, index: Integer; const val: Byte) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[234], VA 00632FF0..0063305A
    dd -1, 97
    db `procedure SetGameObjectTrackPointTagByIndexByHandle(const gohnd, index: Integer; const val: Byte)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetTrackPointAddTraceDist: Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[235], VA 0063305C..0063308F
    dd -1, 42
    db ` function GetTrackPointAddTraceDist: Float`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetTrackPointAddTraceDist(dist: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[236], VA 00633090..006330C9
    dd -1, 48
    db `procedure SetTrackPointAddTraceDist(dist: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectRotationDampingByHandle(hnd: Integer; constant, linear, quadratic: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectRotationDampingByHandle(hnd: Integer; constant, linear, quadratic: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[237], VA 006330CC..00633135
    dd -1, 96
    db `procedure SetGameObjectRotationDampingByHandle(hnd: Integer; constant, linear, quadratic: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectTranslationDampingByHandle(hnd: Integer; constant, linear, quadratic: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectTranslationDampingByHandle(hnd: Integer; constant, linear, quadratic: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[238], VA 00633138..006331A4
    dd -1, 99
    db `procedure SetGameObjectTranslationDampingByHandle(hnd: Integer; constant, linear, quadratic: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[239], VA 006331A4..006331F1
    dd -1, 68
    db `procedure SetGameObjectTurnSpeedByHandle(hnd: Integer; speed: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectTagFloatByHandle(const gohnd: Integer): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectTagFloatByHandle(const gohnd: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[240], VA 006331F4..00633241
    dd -1, 68
    db ` function GetGameObjectTagFloatByHandle(const gohnd: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectTagFloatByHandle(const gohnd: Integer; const val: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectTagFloatByHandle(const gohnd: Integer; const val: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[241], VA 00633244..0063329C
    dd -1, 79
    db `procedure SetGameObjectTagFloatByHandle(const gohnd: Integer; const val: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[242], VA 0063329C..00633307
    dd -1, 98
    db `procedure GetGameObjectEulerFromMatrixByHandle(const gohnd: Integer; var turn, pitch, roll: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectLibMaterialByHandle(const gohnd: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[243], VA 00633308..0063335A
    dd -1, 73
    db ` function GetGameObjectLibMaterialByHandle(const gohnd: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetLibMaterialShaderTexExCount(const mathnd: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[244], VA 0063335C..006333AD
    dd -1, 72
    db ` function GetLibMaterialShaderTexExCount(const mathnd: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetLibMaterialTextureFormat(const mathnd: Integer): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetLibMaterialTextureFormat(const mathnd: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterObjectCore[245], VA 006333B0..006333FE
    dd -1, 69
    db ` function GetLibMaterialTextureFormat(const mathnd: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetGameObjectDefScalePropsByHandle(const gohnd: Integer; var x, y, z: Float; var rand: Boolean; var minfact, maxfact, deffact: Float) (script-declarat
; Script API declaration C3ScriptObjects.RegisterObjectCore[246], VA 00633400..00633498
    dd -1, 143
    db `procedure GetGameObjectDefScalePropsByHandle(const gohnd: Integer; var x, y, z: Float; var rand: Boolean; var minfact, maxfact, deffact: Float)`
    db 0
c3_at 0x247f, 1, push ebx ; VA=00633498
c3_at 0x2480, 1, push esi ; VA=00633499
c3_at 0x2481, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0063349A
c3_at 0x2483, 5, mov ecx, strict dword 0x645ba8 ; VA=0063349C
c3_at 0x2488, 5, mov edx, strict dword 0x6362a4 ; VA=006334A1
c3_at 0x248d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006334A6
c3_at 0x248f, 2, mov esi, dword [eax] ; VA=006334A8
c3_at 0x2491, 3, call dword [byte esi + 0x30] ; VA=006334AA
c3_at 0x2494, 5, mov ecx, strict dword 0x645bdc ; VA=006334AD
c3_at 0x2499, 5, mov edx, strict dword 0x6362fc ; VA=006334B2
c3_at 0x249e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006334B7
c3_at 0x24a0, 2, mov esi, dword [eax] ; VA=006334B9
c3_at 0x24a2, 3, call dword [byte esi + 0x30] ; VA=006334BB
c3_at 0x24a5, 5, mov ecx, strict dword 0x645c10 ; VA=006334BE
c3_at 0x24aa, 5, mov edx, strict dword 0x63633c ; VA=006334C3
c3_at 0x24af, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006334C8
c3_at 0x24b1, 2, mov esi, dword [eax] ; VA=006334CA
c3_at 0x24b3, 3, call dword [byte esi + 0x30] ; VA=006334CC
c3_at 0x24b6, 5, mov ecx, strict dword 0x645c44 ; VA=006334CF
c3_at 0x24bb, 5, mov edx, strict dword 0x636374 ; VA=006334D4
c3_at 0x24c0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006334D9
c3_at 0x24c2, 2, mov esi, dword [eax] ; VA=006334DB
c3_at 0x24c4, 3, call dword [byte esi + 0x30] ; VA=006334DD
c3_at 0x24c7, 5, mov ecx, strict dword 0x645c78 ; VA=006334E0
c3_at 0x24cc, 5, mov edx, strict dword 0x6363c0 ; VA=006334E5
c3_at 0x24d1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006334EA
c3_at 0x24d3, 2, mov esi, dword [eax] ; VA=006334EC
c3_at 0x24d5, 3, call dword [byte esi + 0x30] ; VA=006334EE
c3_at 0x24d8, 5, mov ecx, strict dword 0x645ca0 ; VA=006334F1
c3_at 0x24dd, 5, mov edx, strict dword 0x636404 ; VA=006334F6
c3_at 0x24e2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006334FB
c3_at 0x24e4, 2, mov esi, dword [eax] ; VA=006334FD
c3_at 0x24e6, 3, call dword [byte esi + 0x30] ; VA=006334FF
c3_at 0x24e9, 5, mov ecx, strict dword 0x645cc0 ; VA=00633502
c3_at 0x24ee, 5, mov edx, strict dword 0x636464 ; VA=00633507
c3_at 0x24f3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063350C
c3_at 0x24f5, 2, mov esi, dword [eax] ; VA=0063350E
c3_at 0x24f7, 3, call dword [byte esi + 0x30] ; VA=00633510
c3_at 0x24fa, 5, mov ecx, strict dword 0x645ce4 ; VA=00633513
c3_at 0x24ff, 5, mov edx, strict dword 0x6364a0 ; VA=00633518
c3_at 0x2504, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063351D
c3_at 0x2506, 2, mov esi, dword [eax] ; VA=0063351F
c3_at 0x2508, 3, call dword [byte esi + 0x30] ; VA=00633521
c3_at 0x250b, 5, mov ecx, strict dword 0x645d08 ; VA=00633524
c3_at 0x2510, 5, mov edx, strict dword 0x6364f0 ; VA=00633529
c3_at 0x2515, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063352E
c3_at 0x2517, 2, mov esi, dword [eax] ; VA=00633530
c3_at 0x2519, 3, call dword [byte esi + 0x30] ; VA=00633532
c3_at 0x251c, 5, mov ecx, strict dword 0x645d70 ; VA=00633535
c3_at 0x2521, 5, mov edx, strict dword 0x636538 ; VA=0063353A
c3_at 0x2526, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063353F
c3_at 0x2528, 2, mov esi, dword [eax] ; VA=00633541
c3_at 0x252a, 3, call dword [byte esi + 0x30] ; VA=00633543
c3_at 0x252d, 5, mov ecx, strict dword 0x645dbc ; VA=00633546
c3_at 0x2532, 5, mov edx, strict dword 0x636598 ; VA=0063354B
c3_at 0x2537, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633550
c3_at 0x2539, 2, mov esi, dword [eax] ; VA=00633552
c3_at 0x253b, 3, call dword [byte esi + 0x30] ; VA=00633554
c3_at 0x253e, 5, mov ecx, strict dword 0x645df8 ; VA=00633557
c3_at 0x2543, 5, mov edx, strict dword 0x6365d4 ; VA=0063355C
c3_at 0x2548, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633561
c3_at 0x254a, 2, mov esi, dword [eax] ; VA=00633563
c3_at 0x254c, 3, call dword [byte esi + 0x30] ; VA=00633565
c3_at 0x254f, 5, mov ecx, strict dword 0x645e34 ; VA=00633568
c3_at 0x2554, 5, mov edx, strict dword 0x636624 ; VA=0063356D
c3_at 0x2559, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633572
c3_at 0x255b, 2, mov esi, dword [eax] ; VA=00633574
c3_at 0x255d, 3, call dword [byte esi + 0x30] ; VA=00633576
c3_at 0x2560, 5, mov ecx, strict dword 0x645e64 ; VA=00633579
c3_at 0x2565, 5, mov edx, strict dword 0x636670 ; VA=0063357E
c3_at 0x256a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633583
c3_at 0x256c, 2, mov esi, dword [eax] ; VA=00633585
c3_at 0x256e, 3, call dword [byte esi + 0x30] ; VA=00633587
c3_at 0x2571, 5, mov ecx, strict dword 0x645e94 ; VA=0063358A
c3_at 0x2576, 5, mov edx, strict dword 0x6366d8 ; VA=0063358F
c3_at 0x257b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633594
c3_at 0x257d, 2, mov esi, dword [eax] ; VA=00633596
c3_at 0x257f, 3, call dword [byte esi + 0x30] ; VA=00633598
c3_at 0x2582, 5, mov ecx, strict dword 0x645ec0 ; VA=0063359B
c3_at 0x2587, 5, mov edx, strict dword 0x636728 ; VA=006335A0
c3_at 0x258c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006335A5
c3_at 0x258e, 2, mov esi, dword [eax] ; VA=006335A7
c3_at 0x2590, 3, call dword [byte esi + 0x30] ; VA=006335A9
c3_at 0x2593, 5, mov ecx, strict dword 0x645ee0 ; VA=006335AC
c3_at 0x2598, 5, mov edx, strict dword 0x636774 ; VA=006335B1
c3_at 0x259d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006335B6
c3_at 0x259f, 2, mov esi, dword [eax] ; VA=006335B8
c3_at 0x25a1, 3, call dword [byte esi + 0x30] ; VA=006335BA
c3_at 0x25a4, 5, mov ecx, strict dword 0x645f30 ; VA=006335BD
c3_at 0x25a9, 5, mov edx, strict dword 0x6367ac ; VA=006335C2
c3_at 0x25ae, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006335C7
c3_at 0x25b0, 2, mov esi, dword [eax] ; VA=006335C9
c3_at 0x25b2, 3, call dword [byte esi + 0x30] ; VA=006335CB
c3_at 0x25b5, 5, mov ecx, strict dword 0x645f74 ; VA=006335CE
c3_at 0x25ba, 5, mov edx, strict dword 0x6367fc ; VA=006335D3
c3_at 0x25bf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006335D8
c3_at 0x25c1, 2, mov esi, dword [eax] ; VA=006335DA
c3_at 0x25c3, 3, call dword [byte esi + 0x30] ; VA=006335DC
c3_at 0x25c6, 5, mov ecx, strict dword 0x645fb4 ; VA=006335DF
c3_at 0x25cb, 5, mov edx, strict dword 0x636848 ; VA=006335E4
c3_at 0x25d0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006335E9
c3_at 0x25d2, 2, mov esi, dword [eax] ; VA=006335EB
c3_at 0x25d4, 3, call dword [byte esi + 0x30] ; VA=006335ED
c3_at 0x25d7, 5, mov ecx, strict dword 0x645fec ; VA=006335F0
c3_at 0x25dc, 5, mov edx, strict dword 0x6368ac ; VA=006335F5
c3_at 0x25e1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006335FA
c3_at 0x25e3, 2, mov esi, dword [eax] ; VA=006335FC
c3_at 0x25e5, 3, call dword [byte esi + 0x30] ; VA=006335FE
c3_at 0x25e8, 5, mov ecx, strict dword 0x646028 ; VA=00633601
c3_at 0x25ed, 5, mov edx, strict dword 0x6368ec ; VA=00633606
c3_at 0x25f2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063360B
c3_at 0x25f4, 2, mov esi, dword [eax] ; VA=0063360D
c3_at 0x25f6, 3, call dword [byte esi + 0x30] ; VA=0063360F
c3_at 0x25f9, 5, mov ecx, strict dword 0x646060 ; VA=00633612
c3_at 0x25fe, 5, mov edx, strict dword 0x636944 ; VA=00633617
c3_at 0x2603, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063361C
c3_at 0x2605, 2, mov esi, dword [eax] ; VA=0063361E
c3_at 0x2607, 3, call dword [byte esi + 0x30] ; VA=00633620
c3_at 0x260a, 5, mov ecx, strict dword 0x646088 ; VA=00633623
c3_at 0x260f, 5, mov edx, strict dword 0x63698c ; VA=00633628
c3_at 0x2614, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063362D
c3_at 0x2616, 2, mov esi, dword [eax] ; VA=0063362F
c3_at 0x2618, 3, call dword [byte esi + 0x30] ; VA=00633631
c3_at 0x261b, 5, mov ecx, strict dword 0x6460b0 ; VA=00633634
c3_at 0x2620, 5, mov edx, strict dword 0x6369ec ; VA=00633639
c3_at 0x2625, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063363E
c3_at 0x2627, 2, mov esi, dword [eax] ; VA=00633640
c3_at 0x2629, 3, call dword [byte esi + 0x30] ; VA=00633642
c3_at 0x262c, 5, mov ecx, strict dword 0x6460e0 ; VA=00633645
c3_at 0x2631, 5, mov edx, strict dword 0x636a3c ; VA=0063364A
c3_at 0x2636, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063364F
c3_at 0x2638, 2, mov esi, dword [eax] ; VA=00633651
c3_at 0x263a, 3, call dword [byte esi + 0x30] ; VA=00633653
c3_at 0x263d, 5, mov ecx, strict dword 0x646108 ; VA=00633656
c3_at 0x2642, 5, mov edx, strict dword 0x636aa4 ; VA=0063365B
c3_at 0x2647, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633660
c3_at 0x2649, 2, mov esi, dword [eax] ; VA=00633662
c3_at 0x264b, 3, call dword [byte esi + 0x30] ; VA=00633664
c3_at 0x264e, 5, mov ecx, strict dword 0x64613c ; VA=00633667
c3_at 0x2653, 5, mov edx, strict dword 0x636adc ; VA=0063366C
c3_at 0x2658, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633671
c3_at 0x265a, 2, mov esi, dword [eax] ; VA=00633673
c3_at 0x265c, 3, call dword [byte esi + 0x30] ; VA=00633675
c3_at 0x265f, 5, mov ecx, strict dword 0x646170 ; VA=00633678
c3_at 0x2664, 5, mov edx, strict dword 0x636b14 ; VA=0063367D
c3_at 0x2669, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633682
c3_at 0x266b, 2, mov esi, dword [eax] ; VA=00633684
c3_at 0x266d, 3, call dword [byte esi + 0x30] ; VA=00633686
c3_at 0x2670, 5, mov ecx, strict dword 0x64618c ; VA=00633689
c3_at 0x2675, 5, mov edx, strict dword 0x636b48 ; VA=0063368E
c3_at 0x267a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633693
c3_at 0x267c, 2, mov esi, dword [eax] ; VA=00633695
c3_at 0x267e, 3, call dword [byte esi + 0x30] ; VA=00633697
c3_at 0x2681, 5, mov ecx, strict dword 0x6461b0 ; VA=0063369A
c3_at 0x2686, 5, mov edx, strict dword 0x636b88 ; VA=0063369F
c3_at 0x268b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006336A4
c3_at 0x268d, 2, mov esi, dword [eax] ; VA=006336A6
c3_at 0x268f, 3, call dword [byte esi + 0x30] ; VA=006336A8
c3_at 0x2692, 5, mov ecx, strict dword 0x6461d4 ; VA=006336AB
c3_at 0x2697, 5, mov edx, strict dword 0x636be0 ; VA=006336B0
c3_at 0x269c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006336B5
c3_at 0x269e, 2, mov esi, dword [eax] ; VA=006336B7
c3_at 0x26a0, 3, call dword [byte esi + 0x30] ; VA=006336B9
c3_at 0x26a3, 5, mov ecx, strict dword 0x6461fc ; VA=006336BC
c3_at 0x26a8, 5, mov edx, strict dword 0x636c28 ; VA=006336C1
c3_at 0x26ad, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006336C6
c3_at 0x26af, 2, mov esi, dword [eax] ; VA=006336C8
c3_at 0x26b1, 3, call dword [byte esi + 0x30] ; VA=006336CA
c3_at 0x26b4, 5, mov ecx, strict dword 0x64621c ; VA=006336CD
c3_at 0x26b9, 5, mov edx, strict dword 0x636c88 ; VA=006336D2
c3_at 0x26be, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006336D7
c3_at 0x26c0, 2, mov esi, dword [eax] ; VA=006336D9
c3_at 0x26c2, 3, call dword [byte esi + 0x30] ; VA=006336DB
c3_at 0x26c5, 5, mov ecx, strict dword 0x646260 ; VA=006336DE
c3_at 0x26ca, 5, mov edx, strict dword 0x636ccc ; VA=006336E3
c3_at 0x26cf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006336E8
c3_at 0x26d1, 2, mov esi, dword [eax] ; VA=006336EA
c3_at 0x26d3, 3, call dword [byte esi + 0x30] ; VA=006336EC
c3_at 0x26d6, 5, mov ecx, strict dword 0x6462a0 ; VA=006336EF
c3_at 0x26db, 5, mov edx, strict dword 0x636d28 ; VA=006336F4
c3_at 0x26e0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006336F9
c3_at 0x26e2, 2, mov esi, dword [eax] ; VA=006336FB
c3_at 0x26e4, 3, call dword [byte esi + 0x30] ; VA=006336FD
c3_at 0x26e7, 5, mov ecx, strict dword 0x6462cc ; VA=00633700
c3_at 0x26ec, 5, mov edx, strict dword 0x636d70 ; VA=00633705
c3_at 0x26f1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063370A
c3_at 0x26f3, 2, mov esi, dword [eax] ; VA=0063370C
c3_at 0x26f5, 3, call dword [byte esi + 0x30] ; VA=0063370E
c3_at 0x26f8, 5, mov ecx, strict dword 0x6462fc ; VA=00633711
c3_at 0x26fd, 5, mov edx, strict dword 0x636dd0 ; VA=00633716
c3_at 0x2702, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063371B
c3_at 0x2704, 2, mov esi, dword [eax] ; VA=0063371D
c3_at 0x2706, 3, call dword [byte esi + 0x30] ; VA=0063371F
c3_at 0x2709, 5, mov ecx, strict dword 0x646330 ; VA=00633722
c3_at 0x270e, 5, mov edx, strict dword 0x636e24 ; VA=00633727
c3_at 0x2713, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063372C
c3_at 0x2715, 2, mov esi, dword [eax] ; VA=0063372E
c3_at 0x2717, 3, call dword [byte esi + 0x30] ; VA=00633730
c3_at 0x271a, 5, mov ecx, strict dword 0x646364 ; VA=00633733
c3_at 0x271f, 5, mov edx, strict dword 0x636e94 ; VA=00633738
c3_at 0x2724, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063373D
c3_at 0x2726, 2, mov esi, dword [eax] ; VA=0063373F
c3_at 0x2728, 3, call dword [byte esi + 0x30] ; VA=00633741
c3_at 0x272b, 5, mov ecx, strict dword 0x64638c ; VA=00633744
c3_at 0x2730, 5, mov edx, strict dword 0x636edc ; VA=00633749
c3_at 0x2735, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063374E
c3_at 0x2737, 2, mov esi, dword [eax] ; VA=00633750
c3_at 0x2739, 3, call dword [byte esi + 0x30] ; VA=00633752
c3_at 0x273c, 5, mov ecx, strict dword 0x6463b4 ; VA=00633755
c3_at 0x2741, 5, mov edx, strict dword 0x636f3c ; VA=0063375A
c3_at 0x2746, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063375F
c3_at 0x2748, 2, mov esi, dword [eax] ; VA=00633761
c3_at 0x274a, 3, call dword [byte esi + 0x30] ; VA=00633763
c3_at 0x274d, 5, mov ecx, strict dword 0x6463e4 ; VA=00633766
c3_at 0x2752, 5, mov edx, strict dword 0x636f98 ; VA=0063376B
c3_at 0x2757, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633770
c3_at 0x2759, 2, mov esi, dword [eax] ; VA=00633772
c3_at 0x275b, 3, call dword [byte esi + 0x30] ; VA=00633774
c3_at 0x275e, 5, mov ecx, strict dword 0x64640c ; VA=00633777
c3_at 0x2763, 5, mov edx, strict dword 0x63700c ; VA=0063377C
c3_at 0x2768, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633781
c3_at 0x276a, 2, mov esi, dword [eax] ; VA=00633783
c3_at 0x276c, 3, call dword [byte esi + 0x30] ; VA=00633785
c3_at 0x276f, 5, mov ecx, strict dword 0x64644c ; VA=00633788
c3_at 0x2774, 5, mov edx, strict dword 0x637054 ; VA=0063378D
c3_at 0x2779, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633792
c3_at 0x277b, 2, mov esi, dword [eax] ; VA=00633794
c3_at 0x277d, 3, call dword [byte esi + 0x30] ; VA=00633796
c3_at 0x2780, 5, mov ecx, strict dword 0x646488 ; VA=00633799
c3_at 0x2785, 5, mov edx, strict dword 0x6370b4 ; VA=0063379E
c3_at 0x278a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006337A3
c3_at 0x278c, 2, mov esi, dword [eax] ; VA=006337A5
c3_at 0x278e, 3, call dword [byte esi + 0x30] ; VA=006337A7
c3_at 0x2791, 5, mov ecx, strict dword 0x6464d4 ; VA=006337AA
c3_at 0x2796, 5, mov edx, strict dword 0x637134 ; VA=006337AF
c3_at 0x279b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006337B4
c3_at 0x279d, 2, mov esi, dword [eax] ; VA=006337B6
c3_at 0x279f, 3, call dword [byte esi + 0x30] ; VA=006337B8
c3_at 0x27a2, 5, mov ecx, strict dword 0x646514 ; VA=006337BB
c3_at 0x27a7, 5, mov edx, strict dword 0x6371cc ; VA=006337C0
c3_at 0x27ac, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006337C5
c3_at 0x27ae, 2, mov esi, dword [eax] ; VA=006337C7
c3_at 0x27b0, 3, call dword [byte esi + 0x30] ; VA=006337C9
c3_at 0x27b3, 5, mov ecx, strict dword 0x646554 ; VA=006337CC
c3_at 0x27b8, 5, mov edx, strict dword 0x637214 ; VA=006337D1
c3_at 0x27bd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006337D6
c3_at 0x27bf, 2, mov esi, dword [eax] ; VA=006337D8
c3_at 0x27c1, 3, call dword [byte esi + 0x30] ; VA=006337DA
c3_at 0x27c4, 5, mov ecx, strict dword 0x646590 ; VA=006337DD
c3_at 0x27c9, 5, mov edx, strict dword 0x637274 ; VA=006337E2
c3_at 0x27ce, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006337E7
c3_at 0x27d0, 2, mov esi, dword [eax] ; VA=006337E9
c3_at 0x27d2, 3, call dword [byte esi + 0x30] ; VA=006337EB
c3_at 0x27d5, 5, mov ecx, strict dword 0x6465bc ; VA=006337EE
c3_at 0x27da, 5, mov edx, strict dword 0x6372c0 ; VA=006337F3
c3_at 0x27df, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006337F8
c3_at 0x27e1, 2, mov esi, dword [eax] ; VA=006337FA
c3_at 0x27e3, 3, call dword [byte esi + 0x30] ; VA=006337FC
c3_at 0x27e6, 5, mov ecx, strict dword 0x6465e8 ; VA=006337FF
c3_at 0x27eb, 5, mov edx, strict dword 0x637320 ; VA=00633804
c3_at 0x27f0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633809
c3_at 0x27f2, 2, mov esi, dword [eax] ; VA=0063380B
c3_at 0x27f4, 3, call dword [byte esi + 0x30] ; VA=0063380D
c3_at 0x27f7, 5, mov ecx, strict dword 0x646640 ; VA=00633810
c3_at 0x27fc, 5, mov edx, strict dword 0x63737c ; VA=00633815
c3_at 0x2801, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063381A
c3_at 0x2803, 2, mov esi, dword [eax] ; VA=0063381C
c3_at 0x2805, 3, call dword [byte esi + 0x30] ; VA=0063381E
c3_at 0x2808, 5, mov ecx, strict dword 0x646690 ; VA=00633821
c3_at 0x280d, 5, mov edx, strict dword 0x6373f0 ; VA=00633826
c3_at 0x2812, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063382B
c3_at 0x2814, 2, mov esi, dword [eax] ; VA=0063382D
c3_at 0x2816, 3, call dword [byte esi + 0x30] ; VA=0063382F
c3_at 0x2819, 5, mov ecx, strict dword 0x6466b8 ; VA=00633832
c3_at 0x281e, 5, mov edx, strict dword 0x637438 ; VA=00633837
c3_at 0x2823, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063383C
c3_at 0x2825, 2, mov esi, dword [eax] ; VA=0063383E
c3_at 0x2827, 3, call dword [byte esi + 0x30] ; VA=00633840
c3_at 0x282a, 5, mov ecx, strict dword 0x6466e0 ; VA=00633843
c3_at 0x282f, 5, mov edx, strict dword 0x637498 ; VA=00633848
c3_at 0x2834, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063384D
c3_at 0x2836, 2, mov esi, dword [eax] ; VA=0063384F
c3_at 0x2838, 3, call dword [byte esi + 0x30] ; VA=00633851
c3_at 0x283b, 5, mov ecx, strict dword 0x646708 ; VA=00633854
c3_at 0x2840, 5, mov edx, strict dword 0x6374dc ; VA=00633859
c3_at 0x2845, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063385E
c3_at 0x2847, 2, mov esi, dword [eax] ; VA=00633860
c3_at 0x2849, 3, call dword [byte esi + 0x30] ; VA=00633862
c3_at 0x284c, 5, mov ecx, strict dword 0x646730 ; VA=00633865
c3_at 0x2851, 5, mov edx, strict dword 0x637538 ; VA=0063386A
c3_at 0x2856, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063386F
c3_at 0x2858, 2, mov esi, dword [eax] ; VA=00633871
c3_at 0x285a, 3, call dword [byte esi + 0x30] ; VA=00633873
c3_at 0x285d, 5, mov ecx, strict dword 0x646780 ; VA=00633876
c3_at 0x2862, 5, mov edx, strict dword 0x637594 ; VA=0063387B
c3_at 0x2867, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633880
c3_at 0x2869, 2, mov esi, dword [eax] ; VA=00633882
c3_at 0x286b, 3, call dword [byte esi + 0x30] ; VA=00633884
c3_at 0x286e, 5, mov ecx, strict dword 0x6467ac ; VA=00633887
c3_at 0x2873, 5, mov edx, strict dword 0x6375e8 ; VA=0063388C
c3_at 0x2878, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633891
c3_at 0x287a, 2, mov esi, dword [eax] ; VA=00633893
c3_at 0x287c, 3, call dword [byte esi + 0x30] ; VA=00633895
c3_at 0x287f, 5, mov ecx, strict dword 0x646804 ; VA=00633898
c3_at 0x2884, 5, mov edx, strict dword 0x637618 ; VA=0063389D
c3_at 0x2889, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006338A2
c3_at 0x288b, 2, mov esi, dword [eax] ; VA=006338A4
c3_at 0x288d, 3, call dword [byte esi + 0x30] ; VA=006338A6
c3_at 0x2890, 5, mov ecx, strict dword 0x646828 ; VA=006338A9
c3_at 0x2895, 5, mov edx, strict dword 0x637660 ; VA=006338AE
c3_at 0x289a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006338B3
c3_at 0x289c, 2, mov esi, dword [eax] ; VA=006338B5
c3_at 0x289e, 3, call dword [byte esi + 0x30] ; VA=006338B7
c3_at 0x28a1, 5, mov ecx, strict dword 0x646884 ; VA=006338BA
c3_at 0x28a6, 5, mov edx, strict dword 0x6376ac ; VA=006338BF
c3_at 0x28ab, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006338C4
c3_at 0x28ad, 2, mov esi, dword [eax] ; VA=006338C6
c3_at 0x28af, 3, call dword [byte esi + 0x30] ; VA=006338C8
c3_at 0x28b2, 5, mov ecx, strict dword 0x646a2c ; VA=006338CB
c3_at 0x28b7, 5, mov edx, strict dword 0x637710 ; VA=006338D0
c3_at 0x28bc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006338D5
c3_at 0x28be, 2, mov esi, dword [eax] ; VA=006338D7
c3_at 0x28c0, 3, call dword [byte esi + 0x30] ; VA=006338D9
c3_at 0x28c3, 5, mov ecx, strict dword 0x646a5c ; VA=006338DC
c3_at 0x28c8, 5, mov edx, strict dword 0x637744 ; VA=006338E1
c3_at 0x28cd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006338E6
c3_at 0x28cf, 2, mov esi, dword [eax] ; VA=006338E8
c3_at 0x28d1, 3, call dword [byte esi + 0x30] ; VA=006338EA
c3_at 0x28d4, 5, mov ecx, strict dword 0x646a8c ; VA=006338ED
c3_at 0x28d9, 5, mov edx, strict dword 0x637778 ; VA=006338F2
c3_at 0x28de, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006338F7
c3_at 0x28e0, 2, mov esi, dword [eax] ; VA=006338F9
c3_at 0x28e2, 3, call dword [byte esi + 0x30] ; VA=006338FB
c3_at 0x28e5, 5, mov ecx, strict dword 0x646abc ; VA=006338FE
c3_at 0x28ea, 5, mov edx, strict dword 0x6377ac ; VA=00633903
c3_at 0x28ef, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633908
c3_at 0x28f1, 2, mov esi, dword [eax] ; VA=0063390A
c3_at 0x28f3, 3, call dword [byte esi + 0x30] ; VA=0063390C
c3_at 0x28f6, 5, mov ecx, strict dword 0x646aec ; VA=0063390F
c3_at 0x28fb, 5, mov edx, strict dword 0x6377f8 ; VA=00633914
c3_at 0x2900, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633919
c3_at 0x2902, 2, mov esi, dword [eax] ; VA=0063391B
c3_at 0x2904, 3, call dword [byte esi + 0x30] ; VA=0063391D
c3_at 0x2907, 5, mov ecx, strict dword 0x646b1c ; VA=00633920
c3_at 0x290c, 5, mov edx, strict dword 0x637844 ; VA=00633925
c3_at 0x2911, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063392A
c3_at 0x2913, 2, mov esi, dword [eax] ; VA=0063392C
c3_at 0x2915, 3, call dword [byte esi + 0x30] ; VA=0063392E
c3_at 0x2918, 5, mov ecx, strict dword 0x646b4c ; VA=00633931
c3_at 0x291d, 5, mov edx, strict dword 0x637894 ; VA=00633936
c3_at 0x2922, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063393B
c3_at 0x2924, 2, mov esi, dword [eax] ; VA=0063393D
c3_at 0x2926, 3, call dword [byte esi + 0x30] ; VA=0063393F
c3_at 0x2929, 5, mov ecx, strict dword 0x646c04 ; VA=00633942
c3_at 0x292e, 5, mov edx, strict dword 0x6378fc ; VA=00633947
c3_at 0x2933, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063394C
c3_at 0x2935, 2, mov esi, dword [eax] ; VA=0063394E
c3_at 0x2937, 3, call dword [byte esi + 0x30] ; VA=00633950
c3_at 0x293a, 5, mov ecx, strict dword 0x646cc4 ; VA=00633953
c3_at 0x293f, 5, mov edx, strict dword 0x637964 ; VA=00633958
c3_at 0x2944, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063395D
c3_at 0x2946, 2, mov esi, dword [eax] ; VA=0063395F
c3_at 0x2948, 3, call dword [byte esi + 0x30] ; VA=00633961
c3_at 0x294b, 5, mov ecx, strict dword 0x646d5c ; VA=00633964
c3_at 0x2950, 5, mov edx, strict dword 0x6379bc ; VA=00633969
c3_at 0x2955, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063396E
c3_at 0x2957, 2, mov esi, dword [eax] ; VA=00633970
c3_at 0x2959, 3, call dword [byte esi + 0x30] ; VA=00633972
c3_at 0x295c, 5, mov ecx, strict dword 0x646dd4 ; VA=00633975
c3_at 0x2961, 5, mov edx, strict dword 0x637a18 ; VA=0063397A
c3_at 0x2966, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063397F
c3_at 0x2968, 2, mov esi, dword [eax] ; VA=00633981
c3_at 0x296a, 3, call dword [byte esi + 0x30] ; VA=00633983
c3_at 0x296d, 5, mov ecx, strict dword 0x646e4c ; VA=00633986
c3_at 0x2972, 5, mov edx, strict dword 0x637a7c ; VA=0063398B
c3_at 0x2977, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633990
c3_at 0x2979, 2, mov esi, dword [eax] ; VA=00633992
c3_at 0x297b, 3, call dword [byte esi + 0x30] ; VA=00633994
c3_at 0x297e, 5, mov ecx, strict dword 0x646edc ; VA=00633997
c3_at 0x2983, 5, mov edx, strict dword 0x637ac4 ; VA=0063399C
c3_at 0x2988, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006339A1
c3_at 0x298a, 2, mov esi, dword [eax] ; VA=006339A3
c3_at 0x298c, 3, call dword [byte esi + 0x30] ; VA=006339A5
c3_at 0x298f, 5, mov ecx, strict dword 0x646f2c ; VA=006339A8
c3_at 0x2994, 5, mov edx, strict dword 0x637b28 ; VA=006339AD
c3_at 0x2999, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006339B2
c3_at 0x299b, 2, mov esi, dword [eax] ; VA=006339B4
c3_at 0x299d, 3, call dword [byte esi + 0x30] ; VA=006339B6
c3_at 0x29a0, 5, mov ecx, strict dword 0x646f54 ; VA=006339B9
c3_at 0x29a5, 5, mov edx, strict dword 0x637b64 ; VA=006339BE
c3_at 0x29aa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006339C3
c3_at 0x29ac, 2, mov esi, dword [eax] ; VA=006339C5
c3_at 0x29ae, 3, call dword [byte esi + 0x30] ; VA=006339C7
c3_at 0x29b1, 5, mov ecx, strict dword 0x646f74 ; VA=006339CA
c3_at 0x29b6, 5, mov edx, strict dword 0x637bb8 ; VA=006339CF
c3_at 0x29bb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006339D4
c3_at 0x29bd, 2, mov esi, dword [eax] ; VA=006339D6
c3_at 0x29bf, 3, call dword [byte esi + 0x30] ; VA=006339D8
c3_at 0x29c2, 5, mov ecx, strict dword 0x646f94 ; VA=006339DB
c3_at 0x29c7, 5, mov edx, strict dword 0x637c0c ; VA=006339E0
c3_at 0x29cc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006339E5
c3_at 0x29ce, 2, mov esi, dword [eax] ; VA=006339E7
c3_at 0x29d0, 3, call dword [byte esi + 0x30] ; VA=006339E9
c3_at 0x29d3, 5, mov ecx, strict dword 0x646fbc ; VA=006339EC
c3_at 0x29d8, 5, mov edx, strict dword 0x637c44 ; VA=006339F1
c3_at 0x29dd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006339F6
c3_at 0x29df, 2, mov esi, dword [eax] ; VA=006339F8
c3_at 0x29e1, 3, call dword [byte esi + 0x30] ; VA=006339FA
c3_at 0x29e4, 5, mov ecx, strict dword 0x646fe4 ; VA=006339FD
c3_at 0x29e9, 5, mov edx, strict dword 0x637c78 ; VA=00633A02
c3_at 0x29ee, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633A07
c3_at 0x29f0, 2, mov esi, dword [eax] ; VA=00633A09
c3_at 0x29f2, 3, call dword [byte esi + 0x30] ; VA=00633A0B
c3_at 0x29f5, 5, mov ecx, strict dword 0x647004 ; VA=00633A0E
c3_at 0x29fa, 5, mov edx, strict dword 0x637cc8 ; VA=00633A13
c3_at 0x29ff, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633A18
c3_at 0x2a01, 2, mov esi, dword [eax] ; VA=00633A1A
c3_at 0x2a03, 3, call dword [byte esi + 0x30] ; VA=00633A1C
c3_at 0x2a06, 5, mov ecx, strict dword 0x64702c ; VA=00633A1F
c3_at 0x2a0b, 5, mov edx, strict dword 0x637cfc ; VA=00633A24
c3_at 0x2a10, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633A29
c3_at 0x2a12, 2, mov esi, dword [eax] ; VA=00633A2B
c3_at 0x2a14, 3, call dword [byte esi + 0x30] ; VA=00633A2D
c3_at 0x2a17, 5, mov ecx, strict dword 0x64704c ; VA=00633A30
c3_at 0x2a1c, 5, mov edx, strict dword 0x637d4c ; VA=00633A35
c3_at 0x2a21, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633A3A
c3_at 0x2a23, 2, mov esi, dword [eax] ; VA=00633A3C
c3_at 0x2a25, 3, call dword [byte esi + 0x30] ; VA=00633A3E
c3_at 0x2a28, 5, mov ecx, strict dword 0x64707c ; VA=00633A41
c3_at 0x2a2d, 5, mov edx, strict dword 0x637d98 ; VA=00633A46
c3_at 0x2a32, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633A4B
c3_at 0x2a34, 2, mov esi, dword [eax] ; VA=00633A4D
c3_at 0x2a36, 3, call dword [byte esi + 0x30] ; VA=00633A4F
c3_at 0x2a39, 5, mov ecx, strict dword 0x6470a4 ; VA=00633A52
c3_at 0x2a3e, 5, mov edx, strict dword 0x637dfc ; VA=00633A57
c3_at 0x2a43, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633A5C
c3_at 0x2a45, 2, mov esi, dword [eax] ; VA=00633A5E
c3_at 0x2a47, 3, call dword [byte esi + 0x30] ; VA=00633A60
c3_at 0x2a4a, 5, mov ecx, strict dword 0x6470ec ; VA=00633A63
c3_at 0x2a4f, 5, mov edx, strict dword 0x637e70 ; VA=00633A68
c3_at 0x2a54, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633A6D
c3_at 0x2a56, 2, mov esi, dword [eax] ; VA=00633A6F
c3_at 0x2a58, 3, call dword [byte esi + 0x30] ; VA=00633A71
c3_at 0x2a5b, 5, mov ecx, strict dword 0x647130 ; VA=00633A74
c3_at 0x2a60, 5, mov edx, strict dword 0x637efc ; VA=00633A79
c3_at 0x2a65, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633A7E
c3_at 0x2a67, 2, mov esi, dword [eax] ; VA=00633A80
c3_at 0x2a69, 3, call dword [byte esi + 0x30] ; VA=00633A82
c3_at 0x2a6c, 5, mov ecx, strict dword 0x647158 ; VA=00633A85
c3_at 0x2a71, 5, mov edx, strict dword 0x637f30 ; VA=00633A8A
c3_at 0x2a76, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633A8F
c3_at 0x2a78, 2, mov esi, dword [eax] ; VA=00633A91
c3_at 0x2a7a, 3, call dword [byte esi + 0x30] ; VA=00633A93
c3_at 0x2a7d, 5, mov ecx, strict dword 0x647178 ; VA=00633A96
c3_at 0x2a82, 5, mov edx, strict dword 0x637f7c ; VA=00633A9B
c3_at 0x2a87, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633AA0
c3_at 0x2a89, 2, mov esi, dword [eax] ; VA=00633AA2
c3_at 0x2a8b, 3, call dword [byte esi + 0x30] ; VA=00633AA4
c3_at 0x2a8e, 5, mov ecx, strict dword 0x6471a0 ; VA=00633AA7
c3_at 0x2a93, 5, mov edx, strict dword 0x637fb0 ; VA=00633AAC
c3_at 0x2a98, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633AB1
c3_at 0x2a9a, 2, mov esi, dword [eax] ; VA=00633AB3
c3_at 0x2a9c, 3, call dword [byte esi + 0x30] ; VA=00633AB5
c3_at 0x2a9f, 5, mov ecx, strict dword 0x6471c0 ; VA=00633AB8
c3_at 0x2aa4, 5, mov edx, strict dword 0x637ffc ; VA=00633ABD
c3_at 0x2aa9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633AC2
c3_at 0x2aab, 2, mov esi, dword [eax] ; VA=00633AC4
c3_at 0x2aad, 3, call dword [byte esi + 0x30] ; VA=00633AC6
c3_at 0x2ab0, 5, mov ecx, strict dword 0x6471e8 ; VA=00633AC9
c3_at 0x2ab5, 5, mov edx, strict dword 0x638030 ; VA=00633ACE
c3_at 0x2aba, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633AD3
c3_at 0x2abc, 2, mov esi, dword [eax] ; VA=00633AD5
c3_at 0x2abe, 3, call dword [byte esi + 0x30] ; VA=00633AD7
c3_at 0x2ac1, 5, mov ecx, strict dword 0x647208 ; VA=00633ADA
c3_at 0x2ac6, 5, mov edx, strict dword 0x63807c ; VA=00633ADF
c3_at 0x2acb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633AE4
c3_at 0x2acd, 2, mov esi, dword [eax] ; VA=00633AE6
c3_at 0x2acf, 3, call dword [byte esi + 0x30] ; VA=00633AE8
c3_at 0x2ad2, 5, mov ecx, strict dword 0x647228 ; VA=00633AEB
c3_at 0x2ad7, 5, mov edx, strict dword 0x6380ac ; VA=00633AF0
c3_at 0x2adc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633AF5
c3_at 0x2ade, 2, mov esi, dword [eax] ; VA=00633AF7
c3_at 0x2ae0, 3, call dword [byte esi + 0x30] ; VA=00633AF9
c3_at 0x2ae3, 5, mov ecx, strict dword 0x647248 ; VA=00633AFC
c3_at 0x2ae8, 5, mov edx, strict dword 0x6380f4 ; VA=00633B01
c3_at 0x2aed, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633B06
c3_at 0x2aef, 2, mov esi, dword [eax] ; VA=00633B08
c3_at 0x2af1, 3, call dword [byte esi + 0x30] ; VA=00633B0A
c3_at 0x2af4, 5, mov ecx, strict dword 0x647278 ; VA=00633B0D
c3_at 0x2af9, 5, mov edx, strict dword 0x638150 ; VA=00633B12
c3_at 0x2afe, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633B17
c3_at 0x2b00, 2, mov esi, dword [eax] ; VA=00633B19
c3_at 0x2b02, 3, call dword [byte esi + 0x30] ; VA=00633B1B
c3_at 0x2b05, 5, mov ecx, strict dword 0x6472a0 ; VA=00633B1E
c3_at 0x2b0a, 5, mov edx, strict dword 0x6381c4 ; VA=00633B23
c3_at 0x2b0f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633B28
c3_at 0x2b11, 2, mov esi, dword [eax] ; VA=00633B2A
c3_at 0x2b13, 3, call dword [byte esi + 0x30] ; VA=00633B2C
c3_at 0x2b16, 5, mov ecx, strict dword 0x6472d0 ; VA=00633B2F
c3_at 0x2b1b, 5, mov edx, strict dword 0x638214 ; VA=00633B34
c3_at 0x2b20, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633B39
c3_at 0x2b22, 2, mov esi, dword [eax] ; VA=00633B3B
c3_at 0x2b24, 3, call dword [byte esi + 0x30] ; VA=00633B3D
c3_at 0x2b27, 5, mov ecx, strict dword 0x6472f8 ; VA=00633B40
c3_at 0x2b2c, 5, mov edx, strict dword 0x63827c ; VA=00633B45
c3_at 0x2b31, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633B4A
c3_at 0x2b33, 2, mov esi, dword [eax] ; VA=00633B4C
c3_at 0x2b35, 3, call dword [byte esi + 0x30] ; VA=00633B4E
c3_at 0x2b38, 5, mov ecx, strict dword 0x647320 ; VA=00633B51
c3_at 0x2b3d, 5, mov edx, strict dword 0x6382b4 ; VA=00633B56
c3_at 0x2b42, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633B5B
c3_at 0x2b44, 2, mov esi, dword [eax] ; VA=00633B5D
c3_at 0x2b46, 3, call dword [byte esi + 0x30] ; VA=00633B5F
c3_at 0x2b49, 5, mov ecx, strict dword 0x647340 ; VA=00633B62
c3_at 0x2b4e, 5, mov edx, strict dword 0x638304 ; VA=00633B67
c3_at 0x2b53, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633B6C
c3_at 0x2b55, 2, mov esi, dword [eax] ; VA=00633B6E
c3_at 0x2b57, 3, call dword [byte esi + 0x30] ; VA=00633B70
c3_at 0x2b5a, 5, mov ecx, strict dword 0x64739c ; VA=00633B73
c3_at 0x2b5f, 5, mov edx, strict dword 0x638370 ; VA=00633B78
c3_at 0x2b64, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633B7D
c3_at 0x2b66, 2, mov esi, dword [eax] ; VA=00633B7F
c3_at 0x2b68, 3, call dword [byte esi + 0x30] ; VA=00633B81
c3_at 0x2b6b, 5, mov ecx, strict dword 0x6473f4 ; VA=00633B84
c3_at 0x2b70, 5, mov edx, strict dword 0x6383f4 ; VA=00633B89
c3_at 0x2b75, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633B8E
c3_at 0x2b77, 2, mov esi, dword [eax] ; VA=00633B90
c3_at 0x2b79, 3, call dword [byte esi + 0x30] ; VA=00633B92
c3_at 0x2b7c, 5, mov ecx, strict dword 0x647424 ; VA=00633B95
c3_at 0x2b81, 5, mov edx, strict dword 0x63842c ; VA=00633B9A
c3_at 0x2b86, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633B9F
c3_at 0x2b88, 2, mov esi, dword [eax] ; VA=00633BA1
c3_at 0x2b8a, 3, call dword [byte esi + 0x30] ; VA=00633BA3
c3_at 0x2b8d, 5, mov ecx, strict dword 0x647454 ; VA=00633BA6
c3_at 0x2b92, 5, mov edx, strict dword 0x638478 ; VA=00633BAB
c3_at 0x2b97, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633BB0
c3_at 0x2b99, 2, mov esi, dword [eax] ; VA=00633BB2
c3_at 0x2b9b, 3, call dword [byte esi + 0x30] ; VA=00633BB4
c3_at 0x2b9e, 5, mov ecx, strict dword 0x64747c ; VA=00633BB7
c3_at 0x2ba3, 5, mov edx, strict dword 0x6384b8 ; VA=00633BBC
c3_at 0x2ba8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633BC1
c3_at 0x2baa, 2, mov esi, dword [eax] ; VA=00633BC3
c3_at 0x2bac, 3, call dword [byte esi + 0x30] ; VA=00633BC5
c3_at 0x2baf, 5, mov ecx, strict dword 0x64749c ; VA=00633BC8
c3_at 0x2bb4, 5, mov edx, strict dword 0x638510 ; VA=00633BCD
c3_at 0x2bb9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633BD2
c3_at 0x2bbb, 2, mov esi, dword [eax] ; VA=00633BD4
c3_at 0x2bbd, 3, call dword [byte esi + 0x30] ; VA=00633BD6
c3_at 0x2bc0, 5, mov ecx, strict dword 0x6474cc ; VA=00633BD9
c3_at 0x2bc5, 5, mov edx, strict dword 0x638544 ; VA=00633BDE
c3_at 0x2bca, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633BE3
c3_at 0x2bcc, 2, mov esi, dword [eax] ; VA=00633BE5
c3_at 0x2bce, 3, call dword [byte esi + 0x30] ; VA=00633BE7
c3_at 0x2bd1, 5, mov ecx, strict dword 0x6474fc ; VA=00633BEA
c3_at 0x2bd6, 5, mov edx, strict dword 0x638590 ; VA=00633BEF
c3_at 0x2bdb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633BF4
c3_at 0x2bdd, 2, mov esi, dword [eax] ; VA=00633BF6
c3_at 0x2bdf, 3, call dword [byte esi + 0x30] ; VA=00633BF8
c3_at 0x2be2, 5, mov ecx, strict dword 0x647524 ; VA=00633BFB
c3_at 0x2be7, 5, mov edx, strict dword 0x6385d0 ; VA=00633C00
c3_at 0x2bec, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633C05
c3_at 0x2bee, 2, mov esi, dword [eax] ; VA=00633C07
c3_at 0x2bf0, 3, call dword [byte esi + 0x30] ; VA=00633C09
c3_at 0x2bf3, 5, mov ecx, strict dword 0x647544 ; VA=00633C0C
c3_at 0x2bf8, 5, mov edx, strict dword 0x638628 ; VA=00633C11
c3_at 0x2bfd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633C16
c3_at 0x2bff, 2, mov esi, dword [eax] ; VA=00633C18
c3_at 0x2c01, 3, call dword [byte esi + 0x30] ; VA=00633C1A
c3_at 0x2c04, 5, mov ecx, strict dword 0x647574 ; VA=00633C1D
c3_at 0x2c09, 5, mov edx, strict dword 0x63865c ; VA=00633C22
c3_at 0x2c0e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633C27
c3_at 0x2c10, 2, mov esi, dword [eax] ; VA=00633C29
c3_at 0x2c12, 3, call dword [byte esi + 0x30] ; VA=00633C2B
c3_at 0x2c15, 5, mov ecx, strict dword 0x6475a4 ; VA=00633C2E
c3_at 0x2c1a, 5, mov edx, strict dword 0x6386a8 ; VA=00633C33
c3_at 0x2c1f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633C38
c3_at 0x2c21, 2, mov esi, dword [eax] ; VA=00633C3A
c3_at 0x2c23, 3, call dword [byte esi + 0x30] ; VA=00633C3C
c3_at 0x2c26, 5, mov ecx, strict dword 0x6475cc ; VA=00633C3F
c3_at 0x2c2b, 5, mov edx, strict dword 0x6386e8 ; VA=00633C44
c3_at 0x2c30, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633C49
c3_at 0x2c32, 2, mov esi, dword [eax] ; VA=00633C4B
c3_at 0x2c34, 3, call dword [byte esi + 0x30] ; VA=00633C4D
c3_at 0x2c37, 5, mov ecx, strict dword 0x6475ec ; VA=00633C50
c3_at 0x2c3c, 5, mov edx, strict dword 0x638740 ; VA=00633C55
c3_at 0x2c41, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633C5A
c3_at 0x2c43, 2, mov esi, dword [eax] ; VA=00633C5C
c3_at 0x2c45, 3, call dword [byte esi + 0x30] ; VA=00633C5E
c3_at 0x2c48, 5, mov ecx, strict dword 0x64761c ; VA=00633C61
c3_at 0x2c4d, 5, mov edx, strict dword 0x638774 ; VA=00633C66
c3_at 0x2c52, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633C6B
c3_at 0x2c54, 2, mov esi, dword [eax] ; VA=00633C6D
c3_at 0x2c56, 3, call dword [byte esi + 0x30] ; VA=00633C6F
c3_at 0x2c59, 5, mov ecx, strict dword 0x64764c ; VA=00633C72
c3_at 0x2c5e, 5, mov edx, strict dword 0x6387bc ; VA=00633C77
c3_at 0x2c63, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633C7C
c3_at 0x2c65, 2, mov esi, dword [eax] ; VA=00633C7E
c3_at 0x2c67, 3, call dword [byte esi + 0x30] ; VA=00633C80
c3_at 0x2c6a, 5, mov ecx, strict dword 0x64767c ; VA=00633C83
c3_at 0x2c6f, 5, mov edx, strict dword 0x6387f0 ; VA=00633C88
c3_at 0x2c74, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633C8D
c3_at 0x2c76, 2, mov esi, dword [eax] ; VA=00633C8F
c3_at 0x2c78, 3, call dword [byte esi + 0x30] ; VA=00633C91
c3_at 0x2c7b, 5, mov ecx, strict dword 0x6476ac ; VA=00633C94
c3_at 0x2c80, 5, mov edx, strict dword 0x638838 ; VA=00633C99
c3_at 0x2c85, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633C9E
c3_at 0x2c87, 2, mov esi, dword [eax] ; VA=00633CA0
c3_at 0x2c89, 3, call dword [byte esi + 0x30] ; VA=00633CA2
c3_at 0x2c8c, 5, mov ecx, strict dword 0x6476dc ; VA=00633CA5
c3_at 0x2c91, 5, mov edx, strict dword 0x63886c ; VA=00633CAA
c3_at 0x2c96, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633CAF
c3_at 0x2c98, 2, mov esi, dword [eax] ; VA=00633CB1
c3_at 0x2c9a, 3, call dword [byte esi + 0x30] ; VA=00633CB3
c3_at 0x2c9d, 5, mov ecx, strict dword 0x64770c ; VA=00633CB6
c3_at 0x2ca2, 5, mov edx, strict dword 0x6388b4 ; VA=00633CBB
c3_at 0x2ca7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633CC0
c3_at 0x2ca9, 2, mov esi, dword [eax] ; VA=00633CC2
c3_at 0x2cab, 3, call dword [byte esi + 0x30] ; VA=00633CC4
c3_at 0x2cae, 5, mov ecx, strict dword 0x64773c ; VA=00633CC7
c3_at 0x2cb3, 5, mov edx, strict dword 0x6388fc ; VA=00633CCC
c3_at 0x2cb8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633CD1
c3_at 0x2cba, 2, mov esi, dword [eax] ; VA=00633CD3
c3_at 0x2cbc, 3, call dword [byte esi + 0x30] ; VA=00633CD5
c3_at 0x2cbf, 5, mov ecx, strict dword 0x647768 ; VA=00633CD8
c3_at 0x2cc4, 5, mov edx, strict dword 0x63895c ; VA=00633CDD
c3_at 0x2cc9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633CE2
c3_at 0x2ccb, 2, mov esi, dword [eax] ; VA=00633CE4
c3_at 0x2ccd, 3, call dword [byte esi + 0x30] ; VA=00633CE6
c3_at 0x2cd0, 5, mov ecx, strict dword 0x647790 ; VA=00633CE9
c3_at 0x2cd5, 5, mov edx, strict dword 0x6389a4 ; VA=00633CEE
c3_at 0x2cda, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633CF3
c3_at 0x2cdc, 2, mov esi, dword [eax] ; VA=00633CF5
c3_at 0x2cde, 3, call dword [byte esi + 0x30] ; VA=00633CF7
c3_at 0x2ce1, 5, mov ecx, strict dword 0x6477b8 ; VA=00633CFA
c3_at 0x2ce6, 5, mov edx, strict dword 0x638a04 ; VA=00633CFF
c3_at 0x2ceb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633D04
c3_at 0x2ced, 2, mov esi, dword [eax] ; VA=00633D06
c3_at 0x2cef, 3, call dword [byte esi + 0x30] ; VA=00633D08
c3_at 0x2cf2, 5, mov ecx, strict dword 0x6477dc ; VA=00633D0B
c3_at 0x2cf7, 5, mov edx, strict dword 0x638a74 ; VA=00633D10
c3_at 0x2cfc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633D15
c3_at 0x2cfe, 2, mov esi, dword [eax] ; VA=00633D17
c3_at 0x2d00, 3, call dword [byte esi + 0x30] ; VA=00633D19
c3_at 0x2d03, 5, mov ecx, strict dword 0x64780c ; VA=00633D1C
c3_at 0x2d08, 5, mov edx, strict dword 0x638ac0 ; VA=00633D21
c3_at 0x2d0d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633D26
c3_at 0x2d0f, 2, mov esi, dword [eax] ; VA=00633D28
c3_at 0x2d11, 3, call dword [byte esi + 0x30] ; VA=00633D2A
c3_at 0x2d14, 5, mov ecx, strict dword 0x647838 ; VA=00633D2D
c3_at 0x2d19, 5, mov edx, strict dword 0x638b18 ; VA=00633D32
c3_at 0x2d1e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633D37
c3_at 0x2d20, 2, mov esi, dword [eax] ; VA=00633D39
c3_at 0x2d22, 3, call dword [byte esi + 0x30] ; VA=00633D3B
c3_at 0x2d25, 5, mov ecx, strict dword 0x64786c ; VA=00633D3E
c3_at 0x2d2a, 5, mov edx, strict dword 0x638b58 ; VA=00633D43
c3_at 0x2d2f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633D48
c3_at 0x2d31, 2, mov esi, dword [eax] ; VA=00633D4A
c3_at 0x2d33, 3, call dword [byte esi + 0x30] ; VA=00633D4C
c3_at 0x2d36, 5, mov ecx, strict dword 0x64789c ; VA=00633D4F
c3_at 0x2d3b, 5, mov edx, strict dword 0x638bac ; VA=00633D54
c3_at 0x2d40, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633D59
c3_at 0x2d42, 2, mov esi, dword [eax] ; VA=00633D5B
c3_at 0x2d44, 3, call dword [byte esi + 0x30] ; VA=00633D5D
c3_at 0x2d47, 5, mov ecx, strict dword 0x6478cc ; VA=00633D60
c3_at 0x2d4c, 5, mov edx, strict dword 0x638bf4 ; VA=00633D65
c3_at 0x2d51, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633D6A
c3_at 0x2d53, 2, mov esi, dword [eax] ; VA=00633D6C
c3_at 0x2d55, 3, call dword [byte esi + 0x30] ; VA=00633D6E
c3_at 0x2d58, 5, mov ecx, strict dword 0x6478f4 ; VA=00633D71
c3_at 0x2d5d, 5, mov edx, strict dword 0x638c54 ; VA=00633D76
c3_at 0x2d62, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633D7B
c3_at 0x2d64, 2, mov esi, dword [eax] ; VA=00633D7D
c3_at 0x2d66, 3, call dword [byte esi + 0x30] ; VA=00633D7F
c3_at 0x2d69, 5, mov ecx, strict dword 0x64791c ; VA=00633D82
c3_at 0x2d6e, 5, mov edx, strict dword 0x638c9c ; VA=00633D87
c3_at 0x2d73, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633D8C
c3_at 0x2d75, 2, mov esi, dword [eax] ; VA=00633D8E
c3_at 0x2d77, 3, call dword [byte esi + 0x30] ; VA=00633D90
c3_at 0x2d7a, 5, mov ecx, strict dword 0x647944 ; VA=00633D93
c3_at 0x2d7f, 5, mov edx, strict dword 0x638cfc ; VA=00633D98
c3_at 0x2d84, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633D9D
c3_at 0x2d86, 2, mov esi, dword [eax] ; VA=00633D9F
c3_at 0x2d88, 3, call dword [byte esi + 0x30] ; VA=00633DA1
c3_at 0x2d8b, 5, mov ecx, strict dword 0x647970 ; VA=00633DA4
c3_at 0x2d90, 5, mov edx, strict dword 0x638d54 ; VA=00633DA9
c3_at 0x2d95, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633DAE
c3_at 0x2d97, 2, mov esi, dword [eax] ; VA=00633DB0
c3_at 0x2d99, 3, call dword [byte esi + 0x30] ; VA=00633DB2
c3_at 0x2d9c, 5, mov ecx, strict dword 0x647994 ; VA=00633DB5
c3_at 0x2da1, 5, mov edx, strict dword 0x638dc4 ; VA=00633DBA
c3_at 0x2da6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633DBF
c3_at 0x2da8, 2, mov esi, dword [eax] ; VA=00633DC1
c3_at 0x2daa, 3, call dword [byte esi + 0x30] ; VA=00633DC3
c3_at 0x2dad, 5, mov ecx, strict dword 0x6479c8 ; VA=00633DC6
c3_at 0x2db2, 5, mov edx, strict dword 0x638e04 ; VA=00633DCB
c3_at 0x2db7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633DD0
c3_at 0x2db9, 2, mov esi, dword [eax] ; VA=00633DD2
c3_at 0x2dbb, 3, call dword [byte esi + 0x30] ; VA=00633DD4
c3_at 0x2dbe, 5, mov ecx, strict dword 0x6479f8 ; VA=00633DD7
c3_at 0x2dc3, 5, mov edx, strict dword 0x638e58 ; VA=00633DDC
c3_at 0x2dc8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633DE1
c3_at 0x2dca, 2, mov esi, dword [eax] ; VA=00633DE3
c3_at 0x2dcc, 3, call dword [byte esi + 0x30] ; VA=00633DE5
c3_at 0x2dcf, 5, mov ecx, strict dword 0x647a24 ; VA=00633DE8
c3_at 0x2dd4, 5, mov edx, strict dword 0x638ea0 ; VA=00633DED
c3_at 0x2dd9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633DF2
c3_at 0x2ddb, 2, mov esi, dword [eax] ; VA=00633DF4
c3_at 0x2ddd, 3, call dword [byte esi + 0x30] ; VA=00633DF6
c3_at 0x2de0, 5, mov ecx, strict dword 0x647a48 ; VA=00633DF9
c3_at 0x2de5, 5, mov edx, strict dword 0x638f00 ; VA=00633DFE
c3_at 0x2dea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633E03
c3_at 0x2dec, 2, mov esi, dword [eax] ; VA=00633E05
c3_at 0x2dee, 3, call dword [byte esi + 0x30] ; VA=00633E07
c3_at 0x2df1, 5, mov ecx, strict dword 0x647a70 ; VA=00633E0A
c3_at 0x2df6, 5, mov edx, strict dword 0x638f60 ; VA=00633E0F
c3_at 0x2dfb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633E14
c3_at 0x2dfd, 2, mov esi, dword [eax] ; VA=00633E16
c3_at 0x2dff, 3, call dword [byte esi + 0x30] ; VA=00633E18
c3_at 0x2e02, 5, mov ecx, strict dword 0x647a98 ; VA=00633E1B
c3_at 0x2e07, 5, mov edx, strict dword 0x638fbc ; VA=00633E20
c3_at 0x2e0c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633E25
c3_at 0x2e0e, 2, mov esi, dword [eax] ; VA=00633E27
c3_at 0x2e10, 3, call dword [byte esi + 0x30] ; VA=00633E29
c3_at 0x2e13, 5, mov ecx, strict dword 0x647ac0 ; VA=00633E2C
c3_at 0x2e18, 5, mov edx, strict dword 0x639018 ; VA=00633E31
c3_at 0x2e1d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633E36
c3_at 0x2e1f, 2, mov esi, dword [eax] ; VA=00633E38
c3_at 0x2e21, 3, call dword [byte esi + 0x30] ; VA=00633E3A
c3_at 0x2e24, 5, mov ecx, strict dword 0x647ae8 ; VA=00633E3D
c3_at 0x2e29, 5, mov edx, strict dword 0x639074 ; VA=00633E42
c3_at 0x2e2e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633E47
c3_at 0x2e30, 2, mov esi, dword [eax] ; VA=00633E49
c3_at 0x2e32, 3, call dword [byte esi + 0x30] ; VA=00633E4B
c3_at 0x2e35, 5, mov ecx, strict dword 0x647b10 ; VA=00633E4E
c3_at 0x2e3a, 5, mov edx, strict dword 0x6390d0 ; VA=00633E53
c3_at 0x2e3f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633E58
c3_at 0x2e41, 2, mov esi, dword [eax] ; VA=00633E5A
c3_at 0x2e43, 3, call dword [byte esi + 0x30] ; VA=00633E5C
c3_at 0x2e46, 5, mov ecx, strict dword 0x647b38 ; VA=00633E5F
c3_at 0x2e4b, 5, mov edx, strict dword 0x639130 ; VA=00633E64
c3_at 0x2e50, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633E69
c3_at 0x2e52, 2, mov esi, dword [eax] ; VA=00633E6B
c3_at 0x2e54, 3, call dword [byte esi + 0x30] ; VA=00633E6D
c3_at 0x2e57, 5, mov ecx, strict dword 0x647b68 ; VA=00633E70
c3_at 0x2e5c, 5, mov edx, strict dword 0x63918c ; VA=00633E75
c3_at 0x2e61, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633E7A
c3_at 0x2e63, 2, mov esi, dword [eax] ; VA=00633E7C
c3_at 0x2e65, 3, call dword [byte esi + 0x30] ; VA=00633E7E
c3_at 0x2e68, 5, mov ecx, strict dword 0x647c80 ; VA=00633E81
c3_at 0x2e6d, 5, mov edx, strict dword 0x6391ec ; VA=00633E86
c3_at 0x2e72, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633E8B
c3_at 0x2e74, 2, mov esi, dword [eax] ; VA=00633E8D
c3_at 0x2e76, 3, call dword [byte esi + 0x30] ; VA=00633E8F
c3_at 0x2e79, 5, mov ecx, strict dword 0x647cb0 ; VA=00633E92
c3_at 0x2e7e, 5, mov edx, strict dword 0x639224 ; VA=00633E97
c3_at 0x2e83, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633E9C
c3_at 0x2e85, 2, mov esi, dword [eax] ; VA=00633E9E
c3_at 0x2e87, 3, call dword [byte esi + 0x30] ; VA=00633EA0
c3_at 0x2e8a, 5, mov ecx, strict dword 0x647ce0 ; VA=00633EA3
c3_at 0x2e8f, 5, mov edx, strict dword 0x63925c ; VA=00633EA8
c3_at 0x2e94, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633EAD
c3_at 0x2e96, 2, mov esi, dword [eax] ; VA=00633EAF
c3_at 0x2e98, 3, call dword [byte esi + 0x30] ; VA=00633EB1
c3_at 0x2e9b, 5, mov ecx, strict dword 0x647d10 ; VA=00633EB4
c3_at 0x2ea0, 5, mov edx, strict dword 0x639294 ; VA=00633EB9
c3_at 0x2ea5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633EBE
c3_at 0x2ea7, 2, mov esi, dword [eax] ; VA=00633EC0
c3_at 0x2ea9, 3, call dword [byte esi + 0x30] ; VA=00633EC2
c3_at 0x2eac, 5, mov ecx, strict dword 0x647d40 ; VA=00633EC5
c3_at 0x2eb1, 5, mov edx, strict dword 0x6392e0 ; VA=00633ECA
c3_at 0x2eb6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633ECF
c3_at 0x2eb8, 2, mov esi, dword [eax] ; VA=00633ED1
c3_at 0x2eba, 3, call dword [byte esi + 0x30] ; VA=00633ED3
c3_at 0x2ebd, 5, mov ecx, strict dword 0x647d70 ; VA=00633ED6
c3_at 0x2ec2, 5, mov edx, strict dword 0x63932c ; VA=00633EDB
c3_at 0x2ec7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633EE0
c3_at 0x2ec9, 2, mov esi, dword [eax] ; VA=00633EE2
c3_at 0x2ecb, 3, call dword [byte esi + 0x30] ; VA=00633EE4
c3_at 0x2ece, 5, mov ecx, strict dword 0x647da0 ; VA=00633EE7
c3_at 0x2ed3, 5, mov edx, strict dword 0x639378 ; VA=00633EEC
c3_at 0x2ed8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633EF1
c3_at 0x2eda, 2, mov esi, dword [eax] ; VA=00633EF3
c3_at 0x2edc, 3, call dword [byte esi + 0x30] ; VA=00633EF5
c3_at 0x2edf, 5, mov ecx, strict dword 0x647df0 ; VA=00633EF8
c3_at 0x2ee4, 5, mov edx, strict dword 0x6393c4 ; VA=00633EFD
c3_at 0x2ee9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633F02
c3_at 0x2eeb, 2, mov esi, dword [eax] ; VA=00633F04
c3_at 0x2eed, 3, call dword [byte esi + 0x30] ; VA=00633F06
c3_at 0x2ef0, 5, mov ecx, strict dword 0x647e40 ; VA=00633F09
c3_at 0x2ef5, 5, mov edx, strict dword 0x639428 ; VA=00633F0E
c3_at 0x2efa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633F13
c3_at 0x2efc, 2, mov esi, dword [eax] ; VA=00633F15
c3_at 0x2efe, 3, call dword [byte esi + 0x30] ; VA=00633F17
c3_at 0x2f01, 5, mov ecx, strict dword 0x647e70 ; VA=00633F1A
c3_at 0x2f06, 5, mov edx, strict dword 0x639480 ; VA=00633F1F
c3_at 0x2f0b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633F24
c3_at 0x2f0d, 2, mov esi, dword [eax] ; VA=00633F26
c3_at 0x2f0f, 3, call dword [byte esi + 0x30] ; VA=00633F28
c3_at 0x2f12, 5, mov ecx, strict dword 0x647ea0 ; VA=00633F2B
c3_at 0x2f17, 5, mov edx, strict dword 0x6394d8 ; VA=00633F30
c3_at 0x2f1c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633F35
c3_at 0x2f1e, 2, mov esi, dword [eax] ; VA=00633F37
c3_at 0x2f20, 3, call dword [byte esi + 0x30] ; VA=00633F39
c3_at 0x2f23, 5, mov ecx, strict dword 0x647ed0 ; VA=00633F3C
c3_at 0x2f28, 5, mov edx, strict dword 0x639530 ; VA=00633F41
c3_at 0x2f2d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633F46
c3_at 0x2f2f, 2, mov esi, dword [eax] ; VA=00633F48
c3_at 0x2f31, 3, call dword [byte esi + 0x30] ; VA=00633F4A
c3_at 0x2f34, 5, mov ecx, strict dword 0x647f00 ; VA=00633F4D
c3_at 0x2f39, 5, mov edx, strict dword 0x639570 ; VA=00633F52
c3_at 0x2f3e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633F57
c3_at 0x2f40, 2, mov esi, dword [eax] ; VA=00633F59
c3_at 0x2f42, 3, call dword [byte esi + 0x30] ; VA=00633F5B
c3_at 0x2f45, 5, mov ecx, strict dword 0x647f30 ; VA=00633F5E
c3_at 0x2f4a, 5, mov edx, strict dword 0x6395b0 ; VA=00633F63
c3_at 0x2f4f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633F68
c3_at 0x2f51, 2, mov esi, dword [eax] ; VA=00633F6A
c3_at 0x2f53, 3, call dword [byte esi + 0x30] ; VA=00633F6C
c3_at 0x2f56, 5, mov ecx, strict dword 0x647f60 ; VA=00633F6F
c3_at 0x2f5b, 5, mov edx, strict dword 0x6395f0 ; VA=00633F74
c3_at 0x2f60, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633F79
c3_at 0x2f62, 2, mov esi, dword [eax] ; VA=00633F7B
c3_at 0x2f64, 3, call dword [byte esi + 0x30] ; VA=00633F7D
c3_at 0x2f67, 5, mov ecx, strict dword 0x647fa0 ; VA=00633F80
c3_at 0x2f6c, 5, mov edx, strict dword 0x639644 ; VA=00633F85
c3_at 0x2f71, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633F8A
c3_at 0x2f73, 2, mov esi, dword [eax] ; VA=00633F8C
c3_at 0x2f75, 3, call dword [byte esi + 0x30] ; VA=00633F8E
c3_at 0x2f78, 5, mov ecx, strict dword 0x647fdc ; VA=00633F91
c3_at 0x2f7d, 5, mov edx, strict dword 0x6396b0 ; VA=00633F96
c3_at 0x2f82, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633F9B
c3_at 0x2f84, 2, mov esi, dword [eax] ; VA=00633F9D
c3_at 0x2f86, 3, call dword [byte esi + 0x30] ; VA=00633F9F
c3_at 0x2f89, 5, mov ecx, strict dword 0x648000 ; VA=00633FA2
c3_at 0x2f8e, 5, mov edx, strict dword 0x6396f4 ; VA=00633FA7
c3_at 0x2f93, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633FAC
c3_at 0x2f95, 2, mov esi, dword [eax] ; VA=00633FAE
c3_at 0x2f97, 3, call dword [byte esi + 0x30] ; VA=00633FB0
c3_at 0x2f9a, 5, mov ecx, strict dword 0x648024 ; VA=00633FB3
c3_at 0x2f9f, 5, mov edx, strict dword 0x63974c ; VA=00633FB8
c3_at 0x2fa4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633FBD
c3_at 0x2fa6, 2, mov esi, dword [eax] ; VA=00633FBF
c3_at 0x2fa8, 3, call dword [byte esi + 0x30] ; VA=00633FC1
c3_at 0x2fab, 5, mov ecx, strict dword 0x64804c ; VA=00633FC4
c3_at 0x2fb0, 5, mov edx, strict dword 0x639798 ; VA=00633FC9
c3_at 0x2fb5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633FCE
c3_at 0x2fb7, 2, mov esi, dword [eax] ; VA=00633FD0
c3_at 0x2fb9, 3, call dword [byte esi + 0x30] ; VA=00633FD2
c3_at 0x2fbc, 5, mov ecx, strict dword 0x64806c ; VA=00633FD5
c3_at 0x2fc1, 5, mov edx, strict dword 0x6397fc ; VA=00633FDA
c3_at 0x2fc6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633FDF
c3_at 0x2fc8, 2, mov esi, dword [eax] ; VA=00633FE1
c3_at 0x2fca, 3, call dword [byte esi + 0x30] ; VA=00633FE3
c3_at 0x2fcd, 5, mov ecx, strict dword 0x6480a0 ; VA=00633FE6
c3_at 0x2fd2, 5, mov edx, strict dword 0x639834 ; VA=00633FEB
c3_at 0x2fd7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00633FF0
c3_at 0x2fd9, 2, mov esi, dword [eax] ; VA=00633FF2
c3_at 0x2fdb, 3, call dword [byte esi + 0x30] ; VA=00633FF4
c3_at 0x2fde, 5, mov ecx, strict dword 0x6480d4 ; VA=00633FF7
c3_at 0x2fe3, 5, mov edx, strict dword 0x639880 ; VA=00633FFC
c3_at 0x2fe8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634001
c3_at 0x2fea, 2, mov esi, dword [eax] ; VA=00634003
c3_at 0x2fec, 3, call dword [byte esi + 0x30] ; VA=00634005
c3_at 0x2fef, 5, mov ecx, strict dword 0x648134 ; VA=00634008
c3_at 0x2ff4, 5, mov edx, strict dword 0x6398c8 ; VA=0063400D
c3_at 0x2ff9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634012
c3_at 0x2ffb, 2, mov esi, dword [eax] ; VA=00634014
c3_at 0x2ffd, 3, call dword [byte esi + 0x30] ; VA=00634016
c3_at 0x3000, 5, mov ecx, strict dword 0x64826c ; VA=00634019
c3_at 0x3005, 5, mov edx, strict dword 0x639928 ; VA=0063401E
c3_at 0x300a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634023
c3_at 0x300c, 2, mov esi, dword [eax] ; VA=00634025
c3_at 0x300e, 3, call dword [byte esi + 0x30] ; VA=00634027
c3_at 0x3011, 5, mov ecx, strict dword 0x648194 ; VA=0063402A
c3_at 0x3016, 5, mov edx, strict dword 0x63998c ; VA=0063402F
c3_at 0x301b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634034
c3_at 0x301d, 2, mov esi, dword [eax] ; VA=00634036
c3_at 0x301f, 3, call dword [byte esi + 0x30] ; VA=00634038
c3_at 0x3022, 5, mov ecx, strict dword 0x6483b0 ; VA=0063403B
c3_at 0x3027, 5, mov edx, strict dword 0x6399f0 ; VA=00634040
c3_at 0x302c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634045
c3_at 0x302e, 2, mov esi, dword [eax] ; VA=00634047
c3_at 0x3030, 3, call dword [byte esi + 0x30] ; VA=00634049
c3_at 0x3033, 5, mov ecx, strict dword 0x64840c ; VA=0063404C
c3_at 0x3038, 5, mov edx, strict dword 0x639a54 ; VA=00634051
c3_at 0x303d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634056
c3_at 0x303f, 2, mov esi, dword [eax] ; VA=00634058
c3_at 0x3041, 3, call dword [byte esi + 0x30] ; VA=0063405A
c3_at 0x3044, 5, mov ecx, strict dword 0x648440 ; VA=0063405D
c3_at 0x3049, 5, mov edx, strict dword 0x639a88 ; VA=00634062
c3_at 0x304e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634067
c3_at 0x3050, 2, mov esi, dword [eax] ; VA=00634069
c3_at 0x3052, 3, call dword [byte esi + 0x30] ; VA=0063406B
c3_at 0x3055, 5, mov ecx, strict dword 0x648474 ; VA=0063406E
c3_at 0x305a, 5, mov edx, strict dword 0x639ad8 ; VA=00634073
c3_at 0x305f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634078
c3_at 0x3061, 2, mov esi, dword [eax] ; VA=0063407A
c3_at 0x3063, 3, call dword [byte esi + 0x30] ; VA=0063407C
c3_at 0x3066, 5, mov ecx, strict dword 0x6484a8 ; VA=0063407F
c3_at 0x306b, 5, mov edx, strict dword 0x639b24 ; VA=00634084
c3_at 0x3070, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634089
c3_at 0x3072, 2, mov esi, dword [eax] ; VA=0063408B
c3_at 0x3074, 3, call dword [byte esi + 0x30] ; VA=0063408D
c3_at 0x3077, 5, mov ecx, strict dword 0x6484dc ; VA=00634090
c3_at 0x307c, 5, mov edx, strict dword 0x639b74 ; VA=00634095
c3_at 0x3081, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063409A
c3_at 0x3083, 2, mov esi, dword [eax] ; VA=0063409C
c3_at 0x3085, 3, call dword [byte esi + 0x30] ; VA=0063409E
c3_at 0x3088, 5, mov ecx, strict dword 0x6484fc ; VA=006340A1
c3_at 0x308d, 5, mov edx, strict dword 0x639bd0 ; VA=006340A6
c3_at 0x3092, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006340AB
c3_at 0x3094, 2, mov esi, dword [eax] ; VA=006340AD
c3_at 0x3096, 3, call dword [byte esi + 0x30] ; VA=006340AF
c3_at 0x3099, 5, mov ecx, strict dword 0x648520 ; VA=006340B2
c3_at 0x309e, 5, mov edx, strict dword 0x639c04 ; VA=006340B7
c3_at 0x30a3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006340BC
c3_at 0x30a5, 2, mov esi, dword [eax] ; VA=006340BE
c3_at 0x30a7, 3, call dword [byte esi + 0x30] ; VA=006340C0
c3_at 0x30aa, 5, mov ecx, strict dword 0x64857c ; VA=006340C3
c3_at 0x30af, 5, mov edx, strict dword 0x639c68 ; VA=006340C8
c3_at 0x30b4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006340CD
c3_at 0x30b6, 2, mov esi, dword [eax] ; VA=006340CF
c3_at 0x30b8, 3, call dword [byte esi + 0x30] ; VA=006340D1
c3_at 0x30bb, 5, mov ecx, strict dword 0x648600 ; VA=006340D4
c3_at 0x30c0, 5, mov edx, strict dword 0x639cdc ; VA=006340D9
c3_at 0x30c5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006340DE
c3_at 0x30c7, 2, mov esi, dword [eax] ; VA=006340E0
c3_at 0x30c9, 3, call dword [byte esi + 0x30] ; VA=006340E2
c3_at 0x30cc, 5, mov ecx, strict dword 0x648628 ; VA=006340E5
c3_at 0x30d1, 5, mov edx, strict dword 0x639d28 ; VA=006340EA
c3_at 0x30d6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006340EF
c3_at 0x30d8, 2, mov esi, dword [eax] ; VA=006340F1
c3_at 0x30da, 3, call dword [byte esi + 0x30] ; VA=006340F3
c3_at 0x30dd, 5, mov ecx, strict dword 0x648648 ; VA=006340F6
c3_at 0x30e2, 5, mov edx, strict dword 0x639d8c ; VA=006340FB
c3_at 0x30e7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634100
c3_at 0x30e9, 2, mov esi, dword [eax] ; VA=00634102
c3_at 0x30eb, 3, call dword [byte esi + 0x30] ; VA=00634104
c3_at 0x30ee, 5, mov ecx, strict dword 0x648688 ; VA=00634107
c3_at 0x30f3, 5, mov edx, strict dword 0x639ddc ; VA=0063410C
c3_at 0x30f8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634111
c3_at 0x30fa, 2, mov esi, dword [eax] ; VA=00634113
c3_at 0x30fc, 3, call dword [byte esi + 0x30] ; VA=00634115
c3_at 0x30ff, 5, mov ecx, strict dword 0x6486c4 ; VA=00634118
c3_at 0x3104, 5, mov edx, strict dword 0x639e48 ; VA=0063411D
c3_at 0x3109, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634122
c3_at 0x310b, 2, mov esi, dword [eax] ; VA=00634124
c3_at 0x310d, 3, call dword [byte esi + 0x30] ; VA=00634126
c3_at 0x3110, 5, mov ecx, strict dword 0x6486f8 ; VA=00634129
c3_at 0x3115, 5, mov edx, strict dword 0x639e84 ; VA=0063412E
c3_at 0x311a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634133
c3_at 0x311c, 2, mov esi, dword [eax] ; VA=00634135
c3_at 0x311e, 3, call dword [byte esi + 0x30] ; VA=00634137
c3_at 0x3121, 5, mov ecx, strict dword 0x64872c ; VA=0063413A
c3_at 0x3126, 5, mov edx, strict dword 0x639ed8 ; VA=0063413F
c3_at 0x312b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634144
c3_at 0x312d, 2, mov esi, dword [eax] ; VA=00634146
c3_at 0x312f, 3, call dword [byte esi + 0x30] ; VA=00634148
c3_at 0x3132, 5, mov ecx, strict dword 0x648758 ; VA=0063414B
c3_at 0x3137, 5, mov edx, strict dword 0x639f24 ; VA=00634150
c3_at 0x313c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634155
c3_at 0x313e, 2, mov esi, dword [eax] ; VA=00634157
c3_at 0x3140, 3, call dword [byte esi + 0x30] ; VA=00634159
c3_at 0x3143, 5, mov ecx, strict dword 0x64877c ; VA=0063415C
c3_at 0x3148, 5, mov edx, strict dword 0x639f88 ; VA=00634161
c3_at 0x314d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634166
c3_at 0x314f, 2, mov esi, dword [eax] ; VA=00634168
c3_at 0x3151, 3, call dword [byte esi + 0x30] ; VA=0063416A
c3_at 0x3154, 5, mov ecx, strict dword 0x6487b0 ; VA=0063416D
c3_at 0x3159, 5, mov edx, strict dword 0x639fc0 ; VA=00634172
c3_at 0x315e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634177
c3_at 0x3160, 2, mov esi, dword [eax] ; VA=00634179
c3_at 0x3162, 3, call dword [byte esi + 0x30] ; VA=0063417B
c3_at 0x3165, 5, mov ecx, strict dword 0x6487e4 ; VA=0063417E
c3_at 0x316a, 5, mov edx, strict dword 0x63a010 ; VA=00634183
c3_at 0x316f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634188
c3_at 0x3171, 2, mov esi, dword [eax] ; VA=0063418A
c3_at 0x3173, 3, call dword [byte esi + 0x30] ; VA=0063418C
c3_at 0x3176, 5, mov ecx, strict dword 0x648810 ; VA=0063418F
c3_at 0x317b, 5, mov edx, strict dword 0x63a054 ; VA=00634194
c3_at 0x3180, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634199
c3_at 0x3182, 2, mov esi, dword [eax] ; VA=0063419B
c3_at 0x3184, 3, call dword [byte esi + 0x30] ; VA=0063419D
c3_at 0x3187, 5, mov ecx, strict dword 0x648834 ; VA=006341A0
c3_at 0x318c, 5, mov edx, strict dword 0x63a0b0 ; VA=006341A5
c3_at 0x3191, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006341AA
c3_at 0x3193, 2, mov esi, dword [eax] ; VA=006341AC
c3_at 0x3195, 3, call dword [byte esi + 0x30] ; VA=006341AE
c3_at 0x3198, 5, mov ecx, strict dword 0x6489a8 ; VA=006341B1
c3_at 0x319d, 5, mov edx, strict dword 0x63a130 ; VA=006341B6
c3_at 0x31a2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006341BB
c3_at 0x31a4, 2, mov esi, dword [eax] ; VA=006341BD
c3_at 0x31a6, 3, call dword [byte esi + 0x30] ; VA=006341BF
c3_at 0x31a9, 5, mov ecx, strict dword 0x648b6c ; VA=006341C2
c3_at 0x31ae, 5, mov edx, strict dword 0x63a180 ; VA=006341C7
c3_at 0x31b3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006341CC
c3_at 0x31b5, 2, mov esi, dword [eax] ; VA=006341CE
c3_at 0x31b7, 3, call dword [byte esi + 0x30] ; VA=006341D0
c3_at 0x31ba, 5, mov ecx, strict dword 0x648b9c ; VA=006341D3
c3_at 0x31bf, 5, mov edx, strict dword 0x63a1b4 ; VA=006341D8
c3_at 0x31c4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006341DD
c3_at 0x31c6, 2, mov esi, dword [eax] ; VA=006341DF
c3_at 0x31c8, 3, call dword [byte esi + 0x30] ; VA=006341E1
c3_at 0x31cb, 5, mov ecx, strict dword 0x648bc4 ; VA=006341E4
c3_at 0x31d0, 5, mov edx, strict dword 0x63a200 ; VA=006341E9
c3_at 0x31d5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006341EE
c3_at 0x31d7, 2, mov esi, dword [eax] ; VA=006341F0
c3_at 0x31d9, 3, call dword [byte esi + 0x30] ; VA=006341F2
c3_at 0x31dc, 5, mov ecx, strict dword 0x648bf4 ; VA=006341F5
c3_at 0x31e1, 5, mov edx, strict dword 0x63a230 ; VA=006341FA
c3_at 0x31e6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006341FF
c3_at 0x31e8, 2, mov esi, dword [eax] ; VA=00634201
c3_at 0x31ea, 3, call dword [byte esi + 0x30] ; VA=00634203
c3_at 0x31ed, 5, mov ecx, strict dword 0x648c24 ; VA=00634206
c3_at 0x31f2, 5, mov edx, strict dword 0x63a280 ; VA=0063420B
c3_at 0x31f7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634210
c3_at 0x31f9, 2, mov esi, dword [eax] ; VA=00634212
c3_at 0x31fb, 3, call dword [byte esi + 0x30] ; VA=00634214
c3_at 0x31fe, 5, mov ecx, strict dword 0x648c78 ; VA=00634217
c3_at 0x3203, 5, mov edx, strict dword 0x63a2cc ; VA=0063421C
c3_at 0x3208, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634221
c3_at 0x320a, 2, mov esi, dword [eax] ; VA=00634223
c3_at 0x320c, 3, call dword [byte esi + 0x30] ; VA=00634225
c3_at 0x320f, 5, mov ecx, strict dword 0x648cac ; VA=00634228
c3_at 0x3214, 5, mov edx, strict dword 0x63a32c ; VA=0063422D
c3_at 0x3219, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634232
c3_at 0x321b, 2, mov esi, dword [eax] ; VA=00634234
c3_at 0x321d, 3, call dword [byte esi + 0x30] ; VA=00634236
c3_at 0x3220, 5, mov ecx, strict dword 0x648ce0 ; VA=00634239
c3_at 0x3225, 5, mov edx, strict dword 0x63a37c ; VA=0063423E
c3_at 0x322a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634243
c3_at 0x322c, 2, mov esi, dword [eax] ; VA=00634245
c3_at 0x322e, 3, call dword [byte esi + 0x30] ; VA=00634247
c3_at 0x3231, 5, mov ecx, strict dword 0x648d14 ; VA=0063424A
c3_at 0x3236, 5, mov edx, strict dword 0x63a3e8 ; VA=0063424F
c3_at 0x323b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634254
c3_at 0x323d, 2, mov esi, dword [eax] ; VA=00634256
c3_at 0x323f, 3, call dword [byte esi + 0x30] ; VA=00634258
c3_at 0x3242, 5, mov ecx, strict dword 0x648ea4 ; VA=0063425B
c3_at 0x3247, 5, mov edx, strict dword 0x63a4e4 ; VA=00634260
c3_at 0x324c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634265
c3_at 0x324e, 2, mov esi, dword [eax] ; VA=00634267
c3_at 0x3250, 3, call dword [byte esi + 0x30] ; VA=00634269
c3_at 0x3253, 5, mov ecx, strict dword 0x649034 ; VA=0063426C
c3_at 0x3258, 5, mov edx, strict dword 0x63a5dc ; VA=00634271
c3_at 0x325d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634276
c3_at 0x325f, 2, mov esi, dword [eax] ; VA=00634278
c3_at 0x3261, 3, call dword [byte esi + 0x30] ; VA=0063427A
c3_at 0x3264, 5, mov ecx, strict dword 0x6491bc ; VA=0063427D
c3_at 0x3269, 5, mov edx, strict dword 0x63a6cc ; VA=00634282
c3_at 0x326e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634287
c3_at 0x3270, 2, mov esi, dword [eax] ; VA=00634289
c3_at 0x3272, 3, call dword [byte esi + 0x30] ; VA=0063428B
c3_at 0x3275, 5, mov ecx, strict dword 0x649344 ; VA=0063428E
c3_at 0x327a, 5, mov edx, strict dword 0x63a7b8 ; VA=00634293
c3_at 0x327f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634298
c3_at 0x3281, 2, mov esi, dword [eax] ; VA=0063429A
c3_at 0x3283, 3, call dword [byte esi + 0x30] ; VA=0063429C
c3_at 0x3286, 5, mov ecx, strict dword 0x64939c ; VA=0063429F
c3_at 0x328b, 5, mov edx, strict dword 0x63a80c ; VA=006342A4
c3_at 0x3290, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006342A9
c3_at 0x3292, 2, mov esi, dword [eax] ; VA=006342AB
c3_at 0x3294, 3, call dword [byte esi + 0x30] ; VA=006342AD
c3_at 0x3297, 5, mov ecx, strict dword 0x6493ec ; VA=006342B0
c3_at 0x329c, 5, mov edx, strict dword 0x63a87c ; VA=006342B5
c3_at 0x32a1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006342BA
c3_at 0x32a3, 2, mov esi, dword [eax] ; VA=006342BC
c3_at 0x32a5, 3, call dword [byte esi + 0x30] ; VA=006342BE
c3_at 0x32a8, 5, mov ecx, strict dword 0x649438 ; VA=006342C1
c3_at 0x32ad, 5, mov edx, strict dword 0x63a8dc ; VA=006342C6
c3_at 0x32b2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006342CB
c3_at 0x32b4, 2, mov esi, dword [eax] ; VA=006342CD
c3_at 0x32b6, 3, call dword [byte esi + 0x30] ; VA=006342CF
c3_at 0x32b9, 5, mov ecx, strict dword 0x649480 ; VA=006342D2
c3_at 0x32be, 5, mov edx, strict dword 0x63a958 ; VA=006342D7
c3_at 0x32c3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006342DC
c3_at 0x32c5, 2, mov esi, dword [eax] ; VA=006342DE
c3_at 0x32c7, 3, call dword [byte esi + 0x30] ; VA=006342E0
c3_at 0x32ca, 5, mov ecx, strict dword 0x6494d8 ; VA=006342E3
c3_at 0x32cf, 5, mov edx, strict dword 0x63a9ac ; VA=006342E8
c3_at 0x32d4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006342ED
c3_at 0x32d6, 2, mov esi, dword [eax] ; VA=006342EF
c3_at 0x32d8, 3, call dword [byte esi + 0x30] ; VA=006342F1
c3_at 0x32db, 5, mov ecx, strict dword 0x649528 ; VA=006342F4
c3_at 0x32e0, 5, mov edx, strict dword 0x63aa1c ; VA=006342F9
c3_at 0x32e5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006342FE
c3_at 0x32e7, 2, mov esi, dword [eax] ; VA=00634300
c3_at 0x32e9, 3, call dword [byte esi + 0x30] ; VA=00634302
c3_at 0x32ec, 5, mov ecx, strict dword 0x649588 ; VA=00634305
c3_at 0x32f1, 5, mov edx, strict dword 0x63aa7c ; VA=0063430A
c3_at 0x32f6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063430F
c3_at 0x32f8, 2, mov esi, dword [eax] ; VA=00634311
c3_at 0x32fa, 3, call dword [byte esi + 0x30] ; VA=00634313
c3_at 0x32fd, 5, mov ecx, strict dword 0x6495e0 ; VA=00634316
c3_at 0x3302, 5, mov edx, strict dword 0x63aaf8 ; VA=0063431B
c3_at 0x3307, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634320
c3_at 0x3309, 2, mov esi, dword [eax] ; VA=00634322
c3_at 0x330b, 3, call dword [byte esi + 0x30] ; VA=00634324
c3_at 0x330e, 5, mov ecx, strict dword 0x649618 ; VA=00634327
c3_at 0x3313, 5, mov edx, strict dword 0x63ab50 ; VA=0063432C
c3_at 0x3318, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634331
c3_at 0x331a, 2, mov esi, dword [eax] ; VA=00634333
c3_at 0x331c, 3, call dword [byte esi + 0x30] ; VA=00634335
c3_at 0x331f, 5, mov ecx, strict dword 0x649638 ; VA=00634338
c3_at 0x3324, 5, mov edx, strict dword 0x63abb4 ; VA=0063433D
c3_at 0x3329, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634342
c3_at 0x332b, 2, mov esi, dword [eax] ; VA=00634344
c3_at 0x332d, 3, call dword [byte esi + 0x30] ; VA=00634346
c3_at 0x3330, 5, mov ecx, strict dword 0x649674 ; VA=00634349
c3_at 0x3335, 5, mov edx, strict dword 0x63abf4 ; VA=0063434E
c3_at 0x333a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634353
c3_at 0x333c, 2, mov esi, dword [eax] ; VA=00634355
c3_at 0x333e, 3, call dword [byte esi + 0x30] ; VA=00634357
c3_at 0x3341, 5, mov ecx, strict dword 0x64969c ; VA=0063435A
c3_at 0x3346, 5, mov edx, strict dword 0x63ac40 ; VA=0063435F
c3_at 0x334b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634364
c3_at 0x334d, 2, mov esi, dword [eax] ; VA=00634366
c3_at 0x334f, 3, call dword [byte esi + 0x30] ; VA=00634368
c3_at 0x3352, 5, mov ecx, strict dword 0x6496d4 ; VA=0063436B
c3_at 0x3357, 5, mov edx, strict dword 0x63ac9c ; VA=00634370
c3_at 0x335c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634375
c3_at 0x335e, 2, mov esi, dword [eax] ; VA=00634377
c3_at 0x3360, 3, call dword [byte esi + 0x30] ; VA=00634379
c3_at 0x3363, 5, mov ecx, strict dword 0x6496f4 ; VA=0063437C
c3_at 0x3368, 5, mov edx, strict dword 0x63ad04 ; VA=00634381
c3_at 0x336d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634386
c3_at 0x336f, 2, mov esi, dword [eax] ; VA=00634388
c3_at 0x3371, 3, call dword [byte esi + 0x30] ; VA=0063438A
c3_at 0x3374, 5, mov ecx, strict dword 0x649730 ; VA=0063438D
c3_at 0x3379, 5, mov edx, strict dword 0x63ad48 ; VA=00634392
c3_at 0x337e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634397
c3_at 0x3380, 2, mov esi, dword [eax] ; VA=00634399
c3_at 0x3382, 3, call dword [byte esi + 0x30] ; VA=0063439B
c3_at 0x3385, 5, mov ecx, strict dword 0x649758 ; VA=0063439E
c3_at 0x338a, 5, mov edx, strict dword 0x63ad98 ; VA=006343A3
c3_at 0x338f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006343A8
c3_at 0x3391, 2, mov esi, dword [eax] ; VA=006343AA
c3_at 0x3393, 3, call dword [byte esi + 0x30] ; VA=006343AC
c3_at 0x3396, 5, mov ecx, strict dword 0x649790 ; VA=006343AF
c3_at 0x339b, 5, mov edx, strict dword 0x63adf4 ; VA=006343B4
c3_at 0x33a0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006343B9
c3_at 0x33a2, 2, mov esi, dword [eax] ; VA=006343BB
c3_at 0x33a4, 3, call dword [byte esi + 0x30] ; VA=006343BD
c3_at 0x33a7, 5, mov ecx, strict dword 0x6497b0 ; VA=006343C0
c3_at 0x33ac, 5, mov edx, strict dword 0x63ae5c ; VA=006343C5
c3_at 0x33b1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006343CA
c3_at 0x33b3, 2, mov esi, dword [eax] ; VA=006343CC
c3_at 0x33b5, 3, call dword [byte esi + 0x30] ; VA=006343CE
c3_at 0x33b8, 5, mov ecx, strict dword 0x6497ec ; VA=006343D1
c3_at 0x33bd, 5, mov edx, strict dword 0x63aea0 ; VA=006343D6
c3_at 0x33c2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006343DB
c3_at 0x33c4, 2, mov esi, dword [eax] ; VA=006343DD
c3_at 0x33c6, 3, call dword [byte esi + 0x30] ; VA=006343DF
c3_at 0x33c9, 5, mov ecx, strict dword 0x649814 ; VA=006343E2
c3_at 0x33ce, 5, mov edx, strict dword 0x63aef0 ; VA=006343E7
c3_at 0x33d3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006343EC
c3_at 0x33d5, 2, mov esi, dword [eax] ; VA=006343EE
c3_at 0x33d7, 3, call dword [byte esi + 0x30] ; VA=006343F0
c3_at 0x33da, 5, mov ecx, strict dword 0x649850 ; VA=006343F3
c3_at 0x33df, 5, mov edx, strict dword 0x63af48 ; VA=006343F8
c3_at 0x33e4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006343FD
c3_at 0x33e6, 2, mov esi, dword [eax] ; VA=006343FF
c3_at 0x33e8, 3, call dword [byte esi + 0x30] ; VA=00634401
c3_at 0x33eb, 5, mov ecx, strict dword 0x649880 ; VA=00634404
c3_at 0x33f0, 5, mov edx, strict dword 0x63afac ; VA=00634409
c3_at 0x33f5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063440E
c3_at 0x33f7, 2, mov esi, dword [eax] ; VA=00634410
c3_at 0x33f9, 3, call dword [byte esi + 0x30] ; VA=00634412
c3_at 0x33fc, 5, mov ecx, strict dword 0x6498c0 ; VA=00634415
c3_at 0x3401, 5, mov edx, strict dword 0x63afec ; VA=0063441A
c3_at 0x3406, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063441F
c3_at 0x3408, 2, mov esi, dword [eax] ; VA=00634421
c3_at 0x340a, 3, call dword [byte esi + 0x30] ; VA=00634423
c3_at 0x340d, 5, mov ecx, strict dword 0x6498f0 ; VA=00634426
c3_at 0x3412, 5, mov edx, strict dword 0x63b038 ; VA=0063442B
c3_at 0x3417, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634430
c3_at 0x3419, 2, mov esi, dword [eax] ; VA=00634432
c3_at 0x341b, 3, call dword [byte esi + 0x30] ; VA=00634434
c3_at 0x341e, 5, mov ecx, strict dword 0x64992c ; VA=00634437
c3_at 0x3423, 5, mov edx, strict dword 0x63b094 ; VA=0063443C
c3_at 0x3428, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634441
c3_at 0x342a, 2, mov esi, dword [eax] ; VA=00634443
c3_at 0x342c, 3, call dword [byte esi + 0x30] ; VA=00634445
c3_at 0x342f, 5, mov ecx, strict dword 0x649954 ; VA=00634448
c3_at 0x3434, 5, mov edx, strict dword 0x63b0fc ; VA=0063444D
c3_at 0x3439, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634452
c3_at 0x343b, 2, mov esi, dword [eax] ; VA=00634454
c3_at 0x343d, 3, call dword [byte esi + 0x30] ; VA=00634456
c3_at 0x3440, 5, mov ecx, strict dword 0x649994 ; VA=00634459
c3_at 0x3445, 5, mov edx, strict dword 0x63b140 ; VA=0063445E
c3_at 0x344a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634463
c3_at 0x344c, 2, mov esi, dword [eax] ; VA=00634465
c3_at 0x344e, 3, call dword [byte esi + 0x30] ; VA=00634467
c3_at 0x3451, 5, mov ecx, strict dword 0x6499c4 ; VA=0063446A
c3_at 0x3456, 5, mov edx, strict dword 0x63b190 ; VA=0063446F
c3_at 0x345b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634474
c3_at 0x345d, 2, mov esi, dword [eax] ; VA=00634476
c3_at 0x345f, 3, call dword [byte esi + 0x30] ; VA=00634478
c3_at 0x3462, 5, mov ecx, strict dword 0x649a00 ; VA=0063447B
c3_at 0x3467, 5, mov edx, strict dword 0x63b1ec ; VA=00634480
c3_at 0x346c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634485
c3_at 0x346e, 2, mov esi, dword [eax] ; VA=00634487
c3_at 0x3470, 3, call dword [byte esi + 0x30] ; VA=00634489
c3_at 0x3473, 5, mov ecx, strict dword 0x649a30 ; VA=0063448C
c3_at 0x3478, 5, mov edx, strict dword 0x63b254 ; VA=00634491
c3_at 0x347d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634496
c3_at 0x347f, 2, mov esi, dword [eax] ; VA=00634498
c3_at 0x3481, 3, call dword [byte esi + 0x30] ; VA=0063449A
c3_at 0x3484, 5, mov ecx, strict dword 0x649a70 ; VA=0063449D
c3_at 0x3489, 5, mov edx, strict dword 0x63b298 ; VA=006344A2
c3_at 0x348e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006344A7
c3_at 0x3490, 2, mov esi, dword [eax] ; VA=006344A9
c3_at 0x3492, 3, call dword [byte esi + 0x30] ; VA=006344AB
c3_at 0x3495, 5, mov ecx, strict dword 0x649aa0 ; VA=006344AE
c3_at 0x349a, 5, mov edx, strict dword 0x63b2e8 ; VA=006344B3
c3_at 0x349f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006344B8
c3_at 0x34a1, 2, mov esi, dword [eax] ; VA=006344BA
c3_at 0x34a3, 3, call dword [byte esi + 0x30] ; VA=006344BC
c3_at 0x34a6, 5, mov ecx, strict dword 0x649ad0 ; VA=006344BF
c3_at 0x34ab, 5, mov edx, strict dword 0x63b31c ; VA=006344C4
c3_at 0x34b0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006344C9
c3_at 0x34b2, 2, mov esi, dword [eax] ; VA=006344CB
c3_at 0x34b4, 3, call dword [byte esi + 0x30] ; VA=006344CD
c3_at 0x34b7, 5, mov ecx, strict dword 0x649afc ; VA=006344D0
c3_at 0x34bc, 5, mov edx, strict dword 0x63b368 ; VA=006344D5
c3_at 0x34c1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006344DA
c3_at 0x34c3, 2, mov esi, dword [eax] ; VA=006344DC
c3_at 0x34c5, 3, call dword [byte esi + 0x30] ; VA=006344DE
c3_at 0x34c8, 5, mov ecx, strict dword 0x649bc4 ; VA=006344E1
c3_at 0x34cd, 5, mov edx, strict dword 0x63b424 ; VA=006344E6
c3_at 0x34d2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006344EB
c3_at 0x34d4, 2, mov esi, dword [eax] ; VA=006344ED
c3_at 0x34d6, 3, call dword [byte esi + 0x30] ; VA=006344EF
c3_at 0x34d9, 5, mov ecx, strict dword 0x649c84 ; VA=006344F2
c3_at 0x34de, 5, mov edx, strict dword 0x63b4fc ; VA=006344F7
c3_at 0x34e3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006344FC
c3_at 0x34e5, 2, mov esi, dword [eax] ; VA=006344FE
c3_at 0x34e7, 3, call dword [byte esi + 0x30] ; VA=00634500
c3_at 0x34ea, 5, mov ecx, strict dword 0x649cb8 ; VA=00634503
c3_at 0x34ef, 5, mov edx, strict dword 0x63b544 ; VA=00634508
c3_at 0x34f4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063450D
c3_at 0x34f6, 2, mov esi, dword [eax] ; VA=0063450F
c3_at 0x34f8, 3, call dword [byte esi + 0x30] ; VA=00634511
c3_at 0x34fb, 5, mov ecx, strict dword 0x649cec ; VA=00634514
c3_at 0x3500, 5, mov edx, strict dword 0x63b58c ; VA=00634519
c3_at 0x3505, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063451E
c3_at 0x3507, 2, mov esi, dword [eax] ; VA=00634520
c3_at 0x3509, 3, call dword [byte esi + 0x30] ; VA=00634522
c3_at 0x350c, 5, mov ecx, strict dword 0x649d20 ; VA=00634525
c3_at 0x3511, 5, mov edx, strict dword 0x63b5d4 ; VA=0063452A
c3_at 0x3516, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063452F
c3_at 0x3518, 2, mov esi, dword [eax] ; VA=00634531
c3_at 0x351a, 3, call dword [byte esi + 0x30] ; VA=00634533
c3_at 0x351d, 5, mov ecx, strict dword 0x649d48 ; VA=00634536
c3_at 0x3522, 5, mov edx, strict dword 0x63b60c ; VA=0063453B
c3_at 0x3527, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634540
c3_at 0x3529, 2, mov esi, dword [eax] ; VA=00634542
c3_at 0x352b, 3, call dword [byte esi + 0x30] ; VA=00634544
c3_at 0x352e, 5, mov ecx, strict dword 0x649d78 ; VA=00634547
c3_at 0x3533, 5, mov edx, strict dword 0x63b64c ; VA=0063454C
c3_at 0x3538, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634551
c3_at 0x353a, 2, mov esi, dword [eax] ; VA=00634553
c3_at 0x353c, 3, call dword [byte esi + 0x30] ; VA=00634555
c3_at 0x353f, 5, mov ecx, strict dword 0x649db4 ; VA=00634558
c3_at 0x3544, 5, mov edx, strict dword 0x63b6a4 ; VA=0063455D
c3_at 0x3549, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634562
c3_at 0x354b, 2, mov esi, dword [eax] ; VA=00634564
c3_at 0x354d, 3, call dword [byte esi + 0x30] ; VA=00634566
c3_at 0x3550, 5, mov ecx, strict dword 0x649de8 ; VA=00634569
c3_at 0x3555, 5, mov edx, strict dword 0x63b718 ; VA=0063456E
c3_at 0x355a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634573
c3_at 0x355c, 2, mov esi, dword [eax] ; VA=00634575
c3_at 0x355e, 3, call dword [byte esi + 0x30] ; VA=00634577
c3_at 0x3561, 5, mov ecx, strict dword 0x649e28 ; VA=0063457A
c3_at 0x3566, 5, mov edx, strict dword 0x63b758 ; VA=0063457F
c3_at 0x356b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634584
c3_at 0x356d, 2, mov esi, dword [eax] ; VA=00634586
c3_at 0x356f, 3, call dword [byte esi + 0x30] ; VA=00634588
c3_at 0x3572, 5, mov ecx, strict dword 0x649e5c ; VA=0063458B
c3_at 0x3577, 5, mov edx, strict dword 0x63b7b0 ; VA=00634590
c3_at 0x357c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634595
c3_at 0x357e, 2, mov esi, dword [eax] ; VA=00634597
c3_at 0x3580, 3, call dword [byte esi + 0x30] ; VA=00634599
c3_at 0x3583, 5, mov ecx, strict dword 0x649e98 ; VA=0063459C
c3_at 0x3588, 5, mov edx, strict dword 0x63b80c ; VA=006345A1
c3_at 0x358d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006345A6
c3_at 0x358f, 2, mov esi, dword [eax] ; VA=006345A8
c3_at 0x3591, 3, call dword [byte esi + 0x30] ; VA=006345AA
c3_at 0x3594, 5, mov ecx, strict dword 0x649ec0 ; VA=006345AD
c3_at 0x3599, 5, mov edx, strict dword 0x63b874 ; VA=006345B2
c3_at 0x359e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006345B7
c3_at 0x35a0, 2, mov esi, dword [eax] ; VA=006345B9
c3_at 0x35a2, 3, call dword [byte esi + 0x30] ; VA=006345BB
c3_at 0x35a5, 5, mov ecx, strict dword 0x649f00 ; VA=006345BE
c3_at 0x35aa, 5, mov edx, strict dword 0x63b8b8 ; VA=006345C3
c3_at 0x35af, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006345C8
c3_at 0x35b1, 2, mov esi, dword [eax] ; VA=006345CA
c3_at 0x35b3, 3, call dword [byte esi + 0x30] ; VA=006345CC
c3_at 0x35b6, 5, mov ecx, strict dword 0x649f30 ; VA=006345CF
c3_at 0x35bb, 5, mov edx, strict dword 0x63b908 ; VA=006345D4
c3_at 0x35c0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006345D9
c3_at 0x35c2, 2, mov esi, dword [eax] ; VA=006345DB
c3_at 0x35c4, 3, call dword [byte esi + 0x30] ; VA=006345DD
c3_at 0x35c7, 5, mov ecx, strict dword 0x649f6c ; VA=006345E0
c3_at 0x35cc, 5, mov edx, strict dword 0x63b964 ; VA=006345E5
c3_at 0x35d1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006345EA
c3_at 0x35d3, 2, mov esi, dword [eax] ; VA=006345EC
c3_at 0x35d5, 3, call dword [byte esi + 0x30] ; VA=006345EE
c3_at 0x35d8, 5, mov ecx, strict dword 0x649f94 ; VA=006345F1
c3_at 0x35dd, 5, mov edx, strict dword 0x63b9d0 ; VA=006345F6
c3_at 0x35e2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006345FB
c3_at 0x35e4, 2, mov esi, dword [eax] ; VA=006345FD
c3_at 0x35e6, 3, call dword [byte esi + 0x30] ; VA=006345FF
c3_at 0x35e9, 5, mov ecx, strict dword 0x649fd4 ; VA=00634602
c3_at 0x35ee, 5, mov edx, strict dword 0x63ba18 ; VA=00634607
c3_at 0x35f3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063460C
c3_at 0x35f5, 2, mov esi, dword [eax] ; VA=0063460E
c3_at 0x35f7, 3, call dword [byte esi + 0x30] ; VA=00634610
c3_at 0x35fa, 5, mov ecx, strict dword 0x64a004 ; VA=00634613
c3_at 0x35ff, 5, mov edx, strict dword 0x63ba68 ; VA=00634618
c3_at 0x3604, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063461D
c3_at 0x3606, 2, mov esi, dword [eax] ; VA=0063461F
c3_at 0x3608, 3, call dword [byte esi + 0x30] ; VA=00634621
c3_at 0x360b, 5, mov ecx, strict dword 0x64a040 ; VA=00634624
c3_at 0x3610, 5, mov edx, strict dword 0x63bac4 ; VA=00634629
c3_at 0x3615, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063462E
c3_at 0x3617, 2, mov esi, dword [eax] ; VA=00634630
c3_at 0x3619, 3, call dword [byte esi + 0x30] ; VA=00634632
c3_at 0x361c, 5, mov ecx, strict dword 0x64a07c ; VA=00634635
c3_at 0x3621, 5, mov edx, strict dword 0x63bb3c ; VA=0063463A
c3_at 0x3626, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063463F
c3_at 0x3628, 2, mov esi, dword [eax] ; VA=00634641
c3_at 0x362a, 3, call dword [byte esi + 0x30] ; VA=00634643
c3_at 0x362d, 5, mov ecx, strict dword 0x64a0bc ; VA=00634646
c3_at 0x3632, 5, mov edx, strict dword 0x63bb80 ; VA=0063464B
c3_at 0x3637, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634650
c3_at 0x3639, 2, mov esi, dword [eax] ; VA=00634652
c3_at 0x363b, 3, call dword [byte esi + 0x30] ; VA=00634654
c3_at 0x363e, 5, mov ecx, strict dword 0x64a104 ; VA=00634657
c3_at 0x3643, 5, mov edx, strict dword 0x63bbe0 ; VA=0063465C
c3_at 0x3648, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634661
c3_at 0x364a, 2, mov esi, dword [eax] ; VA=00634663
c3_at 0x364c, 3, call dword [byte esi + 0x30] ; VA=00634665
c3_at 0x364f, 5, mov ecx, strict dword 0x64a214 ; VA=00634668
c3_at 0x3654, 5, mov edx, strict dword 0x63bcb4 ; VA=0063466D
c3_at 0x3659, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634672
c3_at 0x365b, 2, mov esi, dword [eax] ; VA=00634674
c3_at 0x365d, 3, call dword [byte esi + 0x30] ; VA=00634676
c3_at 0x3660, 5, mov ecx, strict dword 0x64a31c ; VA=00634679
c3_at 0x3665, 5, mov edx, strict dword 0x63bda0 ; VA=0063467E
c3_at 0x366a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634683
c3_at 0x366c, 2, mov esi, dword [eax] ; VA=00634685
c3_at 0x366e, 3, call dword [byte esi + 0x30] ; VA=00634687
c3_at 0x3671, 5, mov ecx, strict dword 0x64a448 ; VA=0063468A
c3_at 0x3676, 5, mov edx, strict dword 0x63be78 ; VA=0063468F
c3_at 0x367b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634694
c3_at 0x367d, 2, mov esi, dword [eax] ; VA=00634696
c3_at 0x367f, 3, call dword [byte esi + 0x30] ; VA=00634698
c3_at 0x3682, 5, mov ecx, strict dword 0x64a570 ; VA=0063469B
c3_at 0x3687, 5, mov edx, strict dword 0x63bf68 ; VA=006346A0
c3_at 0x368c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006346A5
c3_at 0x368e, 2, mov esi, dword [eax] ; VA=006346A7
c3_at 0x3690, 3, call dword [byte esi + 0x30] ; VA=006346A9
c3_at 0x3693, 5, mov ecx, strict dword 0x64a690 ; VA=006346AC
c3_at 0x3698, 5, mov edx, strict dword 0x63c070 ; VA=006346B1
c3_at 0x369d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006346B6
c3_at 0x369f, 2, mov esi, dword [eax] ; VA=006346B8
c3_at 0x36a1, 3, call dword [byte esi + 0x30] ; VA=006346BA
c3_at 0x36a4, 5, mov ecx, strict dword 0x64a6c4 ; VA=006346BD
c3_at 0x36a9, 5, mov edx, strict dword 0x63c0c0 ; VA=006346C2
c3_at 0x36ae, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006346C7
c3_at 0x36b0, 2, mov esi, dword [eax] ; VA=006346C9
c3_at 0x36b2, 3, call dword [byte esi + 0x30] ; VA=006346CB
c3_at 0x36b5, 5, mov ecx, strict dword 0x64a704 ; VA=006346CE
c3_at 0x36ba, 5, mov edx, strict dword 0x63c104 ; VA=006346D3
c3_at 0x36bf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006346D8
c3_at 0x36c1, 2, mov esi, dword [eax] ; VA=006346DA
c3_at 0x36c3, 3, call dword [byte esi + 0x30] ; VA=006346DC
c3_at 0x36c6, 5, mov ecx, strict dword 0x64a744 ; VA=006346DF
c3_at 0x36cb, 5, mov edx, strict dword 0x63c160 ; VA=006346E4
c3_at 0x36d0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006346E9
c3_at 0x36d2, 2, mov esi, dword [eax] ; VA=006346EB
c3_at 0x36d4, 3, call dword [byte esi + 0x30] ; VA=006346ED
c3_at 0x36d7, 5, mov ecx, strict dword 0x64a774 ; VA=006346F0
c3_at 0x36dc, 5, mov edx, strict dword 0x63c1c8 ; VA=006346F5
c3_at 0x36e1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006346FA
c3_at 0x36e3, 2, mov esi, dword [eax] ; VA=006346FC
c3_at 0x36e5, 3, call dword [byte esi + 0x30] ; VA=006346FE
c3_at 0x36e8, 5, mov ecx, strict dword 0x64a7a8 ; VA=00634701
c3_at 0x36ed, 5, mov edx, strict dword 0x63c218 ; VA=00634706
c3_at 0x36f2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063470B
c3_at 0x36f4, 2, mov esi, dword [eax] ; VA=0063470D
c3_at 0x36f6, 3, call dword [byte esi + 0x30] ; VA=0063470F
c3_at 0x36f9, 5, mov ecx, strict dword 0x64a7d8 ; VA=00634712
c3_at 0x36fe, 5, mov edx, strict dword 0x63c284 ; VA=00634717
c3_at 0x3703, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063471C
c3_at 0x3705, 2, mov esi, dword [eax] ; VA=0063471E
c3_at 0x3707, 3, call dword [byte esi + 0x30] ; VA=00634720
c3_at 0x370a, 5, mov ecx, strict dword 0x64a808 ; VA=00634723
c3_at 0x370f, 5, mov edx, strict dword 0x63c2e0 ; VA=00634728
c3_at 0x3714, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063472D
c3_at 0x3716, 2, mov esi, dword [eax] ; VA=0063472F
c3_at 0x3718, 3, call dword [byte esi + 0x30] ; VA=00634731
c3_at 0x371b, 5, mov ecx, strict dword 0x64a848 ; VA=00634734
c3_at 0x3720, 5, mov edx, strict dword 0x63c328 ; VA=00634739
c3_at 0x3725, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063473E
c3_at 0x3727, 2, mov esi, dword [eax] ; VA=00634740
c3_at 0x3729, 3, call dword [byte esi + 0x30] ; VA=00634742
c3_at 0x372c, 5, mov ecx, strict dword 0x64a878 ; VA=00634745
c3_at 0x3731, 5, mov edx, strict dword 0x63c378 ; VA=0063474A
c3_at 0x3736, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063474F
c3_at 0x3738, 2, mov esi, dword [eax] ; VA=00634751
c3_at 0x373a, 3, call dword [byte esi + 0x30] ; VA=00634753
c3_at 0x373d, 5, mov ecx, strict dword 0x64a8a8 ; VA=00634756
c3_at 0x3742, 5, mov edx, strict dword 0x63c3c0 ; VA=0063475B
c3_at 0x3747, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634760
c3_at 0x3749, 2, mov esi, dword [eax] ; VA=00634762
c3_at 0x374b, 3, call dword [byte esi + 0x30] ; VA=00634764
c3_at 0x374e, 5, mov ecx, strict dword 0x64a8d0 ; VA=00634767
c3_at 0x3753, 5, mov edx, strict dword 0x63c428 ; VA=0063476C
c3_at 0x3758, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634771
c3_at 0x375a, 2, mov esi, dword [eax] ; VA=00634773
c3_at 0x375c, 3, call dword [byte esi + 0x30] ; VA=00634775
c3_at 0x375f, 5, mov ecx, strict dword 0x64a938 ; VA=00634778
c3_at 0x3764, 5, mov edx, strict dword 0x63c46c ; VA=0063477D
c3_at 0x3769, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634782
c3_at 0x376b, 2, mov esi, dword [eax] ; VA=00634784
c3_at 0x376d, 3, call dword [byte esi + 0x30] ; VA=00634786
c3_at 0x3770, 5, mov ecx, strict dword 0x64a9cc ; VA=00634789
c3_at 0x3775, 5, mov edx, strict dword 0x63c4b0 ; VA=0063478E
c3_at 0x377a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634793
c3_at 0x377c, 2, mov esi, dword [eax] ; VA=00634795
c3_at 0x377e, 3, call dword [byte esi + 0x30] ; VA=00634797
c3_at 0x3781, 5, mov ecx, strict dword 0x64aa2c ; VA=0063479A
c3_at 0x3786, 5, mov edx, strict dword 0x63c50c ; VA=0063479F
c3_at 0x378b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006347A4
c3_at 0x378d, 2, mov esi, dword [eax] ; VA=006347A6
c3_at 0x378f, 3, call dword [byte esi + 0x30] ; VA=006347A8
c3_at 0x3792, 5, mov ecx, strict dword 0x64a9a0 ; VA=006347AB
c3_at 0x3797, 5, mov edx, strict dword 0x63c564 ; VA=006347B0
c3_at 0x379c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006347B5
c3_at 0x379e, 2, mov esi, dword [eax] ; VA=006347B7
c3_at 0x37a0, 3, call dword [byte esi + 0x30] ; VA=006347B9
c3_at 0x37a3, 5, mov ecx, strict dword 0x64aa74 ; VA=006347BC
c3_at 0x37a8, 5, mov edx, strict dword 0x63c5ac ; VA=006347C1
c3_at 0x37ad, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006347C6
c3_at 0x37af, 2, mov esi, dword [eax] ; VA=006347C8
c3_at 0x37b1, 3, call dword [byte esi + 0x30] ; VA=006347CA
c3_at 0x37b4, 5, mov ecx, strict dword 0x64ab14 ; VA=006347CD
c3_at 0x37b9, 5, mov edx, strict dword 0x63c618 ; VA=006347D2
c3_at 0x37be, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006347D7
c3_at 0x37c0, 2, mov esi, dword [eax] ; VA=006347D9
c3_at 0x37c2, 3, call dword [byte esi + 0x30] ; VA=006347DB
c3_at 0x37c5, 5, mov ecx, strict dword 0x64abc0 ; VA=006347DE
c3_at 0x37ca, 5, mov edx, strict dword 0x63c66c ; VA=006347E3
c3_at 0x37cf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006347E8
c3_at 0x37d1, 2, mov esi, dword [eax] ; VA=006347EA
c3_at 0x37d3, 3, call dword [byte esi + 0x30] ; VA=006347EC
c3_at 0x37d6, 5, mov ecx, strict dword 0x64abe0 ; VA=006347EF
c3_at 0x37db, 5, mov edx, strict dword 0x63c6bc ; VA=006347F4
c3_at 0x37e0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006347F9
c3_at 0x37e2, 2, mov esi, dword [eax] ; VA=006347FB
c3_at 0x37e4, 3, call dword [byte esi + 0x30] ; VA=006347FD
c3_at 0x37e7, 5, mov ecx, strict dword 0x64ac00 ; VA=00634800
c3_at 0x37ec, 5, mov edx, strict dword 0x63c6f4 ; VA=00634805
c3_at 0x37f1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063480A
c3_at 0x37f3, 2, mov esi, dword [eax] ; VA=0063480C
c3_at 0x37f5, 3, call dword [byte esi + 0x30] ; VA=0063480E
c3_at 0x37f8, 5, mov ecx, strict dword 0x64ac3c ; VA=00634811
c3_at 0x37fd, 5, mov edx, strict dword 0x63c75c ; VA=00634816
c3_at 0x3802, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063481B
c3_at 0x3804, 2, mov esi, dword [eax] ; VA=0063481D
c3_at 0x3806, 3, call dword [byte esi + 0x30] ; VA=0063481F
c3_at 0x3809, 5, mov ecx, strict dword 0x64ac80 ; VA=00634822
c3_at 0x380e, 5, mov edx, strict dword 0x63c7b8 ; VA=00634827
c3_at 0x3813, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063482C
c3_at 0x3815, 2, mov esi, dword [eax] ; VA=0063482E
c3_at 0x3817, 3, call dword [byte esi + 0x30] ; VA=00634830
c3_at 0x381a, 5, mov ecx, strict dword 0x64aca4 ; VA=00634833
c3_at 0x381f, 5, mov edx, strict dword 0x63c80c ; VA=00634838
c3_at 0x3824, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063483D
c3_at 0x3826, 2, mov esi, dword [eax] ; VA=0063483F
c3_at 0x3828, 3, call dword [byte esi + 0x30] ; VA=00634841
c3_at 0x382b, 5, mov ecx, strict dword 0x64acc4 ; VA=00634844
c3_at 0x3830, 5, mov edx, strict dword 0x63c870 ; VA=00634849
c3_at 0x3835, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063484E
c3_at 0x3837, 2, mov esi, dword [eax] ; VA=00634850
c3_at 0x3839, 3, call dword [byte esi + 0x30] ; VA=00634852
c3_at 0x383c, 5, mov ecx, strict dword 0x64ace8 ; VA=00634855
c3_at 0x3841, 5, mov edx, strict dword 0x63c8ac ; VA=0063485A
c3_at 0x3846, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063485F
c3_at 0x3848, 2, mov esi, dword [eax] ; VA=00634861
c3_at 0x384a, 3, call dword [byte esi + 0x30] ; VA=00634863
c3_at 0x384d, 5, mov ecx, strict dword 0x64ad10 ; VA=00634866
c3_at 0x3852, 5, mov edx, strict dword 0x63c8f8 ; VA=0063486B
c3_at 0x3857, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634870
c3_at 0x3859, 2, mov esi, dword [eax] ; VA=00634872
c3_at 0x385b, 3, call dword [byte esi + 0x30] ; VA=00634874
c3_at 0x385e, 5, mov ecx, strict dword 0x64ad44 ; VA=00634877
c3_at 0x3863, 5, mov edx, strict dword 0x63c950 ; VA=0063487C
c3_at 0x3868, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634881
c3_at 0x386a, 2, mov esi, dword [eax] ; VA=00634883
c3_at 0x386c, 3, call dword [byte esi + 0x30] ; VA=00634885
c3_at 0x386f, 5, mov ecx, strict dword 0x64ad78 ; VA=00634888
c3_at 0x3874, 5, mov edx, strict dword 0x63c99c ; VA=0063488D
c3_at 0x3879, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634892
c3_at 0x387b, 2, mov esi, dword [eax] ; VA=00634894
c3_at 0x387d, 3, call dword [byte esi + 0x30] ; VA=00634896
c3_at 0x3880, 5, mov ecx, strict dword 0x64ada8 ; VA=00634899
c3_at 0x3885, 5, mov edx, strict dword 0x63ca0c ; VA=0063489E
c3_at 0x388a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006348A3
c3_at 0x388c, 2, mov esi, dword [eax] ; VA=006348A5
c3_at 0x388e, 3, call dword [byte esi + 0x30] ; VA=006348A7
c3_at 0x3891, 5, mov ecx, strict dword 0x64add8 ; VA=006348AA
c3_at 0x3896, 5, mov edx, strict dword 0x63ca70 ; VA=006348AF
c3_at 0x389b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006348B4
c3_at 0x389d, 2, mov esi, dword [eax] ; VA=006348B6
c3_at 0x389f, 3, call dword [byte esi + 0x30] ; VA=006348B8
c3_at 0x38a2, 5, mov ecx, strict dword 0x64ae0c ; VA=006348BB
c3_at 0x38a7, 5, mov edx, strict dword 0x63caa8 ; VA=006348C0
c3_at 0x38ac, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006348C5
c3_at 0x38ae, 2, mov esi, dword [eax] ; VA=006348C7
c3_at 0x38b0, 3, call dword [byte esi + 0x30] ; VA=006348C9
c3_at 0x38b3, 5, mov ecx, strict dword 0x64ae40 ; VA=006348CC
c3_at 0x38b8, 5, mov edx, strict dword 0x63caf4 ; VA=006348D1
c3_at 0x38bd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006348D6
c3_at 0x38bf, 2, mov esi, dword [eax] ; VA=006348D8
c3_at 0x38c1, 3, call dword [byte esi + 0x30] ; VA=006348DA
c3_at 0x38c4, 5, mov ecx, strict dword 0x64af0c ; VA=006348DD
c3_at 0x38c9, 5, mov edx, strict dword 0x63cb48 ; VA=006348E2
c3_at 0x38ce, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006348E7
c3_at 0x38d0, 2, mov esi, dword [eax] ; VA=006348E9
c3_at 0x38d2, 3, call dword [byte esi + 0x30] ; VA=006348EB
c3_at 0x38d5, 5, mov ecx, strict dword 0x64b004 ; VA=006348EE
c3_at 0x38da, 5, mov edx, strict dword 0x63cb84 ; VA=006348F3
c3_at 0x38df, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006348F8
c3_at 0x38e1, 2, mov esi, dword [eax] ; VA=006348FA
c3_at 0x38e3, 3, call dword [byte esi + 0x30] ; VA=006348FC
c3_at 0x38e6, 5, mov ecx, strict dword 0x64b028 ; VA=006348FF
c3_at 0x38eb, 5, mov edx, strict dword 0x63cbd0 ; VA=00634904
c3_at 0x38f0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634909
c3_at 0x38f2, 2, mov esi, dword [eax] ; VA=0063490B
c3_at 0x38f4, 3, call dword [byte esi + 0x30] ; VA=0063490D
c3_at 0x38f7, 5, mov ecx, strict dword 0x64b04c ; VA=00634910
c3_at 0x38fc, 5, mov edx, strict dword 0x63cc04 ; VA=00634915
c3_at 0x3901, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063491A
c3_at 0x3903, 2, mov esi, dword [eax] ; VA=0063491C
c3_at 0x3905, 3, call dword [byte esi + 0x30] ; VA=0063491E
c3_at 0x3908, 5, mov ecx, strict dword 0x64b0ac ; VA=00634921
c3_at 0x390d, 5, mov edx, strict dword 0x63cc44 ; VA=00634926
c3_at 0x3912, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063492B
c3_at 0x3914, 2, mov esi, dword [eax] ; VA=0063492D
c3_at 0x3916, 3, call dword [byte esi + 0x30] ; VA=0063492F
c3_at 0x3919, 5, mov ecx, strict dword 0x64b118 ; VA=00634932
c3_at 0x391e, 5, mov edx, strict dword 0x63ccb0 ; VA=00634937
c3_at 0x3923, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063493C
c3_at 0x3925, 2, mov esi, dword [eax] ; VA=0063493E
c3_at 0x3927, 3, call dword [byte esi + 0x30] ; VA=00634940
c3_at 0x392a, 5, mov ecx, strict dword 0x64b168 ; VA=00634943
c3_at 0x392f, 5, mov edx, strict dword 0x63cd14 ; VA=00634948
c3_at 0x3934, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063494D
c3_at 0x3936, 2, mov esi, dword [eax] ; VA=0063494F
c3_at 0x3938, 3, call dword [byte esi + 0x30] ; VA=00634951
c3_at 0x393b, 5, mov ecx, strict dword 0x64b1a4 ; VA=00634954
c3_at 0x3940, 5, mov edx, strict dword 0x63cd84 ; VA=00634959
c3_at 0x3945, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063495E
c3_at 0x3947, 2, mov esi, dword [eax] ; VA=00634960
c3_at 0x3949, 3, call dword [byte esi + 0x30] ; VA=00634962
c3_at 0x394c, 5, mov ecx, strict dword 0x64b224 ; VA=00634965
c3_at 0x3951, 5, mov edx, strict dword 0x63ce48 ; VA=0063496A
c3_at 0x3956, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063496F
c3_at 0x3958, 2, mov esi, dword [eax] ; VA=00634971
c3_at 0x395a, 3, call dword [byte esi + 0x30] ; VA=00634973
c3_at 0x395d, 5, mov ecx, strict dword 0x64b278 ; VA=00634976
c3_at 0x3962, 5, mov edx, strict dword 0x63cee0 ; VA=0063497B
c3_at 0x3967, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634980
c3_at 0x3969, 2, mov esi, dword [eax] ; VA=00634982
c3_at 0x396b, 3, call dword [byte esi + 0x30] ; VA=00634984
c3_at 0x396e, 5, mov ecx, strict dword 0x64b2f8 ; VA=00634987
c3_at 0x3973, 5, mov edx, strict dword 0x63cfa4 ; VA=0063498C
c3_at 0x3978, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634991
c3_at 0x397a, 2, mov esi, dword [eax] ; VA=00634993
c3_at 0x397c, 3, call dword [byte esi + 0x30] ; VA=00634995
c3_at 0x397f, 5, mov ecx, strict dword 0x64b34c ; VA=00634998
c3_at 0x3984, 5, mov edx, strict dword 0x63d03c ; VA=0063499D
c3_at 0x3989, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006349A2
c3_at 0x398b, 2, mov esi, dword [eax] ; VA=006349A4
c3_at 0x398d, 3, call dword [byte esi + 0x30] ; VA=006349A6
c3_at 0x3990, 5, mov ecx, strict dword 0x64b3cc ; VA=006349A9
c3_at 0x3995, 5, mov edx, strict dword 0x63d120 ; VA=006349AE
c3_at 0x399a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006349B3
c3_at 0x399c, 2, mov esi, dword [eax] ; VA=006349B5
c3_at 0x399e, 3, call dword [byte esi + 0x30] ; VA=006349B7
c3_at 0x39a1, 5, mov ecx, strict dword 0x64b424 ; VA=006349BA
c3_at 0x39a6, 5, mov edx, strict dword 0x63d1b4 ; VA=006349BF
c3_at 0x39ab, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006349C4
c3_at 0x39ad, 2, mov esi, dword [eax] ; VA=006349C6
c3_at 0x39af, 3, call dword [byte esi + 0x30] ; VA=006349C8
c3_at 0x39b2, 5, mov ecx, strict dword 0x64b480 ; VA=006349CB
c3_at 0x39b7, 5, mov edx, strict dword 0x63d248 ; VA=006349D0
c3_at 0x39bc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006349D5
c3_at 0x39be, 2, mov esi, dword [eax] ; VA=006349D7
c3_at 0x39c0, 3, call dword [byte esi + 0x30] ; VA=006349D9
c3_at 0x39c3, 5, mov ecx, strict dword 0x64b4dc ; VA=006349DC
c3_at 0x39c8, 5, mov edx, strict dword 0x63d2e0 ; VA=006349E1
c3_at 0x39cd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006349E6
c3_at 0x39cf, 2, mov esi, dword [eax] ; VA=006349E8
c3_at 0x39d1, 3, call dword [byte esi + 0x30] ; VA=006349EA
c3_at 0x39d4, 5, mov ecx, strict dword 0x64b530 ; VA=006349ED
c3_at 0x39d9, 5, mov edx, strict dword 0x63d364 ; VA=006349F2
c3_at 0x39de, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006349F7
c3_at 0x39e0, 2, mov esi, dword [eax] ; VA=006349F9
c3_at 0x39e2, 3, call dword [byte esi + 0x30] ; VA=006349FB
c3_at 0x39e5, 5, mov ecx, strict dword 0x64b558 ; VA=006349FE
c3_at 0x39ea, 5, mov edx, strict dword 0x63d3a4 ; VA=00634A03
c3_at 0x39ef, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634A08
c3_at 0x39f1, 2, mov esi, dword [eax] ; VA=00634A0A
c3_at 0x39f3, 3, call dword [byte esi + 0x30] ; VA=00634A0C
c3_at 0x39f6, 5, mov ecx, strict dword 0x64b594 ; VA=00634A0F
c3_at 0x39fb, 5, mov edx, strict dword 0x63d414 ; VA=00634A14
c3_at 0x3a00, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634A19
c3_at 0x3a02, 2, mov esi, dword [eax] ; VA=00634A1B
c3_at 0x3a04, 3, call dword [byte esi + 0x30] ; VA=00634A1D
c3_at 0x3a07, 5, mov ecx, strict dword 0x64b5d4 ; VA=00634A20
c3_at 0x3a0c, 5, mov edx, strict dword 0x63d46c ; VA=00634A25
c3_at 0x3a11, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634A2A
c3_at 0x3a13, 2, mov esi, dword [eax] ; VA=00634A2C
c3_at 0x3a15, 3, call dword [byte esi + 0x30] ; VA=00634A2E
c3_at 0x3a18, 5, mov ecx, strict dword 0x64b658 ; VA=00634A31
c3_at 0x3a1d, 5, mov edx, strict dword 0x63d518 ; VA=00634A36
c3_at 0x3a22, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634A3B
c3_at 0x3a24, 2, mov esi, dword [eax] ; VA=00634A3D
c3_at 0x3a26, 3, call dword [byte esi + 0x30] ; VA=00634A3F
c3_at 0x3a29, 5, mov ecx, strict dword 0x64b6b4 ; VA=00634A42
c3_at 0x3a2e, 5, mov edx, strict dword 0x63d598 ; VA=00634A47
c3_at 0x3a33, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634A4C
c3_at 0x3a35, 2, mov esi, dword [eax] ; VA=00634A4E
c3_at 0x3a37, 3, call dword [byte esi + 0x30] ; VA=00634A50
c3_at 0x3a3a, 5, mov ecx, strict dword 0x64b738 ; VA=00634A53
c3_at 0x3a3f, 5, mov edx, strict dword 0x63d644 ; VA=00634A58
c3_at 0x3a44, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634A5D
c3_at 0x3a46, 2, mov esi, dword [eax] ; VA=00634A5F
c3_at 0x3a48, 3, call dword [byte esi + 0x30] ; VA=00634A61
c3_at 0x3a4b, 5, mov ecx, strict dword 0x64b794 ; VA=00634A64
c3_at 0x3a50, 5, mov edx, strict dword 0x63d6c4 ; VA=00634A69
c3_at 0x3a55, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634A6E
c3_at 0x3a57, 2, mov esi, dword [eax] ; VA=00634A70
c3_at 0x3a59, 3, call dword [byte esi + 0x30] ; VA=00634A72
c3_at 0x3a5c, 5, mov ecx, strict dword 0x64b818 ; VA=00634A75
c3_at 0x3a61, 5, mov edx, strict dword 0x63d790 ; VA=00634A7A
c3_at 0x3a66, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634A7F
c3_at 0x3a68, 2, mov esi, dword [eax] ; VA=00634A81
c3_at 0x3a6a, 3, call dword [byte esi + 0x30] ; VA=00634A83
c3_at 0x3a6d, 5, mov ecx, strict dword 0x64b878 ; VA=00634A86
c3_at 0x3a72, 5, mov edx, strict dword 0x63d80c ; VA=00634A8B
c3_at 0x3a77, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634A90
c3_at 0x3a79, 2, mov esi, dword [eax] ; VA=00634A92
c3_at 0x3a7b, 3, call dword [byte esi + 0x30] ; VA=00634A94
c3_at 0x3a7e, 5, mov ecx, strict dword 0x64b8d8 ; VA=00634A97
c3_at 0x3a83, 5, mov edx, strict dword 0x63d884 ; VA=00634A9C
c3_at 0x3a88, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634AA1
c3_at 0x3a8a, 2, mov esi, dword [eax] ; VA=00634AA3
c3_at 0x3a8c, 3, call dword [byte esi + 0x30] ; VA=00634AA5
c3_at 0x3a8f, 5, mov ecx, strict dword 0x64b938 ; VA=00634AA8
c3_at 0x3a94, 5, mov edx, strict dword 0x63d900 ; VA=00634AAD
c3_at 0x3a99, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634AB2
c3_at 0x3a9b, 2, mov esi, dword [eax] ; VA=00634AB4
c3_at 0x3a9d, 3, call dword [byte esi + 0x30] ; VA=00634AB6
c3_at 0x3aa0, 5, mov ecx, strict dword 0x64b994 ; VA=00634AB9
c3_at 0x3aa5, 5, mov edx, strict dword 0x63d96c ; VA=00634ABE
c3_at 0x3aaa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634AC3
c3_at 0x3aac, 2, mov esi, dword [eax] ; VA=00634AC5
c3_at 0x3aae, 3, call dword [byte esi + 0x30] ; VA=00634AC7
c3_at 0x3ab1, 5, mov ecx, strict dword 0x64b9b8 ; VA=00634ACA
c3_at 0x3ab6, 5, mov edx, strict dword 0x63d998 ; VA=00634ACF
c3_at 0x3abb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634AD4
c3_at 0x3abd, 2, mov esi, dword [eax] ; VA=00634AD6
c3_at 0x3abf, 3, call dword [byte esi + 0x30] ; VA=00634AD8
c3_at 0x3ac2, 5, mov ecx, strict dword 0x64b9f8 ; VA=00634ADB
c3_at 0x3ac7, 5, mov edx, strict dword 0x63d9f0 ; VA=00634AE0
c3_at 0x3acc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634AE5
c3_at 0x3ace, 2, mov esi, dword [eax] ; VA=00634AE7
c3_at 0x3ad0, 3, call dword [byte esi + 0x30] ; VA=00634AE9
c3_at 0x3ad3, 5, mov ecx, strict dword 0x64ba38 ; VA=00634AEC
c3_at 0x3ad8, 5, mov edx, strict dword 0x63da28 ; VA=00634AF1
c3_at 0x3add, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634AF6
c3_at 0x3adf, 2, mov esi, dword [eax] ; VA=00634AF8
c3_at 0x3ae1, 3, call dword [byte esi + 0x30] ; VA=00634AFA
c3_at 0x3ae4, 5, mov ecx, strict dword 0x64ba74 ; VA=00634AFD
c3_at 0x3ae9, 5, mov edx, strict dword 0x63da68 ; VA=00634B02
c3_at 0x3aee, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634B07
c3_at 0x3af0, 2, mov esi, dword [eax] ; VA=00634B09
c3_at 0x3af2, 3, call dword [byte esi + 0x30] ; VA=00634B0B
c3_at 0x3af5, 5, mov ecx, strict dword 0x64baac ; VA=00634B0E
c3_at 0x3afa, 5, mov edx, strict dword 0x63dac0 ; VA=00634B13
c3_at 0x3aff, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634B18
c3_at 0x3b01, 2, mov esi, dword [eax] ; VA=00634B1A
c3_at 0x3b03, 3, call dword [byte esi + 0x30] ; VA=00634B1C
c3_at 0x3b06, 5, mov ecx, strict dword 0x64bad4 ; VA=00634B1F
c3_at 0x3b0b, 5, mov edx, strict dword 0x63db0c ; VA=00634B24
c3_at 0x3b10, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634B29
c3_at 0x3b12, 2, mov esi, dword [eax] ; VA=00634B2B
c3_at 0x3b14, 3, call dword [byte esi + 0x30] ; VA=00634B2D
c3_at 0x3b17, 5, mov ecx, strict dword 0x64bc24 ; VA=00634B30
c3_at 0x3b1c, 5, mov edx, strict dword 0x63db70 ; VA=00634B35
c3_at 0x3b21, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634B3A
c3_at 0x3b23, 2, mov esi, dword [eax] ; VA=00634B3C
c3_at 0x3b25, 3, call dword [byte esi + 0x30] ; VA=00634B3E
c3_at 0x3b28, 5, mov ecx, strict dword 0x64bc40 ; VA=00634B41
c3_at 0x3b2d, 5, mov edx, strict dword 0x63dbd8 ; VA=00634B46
c3_at 0x3b32, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634B4B
c3_at 0x3b34, 2, mov esi, dword [eax] ; VA=00634B4D
c3_at 0x3b36, 3, call dword [byte esi + 0x30] ; VA=00634B4F
c3_at 0x3b39, 5, mov ecx, strict dword 0x64bc64 ; VA=00634B52
c3_at 0x3b3e, 5, mov edx, strict dword 0x63dc10 ; VA=00634B57
c3_at 0x3b43, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634B5C
c3_at 0x3b45, 2, mov esi, dword [eax] ; VA=00634B5E
c3_at 0x3b47, 3, call dword [byte esi + 0x30] ; VA=00634B60
c3_at 0x3b4a, 5, mov ecx, strict dword 0x64bd34 ; VA=00634B63
c3_at 0x3b4f, 5, mov edx, strict dword 0x63dc88 ; VA=00634B68
c3_at 0x3b54, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634B6D
c3_at 0x3b56, 2, mov esi, dword [eax] ; VA=00634B6F
c3_at 0x3b58, 3, call dword [byte esi + 0x30] ; VA=00634B71
c3_at 0x3b5b, 5, mov ecx, strict dword 0x64bd58 ; VA=00634B74
c3_at 0x3b60, 5, mov edx, strict dword 0x63dcd8 ; VA=00634B79
c3_at 0x3b65, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634B7E
c3_at 0x3b67, 2, mov esi, dword [eax] ; VA=00634B80
c3_at 0x3b69, 3, call dword [byte esi + 0x30] ; VA=00634B82
c3_at 0x3b6c, 5, mov ecx, strict dword 0x64bd80 ; VA=00634B85
c3_at 0x3b71, 5, mov edx, strict dword 0x63dd3c ; VA=00634B8A
c3_at 0x3b76, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634B8F
c3_at 0x3b78, 2, mov esi, dword [eax] ; VA=00634B91
c3_at 0x3b7a, 3, call dword [byte esi + 0x30] ; VA=00634B93
c3_at 0x3b7d, 5, mov ecx, strict dword 0x64bdb0 ; VA=00634B96
c3_at 0x3b82, 5, mov edx, strict dword 0x63ddbc ; VA=00634B9B
c3_at 0x3b87, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634BA0
c3_at 0x3b89, 2, mov esi, dword [eax] ; VA=00634BA2
c3_at 0x3b8b, 3, call dword [byte esi + 0x30] ; VA=00634BA4
c3_at 0x3b8e, 5, mov ecx, strict dword 0x64bddc ; VA=00634BA7
c3_at 0x3b93, 5, mov edx, strict dword 0x63de28 ; VA=00634BAC
c3_at 0x3b98, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634BB1
c3_at 0x3b9a, 2, mov esi, dword [eax] ; VA=00634BB3
c3_at 0x3b9c, 3, call dword [byte esi + 0x30] ; VA=00634BB5
c3_at 0x3b9f, 5, mov ecx, strict dword 0x64be04 ; VA=00634BB8
c3_at 0x3ba4, 5, mov edx, strict dword 0x63de60 ; VA=00634BBD
c3_at 0x3ba9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634BC2
c3_at 0x3bab, 2, mov esi, dword [eax] ; VA=00634BC4
c3_at 0x3bad, 3, call dword [byte esi + 0x30] ; VA=00634BC6
c3_at 0x3bb0, 5, mov ecx, strict dword 0x64be2c ; VA=00634BC9
c3_at 0x3bb5, 5, mov edx, strict dword 0x63deb0 ; VA=00634BCE
c3_at 0x3bba, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634BD3
c3_at 0x3bbc, 2, mov esi, dword [eax] ; VA=00634BD5
c3_at 0x3bbe, 3, call dword [byte esi + 0x30] ; VA=00634BD7
c3_at 0x3bc1, 5, mov ecx, strict dword 0x64be54 ; VA=00634BDA
c3_at 0x3bc6, 5, mov edx, strict dword 0x63deec ; VA=00634BDF
c3_at 0x3bcb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634BE4
c3_at 0x3bcd, 2, mov esi, dword [eax] ; VA=00634BE6
c3_at 0x3bcf, 3, call dword [byte esi + 0x30] ; VA=00634BE8
c3_at 0x3bd2, 5, mov ecx, strict dword 0x64be7c ; VA=00634BEB
c3_at 0x3bd7, 5, mov edx, strict dword 0x63df40 ; VA=00634BF0
c3_at 0x3bdc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634BF5
c3_at 0x3bde, 2, mov esi, dword [eax] ; VA=00634BF7
c3_at 0x3be0, 3, call dword [byte esi + 0x30] ; VA=00634BF9
c3_at 0x3be3, 5, mov ecx, strict dword 0x64bec0 ; VA=00634BFC
c3_at 0x3be8, 5, mov edx, strict dword 0x63dfa4 ; VA=00634C01
c3_at 0x3bed, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634C06
c3_at 0x3bef, 2, mov esi, dword [eax] ; VA=00634C08
c3_at 0x3bf1, 3, call dword [byte esi + 0x30] ; VA=00634C0A
c3_at 0x3bf4, 5, mov ecx, strict dword 0x64bf00 ; VA=00634C0D
c3_at 0x3bf9, 5, mov edx, strict dword 0x63e008 ; VA=00634C12
c3_at 0x3bfe, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634C17
c3_at 0x3c00, 2, mov esi, dword [eax] ; VA=00634C19
c3_at 0x3c02, 3, call dword [byte esi + 0x30] ; VA=00634C1B
c3_at 0x3c05, 5, mov ecx, strict dword 0x64bf40 ; VA=00634C1E
c3_at 0x3c0a, 5, mov edx, strict dword 0x63e06c ; VA=00634C23
c3_at 0x3c0f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634C28
c3_at 0x3c11, 2, mov esi, dword [eax] ; VA=00634C2A
c3_at 0x3c13, 3, call dword [byte esi + 0x30] ; VA=00634C2C
c3_at 0x3c16, 5, mov ecx, strict dword 0x64bf84 ; VA=00634C2F
c3_at 0x3c1b, 5, mov edx, strict dword 0x63e0d8 ; VA=00634C34
c3_at 0x3c20, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634C39
c3_at 0x3c22, 2, mov esi, dword [eax] ; VA=00634C3B
c3_at 0x3c24, 3, call dword [byte esi + 0x30] ; VA=00634C3D
c3_at 0x3c27, 5, mov ecx, strict dword 0x64bfc8 ; VA=00634C40
c3_at 0x3c2c, 5, mov edx, strict dword 0x63e144 ; VA=00634C45
c3_at 0x3c31, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634C4A
c3_at 0x3c33, 2, mov esi, dword [eax] ; VA=00634C4C
c3_at 0x3c35, 3, call dword [byte esi + 0x30] ; VA=00634C4E
c3_at 0x3c38, 5, mov ecx, strict dword 0x64c00c ; VA=00634C51
c3_at 0x3c3d, 5, mov edx, strict dword 0x63e1b0 ; VA=00634C56
c3_at 0x3c42, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634C5B
c3_at 0x3c44, 2, mov esi, dword [eax] ; VA=00634C5D
c3_at 0x3c46, 3, call dword [byte esi + 0x30] ; VA=00634C5F
c3_at 0x3c49, 5, mov ecx, strict dword 0x64c09c ; VA=00634C62
c3_at 0x3c4e, 5, mov edx, strict dword 0x63e208 ; VA=00634C67
c3_at 0x3c53, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634C6C
c3_at 0x3c55, 2, mov esi, dword [eax] ; VA=00634C6E
c3_at 0x3c57, 3, call dword [byte esi + 0x30] ; VA=00634C70
c3_at 0x3c5a, 5, mov ecx, strict dword 0x64c12c ; VA=00634C73
c3_at 0x3c5f, 5, mov edx, strict dword 0x63e278 ; VA=00634C78
c3_at 0x3c64, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634C7D
c3_at 0x3c66, 2, mov esi, dword [eax] ; VA=00634C7F
c3_at 0x3c68, 3, call dword [byte esi + 0x30] ; VA=00634C81
c3_at 0x3c6b, 5, mov ecx, strict dword 0x64c170 ; VA=00634C84
c3_at 0x3c70, 5, mov edx, strict dword 0x63e2e4 ; VA=00634C89
c3_at 0x3c75, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634C8E
c3_at 0x3c77, 2, mov esi, dword [eax] ; VA=00634C90
c3_at 0x3c79, 3, call dword [byte esi + 0x30] ; VA=00634C92
c3_at 0x3c7c, 5, mov ecx, strict dword 0x64c1b4 ; VA=00634C95
c3_at 0x3c81, 5, mov edx, strict dword 0x63e33c ; VA=00634C9A
c3_at 0x3c86, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634C9F
c3_at 0x3c88, 2, mov esi, dword [eax] ; VA=00634CA1
c3_at 0x3c8a, 3, call dword [byte esi + 0x30] ; VA=00634CA3
c3_at 0x3c8d, 5, mov ecx, strict dword 0x64c1f4 ; VA=00634CA6
c3_at 0x3c92, 5, mov edx, strict dword 0x63e3a4 ; VA=00634CAB
c3_at 0x3c97, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634CB0
c3_at 0x3c99, 2, mov esi, dword [eax] ; VA=00634CB2
c3_at 0x3c9b, 3, call dword [byte esi + 0x30] ; VA=00634CB4
c3_at 0x3c9e, 5, mov ecx, strict dword 0x64c238 ; VA=00634CB7
c3_at 0x3ca3, 5, mov edx, strict dword 0x63e3f8 ; VA=00634CBC
c3_at 0x3ca8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634CC1
c3_at 0x3caa, 2, mov esi, dword [eax] ; VA=00634CC3
c3_at 0x3cac, 3, call dword [byte esi + 0x30] ; VA=00634CC5
c3_at 0x3caf, 5, mov ecx, strict dword 0x64c274 ; VA=00634CC8
c3_at 0x3cb4, 5, mov edx, strict dword 0x63e460 ; VA=00634CCD
c3_at 0x3cb9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634CD2
c3_at 0x3cbb, 2, mov esi, dword [eax] ; VA=00634CD4
c3_at 0x3cbd, 3, call dword [byte esi + 0x30] ; VA=00634CD6
c3_at 0x3cc0, 5, mov ecx, strict dword 0x64c2b0 ; VA=00634CD9
c3_at 0x3cc5, 5, mov edx, strict dword 0x63e4c0 ; VA=00634CDE
c3_at 0x3cca, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634CE3
c3_at 0x3ccc, 2, mov esi, dword [eax] ; VA=00634CE5
c3_at 0x3cce, 3, call dword [byte esi + 0x30] ; VA=00634CE7
c3_at 0x3cd1, 5, mov ecx, strict dword 0x64c2ec ; VA=00634CEA
c3_at 0x3cd6, 5, mov edx, strict dword 0x63e528 ; VA=00634CEF
c3_at 0x3cdb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634CF4
c3_at 0x3cdd, 2, mov esi, dword [eax] ; VA=00634CF6
c3_at 0x3cdf, 3, call dword [byte esi + 0x30] ; VA=00634CF8
c3_at 0x3ce2, 5, mov ecx, strict dword 0x64c330 ; VA=00634CFB
c3_at 0x3ce7, 5, mov edx, strict dword 0x63e588 ; VA=00634D00
c3_at 0x3cec, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634D05
c3_at 0x3cee, 2, mov esi, dword [eax] ; VA=00634D07
c3_at 0x3cf0, 3, call dword [byte esi + 0x30] ; VA=00634D09
c3_at 0x3cf3, 5, mov ecx, strict dword 0x64c358 ; VA=00634D0C
c3_at 0x3cf8, 5, mov edx, strict dword 0x63e5d4 ; VA=00634D11
c3_at 0x3cfd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634D16
c3_at 0x3cff, 2, mov esi, dword [eax] ; VA=00634D18
c3_at 0x3d01, 3, call dword [byte esi + 0x30] ; VA=00634D1A
c3_at 0x3d04, 5, mov ecx, strict dword 0x64c388 ; VA=00634D1D
c3_at 0x3d09, 5, mov edx, strict dword 0x63e61c ; VA=00634D22
c3_at 0x3d0e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634D27
c3_at 0x3d10, 2, mov esi, dword [eax] ; VA=00634D29
c3_at 0x3d12, 3, call dword [byte esi + 0x30] ; VA=00634D2B
c3_at 0x3d15, 5, mov ecx, strict dword 0x64c3b0 ; VA=00634D2E
c3_at 0x3d1a, 5, mov edx, strict dword 0x63e67c ; VA=00634D33
c3_at 0x3d1f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634D38
c3_at 0x3d21, 2, mov esi, dword [eax] ; VA=00634D3A
c3_at 0x3d23, 3, call dword [byte esi + 0x30] ; VA=00634D3C
c3_at 0x3d26, 5, mov ecx, strict dword 0x64c3e8 ; VA=00634D3F
c3_at 0x3d2b, 5, mov edx, strict dword 0x63e6f0 ; VA=00634D44
c3_at 0x3d30, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634D49
c3_at 0x3d32, 2, mov esi, dword [eax] ; VA=00634D4B
c3_at 0x3d34, 3, call dword [byte esi + 0x30] ; VA=00634D4D
c3_at 0x3d37, 5, mov ecx, strict dword 0x64c45c ; VA=00634D50
c3_at 0x3d3c, 5, mov edx, strict dword 0x63e758 ; VA=00634D55
c3_at 0x3d41, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634D5A
c3_at 0x3d43, 2, mov esi, dword [eax] ; VA=00634D5C
c3_at 0x3d45, 3, call dword [byte esi + 0x30] ; VA=00634D5E
c3_at 0x3d48, 5, mov ecx, strict dword 0x64c4a4 ; VA=00634D61
c3_at 0x3d4d, 5, mov edx, strict dword 0x63e7b4 ; VA=00634D66
c3_at 0x3d52, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634D6B
c3_at 0x3d54, 2, mov esi, dword [eax] ; VA=00634D6D
c3_at 0x3d56, 3, call dword [byte esi + 0x30] ; VA=00634D6F
c3_at 0x3d59, 5, mov ecx, strict dword 0x64c4ec ; VA=00634D72
c3_at 0x3d5e, 5, mov edx, strict dword 0x63e814 ; VA=00634D77
c3_at 0x3d63, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634D7C
c3_at 0x3d65, 2, mov esi, dword [eax] ; VA=00634D7E
c3_at 0x3d67, 3, call dword [byte esi + 0x30] ; VA=00634D80
c3_at 0x3d6a, 5, mov ecx, strict dword 0x64c530 ; VA=00634D83
c3_at 0x3d6f, 5, mov edx, strict dword 0x63e880 ; VA=00634D88
c3_at 0x3d74, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634D8D
c3_at 0x3d76, 2, mov esi, dword [eax] ; VA=00634D8F
c3_at 0x3d78, 3, call dword [byte esi + 0x30] ; VA=00634D91
c3_at 0x3d7b, 5, mov ecx, strict dword 0x64c574 ; VA=00634D94
c3_at 0x3d80, 5, mov edx, strict dword 0x63e8f0 ; VA=00634D99
c3_at 0x3d85, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634D9E
c3_at 0x3d87, 2, mov esi, dword [eax] ; VA=00634DA0
c3_at 0x3d89, 3, call dword [byte esi + 0x30] ; VA=00634DA2
c3_at 0x3d8c, 5, mov ecx, strict dword 0x64c5c4 ; VA=00634DA5
c3_at 0x3d91, 5, mov edx, strict dword 0x63e93c ; VA=00634DAA
c3_at 0x3d96, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634DAF
c3_at 0x3d98, 2, mov esi, dword [eax] ; VA=00634DB1
c3_at 0x3d9a, 3, call dword [byte esi + 0x30] ; VA=00634DB3
c3_at 0x3d9d, 5, mov ecx, strict dword 0x64c604 ; VA=00634DB6
c3_at 0x3da2, 5, mov edx, strict dword 0x63e984 ; VA=00634DBB
c3_at 0x3da7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634DC0
c3_at 0x3da9, 2, mov esi, dword [eax] ; VA=00634DC2
c3_at 0x3dab, 3, call dword [byte esi + 0x30] ; VA=00634DC4
c3_at 0x3dae, 5, mov ecx, strict dword 0x64c634 ; VA=00634DC7
c3_at 0x3db3, 5, mov edx, strict dword 0x63e9d4 ; VA=00634DCC
c3_at 0x3db8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634DD1
c3_at 0x3dba, 2, mov esi, dword [eax] ; VA=00634DD3
c3_at 0x3dbc, 3, call dword [byte esi + 0x30] ; VA=00634DD5
c3_at 0x3dbf, 5, mov ecx, strict dword 0x64c65c ; VA=00634DD8
c3_at 0x3dc4, 5, mov edx, strict dword 0x63ea40 ; VA=00634DDD
c3_at 0x3dc9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634DE2
c3_at 0x3dcb, 2, mov esi, dword [eax] ; VA=00634DE4
c3_at 0x3dcd, 3, call dword [byte esi + 0x30] ; VA=00634DE6
c3_at 0x3dd0, 5, mov ecx, strict dword 0x64c698 ; VA=00634DE9
c3_at 0x3dd5, 5, mov edx, strict dword 0x63ea9c ; VA=00634DEE
c3_at 0x3dda, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634DF3
c3_at 0x3ddc, 2, mov esi, dword [eax] ; VA=00634DF5
c3_at 0x3dde, 3, call dword [byte esi + 0x30] ; VA=00634DF7
c3_at 0x3de1, 5, mov ecx, strict dword 0x64c704 ; VA=00634DFA
c3_at 0x3de6, 5, mov edx, strict dword 0x63eb0c ; VA=00634DFF
c3_at 0x3deb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634E04
c3_at 0x3ded, 2, mov esi, dword [eax] ; VA=00634E06
c3_at 0x3def, 3, call dword [byte esi + 0x30] ; VA=00634E08
c3_at 0x3df2, 5, mov ecx, strict dword 0x64c754 ; VA=00634E0B
c3_at 0x3df7, 5, mov edx, strict dword 0x63eb70 ; VA=00634E10
c3_at 0x3dfc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634E15
c3_at 0x3dfe, 2, mov esi, dword [eax] ; VA=00634E17
c3_at 0x3e00, 3, call dword [byte esi + 0x30] ; VA=00634E19
c3_at 0x3e03, 5, mov ecx, strict dword 0x64c7a8 ; VA=00634E1C
c3_at 0x3e08, 5, mov edx, strict dword 0x63ebc4 ; VA=00634E21
c3_at 0x3e0d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634E26
c3_at 0x3e0f, 2, mov esi, dword [eax] ; VA=00634E28
c3_at 0x3e11, 3, call dword [byte esi + 0x30] ; VA=00634E2A
c3_at 0x3e14, 5, mov ecx, strict dword 0x64c7e4 ; VA=00634E2D
c3_at 0x3e19, 5, mov edx, strict dword 0x63ec24 ; VA=00634E32
c3_at 0x3e1e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634E37
c3_at 0x3e20, 2, mov esi, dword [eax] ; VA=00634E39
c3_at 0x3e22, 3, call dword [byte esi + 0x30] ; VA=00634E3B
c3_at 0x3e25, 5, mov ecx, strict dword 0x64c820 ; VA=00634E3E
c3_at 0x3e2a, 5, mov edx, strict dword 0x63ec84 ; VA=00634E43
c3_at 0x3e2f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634E48
c3_at 0x3e31, 2, mov esi, dword [eax] ; VA=00634E4A
c3_at 0x3e33, 3, call dword [byte esi + 0x30] ; VA=00634E4C
c3_at 0x3e36, 5, mov ecx, strict dword 0x64c85c ; VA=00634E4F
c3_at 0x3e3b, 5, mov edx, strict dword 0x63ece4 ; VA=00634E54
c3_at 0x3e40, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634E59
c3_at 0x3e42, 2, mov esi, dword [eax] ; VA=00634E5B
c3_at 0x3e44, 3, call dword [byte esi + 0x30] ; VA=00634E5D
c3_at 0x3e47, 5, mov ecx, strict dword 0x64c898 ; VA=00634E60
c3_at 0x3e4c, 5, mov edx, strict dword 0x63ed3c ; VA=00634E65
c3_at 0x3e51, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634E6A
c3_at 0x3e53, 2, mov esi, dword [eax] ; VA=00634E6C
c3_at 0x3e55, 3, call dword [byte esi + 0x30] ; VA=00634E6E
c3_at 0x3e58, 5, mov ecx, strict dword 0x64c8d4 ; VA=00634E71
c3_at 0x3e5d, 5, mov edx, strict dword 0x63ed94 ; VA=00634E76
c3_at 0x3e62, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634E7B
c3_at 0x3e64, 2, mov esi, dword [eax] ; VA=00634E7D
c3_at 0x3e66, 3, call dword [byte esi + 0x30] ; VA=00634E7F
c3_at 0x3e69, 5, mov ecx, strict dword 0x64c910 ; VA=00634E82
c3_at 0x3e6e, 5, mov edx, strict dword 0x63edec ; VA=00634E87
c3_at 0x3e73, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634E8C
c3_at 0x3e75, 2, mov esi, dword [eax] ; VA=00634E8E
c3_at 0x3e77, 3, call dword [byte esi + 0x30] ; VA=00634E90
c3_at 0x3e7a, 5, mov ecx, strict dword 0x64c95c ; VA=00634E93
c3_at 0x3e7f, 5, mov edx, strict dword 0x63ee58 ; VA=00634E98
c3_at 0x3e84, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634E9D
c3_at 0x3e86, 2, mov esi, dword [eax] ; VA=00634E9F
c3_at 0x3e88, 3, call dword [byte esi + 0x30] ; VA=00634EA1
c3_at 0x3e8b, 5, mov ecx, strict dword 0x64c9a8 ; VA=00634EA4
c3_at 0x3e90, 5, mov edx, strict dword 0x63eec8 ; VA=00634EA9
c3_at 0x3e95, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634EAE
c3_at 0x3e97, 2, mov esi, dword [eax] ; VA=00634EB0
c3_at 0x3e99, 3, call dword [byte esi + 0x30] ; VA=00634EB2
c3_at 0x3e9c, 5, mov ecx, strict dword 0x64c9f0 ; VA=00634EB5
c3_at 0x3ea1, 5, mov edx, strict dword 0x63ef44 ; VA=00634EBA
c3_at 0x3ea6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634EBF
c3_at 0x3ea8, 2, mov esi, dword [eax] ; VA=00634EC1
c3_at 0x3eaa, 3, call dword [byte esi + 0x30] ; VA=00634EC3
c3_at 0x3ead, 5, mov ecx, strict dword 0x64ca38 ; VA=00634EC6
c3_at 0x3eb2, 5, mov edx, strict dword 0x63efc4 ; VA=00634ECB
c3_at 0x3eb7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634ED0
c3_at 0x3eb9, 2, mov esi, dword [eax] ; VA=00634ED2
c3_at 0x3ebb, 3, call dword [byte esi + 0x30] ; VA=00634ED4
c3_at 0x3ebe, 5, mov ecx, strict dword 0x64ca5c ; VA=00634ED7
c3_at 0x3ec3, 5, mov edx, strict dword 0x63f008 ; VA=00634EDC
c3_at 0x3ec8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634EE1
c3_at 0x3eca, 2, mov esi, dword [eax] ; VA=00634EE3
c3_at 0x3ecc, 3, call dword [byte esi + 0x30] ; VA=00634EE5
c3_at 0x3ecf, 5, mov ecx, strict dword 0x64ca80 ; VA=00634EE8
c3_at 0x3ed4, 5, mov edx, strict dword 0x63f060 ; VA=00634EED
c3_at 0x3ed9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634EF2
c3_at 0x3edb, 2, mov esi, dword [eax] ; VA=00634EF4
c3_at 0x3edd, 3, call dword [byte esi + 0x30] ; VA=00634EF6
c3_at 0x3ee0, 5, mov ecx, strict dword 0x64caac ; VA=00634EF9
c3_at 0x3ee5, 5, mov edx, strict dword 0x63f0ac ; VA=00634EFE
c3_at 0x3eea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634F03
c3_at 0x3eec, 2, mov esi, dword [eax] ; VA=00634F05
c3_at 0x3eee, 3, call dword [byte esi + 0x30] ; VA=00634F07
c3_at 0x3ef1, 5, mov ecx, strict dword 0x64cad8 ; VA=00634F0A
c3_at 0x3ef6, 5, mov edx, strict dword 0x63f110 ; VA=00634F0F
c3_at 0x3efb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634F14
c3_at 0x3efd, 2, mov esi, dword [eax] ; VA=00634F16
c3_at 0x3eff, 3, call dword [byte esi + 0x30] ; VA=00634F18
c3_at 0x3f02, 5, mov ecx, strict dword 0x64cb18 ; VA=00634F1B
c3_at 0x3f07, 5, mov edx, strict dword 0x63f160 ; VA=00634F20
c3_at 0x3f0c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634F25
c3_at 0x3f0e, 2, mov esi, dword [eax] ; VA=00634F27
c3_at 0x3f10, 3, call dword [byte esi + 0x30] ; VA=00634F29
c3_at 0x3f13, 5, mov ecx, strict dword 0x64cb60 ; VA=00634F2C
c3_at 0x3f18, 5, mov edx, strict dword 0x63f1b8 ; VA=00634F31
c3_at 0x3f1d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634F36
c3_at 0x3f1f, 2, mov esi, dword [eax] ; VA=00634F38
c3_at 0x3f21, 3, call dword [byte esi + 0x30] ; VA=00634F3A
c3_at 0x3f24, 5, mov ecx, strict dword 0x64cbbc ; VA=00634F3D
c3_at 0x3f29, 5, mov edx, strict dword 0x63f204 ; VA=00634F42
c3_at 0x3f2e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634F47
c3_at 0x3f30, 2, mov esi, dword [eax] ; VA=00634F49
c3_at 0x3f32, 3, call dword [byte esi + 0x30] ; VA=00634F4B
c3_at 0x3f35, 5, mov ecx, strict dword 0x64cbec ; VA=00634F4E
c3_at 0x3f3a, 5, mov edx, strict dword 0x63f254 ; VA=00634F53
c3_at 0x3f3f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634F58
c3_at 0x3f41, 2, mov esi, dword [eax] ; VA=00634F5A
c3_at 0x3f43, 3, call dword [byte esi + 0x30] ; VA=00634F5C
c3_at 0x3f46, 5, mov ecx, strict dword 0x64cc0c ; VA=00634F5F
c3_at 0x3f4b, 5, mov edx, strict dword 0x63f2ac ; VA=00634F64
c3_at 0x3f50, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634F69
c3_at 0x3f52, 2, mov esi, dword [eax] ; VA=00634F6B
c3_at 0x3f54, 3, call dword [byte esi + 0x30] ; VA=00634F6D
c3_at 0x3f57, 5, mov ecx, strict dword 0x64cc30 ; VA=00634F70
c3_at 0x3f5c, 5, mov edx, strict dword 0x63f304 ; VA=00634F75
c3_at 0x3f61, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634F7A
c3_at 0x3f63, 2, mov esi, dword [eax] ; VA=00634F7C
c3_at 0x3f65, 3, call dword [byte esi + 0x30] ; VA=00634F7E
c3_at 0x3f68, 5, mov ecx, strict dword 0x64cc50 ; VA=00634F81
c3_at 0x3f6d, 5, mov edx, strict dword 0x63f35c ; VA=00634F86
c3_at 0x3f72, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634F8B
c3_at 0x3f74, 2, mov esi, dword [eax] ; VA=00634F8D
c3_at 0x3f76, 3, call dword [byte esi + 0x30] ; VA=00634F8F
c3_at 0x3f79, 5, mov ecx, strict dword 0x64cc90 ; VA=00634F92
c3_at 0x3f7e, 5, mov edx, strict dword 0x63f3a8 ; VA=00634F97
c3_at 0x3f83, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634F9C
c3_at 0x3f85, 2, mov esi, dword [eax] ; VA=00634F9E
c3_at 0x3f87, 3, call dword [byte esi + 0x30] ; VA=00634FA0
c3_at 0x3f8a, 5, mov ecx, strict dword 0x64ccc0 ; VA=00634FA3
c3_at 0x3f8f, 5, mov edx, strict dword 0x63f3fc ; VA=00634FA8
c3_at 0x3f94, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634FAD
c3_at 0x3f96, 2, mov esi, dword [eax] ; VA=00634FAF
c3_at 0x3f98, 3, call dword [byte esi + 0x30] ; VA=00634FB1
c3_at 0x3f9b, 5, mov ecx, strict dword 0x64ccfc ; VA=00634FB4
c3_at 0x3fa0, 5, mov edx, strict dword 0x63f45c ; VA=00634FB9
c3_at 0x3fa5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634FBE
c3_at 0x3fa7, 2, mov esi, dword [eax] ; VA=00634FC0
c3_at 0x3fa9, 3, call dword [byte esi + 0x30] ; VA=00634FC2
c3_at 0x3fac, 5, mov ecx, strict dword 0x64cd24 ; VA=00634FC5
c3_at 0x3fb1, 5, mov edx, strict dword 0x63f4cc ; VA=00634FCA
c3_at 0x3fb6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634FCF
c3_at 0x3fb8, 2, mov esi, dword [eax] ; VA=00634FD1
c3_at 0x3fba, 3, call dword [byte esi + 0x30] ; VA=00634FD3
c3_at 0x3fbd, 5, mov ecx, strict dword 0x64cd5c ; VA=00634FD6
c3_at 0x3fc2, 5, mov edx, strict dword 0x63f524 ; VA=00634FDB
c3_at 0x3fc7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634FE0
c3_at 0x3fc9, 2, mov esi, dword [eax] ; VA=00634FE2
c3_at 0x3fcb, 3, call dword [byte esi + 0x30] ; VA=00634FE4
c3_at 0x3fce, 5, mov ecx, strict dword 0x64cd94 ; VA=00634FE7
c3_at 0x3fd3, 5, mov edx, strict dword 0x63f57c ; VA=00634FEC
c3_at 0x3fd8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00634FF1
c3_at 0x3fda, 2, mov esi, dword [eax] ; VA=00634FF3
c3_at 0x3fdc, 3, call dword [byte esi + 0x30] ; VA=00634FF5
c3_at 0x3fdf, 5, mov ecx, strict dword 0x64cdcc ; VA=00634FF8
c3_at 0x3fe4, 5, mov edx, strict dword 0x63f5d4 ; VA=00634FFD
c3_at 0x3fe9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635002
c3_at 0x3feb, 2, mov esi, dword [eax] ; VA=00635004
c3_at 0x3fed, 3, call dword [byte esi + 0x30] ; VA=00635006
c3_at 0x3ff0, 5, mov ecx, strict dword 0x64ce00 ; VA=00635009
c3_at 0x3ff5, 5, mov edx, strict dword 0x63f614 ; VA=0063500E
c3_at 0x3ffa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635013
c3_at 0x3ffc, 2, mov esi, dword [eax] ; VA=00635015
c3_at 0x3ffe, 3, call dword [byte esi + 0x30] ; VA=00635017
c3_at 0x4001, 5, mov ecx, strict dword 0x64ce34 ; VA=0063501A
c3_at 0x4006, 5, mov edx, strict dword 0x63f654 ; VA=0063501F
c3_at 0x400b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635024
c3_at 0x400d, 2, mov esi, dword [eax] ; VA=00635026
c3_at 0x400f, 3, call dword [byte esi + 0x30] ; VA=00635028
c3_at 0x4012, 5, mov ecx, strict dword 0x64ce68 ; VA=0063502B
c3_at 0x4017, 5, mov edx, strict dword 0x63f694 ; VA=00635030
c3_at 0x401c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635035
c3_at 0x401e, 2, mov esi, dword [eax] ; VA=00635037
c3_at 0x4020, 3, call dword [byte esi + 0x30] ; VA=00635039
c3_at 0x4023, 5, mov ecx, strict dword 0x64ce98 ; VA=0063503C
c3_at 0x4028, 5, mov edx, strict dword 0x63f6f4 ; VA=00635041
c3_at 0x402d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635046
c3_at 0x402f, 2, mov esi, dword [eax] ; VA=00635048
c3_at 0x4031, 3, call dword [byte esi + 0x30] ; VA=0063504A
c3_at 0x4034, 5, mov ecx, strict dword 0x64cec8 ; VA=0063504D
c3_at 0x4039, 5, mov edx, strict dword 0x63f75c ; VA=00635052
c3_at 0x403e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635057
c3_at 0x4040, 2, mov esi, dword [eax] ; VA=00635059
c3_at 0x4042, 3, call dword [byte esi + 0x30] ; VA=0063505B
c3_at 0x4045, 5, mov ecx, strict dword 0x64cef8 ; VA=0063505E
c3_at 0x404a, 5, mov edx, strict dword 0x63f7c4 ; VA=00635063
c3_at 0x404f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635068
c3_at 0x4051, 2, mov esi, dword [eax] ; VA=0063506A
c3_at 0x4053, 3, call dword [byte esi + 0x30] ; VA=0063506C
c3_at 0x4056, 5, mov ecx, strict dword 0x64cf34 ; VA=0063506F
c3_at 0x405b, 5, mov edx, strict dword 0x63f820 ; VA=00635074
c3_at 0x4060, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635079
c3_at 0x4062, 2, mov esi, dword [eax] ; VA=0063507B
c3_at 0x4064, 3, call dword [byte esi + 0x30] ; VA=0063507D
c3_at 0x4067, 5, mov ecx, strict dword 0x64cf70 ; VA=00635080
c3_at 0x406c, 5, mov edx, strict dword 0x63f880 ; VA=00635085
c3_at 0x4071, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063508A
c3_at 0x4073, 2, mov esi, dword [eax] ; VA=0063508C
c3_at 0x4075, 3, call dword [byte esi + 0x30] ; VA=0063508E
c3_at 0x4078, 5, mov ecx, strict dword 0x64cfac ; VA=00635091
c3_at 0x407d, 5, mov edx, strict dword 0x63f8e8 ; VA=00635096
c3_at 0x4082, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063509B
c3_at 0x4084, 2, mov esi, dword [eax] ; VA=0063509D
c3_at 0x4086, 3, call dword [byte esi + 0x30] ; VA=0063509F
c3_at 0x4089, 5, mov ecx, strict dword 0x64cfe8 ; VA=006350A2
c3_at 0x408e, 5, mov edx, strict dword 0x63f948 ; VA=006350A7
c3_at 0x4093, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006350AC
c3_at 0x4095, 2, mov esi, dword [eax] ; VA=006350AE
c3_at 0x4097, 3, call dword [byte esi + 0x30] ; VA=006350B0
c3_at 0x409a, 5, mov ecx, strict dword 0x64d018 ; VA=006350B3
c3_at 0x409f, 5, mov edx, strict dword 0x63f9b0 ; VA=006350B8
c3_at 0x40a4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006350BD
c3_at 0x40a6, 2, mov esi, dword [eax] ; VA=006350BF
c3_at 0x40a8, 3, call dword [byte esi + 0x30] ; VA=006350C1
c3_at 0x40ab, 5, mov ecx, strict dword 0x64d048 ; VA=006350C4
c3_at 0x40b0, 5, mov edx, strict dword 0x63fa10 ; VA=006350C9
c3_at 0x40b5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006350CE
c3_at 0x40b7, 2, mov esi, dword [eax] ; VA=006350D0
c3_at 0x40b9, 3, call dword [byte esi + 0x30] ; VA=006350D2
c3_at 0x40bc, 5, mov ecx, strict dword 0x64d078 ; VA=006350D5
c3_at 0x40c1, 5, mov edx, strict dword 0x63fa78 ; VA=006350DA
c3_at 0x40c6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006350DF
c3_at 0x40c8, 2, mov esi, dword [eax] ; VA=006350E1
c3_at 0x40ca, 3, call dword [byte esi + 0x30] ; VA=006350E3
c3_at 0x40cd, 5, mov ecx, strict dword 0x64d0b4 ; VA=006350E6
c3_at 0x40d2, 5, mov edx, strict dword 0x63fad8 ; VA=006350EB
c3_at 0x40d7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006350F0
c3_at 0x40d9, 2, mov esi, dword [eax] ; VA=006350F2
c3_at 0x40db, 3, call dword [byte esi + 0x30] ; VA=006350F4
c3_at 0x40de, 5, mov ecx, strict dword 0x64d0e4 ; VA=006350F7
c3_at 0x40e3, 5, mov edx, strict dword 0x63fb44 ; VA=006350FC
c3_at 0x40e8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635101
c3_at 0x40ea, 2, mov esi, dword [eax] ; VA=00635103
c3_at 0x40ec, 3, call dword [byte esi + 0x30] ; VA=00635105
c3_at 0x40ef, 5, mov ecx, strict dword 0x64d114 ; VA=00635108
c3_at 0x40f4, 5, mov edx, strict dword 0x63fb8c ; VA=0063510D
c3_at 0x40f9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635112
c3_at 0x40fb, 2, mov esi, dword [eax] ; VA=00635114
c3_at 0x40fd, 3, call dword [byte esi + 0x30] ; VA=00635116
c3_at 0x4100, 5, mov ecx, strict dword 0x64d144 ; VA=00635119
c3_at 0x4105, 5, mov edx, strict dword 0x63fbdc ; VA=0063511E
c3_at 0x410a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635123
c3_at 0x410c, 2, mov esi, dword [eax] ; VA=00635125
c3_at 0x410e, 3, call dword [byte esi + 0x30] ; VA=00635127
c3_at 0x4111, 5, mov ecx, strict dword 0x64d174 ; VA=0063512A
c3_at 0x4116, 5, mov edx, strict dword 0x63fc2c ; VA=0063512F
c3_at 0x411b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635134
c3_at 0x411d, 2, mov esi, dword [eax] ; VA=00635136
c3_at 0x411f, 3, call dword [byte esi + 0x30] ; VA=00635138
c3_at 0x4122, 5, mov ecx, strict dword 0x64d1b0 ; VA=0063513B
c3_at 0x4127, 5, mov edx, strict dword 0x63fc70 ; VA=00635140
c3_at 0x412c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635145
c3_at 0x412e, 2, mov esi, dword [eax] ; VA=00635147
c3_at 0x4130, 3, call dword [byte esi + 0x30] ; VA=00635149
c3_at 0x4133, 5, mov ecx, strict dword 0x64d1f4 ; VA=0063514C
c3_at 0x4138, 5, mov edx, strict dword 0x63fcb8 ; VA=00635151
c3_at 0x413d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635156
c3_at 0x413f, 2, mov esi, dword [eax] ; VA=00635158
c3_at 0x4141, 3, call dword [byte esi + 0x30] ; VA=0063515A
c3_at 0x4144, 5, mov ecx, strict dword 0x64d238 ; VA=0063515D
c3_at 0x4149, 5, mov edx, strict dword 0x63fd08 ; VA=00635162
c3_at 0x414e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635167
c3_at 0x4150, 2, mov esi, dword [eax] ; VA=00635169
c3_at 0x4152, 3, call dword [byte esi + 0x30] ; VA=0063516B
c3_at 0x4155, 5, mov ecx, strict dword 0x64d274 ; VA=0063516E
c3_at 0x415a, 5, mov edx, strict dword 0x63fd50 ; VA=00635173
c3_at 0x415f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635178
c3_at 0x4161, 2, mov esi, dword [eax] ; VA=0063517A
c3_at 0x4163, 3, call dword [byte esi + 0x30] ; VA=0063517C
c3_at 0x4166, 5, mov ecx, strict dword 0x64d2a4 ; VA=0063517F
c3_at 0x416b, 5, mov edx, strict dword 0x63fda0 ; VA=00635184
c3_at 0x4170, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635189
c3_at 0x4172, 2, mov esi, dword [eax] ; VA=0063518B
c3_at 0x4174, 3, call dword [byte esi + 0x30] ; VA=0063518D
c3_at 0x4177, 5, mov ecx, strict dword 0x64d2d4 ; VA=00635190
c3_at 0x417c, 5, mov edx, strict dword 0x63fde8 ; VA=00635195
c3_at 0x4181, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063519A
c3_at 0x4183, 2, mov esi, dword [eax] ; VA=0063519C
c3_at 0x4185, 3, call dword [byte esi + 0x30] ; VA=0063519E
c3_at 0x4188, 5, mov ecx, strict dword 0x64d304 ; VA=006351A1
c3_at 0x418d, 5, mov edx, strict dword 0x63fe38 ; VA=006351A6
c3_at 0x4192, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006351AB
c3_at 0x4194, 2, mov esi, dword [eax] ; VA=006351AD
c3_at 0x4196, 3, call dword [byte esi + 0x30] ; VA=006351AF
c3_at 0x4199, 5, mov ecx, strict dword 0x64d340 ; VA=006351B2
c3_at 0x419e, 5, mov edx, strict dword 0x63fe7c ; VA=006351B7
c3_at 0x41a3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006351BC
c3_at 0x41a5, 2, mov esi, dword [eax] ; VA=006351BE
c3_at 0x41a7, 3, call dword [byte esi + 0x30] ; VA=006351C0
c3_at 0x41aa, 5, mov ecx, strict dword 0x64d370 ; VA=006351C3
c3_at 0x41af, 5, mov edx, strict dword 0x63fecc ; VA=006351C8
c3_at 0x41b4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006351CD
c3_at 0x41b6, 2, mov esi, dword [eax] ; VA=006351CF
c3_at 0x41b8, 3, call dword [byte esi + 0x30] ; VA=006351D1
c3_at 0x41bb, 5, mov ecx, strict dword 0x64d3a4 ; VA=006351D4
c3_at 0x41c0, 5, mov edx, strict dword 0x63ff0c ; VA=006351D9
c3_at 0x41c5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006351DE
c3_at 0x41c7, 2, mov esi, dword [eax] ; VA=006351E0
c3_at 0x41c9, 3, call dword [byte esi + 0x30] ; VA=006351E2
c3_at 0x41cc, 5, mov ecx, strict dword 0x64d3cc ; VA=006351E5
c3_at 0x41d1, 5, mov edx, strict dword 0x63ff58 ; VA=006351EA
c3_at 0x41d6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006351EF
c3_at 0x41d8, 2, mov esi, dword [eax] ; VA=006351F1
c3_at 0x41da, 3, call dword [byte esi + 0x30] ; VA=006351F3
c3_at 0x41dd, 5, mov ecx, strict dword 0x64d400 ; VA=006351F6
c3_at 0x41e2, 5, mov edx, strict dword 0x63ffac ; VA=006351FB
c3_at 0x41e7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635200
c3_at 0x41e9, 2, mov esi, dword [eax] ; VA=00635202
c3_at 0x41eb, 3, call dword [byte esi + 0x30] ; VA=00635204
c3_at 0x41ee, 5, mov ecx, strict dword 0x64d420 ; VA=00635207
c3_at 0x41f3, 5, mov edx, strict dword 0x640014 ; VA=0063520C
c3_at 0x41f8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635211
c3_at 0x41fa, 2, mov esi, dword [eax] ; VA=00635213
c3_at 0x41fc, 3, call dword [byte esi + 0x30] ; VA=00635215
c3_at 0x41ff, 5, mov ecx, strict dword 0x64d454 ; VA=00635218
c3_at 0x4204, 5, mov edx, strict dword 0x640054 ; VA=0063521D
c3_at 0x4209, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635222
c3_at 0x420b, 2, mov esi, dword [eax] ; VA=00635224
c3_at 0x420d, 3, call dword [byte esi + 0x30] ; VA=00635226
c3_at 0x4210, 5, mov ecx, strict dword 0x64d47c ; VA=00635229
c3_at 0x4215, 5, mov edx, strict dword 0x6400a4 ; VA=0063522E
c3_at 0x421a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635233
c3_at 0x421c, 2, mov esi, dword [eax] ; VA=00635235
c3_at 0x421e, 3, call dword [byte esi + 0x30] ; VA=00635237
c3_at 0x4221, 5, mov ecx, strict dword 0x64d4b0 ; VA=0063523A
c3_at 0x4226, 5, mov edx, strict dword 0x6400fc ; VA=0063523F
c3_at 0x422b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635244
c3_at 0x422d, 2, mov esi, dword [eax] ; VA=00635246
c3_at 0x422f, 3, call dword [byte esi + 0x30] ; VA=00635248
c3_at 0x4232, 5, mov ecx, strict dword 0x64d4d0 ; VA=0063524B
c3_at 0x4237, 5, mov edx, strict dword 0x640164 ; VA=00635250
c3_at 0x423c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635255
c3_at 0x423e, 2, mov esi, dword [eax] ; VA=00635257
c3_at 0x4240, 3, call dword [byte esi + 0x30] ; VA=00635259
c3_at 0x4243, 5, mov ecx, strict dword 0x64d4f8 ; VA=0063525C
c3_at 0x4248, 5, mov edx, strict dword 0x6401a4 ; VA=00635261
c3_at 0x424d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635266
c3_at 0x424f, 2, mov esi, dword [eax] ; VA=00635268
c3_at 0x4251, 3, call dword [byte esi + 0x30] ; VA=0063526A
c3_at 0x4254, 5, mov ecx, strict dword 0x64d520 ; VA=0063526D
c3_at 0x4259, 5, mov edx, strict dword 0x6401e8 ; VA=00635272
c3_at 0x425e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635277
c3_at 0x4260, 2, mov esi, dword [eax] ; VA=00635279
c3_at 0x4262, 3, call dword [byte esi + 0x30] ; VA=0063527B
c3_at 0x4265, 5, mov ecx, strict dword 0x64d550 ; VA=0063527E
c3_at 0x426a, 5, mov edx, strict dword 0x64023c ; VA=00635283
c3_at 0x426f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635288
c3_at 0x4271, 2, mov esi, dword [eax] ; VA=0063528A
c3_at 0x4273, 3, call dword [byte esi + 0x30] ; VA=0063528C
c3_at 0x4276, 5, mov ecx, strict dword 0x64d570 ; VA=0063528F
c3_at 0x427b, 5, mov edx, strict dword 0x640294 ; VA=00635294
c3_at 0x4280, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635299
c3_at 0x4282, 2, mov esi, dword [eax] ; VA=0063529B
c3_at 0x4284, 3, call dword [byte esi + 0x30] ; VA=0063529D
c3_at 0x4287, 5, mov ecx, strict dword 0x64d59c ; VA=006352A0
c3_at 0x428c, 5, mov edx, strict dword 0x6402e4 ; VA=006352A5
c3_at 0x4291, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006352AA
c3_at 0x4293, 2, mov esi, dword [eax] ; VA=006352AC
c3_at 0x4295, 3, call dword [byte esi + 0x30] ; VA=006352AE
c3_at 0x4298, 5, mov ecx, strict dword 0x64d5c4 ; VA=006352B1
c3_at 0x429d, 5, mov edx, strict dword 0x64031c ; VA=006352B6
c3_at 0x42a2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006352BB
c3_at 0x42a4, 2, mov esi, dword [eax] ; VA=006352BD
c3_at 0x42a6, 3, call dword [byte esi + 0x30] ; VA=006352BF
c3_at 0x42a9, 5, mov ecx, strict dword 0x64d5f0 ; VA=006352C2
c3_at 0x42ae, 5, mov edx, strict dword 0x640370 ; VA=006352C7
c3_at 0x42b3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006352CC
c3_at 0x42b5, 2, mov esi, dword [eax] ; VA=006352CE
c3_at 0x42b7, 3, call dword [byte esi + 0x30] ; VA=006352D0
c3_at 0x42ba, 5, mov ecx, strict dword 0x64d61c ; VA=006352D3
c3_at 0x42bf, 5, mov edx, strict dword 0x6403ac ; VA=006352D8
c3_at 0x42c4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006352DD
c3_at 0x42c6, 2, mov esi, dword [eax] ; VA=006352DF
c3_at 0x42c8, 3, call dword [byte esi + 0x30] ; VA=006352E1
c3_at 0x42cb, 5, mov ecx, strict dword 0x64d640 ; VA=006352E4
c3_at 0x42d0, 5, mov edx, strict dword 0x6403fc ; VA=006352E9
c3_at 0x42d5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006352EE
c3_at 0x42d7, 2, mov esi, dword [eax] ; VA=006352F0
c3_at 0x42d9, 3, call dword [byte esi + 0x30] ; VA=006352F2
c3_at 0x42dc, 5, mov ecx, strict dword 0x64d664 ; VA=006352F5
c3_at 0x42e1, 5, mov edx, strict dword 0x640440 ; VA=006352FA
c3_at 0x42e6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006352FF
c3_at 0x42e8, 2, mov esi, dword [eax] ; VA=00635301
c3_at 0x42ea, 3, call dword [byte esi + 0x30] ; VA=00635303
c3_at 0x42ed, 5, mov ecx, strict dword 0x64d688 ; VA=00635306
c3_at 0x42f2, 5, mov edx, strict dword 0x640498 ; VA=0063530B
c3_at 0x42f7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635310
c3_at 0x42f9, 2, mov esi, dword [eax] ; VA=00635312
c3_at 0x42fb, 3, call dword [byte esi + 0x30] ; VA=00635314
c3_at 0x42fe, 5, mov ecx, strict dword 0x64d6b8 ; VA=00635317
c3_at 0x4303, 5, mov edx, strict dword 0x6404f4 ; VA=0063531C
c3_at 0x4308, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635321
c3_at 0x430a, 2, mov esi, dword [eax] ; VA=00635323
c3_at 0x430c, 3, call dword [byte esi + 0x30] ; VA=00635325
c3_at 0x430f, 5, mov ecx, strict dword 0x64d6e8 ; VA=00635328
c3_at 0x4314, 5, mov edx, strict dword 0x640530 ; VA=0063532D
c3_at 0x4319, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635332
c3_at 0x431b, 2, mov esi, dword [eax] ; VA=00635334
c3_at 0x431d, 3, call dword [byte esi + 0x30] ; VA=00635336
c3_at 0x4320, 5, mov ecx, strict dword 0x64d718 ; VA=00635339
c3_at 0x4325, 5, mov edx, strict dword 0x640584 ; VA=0063533E
c3_at 0x432a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635343
c3_at 0x432c, 2, mov esi, dword [eax] ; VA=00635345
c3_at 0x432e, 3, call dword [byte esi + 0x30] ; VA=00635347
c3_at 0x4331, 5, mov ecx, strict dword 0x64d738 ; VA=0063534A
c3_at 0x4336, 5, mov edx, strict dword 0x6405d0 ; VA=0063534F
c3_at 0x433b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635354
c3_at 0x433d, 2, mov esi, dword [eax] ; VA=00635356
c3_at 0x433f, 3, call dword [byte esi + 0x30] ; VA=00635358
c3_at 0x4342, 5, mov ecx, strict dword 0x64d758 ; VA=0063535B
c3_at 0x4347, 5, mov edx, strict dword 0x640624 ; VA=00635360
c3_at 0x434c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635365
c3_at 0x434e, 2, mov esi, dword [eax] ; VA=00635367
c3_at 0x4350, 3, call dword [byte esi + 0x30] ; VA=00635369
c3_at 0x4353, 5, mov ecx, strict dword 0x64d804 ; VA=0063536C
c3_at 0x4358, 5, mov edx, strict dword 0x640688 ; VA=00635371
c3_at 0x435d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635376
c3_at 0x435f, 2, mov esi, dword [eax] ; VA=00635378
c3_at 0x4361, 3, call dword [byte esi + 0x30] ; VA=0063537A
c3_at 0x4364, 5, mov ecx, strict dword 0x64d82c ; VA=0063537D
c3_at 0x4369, 5, mov edx, strict dword 0x6406c4 ; VA=00635382
c3_at 0x436e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635387
c3_at 0x4370, 2, mov esi, dword [eax] ; VA=00635389
c3_at 0x4372, 3, call dword [byte esi + 0x30] ; VA=0063538B
c3_at 0x4375, 5, mov ecx, strict dword 0x64d84c ; VA=0063538E
c3_at 0x437a, 5, mov edx, strict dword 0x6406f8 ; VA=00635393
c3_at 0x437f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635398
c3_at 0x4381, 2, mov esi, dword [eax] ; VA=0063539A
c3_at 0x4383, 3, call dword [byte esi + 0x30] ; VA=0063539C
c3_at 0x4386, 5, mov ecx, strict dword 0x64d874 ; VA=0063539F
c3_at 0x438b, 5, mov edx, strict dword 0x640738 ; VA=006353A4
c3_at 0x4390, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006353A9
c3_at 0x4392, 2, mov esi, dword [eax] ; VA=006353AB
c3_at 0x4394, 3, call dword [byte esi + 0x30] ; VA=006353AD
c3_at 0x4397, 5, mov ecx, strict dword 0x64d8a4 ; VA=006353B0
c3_at 0x439c, 5, mov edx, strict dword 0x64078c ; VA=006353B5
c3_at 0x43a1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006353BA
c3_at 0x43a3, 2, mov esi, dword [eax] ; VA=006353BC
c3_at 0x43a5, 3, call dword [byte esi + 0x30] ; VA=006353BE
c3_at 0x43a8, 5, mov ecx, strict dword 0x64d8cc ; VA=006353C1
c3_at 0x43ad, 5, mov edx, strict dword 0x6407e4 ; VA=006353C6
c3_at 0x43b2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006353CB
c3_at 0x43b4, 2, mov esi, dword [eax] ; VA=006353CD
c3_at 0x43b6, 3, call dword [byte esi + 0x30] ; VA=006353CF
c3_at 0x43b9, 5, mov ecx, strict dword 0x64d8f4 ; VA=006353D2
c3_at 0x43be, 5, mov edx, strict dword 0x640850 ; VA=006353D7
c3_at 0x43c3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006353DC
c3_at 0x43c5, 2, mov esi, dword [eax] ; VA=006353DE
c3_at 0x43c7, 3, call dword [byte esi + 0x30] ; VA=006353E0
c3_at 0x43ca, 5, mov ecx, strict dword 0x64d91c ; VA=006353E3
c3_at 0x43cf, 5, mov edx, strict dword 0x640898 ; VA=006353E8
c3_at 0x43d4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006353ED
c3_at 0x43d6, 2, mov esi, dword [eax] ; VA=006353EF
c3_at 0x43d8, 3, call dword [byte esi + 0x30] ; VA=006353F1
c3_at 0x43db, 5, mov ecx, strict dword 0x64d944 ; VA=006353F4
c3_at 0x43e0, 5, mov edx, strict dword 0x6408f4 ; VA=006353F9
c3_at 0x43e5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006353FE
c3_at 0x43e7, 2, mov esi, dword [eax] ; VA=00635400
c3_at 0x43e9, 3, call dword [byte esi + 0x30] ; VA=00635402
c3_at 0x43ec, 5, mov ecx, strict dword 0x64d96c ; VA=00635405
c3_at 0x43f1, 5, mov edx, strict dword 0x640930 ; VA=0063540A
c3_at 0x43f6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063540F
c3_at 0x43f8, 2, mov esi, dword [eax] ; VA=00635411
c3_at 0x43fa, 3, call dword [byte esi + 0x30] ; VA=00635413
c3_at 0x43fd, 5, mov ecx, strict dword 0x64d994 ; VA=00635416
c3_at 0x4402, 5, mov edx, strict dword 0x640984 ; VA=0063541B
c3_at 0x4407, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635420
c3_at 0x4409, 2, mov esi, dword [eax] ; VA=00635422
c3_at 0x440b, 3, call dword [byte esi + 0x30] ; VA=00635424
c3_at 0x440e, 5, mov ecx, strict dword 0x64d9b8 ; VA=00635427
c3_at 0x4413, 5, mov edx, strict dword 0x6409dc ; VA=0063542C
c3_at 0x4418, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635431
c3_at 0x441a, 2, mov esi, dword [eax] ; VA=00635433
c3_at 0x441c, 3, call dword [byte esi + 0x30] ; VA=00635435
c3_at 0x441f, 5, mov ecx, strict dword 0x64d9e4 ; VA=00635438
c3_at 0x4424, 5, mov edx, strict dword 0x640a20 ; VA=0063543D
c3_at 0x4429, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635442
c3_at 0x442b, 2, mov esi, dword [eax] ; VA=00635444
c3_at 0x442d, 3, call dword [byte esi + 0x30] ; VA=00635446
c3_at 0x4430, 5, mov ecx, strict dword 0x64da78 ; VA=00635449
c3_at 0x4435, 5, mov edx, strict dword 0x640a74 ; VA=0063544E
c3_at 0x443a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635453
c3_at 0x443c, 2, mov esi, dword [eax] ; VA=00635455
c3_at 0x443e, 3, call dword [byte esi + 0x30] ; VA=00635457
c3_at 0x4441, 5, mov ecx, strict dword 0x64da04 ; VA=0063545A
c3_at 0x4446, 5, mov edx, strict dword 0x640ae8 ; VA=0063545F
c3_at 0x444b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635464
c3_at 0x444d, 2, mov esi, dword [eax] ; VA=00635466
c3_at 0x444f, 3, call dword [byte esi + 0x30] ; VA=00635468
c3_at 0x4452, 5, mov ecx, strict dword 0x64daf8 ; VA=0063546B
c3_at 0x4457, 5, mov edx, strict dword 0x640b74 ; VA=00635470
c3_at 0x445c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635475
c3_at 0x445e, 2, mov esi, dword [eax] ; VA=00635477
c3_at 0x4460, 3, call dword [byte esi + 0x30] ; VA=00635479
c3_at 0x4463, 5, mov ecx, strict dword 0x64db1c ; VA=0063547C
c3_at 0x4468, 5, mov edx, strict dword 0x640bac ; VA=00635481
c3_at 0x446d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635486
c3_at 0x446f, 2, mov esi, dword [eax] ; VA=00635488
c3_at 0x4471, 3, call dword [byte esi + 0x30] ; VA=0063548A
c3_at 0x4474, 5, mov ecx, strict dword 0x64db44 ; VA=0063548D
c3_at 0x4479, 5, mov edx, strict dword 0x640bf0 ; VA=00635492
c3_at 0x447e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635497
c3_at 0x4480, 2, mov esi, dword [eax] ; VA=00635499
c3_at 0x4482, 3, call dword [byte esi + 0x30] ; VA=0063549B
c3_at 0x4485, 5, mov ecx, strict dword 0x64db68 ; VA=0063549E
c3_at 0x448a, 5, mov edx, strict dword 0x640c40 ; VA=006354A3
c3_at 0x448f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006354A8
c3_at 0x4491, 2, mov esi, dword [eax] ; VA=006354AA
c3_at 0x4493, 3, call dword [byte esi + 0x30] ; VA=006354AC
c3_at 0x4496, 5, mov ecx, strict dword 0x64db88 ; VA=006354AF
c3_at 0x449b, 5, mov edx, strict dword 0x640c9c ; VA=006354B4
c3_at 0x44a0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006354B9
c3_at 0x44a2, 2, mov esi, dword [eax] ; VA=006354BB
c3_at 0x44a4, 3, call dword [byte esi + 0x30] ; VA=006354BD
c3_at 0x44a7, 5, mov ecx, strict dword 0x64dbb4 ; VA=006354C0
c3_at 0x44ac, 5, mov edx, strict dword 0x640ce8 ; VA=006354C5
c3_at 0x44b1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006354CA
c3_at 0x44b3, 2, mov esi, dword [eax] ; VA=006354CC
c3_at 0x44b5, 3, call dword [byte esi + 0x30] ; VA=006354CE
c3_at 0x44b8, 5, mov ecx, strict dword 0x64dbe8 ; VA=006354D1
c3_at 0x44bd, 5, mov edx, strict dword 0x640d44 ; VA=006354D6
c3_at 0x44c2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006354DB
c3_at 0x44c4, 2, mov esi, dword [eax] ; VA=006354DD
c3_at 0x44c6, 3, call dword [byte esi + 0x30] ; VA=006354DF
c3_at 0x44c9, 5, mov ecx, strict dword 0x64dc14 ; VA=006354E2
c3_at 0x44ce, 5, mov edx, strict dword 0x640d80 ; VA=006354E7
c3_at 0x44d3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006354EC
c3_at 0x44d5, 2, mov esi, dword [eax] ; VA=006354EE
c3_at 0x44d7, 3, call dword [byte esi + 0x30] ; VA=006354F0
c3_at 0x44da, 5, mov ecx, strict dword 0x64dc40 ; VA=006354F3
c3_at 0x44df, 5, mov edx, strict dword 0x640dd4 ; VA=006354F8
c3_at 0x44e4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006354FD
c3_at 0x44e6, 2, mov esi, dword [eax] ; VA=006354FF
c3_at 0x44e8, 3, call dword [byte esi + 0x30] ; VA=00635501
c3_at 0x44eb, 5, mov ecx, strict dword 0x64dc68 ; VA=00635504
c3_at 0x44f0, 5, mov edx, strict dword 0x640e14 ; VA=00635509
c3_at 0x44f5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063550E
c3_at 0x44f7, 2, mov esi, dword [eax] ; VA=00635510
c3_at 0x44f9, 3, call dword [byte esi + 0x30] ; VA=00635512
c3_at 0x44fc, 5, mov ecx, strict dword 0x64dc90 ; VA=00635515
c3_at 0x4501, 5, mov edx, strict dword 0x640e6c ; VA=0063551A
c3_at 0x4506, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063551F
c3_at 0x4508, 2, mov esi, dword [eax] ; VA=00635521
c3_at 0x450a, 3, call dword [byte esi + 0x30] ; VA=00635523
c3_at 0x450d, 5, mov ecx, strict dword 0x64dcb8 ; VA=00635526
c3_at 0x4512, 5, mov edx, strict dword 0x640eac ; VA=0063552B
c3_at 0x4517, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635530
c3_at 0x4519, 2, mov esi, dword [eax] ; VA=00635532
c3_at 0x451b, 3, call dword [byte esi + 0x30] ; VA=00635534
c3_at 0x451e, 5, mov ecx, strict dword 0x64dce0 ; VA=00635537
c3_at 0x4523, 5, mov edx, strict dword 0x640f04 ; VA=0063553C
c3_at 0x4528, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635541
c3_at 0x452a, 2, mov esi, dword [eax] ; VA=00635543
c3_at 0x452c, 3, call dword [byte esi + 0x30] ; VA=00635545
c3_at 0x452f, 5, mov ecx, strict dword 0x64dd04 ; VA=00635548
c3_at 0x4534, 5, mov edx, strict dword 0x640f48 ; VA=0063554D
c3_at 0x4539, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635552
c3_at 0x453b, 2, mov esi, dword [eax] ; VA=00635554
c3_at 0x453d, 3, call dword [byte esi + 0x30] ; VA=00635556
c3_at 0x4540, 5, mov ecx, strict dword 0x64dd28 ; VA=00635559
c3_at 0x4545, 5, mov edx, strict dword 0x640fa0 ; VA=0063555E
c3_at 0x454a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635563
c3_at 0x454c, 2, mov esi, dword [eax] ; VA=00635565
c3_at 0x454e, 3, call dword [byte esi + 0x30] ; VA=00635567
c3_at 0x4551, 5, mov ecx, strict dword 0x64dd4c ; VA=0063556A
c3_at 0x4556, 5, mov edx, strict dword 0x640fdc ; VA=0063556F
c3_at 0x455b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635574
c3_at 0x455d, 2, mov esi, dword [eax] ; VA=00635576
c3_at 0x455f, 3, call dword [byte esi + 0x30] ; VA=00635578
c3_at 0x4562, 5, mov ecx, strict dword 0x64dd70 ; VA=0063557B
c3_at 0x4567, 5, mov edx, strict dword 0x641030 ; VA=00635580
c3_at 0x456c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635585
c3_at 0x456e, 2, mov esi, dword [eax] ; VA=00635587
c3_at 0x4570, 3, call dword [byte esi + 0x30] ; VA=00635589
c3_at 0x4573, 5, mov ecx, strict dword 0x64dda0 ; VA=0063558C
c3_at 0x4578, 5, mov edx, strict dword 0x64106c ; VA=00635591
c3_at 0x457d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635596
c3_at 0x457f, 2, mov esi, dword [eax] ; VA=00635598
c3_at 0x4581, 3, call dword [byte esi + 0x30] ; VA=0063559A
c3_at 0x4584, 5, mov ecx, strict dword 0x64ddd0 ; VA=0063559D
c3_at 0x4589, 5, mov edx, strict dword 0x6410c0 ; VA=006355A2
c3_at 0x458e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006355A7
c3_at 0x4590, 2, mov esi, dword [eax] ; VA=006355A9
c3_at 0x4592, 3, call dword [byte esi + 0x30] ; VA=006355AB
c3_at 0x4595, 5, mov ecx, strict dword 0x64ddf4 ; VA=006355AE
c3_at 0x459a, 5, mov edx, strict dword 0x641118 ; VA=006355B3
c3_at 0x459f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006355B8
c3_at 0x45a1, 2, mov esi, dword [eax] ; VA=006355BA
c3_at 0x45a3, 3, call dword [byte esi + 0x30] ; VA=006355BC
c3_at 0x45a6, 5, mov ecx, strict dword 0x64de18 ; VA=006355BF
c3_at 0x45ab, 5, mov edx, strict dword 0x641158 ; VA=006355C4
c3_at 0x45b0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006355C9
c3_at 0x45b2, 2, mov esi, dword [eax] ; VA=006355CB
c3_at 0x45b4, 3, call dword [byte esi + 0x30] ; VA=006355CD
c3_at 0x45b7, 5, mov ecx, strict dword 0x64de3c ; VA=006355D0
c3_at 0x45bc, 5, mov edx, strict dword 0x6411b8 ; VA=006355D5
c3_at 0x45c1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006355DA
c3_at 0x45c3, 2, mov esi, dword [eax] ; VA=006355DC
c3_at 0x45c5, 3, call dword [byte esi + 0x30] ; VA=006355DE
c3_at 0x45c8, 5, mov ecx, strict dword 0x64de60 ; VA=006355E1
c3_at 0x45cd, 5, mov edx, strict dword 0x641200 ; VA=006355E6
c3_at 0x45d2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006355EB
c3_at 0x45d4, 2, mov esi, dword [eax] ; VA=006355ED
c3_at 0x45d6, 3, call dword [byte esi + 0x30] ; VA=006355EF
c3_at 0x45d9, 5, mov ecx, strict dword 0x64deac ; VA=006355F2
c3_at 0x45de, 5, mov edx, strict dword 0x64126c ; VA=006355F7
c3_at 0x45e3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006355FC
c3_at 0x45e5, 2, mov esi, dword [eax] ; VA=006355FE
c3_at 0x45e7, 3, call dword [byte esi + 0x30] ; VA=00635600
c3_at 0x45ea, 5, mov ecx, strict dword 0x64def8 ; VA=00635603
c3_at 0x45ef, 5, mov edx, strict dword 0x6412d8 ; VA=00635608
c3_at 0x45f4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063560D
c3_at 0x45f6, 2, mov esi, dword [eax] ; VA=0063560F
c3_at 0x45f8, 3, call dword [byte esi + 0x30] ; VA=00635611
c3_at 0x45fb, 5, mov ecx, strict dword 0x64df44 ; VA=00635614
c3_at 0x4600, 5, mov edx, strict dword 0x641344 ; VA=00635619
c3_at 0x4605, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063561E
c3_at 0x4607, 2, mov esi, dword [eax] ; VA=00635620
c3_at 0x4609, 3, call dword [byte esi + 0x30] ; VA=00635622
c3_at 0x460c, 5, mov ecx, strict dword 0x64df80 ; VA=00635625
c3_at 0x4611, 5, mov edx, strict dword 0x6413c8 ; VA=0063562A
c3_at 0x4616, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063562F
c3_at 0x4618, 2, mov esi, dword [eax] ; VA=00635631
c3_at 0x461a, 3, call dword [byte esi + 0x30] ; VA=00635633
c3_at 0x461d, 5, mov ecx, strict dword 0x64dfbc ; VA=00635636
c3_at 0x4622, 5, mov edx, strict dword 0x64144c ; VA=0063563B
c3_at 0x4627, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635640
c3_at 0x4629, 2, mov esi, dword [eax] ; VA=00635642
c3_at 0x462b, 3, call dword [byte esi + 0x30] ; VA=00635644
c3_at 0x462e, 5, mov ecx, strict dword 0x64e190 ; VA=00635647
c3_at 0x4633, 5, mov edx, strict dword 0x6414d0 ; VA=0063564C
c3_at 0x4638, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635651
c3_at 0x463a, 2, mov esi, dword [eax] ; VA=00635653
c3_at 0x463c, 3, call dword [byte esi + 0x30] ; VA=00635655
c3_at 0x463f, 5, mov ecx, strict dword 0x64e290 ; VA=00635658
c3_at 0x4644, 5, mov edx, strict dword 0x641528 ; VA=0063565D
c3_at 0x4649, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635662
c3_at 0x464b, 2, mov esi, dword [eax] ; VA=00635664
c3_at 0x464d, 3, call dword [byte esi + 0x30] ; VA=00635666
c3_at 0x4650, 5, mov ecx, strict dword 0x64e388 ; VA=00635669
c3_at 0x4655, 5, mov edx, strict dword 0x641598 ; VA=0063566E
c3_at 0x465a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635673
c3_at 0x465c, 2, mov esi, dword [eax] ; VA=00635675
c3_at 0x465e, 3, call dword [byte esi + 0x30] ; VA=00635677
c3_at 0x4661, 5, mov ecx, strict dword 0x64e3a8 ; VA=0063567A
c3_at 0x4666, 5, mov edx, strict dword 0x6415f0 ; VA=0063567F
c3_at 0x466b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635684
c3_at 0x466d, 2, mov esi, dword [eax] ; VA=00635686
c3_at 0x466f, 3, call dword [byte esi + 0x30] ; VA=00635688
c3_at 0x4672, 5, mov ecx, strict dword 0x64e3d0 ; VA=0063568B
c3_at 0x4677, 5, mov edx, strict dword 0x641630 ; VA=00635690
c3_at 0x467c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635695
c3_at 0x467e, 2, mov esi, dword [eax] ; VA=00635697
c3_at 0x4680, 3, call dword [byte esi + 0x30] ; VA=00635699
c3_at 0x4683, 5, mov ecx, strict dword 0x64e424 ; VA=0063569C
c3_at 0x4688, 5, mov edx, strict dword 0x641680 ; VA=006356A1
c3_at 0x468d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006356A6
c3_at 0x468f, 2, mov esi, dword [eax] ; VA=006356A8
c3_at 0x4691, 3, call dword [byte esi + 0x30] ; VA=006356AA
c3_at 0x4694, 5, mov ecx, strict dword 0x64e478 ; VA=006356AD
c3_at 0x4699, 5, mov edx, strict dword 0x641724 ; VA=006356B2
c3_at 0x469e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006356B7
c3_at 0x46a0, 2, mov esi, dword [eax] ; VA=006356B9
c3_at 0x46a2, 3, call dword [byte esi + 0x30] ; VA=006356BB
c3_at 0x46a5, 5, mov ecx, strict dword 0x64e4c4 ; VA=006356BE
c3_at 0x46aa, 5, mov edx, strict dword 0x641788 ; VA=006356C3
c3_at 0x46af, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006356C8
c3_at 0x46b1, 2, mov esi, dword [eax] ; VA=006356CA
c3_at 0x46b3, 3, call dword [byte esi + 0x30] ; VA=006356CC
c3_at 0x46b6, 5, mov ecx, strict dword 0x64e51c ; VA=006356CF
c3_at 0x46bb, 5, mov edx, strict dword 0x641810 ; VA=006356D4
c3_at 0x46c0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006356D9
c3_at 0x46c2, 2, mov esi, dword [eax] ; VA=006356DB
c3_at 0x46c4, 3, call dword [byte esi + 0x30] ; VA=006356DD
c3_at 0x46c7, 5, mov ecx, strict dword 0x64e570 ; VA=006356E0
c3_at 0x46cc, 5, mov edx, strict dword 0x6418a8 ; VA=006356E5
c3_at 0x46d1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006356EA
c3_at 0x46d3, 2, mov esi, dword [eax] ; VA=006356EC
c3_at 0x46d5, 3, call dword [byte esi + 0x30] ; VA=006356EE
c3_at 0x46d8, 5, mov ecx, strict dword 0x64e5cc ; VA=006356F1
c3_at 0x46dd, 5, mov edx, strict dword 0x641934 ; VA=006356F6
c3_at 0x46e2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006356FB
c3_at 0x46e4, 2, mov esi, dword [eax] ; VA=006356FD
c3_at 0x46e6, 3, call dword [byte esi + 0x30] ; VA=006356FF
c3_at 0x46e9, 5, mov ecx, strict dword 0x64e62c ; VA=00635702
c3_at 0x46ee, 5, mov edx, strict dword 0x6419a4 ; VA=00635707
c3_at 0x46f3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063570C
c3_at 0x46f5, 2, mov esi, dword [eax] ; VA=0063570E
c3_at 0x46f7, 3, call dword [byte esi + 0x30] ; VA=00635710
c3_at 0x46fa, 5, mov ecx, strict dword 0x64e688 ; VA=00635713
c3_at 0x46ff, 5, mov edx, strict dword 0x641a24 ; VA=00635718
c3_at 0x4704, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063571D
c3_at 0x4706, 2, mov esi, dword [eax] ; VA=0063571F
c3_at 0x4708, 3, call dword [byte esi + 0x30] ; VA=00635721
c3_at 0x470b, 5, mov ecx, strict dword 0x64e6b4 ; VA=00635724
c3_at 0x4710, 5, mov edx, strict dword 0x641a88 ; VA=00635729
c3_at 0x4715, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063572E
c3_at 0x4717, 2, mov esi, dword [eax] ; VA=00635730
c3_at 0x4719, 3, call dword [byte esi + 0x30] ; VA=00635732
c3_at 0x471c, 5, mov ecx, strict dword 0x64e6e0 ; VA=00635735
c3_at 0x4721, 5, mov edx, strict dword 0x641ae4 ; VA=0063573A
c3_at 0x4726, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063573F
c3_at 0x4728, 2, mov esi, dword [eax] ; VA=00635741
c3_at 0x472a, 3, call dword [byte esi + 0x30] ; VA=00635743
c3_at 0x472d, 5, mov ecx, strict dword 0x64e70c ; VA=00635746
c3_at 0x4732, 5, mov edx, strict dword 0x641b30 ; VA=0063574B
c3_at 0x4737, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635750
c3_at 0x4739, 2, mov esi, dword [eax] ; VA=00635752
c3_at 0x473b, 3, call dword [byte esi + 0x30] ; VA=00635754
c3_at 0x473e, 5, mov ecx, strict dword 0x64e74c ; VA=00635757
c3_at 0x4743, 5, mov edx, strict dword 0x641b90 ; VA=0063575C
c3_at 0x4748, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635761
c3_at 0x474a, 2, mov esi, dword [eax] ; VA=00635763
c3_at 0x474c, 3, call dword [byte esi + 0x30] ; VA=00635765
c3_at 0x474f, 5, mov ecx, strict dword 0x64e788 ; VA=00635768
c3_at 0x4754, 5, mov edx, strict dword 0x641c08 ; VA=0063576D
c3_at 0x4759, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635772
c3_at 0x475b, 2, mov esi, dword [eax] ; VA=00635774
c3_at 0x475d, 3, call dword [byte esi + 0x30] ; VA=00635776
c3_at 0x4760, 5, mov ecx, strict dword 0x64e8a4 ; VA=00635779
c3_at 0x4765, 5, mov edx, strict dword 0x641c94 ; VA=0063577E
c3_at 0x476a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635783
c3_at 0x476c, 2, mov esi, dword [eax] ; VA=00635785
c3_at 0x476e, 3, call dword [byte esi + 0x30] ; VA=00635787
c3_at 0x4771, 5, mov ecx, strict dword 0x64e9c4 ; VA=0063578A
c3_at 0x4776, 5, mov edx, strict dword 0x641d08 ; VA=0063578F
c3_at 0x477b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635794
c3_at 0x477d, 2, mov esi, dword [eax] ; VA=00635796
c3_at 0x477f, 3, call dword [byte esi + 0x30] ; VA=00635798
c3_at 0x4782, 5, mov ecx, strict dword 0x64eb18 ; VA=0063579B
c3_at 0x4787, 5, mov edx, strict dword 0x641d84 ; VA=006357A0
c3_at 0x478c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006357A5
c3_at 0x478e, 2, mov esi, dword [eax] ; VA=006357A7
c3_at 0x4790, 3, call dword [byte esi + 0x30] ; VA=006357A9
c3_at 0x4793, 5, mov ecx, strict dword 0x64ecb0 ; VA=006357AC
c3_at 0x4798, 5, mov edx, strict dword 0x641de8 ; VA=006357B1
c3_at 0x479d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006357B6
c3_at 0x479f, 2, mov esi, dword [eax] ; VA=006357B8
c3_at 0x47a1, 3, call dword [byte esi + 0x30] ; VA=006357BA
c3_at 0x47a4, 5, mov ecx, strict dword 0x64ece8 ; VA=006357BD
c3_at 0x47a9, 5, mov edx, strict dword 0x641e58 ; VA=006357C2
c3_at 0x47ae, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006357C7
c3_at 0x47b0, 2, mov esi, dword [eax] ; VA=006357C9
c3_at 0x47b2, 3, call dword [byte esi + 0x30] ; VA=006357CB
c3_at 0x47b5, 5, mov ecx, strict dword 0x64ed44 ; VA=006357CE
c3_at 0x47ba, 5, mov edx, strict dword 0x641ec4 ; VA=006357D3
c3_at 0x47bf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006357D8
c3_at 0x47c1, 2, mov esi, dword [eax] ; VA=006357DA
c3_at 0x47c3, 3, call dword [byte esi + 0x30] ; VA=006357DC
c3_at 0x47c6, 5, mov ecx, strict dword 0x64ed98 ; VA=006357DF
c3_at 0x47cb, 5, mov edx, strict dword 0x641f4c ; VA=006357E4
c3_at 0x47d0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006357E9
c3_at 0x47d2, 2, mov esi, dword [eax] ; VA=006357EB
c3_at 0x47d4, 3, call dword [byte esi + 0x30] ; VA=006357ED
c3_at 0x47d7, 5, mov ecx, strict dword 0x64edc4 ; VA=006357F0
c3_at 0x47dc, 5, mov edx, strict dword 0x641f88 ; VA=006357F5
c3_at 0x47e1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006357FA
c3_at 0x47e3, 2, mov esi, dword [eax] ; VA=006357FC
c3_at 0x47e5, 3, call dword [byte esi + 0x30] ; VA=006357FE
c3_at 0x47e8, 5, mov ecx, strict dword 0x64edf0 ; VA=00635801
c3_at 0x47ed, 5, mov edx, strict dword 0x641fdc ; VA=00635806
c3_at 0x47f2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063580B
c3_at 0x47f4, 2, mov esi, dword [eax] ; VA=0063580D
c3_at 0x47f6, 3, call dword [byte esi + 0x30] ; VA=0063580F
c3_at 0x47f9, 5, mov ecx, strict dword 0x64ee14 ; VA=00635812
c3_at 0x47fe, 5, mov edx, strict dword 0x642030 ; VA=00635817
c3_at 0x4803, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063581C
c3_at 0x4805, 2, mov esi, dword [eax] ; VA=0063581E
c3_at 0x4807, 3, call dword [byte esi + 0x30] ; VA=00635820
c3_at 0x480a, 5, mov ecx, strict dword 0x64ee38 ; VA=00635823
c3_at 0x480f, 5, mov edx, strict dword 0x642080 ; VA=00635828
c3_at 0x4814, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063582D
c3_at 0x4816, 2, mov esi, dword [eax] ; VA=0063582F
c3_at 0x4818, 3, call dword [byte esi + 0x30] ; VA=00635831
c3_at 0x481b, 5, mov ecx, strict dword 0x64ee68 ; VA=00635834
c3_at 0x4820, 5, mov edx, strict dword 0x6420f0 ; VA=00635839
c3_at 0x4825, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063583E
c3_at 0x4827, 2, mov esi, dword [eax] ; VA=00635840
c3_at 0x4829, 3, call dword [byte esi + 0x30] ; VA=00635842
c3_at 0x482c, 5, mov ecx, strict dword 0x64eed0 ; VA=00635845
c3_at 0x4831, 5, mov edx, strict dword 0x642158 ; VA=0063584A
c3_at 0x4836, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063584F
c3_at 0x4838, 2, mov esi, dword [eax] ; VA=00635851
c3_at 0x483a, 3, call dword [byte esi + 0x30] ; VA=00635853
c3_at 0x483d, 5, mov ecx, strict dword 0x64eef4 ; VA=00635856
c3_at 0x4842, 5, mov edx, strict dword 0x6421a4 ; VA=0063585B
c3_at 0x4847, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635860
c3_at 0x4849, 2, mov esi, dword [eax] ; VA=00635862
c3_at 0x484b, 3, call dword [byte esi + 0x30] ; VA=00635864
c3_at 0x484e, 5, mov ecx, strict dword 0x64ef10 ; VA=00635867
c3_at 0x4853, 5, mov edx, strict dword 0x6421f0 ; VA=0063586C
c3_at 0x4858, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635871
c3_at 0x485a, 2, mov esi, dword [eax] ; VA=00635873
c3_at 0x485c, 3, call dword [byte esi + 0x30] ; VA=00635875
c3_at 0x485f, 5, mov ecx, strict dword 0x64ef24 ; VA=00635878
c3_at 0x4864, 5, mov edx, strict dword 0x64221c ; VA=0063587D
c3_at 0x4869, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635882
c3_at 0x486b, 2, mov esi, dword [eax] ; VA=00635884
c3_at 0x486d, 3, call dword [byte esi + 0x30] ; VA=00635886
c3_at 0x4870, 5, mov ecx, strict dword 0x64ef58 ; VA=00635889
c3_at 0x4875, 5, mov edx, strict dword 0x642260 ; VA=0063588E
c3_at 0x487a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635893
c3_at 0x487c, 2, mov esi, dword [eax] ; VA=00635895
c3_at 0x487e, 3, call dword [byte esi + 0x30] ; VA=00635897
c3_at 0x4881, 5, mov ecx, strict dword 0x64ef8c ; VA=0063589A
c3_at 0x4886, 5, mov edx, strict dword 0x6422ac ; VA=0063589F
c3_at 0x488b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006358A4
c3_at 0x488d, 2, mov esi, dword [eax] ; VA=006358A6
c3_at 0x488f, 3, call dword [byte esi + 0x30] ; VA=006358A8
c3_at 0x4892, 5, mov ecx, strict dword 0x64efb4 ; VA=006358AB
c3_at 0x4897, 5, mov edx, strict dword 0x6422ec ; VA=006358B0
c3_at 0x489c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006358B5
c3_at 0x489e, 2, mov esi, dword [eax] ; VA=006358B7
c3_at 0x48a0, 3, call dword [byte esi + 0x30] ; VA=006358B9
c3_at 0x48a3, 5, mov ecx, strict dword 0x64efd4 ; VA=006358BC
c3_at 0x48a8, 5, mov edx, strict dword 0x642348 ; VA=006358C1
c3_at 0x48ad, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006358C6
c3_at 0x48af, 2, mov esi, dword [eax] ; VA=006358C8
c3_at 0x48b1, 3, call dword [byte esi + 0x30] ; VA=006358CA
c3_at 0x48b4, 5, mov ecx, strict dword 0x64effc ; VA=006358CD
c3_at 0x48b9, 5, mov edx, strict dword 0x642390 ; VA=006358D2
c3_at 0x48be, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006358D7
c3_at 0x48c0, 2, mov esi, dword [eax] ; VA=006358D9
c3_at 0x48c2, 3, call dword [byte esi + 0x30] ; VA=006358DB
c3_at 0x48c5, 5, mov ecx, strict dword 0x64f020 ; VA=006358DE
c3_at 0x48ca, 5, mov edx, strict dword 0x6423e4 ; VA=006358E3
c3_at 0x48cf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006358E8
c3_at 0x48d1, 2, mov esi, dword [eax] ; VA=006358EA
c3_at 0x48d3, 3, call dword [byte esi + 0x30] ; VA=006358EC
c3_at 0x48d6, 5, mov ecx, strict dword 0x64f044 ; VA=006358EF
c3_at 0x48db, 5, mov edx, strict dword 0x642418 ; VA=006358F4
c3_at 0x48e0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006358F9
c3_at 0x48e2, 2, mov esi, dword [eax] ; VA=006358FB
c3_at 0x48e4, 3, call dword [byte esi + 0x30] ; VA=006358FD
c3_at 0x48e7, 5, mov ecx, strict dword 0x64f068 ; VA=00635900
c3_at 0x48ec, 5, mov edx, strict dword 0x642468 ; VA=00635905
c3_at 0x48f1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063590A
c3_at 0x48f3, 2, mov esi, dword [eax] ; VA=0063590C
c3_at 0x48f5, 3, call dword [byte esi + 0x30] ; VA=0063590E
c3_at 0x48f8, 5, mov ecx, strict dword 0x64f08c ; VA=00635911
c3_at 0x48fd, 5, mov edx, strict dword 0x6424a0 ; VA=00635916
c3_at 0x4902, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063591B
c3_at 0x4904, 2, mov esi, dword [eax] ; VA=0063591D
c3_at 0x4906, 3, call dword [byte esi + 0x30] ; VA=0063591F
c3_at 0x4909, 5, mov ecx, strict dword 0x64f0b0 ; VA=00635922
c3_at 0x490e, 5, mov edx, strict dword 0x6424f4 ; VA=00635927
c3_at 0x4913, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063592C
c3_at 0x4915, 2, mov esi, dword [eax] ; VA=0063592E
c3_at 0x4917, 3, call dword [byte esi + 0x30] ; VA=00635930
c3_at 0x491a, 5, mov ecx, strict dword 0x64f0d8 ; VA=00635933
c3_at 0x491f, 5, mov edx, strict dword 0x642534 ; VA=00635938
c3_at 0x4924, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063593D
c3_at 0x4926, 2, mov esi, dword [eax] ; VA=0063593F
c3_at 0x4928, 3, call dword [byte esi + 0x30] ; VA=00635941
c3_at 0x492b, 5, mov ecx, strict dword 0x64f100 ; VA=00635944
c3_at 0x4930, 5, mov edx, strict dword 0x64258c ; VA=00635949
c3_at 0x4935, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063594E
c3_at 0x4937, 2, mov esi, dword [eax] ; VA=00635950
c3_at 0x4939, 3, call dword [byte esi + 0x30] ; VA=00635952
c3_at 0x493c, 5, mov ecx, strict dword 0x64f13c ; VA=00635955
c3_at 0x4941, 5, mov edx, strict dword 0x6425c4 ; VA=0063595A
c3_at 0x4946, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063595F
c3_at 0x4948, 2, mov esi, dword [eax] ; VA=00635961
c3_at 0x494a, 3, call dword [byte esi + 0x30] ; VA=00635963
c3_at 0x494d, 5, mov ecx, strict dword 0x64f170 ; VA=00635966
c3_at 0x4952, 5, mov edx, strict dword 0x642614 ; VA=0063596B
c3_at 0x4957, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635970
c3_at 0x4959, 2, mov esi, dword [eax] ; VA=00635972
c3_at 0x495b, 3, call dword [byte esi + 0x30] ; VA=00635974
c3_at 0x495e, 5, mov ecx, strict dword 0x64f190 ; VA=00635977
c3_at 0x4963, 5, mov edx, strict dword 0x642660 ; VA=0063597C
c3_at 0x4968, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635981
c3_at 0x496a, 2, mov esi, dword [eax] ; VA=00635983
c3_at 0x496c, 3, call dword [byte esi + 0x30] ; VA=00635985
c3_at 0x496f, 5, mov ecx, strict dword 0x64f1b8 ; VA=00635988
c3_at 0x4974, 5, mov edx, strict dword 0x6426bc ; VA=0063598D
c3_at 0x4979, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635992
c3_at 0x497b, 2, mov esi, dword [eax] ; VA=00635994
c3_at 0x497d, 3, call dword [byte esi + 0x30] ; VA=00635996
c3_at 0x4980, 5, mov ecx, strict dword 0x64f204 ; VA=00635999
c3_at 0x4985, 5, mov edx, strict dword 0x642720 ; VA=0063599E
c3_at 0x498a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006359A3
c3_at 0x498c, 2, mov esi, dword [eax] ; VA=006359A5
c3_at 0x498e, 3, call dword [byte esi + 0x30] ; VA=006359A7
c3_at 0x4991, 5, mov ecx, strict dword 0x64f22c ; VA=006359AA
c3_at 0x4996, 5, mov edx, strict dword 0x64277c ; VA=006359AF
c3_at 0x499b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006359B4
c3_at 0x499d, 2, mov esi, dword [eax] ; VA=006359B6
c3_at 0x499f, 3, call dword [byte esi + 0x30] ; VA=006359B8
c3_at 0x49a2, 5, mov ecx, strict dword 0x64f278 ; VA=006359BB
c3_at 0x49a7, 5, mov edx, strict dword 0x6427e0 ; VA=006359C0
c3_at 0x49ac, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006359C5
c3_at 0x49ae, 2, mov esi, dword [eax] ; VA=006359C7
c3_at 0x49b0, 3, call dword [byte esi + 0x30] ; VA=006359C9
c3_at 0x49b3, 5, mov ecx, strict dword 0x64f2a0 ; VA=006359CC
c3_at 0x49b8, 5, mov edx, strict dword 0x64283c ; VA=006359D1
c3_at 0x49bd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006359D6
c3_at 0x49bf, 2, mov esi, dword [eax] ; VA=006359D8
c3_at 0x49c1, 3, call dword [byte esi + 0x30] ; VA=006359DA
c3_at 0x49c4, 5, mov ecx, strict dword 0x64f2ec ; VA=006359DD
c3_at 0x49c9, 5, mov edx, strict dword 0x6428a0 ; VA=006359E2
c3_at 0x49ce, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006359E7
c3_at 0x49d0, 2, mov esi, dword [eax] ; VA=006359E9
c3_at 0x49d2, 3, call dword [byte esi + 0x30] ; VA=006359EB
c3_at 0x49d5, 5, mov ecx, strict dword 0x64f314 ; VA=006359EE
c3_at 0x49da, 5, mov edx, strict dword 0x6428f8 ; VA=006359F3
c3_at 0x49df, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006359F8
c3_at 0x49e1, 2, mov esi, dword [eax] ; VA=006359FA
c3_at 0x49e3, 3, call dword [byte esi + 0x30] ; VA=006359FC
c3_at 0x49e6, 5, mov ecx, strict dword 0x64f360 ; VA=006359FF
c3_at 0x49eb, 5, mov edx, strict dword 0x64295c ; VA=00635A04
c3_at 0x49f0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635A09
c3_at 0x49f2, 2, mov esi, dword [eax] ; VA=00635A0B
c3_at 0x49f4, 3, call dword [byte esi + 0x30] ; VA=00635A0D
c3_at 0x49f7, 5, mov ecx, strict dword 0x64f388 ; VA=00635A10
c3_at 0x49fc, 5, mov edx, strict dword 0x6429b8 ; VA=00635A15
c3_at 0x4a01, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635A1A
c3_at 0x4a03, 2, mov esi, dword [eax] ; VA=00635A1C
c3_at 0x4a05, 3, call dword [byte esi + 0x30] ; VA=00635A1E
c3_at 0x4a08, 5, mov ecx, strict dword 0x64f3d4 ; VA=00635A21
c3_at 0x4a0d, 5, mov edx, strict dword 0x642a1c ; VA=00635A26
c3_at 0x4a12, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635A2B
c3_at 0x4a14, 2, mov esi, dword [eax] ; VA=00635A2D
c3_at 0x4a16, 3, call dword [byte esi + 0x30] ; VA=00635A2F
c3_at 0x4a19, 5, mov ecx, strict dword 0x64f408 ; VA=00635A32
c3_at 0x4a1e, 5, mov edx, strict dword 0x642a94 ; VA=00635A37
c3_at 0x4a23, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635A3C
c3_at 0x4a25, 2, mov esi, dword [eax] ; VA=00635A3E
c3_at 0x4a27, 3, call dword [byte esi + 0x30] ; VA=00635A40
c3_at 0x4a2a, 5, mov ecx, strict dword 0x64f434 ; VA=00635A43
c3_at 0x4a2f, 5, mov edx, strict dword 0x642b24 ; VA=00635A48
c3_at 0x4a34, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635A4D
c3_at 0x4a36, 2, mov esi, dword [eax] ; VA=00635A4F
c3_at 0x4a38, 3, call dword [byte esi + 0x30] ; VA=00635A51
c3_at 0x4a3b, 5, mov ecx, strict dword 0x64f464 ; VA=00635A54
c3_at 0x4a40, 5, mov edx, strict dword 0x642ba0 ; VA=00635A59
c3_at 0x4a45, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635A5E
c3_at 0x4a47, 2, mov esi, dword [eax] ; VA=00635A60
c3_at 0x4a49, 3, call dword [byte esi + 0x30] ; VA=00635A62
c3_at 0x4a4c, 5, mov ecx, strict dword 0x64f48c ; VA=00635A65
c3_at 0x4a51, 5, mov edx, strict dword 0x642c34 ; VA=00635A6A
c3_at 0x4a56, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635A6F
c3_at 0x4a58, 2, mov esi, dword [eax] ; VA=00635A71
c3_at 0x4a5a, 3, call dword [byte esi + 0x30] ; VA=00635A73
c3_at 0x4a5d, 5, mov ecx, strict dword 0x64f4c0 ; VA=00635A76
c3_at 0x4a62, 5, mov edx, strict dword 0x642cb0 ; VA=00635A7B
c3_at 0x4a67, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635A80
c3_at 0x4a69, 2, mov esi, dword [eax] ; VA=00635A82
c3_at 0x4a6b, 3, call dword [byte esi + 0x30] ; VA=00635A84
c3_at 0x4a6e, 5, mov ecx, strict dword 0x64f4ec ; VA=00635A87
c3_at 0x4a73, 5, mov edx, strict dword 0x642d48 ; VA=00635A8C
c3_at 0x4a78, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635A91
c3_at 0x4a7a, 2, mov esi, dword [eax] ; VA=00635A93
c3_at 0x4a7c, 3, call dword [byte esi + 0x30] ; VA=00635A95
c3_at 0x4a7f, 5, mov ecx, strict dword 0x64f540 ; VA=00635A98
c3_at 0x4a84, 5, mov edx, strict dword 0x642dc0 ; VA=00635A9D
c3_at 0x4a89, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635AA2
c3_at 0x4a8b, 2, mov esi, dword [eax] ; VA=00635AA4
c3_at 0x4a8d, 3, call dword [byte esi + 0x30] ; VA=00635AA6
c3_at 0x4a90, 5, mov ecx, strict dword 0x64f584 ; VA=00635AA9
c3_at 0x4a95, 5, mov edx, strict dword 0x642e50 ; VA=00635AAE
c3_at 0x4a9a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635AB3
c3_at 0x4a9c, 2, mov esi, dword [eax] ; VA=00635AB5
c3_at 0x4a9e, 3, call dword [byte esi + 0x30] ; VA=00635AB7
c3_at 0x4aa1, 5, mov ecx, strict dword 0x64f600 ; VA=00635ABA
c3_at 0x4aa6, 5, mov edx, strict dword 0x642efc ; VA=00635ABF
c3_at 0x4aab, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635AC4
c3_at 0x4aad, 2, mov esi, dword [eax] ; VA=00635AC6
c3_at 0x4aaf, 3, call dword [byte esi + 0x30] ; VA=00635AC8
c3_at 0x4ab2, 5, mov ecx, strict dword 0x64f668 ; VA=00635ACB
c3_at 0x4ab7, 5, mov edx, strict dword 0x642fc4 ; VA=00635AD0
c3_at 0x4abc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635AD5
c3_at 0x4abe, 2, mov esi, dword [eax] ; VA=00635AD7
c3_at 0x4ac0, 3, call dword [byte esi + 0x30] ; VA=00635AD9
c3_at 0x4ac3, 5, mov ecx, strict dword 0x64f6bc ; VA=00635ADC
c3_at 0x4ac8, 5, mov edx, strict dword 0x643040 ; VA=00635AE1
c3_at 0x4acd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635AE6
c3_at 0x4acf, 2, mov esi, dword [eax] ; VA=00635AE8
c3_at 0x4ad1, 3, call dword [byte esi + 0x30] ; VA=00635AEA
c3_at 0x4ad4, 5, mov ecx, strict dword 0x64f700 ; VA=00635AED
c3_at 0x4ad9, 5, mov edx, strict dword 0x6430d4 ; VA=00635AF2
c3_at 0x4ade, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635AF7
c3_at 0x4ae0, 2, mov esi, dword [eax] ; VA=00635AF9
c3_at 0x4ae2, 3, call dword [byte esi + 0x30] ; VA=00635AFB
c3_at 0x4ae5, 5, mov ecx, strict dword 0x64f734 ; VA=00635AFE
c3_at 0x4aea, 5, mov edx, strict dword 0x643128 ; VA=00635B03
c3_at 0x4aef, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635B08
c3_at 0x4af1, 2, mov esi, dword [eax] ; VA=00635B0A
c3_at 0x4af3, 3, call dword [byte esi + 0x30] ; VA=00635B0C
c3_at 0x4af6, 5, mov ecx, strict dword 0x64f760 ; VA=00635B0F
c3_at 0x4afb, 5, mov edx, strict dword 0x643194 ; VA=00635B14
c3_at 0x4b00, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635B19
c3_at 0x4b02, 2, mov esi, dword [eax] ; VA=00635B1B
c3_at 0x4b04, 3, call dword [byte esi + 0x30] ; VA=00635B1D
c3_at 0x4b07, 5, mov ecx, strict dword 0x64f798 ; VA=00635B20
c3_at 0x4b0c, 5, mov edx, strict dword 0x6431ec ; VA=00635B25
c3_at 0x4b11, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635B2A
c3_at 0x4b13, 2, mov esi, dword [eax] ; VA=00635B2C
c3_at 0x4b15, 3, call dword [byte esi + 0x30] ; VA=00635B2E
c3_at 0x4b18, 5, mov ecx, strict dword 0x64f7c8 ; VA=00635B31
c3_at 0x4b1d, 5, mov edx, strict dword 0x64325c ; VA=00635B36
c3_at 0x4b22, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635B3B
c3_at 0x4b24, 2, mov esi, dword [eax] ; VA=00635B3D
c3_at 0x4b26, 3, call dword [byte esi + 0x30] ; VA=00635B3F
c3_at 0x4b29, 5, mov ecx, strict dword 0x64f7fc ; VA=00635B42
c3_at 0x4b2e, 5, mov edx, strict dword 0x6432b0 ; VA=00635B47
c3_at 0x4b33, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635B4C
c3_at 0x4b35, 2, mov esi, dword [eax] ; VA=00635B4E
c3_at 0x4b37, 3, call dword [byte esi + 0x30] ; VA=00635B50
c3_at 0x4b3a, 5, mov ecx, strict dword 0x64ffac ; VA=00635B53
c3_at 0x4b3f, 5, mov edx, strict dword 0x64331c ; VA=00635B58
c3_at 0x4b44, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635B5D
c3_at 0x4b46, 2, mov esi, dword [eax] ; VA=00635B5F
c3_at 0x4b48, 3, call dword [byte esi + 0x30] ; VA=00635B61
c3_at 0x4b4b, 5, mov ecx, strict dword 0x64fff8 ; VA=00635B64
c3_at 0x4b50, 5, mov edx, strict dword 0x643380 ; VA=00635B69
c3_at 0x4b55, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635B6E
c3_at 0x4b57, 2, mov esi, dword [eax] ; VA=00635B70
c3_at 0x4b59, 3, call dword [byte esi + 0x30] ; VA=00635B72
c3_at 0x4b5c, 5, mov ecx, strict dword 0x650038 ; VA=00635B75
c3_at 0x4b61, 5, mov edx, strict dword 0x6433d8 ; VA=00635B7A
c3_at 0x4b66, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635B7F
c3_at 0x4b68, 2, mov esi, dword [eax] ; VA=00635B81
c3_at 0x4b6a, 3, call dword [byte esi + 0x30] ; VA=00635B83
c3_at 0x4b6d, 5, mov ecx, strict dword 0x6500a8 ; VA=00635B86
c3_at 0x4b72, 5, mov edx, strict dword 0x643434 ; VA=00635B8B
c3_at 0x4b77, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635B90
c3_at 0x4b79, 2, mov esi, dword [eax] ; VA=00635B92
c3_at 0x4b7b, 3, call dword [byte esi + 0x30] ; VA=00635B94
c3_at 0x4b7e, 5, mov ecx, strict dword 0x650118 ; VA=00635B97
c3_at 0x4b83, 5, mov edx, strict dword 0x643490 ; VA=00635B9C
c3_at 0x4b88, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635BA1
c3_at 0x4b8a, 2, mov esi, dword [eax] ; VA=00635BA3
c3_at 0x4b8c, 3, call dword [byte esi + 0x30] ; VA=00635BA5
c3_at 0x4b8f, 5, mov ecx, strict dword 0x650164 ; VA=00635BA8
c3_at 0x4b94, 5, mov edx, strict dword 0x643508 ; VA=00635BAD
c3_at 0x4b99, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635BB2
c3_at 0x4b9b, 2, mov esi, dword [eax] ; VA=00635BB4
c3_at 0x4b9d, 3, call dword [byte esi + 0x30] ; VA=00635BB6
c3_at 0x4ba0, 5, mov ecx, strict dword 0x6501e0 ; VA=00635BB9
c3_at 0x4ba5, 5, mov edx, strict dword 0x643584 ; VA=00635BBE
c3_at 0x4baa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635BC3
c3_at 0x4bac, 2, mov esi, dword [eax] ; VA=00635BC5
c3_at 0x4bae, 3, call dword [byte esi + 0x30] ; VA=00635BC7
c3_at 0x4bb1, 5, mov ecx, strict dword 0x65021c ; VA=00635BCA
c3_at 0x4bb6, 5, mov edx, strict dword 0x6435e4 ; VA=00635BCF
c3_at 0x4bbb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635BD4
c3_at 0x4bbd, 2, mov esi, dword [eax] ; VA=00635BD6
c3_at 0x4bbf, 3, call dword [byte esi + 0x30] ; VA=00635BD8
c3_at 0x4bc2, 5, mov ecx, strict dword 0x650250 ; VA=00635BDB
c3_at 0x4bc7, 5, mov edx, strict dword 0x643634 ; VA=00635BE0
c3_at 0x4bcc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635BE5
c3_at 0x4bce, 2, mov esi, dword [eax] ; VA=00635BE7
c3_at 0x4bd0, 3, call dword [byte esi + 0x30] ; VA=00635BE9
c3_at 0x4bd3, 5, mov ecx, strict dword 0x650288 ; VA=00635BEC
c3_at 0x4bd8, 5, mov edx, strict dword 0x643698 ; VA=00635BF1
c3_at 0x4bdd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635BF6
c3_at 0x4bdf, 2, mov esi, dword [eax] ; VA=00635BF8
c3_at 0x4be1, 3, call dword [byte esi + 0x30] ; VA=00635BFA
c3_at 0x4be4, 5, mov ecx, strict dword 0x6502bc ; VA=00635BFD
c3_at 0x4be9, 5, mov edx, strict dword 0x643704 ; VA=00635C02
c3_at 0x4bee, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635C07
c3_at 0x4bf0, 2, mov esi, dword [eax] ; VA=00635C09
c3_at 0x4bf2, 3, call dword [byte esi + 0x30] ; VA=00635C0B
c3_at 0x4bf5, 5, mov ecx, strict dword 0x6502e0 ; VA=00635C0E
c3_at 0x4bfa, 5, mov edx, strict dword 0x643754 ; VA=00635C13
c3_at 0x4bff, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635C18
c3_at 0x4c01, 2, mov esi, dword [eax] ; VA=00635C1A
c3_at 0x4c03, 3, call dword [byte esi + 0x30] ; VA=00635C1C
c3_at 0x4c06, 5, mov ecx, strict dword 0x6503a4 ; VA=00635C1F
c3_at 0x4c0b, 5, mov edx, strict dword 0x6437ac ; VA=00635C24
c3_at 0x4c10, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635C29
c3_at 0x4c12, 2, mov esi, dword [eax] ; VA=00635C2B
c3_at 0x4c14, 3, call dword [byte esi + 0x30] ; VA=00635C2D
c3_at 0x4c17, 5, mov ecx, strict dword 0x6503d4 ; VA=00635C30
c3_at 0x4c1c, 5, mov edx, strict dword 0x643814 ; VA=00635C35
c3_at 0x4c21, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635C3A
c3_at 0x4c23, 2, mov esi, dword [eax] ; VA=00635C3C
c3_at 0x4c25, 3, call dword [byte esi + 0x30] ; VA=00635C3E
c3_at 0x4c28, 5, mov ecx, strict dword 0x650404 ; VA=00635C41
c3_at 0x4c2d, 5, mov edx, strict dword 0x643870 ; VA=00635C46
c3_at 0x4c32, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635C4B
c3_at 0x4c34, 2, mov esi, dword [eax] ; VA=00635C4D
c3_at 0x4c36, 3, call dword [byte esi + 0x30] ; VA=00635C4F
c3_at 0x4c39, 5, mov ecx, strict dword 0x650434 ; VA=00635C52
c3_at 0x4c3e, 5, mov edx, strict dword 0x6438dc ; VA=00635C57
c3_at 0x4c43, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635C5C
c3_at 0x4c45, 2, mov esi, dword [eax] ; VA=00635C5E
c3_at 0x4c47, 3, call dword [byte esi + 0x30] ; VA=00635C60
c3_at 0x4c4a, 5, mov ecx, strict dword 0x650474 ; VA=00635C63
c3_at 0x4c4f, 5, mov edx, strict dword 0x64393c ; VA=00635C68
c3_at 0x4c54, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635C6D
c3_at 0x4c56, 2, mov esi, dword [eax] ; VA=00635C6F
c3_at 0x4c58, 3, call dword [byte esi + 0x30] ; VA=00635C71
c3_at 0x4c5b, 5, mov ecx, strict dword 0x6504a4 ; VA=00635C74
c3_at 0x4c60, 5, mov edx, strict dword 0x6439a8 ; VA=00635C79
c3_at 0x4c65, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635C7E
c3_at 0x4c67, 2, mov esi, dword [eax] ; VA=00635C80
c3_at 0x4c69, 3, call dword [byte esi + 0x30] ; VA=00635C82
c3_at 0x4c6c, 5, mov ecx, strict dword 0x6504d4 ; VA=00635C85
c3_at 0x4c71, 5, mov edx, strict dword 0x643a08 ; VA=00635C8A
c3_at 0x4c76, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635C8F
c3_at 0x4c78, 2, mov esi, dword [eax] ; VA=00635C91
c3_at 0x4c7a, 3, call dword [byte esi + 0x30] ; VA=00635C93
c3_at 0x4c7d, 5, mov ecx, strict dword 0x6504fc ; VA=00635C96
c3_at 0x4c82, 5, mov edx, strict dword 0x643a68 ; VA=00635C9B
c3_at 0x4c87, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635CA0
c3_at 0x4c89, 2, mov esi, dword [eax] ; VA=00635CA2
c3_at 0x4c8b, 3, call dword [byte esi + 0x30] ; VA=00635CA4
c3_at 0x4c8e, 5, mov ecx, strict dword 0x650524 ; VA=00635CA7
c3_at 0x4c93, 5, mov edx, strict dword 0x643ac0 ; VA=00635CAC
c3_at 0x4c98, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635CB1
c3_at 0x4c9a, 2, mov esi, dword [eax] ; VA=00635CB3
c3_at 0x4c9c, 3, call dword [byte esi + 0x30] ; VA=00635CB5
c3_at 0x4c9f, 5, mov ecx, strict dword 0x650568 ; VA=00635CB8
c3_at 0x4ca4, 5, mov edx, strict dword 0x643b2c ; VA=00635CBD
c3_at 0x4ca9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635CC2
c3_at 0x4cab, 2, mov esi, dword [eax] ; VA=00635CC4
c3_at 0x4cad, 3, call dword [byte esi + 0x30] ; VA=00635CC6
c3_at 0x4cb0, 5, mov ecx, strict dword 0x6505ac ; VA=00635CC9
c3_at 0x4cb5, 5, mov edx, strict dword 0x643b88 ; VA=00635CCE
c3_at 0x4cba, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635CD3
c3_at 0x4cbc, 2, mov esi, dword [eax] ; VA=00635CD5
c3_at 0x4cbe, 3, call dword [byte esi + 0x30] ; VA=00635CD7
c3_at 0x4cc1, 5, mov ecx, strict dword 0x6505f0 ; VA=00635CDA
c3_at 0x4cc6, 5, mov edx, strict dword 0x643bf0 ; VA=00635CDF
c3_at 0x4ccb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635CE4
c3_at 0x4ccd, 2, mov esi, dword [eax] ; VA=00635CE6
c3_at 0x4ccf, 3, call dword [byte esi + 0x30] ; VA=00635CE8
c3_at 0x4cd2, 5, mov ecx, strict dword 0x650634 ; VA=00635CEB
c3_at 0x4cd7, 5, mov edx, strict dword 0x643c48 ; VA=00635CF0
c3_at 0x4cdc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635CF5
c3_at 0x4cde, 2, mov esi, dword [eax] ; VA=00635CF7
c3_at 0x4ce0, 3, call dword [byte esi + 0x30] ; VA=00635CF9
c3_at 0x4ce3, 5, mov ecx, strict dword 0x650668 ; VA=00635CFC
c3_at 0x4ce8, 5, mov edx, strict dword 0x643c98 ; VA=00635D01
c3_at 0x4ced, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635D06
c3_at 0x4cef, 2, mov esi, dword [eax] ; VA=00635D08
c3_at 0x4cf1, 3, call dword [byte esi + 0x30] ; VA=00635D0A
c3_at 0x4cf4, 5, mov ecx, strict dword 0x6506a8 ; VA=00635D0D
c3_at 0x4cf9, 5, mov edx, strict dword 0x643cf0 ; VA=00635D12
c3_at 0x4cfe, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635D17
c3_at 0x4d00, 2, mov esi, dword [eax] ; VA=00635D19
c3_at 0x4d02, 3, call dword [byte esi + 0x30] ; VA=00635D1B
c3_at 0x4d05, 5, mov ecx, strict dword 0x647b98 ; VA=00635D1E
c3_at 0x4d0a, 5, mov edx, strict dword 0x643d60 ; VA=00635D23
c3_at 0x4d0f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635D28
c3_at 0x4d11, 2, mov esi, dword [eax] ; VA=00635D2A
c3_at 0x4d13, 3, call dword [byte esi + 0x30] ; VA=00635D2C
c3_at 0x4d16, 5, mov ecx, strict dword 0x647bd8 ; VA=00635D2F
c3_at 0x4d1b, 5, mov edx, strict dword 0x643dc0 ; VA=00635D34
c3_at 0x4d20, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635D39
c3_at 0x4d22, 2, mov esi, dword [eax] ; VA=00635D3B
c3_at 0x4d24, 3, call dword [byte esi + 0x30] ; VA=00635D3D
c3_at 0x4d27, 5, mov ecx, strict dword 0x647bfc ; VA=00635D40
c3_at 0x4d2c, 5, mov edx, strict dword 0x643e14 ; VA=00635D45
c3_at 0x4d31, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635D4A
c3_at 0x4d33, 2, mov esi, dword [eax] ; VA=00635D4C
c3_at 0x4d35, 3, call dword [byte esi + 0x30] ; VA=00635D4E
c3_at 0x4d38, 5, mov ecx, strict dword 0x647c24 ; VA=00635D51
c3_at 0x4d3d, 5, mov edx, strict dword 0x643e7c ; VA=00635D56
c3_at 0x4d42, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635D5B
c3_at 0x4d44, 2, mov esi, dword [eax] ; VA=00635D5D
c3_at 0x4d46, 3, call dword [byte esi + 0x30] ; VA=00635D5F
c3_at 0x4d49, 5, mov ecx, strict dword 0x647c50 ; VA=00635D62
c3_at 0x4d4e, 5, mov edx, strict dword 0x643ee4 ; VA=00635D67
c3_at 0x4d53, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635D6C
c3_at 0x4d55, 2, mov esi, dword [eax] ; VA=00635D6E
c3_at 0x4d57, 3, call dword [byte esi + 0x30] ; VA=00635D70
c3_at 0x4d5a, 5, mov ecx, strict dword 0x650300 ; VA=00635D73
c3_at 0x4d5f, 5, mov edx, strict dword 0x643f48 ; VA=00635D78
c3_at 0x4d64, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635D7D
c3_at 0x4d66, 2, mov esi, dword [eax] ; VA=00635D7F
c3_at 0x4d68, 3, call dword [byte esi + 0x30] ; VA=00635D81
c3_at 0x4d6b, 5, mov ecx, strict dword 0x650340 ; VA=00635D84
c3_at 0x4d70, 5, mov edx, strict dword 0x643f9c ; VA=00635D89
c3_at 0x4d75, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635D8E
c3_at 0x4d77, 2, mov esi, dword [eax] ; VA=00635D90
c3_at 0x4d79, 3, call dword [byte esi + 0x30] ; VA=00635D92
c3_at 0x4d7c, 5, mov ecx, strict dword 0x6506e0 ; VA=00635D95
c3_at 0x4d81, 5, mov edx, strict dword 0x643ff8 ; VA=00635D9A
c3_at 0x4d86, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635D9F
c3_at 0x4d88, 2, mov esi, dword [eax] ; VA=00635DA1
c3_at 0x4d8a, 3, call dword [byte esi + 0x30] ; VA=00635DA3
c3_at 0x4d8d, 5, mov ecx, strict dword 0x650708 ; VA=00635DA6
c3_at 0x4d92, 5, mov edx, strict dword 0x644040 ; VA=00635DAB
c3_at 0x4d97, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635DB0
c3_at 0x4d99, 2, mov esi, dword [eax] ; VA=00635DB2
c3_at 0x4d9b, 3, call dword [byte esi + 0x30] ; VA=00635DB4
c3_at 0x4d9e, 5, mov ecx, strict dword 0x65073c ; VA=00635DB7
c3_at 0x4da3, 5, mov edx, strict dword 0x644070 ; VA=00635DBC
c3_at 0x4da8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635DC1
c3_at 0x4daa, 2, mov esi, dword [eax] ; VA=00635DC3
c3_at 0x4dac, 3, call dword [byte esi + 0x30] ; VA=00635DC5
c3_at 0x4daf, 5, mov ecx, strict dword 0x650864 ; VA=00635DC8
c3_at 0x4db4, 5, mov edx, strict dword 0x6440d8 ; VA=00635DCD
c3_at 0x4db9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635DD2
c3_at 0x4dbb, 2, mov esi, dword [eax] ; VA=00635DD4
c3_at 0x4dbd, 3, call dword [byte esi + 0x30] ; VA=00635DD6
c3_at 0x4dc0, 5, mov ecx, strict dword 0x6509c0 ; VA=00635DD9
c3_at 0x4dc5, 5, mov edx, strict dword 0x644150 ; VA=00635DDE
c3_at 0x4dca, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635DE3
c3_at 0x4dcc, 2, mov esi, dword [eax] ; VA=00635DE5
c3_at 0x4dce, 3, call dword [byte esi + 0x30] ; VA=00635DE7
c3_at 0x4dd1, 5, mov ecx, strict dword 0x6509e8 ; VA=00635DEA
c3_at 0x4dd6, 5, mov edx, strict dword 0x6441a0 ; VA=00635DEF
c3_at 0x4ddb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635DF4
c3_at 0x4ddd, 2, mov esi, dword [eax] ; VA=00635DF6
c3_at 0x4ddf, 3, call dword [byte esi + 0x30] ; VA=00635DF8
c3_at 0x4de2, 5, mov ecx, strict dword 0x650a28 ; VA=00635DFB
c3_at 0x4de7, 5, mov edx, strict dword 0x644208 ; VA=00635E00
c3_at 0x4dec, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635E05
c3_at 0x4dee, 2, mov esi, dword [eax] ; VA=00635E07
c3_at 0x4df0, 3, call dword [byte esi + 0x30] ; VA=00635E09
c3_at 0x4df3, 5, mov ecx, strict dword 0x650a88 ; VA=00635E0C
c3_at 0x4df8, 5, mov edx, strict dword 0x644258 ; VA=00635E11
c3_at 0x4dfd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635E16
c3_at 0x4dff, 2, mov esi, dword [eax] ; VA=00635E18
c3_at 0x4e01, 3, call dword [byte esi + 0x30] ; VA=00635E1A
c3_at 0x4e04, 5, mov ecx, strict dword 0x650ab0 ; VA=00635E1D
c3_at 0x4e09, 5, mov edx, strict dword 0x6442b8 ; VA=00635E22
c3_at 0x4e0e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635E27
c3_at 0x4e10, 2, mov esi, dword [eax] ; VA=00635E29
c3_at 0x4e12, 3, call dword [byte esi + 0x30] ; VA=00635E2B
c3_at 0x4e15, 5, mov ecx, strict dword 0x650ad8 ; VA=00635E2E
c3_at 0x4e1a, 5, mov edx, strict dword 0x644300 ; VA=00635E33
c3_at 0x4e1f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635E38
c3_at 0x4e21, 2, mov esi, dword [eax] ; VA=00635E3A
c3_at 0x4e23, 3, call dword [byte esi + 0x30] ; VA=00635E3C
c3_at 0x4e26, 5, mov ecx, strict dword 0x650b08 ; VA=00635E3F
c3_at 0x4e2b, 5, mov edx, strict dword 0x644360 ; VA=00635E44
c3_at 0x4e30, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635E49
c3_at 0x4e32, 2, mov esi, dword [eax] ; VA=00635E4B
c3_at 0x4e34, 3, call dword [byte esi + 0x30] ; VA=00635E4D
c3_at 0x4e37, 5, mov ecx, strict dword 0x650b40 ; VA=00635E50
c3_at 0x4e3c, 5, mov edx, strict dword 0x6443b0 ; VA=00635E55
c3_at 0x4e41, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635E5A
c3_at 0x4e43, 2, mov esi, dword [eax] ; VA=00635E5C
c3_at 0x4e45, 3, call dword [byte esi + 0x30] ; VA=00635E5E
c3_at 0x4e48, 5, mov ecx, strict dword 0x650b7c ; VA=00635E61
c3_at 0x4e4d, 5, mov edx, strict dword 0x644418 ; VA=00635E66
c3_at 0x4e52, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635E6B
c3_at 0x4e54, 2, mov esi, dword [eax] ; VA=00635E6D
c3_at 0x4e56, 3, call dword [byte esi + 0x30] ; VA=00635E6F
c3_at 0x4e59, 5, mov ecx, strict dword 0x650bb8 ; VA=00635E72
c3_at 0x4e5e, 5, mov edx, strict dword 0x64446c ; VA=00635E77
c3_at 0x4e63, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635E7C
c3_at 0x4e65, 2, mov esi, dword [eax] ; VA=00635E7E
c3_at 0x4e67, 3, call dword [byte esi + 0x30] ; VA=00635E80
c3_at 0x4e6a, 5, mov ecx, strict dword 0x650c14 ; VA=00635E83
c3_at 0x4e6f, 5, mov edx, strict dword 0x6444c8 ; VA=00635E88
c3_at 0x4e74, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635E8D
c3_at 0x4e76, 2, mov esi, dword [eax] ; VA=00635E8F
c3_at 0x4e78, 3, call dword [byte esi + 0x30] ; VA=00635E91
c3_at 0x4e7b, 5, mov ecx, strict dword 0x650c50 ; VA=00635E94
c3_at 0x4e80, 5, mov edx, strict dword 0x644524 ; VA=00635E99
c3_at 0x4e85, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635E9E
c3_at 0x4e87, 2, mov esi, dword [eax] ; VA=00635EA0
c3_at 0x4e89, 3, call dword [byte esi + 0x30] ; VA=00635EA2
c3_at 0x4e8c, 5, mov ecx, strict dword 0x650c90 ; VA=00635EA5
c3_at 0x4e91, 5, mov edx, strict dword 0x644584 ; VA=00635EAA
c3_at 0x4e96, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635EAF
c3_at 0x4e98, 2, mov esi, dword [eax] ; VA=00635EB1
c3_at 0x4e9a, 3, call dword [byte esi + 0x30] ; VA=00635EB3
c3_at 0x4e9d, 5, mov ecx, strict dword 0x650ccc ; VA=00635EB6
c3_at 0x4ea2, 5, mov edx, strict dword 0x6445c8 ; VA=00635EBB
c3_at 0x4ea7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635EC0
c3_at 0x4ea9, 2, mov esi, dword [eax] ; VA=00635EC2
c3_at 0x4eab, 3, call dword [byte esi + 0x30] ; VA=00635EC4
c3_at 0x4eae, 5, mov ecx, strict dword 0x650d0c ; VA=00635EC7
c3_at 0x4eb3, 5, mov edx, strict dword 0x644614 ; VA=00635ECC
c3_at 0x4eb8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635ED1
c3_at 0x4eba, 2, mov esi, dword [eax] ; VA=00635ED3
c3_at 0x4ebc, 3, call dword [byte esi + 0x30] ; VA=00635ED5
c3_at 0x4ebf, 5, mov ecx, strict dword 0x650d68 ; VA=00635ED8
c3_at 0x4ec4, 5, mov edx, strict dword 0x644674 ; VA=00635EDD
c3_at 0x4ec9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635EE2
c3_at 0x4ecb, 2, mov esi, dword [eax] ; VA=00635EE4
c3_at 0x4ecd, 3, call dword [byte esi + 0x30] ; VA=00635EE6
c3_at 0x4ed0, 5, mov ecx, strict dword 0x650db0 ; VA=00635EE9
c3_at 0x4ed5, 5, mov edx, strict dword 0x6446d4 ; VA=00635EEE
c3_at 0x4eda, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635EF3
c3_at 0x4edc, 2, mov esi, dword [eax] ; VA=00635EF5
c3_at 0x4ede, 3, call dword [byte esi + 0x30] ; VA=00635EF7
c3_at 0x4ee1, 5, mov ecx, strict dword 0x650e0c ; VA=00635EFA
c3_at 0x4ee6, 5, mov edx, strict dword 0x644768 ; VA=00635EFF
c3_at 0x4eeb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635F04
c3_at 0x4eed, 2, mov esi, dword [eax] ; VA=00635F06
c3_at 0x4eef, 3, call dword [byte esi + 0x30] ; VA=00635F08
c3_at 0x4ef2, 5, mov ecx, strict dword 0x650e60 ; VA=00635F0B
c3_at 0x4ef7, 5, mov edx, strict dword 0x644800 ; VA=00635F10
c3_at 0x4efc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635F15
c3_at 0x4efe, 2, mov esi, dword [eax] ; VA=00635F17
c3_at 0x4f00, 3, call dword [byte esi + 0x30] ; VA=00635F19
c3_at 0x4f03, 5, mov ecx, strict dword 0x650eb4 ; VA=00635F1C
c3_at 0x4f08, 5, mov edx, strict dword 0x644898 ; VA=00635F21
c3_at 0x4f0d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635F26
c3_at 0x4f0f, 2, mov esi, dword [eax] ; VA=00635F28
c3_at 0x4f11, 3, call dword [byte esi + 0x30] ; VA=00635F2A
c3_at 0x4f14, 5, mov ecx, strict dword 0x650f08 ; VA=00635F2D
c3_at 0x4f19, 5, mov edx, strict dword 0x644934 ; VA=00635F32
c3_at 0x4f1e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635F37
c3_at 0x4f20, 2, mov esi, dword [eax] ; VA=00635F39
c3_at 0x4f22, 3, call dword [byte esi + 0x30] ; VA=00635F3B
c3_at 0x4f25, 5, mov ecx, strict dword 0x650f5c ; VA=00635F3E
c3_at 0x4f2a, 5, mov edx, strict dword 0x6449c0 ; VA=00635F43
c3_at 0x4f2f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635F48
c3_at 0x4f31, 2, mov esi, dword [eax] ; VA=00635F4A
c3_at 0x4f33, 3, call dword [byte esi + 0x30] ; VA=00635F4C
c3_at 0x4f36, 5, mov ecx, strict dword 0x650fc8 ; VA=00635F4F
c3_at 0x4f3b, 5, mov edx, strict dword 0x644a38 ; VA=00635F54
c3_at 0x4f40, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635F59
c3_at 0x4f42, 2, mov esi, dword [eax] ; VA=00635F5B
c3_at 0x4f44, 3, call dword [byte esi + 0x30] ; VA=00635F5D
c3_at 0x4f47, 5, mov ecx, strict dword 0x65102c ; VA=00635F60
c3_at 0x4f4c, 5, mov edx, strict dword 0x644ab8 ; VA=00635F65
c3_at 0x4f51, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635F6A
c3_at 0x4f53, 2, mov esi, dword [eax] ; VA=00635F6C
c3_at 0x4f55, 3, call dword [byte esi + 0x30] ; VA=00635F6E
c3_at 0x4f58, 5, mov ecx, strict dword 0x651090 ; VA=00635F71
c3_at 0x4f5d, 5, mov edx, strict dword 0x644b38 ; VA=00635F76
c3_at 0x4f62, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635F7B
c3_at 0x4f64, 2, mov esi, dword [eax] ; VA=00635F7D
c3_at 0x4f66, 3, call dword [byte esi + 0x30] ; VA=00635F7F
c3_at 0x4f69, 5, mov ecx, strict dword 0x6510f4 ; VA=00635F82
c3_at 0x4f6e, 5, mov edx, strict dword 0x644bbc ; VA=00635F87
c3_at 0x4f73, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635F8C
c3_at 0x4f75, 2, mov esi, dword [eax] ; VA=00635F8E
c3_at 0x4f77, 3, call dword [byte esi + 0x30] ; VA=00635F90
c3_at 0x4f7a, 5, mov ecx, strict dword 0x651158 ; VA=00635F93
c3_at 0x4f7f, 5, mov edx, strict dword 0x644c30 ; VA=00635F98
c3_at 0x4f84, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635F9D
c3_at 0x4f86, 2, mov esi, dword [eax] ; VA=00635F9F
c3_at 0x4f88, 3, call dword [byte esi + 0x30] ; VA=00635FA1
c3_at 0x4f8b, 5, mov ecx, strict dword 0x65119c ; VA=00635FA4
c3_at 0x4f90, 5, mov edx, strict dword 0x644c90 ; VA=00635FA9
c3_at 0x4f95, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635FAE
c3_at 0x4f97, 2, mov esi, dword [eax] ; VA=00635FB0
c3_at 0x4f99, 3, call dword [byte esi + 0x30] ; VA=00635FB2
c3_at 0x4f9c, 5, mov ecx, strict dword 0x6511e0 ; VA=00635FB5
c3_at 0x4fa1, 5, mov edx, strict dword 0x644cf0 ; VA=00635FBA
c3_at 0x4fa6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635FBF
c3_at 0x4fa8, 2, mov esi, dword [eax] ; VA=00635FC1
c3_at 0x4faa, 3, call dword [byte esi + 0x30] ; VA=00635FC3
c3_at 0x4fad, 5, mov ecx, strict dword 0x651208 ; VA=00635FC6
c3_at 0x4fb2, 5, mov edx, strict dword 0x644d50 ; VA=00635FCB
c3_at 0x4fb7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635FD0
c3_at 0x4fb9, 2, mov esi, dword [eax] ; VA=00635FD2
c3_at 0x4fbb, 3, call dword [byte esi + 0x30] ; VA=00635FD4
c3_at 0x4fbe, 5, mov ecx, strict dword 0x651230 ; VA=00635FD7
c3_at 0x4fc3, 5, mov edx, strict dword 0x644da8 ; VA=00635FDC
c3_at 0x4fc8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635FE1
c3_at 0x4fca, 2, mov esi, dword [eax] ; VA=00635FE3
c3_at 0x4fcc, 3, call dword [byte esi + 0x30] ; VA=00635FE5
c3_at 0x4fcf, 5, mov ecx, strict dword 0x651370 ; VA=00635FE8
c3_at 0x4fd4, 5, mov edx, strict dword 0x644dec ; VA=00635FED
c3_at 0x4fd9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00635FF2
c3_at 0x4fdb, 2, mov esi, dword [eax] ; VA=00635FF4
c3_at 0x4fdd, 3, call dword [byte esi + 0x30] ; VA=00635FF6
c3_at 0x4fe0, 5, mov ecx, strict dword 0x6514b0 ; VA=00635FF9
c3_at 0x4fe5, 5, mov edx, strict dword 0x644e18 ; VA=00635FFE
c3_at 0x4fea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00636003
c3_at 0x4fec, 2, mov esi, dword [eax] ; VA=00636005
c3_at 0x4fee, 3, call dword [byte esi + 0x30] ; VA=00636007
c3_at 0x4ff1, 5, mov ecx, strict dword 0x6514f4 ; VA=0063600A
c3_at 0x4ff6, 5, mov edx, strict dword 0x644e60 ; VA=0063600F
c3_at 0x4ffb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00636014
c3_at 0x4ffd, 2, mov esi, dword [eax] ; VA=00636016
c3_at 0x4fff, 3, call dword [byte esi + 0x30] ; VA=00636018
c3_at 0x5002, 5, mov ecx, strict dword 0x651514 ; VA=0063601B
c3_at 0x5007, 5, mov edx, strict dword 0x644ea4 ; VA=00636020
c3_at 0x500c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00636025
c3_at 0x500e, 2, mov esi, dword [eax] ; VA=00636027
c3_at 0x5010, 3, call dword [byte esi + 0x30] ; VA=00636029
c3_at 0x5013, 5, mov ecx, strict dword 0x651534 ; VA=0063602C
c3_at 0x5018, 5, mov edx, strict dword 0x644eec ; VA=00636031
c3_at 0x501d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00636036
c3_at 0x501f, 2, mov esi, dword [eax] ; VA=00636038
c3_at 0x5021, 3, call dword [byte esi + 0x30] ; VA=0063603A
c3_at 0x5024, 5, mov ecx, strict dword 0x651554 ; VA=0063603D
c3_at 0x5029, 5, mov edx, strict dword 0x644f34 ; VA=00636042
c3_at 0x502e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00636047
c3_at 0x5030, 2, mov esi, dword [eax] ; VA=00636049
c3_at 0x5032, 3, call dword [byte esi + 0x30] ; VA=0063604B
c3_at 0x5035, 5, mov ecx, strict dword 0x651610 ; VA=0063604E
c3_at 0x503a, 5, mov edx, strict dword 0x644f98 ; VA=00636053
c3_at 0x503f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00636058
c3_at 0x5041, 2, mov esi, dword [eax] ; VA=0063605A
c3_at 0x5043, 3, call dword [byte esi + 0x30] ; VA=0063605C
c3_at 0x5046, 5, mov ecx, strict dword 0x6516dc ; VA=0063605F
c3_at 0x504b, 5, mov edx, strict dword 0x644ff4 ; VA=00636064
c3_at 0x5050, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00636069
c3_at 0x5052, 2, mov esi, dword [eax] ; VA=0063606B
c3_at 0x5054, 3, call dword [byte esi + 0x30] ; VA=0063606D
c3_at 0x5057, 5, mov ecx, strict dword 0x6517ac ; VA=00636070
c3_at 0x505c, 5, mov edx, strict dword 0x645060 ; VA=00636075
c3_at 0x5061, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063607A
c3_at 0x5063, 2, mov esi, dword [eax] ; VA=0063607C
c3_at 0x5065, 3, call dword [byte esi + 0x30] ; VA=0063607E
c3_at 0x5068, 5, mov ecx, strict dword 0x65188c ; VA=00636081
c3_at 0x506d, 5, mov edx, strict dword 0x6450c4 ; VA=00636086
c3_at 0x5072, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063608B
c3_at 0x5074, 2, mov esi, dword [eax] ; VA=0063608D
c3_at 0x5076, 3, call dword [byte esi + 0x30] ; VA=0063608F
c3_at 0x5079, 5, mov ecx, strict dword 0x651948 ; VA=00636092
c3_at 0x507e, 5, mov edx, strict dword 0x645128 ; VA=00636097
c3_at 0x5083, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063609C
c3_at 0x5085, 2, mov esi, dword [eax] ; VA=0063609E
c3_at 0x5087, 3, call dword [byte esi + 0x30] ; VA=006360A0
c3_at 0x508a, 5, mov ecx, strict dword 0x6519a8 ; VA=006360A3
c3_at 0x508f, 5, mov edx, strict dword 0x645174 ; VA=006360A8
c3_at 0x5094, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006360AD
c3_at 0x5096, 2, mov esi, dword [eax] ; VA=006360AF
c3_at 0x5098, 3, call dword [byte esi + 0x30] ; VA=006360B1
c3_at 0x509b, 5, mov ecx, strict dword 0x651a8c ; VA=006360B4
c3_at 0x50a0, 5, mov edx, strict dword 0x6451dc ; VA=006360B9
c3_at 0x50a5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006360BE
c3_at 0x50a7, 2, mov esi, dword [eax] ; VA=006360C0
c3_at 0x50a9, 3, call dword [byte esi + 0x30] ; VA=006360C2
c3_at 0x50ac, 5, mov ecx, strict dword 0x651b14 ; VA=006360C5
c3_at 0x50b1, 5, mov edx, strict dword 0x645234 ; VA=006360CA
c3_at 0x50b6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006360CF
c3_at 0x50b8, 2, mov esi, dword [eax] ; VA=006360D1
c3_at 0x50ba, 3, call dword [byte esi + 0x30] ; VA=006360D3
c3_at 0x50bd, 5, mov ecx, strict dword 0x651bfc ; VA=006360D6
c3_at 0x50c2, 5, mov edx, strict dword 0x6452a0 ; VA=006360DB
c3_at 0x50c7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006360E0
c3_at 0x50c9, 2, mov esi, dword [eax] ; VA=006360E2
c3_at 0x50cb, 3, call dword [byte esi + 0x30] ; VA=006360E4
c3_at 0x50ce, 5, mov ecx, strict dword 0x651c88 ; VA=006360E7
c3_at 0x50d3, 5, mov edx, strict dword 0x6452fc ; VA=006360EC
c3_at 0x50d8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006360F1
c3_at 0x50da, 2, mov esi, dword [eax] ; VA=006360F3
c3_at 0x50dc, 3, call dword [byte esi + 0x30] ; VA=006360F5
c3_at 0x50df, 5, mov ecx, strict dword 0x651cc4 ; VA=006360F8
c3_at 0x50e4, 5, mov edx, strict dword 0x645358 ; VA=006360FD
c3_at 0x50e9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00636102
c3_at 0x50eb, 2, mov esi, dword [eax] ; VA=00636104
c3_at 0x50ed, 3, call dword [byte esi + 0x30] ; VA=00636106
c3_at 0x50f0, 5, mov ecx, strict dword 0x651cf4 ; VA=00636109
c3_at 0x50f5, 5, mov edx, strict dword 0x6453c0 ; VA=0063610E
c3_at 0x50fa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00636113
c3_at 0x50fc, 2, mov esi, dword [eax] ; VA=00636115
c3_at 0x50fe, 3, call dword [byte esi + 0x30] ; VA=00636117
c3_at 0x5101, 5, mov ecx, strict dword 0x651d30 ; VA=0063611A
c3_at 0x5106, 5, mov edx, strict dword 0x645410 ; VA=0063611F
c3_at 0x510b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00636124
c3_at 0x510d, 2, mov esi, dword [eax] ; VA=00636126
c3_at 0x510f, 3, call dword [byte esi + 0x30] ; VA=00636128
c3_at 0x5112, 5, mov ecx, strict dword 0x651d60 ; VA=0063612B
c3_at 0x5117, 5, mov edx, strict dword 0x645464 ; VA=00636130
c3_at 0x511c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00636135
c3_at 0x511e, 2, mov esi, dword [eax] ; VA=00636137
c3_at 0x5120, 3, call dword [byte esi + 0x30] ; VA=00636139
c3_at 0x5123, 5, mov ecx, strict dword 0x651d9c ; VA=0063613C
c3_at 0x5128, 5, mov edx, strict dword 0x6454c0 ; VA=00636141
c3_at 0x512d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00636146
c3_at 0x512f, 2, mov esi, dword [eax] ; VA=00636148
c3_at 0x5131, 3, call dword [byte esi + 0x30] ; VA=0063614A
c3_at 0x5134, 5, mov ecx, strict dword 0x651dcc ; VA=0063614D
c3_at 0x5139, 5, mov edx, strict dword 0x645524 ; VA=00636152
c3_at 0x513e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00636157
c3_at 0x5140, 2, mov esi, dword [eax] ; VA=00636159
c3_at 0x5142, 3, call dword [byte esi + 0x30] ; VA=0063615B
c3_at 0x5145, 5, mov ecx, strict dword 0x651dfc ; VA=0063615E
c3_at 0x514a, 5, mov edx, strict dword 0x645578 ; VA=00636163
c3_at 0x514f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00636168
c3_at 0x5151, 2, mov esi, dword [eax] ; VA=0063616A
c3_at 0x5153, 3, call dword [byte esi + 0x30] ; VA=0063616C
c3_at 0x5156, 5, mov ecx, strict dword 0x652c30 ; VA=0063616F
c3_at 0x515b, 5, mov edx, strict dword 0x6455d4 ; VA=00636174
c3_at 0x5160, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00636179
c3_at 0x5162, 2, mov esi, dword [eax] ; VA=0063617B
c3_at 0x5164, 3, call dword [byte esi + 0x30] ; VA=0063617D
c3_at 0x5167, 5, mov ecx, strict dword 0x652c58 ; VA=00636180
c3_at 0x516c, 5, mov edx, strict dword 0x645630 ; VA=00636185
c3_at 0x5171, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063618A
c3_at 0x5173, 2, mov esi, dword [eax] ; VA=0063618C
c3_at 0x5175, 3, call dword [byte esi + 0x30] ; VA=0063618E
c3_at 0x5178, 5, mov ecx, strict dword 0x651e2c ; VA=00636191
c3_at 0x517d, 5, mov edx, strict dword 0x645694 ; VA=00636196
c3_at 0x5182, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0063619B
c3_at 0x5184, 2, mov esi, dword [eax] ; VA=0063619D
c3_at 0x5186, 3, call dword [byte esi + 0x30] ; VA=0063619F
c3_at 0x5189, 5, mov ecx, strict dword 0x651e5c ; VA=006361A2
c3_at 0x518e, 5, mov edx, strict dword 0x6456f4 ; VA=006361A7
c3_at 0x5193, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006361AC
c3_at 0x5195, 2, mov esi, dword [eax] ; VA=006361AE
c3_at 0x5197, 3, call dword [byte esi + 0x30] ; VA=006361B0
c3_at 0x519a, 5, mov ecx, strict dword 0x651e8c ; VA=006361B3
c3_at 0x519f, 5, mov edx, strict dword 0x64575c ; VA=006361B8
c3_at 0x51a4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006361BD
c3_at 0x51a6, 2, mov esi, dword [eax] ; VA=006361BF
c3_at 0x51a8, 3, call dword [byte esi + 0x30] ; VA=006361C1
c3_at 0x51ab, 5, mov ecx, strict dword 0x651ebc ; VA=006361C4
c3_at 0x51b0, 5, mov edx, strict dword 0x6457b4 ; VA=006361C9
c3_at 0x51b5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006361CE
c3_at 0x51b7, 2, mov esi, dword [eax] ; VA=006361D0
c3_at 0x51b9, 3, call dword [byte esi + 0x30] ; VA=006361D2
c3_at 0x51bc, 5, mov ecx, strict dword 0x651eec ; VA=006361D5
c3_at 0x51c1, 5, mov edx, strict dword 0x645808 ; VA=006361DA
c3_at 0x51c6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006361DF
c3_at 0x51c8, 2, mov esi, dword [eax] ; VA=006361E1
c3_at 0x51ca, 3, call dword [byte esi + 0x30] ; VA=006361E3
c3_at 0x51cd, 5, mov ecx, strict dword 0x651f10 ; VA=006361E6
c3_at 0x51d2, 5, mov edx, strict dword 0x645864 ; VA=006361EB
c3_at 0x51d7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006361F0
c3_at 0x51d9, 2, mov esi, dword [eax] ; VA=006361F2
c3_at 0x51db, 3, call dword [byte esi + 0x30] ; VA=006361F4
c3_at 0x51de, 5, mov ecx, strict dword 0x652c7c ; VA=006361F7
c3_at 0x51e3, 5, mov edx, strict dword 0x6458d0 ; VA=006361FC
c3_at 0x51e8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00636201
c3_at 0x51ea, 2, mov esi, dword [eax] ; VA=00636203
c3_at 0x51ec, 3, call dword [byte esi + 0x30] ; VA=00636205
c3_at 0x51ef, 5, mov ecx, strict dword 0x652ca8 ; VA=00636208
c3_at 0x51f4, 5, mov edx, strict dword 0x645910 ; VA=0063620D
c3_at 0x51f9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00636212
c3_at 0x51fb, 2, mov esi, dword [eax] ; VA=00636214
c3_at 0x51fd, 3, call dword [byte esi + 0x30] ; VA=00636216
c3_at 0x5200, 5, mov ecx, strict dword 0x652cd8 ; VA=00636219
c3_at 0x5205, 5, mov edx, strict dword 0x645970 ; VA=0063621E
c3_at 0x520a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00636223
c3_at 0x520c, 2, mov esi, dword [eax] ; VA=00636225
c3_at 0x520e, 3, call dword [byte esi + 0x30] ; VA=00636227
c3_at 0x5211, 5, mov ecx, strict dword 0x652d30 ; VA=0063622A
c3_at 0x5216, 5, mov edx, strict dword 0x6459ac ; VA=0063622F
c3_at 0x521b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00636234
c3_at 0x521d, 2, mov esi, dword [eax] ; VA=00636236
c3_at 0x521f, 3, call dword [byte esi + 0x30] ; VA=00636238
c3_at 0x5222, 5, mov ecx, strict dword 0x652d88 ; VA=0063623B
c3_at 0x5227, 5, mov edx, strict dword 0x645a08 ; VA=00636240
c3_at 0x522c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00636245
c3_at 0x522e, 2, mov esi, dword [eax] ; VA=00636247
c3_at 0x5230, 3, call dword [byte esi + 0x30] ; VA=00636249
c3_at 0x5233, 5, mov ecx, strict dword 0x652dd0 ; VA=0063624C
c3_at 0x5238, 5, mov edx, strict dword 0x645a5c ; VA=00636251
c3_at 0x523d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00636256
c3_at 0x523f, 2, mov esi, dword [eax] ; VA=00636258
c3_at 0x5241, 3, call dword [byte esi + 0x30] ; VA=0063625A
c3_at 0x5244, 5, mov ecx, strict dword 0x652edc ; VA=0063625D
c3_at 0x5249, 5, mov edx, strict dword 0x645aac ; VA=00636262
c3_at 0x524e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00636267
c3_at 0x5250, 2, mov esi, dword [eax] ; VA=00636269
c3_at 0x5252, 3, call dword [byte esi + 0x30] ; VA=0063626B
c3_at 0x5255, 5, mov ecx, strict dword 0x652ff8 ; VA=0063626E
c3_at 0x525a, 5, mov edx, strict dword 0x645af4 ; VA=00636273
c3_at 0x525f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00636278
c3_at 0x5261, 2, mov esi, dword [eax] ; VA=0063627A
c3_at 0x5263, 3, call dword [byte esi + 0x30] ; VA=0063627C
c3_at 0x5266, 5, mov ecx, strict dword 0x653028 ; VA=0063627F
c3_at 0x526b, 5, mov edx, strict dword 0x645b60 ; VA=00636284
c3_at 0x5270, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00636289
c3_at 0x5272, 2, mov esi, dword [eax] ; VA=0063628B
c3_at 0x5274, 3, call dword [byte esi + 0x30] ; VA=0063628D
c3_at 0x5277, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00636290
c3_at 0x5279, 5, call near 0x62ba2c ; VA=00636292
c3_at 0x527e, 1, pop esi ; VA=00636297
c3_at 0x527f, 1, pop ebx ; VA=00636298
c3_at 0x5280, 1, ret ; VA=00636299
    dw C3AlignZero27 ; zero alignment before function GetGameObjectFrameAnimationNameByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[0], VA 0063629C..006362F1
    dd -1, 76
    db ` function GetGameObjectFrameAnimationNameByHandle(gohandle: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyFrameAnimationName(): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyFrameAnimationName(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[1], VA 006362F4..00636332
    dd -1, 53
    db ` function GetGameObjectMyFrameAnimationName(): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GameObjectGetMyActorName(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[2], VA 00636334..00636369
    dd -1, 44
    db ` function GameObjectGetMyActorName(): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GameObjectGetActorNameByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GameObjectGetActorNameByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[3], VA 0063636C..006363B8
    dd -1, 67
    db ` function GameObjectGetActorNameByHandle(gohandle: Integer): String`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[4], VA 006363B8..006363FC
    dd -1, 59
    db `procedure SetGameObjectMyActorName(const actorname: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[5], VA 006363FC..00636459
    dd -1, 84
    db `procedure SetGameObjectActorNameByHandle(gohandle: Integer; const actorname: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyCurrentFrame(): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyCurrentFrame(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[6], VA 0063645C..00636495
    dd -1, 48
    db ` function GetGameObjectMyCurrentFrame(): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectCurrentFrameByHandle(gohandle: Integer): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectCurrentFrameByHandle(gohandle: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[7], VA 00636498..006364E8
    dd -1, 71
    db ` function GetGameObjectCurrentFrameByHandle(gohandle: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[8], VA 006364E8..0063652D
    dd -1, 60
    db `procedure SetGameObjectMyCurrentFrame(currentframe: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectCurrentFrameByHandle(gohandle: Integer; currentframe: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectCurrentFrameByHandle(gohandle: Integer; currentframe: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[9], VA 00636530..0063658E
    dd -1, 85
    db `procedure SetGameObjectCurrentFrameByHandle(gohandle: Integer; currentframe: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyAnimationMode(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[10], VA 00636590..006365C9
    dd -1, 48
    db ` function GetGameObjectMyAnimationMode(): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectAnimationModeByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectAnimationModeByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[11], VA 006365CC..0063661C
    dd -1, 71
    db ` function GetGameObjectAnimationModeByHandle(gohandle: Integer): String`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[12], VA 0063661C..00636668
    dd -1, 67
    db `procedure SetGameObjectMyAnimationMode(const animationmode: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[13], VA 00636668..006366CD
    dd -1, 92
    db `procedure SetGameObjectAnimationModeByHandle(gohandle: Integer; const animationmode: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectAnimationModeIntByHandle(hnd: Integer): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectAnimationModeIntByHandle(hnd: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[14], VA 006366D0..0063671F
    dd -1, 70
    db ` function GetGameObjectAnimationModeIntByHandle(hnd: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectAnimationModeIntByHandle(hnd, mode: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[15], VA 00636720..0063676C
    dd -1, 67
    db `procedure SetGameObjectAnimationModeIntByHandle(hnd, mode: Integer)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[16], VA 0063676C..006367A4
    dd -1, 47
    db ` function GetGameObjectMyMaterialName(): String`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[17], VA 006367A4..006367F3
    dd -1, 70
    db ` function GetGameObjectMaterialNameByHandle(gohandle: Integer): String`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyMaterialName(const materialname: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[18], VA 006367F4..0063683E
    dd -1, 65
    db `procedure SetGameObjectMyMaterialName(const materialname: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMaterialNameByHandle(gohandle: Integer; const materialname: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[19], VA 00636840..006368A3
    dd -1, 90
    db `procedure SetGameObjectMaterialNameByHandle(gohandle: Integer; const materialname: String)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyAnimationCycleName(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[20], VA 006368A4..006368E2
    dd -1, 53
    db ` function GetGameObjectMyAnimationCycleName(): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectAnimationCycleNameByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[21], VA 006368E4..00636939
    dd -1, 76
    db ` function GetGameObjectAnimationCycleNameByHandle(gohandle: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyAnimationControlerEnabled(): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyAnimationControlerEnabled(): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[22], VA 0063693C..00636982
    dd -1, 61
    db ` function GetGameObjectMyAnimationControlerEnabled(): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectAnimationControlerEnabledByHandle(gohandle: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[23], VA 00636984..006369E1
    dd -1, 84
    db ` function GetGameObjectAnimationControlerEnabledByHandle(gohandle: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyAnimationControlerEnabled(enabled: Boolean) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyAnimationControlerEnabled(enabled: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[24], VA 006369E4..00636A31
    dd -1, 68
    db `procedure SetGameObjectMyAnimationControlerEnabled(enabled: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectAnimationControlerEnabledByHandle(gohandle: Integer; enabled: Boolean) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectAnimationControlerEnabledByHandle(gohandle: Integer; enabled: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[25], VA 00636A34..00636A9A
    dd -1, 93
    db `procedure SetGameObjectAnimationControlerEnabledByHandle(gohandle: Integer; enabled: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyPlayerName(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[26], VA 00636A9C..00636AD2
    dd -1, 45
    db ` function GetGameObjectMyPlayerName(): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyCustomName(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[27], VA 00636AD4..00636B0A
    dd -1, 45
    db ` function GetGameObjectMyCustomName(): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyHandle(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[28], VA 00636B0C..00636B3F
    dd -1, 42
    db ` function GetGameObjectMyHandle(): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyStateMachineActive(): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[29], VA 00636B40..00636B7F
    dd -1, 54
    db ` function GetGameObjectMyStateMachineActive(): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectStateMachineActiveByHandle(gohandle: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[30], VA 00636B80..00636BD6
    dd -1, 77
    db ` function GetGameObjectStateMachineActiveByHandle(gohandle: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyStateMachineActive(active: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[31], VA 00636BD8..00636C1D
    dd -1, 60
    db `procedure SetGameObjectMyStateMachineActive(active: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectStateMachineActiveByHandle(gohandle: Integer; active: Boolean) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectStateMachineActiveByHandle(gohandle: Integer; active: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[32], VA 00636C20..00636C7E
    dd -1, 85
    db `procedure SetGameObjectStateMachineActiveByHandle(gohandle: Integer; active: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyTrackPointMovementMode(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[33], VA 00636C80..00636CC2
    dd -1, 57
    db ` function GetGameObjectMyTrackPointMovementMode(): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectTrackPointMovementModeByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[34], VA 00636CC4..00636D1D
    dd -1, 80
    db ` function GetGameObjectTrackPointMovementModeByHandle(gohandle: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyTrackPointMovementModeInt(): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyTrackPointMovementModeInt(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[35], VA 00636D20..00636D66
    dd -1, 61
    db ` function GetGameObjectMyTrackPointMovementModeInt(): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectTrackPointMovementModeIntByHandle(gohandle: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[36], VA 00636D68..00636DC5
    dd -1, 84
    db ` function GetGameObjectTrackPointMovementModeIntByHandle(gohandle: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyTrackPointMovementMode(const movementmode: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyTrackPointMovementMode(const movementmode: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[37], VA 00636DC8..00636E1C
    dd -1, 75
    db `procedure SetGameObjectMyTrackPointMovementMode(const movementmode: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[38], VA 00636E1C..00636E89
    dd -1, 100
    db `procedure SetGameObjectTrackPointMovementModeByHandle(gohandle: Integer; const movementmode: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyTrackPointCurrentPointIndex(): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyTrackPointCurrentPointIndex(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[39], VA 00636E8C..00636ED4
    dd -1, 63
    db ` function GetGameObjectMyTrackPointCurrentPointIndex(): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[40], VA 00636ED4..00636F33
    dd -1, 86
    db ` function GetGameObjectTrackPointCurrentPointIndexByHandle(gohandle: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyTrackPointCurrentPointIndex(currentpointindex: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[41], VA 00636F34..00636F8D
    dd -1, 80
    db `procedure SetGameObjectMyTrackPointCurrentPointIndex(currentpointindex: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectTrackPointCurrentPointIndexByHandle(gohandle: Integer; currentpointindex: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectTrackPointCurrentPointIndexByHandle(gohandle: Integer; currentpointindex: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[42], VA 00636F90..00637002
    dd -1, 105
    db `procedure SetGameObjectTrackPointCurrentPointIndexByHandle(gohandle: Integer; currentpointindex: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyTrackPointAnimationNameMove(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[43], VA 00637004..0063704B
    dd -1, 62
    db ` function GetGameObjectMyTrackPointAnimationNameMove(): String`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectTrackPointAnimationNameMoveByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[44], VA 0063704C..006370AA
    dd -1, 85
    db ` function GetGameObjectTrackPointAnimationNameMoveByHandle(gohandle: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyTrackPointAnimationNames(const animationnamemove: String; const animationnamestand: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[45], VA 006370AC..00637129
    dd -1, 116
    db `procedure SetGameObjectMyTrackPointAnimationNames(const animationnamemove: String; const animationnamestand: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectTrackPointAnimationNamesByHandle(gohandle: Integer; const animationnamemove: String; const animationnamestand: String) (script-declaratio
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectTrackPointAnimationNamesByHandle(gohandle: Integer; const animationnamemove: String; const animationnamestand: String) (script-declaratio
; Script API declaration C3ScriptObjects.RegisterGameObjects[46], VA 0063712C..006371C2
    dd -1, 141
    db `procedure SetGameObjectTrackPointAnimationNamesByHandle(gohandle: Integer; const animationnamemove: String; const animationnamestand: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyTrackPointAnimationNameStand(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[47], VA 006371C4..0063720C
    dd -1, 63
    db ` function GetGameObjectMyTrackPointAnimationNameStand(): String`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[48], VA 0063720C..0063726B
    dd -1, 86
    db ` function GetGameObjectTrackPointAnimationNameStandByHandle(gohandle: Integer): String`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyTrackPointUseAnimationCycles(): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[49], VA 0063726C..006372B5
    dd -1, 64
    db ` function GetGameObjectMyTrackPointUseAnimationCycles(): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectTrackPointUseAnimationCyclesByHandle(gohandle: Integer): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectTrackPointUseAnimationCyclesByHandle(gohandle: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[50], VA 006372B8..00637318
    dd -1, 87
    db ` function GetGameObjectTrackPointUseAnimationCyclesByHandle(gohandle: Integer): Boolean`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[51], VA 00637318..00637373
    dd -1, 82
    db `procedure SetGameObjectMyTrackPointUseAnimationCycles(useanimationcycles: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectTrackPointUseAnimationCyclesByHandle(gohandle: Integer; useanimationcycles: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[52], VA 00637374..006373E8
    dd -1, 107
    db `procedure SetGameObjectTrackPointUseAnimationCyclesByHandle(gohandle: Integer; useanimationcycles: Boolean)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[53], VA 006373E8..0063742E
    dd -1, 61
    db ` function GetGameObjectMyTrackPointStartPointIndex(): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectTrackPointStartPointIndexByHandle(gohandle: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[54], VA 00637430..0063748D
    dd -1, 84
    db ` function GetGameObjectTrackPointStartPointIndexByHandle(gohandle: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyTrackPointEndPointIndex(): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyTrackPointEndPointIndex(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[55], VA 00637490..006374D4
    dd -1, 59
    db ` function GetGameObjectMyTrackPointEndPointIndex(): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[56], VA 006374D4..0063752F
    dd -1, 82
    db ` function GetGameObjectTrackPointEndPointIndexByHandle(gohandle: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectTrackPointRaycastArrow(gohandle: Integer; araycast: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[57], VA 00637530..0063758C
    dd -1, 83
    db `procedure SetGameObjectTrackPointRaycastArrow(gohandle: Integer; araycast: Boolean)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[58], VA 0063758C..006375DE
    dd -1, 73
    db ` function GetGameObjectTrackPointRaycastArrow(gohandle: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectMyTrackPointClear() (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[59], VA 006375E0..00637610
    dd -1, 39
    db `procedure GameObjectMyTrackPointClear()`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[60], VA 00637610..00637657
    dd -1, 62
    db `procedure GameObjectTrackPointClearByHandle(gohandle: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GameObjectMyTrackPointAdd(x: Float; y: Float; z: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[61], VA 00637658..006376A2
    dd -1, 65
    db `procedure GameObjectMyTrackPointAdd(x: Float; y: Float; z: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectTrackPointAddByHandle(gohandle: Integer; x: Float; y: Float; z: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[62], VA 006376A4..00637707
    dd -1, 90
    db `procedure GameObjectTrackPointAddByHandle(gohandle: Integer; x: Float; y: Float; z: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyPositionX(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[63], VA 00637708..0063773C
    dd -1, 43
    db ` function GetGameObjectMyPositionX(): Float`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[64], VA 0063773C..00637770
    dd -1, 43
    db ` function GetGameObjectMyPositionY(): Float`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[65], VA 00637770..006377A4
    dd -1, 43
    db ` function GetGameObjectMyPositionZ(): Float`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[66], VA 006377A4..006377EF
    dd -1, 66
    db ` function GetGameObjectPositionYByHandle(gohandle: Integer): Float`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectPositionZByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[67], VA 006377F0..0063783B
    dd -1, 66
    db ` function GetGameObjectPositionZByHandle(gohandle: Integer): Float`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectBoundingSphereByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[68], VA 0063783C..0063788C
    dd -1, 71
    db ` function GetGameObjectBoundingSphereByHandle(gohandle: Integer): Float`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[69], VA 0063788C..006378F2
    dd -1, 93
    db `procedure GetGameObjectTLFTransformedPositionZByHandle(gohandle: Integer; var x, y, z: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetGameObjectTLFTransformedPositionLocalByHandle(gohnd: Integer; var x, y, z: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[70], VA 006378F4..0063795B
    dd -1, 94
    db `procedure GetGameObjectTLFTransformedPositionLocalByHandle(gohnd: Integer; var x, y, z: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GetGameObjectTLFPositionByHandle(gohnd: Integer; var x, y, z: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[71], VA 0063795C..006379B3
    dd -1, 78
    db `procedure GetGameObjectTLFPositionByHandle(gohnd: Integer; var x, y, z: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GetGameObjectVectorTransformByHandle(gohnd: Integer; var x, y, z: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[72], VA 006379B4..00637A0F
    dd -1, 82
    db `procedure GetGameObjectVectorTransformByHandle(gohnd: Integer; var x, y, z: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GetGameObjectAbsoluteVectorTransformByHandle(gohnd: Integer; var x, y, z: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[73], VA 00637A10..00637A73
    dd -1, 90
    db `procedure GetGameObjectAbsoluteVectorTransformByHandle(gohnd: Integer; var x, y, z: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyPosition(x: Float; y: Float; z: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[74], VA 00637A74..00637ABC
    dd -1, 63
    db `procedure SetGameObjectMyPosition(x: Float; y: Float; z: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[75], VA 00637ABC..00637B1D
    dd -1, 88
    db `procedure SetGameObjectPositionByHandle(gohandle: Integer; x: Float; y: Float; z: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectMyVirtualMove(distance: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GameObjectMyVirtualMove(distance: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[76], VA 00637B20..00637B5B
    dd -1, 50
    db `procedure GameObjectMyVirtualMove(distance: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GameObjectVirtualMoveByHandle(gohandle: Integer; distance: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[77], VA 00637B5C..00637BB0
    dd -1, 75
    db `procedure GameObjectVirtualMoveByHandle(gohandle: Integer; distance: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[78], VA 00637BB0..00637C01
    dd -1, 72
    db `procedure GameObjectVirtualTurnByHandle(gohandle: Integer; angle: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectMyVirtualTurn(angle: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GameObjectMyVirtualTurn(angle: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[79], VA 00637C04..00637C3C
    dd -1, 47
    db `procedure GameObjectMyVirtualTurn(angle: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[80], VA 00637C3C..00637C70
    dd -1, 43
    db `procedure GameObjectMyLift(distance: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[81], VA 00637C70..00637CBD
    dd -1, 68
    db `procedure GameObjectLiftByHandle(gohandle: Integer; distance: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectMyMove(distance: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GameObjectMyMove(distance: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[82], VA 00637CC0..00637CF4
    dd -1, 43
    db `procedure GameObjectMyMove(distance: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[83], VA 00637CF4..00637D41
    dd -1, 68
    db `procedure GameObjectMoveByHandle(gohandle: Integer; distance: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectMyTranslate(tx: Float; ty: Float; tz: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GameObjectMyTranslate(tx: Float; ty: Float; tz: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[84], VA 00637D44..00637D8D
    dd -1, 64
    db `procedure GameObjectMyTranslate(tx: Float; ty: Float; tz: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectTranslateByHandle(gohandle: Integer; tx: Float; ty: Float; tz: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GameObjectTranslateByHandle(gohandle: Integer; tx: Float; ty: Float; tz: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[85], VA 00637D90..00637DF2
    dd -1, 89
    db `procedure GameObjectTranslateByHandle(gohandle: Integer; tx: Float; ty: Float; tz: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectMyMoveAround(pitchdelta: Float; turndelta: Float; anx: Float; any: Float; anz: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[86], VA 00637DF4..00637E66
    dd -1, 105
    db `procedure GameObjectMyMoveAround(pitchdelta: Float; turndelta: Float; anx: Float; any: Float; anz: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectMoveAroundByHandle(gohandle: Integer; pitchdelta: Float; turndelta: Float; anx: Float; any: Float; anz: Float) (script-declaration-storage-2
; Script API declaration C3ScriptObjects.RegisterGameObjects[87], VA 00637E68..00637EF3
    dd -1, 130
    db `procedure GameObjectMoveAroundByHandle(gohandle: Integer; pitchdelta: Float; turndelta: Float; anx: Float; any: Float; anz: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GameObjectMyPitch(angle: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[88], VA 00637EF4..00637F26
    dd -1, 41
    db `procedure GameObjectMyPitch(angle: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectPitchByHandle(gohandle: Integer; angle: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[89], VA 00637F28..00637F73
    dd -1, 66
    db `procedure GameObjectPitchByHandle(gohandle: Integer; angle: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GameObjectMyRoll(angle: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[90], VA 00637F74..00637FA5
    dd -1, 40
    db `procedure GameObjectMyRoll(angle: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectRollByHandle(gohandle: Integer; angle: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GameObjectRollByHandle(gohandle: Integer; angle: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[91], VA 00637FA8..00637FF2
    dd -1, 65
    db `procedure GameObjectRollByHandle(gohandle: Integer; angle: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectMyTurn(angle: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[92], VA 00637FF4..00638025
    dd -1, 40
    db `procedure GameObjectMyTurn(angle: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectTurnByHandle(gohandle: Integer; angle: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GameObjectTurnByHandle(gohandle: Integer; angle: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[93], VA 00638028..00638072
    dd -1, 65
    db `procedure GameObjectTurnByHandle(gohandle: Integer; angle: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectMyResetRotations() (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[94], VA 00638074..006380A3
    dd -1, 38
    db `procedure GameObjectMyResetRotations()`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GameObjectResetRotationsByHandle(gohandle: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[95], VA 006380A4..006380EA
    dd -1, 61
    db `procedure GameObjectResetRotationsByHandle(gohandle: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectMyResetAndPitchTurnRoll(degx: Float; degy: Float; degz: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[96], VA 006380EC..00638147
    dd -1, 82
    db `procedure GameObjectMyResetAndPitchTurnRoll(degx: Float; degy: Float; degz: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GameObjectResetAndPitchTurnRollByHandle(gohandle: Integer; degx: Float; degy: Float; degz: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[97], VA 00638148..006381BC
    dd -1, 107
    db `procedure GameObjectResetAndPitchTurnRollByHandle(gohandle: Integer; degx: Float; degy: Float; degz: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[98], VA 006381BC..0063820A
    dd -1, 69
    db `procedure GameObjectMyRotateAbsolute(rx: Float; ry: Float; rz: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectRotateAbsoluteByHandle(gohandle: Integer; rx: Float; ry: Float; rz: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[99], VA 0063820C..00638273
    dd -1, 94
    db `procedure GameObjectRotateAbsoluteByHandle(gohandle: Integer; rx: Float; ry: Float; rz: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GameObjectMySlide(distance: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[100], VA 00638274..006382A9
    dd -1, 44
    db `procedure GameObjectMySlide(distance: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectSlideByHandle(gohandle: Integer; distance: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GameObjectSlideByHandle(gohandle: Integer; distance: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[101], VA 006382AC..006382FA
    dd -1, 69
    db `procedure GameObjectSlideByHandle(gohandle: Integer; distance: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectMyPointTo(px: Float; py: Float; pz: Float; upx: Float; upy: Float; upz: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[102], VA 006382FC..00638367
    dd -1, 98
    db `procedure GameObjectMyPointTo(px: Float; py: Float; pz: Float; upx: Float; upy: Float; upz: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GameObjectPointToByHandle(gohandle: Integer; px: Float; py: Float; pz: Float; upx: Float; upy: Float; upz: Float) (script-declaration-storage-20261121
; Script API declaration C3ScriptObjects.RegisterGameObjects[103], VA 00638368..006383EC
    dd -1, 123
    db `procedure GameObjectPointToByHandle(gohandle: Integer; px: Float; py: Float; pz: Float; upx: Float; upy: Float; upz: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[104], VA 006383EC..00638421
    dd -1, 44
    db ` function GetGameObjectMyPitchAngle(): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectPitchAngleByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectPitchAngleByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[105], VA 00638424..00638470
    dd -1, 67
    db ` function GetGameObjectPitchAngleByHandle(gohandle: Integer): Float`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[106], VA 00638470..006384AF
    dd -1, 54
    db `procedure SetGameObjectMyPitchAngle(pitchangle: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectPitchAngleByHandle(gohandle: Integer; pitchangle: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[107], VA 006384B0..00638508
    dd -1, 79
    db `procedure SetGameObjectPitchAngleByHandle(gohandle: Integer; pitchangle: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[108], VA 00638508..0063853C
    dd -1, 43
    db ` function GetGameObjectMyRollAngle(): Float`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[109], VA 0063853C..00638587
    dd -1, 66
    db ` function GetGameObjectRollAngleByHandle(gohandle: Integer): Float`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyRollAngle(rollangle: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[110], VA 00638588..006385C5
    dd -1, 52
    db `procedure SetGameObjectMyRollAngle(rollangle: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectRollAngleByHandle(gohandle: Integer; rollangle: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectRollAngleByHandle(gohandle: Integer; rollangle: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[111], VA 006385C8..0063861E
    dd -1, 77
    db `procedure SetGameObjectRollAngleByHandle(gohandle: Integer; rollangle: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyTurnAngle(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[112], VA 00638620..00638654
    dd -1, 43
    db ` function GetGameObjectMyTurnAngle(): Float`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[113], VA 00638654..0063869F
    dd -1, 66
    db ` function GetGameObjectTurnAngleByHandle(gohandle: Integer): Float`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyTurnAngle(turnangle: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[114], VA 006386A0..006386DD
    dd -1, 52
    db `procedure SetGameObjectMyTurnAngle(turnangle: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectTurnAngleByHandle(gohandle: Integer; turnangle: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectTurnAngleByHandle(gohandle: Integer; turnangle: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[115], VA 006386E0..00638736
    dd -1, 77
    db `procedure SetGameObjectTurnAngleByHandle(gohandle: Integer; turnangle: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyScaleX(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[116], VA 00638738..00638769
    dd -1, 40
    db ` function GetGameObjectMyScaleX(): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectScaleXByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectScaleXByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[117], VA 0063876C..006387B4
    dd -1, 63
    db ` function GetGameObjectScaleXByHandle(gohandle: Integer): Float`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[118], VA 006387B4..006387E5
    dd -1, 40
    db ` function GetGameObjectMyScaleY(): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectScaleYByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectScaleYByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[119], VA 006387E8..00638830
    dd -1, 63
    db ` function GetGameObjectScaleYByHandle(gohandle: Integer): Float`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[120], VA 00638830..00638861
    dd -1, 40
    db ` function GetGameObjectMyScaleZ(): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectScaleZByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectScaleZByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[121], VA 00638864..006388AC
    dd -1, 63
    db ` function GetGameObjectScaleZByHandle(gohandle: Integer): Float`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[122], VA 006388AC..006388F1
    dd -1, 60
    db `procedure SetGameObjectMyScale(x: Float; y: Float; z: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectScaleByHandle(gohandle: Integer; x: Float; y: Float; z: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectScaleByHandle(gohandle: Integer; x: Float; y: Float; z: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[123], VA 006388F4..00638952
    dd -1, 85
    db `procedure SetGameObjectScaleByHandle(gohandle: Integer; x: Float; y: Float; z: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyTrackPointMoveStepInterval(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[124], VA 00638954..0063899B
    dd -1, 62
    db ` function GetGameObjectMyTrackPointMoveStepInterval(): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectTrackPointMoveStepIntervalByHandle(gohandle: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[125], VA 0063899C..006389FA
    dd -1, 85
    db ` function GetGameObjectTrackPointMoveStepIntervalByHandle(gohandle: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectTrackPointMoveStepIntervalByHandle(gohandle: Integer; movestepinterval: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[126], VA 006389FC..00638A6C
    dd -1, 103
    db `procedure SetGameObjectTrackPointMoveStepIntervalByHandle(gohandle: Integer; movestepinterval: Integer)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[127], VA 00638A6C..00638AB7
    dd -1, 66
    db ` function GetGameObjectPositionXByHandle(gohandle: Integer): Float`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyTrackPointMoveStepInterval(movestepinterval: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[128], VA 00638AB8..00638B0F
    dd -1, 78
    db `procedure SetGameObjectMyTrackPointMoveStepInterval(movestepinterval: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyTrackPointMoveStep(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[129], VA 00638B10..00638B4D
    dd -1, 52
    db ` function GetGameObjectMyTrackPointMoveStep(): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectTrackPointMoveStepByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectTrackPointMoveStepByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[130], VA 00638B50..00638BA4
    dd -1, 75
    db ` function GetGameObjectTrackPointMoveStepByHandle(gohandle: Integer): Float`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[131], VA 00638BA4..00638BE9
    dd -1, 60
    db `procedure SetGameObjectMyTrackPointMoveStep(movestep: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectTrackPointMoveStepByHandle(gohandle: Integer; movestep: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectTrackPointMoveStepByHandle(gohandle: Integer; movestep: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[132], VA 00638BEC..00638C4A
    dd -1, 85
    db `procedure SetGameObjectTrackPointMoveStepByHandle(gohandle: Integer; movestep: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyTrackPointTurnStepInterval(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[133], VA 00638C4C..00638C93
    dd -1, 62
    db ` function GetGameObjectMyTrackPointTurnStepInterval(): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectTrackPointTurnStepIntervalByHandle(gohandle: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[134], VA 00638C94..00638CF2
    dd -1, 85
    db ` function GetGameObjectTrackPointTurnStepIntervalByHandle(gohandle: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyTrackPointTurnStepInterval(turnstepinterval: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[135], VA 00638CF4..00638D4B
    dd -1, 78
    db `procedure SetGameObjectMyTrackPointTurnStepInterval(turnstepinterval: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectTrackPointTurnStepIntervalByHandle(gohandle: Integer; turnstepinterval: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[136], VA 00638D4C..00638DBC
    dd -1, 103
    db `procedure SetGameObjectTrackPointTurnStepIntervalByHandle(gohandle: Integer; turnstepinterval: Integer)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[137], VA 00638DBC..00638DF9
    dd -1, 52
    db ` function GetGameObjectMyTrackPointTurnStep(): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectTrackPointTurnStepByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectTrackPointTurnStepByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[138], VA 00638DFC..00638E50
    dd -1, 75
    db ` function GetGameObjectTrackPointTurnStepByHandle(gohandle: Integer): Float`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[139], VA 00638E50..00638E95
    dd -1, 60
    db `procedure SetGameObjectMyTrackPointTurnStep(turnstep: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectTrackPointTurnStepByHandle(gohandle: Integer; turnstep: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectTrackPointTurnStepByHandle(gohandle: Integer; turnstep: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[140], VA 00638E98..00638EF6
    dd -1, 85
    db `procedure SetGameObjectTrackPointTurnStepByHandle(gohandle: Integer; turnstep: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectTrackPointFollowAutoMovement(gohandle: Integer; bauto: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[141], VA 00638EF8..00638F57
    dd -1, 86
    db `procedure SetGameObjectTrackPointFollowAutoMovement(gohandle: Integer; bauto: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectTrackPointFollowMinMoveStep(gohandle: Integer; min: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[142], VA 00638F58..00638FB2
    dd -1, 81
    db `procedure SetGameObjectTrackPointFollowMinMoveStep(gohandle: Integer; min: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectTrackPointFollowMaxMoveStep(gohandle: Integer; max: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[143], VA 00638FB4..0063900E
    dd -1, 81
    db `procedure SetGameObjectTrackPointFollowMaxMoveStep(gohandle: Integer; max: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectTrackPointFollowMinTurnStep(gohandle: Integer; min: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[144], VA 00639010..0063906A
    dd -1, 81
    db `procedure SetGameObjectTrackPointFollowMinTurnStep(gohandle: Integer; min: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectTrackPointFollowMaxTurnStep(gohandle: Integer; max: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[145], VA 0063906C..006390C6
    dd -1, 81
    db `procedure SetGameObjectTrackPointFollowMaxTurnStep(gohandle: Integer; max: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectTrackPointFollowMoveMaxRange(gohandle: Integer; range: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[146], VA 006390C8..00639125
    dd -1, 84
    db `procedure SetGameObjectTrackPointFollowMoveMaxRange(gohandle: Integer; range: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectTrackPointFollowAnimMove(gohandle: Integer; const s: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectTrackPointFollowAnimMove(gohandle: Integer; const s: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[147], VA 00639128..00639184
    dd -1, 83
    db `procedure SetGameObjectTrackPointFollowAnimMove(gohandle: Integer; const s: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[148], VA 00639184..006391E1
    dd -1, 84
    db `procedure SetGameObjectTrackPointFollowAnimStand(gohandle: Integer; const s: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyVirtualUpX(): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyVirtualUpX(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[149], VA 006391E4..00639219
    dd -1, 44
    db ` function GetGameObjectMyVirtualUpX(): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyVirtualUpY(): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyVirtualUpY(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[150], VA 0063921C..00639251
    dd -1, 44
    db ` function GetGameObjectMyVirtualUpY(): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyVirtualUpZ(): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyVirtualUpZ(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[151], VA 00639254..00639289
    dd -1, 44
    db ` function GetGameObjectMyVirtualUpZ(): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectVirtualUpXByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectVirtualUpXByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[152], VA 0063928C..006392D8
    dd -1, 67
    db ` function GetGameObjectVirtualUpXByHandle(gohandle: Integer): Float`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[153], VA 006392D8..00639324
    dd -1, 67
    db ` function GetGameObjectVirtualUpYByHandle(gohandle: Integer): Float`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[154], VA 00639324..00639370
    dd -1, 67
    db ` function GetGameObjectVirtualUpZByHandle(gohandle: Integer): Float`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[155], VA 00639370..006393B9
    dd -1, 64
    db `procedure SetGameObjectMyVirtualUp(x: Float; y: Float; z: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectVirtualUpByHandle(gohandle: Integer; x: Float; y: Float; z: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectVirtualUpByHandle(gohandle: Integer; x: Float; y: Float; z: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[156], VA 006393BC..0063941E
    dd -1, 89
    db `procedure SetGameObjectVirtualUpByHandle(gohandle: Integer; x: Float; y: Float; z: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectStateTargetPositionXByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[157], VA 00639420..00639476
    dd -1, 77
    db ` function GetGameObjectStateTargetPositionXByHandle(gohandle: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectStateTargetPositionYByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[158], VA 00639478..006394CE
    dd -1, 77
    db ` function GetGameObjectStateTargetPositionYByHandle(gohandle: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectStateTargetPositionZByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[159], VA 006394D0..00639526
    dd -1, 77
    db ` function GetGameObjectStateTargetPositionZByHandle(gohandle: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyStateTargetPositionX(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[160], VA 00639528..00639567
    dd -1, 54
    db ` function GetGameObjectMyStateTargetPositionX(): Float`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyStateTargetPositionY(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[161], VA 00639568..006395A7
    dd -1, 54
    db ` function GetGameObjectMyStateTargetPositionY(): Float`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyStateTargetPositionZ(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[162], VA 006395A8..006395E7
    dd -1, 54
    db ` function GetGameObjectMyStateTargetPositionZ(): Float`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyStateTargetPosition(x: Float; y: Float; z: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[163], VA 006395E8..0063963B
    dd -1, 74
    db `procedure SetGameObjectMyStateTargetPosition(x: Float; y: Float; z: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectStateTargetPositionByHandle(gohandle: Integer; x: Float; y: Float; z: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[164], VA 0063963C..006396A8
    dd -1, 99
    db `procedure SetGameObjectStateTargetPositionByHandle(gohandle: Integer; x: Float; y: Float; z: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[165], VA 006396A8..006396E9
    dd -1, 56
    db ` function GetGameObjectMyStateMachineInterval(): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectStateMachineIntervalByHandle(gohandle: Integer): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectStateMachineIntervalByHandle(gohandle: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[166], VA 006396EC..00639744
    dd -1, 79
    db ` function GetGameObjectStateMachineIntervalByHandle(gohandle: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[167], VA 00639744..0063978D
    dd -1, 64
    db `procedure SetGameObjectMyStateMachineInterval(interval: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectStateMachineIntervalByHandle(gohandle: Integer; interval: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectStateMachineIntervalByHandle(gohandle: Integer; interval: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[168], VA 00639790..006397F2
    dd -1, 89
    db `procedure SetGameObjectStateMachineIntervalByHandle(gohandle: Integer; interval: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyStateName(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[169], VA 006397F4..00639829
    dd -1, 44
    db ` function GetGameObjectMyStateName(): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectStateNameByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectStateNameByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[170], VA 0063982C..00639878
    dd -1, 67
    db ` function GetGameObjectStateNameByHandle(gohandle: Integer): String`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[171], VA 00639878..006398BD
    dd -1, 60
    db `procedure GameObjectMySwitchToState(const statename: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectSwitchToStateByHandle(gohandle: Integer; const statename: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GameObjectSwitchToStateByHandle(gohandle: Integer; const statename: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[172], VA 006398C0..0063991E
    dd -1, 85
    db `procedure GameObjectSwitchToStateByHandle(gohandle: Integer; const statename: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure ReloadGameObjectBaseName(gohandle: Integer; const aracename, anewbase: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[173], VA 00639920..00639981
    dd -1, 88
    db `procedure ReloadGameObjectBaseName(gohandle: Integer; const aracename, anewbase: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure ReloadGameObjectProperties(gohandle: Integer; const aracename, anewbase: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure ReloadGameObjectProperties(gohandle: Integer; const aracename, anewbase: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[174], VA 00639984..006399E7
    dd -1, 90
    db `procedure ReloadGameObjectProperties(gohandle: Integer; const aracename, anewbase: String)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectBaseNameByIndex(const playername: String; index: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[175], VA 006399E8..00639A49
    dd -1, 88
    db ` function GetGameObjectBaseNameByIndex(const playername: String; index: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyBaseName(): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyBaseName(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[176], VA 00639A4C..00639A80
    dd -1, 43
    db ` function GetGameObjectMyBaseName(): String`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[177], VA 00639A80..00639ACD
    dd -1, 68
    db ` function GetGameObjectPlayerNameByHandle(gohandle: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectBaseNameByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectBaseNameByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[178], VA 00639AD0..00639B1B
    dd -1, 66
    db ` function GetGameObjectBaseNameByHandle(gohandle: Integer): String`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectCustomNameByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[179], VA 00639B1C..00639B69
    dd -1, 68
    db ` function GetGameObjectCustomNameByHandle(gohandle: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectCustomNameByHandle(gohandle: Integer; const sname: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectCustomNameByHandle(gohandle: Integer; const sname: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[180], VA 00639B6C..00639BC6
    dd -1, 81
    db `procedure SetGameObjectCustomNameByHandle(gohandle: Integer; const sname: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyIndex(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[181], VA 00639BC8..00639BFA
    dd -1, 41
    db ` function GetGameObjectMyIndex(): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectCustomNameByIndex(const playername: String; index: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[182], VA 00639BFC..00639C5F
    dd -1, 90
    db ` function GetGameObjectCustomNameByIndex(const playername: String; index: Integer): String`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GameObjectByIndexSwitchToState(const playername: String; index: Integer; const statename: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[183], VA 00639C60..00639CD4
    dd -1, 107
    db `procedure GameObjectByIndexSwitchToState(const playername: String; index: Integer; const statename: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[184], VA 00639CD4..00639D1D
    dd -1, 64
    db `procedure SetGameObjectMyPlayerName(const newplayername: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectPlayerNameByHandle(gohandle: Integer; const newplayername: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectPlayerNameByHandle(gohandle: Integer; const newplayername: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[185], VA 00639D20..00639D82
    dd -1, 89
    db `procedure SetGameObjectPlayerNameByHandle(gohandle: Integer; const newplayername: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyVirtualDirection(x: Float; y: Float; z: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[186], VA 00639D84..00639DD4
    dd -1, 71
    db `procedure SetGameObjectMyVirtualDirection(x: Float; y: Float; z: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[187], VA 00639DD4..00639E3D
    dd -1, 96
    db `procedure SetGameObjectVirtualDirectionByHandle(gohandle: Integer; x: Float; y: Float; z: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyEpsilonDistance(): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyEpsilonDistance(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[188], VA 00639E40..00639E7A
    dd -1, 49
    db ` function GetGameObjectMyEpsilonDistance(): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectEpsilonDistanceByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[189], VA 00639E7C..00639ECD
    dd -1, 72
    db ` function GetGameObjectEpsilonDistanceByHandle(gohandle: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyEpsilonDistance(epsilondistance: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyEpsilonDistance(epsilondistance: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[190], VA 00639ED0..00639F19
    dd -1, 64
    db `procedure SetGameObjectMyEpsilonDistance(epsilondistance: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectEpsilonDistanceByHandle(gohandle: Integer; epsilondistance: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectEpsilonDistanceByHandle(gohandle: Integer; epsilondistance: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[191], VA 00639F1C..00639F7E
    dd -1, 89
    db `procedure SetGameObjectEpsilonDistanceByHandle(gohandle: Integer; epsilondistance: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyEpsilonAngle(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[192], VA 00639F80..00639FB7
    dd -1, 46
    db ` function GetGameObjectMyEpsilonAngle(): Float`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectEpsilonAngleByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[193], VA 00639FB8..0063A006
    dd -1, 69
    db ` function GetGameObjectEpsilonAngleByHandle(gohandle: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyEpsilonAngle(epsilonangle: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[194], VA 0063A008..0063A04B
    dd -1, 58
    db `procedure SetGameObjectMyEpsilonAngle(epsilonangle: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectEpsilonAngleByHandle(gohandle: Integer; epsilonangle: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[195], VA 0063A04C..0063A0A8
    dd -1, 83
    db `procedure SetGameObjectEpsilonAngleByHandle(gohandle: Integer; epsilonangle: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[196], VA 0063A0A8..0063A125
    dd -1, 116
    db `procedure GameObjectMyCreatePath(startx: Float; starty: Float; startz: Float; endx: Float; endy: Float; endz: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectMyAddPath(endx: Float; endy: Float; endz: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GameObjectMyAddPath(endx: Float; endy: Float; endz: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[197], VA 0063A128..0063A175
    dd -1, 68
    db `procedure GameObjectMyAddPath(endx: Float; endy: Float; endz: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyOffsetY(y: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyOffsetY(y: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[198], VA 0063A178..0063A1AB
    dd -1, 42
    db `procedure SetGameObjectMyOffsetY(y: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectOffsetYByHandle(gohandle: Integer; y: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[199], VA 0063A1AC..0063A1F8
    dd -1, 67
    db `procedure SetGameObjectOffsetYByHandle(gohandle: Integer; y: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[200], VA 0063A1F8..0063A228
    dd -1, 39
    db ` function GetGameObjectMyOffsetY: Float`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[201], VA 0063A228..0063A277
    dd -1, 70
    db ` function GetGameObjectOffsetYByHandle(const gohandle: Integer): Float`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyTargetObjectByHandle(gohandle: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[202], VA 0063A278..0063A2C1
    dd -1, 64
    db `procedure SetGameObjectMyTargetObjectByHandle(gohandle: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectTargetObjectByHandle(gohandle: Integer; targetgohandle: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectTargetObjectByHandle(gohandle: Integer; targetgohandle: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[203], VA 0063A2C4..0063A324
    dd -1, 87
    db `procedure SetGameObjectTargetObjectByHandle(gohandle: Integer; targetgohandle: Integer)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[204], VA 0063A324..0063A374
    dd -1, 71
    db `procedure SetGameObjectMyTargetRotatingMode(const rotatingmode: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[205], VA 0063A374..0063A3DD
    dd -1, 96
    db `procedure SetGameObjectTargetRotatingModeByHandle(gohandle: Integer; const rotatingmode: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GameObjectMySetupRotatingToDirection(dirx, diry, dirz: Float; const sturnleft: String; const sturnright: String; const sidle: String; fanimangle: Float
    db C3AlignZero27 ; zero alignment before function GameObjectMySetupRotatingToDirection(dirx, diry, dirz: Float; const sturnleft: String; const sturnright: String; const sidle: String; fanimangle: Float
; Script API declaration C3ScriptObjects.RegisterGameObjects[206], VA 0063A3E0..0063A4DA
    dd -1, 241
    db ` function GameObjectMySetupRotatingToDirection(dirx, diry, dirz: Float; const sturnleft: String; const sturnright: String; const sidle: String; fanimangle: Float; animtimeinterval: Integer; fminturnangle: Float; busecycles: Boolean): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GameObjectMySetupRotatingToTarget(posx, posy, posz: Float; const sturnleft: String; const sturnright: String; const sidle: String; fanimangle: Float; a
; Script API declaration C3ScriptObjects.RegisterGameObjects[207], VA 0063A4DC..0063A5D3
    dd -1, 238
    db ` function GameObjectMySetupRotatingToTarget(posx, posy, posz: Float; const sturnleft: String; const sturnright: String; const sidle: String; fanimangle: Float; animtimeinterval: Integer; fminturnangle: Float; busecycles: Boolean): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function GameObjectSetupRotatingToDirectionByHandle(gohnd: Integer; dirx, diry, dirz: Float; const turnleft, turnright, idle: String; animangle: Float; animtime
; Script API declaration C3ScriptObjects.RegisterGameObjects[208], VA 0063A5D4..0063A6C2
    dd -1, 229
    db ` function GameObjectSetupRotatingToDirectionByHandle(gohnd: Integer; dirx, diry, dirz: Float; const turnleft, turnright, idle: String; animangle: Float; animtimeinterval: Integer; minturnangle: Float; usecycles: Boolean): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GameObjectSetupRotatingToTargetByHandle(gohnd: Integer; posx, posy, posz: Float; const turnleft, turnright, idle: String; animangle: Float; animtimeint
; Script API declaration C3ScriptObjects.RegisterGameObjects[209], VA 0063A6C4..0063A7AF
    dd -1, 226
    db ` function GameObjectSetupRotatingToTargetByHandle(gohnd: Integer; posx, posy, posz: Float; const turnleft, turnright, idle: String; animangle: Float; animtimeinterval: Integer; minturnangle: Float; usecycles: Boolean): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyRotatingTargetVector(x: Float; y: Float; z: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[210], VA 0063A7B0..0063A804
    dd -1, 75
    db `procedure SetGameObjectMyRotatingTargetVector(x: Float; y: Float; z: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[211], VA 0063A804..0063A871
    dd -1, 100
    db `procedure SetGameObjectRotatingTargetVectorByHandle(gohandle: Integer; x: Float; y: Float; z: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetGameObjectMyRotatingTargetVector(var x: Float; var y: Float; var z: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GetGameObjectMyRotatingTargetVector(var x: Float; var y: Float; var z: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[212], VA 0063A874..0063A8D4
    dd -1, 87
    db `procedure GetGameObjectMyRotatingTargetVector(var x: Float; var y: Float; var z: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[213], VA 0063A8D4..0063A94D
    dd -1, 112
    db `procedure GetGameObjectRotatingTargetVectorByHandle(gohandle: Integer; var x: Float; var y: Float; var z: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyRotatingTargetCoords(x: Float; y: Float; z: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyRotatingTargetCoords(x: Float; y: Float; z: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[214], VA 0063A950..0063A9A4
    dd -1, 75
    db `procedure SetGameObjectMyRotatingTargetCoords(x: Float; y: Float; z: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[215], VA 0063A9A4..0063AA11
    dd -1, 100
    db `procedure SetGameObjectRotatingTargetCoordsByHandle(gohandle: Integer; x: Float; y: Float; z: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetGameObjectMyRotatingTargetCoords(var x: Float;var y: Float;var  z: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GetGameObjectMyRotatingTargetCoords(var x: Float;var y: Float;var  z: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[216], VA 0063AA14..0063AA73
    dd -1, 86
    db `procedure GetGameObjectMyRotatingTargetCoords(var x: Float;var y: Float;var  z: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GetGameObjectRotatingTargetCoordsByHandle(gohandle: Integer; var x: Float; var y: Float; var z: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[217], VA 0063AA74..0063AAED
    dd -1, 112
    db `procedure GetGameObjectRotatingTargetCoordsByHandle(gohandle: Integer; var x: Float; var y: Float; var z: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectOnStateFrameChangedByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectOnStateFrameChangedByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[218], VA 0063AAF0..0063AB46
    dd -1, 77
    db ` function GetGameObjectOnStateFrameChangedByHandle(gohandle: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectOnStateFrameChangedByHandle(gohandle: Integer; const state: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[219], VA 0063AB48..0063ABAB
    dd -1, 90
    db `procedure SetGameObjectOnStateFrameChangedByHandle(gohandle: Integer; const state: String)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyOnStateFrameChanged(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[220], VA 0063ABAC..0063ABEB
    dd -1, 54
    db ` function GetGameObjectMyOnStateFrameChanged(): String`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyOnStateFrameChanged(const state: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[221], VA 0063ABEC..0063AC36
    dd -1, 65
    db `procedure SetGameObjectMyOnStateFrameChanged(const state: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectOnStateEndFrameReachedByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[222], VA 0063AC38..0063AC91
    dd -1, 80
    db ` function GetGameObjectOnStateEndFrameReachedByHandle(gohandle: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectOnStateEndFrameReachedByHandle(gohandle: Integer; const state: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectOnStateEndFrameReachedByHandle(gohandle: Integer; const state: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[223], VA 0063AC94..0063ACFA
    dd -1, 93
    db `procedure SetGameObjectOnStateEndFrameReachedByHandle(gohandle: Integer; const state: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyOnStateEndFrameReached(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[224], VA 0063ACFC..0063AD3E
    dd -1, 57
    db ` function GetGameObjectMyOnStateEndFrameReached(): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyOnStateEndFrameReached(const state: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[225], VA 0063AD40..0063AD8D
    dd -1, 68
    db `procedure SetGameObjectMyOnStateEndFrameReached(const state: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectOnStateStartFrameReachedByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectOnStateStartFrameReachedByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[226], VA 0063AD90..0063ADEB
    dd -1, 82
    db ` function GetGameObjectOnStateStartFrameReachedByHandle(gohandle: Integer): String`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectOnStateStartFrameReachedByHandle(gohandle: Integer; const state: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[227], VA 0063ADEC..0063AE54
    dd -1, 95
    db `procedure SetGameObjectOnStateStartFrameReachedByHandle(gohandle: Integer; const state: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[228], VA 0063AE54..0063AE98
    dd -1, 59
    db ` function GetGameObjectMyOnStateStartFrameReached(): String`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[229], VA 0063AE98..0063AEE7
    dd -1, 70
    db `procedure SetGameObjectMyOnStateStartFrameReached(const state: String)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectOnStatePointChangedByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[230], VA 0063AEE8..0063AF3E
    dd -1, 77
    db ` function GetGameObjectOnStatePointChangedByHandle(gohandle: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectOnStatePointChangedByHandle(gohandle: Integer; const state: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[231], VA 0063AF40..0063AFA3
    dd -1, 90
    db `procedure SetGameObjectOnStatePointChangedByHandle(gohandle: Integer; const state: String)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyOnStatePointChanged(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[232], VA 0063AFA4..0063AFE3
    dd -1, 54
    db ` function GetGameObjectMyOnStatePointChanged(): String`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyOnStatePointChanged(const state: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[233], VA 0063AFE4..0063B02E
    dd -1, 65
    db `procedure SetGameObjectMyOnStatePointChanged(const state: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectOnStateEndPointReachedByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[234], VA 0063B030..0063B089
    dd -1, 80
    db ` function GetGameObjectOnStateEndPointReachedByHandle(gohandle: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectOnStateEndPointReachedByHandle(gohandle: Integer; const state: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectOnStateEndPointReachedByHandle(gohandle: Integer; const state: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[235], VA 0063B08C..0063B0F2
    dd -1, 93
    db `procedure SetGameObjectOnStateEndPointReachedByHandle(gohandle: Integer; const state: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyOnStateEndPointReached(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[236], VA 0063B0F4..0063B136
    dd -1, 57
    db ` function GetGameObjectMyOnStateEndPointReached(): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyOnStateEndPointReached(const state: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[237], VA 0063B138..0063B185
    dd -1, 68
    db `procedure SetGameObjectMyOnStateEndPointReached(const state: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectOnStateStartPointReachedByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectOnStateStartPointReachedByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[238], VA 0063B188..0063B1E3
    dd -1, 82
    db ` function GetGameObjectOnStateStartPointReachedByHandle(gohandle: Integer): String`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectOnStateStartPointReachedByHandle(gohandle: Integer; const state: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[239], VA 0063B1E4..0063B24C
    dd -1, 95
    db `procedure SetGameObjectOnStateStartPointReachedByHandle(gohandle: Integer; const state: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[240], VA 0063B24C..0063B290
    dd -1, 59
    db ` function GetGameObjectMyOnStateStartPointReached(): String`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[241], VA 0063B290..0063B2DF
    dd -1, 70
    db `procedure SetGameObjectMyOnStateStartPointReached(const state: String)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyFly(fly: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[242], VA 0063B2E0..0063B313
    dd -1, 42
    db `procedure SetGameObjectMyFly(fly: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectFlyByHandle(gohandle: Integer; fly: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[243], VA 0063B314..0063B360
    dd -1, 67
    db `procedure SetGameObjectFlyByHandle(gohandle: Integer; fly: Boolean)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[244], VA 0063B360..0063B41C
    dd -1, 179
    db `procedure SetGameObjectMyArrow(startpositionx: Float; startpositiony: Float; startpositionz: Float; dirx: Float; diry: Float; dirz: Float; angle: Float; speed: Float; time: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[245], VA 0063B41C..0063B4F1
    dd -1, 204
    db `procedure SetGameObjectArrowByHandle(gohandle: Integer; startpositionx: Float; startpositiony: Float; startpositionz: Float; dirx: Float; diry: Float; dirz: Float; angle: Float; speed: Float; time: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyTransformedVirtualDirectionX(): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyTransformedVirtualDirectionX(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[246], VA 0063B4F4..0063B53B
    dd -1, 62
    db ` function GetGameObjectMyTransformedVirtualDirectionX(): Float`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyTransformedVirtualDirectionY(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[247], VA 0063B53C..0063B583
    dd -1, 62
    db ` function GetGameObjectMyTransformedVirtualDirectionY(): Float`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyTransformedVirtualDirectionZ(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[248], VA 0063B584..0063B5CB
    dd -1, 62
    db ` function GetGameObjectMyTransformedVirtualDirectionZ(): Float`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyInterval(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[249], VA 0063B5CC..0063B601
    dd -1, 44
    db ` function GetGameObjectMyInterval(): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyInterval(interval: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyInterval(interval: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[250], VA 0063B604..0063B641
    dd -1, 52
    db `procedure SetGameObjectMyInterval(interval: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectAnimationCyclesModeByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectAnimationCyclesModeByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[251], VA 0063B644..0063B69A
    dd -1, 77
    db ` function GetGameObjectAnimationCyclesModeByHandle(gohandle: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectAnimationCyclesModeByHandle(gohandle: Integer; const animationcyclesmode: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[252], VA 0063B69C..0063B70D
    dd -1, 104
    db `procedure SetGameObjectAnimationCyclesModeByHandle(gohandle: Integer; const animationcyclesmode: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyAnimationCyclesMode(): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyAnimationCyclesMode(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[253], VA 0063B710..0063B74F
    dd -1, 54
    db ` function GetGameObjectMyAnimationCyclesMode(): String`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyAnimationCyclesMode(const animationcyclesmode: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[254], VA 0063B750..0063B7A8
    dd -1, 79
    db `procedure SetGameObjectMyAnimationCyclesMode(const animationcyclesmode: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[255], VA 0063B7A8..0063B802
    dd -1, 81
    db ` function GetGameObjectOnStateEndCyclesReachedByHandle(gohandle: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectOnStateEndCyclesReachedByHandle(gohandle: Integer; const state: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[256], VA 0063B804..0063B86B
    dd -1, 94
    db `procedure SetGameObjectOnStateEndCyclesReachedByHandle(gohandle: Integer; const state: String)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyOnStateEndCyclesReached(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[257], VA 0063B86C..0063B8AF
    dd -1, 58
    db ` function GetGameObjectMyOnStateEndCyclesReached(): String`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyOnStateEndCyclesReached(const state: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[258], VA 0063B8B0..0063B8FE
    dd -1, 69
    db `procedure SetGameObjectMyOnStateEndCyclesReached(const state: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectOnStateStartCyclesReachedByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[259], VA 0063B900..0063B95C
    dd -1, 83
    db ` function GetGameObjectOnStateStartCyclesReachedByHandle(gohandle: Integer): String`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[260], VA 0063B95C..0063B9C5
    dd -1, 96
    db `procedure SetGameObjectOnStateStartCyclesReachedByHandle(gohandle: Integer; const state: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyOnStateStartCyclesReached(): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyOnStateStartCyclesReached(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[261], VA 0063B9C8..0063BA0D
    dd -1, 60
    db ` function GetGameObjectMyOnStateStartCyclesReached(): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyOnStateStartCyclesReached(const state: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyOnStateStartCyclesReached(const state: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[262], VA 0063BA10..0063BA60
    dd -1, 71
    db `procedure SetGameObjectMyOnStateStartCyclesReached(const state: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[263], VA 0063BA60..0063BAB9
    dd -1, 80
    db ` function GetGameObjectOnStateDistanceToPointByHandle(gohandle: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectOnStateDistanceToPointByHandle(gohandle: Integer; const state: String; distance: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectOnStateDistanceToPointByHandle(gohandle: Integer; const state: String; distance: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[264], VA 0063BABC..0063BB33
    dd -1, 110
    db `procedure SetGameObjectOnStateDistanceToPointByHandle(gohandle: Integer; const state: String; distance: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyOnStateDistanceToPoint(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[265], VA 0063BB34..0063BB76
    dd -1, 57
    db ` function GetGameObjectMyOnStateDistanceToPoint(): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyOnStateDistanceToPoint(const state: String; distance: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[266], VA 0063BB78..0063BBD6
    dd -1, 85
    db `procedure SetGameObjectMyOnStateDistanceToPoint(const state: String; distance: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyArrowTargetCoords(startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; target
; Script API declaration C3ScriptObjects.RegisterGameObjects[267], VA 0063BBD8..0063BCAA
    dd -1, 201
    db `procedure SetGameObjectMyArrowTargetCoords(startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; targetcoordz: Float; speed: Float; time: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectArrowTargetCoordsByHandle(gohandle: Integer; startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; ta
; Script API declaration C3ScriptObjects.RegisterGameObjects[268], VA 0063BCAC..0063BD97
    dd -1, 226
    db `procedure SetGameObjectArrowTargetCoordsByHandle(gohandle: Integer; startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; targetcoordz: Float; speed: Float; time: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyArrowTargetCoordsAngle(startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; t
; Script API declaration C3ScriptObjects.RegisterGameObjects[269], VA 0063BD98..0063BE6F
    dd -1, 206
    db `procedure SetGameObjectMyArrowTargetCoordsAngle(startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; targetcoordz: Float; angle: Float; time: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectArrowTargetCoordsAngleByHandle(gohandle: Integer; startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Floa
; Script API declaration C3ScriptObjects.RegisterGameObjects[270], VA 0063BE70..0063BF60
    dd -1, 231
    db `procedure SetGameObjectArrowTargetCoordsAngleByHandle(gohandle: Integer; startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; targetcoordz: Float; angle: Float; time: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[271], VA 0063BF60..0063C067
    dd -1, 254
    db `procedure SetGameObjectArrowTargetCoordsAngleExByHandle(gohandle: Integer; startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; targetcoordz: Float; angle: Float; time: Float; visiblespeed: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyOnStateDirectionReached(const state: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[272], VA 0063C068..0063C0B6
    dd -1, 69
    db `procedure SetGameObjectMyOnStateDirectionReached(const state: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyOnStateDirectionReached(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[273], VA 0063C0B8..0063C0FB
    dd -1, 58
    db ` function GetGameObjectMyOnStateDirectionReached(): String`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectOnStateDirectionReachedByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[274], VA 0063C0FC..0063C156
    dd -1, 81
    db ` function GetGameObjectOnStateDirectionReachedByHandle(gohandle: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectOnStateDirectionReachedByHandle(gohandle: Integer; const state: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[275], VA 0063C158..0063C1BF
    dd -1, 94
    db `procedure SetGameObjectOnStateDirectionReachedByHandle(gohandle: Integer; const state: String)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyOnStateArrowTargetReached(const state: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[276], VA 0063C1C0..0063C210
    dd -1, 71
    db `procedure SetGameObjectMyOnStateArrowTargetReached(const state: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[277], VA 0063C210..0063C279
    dd -1, 96
    db `procedure SetGameObjectOnStateArrowTargetReachedByHandle(gohandle: Integer; const state: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectOnStateArrowTargetReachedByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectOnStateArrowTargetReachedByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[278], VA 0063C27C..0063C2D8
    dd -1, 83
    db ` function GetGameObjectOnStateArrowTargetReachedByHandle(gohandle: Integer): String`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[279], VA 0063C2D8..0063C31D
    dd -1, 60
    db ` function GetGameObjectMyOnStateArrowTargetReached(): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyArrowTargetEpsilonDistance(distance: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyArrowTargetEpsilonDistance(distance: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[280], VA 0063C320..0063C36D
    dd -1, 68
    db `procedure SetGameObjectMyArrowTargetEpsilonDistance(distance: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyArrowTargetEpsilonDistance(): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyArrowTargetEpsilonDistance(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[281], VA 0063C370..0063C3B5
    dd -1, 60
    db ` function GetGameObjectMyArrowTargetEpsilonDistance(): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectArrowTargetEpsilonDistanceByHandle(gohandle: Integer; distance: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectArrowTargetEpsilonDistanceByHandle(gohandle: Integer; distance: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[282], VA 0063C3B8..0063C41E
    dd -1, 93
    db `procedure SetGameObjectArrowTargetEpsilonDistanceByHandle(gohandle: Integer; distance: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyTargetObjectPlayerName(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[283], VA 0063C420..0063C462
    dd -1, 57
    db ` function GetGameObjectMyTargetObjectPlayerName(): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyTargetObjectCustomName(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[284], VA 0063C464..0063C4A6
    dd -1, 57
    db ` function GetGameObjectMyTargetObjectCustomName(): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectExecuteStateByHandle(gohandle: Integer; const state: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[285], VA 0063C4A8..0063C501
    dd -1, 80
    db `procedure GameObjectExecuteStateByHandle(gohandle: Integer; const state: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectDelayExecuteStateNameByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectDelayExecuteStateNameByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[286], VA 0063C504..0063C55C
    dd -1, 79
    db ` function GetGameObjectDelayExecuteStateNameByHandle(gohandle: Integer): String`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[287], VA 0063C55C..0063C5A2
    dd -1, 61
    db `procedure GameObjectClearVariablesByHandle(gohandle: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectDelayExecuteStateByHandle(gohandle: Integer; const state: String; ftime: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[288], VA 0063C5A4..0063C610
    dd -1, 99
    db `procedure GameObjectDelayExecuteStateByHandle(gohandle: Integer; const state: String; ftime: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[289], VA 0063C610..0063C663
    dd -1, 74
    db `procedure GameObjectMyDelayExecuteState(const state: String; ftime: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GameObjectCancelDelayExecuteStateByHandle(gohandle: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[290], VA 0063C664..0063C6B3
    dd -1, 70
    db `procedure GameObjectCancelDelayExecuteStateByHandle(gohandle: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GameObjectMyCancelDelayExecuteState (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[291], VA 0063C6B4..0063C6EA
    dd -1, 45
    db `procedure GameObjectMyCancelDelayExecuteState`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectValueByHandle(gohandle: Integer; const key: String; const value: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[292], VA 0063C6EC..0063C754
    dd -1, 95
    db `procedure SetGameObjectValueByHandle(gohandle: Integer; const key: String; const value: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[293], VA 0063C754..0063C7AF
    dd -1, 82
    db ` function GetGameObjectValueByHandle(gohandle: Integer; const key: String): String`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectPlayableObjectByHandle(gohandle: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[294], VA 0063C7B0..0063C802
    dd -1, 73
    db ` function GetGameObjectPlayableObjectByHandle(gohandle: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectPlayableObjectByHandle(gohandle: Integer; playableobject: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[295], VA 0063C804..0063C866
    dd -1, 89
    db `procedure SetGameObjectPlayableObjectByHandle(gohandle: Integer; playableobject: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyPlayableObject(): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[296], VA 0063C868..0063C8A3
    dd -1, 50
    db ` function GetGameObjectMyPlayableObject(): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyPlayableObject(playableobject: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[297], VA 0063C8A4..0063C8ED
    dd -1, 64
    db `procedure SetGameObjectMyPlayableObject(playableobject: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyOnStateObservationTargetReached(const state: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyOnStateObservationTargetReached(const state: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[298], VA 0063C8F0..0063C946
    dd -1, 77
    db `procedure SetGameObjectMyOnStateObservationTargetReached(const state: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyOnStateObservationTargetReached(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[299], VA 0063C948..0063C993
    dd -1, 66
    db ` function GetGameObjectMyOnStateObservationTargetReached(): String`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectOnStateObservationTargetReachedByHandle(gohandle: Integer; const state: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[300], VA 0063C994..0063CA03
    dd -1, 102
    db `procedure SetGameObjectOnStateObservationTargetReachedByHandle(gohandle: Integer; const state: String)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectOnStateObservationTargetReachedByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[301], VA 0063CA04..0063CA66
    dd -1, 89
    db ` function GetGameObjectOnStateObservationTargetReachedByHandle(gohandle: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyGroupName(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[302], VA 0063CA68..0063CA9D
    dd -1, 44
    db ` function GetGameObjectMyGroupName(): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectGroupNameByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectGroupNameByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[303], VA 0063CAA0..0063CAEC
    dd -1, 67
    db ` function GetGameObjectGroupNameByHandle(gohandle: Integer): String`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[304], VA 0063CAEC..0063CB3E
    dd -1, 73
    db `procedure SetGameObjectPickedByHandle(gohandle: Integer; picked: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyPicked(picked: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[305], VA 0063CB40..0063CB79
    dd -1, 48
    db `procedure SetGameObjectMyPicked(picked: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectPickedByHandle(gohandle: Integer): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectPickedByHandle(gohandle: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[306], VA 0063CB7C..0063CBC6
    dd -1, 65
    db ` function GetGameObjectPickedByHandle(gohandle: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyPicked(): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[307], VA 0063CBC8..0063CBFB
    dd -1, 42
    db ` function GetGameObjectMyPicked(): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GameObjectMyExecuteState(const state: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[308], VA 0063CBFC..0063CC3C
    dd -1, 55
    db `procedure GameObjectMyExecuteState(const state: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[309], VA 0063CC3C..0063CCA7
    dd -1, 98
    db ` function GetGameObjectMyDistanceTo(const toplayername: String; const tocustomname: String): Float`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectDistanceToByHandle(gohandle: Integer; togohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[310], VA 0063CCA8..0063CD09
    dd -1, 88
    db ` function GetGameObjectDistanceToByHandle(gohandle: Integer; togohandle: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectPFXCreateByHandle(gohandle: Integer; const managername: String; const key: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GameObjectPFXCreateByHandle(gohandle: Integer; const managername: String; const key: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[311], VA 0063CD0C..0063CD7B
    dd -1, 102
    db `procedure GameObjectPFXCreateByHandle(gohandle: Integer; const managername: String; const key: String)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GameObjectPFXInitialVelocityByHandle(gohandle: Integer; const managername: String; const key: String; initialvelocityx: Float; initialvelocityy: Float
; Script API declaration C3ScriptObjects.RegisterGameObjects[312], VA 0063CD7C..0063CE3F
    dd -1, 186
    db `procedure GameObjectPFXInitialVelocityByHandle(gohandle: Integer; const managername: String; const key: String; initialvelocityx: Float; initialvelocityy: Float; initialvelocityz: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GameObjectPFXVelocityDispersionByHandle(gohandle: Integer; const managername: String; const key: String; velocitydispersion: Float) (script-declaratio
; Script API declaration C3ScriptObjects.RegisterGameObjects[313], VA 0063CE40..0063CED6
    dd -1, 141
    db `procedure GameObjectPFXVelocityDispersionByHandle(gohandle: Integer; const managername: String; const key: String; velocitydispersion: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectPFXInitialPositionByHandle(gohandle: Integer; const managername: String; const key: String; initialpositionx: Float; initialpositiony: Float
; Script API declaration C3ScriptObjects.RegisterGameObjects[314], VA 0063CED8..0063CF9B
    dd -1, 186
    db `procedure GameObjectPFXInitialPositionByHandle(gohandle: Integer; const managername: String; const key: String; initialpositionx: Float; initialpositiony: Float; initialpositionz: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GameObjectPFXPositionDispersionByHandle(gohandle: Integer; const managername: String; const key: String; positiondispersion: Float) (script-declaratio
; Script API declaration C3ScriptObjects.RegisterGameObjects[315], VA 0063CF9C..0063D032
    dd -1, 141
    db `procedure GameObjectPFXPositionDispersionByHandle(gohandle: Integer; const managername: String; const key: String; positiondispersion: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectPFXPositionDispersionRangeByHandle(gohandle: Integer; const managername: String; const key: String; positiondispersionrangex: Float; positio
; Script API declaration C3ScriptObjects.RegisterGameObjects[316], VA 0063D034..0063D117
    dd -1, 218
    db `procedure GameObjectPFXPositionDispersionRangeByHandle(gohandle: Integer; const managername: String; const key: String; positiondispersionrangex: Float; positiondispersionrangey: Float; positiondispersionrangez: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GameObjectPFXParticleIntervalByHandle(gohandle: Integer; const managername: String; const key: String; particleinterval: Float) (script-declaration-st
; Script API declaration C3ScriptObjects.RegisterGameObjects[317], VA 0063D118..0063D1AA
    dd -1, 137
    db `procedure GameObjectPFXParticleIntervalByHandle(gohandle: Integer; const managername: String; const key: String; particleinterval: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectPFXVelocityModeByHandle(gohandle: Integer; const managername: String; const key: String; const velocitymode: String) (script-declaration-sto
; Script API declaration C3ScriptObjects.RegisterGameObjects[318], VA 0063D1AC..0063D23D
    dd -1, 136
    db `procedure GameObjectPFXVelocityModeByHandle(gohandle: Integer; const managername: String; const key: String; const velocitymode: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectPFXDispersionModeByHandle(gohandle: Integer; const managername: String; const key: String; const dispersionmode: String) (script-declaration
    db C3AlignZero27 ; zero alignment before procedure GameObjectPFXDispersionModeByHandle(gohandle: Integer; const managername: String; const key: String; const dispersionmode: String) (script-declaration
; Script API declaration C3ScriptObjects.RegisterGameObjects[319], VA 0063D240..0063D2D5
    dd -1, 140
    db `procedure GameObjectPFXDispersionModeByHandle(gohandle: Integer; const managername: String; const key: String; const dispersionmode: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectPFXEnabledByHandle(gohandle: Integer; const managername: String; const key: String; enabled: Boolean) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GameObjectPFXEnabledByHandle(gohandle: Integer; const managername: String; const key: String; enabled: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[320], VA 0063D2D8..0063D35A
    dd -1, 121
    db `procedure GameObjectPFXEnabledByHandle(gohandle: Integer; const managername: String; const key: String; enabled: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GameObjectPFXClearByHandle(gohandle: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[321], VA 0063D35C..0063D39C
    dd -1, 55
    db `procedure GameObjectPFXClearByHandle(gohandle: Integer)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[322], VA 0063D39C..0063D40B
    dd -1, 102
    db `procedure GameObjectPFXDeleteByHandle(gohandle: Integer; const managername: String; const key: String)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure MyGameObjectPFXCreate(const managername: String; const key: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[323], VA 0063D40C..0063D462
    dd -1, 77
    db `procedure MyGameObjectPFXCreate(const managername: String; const key: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure MyGameObjectPFXInitialVelocity(const managername: String; const key: String; initialvelocityx: Float; initialvelocityy: Float; initialvelocityz: Float
; Script API declaration C3ScriptObjects.RegisterGameObjects[324], VA 0063D464..0063D50E
    dd -1, 161
    db `procedure MyGameObjectPFXInitialVelocity(const managername: String; const key: String; initialvelocityx: Float; initialvelocityy: Float; initialvelocityz: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure MyGameObjectPFXVelocityDispersion(const managername: String; const key: String; velocitydispersion: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[325], VA 0063D510..0063D58D
    dd -1, 116
    db `procedure MyGameObjectPFXVelocityDispersion(const managername: String; const key: String; velocitydispersion: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure MyGameObjectPFXInitialPosition(const managername: String; const key: String; initialpositionx: Float; initialpositiony: Float; initialpositionz: Float
    db C3AlignZero27 ; zero alignment before procedure MyGameObjectPFXInitialPosition(const managername: String; const key: String; initialpositionx: Float; initialpositiony: Float; initialpositionz: Float
; Script API declaration C3ScriptObjects.RegisterGameObjects[326], VA 0063D590..0063D63A
    dd -1, 161
    db `procedure MyGameObjectPFXInitialPosition(const managername: String; const key: String; initialpositionx: Float; initialpositiony: Float; initialpositionz: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure MyGameObjectPFXPositionDispersion(const managername: String; const key: String; positiondispersion: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[327], VA 0063D63C..0063D6B9
    dd -1, 116
    db `procedure MyGameObjectPFXPositionDispersion(const managername: String; const key: String; positiondispersion: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure MyGameObjectPFXPositionDispersionRange(const managername: String; const key: String; positiondispersionrangex: Float; positiondispersionrangey: Float;
    db C3AlignZero27 ; zero alignment before procedure MyGameObjectPFXPositionDispersionRange(const managername: String; const key: String; positiondispersionrangex: Float; positiondispersionrangey: Float;
; Script API declaration C3ScriptObjects.RegisterGameObjects[328], VA 0063D6BC..0063D786
    dd -1, 193
    db `procedure MyGameObjectPFXPositionDispersionRange(const managername: String; const key: String; positiondispersionrangex: Float; positiondispersionrangey: Float; positiondispersionrangez: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure MyGameObjectPFXParticleInterval(const managername: String; const key: String; particleinterval: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[329], VA 0063D788..0063D801
    dd -1, 112
    db `procedure MyGameObjectPFXParticleInterval(const managername: String; const key: String; particleinterval: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure MyGameObjectPFXVelocityMode(const managername: String; const key: String; const velocitymode: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure MyGameObjectPFXVelocityMode(const managername: String; const key: String; const velocitymode: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[330], VA 0063D804..0063D87C
    dd -1, 111
    db `procedure MyGameObjectPFXVelocityMode(const managername: String; const key: String; const velocitymode: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[331], VA 0063D87C..0063D8F8
    dd -1, 115
    db `procedure MyGameObjectPFXDispersionMode(const managername: String; const key: String; const dispersionmode: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[332], VA 0063D8F8..0063D961
    dd -1, 96
    db `procedure MyGameObjectPFXEnabled(const managername: String; const key: String; enabled: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure MyGameObjectPFXClear() (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure MyGameObjectPFXClear() (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[333], VA 0063D964..0063D98D
    dd -1, 32
    db `procedure MyGameObjectPFXClear()`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure MyGameObjectPFXDelete(const managername: String; const key: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure MyGameObjectPFXDelete(const managername: String; const key: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[334], VA 0063D990..0063D9E6
    dd -1, 77
    db `procedure MyGameObjectPFXDelete(const managername: String; const key: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyGrHandle(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[335], VA 0063D9E8..0063DA1D
    dd -1, 44
    db ` function GetGameObjectMyGrHandle(): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyFBAnimationCycleName(): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyFBAnimationCycleName(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[336], VA 0063DA20..0063DA60
    dd -1, 55
    db ` function GetGameObjectMyFBAnimationCycleName(): String`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[337], VA 0063DA60..0063DAB7
    dd -1, 78
    db ` function GetGameObjectFBAnimationCycleNameByHandle(gohandle: Integer): String`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyLODActorName(const lodactorname: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[338], VA 0063DAB8..0063DB02
    dd -1, 65
    db `procedure SetGameObjectMyLODActorName(const lodactorname: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectLODActorNameByHandle(gohandle: Integer; const lodactorname: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[339], VA 0063DB04..0063DB67
    dd -1, 90
    db `procedure SetGameObjectLODActorNameByHandle(gohandle: Integer; const lodactorname: String)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure ReloadGameObjectLodActorByHandle(gohandle: Integer; const asubfrom, asubnew: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[340], VA 0063DB68..0063DBCF
    dd -1, 94
    db `procedure ReloadGameObjectLodActorByHandle(gohandle: Integer; const asubfrom, asubnew: String)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyCountChild(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[341], VA 0063DBD0..0063DC07
    dd -1, 46
    db ` function GetGameObjectMyCountChild(): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectAllChildByCustomNameToArrayByHandle(gohandle: Integer; const scustom: String): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[342], VA 0063DC08..0063DC7E
    dd -1, 109
    db ` function GetGameObjectAllChildByCustomNameToArrayByHandle(gohandle: Integer; const scustom: String): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectCountChildByHandle(gohandle: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[343], VA 0063DC80..0063DCCE
    dd -1, 69
    db ` function GetGameObjectCountChildByHandle(gohandle: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectGOHandleChildByHandle(gohandle: Integer; index: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[344], VA 0063DCD0..0063DD31
    dd -1, 88
    db ` function GetGameObjectGOHandleChildByHandle(gohandle: Integer; index: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectGOHandleChildByBaseName(gohandle: Integer; const arace: String; const abase: String): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectGOHandleChildByBaseName(gohandle: Integer; const arace: String; const abase: String): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[345], VA 0063DD34..0063DDB1
    dd -1, 116
    db ` function GetGameObjectGOHandleChildByBaseName(gohandle: Integer; const arace: String; const abase: String): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectGOHandleChildByCustomName(gohandle: Integer; const aname: String): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectGOHandleChildByCustomName(gohandle: Integer; const aname: String): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[346], VA 0063DDB4..0063DE1E
    dd -1, 97
    db ` function GetGameObjectGOHandleChildByCustomName(gohandle: Integer; const aname: String): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyLODActorName(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[347], VA 0063DE20..0063DE58
    dd -1, 47
    db ` function GetGameObjectMyLODActorName(): String`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[348], VA 0063DE58..0063DEA7
    dd -1, 70
    db ` function GetGameObjectLODActorNameByHandle(gohandle: Integer): String`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyTrackPointCount(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[349], VA 0063DEA8..0063DEE4
    dd -1, 51
    db ` function GetGameObjectMyTrackPointCount(): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[350], VA 0063DEE4..0063DF37
    dd -1, 74
    db ` function GetGameObjectTrackPointCountByHandle(gohandle: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectTrackPointCurrentPointDirectionXByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[351], VA 0063DF38..0063DF9A
    dd -1, 89
    db ` function GetGameObjectTrackPointCurrentPointDirectionXByHandle(gohandle: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectTrackPointCurrentPointDirectionYByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[352], VA 0063DF9C..0063DFFE
    dd -1, 89
    db ` function GetGameObjectTrackPointCurrentPointDirectionYByHandle(gohandle: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectTrackPointCurrentPointDirectionZByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[353], VA 0063E000..0063E062
    dd -1, 89
    db ` function GetGameObjectTrackPointCurrentPointDirectionZByHandle(gohandle: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectTrackPointIndexDirectionXByHandle(gohandle: Integer; index: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[354], VA 0063E064..0063E0CF
    dd -1, 98
    db ` function GetGameObjectTrackPointIndexDirectionXByHandle(gohandle: Integer; index: Integer): Float`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectTrackPointIndexDirectionYByHandle(gohandle: Integer; index: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[355], VA 0063E0D0..0063E13B
    dd -1, 98
    db ` function GetGameObjectTrackPointIndexDirectionYByHandle(gohandle: Integer; index: Integer): Float`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectTrackPointIndexDirectionZByHandle(gohandle: Integer; index: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[356], VA 0063E13C..0063E1A7
    dd -1, 98
    db ` function GetGameObjectTrackPointIndexDirectionZByHandle(gohandle: Integer; index: Integer): Float`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyLODActorNameExists(const inputstr: String): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[357], VA 0063E1A8..0063E1FD
    dd -1, 76
    db ` function GetGameObjectMyLODActorNameExists(const inputstr: String): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectLODActorNameExistsByHandle(gohandle: Integer; const inputstr: String): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectLODActorNameExistsByHandle(gohandle: Integer; const inputstr: String): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[358], VA 0063E200..0063E26E
    dd -1, 101
    db ` function GetGameObjectLODActorNameExistsByHandle(gohandle: Integer; const inputstr: String): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectRelativePositionByHandle(gohandle: Integer; gohandlesecond: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[359], VA 0063E270..0063E2DC
    dd -1, 99
    db ` function GetGameObjectRelativePositionByHandle(gohandle: Integer; gohandlesecond: Integer): String`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[360], VA 0063E2DC..0063E331
    dd -1, 76
    db ` function GetGameObjectMyRelativePositionByHandle(gohandle: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectRelativeAngleByHandle(gohandle: Integer; gohandlesecond: Integer): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectRelativeAngleByHandle(gohandle: Integer; gohandlesecond: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[361], VA 0063E334..0063E39C
    dd -1, 95
    db ` function GetGameObjectRelativeAngleByHandle(gohandle: Integer; gohandlesecond: Integer): Float`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[362], VA 0063E39C..0063E3ED
    dd -1, 72
    db ` function GetGameObjectMyRelativeAngleByHandle(gohandle: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectIntValueByHandle(gohandle: Integer; const key: String; value: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectIntValueByHandle(gohandle: Integer; const key: String; value: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[363], VA 0063E3F0..0063E456
    dd -1, 93
    db `procedure SetGameObjectIntValueByHandle(gohandle: Integer; const key: String; value: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectIntValueByHandle(gohandle: Integer; const key: String): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[364], VA 0063E458..0063E4B7
    dd -1, 86
    db ` function GetGameObjectIntValueByHandle(gohandle: Integer; const key: String): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectFloatValueByHandle(gohandle: Integer; const key: String; value: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[365], VA 0063E4B8..0063E51E
    dd -1, 93
    db `procedure SetGameObjectFloatValueByHandle(gohandle: Integer; const key: String; value: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectFloatValueByHandle(gohandle: Integer; const key: String): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[366], VA 0063E520..0063E57F
    dd -1, 86
    db ` function GetGameObjectFloatValueByHandle(gohandle: Integer; const key: String): Float`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectGrHandleByHandle(gohandle: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[367], VA 0063E580..0063E5CC
    dd -1, 67
    db ` function GetGameObjectGrHandleByHandle(gohandle: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[368], VA 0063E5CC..0063E612
    dd -1, 61
    db `procedure SetGameObjectMyArrowSpeedFactor(speedfactor: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectArrowSpeedFactorByHandle(gohandle: Integer; speedfactor: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[369], VA 0063E614..0063E673
    dd -1, 86
    db `procedure SetGameObjectArrowSpeedFactorByHandle(gohandle: Integer; speedfactor: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectRelativeQuarterIntByHandleToPoint(gohandle: Integer; x, y, z, fov: Float): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[370], VA 0063E674..0063E6E6
    dd -1, 105
    db ` function GetGameObjectRelativeQuarterIntByHandleToPoint(gohandle: Integer; x, y, z, fov: Float): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectQuarterDistanceByHandleToPoint(gohandle: Integer; x, y, z: Float): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[371], VA 0063E6E8..0063E750
    dd -1, 95
    db ` function GetGameObjectQuarterDistanceByHandleToPoint(gohandle: Integer; x, y, z: Float): Float`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[372], VA 0063E750..0063E7AA
    dd -1, 81
    db ` function GetGameObjectMyRelativeQuarterByHandle(targetgohandle: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyRelativeQuarterIntByHandle(targetgohandle: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[373], VA 0063E7AC..0063E80A
    dd -1, 85
    db ` function GetGameObjectMyRelativeQuarterIntByHandle(targetgohandle: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectRelativeQuarterByHandle(gohandle: Integer; targetgohandle: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[374], VA 0063E80C..0063E877
    dd -1, 98
    db ` function GetGameObjectRelativeQuarterByHandle(gohandle: Integer; targetgohandle: Integer): String`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectRelativeQuarterIntByHandle(gohandle: Integer; targetgohandle: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[375], VA 0063E878..0063E8E7
    dd -1, 102
    db ` function GetGameObjectRelativeQuarterIntByHandle(gohandle: Integer; targetgohandle: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyEnemyUnit(enemygohandle: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[376], VA 0063E8E8..0063E934
    dd -1, 67
    db ` function GetGameObjectMyEnemyUnit(enemygohandle: Integer): Boolean`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[377], VA 0063E934..0063E979
    dd -1, 60
    db ` function GetGameObjectMyOnStateFBEndCyclesReached(): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyOnStateFBEndCyclesReached(const state: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyOnStateFBEndCyclesReached(const state: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[378], VA 0063E97C..0063E9CC
    dd -1, 71
    db `procedure SetGameObjectMyOnStateFBEndCyclesReached(const state: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[379], VA 0063E9CC..0063EA35
    dd -1, 96
    db `procedure SetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle: Integer; const state: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[380], VA 0063EA38..0063EA94
    dd -1, 83
    db ` function GetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle: Integer): String`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[381], VA 0063EA94..0063EB02
    dd -1, 101
    db ` function GetGameObjectMySqrDistanceTo(const toplayername: String; const tocustomname: String): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectSqrDistanceToByHandle(gohandle: Integer; togohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[382], VA 0063EB04..0063EB68
    dd -1, 91
    db ` function GetGameObjectSqrDistanceToByHandle(gohandle: Integer; togohandle: Integer): Float`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[383], VA 0063EB68..0063EBBB
    dd -1, 74
    db ` function GetGameObjectMySqrDistanceToByHandle(togohandle: Integer): Float`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectTransformedVirtualDirectionXByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[384], VA 0063EBBC..0063EC1A
    dd -1, 85
    db ` function GetGameObjectTransformedVirtualDirectionXByHandle(gohandle: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectTransformedVirtualDirectionYByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[385], VA 0063EC1C..0063EC7A
    dd -1, 85
    db ` function GetGameObjectTransformedVirtualDirectionYByHandle(gohandle: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectTransformedVirtualDirectionZByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[386], VA 0063EC7C..0063ECDA
    dd -1, 85
    db ` function GetGameObjectTransformedVirtualDirectionZByHandle(gohandle: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectTransformedVirtualUpXByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[387], VA 0063ECDC..0063ED33
    dd -1, 78
    db ` function GetGameObjectTransformedVirtualUpXByHandle(gohandle: Integer): Float`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectTransformedVirtualUpYByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[388], VA 0063ED34..0063ED8B
    dd -1, 78
    db ` function GetGameObjectTransformedVirtualUpYByHandle(gohandle: Integer): Float`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectTransformedVirtualUpZByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[389], VA 0063ED8C..0063EDE3
    dd -1, 78
    db ` function GetGameObjectTransformedVirtualUpZByHandle(gohandle: Integer): Float`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyRelativeQuarterExtByHandle(targetgohandle: Integer; fov: Float): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[390], VA 0063EDE4..0063EE4D
    dd -1, 96
    db ` function GetGameObjectMyRelativeQuarterExtByHandle(targetgohandle: Integer; fov: Float): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyRelativeQuarterIntExtByHandle(targetgohandle: Integer; fov: Float): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyRelativeQuarterIntExtByHandle(targetgohandle: Integer; fov: Float): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[391], VA 0063EE50..0063EEBD
    dd -1, 100
    db ` function GetGameObjectMyRelativeQuarterIntExtByHandle(targetgohandle: Integer; fov: Float): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectRelativeQuarterExtByHandle(gohandle: Integer; targetgohandle: Integer; fov: Float): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectRelativeQuarterExtByHandle(gohandle: Integer; targetgohandle: Integer; fov: Float): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[392], VA 0063EEC0..0063EF3A
    dd -1, 113
    db ` function GetGameObjectRelativeQuarterExtByHandle(gohandle: Integer; targetgohandle: Integer; fov: Float): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectRelativeQuarterIntExtByHandle(gohandle: Integer; targetgohandle: Integer; fov: Float): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[393], VA 0063EF3C..0063EFBA
    dd -1, 117
    db ` function GetGameObjectRelativeQuarterIntExtByHandle(gohandle: Integer; targetgohandle: Integer; fov: Float): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyCountCollidedObjects(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[394], VA 0063EFBC..0063EFFD
    dd -1, 56
    db ` function GetGameObjectMyCountCollidedObjects(): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectCountCollidedObjectsByHandle(gohandle: Integer): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectCountCollidedObjectsByHandle(gohandle: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[395], VA 0063F000..0063F058
    dd -1, 79
    db ` function GetGameObjectCountCollidedObjectsByHandle(gohandle: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[396], VA 0063F058..0063F0A3
    dd -1, 66
    db ` function GetGameObjectMyCollidedGOHandle(index: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectCollidedGOHandleByHandle(gohandle: Integer; index: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[397], VA 0063F0A4..0063F108
    dd -1, 91
    db ` function GetGameObjectCollidedGOHandleByHandle(gohandle: Integer; index: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[398], VA 0063F108..0063F155
    dd -1, 68
    db ` function GetGameObjectSTOHandleByHandle(gohandle: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectSTOHandleByHandle(gohandle: Integer; stohandle: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectSTOHandleByHandle(gohandle: Integer; stohandle: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[399], VA 0063F158..0063F1B0
    dd -1, 79
    db `procedure SetGameObjectSTOHandleByHandle(gohandle: Integer; stohandle: Integer)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[400], VA 0063F1B0..0063F1FB
    dd -1, 66
    db ` function GetGameObjectSTOTypeByHandle(gohandle: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectSTArrowAngleByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[401], VA 0063F1FC..0063F24A
    dd -1, 69
    db ` function GetGameObjectSTArrowAngleByHandle(gohandle: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectSTArrowAngleByHandle(gohandle: Integer; angle: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[402], VA 0063F24C..0063F2A1
    dd -1, 76
    db `procedure SetGameObjectSTArrowAngleByHandle(gohandle: Integer; angle: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectSTArrowAngleLastByteByHandle(gohandle: Integer): Byte (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectSTArrowAngleLastByteByHandle(gohandle: Integer): Byte (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[403], VA 0063F2A4..0063F2F9
    dd -1, 76
    db ` function GetGameObjectSTArrowAngleLastByteByHandle(gohandle: Integer): Byte`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectSTArrowAngleLastByteByHandle(gohandle: Integer; b: Byte) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectSTArrowAngleLastByteByHandle(gohandle: Integer; b: Byte) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[404], VA 0063F2FC..0063F354
    dd -1, 79
    db `procedure SetGameObjectSTArrowAngleLastByteByHandle(gohandle: Integer; b: Byte)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[405], VA 0063F354..0063F39D
    dd -1, 64
    db ` function GetGameObjectMyOnStateCollectingPointReached(): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyOnStateCollectingPointReached(const state: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyOnStateCollectingPointReached(const state: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[406], VA 0063F3A0..0063F3F4
    dd -1, 75
    db `procedure SetGameObjectMyOnStateCollectingPointReached(const state: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[407], VA 0063F3F4..0063F454
    dd -1, 87
    db ` function GetGameObjectOnStateCollectingPointReachedByHandle(gohandle: Integer): String`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[408], VA 0063F454..0063F4C1
    dd -1, 100
    db `procedure SetGameObjectOnStateCollectingPointReachedByHandle(gohandle: Integer; const state: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectFromGroupDirectionXByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectFromGroupDirectionXByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[409], VA 0063F4C4..0063F519
    dd -1, 76
    db ` function GetGameObjectFromGroupDirectionXByHandle(gohandle: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectFromGroupDirectionYByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectFromGroupDirectionYByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[410], VA 0063F51C..0063F571
    dd -1, 76
    db ` function GetGameObjectFromGroupDirectionYByHandle(gohandle: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectFromGroupDirectionZByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectFromGroupDirectionZByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[411], VA 0063F574..0063F5C9
    dd -1, 76
    db ` function GetGameObjectFromGroupDirectionZByHandle(gohandle: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyFromGroupDirectionX(): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyFromGroupDirectionX(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[412], VA 0063F5CC..0063F60A
    dd -1, 53
    db ` function GetGameObjectMyFromGroupDirectionX(): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyFromGroupDirectionY(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[413], VA 0063F60C..0063F64A
    dd -1, 53
    db ` function GetGameObjectMyFromGroupDirectionY(): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyFromGroupDirectionZ(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[414], VA 0063F64C..0063F68A
    dd -1, 53
    db ` function GetGameObjectMyFromGroupDirectionZ(): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectBoolValueByHandle(gohandle: Integer; const key: String): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[415], VA 0063F68C..0063F6EC
    dd -1, 87
    db ` function GetGameObjectBoolValueByHandle(gohandle: Integer; const key: String): Boolean`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[416], VA 0063F6EC..0063F753
    dd -1, 94
    db `procedure SetGameObjectBoolValueByHandle(gohandle: Integer; const key: String; value: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectValueIndByHandle(gohandle: Integer; index: Integer; const value: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[417], VA 0063F754..0063F7BC
    dd -1, 95
    db `procedure SetGameObjectValueIndByHandle(gohandle: Integer; index: Integer; const value: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[418], VA 0063F7BC..0063F817
    dd -1, 82
    db ` function GetGameObjectValueIndByHandle(gohandle: Integer; index: Integer): String`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectIntValueIndByHandle(gohandle: Integer; index: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[419], VA 0063F818..0063F877
    dd -1, 86
    db ` function GetGameObjectIntValueIndByHandle(gohandle: Integer; index: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectIntValueIndByHandle(gohandle: Integer; index: Integer; value: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[420], VA 0063F878..0063F8DE
    dd -1, 93
    db `procedure SetGameObjectIntValueIndByHandle(gohandle: Integer; index: Integer; value: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectFloatValueIndByHandle(gohandle: Integer; index: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[421], VA 0063F8E0..0063F93F
    dd -1, 86
    db ` function GetGameObjectFloatValueIndByHandle(gohandle: Integer; index: Integer): Float`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectFloatValueIndByHandle(gohandle: Integer; index: Integer; value: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[422], VA 0063F940..0063F9A6
    dd -1, 93
    db `procedure SetGameObjectFloatValueIndByHandle(gohandle: Integer; index: Integer; value: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectBoolValueIndByHandle(gohandle: Integer; index: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[423], VA 0063F9A8..0063FA08
    dd -1, 87
    db ` function GetGameObjectBoolValueIndByHandle(gohandle: Integer; index: Integer): Boolean`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[424], VA 0063FA08..0063FA6F
    dd -1, 94
    db `procedure SetGameObjectBoolValueIndByHandle(gohandle: Integer; index: Integer; value: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectKeyNameIndByHandle(gohandle: Integer; index: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[425], VA 0063FA70..0063FACD
    dd -1, 84
    db ` function GetGameObjectKeyNameIndByHandle(gohandle: Integer; index: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectKeyNameIndByHandle(gohandle: Integer; index: Integer; const name: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectKeyNameIndByHandle(gohandle: Integer; index: Integer; const name: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[426], VA 0063FAD0..0063FB39
    dd -1, 96
    db `procedure SetGameObjectKeyNameIndByHandle(gohandle: Integer; index: Integer; const name: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyBoolValue(const key: String): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyBoolValue(const key: String): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[427], VA 0063FB3C..0063FB83
    dd -1, 62
    db ` function GetGameObjectMyBoolValue(const key: String): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyBoolValue(const key: String; value: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[428], VA 0063FB84..0063FBD2
    dd -1, 69
    db `procedure SetGameObjectMyBoolValue(const key: String; value: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyValueInd(index: Integer; const value: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[429], VA 0063FBD4..0063FC23
    dd -1, 70
    db `procedure SetGameObjectMyValueInd(index: Integer; const value: String)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyValueInd(index: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[430], VA 0063FC24..0063FC66
    dd -1, 57
    db ` function GetGameObjectMyValueInd(index: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyIntValueInd(index: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[431], VA 0063FC68..0063FCAE
    dd -1, 61
    db ` function GetGameObjectMyIntValueInd(index: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyIntValueInd(index: Integer; value: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[432], VA 0063FCB0..0063FCFD
    dd -1, 68
    db `procedure SetGameObjectMyIntValueInd(index: Integer; value: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyFloatValueInd(index: Integer): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyFloatValueInd(index: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[433], VA 0063FD00..0063FD46
    dd -1, 61
    db ` function GetGameObjectMyFloatValueInd(index: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyFloatValueInd(index: Integer; value: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[434], VA 0063FD48..0063FD95
    dd -1, 68
    db `procedure SetGameObjectMyFloatValueInd(index: Integer; value: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyBoolValueInd(index: Integer): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyBoolValueInd(index: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[435], VA 0063FD98..0063FDDF
    dd -1, 62
    db ` function GetGameObjectMyBoolValueInd(index: Integer): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyBoolValueInd(index: Integer; value: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[436], VA 0063FDE0..0063FE2E
    dd -1, 69
    db `procedure SetGameObjectMyBoolValueInd(index: Integer; value: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyKeyNameInd(index: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[437], VA 0063FE30..0063FE74
    dd -1, 59
    db ` function GetGameObjectMyKeyNameInd(index: Integer): String`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[438], VA 0063FE74..0063FEC4
    dd -1, 71
    db `procedure SetGameObjectMyKeyNameInd(index: Integer; const name: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[439], VA 0063FEC4..0063FF01
    dd -1, 52
    db ` function GetGameObjectMyCollidedStateName(): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyCollidedStateName(const statename: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyCollidedStateName(const statename: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[440], VA 0063FF04..0063FF50
    dd -1, 67
    db `procedure SetGameObjectMyCollidedStateName(const statename: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[441], VA 0063FF50..0063FFA4
    dd -1, 75
    db ` function GetGameObjectCollidedStateNameByHandle(gohandle: Integer): String`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[442], VA 0063FFA4..00640009
    dd -1, 92
    db `procedure SetGameObjectCollidedStateNameByHandle(gohandle: Integer; const statename: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyUncollidedStateName(): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyUncollidedStateName(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[443], VA 0064000C..0064004B
    dd -1, 54
    db ` function GetGameObjectMyUncollidedStateName(): String`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyUncollidedStateName(const statename: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[444], VA 0064004C..0064009A
    dd -1, 69
    db `procedure SetGameObjectMyUncollidedStateName(const statename: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectUncollidedStateNameByHandle(gohandle: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[445], VA 0064009C..006400F2
    dd -1, 77
    db ` function GetGameObjectUncollidedStateNameByHandle(gohandle: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectUncollidedStateNameByHandle(gohandle: Integer; const statename: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[446], VA 006400F4..0064015B
    dd -1, 94
    db `procedure SetGameObjectUncollidedStateNameByHandle(gohandle: Integer; const statename: String)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyCollisionExecAsFunc(): boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[447], VA 0064015C..0064019C
    dd -1, 55
    db ` function GetGameObjectMyCollisionExecAsFunc(): boolean`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[448], VA 0064019C..006401DF
    dd -1, 58
    db `procedure SetGameObjectMyCollisionExecAsFunc(val: boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectCollisionExecAsFuncByHandle(hnd: integer): boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[449], VA 006401E0..00640232
    dd -1, 73
    db ` function GetGameObjectCollisionExecAsFuncByHandle(hnd: integer): boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectCollisionExecAsFuncByHandle(hnd: integer; val: boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[450], VA 00640234..0064028B
    dd -1, 78
    db `procedure SetGameObjectCollisionExecAsFuncByHandle(hnd: integer; val: boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectVarsCountByHandle(gohandle: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[451], VA 0064028C..006402D9
    dd -1, 68
    db ` function GetGameObjectVarsCountByHandle(gohandle: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyVarsCount(): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyVarsCount(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[452], VA 006402DC..00640312
    dd -1, 45
    db ` function GetGameObjectMyVarsCount(): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectVarsCountByHandle(gohandle: Integer; count: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[453], VA 00640314..00640368
    dd -1, 75
    db `procedure SetGameObjectVarsCountByHandle(gohandle: Integer; count: Integer)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[454], VA 00640368..006403A3
    dd -1, 50
    db `procedure SetGameObjectMyVarsCount(count: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectPlayerHandleByHandle(gohandle: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[455], VA 006403A4..006403F4
    dd -1, 71
    db ` function GetGameObjectPlayerHandleByHandle(gohandle: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[456], VA 006403F4..00640435
    dd -1, 56
    db ` function GetGameObjectMyStateCollisionObject(): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectStateCollisionObjectByHandle(gohandle: Integer): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectStateCollisionObjectByHandle(gohandle: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[457], VA 00640438..00640490
    dd -1, 79
    db ` function GetGameObjectStateCollisionObjectByHandle(gohandle: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[458], VA 00640490..006404EC
    dd -1, 83
    db `procedure SetGameObjectStateCollisionObjectByHandle(gohandle, goscohandle: Integer)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[459], VA 006404EC..00640526
    dd -1, 49
    db ` function GetGameObjectMyCollisionRadius(): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectCollisionRadiusByHandle(gohandle: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[460], VA 00640528..00640579
    dd -1, 72
    db ` function GetGameObjectCollisionRadiusByHandle(gohandle: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectVisibleByHandle(gohandle: Integer): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectVisibleByHandle(gohandle: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[461], VA 0064057C..006405C7
    dd -1, 66
    db ` function GetGameObjectVisibleByHandle(gohandle: Integer): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectVisibleByHandle(gohandle: Integer; visible: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[462], VA 006405C8..0064061C
    dd -1, 75
    db `procedure SetGameObjectVisibleByHandle(gohandle: Integer; visible: Boolean)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[463], VA 0064061C..0064067E
    dd -1, 89
    db `procedure SetGameObjectMyChildVisibleByBaseName(const basename: String; visible: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectMyVisible(visible: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[464], VA 00640680..006406BB
    dd -1, 50
    db `procedure SetGameObjectMyVisible(visible: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyVisible(): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[465], VA 006406BC..006406F0
    dd -1, 43
    db ` function GetGameObjectMyVisible(): Boolean`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[466], VA 006406F0..0064072F
    dd -1, 54
    db ` function GetGameObjectMyCollisionDetection(): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyCollisionDetection(collisiondetection: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[467], VA 00640730..00640781
    dd -1, 72
    db `procedure SetGameObjectMyCollisionDetection(collisiondetection: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectCollisionDetectionByHandle(gohandle: Integer): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectCollisionDetectionByHandle(gohandle: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[468], VA 00640784..006407DA
    dd -1, 77
    db ` function GetGameObjectCollisionDetectionByHandle(gohandle: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectCollisionDetectionByHandle(gohandle: Integer; collisiondetection: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[469], VA 006407DC..00640846
    dd -1, 97
    db `procedure SetGameObjectCollisionDetectionByHandle(gohandle: Integer; collisiondetection: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyIsObservationRotatingEnd(): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[470], VA 00640848..0064088D
    dd -1, 60
    db ` function GetGameObjectMyIsObservationRotatingEnd(): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectIsObservationRotatingEndByHandle(gohandle: Integer): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectIsObservationRotatingEndByHandle(gohandle: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[471], VA 00640890..006408EC
    dd -1, 83
    db ` function GetGameObjectIsObservationRotatingEndByHandle(gohandle: Integer): Boolean`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[472], VA 006408EC..00640928
    dd -1, 51
    db ` function GetGameObjectMyIsEndPointIndex(): Boolean`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[473], VA 00640928..0064097B
    dd -1, 74
    db ` function GetGameObjectIsEndPointIndexByHandle(gohandle: Integer): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectStateMachineEnabledByHandle(gohandle: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[474], VA 0064097C..006409D3
    dd -1, 78
    db ` function GetGameObjectStateMachineEnabledByHandle(gohandle: Integer): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function SetGameObjectMyCollisionRadius(r: Float): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[475], VA 006409D4..00640A16
    dd -1, 57
    db ` function SetGameObjectMyCollisionRadius(r: Float): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectCollisionRadiusByHandle(gohandle: Integer; r: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[476], VA 00640A18..00640A6C
    dd -1, 75
    db `procedure SetGameObjectCollisionRadiusByHandle(gohandle: Integer; r: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[477], VA 00640A6C..00640ADF
    dd -1, 106
    db `procedure GetGameObjectMyTrackPointCoordsByIndex(index: Integer; var x: Float; var y: Float; var z: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GetGameObjectTrackPointCoordsByIndexByHandle(gohandle: Integer; index: Integer; var x: Float; var y: Float; var z: Float) (script-declaration-storage-
; Script API declaration C3ScriptObjects.RegisterGameObjects[478], VA 00640AE0..00640B6C
    dd -1, 131
    db `procedure GetGameObjectTrackPointCoordsByIndexByHandle(gohandle: Integer; index: Integer; var x: Float; var y: Float; var z: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[479], VA 00640B6C..00640BA3
    dd -1, 46
    db ` function GetGameObjectMyAutoOffset(): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGameObjectMyAutoOffset(autooffset: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[480], VA 00640BA4..00640BE5
    dd -1, 56
    db `procedure SetGameObjectMyAutoOffset(autooffset: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectAutoOffsetByHandle(gohandle: Integer): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectAutoOffsetByHandle(gohandle: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[481], VA 00640BE8..00640C36
    dd -1, 69
    db ` function GetGameObjectAutoOffsetByHandle(gohandle: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGameObjectAutoOffsetByHandle(gohandle: Integer; autooffset: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[482], VA 00640C38..00640C92
    dd -1, 81
    db `procedure SetGameObjectAutoOffsetByHandle(gohandle: Integer; autooffset: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyTrackPointAutoChangeDirection(): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[483], VA 00640C94..00640CDE
    dd -1, 65
    db ` function GetGameObjectMyTrackPointAutoChangeDirection(): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function SetGameObjectMyArrowAutoChangeDir(arrowautochangedir: Boolean): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[484], VA 00640CE0..00640D3A
    dd -1, 81
    db ` function SetGameObjectMyArrowAutoChangeDir(arrowautochangedir: Boolean): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyFeedBackPlayed(): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[485], VA 00640D3C..00640D77
    dd -1, 50
    db ` function GetGameObjectMyFeedBackPlayed(): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGameObjectFeedBackPlayedByHandle(gohandle: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[486], VA 00640D78..00640DCA
    dd -1, 73
    db ` function GetGameObjectFeedBackPlayedByHandle(gohandle: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyIsGreenPointIndex(): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[487], VA 00640DCC..00640E0A
    dd -1, 53
    db ` function GetGameObjectMyIsGreenPointIndex(): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectIsGreenPointIndexByHandle(gohandle: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[488], VA 00640E0C..00640E61
    dd -1, 76
    db ` function GetGameObjectIsGreenPointIndexByHandle(gohandle: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyIsStartPointIndex(): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyIsStartPointIndex(): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[489], VA 00640E64..00640EA2
    dd -1, 53
    db ` function GetGameObjectMyIsStartPointIndex(): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectIsStartPointIndexByHandle(gohandle: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[490], VA 00640EA4..00640EF9
    dd -1, 76
    db ` function GetGameObjectIsStartPointIndexByHandle(gohandle: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectMyEnemyInCollisionList(): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectMyEnemyInCollisionList(): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[491], VA 00640EFC..00640F3D
    dd -1, 56
    db ` function GetGameObjectMyEnemyInCollisionList(): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGameObjectEnemyInCollisionListByHandle(gohandle: Integer): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGameObjectEnemyInCollisionListByHandle(gohandle: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptObjects.RegisterGameObjects[492], VA 00640F40..00640F98
    dd -1, 79
    db ` function GetGameObjectEnemyInCollisionListByHandle(gohandle: Integer): Boolean`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[493], VA 00640F98..00640FD4
    dd -1, 51
    db ` function GetGameObjectMyPositionInWater(): Boolean`
    db 0
; Script API declaration C3ScriptObjects.RegisterGameObjects[494], VA 00640FD4..00641019
    dd -1, 74
    db ` function GetGameObjectPositionInWaterByHandle(gohandle: Inte`
